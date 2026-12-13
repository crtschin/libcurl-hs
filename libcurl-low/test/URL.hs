module URL (tests) where

import Control.Exception (try)
import Control.Monad.IO.Class (liftIO)
import Curl.Low.Error
import Curl.Low.Raw (URL (..))
import Curl.Low.URL
import Data.ByteString qualified as BS
import Generated.Curl.UrlApi qualified as U
import Test.Sandwich

tests :: TopSpec
tests = describe "URL" $ do
  let full = URL "http://user:pw@example.com:8080/a/b?x=1#f"
      codeOf :: Either CurlError a -> Maybe Code
      codeOf = either (Just . (.code)) (const Nothing)

  it "reads each component" $
    liftIO $
      map (`get` full) [minBound .. maxBound]
        `shouldBe` map Just ["http", "user", "pw", "example.com", "8080", "/a/b", "x=1", "f"]

  it "reads a missing component as Nothing" $
    liftIO $
      (get Query (URL "http://example.com/"), get Port (URL "http://example.com/"))
        `shouldBe` (Nothing, Nothing)

  it "sets a component and keeps the rest" $ liftIO $ do
    u <- set Path "/c" full
    render u `shouldBe` "http://user:pw@example.com:8080/c?x=1#f"

  it "resolves a reference against a base" $ liftIO $ do
    u <- relative "../c?y=2" (URL "http://example.com/a/b/")
    render u `shouldBe` "http://example.com/a/c?y=2"

  it "refuses a malformed reference with curl's code" $ liftIO $ do
    r <- try (relative "http://[::1" (URL "http://example.com/"))
    codeOf r `shouldBe` Just (URLCode U.CURLUE_BAD_IPV6)

  it "refuses a NUL in a component before curl sees it" $ liftIO $ do
    r <- try (set Host "a\NULb" full)
    codeOf r `shouldBe` Just (Refused NulInString)

  it "parses a URL into curl's form, with its flags" $ liftIO $ do
    u <- parse 0 "HTTP://example.com/a/../b"
    render u `shouldBe` "http://example.com/b"
    guessed <- parse (fromIntegral U.cURLU_GUESS_SCHEME) "example.com"
    render guessed `shouldBe` "http://example.com/"
    r <- try (parse 0 "example.com")
    codeOf r `shouldBe` Just (URLCode U.CURLUE_BAD_SCHEME)

  it "copies a handle, which then changes on its own" $ liftIO $ do
    (copied, original) <- withURL full $ \h -> do
      copied <- withCopy h $ \c -> setPart c CURLUPART_PATH "/c" 0 >> getPart c CURLUPART_URL 0
      (copied,) <$> getPart h CURLUPART_URL 0
    (copied, original)
      `shouldBe` ("http://user:pw@example.com:8080/c?x=1#f", "http://user:pw@example.com:8080/a/b?x=1#f")

  it "escapes and unescapes every byte" $ liftIO $ do
    let bytes = BS.pack [0 .. 255]
    unescape (escape bytes) `shouldBe` bytes
    escape "a b/\195\169" `shouldBe` "a%20b%2F%C3%A9"
  it "escapes and unescapes nothing as nothing" $ liftIO $ do
    escape "" `shouldBe` ""
    unescape "" `shouldBe` ""
    escape (BS.drop 3 "abc") `shouldBe` ""
