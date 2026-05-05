{-# LANGUAGE CApiFFI #-}
{-# LANGUAGE TemplateHaskell #-}
{-# OPTIONS_HADDOCK prune #-}

module Generated.Curl.Curl.Safe
    ( Generated.Curl.Curl.Safe.curl_easy_header
    , Generated.Curl.Curl.Safe.curl_easy_nextheader
    , Generated.Curl.Curl.Safe.curl_strequal
    , Generated.Curl.Curl.Safe.curl_strnequal
    , Generated.Curl.Curl.Safe.curl_mime_init
    , Generated.Curl.Curl.Safe.curl_mime_free
    , Generated.Curl.Curl.Safe.curl_mime_addpart
    , Generated.Curl.Curl.Safe.curl_mime_name
    , Generated.Curl.Curl.Safe.curl_mime_filename
    , Generated.Curl.Curl.Safe.curl_mime_type
    , Generated.Curl.Curl.Safe.curl_mime_encoder
    , Generated.Curl.Curl.Safe.curl_mime_data
    , Generated.Curl.Curl.Safe.curl_mime_filedata
    , Generated.Curl.Curl.Safe.curl_mime_data_cb
    , Generated.Curl.Curl.Safe.curl_mime_subparts
    , Generated.Curl.Curl.Safe.curl_mime_headers
    , Generated.Curl.Curl.Safe.curl_getenv
    , Generated.Curl.Curl.Safe.curl_version
    , Generated.Curl.Curl.Safe.curl_easy_escape
    , Generated.Curl.Curl.Safe.curl_escape
    , Generated.Curl.Curl.Safe.curl_easy_unescape
    , Generated.Curl.Curl.Safe.curl_unescape
    , Generated.Curl.Curl.Safe.curl_free
    , Generated.Curl.Curl.Safe.curl_global_init
    , Generated.Curl.Curl.Safe.curl_global_init_mem
    , Generated.Curl.Curl.Safe.curl_global_cleanup
    , Generated.Curl.Curl.Safe.curl_global_trace
    , Generated.Curl.Curl.Safe.curl_global_sslset
    , Generated.Curl.Curl.Safe.curl_slist_append
    , Generated.Curl.Curl.Safe.curl_slist_free_all
    , Generated.Curl.Curl.Safe.curl_getdate
    , Generated.Curl.Curl.Safe.curl_share_init
    , Generated.Curl.Curl.Safe.curl_share_cleanup
    , Generated.Curl.Curl.Safe.curl_version_info
    , Generated.Curl.Curl.Safe.curl_easy_strerror
    , Generated.Curl.Curl.Safe.curl_share_strerror
    , Generated.Curl.Curl.Safe.curl_easy_pause
    , Generated.Curl.Curl.Safe.curl_easy_ssls_import
    , Generated.Curl.Curl.Safe.curl_easy_ssls_export
    )
  where

import qualified HsBindgen.Runtime.Internal.CAPI
import qualified HsBindgen.Runtime.Internal.Prelude as RIP
import qualified HsBindgen.Runtime.LibC
import qualified HsBindgen.Runtime.PtrConst as PtrConst
import Generated.Curl.Curl

$(HsBindgen.Runtime.Internal.CAPI.addCSource (HsBindgen.Runtime.Internal.CAPI.unlines
  [ "#include <curl/curl.h>"
  , "CURLHcode hs_bindgen_1d4a826271ea6673 ("
  , "  CURL *arg1,"
  , "  char const *arg2,"
  , "  size_t arg3,"
  , "  unsigned int arg4,"
  , "  signed int arg5,"
  , "  struct curl_header **arg6"
  , ")"
  , "{"
  , "  return (curl_easy_header)(arg1, arg2, arg3, arg4, arg5, arg6);"
  , "}"
  , "struct curl_header *hs_bindgen_b65856485b7188e2 ("
  , "  CURL *arg1,"
  , "  unsigned int arg2,"
  , "  signed int arg3,"
  , "  struct curl_header *arg4"
  , ")"
  , "{"
  , "  return (curl_easy_nextheader)(arg1, arg2, arg3, arg4);"
  , "}"
  , "signed int hs_bindgen_c60bed4bd27f0985 ("
  , "  char const *arg1,"
  , "  char const *arg2"
  , ")"
  , "{"
  , "  return (curl_strequal)(arg1, arg2);"
  , "}"
  , "signed int hs_bindgen_4e93b9043d8a2e87 ("
  , "  char const *arg1,"
  , "  char const *arg2,"
  , "  size_t arg3"
  , ")"
  , "{"
  , "  return (curl_strnequal)(arg1, arg2, arg3);"
  , "}"
  , "curl_mime *hs_bindgen_28de620cd9579c22 ("
  , "  CURL *arg1"
  , ")"
  , "{"
  , "  return (curl_mime_init)(arg1);"
  , "}"
  , "void hs_bindgen_311614a474f4d8a2 ("
  , "  curl_mime *arg1"
  , ")"
  , "{"
  , "  (curl_mime_free)(arg1);"
  , "}"
  , "curl_mimepart *hs_bindgen_e359608a6fd4e86a ("
  , "  curl_mime *arg1"
  , ")"
  , "{"
  , "  return (curl_mime_addpart)(arg1);"
  , "}"
  , "CURLcode hs_bindgen_c2d7447844ecd2dd ("
  , "  curl_mimepart *arg1,"
  , "  char const *arg2"
  , ")"
  , "{"
  , "  return (curl_mime_name)(arg1, arg2);"
  , "}"
  , "CURLcode hs_bindgen_03066b993eb59b5d ("
  , "  curl_mimepart *arg1,"
  , "  char const *arg2"
  , ")"
  , "{"
  , "  return (curl_mime_filename)(arg1, arg2);"
  , "}"
  , "CURLcode hs_bindgen_54361e2dbf4a2991 ("
  , "  curl_mimepart *arg1,"
  , "  char const *arg2"
  , ")"
  , "{"
  , "  return (curl_mime_type)(arg1, arg2);"
  , "}"
  , "CURLcode hs_bindgen_3c127f5682cb8648 ("
  , "  curl_mimepart *arg1,"
  , "  char const *arg2"
  , ")"
  , "{"
  , "  return (curl_mime_encoder)(arg1, arg2);"
  , "}"
  , "CURLcode hs_bindgen_73adee5e5eb0985f ("
  , "  curl_mimepart *arg1,"
  , "  char const *arg2,"
  , "  size_t arg3"
  , ")"
  , "{"
  , "  return (curl_mime_data)(arg1, arg2, arg3);"
  , "}"
  , "CURLcode hs_bindgen_1e956601e0f3f534 ("
  , "  curl_mimepart *arg1,"
  , "  char const *arg2"
  , ")"
  , "{"
  , "  return (curl_mime_filedata)(arg1, arg2);"
  , "}"
  , "CURLcode hs_bindgen_a308d3ff65a5b3b8 ("
  , "  curl_mimepart *arg1,"
  , "  curl_off_t arg2,"
  , "  curl_read_callback arg3,"
  , "  curl_seek_callback arg4,"
  , "  curl_free_callback arg5,"
  , "  void *arg6"
  , ")"
  , "{"
  , "  return (curl_mime_data_cb)(arg1, arg2, arg3, arg4, arg5, arg6);"
  , "}"
  , "CURLcode hs_bindgen_4de297245c7998ff ("
  , "  curl_mimepart *arg1,"
  , "  curl_mime *arg2"
  , ")"
  , "{"
  , "  return (curl_mime_subparts)(arg1, arg2);"
  , "}"
  , "CURLcode hs_bindgen_221572c033dd95bf ("
  , "  curl_mimepart *arg1,"
  , "  struct curl_slist *arg2,"
  , "  signed int arg3"
  , ")"
  , "{"
  , "  return (curl_mime_headers)(arg1, arg2, arg3);"
  , "}"
  , "char *hs_bindgen_3aeba0f4669a99d1 ("
  , "  char const *arg1"
  , ")"
  , "{"
  , "  return (curl_getenv)(arg1);"
  , "}"
  , "char *hs_bindgen_97a9952853a34d07 (void)"
  , "{"
  , "  return (curl_version)();"
  , "}"
  , "char *hs_bindgen_adfb53b43f3640f2 ("
  , "  CURL *arg1,"
  , "  char const *arg2,"
  , "  signed int arg3"
  , ")"
  , "{"
  , "  return (curl_easy_escape)(arg1, arg2, arg3);"
  , "}"
  , "char *hs_bindgen_b43bd974f3bb2cfa ("
  , "  char const *arg1,"
  , "  signed int arg2"
  , ")"
  , "{"
  , "  return (curl_escape)(arg1, arg2);"
  , "}"
  , "char *hs_bindgen_633ed955f3829c6d ("
  , "  CURL *arg1,"
  , "  char const *arg2,"
  , "  signed int arg3,"
  , "  signed int *arg4"
  , ")"
  , "{"
  , "  return (curl_easy_unescape)(arg1, arg2, arg3, arg4);"
  , "}"
  , "char *hs_bindgen_72d34f951fbd3625 ("
  , "  char const *arg1,"
  , "  signed int arg2"
  , ")"
  , "{"
  , "  return (curl_unescape)(arg1, arg2);"
  , "}"
  , "void hs_bindgen_40dabdeb0f6f1765 ("
  , "  void *arg1"
  , ")"
  , "{"
  , "  (curl_free)(arg1);"
  , "}"
  , "CURLcode hs_bindgen_d1e307d3c520a53b ("
  , "  signed long arg1"
  , ")"
  , "{"
  , "  return (curl_global_init)(arg1);"
  , "}"
  , "CURLcode hs_bindgen_f7e461ee49df9a49 ("
  , "  signed long arg1,"
  , "  curl_malloc_callback arg2,"
  , "  curl_free_callback arg3,"
  , "  curl_realloc_callback arg4,"
  , "  curl_strdup_callback arg5,"
  , "  curl_calloc_callback arg6"
  , ")"
  , "{"
  , "  return (curl_global_init_mem)(arg1, arg2, arg3, arg4, arg5, arg6);"
  , "}"
  , "void hs_bindgen_9aebd62ed8b3eef0 (void)"
  , "{"
  , "  (curl_global_cleanup)();"
  , "}"
  , "CURLcode hs_bindgen_95da911c297d21f9 ("
  , "  char const *arg1"
  , ")"
  , "{"
  , "  return (curl_global_trace)(arg1);"
  , "}"
  , "CURLsslset hs_bindgen_56f7faea82fbe9fe ("
  , "  curl_sslbackend arg1,"
  , "  char const *arg2,"
  , "  curl_ssl_backend const ***arg3"
  , ")"
  , "{"
  , "  return (curl_global_sslset)(arg1, arg2, arg3);"
  , "}"
  , "struct curl_slist *hs_bindgen_f0e7e84401899642 ("
  , "  struct curl_slist *arg1,"
  , "  char const *arg2"
  , ")"
  , "{"
  , "  return (curl_slist_append)(arg1, arg2);"
  , "}"
  , "void hs_bindgen_6ca39e212e636d24 ("
  , "  struct curl_slist *arg1"
  , ")"
  , "{"
  , "  (curl_slist_free_all)(arg1);"
  , "}"
  , "time_t hs_bindgen_fad4ddd726b37713 ("
  , "  char const *arg1,"
  , "  time_t const *arg2"
  , ")"
  , "{"
  , "  return (curl_getdate)(arg1, arg2);"
  , "}"
  , "CURLSH *hs_bindgen_b6af684889de7d89 (void)"
  , "{"
  , "  return (curl_share_init)();"
  , "}"
  , "CURLSHcode hs_bindgen_27d1051c1527a8de ("
  , "  CURLSH *arg1"
  , ")"
  , "{"
  , "  return (curl_share_cleanup)(arg1);"
  , "}"
  , "curl_version_info_data *hs_bindgen_44646990d3d0a6a3 ("
  , "  CURLversion arg1"
  , ")"
  , "{"
  , "  return (curl_version_info)(arg1);"
  , "}"
  , "char const *hs_bindgen_4c92e431b87cb4e1 ("
  , "  CURLcode arg1"
  , ")"
  , "{"
  , "  return (curl_easy_strerror)(arg1);"
  , "}"
  , "char const *hs_bindgen_27350554c5b1f351 ("
  , "  CURLSHcode arg1"
  , ")"
  , "{"
  , "  return (curl_share_strerror)(arg1);"
  , "}"
  , "CURLcode hs_bindgen_46bffba4fb398c62 ("
  , "  CURL *arg1,"
  , "  signed int arg2"
  , ")"
  , "{"
  , "  return (curl_easy_pause)(arg1, arg2);"
  , "}"
  , "CURLcode hs_bindgen_e8c301cb68d9a569 ("
  , "  CURL *arg1,"
  , "  char const *arg2,"
  , "  unsigned char const *arg3,"
  , "  size_t arg4,"
  , "  unsigned char const *arg5,"
  , "  size_t arg6"
  , ")"
  , "{"
  , "  return (curl_easy_ssls_import)(arg1, arg2, arg3, arg4, arg5, arg6);"
  , "}"
  , "CURLcode hs_bindgen_86261e8682e27893 ("
  , "  CURL *arg1,"
  , "  curl_ssls_export_cb *arg2,"
  , "  void *arg3"
  , ")"
  , "{"
  , "  return (curl_easy_ssls_export)(arg1, arg2, arg3);"
  , "}"
  ]))

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_easy_header@
foreign import ccall safe "hs_bindgen_1d4a826271ea6673" hs_bindgen_1d4a826271ea6673_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> RIP.Word64
  -> RIP.Word32
  -> RIP.Int32
  -> RIP.Ptr RIP.Void
  -> IO RIP.Word32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_easy_header@
hs_bindgen_1d4a826271ea6673 ::
     RIP.Ptr CURL
  -> PtrConst.PtrConst RIP.CChar
  -> HsBindgen.Runtime.LibC.CSize
  -> RIP.CUInt
  -> RIP.CInt
  -> RIP.Ptr (RIP.Ptr Curl_header)
  -> IO CURLHcode
hs_bindgen_1d4a826271ea6673 =
  RIP.fromFFIType hs_bindgen_1d4a826271ea6673_base

{-| __C declaration:__ @curl_easy_header@

    __defined at:__ @header.h 58:23@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_header ::
     RIP.Ptr CURL
     -- ^ __C declaration:__ @easy@
  -> PtrConst.PtrConst RIP.CChar
     -- ^ __C declaration:__ @name@
  -> HsBindgen.Runtime.LibC.CSize
     -- ^ __C declaration:__ @index@
  -> RIP.CUInt
     -- ^ __C declaration:__ @origin@
  -> RIP.CInt
     -- ^ __C declaration:__ @request@
  -> RIP.Ptr (RIP.Ptr Curl_header)
     -- ^ __C declaration:__ @hout@
  -> IO CURLHcode
curl_easy_header = hs_bindgen_1d4a826271ea6673

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_easy_nextheader@
foreign import ccall safe "hs_bindgen_b65856485b7188e2" hs_bindgen_b65856485b7188e2_base ::
     RIP.Ptr RIP.Void
  -> RIP.Word32
  -> RIP.Int32
  -> RIP.Ptr RIP.Void
  -> IO (RIP.Ptr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_easy_nextheader@
hs_bindgen_b65856485b7188e2 ::
     RIP.Ptr CURL
  -> RIP.CUInt
  -> RIP.CInt
  -> RIP.Ptr Curl_header
  -> IO (RIP.Ptr Curl_header)
hs_bindgen_b65856485b7188e2 =
  RIP.fromFFIType hs_bindgen_b65856485b7188e2_base

{-| __C declaration:__ @curl_easy_nextheader@

    __defined at:__ @header.h 65:33@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_nextheader ::
     RIP.Ptr CURL
     -- ^ __C declaration:__ @easy@
  -> RIP.CUInt
     -- ^ __C declaration:__ @origin@
  -> RIP.CInt
     -- ^ __C declaration:__ @request@
  -> RIP.Ptr Curl_header
     -- ^ __C declaration:__ @prev@
  -> IO (RIP.Ptr Curl_header)
curl_easy_nextheader = hs_bindgen_b65856485b7188e2

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_strequal@
foreign import ccall safe "hs_bindgen_c60bed4bd27f0985" hs_bindgen_c60bed4bd27f0985_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> IO RIP.Int32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_strequal@
hs_bindgen_c60bed4bd27f0985 ::
     PtrConst.PtrConst RIP.CChar
  -> PtrConst.PtrConst RIP.CChar
  -> IO RIP.CInt
hs_bindgen_c60bed4bd27f0985 =
  RIP.fromFFIType hs_bindgen_c60bed4bd27f0985_base

{-| __C declaration:__ @curl_strequal@

    __defined at:__ @curl\/curl.h 2423:17@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_strequal ::
     PtrConst.PtrConst RIP.CChar
     -- ^ __C declaration:__ @s1@
  -> PtrConst.PtrConst RIP.CChar
     -- ^ __C declaration:__ @s2@
  -> IO RIP.CInt
curl_strequal = hs_bindgen_c60bed4bd27f0985

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_strnequal@
foreign import ccall safe "hs_bindgen_4e93b9043d8a2e87" hs_bindgen_4e93b9043d8a2e87_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> RIP.Word64
  -> IO RIP.Int32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_strnequal@
hs_bindgen_4e93b9043d8a2e87 ::
     PtrConst.PtrConst RIP.CChar
  -> PtrConst.PtrConst RIP.CChar
  -> HsBindgen.Runtime.LibC.CSize
  -> IO RIP.CInt
hs_bindgen_4e93b9043d8a2e87 =
  RIP.fromFFIType hs_bindgen_4e93b9043d8a2e87_base

{-| __C declaration:__ @curl_strnequal@

    __defined at:__ @curl\/curl.h 2424:17@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_strnequal ::
     PtrConst.PtrConst RIP.CChar
     -- ^ __C declaration:__ @s1@
  -> PtrConst.PtrConst RIP.CChar
     -- ^ __C declaration:__ @s2@
  -> HsBindgen.Runtime.LibC.CSize
     -- ^ __C declaration:__ @n@
  -> IO RIP.CInt
curl_strnequal = hs_bindgen_4e93b9043d8a2e87

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_mime_init@
foreign import ccall safe "hs_bindgen_28de620cd9579c22" hs_bindgen_28de620cd9579c22_base ::
     RIP.Ptr RIP.Void
  -> IO (RIP.Ptr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_mime_init@
hs_bindgen_28de620cd9579c22 ::
     RIP.Ptr CURL
  -> IO (RIP.Ptr Curl_mime)
hs_bindgen_28de620cd9579c22 =
  RIP.fromFFIType hs_bindgen_28de620cd9579c22_base

{-| __C declaration:__ @curl_mime_init@

    __defined at:__ @curl\/curl.h 2441:24@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_mime_init ::
     RIP.Ptr CURL
     -- ^ __C declaration:__ @easy@
  -> IO (RIP.Ptr Curl_mime)
curl_mime_init = hs_bindgen_28de620cd9579c22

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_mime_free@
foreign import ccall safe "hs_bindgen_311614a474f4d8a2" hs_bindgen_311614a474f4d8a2_base ::
     RIP.Ptr RIP.Void
  -> IO ()

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_mime_free@
hs_bindgen_311614a474f4d8a2 ::
     RIP.Ptr Curl_mime
  -> IO ()
hs_bindgen_311614a474f4d8a2 =
  RIP.fromFFIType hs_bindgen_311614a474f4d8a2_base

{-| __C declaration:__ @curl_mime_free@

    __defined at:__ @curl\/curl.h 2450:18@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_mime_free ::
     RIP.Ptr Curl_mime
     -- ^ __C declaration:__ @mime@
  -> IO ()
curl_mime_free = hs_bindgen_311614a474f4d8a2

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_mime_addpart@
foreign import ccall safe "hs_bindgen_e359608a6fd4e86a" hs_bindgen_e359608a6fd4e86a_base ::
     RIP.Ptr RIP.Void
  -> IO (RIP.Ptr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_mime_addpart@
hs_bindgen_e359608a6fd4e86a ::
     RIP.Ptr Curl_mime
  -> IO (RIP.Ptr Curl_mimepart)
hs_bindgen_e359608a6fd4e86a =
  RIP.fromFFIType hs_bindgen_e359608a6fd4e86a_base

{-| __C declaration:__ @curl_mime_addpart@

    __defined at:__ @curl\/curl.h 2460:28@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_mime_addpart ::
     RIP.Ptr Curl_mime
     -- ^ __C declaration:__ @mime@
  -> IO (RIP.Ptr Curl_mimepart)
curl_mime_addpart = hs_bindgen_e359608a6fd4e86a

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_mime_name@
foreign import ccall safe "hs_bindgen_c2d7447844ecd2dd" hs_bindgen_c2d7447844ecd2dd_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> IO RIP.Word32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_mime_name@
hs_bindgen_c2d7447844ecd2dd ::
     RIP.Ptr Curl_mimepart
  -> PtrConst.PtrConst RIP.CChar
  -> IO CURLcode
hs_bindgen_c2d7447844ecd2dd =
  RIP.fromFFIType hs_bindgen_c2d7447844ecd2dd_base

{-| __C declaration:__ @curl_mime_name@

    __defined at:__ @curl\/curl.h 2469:22@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_mime_name ::
     RIP.Ptr Curl_mimepart
     -- ^ __C declaration:__ @part@
  -> PtrConst.PtrConst RIP.CChar
     -- ^ __C declaration:__ @name@
  -> IO CURLcode
curl_mime_name = hs_bindgen_c2d7447844ecd2dd

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_mime_filename@
foreign import ccall safe "hs_bindgen_03066b993eb59b5d" hs_bindgen_03066b993eb59b5d_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> IO RIP.Word32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_mime_filename@
hs_bindgen_03066b993eb59b5d ::
     RIP.Ptr Curl_mimepart
  -> PtrConst.PtrConst RIP.CChar
  -> IO CURLcode
hs_bindgen_03066b993eb59b5d =
  RIP.fromFFIType hs_bindgen_03066b993eb59b5d_base

{-| __C declaration:__ @curl_mime_filename@

    __defined at:__ @curl\/curl.h 2478:22@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_mime_filename ::
     RIP.Ptr Curl_mimepart
     -- ^ __C declaration:__ @part@
  -> PtrConst.PtrConst RIP.CChar
     -- ^ __C declaration:__ @filename@
  -> IO CURLcode
curl_mime_filename = hs_bindgen_03066b993eb59b5d

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_mime_type@
foreign import ccall safe "hs_bindgen_54361e2dbf4a2991" hs_bindgen_54361e2dbf4a2991_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> IO RIP.Word32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_mime_type@
hs_bindgen_54361e2dbf4a2991 ::
     RIP.Ptr Curl_mimepart
  -> PtrConst.PtrConst RIP.CChar
  -> IO CURLcode
hs_bindgen_54361e2dbf4a2991 =
  RIP.fromFFIType hs_bindgen_54361e2dbf4a2991_base

{-| __C declaration:__ @curl_mime_type@

    __defined at:__ @curl\/curl.h 2488:22@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_mime_type ::
     RIP.Ptr Curl_mimepart
     -- ^ __C declaration:__ @part@
  -> PtrConst.PtrConst RIP.CChar
     -- ^ __C declaration:__ @mimetype@
  -> IO CURLcode
curl_mime_type = hs_bindgen_54361e2dbf4a2991

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_mime_encoder@
foreign import ccall safe "hs_bindgen_3c127f5682cb8648" hs_bindgen_3c127f5682cb8648_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> IO RIP.Word32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_mime_encoder@
hs_bindgen_3c127f5682cb8648 ::
     RIP.Ptr Curl_mimepart
  -> PtrConst.PtrConst RIP.CChar
  -> IO CURLcode
hs_bindgen_3c127f5682cb8648 =
  RIP.fromFFIType hs_bindgen_3c127f5682cb8648_base

{-| __C declaration:__ @curl_mime_encoder@

    __defined at:__ @curl\/curl.h 2497:22@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_mime_encoder ::
     RIP.Ptr Curl_mimepart
     -- ^ __C declaration:__ @part@
  -> PtrConst.PtrConst RIP.CChar
     -- ^ __C declaration:__ @encoding@
  -> IO CURLcode
curl_mime_encoder = hs_bindgen_3c127f5682cb8648

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_mime_data@
foreign import ccall safe "hs_bindgen_73adee5e5eb0985f" hs_bindgen_73adee5e5eb0985f_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> RIP.Word64
  -> IO RIP.Word32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_mime_data@
hs_bindgen_73adee5e5eb0985f ::
     RIP.Ptr Curl_mimepart
  -> PtrConst.PtrConst RIP.CChar
  -> HsBindgen.Runtime.LibC.CSize
  -> IO CURLcode
hs_bindgen_73adee5e5eb0985f =
  RIP.fromFFIType hs_bindgen_73adee5e5eb0985f_base

{-| __C declaration:__ @curl_mime_data@

    __defined at:__ @curl\/curl.h 2507:22@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_mime_data ::
     RIP.Ptr Curl_mimepart
     -- ^ __C declaration:__ @part@
  -> PtrConst.PtrConst RIP.CChar
     -- ^ __C declaration:__ @data@
  -> HsBindgen.Runtime.LibC.CSize
     -- ^ __C declaration:__ @datasize@
  -> IO CURLcode
curl_mime_data = hs_bindgen_73adee5e5eb0985f

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_mime_filedata@
foreign import ccall safe "hs_bindgen_1e956601e0f3f534" hs_bindgen_1e956601e0f3f534_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> IO RIP.Word32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_mime_filedata@
hs_bindgen_1e956601e0f3f534 ::
     RIP.Ptr Curl_mimepart
  -> PtrConst.PtrConst RIP.CChar
  -> IO CURLcode
hs_bindgen_1e956601e0f3f534 =
  RIP.fromFFIType hs_bindgen_1e956601e0f3f534_base

{-| __C declaration:__ @curl_mime_filedata@

    __defined at:__ @curl\/curl.h 2517:22@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_mime_filedata ::
     RIP.Ptr Curl_mimepart
     -- ^ __C declaration:__ @part@
  -> PtrConst.PtrConst RIP.CChar
     -- ^ __C declaration:__ @filename@
  -> IO CURLcode
curl_mime_filedata = hs_bindgen_1e956601e0f3f534

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_mime_data_cb@
foreign import ccall safe "hs_bindgen_a308d3ff65a5b3b8" hs_bindgen_a308d3ff65a5b3b8_base ::
     RIP.Ptr RIP.Void
  -> RIP.Int64
  -> RIP.FunPtr RIP.Void
  -> RIP.FunPtr RIP.Void
  -> RIP.FunPtr RIP.Void
  -> RIP.Ptr RIP.Void
  -> IO RIP.Word32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_mime_data_cb@
hs_bindgen_a308d3ff65a5b3b8 ::
     RIP.Ptr Curl_mimepart
  -> Curl_off_t
  -> Curl_read_callback
  -> Curl_seek_callback
  -> Curl_free_callback
  -> RIP.Ptr RIP.Void
  -> IO CURLcode
hs_bindgen_a308d3ff65a5b3b8 =
  RIP.fromFFIType hs_bindgen_a308d3ff65a5b3b8_base

{-| __C declaration:__ @curl_mime_data_cb@

    __defined at:__ @curl\/curl.h 2527:22@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_mime_data_cb ::
     RIP.Ptr Curl_mimepart
     -- ^ __C declaration:__ @part@
  -> Curl_off_t
     -- ^ __C declaration:__ @datasize@
  -> Curl_read_callback
     -- ^ __C declaration:__ @readfunc@
  -> Curl_seek_callback
     -- ^ __C declaration:__ @seekfunc@
  -> Curl_free_callback
     -- ^ __C declaration:__ @freefunc@
  -> RIP.Ptr RIP.Void
     -- ^ __C declaration:__ @arg@
  -> IO CURLcode
curl_mime_data_cb = hs_bindgen_a308d3ff65a5b3b8

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_mime_subparts@
foreign import ccall safe "hs_bindgen_4de297245c7998ff" hs_bindgen_4de297245c7998ff_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> IO RIP.Word32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_mime_subparts@
hs_bindgen_4de297245c7998ff ::
     RIP.Ptr Curl_mimepart
  -> RIP.Ptr Curl_mime
  -> IO CURLcode
hs_bindgen_4de297245c7998ff =
  RIP.fromFFIType hs_bindgen_4de297245c7998ff_base

{-| __C declaration:__ @curl_mime_subparts@

    __defined at:__ @curl\/curl.h 2541:22@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_mime_subparts ::
     RIP.Ptr Curl_mimepart
     -- ^ __C declaration:__ @part@
  -> RIP.Ptr Curl_mime
     -- ^ __C declaration:__ @subparts@
  -> IO CURLcode
curl_mime_subparts = hs_bindgen_4de297245c7998ff

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_mime_headers@
foreign import ccall safe "hs_bindgen_221572c033dd95bf" hs_bindgen_221572c033dd95bf_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> RIP.Int32
  -> IO RIP.Word32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_mime_headers@
hs_bindgen_221572c033dd95bf ::
     RIP.Ptr Curl_mimepart
  -> RIP.Ptr Curl_slist
  -> RIP.CInt
  -> IO CURLcode
hs_bindgen_221572c033dd95bf =
  RIP.fromFFIType hs_bindgen_221572c033dd95bf_base

{-| __C declaration:__ @curl_mime_headers@

    __defined at:__ @curl\/curl.h 2550:22@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_mime_headers ::
     RIP.Ptr Curl_mimepart
     -- ^ __C declaration:__ @part@
  -> RIP.Ptr Curl_slist
     -- ^ __C declaration:__ @headers@
  -> RIP.CInt
     -- ^ __C declaration:__ @take_ownership@
  -> IO CURLcode
curl_mime_headers = hs_bindgen_221572c033dd95bf

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_getenv@
foreign import ccall safe "hs_bindgen_3aeba0f4669a99d1" hs_bindgen_3aeba0f4669a99d1_base ::
     RIP.Ptr RIP.Void
  -> IO (RIP.Ptr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_getenv@
hs_bindgen_3aeba0f4669a99d1 ::
     PtrConst.PtrConst RIP.CChar
  -> IO (RIP.Ptr RIP.CChar)
hs_bindgen_3aeba0f4669a99d1 =
  RIP.fromFFIType hs_bindgen_3aeba0f4669a99d1_base

{-| __C declaration:__ @curl_getenv@

    __defined at:__ @curl\/curl.h 2678:19@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_getenv ::
     PtrConst.PtrConst RIP.CChar
     -- ^ __C declaration:__ @variable@
  -> IO (RIP.Ptr RIP.CChar)
curl_getenv = hs_bindgen_3aeba0f4669a99d1

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_version@
foreign import ccall safe "hs_bindgen_97a9952853a34d07" hs_bindgen_97a9952853a34d07_base ::
     IO (RIP.Ptr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_version@
hs_bindgen_97a9952853a34d07 :: IO (RIP.Ptr RIP.CChar)
hs_bindgen_97a9952853a34d07 =
  RIP.fromFFIType hs_bindgen_97a9952853a34d07_base

{-| __C declaration:__ @curl_version@

    __defined at:__ @curl\/curl.h 2687:19@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_version :: IO (RIP.Ptr RIP.CChar)
curl_version = hs_bindgen_97a9952853a34d07

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_easy_escape@
foreign import ccall safe "hs_bindgen_adfb53b43f3640f2" hs_bindgen_adfb53b43f3640f2_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> RIP.Int32
  -> IO (RIP.Ptr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_easy_escape@
hs_bindgen_adfb53b43f3640f2 ::
     RIP.Ptr CURL
  -> PtrConst.PtrConst RIP.CChar
  -> RIP.CInt
  -> IO (RIP.Ptr RIP.CChar)
hs_bindgen_adfb53b43f3640f2 =
  RIP.fromFFIType hs_bindgen_adfb53b43f3640f2_base

{-| __C declaration:__ @curl_easy_escape@

    __defined at:__ @curl\/curl.h 2698:19@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_easy_escape ::
     RIP.Ptr CURL
     -- ^ __C declaration:__ @handle@
  -> PtrConst.PtrConst RIP.CChar
     -- ^ __C declaration:__ @string@
  -> RIP.CInt
     -- ^ __C declaration:__ @length@
  -> IO (RIP.Ptr RIP.CChar)
curl_easy_escape = hs_bindgen_adfb53b43f3640f2

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_escape@
foreign import ccall safe "hs_bindgen_b43bd974f3bb2cfa" hs_bindgen_b43bd974f3bb2cfa_base ::
     RIP.Ptr RIP.Void
  -> RIP.Int32
  -> IO (RIP.Ptr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_escape@
hs_bindgen_b43bd974f3bb2cfa ::
     PtrConst.PtrConst RIP.CChar
  -> RIP.CInt
  -> IO (RIP.Ptr RIP.CChar)
hs_bindgen_b43bd974f3bb2cfa =
  RIP.fromFFIType hs_bindgen_b43bd974f3bb2cfa_base

{-| __C declaration:__ @curl_escape@

    __defined at:__ @curl\/curl.h 2703:19@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_escape ::
     PtrConst.PtrConst RIP.CChar
     -- ^ __C declaration:__ @string@
  -> RIP.CInt
     -- ^ __C declaration:__ @length@
  -> IO (RIP.Ptr RIP.CChar)
curl_escape = hs_bindgen_b43bd974f3bb2cfa

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_easy_unescape@
foreign import ccall safe "hs_bindgen_633ed955f3829c6d" hs_bindgen_633ed955f3829c6d_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> RIP.Int32
  -> RIP.Ptr RIP.Void
  -> IO (RIP.Ptr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_easy_unescape@
hs_bindgen_633ed955f3829c6d ::
     RIP.Ptr CURL
  -> PtrConst.PtrConst RIP.CChar
  -> RIP.CInt
  -> RIP.Ptr RIP.CInt
  -> IO (RIP.Ptr RIP.CChar)
hs_bindgen_633ed955f3829c6d =
  RIP.fromFFIType hs_bindgen_633ed955f3829c6d_base

{-| __C declaration:__ @curl_easy_unescape@

    __defined at:__ @curl\/curl.h 2717:19@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_easy_unescape ::
     RIP.Ptr CURL
     -- ^ __C declaration:__ @handle@
  -> PtrConst.PtrConst RIP.CChar
     -- ^ __C declaration:__ @string@
  -> RIP.CInt
     -- ^ __C declaration:__ @length@
  -> RIP.Ptr RIP.CInt
     -- ^ __C declaration:__ @outlength@
  -> IO (RIP.Ptr RIP.CChar)
curl_easy_unescape = hs_bindgen_633ed955f3829c6d

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_unescape@
foreign import ccall safe "hs_bindgen_72d34f951fbd3625" hs_bindgen_72d34f951fbd3625_base ::
     RIP.Ptr RIP.Void
  -> RIP.Int32
  -> IO (RIP.Ptr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_unescape@
hs_bindgen_72d34f951fbd3625 ::
     PtrConst.PtrConst RIP.CChar
  -> RIP.CInt
  -> IO (RIP.Ptr RIP.CChar)
hs_bindgen_72d34f951fbd3625 =
  RIP.fromFFIType hs_bindgen_72d34f951fbd3625_base

{-| __C declaration:__ @curl_unescape@

    __defined at:__ @curl\/curl.h 2723:19@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_unescape ::
     PtrConst.PtrConst RIP.CChar
     -- ^ __C declaration:__ @string@
  -> RIP.CInt
     -- ^ __C declaration:__ @length@
  -> IO (RIP.Ptr RIP.CChar)
curl_unescape = hs_bindgen_72d34f951fbd3625

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_free@
foreign import ccall safe "hs_bindgen_40dabdeb0f6f1765" hs_bindgen_40dabdeb0f6f1765_base ::
     RIP.Ptr RIP.Void
  -> IO ()

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_free@
hs_bindgen_40dabdeb0f6f1765 ::
     RIP.Ptr RIP.Void
  -> IO ()
hs_bindgen_40dabdeb0f6f1765 =
  RIP.fromFFIType hs_bindgen_40dabdeb0f6f1765_base

{-| __C declaration:__ @curl_free@

    __defined at:__ @curl\/curl.h 2734:18@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_free ::
     RIP.Ptr RIP.Void
     -- ^ __C declaration:__ @p@
  -> IO ()
curl_free = hs_bindgen_40dabdeb0f6f1765

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_global_init@
foreign import ccall safe "hs_bindgen_d1e307d3c520a53b" hs_bindgen_d1e307d3c520a53b_base ::
     RIP.Int64
  -> IO RIP.Word32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_global_init@
hs_bindgen_d1e307d3c520a53b ::
     RIP.CLong
  -> IO CURLcode
hs_bindgen_d1e307d3c520a53b =
  RIP.fromFFIType hs_bindgen_d1e307d3c520a53b_base

{-| __C declaration:__ @curl_global_init@

    __defined at:__ @curl\/curl.h 2747:22@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_global_init ::
     RIP.CLong
     -- ^ __C declaration:__ @flags@
  -> IO CURLcode
curl_global_init = hs_bindgen_d1e307d3c520a53b

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_global_init_mem@
foreign import ccall safe "hs_bindgen_f7e461ee49df9a49" hs_bindgen_f7e461ee49df9a49_base ::
     RIP.Int64
  -> RIP.FunPtr RIP.Void
  -> RIP.FunPtr RIP.Void
  -> RIP.FunPtr RIP.Void
  -> RIP.FunPtr RIP.Void
  -> RIP.FunPtr RIP.Void
  -> IO RIP.Word32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_global_init_mem@
hs_bindgen_f7e461ee49df9a49 ::
     RIP.CLong
  -> Curl_malloc_callback
  -> Curl_free_callback
  -> Curl_realloc_callback
  -> Curl_strdup_callback
  -> Curl_calloc_callback
  -> IO CURLcode
hs_bindgen_f7e461ee49df9a49 =
  RIP.fromFFIType hs_bindgen_f7e461ee49df9a49_base

{-| __C declaration:__ @curl_global_init_mem@

    __defined at:__ @curl\/curl.h 2762:22@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_global_init_mem ::
     RIP.CLong
     -- ^ __C declaration:__ @flags@
  -> Curl_malloc_callback
     -- ^ __C declaration:__ @m@
  -> Curl_free_callback
     -- ^ __C declaration:__ @f@
  -> Curl_realloc_callback
     -- ^ __C declaration:__ @r@
  -> Curl_strdup_callback
     -- ^ __C declaration:__ @s@
  -> Curl_calloc_callback
     -- ^ __C declaration:__ @c@
  -> IO CURLcode
curl_global_init_mem = hs_bindgen_f7e461ee49df9a49

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_global_cleanup@
foreign import ccall safe "hs_bindgen_9aebd62ed8b3eef0" hs_bindgen_9aebd62ed8b3eef0_base ::
     IO ()

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_global_cleanup@
hs_bindgen_9aebd62ed8b3eef0 :: IO ()
hs_bindgen_9aebd62ed8b3eef0 =
  RIP.fromFFIType hs_bindgen_9aebd62ed8b3eef0_base

{-| __C declaration:__ @curl_global_cleanup@

    __defined at:__ @curl\/curl.h 2777:18@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_global_cleanup :: IO ()
curl_global_cleanup = hs_bindgen_9aebd62ed8b3eef0

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_global_trace@
foreign import ccall safe "hs_bindgen_95da911c297d21f9" hs_bindgen_95da911c297d21f9_base ::
     RIP.Ptr RIP.Void
  -> IO RIP.Word32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_global_trace@
hs_bindgen_95da911c297d21f9 ::
     PtrConst.PtrConst RIP.CChar
  -> IO CURLcode
hs_bindgen_95da911c297d21f9 =
  RIP.fromFFIType hs_bindgen_95da911c297d21f9_base

{-| __C declaration:__ @curl_global_trace@

    __defined at:__ @curl\/curl.h 2790:22@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_global_trace ::
     PtrConst.PtrConst RIP.CChar
     -- ^ __C declaration:__ @config@
  -> IO CURLcode
curl_global_trace = hs_bindgen_95da911c297d21f9

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_global_sslset@
foreign import ccall safe "hs_bindgen_56f7faea82fbe9fe" hs_bindgen_56f7faea82fbe9fe_base ::
     RIP.Word32
  -> RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> IO RIP.Word32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_global_sslset@
hs_bindgen_56f7faea82fbe9fe ::
     Curl_sslbackend
  -> PtrConst.PtrConst RIP.CChar
  -> RIP.Ptr (RIP.Ptr (PtrConst.PtrConst Curl_ssl_backend))
  -> IO CURLsslset
hs_bindgen_56f7faea82fbe9fe =
  RIP.fromFFIType hs_bindgen_56f7faea82fbe9fe_base

{-| __C declaration:__ @curl_global_sslset@

    __defined at:__ @curl\/curl.h 2837:24@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_global_sslset ::
     Curl_sslbackend
     -- ^ __C declaration:__ @id@
  -> PtrConst.PtrConst RIP.CChar
     -- ^ __C declaration:__ @name@
  -> RIP.Ptr (RIP.Ptr (PtrConst.PtrConst Curl_ssl_backend))
     -- ^ __C declaration:__ @avail@
  -> IO CURLsslset
curl_global_sslset = hs_bindgen_56f7faea82fbe9fe

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_slist_append@
foreign import ccall safe "hs_bindgen_f0e7e84401899642" hs_bindgen_f0e7e84401899642_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> IO (RIP.Ptr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_slist_append@
hs_bindgen_f0e7e84401899642 ::
     RIP.Ptr Curl_slist
  -> PtrConst.PtrConst RIP.CChar
  -> IO (RIP.Ptr Curl_slist)
hs_bindgen_f0e7e84401899642 =
  RIP.fromFFIType hs_bindgen_f0e7e84401899642_base

{-| __C declaration:__ @curl_slist_append@

    __defined at:__ @curl\/curl.h 2848:32@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_slist_append ::
     RIP.Ptr Curl_slist
     -- ^ __C declaration:__ @list@
  -> PtrConst.PtrConst RIP.CChar
     -- ^ __C declaration:__ @data@
  -> IO (RIP.Ptr Curl_slist)
curl_slist_append = hs_bindgen_f0e7e84401899642

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_slist_free_all@
foreign import ccall safe "hs_bindgen_6ca39e212e636d24" hs_bindgen_6ca39e212e636d24_base ::
     RIP.Ptr RIP.Void
  -> IO ()

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_slist_free_all@
hs_bindgen_6ca39e212e636d24 ::
     RIP.Ptr Curl_slist
  -> IO ()
hs_bindgen_6ca39e212e636d24 =
  RIP.fromFFIType hs_bindgen_6ca39e212e636d24_base

{-| __C declaration:__ @curl_slist_free_all@

    __defined at:__ @curl\/curl.h 2858:18@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_slist_free_all ::
     RIP.Ptr Curl_slist
     -- ^ __C declaration:__ @list@
  -> IO ()
curl_slist_free_all = hs_bindgen_6ca39e212e636d24

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_getdate@
foreign import ccall safe "hs_bindgen_fad4ddd726b37713" hs_bindgen_fad4ddd726b37713_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> IO RIP.Int64

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_getdate@
hs_bindgen_fad4ddd726b37713 ::
     PtrConst.PtrConst RIP.CChar
  -> PtrConst.PtrConst HsBindgen.Runtime.LibC.CTime
  -> IO HsBindgen.Runtime.LibC.CTime
hs_bindgen_fad4ddd726b37713 =
  RIP.fromFFIType hs_bindgen_fad4ddd726b37713_base

{-| __C declaration:__ @curl_getdate@

    __defined at:__ @curl\/curl.h 2869:20@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_getdate ::
     PtrConst.PtrConst RIP.CChar
     -- ^ __C declaration:__ @p@
  -> PtrConst.PtrConst HsBindgen.Runtime.LibC.CTime
     -- ^ __C declaration:__ @unused@
  -> IO HsBindgen.Runtime.LibC.CTime
curl_getdate = hs_bindgen_fad4ddd726b37713

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_share_init@
foreign import ccall safe "hs_bindgen_b6af684889de7d89" hs_bindgen_b6af684889de7d89_base ::
     IO (RIP.Ptr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_share_init@
hs_bindgen_b6af684889de7d89 :: IO (RIP.Ptr CURLSH)
hs_bindgen_b6af684889de7d89 =
  RIP.fromFFIType hs_bindgen_b6af684889de7d89_base

{-| __C declaration:__ @curl_share_init@

    __defined at:__ @curl\/curl.h 3077:21@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_share_init :: IO (RIP.Ptr CURLSH)
curl_share_init = hs_bindgen_b6af684889de7d89

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_share_cleanup@
foreign import ccall safe "hs_bindgen_27d1051c1527a8de" hs_bindgen_27d1051c1527a8de_base ::
     RIP.Ptr RIP.Void
  -> IO RIP.Word32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_share_cleanup@
hs_bindgen_27d1051c1527a8de ::
     RIP.Ptr CURLSH
  -> IO CURLSHcode
hs_bindgen_27d1051c1527a8de =
  RIP.fromFFIType hs_bindgen_27d1051c1527a8de_base

{-| __C declaration:__ @curl_share_cleanup@

    __defined at:__ @curl\/curl.h 3080:24@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_share_cleanup ::
     RIP.Ptr CURLSH
     -- ^ __C declaration:__ @share@
  -> IO CURLSHcode
curl_share_cleanup = hs_bindgen_27d1051c1527a8de

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_version_info@
foreign import ccall safe "hs_bindgen_44646990d3d0a6a3" hs_bindgen_44646990d3d0a6a3_base ::
     RIP.Word32
  -> IO (RIP.Ptr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_version_info@
hs_bindgen_44646990d3d0a6a3 ::
     CURLversion
  -> IO (RIP.Ptr Curl_version_info_data)
hs_bindgen_44646990d3d0a6a3 =
  RIP.fromFFIType hs_bindgen_44646990d3d0a6a3_base

{-| __C declaration:__ @curl_version_info@

    __defined at:__ @curl\/curl.h 3218:37@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_version_info ::
     CURLversion
     -- ^ __C declaration:__ @stamp@
  -> IO (RIP.Ptr Curl_version_info_data)
curl_version_info = hs_bindgen_44646990d3d0a6a3

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_easy_strerror@
foreign import ccall safe "hs_bindgen_4c92e431b87cb4e1" hs_bindgen_4c92e431b87cb4e1_base ::
     RIP.Word32
  -> IO (RIP.Ptr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_easy_strerror@
hs_bindgen_4c92e431b87cb4e1 ::
     CURLcode
  -> IO (PtrConst.PtrConst RIP.CChar)
hs_bindgen_4c92e431b87cb4e1 =
  RIP.fromFFIType hs_bindgen_4c92e431b87cb4e1_base

{-| __C declaration:__ @curl_easy_strerror@

    __defined at:__ @curl\/curl.h 3229:25@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_easy_strerror ::
     CURLcode
     -- ^ __C declaration:__ @error@
  -> IO (PtrConst.PtrConst RIP.CChar)
curl_easy_strerror = hs_bindgen_4c92e431b87cb4e1

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_share_strerror@
foreign import ccall safe "hs_bindgen_27350554c5b1f351" hs_bindgen_27350554c5b1f351_base ::
     RIP.Word32
  -> IO (RIP.Ptr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_share_strerror@
hs_bindgen_27350554c5b1f351 ::
     CURLSHcode
  -> IO (PtrConst.PtrConst RIP.CChar)
hs_bindgen_27350554c5b1f351 =
  RIP.fromFFIType hs_bindgen_27350554c5b1f351_base

{-| __C declaration:__ @curl_share_strerror@

    __defined at:__ @curl\/curl.h 3240:25@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_share_strerror ::
     CURLSHcode
     -- ^ __C declaration:__ @error@
  -> IO (PtrConst.PtrConst RIP.CChar)
curl_share_strerror = hs_bindgen_27350554c5b1f351

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_easy_pause@
foreign import ccall safe "hs_bindgen_46bffba4fb398c62" hs_bindgen_46bffba4fb398c62_base ::
     RIP.Ptr RIP.Void
  -> RIP.Int32
  -> IO RIP.Word32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_easy_pause@
hs_bindgen_46bffba4fb398c62 ::
     RIP.Ptr CURL
  -> RIP.CInt
  -> IO CURLcode
hs_bindgen_46bffba4fb398c62 =
  RIP.fromFFIType hs_bindgen_46bffba4fb398c62_base

{-| __C declaration:__ @curl_easy_pause@

    __defined at:__ @curl\/curl.h 3251:22@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_easy_pause ::
     RIP.Ptr CURL
     -- ^ __C declaration:__ @handle@
  -> RIP.CInt
     -- ^ __C declaration:__ @bitmask@
  -> IO CURLcode
curl_easy_pause = hs_bindgen_46bffba4fb398c62

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_easy_ssls_import@
foreign import ccall safe "hs_bindgen_e8c301cb68d9a569" hs_bindgen_e8c301cb68d9a569_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> RIP.Word64
  -> RIP.Ptr RIP.Void
  -> RIP.Word64
  -> IO RIP.Word32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_easy_ssls_import@
hs_bindgen_e8c301cb68d9a569 ::
     RIP.Ptr CURL
  -> PtrConst.PtrConst RIP.CChar
  -> PtrConst.PtrConst RIP.CUChar
  -> HsBindgen.Runtime.LibC.CSize
  -> PtrConst.PtrConst RIP.CUChar
  -> HsBindgen.Runtime.LibC.CSize
  -> IO CURLcode
hs_bindgen_e8c301cb68d9a569 =
  RIP.fromFFIType hs_bindgen_e8c301cb68d9a569_base

{-| __C declaration:__ @curl_easy_ssls_import@

    __defined at:__ @curl\/curl.h 3270:22@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_easy_ssls_import ::
     RIP.Ptr CURL
     -- ^ __C declaration:__ @handle@
  -> PtrConst.PtrConst RIP.CChar
     -- ^ __C declaration:__ @session_key@
  -> PtrConst.PtrConst RIP.CUChar
     -- ^ __C declaration:__ @shmac@
  -> HsBindgen.Runtime.LibC.CSize
     -- ^ __C declaration:__ @shmac_len@
  -> PtrConst.PtrConst RIP.CUChar
     -- ^ __C declaration:__ @sdata@
  -> HsBindgen.Runtime.LibC.CSize
     -- ^ __C declaration:__ @sdata_len@
  -> IO CURLcode
curl_easy_ssls_import = hs_bindgen_e8c301cb68d9a569

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_easy_ssls_export@
foreign import ccall safe "hs_bindgen_86261e8682e27893" hs_bindgen_86261e8682e27893_base ::
     RIP.Ptr RIP.Void
  -> RIP.FunPtr RIP.Void
  -> RIP.Ptr RIP.Void
  -> IO RIP.Word32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Safe_curl_easy_ssls_export@
hs_bindgen_86261e8682e27893 ::
     RIP.Ptr CURL
  -> RIP.FunPtr Curl_ssls_export_cb
  -> RIP.Ptr RIP.Void
  -> IO CURLcode
hs_bindgen_86261e8682e27893 =
  RIP.fromFFIType hs_bindgen_86261e8682e27893_base

{-| __C declaration:__ @curl_easy_ssls_export@

    __defined at:__ @curl\/curl.h 3301:22@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
curl_easy_ssls_export ::
     RIP.Ptr CURL
     -- ^ __C declaration:__ @handle@
  -> RIP.FunPtr Curl_ssls_export_cb
     -- ^ __C declaration:__ @export_fn@
  -> RIP.Ptr RIP.Void
     -- ^ __C declaration:__ @userptr@
  -> IO CURLcode
curl_easy_ssls_export = hs_bindgen_86261e8682e27893
