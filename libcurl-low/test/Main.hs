module Main (main) where

import Control.Exception (AsyncException (..), ErrorCall (..), throwIO)
import Control.Monad.IO.Class (liftIO)
import Curl.Low.Callback
import Curl.Low.HSTS
import Data.ByteString qualified as BS
import Data.ByteString.Unsafe qualified as BS
import Data.IORef (newIORef, readIORef, writeIORef)
import Data.Time (UTCTime (..), fromGregorian)
import Errors qualified
import Foreign (alloca, allocaBytes, nullPtr, poke)
import Generated.Curl.Curl qualified as C
import Generated.Curl.Multi qualified as M
import Handles qualified
import Headers qualified
import HsBindgen.Runtime.ConstantArray qualified as CA
import HsBindgen.Runtime.PtrConst qualified as PtrConst
import Library qualified
import Marshal qualified
import Sockets qualified
import Test.Sandwich
import Transfer qualified
import URL qualified
import Variadic qualified

main :: IO ()
main =
  runSandwichWithCommandLineArgs defaultOptions $
    callbacks
      >> Errors.tests
      >> Handles.tests
      >> Headers.tests
      >> Library.tests
      >> Marshal.tests
      >> Sockets.tests
      >> Transfer.tests
      >> URL.tests
      >> Variadic.tests

callbacks :: TopSpec
callbacks = describe "Callbacks" $ do
  describe "the results as curl reads them" $ do
    let write f = BS.unsafeUseAsCStringLen "abc" $ \(p, n) ->
          C.unwrapCurl_write_callback_Aux (writeCallback (\_ -> pure ()) f) p 1 (fromIntegral n) nullPtr
    it "a taken chunk is its length" $ liftIO $ write (\_ -> pure (Go ())) >>= (`shouldBe` 3)
    it "a pause is CURL_WRITEFUNC_PAUSE" $
      liftIO $
        write (\_ -> pure Pause) >>= (`shouldBe` fromIntegral C.cURL_WRITEFUNC_PAUSE)
    it "an abort, or an exception, is 0" $ liftIO $ do
      write (\_ -> pure Abort) >>= (`shouldBe` 0)
      write (\_ -> throwIO (ErrorCall "boom")) >>= (`shouldBe` 0)
    it "an async exception is 0 too" $
      liftIO $
        write (\_ -> throwIO ThreadKilled) >>= (`shouldBe` 0)
    it "a read that throws is CURL_READFUNC_ABORT, and its exception is recorded" $ liftIO $ do
      seen <- newIORef Nothing
      r <- allocaBytes 4 $ \buf ->
        C.unwrapCurl_read_callback_Aux
          (readCallback (writeIORef seen . Just . show) (\_ -> throwIO (ErrorCall "boom")))
          buf
          1
          4
          nullPtr
      r `shouldBe` fromIntegral C.cURL_READFUNC_ABORT
      readIORef seen >>= (`shouldBe` Just "boom")
    it "drops an exception of the handler, so it stays out of curl" $ liftIO $ do
      r <- BS.unsafeUseAsCStringLen "abc" $ \(p, n) ->
        C.unwrapCurl_write_callback_Aux
          (writeCallback throwIO (\_ -> throwIO (ErrorCall "boom")))
          p
          1
          (fromIntegral n)
          nullPtr
      r `shouldBe` 0

  describe "the push callback" $ do
    it "answers a push as curl reads it, and fails the parent on an exception" $ liftIO $ do
      let push v =
            M.unwrapCurl_push_callback_Aux
              (pushCallback (\_ -> pure ()) (\_ _ _ -> v))
              nullPtr
              nullPtr
              0
              nullPtr
              nullPtr
      mapM push [pure Accept, pure Deny, pure FailParent, throwIO (ErrorCall "boom")]
        >>= (`shouldBe` [M.cURL_PUSH_OK, M.cURL_PUSH_DENY, M.cURL_PUSH_ERROROUT, M.cURL_PUSH_ERROROUT])

  describe "the SSH host key callback" $ do
    let verify f = BS.useAsCString "AAAA" $ \key -> alloca $ \k -> do
          poke k (C.Curl_khkey (PtrConst.unsafeFromPtr key) 0 C.CURLKHTYPE_UNKNOWN)
          C.unwrapCurl_sshkeycallback_Aux
            (hostKeyCallback (\_ -> pure ()) f)
            nullPtr
            (PtrConst.unsafeFromPtr nullPtr)
            (PtrConst.unsafeFromPtr k)
            C.CURLKHMATCH_MISMATCH
            nullPtr
        status = fromIntegral . C.unwrapCurl_khstat
    it "hands over the key and how it matched, and accepts" $ liftIO $ do
      seen <- newIORef Nothing
      r <- verify (\(HostKey key) m -> True <$ writeIORef seen (Just (key, m == Mismatch)))
      r `shouldBe` status C.CURLKHSTAT_FINE
      readIORef seen >>= (`shouldBe` Just ("AAAA", True))
    it "rejects, also on an exception" $ liftIO $ do
      verify (\_ _ -> pure False) >>= (`shouldBe` status C.CURLKHSTAT_REJECT)
      verify (\_ _ -> throwIO (ErrorCall "boom")) >>= (`shouldBe` status C.CURLKHSTAT_REJECT)

  describe "an HSTS entry" $ do
    it "survives a write into curl's struct and a read back" $ liftIO $ do
      let entry =
            Entry
              { host = "example.com"
              , includeSubdomains = True
              , expires = Just (UTCTime (fromGregorian 2030 1 2) 3600)
              }
      back <- allocaBytes 64 $ \name -> allocaBytes 64 $ \e -> do
        poke e (C.Curl_hstsentry name 64 0 (CA.repeat 0))
        pokeEntry e entry
        peekEntry e
      back `shouldBe` entry
