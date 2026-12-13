module Headers (tests) where

import Control.Exception (bracket)
import Curl.Low.Callback
import Curl.Low.Marshal
import Curl.Low.Share
import Data.ByteString qualified as BS
import Data.IORef (modifyIORef', newIORef, readIORef)

import Control.Monad.IO.Class (liftIO)
import Curl.Low.Easy
import Curl.Low.Info
import Curl.Low.Raw (Easy (handle))
import Generated.Curl.Curl qualified as C
import Server (fetch, withReply)
import Test.Sandwich

tests :: TopSpec
tests = describe "Headers" $ do
  it "shares a cookie that one handle received with another handle" $
    liftIO $
      withReply cookieReply $ \port -> bracket (newShare [minBound .. maxBound]) cleanupShare $ \sh -> do
        let sharing e = do
              setOption "CURLOPT_SHARE" shareIn sh e
              setOption "CURLOPT_COOKIEFILE" textIn "" e
        (rc, ()) <- fetch port sharing (\_ -> pure ())
        rc `shouldBe` C.CURLE_OK
        cookies <- bracket newEasy releaseEasy $ \e -> sharing e >> runInfo e.handle (getSlist "CURLINFO_COOKIELIST")
        map (last . BS.split 9) cookies `shouldBe` ["v"]

  it "hands each header line to a header callback" $
    liftIO $
      withReply reply $ \port -> withDeferred $ \d -> do
        lines' <- newIORef []
        let collect c = Go () <$ (BS.packCStringLen c >>= \b -> modifyIORef' lines' (b :))
            headers e =
              setOption
                "CURLOPT_HEADERFUNCTION"
                (callbackIn C.Curl_write_callback)
                (writeCallback (recordDeferred d) collect)
                e
        (rc, ()) <- fetch port headers (\_ -> pure ())
        rc `shouldBe` C.CURLE_OK
        reverse <$> readIORef lines'
          >>= ( `shouldBe`
                  [ "HTTP/1.1 200 OK\r\n"
                  , "X-Twice: a\r\n"
                  , "X-Twice: b\r\n"
                  , "Content-Length: 2\r\n"
                  , "Connection: close\r\n"
                  , "\r\n"
                  ]
              )

  it "reads one header by name and index, and a missing one as Nothing" $
    liftIO $
      withReply reply $ \port -> do
        let origin = fromIntegral cURLH_HEADER
        (rc, (second, missing, past, all')) <- fetch port (\_ -> pure ()) $ \e ->
          runInfo e.handle $
            (,,,)
              <$> getHeader origin (-1) "x-twice" 1
              <*> getHeader origin (-1) "x-none" 0
              <*> getHeader origin (-1) "x-twice" 2
              <*> getHeaders origin (-1)
        rc `shouldBe` C.CURLE_OK
        second `shouldBe` Just Header{value = "b", amount = 2}
        (missing, past) `shouldBe` (Nothing, Nothing)
        filter ((== "X-Twice") . fst) all' `shouldBe` [("X-Twice", "a"), ("X-Twice", "b")]
 where
  cookieReply = "HTTP/1.1 200 OK\r\nSet-Cookie: k=v\r\nContent-Length: 0\r\nConnection: close\r\n\r\n"
  reply = "HTTP/1.1 200 OK\r\nX-Twice: a\r\nX-Twice: b\r\nContent-Length: 2\r\nConnection: close\r\n\r\nok"
