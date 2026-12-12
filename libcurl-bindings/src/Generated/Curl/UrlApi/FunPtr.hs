{-# LANGUAGE ForeignFunctionInterface #-}
{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE TemplateHaskell #-}
{-# OPTIONS_HADDOCK prune #-}

module Generated.Curl.UrlApi.FunPtr
    ( Generated.Curl.UrlApi.FunPtr.curl_url
    , Generated.Curl.UrlApi.FunPtr.curl_url_cleanup
    , Generated.Curl.UrlApi.FunPtr.curl_url_dup
    , Generated.Curl.UrlApi.FunPtr.curl_url_get
    , Generated.Curl.UrlApi.FunPtr.curl_url_set
    , Generated.Curl.UrlApi.FunPtr.curl_url_strerror
    )
  where

import qualified HsBindgen.Runtime.PtrConst as PtrConst
import qualified HsBindgen.Runtime.Support as BG
import qualified HsBindgen.Runtime.Support.CAPI
import Generated.Curl.UrlApi
import Prelude (IO, fmap)

$(HsBindgen.Runtime.Support.CAPI.addCSource (HsBindgen.Runtime.Support.CAPI.unlines
  [ "#include <curl/curl.h>"
  , "/* org_libcurlbindgen_curl_Generated.Curl.UrlApi_get_curl_url */"
  , "__attribute__ ((const))"
  , "CURLU *(*hs_bindgen_2c60060bdda0187f (void)) (void)"
  , "{"
  , "  return &curl_url;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.UrlApi_get_curl_url_cleanup */"
  , "__attribute__ ((const))"
  , "void (*hs_bindgen_27377545e7d56c46 (void)) ("
  , "  CURLU *arg1"
  , ")"
  , "{"
  , "  return &curl_url_cleanup;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.UrlApi_get_curl_url_dup */"
  , "__attribute__ ((const))"
  , "CURLU *(*hs_bindgen_697a822b37ba0f92 (void)) ("
  , "  CURLU const *arg1"
  , ")"
  , "{"
  , "  return &curl_url_dup;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.UrlApi_get_curl_url_get */"
  , "__attribute__ ((const))"
  , "CURLUcode (*hs_bindgen_318dae6cc4fd0c67 (void)) ("
  , "  CURLU const *arg1,"
  , "  CURLUPart arg2,"
  , "  char **arg3,"
  , "  unsigned int arg4"
  , ")"
  , "{"
  , "  return &curl_url_get;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.UrlApi_get_curl_url_set */"
  , "__attribute__ ((const))"
  , "CURLUcode (*hs_bindgen_7f0de6b2b6f148b3 (void)) ("
  , "  CURLU *arg1,"
  , "  CURLUPart arg2,"
  , "  char const *arg3,"
  , "  unsigned int arg4"
  , ")"
  , "{"
  , "  return &curl_url_set;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.UrlApi_get_curl_url_strerror */"
  , "__attribute__ ((const))"
  , "char const *(*hs_bindgen_a8388485679993e8 (void)) ("
  , "  CURLUcode arg1"
  , ")"
  , "{"
  , "  return &curl_url_strerror;"
  , "}"
  ]))

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.UrlApi_get_curl_url@
foreign import ccall unsafe "hs_bindgen_2c60060bdda0187f" hs_bindgen_2c60060bdda0187f_base ::
     IO (BG.FunPtr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.UrlApi_get_curl_url@
hs_bindgen_2c60060bdda0187f :: IO (BG.FunPtr (IO (BG.Ptr CURLU)))
hs_bindgen_2c60060bdda0187f =
  fmap BG.fromFFIType hs_bindgen_2c60060bdda0187f_base

{-# NOINLINE curl_url #-}
{-| __C declaration:__ @curl_url@

    __defined at:__ @urlapi.h 113:20@

    __exported by:__ @curl\/curl.h@
-}
curl_url :: BG.FunPtr (IO (BG.Ptr CURLU))
curl_url =
  BG.unsafePerformIO hs_bindgen_2c60060bdda0187f

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.UrlApi_get_curl_url_cleanup@
foreign import ccall unsafe "hs_bindgen_27377545e7d56c46" hs_bindgen_27377545e7d56c46_base ::
     IO (BG.FunPtr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.UrlApi_get_curl_url_cleanup@
hs_bindgen_27377545e7d56c46 :: IO (BG.FunPtr (BG.Ptr CURLU -> IO ()))
hs_bindgen_27377545e7d56c46 =
  fmap BG.fromFFIType hs_bindgen_27377545e7d56c46_base

{-# NOINLINE curl_url_cleanup #-}
{-| __C declaration:__ @curl_url_cleanup@

    __defined at:__ @urlapi.h 120:18@

    __exported by:__ @curl\/curl.h@
-}
curl_url_cleanup :: BG.FunPtr (BG.Ptr CURLU -> IO ())
curl_url_cleanup =
  BG.unsafePerformIO hs_bindgen_27377545e7d56c46

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.UrlApi_get_curl_url_dup@
foreign import ccall unsafe "hs_bindgen_697a822b37ba0f92" hs_bindgen_697a822b37ba0f92_base ::
     IO (BG.FunPtr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.UrlApi_get_curl_url_dup@
hs_bindgen_697a822b37ba0f92 :: IO (BG.FunPtr (PtrConst.PtrConst CURLU -> IO (BG.Ptr CURLU)))
hs_bindgen_697a822b37ba0f92 =
  fmap BG.fromFFIType hs_bindgen_697a822b37ba0f92_base

{-# NOINLINE curl_url_dup #-}
{-| __C declaration:__ @curl_url_dup@

    __defined at:__ @urlapi.h 126:20@

    __exported by:__ @curl\/curl.h@
-}
curl_url_dup :: BG.FunPtr (PtrConst.PtrConst CURLU -> IO (BG.Ptr CURLU))
curl_url_dup =
  BG.unsafePerformIO hs_bindgen_697a822b37ba0f92

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.UrlApi_get_curl_url_get@
foreign import ccall unsafe "hs_bindgen_318dae6cc4fd0c67" hs_bindgen_318dae6cc4fd0c67_base ::
     IO (BG.FunPtr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.UrlApi_get_curl_url_get@
hs_bindgen_318dae6cc4fd0c67 :: IO (BG.FunPtr (PtrConst.PtrConst CURLU -> CURLUPart -> BG.Ptr (BG.Ptr BG.CChar) -> BG.CUInt -> IO CURLUcode))
hs_bindgen_318dae6cc4fd0c67 =
  fmap BG.fromFFIType hs_bindgen_318dae6cc4fd0c67_base

{-# NOINLINE curl_url_get #-}
{-| __C declaration:__ @curl_url_get@

    __defined at:__ @urlapi.h 133:23@

    __exported by:__ @curl\/curl.h@
-}
curl_url_get :: BG.FunPtr (PtrConst.PtrConst CURLU -> CURLUPart -> BG.Ptr (BG.Ptr BG.CChar) -> BG.CUInt -> IO CURLUcode)
curl_url_get =
  BG.unsafePerformIO hs_bindgen_318dae6cc4fd0c67

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.UrlApi_get_curl_url_set@
foreign import ccall unsafe "hs_bindgen_7f0de6b2b6f148b3" hs_bindgen_7f0de6b2b6f148b3_base ::
     IO (BG.FunPtr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.UrlApi_get_curl_url_set@
hs_bindgen_7f0de6b2b6f148b3 :: IO (BG.FunPtr (BG.Ptr CURLU -> CURLUPart -> PtrConst.PtrConst BG.CChar -> BG.CUInt -> IO CURLUcode))
hs_bindgen_7f0de6b2b6f148b3 =
  fmap BG.fromFFIType hs_bindgen_7f0de6b2b6f148b3_base

{-# NOINLINE curl_url_set #-}
{-| __C declaration:__ @curl_url_set@

    __defined at:__ @urlapi.h 141:23@

    __exported by:__ @curl\/curl.h@
-}
curl_url_set :: BG.FunPtr (BG.Ptr CURLU -> CURLUPart -> PtrConst.PtrConst BG.CChar -> BG.CUInt -> IO CURLUcode)
curl_url_set =
  BG.unsafePerformIO hs_bindgen_7f0de6b2b6f148b3

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.UrlApi_get_curl_url_strerror@
foreign import ccall unsafe "hs_bindgen_a8388485679993e8" hs_bindgen_a8388485679993e8_base ::
     IO (BG.FunPtr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.UrlApi_get_curl_url_strerror@
hs_bindgen_a8388485679993e8 :: IO (BG.FunPtr (CURLUcode -> IO (PtrConst.PtrConst BG.CChar)))
hs_bindgen_a8388485679993e8 =
  fmap BG.fromFFIType hs_bindgen_a8388485679993e8_base

{-# NOINLINE curl_url_strerror #-}
{-| __C declaration:__ @curl_url_strerror@

    __defined at:__ @urlapi.h 149:25@

    __exported by:__ @curl\/curl.h@
-}
curl_url_strerror :: BG.FunPtr (CURLUcode -> IO (PtrConst.PtrConst BG.CChar))
curl_url_strerror =
  BG.unsafePerformIO hs_bindgen_a8388485679993e8
