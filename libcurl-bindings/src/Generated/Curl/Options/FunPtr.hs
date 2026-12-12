{-# LANGUAGE ForeignFunctionInterface #-}
{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE TemplateHaskell #-}
{-# OPTIONS_HADDOCK prune #-}

module Generated.Curl.Options.FunPtr
    ( Generated.Curl.Options.FunPtr.curl_easy_option_by_name
    , Generated.Curl.Options.FunPtr.curl_easy_option_next
    , Generated.Curl.Options.FunPtr.curl_easy_option_by_id
    )
  where

import qualified Generated.Curl.Curl
import qualified HsBindgen.Runtime.PtrConst as PtrConst
import qualified HsBindgen.Runtime.Support as BG
import qualified HsBindgen.Runtime.Support.CAPI
import Generated.Curl.Options
import Prelude (IO, fmap)

$(HsBindgen.Runtime.Support.CAPI.addCSource (HsBindgen.Runtime.Support.CAPI.unlines
  [ "#include <curl/curl.h>"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Options_get_curl_easy_option_by_name */"
  , "__attribute__ ((const))"
  , "struct curl_easyoption const *(*hs_bindgen_231db39f0acc6725 (void)) ("
  , "  char const *arg1"
  , ")"
  , "{"
  , "  return &curl_easy_option_by_name;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Options_get_curl_easy_option_next */"
  , "__attribute__ ((const))"
  , "struct curl_easyoption const *(*hs_bindgen_51826cd8019d39f7 (void)) ("
  , "  struct curl_easyoption const *arg1"
  , ")"
  , "{"
  , "  return &curl_easy_option_next;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Options_get_curl_easy_option_by_id */"
  , "__attribute__ ((const))"
  , "struct curl_easyoption const *(*hs_bindgen_f47213f609d03bf9 (void)) ("
  , "  CURLoption arg1"
  , ")"
  , "{"
  , "  return &curl_easy_option_by_id;"
  , "}"
  ]))

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Options_get_curl_easy_option_by_name@
foreign import ccall unsafe "hs_bindgen_231db39f0acc6725" hs_bindgen_231db39f0acc6725_base ::
     IO (BG.FunPtr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Options_get_curl_easy_option_by_name@
hs_bindgen_231db39f0acc6725 :: IO (BG.FunPtr (PtrConst.PtrConst BG.CChar -> IO (PtrConst.PtrConst Curl_easyoption)))
hs_bindgen_231db39f0acc6725 =
  fmap BG.fromFFIType hs_bindgen_231db39f0acc6725_base

{-# NOINLINE curl_easy_option_by_name #-}
{-| __C declaration:__ @curl_easy_option_by_name@

    __defined at:__ @options.h 59:1@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_option_by_name :: BG.FunPtr (PtrConst.PtrConst BG.CChar -> IO (PtrConst.PtrConst Curl_easyoption))
curl_easy_option_by_name =
  BG.unsafePerformIO hs_bindgen_231db39f0acc6725

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Options_get_curl_easy_option_next@
foreign import ccall unsafe "hs_bindgen_51826cd8019d39f7" hs_bindgen_51826cd8019d39f7_base ::
     IO (BG.FunPtr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Options_get_curl_easy_option_next@
hs_bindgen_51826cd8019d39f7 :: IO (BG.FunPtr (PtrConst.PtrConst Curl_easyoption -> IO (PtrConst.PtrConst Curl_easyoption)))
hs_bindgen_51826cd8019d39f7 =
  fmap BG.fromFFIType hs_bindgen_51826cd8019d39f7_base

{-# NOINLINE curl_easy_option_next #-}
{-| __C declaration:__ @curl_easy_option_next@

    __defined at:__ @options.h 65:1@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_option_next :: BG.FunPtr (PtrConst.PtrConst Curl_easyoption -> IO (PtrConst.PtrConst Curl_easyoption))
curl_easy_option_next =
  BG.unsafePerformIO hs_bindgen_51826cd8019d39f7

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Options_get_curl_easy_option_by_id@
foreign import ccall unsafe "hs_bindgen_f47213f609d03bf9" hs_bindgen_f47213f609d03bf9_base ::
     IO (BG.FunPtr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Options_get_curl_easy_option_by_id@
hs_bindgen_f47213f609d03bf9 :: IO (BG.FunPtr (Generated.Curl.Curl.CURLoption -> IO (PtrConst.PtrConst Curl_easyoption)))
hs_bindgen_f47213f609d03bf9 =
  fmap BG.fromFFIType hs_bindgen_f47213f609d03bf9_base

{-# NOINLINE curl_easy_option_by_id #-}
{-| __C declaration:__ @curl_easy_option_by_id@

    __defined at:__ @options.h 62:1@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_option_by_id :: BG.FunPtr (Generated.Curl.Curl.CURLoption -> IO (PtrConst.PtrConst Curl_easyoption))
curl_easy_option_by_id =
  BG.unsafePerformIO hs_bindgen_f47213f609d03bf9
