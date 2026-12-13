module Errors (tests) where

import Control.Exception (bracket, try)
import Control.Monad.IO.Class (liftIO)
import Curl.Low.Easy
import Curl.Low.Error
import Curl.Low.Marshal
import Data.Text qualified as Text
import Foreign.Ptr (Ptr, nullPtr)
import Generated.Curl.Curl qualified as C
import Generated.Curl.Multi qualified as M
import Generated.Curl.UrlApi qualified as U
import Test.Sandwich

tests :: TopSpec
tests = describe "Errors" $ do
  let failed :: IO () -> IO (Maybe CurlError)
      failed act = either Just (const Nothing) <$> try act
      withEasy = bracket newEasy releaseEasy

  it "refuses a NUL in a string, naming the option" $ liftIO $ withEasy $ \e -> do
    r <- failed (setOption "CURLOPT_USERAGENT" textIn "a\NULb" e)
    fmap (\x -> (x.code, x.option)) r `shouldBe` Just (Refused NulInString, Just "CURLOPT_USERAGENT")

  it "refuses a number that a long cannot hold" $ liftIO $ withEasy $ \e -> do
    r <- failed (setOption "CURLOPT_TIMEOUT" long (2 ^ (70 :: Int) :: Integer) e)
    fmap (.code) r `shouldBe` Just (Refused NumberOutOfRange)

  it "refuses an arena that was freed" $ liftIO $ withEasy $ \e -> do
    a <- newArena
    freeArena a
    r <- failed (withLive e (setOptionIn "CURLOPT_HTTPHEADER" slistIn ["A: b"] a))
    fmap (\x -> (x.code, x.option)) r `shouldBe` Just (Refused Released, Just "CURLOPT_HTTPHEADER")

  it "passes an OK code of every API" $ liftIO $ do
    r <-
      mapM
        failed
        [ checkCode "f" C.CURLE_OK
        , checkMulti "f" M.CURLM_OK
        , checkShare "f" C.CURLSHE_OK
        , checkURL "f" U.CURLUE_OK
        ]
    r `shouldBe` replicate 4 Nothing

  it "throws another code with the API's message and the call's name" $ liftIO $ do
    r <-
      mapM
        failed
        [ checkCode "easy" C.CURLE_COULDNT_CONNECT
        , checkMulti "multi" M.CURLM_BAD_HANDLE
        , checkShare "share" C.CURLSHE_BAD_OPTION
        , checkURL "url" U.CURLUE_BAD_PORT_NUMBER
        ]
    map (fmap (.code)) r
      `shouldBe` map
        Just
        [ EasyCode C.CURLE_COULDNT_CONNECT
        , MultiCode M.CURLM_BAD_HANDLE
        , ShareCode C.CURLSHE_BAD_OPTION
        , URLCode U.CURLUE_BAD_PORT_NUMBER
        ]
    map (fmap (\x -> fst (Text.breakOn ": " x.message))) r
      `shouldBe` map Just ["easy", "multi", "share", "url"]
    all (maybe False (\x -> Text.length (snd (Text.breakOn ": " x.message)) > 2)) r `shouldBe` True

  it "fails a constructor that returned NULL" $ liftIO $ do
    r <- failed (() <$ checkNonNull C.CURLE_OUT_OF_MEMORY "curl_thing" (pure (nullPtr :: Ptr ())))
    fmap (\x -> (x.code, x.message)) r
      `shouldBe` Just (EasyCode C.CURLE_OUT_OF_MEMORY, "curl_thing: returned NULL")
