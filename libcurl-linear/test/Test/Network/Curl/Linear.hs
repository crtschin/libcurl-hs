{-# LANGUAGE LinearTypes #-}
{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE QualifiedDo #-}

module Test.Network.Curl.Linear (tests) where

import Control.Exception (evaluate)
import Control.Functor.Linear as Linear
import Control.Monad.IO.Class (MonadIO (..))
import Data.ByteString qualified as BS
import Data.ByteString.Lazy qualified as BSL
import Data.IORef qualified as N
import Data.Text qualified as T
import Data.Text.IO qualified as T
import Network.Curl.Linear.Easy
import Network.Curl.Linear.Internal.ByteView
import Network.Curl.Linear.Internal.Utils
import Prelude.Linear
import Streaming.Linear qualified as Linear
import System.IO
import System.IO.Linear as Linear
import System.IO.Temp
import Test.Sandwich
import Prelude qualified as N
import Network.Curl.Linear.Internal.Easy.Stream

tests :: TopSpec
tests = describe "Network.Curl.Linear" $ do
  basicTests
  performTests

basicTests :: TopSpec
basicTests = describe "Basic" $ do
  it "initializes and cleans up curl global" basicNoopGlobal
  it "creates and cleans up curl easy handle" basicEasyNoop
  it "sets URL without crashing" basicSetUrl
  it "sets timeout without crashing" basicSetTimeout
  it "chains multiple options using builder pattern" basicSetMultiple
  it "resets handle without crashing" basicReset

performTests :: TopSpec
performTests = describe "Perform" $ do
  it "can perform with no options" performBasicTest
  it "can perform with no options with error buffer" performBasicErrorTest
  it "captures error message for invalid URL" performInvalidErrorMessage
  it "can download the contents of a file" performStreamFileTest

--------------------------------------------------------------------------------
-- Basic
--------------------------------------------------------------------------------

basicNoopGlobal :: ExampleT ctx N.IO ()
basicNoopGlobal = do
  liftIO $ evaluate $ withCurlGlobal action
 where
  action :: GlobalCurlHandle -> Ur ()
  action _ = move ()

basicTestSetup
  :: forall m
   . (MonadIO m)
  => (CurlEasy %1 -> CurlEasy)
  -> m ()
basicTestSetup act =
  liftIO $ evaluate (withCurlGlobal action)
 where
  action :: GlobalCurlHandle -> Ur ()
  action global =
    move $ withCurlEasy global $ \h -> (ScopedResult (act h) (move ()))

basicEasyNoop :: ExampleT ctx N.IO ()
basicEasyNoop = basicTestSetup id

basicSetUrl :: ExampleT ctx N.IO ()
basicSetUrl = basicTestSetup $ setUrl "https://example.com"

basicSetTimeout :: ExampleT ctx N.IO ()
basicSetTimeout = basicTestSetup $ setTimeout 30

basicSetMultiple :: ExampleT ctx N.IO ()
basicSetMultiple =
  basicTestSetup
    $ setUrl "https://example.com"
    . setTimeout 30
    . setFollowLocation True
    . setVerbose False

basicReset :: ExampleT ctx N.IO ()
basicReset =
  basicTestSetup
    $ reset
    . setUrl "https://example.com"

--------------------------------------------------------------------------------
-- Perform
--------------------------------------------------------------------------------

performTestSetup :: (MonadIO m) => (CurlEasy %1 -> CurlEasy) -> (CurlEasyResult -> m r) -> m r
performTestSetup setupHandle expect = do
  result <- liftIO (evaluate (withCurlGlobal action))
  expect result
 where
  action :: GlobalCurlHandle -> Ur CurlEasyResult
  action global =
    move $ withCurlEasy global $ \h ->
      case perform (setupHandle h) of
        (h', r) -> ScopedResult h' r

performStreamTestSetup
  :: (MonadIO m) => (CurlEasy %1 -> CurlEasy) -> (CurlEasyResult -> BSL.ByteString -> m r) -> m r
performStreamTestSetup setupHandle expect = do
  bufferRef <- liftIO $ N.newIORef N.mempty
  result <- liftIO $ evaluate $ withCurlGlobal (action bufferRef)
  bufferContents <- liftIO $ N.readIORef bufferRef
  expect result (BSL.fromStrict bufferContents)
 where
  action
    :: N.IORef BS.ByteString
    -> GlobalCurlHandle
    -> Ur CurlEasyResult
  action bufferRef global = Linear.do
    let accumContents :: Linear.Of ByteView a %1 -> Linear.IO a
        accumContents (new Linear.:> buff) = Linear.do
          Ur new' <- cloneView new
          fromSystemIO $ N.modifyIORef' bufferRef $ \prev -> prev N.<> new'
          pure buff

    move $ withCurlEasy global $ \curlEasy ->
      let actStream h = performStream (StreamOptions 1024) (setupHandle h) $ \headers stream -> Linear.do
            StreamResult result <- Linear.mapsM_ @(Linear.Of ByteView) @Linear.IO accumContents stream
            pure $ headers `lseq` move result
       in case actStream curlEasy of
            (h', r) -> ScopedResult h' r

performBasicTest :: ExampleT ctx N.IO ()
performBasicTest = performTestSetup id $ \result ->
  result `shouldBe` CurlEasyResultError (CurlError 3 "")

performStreamFileTest :: ExampleT ctx N.IO ()
performStreamFileTest =
  withSystemTempFile "performBasicFileTest" $ \path handle -> do
    liftIO $ T.hPutStr handle "test string"
    liftIO $ hClose handle
    performStreamTestSetup (setUrl ("file://" `T.append` T.pack path) . setErrorBuffer) $ \result buffer -> do
      result `shouldBe` CurlEasyResultOk
      buffer `shouldBe` "test string"

performBasicErrorTest :: ExampleT ctx N.IO ()
performBasicErrorTest = performTestSetup setErrorBuffer $ \result ->
  result `shouldBe` CurlEasyResultError (CurlError 3 "No URL set")

performInvalidErrorMessage :: ExampleT context N.IO ()
performInvalidErrorMessage = performTestSetup (setUrl "ht!tp://invalid url" . setErrorBuffer) $ \result ->
  result
    `shouldBe` CurlEasyResultError (CurlError 3 "URL rejected: Malformed input to a URL function")
