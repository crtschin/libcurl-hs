module Test.Util (at, urlAt, errorCode, refusal, retryPolicy, retries, listReader, tracing) where

import Control.Retry (RetryPolicyM, constantDelay, limitRetries)
import Curl hiding (timeout)
import Curl.Code
import Curl.Retry qualified as Retry
import Curl.Trace qualified as Trace
import Curl.URL qualified as URL
import Curl.Utils.Server (localUrl)
import Data.ByteString (ByteString)
import Data.IORef (atomicModifyIORef', modifyIORef', newIORef, readIORef)
import Data.Text (Text)
import Data.Text qualified as Text

urlAt :: String -> Int -> String -> IO URL
urlAt scheme port path = URL.parse (Text.pack (scheme <> "://127.0.0.1:" <> show port <> path))

at :: Int -> String -> IO URL
at port path = URL.parse (localUrl port path)

errorCode :: Either Error a -> Code
errorCode = either (.code) (const CURLE_OK)

-- | The code and the setting of a refused request.
refusal :: Either Error a -> (Code, Maybe Text)
refusal = either (\e -> (e.code, e.setting)) (const (CURLE_OK, Nothing))

retryPolicy :: RetryPolicyM IO -> Settings p
retryPolicy p = Retry.retry Retry.defaultConfig{Retry.policy = p}

-- | Retries at once, up to that many times.
retries :: Int -> Settings p
retries n = retryPolicy (constantDelay 0 <> limitRetries n)

-- | Hands out the chunks in turn, then empty ones.
listReader :: [ByteString] -> IO (IO ByteString)
listReader pieces = do
  ref <- newIORef pieces
  pure (atomicModifyIORef' ref (\case [] -> ([], ""); c : cs -> (cs, c)))

-- | The action's result, and the events it traced in order.
tracing :: Trace.Config -> ((forall p. Settings p) -> IO a) -> IO (a, [Trace.Event])
tracing c k = do
  events <- newIORef []
  a <- Trace.with c (\e -> modifyIORef' events (e :)) k
  (a,) . reverse <$> readIORef events
