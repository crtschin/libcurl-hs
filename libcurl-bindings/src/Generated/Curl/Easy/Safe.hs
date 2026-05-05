{-# LANGUAGE CApiFFI #-}
{-# LANGUAGE TemplateHaskell #-}
{-# OPTIONS_HADDOCK prune #-}

module Generated.Curl.Easy.Safe
    ( Generated.Curl.Easy.Safe.curl_easy_init
    , Generated.Curl.Easy.Safe.curl_easy_perform
    , Generated.Curl.Easy.Safe.curl_easy_cleanup
    , Generated.Curl.Easy.Safe.curl_easy_duphandle
    , Generated.Curl.Easy.Safe.curl_easy_reset
    , Generated.Curl.Easy.Safe.curl_easy_recv
    , Generated.Curl.Easy.Safe.curl_easy_send
    , Generated.Curl.Easy.Safe.curl_easy_upkeep
    )
  where

import qualified Generated.Curl.Curl
import qualified HsBindgen.Runtime.Internal.CAPI
import qualified HsBindgen.Runtime.Internal.Prelude as RIP
import qualified HsBindgen.Runtime.LibC
import qualified HsBindgen.Runtime.PtrConst as PtrConst

$(HsBindgen.Runtime.Internal.CAPI.addCSource (HsBindgen.Runtime.Internal.CAPI.unlines
  [ "#include <curl/curl.h>"
  , "CURL *hs_bindgen_98254952eb41ce2d (void)"
  , "{"
  , "  return (curl_easy_init)();"
  , "}"
  , "CURLcode hs_bindgen_b27586df7065e1f4 ("
  , "  CURL *arg1"
  , ")"
  , "{"
  , "  return (curl_easy_perform)(arg1);"
  , "}"
  , "void hs_bindgen_1eb220bc27d6d084 ("
  , "  CURL *arg1"
  , ")"
  , "{"
  , "  (curl_easy_cleanup)(arg1);"
  , "}"
  , "CURL *hs_bindgen_0e76029be473d540 ("
  , "  CURL *arg1"
  , ")"
  , "{"
  , "  return (curl_easy_duphandle)(arg1);"
  , "}"
  , "void hs_bindgen_f287070a03a57188 ("
  , "  CURL *arg1"
  , ")"
  , "{"
  , "  (curl_easy_reset)(arg1);"
  , "}"
  , "CURLcode hs_bindgen_ed0c3de66ccca9c7 ("
  , "  CURL *arg1,"
  , "  void *arg2,"
  , "  size_t arg3,"
  , "  size_t *arg4"
  , ")"
  , "{"
  , "  return (curl_easy_recv)(arg1, arg2, arg3, arg4);"
  , "}"
  , "CURLcode hs_bindgen_5ab6290813523802 ("
  , "  CURL *arg1,"
  , "  void const *arg2,"
  , "  size_t arg3,"
  , "  size_t *arg4"
  , ")"
  , "{"
  , "  return (curl_easy_send)(arg1, arg2, arg3, arg4);"
  , "}"
  , "CURLcode hs_bindgen_6458875c0856d95b ("
  , "  CURL *arg1"
  , ")"
  , "{"
  , "  return (curl_easy_upkeep)(arg1);"
  , "}"
  ]))

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Safe_curl_easy_init@
foreign import ccall safe "hs_bindgen_98254952eb41ce2d" hs_bindgen_98254952eb41ce2d_base ::
     IO (RIP.Ptr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Safe_curl_easy_init@
hs_bindgen_98254952eb41ce2d :: IO (RIP.Ptr Generated.Curl.Curl.CURL)
hs_bindgen_98254952eb41ce2d =
  RIP.fromFFIType hs_bindgen_98254952eb41ce2d_base

{-| __C declaration:__ @curl_easy_init@

    __defined at:__ @easy.h 41:19@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_init :: IO (RIP.Ptr Generated.Curl.Curl.CURL)
curl_easy_init = hs_bindgen_98254952eb41ce2d

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Safe_curl_easy_perform@
foreign import ccall safe "hs_bindgen_b27586df7065e1f4" hs_bindgen_b27586df7065e1f4_base ::
     RIP.Ptr RIP.Void
  -> IO RIP.Word32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Safe_curl_easy_perform@
hs_bindgen_b27586df7065e1f4 ::
     RIP.Ptr Generated.Curl.Curl.CURL
  -> IO Generated.Curl.Curl.CURLcode
hs_bindgen_b27586df7065e1f4 =
  RIP.fromFFIType hs_bindgen_b27586df7065e1f4_base

{-| __C declaration:__ @curl_easy_perform@

    __defined at:__ @easy.h 43:22@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_perform ::
     RIP.Ptr Generated.Curl.Curl.CURL
     -- ^ __C declaration:__ @curl@
  -> IO Generated.Curl.Curl.CURLcode
curl_easy_perform = hs_bindgen_b27586df7065e1f4

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Safe_curl_easy_cleanup@
foreign import ccall safe "hs_bindgen_1eb220bc27d6d084" hs_bindgen_1eb220bc27d6d084_base ::
     RIP.Ptr RIP.Void
  -> IO ()

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Safe_curl_easy_cleanup@
hs_bindgen_1eb220bc27d6d084 ::
     RIP.Ptr Generated.Curl.Curl.CURL
  -> IO ()
hs_bindgen_1eb220bc27d6d084 =
  RIP.fromFFIType hs_bindgen_1eb220bc27d6d084_base

{-| __C declaration:__ @curl_easy_cleanup@

    __defined at:__ @easy.h 44:18@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_cleanup ::
     RIP.Ptr Generated.Curl.Curl.CURL
     -- ^ __C declaration:__ @curl@
  -> IO ()
curl_easy_cleanup = hs_bindgen_1eb220bc27d6d084

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Safe_curl_easy_duphandle@
foreign import ccall safe "hs_bindgen_0e76029be473d540" hs_bindgen_0e76029be473d540_base ::
     RIP.Ptr RIP.Void
  -> IO (RIP.Ptr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Safe_curl_easy_duphandle@
hs_bindgen_0e76029be473d540 ::
     RIP.Ptr Generated.Curl.Curl.CURL
  -> IO (RIP.Ptr Generated.Curl.Curl.CURL)
hs_bindgen_0e76029be473d540 =
  RIP.fromFFIType hs_bindgen_0e76029be473d540_base

{-| __C declaration:__ @curl_easy_duphandle@

    __defined at:__ @easy.h 73:19@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_duphandle ::
     RIP.Ptr Generated.Curl.Curl.CURL
     -- ^ __C declaration:__ @curl@
  -> IO (RIP.Ptr Generated.Curl.Curl.CURL)
curl_easy_duphandle = hs_bindgen_0e76029be473d540

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Safe_curl_easy_reset@
foreign import ccall safe "hs_bindgen_f287070a03a57188" hs_bindgen_f287070a03a57188_base ::
     RIP.Ptr RIP.Void
  -> IO ()

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Safe_curl_easy_reset@
hs_bindgen_f287070a03a57188 ::
     RIP.Ptr Generated.Curl.Curl.CURL
  -> IO ()
hs_bindgen_f287070a03a57188 =
  RIP.fromFFIType hs_bindgen_f287070a03a57188_base

{-| __C declaration:__ @curl_easy_reset@

    __defined at:__ @easy.h 86:18@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_reset ::
     RIP.Ptr Generated.Curl.Curl.CURL
     -- ^ __C declaration:__ @curl@
  -> IO ()
curl_easy_reset = hs_bindgen_f287070a03a57188

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Safe_curl_easy_recv@
foreign import ccall safe "hs_bindgen_ed0c3de66ccca9c7" hs_bindgen_ed0c3de66ccca9c7_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> RIP.Word64
  -> RIP.Ptr RIP.Void
  -> IO RIP.Word32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Safe_curl_easy_recv@
hs_bindgen_ed0c3de66ccca9c7 ::
     RIP.Ptr Generated.Curl.Curl.CURL
  -> RIP.Ptr RIP.Void
  -> HsBindgen.Runtime.LibC.CSize
  -> RIP.Ptr HsBindgen.Runtime.LibC.CSize
  -> IO Generated.Curl.Curl.CURLcode
hs_bindgen_ed0c3de66ccca9c7 =
  RIP.fromFFIType hs_bindgen_ed0c3de66ccca9c7_base

{-| __C declaration:__ @curl_easy_recv@

    __defined at:__ @easy.h 96:22@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_recv ::
     RIP.Ptr Generated.Curl.Curl.CURL
     -- ^ __C declaration:__ @curl@
  -> RIP.Ptr RIP.Void
     -- ^ __C declaration:__ @buffer@
  -> HsBindgen.Runtime.LibC.CSize
     -- ^ __C declaration:__ @buflen@
  -> RIP.Ptr HsBindgen.Runtime.LibC.CSize
     -- ^ __C declaration:__ @n@
  -> IO Generated.Curl.Curl.CURLcode
curl_easy_recv = hs_bindgen_ed0c3de66ccca9c7

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Safe_curl_easy_send@
foreign import ccall safe "hs_bindgen_5ab6290813523802" hs_bindgen_5ab6290813523802_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> RIP.Word64
  -> RIP.Ptr RIP.Void
  -> IO RIP.Word32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Safe_curl_easy_send@
hs_bindgen_5ab6290813523802 ::
     RIP.Ptr Generated.Curl.Curl.CURL
  -> PtrConst.PtrConst RIP.Void
  -> HsBindgen.Runtime.LibC.CSize
  -> RIP.Ptr HsBindgen.Runtime.LibC.CSize
  -> IO Generated.Curl.Curl.CURLcode
hs_bindgen_5ab6290813523802 =
  RIP.fromFFIType hs_bindgen_5ab6290813523802_base

{-| __C declaration:__ @curl_easy_send@

    __defined at:__ @easy.h 107:22@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_send ::
     RIP.Ptr Generated.Curl.Curl.CURL
     -- ^ __C declaration:__ @curl@
  -> PtrConst.PtrConst RIP.Void
     -- ^ __C declaration:__ @buffer@
  -> HsBindgen.Runtime.LibC.CSize
     -- ^ __C declaration:__ @buflen@
  -> RIP.Ptr HsBindgen.Runtime.LibC.CSize
     -- ^ __C declaration:__ @n@
  -> IO Generated.Curl.Curl.CURLcode
curl_easy_send = hs_bindgen_5ab6290813523802

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Safe_curl_easy_upkeep@
foreign import ccall safe "hs_bindgen_6458875c0856d95b" hs_bindgen_6458875c0856d95b_base ::
     RIP.Ptr RIP.Void
  -> IO RIP.Word32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Safe_curl_easy_upkeep@
hs_bindgen_6458875c0856d95b ::
     RIP.Ptr Generated.Curl.Curl.CURL
  -> IO Generated.Curl.Curl.CURLcode
hs_bindgen_6458875c0856d95b =
  RIP.fromFFIType hs_bindgen_6458875c0856d95b_base

{-| __C declaration:__ @curl_easy_upkeep@

    __defined at:__ @easy.h 117:22@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_upkeep ::
     RIP.Ptr Generated.Curl.Curl.CURL
     -- ^ __C declaration:__ @curl@
  -> IO Generated.Curl.Curl.CURLcode
curl_easy_upkeep = hs_bindgen_6458875c0856d95b
