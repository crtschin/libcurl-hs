{-# LANGUAGE ForeignFunctionInterface #-}
{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE TemplateHaskell #-}
{-# OPTIONS_HADDOCK prune #-}

module Generated.Curl.Options.Unsafe
    ( Generated.Curl.Options.Unsafe.curl_easy_option_by_name
    , Generated.Curl.Options.Unsafe.curl_easy_option_next
    , Generated.Curl.Options.Unsafe.curl_easy_option_by_id
    )
  where

import qualified Generated.Curl.Curl
import qualified HsBindgen.Runtime.PtrConst as PtrConst
import qualified HsBindgen.Runtime.Support
import qualified HsBindgen.Runtime.Support as BG
import qualified HsBindgen.Runtime.Support.CAPI
import Generated.Curl.Options
import Prelude (IO, fmap)

$(HsBindgen.Runtime.Support.CAPI.addCSource (HsBindgen.Runtime.Support.CAPI.unlines
  [ "#include <curl/curl.h>"
  , "struct curl_easyoption const *hs_bindgen_e7bc8e7663892933 ("
  , "  char const *arg1"
  , ")"
  , "{"
  , "  return (curl_easy_option_by_name)(arg1);"
  , "}"
  , "struct curl_easyoption const *hs_bindgen_08e6d66eab6068fe ("
  , "  struct curl_easyoption const *arg1"
  , ")"
  , "{"
  , "  return (curl_easy_option_next)(arg1);"
  , "}"
  , "struct curl_easyoption const *hs_bindgen_f6fcdb3a10036353 ("
  , "  CURLoption arg1"
  , ")"
  , "{"
  , "  return (curl_easy_option_by_id)(arg1);"
  , "}"
  ]))

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Options_Unsafe_curl_easy_option_by_name@
foreign import ccall unsafe "hs_bindgen_e7bc8e7663892933" hs_bindgen_e7bc8e7663892933_base ::
     BG.Ptr BG.Void
  -> IO (BG.Ptr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Options_Unsafe_curl_easy_option_by_name@
hs_bindgen_e7bc8e7663892933 ::
     PtrConst.PtrConst BG.CChar
  -> IO (PtrConst.PtrConst Curl_easyoption)
hs_bindgen_e7bc8e7663892933 =
  \x0 ->
    fmap BG.fromFFIType (hs_bindgen_e7bc8e7663892933_base (BG.toFFIType x0))

{-| __C declaration:__ @curl_easy_option_by_name@

    __defined at:__ @options.h 59:1@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_option_by_name ::
     PtrConst.PtrConst BG.CChar
     -- ^ __C declaration:__ @name@
  -> IO (PtrConst.PtrConst Curl_easyoption)
curl_easy_option_by_name =
  hs_bindgen_e7bc8e7663892933

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Options_Unsafe_curl_easy_option_next@
foreign import ccall unsafe "hs_bindgen_08e6d66eab6068fe" hs_bindgen_08e6d66eab6068fe_base ::
     BG.Ptr BG.Void
  -> IO (BG.Ptr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Options_Unsafe_curl_easy_option_next@
hs_bindgen_08e6d66eab6068fe ::
     PtrConst.PtrConst Curl_easyoption
  -> IO (PtrConst.PtrConst Curl_easyoption)
hs_bindgen_08e6d66eab6068fe =
  \x0 ->
    fmap BG.fromFFIType (hs_bindgen_08e6d66eab6068fe_base (BG.toFFIType x0))

{-| __C declaration:__ @curl_easy_option_next@

    __defined at:__ @options.h 65:1@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_option_next ::
     PtrConst.PtrConst Curl_easyoption
     -- ^ __C declaration:__ @prev@
  -> IO (PtrConst.PtrConst Curl_easyoption)
curl_easy_option_next = hs_bindgen_08e6d66eab6068fe

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Options_Unsafe_curl_easy_option_by_id@
foreign import ccall unsafe "hs_bindgen_f6fcdb3a10036353" hs_bindgen_f6fcdb3a10036353_base ::
     HsBindgen.Runtime.Support.CUInt
  -> IO (BG.Ptr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Options_Unsafe_curl_easy_option_by_id@
hs_bindgen_f6fcdb3a10036353 ::
     Generated.Curl.Curl.CURLoption
  -> IO (PtrConst.PtrConst Curl_easyoption)
hs_bindgen_f6fcdb3a10036353 =
  \x0 ->
    fmap BG.fromFFIType (hs_bindgen_f6fcdb3a10036353_base (BG.toFFIType x0))

{-| __C declaration:__ @curl_easy_option_by_id@

    __defined at:__ @options.h 62:1@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_option_by_id ::
     Generated.Curl.Curl.CURLoption
     -- ^ __C declaration:__ @id@
  -> IO (PtrConst.PtrConst Curl_easyoption)
curl_easy_option_by_id = hs_bindgen_f6fcdb3a10036353
