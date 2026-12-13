module Sockets (tests) where

import Control.Concurrent (threadDelay, threadWaitRead, threadWaitWrite)
import Control.Concurrent.Async (async, waitAnyCancel)
import Control.Exception (ErrorCall (..), bracket, throwIO)
import Control.Monad.IO.Class (liftIO)
import Curl.Low.Callback
import Curl.Low.Easy
import Curl.Low.Marshal
import Curl.Low.Multi qualified as Multi
import Data.ByteString qualified as BS
import Data.IORef (modifyIORef', newIORef, readIORef, writeIORef)
import Data.Map.Strict qualified as Map
import Data.Text qualified as Text
import Foreign (nullPtr)
import Generated.Curl.Curl qualified as C
import Network.Socket qualified as Net
import Server (fetch, withReply)
import System.Posix.Types (Fd (..))
import System.Timeout qualified as System
import Test.Sandwich

tests :: TopSpec
tests = describe "Connection callbacks" $ do
  it "hands both ends of the connection to the prereq callback, which can stop it" $
    liftIO $
      withReply reply $ \port -> withDeferred $ \d -> do
        seen <- newIORef Nothing
        let prereq verdict e =
              setOption
                "CURLOPT_PREREQFUNCTION"
                (callbackIn C.Curl_prereq_callback)
                (prereqCallback (recordDeferred d) (\ends -> verdict <$ writeIORef seen (Just ends)))
                e
        (ok, ()) <- fetch port (prereq Continue) (\_ -> pure ())
        ends <- readIORef seen
        (ok, fmap (\x -> (x.remoteIp, x.remotePort, x.localIp)) ends)
          `shouldBe` (C.CURLE_OK, Just ("127.0.0.1", port, "127.0.0.1"))
        (stopped, ()) <- fetch port (prereq Stop) (\_ -> pure ())
        stopped `shouldBe` C.CURLE_ABORTED_BY_CALLBACK

  it "opens, configures and closes the socket through the callbacks" $
    liftIO $
      withReply reply $ \port -> withDeferred $ \d -> do
        events <- newIORef ([] :: [(String, Bool, Bool)])
        let note x = modifyIORef' events (x :)
            open purpose addr = do
              note ("open", purpose == ToServer, addr.family == 2 && BS.length addr.address == 16)
              s <- Net.socket Net.AF_INET Net.Stream Net.defaultProtocol
              Just . fromIntegral <$> Net.socketToFd s
            sockopt _ purpose = SocketReady <$ note ("sockopt", purpose == ToServer, True)
            close fd = do
              note ("close", fd > 0, True)
              Net.mkSocket (fromIntegral fd) >>= Net.close
              pure True
            callbacks e = do
              setOption
                "CURLOPT_OPENSOCKETFUNCTION"
                (callbackIn C.Curl_opensocket_callback)
                (openSocketCallback (recordDeferred d) open)
                e
              setOption
                "CURLOPT_SOCKOPTFUNCTION"
                (callbackIn C.Curl_sockopt_callback)
                (sockoptCallback (recordDeferred d) sockopt)
                e
              setOption
                "CURLOPT_CLOSESOCKETFUNCTION"
                (callbackIn C.Curl_closesocket_callback)
                (closeSocketCallback (recordDeferred d) close)
                e
        (rc, ()) <- fetch port callbacks (\_ -> pure ())
        rc `shouldBe` C.CURLE_OK
        reverse <$> readIORef events
          >>= (`shouldBe` [("open", True, True), ("sockopt", True, True), ("close", True, True)])

  it "fails a connection whose socket callback refuses it" $
    liftIO $
      withReply reply $ \port -> withDeferred $ \d -> do
        let refuse e =
              setOption
                "CURLOPT_SOCKOPTFUNCTION"
                (callbackIn C.Curl_sockopt_callback)
                (sockoptCallback (recordDeferred d) (\_ _ -> pure SocketFailed))
                e
        (rc, ()) <- fetch port refuse (\_ -> pure ())
        rc `shouldBe` C.CURLE_ABORTED_BY_CALLBACK

  it "runs a transfer through socketAction alone, waiting on the sockets that curl names" $
    liftIO $
      withReply reply $ \port -> withDeferred $ \d -> bracket Multi.newMulti Multi.cleanupMulti $ \m -> do
        watched <- newIORef Map.empty
        timer <- newIORef Nothing
        body <- newIORef []
        let watch _ fd = \case
              Unwatch -> modifyIORef' watched (Map.delete fd)
              i -> modifyIORef' watched (Map.insert fd i)
        Multi.setOption
          "CURLMOPT_SOCKETFUNCTION"
          (callbackIn Curl_socket_callback)
          (socketCallback (recordDeferred d) watch)
          m
        Multi.setOption
          "CURLMOPT_TIMERFUNCTION"
          (callbackIn Curl_multi_timer_callback)
          (timerCallback (recordDeferred d) (writeIORef timer))
          m
        bracket newEasy releaseEasy $ \e -> do
          setOption
            "CURLOPT_URL"
            textIn
            (Text.pack ("http://127.0.0.1:" <> show port <> "/"))
            e
          let collect c = Go () <$ (BS.packCStringLen c >>= \b -> modifyIORef' body (b :))
          setOption
            "CURLOPT_WRITEFUNCTION"
            (callbackIn C.Curl_write_callback)
            (writeCallback (recordDeferred d) collect)
            e
          Multi.addHandle m e
          let waitOn (fd, i) = case i of
                WatchOut -> (fd, Multi.Ready False True False) <$ threadWaitWrite (Fd (fromIntegral fd))
                _ -> (fd, Multi.Ready True False False) <$ threadWaitRead (Fd (fromIntegral fd))
              run = do
                fds <- Map.toList <$> readIORef watched
                ms <- readIORef timer
                event <-
                  if null fds
                    then Nothing <$ threadDelay (maybe 0 (* 1000) ms)
                    else System.timeout (maybe (-1) (* 1000) ms) (snd <$> (mapM (async . waitOn) fds >>= waitAnyCancel))
                _ <- Multi.socketAction m event
                Multi.finished m >>= \case
                  [] -> run
                  done -> pure (map snd done)
          run >>= (`shouldBe` [C.CURLE_OK])
          Multi.removeHandle m e
        BS.concat . reverse <$> readIORef body >>= (`shouldBe` "ok")
        readIORef watched >>= (`shouldBe` Map.empty)

  it "maps the resolver start and TLS context results, and an exception to a stop" $ liftIO $ do
    let resolver v =
          C.unwrapCurl_resolver_start_callback_Aux
            (resolverStartCallback (\_ -> pure ()) v)
            nullPtr
            nullPtr
            nullPtr
        sslCtx v =
          C.unwrapCurl_ssl_ctx_callback_Aux
            (sslCtxCallback (\_ -> pure ()) (\_ _ -> v))
            nullPtr
            nullPtr
            nullPtr
    mapM resolver [pure Continue, pure Stop, throwIO (ErrorCall "boom")] >>= (`shouldBe` [0, 1, 1])
    mapM sslCtx [pure Continue, pure Stop, throwIO (ErrorCall "boom")]
      >>= (`shouldBe` [C.CURLE_OK, C.CURLE_ABORTED_BY_CALLBACK, C.CURLE_ABORTED_BY_CALLBACK])
 where
  reply = "HTTP/1.1 200 OK\r\nContent-Length: 2\r\nConnection: close\r\n\r\nok"
