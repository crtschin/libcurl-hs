module Handles (tests) where

import Binding.Combinators.Marshaller qualified as BC
import Control.Exception (try)
import Control.Monad.IO.Class (liftIO)
import Curl.Low.Easy
import Curl.Low.Error
import Curl.Low.Info
import Curl.Low.Internal.Combinators (runMarshal)
import Curl.Low.Library
import Curl.Low.MIME qualified as MIME
import Curl.Low.Marshal
import Curl.Low.Multi qualified as Multi
import Curl.Low.Raw (Easy (handle))
import Curl.Low.Share
import Curl.Low.WebSocket qualified as WS
import Data.ByteString (ByteString)
import Data.IORef (modifyIORef', newIORef, readIORef)
import Data.Text qualified as Text
import Foreign (Ptr, castPtr, nullPtr)
import Foreign.C.String (CString, withCString)
import Generated.Curl.Curl qualified as C
import Generated.Curl.Multi qualified as M
import Test.Sandwich

tests :: TopSpec
tests = describe "Handles" $ do
  it "releases an easy handle once, running the later actions first" $ liftIO $ do
    e <- newEasy
    ran <- newIORef []
    afterRelease e (modifyIORef' ran (1 :))
    afterRelease e (modifyIORef' ran (2 :))
    releaseEasy e
    releaseEasy e
    readIORef ran >>= (`shouldBe` [1, 2 :: Int])

  it "runs an action at once on a released handle" $ liftIO $ do
    e <- newEasy
    releaseEasy e
    ran <- newIORef False
    afterRelease e (modifyIORef' ran (const True))
    readIORef ran >>= (`shouldBe` True)

  it "keeps up a handle without connections" $ liftIO $ do
    e <- newEasy
    upkeep e
    releaseEasy e

  it "drops every option on a reset, and keeps the error buffer working" $ liftIO $ do
    e <- newEasy
    withCString "private" $ \s -> do
      setOption "CURLOPT_PRIVATE" asIs (castPtr s) e
      setOption "CURLOPT_HTTPHEADER" slistIn ["A: b"] e
      resetEasy e
    private <- runInfo e.handle (getInfo "CURLINFO_PRIVATE" (\p -> pure (Just (p :: CString))))
    private `shouldBe` Just nullPtr
    setOption "CURLOPT_URL" textIn "http://127.0.0.1:1/" e
    rc <- perform e
    msg <- errorMessage e rc
    (rc, "port 1" `Text.isInfixOf` msg) `shouldBe` (C.CURLE_COULDNT_CONNECT, True)
    releaseEasy e

  it "refuses every call on a released easy, multi or share handle" $ liftIO $ do
    let refused act = either (Just . (.code)) (const Nothing) <$> try @CurlError act
    e <- newEasy
    releaseEasy e
    m <- Multi.newMulti
    Multi.cleanupMulti m
    sh <- newShare [ShareDNS]
    cleanupShare sh
    other <- newEasy
    rs <-
      sequence
        [ refused (setOption "CURLOPT_URL" textIn "http://127.0.0.1:1/" e)
        , refused (() <$ perform e)
        , refused (resetEasy e)
        , refused (Multi.perform m)
        , refused (Multi.addHandle m other)
        , refused (setOption "CURLOPT_SHARE" shareIn sh other)
        ]
    releaseEasy other
    rs `shouldBe` replicate 6 (Just (Refused Released))

  it "frees an option's previous value once it's set again, and every value at a reset" $ liftIO $ do
    freed <- newIORef (0 :: Int)
    let counted :: OptionMarshal [ByteString] (Ptr C.Curl_slist)
        counted a = BC.bracket $ \hs k -> do
          retain a (pure ()) (\() -> modifyIORef' freed (+ 1))
          runMarshal (slistIn a) hs k
    e <- newEasy
    setOption "CURLOPT_HTTPHEADER" counted ["A: b"] e
    setOption "CURLOPT_HTTPHEADER" counted ["A: c"] e
    readIORef freed >>= (`shouldBe` 1)
    setOption "CURLOPT_PROXYHEADER" counted ["A: d"] e
    resetEasy e
    readIORef freed >>= (`shouldBe` 3)
    releaseEasy e

  it "fails WebSocket frames on a handle without a connection" $ liftIO $ do
    e <- newEasy
    (sent, n) <- WS.sendFrame e (fromIntegral WS.cURLWS_TEXT) 0 "hi"
    (got, bytes, meta) <- WS.recvFrame e 16
    releaseEasy e
    (sent == C.CURLE_OK, n, got == C.CURLE_OK, bytes, meta) `shouldBe` (False, 0, False, "", Nothing)

  it "refuses to pause a handle outside a transfer" $ liftIO $ do
    e <- newEasy
    codes <- mapM (pause e) [Paused r s | r <- [False, True], s <- [False, True]]
    codes `shouldBe` replicate 4 C.CURLE_BAD_FUNCTION_ARGUMENT
    releaseEasy e

  it "counts no transfers on a new multi handle, and cleans it up once" $ liftIO $ do
    m <- Multi.newMulti
    s <- Multi.stats m
    s `shouldBe` Multi.Stats{current = 0, running = 0, pending = 0, done = 0, added = 0}
    Multi.cleanupMulti m
    Multi.cleanupMulti m

  it "lists, times and waits on the transfers of a multi handle" $ liftIO $ do
    m <- Multi.newMulti
    (,,) <$> Multi.handles m <*> Multi.waitFds m <*> Multi.wait m 0 >>= (`shouldBe` ([], [], 0))
    e <- newEasy
    setOption "CURLOPT_URL" textIn "http://127.0.0.1:1/" e
    Multi.addHandle m e
    Multi.handles m >>= (`shouldBe` [e.handle])
    Multi.timeout m >>= (`shouldBe` Just 0)
    Multi.removeHandle m e
    Multi.handles m >>= (`shouldBe` [])
    releaseEasy e
    Multi.cleanupMulti m

  it "refuses to assign a pointer to a socket that curl doesn't watch" $ liftIO $ do
    m <- Multi.newMulti
    r <- try @CurlError (Multi.assign m 12345 nullPtr)
    Multi.cleanupMulti m
    either (Just . (.code)) (const Nothing) r `shouldBe` Just (MultiCode M.CURLM_BAD_SOCKET)

  it "exports no sessions from a new share, or refuses without SSLS-EXPORT" $ liftIO $ do
    sh <- newShare [ShareTLSSessions]
    r <- try @CurlError (exportSessions sh)
    cleanupShare sh
    cleanupShare sh
    if supports SSLSExport
      then either (const Nothing) Just r `shouldBe` Just []
      else either (Just . (.code)) (const Nothing) r `shouldBe` Just (EasyCode C.CURLE_NOT_BUILT_IN)

  it "keeps a share that a handle still uses, and frees it once the handle is gone" $ liftIO $ do
    sh <- newShare [ShareDNS]
    e <- newEasy
    setOption "CURLOPT_SHARE" shareIn sh e
    r <- try @CurlError (cleanupShare sh)
    either (Just . (.code)) (const Nothing) r `shouldBe` Just (ShareCode C.CURLSHE_IN_USE)
    releaseEasy e
    cleanupShare sh

  it "frees a MIME tree once, with the part that owns a nested one" $ liftIO $ do
    e <- newEasy
    top <- MIME.newMIME e.handle
    part <- MIME.addPart top
    MIME.setName part "outer"
    sub <- MIME.newMIME e.handle
    inner <- MIME.addPart sub
    MIME.setName inner "inner"
    MIME.setData inner "x"
    MIME.attachSubparts part sub
    MIME.freeMIME sub
    MIME.freeMIME top
    MIME.freeMIME top
    releaseEasy e
