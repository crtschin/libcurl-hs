module Transfer (tests) where

import Control.Exception (bracket)
import Control.Monad (when)
import Control.Monad.IO.Class (liftIO)
import Curl.Low.Callback
import Curl.Low.Easy
import Curl.Low.MIME qualified as MIME
import Curl.Low.Marshal
import Curl.Low.Multi qualified as Multi
import Data.ByteString qualified as BS
import Data.IORef (modifyIORef', newIORef, readIORef, writeIORef)
import Data.Text qualified as Text
import Generated.Curl.Curl qualified as C
import Server (withReply)
import System.Directory (makeAbsolute)
import Test.Sandwich

tests :: TopSpec
tests = describe "Transfer" $ do
  it "runs a duplicate with the original's options once the original is released" $
    liftIO $
      withReply reply $ \port -> withDeferred $ \d -> do
        chunks <- newIORef []
        e <- newEasy
        setOption "CURLOPT_URL" textIn (Text.pack ("http://127.0.0.1:" <> show port <> "/")) e
        setOption "CURLOPT_HTTPHEADER" slistIn ["X-A: b"] e
        setOption
          "CURLOPT_WRITEFUNCTION"
          (callbackIn C.Curl_write_callback)
          ( writeCallback
              (recordDeferred d)
              (\c -> Go () <$ (BS.packCStringLen c >>= \b -> modifyIORef' chunks (b :)))
          )
          e
        copy <- duplicateEasy e
        releaseEasy e
        rc <- perform copy
        releaseEasy copy
        rc `shouldBe` C.CURLE_OK
        BS.concat . reverse <$> readIORef chunks >>= (`shouldBe` "hello")

  -- A file:// transfer fails a pause with CURLE_WRITE_ERROR.
  it "pauses a transfer from its write callback, and resumes it from outside" $ liftIO $ withReply reply $ \port -> withDeferred $ \d -> do
    chunks <- newIORef []
    paused <- newIORef False
    resumes <- newIORef []
    bracket Multi.newMulti Multi.cleanupMulti $ \m -> bracket newEasy releaseEasy $ \e -> do
      setOption
        "CURLOPT_URL"
        textIn
        (Text.pack ("http://127.0.0.1:" <> show port <> "/"))
        e
      let pausingOnce c =
            readIORef paused >>= \case
              False -> Pause <$ writeIORef paused True
              True -> Go () <$ (BS.packCStringLen c >>= \b -> modifyIORef' chunks (b :))
      setOption
        "CURLOPT_WRITEFUNCTION"
        (callbackIn C.Curl_write_callback)
        (writeCallback (recordDeferred d) pausingOnce)
        e
      Multi.addHandle m e
      let resumeOnce = do
            p <- readIORef paused
            done <- not . null <$> readIORef resumes
            when (p && not done) (resume e >>= \c -> modifyIORef' resumes (c :))
      runToEnd m resumeOnce >>= (`shouldBe` [C.CURLE_OK])
      Multi.removeHandle m e
    readIORef resumes >>= (`shouldBe` [C.CURLE_OK])
    BS.concat . reverse <$> readIORef chunks >>= (`shouldBe` "hello")

  it "reads a file through a multi handle and the write callback" $
    liftIO $
      withDeferred $ \d -> do
        path <- makeAbsolute "test/Main.hs"
        expected <- BS.readFile path
        chunks <- newIORef []
        bracket Multi.newMulti Multi.cleanupMulti $ \m -> bracket newEasy releaseEasy $ \e -> do
          setOption "CURLOPT_URL" textIn (Text.pack ("file://" <> path)) e
          setOption
            "CURLOPT_WRITEFUNCTION"
            (callbackIn C.Curl_write_callback)
            ( writeCallback
                (recordDeferred d)
                (\c -> Go () <$ (BS.packCStringLen c >>= \b -> modifyIORef' chunks (b :)))
            )
            e
          Multi.addHandle m e
          codes <- runToEnd m (pure ())
          Multi.removeHandle m e
          codes `shouldBe` [C.CURLE_OK]
        body <- BS.concat . reverse <$> readIORef chunks
        body `shouldBe` expected

  it "tells a notify callback when a transfer ends" $
    liftIO $
      withDeferred $ \d -> do
        path <- makeAbsolute "test/Main.hs"
        seen <- newIORef []
        bracket Multi.newMulti Multi.cleanupMulti $ \m -> bracket newEasy releaseEasy $ \e -> do
          Multi.setOption
            "CURLMOPT_NOTIFYFUNCTION"
            (callbackIn Curl_notify_callback)
            (notifyCallback (recordDeferred d) (\n _ -> modifyIORef' seen (n :)))
            m
          Multi.enableNotification m EasyDone
          setOption "CURLOPT_URL" textIn (Text.pack ("file://" <> path)) e
          setOption
            "CURLOPT_WRITEFUNCTION"
            (callbackIn C.Curl_write_callback)
            (writeCallback (recordDeferred d) (\_ -> pure (Go ())))
            e
          Multi.addHandle m e
          _ <- runToEnd m (pure ())
          Multi.removeHandle m e
        readIORef seen >>= (`shouldBe` [EasyDone])

  it "rewinds a MIME part's data through its seek callback to follow a redirect" $
    liftIO $
      withReply "HTTP/1.1 307 Temporary Redirect\r\nLocation: /\r\nContent-Length: 0\r\n\r\n" $ \port -> do
        let post seeking = withDeferred $ \d -> bracket newEasy releaseEasy $ \e -> do
              seeks <- newIORef (0 :: Int)
              sent <- newIORef False
              m <- withLive e MIME.newMIME
              part <- MIME.addPart m
              MIME.setName part "f"
              MIME.setDataCallback
                e.arena
                part
                (Just 2)
                ( readCallback (recordDeferred d) $ \b ->
                    readIORef sent >>= \case
                      True -> pure (Go 0)
                      False -> do
                        writeIORef sent True
                        Go . fst <$> fillBuffer b.bufferPtr b.bufferSize "hi"
                )
                ( if seeking
                    then
                      Just
                        ( seekCallback
                            (recordDeferred d)
                            (\_ _ -> Seeked <$ (writeIORef sent False >> modifyIORef' seeks (+ 1)))
                        )
                    else Nothing
                )
              setOption "CURLOPT_URL" textIn (Text.pack ("http://127.0.0.1:" <> show port <> "/")) e
              setOption "CURLOPT_MIMEPOST" MIME.mimeIn m e
              setOption "CURLOPT_FOLLOWLOCATION" long (1 :: Int) e
              setOption "CURLOPT_MAXREDIRS" long (1 :: Int) e
              rc <- perform e
              releaseEasy e
              MIME.freeMIME m
              (rc,) <$> readIORef seeks
        post False >>= (`shouldBe` (C.CURLE_SEND_FAIL_REWIND, 0))
        post True >>= (`shouldBe` (C.CURLE_TOO_MANY_REDIRECTS, 1))

reply :: BS.ByteString
reply = "HTTP/1.1 200 OK\r\nContent-Length: 5\r\nConnection: close\r\n\r\nhello"

-- | Runs the action between rounds.
runToEnd :: Multi.Multi -> IO () -> IO [C.CURLcode]
runToEnd m between = go
 where
  go =
    Multi.perform m >> Multi.finished m >>= \case
      [] -> between >> Multi.poll m 10 >> go
      done -> pure (map snd done)
