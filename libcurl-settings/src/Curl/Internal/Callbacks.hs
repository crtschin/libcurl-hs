{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.Callbacks
  ( trailerWrite
  , interleaveWrite
  , newPackets
  , interleaved
  , statusLinesWrite
  , Staging
  , newStaging
  , stageWrite
  , stage
  , takeStaged
  , refresh
  , hold
  , unhold
  , streamRead
  , sendWrites
  , rewind
  ) where

import Control.Concurrent.STM
import Control.Exception (throwIO)
import Control.Monad (forM_, unless)
import Curl.Internal.Pipe
import Curl.Internal.Settings
import Curl.Internal.Types
import Curl.Internal.Types.HTTP
import Curl.Internal.Utils
import Curl.Low.Callback
import Curl.Low.Callback qualified as C
import Curl.Low.Codes qualified as C
import Data.Bifunctor (first)
import Data.Binary.Get
  ( Decoder (..)
  , getByteString
  , getWord16be
  , getWord8
  , pushChunk
  , runGetIncremental
  )
import Data.ByteString (ByteString)
import Data.ByteString qualified as BS
import Data.ByteString.Char8 qualified as BS8
import Data.ByteString.Unsafe qualified as BS (unsafePackCStringLen)
import Data.IORef
import Data.Maybe (fromMaybe)
import Data.Text qualified as Text
import Foreign hiding (void)
import Foreign.C (CStringLen)

trailerWrite :: TMVar [(HeaderName, ByteString)] -> Write
trailerWrite ready =
  callbackWrite "CURLOPT_TRAILERFUNCTION" "<trailers>" (callbackIn C.Curl_trailer_callback) $ \ctx _ ->
    pure (trailerCallback ctx.failed trailers)
 where
  trailers listPtr = do
    hs <- fromMaybe [] <$> atomically (tryReadTMVar ready)
    list <- peek listPtr
    appendSlist list (map (renderHeader . fmap Just) hs) >>= poke listPtr
    pure Continue

-- | curl passes each packet with its four-byte @$@ header.
interleaveWrite :: TQueue Packet -> Write
interleaveWrite q =
  callbackWrite "CURLOPT_INTERLEAVEFUNCTION" "<interleaved>" (callbackIn C.Curl_write_callback) $ \ctx _ ->
    writeCallback ctx.failed . collect <$> newIORef newPackets
 where
  collect decoder c = do
    chunk <- BS.packCStringLen c
    d <- readIORef decoder
    case interleaved d chunk of
      Left e -> throwIO (simpleError C.CURLE_RECV_ERROR (Text.pack e))
      Right (packets, d') -> do
        writeIORef decoder d'
        atomically (mapM_ (writeTQueue q) packets)
        pure (Go ())

type Packet = (Word8, ByteString)

newPackets :: Decoder Packet
newPackets = runGetIncremental $ do
  marker <- getWord8
  unless (marker == 36) (fail "an RTSP interleaved packet that does not start with $")
  (,) <$> getWord8 <*> (getWord16be >>= getByteString . fromIntegral)

interleaved :: Decoder Packet -> ByteString -> Either String ([Packet], Decoder Packet)
interleaved d chunk = go (pushChunk d chunk)
 where
  go = \case
    Done rest _ p
      | BS.null rest -> Right ([p], newPackets)
      | otherwise -> first (p :) <$> go (pushChunk newPackets rest)
    partial@(Partial _) -> Right ([], partial)
    Fail _ _ e -> Left e

statusLinesWrite :: IORef [Int] -> Write
statusLinesWrite out =
  callbackWrite "CURLOPT_HEADERFUNCTION" "<status lines>" (callbackIn C.Curl_write_callback) $ \ctx _ ->
    pure (writeCallback ctx.failed line)
 where
  -- The read uses curl's buffer in place. The buffer is valid only during the
  -- call, so force the code before the callback returns.
  line c = do
    l <- BS.unsafePackCStringLen c
    forM_ (statusOf l) $ \ !code -> modifyIORef' out (code :)
    pure (Go ())
  statusOf l
    | "HTTP/" `BS.isPrefixOf` l = case BS8.words l of
        _ : code : _ | Just (n, _) <- BS8.readInt code -> Just n
        _ -> Nothing
    | otherwise = Nothing

-- | The body pieces that curl passed since the driver last collected them. The
-- driver passes them to the reader once per curl call. Only the driver's thread
-- uses this state, because curl runs the write callback inside the driver's
-- curl calls.
data Staging = Staging
  { pieces :: IORef [ByteString]
  -- ^ Newest first.
  , staged :: IORef Int
  , allowance :: IORef Int
  -- ^ The room left in the inbox.
  , queued :: IORef Bool
  -- ^ The inbox contains enough that its reader will wake the transfer.
  , held :: IORef Bool
  , paused :: IORef Bool
  , marked :: IORef Bool
  }

newStaging :: IO Staging
newStaging =
  Staging
    <$> newIORef []
    <*> newIORef 0
    <*> newIORef 0
    <*> newIORef False
    <*> newIORef False
    <*> newIORef False
    <*> newIORef False

-- | The callback marks the transfer for collection once per batch.
stageWrite :: Staging -> IO () -> Write
stageWrite s mark =
  callbackWrite "CURLOPT_WRITEFUNCTION" "<body>" (callbackIn C.Curl_write_callback) $ \ctx _ ->
    pure (writeCallback ctx.failed (stage s mark))

-- | Pauses a piece that exceeds the room in the inbox. If nothing is staged or
-- queued, it accepts the piece, so that an oversized piece cannot stall the
-- transfer.
stage :: Staging -> IO () -> CStringLen -> IO (Flow ())
stage s mark (ptr, n) = do
  h <- readIORef s.held
  l <- readIORef s.staged
  room <- readIORef s.allowance
  q <- readIORef s.queued
  flow <-
    if h || (l + n > room && (l > 0 || q))
      then Pause <$ writeIORef s.paused True
      else do
        chunk <- BS.packCStringLen (ptr, n)
        modifyIORef' s.pieces (chunk :)
        writeIORef s.staged (l + n)
        pure (Go ())
  m <- readIORef s.marked
  unless m (writeIORef s.marked True >> mark)
  pure flow

-- | Takes the staged pieces, oldest first, and whether the callback paused.
takeStaged :: Staging -> IO ([ByteString], Bool)
takeStaged s = do
  writeIORef s.marked False
  ps <- readIORef s.pieces
  writeIORef s.pieces []
  writeIORef s.staged 0
  (reverse ps,) <$> readIORef s.paused

-- | Sizes the next batch to the inbox, which contains that many bytes.
refresh :: Staging -> Inbox a -> Int -> IO ()
refresh s ib used = do
  writeIORef s.allowance (max 0 (ib.limit - used))
  writeIORef s.queued (holding ib used)

-- | Pauses every piece until 'unhold', while the reader drains the inbox.
hold :: Staging -> IO ()
hold s = writeIORef s.held True

-- | Clears the pause, before curl resumes the transfer.
unhold :: Staging -> IO ()
unhold s = writeIORef s.held False >> writeIORef s.paused False

streamRead :: UploadPipe -> Buffer -> IO (Flow Int)
streamRead p (Buffer buf room) = do
  next <-
    atomically $
      streamNext p >>= \case
        Just (Just c) -> do
          let (now, later) = BS.splitAt room c
          unless (BS.null later) (unGetTBQueue p.chunks (Just later))
          pure (Just now)
        Just Nothing -> Just BS.empty <$ unGetTBQueue p.chunks Nothing
        Nothing -> pure Nothing
  case next of
    Nothing -> pure Pause
    Just c -> Go . fst <$> fillBuffer buf room c

sendWrites :: Pipe -> UploadPipe -> Maybe (TVar Int) -> [Write]
sendWrites pipe sp generation =
  [ callbackWrite "CURLOPT_READFUNCTION" "<upload>" (callbackIn C.Curl_read_callback) $ \ctx _ ->
      pure (readCallback ctx.failed send)
  , callbackWrite "CURLOPT_SEEKFUNCTION" "<rewind>" (callbackIn C.Curl_seek_callback) $ \ctx _ ->
      pure (seekCallback ctx.failed (rewind sp generation))
  ]
 where
  send = unlessStopped pipe . streamRead sp

-- | curl seeks an upload only back to its start.
rewind :: UploadPipe -> Maybe (TVar Int) -> Int64 -> Int -> IO Seek
rewind sp generation offset origin = case generation of
  Just g | offset == 0 && origin == 0 -> do
    atomically $ do
      _ <- flushTBQueue sp.chunks
      modifyTVar' g (+ 1)
    pure Seeked
  _ -> pure CantSeek
