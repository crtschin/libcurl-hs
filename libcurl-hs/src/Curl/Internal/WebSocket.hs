{-# OPTIONS_HADDOCK hide #-}

-- | Needs the WebSocket callback model of curl 8.16.
module Curl.Internal.WebSocket
  ( webSocketOn
  , toMessage
  , closePayload
  , closeFlag
  ) where

import Control.Concurrent (threadDelay)
import Control.Concurrent.Async (withAsync)
import Control.Concurrent.MVar
import Control.Concurrent.STM
import Control.Exception
import Control.Monad
import Control.Retry (defaultRetryStatus)
import Curl.Internal.Driver
import Curl.Internal.Info
import Curl.Internal.Key
import Curl.Internal.Options (queueLimit)
import Curl.Internal.Options.WebSocket ()
import Curl.Internal.Pipe
import Curl.Internal.Protocol
import Curl.Internal.Response
import Curl.Internal.Settings
import Curl.Internal.Types
import Curl.Internal.Utils
import Curl.Low.Callback
import Curl.Low.Callback qualified as C
import Curl.Low.Codes qualified as C
import Curl.Low.Easy
import Curl.Low.WebSocket
import Curl.Low.WebSocket qualified as W
import Data.Bifunctor (first)
import Data.Binary.Get (getWord16be, runGetOrFail)
import Data.Binary.Put (putWord16be, runPut)
import Data.ByteString (ByteString)
import Data.ByteString qualified as BS
import Data.ByteString.Lazy qualified as LBS
import Data.IORef
import Data.Text qualified as Text
import Data.Text.Encoding qualified as Text
import Data.Time.Clock (NominalDiffTime)
import Data.Time.Clock.POSIX (getPOSIXTime)
import Foreign hiding (void)
import Foreign.C (CChar, CUInt)
import System.Timeout qualified as System

data Out = Start CUInt Int64 | Bytes ByteString

data Partial = Partial {flags :: Int, chunks :: [ByteString], size :: Word64}

textFlag, binaryFlag, contFlag, closeFlag, pingFlag, pongFlag :: Int
textFlag = fromIntegral W.cURLWS_TEXT
binaryFlag = fromIntegral W.cURLWS_BINARY
contFlag = fromIntegral W.cURLWS_CONT
closeFlag = fromIntegral W.cURLWS_CLOSE
pingFlag = fromIntegral W.cURLWS_PING
pongFlag = fromIntegral W.cURLWS_PONG

webSocketOn :: Driver -> [Write] -> Plan WS -> (Streaming WS -> IO a) -> IO a
webSocketOn d extra plan k = do
  let maxSize = lookupResolved WebSocketMaxMessageSize plan.settings
      keepAlive' = join (lookupResolved WebSocketKeepAlive plan.settings)
  ref <- newJobRef d
  let pipe = ref.pipe
  statuses <- newIORef []
  inbox <- newInbox (queueLimit plan.settings)
  outbox <- newStreamPipe
  partial <- newIORef Nothing
  current <- newIORef BS.empty
  lastHeard <- getPOSIXTime >>= newIORef
  -- When curl last took bytes to send.
  lastTaken <- getPOSIXTime >>= newIORef
  sendLock <- newMVar ()
  let ctx = MetaContext{url = plan.url, statuses = statuses, interleaved = pure Nothing}
      failWith = atomically . failPipe pipe . toException
      incoming onReady h (ptr, n) = do
        onReady h
        unlessStopped pipe $ do
          full <- not <$> atomically (inboxFits inbox n)
          if full
            then pure Pause
            else do
              meta <-
                frameMeta h
                  >>= maybe (throwIO (simpleError C.CURLE_RECV_ERROR "curl_ws_meta: returned NULL")) pure
              chunk <- BS.packCStringLen (ptr, n)
              getPOSIXTime >>= writeIORef lastHeard
              let fl = fromIntegral meta.flags
                  left = meta.bytesLeft
              if fl .&. (pingFlag .|. pongFlag) /= 0
                then pure (Go ())
                else do
                  p <- readIORef partial
                  let p' = case p of
                        Nothing -> Partial fl [chunk] (fromIntegral (BS.length chunk))
                        Just q -> q{chunks = chunk : q.chunks, size = q.size + fromIntegral (BS.length chunk)}
                  case maxSize of
                    Just m | p'.size > m -> do
                      failWith
                        (simpleError C.CURLE_TOO_LARGE "a WebSocket message is larger than WebSocket.maxMessageSize")
                      pure Abort
                    _ ->
                      if left == 0 && fl .&. contFlag == 0
                        then do
                          writeIORef partial Nothing
                          let whole = BS.concat (reverse p'.chunks)
                          atomically (inboxPut inbox (BS.length whole) (BS.length whole, toMessage p'.flags whole))
                          pure (Go ())
                        else Go () <$ writeIORef partial (Just p')
      outgoing onReady h (Buffer buf room) = do
        onReady h
        unlessStopped pipe (fill h buf room)
      fill :: Handle -> Ptr CChar -> Int -> IO (Flow Int)
      fill h buf room = do
        rest <- readIORef current
        if not (BS.null rest)
          then do
            (n, later) <- fillBuffer buf room rest
            writeIORef current later
            when (n > 0) (getPOSIXTime >>= writeIORef lastTaken)
            pure (Go n)
          else do
            next <- atomically (streamNext outbox)
            case next of
              Nothing -> pure Pause
              Just (Bytes b) -> writeIORef current b >> fill h buf room
              Just (Start fl len) -> do
                startFrame h fl (fromIntegral len)
                if len == 0 then pure (Go 0) else fill h buf room
      frames onReady =
        [ callbackWrite "CURLOPT_WRITEFUNCTION" "<WebSocket frames>" (callbackIn C.Curl_write_callback) $ \c h ->
            pure (writeCallback c.failed (incoming onReady h))
        , callbackWrite "CURLOPT_READFUNCTION" "<WebSocket frames>" (callbackIn C.Curl_read_callback) $ \c h ->
            pure (readCallback c.failed (outgoing onReady h))
        , option "CURLOPT_UPLOAD" long (1 :: Int)
        ]
      enqueue items = withMVar sendLock $ \_ -> push items
      push items = waking ref $ do
        isLive pipe >>= \live -> unless live (ended C.CURLE_SEND_ERROR)
        ((),) <$> streamPut outbox items
      ended :: C.CURLcode -> STM b
      ended code =
        awaitOver pipe >>= \case
          Left e -> throwSTM e
          Right _ -> throwSTM (simpleError code "the WebSocket closed")
      receive' = mask_ $ do
        (m, wake) <-
          atomically $
            (inboxTake fst inbox >>= maybe retry (pure . first snd)) `orElse` ended C.CURLE_RECV_ERROR
        when wake $ do
          -- A pong can wait behind the paused messages.
          getPOSIXTime >>= writeIORef lastHeard
          unpause d ref.jobId
        pure m
      frame fl payload = [Start fl (fromIntegral (BS.length payload)), Bytes payload]
      send' = \case
        Text t -> enqueue (frame (fromIntegral textFlag) (Text.encodeUtf8 t))
        Binary b -> enqueue (frame (fromIntegral binaryFlag) b)
        Close reason -> enqueue (frame (fromIntegral closeFlag) (closePayload reason))
      sendStream' kind len reader = withMVar sendLock $ \_ -> do
        -- curl refuses the next frame until this one has its full payload. A
        -- stream of the wrong length, or one that throws, ends the WebSocket.
        let unfinished = toException (simpleError C.CURLE_SEND_ERROR "a streamed frame did not match its length")
            go sent = do
              c <- reader
              if BS.null c
                then pure sent
                else do
                  when (sent + fromIntegral (BS.length c) > len) (throwIO unfinished)
                  -- One chunk in flight bounds the memory of a large stream.
                  atomically ((isEmptyTBQueue outbox.chunks >>= check) `orElse` ended C.CURLE_SEND_ERROR)
                  push [Bytes c]
                  go (sent + fromIntegral (BS.length c))
        sent <- mask $ \restore -> do
          push [Start (fromIntegral (kindFlag kind)) (fromIntegral len)]
          restore (go 0) `onException` failTransfer ref unfinished
        when (sent /= len) (failTransfer ref unfinished >> throwIO unfinished)
      -- A full inbox leaves pongs unread. A slow consumer is no dead peer.
      lagging = readTVarIO inbox.paused
      keeper t = forever $ do
        threadDelay (micros t)
        heard <- readIORef lastHeard
        now <- getPOSIXTime
        idle <- not <$> lagging
        when (idle && now - heard >= t) $ do
          sent <- getPOSIXTime
          -- A send that waits on a full outbox holds the lock. A peer that took
          -- no bytes for a whole interval counts as dead.
          System.timeout (micros t) (enqueue (frame (fromIntegral pingFlag) BS.empty)) >>= \case
            Nothing -> do
              taken <- readIORef lastTaken
              lagged <- lagging
              -- A slow producer of a streamed frame holds the lock with nothing to send.
              waiting <-
                (||) . not . BS.null <$> readIORef current <*> (not <$> atomically (isEmptyTBQueue outbox.chunks))
              when (waiting && taken < sent && not lagged) (failTransfer ref (dead "take any bytes"))
            Just () -> do
              threadDelay (micros t)
              heard' <- readIORef lastHeard
              lagged <- lagging
              when (heard' < sent && not lagged) (failTransfer ref (dead "answer a ping"))
      dead what =
        toException
          ( simpleError
              C.CURLE_OPERATION_TIMEDOUT
              ("the WebSocket peer did not " <> what <> " within WebSocket.keepAlive")
          )
      withKeepAlive act = maybe act (\t -> withAsync (keeper t) (const act)) keepAlive'
  withJob
    ref
    (`runInfo` readMeta SHTTP ctx)
    (\m _ -> pure m)
    plan.writes
    (\onReady -> extra <> frames onReady)
    Nothing
    (pure ())
    $ \running -> do
      let ws =
            WebSocket
              { send = send'
              , sendStream = sendStream'
              , receive = receive'
              , close = \c reason -> send' (Close (Just (c, reason)))
              , upgrade = running.reply
              , reconnects = defaultRetryStatus
              }
      withKeepAlive . k $
        Streaming
          { code = 101
          , meta = ws
          , body = pure BS.empty
          , stop = running.stop
          , finish = (\(_, i) -> Response plan.url 101 ws () i []) <$> running.ended
          , transfer = running.transfer
          }
 where
  kindFlag = \case
    TextFrame -> textFlag
    BinaryFrame -> binaryFlag
  micros :: NominalDiffTime -> Int
  micros t = round (t * 1_000_000)

toMessage :: Int -> ByteString -> Message
toMessage fl payload
  | fl .&. closeFlag /= 0 =
      Close $ case runGetOrFail getWord16be (LBS.fromStrict payload) of
        Right (reason, _, c) -> Just (c, Text.decodeUtf8Lenient (LBS.toStrict reason))
        Left _ -> Nothing
  | fl .&. textFlag /= 0 = Text (Text.decodeUtf8Lenient payload)
  | otherwise = Binary payload

closePayload :: Maybe (Word16, Text.Text) -> ByteString
closePayload = \case
  Nothing -> BS.empty
  Just (c, reason) -> LBS.toStrict (runPut (putWord16be c)) <> Text.encodeUtf8 reason
