{-# OPTIONS_GHC -Wno-orphans #-}
{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.Options.Trace
  ( Config (..)
  , defaultConfig
  , Event (..)
  , Kind (..)
  , with
  , Sink (..)
  , Redaction (..)
  , redactChunk
  ) where

import Control.Concurrent.Async (wait, withAsync)
import Control.Concurrent.STM hiding (check, retry)
import Control.Concurrent.STM.TBMQueue
import Control.Exception.Safe (tryAny)
import Control.Monad (forM, forM_, void, when)
import Curl.Internal.Info
import Curl.Internal.Key hiding (URL)
import Curl.Internal.Settings hiding (raw, resolve)
import Curl.Internal.Types.HTTP
import Curl.Low.Callback
import Curl.Low.Callback qualified as C
import Data.ByteString (ByteString)
import Data.ByteString qualified as BS
import Data.ByteString.Char8 qualified as BS8
import Data.Char (toUpper)
import Data.IORef (newIORef, readIORef, writeIORef)
import Data.Int (Int64)
import Data.List (mapAccumL)
import Data.Maybe (fromMaybe)
import Data.Word (Word64)

data Config = Config {includeData :: Bool}
  deriving stock (Show)

defaultConfig :: Config
defaultConfig = Config{includeData = False}

data Kind = Info | HeaderIn | HeaderOut | DataIn | DataOut | TLSIn | TLSOut
  deriving stock (Eq, Show)

data Event = Event {transferId :: Int64, kind :: Kind, bytes :: ByteString}
  deriving stock (Show)

data Sink = Sink
  { config :: Config
  , queue :: TBMQueue Event
  , dropped :: TVar Word64
  , secretNames :: [HeaderName]
  -- ^ The request's own secret headers, which elaboration adds.
  }

-- | Traces the transfers that use the setting passed to the inner function.
-- The consumer runs on its own thread. @with@ returns once the consumer has
-- received every event.
--
-- Once the queue holds 1024 events, new events are dropped. A final
-- 'Info' event reports how many. Exceptions from the consumer are ignored.
--
-- >>> Trace.with Trace.defaultConfig print $ \traced -> void (fetch s (HTTP.get u <> traced))
with :: Config -> (Event -> IO ()) -> ((forall p. Settings p) -> IO a) -> IO a
with c f k = do
  q <- newTBMQueueIO 1024
  d <- newTVarIO 0
  let consume = atomically (readTBMQueue q) >>= mapM_ (\e -> deliver e >> consume)
      deliver = void . tryAny . f
      report = do
        n <- readTVarIO d
        when (n > 0) . deliver $
          Event
            { transferId = 0
            , kind = Info
            , bytes = BS8.pack (show n <> " trace events dropped: the queue was full")
            }
  withAsync consume $ \a -> do
    r <- k (setting TraceSink Sink{config = c, queue = q, dropped = d, secretNames = []})
    atomically (closeTBMQueue q)
    wait a
    report
    pure r

traceWrites :: Sink -> [Write]
traceWrites s =
  [ callbackWrite "CURLOPT_DEBUGFUNCTION" "<trace sink>" (callbackIn C.Curl_debug_callback) $ \ctx _ -> do
      -- curl numbers a transfer only once the multi handle adds it, after this
      -- write.
      xferId <- newIORef Nothing
      incoming <- newIORef (Redaction "" False)
      outgoing <- newIORef (Redaction "" False)
      pure (debugCallback ctx.failed (debug xferId incoming outgoing))
  , option "CURLOPT_VERBOSE" long (1 :: Int)
  ]
 where
  debug xferId incoming outgoing h info (ptr, size) = do
    let kind = case info of
          C.CURLINFO_TEXT -> Just Info
          C.CURLINFO_HEADER_IN -> Just HeaderIn
          C.CURLINFO_HEADER_OUT -> Just HeaderOut
          C.CURLINFO_DATA_IN -> Just DataIn
          C.CURLINFO_DATA_OUT -> Just DataOut
          C.CURLINFO_SSL_DATA_IN -> Just TLSIn
          C.CURLINFO_SSL_DATA_OUT -> Just TLSOut
          _ -> Nothing
        wanted k = s.config.includeData || k `elem` [Info, HeaderIn, HeaderOut]
        redaction = case kind of
          Just HeaderIn -> Just incoming
          Just HeaderOut -> Just outgoing
          _ -> Nothing
    -- A header line can span several events. So redaction must process every
    -- event, including one that a full queue drops.
    redacted <- forM redaction $ \ref -> do
      raw <- BS.packCStringLen (ptr, size)
      st <- readIORef ref
      let (shown, st') = redactChunk s.secretNames st raw
      shown <$ writeIORef ref st'
    forM_ kind $ \k -> when (wanted k) $ do
      -- Drop the event on a full queue before copying it.
      full <- atomically (isFullTBMQueue s.queue)
      if full
        then atomically (modifyTVar' s.dropped (+ 1))
        else do
          shown <- maybe (BS.packCStringLen (ptr, size)) pure redacted
          xfer <-
            readIORef xferId >>= \case
              Just x -> pure x
              Nothing -> do
                x <- fromMaybe 0 <$> runInfo h (getOff "CURLINFO_XFER_ID")
                x <$ writeIORef xferId (Just x)
          atomically $
            tryWriteTBMQueue s.queue Event{transferId = fromIntegral xfer, kind = k, bytes = shown} >>= \case
              Just False -> modifyTVar' s.dropped (+ 1)
              _ -> pure ()

-- | The redaction state after the earlier header events of one direction.
-- @partial@ is the start of a line that they ended inside. @sasl@ says whether
-- a SASL exchange sends its secrets as bare lines.
data Redaction = Redaction {partial :: ByteString, sasl :: Bool}

-- | Redacts the header bytes of one event. A line that an earlier event started
-- is judged as a whole line. The output shows only this event's part of it.
redactChunk :: [HeaderName] -> Redaction -> ByteString -> (ByteString, Redaction)
redactChunk secrets st chunk = (BS8.intercalate "\n" shown, Redaction (last whole) sasl')
 where
  (first, later) = case BS8.split '\n' chunk of
    [] -> ("", [])
    p : ps -> (p, ps)
  whole = (st.partial <> first) : later
  starts = st.partial : map (const "") later
  (sasl', shown) = mapAccumL step st.sasl (zip3 [0 :: Int ..] starts whole)
  step sasl (i, start, l) =
    let (r, next) = redactLine secrets sasl l
        r' = case redactLine secrets sasl start of
          (seen, _) | not (BS.null start), seen `BS.isPrefixOf` r -> BS.drop (BS.length seen) r
          _ -> r
     in -- The last piece is unfinished, so it leaves the state for the next event.
        (if i == length later then sasl else next, r')

-- | Redacts a secret header's value, the arguments of a command that logs in,
-- and the bare lines of a SASL exchange that follows one.
redactLine :: [HeaderName] -> Bool -> ByteString -> (ByteString, Bool)
redactLine secrets sasl l = case BS8.break (== ':') body of
  (n, rest)
    | not (BS.null rest)
    , secret (headerName (BS8.strip n)) ->
        (n <> ": <redacted>" <> cr, sasl)
  _ -> case map (BS8.map toUpper) ws of
    "PASS" : _ : _ -> (keep 1, False)
    "ACCT" : _ : _ -> (keep 1, False)
    "APOP" : _ : _ -> (keep 2, False)
    "AUTH" : _ : rest -> (if null rest then l else keep 2, True)
    _ : "LOGIN" : _ : _ -> (keep 2, False)
    _ : "AUTHENTICATE" : _ : rest -> (if null rest then l else keep 3, True)
    [_] | sasl -> ("<redacted>" <> cr, True)
    _ -> (l, sasl && null ws)
 where
  (body, cr) = BS8.spanEnd (== '\r') l
  ws = BS8.words body
  keep n = BS8.unwords (take n ws) <> " <redacted>" <> cr
  secret n = isSecretHeader n || n `elem` secrets

instance KnownOption TraceSink where
  type Value TraceSink = Sink
  writes = traceWrites
  describe _ = "<trace sink>"

-- $setup
-- >>> :set -XOverloadedStrings -XOverloadedRecordDot -XDataKinds
-- >>> import Curl
-- >>> import Curl.HTTP qualified as HTTP
-- >>> import Curl.Test qualified as Test
-- >>> import Curl.URL qualified as URL
-- >>> u <- URL.parse "https://example.com"
-- >>> v <- URL.parse "https://example.com/other"
-- >>> let s = Test.stubHTTP mempty (\_ -> pure (Test.ok "hello"))
-- >>> import Control.Monad (void)
-- >>> import Curl.Trace qualified as Trace
