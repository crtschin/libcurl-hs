{-# LANGUAGE CApiFFI #-}
{-# LANGUAGE TemplateHaskell #-}
{-# OPTIONS_HADDOCK prune #-}

module Generated.Curl.Curl.FunPtr
    ( Generated.Curl.Curl.FunPtr.curl_easy_header
    , Generated.Curl.Curl.FunPtr.curl_easy_nextheader
    , Generated.Curl.Curl.FunPtr.curl_strequal
    , Generated.Curl.Curl.FunPtr.curl_strnequal
    , Generated.Curl.Curl.FunPtr.curl_mime_init
    , Generated.Curl.Curl.FunPtr.curl_mime_free
    , Generated.Curl.Curl.FunPtr.curl_mime_addpart
    , Generated.Curl.Curl.FunPtr.curl_mime_name
    , Generated.Curl.Curl.FunPtr.curl_mime_filename
    , Generated.Curl.Curl.FunPtr.curl_mime_type
    , Generated.Curl.Curl.FunPtr.curl_mime_encoder
    , Generated.Curl.Curl.FunPtr.curl_mime_data
    , Generated.Curl.Curl.FunPtr.curl_mime_filedata
    , Generated.Curl.Curl.FunPtr.curl_mime_data_cb
    , Generated.Curl.Curl.FunPtr.curl_mime_subparts
    , Generated.Curl.Curl.FunPtr.curl_mime_headers
    , Generated.Curl.Curl.FunPtr.curl_getenv
    , Generated.Curl.Curl.FunPtr.curl_version
    , Generated.Curl.Curl.FunPtr.curl_easy_escape
    , Generated.Curl.Curl.FunPtr.curl_escape
    , Generated.Curl.Curl.FunPtr.curl_easy_unescape
    , Generated.Curl.Curl.FunPtr.curl_unescape
    , Generated.Curl.Curl.FunPtr.curl_free
    , Generated.Curl.Curl.FunPtr.curl_global_init
    , Generated.Curl.Curl.FunPtr.curl_global_init_mem
    , Generated.Curl.Curl.FunPtr.curl_global_cleanup
    , Generated.Curl.Curl.FunPtr.curl_global_trace
    , Generated.Curl.Curl.FunPtr.curl_global_sslset
    , Generated.Curl.Curl.FunPtr.curl_slist_append
    , Generated.Curl.Curl.FunPtr.curl_slist_free_all
    , Generated.Curl.Curl.FunPtr.curl_getdate
    , Generated.Curl.Curl.FunPtr.curl_share_init
    , Generated.Curl.Curl.FunPtr.curl_share_cleanup
    , Generated.Curl.Curl.FunPtr.curl_version_info
    , Generated.Curl.Curl.FunPtr.curl_easy_strerror
    , Generated.Curl.Curl.FunPtr.curl_share_strerror
    , Generated.Curl.Curl.FunPtr.curl_easy_pause
    , Generated.Curl.Curl.FunPtr.curl_easy_ssls_import
    , Generated.Curl.Curl.FunPtr.curl_easy_ssls_export
    )
  where

import qualified HsBindgen.Runtime.Internal.CAPI
import qualified HsBindgen.Runtime.Internal.Prelude as RIP
import qualified HsBindgen.Runtime.LibC
import qualified HsBindgen.Runtime.PtrConst as PtrConst
import Generated.Curl.Curl

$(HsBindgen.Runtime.Internal.CAPI.addCSource (HsBindgen.Runtime.Internal.CAPI.unlines
  [ "#include <curl/curl.h>"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_easy_header */"
  , "__attribute__ ((const))"
  , "CURLHcode (*hs_bindgen_9c9be084963ed276 (void)) ("
  , "  CURL *arg1,"
  , "  char const *arg2,"
  , "  size_t arg3,"
  , "  unsigned int arg4,"
  , "  signed int arg5,"
  , "  struct curl_header **arg6"
  , ")"
  , "{"
  , "  return &curl_easy_header;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_easy_nextheader */"
  , "__attribute__ ((const))"
  , "struct curl_header *(*hs_bindgen_cd365156b6d754dc (void)) ("
  , "  CURL *arg1,"
  , "  unsigned int arg2,"
  , "  signed int arg3,"
  , "  struct curl_header *arg4"
  , ")"
  , "{"
  , "  return &curl_easy_nextheader;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_strequal */"
  , "__attribute__ ((const))"
  , "signed int (*hs_bindgen_c85e4780f6f09da6 (void)) ("
  , "  char const *arg1,"
  , "  char const *arg2"
  , ")"
  , "{"
  , "  return &curl_strequal;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_strnequal */"
  , "__attribute__ ((const))"
  , "signed int (*hs_bindgen_f5186ddd7db257e7 (void)) ("
  , "  char const *arg1,"
  , "  char const *arg2,"
  , "  size_t arg3"
  , ")"
  , "{"
  , "  return &curl_strnequal;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_mime_init */"
  , "__attribute__ ((const))"
  , "curl_mime *(*hs_bindgen_84576b3d5bbec243 (void)) ("
  , "  CURL *arg1"
  , ")"
  , "{"
  , "  return &curl_mime_init;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_mime_free */"
  , "__attribute__ ((const))"
  , "void (*hs_bindgen_4097680a3e2dd699 (void)) ("
  , "  curl_mime *arg1"
  , ")"
  , "{"
  , "  return &curl_mime_free;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_mime_addpart */"
  , "__attribute__ ((const))"
  , "curl_mimepart *(*hs_bindgen_25dce966c8eb20b5 (void)) ("
  , "  curl_mime *arg1"
  , ")"
  , "{"
  , "  return &curl_mime_addpart;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_mime_name */"
  , "__attribute__ ((const))"
  , "CURLcode (*hs_bindgen_b92e4ab1d4c13bf1 (void)) ("
  , "  curl_mimepart *arg1,"
  , "  char const *arg2"
  , ")"
  , "{"
  , "  return &curl_mime_name;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_mime_filename */"
  , "__attribute__ ((const))"
  , "CURLcode (*hs_bindgen_b38558238de2ea57 (void)) ("
  , "  curl_mimepart *arg1,"
  , "  char const *arg2"
  , ")"
  , "{"
  , "  return &curl_mime_filename;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_mime_type */"
  , "__attribute__ ((const))"
  , "CURLcode (*hs_bindgen_3d07597dc2266044 (void)) ("
  , "  curl_mimepart *arg1,"
  , "  char const *arg2"
  , ")"
  , "{"
  , "  return &curl_mime_type;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_mime_encoder */"
  , "__attribute__ ((const))"
  , "CURLcode (*hs_bindgen_c75603c01f768e04 (void)) ("
  , "  curl_mimepart *arg1,"
  , "  char const *arg2"
  , ")"
  , "{"
  , "  return &curl_mime_encoder;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_mime_data */"
  , "__attribute__ ((const))"
  , "CURLcode (*hs_bindgen_32a90da5d32ff1f8 (void)) ("
  , "  curl_mimepart *arg1,"
  , "  char const *arg2,"
  , "  size_t arg3"
  , ")"
  , "{"
  , "  return &curl_mime_data;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_mime_filedata */"
  , "__attribute__ ((const))"
  , "CURLcode (*hs_bindgen_7a48fb5977223df2 (void)) ("
  , "  curl_mimepart *arg1,"
  , "  char const *arg2"
  , ")"
  , "{"
  , "  return &curl_mime_filedata;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_mime_data_cb */"
  , "__attribute__ ((const))"
  , "CURLcode (*hs_bindgen_88803e3a0ed8daac (void)) ("
  , "  curl_mimepart *arg1,"
  , "  curl_off_t arg2,"
  , "  curl_read_callback arg3,"
  , "  curl_seek_callback arg4,"
  , "  curl_free_callback arg5,"
  , "  void *arg6"
  , ")"
  , "{"
  , "  return &curl_mime_data_cb;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_mime_subparts */"
  , "__attribute__ ((const))"
  , "CURLcode (*hs_bindgen_a58a8a05463a78ca (void)) ("
  , "  curl_mimepart *arg1,"
  , "  curl_mime *arg2"
  , ")"
  , "{"
  , "  return &curl_mime_subparts;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_mime_headers */"
  , "__attribute__ ((const))"
  , "CURLcode (*hs_bindgen_78a2c468e700af25 (void)) ("
  , "  curl_mimepart *arg1,"
  , "  struct curl_slist *arg2,"
  , "  signed int arg3"
  , ")"
  , "{"
  , "  return &curl_mime_headers;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_getenv */"
  , "__attribute__ ((const))"
  , "char *(*hs_bindgen_33f948adf7558769 (void)) ("
  , "  char const *arg1"
  , ")"
  , "{"
  , "  return &curl_getenv;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_version */"
  , "__attribute__ ((const))"
  , "char *(*hs_bindgen_255cc4b92771a7aa (void)) (void)"
  , "{"
  , "  return &curl_version;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_easy_escape */"
  , "__attribute__ ((const))"
  , "char *(*hs_bindgen_ef5e36d59d7c5892 (void)) ("
  , "  CURL *arg1,"
  , "  char const *arg2,"
  , "  signed int arg3"
  , ")"
  , "{"
  , "  return &curl_easy_escape;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_escape */"
  , "__attribute__ ((const))"
  , "char *(*hs_bindgen_0ad57236b3168309 (void)) ("
  , "  char const *arg1,"
  , "  signed int arg2"
  , ")"
  , "{"
  , "  return &curl_escape;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_easy_unescape */"
  , "__attribute__ ((const))"
  , "char *(*hs_bindgen_1d4146c27d024242 (void)) ("
  , "  CURL *arg1,"
  , "  char const *arg2,"
  , "  signed int arg3,"
  , "  signed int *arg4"
  , ")"
  , "{"
  , "  return &curl_easy_unescape;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_unescape */"
  , "__attribute__ ((const))"
  , "char *(*hs_bindgen_23599568a3dcf037 (void)) ("
  , "  char const *arg1,"
  , "  signed int arg2"
  , ")"
  , "{"
  , "  return &curl_unescape;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_free */"
  , "__attribute__ ((const))"
  , "void (*hs_bindgen_162cf5047803fe03 (void)) ("
  , "  void *arg1"
  , ")"
  , "{"
  , "  return &curl_free;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_global_init */"
  , "__attribute__ ((const))"
  , "CURLcode (*hs_bindgen_0a0311cd0d6fb69a (void)) ("
  , "  signed long arg1"
  , ")"
  , "{"
  , "  return &curl_global_init;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_global_init_mem */"
  , "__attribute__ ((const))"
  , "CURLcode (*hs_bindgen_6268f72f1672f506 (void)) ("
  , "  signed long arg1,"
  , "  curl_malloc_callback arg2,"
  , "  curl_free_callback arg3,"
  , "  curl_realloc_callback arg4,"
  , "  curl_strdup_callback arg5,"
  , "  curl_calloc_callback arg6"
  , ")"
  , "{"
  , "  return &curl_global_init_mem;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_global_cleanup */"
  , "__attribute__ ((const))"
  , "void (*hs_bindgen_9e6845aa33914046 (void)) (void)"
  , "{"
  , "  return &curl_global_cleanup;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_global_trace */"
  , "__attribute__ ((const))"
  , "CURLcode (*hs_bindgen_c43a02451d9a593a (void)) ("
  , "  char const *arg1"
  , ")"
  , "{"
  , "  return &curl_global_trace;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_global_sslset */"
  , "__attribute__ ((const))"
  , "CURLsslset (*hs_bindgen_1e422403361ba416 (void)) ("
  , "  curl_sslbackend arg1,"
  , "  char const *arg2,"
  , "  curl_ssl_backend const ***arg3"
  , ")"
  , "{"
  , "  return &curl_global_sslset;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_slist_append */"
  , "__attribute__ ((const))"
  , "struct curl_slist *(*hs_bindgen_11d9f8eb94a2a0c1 (void)) ("
  , "  struct curl_slist *arg1,"
  , "  char const *arg2"
  , ")"
  , "{"
  , "  return &curl_slist_append;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_slist_free_all */"
  , "__attribute__ ((const))"
  , "void (*hs_bindgen_bc01dadb1428928e (void)) ("
  , "  struct curl_slist *arg1"
  , ")"
  , "{"
  , "  return &curl_slist_free_all;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_getdate */"
  , "__attribute__ ((const))"
  , "time_t (*hs_bindgen_6dbe784f73a5e87e (void)) ("
  , "  char const *arg1,"
  , "  time_t const *arg2"
  , ")"
  , "{"
  , "  return &curl_getdate;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_share_init */"
  , "__attribute__ ((const))"
  , "CURLSH *(*hs_bindgen_3f60b9a4f418d7fa (void)) (void)"
  , "{"
  , "  return &curl_share_init;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_share_cleanup */"
  , "__attribute__ ((const))"
  , "CURLSHcode (*hs_bindgen_190735877f475147 (void)) ("
  , "  CURLSH *arg1"
  , ")"
  , "{"
  , "  return &curl_share_cleanup;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_version_info */"
  , "__attribute__ ((const))"
  , "curl_version_info_data *(*hs_bindgen_5890f630d82ce422 (void)) ("
  , "  CURLversion arg1"
  , ")"
  , "{"
  , "  return &curl_version_info;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_easy_strerror */"
  , "__attribute__ ((const))"
  , "char const *(*hs_bindgen_0eb12f87da88838b (void)) ("
  , "  CURLcode arg1"
  , ")"
  , "{"
  , "  return &curl_easy_strerror;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_share_strerror */"
  , "__attribute__ ((const))"
  , "char const *(*hs_bindgen_4664646c6e454ad4 (void)) ("
  , "  CURLSHcode arg1"
  , ")"
  , "{"
  , "  return &curl_share_strerror;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_easy_pause */"
  , "__attribute__ ((const))"
  , "CURLcode (*hs_bindgen_914435ae3fec37d5 (void)) ("
  , "  CURL *arg1,"
  , "  signed int arg2"
  , ")"
  , "{"
  , "  return &curl_easy_pause;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_easy_ssls_import */"
  , "__attribute__ ((const))"
  , "CURLcode (*hs_bindgen_22a8e90991555c82 (void)) ("
  , "  CURL *arg1,"
  , "  char const *arg2,"
  , "  unsigned char const *arg3,"
  , "  size_t arg4,"
  , "  unsigned char const *arg5,"
  , "  size_t arg6"
  , ")"
  , "{"
  , "  return &curl_easy_ssls_import;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_easy_ssls_export */"
  , "__attribute__ ((const))"
  , "CURLcode (*hs_bindgen_6292dd256f916b06 (void)) ("
  , "  CURL *arg1,"
  , "  curl_ssls_export_cb *arg2,"
  , "  void *arg3"
  , ")"
  , "{"
  , "  return &curl_easy_ssls_export;"
  , "}"
  ]))

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_easy_header@
foreign import ccall unsafe "hs_bindgen_9c9be084963ed276" hs_bindgen_9c9be084963ed276_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_easy_header@
hs_bindgen_9c9be084963ed276 :: IO (RIP.FunPtr (RIP.Ptr CURL -> PtrConst.PtrConst RIP.CChar -> HsBindgen.Runtime.LibC.CSize -> RIP.CUInt -> RIP.CInt -> RIP.Ptr (RIP.Ptr Curl_header) -> IO CURLHcode))
hs_bindgen_9c9be084963ed276 =
  RIP.fromFFIType hs_bindgen_9c9be084963ed276_base

{-# NOINLINE curl_easy_header #-}
{-| __C declaration:__ @curl_easy_header@

    __defined at:__ @header.h 58:23@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_header :: RIP.FunPtr (RIP.Ptr CURL -> PtrConst.PtrConst RIP.CChar -> HsBindgen.Runtime.LibC.CSize -> RIP.CUInt -> RIP.CInt -> RIP.Ptr (RIP.Ptr Curl_header) -> IO CURLHcode)
curl_easy_header =
  RIP.unsafePerformIO hs_bindgen_9c9be084963ed276

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_easy_nextheader@
foreign import ccall unsafe "hs_bindgen_cd365156b6d754dc" hs_bindgen_cd365156b6d754dc_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_easy_nextheader@
hs_bindgen_cd365156b6d754dc :: IO (RIP.FunPtr (RIP.Ptr CURL -> RIP.CUInt -> RIP.CInt -> RIP.Ptr Curl_header -> IO (RIP.Ptr Curl_header)))
hs_bindgen_cd365156b6d754dc =
  RIP.fromFFIType hs_bindgen_cd365156b6d754dc_base

{-# NOINLINE curl_easy_nextheader #-}
{-| __C declaration:__ @curl_easy_nextheader@

    __defined at:__ @header.h 65:33@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_nextheader :: RIP.FunPtr (RIP.Ptr CURL -> RIP.CUInt -> RIP.CInt -> RIP.Ptr Curl_header -> IO (RIP.Ptr Curl_header))
curl_easy_nextheader =
  RIP.unsafePerformIO hs_bindgen_cd365156b6d754dc

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_strequal@
foreign import ccall unsafe "hs_bindgen_c85e4780f6f09da6" hs_bindgen_c85e4780f6f09da6_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_strequal@
hs_bindgen_c85e4780f6f09da6 :: IO (RIP.FunPtr (PtrConst.PtrConst RIP.CChar -> PtrConst.PtrConst RIP.CChar -> IO RIP.CInt))
hs_bindgen_c85e4780f6f09da6 =
  RIP.fromFFIType hs_bindgen_c85e4780f6f09da6_base

{-# NOINLINE curl_strequal #-}
{-| __C declaration:__ @curl_strequal@

    __defined at:__ @curl\/curl.h 2423:17@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_strequal :: RIP.FunPtr (PtrConst.PtrConst RIP.CChar -> PtrConst.PtrConst RIP.CChar -> IO RIP.CInt)
curl_strequal =
  RIP.unsafePerformIO hs_bindgen_c85e4780f6f09da6

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_strnequal@
foreign import ccall unsafe "hs_bindgen_f5186ddd7db257e7" hs_bindgen_f5186ddd7db257e7_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_strnequal@
hs_bindgen_f5186ddd7db257e7 :: IO (RIP.FunPtr (PtrConst.PtrConst RIP.CChar -> PtrConst.PtrConst RIP.CChar -> HsBindgen.Runtime.LibC.CSize -> IO RIP.CInt))
hs_bindgen_f5186ddd7db257e7 =
  RIP.fromFFIType hs_bindgen_f5186ddd7db257e7_base

{-# NOINLINE curl_strnequal #-}
{-| __C declaration:__ @curl_strnequal@

    __defined at:__ @curl\/curl.h 2424:17@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_strnequal :: RIP.FunPtr (PtrConst.PtrConst RIP.CChar -> PtrConst.PtrConst RIP.CChar -> HsBindgen.Runtime.LibC.CSize -> IO RIP.CInt)
curl_strnequal =
  RIP.unsafePerformIO hs_bindgen_f5186ddd7db257e7

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_mime_init@
foreign import ccall unsafe "hs_bindgen_84576b3d5bbec243" hs_bindgen_84576b3d5bbec243_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_mime_init@
hs_bindgen_84576b3d5bbec243 :: IO (RIP.FunPtr (RIP.Ptr CURL -> IO (RIP.Ptr Curl_mime)))
hs_bindgen_84576b3d5bbec243 =
  RIP.fromFFIType hs_bindgen_84576b3d5bbec243_base

{-# NOINLINE curl_mime_init #-}
{-| __C declaration:__ @curl_mime_init@

    __defined at:__ @curl\/curl.h 2441:24@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_mime_init :: RIP.FunPtr (RIP.Ptr CURL -> IO (RIP.Ptr Curl_mime))
curl_mime_init =
  RIP.unsafePerformIO hs_bindgen_84576b3d5bbec243

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_mime_free@
foreign import ccall unsafe "hs_bindgen_4097680a3e2dd699" hs_bindgen_4097680a3e2dd699_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_mime_free@
hs_bindgen_4097680a3e2dd699 :: IO (RIP.FunPtr (RIP.Ptr Curl_mime -> IO ()))
hs_bindgen_4097680a3e2dd699 =
  RIP.fromFFIType hs_bindgen_4097680a3e2dd699_base

{-# NOINLINE curl_mime_free #-}
{-| __C declaration:__ @curl_mime_free@

    __defined at:__ @curl\/curl.h 2450:18@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_mime_free :: RIP.FunPtr (RIP.Ptr Curl_mime -> IO ())
curl_mime_free =
  RIP.unsafePerformIO hs_bindgen_4097680a3e2dd699

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_mime_addpart@
foreign import ccall unsafe "hs_bindgen_25dce966c8eb20b5" hs_bindgen_25dce966c8eb20b5_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_mime_addpart@
hs_bindgen_25dce966c8eb20b5 :: IO (RIP.FunPtr (RIP.Ptr Curl_mime -> IO (RIP.Ptr Curl_mimepart)))
hs_bindgen_25dce966c8eb20b5 =
  RIP.fromFFIType hs_bindgen_25dce966c8eb20b5_base

{-# NOINLINE curl_mime_addpart #-}
{-| __C declaration:__ @curl_mime_addpart@

    __defined at:__ @curl\/curl.h 2460:28@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_mime_addpart :: RIP.FunPtr (RIP.Ptr Curl_mime -> IO (RIP.Ptr Curl_mimepart))
curl_mime_addpart =
  RIP.unsafePerformIO hs_bindgen_25dce966c8eb20b5

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_mime_name@
foreign import ccall unsafe "hs_bindgen_b92e4ab1d4c13bf1" hs_bindgen_b92e4ab1d4c13bf1_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_mime_name@
hs_bindgen_b92e4ab1d4c13bf1 :: IO (RIP.FunPtr (RIP.Ptr Curl_mimepart -> PtrConst.PtrConst RIP.CChar -> IO CURLcode))
hs_bindgen_b92e4ab1d4c13bf1 =
  RIP.fromFFIType hs_bindgen_b92e4ab1d4c13bf1_base

{-# NOINLINE curl_mime_name #-}
{-| __C declaration:__ @curl_mime_name@

    __defined at:__ @curl\/curl.h 2469:22@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_mime_name :: RIP.FunPtr (RIP.Ptr Curl_mimepart -> PtrConst.PtrConst RIP.CChar -> IO CURLcode)
curl_mime_name =
  RIP.unsafePerformIO hs_bindgen_b92e4ab1d4c13bf1

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_mime_filename@
foreign import ccall unsafe "hs_bindgen_b38558238de2ea57" hs_bindgen_b38558238de2ea57_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_mime_filename@
hs_bindgen_b38558238de2ea57 :: IO (RIP.FunPtr (RIP.Ptr Curl_mimepart -> PtrConst.PtrConst RIP.CChar -> IO CURLcode))
hs_bindgen_b38558238de2ea57 =
  RIP.fromFFIType hs_bindgen_b38558238de2ea57_base

{-# NOINLINE curl_mime_filename #-}
{-| __C declaration:__ @curl_mime_filename@

    __defined at:__ @curl\/curl.h 2478:22@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_mime_filename :: RIP.FunPtr (RIP.Ptr Curl_mimepart -> PtrConst.PtrConst RIP.CChar -> IO CURLcode)
curl_mime_filename =
  RIP.unsafePerformIO hs_bindgen_b38558238de2ea57

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_mime_type@
foreign import ccall unsafe "hs_bindgen_3d07597dc2266044" hs_bindgen_3d07597dc2266044_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_mime_type@
hs_bindgen_3d07597dc2266044 :: IO (RIP.FunPtr (RIP.Ptr Curl_mimepart -> PtrConst.PtrConst RIP.CChar -> IO CURLcode))
hs_bindgen_3d07597dc2266044 =
  RIP.fromFFIType hs_bindgen_3d07597dc2266044_base

{-# NOINLINE curl_mime_type #-}
{-| __C declaration:__ @curl_mime_type@

    __defined at:__ @curl\/curl.h 2488:22@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_mime_type :: RIP.FunPtr (RIP.Ptr Curl_mimepart -> PtrConst.PtrConst RIP.CChar -> IO CURLcode)
curl_mime_type =
  RIP.unsafePerformIO hs_bindgen_3d07597dc2266044

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_mime_encoder@
foreign import ccall unsafe "hs_bindgen_c75603c01f768e04" hs_bindgen_c75603c01f768e04_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_mime_encoder@
hs_bindgen_c75603c01f768e04 :: IO (RIP.FunPtr (RIP.Ptr Curl_mimepart -> PtrConst.PtrConst RIP.CChar -> IO CURLcode))
hs_bindgen_c75603c01f768e04 =
  RIP.fromFFIType hs_bindgen_c75603c01f768e04_base

{-# NOINLINE curl_mime_encoder #-}
{-| __C declaration:__ @curl_mime_encoder@

    __defined at:__ @curl\/curl.h 2497:22@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_mime_encoder :: RIP.FunPtr (RIP.Ptr Curl_mimepart -> PtrConst.PtrConst RIP.CChar -> IO CURLcode)
curl_mime_encoder =
  RIP.unsafePerformIO hs_bindgen_c75603c01f768e04

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_mime_data@
foreign import ccall unsafe "hs_bindgen_32a90da5d32ff1f8" hs_bindgen_32a90da5d32ff1f8_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_mime_data@
hs_bindgen_32a90da5d32ff1f8 :: IO (RIP.FunPtr (RIP.Ptr Curl_mimepart -> PtrConst.PtrConst RIP.CChar -> HsBindgen.Runtime.LibC.CSize -> IO CURLcode))
hs_bindgen_32a90da5d32ff1f8 =
  RIP.fromFFIType hs_bindgen_32a90da5d32ff1f8_base

{-# NOINLINE curl_mime_data #-}
{-| __C declaration:__ @curl_mime_data@

    __defined at:__ @curl\/curl.h 2507:22@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_mime_data :: RIP.FunPtr (RIP.Ptr Curl_mimepart -> PtrConst.PtrConst RIP.CChar -> HsBindgen.Runtime.LibC.CSize -> IO CURLcode)
curl_mime_data =
  RIP.unsafePerformIO hs_bindgen_32a90da5d32ff1f8

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_mime_filedata@
foreign import ccall unsafe "hs_bindgen_7a48fb5977223df2" hs_bindgen_7a48fb5977223df2_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_mime_filedata@
hs_bindgen_7a48fb5977223df2 :: IO (RIP.FunPtr (RIP.Ptr Curl_mimepart -> PtrConst.PtrConst RIP.CChar -> IO CURLcode))
hs_bindgen_7a48fb5977223df2 =
  RIP.fromFFIType hs_bindgen_7a48fb5977223df2_base

{-# NOINLINE curl_mime_filedata #-}
{-| __C declaration:__ @curl_mime_filedata@

    __defined at:__ @curl\/curl.h 2517:22@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_mime_filedata :: RIP.FunPtr (RIP.Ptr Curl_mimepart -> PtrConst.PtrConst RIP.CChar -> IO CURLcode)
curl_mime_filedata =
  RIP.unsafePerformIO hs_bindgen_7a48fb5977223df2

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_mime_data_cb@
foreign import ccall unsafe "hs_bindgen_88803e3a0ed8daac" hs_bindgen_88803e3a0ed8daac_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_mime_data_cb@
hs_bindgen_88803e3a0ed8daac :: IO (RIP.FunPtr (RIP.Ptr Curl_mimepart -> Curl_off_t -> Curl_read_callback -> Curl_seek_callback -> Curl_free_callback -> RIP.Ptr RIP.Void -> IO CURLcode))
hs_bindgen_88803e3a0ed8daac =
  RIP.fromFFIType hs_bindgen_88803e3a0ed8daac_base

{-# NOINLINE curl_mime_data_cb #-}
{-| __C declaration:__ @curl_mime_data_cb@

    __defined at:__ @curl\/curl.h 2527:22@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_mime_data_cb :: RIP.FunPtr (RIP.Ptr Curl_mimepart -> Curl_off_t -> Curl_read_callback -> Curl_seek_callback -> Curl_free_callback -> RIP.Ptr RIP.Void -> IO CURLcode)
curl_mime_data_cb =
  RIP.unsafePerformIO hs_bindgen_88803e3a0ed8daac

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_mime_subparts@
foreign import ccall unsafe "hs_bindgen_a58a8a05463a78ca" hs_bindgen_a58a8a05463a78ca_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_mime_subparts@
hs_bindgen_a58a8a05463a78ca :: IO (RIP.FunPtr (RIP.Ptr Curl_mimepart -> RIP.Ptr Curl_mime -> IO CURLcode))
hs_bindgen_a58a8a05463a78ca =
  RIP.fromFFIType hs_bindgen_a58a8a05463a78ca_base

{-# NOINLINE curl_mime_subparts #-}
{-| __C declaration:__ @curl_mime_subparts@

    __defined at:__ @curl\/curl.h 2541:22@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_mime_subparts :: RIP.FunPtr (RIP.Ptr Curl_mimepart -> RIP.Ptr Curl_mime -> IO CURLcode)
curl_mime_subparts =
  RIP.unsafePerformIO hs_bindgen_a58a8a05463a78ca

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_mime_headers@
foreign import ccall unsafe "hs_bindgen_78a2c468e700af25" hs_bindgen_78a2c468e700af25_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_mime_headers@
hs_bindgen_78a2c468e700af25 :: IO (RIP.FunPtr (RIP.Ptr Curl_mimepart -> RIP.Ptr Curl_slist -> RIP.CInt -> IO CURLcode))
hs_bindgen_78a2c468e700af25 =
  RIP.fromFFIType hs_bindgen_78a2c468e700af25_base

{-# NOINLINE curl_mime_headers #-}
{-| __C declaration:__ @curl_mime_headers@

    __defined at:__ @curl\/curl.h 2550:22@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_mime_headers :: RIP.FunPtr (RIP.Ptr Curl_mimepart -> RIP.Ptr Curl_slist -> RIP.CInt -> IO CURLcode)
curl_mime_headers =
  RIP.unsafePerformIO hs_bindgen_78a2c468e700af25

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_getenv@
foreign import ccall unsafe "hs_bindgen_33f948adf7558769" hs_bindgen_33f948adf7558769_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_getenv@
hs_bindgen_33f948adf7558769 :: IO (RIP.FunPtr (PtrConst.PtrConst RIP.CChar -> IO (RIP.Ptr RIP.CChar)))
hs_bindgen_33f948adf7558769 =
  RIP.fromFFIType hs_bindgen_33f948adf7558769_base

{-# NOINLINE curl_getenv #-}
{-| __C declaration:__ @curl_getenv@

    __defined at:__ @curl\/curl.h 2678:19@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_getenv :: RIP.FunPtr (PtrConst.PtrConst RIP.CChar -> IO (RIP.Ptr RIP.CChar))
curl_getenv =
  RIP.unsafePerformIO hs_bindgen_33f948adf7558769

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_version@
foreign import ccall unsafe "hs_bindgen_255cc4b92771a7aa" hs_bindgen_255cc4b92771a7aa_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_version@
hs_bindgen_255cc4b92771a7aa :: IO (RIP.FunPtr (IO (RIP.Ptr RIP.CChar)))
hs_bindgen_255cc4b92771a7aa =
  RIP.fromFFIType hs_bindgen_255cc4b92771a7aa_base

{-# NOINLINE curl_version #-}
{-| __C declaration:__ @curl_version@

    __defined at:__ @curl\/curl.h 2687:19@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_version :: RIP.FunPtr (IO (RIP.Ptr RIP.CChar))
curl_version =
  RIP.unsafePerformIO hs_bindgen_255cc4b92771a7aa

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_easy_escape@
foreign import ccall unsafe "hs_bindgen_ef5e36d59d7c5892" hs_bindgen_ef5e36d59d7c5892_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_easy_escape@
hs_bindgen_ef5e36d59d7c5892 :: IO (RIP.FunPtr (RIP.Ptr CURL -> PtrConst.PtrConst RIP.CChar -> RIP.CInt -> IO (RIP.Ptr RIP.CChar)))
hs_bindgen_ef5e36d59d7c5892 =
  RIP.fromFFIType hs_bindgen_ef5e36d59d7c5892_base

{-# NOINLINE curl_easy_escape #-}
{-| __C declaration:__ @curl_easy_escape@

    __defined at:__ @curl\/curl.h 2698:19@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_easy_escape :: RIP.FunPtr (RIP.Ptr CURL -> PtrConst.PtrConst RIP.CChar -> RIP.CInt -> IO (RIP.Ptr RIP.CChar))
curl_easy_escape =
  RIP.unsafePerformIO hs_bindgen_ef5e36d59d7c5892

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_escape@
foreign import ccall unsafe "hs_bindgen_0ad57236b3168309" hs_bindgen_0ad57236b3168309_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_escape@
hs_bindgen_0ad57236b3168309 :: IO (RIP.FunPtr (PtrConst.PtrConst RIP.CChar -> RIP.CInt -> IO (RIP.Ptr RIP.CChar)))
hs_bindgen_0ad57236b3168309 =
  RIP.fromFFIType hs_bindgen_0ad57236b3168309_base

{-# NOINLINE curl_escape #-}
{-| __C declaration:__ @curl_escape@

    __defined at:__ @curl\/curl.h 2703:19@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_escape :: RIP.FunPtr (PtrConst.PtrConst RIP.CChar -> RIP.CInt -> IO (RIP.Ptr RIP.CChar))
curl_escape =
  RIP.unsafePerformIO hs_bindgen_0ad57236b3168309

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_easy_unescape@
foreign import ccall unsafe "hs_bindgen_1d4146c27d024242" hs_bindgen_1d4146c27d024242_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_easy_unescape@
hs_bindgen_1d4146c27d024242 :: IO (RIP.FunPtr (RIP.Ptr CURL -> PtrConst.PtrConst RIP.CChar -> RIP.CInt -> RIP.Ptr RIP.CInt -> IO (RIP.Ptr RIP.CChar)))
hs_bindgen_1d4146c27d024242 =
  RIP.fromFFIType hs_bindgen_1d4146c27d024242_base

{-# NOINLINE curl_easy_unescape #-}
{-| __C declaration:__ @curl_easy_unescape@

    __defined at:__ @curl\/curl.h 2717:19@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_easy_unescape :: RIP.FunPtr (RIP.Ptr CURL -> PtrConst.PtrConst RIP.CChar -> RIP.CInt -> RIP.Ptr RIP.CInt -> IO (RIP.Ptr RIP.CChar))
curl_easy_unescape =
  RIP.unsafePerformIO hs_bindgen_1d4146c27d024242

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_unescape@
foreign import ccall unsafe "hs_bindgen_23599568a3dcf037" hs_bindgen_23599568a3dcf037_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_unescape@
hs_bindgen_23599568a3dcf037 :: IO (RIP.FunPtr (PtrConst.PtrConst RIP.CChar -> RIP.CInt -> IO (RIP.Ptr RIP.CChar)))
hs_bindgen_23599568a3dcf037 =
  RIP.fromFFIType hs_bindgen_23599568a3dcf037_base

{-# NOINLINE curl_unescape #-}
{-| __C declaration:__ @curl_unescape@

    __defined at:__ @curl\/curl.h 2723:19@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_unescape :: RIP.FunPtr (PtrConst.PtrConst RIP.CChar -> RIP.CInt -> IO (RIP.Ptr RIP.CChar))
curl_unescape =
  RIP.unsafePerformIO hs_bindgen_23599568a3dcf037

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_free@
foreign import ccall unsafe "hs_bindgen_162cf5047803fe03" hs_bindgen_162cf5047803fe03_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_free@
hs_bindgen_162cf5047803fe03 :: IO (RIP.FunPtr (RIP.Ptr RIP.Void -> IO ()))
hs_bindgen_162cf5047803fe03 =
  RIP.fromFFIType hs_bindgen_162cf5047803fe03_base

{-# NOINLINE curl_free #-}
{-| __C declaration:__ @curl_free@

    __defined at:__ @curl\/curl.h 2734:18@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_free :: RIP.FunPtr (RIP.Ptr RIP.Void -> IO ())
curl_free =
  RIP.unsafePerformIO hs_bindgen_162cf5047803fe03

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_global_init@
foreign import ccall unsafe "hs_bindgen_0a0311cd0d6fb69a" hs_bindgen_0a0311cd0d6fb69a_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_global_init@
hs_bindgen_0a0311cd0d6fb69a :: IO (RIP.FunPtr (RIP.CLong -> IO CURLcode))
hs_bindgen_0a0311cd0d6fb69a =
  RIP.fromFFIType hs_bindgen_0a0311cd0d6fb69a_base

{-# NOINLINE curl_global_init #-}
{-| __C declaration:__ @curl_global_init@

    __defined at:__ @curl\/curl.h 2747:22@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_global_init :: RIP.FunPtr (RIP.CLong -> IO CURLcode)
curl_global_init =
  RIP.unsafePerformIO hs_bindgen_0a0311cd0d6fb69a

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_global_init_mem@
foreign import ccall unsafe "hs_bindgen_6268f72f1672f506" hs_bindgen_6268f72f1672f506_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_global_init_mem@
hs_bindgen_6268f72f1672f506 :: IO (RIP.FunPtr (RIP.CLong -> Curl_malloc_callback -> Curl_free_callback -> Curl_realloc_callback -> Curl_strdup_callback -> Curl_calloc_callback -> IO CURLcode))
hs_bindgen_6268f72f1672f506 =
  RIP.fromFFIType hs_bindgen_6268f72f1672f506_base

{-# NOINLINE curl_global_init_mem #-}
{-| __C declaration:__ @curl_global_init_mem@

    __defined at:__ @curl\/curl.h 2762:22@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_global_init_mem :: RIP.FunPtr (RIP.CLong -> Curl_malloc_callback -> Curl_free_callback -> Curl_realloc_callback -> Curl_strdup_callback -> Curl_calloc_callback -> IO CURLcode)
curl_global_init_mem =
  RIP.unsafePerformIO hs_bindgen_6268f72f1672f506

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_global_cleanup@
foreign import ccall unsafe "hs_bindgen_9e6845aa33914046" hs_bindgen_9e6845aa33914046_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_global_cleanup@
hs_bindgen_9e6845aa33914046 :: IO (RIP.FunPtr (IO ()))
hs_bindgen_9e6845aa33914046 =
  RIP.fromFFIType hs_bindgen_9e6845aa33914046_base

{-# NOINLINE curl_global_cleanup #-}
{-| __C declaration:__ @curl_global_cleanup@

    __defined at:__ @curl\/curl.h 2777:18@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_global_cleanup :: RIP.FunPtr (IO ())
curl_global_cleanup =
  RIP.unsafePerformIO hs_bindgen_9e6845aa33914046

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_global_trace@
foreign import ccall unsafe "hs_bindgen_c43a02451d9a593a" hs_bindgen_c43a02451d9a593a_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_global_trace@
hs_bindgen_c43a02451d9a593a :: IO (RIP.FunPtr (PtrConst.PtrConst RIP.CChar -> IO CURLcode))
hs_bindgen_c43a02451d9a593a =
  RIP.fromFFIType hs_bindgen_c43a02451d9a593a_base

{-# NOINLINE curl_global_trace #-}
{-| __C declaration:__ @curl_global_trace@

    __defined at:__ @curl\/curl.h 2790:22@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_global_trace :: RIP.FunPtr (PtrConst.PtrConst RIP.CChar -> IO CURLcode)
curl_global_trace =
  RIP.unsafePerformIO hs_bindgen_c43a02451d9a593a

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_global_sslset@
foreign import ccall unsafe "hs_bindgen_1e422403361ba416" hs_bindgen_1e422403361ba416_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_global_sslset@
hs_bindgen_1e422403361ba416 :: IO (RIP.FunPtr (Curl_sslbackend -> PtrConst.PtrConst RIP.CChar -> RIP.Ptr (RIP.Ptr (PtrConst.PtrConst Curl_ssl_backend)) -> IO CURLsslset))
hs_bindgen_1e422403361ba416 =
  RIP.fromFFIType hs_bindgen_1e422403361ba416_base

{-# NOINLINE curl_global_sslset #-}
{-| __C declaration:__ @curl_global_sslset@

    __defined at:__ @curl\/curl.h 2837:24@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_global_sslset :: RIP.FunPtr (Curl_sslbackend -> PtrConst.PtrConst RIP.CChar -> RIP.Ptr (RIP.Ptr (PtrConst.PtrConst Curl_ssl_backend)) -> IO CURLsslset)
curl_global_sslset =
  RIP.unsafePerformIO hs_bindgen_1e422403361ba416

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_slist_append@
foreign import ccall unsafe "hs_bindgen_11d9f8eb94a2a0c1" hs_bindgen_11d9f8eb94a2a0c1_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_slist_append@
hs_bindgen_11d9f8eb94a2a0c1 :: IO (RIP.FunPtr (RIP.Ptr Curl_slist -> PtrConst.PtrConst RIP.CChar -> IO (RIP.Ptr Curl_slist)))
hs_bindgen_11d9f8eb94a2a0c1 =
  RIP.fromFFIType hs_bindgen_11d9f8eb94a2a0c1_base

{-# NOINLINE curl_slist_append #-}
{-| __C declaration:__ @curl_slist_append@

    __defined at:__ @curl\/curl.h 2848:32@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_slist_append :: RIP.FunPtr (RIP.Ptr Curl_slist -> PtrConst.PtrConst RIP.CChar -> IO (RIP.Ptr Curl_slist))
curl_slist_append =
  RIP.unsafePerformIO hs_bindgen_11d9f8eb94a2a0c1

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_slist_free_all@
foreign import ccall unsafe "hs_bindgen_bc01dadb1428928e" hs_bindgen_bc01dadb1428928e_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_slist_free_all@
hs_bindgen_bc01dadb1428928e :: IO (RIP.FunPtr (RIP.Ptr Curl_slist -> IO ()))
hs_bindgen_bc01dadb1428928e =
  RIP.fromFFIType hs_bindgen_bc01dadb1428928e_base

{-# NOINLINE curl_slist_free_all #-}
{-| __C declaration:__ @curl_slist_free_all@

    __defined at:__ @curl\/curl.h 2858:18@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_slist_free_all :: RIP.FunPtr (RIP.Ptr Curl_slist -> IO ())
curl_slist_free_all =
  RIP.unsafePerformIO hs_bindgen_bc01dadb1428928e

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_getdate@
foreign import ccall unsafe "hs_bindgen_6dbe784f73a5e87e" hs_bindgen_6dbe784f73a5e87e_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_getdate@
hs_bindgen_6dbe784f73a5e87e :: IO (RIP.FunPtr (PtrConst.PtrConst RIP.CChar -> PtrConst.PtrConst HsBindgen.Runtime.LibC.CTime -> IO HsBindgen.Runtime.LibC.CTime))
hs_bindgen_6dbe784f73a5e87e =
  RIP.fromFFIType hs_bindgen_6dbe784f73a5e87e_base

{-# NOINLINE curl_getdate #-}
{-| __C declaration:__ @curl_getdate@

    __defined at:__ @curl\/curl.h 2869:20@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_getdate :: RIP.FunPtr (PtrConst.PtrConst RIP.CChar -> PtrConst.PtrConst HsBindgen.Runtime.LibC.CTime -> IO HsBindgen.Runtime.LibC.CTime)
curl_getdate =
  RIP.unsafePerformIO hs_bindgen_6dbe784f73a5e87e

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_share_init@
foreign import ccall unsafe "hs_bindgen_3f60b9a4f418d7fa" hs_bindgen_3f60b9a4f418d7fa_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_share_init@
hs_bindgen_3f60b9a4f418d7fa :: IO (RIP.FunPtr (IO (RIP.Ptr CURLSH)))
hs_bindgen_3f60b9a4f418d7fa =
  RIP.fromFFIType hs_bindgen_3f60b9a4f418d7fa_base

{-# NOINLINE curl_share_init #-}
{-| __C declaration:__ @curl_share_init@

    __defined at:__ @curl\/curl.h 3077:21@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_share_init :: RIP.FunPtr (IO (RIP.Ptr CURLSH))
curl_share_init =
  RIP.unsafePerformIO hs_bindgen_3f60b9a4f418d7fa

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_share_cleanup@
foreign import ccall unsafe "hs_bindgen_190735877f475147" hs_bindgen_190735877f475147_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_share_cleanup@
hs_bindgen_190735877f475147 :: IO (RIP.FunPtr (RIP.Ptr CURLSH -> IO CURLSHcode))
hs_bindgen_190735877f475147 =
  RIP.fromFFIType hs_bindgen_190735877f475147_base

{-# NOINLINE curl_share_cleanup #-}
{-| __C declaration:__ @curl_share_cleanup@

    __defined at:__ @curl\/curl.h 3080:24@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_share_cleanup :: RIP.FunPtr (RIP.Ptr CURLSH -> IO CURLSHcode)
curl_share_cleanup =
  RIP.unsafePerformIO hs_bindgen_190735877f475147

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_version_info@
foreign import ccall unsafe "hs_bindgen_5890f630d82ce422" hs_bindgen_5890f630d82ce422_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_version_info@
hs_bindgen_5890f630d82ce422 :: IO (RIP.FunPtr (CURLversion -> IO (RIP.Ptr Curl_version_info_data)))
hs_bindgen_5890f630d82ce422 =
  RIP.fromFFIType hs_bindgen_5890f630d82ce422_base

{-# NOINLINE curl_version_info #-}
{-| __C declaration:__ @curl_version_info@

    __defined at:__ @curl\/curl.h 3218:37@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_version_info :: RIP.FunPtr (CURLversion -> IO (RIP.Ptr Curl_version_info_data))
curl_version_info =
  RIP.unsafePerformIO hs_bindgen_5890f630d82ce422

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_easy_strerror@
foreign import ccall unsafe "hs_bindgen_0eb12f87da88838b" hs_bindgen_0eb12f87da88838b_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_easy_strerror@
hs_bindgen_0eb12f87da88838b :: IO (RIP.FunPtr (CURLcode -> IO (PtrConst.PtrConst RIP.CChar)))
hs_bindgen_0eb12f87da88838b =
  RIP.fromFFIType hs_bindgen_0eb12f87da88838b_base

{-# NOINLINE curl_easy_strerror #-}
{-| __C declaration:__ @curl_easy_strerror@

    __defined at:__ @curl\/curl.h 3229:25@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_easy_strerror :: RIP.FunPtr (CURLcode -> IO (PtrConst.PtrConst RIP.CChar))
curl_easy_strerror =
  RIP.unsafePerformIO hs_bindgen_0eb12f87da88838b

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_share_strerror@
foreign import ccall unsafe "hs_bindgen_4664646c6e454ad4" hs_bindgen_4664646c6e454ad4_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_share_strerror@
hs_bindgen_4664646c6e454ad4 :: IO (RIP.FunPtr (CURLSHcode -> IO (PtrConst.PtrConst RIP.CChar)))
hs_bindgen_4664646c6e454ad4 =
  RIP.fromFFIType hs_bindgen_4664646c6e454ad4_base

{-# NOINLINE curl_share_strerror #-}
{-| __C declaration:__ @curl_share_strerror@

    __defined at:__ @curl\/curl.h 3240:25@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_share_strerror :: RIP.FunPtr (CURLSHcode -> IO (PtrConst.PtrConst RIP.CChar))
curl_share_strerror =
  RIP.unsafePerformIO hs_bindgen_4664646c6e454ad4

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_easy_pause@
foreign import ccall unsafe "hs_bindgen_914435ae3fec37d5" hs_bindgen_914435ae3fec37d5_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_easy_pause@
hs_bindgen_914435ae3fec37d5 :: IO (RIP.FunPtr (RIP.Ptr CURL -> RIP.CInt -> IO CURLcode))
hs_bindgen_914435ae3fec37d5 =
  RIP.fromFFIType hs_bindgen_914435ae3fec37d5_base

{-# NOINLINE curl_easy_pause #-}
{-| __C declaration:__ @curl_easy_pause@

    __defined at:__ @curl\/curl.h 3251:22@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_easy_pause :: RIP.FunPtr (RIP.Ptr CURL -> RIP.CInt -> IO CURLcode)
curl_easy_pause =
  RIP.unsafePerformIO hs_bindgen_914435ae3fec37d5

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_easy_ssls_import@
foreign import ccall unsafe "hs_bindgen_22a8e90991555c82" hs_bindgen_22a8e90991555c82_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_easy_ssls_import@
hs_bindgen_22a8e90991555c82 :: IO (RIP.FunPtr (RIP.Ptr CURL -> PtrConst.PtrConst RIP.CChar -> PtrConst.PtrConst RIP.CUChar -> HsBindgen.Runtime.LibC.CSize -> PtrConst.PtrConst RIP.CUChar -> HsBindgen.Runtime.LibC.CSize -> IO CURLcode))
hs_bindgen_22a8e90991555c82 =
  RIP.fromFFIType hs_bindgen_22a8e90991555c82_base

{-# NOINLINE curl_easy_ssls_import #-}
{-| __C declaration:__ @curl_easy_ssls_import@

    __defined at:__ @curl\/curl.h 3270:22@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_easy_ssls_import :: RIP.FunPtr (RIP.Ptr CURL -> PtrConst.PtrConst RIP.CChar -> PtrConst.PtrConst RIP.CUChar -> HsBindgen.Runtime.LibC.CSize -> PtrConst.PtrConst RIP.CUChar -> HsBindgen.Runtime.LibC.CSize -> IO CURLcode)
curl_easy_ssls_import =
  RIP.unsafePerformIO hs_bindgen_22a8e90991555c82

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_easy_ssls_export@
foreign import ccall unsafe "hs_bindgen_6292dd256f916b06" hs_bindgen_6292dd256f916b06_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_get_curl_easy_ssls_export@
hs_bindgen_6292dd256f916b06 :: IO (RIP.FunPtr (RIP.Ptr CURL -> RIP.FunPtr Curl_ssls_export_cb -> RIP.Ptr RIP.Void -> IO CURLcode))
hs_bindgen_6292dd256f916b06 =
  RIP.fromFFIType hs_bindgen_6292dd256f916b06_base

{-# NOINLINE curl_easy_ssls_export #-}
{-| __C declaration:__ @curl_easy_ssls_export@

    __defined at:__ @curl\/curl.h 3301:22@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_easy_ssls_export :: RIP.FunPtr (RIP.Ptr CURL -> RIP.FunPtr Curl_ssls_export_cb -> RIP.Ptr RIP.Void -> IO CURLcode)
curl_easy_ssls_export =
  RIP.unsafePerformIO hs_bindgen_6292dd256f916b06
