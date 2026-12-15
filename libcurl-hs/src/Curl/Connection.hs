-- | Raw connections, where curl only connects.
--
-- >>> :{
-- talk = Connection.with (transfer HTTP u) $ \c -> do
--   Connection.send c "GET / HTTP/1.0\r\n\r\n"
--   Connection.recv c 4096
-- :}
--
-- >>> :t talk
-- talk :: IO ByteString
module Curl.Connection
  ( Connection
  , with
  , send
  , recv
  ) where

import Control.Concurrent (threadWaitRead, threadWaitWrite)
import Control.Concurrent.Async (wait, withAsync)
import Control.Concurrent.MVar
import Control.Exception
import Control.Monad (unless, (<=<))
import Curl.Internal.Driver
import Curl.Internal.Elaborate
import Curl.Internal.Info
import Curl.Internal.Key hiding (URL)
import Curl.Internal.Options
import Curl.Internal.Options.Redirect ()
import Curl.Internal.Protocol
import Curl.Internal.Run
import Curl.Internal.Settings hiding (setOption)
import Curl.Internal.Types
import Curl.Internal.Utils
import Curl.Low.Callback
import Curl.Low.Callback qualified as C
import Curl.Low.Codes qualified as C
import Curl.Low.Easy hiding (newEasy, recv, send)
import Curl.Low.Info qualified as C
import Curl.Low.Library
import Curl.Low.Raw qualified as Low
import Data.ByteString (ByteString)
import Data.ByteString qualified as BS
import Data.IORef
import Data.Text qualified as Text
import System.Posix.Types (Fd (..))
import System.Timeout qualified as System

-- | Sends run one at a time, and so do receives. A send can run during a
-- receive.
data Connection = Connection
  { easy :: Handle
  , socket :: Fd
  , sending :: MVar ()
  , receiving :: MVar ()
  , calling :: MVar ()
  -- ^ Held during each call into curl, by sends and receives alike.
  , failed :: Deferred
  }

with :: IsProtocol p => Request p -> (Connection -> IO a) -> IO a
with req0 k = do
  globalInit
  -- A connection sends no request, so it has no redirect to follow.
  let req = retag baseline <> unset HTTPFollowRedirects <> req0
  handle (\(e :: Error) -> throwIO (explain (urlOf req0) e)) $ do
    plan <- either throwIO pure (elaborate req)
    case layered plan.settings of
      [] -> pure ()
      keys -> throwIO $ refusal (Text.intercalate ", " keys) "setting is not supported on a connection"
    d <- newDeferred
    bracket (newEasy (recordDeferred d) plan.writes []) releaseEasy (k <=< connect d)

connect :: Deferred -> Easy -> IO Connection
connect d e = do
  let h = e.handle
  setOption "CURLOPT_CONNECT_ONLY" long (1 :: Int) e
  stop <- newIORef False
  let progress _ _ _ _ = (\b -> if b then Stop else Continue) <$> readIORef stop
  setOption
    "CURLOPT_XFERINFOFUNCTION"
    (callbackIn C.Curl_xferinfo_callback)
    (progressCallback (recordDeferred d) progress)
    e
  setOption "CURLOPT_NOPROGRESS" long (0 :: Int) e
  rc <- performInterruptibly stop h
  rethrowDeferred d
  unless (rc == C.CURLE_OK) $ easyError e rc >>= throwIO
  fd <-
    maybe (Fd (-1)) (\(C.Curl_socket_t x) -> Fd x)
      <$> runInfo h (getInfo "CURLINFO_ACTIVESOCKET" (pure . Just))
  Connection h fd <$> newMVar () <*> newMVar () <*> newMVar () <*> pure d

-- | Lets an async exception stop a blocking connect within about a second.
-- 'withAsync' waits for the thread, so the handle stays alive until curl
-- returns.
performInterruptibly :: IORef Bool -> Handle -> IO C.CURLcode
performInterruptibly stop h = withAsync (Low.perform h) $ \a -> wait a `onException` writeIORef stop True

send :: Connection -> ByteString -> IO ()
send c bs = withMVar c.sending $ \_ -> go bs
 where
  go b
    | BS.null b = pure ()
    | otherwise = do
        (rc, n) <- withMVar c.calling $ \_ -> Low.send c.easy b <* rethrowDeferred c.failed
        case rc of
          C.CURLE_OK -> go (BS.drop n b)
          C.CURLE_AGAIN -> threadWaitWrite c.socket >> go b
          _ -> throwIO (simpleError rc "curl_easy_send failed")

-- | Receives up to that many bytes. Empty once the peer closes.
recv :: Connection -> Int -> IO ByteString
recv c size = withMVar c.receiving $ \_ -> go
 where
  go = do
    (rc, bs) <- withMVar c.calling $ \_ -> Low.recv c.easy size <* rethrowDeferred c.failed
    case rc of
      C.CURLE_OK -> pure bs
      -- A send can read the socket's data into curl. Then nothing wakes this
      -- wait, so it retries after a second.
      C.CURLE_AGAIN -> System.timeout 1_000_000 (threadWaitRead c.socket) >> go
      _ -> throwIO (simpleError rc "curl_easy_recv failed")

-- $setup
-- >>> :set -XOverloadedStrings -XOverloadedRecordDot -XDataKinds
-- >>> import Curl
-- >>> import Curl.HTTP qualified as HTTP
-- >>> import Curl.Test qualified as Test
-- >>> import Curl.URL qualified as URL
-- >>> u <- URL.parse "https://example.com"
-- >>> v <- URL.parse "https://example.com/other"
-- >>> let s = Test.stubHTTP mempty (\_ -> pure (Test.ok "hello"))
-- >>> import Curl.Connection qualified as Connection
-- >>> import Data.ByteString (ByteString)
