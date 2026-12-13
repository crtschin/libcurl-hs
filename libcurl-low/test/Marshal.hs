module Marshal (tests) where

import Control.Exception (bracket, try)
import Control.Monad.IO.Class (liftIO)
import Curl.Low.Easy
import Curl.Low.Error
import Curl.Low.Marshal
import Data.ByteString (ByteString)
import Data.ByteString qualified as BS
import Foreign (nullPtr, peek)
import Foreign.Ptr (Ptr)
import Generated.Curl.Curl qualified as C
import Generated.Curl.Curl.Unsafe qualified as Unsafe
import Test.Sandwich

tests :: TopSpec
tests = describe "Marshal" $ do
  it "builds a string list in order" $ liftIO $ do
    items <- bracket (appendSlist nullPtr ["a", "", "c: d"]) Unsafe.curl_slist_free_all readSlist
    items `shouldBe` ["a", "", "c: d"]

  it "builds the empty list as NULL" $ liftIO $ do
    p <- appendSlist nullPtr []
    p `shouldBe` nullPtr

  it "refuses a NUL inside an item, naming the option" $
    liftIO $
      bracket newEasy releaseEasy $ \e -> do
        r <- try @CurlError (setOption "CURLOPT_HTTPHEADER" slistIn ["X: a", "Y: b\NULc"] e)
        either (\x -> Just (x.code, x.option)) (const Nothing) r
          `shouldBe` Just (Refused NulInString, Just "CURLOPT_HTTPHEADER")

readSlist :: Ptr C.Curl_slist -> IO [ByteString]
readSlist p
  | p == nullPtr = pure []
  | otherwise = do
      node <- peek p
      (:) <$> BS.packCString node.curl_slist_data <*> readSlist node.curl_slist_next
