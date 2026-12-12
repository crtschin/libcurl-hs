{-# LANGUAGE ForeignFunctionInterface #-}
{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE TemplateHaskell #-}
{-# OPTIONS_HADDOCK prune #-}

module Generated.Curl.WebSockets.FunPtr
    ( Generated.Curl.WebSockets.FunPtr.curl_ws_meta
    , Generated.Curl.WebSockets.FunPtr.curl_ws_recv
    , Generated.Curl.WebSockets.FunPtr.curl_ws_send
    , Generated.Curl.WebSockets.FunPtr.curl_ws_start_frame
    )
  where

import qualified Generated.Curl.Curl
import qualified HsBindgen.Runtime.LibC
import qualified HsBindgen.Runtime.PtrConst as PtrConst
import qualified HsBindgen.Runtime.Support as BG
import qualified HsBindgen.Runtime.Support.CAPI
import Generated.Curl.WebSockets
import Prelude (IO, fmap)

$(HsBindgen.Runtime.Support.CAPI.addCSource (HsBindgen.Runtime.Support.CAPI.unlines
  [ "#include <curl/curl.h>"
  , "/* org_libcurlbindgen_curl_Generated.Curl.WebSockets_get_curl_ws_meta */"
  , "__attribute__ ((const))"
  , "struct curl_ws_frame const *(*hs_bindgen_b5e07abb28e3cfba (void)) ("
  , "  CURL *arg1"
  , ")"
  , "{"
  , "  return &curl_ws_meta;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.WebSockets_get_curl_ws_recv */"
  , "__attribute__ ((const))"
  , "CURLcode (*hs_bindgen_bd57b1608804f94b (void)) ("
  , "  CURL *arg1,"
  , "  void *arg2,"
  , "  size_t arg3,"
  , "  size_t *arg4,"
  , "  struct curl_ws_frame const **arg5"
  , ")"
  , "{"
  , "  return &curl_ws_recv;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.WebSockets_get_curl_ws_send */"
  , "__attribute__ ((const))"
  , "CURLcode (*hs_bindgen_55e7d9e1bd39b6f3 (void)) ("
  , "  CURL *arg1,"
  , "  void const *arg2,"
  , "  size_t arg3,"
  , "  size_t *arg4,"
  , "  curl_off_t arg5,"
  , "  unsigned int arg6"
  , ")"
  , "{"
  , "  return &curl_ws_send;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.WebSockets_get_curl_ws_start_frame */"
  , "__attribute__ ((const))"
  , "CURLcode (*hs_bindgen_d5c7d7b25dfabb79 (void)) ("
  , "  CURL *arg1,"
  , "  unsigned int arg2,"
  , "  curl_off_t arg3"
  , ")"
  , "{"
  , "  return &curl_ws_start_frame;"
  , "}"
  ]))

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.WebSockets_get_curl_ws_meta@
foreign import ccall unsafe "hs_bindgen_b5e07abb28e3cfba" hs_bindgen_b5e07abb28e3cfba_base ::
     IO (BG.FunPtr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.WebSockets_get_curl_ws_meta@
hs_bindgen_b5e07abb28e3cfba :: IO (BG.FunPtr (BG.Ptr Generated.Curl.Curl.CURL -> IO (PtrConst.PtrConst Curl_ws_frame)))
hs_bindgen_b5e07abb28e3cfba =
  fmap BG.fromFFIType hs_bindgen_b5e07abb28e3cfba_base

{-# NOINLINE curl_ws_meta #-}
{-| __C declaration:__ @curl_ws_meta@

    __defined at:__ @websockets.h 92:41@

    __exported by:__ @curl\/curl.h@
-}
curl_ws_meta :: BG.FunPtr (BG.Ptr Generated.Curl.Curl.CURL -> IO (PtrConst.PtrConst Curl_ws_frame))
curl_ws_meta =
  BG.unsafePerformIO hs_bindgen_b5e07abb28e3cfba

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.WebSockets_get_curl_ws_recv@
foreign import ccall unsafe "hs_bindgen_bd57b1608804f94b" hs_bindgen_bd57b1608804f94b_base ::
     IO (BG.FunPtr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.WebSockets_get_curl_ws_recv@
hs_bindgen_bd57b1608804f94b :: IO (BG.FunPtr (BG.Ptr Generated.Curl.Curl.CURL -> BG.Ptr BG.Void -> HsBindgen.Runtime.LibC.CSize -> BG.Ptr HsBindgen.Runtime.LibC.CSize -> BG.Ptr (PtrConst.PtrConst Curl_ws_frame) -> IO Generated.Curl.Curl.CURLcode))
hs_bindgen_bd57b1608804f94b =
  fmap BG.fromFFIType hs_bindgen_bd57b1608804f94b_base

{-# NOINLINE curl_ws_recv #-}
{-| __C declaration:__ @curl_ws_recv@

    __defined at:__ @websockets.h 55:22@

    __exported by:__ @curl\/curl.h@
-}
curl_ws_recv :: BG.FunPtr (BG.Ptr Generated.Curl.Curl.CURL -> BG.Ptr BG.Void -> HsBindgen.Runtime.LibC.CSize -> BG.Ptr HsBindgen.Runtime.LibC.CSize -> BG.Ptr (PtrConst.PtrConst Curl_ws_frame) -> IO Generated.Curl.Curl.CURLcode)
curl_ws_recv =
  BG.unsafePerformIO hs_bindgen_bd57b1608804f94b

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.WebSockets_get_curl_ws_send@
foreign import ccall unsafe "hs_bindgen_55e7d9e1bd39b6f3" hs_bindgen_55e7d9e1bd39b6f3_base ::
     IO (BG.FunPtr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.WebSockets_get_curl_ws_send@
hs_bindgen_55e7d9e1bd39b6f3 :: IO (BG.FunPtr (BG.Ptr Generated.Curl.Curl.CURL -> PtrConst.PtrConst BG.Void -> HsBindgen.Runtime.LibC.CSize -> BG.Ptr HsBindgen.Runtime.LibC.CSize -> Generated.Curl.Curl.Curl_off_t -> BG.CUInt -> IO Generated.Curl.Curl.CURLcode))
hs_bindgen_55e7d9e1bd39b6f3 =
  fmap BG.fromFFIType hs_bindgen_55e7d9e1bd39b6f3_base

{-# NOINLINE curl_ws_send #-}
{-| __C declaration:__ @curl_ws_send@

    __defined at:__ @websockets.h 70:22@

    __exported by:__ @curl\/curl.h@
-}
curl_ws_send :: BG.FunPtr (BG.Ptr Generated.Curl.Curl.CURL -> PtrConst.PtrConst BG.Void -> HsBindgen.Runtime.LibC.CSize -> BG.Ptr HsBindgen.Runtime.LibC.CSize -> Generated.Curl.Curl.Curl_off_t -> BG.CUInt -> IO Generated.Curl.Curl.CURLcode)
curl_ws_send =
  BG.unsafePerformIO hs_bindgen_55e7d9e1bd39b6f3

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.WebSockets_get_curl_ws_start_frame@
foreign import ccall unsafe "hs_bindgen_d5c7d7b25dfabb79" hs_bindgen_d5c7d7b25dfabb79_base ::
     IO (BG.FunPtr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.WebSockets_get_curl_ws_start_frame@
hs_bindgen_d5c7d7b25dfabb79 :: IO (BG.FunPtr (BG.Ptr Generated.Curl.Curl.CURL -> BG.CUInt -> Generated.Curl.Curl.Curl_off_t -> IO Generated.Curl.Curl.CURLcode))
hs_bindgen_d5c7d7b25dfabb79 =
  fmap BG.fromFFIType hs_bindgen_d5c7d7b25dfabb79_base

{-# NOINLINE curl_ws_start_frame #-}
{-| __C declaration:__ @curl_ws_start_frame@

    __defined at:__ @websockets.h 84:22@

    __exported by:__ @curl\/curl.h@
-}
curl_ws_start_frame :: BG.FunPtr (BG.Ptr Generated.Curl.Curl.CURL -> BG.CUInt -> Generated.Curl.Curl.Curl_off_t -> IO Generated.Curl.Curl.CURLcode)
curl_ws_start_frame =
  BG.unsafePerformIO hs_bindgen_d5c7d7b25dfabb79
