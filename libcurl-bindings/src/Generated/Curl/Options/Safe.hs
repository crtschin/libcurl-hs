{-# LANGUAGE ForeignFunctionInterface #-}
{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE TemplateHaskell #-}
{-# OPTIONS_HADDOCK prune #-}

module Generated.Curl.Options.Safe
    ( Generated.Curl.Options.Safe.curl_easy_option_by_name
    , Generated.Curl.Options.Safe.curl_easy_option_next
    , Generated.Curl.Options.Safe.curl_easy_option_by_id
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
  , "struct curl_easyoption const *hs_bindgen_240975bf8d56b4a1 ("
  , "  char const *arg1"
  , ")"
  , "{"
  , "  return (curl_easy_option_by_name)(arg1);"
  , "}"
  , "struct curl_easyoption const *hs_bindgen_5c1c6695616a0321 ("
  , "  struct curl_easyoption const *arg1"
  , ")"
  , "{"
  , "  return (curl_easy_option_next)(arg1);"
  , "}"
  , "struct curl_easyoption const *hs_bindgen_e1da4344c37c087c ("
  , "  CURLoption arg1"
  , ")"
  , "{"
  , "  return (curl_easy_option_by_id)(arg1);"
  , "}"
  ]))

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Options_Safe_curl_easy_option_by_name@
foreign import ccall safe "hs_bindgen_240975bf8d56b4a1" hs_bindgen_240975bf8d56b4a1_base ::
     BG.Ptr BG.Void
  -> IO (BG.Ptr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Options_Safe_curl_easy_option_by_name@
hs_bindgen_240975bf8d56b4a1 ::
     PtrConst.PtrConst BG.CChar
  -> IO (PtrConst.PtrConst Curl_easyoption)
hs_bindgen_240975bf8d56b4a1 =
  \x0 ->
    fmap BG.fromFFIType (hs_bindgen_240975bf8d56b4a1_base (BG.toFFIType x0))

{-| __C declaration:__ @curl_easy_option_by_name@

    __defined at:__ @options.h 59:1@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_option_by_name ::
     PtrConst.PtrConst BG.CChar
     -- ^ __C declaration:__ @name@
  -> IO (PtrConst.PtrConst Curl_easyoption)
curl_easy_option_by_name =
  hs_bindgen_240975bf8d56b4a1

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Options_Safe_curl_easy_option_next@
foreign import ccall safe "hs_bindgen_5c1c6695616a0321" hs_bindgen_5c1c6695616a0321_base ::
     BG.Ptr BG.Void
  -> IO (BG.Ptr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Options_Safe_curl_easy_option_next@
hs_bindgen_5c1c6695616a0321 ::
     PtrConst.PtrConst Curl_easyoption
  -> IO (PtrConst.PtrConst Curl_easyoption)
hs_bindgen_5c1c6695616a0321 =
  \x0 ->
    fmap BG.fromFFIType (hs_bindgen_5c1c6695616a0321_base (BG.toFFIType x0))

{-| __C declaration:__ @curl_easy_option_next@

    __defined at:__ @options.h 65:1@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_option_next ::
     PtrConst.PtrConst Curl_easyoption
     -- ^ __C declaration:__ @prev@
  -> IO (PtrConst.PtrConst Curl_easyoption)
curl_easy_option_next = hs_bindgen_5c1c6695616a0321

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Options_Safe_curl_easy_option_by_id@
foreign import ccall safe "hs_bindgen_e1da4344c37c087c" hs_bindgen_e1da4344c37c087c_base ::
     HsBindgen.Runtime.Support.CUInt
  -> IO (BG.Ptr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Options_Safe_curl_easy_option_by_id@
hs_bindgen_e1da4344c37c087c ::
     Generated.Curl.Curl.CURLoption
  -> IO (PtrConst.PtrConst Curl_easyoption)
hs_bindgen_e1da4344c37c087c =
  \x0 ->
    fmap BG.fromFFIType (hs_bindgen_e1da4344c37c087c_base (BG.toFFIType x0))

{-| __C declaration:__ @curl_easy_option_by_id@

    __defined at:__ @options.h 62:1@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_option_by_id ::
     Generated.Curl.Curl.CURLoption
     -- ^ __C declaration:__ @id@
  -> IO (PtrConst.PtrConst Curl_easyoption)
curl_easy_option_by_id = hs_bindgen_e1da4344c37c087c
