{-# LANGUAGE ForeignFunctionInterface #-}
{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE TemplateHaskell #-}
{-# OPTIONS_HADDOCK prune #-}

module Generated.Curl.UrlApi.Safe
    ( Generated.Curl.UrlApi.Safe.curl_url
    , Generated.Curl.UrlApi.Safe.curl_url_cleanup
    , Generated.Curl.UrlApi.Safe.curl_url_dup
    , Generated.Curl.UrlApi.Safe.curl_url_get
    , Generated.Curl.UrlApi.Safe.curl_url_set
    , Generated.Curl.UrlApi.Safe.curl_url_strerror
    )
  where

import qualified HsBindgen.Runtime.PtrConst as PtrConst
import qualified HsBindgen.Runtime.Support as BG
import qualified HsBindgen.Runtime.Support.CAPI
import Generated.Curl.UrlApi
import Prelude (IO, fmap)

$(HsBindgen.Runtime.Support.CAPI.addCSource (HsBindgen.Runtime.Support.CAPI.unlines
  [ "#include <curl/curl.h>"
  , "CURLU *hs_bindgen_79b7015ce7bc5ae8 (void)"
  , "{"
  , "  return (curl_url)();"
  , "}"
  , "void hs_bindgen_d1728c901c7ea1a6 ("
  , "  CURLU *arg1"
  , ")"
  , "{"
  , "  (curl_url_cleanup)(arg1);"
  , "}"
  , "CURLU *hs_bindgen_6458e9fc539f35b8 ("
  , "  CURLU const *arg1"
  , ")"
  , "{"
  , "  return (curl_url_dup)(arg1);"
  , "}"
  , "CURLUcode hs_bindgen_d5a959270e19e009 ("
  , "  CURLU const *arg1,"
  , "  CURLUPart arg2,"
  , "  char **arg3,"
  , "  unsigned int arg4"
  , ")"
  , "{"
  , "  return (curl_url_get)(arg1, arg2, arg3, arg4);"
  , "}"
  , "CURLUcode hs_bindgen_58724d41e685cfe9 ("
  , "  CURLU *arg1,"
  , "  CURLUPart arg2,"
  , "  char const *arg3,"
  , "  unsigned int arg4"
  , ")"
  , "{"
  , "  return (curl_url_set)(arg1, arg2, arg3, arg4);"
  , "}"
  , "char const *hs_bindgen_fea6b3cee36b3555 ("
  , "  CURLUcode arg1"
  , ")"
  , "{"
  , "  return (curl_url_strerror)(arg1);"
  , "}"
  ]))

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.UrlApi_Safe_curl_url@
foreign import ccall safe "hs_bindgen_79b7015ce7bc5ae8" hs_bindgen_79b7015ce7bc5ae8_base ::
     IO (BG.Ptr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.UrlApi_Safe_curl_url@
hs_bindgen_79b7015ce7bc5ae8 :: IO (BG.Ptr CURLU)
hs_bindgen_79b7015ce7bc5ae8 =
  fmap BG.fromFFIType hs_bindgen_79b7015ce7bc5ae8_base

{-| __C declaration:__ @curl_url@

    __defined at:__ @urlapi.h 113:20@

    __exported by:__ @curl\/curl.h@
-}
curl_url :: IO (BG.Ptr CURLU)
curl_url = hs_bindgen_79b7015ce7bc5ae8

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.UrlApi_Safe_curl_url_cleanup@
foreign import ccall safe "hs_bindgen_d1728c901c7ea1a6" hs_bindgen_d1728c901c7ea1a6_base ::
     BG.Ptr BG.Void
  -> IO ()

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.UrlApi_Safe_curl_url_cleanup@
hs_bindgen_d1728c901c7ea1a6 ::
     BG.Ptr CURLU
  -> IO ()
hs_bindgen_d1728c901c7ea1a6 =
  \x0 ->
    hs_bindgen_d1728c901c7ea1a6_base (BG.toFFIType x0)

{-| __C declaration:__ @curl_url_cleanup@

    __defined at:__ @urlapi.h 120:18@

    __exported by:__ @curl\/curl.h@
-}
curl_url_cleanup ::
     BG.Ptr CURLU
     -- ^ __C declaration:__ @handle@
  -> IO ()
curl_url_cleanup = hs_bindgen_d1728c901c7ea1a6

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.UrlApi_Safe_curl_url_dup@
foreign import ccall safe "hs_bindgen_6458e9fc539f35b8" hs_bindgen_6458e9fc539f35b8_base ::
     BG.Ptr BG.Void
  -> IO (BG.Ptr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.UrlApi_Safe_curl_url_dup@
hs_bindgen_6458e9fc539f35b8 ::
     PtrConst.PtrConst CURLU
  -> IO (BG.Ptr CURLU)
hs_bindgen_6458e9fc539f35b8 =
  \x0 ->
    fmap BG.fromFFIType (hs_bindgen_6458e9fc539f35b8_base (BG.toFFIType x0))

{-| __C declaration:__ @curl_url_dup@

    __defined at:__ @urlapi.h 126:20@

    __exported by:__ @curl\/curl.h@
-}
curl_url_dup ::
     PtrConst.PtrConst CURLU
     -- ^ __C declaration:__ @in@
  -> IO (BG.Ptr CURLU)
curl_url_dup = hs_bindgen_6458e9fc539f35b8

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.UrlApi_Safe_curl_url_get@
foreign import ccall safe "hs_bindgen_d5a959270e19e009" hs_bindgen_d5a959270e19e009_base ::
     BG.Ptr BG.Void
  -> BG.CUInt
  -> BG.Ptr BG.Void
  -> BG.CUInt
  -> IO BG.CUInt

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.UrlApi_Safe_curl_url_get@
hs_bindgen_d5a959270e19e009 ::
     PtrConst.PtrConst CURLU
  -> CURLUPart
  -> BG.Ptr (BG.Ptr BG.CChar)
  -> BG.CUInt
  -> IO CURLUcode
hs_bindgen_d5a959270e19e009 =
  \x0 ->
    \x1 ->
      \x2 ->
        \x3 ->
          fmap BG.fromFFIType (hs_bindgen_d5a959270e19e009_base (BG.toFFIType x0) (BG.toFFIType x1) (BG.toFFIType x2) (BG.toFFIType x3))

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
curl_url_get = hs_bindgen_d5a959270e19e009

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.UrlApi_Safe_curl_url_set@
foreign import ccall safe "hs_bindgen_58724d41e685cfe9" hs_bindgen_58724d41e685cfe9_base ::
     BG.Ptr BG.Void
  -> BG.CUInt
  -> BG.Ptr BG.Void
  -> BG.CUInt
  -> IO BG.CUInt

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.UrlApi_Safe_curl_url_set@
hs_bindgen_58724d41e685cfe9 ::
     BG.Ptr CURLU
  -> CURLUPart
  -> PtrConst.PtrConst BG.CChar
  -> BG.CUInt
  -> IO CURLUcode
hs_bindgen_58724d41e685cfe9 =
  \x0 ->
    \x1 ->
      \x2 ->
        \x3 ->
          fmap BG.fromFFIType (hs_bindgen_58724d41e685cfe9_base (BG.toFFIType x0) (BG.toFFIType x1) (BG.toFFIType x2) (BG.toFFIType x3))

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
curl_url_set = hs_bindgen_58724d41e685cfe9

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.UrlApi_Safe_curl_url_strerror@
foreign import ccall safe "hs_bindgen_fea6b3cee36b3555" hs_bindgen_fea6b3cee36b3555_base ::
     BG.CUInt
  -> IO (BG.Ptr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.UrlApi_Safe_curl_url_strerror@
hs_bindgen_fea6b3cee36b3555 ::
     CURLUcode
  -> IO (PtrConst.PtrConst BG.CChar)
hs_bindgen_fea6b3cee36b3555 =
  \x0 ->
    fmap BG.fromFFIType (hs_bindgen_fea6b3cee36b3555_base (BG.toFFIType x0))

{-| __C declaration:__ @curl_url_strerror@

    __defined at:__ @urlapi.h 149:25@

    __exported by:__ @curl\/curl.h@
-}
curl_url_strerror ::
     CURLUcode
     -- ^ __C declaration:__ @error@
  -> IO (PtrConst.PtrConst BG.CChar)
curl_url_strerror = hs_bindgen_fea6b3cee36b3555
