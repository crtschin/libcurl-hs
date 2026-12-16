module Test.Interrupts (tests) where

import Control.Concurrent (threadDelay)
import Control.Exception (throwIO, try)
import Control.Monad (void)
import Control.Monad.IO.Class (liftIO)
import Curl
import Curl.Code
import Curl.HTTP qualified as HTTP
import Curl.Internal qualified as Internal
import Curl.Test qualified as Test
import Curl.Trace qualified as Trace
import Curl.URL qualified as URL
import Curl.Utils.Test (HasServer, within)
import Data.IORef
import System.Timeout qualified as System
import Test.Sandwich
import Test.Server (serving)
import Test.Util (retries)

tests :: HasServer context => SpecFree context IO ()
tests = describe "Interrupts" $ do
  it "a timeout while a retry stops its attempt is not retried" $ liftIO $ do
    u <- URL.parse "http://example.com/"
    let unavailable = Test.stubHTTP mempty (\_ -> pure (Test.reply HTTP.ServiceUnavailable [] ""))
        stuck r = r{Internal.run = \plan k -> Internal.runOnce r plan (k . finishNever)}
        policy = retries 3
    r <- within 5 (System.timeout 200_000 (void (fetch (stuck unavailable) (HTTP.get u <> policy))))
    r `shouldBe` Just Nothing

  it "a timeout during a completion hook wins over the transfer's error" $ liftIO $ do
    u <- URL.parse "http://example.com/"
    let refused = Test.stubHTTP mempty (\_ -> throwIO (Test.failWith CURLE_COULDNT_CONNECT))
        req = (HTTP.get u <> onComplete (\_ -> threadDelay maxBound))
    r <- within 5 (try (System.timeout 200_000 (void (fetch refused req))))
    fmap (either (\(_ :: Error) -> "the transfer's error") (maybe "timed out" (const "returned"))) r
      `shouldBe` Just ("timed out" :: String)

  it "a timeout while a trace sink drains stops its consumer" $ serving "/hello" $ \u -> do
    delivered <- newIORef (0 :: Int)
    let slow _ = modifyIORef' delivered (+ 1) >> threadDelay 1_000_000
    r <-
      within 5 . System.timeout 1_000_000 $
        Trace.with Trace.defaultConfig slow (\t -> void (fetch fresh (HTTP.get u <> t)))
    r `shouldBe` Just Nothing
    readIORef delivered >>= \n -> (n <= 3) `shouldBe` True

  it "a timeout inside a trace sink's scope does not wait for the drain" $ serving "/hello" $ \u -> do
    let slow _ = threadDelay 1_000_000
    r <-
      within 5 . System.timeout 500_000 $
        Trace.with Trace.defaultConfig slow (\t -> fetch fresh (HTTP.get u <> t) >> threadDelay maxBound)
    r `shouldBe` Just Nothing

finishNever :: Streaming p -> Streaming p
finishNever st = st{finish = threadDelay maxBound >> st.finish}
