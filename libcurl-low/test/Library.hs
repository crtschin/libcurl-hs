module Library (tests) where

import Control.Exception (try)
import Control.Monad.IO.Class (liftIO)
import Curl.Low.Date
import Curl.Low.Easy (newEasy, releaseEasy)
import Curl.Low.Error
import Curl.Low.Library
import Curl.Low.OptionInfo
import Data.List (nub)
import Data.Text qualified as Text
import Data.Time (UTCTime (..), fromGregorian)
import Generated.Curl.Curl qualified as C
import Test.Sandwich

tests :: TopSpec
tests = describe "Library" $ do
  it "reads the version as text and as numbers" $ liftIO $ do
    let (major, minor, patch) = versionInfo.number
    Text.pack (show major <> "." <> show minor <> "." <> show patch)
      `shouldBe` Text.takeWhile (`notElem` ['-', ' ']) versionInfo.version

  it "lists the protocols of this build" $
    liftIO $
      all (`elem` versionInfo.protocols) ["file", "http"] `shouldBe` True

  it "supports exactly the features it lists" $
    liftIO $
      filter supports [minBound .. maxBound] `shouldBe` versionInfo.features

  it "starts curl again after a cleanup" $ liftIO $ do
    globalInit
    globalCleanup
    globalInit
    newEasy >>= releaseEasy

  it "refuses a TLS backend once curl has started" $ liftIO $ do
    globalInit
    r <- try @CurlError (selectTLSBackend "openssl")
    either (Just . (.code)) (const Nothing) r `shouldBe` Just (EasyCode C.CURLE_FAILED_INIT)

  it "reads an HTTP date, and refuses a broken one" $ liftIO $ do
    map
      parseDate
      ["Sun, 06 Nov 1994 08:49:37 GMT", "Sunday, 06-Nov-94 08:49:37 GMT", "Sun Nov  6 08:49:37 1994"]
      `shouldBe` replicate 3 (Just (UTCTime (fromGregorian 1994 11 6) 31777))
    map parseDate ["not a date", "Sun, 06 Nov 1994\NUL08:49:37 GMT"] `shouldBe` [Nothing, Nothing]

  it "looks an option up by name and by number" $ liftIO $ do
    let url = optionByName "url"
    fmap (\o -> (o.name, o.kind, o.alias)) url `shouldBe` Just ("URL", CURLOT_STRING, False)
    fmap (.option) url `shouldBe` Just C.CURLOPT_URL
    fmap (.name) (optionById C.CURLOPT_URL) `shouldBe` Just "URL"
    optionByName "no such option" `shouldBe` Nothing

  it "lists every option once under its own name" $ liftIO $ do
    let own = filter (not . (.alias)) options
    length own `shouldBe` length (nub (map (.option) own))
    any (.alias) options `shouldBe` True
