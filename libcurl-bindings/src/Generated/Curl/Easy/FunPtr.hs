{-# LANGUAGE CApiFFI #-}
{-# LANGUAGE TemplateHaskell #-}
{-# OPTIONS_HADDOCK prune #-}

module Generated.Curl.Easy.FunPtr
    ( Generated.Curl.Easy.FunPtr.curl_easy_init
    , Generated.Curl.Easy.FunPtr.curl_easy_perform
    , Generated.Curl.Easy.FunPtr.curl_easy_cleanup
    , Generated.Curl.Easy.FunPtr.curl_easy_duphandle
    , Generated.Curl.Easy.FunPtr.curl_easy_reset
    , Generated.Curl.Easy.FunPtr.curl_easy_recv
    , Generated.Curl.Easy.FunPtr.curl_easy_send
    , Generated.Curl.Easy.FunPtr.curl_easy_upkeep
    )
  where

import qualified Generated.Curl.Curl
import qualified HsBindgen.Runtime.Internal.CAPI
import qualified HsBindgen.Runtime.Internal.Prelude as RIP
import qualified HsBindgen.Runtime.LibC
import qualified HsBindgen.Runtime.PtrConst as PtrConst

$(HsBindgen.Runtime.Internal.CAPI.addCSource (HsBindgen.Runtime.Internal.CAPI.unlines
  [ "#include <curl/curl.h>"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Easy_get_curl_easy_init */"
  , "__attribute__ ((const))"
  , "CURL *(*hs_bindgen_5af72bdb2b709046 (void)) (void)"
  , "{"
  , "  return &curl_easy_init;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Easy_get_curl_easy_perform */"
  , "__attribute__ ((const))"
  , "CURLcode (*hs_bindgen_d041bb466c3ef9bb (void)) ("
  , "  CURL *arg1"
  , ")"
  , "{"
  , "  return &curl_easy_perform;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Easy_get_curl_easy_cleanup */"
  , "__attribute__ ((const))"
  , "void (*hs_bindgen_87bda72bead5eaf4 (void)) ("
  , "  CURL *arg1"
  , ")"
  , "{"
  , "  return &curl_easy_cleanup;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Easy_get_curl_easy_duphandle */"
  , "__attribute__ ((const))"
  , "CURL *(*hs_bindgen_19323d2f5fac52b4 (void)) ("
  , "  CURL *arg1"
  , ")"
  , "{"
  , "  return &curl_easy_duphandle;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Easy_get_curl_easy_reset */"
  , "__attribute__ ((const))"
  , "void (*hs_bindgen_499689204866c850 (void)) ("
  , "  CURL *arg1"
  , ")"
  , "{"
  , "  return &curl_easy_reset;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Easy_get_curl_easy_recv */"
  , "__attribute__ ((const))"
  , "CURLcode (*hs_bindgen_b867507cfdf79e08 (void)) ("
  , "  CURL *arg1,"
  , "  void *arg2,"
  , "  size_t arg3,"
  , "  size_t *arg4"
  , ")"
  , "{"
  , "  return &curl_easy_recv;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Easy_get_curl_easy_send */"
  , "__attribute__ ((const))"
  , "CURLcode (*hs_bindgen_69b382b2467a5344 (void)) ("
  , "  CURL *arg1,"
  , "  void const *arg2,"
  , "  size_t arg3,"
  , "  size_t *arg4"
  , ")"
  , "{"
  , "  return &curl_easy_send;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Easy_get_curl_easy_upkeep */"
  , "__attribute__ ((const))"
  , "CURLcode (*hs_bindgen_8378dcd52db4e3d5 (void)) ("
  , "  CURL *arg1"
  , ")"
  , "{"
  , "  return &curl_easy_upkeep;"
  , "}"
  ]))

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_get_curl_easy_init@
foreign import ccall unsafe "hs_bindgen_5af72bdb2b709046" hs_bindgen_5af72bdb2b709046_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_get_curl_easy_init@
hs_bindgen_5af72bdb2b709046 :: IO (RIP.FunPtr (IO (RIP.Ptr Generated.Curl.Curl.CURL)))
hs_bindgen_5af72bdb2b709046 =
  RIP.fromFFIType hs_bindgen_5af72bdb2b709046_base

{-# NOINLINE curl_easy_init #-}
{-| __C declaration:__ @curl_easy_init@

    __defined at:__ @easy.h 41:19@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_init :: RIP.FunPtr (IO (RIP.Ptr Generated.Curl.Curl.CURL))
curl_easy_init =
  RIP.unsafePerformIO hs_bindgen_5af72bdb2b709046

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_get_curl_easy_perform@
foreign import ccall unsafe "hs_bindgen_d041bb466c3ef9bb" hs_bindgen_d041bb466c3ef9bb_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_get_curl_easy_perform@
hs_bindgen_d041bb466c3ef9bb :: IO (RIP.FunPtr (RIP.Ptr Generated.Curl.Curl.CURL -> IO Generated.Curl.Curl.CURLcode))
hs_bindgen_d041bb466c3ef9bb =
  RIP.fromFFIType hs_bindgen_d041bb466c3ef9bb_base

{-# NOINLINE curl_easy_perform #-}
{-| __C declaration:__ @curl_easy_perform@

    __defined at:__ @easy.h 43:22@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_perform :: RIP.FunPtr (RIP.Ptr Generated.Curl.Curl.CURL -> IO Generated.Curl.Curl.CURLcode)
curl_easy_perform =
  RIP.unsafePerformIO hs_bindgen_d041bb466c3ef9bb

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_get_curl_easy_cleanup@
foreign import ccall unsafe "hs_bindgen_87bda72bead5eaf4" hs_bindgen_87bda72bead5eaf4_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_get_curl_easy_cleanup@
hs_bindgen_87bda72bead5eaf4 :: IO (RIP.FunPtr (RIP.Ptr Generated.Curl.Curl.CURL -> IO ()))
hs_bindgen_87bda72bead5eaf4 =
  RIP.fromFFIType hs_bindgen_87bda72bead5eaf4_base

{-# NOINLINE curl_easy_cleanup #-}
{-| __C declaration:__ @curl_easy_cleanup@

    __defined at:__ @easy.h 44:18@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_cleanup :: RIP.FunPtr (RIP.Ptr Generated.Curl.Curl.CURL -> IO ())
curl_easy_cleanup =
  RIP.unsafePerformIO hs_bindgen_87bda72bead5eaf4

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_get_curl_easy_duphandle@
foreign import ccall unsafe "hs_bindgen_19323d2f5fac52b4" hs_bindgen_19323d2f5fac52b4_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_get_curl_easy_duphandle@
hs_bindgen_19323d2f5fac52b4 :: IO (RIP.FunPtr (RIP.Ptr Generated.Curl.Curl.CURL -> IO (RIP.Ptr Generated.Curl.Curl.CURL)))
hs_bindgen_19323d2f5fac52b4 =
  RIP.fromFFIType hs_bindgen_19323d2f5fac52b4_base

{-# NOINLINE curl_easy_duphandle #-}
{-| __C declaration:__ @curl_easy_duphandle@

    __defined at:__ @easy.h 73:19@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_duphandle :: RIP.FunPtr (RIP.Ptr Generated.Curl.Curl.CURL -> IO (RIP.Ptr Generated.Curl.Curl.CURL))
curl_easy_duphandle =
  RIP.unsafePerformIO hs_bindgen_19323d2f5fac52b4

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_get_curl_easy_reset@
foreign import ccall unsafe "hs_bindgen_499689204866c850" hs_bindgen_499689204866c850_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_get_curl_easy_reset@
hs_bindgen_499689204866c850 :: IO (RIP.FunPtr (RIP.Ptr Generated.Curl.Curl.CURL -> IO ()))
hs_bindgen_499689204866c850 =
  RIP.fromFFIType hs_bindgen_499689204866c850_base

{-# NOINLINE curl_easy_reset #-}
{-| __C declaration:__ @curl_easy_reset@

    __defined at:__ @easy.h 86:18@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_reset :: RIP.FunPtr (RIP.Ptr Generated.Curl.Curl.CURL -> IO ())
curl_easy_reset =
  RIP.unsafePerformIO hs_bindgen_499689204866c850

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_get_curl_easy_recv@
foreign import ccall unsafe "hs_bindgen_b867507cfdf79e08" hs_bindgen_b867507cfdf79e08_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_get_curl_easy_recv@
hs_bindgen_b867507cfdf79e08 :: IO (RIP.FunPtr (RIP.Ptr Generated.Curl.Curl.CURL -> RIP.Ptr RIP.Void -> HsBindgen.Runtime.LibC.CSize -> RIP.Ptr HsBindgen.Runtime.LibC.CSize -> IO Generated.Curl.Curl.CURLcode))
hs_bindgen_b867507cfdf79e08 =
  RIP.fromFFIType hs_bindgen_b867507cfdf79e08_base

{-# NOINLINE curl_easy_recv #-}
{-| __C declaration:__ @curl_easy_recv@

    __defined at:__ @easy.h 96:22@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_recv :: RIP.FunPtr (RIP.Ptr Generated.Curl.Curl.CURL -> RIP.Ptr RIP.Void -> HsBindgen.Runtime.LibC.CSize -> RIP.Ptr HsBindgen.Runtime.LibC.CSize -> IO Generated.Curl.Curl.CURLcode)
curl_easy_recv =
  RIP.unsafePerformIO hs_bindgen_b867507cfdf79e08

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_get_curl_easy_send@
foreign import ccall unsafe "hs_bindgen_69b382b2467a5344" hs_bindgen_69b382b2467a5344_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_get_curl_easy_send@
hs_bindgen_69b382b2467a5344 :: IO (RIP.FunPtr (RIP.Ptr Generated.Curl.Curl.CURL -> PtrConst.PtrConst RIP.Void -> HsBindgen.Runtime.LibC.CSize -> RIP.Ptr HsBindgen.Runtime.LibC.CSize -> IO Generated.Curl.Curl.CURLcode))
hs_bindgen_69b382b2467a5344 =
  RIP.fromFFIType hs_bindgen_69b382b2467a5344_base

{-# NOINLINE curl_easy_send #-}
{-| __C declaration:__ @curl_easy_send@

    __defined at:__ @easy.h 107:22@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_send :: RIP.FunPtr (RIP.Ptr Generated.Curl.Curl.CURL -> PtrConst.PtrConst RIP.Void -> HsBindgen.Runtime.LibC.CSize -> RIP.Ptr HsBindgen.Runtime.LibC.CSize -> IO Generated.Curl.Curl.CURLcode)
curl_easy_send =
  RIP.unsafePerformIO hs_bindgen_69b382b2467a5344

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_get_curl_easy_upkeep@
foreign import ccall unsafe "hs_bindgen_8378dcd52db4e3d5" hs_bindgen_8378dcd52db4e3d5_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_get_curl_easy_upkeep@
hs_bindgen_8378dcd52db4e3d5 :: IO (RIP.FunPtr (RIP.Ptr Generated.Curl.Curl.CURL -> IO Generated.Curl.Curl.CURLcode))
hs_bindgen_8378dcd52db4e3d5 =
  RIP.fromFFIType hs_bindgen_8378dcd52db4e3d5_base

{-# NOINLINE curl_easy_upkeep #-}
{-| __C declaration:__ @curl_easy_upkeep@

    __defined at:__ @easy.h 117:22@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_upkeep :: RIP.FunPtr (RIP.Ptr Generated.Curl.Curl.CURL -> IO Generated.Curl.Curl.CURLcode)
curl_easy_upkeep =
  RIP.unsafePerformIO hs_bindgen_8378dcd52db4e3d5
