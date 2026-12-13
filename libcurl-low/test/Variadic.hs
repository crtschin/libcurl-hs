{-# LANGUAGE DataKinds #-}
{-# LANGUAGE LambdaCase #-}
{-# LANGUAGE OverloadedRecordDot #-}
{-# LANGUAGE PatternSynonyms #-}

module Variadic (tests) where

import Control.Exception (bracket)
import Control.Monad.IO.Class (liftIO)
import Curl.Low.OptionInfo
import Curl.Low.Variadic
import Curl.Low.Variadic.Internal
import Foreign.C.String (peekCString, withCString)
import Foreign.Marshal.Alloc (alloca)
import Foreign.Ptr (Ptr, castPtr)
import Foreign.Storable (peek)
import Generated.Curl.Curl
import Generated.Curl.Easy.Unsafe (curl_easy_cleanup, curl_easy_init)
import Generated.Curl.Multi (pattern CURLM_OK)
import Generated.Curl.Multi.Unsafe (curl_multi_cleanup, curl_multi_init)
import HsBindgen.Runtime.CEnum (isDeclared)
import Test.Sandwich
import Prelude

shouldReturn :: (Eq a, Show a) => IO a -> a -> IO ()
shouldReturn act expected = act >>= (`shouldBe` expected)

kindOf :: Curl_easytype -> Maybe OptionKind
kindOf = \case
  CURLOT_LONG -> Just KLong
  CURLOT_VALUES -> Just KLong
  CURLOT_OFF_T -> Just KOffT
  CURLOT_OBJECT -> Just KObject
  CURLOT_STRING -> Just KString
  CURLOT_SLIST -> Just KSlist
  CURLOT_CBPTR -> Just KCallbackData
  CURLOT_BLOB -> Just KBlob
  CURLOT_FUNCTION -> Just KCallback
  _ -> Nothing

withEasy :: (Ptr CURL -> IO a) -> IO a
withEasy = bracket curl_easy_init curl_easy_cleanup

tests :: TopSpec
tests = describe "Variadic" $ do
  it "the option table agrees with curl's metadata" $ liftIO $ do
    let mismatches =
          [ (o.name, kindOf o.kind, easyKind o.option)
          | o <- options
          , not o.alias
          , isDeclared o.option
          , easyKind o.option /= kindOf o.kind
          ]
    mismatches `shouldBe` []

  it "a pointer option round-trips through its info" $ liftIO $ withEasy $ \h ->
    withCString "private" $ \s -> do
      curl_easy_setopt @"CURLOPT_PRIVATE" h (castPtr s) `shouldReturn` CURLE_OK
      out <- alloca $ \p -> do
        curl_easy_getinfo @"CURLINFO_PRIVATE" h p `shouldReturn` CURLE_OK
        peekCString =<< peek p
      out `shouldBe` "private"

  it "a long option takes a CLong" $ liftIO $ withEasy $ \h ->
    curl_easy_setopt @"CURLOPT_TIMEOUT" h 30 `shouldReturn` CURLE_OK

  it "an off_t option takes a Curl_off_t" $ liftIO $ withEasy $ \h ->
    curl_easy_setopt @"CURLOPT_MAXFILESIZE_LARGE" h 1024 `shouldReturn` CURLE_OK

  it "the certificate info takes a certinfo pointer" $ liftIO $ withEasy $ \h ->
    alloca $ \p ->
      curl_easy_getinfo @"CURLINFO_CERTINFO" h (p :: Ptr (Ptr Curl_certinfo))
        `shouldReturn` CURLE_OK

  it "a long info reads back before a transfer" $ liftIO $ withEasy $ \h ->
    alloca $ \p -> do
      curl_easy_getinfo @"CURLINFO_RESPONSE_CODE" h p `shouldReturn` CURLE_OK
      peek p `shouldReturn` 0

  it "a multi option takes a CLong" $ liftIO $ do
    m <- curl_multi_init
    curl_multi_setopt @"CURLMOPT_MAXCONNECTS" m 8 `shouldReturn` CURLM_OK
    _ <- curl_multi_cleanup m
    pure ()
