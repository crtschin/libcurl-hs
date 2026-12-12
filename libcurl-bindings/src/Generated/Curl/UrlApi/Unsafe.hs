{-# LANGUAGE ForeignFunctionInterface #-}
{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE TemplateHaskell #-}
{-# OPTIONS_HADDOCK prune #-}

module Generated.Curl.UrlApi.Unsafe
    ( Generated.Curl.UrlApi.Unsafe.curl_url
    , Generated.Curl.UrlApi.Unsafe.curl_url_cleanup
    , Generated.Curl.UrlApi.Unsafe.curl_url_dup
    , Generated.Curl.UrlApi.Unsafe.curl_url_get
    , Generated.Curl.UrlApi.Unsafe.curl_url_set
    , Generated.Curl.UrlApi.Unsafe.curl_url_strerror
    )
  where

import qualified HsBindgen.Runtime.PtrConst as PtrConst
import qualified HsBindgen.Runtime.Support as BG
import qualified HsBindgen.Runtime.Support.CAPI
import Generated.Curl.UrlApi
import Prelude (IO, fmap)

$(HsBindgen.Runtime.Support.CAPI.addCSource (HsBindgen.Runtime.Support.CAPI.unlines
  [ "#include <curl/curl.h>"
  , "CURLU *hs_bindgen_b439cdffc3595934 (void)"
  , "{"
  , "  return (curl_url)();"
  , "}"
  , "void hs_bindgen_ca4b745bde112a96 ("
  , "  CURLU *arg1"
  , ")"
  , "{"
  , "  (curl_url_cleanup)(arg1);"
  , "}"
  , "CURLU *hs_bindgen_6811fb0f6f6bcf6c ("
  , "  CURLU const *arg1"
  , ")"
  , "{"
  , "  return (curl_url_dup)(arg1);"
  , "}"
  , "CURLUcode hs_bindgen_c5eeb43e02896e02 ("
  , "  CURLU const *arg1,"
  , "  CURLUPart arg2,"
  , "  char **arg3,"
  , "  unsigned int arg4"
  , ")"
  , "{"
  , "  return (curl_url_get)(arg1, arg2, arg3, arg4);"
  , "}"
  , "CURLUcode hs_bindgen_85dd3e5ec2e180e5 ("
  , "  CURLU *arg1,"
  , "  CURLUPart arg2,"
  , "  char const *arg3,"
  , "  unsigned int arg4"
  , ")"
  , "{"
  , "  return (curl_url_set)(arg1, arg2, arg3, arg4);"
  , "}"
  , "char const *hs_bindgen_59b8d8001dd0cb78 ("
  , "  CURLUcode arg1"
  , ")"
  , "{"
  , "  return (curl_url_strerror)(arg1);"
  , "}"
  ]))

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.UrlApi_Unsafe_curl_url@
foreign import ccall unsafe "hs_bindgen_b439cdffc3595934" hs_bindgen_b439cdffc3595934_base ::
     IO (BG.Ptr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.UrlApi_Unsafe_curl_url@
hs_bindgen_b439cdffc3595934 :: IO (BG.Ptr CURLU)
hs_bindgen_b439cdffc3595934 =
  fmap BG.fromFFIType hs_bindgen_b439cdffc3595934_base

{-| __C declaration:__ @curl_url@

    __defined at:__ @urlapi.h 113:20@

    __exported by:__ @curl\/curl.h@
-}
curl_url :: IO (BG.Ptr CURLU)
curl_url = hs_bindgen_b439cdffc3595934

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.UrlApi_Unsafe_curl_url_cleanup@
foreign import ccall unsafe "hs_bindgen_ca4b745bde112a96" hs_bindgen_ca4b745bde112a96_base ::
     BG.Ptr BG.Void
  -> IO ()

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.UrlApi_Unsafe_curl_url_cleanup@
hs_bindgen_ca4b745bde112a96 ::
     BG.Ptr CURLU
  -> IO ()
hs_bindgen_ca4b745bde112a96 =
  \x0 ->
    hs_bindgen_ca4b745bde112a96_base (BG.toFFIType x0)

{-| __C declaration:__ @curl_url_cleanup@

    __defined at:__ @urlapi.h 120:18@

    __exported by:__ @curl\/curl.h@
-}
curl_url_cleanup ::
     BG.Ptr CURLU
     -- ^ __C declaration:__ @handle@
  -> IO ()
curl_url_cleanup = hs_bindgen_ca4b745bde112a96

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.UrlApi_Unsafe_curl_url_dup@
foreign import ccall unsafe "hs_bindgen_6811fb0f6f6bcf6c" hs_bindgen_6811fb0f6f6bcf6c_base ::
     BG.Ptr BG.Void
  -> IO (BG.Ptr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.UrlApi_Unsafe_curl_url_dup@
hs_bindgen_6811fb0f6f6bcf6c ::
     PtrConst.PtrConst CURLU
  -> IO (BG.Ptr CURLU)
hs_bindgen_6811fb0f6f6bcf6c =
  \x0 ->
    fmap BG.fromFFIType (hs_bindgen_6811fb0f6f6bcf6c_base (BG.toFFIType x0))

{-| __C declaration:__ @curl_url_dup@

    __defined at:__ @urlapi.h 126:20@

    __exported by:__ @curl\/curl.h@
-}
curl_url_dup ::
     PtrConst.PtrConst CURLU
     -- ^ __C declaration:__ @in@
  -> IO (BG.Ptr CURLU)
curl_url_dup = hs_bindgen_6811fb0f6f6bcf6c

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.UrlApi_Unsafe_curl_url_get@
foreign import ccall unsafe "hs_bindgen_c5eeb43e02896e02" hs_bindgen_c5eeb43e02896e02_base ::
     BG.Ptr BG.Void
  -> BG.CUInt
  -> BG.Ptr BG.Void
  -> BG.CUInt
  -> IO BG.CUInt

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.UrlApi_Unsafe_curl_url_get@
hs_bindgen_c5eeb43e02896e02 ::
     PtrConst.PtrConst CURLU
  -> CURLUPart
  -> BG.Ptr (BG.Ptr BG.CChar)
  -> BG.CUInt
  -> IO CURLUcode
hs_bindgen_c5eeb43e02896e02 =
  \x0 ->
    \x1 ->
      \x2 ->
        \x3 ->
          fmap BG.fromFFIType (hs_bindgen_c5eeb43e02896e02_base (BG.toFFIType x0) (BG.toFFIType x1) (BG.toFFIType x2) (BG.toFFIType x3))

{-| __C declaration:__ @curl_url_get@

    __defined at:__ @urlapi.h 133:23@

    __exported by:__ @curl\/curl.h@
-}
curl_url_get ::
     PtrConst.PtrConst CURLU
     -- ^ __C declaration:__ @handle@
  -> CURLUPart
     -- ^ __C declaration:__ @what@
  -> BG.Ptr (BG.Ptr BG.CChar)
     -- ^ __C declaration:__ @part@
  -> BG.CUInt
     -- ^ __C declaration:__ @flags@
  -> IO CURLUcode
curl_url_get = hs_bindgen_c5eeb43e02896e02

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.UrlApi_Unsafe_curl_url_set@
foreign import ccall unsafe "hs_bindgen_85dd3e5ec2e180e5" hs_bindgen_85dd3e5ec2e180e5_base ::
     BG.Ptr BG.Void
  -> BG.CUInt
  -> BG.Ptr BG.Void
  -> BG.CUInt
  -> IO BG.CUInt

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.UrlApi_Unsafe_curl_url_set@
hs_bindgen_85dd3e5ec2e180e5 ::
     BG.Ptr CURLU
  -> CURLUPart
  -> PtrConst.PtrConst BG.CChar
  -> BG.CUInt
  -> IO CURLUcode
hs_bindgen_85dd3e5ec2e180e5 =
  \x0 ->
    \x1 ->
      \x2 ->
        \x3 ->
          fmap BG.fromFFIType (hs_bindgen_85dd3e5ec2e180e5_base (BG.toFFIType x0) (BG.toFFIType x1) (BG.toFFIType x2) (BG.toFFIType x3))

{-| __C declaration:__ @curl_url_set@

    __defined at:__ @urlapi.h 141:23@

    __exported by:__ @curl\/curl.h@
-}
curl_url_set ::
     BG.Ptr CURLU
     -- ^ __C declaration:__ @handle@
  -> CURLUPart
     -- ^ __C declaration:__ @what@
  -> PtrConst.PtrConst BG.CChar
     -- ^ __C declaration:__ @part@
  -> BG.CUInt
     -- ^ __C declaration:__ @flags@
  -> IO CURLUcode
curl_url_set = hs_bindgen_85dd3e5ec2e180e5

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.UrlApi_Unsafe_curl_url_strerror@
foreign import ccall unsafe "hs_bindgen_59b8d8001dd0cb78" hs_bindgen_59b8d8001dd0cb78_base ::
     BG.CUInt
  -> IO (BG.Ptr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.UrlApi_Unsafe_curl_url_strerror@
hs_bindgen_59b8d8001dd0cb78 ::
     CURLUcode
  -> IO (PtrConst.PtrConst BG.CChar)
hs_bindgen_59b8d8001dd0cb78 =
  \x0 ->
    fmap BG.fromFFIType (hs_bindgen_59b8d8001dd0cb78_base (BG.toFFIType x0))

{-| __C declaration:__ @curl_url_strerror@

    __defined at:__ @urlapi.h 149:25@

    __exported by:__ @curl\/curl.h@
-}
curl_url_strerror ::
     CURLUcode
     -- ^ __C declaration:__ @error@
  -> IO (PtrConst.PtrConst BG.CChar)
curl_url_strerror = hs_bindgen_59b8d8001dd0cb78
