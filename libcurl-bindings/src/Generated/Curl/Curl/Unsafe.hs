{-# LANGUAGE ForeignFunctionInterface #-}
{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE TemplateHaskell #-}
{-# OPTIONS_HADDOCK prune #-}

module Generated.Curl.Curl.Unsafe
    ( Generated.Curl.Curl.Unsafe.curl_easy_header
    , Generated.Curl.Curl.Unsafe.curl_easy_nextheader
    , Generated.Curl.Curl.Unsafe.curl_strequal
    , Generated.Curl.Curl.Unsafe.curl_strnequal
    , Generated.Curl.Curl.Unsafe.curl_mime_init
    , Generated.Curl.Curl.Unsafe.curl_mime_free
    , Generated.Curl.Curl.Unsafe.curl_mime_addpart
    , Generated.Curl.Curl.Unsafe.curl_mime_name
    , Generated.Curl.Curl.Unsafe.curl_mime_filename
    , Generated.Curl.Curl.Unsafe.curl_mime_type
    , Generated.Curl.Curl.Unsafe.curl_mime_encoder
    , Generated.Curl.Curl.Unsafe.curl_mime_data
    , Generated.Curl.Curl.Unsafe.curl_mime_filedata
    , Generated.Curl.Curl.Unsafe.curl_mime_data_cb
    , Generated.Curl.Curl.Unsafe.curl_mime_subparts
    , Generated.Curl.Curl.Unsafe.curl_mime_headers
    , Generated.Curl.Curl.Unsafe.curl_getenv
    , Generated.Curl.Curl.Unsafe.curl_version
    , Generated.Curl.Curl.Unsafe.curl_easy_escape
    , Generated.Curl.Curl.Unsafe.curl_escape
    , Generated.Curl.Curl.Unsafe.curl_easy_unescape
    , Generated.Curl.Curl.Unsafe.curl_unescape
    , Generated.Curl.Curl.Unsafe.curl_free
    , Generated.Curl.Curl.Unsafe.curl_global_init
    , Generated.Curl.Curl.Unsafe.curl_global_init_mem
    , Generated.Curl.Curl.Unsafe.curl_global_cleanup
    , Generated.Curl.Curl.Unsafe.curl_global_trace
    , Generated.Curl.Curl.Unsafe.curl_global_sslset
    , Generated.Curl.Curl.Unsafe.curl_slist_append
    , Generated.Curl.Curl.Unsafe.curl_slist_free_all
    , Generated.Curl.Curl.Unsafe.curl_getdate
    , Generated.Curl.Curl.Unsafe.curl_share_init
    , Generated.Curl.Curl.Unsafe.curl_share_cleanup
    , Generated.Curl.Curl.Unsafe.curl_version_info
    , Generated.Curl.Curl.Unsafe.curl_easy_strerror
    , Generated.Curl.Curl.Unsafe.curl_share_strerror
    , Generated.Curl.Curl.Unsafe.curl_easy_pause
    , Generated.Curl.Curl.Unsafe.curl_easy_ssls_import
    , Generated.Curl.Curl.Unsafe.curl_easy_ssls_export
    )
  where

import qualified HsBindgen.Runtime.LibC
import qualified HsBindgen.Runtime.PtrConst as PtrConst
import qualified HsBindgen.Runtime.Support as BG
import qualified HsBindgen.Runtime.Support.CAPI
import Generated.Curl.Curl
import Prelude (IO, fmap)

$(HsBindgen.Runtime.Support.CAPI.addCSource (HsBindgen.Runtime.Support.CAPI.unlines
  [ "#include <curl/curl.h>"
  , "CURLHcode hs_bindgen_e71dd5007c628c42 ("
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
  , "struct curl_header *hs_bindgen_137decc1d48adb1d ("
  , "  CURL *arg1,"
  , "  unsigned int arg2,"
  , "  signed int arg3,"
  , "  struct curl_header *arg4"
  , ")"
  , "{"
  , "  return (curl_easy_nextheader)(arg1, arg2, arg3, arg4);"
  , "}"
  , "signed int hs_bindgen_520b735cbef0d33c ("
  , "  char const *arg1,"
  , "  char const *arg2"
  , ")"
  , "{"
  , "  return (curl_strequal)(arg1, arg2);"
  , "}"
  , "signed int hs_bindgen_e8bc6df6920fc9c6 ("
  , "  char const *arg1,"
  , "  char const *arg2,"
  , "  size_t arg3"
  , ")"
  , "{"
  , "  return (curl_strnequal)(arg1, arg2, arg3);"
  , "}"
  , "curl_mime *hs_bindgen_7bcc6a043dd9d9da ("
  , "  CURL *arg1"
  , ")"
  , "{"
  , "  return (curl_mime_init)(arg1);"
  , "}"
  , "void hs_bindgen_bf87fdf2e6e6f550 ("
  , "  curl_mime *arg1"
  , ")"
  , "{"
  , "  (curl_mime_free)(arg1);"
  , "}"
  , "curl_mimepart *hs_bindgen_4f618ae59e7fe26e ("
  , "  curl_mime *arg1"
  , ")"
  , "{"
  , "  return (curl_mime_addpart)(arg1);"
  , "}"
  , "CURLcode hs_bindgen_58d54b6a4261573c ("
  , "  curl_mimepart *arg1,"
  , "  char const *arg2"
  , ")"
  , "{"
  , "  return (curl_mime_name)(arg1, arg2);"
  , "}"
  , "CURLcode hs_bindgen_baa70c1b2b4c14d2 ("
  , "  curl_mimepart *arg1,"
  , "  char const *arg2"
  , ")"
  , "{"
  , "  return (curl_mime_filename)(arg1, arg2);"
  , "}"
  , "CURLcode hs_bindgen_c32ee7fd51e3e9ca ("
  , "  curl_mimepart *arg1,"
  , "  char const *arg2"
  , ")"
  , "{"
  , "  return (curl_mime_type)(arg1, arg2);"
  , "}"
  , "CURLcode hs_bindgen_5e5bc6b193d4dcee ("
  , "  curl_mimepart *arg1,"
  , "  char const *arg2"
  , ")"
  , "{"
  , "  return (curl_mime_encoder)(arg1, arg2);"
  , "}"
  , "CURLcode hs_bindgen_64f3df9352ec2577 ("
  , "  curl_mimepart *arg1,"
  , "  char const *arg2,"
  , "  size_t arg3"
  , ")"
  , "{"
  , "  return (curl_mime_data)(arg1, arg2, arg3);"
  , "}"
  , "CURLcode hs_bindgen_545a432f5080f93f ("
  , "  curl_mimepart *arg1,"
  , "  char const *arg2"
  , ")"
  , "{"
  , "  return (curl_mime_filedata)(arg1, arg2);"
  , "}"
  , "CURLcode hs_bindgen_736f3c3242ca79f0 ("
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
  , "CURLcode hs_bindgen_57b29c24e3e737d0 ("
  , "  curl_mimepart *arg1,"
  , "  curl_mime *arg2"
  , ")"
  , "{"
  , "  return (curl_mime_subparts)(arg1, arg2);"
  , "}"
  , "CURLcode hs_bindgen_84dbd5c4fd450512 ("
  , "  curl_mimepart *arg1,"
  , "  struct curl_slist *arg2,"
  , "  signed int arg3"
  , ")"
  , "{"
  , "  return (curl_mime_headers)(arg1, arg2, arg3);"
  , "}"
  , "char *hs_bindgen_0ba23b832c268c14 ("
  , "  char const *arg1"
  , ")"
  , "{"
  , "  return (curl_getenv)(arg1);"
  , "}"
  , "char *hs_bindgen_ea5d8873b6da24f7 (void)"
  , "{"
  , "  return (curl_version)();"
  , "}"
  , "char *hs_bindgen_cecdfa23d28ebea4 ("
  , "  CURL *arg1,"
  , "  char const *arg2,"
  , "  signed int arg3"
  , ")"
  , "{"
  , "  return (curl_easy_escape)(arg1, arg2, arg3);"
  , "}"
  , "char *hs_bindgen_ef689abeb83599e6 ("
  , "  char const *arg1,"
  , "  signed int arg2"
  , ")"
  , "{"
  , "  return (curl_escape)(arg1, arg2);"
  , "}"
  , "char *hs_bindgen_e3b3e663cd396b11 ("
  , "  CURL *arg1,"
  , "  char const *arg2,"
  , "  signed int arg3,"
  , "  signed int *arg4"
  , ")"
  , "{"
  , "  return (curl_easy_unescape)(arg1, arg2, arg3, arg4);"
  , "}"
  , "char *hs_bindgen_aad77c713a9b096c ("
  , "  char const *arg1,"
  , "  signed int arg2"
  , ")"
  , "{"
  , "  return (curl_unescape)(arg1, arg2);"
  , "}"
  , "void hs_bindgen_dd1f76030f86c011 ("
  , "  void *arg1"
  , ")"
  , "{"
  , "  (curl_free)(arg1);"
  , "}"
  , "CURLcode hs_bindgen_78e32583a8ccfabc ("
  , "  signed long arg1"
  , ")"
  , "{"
  , "  return (curl_global_init)(arg1);"
  , "}"
  , "CURLcode hs_bindgen_1a374b543c6e0e0c ("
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
  , "void hs_bindgen_2897adbd15ddb0e7 (void)"
  , "{"
  , "  (curl_global_cleanup)();"
  , "}"
  , "CURLcode hs_bindgen_7ce574c6d141690c ("
  , "  char const *arg1"
  , ")"
  , "{"
  , "  return (curl_global_trace)(arg1);"
  , "}"
  , "CURLsslset hs_bindgen_4a615bba92a590e8 ("
  , "  curl_sslbackend arg1,"
  , "  char const *arg2,"
  , "  curl_ssl_backend const ***arg3"
  , ")"
  , "{"
  , "  return (curl_global_sslset)(arg1, arg2, arg3);"
  , "}"
  , "struct curl_slist *hs_bindgen_555ea9c28c4f1371 ("
  , "  struct curl_slist *arg1,"
  , "  char const *arg2"
  , ")"
  , "{"
  , "  return (curl_slist_append)(arg1, arg2);"
  , "}"
  , "void hs_bindgen_b5a1c38d963a4aed ("
  , "  struct curl_slist *arg1"
  , ")"
  , "{"
  , "  (curl_slist_free_all)(arg1);"
  , "}"
  , "time_t hs_bindgen_c8560ccf04d3a895 ("
  , "  char const *arg1,"
  , "  time_t const *arg2"
  , ")"
  , "{"
  , "  return (curl_getdate)(arg1, arg2);"
  , "}"
  , "CURLSH *hs_bindgen_74c38424f692ecab (void)"
  , "{"
  , "  return (curl_share_init)();"
  , "}"
  , "CURLSHcode hs_bindgen_237314ee80d59d94 ("
  , "  CURLSH *arg1"
  , ")"
  , "{"
  , "  return (curl_share_cleanup)(arg1);"
  , "}"
  , "curl_version_info_data *hs_bindgen_ac37ccfb39e370f6 ("
  , "  CURLversion arg1"
  , ")"
  , "{"
  , "  return (curl_version_info)(arg1);"
  , "}"
  , "char const *hs_bindgen_2678dcdf79c2ba10 ("
  , "  CURLcode arg1"
  , ")"
  , "{"
  , "  return (curl_easy_strerror)(arg1);"
  , "}"
  , "char const *hs_bindgen_d99b19e3569d21ac ("
  , "  CURLSHcode arg1"
  , ")"
  , "{"
  , "  return (curl_share_strerror)(arg1);"
  , "}"
  , "CURLcode hs_bindgen_fdcb17214d3edc05 ("
  , "  CURL *arg1,"
  , "  signed int arg2"
  , ")"
  , "{"
  , "  return (curl_easy_pause)(arg1, arg2);"
  , "}"
  , "CURLcode hs_bindgen_89b2b50de78c1c4c ("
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
  , "CURLcode hs_bindgen_60288fde4604bdd6 ("
  , "  CURL *arg1,"
  , "  curl_ssls_export_cb *arg2,"
  , "  void *arg3"
  , ")"
  , "{"
  , "  return (curl_easy_ssls_export)(arg1, arg2, arg3);"
  , "}"
  ]))

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_easy_header@
foreign import ccall unsafe "hs_bindgen_e71dd5007c628c42" hs_bindgen_e71dd5007c628c42_base ::
     BG.Ptr BG.Void
  -> BG.Ptr BG.Void
  -> HsBindgen.Runtime.LibC.CSize
  -> BG.CUInt
  -> BG.CInt
  -> BG.Ptr BG.Void
  -> IO BG.CUInt

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_easy_header@
hs_bindgen_e71dd5007c628c42 ::
     BG.Ptr CURL
  -> PtrConst.PtrConst BG.CChar
  -> HsBindgen.Runtime.LibC.CSize
  -> BG.CUInt
  -> BG.CInt
  -> BG.Ptr (BG.Ptr Curl_header)
  -> IO CURLHcode
hs_bindgen_e71dd5007c628c42 =
  \x0 ->
    \x1 ->
      \x2 ->
        \x3 ->
          \x4 ->
            \x5 ->
              fmap BG.fromFFIType (hs_bindgen_e71dd5007c628c42_base (BG.toFFIType x0) (BG.toFFIType x1) (BG.toFFIType x2) (BG.toFFIType x3) (BG.toFFIType x4) (BG.toFFIType x5))

{-| __C declaration:__ @curl_easy_header@

    __defined at:__ @header.h 58:23@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_header ::
     BG.Ptr CURL
     -- ^ __C declaration:__ @easy@
  -> PtrConst.PtrConst BG.CChar
     -- ^ __C declaration:__ @name@
  -> HsBindgen.Runtime.LibC.CSize
     -- ^ __C declaration:__ @index@
  -> BG.CUInt
     -- ^ __C declaration:__ @origin@
  -> BG.CInt
     -- ^ __C declaration:__ @request@
  -> BG.Ptr (BG.Ptr Curl_header)
     -- ^ __C declaration:__ @hout@
  -> IO CURLHcode
curl_easy_header = hs_bindgen_e71dd5007c628c42

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_easy_nextheader@
foreign import ccall unsafe "hs_bindgen_137decc1d48adb1d" hs_bindgen_137decc1d48adb1d_base ::
     BG.Ptr BG.Void
  -> BG.CUInt
  -> BG.CInt
  -> BG.Ptr BG.Void
  -> IO (BG.Ptr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_easy_nextheader@
hs_bindgen_137decc1d48adb1d ::
     BG.Ptr CURL
  -> BG.CUInt
  -> BG.CInt
  -> BG.Ptr Curl_header
  -> IO (BG.Ptr Curl_header)
hs_bindgen_137decc1d48adb1d =
  \x0 ->
    \x1 ->
      \x2 ->
        \x3 ->
          fmap BG.fromFFIType (hs_bindgen_137decc1d48adb1d_base (BG.toFFIType x0) (BG.toFFIType x1) (BG.toFFIType x2) (BG.toFFIType x3))

{-| __C declaration:__ @curl_easy_nextheader@

    __defined at:__ @header.h 65:33@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_nextheader ::
     BG.Ptr CURL
     -- ^ __C declaration:__ @easy@
  -> BG.CUInt
     -- ^ __C declaration:__ @origin@
  -> BG.CInt
     -- ^ __C declaration:__ @request@
  -> BG.Ptr Curl_header
     -- ^ __C declaration:__ @prev@
  -> IO (BG.Ptr Curl_header)
curl_easy_nextheader = hs_bindgen_137decc1d48adb1d

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_strequal@
foreign import ccall unsafe "hs_bindgen_520b735cbef0d33c" hs_bindgen_520b735cbef0d33c_base ::
     BG.Ptr BG.Void
  -> BG.Ptr BG.Void
  -> IO BG.CInt

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_strequal@
hs_bindgen_520b735cbef0d33c ::
     PtrConst.PtrConst BG.CChar
  -> PtrConst.PtrConst BG.CChar
  -> IO BG.CInt
hs_bindgen_520b735cbef0d33c =
  \x0 ->
    \x1 ->
      fmap BG.fromFFIType (hs_bindgen_520b735cbef0d33c_base (BG.toFFIType x0) (BG.toFFIType x1))

{-| __C declaration:__ @curl_strequal@

    __defined at:__ @curl\/curl.h 2423:17@

    __exported by:__ @curl\/curl.h@
-}
curl_strequal ::
     PtrConst.PtrConst BG.CChar
     -- ^ __C declaration:__ @s1@
  -> PtrConst.PtrConst BG.CChar
     -- ^ __C declaration:__ @s2@
  -> IO BG.CInt
curl_strequal = hs_bindgen_520b735cbef0d33c

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_strnequal@
foreign import ccall unsafe "hs_bindgen_e8bc6df6920fc9c6" hs_bindgen_e8bc6df6920fc9c6_base ::
     BG.Ptr BG.Void
  -> BG.Ptr BG.Void
  -> HsBindgen.Runtime.LibC.CSize
  -> IO BG.CInt

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_strnequal@
hs_bindgen_e8bc6df6920fc9c6 ::
     PtrConst.PtrConst BG.CChar
  -> PtrConst.PtrConst BG.CChar
  -> HsBindgen.Runtime.LibC.CSize
  -> IO BG.CInt
hs_bindgen_e8bc6df6920fc9c6 =
  \x0 ->
    \x1 ->
      \x2 ->
        fmap BG.fromFFIType (hs_bindgen_e8bc6df6920fc9c6_base (BG.toFFIType x0) (BG.toFFIType x1) (BG.toFFIType x2))

{-| __C declaration:__ @curl_strnequal@

    __defined at:__ @curl\/curl.h 2424:17@

    __exported by:__ @curl\/curl.h@
-}
curl_strnequal ::
     PtrConst.PtrConst BG.CChar
     -- ^ __C declaration:__ @s1@
  -> PtrConst.PtrConst BG.CChar
     -- ^ __C declaration:__ @s2@
  -> HsBindgen.Runtime.LibC.CSize
     -- ^ __C declaration:__ @n@
  -> IO BG.CInt
curl_strnequal = hs_bindgen_e8bc6df6920fc9c6

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_mime_init@
foreign import ccall unsafe "hs_bindgen_7bcc6a043dd9d9da" hs_bindgen_7bcc6a043dd9d9da_base ::
     BG.Ptr BG.Void
  -> IO (BG.Ptr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_mime_init@
hs_bindgen_7bcc6a043dd9d9da ::
     BG.Ptr CURL
  -> IO (BG.Ptr Curl_mime)
hs_bindgen_7bcc6a043dd9d9da =
  \x0 ->
    fmap BG.fromFFIType (hs_bindgen_7bcc6a043dd9d9da_base (BG.toFFIType x0))

{-| __C declaration:__ @curl_mime_init@

    __defined at:__ @curl\/curl.h 2441:24@

    __exported by:__ @curl\/curl.h@
-}
curl_mime_init ::
     BG.Ptr CURL
     -- ^ __C declaration:__ @easy@
  -> IO (BG.Ptr Curl_mime)
curl_mime_init = hs_bindgen_7bcc6a043dd9d9da

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_mime_free@
foreign import ccall unsafe "hs_bindgen_bf87fdf2e6e6f550" hs_bindgen_bf87fdf2e6e6f550_base ::
     BG.Ptr BG.Void
  -> IO ()

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_mime_free@
hs_bindgen_bf87fdf2e6e6f550 ::
     BG.Ptr Curl_mime
  -> IO ()
hs_bindgen_bf87fdf2e6e6f550 =
  \x0 ->
    hs_bindgen_bf87fdf2e6e6f550_base (BG.toFFIType x0)

{-| __C declaration:__ @curl_mime_free@

    __defined at:__ @curl\/curl.h 2450:18@

    __exported by:__ @curl\/curl.h@
-}
curl_mime_free ::
     BG.Ptr Curl_mime
     -- ^ __C declaration:__ @mime@
  -> IO ()
curl_mime_free = hs_bindgen_bf87fdf2e6e6f550

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_mime_addpart@
foreign import ccall unsafe "hs_bindgen_4f618ae59e7fe26e" hs_bindgen_4f618ae59e7fe26e_base ::
     BG.Ptr BG.Void
  -> IO (BG.Ptr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_mime_addpart@
hs_bindgen_4f618ae59e7fe26e ::
     BG.Ptr Curl_mime
  -> IO (BG.Ptr Curl_mimepart)
hs_bindgen_4f618ae59e7fe26e =
  \x0 ->
    fmap BG.fromFFIType (hs_bindgen_4f618ae59e7fe26e_base (BG.toFFIType x0))

{-| __C declaration:__ @curl_mime_addpart@

    __defined at:__ @curl\/curl.h 2460:28@

    __exported by:__ @curl\/curl.h@
-}
curl_mime_addpart ::
     BG.Ptr Curl_mime
     -- ^ __C declaration:__ @mime@
  -> IO (BG.Ptr Curl_mimepart)
curl_mime_addpart = hs_bindgen_4f618ae59e7fe26e

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_mime_name@
foreign import ccall unsafe "hs_bindgen_58d54b6a4261573c" hs_bindgen_58d54b6a4261573c_base ::
     BG.Ptr BG.Void
  -> BG.Ptr BG.Void
  -> IO BG.CUInt

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_mime_name@
hs_bindgen_58d54b6a4261573c ::
     BG.Ptr Curl_mimepart
  -> PtrConst.PtrConst BG.CChar
  -> IO CURLcode
hs_bindgen_58d54b6a4261573c =
  \x0 ->
    \x1 ->
      fmap BG.fromFFIType (hs_bindgen_58d54b6a4261573c_base (BG.toFFIType x0) (BG.toFFIType x1))

{-| __C declaration:__ @curl_mime_name@

    __defined at:__ @curl\/curl.h 2469:22@

    __exported by:__ @curl\/curl.h@
-}
curl_mime_name ::
     BG.Ptr Curl_mimepart
     -- ^ __C declaration:__ @part@
  -> PtrConst.PtrConst BG.CChar
     -- ^ __C declaration:__ @name@
  -> IO CURLcode
curl_mime_name = hs_bindgen_58d54b6a4261573c

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_mime_filename@
foreign import ccall unsafe "hs_bindgen_baa70c1b2b4c14d2" hs_bindgen_baa70c1b2b4c14d2_base ::
     BG.Ptr BG.Void
  -> BG.Ptr BG.Void
  -> IO BG.CUInt

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_mime_filename@
hs_bindgen_baa70c1b2b4c14d2 ::
     BG.Ptr Curl_mimepart
  -> PtrConst.PtrConst BG.CChar
  -> IO CURLcode
hs_bindgen_baa70c1b2b4c14d2 =
  \x0 ->
    \x1 ->
      fmap BG.fromFFIType (hs_bindgen_baa70c1b2b4c14d2_base (BG.toFFIType x0) (BG.toFFIType x1))

{-| __C declaration:__ @curl_mime_filename@

    __defined at:__ @curl\/curl.h 2478:22@

    __exported by:__ @curl\/curl.h@
-}
curl_mime_filename ::
     BG.Ptr Curl_mimepart
     -- ^ __C declaration:__ @part@
  -> PtrConst.PtrConst BG.CChar
     -- ^ __C declaration:__ @filename@
  -> IO CURLcode
curl_mime_filename = hs_bindgen_baa70c1b2b4c14d2

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_mime_type@
foreign import ccall unsafe "hs_bindgen_c32ee7fd51e3e9ca" hs_bindgen_c32ee7fd51e3e9ca_base ::
     BG.Ptr BG.Void
  -> BG.Ptr BG.Void
  -> IO BG.CUInt

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_mime_type@
hs_bindgen_c32ee7fd51e3e9ca ::
     BG.Ptr Curl_mimepart
  -> PtrConst.PtrConst BG.CChar
  -> IO CURLcode
hs_bindgen_c32ee7fd51e3e9ca =
  \x0 ->
    \x1 ->
      fmap BG.fromFFIType (hs_bindgen_c32ee7fd51e3e9ca_base (BG.toFFIType x0) (BG.toFFIType x1))

{-| __C declaration:__ @curl_mime_type@

    __defined at:__ @curl\/curl.h 2488:22@

    __exported by:__ @curl\/curl.h@
-}
curl_mime_type ::
     BG.Ptr Curl_mimepart
     -- ^ __C declaration:__ @part@
  -> PtrConst.PtrConst BG.CChar
     -- ^ __C declaration:__ @mimetype@
  -> IO CURLcode
curl_mime_type = hs_bindgen_c32ee7fd51e3e9ca

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_mime_encoder@
foreign import ccall unsafe "hs_bindgen_5e5bc6b193d4dcee" hs_bindgen_5e5bc6b193d4dcee_base ::
     BG.Ptr BG.Void
  -> BG.Ptr BG.Void
  -> IO BG.CUInt

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_mime_encoder@
hs_bindgen_5e5bc6b193d4dcee ::
     BG.Ptr Curl_mimepart
  -> PtrConst.PtrConst BG.CChar
  -> IO CURLcode
hs_bindgen_5e5bc6b193d4dcee =
  \x0 ->
    \x1 ->
      fmap BG.fromFFIType (hs_bindgen_5e5bc6b193d4dcee_base (BG.toFFIType x0) (BG.toFFIType x1))

{-| __C declaration:__ @curl_mime_encoder@

    __defined at:__ @curl\/curl.h 2497:22@

    __exported by:__ @curl\/curl.h@
-}
curl_mime_encoder ::
     BG.Ptr Curl_mimepart
     -- ^ __C declaration:__ @part@
  -> PtrConst.PtrConst BG.CChar
     -- ^ __C declaration:__ @encoding@
  -> IO CURLcode
curl_mime_encoder = hs_bindgen_5e5bc6b193d4dcee

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_mime_data@
foreign import ccall unsafe "hs_bindgen_64f3df9352ec2577" hs_bindgen_64f3df9352ec2577_base ::
     BG.Ptr BG.Void
  -> BG.Ptr BG.Void
  -> HsBindgen.Runtime.LibC.CSize
  -> IO BG.CUInt

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_mime_data@
hs_bindgen_64f3df9352ec2577 ::
     BG.Ptr Curl_mimepart
  -> PtrConst.PtrConst BG.CChar
  -> HsBindgen.Runtime.LibC.CSize
  -> IO CURLcode
hs_bindgen_64f3df9352ec2577 =
  \x0 ->
    \x1 ->
      \x2 ->
        fmap BG.fromFFIType (hs_bindgen_64f3df9352ec2577_base (BG.toFFIType x0) (BG.toFFIType x1) (BG.toFFIType x2))

{-| __C declaration:__ @curl_mime_data@

    __defined at:__ @curl\/curl.h 2507:22@

    __exported by:__ @curl\/curl.h@
-}
curl_mime_data ::
     BG.Ptr Curl_mimepart
     -- ^ __C declaration:__ @part@
  -> PtrConst.PtrConst BG.CChar
     -- ^ __C declaration:__ @data@
  -> HsBindgen.Runtime.LibC.CSize
     -- ^ __C declaration:__ @datasize@
  -> IO CURLcode
curl_mime_data = hs_bindgen_64f3df9352ec2577

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_mime_filedata@
foreign import ccall unsafe "hs_bindgen_545a432f5080f93f" hs_bindgen_545a432f5080f93f_base ::
     BG.Ptr BG.Void
  -> BG.Ptr BG.Void
  -> IO BG.CUInt

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_mime_filedata@
hs_bindgen_545a432f5080f93f ::
     BG.Ptr Curl_mimepart
  -> PtrConst.PtrConst BG.CChar
  -> IO CURLcode
hs_bindgen_545a432f5080f93f =
  \x0 ->
    \x1 ->
      fmap BG.fromFFIType (hs_bindgen_545a432f5080f93f_base (BG.toFFIType x0) (BG.toFFIType x1))

{-| __C declaration:__ @curl_mime_filedata@

    __defined at:__ @curl\/curl.h 2517:22@

    __exported by:__ @curl\/curl.h@
-}
curl_mime_filedata ::
     BG.Ptr Curl_mimepart
     -- ^ __C declaration:__ @part@
  -> PtrConst.PtrConst BG.CChar
     -- ^ __C declaration:__ @filename@
  -> IO CURLcode
curl_mime_filedata = hs_bindgen_545a432f5080f93f

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_mime_data_cb@
foreign import ccall unsafe "hs_bindgen_736f3c3242ca79f0" hs_bindgen_736f3c3242ca79f0_base ::
     BG.Ptr BG.Void
  -> BG.CLong
  -> BG.FunPtr BG.Void
  -> BG.FunPtr BG.Void
  -> BG.FunPtr BG.Void
  -> BG.Ptr BG.Void
  -> IO BG.CUInt

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_mime_data_cb@
hs_bindgen_736f3c3242ca79f0 ::
     BG.Ptr Curl_mimepart
  -> Curl_off_t
  -> Curl_read_callback
  -> Curl_seek_callback
  -> Curl_free_callback
  -> BG.Ptr BG.Void
  -> IO CURLcode
hs_bindgen_736f3c3242ca79f0 =
  \x0 ->
    \x1 ->
      \x2 ->
        \x3 ->
          \x4 ->
            \x5 ->
              fmap BG.fromFFIType (hs_bindgen_736f3c3242ca79f0_base (BG.toFFIType x0) (BG.toFFIType x1) (BG.toFFIType x2) (BG.toFFIType x3) (BG.toFFIType x4) (BG.toFFIType x5))

{-| __C declaration:__ @curl_mime_data_cb@

    __defined at:__ @curl\/curl.h 2527:22@

    __exported by:__ @curl\/curl.h@
-}
curl_mime_data_cb ::
     BG.Ptr Curl_mimepart
     -- ^ __C declaration:__ @part@
  -> Curl_off_t
     -- ^ __C declaration:__ @datasize@
  -> Curl_read_callback
     -- ^ __C declaration:__ @readfunc@
  -> Curl_seek_callback
     -- ^ __C declaration:__ @seekfunc@
  -> Curl_free_callback
     -- ^ __C declaration:__ @freefunc@
  -> BG.Ptr BG.Void
     -- ^ __C declaration:__ @arg@
  -> IO CURLcode
curl_mime_data_cb = hs_bindgen_736f3c3242ca79f0

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_mime_subparts@
foreign import ccall unsafe "hs_bindgen_57b29c24e3e737d0" hs_bindgen_57b29c24e3e737d0_base ::
     BG.Ptr BG.Void
  -> BG.Ptr BG.Void
  -> IO BG.CUInt

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_mime_subparts@
hs_bindgen_57b29c24e3e737d0 ::
     BG.Ptr Curl_mimepart
  -> BG.Ptr Curl_mime
  -> IO CURLcode
hs_bindgen_57b29c24e3e737d0 =
  \x0 ->
    \x1 ->
      fmap BG.fromFFIType (hs_bindgen_57b29c24e3e737d0_base (BG.toFFIType x0) (BG.toFFIType x1))

{-| __C declaration:__ @curl_mime_subparts@

    __defined at:__ @curl\/curl.h 2541:22@

    __exported by:__ @curl\/curl.h@
-}
curl_mime_subparts ::
     BG.Ptr Curl_mimepart
     -- ^ __C declaration:__ @part@
  -> BG.Ptr Curl_mime
     -- ^ __C declaration:__ @subparts@
  -> IO CURLcode
curl_mime_subparts = hs_bindgen_57b29c24e3e737d0

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_mime_headers@
foreign import ccall unsafe "hs_bindgen_84dbd5c4fd450512" hs_bindgen_84dbd5c4fd450512_base ::
     BG.Ptr BG.Void
  -> BG.Ptr BG.Void
  -> BG.CInt
  -> IO BG.CUInt

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_mime_headers@
hs_bindgen_84dbd5c4fd450512 ::
     BG.Ptr Curl_mimepart
  -> BG.Ptr Curl_slist
  -> BG.CInt
  -> IO CURLcode
hs_bindgen_84dbd5c4fd450512 =
  \x0 ->
    \x1 ->
      \x2 ->
        fmap BG.fromFFIType (hs_bindgen_84dbd5c4fd450512_base (BG.toFFIType x0) (BG.toFFIType x1) (BG.toFFIType x2))

{-| __C declaration:__ @curl_mime_headers@

    __defined at:__ @curl\/curl.h 2550:22@

    __exported by:__ @curl\/curl.h@
-}
curl_mime_headers ::
     BG.Ptr Curl_mimepart
     -- ^ __C declaration:__ @part@
  -> BG.Ptr Curl_slist
     -- ^ __C declaration:__ @headers@
  -> BG.CInt
     -- ^ __C declaration:__ @take_ownership@
  -> IO CURLcode
curl_mime_headers = hs_bindgen_84dbd5c4fd450512

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_getenv@
foreign import ccall unsafe "hs_bindgen_0ba23b832c268c14" hs_bindgen_0ba23b832c268c14_base ::
     BG.Ptr BG.Void
  -> IO (BG.Ptr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_getenv@
hs_bindgen_0ba23b832c268c14 ::
     PtrConst.PtrConst BG.CChar
  -> IO (BG.Ptr BG.CChar)
hs_bindgen_0ba23b832c268c14 =
  \x0 ->
    fmap BG.fromFFIType (hs_bindgen_0ba23b832c268c14_base (BG.toFFIType x0))

{-| __C declaration:__ @curl_getenv@

    __defined at:__ @curl\/curl.h 2678:19@

    __exported by:__ @curl\/curl.h@
-}
curl_getenv ::
     PtrConst.PtrConst BG.CChar
     -- ^ __C declaration:__ @variable@
  -> IO (BG.Ptr BG.CChar)
curl_getenv = hs_bindgen_0ba23b832c268c14

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_version@
foreign import ccall unsafe "hs_bindgen_ea5d8873b6da24f7" hs_bindgen_ea5d8873b6da24f7_base ::
     IO (BG.Ptr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_version@
hs_bindgen_ea5d8873b6da24f7 :: IO (BG.Ptr BG.CChar)
hs_bindgen_ea5d8873b6da24f7 =
  fmap BG.fromFFIType hs_bindgen_ea5d8873b6da24f7_base

{-| __C declaration:__ @curl_version@

    __defined at:__ @curl\/curl.h 2687:19@

    __exported by:__ @curl\/curl.h@
-}
curl_version :: IO (BG.Ptr BG.CChar)
curl_version = hs_bindgen_ea5d8873b6da24f7

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_easy_escape@
foreign import ccall unsafe "hs_bindgen_cecdfa23d28ebea4" hs_bindgen_cecdfa23d28ebea4_base ::
     BG.Ptr BG.Void
  -> BG.Ptr BG.Void
  -> BG.CInt
  -> IO (BG.Ptr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_easy_escape@
hs_bindgen_cecdfa23d28ebea4 ::
     BG.Ptr CURL
  -> PtrConst.PtrConst BG.CChar
  -> BG.CInt
  -> IO (BG.Ptr BG.CChar)
hs_bindgen_cecdfa23d28ebea4 =
  \x0 ->
    \x1 ->
      \x2 ->
        fmap BG.fromFFIType (hs_bindgen_cecdfa23d28ebea4_base (BG.toFFIType x0) (BG.toFFIType x1) (BG.toFFIType x2))

{-| __C declaration:__ @curl_easy_escape@

    __defined at:__ @curl\/curl.h 2698:19@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_escape ::
     BG.Ptr CURL
     -- ^ __C declaration:__ @handle@
  -> PtrConst.PtrConst BG.CChar
     -- ^ __C declaration:__ @string@
  -> BG.CInt
     -- ^ __C declaration:__ @length@
  -> IO (BG.Ptr BG.CChar)
curl_easy_escape = hs_bindgen_cecdfa23d28ebea4

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_escape@
foreign import ccall unsafe "hs_bindgen_ef689abeb83599e6" hs_bindgen_ef689abeb83599e6_base ::
     BG.Ptr BG.Void
  -> BG.CInt
  -> IO (BG.Ptr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_escape@
hs_bindgen_ef689abeb83599e6 ::
     PtrConst.PtrConst BG.CChar
  -> BG.CInt
  -> IO (BG.Ptr BG.CChar)
hs_bindgen_ef689abeb83599e6 =
  \x0 ->
    \x1 ->
      fmap BG.fromFFIType (hs_bindgen_ef689abeb83599e6_base (BG.toFFIType x0) (BG.toFFIType x1))

{-| __C declaration:__ @curl_escape@

    __defined at:__ @curl\/curl.h 2703:19@

    __exported by:__ @curl\/curl.h@
-}
curl_escape ::
     PtrConst.PtrConst BG.CChar
     -- ^ __C declaration:__ @string@
  -> BG.CInt
     -- ^ __C declaration:__ @length@
  -> IO (BG.Ptr BG.CChar)
curl_escape = hs_bindgen_ef689abeb83599e6

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_easy_unescape@
foreign import ccall unsafe "hs_bindgen_e3b3e663cd396b11" hs_bindgen_e3b3e663cd396b11_base ::
     BG.Ptr BG.Void
  -> BG.Ptr BG.Void
  -> BG.CInt
  -> BG.Ptr BG.Void
  -> IO (BG.Ptr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_easy_unescape@
hs_bindgen_e3b3e663cd396b11 ::
     BG.Ptr CURL
  -> PtrConst.PtrConst BG.CChar
  -> BG.CInt
  -> BG.Ptr BG.CInt
  -> IO (BG.Ptr BG.CChar)
hs_bindgen_e3b3e663cd396b11 =
  \x0 ->
    \x1 ->
      \x2 ->
        \x3 ->
          fmap BG.fromFFIType (hs_bindgen_e3b3e663cd396b11_base (BG.toFFIType x0) (BG.toFFIType x1) (BG.toFFIType x2) (BG.toFFIType x3))

{-| __C declaration:__ @curl_easy_unescape@

    __defined at:__ @curl\/curl.h 2717:19@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_unescape ::
     BG.Ptr CURL
     -- ^ __C declaration:__ @handle@
  -> PtrConst.PtrConst BG.CChar
     -- ^ __C declaration:__ @string@
  -> BG.CInt
     -- ^ __C declaration:__ @length@
  -> BG.Ptr BG.CInt
     -- ^ __C declaration:__ @outlength@
  -> IO (BG.Ptr BG.CChar)
curl_easy_unescape = hs_bindgen_e3b3e663cd396b11

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_unescape@
foreign import ccall unsafe "hs_bindgen_aad77c713a9b096c" hs_bindgen_aad77c713a9b096c_base ::
     BG.Ptr BG.Void
  -> BG.CInt
  -> IO (BG.Ptr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_unescape@
hs_bindgen_aad77c713a9b096c ::
     PtrConst.PtrConst BG.CChar
  -> BG.CInt
  -> IO (BG.Ptr BG.CChar)
hs_bindgen_aad77c713a9b096c =
  \x0 ->
    \x1 ->
      fmap BG.fromFFIType (hs_bindgen_aad77c713a9b096c_base (BG.toFFIType x0) (BG.toFFIType x1))

{-| __C declaration:__ @curl_unescape@

    __defined at:__ @curl\/curl.h 2723:19@

    __exported by:__ @curl\/curl.h@
-}
curl_unescape ::
     PtrConst.PtrConst BG.CChar
     -- ^ __C declaration:__ @string@
  -> BG.CInt
     -- ^ __C declaration:__ @length@
  -> IO (BG.Ptr BG.CChar)
curl_unescape = hs_bindgen_aad77c713a9b096c

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_free@
foreign import ccall unsafe "hs_bindgen_dd1f76030f86c011" hs_bindgen_dd1f76030f86c011_base ::
     BG.Ptr BG.Void
  -> IO ()

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_free@
hs_bindgen_dd1f76030f86c011 ::
     BG.Ptr BG.Void
  -> IO ()
hs_bindgen_dd1f76030f86c011 =
  \x0 ->
    hs_bindgen_dd1f76030f86c011_base (BG.toFFIType x0)

{-| __C declaration:__ @curl_free@

    __defined at:__ @curl\/curl.h 2734:18@

    __exported by:__ @curl\/curl.h@
-}
curl_free ::
     BG.Ptr BG.Void
     -- ^ __C declaration:__ @p@
  -> IO ()
curl_free = hs_bindgen_dd1f76030f86c011

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_global_init@
foreign import ccall unsafe "hs_bindgen_78e32583a8ccfabc" hs_bindgen_78e32583a8ccfabc_base ::
     BG.CLong
  -> IO BG.CUInt

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_global_init@
hs_bindgen_78e32583a8ccfabc ::
     BG.CLong
  -> IO CURLcode
hs_bindgen_78e32583a8ccfabc =
  \x0 ->
    fmap BG.fromFFIType (hs_bindgen_78e32583a8ccfabc_base (BG.toFFIType x0))

{-| __C declaration:__ @curl_global_init@

    __defined at:__ @curl\/curl.h 2747:22@

    __exported by:__ @curl\/curl.h@
-}
curl_global_init ::
     BG.CLong
     -- ^ __C declaration:__ @flags@
  -> IO CURLcode
curl_global_init = hs_bindgen_78e32583a8ccfabc

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_global_init_mem@
foreign import ccall unsafe "hs_bindgen_1a374b543c6e0e0c" hs_bindgen_1a374b543c6e0e0c_base ::
     BG.CLong
  -> BG.FunPtr BG.Void
  -> BG.FunPtr BG.Void
  -> BG.FunPtr BG.Void
  -> BG.FunPtr BG.Void
  -> BG.FunPtr BG.Void
  -> IO BG.CUInt

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_global_init_mem@
hs_bindgen_1a374b543c6e0e0c ::
     BG.CLong
  -> Curl_malloc_callback
  -> Curl_free_callback
  -> Curl_realloc_callback
  -> Curl_strdup_callback
  -> Curl_calloc_callback
  -> IO CURLcode
hs_bindgen_1a374b543c6e0e0c =
  \x0 ->
    \x1 ->
      \x2 ->
        \x3 ->
          \x4 ->
            \x5 ->
              fmap BG.fromFFIType (hs_bindgen_1a374b543c6e0e0c_base (BG.toFFIType x0) (BG.toFFIType x1) (BG.toFFIType x2) (BG.toFFIType x3) (BG.toFFIType x4) (BG.toFFIType x5))

{-| __C declaration:__ @curl_global_init_mem@

    __defined at:__ @curl\/curl.h 2762:22@

    __exported by:__ @curl\/curl.h@
-}
curl_global_init_mem ::
     BG.CLong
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
curl_global_init_mem = hs_bindgen_1a374b543c6e0e0c

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_global_cleanup@
foreign import ccall unsafe "hs_bindgen_2897adbd15ddb0e7" hs_bindgen_2897adbd15ddb0e7_base ::
     IO ()

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_global_cleanup@
hs_bindgen_2897adbd15ddb0e7 :: IO ()
hs_bindgen_2897adbd15ddb0e7 =
  hs_bindgen_2897adbd15ddb0e7_base

{-| __C declaration:__ @curl_global_cleanup@

    __defined at:__ @curl\/curl.h 2777:18@

    __exported by:__ @curl\/curl.h@
-}
curl_global_cleanup :: IO ()
curl_global_cleanup = hs_bindgen_2897adbd15ddb0e7

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_global_trace@
foreign import ccall unsafe "hs_bindgen_7ce574c6d141690c" hs_bindgen_7ce574c6d141690c_base ::
     BG.Ptr BG.Void
  -> IO BG.CUInt

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_global_trace@
hs_bindgen_7ce574c6d141690c ::
     PtrConst.PtrConst BG.CChar
  -> IO CURLcode
hs_bindgen_7ce574c6d141690c =
  \x0 ->
    fmap BG.fromFFIType (hs_bindgen_7ce574c6d141690c_base (BG.toFFIType x0))

{-| __C declaration:__ @curl_global_trace@

    __defined at:__ @curl\/curl.h 2790:22@

    __exported by:__ @curl\/curl.h@
-}
curl_global_trace ::
     PtrConst.PtrConst BG.CChar
     -- ^ __C declaration:__ @config@
  -> IO CURLcode
curl_global_trace = hs_bindgen_7ce574c6d141690c

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_global_sslset@
foreign import ccall unsafe "hs_bindgen_4a615bba92a590e8" hs_bindgen_4a615bba92a590e8_base ::
     BG.CUInt
  -> BG.Ptr BG.Void
  -> BG.Ptr BG.Void
  -> IO BG.CUInt

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_global_sslset@
hs_bindgen_4a615bba92a590e8 ::
     Curl_sslbackend
  -> PtrConst.PtrConst BG.CChar
  -> BG.Ptr (BG.Ptr (PtrConst.PtrConst Curl_ssl_backend))
  -> IO CURLsslset
hs_bindgen_4a615bba92a590e8 =
  \x0 ->
    \x1 ->
      \x2 ->
        fmap BG.fromFFIType (hs_bindgen_4a615bba92a590e8_base (BG.toFFIType x0) (BG.toFFIType x1) (BG.toFFIType x2))

{-| __C declaration:__ @curl_global_sslset@

    __defined at:__ @curl\/curl.h 2837:24@

    __exported by:__ @curl\/curl.h@
-}
curl_global_sslset ::
     Curl_sslbackend
     -- ^ __C declaration:__ @id@
  -> PtrConst.PtrConst BG.CChar
     -- ^ __C declaration:__ @name@
  -> BG.Ptr (BG.Ptr (PtrConst.PtrConst Curl_ssl_backend))
     -- ^ __C declaration:__ @avail@
  -> IO CURLsslset
curl_global_sslset = hs_bindgen_4a615bba92a590e8

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_slist_append@
foreign import ccall unsafe "hs_bindgen_555ea9c28c4f1371" hs_bindgen_555ea9c28c4f1371_base ::
     BG.Ptr BG.Void
  -> BG.Ptr BG.Void
  -> IO (BG.Ptr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_slist_append@
hs_bindgen_555ea9c28c4f1371 ::
     BG.Ptr Curl_slist
  -> PtrConst.PtrConst BG.CChar
  -> IO (BG.Ptr Curl_slist)
hs_bindgen_555ea9c28c4f1371 =
  \x0 ->
    \x1 ->
      fmap BG.fromFFIType (hs_bindgen_555ea9c28c4f1371_base (BG.toFFIType x0) (BG.toFFIType x1))

{-| __C declaration:__ @curl_slist_append@

    __defined at:__ @curl\/curl.h 2848:32@

    __exported by:__ @curl\/curl.h@
-}
curl_slist_append ::
     BG.Ptr Curl_slist
     -- ^ __C declaration:__ @list@
  -> PtrConst.PtrConst BG.CChar
     -- ^ __C declaration:__ @data@
  -> IO (BG.Ptr Curl_slist)
curl_slist_append = hs_bindgen_555ea9c28c4f1371

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_slist_free_all@
foreign import ccall unsafe "hs_bindgen_b5a1c38d963a4aed" hs_bindgen_b5a1c38d963a4aed_base ::
     BG.Ptr BG.Void
  -> IO ()

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_slist_free_all@
hs_bindgen_b5a1c38d963a4aed ::
     BG.Ptr Curl_slist
  -> IO ()
hs_bindgen_b5a1c38d963a4aed =
  \x0 ->
    hs_bindgen_b5a1c38d963a4aed_base (BG.toFFIType x0)

{-| __C declaration:__ @curl_slist_free_all@

    __defined at:__ @curl\/curl.h 2858:18@

    __exported by:__ @curl\/curl.h@
-}
curl_slist_free_all ::
     BG.Ptr Curl_slist
     -- ^ __C declaration:__ @list@
  -> IO ()
curl_slist_free_all = hs_bindgen_b5a1c38d963a4aed

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_getdate@
foreign import ccall unsafe "hs_bindgen_c8560ccf04d3a895" hs_bindgen_c8560ccf04d3a895_base ::
     BG.Ptr BG.Void
  -> BG.Ptr BG.Void
  -> IO HsBindgen.Runtime.LibC.CTime

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_getdate@
hs_bindgen_c8560ccf04d3a895 ::
     PtrConst.PtrConst BG.CChar
  -> PtrConst.PtrConst HsBindgen.Runtime.LibC.CTime
  -> IO HsBindgen.Runtime.LibC.CTime
hs_bindgen_c8560ccf04d3a895 =
  \x0 ->
    \x1 ->
      fmap BG.fromFFIType (hs_bindgen_c8560ccf04d3a895_base (BG.toFFIType x0) (BG.toFFIType x1))

{-| __C declaration:__ @curl_getdate@

    __defined at:__ @curl\/curl.h 2869:20@

    __exported by:__ @curl\/curl.h@
-}
curl_getdate ::
     PtrConst.PtrConst BG.CChar
     -- ^ __C declaration:__ @p@
  -> PtrConst.PtrConst HsBindgen.Runtime.LibC.CTime
     -- ^ __C declaration:__ @unused@
  -> IO HsBindgen.Runtime.LibC.CTime
curl_getdate = hs_bindgen_c8560ccf04d3a895

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_share_init@
foreign import ccall unsafe "hs_bindgen_74c38424f692ecab" hs_bindgen_74c38424f692ecab_base ::
     IO (BG.Ptr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_share_init@
hs_bindgen_74c38424f692ecab :: IO (BG.Ptr CURLSH)
hs_bindgen_74c38424f692ecab =
  fmap BG.fromFFIType hs_bindgen_74c38424f692ecab_base

{-| __C declaration:__ @curl_share_init@

    __defined at:__ @curl\/curl.h 3077:21@

    __exported by:__ @curl\/curl.h@
-}
curl_share_init :: IO (BG.Ptr CURLSH)
curl_share_init = hs_bindgen_74c38424f692ecab

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_share_cleanup@
foreign import ccall unsafe "hs_bindgen_237314ee80d59d94" hs_bindgen_237314ee80d59d94_base ::
     BG.Ptr BG.Void
  -> IO BG.CUInt

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_share_cleanup@
hs_bindgen_237314ee80d59d94 ::
     BG.Ptr CURLSH
  -> IO CURLSHcode
hs_bindgen_237314ee80d59d94 =
  \x0 ->
    fmap BG.fromFFIType (hs_bindgen_237314ee80d59d94_base (BG.toFFIType x0))

{-| __C declaration:__ @curl_share_cleanup@

    __defined at:__ @curl\/curl.h 3080:24@

    __exported by:__ @curl\/curl.h@
-}
curl_share_cleanup ::
     BG.Ptr CURLSH
     -- ^ __C declaration:__ @share@
  -> IO CURLSHcode
curl_share_cleanup = hs_bindgen_237314ee80d59d94

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_version_info@
foreign import ccall unsafe "hs_bindgen_ac37ccfb39e370f6" hs_bindgen_ac37ccfb39e370f6_base ::
     BG.CUInt
  -> IO (BG.Ptr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_version_info@
hs_bindgen_ac37ccfb39e370f6 ::
     CURLversion
  -> IO (BG.Ptr Curl_version_info_data)
hs_bindgen_ac37ccfb39e370f6 =
  \x0 ->
    fmap BG.fromFFIType (hs_bindgen_ac37ccfb39e370f6_base (BG.toFFIType x0))

{-| __C declaration:__ @curl_version_info@

    __defined at:__ @curl\/curl.h 3218:37@

    __exported by:__ @curl\/curl.h@
-}
curl_version_info ::
     CURLversion
     -- ^ __C declaration:__ @stamp@
  -> IO (BG.Ptr Curl_version_info_data)
curl_version_info = hs_bindgen_ac37ccfb39e370f6

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_easy_strerror@
foreign import ccall unsafe "hs_bindgen_2678dcdf79c2ba10" hs_bindgen_2678dcdf79c2ba10_base ::
     BG.CUInt
  -> IO (BG.Ptr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_easy_strerror@
hs_bindgen_2678dcdf79c2ba10 ::
     CURLcode
  -> IO (PtrConst.PtrConst BG.CChar)
hs_bindgen_2678dcdf79c2ba10 =
  \x0 ->
    fmap BG.fromFFIType (hs_bindgen_2678dcdf79c2ba10_base (BG.toFFIType x0))

{-| __C declaration:__ @curl_easy_strerror@

    __defined at:__ @curl\/curl.h 3229:25@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_strerror ::
     CURLcode
     -- ^ __C declaration:__ @error@
  -> IO (PtrConst.PtrConst BG.CChar)
curl_easy_strerror = hs_bindgen_2678dcdf79c2ba10

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_share_strerror@
foreign import ccall unsafe "hs_bindgen_d99b19e3569d21ac" hs_bindgen_d99b19e3569d21ac_base ::
     BG.CUInt
  -> IO (BG.Ptr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_share_strerror@
hs_bindgen_d99b19e3569d21ac ::
     CURLSHcode
  -> IO (PtrConst.PtrConst BG.CChar)
hs_bindgen_d99b19e3569d21ac =
  \x0 ->
    fmap BG.fromFFIType (hs_bindgen_d99b19e3569d21ac_base (BG.toFFIType x0))

{-| __C declaration:__ @curl_share_strerror@

    __defined at:__ @curl\/curl.h 3240:25@

    __exported by:__ @curl\/curl.h@
-}
curl_share_strerror ::
     CURLSHcode
     -- ^ __C declaration:__ @error@
  -> IO (PtrConst.PtrConst BG.CChar)
curl_share_strerror = hs_bindgen_d99b19e3569d21ac

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_easy_pause@
foreign import ccall unsafe "hs_bindgen_fdcb17214d3edc05" hs_bindgen_fdcb17214d3edc05_base ::
     BG.Ptr BG.Void
  -> BG.CInt
  -> IO BG.CUInt

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_easy_pause@
hs_bindgen_fdcb17214d3edc05 ::
     BG.Ptr CURL
  -> BG.CInt
  -> IO CURLcode
hs_bindgen_fdcb17214d3edc05 =
  \x0 ->
    \x1 ->
      fmap BG.fromFFIType (hs_bindgen_fdcb17214d3edc05_base (BG.toFFIType x0) (BG.toFFIType x1))

{-| __C declaration:__ @curl_easy_pause@

    __defined at:__ @curl\/curl.h 3251:22@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_pause ::
     BG.Ptr CURL
     -- ^ __C declaration:__ @handle@
  -> BG.CInt
     -- ^ __C declaration:__ @bitmask@
  -> IO CURLcode
curl_easy_pause = hs_bindgen_fdcb17214d3edc05

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_easy_ssls_import@
foreign import ccall unsafe "hs_bindgen_89b2b50de78c1c4c" hs_bindgen_89b2b50de78c1c4c_base ::
     BG.Ptr BG.Void
  -> BG.Ptr BG.Void
  -> BG.Ptr BG.Void
  -> HsBindgen.Runtime.LibC.CSize
  -> BG.Ptr BG.Void
  -> HsBindgen.Runtime.LibC.CSize
  -> IO BG.CUInt

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_easy_ssls_import@
hs_bindgen_89b2b50de78c1c4c ::
     BG.Ptr CURL
  -> PtrConst.PtrConst BG.CChar
  -> PtrConst.PtrConst BG.CUChar
  -> HsBindgen.Runtime.LibC.CSize
  -> PtrConst.PtrConst BG.CUChar
  -> HsBindgen.Runtime.LibC.CSize
  -> IO CURLcode
hs_bindgen_89b2b50de78c1c4c =
  \x0 ->
    \x1 ->
      \x2 ->
        \x3 ->
          \x4 ->
            \x5 ->
              fmap BG.fromFFIType (hs_bindgen_89b2b50de78c1c4c_base (BG.toFFIType x0) (BG.toFFIType x1) (BG.toFFIType x2) (BG.toFFIType x3) (BG.toFFIType x4) (BG.toFFIType x5))

{-| __C declaration:__ @curl_easy_ssls_import@

    __defined at:__ @curl\/curl.h 3270:22@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_ssls_import ::
     BG.Ptr CURL
     -- ^ __C declaration:__ @handle@
  -> PtrConst.PtrConst BG.CChar
     -- ^ __C declaration:__ @session_key@
  -> PtrConst.PtrConst BG.CUChar
     -- ^ __C declaration:__ @shmac@
  -> HsBindgen.Runtime.LibC.CSize
     -- ^ __C declaration:__ @shmac_len@
  -> PtrConst.PtrConst BG.CUChar
     -- ^ __C declaration:__ @sdata@
  -> HsBindgen.Runtime.LibC.CSize
     -- ^ __C declaration:__ @sdata_len@
  -> IO CURLcode
curl_easy_ssls_import = hs_bindgen_89b2b50de78c1c4c

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_easy_ssls_export@
foreign import ccall unsafe "hs_bindgen_60288fde4604bdd6" hs_bindgen_60288fde4604bdd6_base ::
     BG.Ptr BG.Void
  -> BG.FunPtr BG.Void
  -> BG.Ptr BG.Void
  -> IO BG.CUInt

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Curl_Unsafe_curl_easy_ssls_export@
hs_bindgen_60288fde4604bdd6 ::
     BG.Ptr CURL
  -> BG.FunPtr Curl_ssls_export_cb
  -> BG.Ptr BG.Void
  -> IO CURLcode
hs_bindgen_60288fde4604bdd6 =
  \x0 ->
    \x1 ->
      \x2 ->
        fmap BG.fromFFIType (hs_bindgen_60288fde4604bdd6_base (BG.toFFIType x0) (BG.toFFIType x1) (BG.toFFIType x2))

{-| __C declaration:__ @curl_easy_ssls_export@

    __defined at:__ @curl\/curl.h 3301:22@

    __exported by:__ @curl\/curl.h@
-}
curl_easy_ssls_export ::
     BG.Ptr CURL
     -- ^ __C declaration:__ @handle@
  -> BG.FunPtr Curl_ssls_export_cb
     -- ^ __C declaration:__ @export_fn@
  -> BG.Ptr BG.Void
     -- ^ __C declaration:__ @userptr@
  -> IO CURLcode
curl_easy_ssls_export = hs_bindgen_60288fde4604bdd6
