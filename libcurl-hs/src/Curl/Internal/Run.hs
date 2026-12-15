{-# LANGUAGE AllowAmbiguousTypes #-}
{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.Run
  ( Runner (..)
  , RunnerDefaults
  , prepareDefaults
  , defaultSettings
  , Streaming (..)
  , Response (..)
  , fresh
  , runOn
  , Transfer (..)
  , baseline
  , mergeDefaults
  , planOn
  , withResponse
  , withTransfer
  , fetch
  , fetchWith
  , withPlan
  , readAll
  , copyTo
  , eachChunk
  , runOnce
  , addDefaults
  ) where

import Control.Concurrent.Async (withAsync)
import Control.Concurrent.STM
import Control.Exception
import Control.Exception.Safe (tryAny)
import Control.Monad
import Curl.Internal.Baseline qualified as Baseline
import Curl.Internal.Callbacks
import Curl.Internal.Driver
import Curl.Internal.Elaborate
import Curl.Internal.Fold
  ( ChunkOps (..)
  , Head (..)
  , Machine (..)
  , TooLarge (..)
  )
import Curl.Internal.Fold qualified as Fold
import Curl.Internal.Info
import Curl.Internal.Key hiding (URL)
import Curl.Internal.Meta.HTTP qualified as HTTP
import Curl.Internal.Options hiding (transfer)
import Curl.Internal.Options.HTTP ()
import Curl.Internal.Options.MIME
import Curl.Internal.Options.Redirect ()
import Curl.Internal.Options.WebSocket
import Curl.Internal.Pipe
import Curl.Internal.Protocol
import Curl.Internal.Response
import Curl.Internal.Settings
import Curl.Internal.Source
import Curl.Internal.Types
import Curl.Internal.Types.HTTP
import Curl.Internal.Utils
import Curl.Internal.WebSocket
import Curl.Low.Codes qualified as C
import Curl.Low.Multi
import Data.ByteString (ByteString)
import Data.ByteString qualified as BS
import Data.ByteString.Char8 qualified as BS8
import Data.ByteString.Internal qualified as BSI
import Data.ByteString.Lazy qualified as LBS
import Data.ByteString.Unsafe qualified as BSU
import Data.Foldable (toList)
import Data.Functor ((<&>))
import Data.IORef
import Data.Maybe (fromMaybe, isJust, isNothing)
import Data.Text (Text)
import Data.Word (Word64)
import Foreign (copyBytes, plusPtr)
import Foreign.Ptr (castPtr)
import System.IO (Handle)

data Runner = Runner
  { defaults :: RunnerDefaults
  , run :: forall p a. IsProtocol p => Plan p -> (Streaming p -> IO a) -> IO a
  , stats :: Maybe (IO Stats)
  -- ^ 'Nothing' unless the runner runs its transfers on one multi handle.
  }

-- | A runner's defaults inside the baseline, scoped and resolved per protocol.
-- Only 'prepareDefaults' builds one, so the two fields stay in sync.
data RunnerDefaults = RunnerDefaults
  { settings :: Defaults
  , resolvedFor :: Maybe (Text -> Either Error Resolved)
  -- ^ By protocol name. 'Nothing' when a setting is scoped to an origin. Only
  -- a request's URL decides whether that setting applies.
  }

prepareDefaults :: Defaults -> RunnerDefaults
prepareDefaults d =
  RunnerDefaults{settings = d, resolvedFor = resolvedByProtocol (entries (aroundDefaults d))}

defaultSettings :: RunnerDefaults -> Defaults
defaultSettings d = d.settings

baseline :: Defaults
baseline =
  Baseline.baseline
    <> queueBytes (1024 * 1024)
    <> forProtocol WS (keepAlive (Just 30) <> maxMessageSize (64 * 1024 * 1024))

-- | Runs each request on its own, with no connections shared.
fresh :: Runner
fresh =
  Runner
    { defaults = prepareDefaults mempty
    , run = \plan k -> bracket (newDriver (const (pure ()))) closeDriver (\d -> runOn d [] plan k)
    , stats = Nothing
    }

runOn :: forall p a. IsProtocol p => Driver -> [Write] -> Plan p -> (Streaming p -> IO a) -> IO a
runOn d extra plan k = case protocol @p of
  SWS -> webSocketOn d extra plan k
  sp -> do
    -- The transfer outlives this frame. Capturing the whole plan would keep
    -- its settings and writes alive until the transfer ends.
    let !u = plan.url
        !readFrom = plan.readFrom
        !lim = queueLimit plan.settings
        !whole = isJust (lookupResolved Collect plan.settings)
        trailers = readFrom >>= (.source.trailers)
    ref <- newJobRef d
    let pipe = ref.pipe
    inbox <- newInbox lim
    outgoing <- newStreamPipe
    generation <- newTVarIO (0 :: Int)
    statuses <- newIORef []
    trailersVar <- newEmptyTMVarIO
    interleave <- newTQueueIO
    mime <- (traverse . traverse . traverse) (\open -> (,open) <$> newStreamPipe) plan.mime
    sizeWrites <- case readFrom of
      Nothing -> pure []
      Just r -> maybe [] (pure . r.sizeAs) <$> sourceSize r.source
    let nextPacket =
          atomically $
            (Just <$> readTQueue interleave) `orElse` (Nothing <$ awaitOver pipe)
        ctx = MetaContext{url = u, statuses, interleaved = nextPacket}
        capture h = runInfo h ((,) <$> readReplyCode @p <*> readMeta sp ctx)
        intrinsic =
          [statusLinesWrite statuses | SHTTP <- [sp]]
            -- A proxy's CONNECT reply would count as a hop of the redirect chain.
            <> [option "CURLOPT_SUPPRESS_CONNECT_HEADERS" long (1 :: Int) | SHTTP <- [sp]]
            <> [interleaveWrite interleave | SRTSP <- [sp]]
            <> [trailerWrite trailersVar | isJust trailers]
            <> [mimeWrite (map (fmap fst) ps) | Just ps <- [mime]]
        sending r =
          sendWrites pipe outgoing (if isRewindable r.source then Just generation else Nothing)
        own _ =
          extra <> intrinsic <> maybe [] sending readFrom
        -- A reader of the whole body would wake on the reply, then block on the
        -- body. So it waits for the end, or for a full queue.
        settle
          | whole = isOver pipe >>= \over -> unless over (readTVar inbox.paused >>= check)
          | otherwise = pure ()
        readChunk = waking ref $ do
          stopping <- stopRequested pipe
          when stopping (throwSTM TransferStopped)
          inboxTake BS.length inbox >>= \case
            Just taken -> pure taken
            Nothing ->
              awaitOver pipe >>= \case
                Right _ -> pure (BS.empty, False)
                Left e -> throwSTM e
    let feeders =
          [ sourceFeeder ref outgoing generation r.source ((,trailersVar) <$> trailers)
          | Just r <- [readFrom]
          ]
            <> [open >>= pump ref part (pure True) (pure ()) | (part, open) <- foldMap (concatMap toList) mime]
    withFeeders ref feeders
      . withJob
        ref
        capture
        (\(c, m) h -> (c,) <$> runInfo h (refreshMeta sp m))
        (plan.writes <> sizeWrites)
        own
        (Just inbox)
        settle
      $ \running ->
        k
          Streaming
            { code = fst running.reply
            , meta = snd running.reply
            , body = readChunk
            , stop = running.stop
            , finish = running.ended <&> \((c, m), i) -> Response u c m () i []
            , transfer = running.transfer
            }

-- | A feeder that throws fails the transfer.
withFeeders :: JobRef -> [IO ()] -> IO a -> IO a
withFeeders ref feeders act = foldr (\f inner -> withAsync (failing ref f) (const inner)) act feeders

-- | Feeds the upload again from the start after curl rewinds it.
sourceFeeder
  :: JobRef
  -> UploadPipe
  -> TVar Int
  -> Source
  -> Maybe (IO [(HeaderName, ByteString)], TMVar [(HeaderName, ByteString)])
  -> IO ()
sourceFeeder ref outgoing generation src trailers = feeder
 where
  feeder = do
    gen <- readTVarIO generation
    bracket (openSource src) snd (pump ref outgoing ((== gen) <$> readTVar generation) atEnd . fst)
    again <- atomically $ do
      g <- readTVar generation
      ended <- isOver ref.pipe
      if g /= gen then pure True else if ended then pure False else retry
    when again feeder
  atEnd = forM_ trailers $ \(compute, var) -> compute >>= atomically . writeTMVar var

failing :: JobRef -> IO () -> IO ()
failing ref act = tryAny act >>= either (failTransfer ref) pure

pump :: JobRef -> UploadPipe -> STM Bool -> IO () -> BodyReader -> IO ()
pump ref sp current atEnd reader = do
  chunk <- reader
  when (BS.null chunk) atEnd
  ok <- waking ref $ do
    live <- (&&) <$> current <*> (not <$> isOver ref.pipe)
    (live,)
      <$> if live then streamPut sp [if BS.null chunk then Nothing else Just chunk] else pure False
  when (ok && not (BS.null chunk)) (pump ref sp current atEnd reader)

-- | Runs one transfer, without layers.
--
-- >>> :{
-- logged :: Runner -> Runner
-- logged r = r {Internal.run = \plan k -> print (URL.render plan.url) >> Internal.runOnce r plan k}
-- :}
--
-- >>> _ <- fetch (logged s) (HTTP.get u)
-- "https://example.com/"
runOnce :: IsProtocol p => Runner -> Plan p -> (Streaming p -> IO a) -> IO a
runOnce (Runner _ f _) = f

-- | Turns a transfer that only streams into a 'Step'. The step records whether
-- the caller read the whole body, and drains the rest in 'finish'. Reads throw
-- after 'stop' and after the continuation returns.
finishing :: (Plan p -> (Streaming p -> IO (a, Ended p)) -> IO (a, Ended p)) -> Step p a
finishing transfer plan k =
  transfer plan $ \st -> do
    stopped <- newIORef False
    ended <- newIORef False
    atEnd <- newIORef False
    let reader = do
          readIORef ended >>= \e -> when e (throwIO ScopeEnded)
          readIORef stopped >>= \s ->
            if s
              then throwIO TransferStopped
              else st.body >>= \c -> c <$ when (BS.null c) (writeIORef atEnd True)
        drain = reader >>= \c -> unless (BS.null c) drain
        finish = (readIORef stopped >>= \s -> unless s drain) >> st.finish
    a <-
      k st{body = reader, stop = writeIORef stopped True >> st.stop, finish}
        `finally` writeIORef ended True
    done <- readIORef atEnd
    unless done st.stop
    resp <- st.finish
    pure (a, Ended resp (if done then Completed else Stopped))

addDefaults :: Defaults -> Runner -> Runner
addDefaults s r =
  Runner{defaults = prepareDefaults (r.defaults.settings <> s), run = runOnce r, stats = r.stats}

-- | Puts the baseline and the runner's defaults before the request's settings.
mergeDefaults :: Runner -> Request p -> Request p
mergeDefaults r req = retag (aroundDefaults r.defaults.settings) <> req

aroundDefaults :: Defaults -> Defaults
aroundDefaults d = baseline <> markDefaults d <> afterDefaults

afterDefaults :: Defaults
afterDefaults =
  -- curl's default stall timeout would end an idle WebSocket.
  forProtocol WS (unset StallTimeout)

-- | Runs the function once the final headers arrive. A slow reader pauses the
-- transfer. Returning early stops it. A read after the function returns throws
-- 'ScopeEnded'.
--
-- >>> withResponse s (HTTP.get u) $ \r -> copyTo stdout r.body
-- hello
withResponse
  :: forall p a. (HasBody p, IsProtocol p) => Runner -> Request p -> (Streaming p -> IO a) -> IO a
withResponse = withTransfer

withTransfer :: forall p a. IsProtocol p => Runner -> Request p -> (Streaming p -> IO a) -> IO a
withTransfer r req k = withPlan r req (const k)

withPlan
  :: forall p a. IsProtocol p => Runner -> Request p -> (Plan p -> Streaming p -> IO a) -> IO a
withPlan r req0 k = do
  plan <- either (throwIO . explain (urlOf (mergeDefaults r req0))) pure (planOn r req0)
  case foldr (\(Layer _ wrap) inner -> AnyStep (wrap inner)) (AnyStep (base r)) (layers plan.settings) of
    AnyStep step -> fst <$> step plan (k plan)

-- | Plans a request after the runner's defaults.
planOn :: forall p. IsProtocol p => Runner -> Request p -> Either Error (Plan p)
planOn r req0 = case ($ protocolName p) <$> r.defaults.resolvedFor of
  -- A failure takes the full path, so its error stays the same.
  Just (Right defaults) -> elaborateAfter defaults req req0
  _ -> elaborate req
 where
  req = mergeDefaults r req0

base :: IsProtocol p => Runner -> Step p a
base r plan k =
  let !u = plan.url
   in handle (\(e :: Error) -> throwIO (explain (Just u) e)) (finishing (runOnce r) plan k)

-- | Reads the whole body into memory, up to 'maxInMemory', 64 MiB by default.
-- Returns any status. Add @HTTP.expectSuccess@ to throw on one outside 2xx.
--
-- >>> r <- fetch s (HTTP.get u)
-- >>> (r.code, r.body)
-- (Status 200,"hello")
fetch :: forall p. (HasBody p, IsProtocol p) => Runner -> Request p -> IO (Response p ByteString)
fetch r = fetchWith r Fold.toStrict

-- | Runs the fold over the body as it arrives. A fold that stops, or throws,
-- also stops the transfer. 'Fold.toStrict' fails past 'maxInMemory'.
--
-- >>> r <- fetchWith s (foldWith 0 (\n -> (\k -> (Continue, n + k)) <$> chunkLength)) (HTTP.get u)
-- >>> r.body
-- 5
fetchWith
  :: forall p a. (HasBody p, IsProtocol p) => Runner -> Fold.Transfer a -> Request p -> IO (Response p a)
fetchWith r t req = case t of
  Fold.TStrict Nothing -> withPlan r (req <> collect) $ \plan st -> do
    let declared = do
          (_, meta) <- httpReply @p st.code st.meta
          guard (isNothing (lookupHeader "content-encoding" meta.headers))
          lookupHeader "content-length" meta.headers >>= readMaybeInt
    bs <- collectBody (fromMaybe maxBound (inMemoryCap plan)) declared st.body
    resp <- st.finish
    pure (bs <$ resp)
  _ -> withPlan r req $ \plan st -> handle (\TooLarge -> throwIO tooLarge) $ do
    m <- Fold.compile (Just (fromMaybe maxBound (inMemoryCap plan))) t
    flip onException m.abandon $ do
      let reply = httpReply @p st.code st.meta
          hd =
            Head
              { status = fromReplyCode @p st.code
              , headers = maybe [] (map (\(n, v) -> (headerNameBytes n, v)) . headerList . (.headers) . snd) reply
              }
          ops c =
            ChunkOps
              { size = BS.length c
              , copy = pure c
              , keep = pure c
              , readHead = pure hd
              , withBytes = \k -> BSU.unsafeUseAsCStringLen c (\(p, n) -> k (castPtr p) n)
              }
          loop =
            st.body >>= \c ->
              if BS.null c then pure True else m.feed (ops c) >>= \more -> if more then loop else pure False
      whole <- if m.live then loop else pure False
      unless whole st.stop
      resp <- st.finish
      a <- m.finish (whole && maybe True (success . fst) (httpReply @p resp.code resp.meta))
      pure (a <$ resp)
 where
  inMemoryCap plan = lookupResolved MaxInMemory plan.settings
  tooLarge = simpleError C.CURLE_FILESIZE_EXCEEDED inMemoryTooLarge
  readMaybeInt b = case BS8.readInt b of
    Just (n, rest) | BS.null rest, n >= 0 -> Just n
    _ -> Nothing

-- | Sizes the buffer from a declared length.
collectBody :: Word64 -> Maybe Int -> BodyReader -> IO ByteString
collectBody cap declared reader = do
  first <- reader
  case declared of
    _ | BS.null first -> pure BS.empty
    Just n | fromIntegral n <= cap -> do
      overflow <- newIORef []
      prefix <- BSI.createUptoN n $ \buf -> do
        let fill off c
              | BS.null c = pure off
              | off + BS.length c > n =
                  off <$ (pushBack c reader >>= readChunks (capFrom off) >>= writeIORef overflow)
              | otherwise = do
                  BSU.unsafeUseAsCString c $ \src -> copyBytes (buf `plusPtr` off) (castPtr src) (BS.length c)
                  reader >>= fill (off + BS.length c)
        fill 0 first
      extra <- readIORef overflow
      let whole
            | not (null extra) = BS.concat (prefix : extra)
            | BS.length prefix < n = BS.copy prefix
            | otherwise = prefix
      pure whole
    _ -> BS.concat <$> (pushBack first reader >>= readChunks (capFrom 0))
 where
  capFrom off = Just (cap - fromIntegral off, inMemoryTooLarge)

inMemoryTooLarge :: Text
inMemoryTooLarge = "the body is larger than Curl.maxInMemory"

-- | Fails with @CURLE_FILESIZE_EXCEEDED@ and the cap's message past the cap.
eachChunk :: Maybe (Word64, Data.Text.Text) -> (ByteString -> IO ()) -> BodyReader -> IO ()
eachChunk cap act reader = go 0
 where
  go n = do
    c <- reader
    let n' = n + fromIntegral (BS.length c)
    forM_ cap $ \(limit, why) ->
      when (n' > limit) (throwIO (simpleError C.CURLE_FILESIZE_EXCEEDED why))
    unless (BS.null c) (act c >> go n')

readChunks :: Maybe (Word64, Data.Text.Text) -> BodyReader -> IO [ByteString]
readChunks cap reader = do
  acc <- newIORef []
  eachChunk cap (\c -> modifyIORef' acc (c :)) reader
  reverse <$> readIORef acc

-- | Reads the rest of the body. Throws on a body larger than the cap.
readAll :: Word64 -> BodyReader -> IO LBS.ByteString
readAll cap = fmap LBS.fromChunks . readChunks (Just (cap, "the body is larger than the cap of Curl.readAll"))

copyTo :: Handle -> BodyReader -> IO ()
copyTo h = eachChunk Nothing (BS.hPut h)

-- $setup
-- >>> :set -XOverloadedStrings -XOverloadedRecordDot -XDataKinds
-- >>> import Curl
-- >>> import Curl.HTTP qualified as HTTP
-- >>> import Curl.Test qualified as Test
-- >>> import Curl.URL qualified as URL
-- >>> u <- URL.parse "https://example.com"
-- >>> v <- URL.parse "https://example.com/other"
-- >>> let s = Test.stubHTTP mempty (\_ -> pure (Test.ok "hello"))
-- >>> import Curl.Internal qualified as Internal
-- >>> import System.IO (stdout)
