{-# LANGUAGE ForeignFunctionInterface #-}
{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE TemplateHaskell #-}
{-# OPTIONS_HADDOCK prune #-}

module Generated.Curl.Easy.Safe
    ( Generated.Curl.Easy.Safe.curl_easy_init
    , Generated.Curl.Easy.Safe.curl_easy_cleanup
    , Generated.Curl.Easy.Safe.curl_easy_duphandle
    , Generated.Curl.Easy.Safe.curl_easy_reset
    , Generated.Curl.Easy.Safe.curl_easy_perform
    , Generated.Curl.Easy.Safe.curl_easy_recv
    , Generated.Curl.Easy.Safe.curl_easy_send
    , Generated.Curl.Easy.Safe.curl_easy_upkeep
    )
  where

import qualified Generated.Curl.Curl
import qualified HsBindgen.Runtime.LibC
import qualified HsBindgen.Runtime.PtrConst as PtrConst
import qualified HsBindgen.Runtime.Support
import qualified HsBindgen.Runtime.Support as BG
import qualified HsBindgen.Runtime.Support.CAPI
import Prelude (IO, fmap)

$(HsBindgen.Runtime.Support.CAPI.addCSource (HsBindgen.Runtime.Support.CAPI.unlines
  [ "#include <curl/curl.h>"
  , "CURL *hs_bindgen_98254952eb41ce2d (void)"
  , "{"
  , "  return (curl_easy_init)();"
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
  , "CURLcode hs_bindgen_b27586df7065e1f4 ("
  , "  CURL *arg1"
  , ")"
  , "{"
  , "  return (curl_easy_perform)(arg1);"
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
     IO (BG.Ptr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Safe_curl_easy_init@
hs_bindgen_98254952eb41ce2d :: IO (BG.Ptr Generated.Curl.Curl.CURL)
hs_bindgen_98254952eb41ce2d =
  fmap BG.fromFFIType hs_bindgen_98254952eb41ce2d_base

{-| __C declaration:__ @curl_easy_init@

    __defined at:__ @easy.h 41:19@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_init :: IO (BG.Ptr Generated.Curl.Curl.CURL)
curl_easy_init = hs_bindgen_98254952eb41ce2d

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Safe_curl_easy_cleanup@
foreign import ccall safe "hs_bindgen_1eb220bc27d6d084" hs_bindgen_1eb220bc27d6d084_base ::
     BG.Ptr BG.Void
  -> IO ()

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Safe_curl_easy_cleanup@
hs_bindgen_1eb220bc27d6d084 ::
     BG.Ptr Generated.Curl.Curl.CURL
  -> IO ()
hs_bindgen_1eb220bc27d6d084 =
  \x0 ->
    hs_bindgen_1eb220bc27d6d084_base (BG.toFFIType x0)

{-| __C declaration:__ @curl_easy_cleanup@

    __defined at:__ @easy.h 44:18@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_cleanup ::
     BG.Ptr Generated.Curl.Curl.CURL
     -- ^ __C declaration:__ @curl@
  -> IO ()
curl_easy_cleanup = hs_bindgen_1eb220bc27d6d084

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Safe_curl_easy_duphandle@
foreign import ccall safe "hs_bindgen_0e76029be473d540" hs_bindgen_0e76029be473d540_base ::
     BG.Ptr BG.Void
  -> IO (BG.Ptr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Safe_curl_easy_duphandle@
hs_bindgen_0e76029be473d540 ::
     BG.Ptr Generated.Curl.Curl.CURL
  -> IO (BG.Ptr Generated.Curl.Curl.CURL)
hs_bindgen_0e76029be473d540 =
  \x0 ->
    fmap BG.fromFFIType (hs_bindgen_0e76029be473d540_base (BG.toFFIType x0))

{-| __C declaration:__ @curl_easy_duphandle@

    __defined at:__ @easy.h 73:19@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_duphandle ::
     BG.Ptr Generated.Curl.Curl.CURL
     -- ^ __C declaration:__ @curl@
  -> IO (BG.Ptr Generated.Curl.Curl.CURL)
curl_easy_duphandle = hs_bindgen_0e76029be473d540

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Safe_curl_easy_reset@
foreign import ccall safe "hs_bindgen_f287070a03a57188" hs_bindgen_f287070a03a57188_base ::
     BG.Ptr BG.Void
  -> IO ()

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Safe_curl_easy_reset@
hs_bindgen_f287070a03a57188 ::
     BG.Ptr Generated.Curl.Curl.CURL
  -> IO ()
hs_bindgen_f287070a03a57188 =
  \x0 ->
    hs_bindgen_f287070a03a57188_base (BG.toFFIType x0)

{-| __C declaration:__ @curl_easy_reset@

    __defined at:__ @easy.h 86:18@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_reset ::
     BG.Ptr Generated.Curl.Curl.CURL
     -- ^ __C declaration:__ @curl@
  -> IO ()
curl_easy_reset = hs_bindgen_f287070a03a57188

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Safe_curl_easy_perform@
foreign import ccall safe "hs_bindgen_b27586df7065e1f4" hs_bindgen_b27586df7065e1f4_base ::
     BG.Ptr BG.Void
  -> IO HsBindgen.Runtime.Support.CUInt

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Safe_curl_easy_perform@
hs_bindgen_b27586df7065e1f4 ::
     BG.Ptr Generated.Curl.Curl.CURL
  -> IO Generated.Curl.Curl.CURLcode
hs_bindgen_b27586df7065e1f4 =
  \x0 ->
    fmap BG.fromFFIType (hs_bindgen_b27586df7065e1f4_base (BG.toFFIType x0))

{-| __C declaration:__ @curl_easy_perform@

    __defined at:__ @easy.h 43:22@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_perform ::
     BG.Ptr Generated.Curl.Curl.CURL
     -- ^ __C declaration:__ @curl@
  -> IO Generated.Curl.Curl.CURLcode
curl_easy_perform = hs_bindgen_b27586df7065e1f4

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Safe_curl_easy_recv@
foreign import ccall safe "hs_bindgen_ed0c3de66ccca9c7" hs_bindgen_ed0c3de66ccca9c7_base ::
     BG.Ptr BG.Void
  -> BG.Ptr BG.Void
  -> HsBindgen.Runtime.LibC.CSize
  -> BG.Ptr BG.Void
  -> IO HsBindgen.Runtime.Support.CUInt

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Safe_curl_easy_recv@
hs_bindgen_ed0c3de66ccca9c7 ::
     BG.Ptr Generated.Curl.Curl.CURL
  -> BG.Ptr BG.Void
  -> HsBindgen.Runtime.LibC.CSize
  -> BG.Ptr HsBindgen.Runtime.LibC.CSize
  -> IO Generated.Curl.Curl.CURLcode
hs_bindgen_ed0c3de66ccca9c7 =
  \x0 ->
    \x1 ->
      \x2 ->
        \x3 ->
          fmap BG.fromFFIType (hs_bindgen_ed0c3de66ccca9c7_base (BG.toFFIType x0) (BG.toFFIType x1) (BG.toFFIType x2) (BG.toFFIType x3))

{-| __C declaration:__ @curl_easy_recv@

    __defined at:__ @easy.h 96:22@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_recv ::
     BG.Ptr Generated.Curl.Curl.CURL
     -- ^ __C declaration:__ @curl@
  -> BG.Ptr BG.Void
     -- ^ __C declaration:__ @buffer@
  -> HsBindgen.Runtime.LibC.CSize
     -- ^ __C declaration:__ @buflen@
  -> BG.Ptr HsBindgen.Runtime.LibC.CSize
     -- ^ __C declaration:__ @n@
  -> IO Generated.Curl.Curl.CURLcode
curl_easy_recv = hs_bindgen_ed0c3de66ccca9c7

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Safe_curl_easy_send@
foreign import ccall safe "hs_bindgen_5ab6290813523802" hs_bindgen_5ab6290813523802_base ::
     BG.Ptr BG.Void
  -> BG.Ptr BG.Void
  -> HsBindgen.Runtime.LibC.CSize
  -> BG.Ptr BG.Void
  -> IO HsBindgen.Runtime.Support.CUInt

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Safe_curl_easy_send@
hs_bindgen_5ab6290813523802 ::
     BG.Ptr Generated.Curl.Curl.CURL
  -> PtrConst.PtrConst BG.Void
  -> HsBindgen.Runtime.LibC.CSize
  -> BG.Ptr HsBindgen.Runtime.LibC.CSize
  -> IO Generated.Curl.Curl.CURLcode
hs_bindgen_5ab6290813523802 =
  \x0 ->
    \x1 ->
      \x2 ->
        \x3 ->
          fmap BG.fromFFIType (hs_bindgen_5ab6290813523802_base (BG.toFFIType x0) (BG.toFFIType x1) (BG.toFFIType x2) (BG.toFFIType x3))

{-| __C declaration:__ @curl_easy_send@

    __defined at:__ @easy.h 107:22@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_send ::
     BG.Ptr Generated.Curl.Curl.CURL
     -- ^ __C declaration:__ @curl@
  -> PtrConst.PtrConst BG.Void
     -- ^ __C declaration:__ @buffer@
  -> HsBindgen.Runtime.LibC.CSize
     -- ^ __C declaration:__ @buflen@
  -> BG.Ptr HsBindgen.Runtime.LibC.CSize
     -- ^ __C declaration:__ @n@
  -> IO Generated.Curl.Curl.CURLcode
curl_easy_send = hs_bindgen_5ab6290813523802

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Safe_curl_easy_upkeep@
foreign import ccall safe "hs_bindgen_6458875c0856d95b" hs_bindgen_6458875c0856d95b_base ::
     BG.Ptr BG.Void
  -> IO HsBindgen.Runtime.Support.CUInt

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Safe_curl_easy_upkeep@
hs_bindgen_6458875c0856d95b ::
     BG.Ptr Generated.Curl.Curl.CURL
  -> IO Generated.Curl.Curl.CURLcode
hs_bindgen_6458875c0856d95b =
  \x0 ->
    fmap BG.fromFFIType (hs_bindgen_6458875c0856d95b_base (BG.toFFIType x0))

{-| __C declaration:__ @curl_easy_upkeep@

    __defined at:__ @easy.h 117:22@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_upkeep ::
     BG.Ptr Generated.Curl.Curl.CURL
     -- ^ __C declaration:__ @curl@
  -> IO Generated.Curl.Curl.CURLcode
curl_easy_upkeep = hs_bindgen_6458875c0856d95b
