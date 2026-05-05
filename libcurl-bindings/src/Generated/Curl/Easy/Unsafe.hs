{-# LANGUAGE CApiFFI #-}
{-# LANGUAGE TemplateHaskell #-}
{-# OPTIONS_HADDOCK prune #-}

module Generated.Curl.Easy.Unsafe
    ( Generated.Curl.Easy.Unsafe.curl_easy_init
    , Generated.Curl.Easy.Unsafe.curl_easy_perform
    , Generated.Curl.Easy.Unsafe.curl_easy_cleanup
    , Generated.Curl.Easy.Unsafe.curl_easy_duphandle
    , Generated.Curl.Easy.Unsafe.curl_easy_reset
    , Generated.Curl.Easy.Unsafe.curl_easy_recv
    , Generated.Curl.Easy.Unsafe.curl_easy_send
    , Generated.Curl.Easy.Unsafe.curl_easy_upkeep
    )
  where

import qualified Generated.Curl.Curl
import qualified HsBindgen.Runtime.Internal.CAPI
import qualified HsBindgen.Runtime.Internal.Prelude as RIP
import qualified HsBindgen.Runtime.LibC
import qualified HsBindgen.Runtime.PtrConst as PtrConst

$(HsBindgen.Runtime.Internal.CAPI.addCSource (HsBindgen.Runtime.Internal.CAPI.unlines
  [ "#include <curl/curl.h>"
  , "CURL *hs_bindgen_162bd7902d7f128c (void)"
  , "{"
  , "  return (curl_easy_init)();"
  , "}"
  , "CURLcode hs_bindgen_9dee6d0b0b9f91ca ("
  , "  CURL *arg1"
  , ")"
  , "{"
  , "  return (curl_easy_perform)(arg1);"
  , "}"
  , "void hs_bindgen_9e059f051febca55 ("
  , "  CURL *arg1"
  , ")"
  , "{"
  , "  (curl_easy_cleanup)(arg1);"
  , "}"
  , "CURL *hs_bindgen_eee2cd204e0d2e9c ("
  , "  CURL *arg1"
  , ")"
  , "{"
  , "  return (curl_easy_duphandle)(arg1);"
  , "}"
  , "void hs_bindgen_ec22e7dbc613a109 ("
  , "  CURL *arg1"
  , ")"
  , "{"
  , "  (curl_easy_reset)(arg1);"
  , "}"
  , "CURLcode hs_bindgen_66cf49a04aee7002 ("
  , "  CURL *arg1,"
  , "  void *arg2,"
  , "  size_t arg3,"
  , "  size_t *arg4"
  , ")"
  , "{"
  , "  return (curl_easy_recv)(arg1, arg2, arg3, arg4);"
  , "}"
  , "CURLcode hs_bindgen_c140a5a055716718 ("
  , "  CURL *arg1,"
  , "  void const *arg2,"
  , "  size_t arg3,"
  , "  size_t *arg4"
  , ")"
  , "{"
  , "  return (curl_easy_send)(arg1, arg2, arg3, arg4);"
  , "}"
  , "CURLcode hs_bindgen_dd080de1bb15f53c ("
  , "  CURL *arg1"
  , ")"
  , "{"
  , "  return (curl_easy_upkeep)(arg1);"
  , "}"
  ]))

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Unsafe_curl_easy_init@
foreign import ccall unsafe "hs_bindgen_162bd7902d7f128c" hs_bindgen_162bd7902d7f128c_base ::
     IO (RIP.Ptr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Unsafe_curl_easy_init@
hs_bindgen_162bd7902d7f128c :: IO (RIP.Ptr Generated.Curl.Curl.CURL)
hs_bindgen_162bd7902d7f128c =
  RIP.fromFFIType hs_bindgen_162bd7902d7f128c_base

{-| __C declaration:__ @curl_easy_init@

    __defined at:__ @easy.h 41:19@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_init :: IO (RIP.Ptr Generated.Curl.Curl.CURL)
curl_easy_init = hs_bindgen_162bd7902d7f128c

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Unsafe_curl_easy_perform@
foreign import ccall unsafe "hs_bindgen_9dee6d0b0b9f91ca" hs_bindgen_9dee6d0b0b9f91ca_base ::
     RIP.Ptr RIP.Void
  -> IO RIP.Word32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Unsafe_curl_easy_perform@
hs_bindgen_9dee6d0b0b9f91ca ::
     RIP.Ptr Generated.Curl.Curl.CURL
  -> IO Generated.Curl.Curl.CURLcode
hs_bindgen_9dee6d0b0b9f91ca =
  RIP.fromFFIType hs_bindgen_9dee6d0b0b9f91ca_base

{-| __C declaration:__ @curl_easy_perform@

    __defined at:__ @easy.h 43:22@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_perform ::
     RIP.Ptr Generated.Curl.Curl.CURL
     -- ^ __C declaration:__ @curl@
  -> IO Generated.Curl.Curl.CURLcode
curl_easy_perform = hs_bindgen_9dee6d0b0b9f91ca

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Unsafe_curl_easy_cleanup@
foreign import ccall unsafe "hs_bindgen_9e059f051febca55" hs_bindgen_9e059f051febca55_base ::
     RIP.Ptr RIP.Void
  -> IO ()

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Unsafe_curl_easy_cleanup@
hs_bindgen_9e059f051febca55 ::
     RIP.Ptr Generated.Curl.Curl.CURL
  -> IO ()
hs_bindgen_9e059f051febca55 =
  RIP.fromFFIType hs_bindgen_9e059f051febca55_base

{-| __C declaration:__ @curl_easy_cleanup@

    __defined at:__ @easy.h 44:18@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_cleanup ::
     RIP.Ptr Generated.Curl.Curl.CURL
     -- ^ __C declaration:__ @curl@
  -> IO ()
curl_easy_cleanup = hs_bindgen_9e059f051febca55

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Unsafe_curl_easy_duphandle@
foreign import ccall unsafe "hs_bindgen_eee2cd204e0d2e9c" hs_bindgen_eee2cd204e0d2e9c_base ::
     RIP.Ptr RIP.Void
  -> IO (RIP.Ptr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Unsafe_curl_easy_duphandle@
hs_bindgen_eee2cd204e0d2e9c ::
     RIP.Ptr Generated.Curl.Curl.CURL
  -> IO (RIP.Ptr Generated.Curl.Curl.CURL)
hs_bindgen_eee2cd204e0d2e9c =
  RIP.fromFFIType hs_bindgen_eee2cd204e0d2e9c_base

{-| __C declaration:__ @curl_easy_duphandle@

    __defined at:__ @easy.h 73:19@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_duphandle ::
     RIP.Ptr Generated.Curl.Curl.CURL
     -- ^ __C declaration:__ @curl@
  -> IO (RIP.Ptr Generated.Curl.Curl.CURL)
curl_easy_duphandle = hs_bindgen_eee2cd204e0d2e9c

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Unsafe_curl_easy_reset@
foreign import ccall unsafe "hs_bindgen_ec22e7dbc613a109" hs_bindgen_ec22e7dbc613a109_base ::
     RIP.Ptr RIP.Void
  -> IO ()

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Unsafe_curl_easy_reset@
hs_bindgen_ec22e7dbc613a109 ::
     RIP.Ptr Generated.Curl.Curl.CURL
  -> IO ()
hs_bindgen_ec22e7dbc613a109 =
  RIP.fromFFIType hs_bindgen_ec22e7dbc613a109_base

{-| __C declaration:__ @curl_easy_reset@

    __defined at:__ @easy.h 86:18@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_reset ::
     RIP.Ptr Generated.Curl.Curl.CURL
     -- ^ __C declaration:__ @curl@
  -> IO ()
curl_easy_reset = hs_bindgen_ec22e7dbc613a109

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Unsafe_curl_easy_recv@
foreign import ccall unsafe "hs_bindgen_66cf49a04aee7002" hs_bindgen_66cf49a04aee7002_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> RIP.Word64
  -> RIP.Ptr RIP.Void
  -> IO RIP.Word32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Unsafe_curl_easy_recv@
hs_bindgen_66cf49a04aee7002 ::
     RIP.Ptr Generated.Curl.Curl.CURL
  -> RIP.Ptr RIP.Void
  -> HsBindgen.Runtime.LibC.CSize
  -> RIP.Ptr HsBindgen.Runtime.LibC.CSize
  -> IO Generated.Curl.Curl.CURLcode
hs_bindgen_66cf49a04aee7002 =
  RIP.fromFFIType hs_bindgen_66cf49a04aee7002_base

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
curl_easy_recv = hs_bindgen_66cf49a04aee7002

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Unsafe_curl_easy_send@
foreign import ccall unsafe "hs_bindgen_c140a5a055716718" hs_bindgen_c140a5a055716718_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> RIP.Word64
  -> RIP.Ptr RIP.Void
  -> IO RIP.Word32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Unsafe_curl_easy_send@
hs_bindgen_c140a5a055716718 ::
     RIP.Ptr Generated.Curl.Curl.CURL
  -> PtrConst.PtrConst RIP.Void
  -> HsBindgen.Runtime.LibC.CSize
  -> RIP.Ptr HsBindgen.Runtime.LibC.CSize
  -> IO Generated.Curl.Curl.CURLcode
hs_bindgen_c140a5a055716718 =
  RIP.fromFFIType hs_bindgen_c140a5a055716718_base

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
curl_easy_send = hs_bindgen_c140a5a055716718

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Unsafe_curl_easy_upkeep@
foreign import ccall unsafe "hs_bindgen_dd080de1bb15f53c" hs_bindgen_dd080de1bb15f53c_base ::
     RIP.Ptr RIP.Void
  -> IO RIP.Word32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Easy_Unsafe_curl_easy_upkeep@
hs_bindgen_dd080de1bb15f53c ::
     RIP.Ptr Generated.Curl.Curl.CURL
  -> IO Generated.Curl.Curl.CURLcode
hs_bindgen_dd080de1bb15f53c =
  RIP.fromFFIType hs_bindgen_dd080de1bb15f53c_base

{-| __C declaration:__ @curl_easy_upkeep@

    __defined at:__ @easy.h 117:22@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_upkeep ::
     RIP.Ptr Generated.Curl.Curl.CURL
     -- ^ __C declaration:__ @curl@
  -> IO Generated.Curl.Curl.CURLcode
curl_easy_upkeep = hs_bindgen_dd080de1bb15f53c
