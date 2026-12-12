{-# LANGUAGE ForeignFunctionInterface #-}
{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE TemplateHaskell #-}
{-# OPTIONS_HADDOCK prune #-}

module Generated.Curl.WebSockets.Safe
    ( Generated.Curl.WebSockets.Safe.curl_ws_meta
    , Generated.Curl.WebSockets.Safe.curl_ws_recv
    , Generated.Curl.WebSockets.Safe.curl_ws_send
    , Generated.Curl.WebSockets.Safe.curl_ws_start_frame
    )
  where

import qualified Generated.Curl.Curl
import qualified HsBindgen.Runtime.LibC
import qualified HsBindgen.Runtime.PtrConst as PtrConst
import qualified HsBindgen.Runtime.Support
import qualified HsBindgen.Runtime.Support as BG
import qualified HsBindgen.Runtime.Support.CAPI
import Generated.Curl.WebSockets
import Prelude (IO, fmap)

$(HsBindgen.Runtime.Support.CAPI.addCSource (HsBindgen.Runtime.Support.CAPI.unlines
  [ "#include <curl/curl.h>"
  , "struct curl_ws_frame const *hs_bindgen_6222d34164e478ab ("
  , "  CURL *arg1"
  , ")"
  , "{"
  , "  return (curl_ws_meta)(arg1);"
  , "}"
  , "CURLcode hs_bindgen_de102ab5233b03e2 ("
  , "  CURL *arg1,"
  , "  void *arg2,"
  , "  size_t arg3,"
  , "  size_t *arg4,"
  , "  struct curl_ws_frame const **arg5"
  , ")"
  , "{"
  , "  return (curl_ws_recv)(arg1, arg2, arg3, arg4, arg5);"
  , "}"
  , "CURLcode hs_bindgen_921b9133e3956725 ("
  , "  CURL *arg1,"
  , "  void const *arg2,"
  , "  size_t arg3,"
  , "  size_t *arg4,"
  , "  curl_off_t arg5,"
  , "  unsigned int arg6"
  , ")"
  , "{"
  , "  return (curl_ws_send)(arg1, arg2, arg3, arg4, arg5, arg6);"
  , "}"
  , "CURLcode hs_bindgen_8687f56e34c22bc0 ("
  , "  CURL *arg1,"
  , "  unsigned int arg2,"
  , "  curl_off_t arg3"
  , ")"
  , "{"
  , "  return (curl_ws_start_frame)(arg1, arg2, arg3);"
  , "}"
  ]))

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.WebSockets_Safe_curl_ws_meta@
foreign import ccall safe "hs_bindgen_6222d34164e478ab" hs_bindgen_6222d34164e478ab_base ::
     BG.Ptr BG.Void
  -> IO (BG.Ptr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.WebSockets_Safe_curl_ws_meta@
hs_bindgen_6222d34164e478ab ::
     BG.Ptr Generated.Curl.Curl.CURL
  -> IO (PtrConst.PtrConst Curl_ws_frame)
hs_bindgen_6222d34164e478ab =
  \x0 ->
    fmap BG.fromFFIType (hs_bindgen_6222d34164e478ab_base (BG.toFFIType x0))

{-| __C declaration:__ @curl_ws_meta@

    __defined at:__ @websockets.h 92:41@

    __exported by:__ @curl\/curl.h@
-}
curl_ws_meta ::
     BG.Ptr Generated.Curl.Curl.CURL
     -- ^ __C declaration:__ @curl@
  -> IO (PtrConst.PtrConst Curl_ws_frame)
curl_ws_meta = hs_bindgen_6222d34164e478ab

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.WebSockets_Safe_curl_ws_recv@
foreign import ccall safe "hs_bindgen_de102ab5233b03e2" hs_bindgen_de102ab5233b03e2_base ::
     BG.Ptr BG.Void
  -> BG.Ptr BG.Void
  -> HsBindgen.Runtime.LibC.CSize
  -> BG.Ptr BG.Void
  -> BG.Ptr BG.Void
  -> IO HsBindgen.Runtime.Support.CUInt

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.WebSockets_Safe_curl_ws_recv@
hs_bindgen_de102ab5233b03e2 ::
     BG.Ptr Generated.Curl.Curl.CURL
  -> BG.Ptr BG.Void
  -> HsBindgen.Runtime.LibC.CSize
  -> BG.Ptr HsBindgen.Runtime.LibC.CSize
  -> BG.Ptr (PtrConst.PtrConst Curl_ws_frame)
  -> IO Generated.Curl.Curl.CURLcode
hs_bindgen_de102ab5233b03e2 =
  \x0 ->
    \x1 ->
      \x2 ->
        \x3 ->
          \x4 ->
            fmap BG.fromFFIType (hs_bindgen_de102ab5233b03e2_base (BG.toFFIType x0) (BG.toFFIType x1) (BG.toFFIType x2) (BG.toFFIType x3) (BG.toFFIType x4))

{-| __C declaration:__ @curl_ws_recv@

    __defined at:__ @websockets.h 55:22@

    __exported by:__ @curl\/curl.h@
-}
curl_ws_recv ::
     BG.Ptr Generated.Curl.Curl.CURL
     -- ^ __C declaration:__ @curl@
  -> BG.Ptr BG.Void
     -- ^ __C declaration:__ @buffer@
  -> HsBindgen.Runtime.LibC.CSize
     -- ^ __C declaration:__ @buflen@
  -> BG.Ptr HsBindgen.Runtime.LibC.CSize
     -- ^ __C declaration:__ @recv@
  -> BG.Ptr (PtrConst.PtrConst Curl_ws_frame)
     -- ^ __C declaration:__ @metap@
  -> IO Generated.Curl.Curl.CURLcode
curl_ws_recv = hs_bindgen_de102ab5233b03e2

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.WebSockets_Safe_curl_ws_send@
foreign import ccall safe "hs_bindgen_921b9133e3956725" hs_bindgen_921b9133e3956725_base ::
     BG.Ptr BG.Void
  -> BG.Ptr BG.Void
  -> HsBindgen.Runtime.LibC.CSize
  -> BG.Ptr BG.Void
  -> HsBindgen.Runtime.Support.CLong
  -> BG.CUInt
  -> IO HsBindgen.Runtime.Support.CUInt

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.WebSockets_Safe_curl_ws_send@
hs_bindgen_921b9133e3956725 ::
     BG.Ptr Generated.Curl.Curl.CURL
  -> PtrConst.PtrConst BG.Void
  -> HsBindgen.Runtime.LibC.CSize
  -> BG.Ptr HsBindgen.Runtime.LibC.CSize
  -> Generated.Curl.Curl.Curl_off_t
  -> BG.CUInt
  -> IO Generated.Curl.Curl.CURLcode
hs_bindgen_921b9133e3956725 =
  \x0 ->
    \x1 ->
      \x2 ->
        \x3 ->
          \x4 ->
            \x5 ->
              fmap BG.fromFFIType (hs_bindgen_921b9133e3956725_base (BG.toFFIType x0) (BG.toFFIType x1) (BG.toFFIType x2) (BG.toFFIType x3) (BG.toFFIType x4) (BG.toFFIType x5))

{-| __C declaration:__ @curl_ws_send@

    __defined at:__ @websockets.h 70:22@

    __exported by:__ @curl\/curl.h@
-}
curl_ws_send ::
     BG.Ptr Generated.Curl.Curl.CURL
     -- ^ __C declaration:__ @curl@
  -> PtrConst.PtrConst BG.Void
     -- ^ __C declaration:__ @buffer@
  -> HsBindgen.Runtime.LibC.CSize
     -- ^ __C declaration:__ @buflen@
  -> BG.Ptr HsBindgen.Runtime.LibC.CSize
     -- ^ __C declaration:__ @sent@
  -> Generated.Curl.Curl.Curl_off_t
     -- ^ __C declaration:__ @fragsize@
  -> BG.CUInt
     -- ^ __C declaration:__ @flags@
  -> IO Generated.Curl.Curl.CURLcode
curl_ws_send = hs_bindgen_921b9133e3956725

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.WebSockets_Safe_curl_ws_start_frame@
foreign import ccall safe "hs_bindgen_8687f56e34c22bc0" hs_bindgen_8687f56e34c22bc0_base ::
     BG.Ptr BG.Void
  -> BG.CUInt
  -> HsBindgen.Runtime.Support.CLong
  -> IO HsBindgen.Runtime.Support.CUInt

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.WebSockets_Safe_curl_ws_start_frame@
hs_bindgen_8687f56e34c22bc0 ::
     BG.Ptr Generated.Curl.Curl.CURL
  -> BG.CUInt
  -> Generated.Curl.Curl.Curl_off_t
  -> IO Generated.Curl.Curl.CURLcode
hs_bindgen_8687f56e34c22bc0 =
  \x0 ->
    \x1 ->
      \x2 ->
        fmap BG.fromFFIType (hs_bindgen_8687f56e34c22bc0_base (BG.toFFIType x0) (BG.toFFIType x1) (BG.toFFIType x2))

{-| __C declaration:__ @curl_ws_start_frame@

    __defined at:__ @websockets.h 84:22@

    __exported by:__ @curl\/curl.h@
-}
curl_ws_start_frame ::
     BG.Ptr Generated.Curl.Curl.CURL
     -- ^ __C declaration:__ @curl@
  -> BG.CUInt
     -- ^ __C declaration:__ @flags@
  -> Generated.Curl.Curl.Curl_off_t
     -- ^ __C declaration:__ @frame_len@
  -> IO Generated.Curl.Curl.CURLcode
curl_ws_start_frame = hs_bindgen_8687f56e34c22bc0
