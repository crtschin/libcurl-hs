{-# LANGUAGE CApiFFI #-}
{-# LANGUAGE TemplateHaskell #-}
{-# OPTIONS_HADDOCK prune #-}

module Generated.Curl.Multi.Unsafe
    ( Generated.Curl.Multi.Unsafe.curl_multi_init
    , Generated.Curl.Multi.Unsafe.curl_multi_add_handle
    , Generated.Curl.Multi.Unsafe.curl_multi_remove_handle
    , Generated.Curl.Multi.Unsafe.curl_multi_fdset
    , Generated.Curl.Multi.Unsafe.curl_multi_wait
    , Generated.Curl.Multi.Unsafe.curl_multi_poll
    , Generated.Curl.Multi.Unsafe.curl_multi_wakeup
    , Generated.Curl.Multi.Unsafe.curl_multi_perform
    , Generated.Curl.Multi.Unsafe.curl_multi_cleanup
    , Generated.Curl.Multi.Unsafe.curl_multi_info_read
    , Generated.Curl.Multi.Unsafe.curl_multi_strerror
    , Generated.Curl.Multi.Unsafe.curl_multi_socket_action
    , Generated.Curl.Multi.Unsafe.curl_multi_timeout
    , Generated.Curl.Multi.Unsafe.curl_multi_assign
    , Generated.Curl.Multi.Unsafe.curl_multi_get_handles
    , Generated.Curl.Multi.Unsafe.curl_multi_get_offt
    , Generated.Curl.Multi.Unsafe.curl_pushheader_bynum
    , Generated.Curl.Multi.Unsafe.curl_pushheader_byname
    , Generated.Curl.Multi.Unsafe.curl_multi_waitfds
    , Generated.Curl.Multi.Unsafe.curl_multi_notify_disable
    , Generated.Curl.Multi.Unsafe.curl_multi_notify_enable
    )
  where

import qualified Generated.Curl.Curl
import qualified HsBindgen.Runtime.IncompleteArray as IA
import qualified HsBindgen.Runtime.Internal.CAPI
import qualified HsBindgen.Runtime.Internal.Prelude as RIP
import qualified HsBindgen.Runtime.IsArray as IsA
import qualified HsBindgen.Runtime.LibC
import qualified HsBindgen.Runtime.PtrConst as PtrConst
import Generated.Curl.Multi

$(HsBindgen.Runtime.Internal.CAPI.addCSource (HsBindgen.Runtime.Internal.CAPI.unlines
  [ "#include <curl/curl.h>"
  , "CURLM *hs_bindgen_5210dec81be6d9a1 (void)"
  , "{"
  , "  return (curl_multi_init)();"
  , "}"
  , "CURLMcode hs_bindgen_149e44641ed2cace ("
  , "  CURLM *arg1,"
  , "  CURL *arg2"
  , ")"
  , "{"
  , "  return (curl_multi_add_handle)(arg1, arg2);"
  , "}"
  , "CURLMcode hs_bindgen_4838146363a63a09 ("
  , "  CURLM *arg1,"
  , "  CURL *arg2"
  , ")"
  , "{"
  , "  return (curl_multi_remove_handle)(arg1, arg2);"
  , "}"
  , "CURLMcode hs_bindgen_62d32c40b58de7f4 ("
  , "  CURLM *arg1,"
  , "  fd_set *arg2,"
  , "  fd_set *arg3,"
  , "  fd_set *arg4,"
  , "  signed int *arg5"
  , ")"
  , "{"
  , "  return (curl_multi_fdset)(arg1, arg2, arg3, arg4, arg5);"
  , "}"
  , "CURLMcode hs_bindgen_c31556a5b58e7bfa ("
  , "  CURLM *arg1,"
  , "  struct curl_waitfd *arg2,"
  , "  unsigned int arg3,"
  , "  signed int arg4,"
  , "  signed int *arg5"
  , ")"
  , "{"
  , "  return (curl_multi_wait)(arg1, arg2, arg3, arg4, arg5);"
  , "}"
  , "CURLMcode hs_bindgen_8377090fc27f1287 ("
  , "  CURLM *arg1,"
  , "  struct curl_waitfd *arg2,"
  , "  unsigned int arg3,"
  , "  signed int arg4,"
  , "  signed int *arg5"
  , ")"
  , "{"
  , "  return (curl_multi_poll)(arg1, arg2, arg3, arg4, arg5);"
  , "}"
  , "CURLMcode hs_bindgen_a834d0eb4209e3eb ("
  , "  CURLM *arg1"
  , ")"
  , "{"
  , "  return (curl_multi_wakeup)(arg1);"
  , "}"
  , "CURLMcode hs_bindgen_9526d1734b175803 ("
  , "  CURLM *arg1,"
  , "  signed int *arg2"
  , ")"
  , "{"
  , "  return (curl_multi_perform)(arg1, arg2);"
  , "}"
  , "CURLMcode hs_bindgen_9d431a9e505fe6b2 ("
  , "  CURLM *arg1"
  , ")"
  , "{"
  , "  return (curl_multi_cleanup)(arg1);"
  , "}"
  , "CURLMsg *hs_bindgen_c1b821ff46a0d432 ("
  , "  CURLM *arg1,"
  , "  signed int *arg2"
  , ")"
  , "{"
  , "  return (curl_multi_info_read)(arg1, arg2);"
  , "}"
  , "char const *hs_bindgen_dd78b544d9e86c30 ("
  , "  CURLMcode arg1"
  , ")"
  , "{"
  , "  return (curl_multi_strerror)(arg1);"
  , "}"
  , "CURLMcode hs_bindgen_975ee8d3f3d351c4 ("
  , "  CURLM *arg1,"
  , "  curl_socket_t arg2,"
  , "  signed int arg3,"
  , "  signed int *arg4"
  , ")"
  , "{"
  , "  return (curl_multi_socket_action)(arg1, arg2, arg3, arg4);"
  , "}"
  , "CURLMcode hs_bindgen_a76c5716c816626d ("
  , "  CURLM *arg1,"
  , "  signed long *arg2"
  , ")"
  , "{"
  , "  return (curl_multi_timeout)(arg1, arg2);"
  , "}"
  , "CURLMcode hs_bindgen_5b8298ba25ec5b8c ("
  , "  CURLM *arg1,"
  , "  curl_socket_t arg2,"
  , "  void *arg3"
  , ")"
  , "{"
  , "  return (curl_multi_assign)(arg1, arg2, arg3);"
  , "}"
  , "CURL **hs_bindgen_e1886d9409e31fa4 ("
  , "  CURLM *arg1"
  , ")"
  , "{"
  , "  return (curl_multi_get_handles)(arg1);"
  , "}"
  , "CURLMcode hs_bindgen_07d8ed366707171f ("
  , "  CURLM *arg1,"
  , "  CURLMinfo_offt arg2,"
  , "  curl_off_t *arg3"
  , ")"
  , "{"
  , "  return (curl_multi_get_offt)(arg1, arg2, arg3);"
  , "}"
  , "char *hs_bindgen_b892dc9afa0c386c ("
  , "  struct curl_pushheaders *arg1,"
  , "  size_t arg2"
  , ")"
  , "{"
  , "  return (curl_pushheader_bynum)(arg1, arg2);"
  , "}"
  , "char *hs_bindgen_e8233069b0aaffd6 ("
  , "  struct curl_pushheaders *arg1,"
  , "  char const *arg2"
  , ")"
  , "{"
  , "  return (curl_pushheader_byname)(arg1, arg2);"
  , "}"
  , "CURLMcode hs_bindgen_6c2631cb96323bff ("
  , "  CURLM *arg1,"
  , "  struct curl_waitfd *arg2,"
  , "  unsigned int arg3,"
  , "  unsigned int *arg4"
  , ")"
  , "{"
  , "  return (curl_multi_waitfds)(arg1, arg2, arg3, arg4);"
  , "}"
  , "CURLMcode hs_bindgen_00a2aacfbe929422 ("
  , "  CURLM *arg1,"
  , "  unsigned int arg2"
  , ")"
  , "{"
  , "  return (curl_multi_notify_disable)(arg1, arg2);"
  , "}"
  , "CURLMcode hs_bindgen_2bc85ea870c79691 ("
  , "  CURLM *arg1,"
  , "  unsigned int arg2"
  , ")"
  , "{"
  , "  return (curl_multi_notify_enable)(arg1, arg2);"
  , "}"
  ]))

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_multi_init@
foreign import ccall unsafe "hs_bindgen_5210dec81be6d9a1" hs_bindgen_5210dec81be6d9a1_base ::
     IO (RIP.Ptr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_multi_init@
hs_bindgen_5210dec81be6d9a1 :: IO (RIP.Ptr CURLM)
hs_bindgen_5210dec81be6d9a1 =
  RIP.fromFFIType hs_bindgen_5210dec81be6d9a1_base

{-| __C declaration:__ @curl_multi_init@

    __defined at:__ @multi.h 126:20@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_init :: IO (RIP.Ptr CURLM)
curl_multi_init = hs_bindgen_5210dec81be6d9a1

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_multi_add_handle@
foreign import ccall unsafe "hs_bindgen_149e44641ed2cace" hs_bindgen_149e44641ed2cace_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> IO RIP.Int32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_multi_add_handle@
hs_bindgen_149e44641ed2cace ::
     RIP.Ptr CURLM
  -> RIP.Ptr Generated.Curl.Curl.CURL
  -> IO CURLMcode
hs_bindgen_149e44641ed2cace =
  RIP.fromFFIType hs_bindgen_149e44641ed2cace_base

{-| __C declaration:__ @curl_multi_add_handle@

    __defined at:__ @multi.h 135:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_add_handle ::
     RIP.Ptr CURLM
     -- ^ __C declaration:__ @multi_handle@
  -> RIP.Ptr Generated.Curl.Curl.CURL
     -- ^ __C declaration:__ @curl_handle@
  -> IO CURLMcode
curl_multi_add_handle = hs_bindgen_149e44641ed2cace

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_multi_remove_handle@
foreign import ccall unsafe "hs_bindgen_4838146363a63a09" hs_bindgen_4838146363a63a09_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> IO RIP.Int32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_multi_remove_handle@
hs_bindgen_4838146363a63a09 ::
     RIP.Ptr CURLM
  -> RIP.Ptr Generated.Curl.Curl.CURL
  -> IO CURLMcode
hs_bindgen_4838146363a63a09 =
  RIP.fromFFIType hs_bindgen_4838146363a63a09_base

{-| __C declaration:__ @curl_multi_remove_handle@

    __defined at:__ @multi.h 145:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_remove_handle ::
     RIP.Ptr CURLM
     -- ^ __C declaration:__ @multi_handle@
  -> RIP.Ptr Generated.Curl.Curl.CURL
     -- ^ __C declaration:__ @curl_handle@
  -> IO CURLMcode
curl_multi_remove_handle =
  hs_bindgen_4838146363a63a09

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_multi_fdset@
foreign import ccall unsafe "hs_bindgen_62d32c40b58de7f4" hs_bindgen_62d32c40b58de7f4_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> IO RIP.Int32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_multi_fdset@
hs_bindgen_62d32c40b58de7f4 ::
     RIP.Ptr CURLM
  -> RIP.Ptr Fd_set
  -> RIP.Ptr Fd_set
  -> RIP.Ptr Fd_set
  -> RIP.Ptr RIP.CInt
  -> IO CURLMcode
hs_bindgen_62d32c40b58de7f4 =
  RIP.fromFFIType hs_bindgen_62d32c40b58de7f4_base

{-| __C declaration:__ @curl_multi_fdset@

    __defined at:__ @multi.h 157:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_fdset ::
     RIP.Ptr CURLM
     -- ^ __C declaration:__ @multi_handle@
  -> RIP.Ptr Fd_set
     -- ^ __C declaration:__ @read_fd_set@
  -> RIP.Ptr Fd_set
     -- ^ __C declaration:__ @write_fd_set@
  -> RIP.Ptr Fd_set
     -- ^ __C declaration:__ @exc_fd_set@
  -> RIP.Ptr RIP.CInt
     -- ^ __C declaration:__ @max_fd@
  -> IO CURLMcode
curl_multi_fdset = hs_bindgen_62d32c40b58de7f4

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_multi_wait@
foreign import ccall unsafe "hs_bindgen_c31556a5b58e7bfa" hs_bindgen_c31556a5b58e7bfa_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> RIP.Word32
  -> RIP.Int32
  -> RIP.Ptr RIP.Void
  -> IO RIP.Int32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_multi_wait@
hs_bindgen_c31556a5b58e7bfa ::
     RIP.Ptr CURLM
  -> RIP.Ptr (IsA.Elem (IA.IncompleteArray Curl_waitfd))
  -> RIP.CUInt
  -> RIP.CInt
  -> RIP.Ptr RIP.CInt
  -> IO CURLMcode
hs_bindgen_c31556a5b58e7bfa =
  RIP.fromFFIType hs_bindgen_c31556a5b58e7bfa_base

{-| __C declaration:__ @curl_multi_wait@

    __defined at:__ @multi.h 171:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_wait ::
     RIP.Ptr CURLM
     -- ^ __C declaration:__ @multi_handle@
  -> RIP.Ptr (IsA.Elem (IA.IncompleteArray Curl_waitfd))
     -- ^ __C declaration:__ @extra_fds@
  -> RIP.CUInt
     -- ^ __C declaration:__ @extra_nfds@
  -> RIP.CInt
     -- ^ __C declaration:__ @timeout_ms@
  -> RIP.Ptr RIP.CInt
     -- ^ __C declaration:__ @ret@
  -> IO CURLMcode
curl_multi_wait = hs_bindgen_c31556a5b58e7bfa

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_multi_poll@
foreign import ccall unsafe "hs_bindgen_8377090fc27f1287" hs_bindgen_8377090fc27f1287_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> RIP.Word32
  -> RIP.Int32
  -> RIP.Ptr RIP.Void
  -> IO RIP.Int32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_multi_poll@
hs_bindgen_8377090fc27f1287 ::
     RIP.Ptr CURLM
  -> RIP.Ptr (IsA.Elem (IA.IncompleteArray Curl_waitfd))
  -> RIP.CUInt
  -> RIP.CInt
  -> RIP.Ptr RIP.CInt
  -> IO CURLMcode
hs_bindgen_8377090fc27f1287 =
  RIP.fromFFIType hs_bindgen_8377090fc27f1287_base

{-| __C declaration:__ @curl_multi_poll@

    __defined at:__ @multi.h 185:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_poll ::
     RIP.Ptr CURLM
     -- ^ __C declaration:__ @multi_handle@
  -> RIP.Ptr (IsA.Elem (IA.IncompleteArray Curl_waitfd))
     -- ^ __C declaration:__ @extra_fds@
  -> RIP.CUInt
     -- ^ __C declaration:__ @extra_nfds@
  -> RIP.CInt
     -- ^ __C declaration:__ @timeout_ms@
  -> RIP.Ptr RIP.CInt
     -- ^ __C declaration:__ @ret@
  -> IO CURLMcode
curl_multi_poll = hs_bindgen_8377090fc27f1287

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_multi_wakeup@
foreign import ccall unsafe "hs_bindgen_a834d0eb4209e3eb" hs_bindgen_a834d0eb4209e3eb_base ::
     RIP.Ptr RIP.Void
  -> IO RIP.Int32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_multi_wakeup@
hs_bindgen_a834d0eb4209e3eb ::
     RIP.Ptr CURLM
  -> IO CURLMcode
hs_bindgen_a834d0eb4209e3eb =
  RIP.fromFFIType hs_bindgen_a834d0eb4209e3eb_base

{-| __C declaration:__ @curl_multi_wakeup@

    __defined at:__ @multi.h 198:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_wakeup ::
     RIP.Ptr CURLM
     -- ^ __C declaration:__ @multi_handle@
  -> IO CURLMcode
curl_multi_wakeup = hs_bindgen_a834d0eb4209e3eb

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_multi_perform@
foreign import ccall unsafe "hs_bindgen_9526d1734b175803" hs_bindgen_9526d1734b175803_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> IO RIP.Int32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_multi_perform@
hs_bindgen_9526d1734b175803 ::
     RIP.Ptr CURLM
  -> RIP.Ptr RIP.CInt
  -> IO CURLMcode
hs_bindgen_9526d1734b175803 =
  RIP.fromFFIType hs_bindgen_9526d1734b175803_base

{-| __C declaration:__ @curl_multi_perform@

    __defined at:__ @multi.h 216:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_perform ::
     RIP.Ptr CURLM
     -- ^ __C declaration:__ @multi_handle@
  -> RIP.Ptr RIP.CInt
     -- ^ __C declaration:__ @running_handles@
  -> IO CURLMcode
curl_multi_perform = hs_bindgen_9526d1734b175803

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_multi_cleanup@
foreign import ccall unsafe "hs_bindgen_9d431a9e505fe6b2" hs_bindgen_9d431a9e505fe6b2_base ::
     RIP.Ptr RIP.Void
  -> IO RIP.Int32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_multi_cleanup@
hs_bindgen_9d431a9e505fe6b2 ::
     RIP.Ptr CURLM
  -> IO CURLMcode
hs_bindgen_9d431a9e505fe6b2 =
  RIP.fromFFIType hs_bindgen_9d431a9e505fe6b2_base

{-| __C declaration:__ @curl_multi_cleanup@

    __defined at:__ @multi.h 229:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_cleanup ::
     RIP.Ptr CURLM
     -- ^ __C declaration:__ @multi_handle@
  -> IO CURLMcode
curl_multi_cleanup = hs_bindgen_9d431a9e505fe6b2

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_multi_info_read@
foreign import ccall unsafe "hs_bindgen_c1b821ff46a0d432" hs_bindgen_c1b821ff46a0d432_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> IO (RIP.Ptr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_multi_info_read@
hs_bindgen_c1b821ff46a0d432 ::
     RIP.Ptr CURLM
  -> RIP.Ptr RIP.CInt
  -> IO (RIP.Ptr CURLMsg)
hs_bindgen_c1b821ff46a0d432 =
  RIP.fromFFIType hs_bindgen_c1b821ff46a0d432_base

{-| __C declaration:__ @curl_multi_info_read@

    __defined at:__ @multi.h 259:22@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_info_read ::
     RIP.Ptr CURLM
     -- ^ __C declaration:__ @multi_handle@
  -> RIP.Ptr RIP.CInt
     -- ^ __C declaration:__ @msgs_in_queue@
  -> IO (RIP.Ptr CURLMsg)
curl_multi_info_read = hs_bindgen_c1b821ff46a0d432

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_multi_strerror@
foreign import ccall unsafe "hs_bindgen_dd78b544d9e86c30" hs_bindgen_dd78b544d9e86c30_base ::
     RIP.Int32
  -> IO (RIP.Ptr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_multi_strerror@
hs_bindgen_dd78b544d9e86c30 ::
     CURLMcode
  -> IO (PtrConst.PtrConst RIP.CChar)
hs_bindgen_dd78b544d9e86c30 =
  RIP.fromFFIType hs_bindgen_dd78b544d9e86c30_base

{-| __C declaration:__ @curl_multi_strerror@

    __defined at:__ @multi.h 271:25@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_strerror ::
     CURLMcode
     -- ^ __C declaration:__ @error@
  -> IO (PtrConst.PtrConst RIP.CChar)
curl_multi_strerror = hs_bindgen_dd78b544d9e86c30

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_multi_socket_action@
foreign import ccall unsafe "hs_bindgen_975ee8d3f3d351c4" hs_bindgen_975ee8d3f3d351c4_base ::
     RIP.Ptr RIP.Void
  -> RIP.Int32
  -> RIP.Int32
  -> RIP.Ptr RIP.Void
  -> IO RIP.Int32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_multi_socket_action@
hs_bindgen_975ee8d3f3d351c4 ::
     RIP.Ptr CURLM
  -> Generated.Curl.Curl.Curl_socket_t
  -> RIP.CInt
  -> RIP.Ptr RIP.CInt
  -> IO CURLMcode
hs_bindgen_975ee8d3f3d351c4 =
  RIP.fromFFIType hs_bindgen_975ee8d3f3d351c4_base

{-| __C declaration:__ @curl_multi_socket_action@

    __defined at:__ @multi.h 319:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_socket_action ::
     RIP.Ptr CURLM
     -- ^ __C declaration:__ @multi_handle@
  -> Generated.Curl.Curl.Curl_socket_t
     -- ^ __C declaration:__ @s@
  -> RIP.CInt
     -- ^ __C declaration:__ @ev_bitmask@
  -> RIP.Ptr RIP.CInt
     -- ^ __C declaration:__ @running_handles@
  -> IO CURLMcode
curl_multi_socket_action =
  hs_bindgen_975ee8d3f3d351c4

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_multi_timeout@
foreign import ccall unsafe "hs_bindgen_a76c5716c816626d" hs_bindgen_a76c5716c816626d_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> IO RIP.Int32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_multi_timeout@
hs_bindgen_a76c5716c816626d ::
     RIP.Ptr CURLM
  -> RIP.Ptr RIP.CLong
  -> IO CURLMcode
hs_bindgen_a76c5716c816626d =
  RIP.fromFFIType hs_bindgen_a76c5716c816626d_base

{-| __C declaration:__ @curl_multi_timeout@

    __defined at:__ @multi.h 343:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_timeout ::
     RIP.Ptr CURLM
     -- ^ __C declaration:__ @multi_handle@
  -> RIP.Ptr RIP.CLong
     -- ^ __C declaration:__ @milliseconds@
  -> IO CURLMcode
curl_multi_timeout = hs_bindgen_a76c5716c816626d

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_multi_assign@
foreign import ccall unsafe "hs_bindgen_5b8298ba25ec5b8c" hs_bindgen_5b8298ba25ec5b8c_base ::
     RIP.Ptr RIP.Void
  -> RIP.Int32
  -> RIP.Ptr RIP.Void
  -> IO RIP.Int32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_multi_assign@
hs_bindgen_5b8298ba25ec5b8c ::
     RIP.Ptr CURLM
  -> Generated.Curl.Curl.Curl_socket_t
  -> RIP.Ptr RIP.Void
  -> IO CURLMcode
hs_bindgen_5b8298ba25ec5b8c =
  RIP.fromFFIType hs_bindgen_5b8298ba25ec5b8c_base

{-| __C declaration:__ @curl_multi_assign@

    __defined at:__ @multi.h 440:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_assign ::
     RIP.Ptr CURLM
     -- ^ __C declaration:__ @multi_handle@
  -> Generated.Curl.Curl.Curl_socket_t
     -- ^ __C declaration:__ @sockfd@
  -> RIP.Ptr RIP.Void
     -- ^ __C declaration:__ @sockp@
  -> IO CURLMcode
curl_multi_assign = hs_bindgen_5b8298ba25ec5b8c

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_multi_get_handles@
foreign import ccall unsafe "hs_bindgen_e1886d9409e31fa4" hs_bindgen_e1886d9409e31fa4_base ::
     RIP.Ptr RIP.Void
  -> IO (RIP.Ptr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_multi_get_handles@
hs_bindgen_e1886d9409e31fa4 ::
     RIP.Ptr CURLM
  -> IO (RIP.Ptr (RIP.Ptr Generated.Curl.Curl.CURL))
hs_bindgen_e1886d9409e31fa4 =
  RIP.fromFFIType hs_bindgen_e1886d9409e31fa4_base

{-| __C declaration:__ @curl_multi_get_handles@

    __defined at:__ @multi.h 453:20@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_get_handles ::
     RIP.Ptr CURLM
     -- ^ __C declaration:__ @multi_handle@
  -> IO (RIP.Ptr (RIP.Ptr Generated.Curl.Curl.CURL))
curl_multi_get_handles = hs_bindgen_e1886d9409e31fa4

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_multi_get_offt@
foreign import ccall unsafe "hs_bindgen_07d8ed366707171f" hs_bindgen_07d8ed366707171f_base ::
     RIP.Ptr RIP.Void
  -> RIP.Word32
  -> RIP.Ptr RIP.Void
  -> IO RIP.Int32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_multi_get_offt@
hs_bindgen_07d8ed366707171f ::
     RIP.Ptr CURLM
  -> CURLMinfo_offt
  -> RIP.Ptr Generated.Curl.Curl.Curl_off_t
  -> IO CURLMcode
hs_bindgen_07d8ed366707171f =
  RIP.fromFFIType hs_bindgen_07d8ed366707171f_base

{-| __C declaration:__ @curl_multi_get_offt@

    __defined at:__ @multi.h 482:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_get_offt ::
     RIP.Ptr CURLM
     -- ^ __C declaration:__ @multi_handle@
  -> CURLMinfo_offt
     -- ^ __C declaration:__ @info@
  -> RIP.Ptr Generated.Curl.Curl.Curl_off_t
     -- ^ __C declaration:__ @pvalue@
  -> IO CURLMcode
curl_multi_get_offt = hs_bindgen_07d8ed366707171f

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_pushheader_bynum@
foreign import ccall unsafe "hs_bindgen_b892dc9afa0c386c" hs_bindgen_b892dc9afa0c386c_base ::
     RIP.Ptr RIP.Void
  -> RIP.Word64
  -> IO (RIP.Ptr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_pushheader_bynum@
hs_bindgen_b892dc9afa0c386c ::
     RIP.Ptr Curl_pushheaders
  -> HsBindgen.Runtime.LibC.CSize
  -> IO (RIP.Ptr RIP.CChar)
hs_bindgen_b892dc9afa0c386c =
  RIP.fromFFIType hs_bindgen_b892dc9afa0c386c_base

{-| __C declaration:__ @curl_pushheader_bynum@

    __defined at:__ @multi.h 501:19@

    __exported by:__ @curl\/curl.h@
-}
curl_pushheader_bynum ::
     RIP.Ptr Curl_pushheaders
     -- ^ __C declaration:__ @h@
  -> HsBindgen.Runtime.LibC.CSize
     -- ^ __C declaration:__ @num@
  -> IO (RIP.Ptr RIP.CChar)
curl_pushheader_bynum = hs_bindgen_b892dc9afa0c386c

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_pushheader_byname@
foreign import ccall unsafe "hs_bindgen_e8233069b0aaffd6" hs_bindgen_e8233069b0aaffd6_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> IO (RIP.Ptr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_pushheader_byname@
hs_bindgen_e8233069b0aaffd6 ::
     RIP.Ptr Curl_pushheaders
  -> PtrConst.PtrConst RIP.CChar
  -> IO (RIP.Ptr RIP.CChar)
hs_bindgen_e8233069b0aaffd6 =
  RIP.fromFFIType hs_bindgen_e8233069b0aaffd6_base

{-| __C declaration:__ @curl_pushheader_byname@

    __defined at:__ @multi.h 503:19@

    __exported by:__ @curl\/curl.h@
-}
curl_pushheader_byname ::
     RIP.Ptr Curl_pushheaders
     -- ^ __C declaration:__ @h@
  -> PtrConst.PtrConst RIP.CChar
     -- ^ __C declaration:__ @name@
  -> IO (RIP.Ptr RIP.CChar)
curl_pushheader_byname = hs_bindgen_e8233069b0aaffd6

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_multi_waitfds@
foreign import ccall unsafe "hs_bindgen_6c2631cb96323bff" hs_bindgen_6c2631cb96323bff_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> RIP.Word32
  -> RIP.Ptr RIP.Void
  -> IO RIP.Int32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_multi_waitfds@
hs_bindgen_6c2631cb96323bff ::
     RIP.Ptr CURLM
  -> RIP.Ptr Curl_waitfd
  -> RIP.CUInt
  -> RIP.Ptr RIP.CUInt
  -> IO CURLMcode
hs_bindgen_6c2631cb96323bff =
  RIP.fromFFIType hs_bindgen_6c2631cb96323bff_base

{-| __C declaration:__ @curl_multi_waitfds@

    __defined at:__ @multi.h 521:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_waitfds ::
     RIP.Ptr CURLM
     -- ^ __C declaration:__ @multi@
  -> RIP.Ptr Curl_waitfd
     -- ^ __C declaration:__ @ufds@
  -> RIP.CUInt
     -- ^ __C declaration:__ @size@
  -> RIP.Ptr RIP.CUInt
     -- ^ __C declaration:__ @fd_count@
  -> IO CURLMcode
curl_multi_waitfds = hs_bindgen_6c2631cb96323bff

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_multi_notify_disable@
foreign import ccall unsafe "hs_bindgen_00a2aacfbe929422" hs_bindgen_00a2aacfbe929422_base ::
     RIP.Ptr RIP.Void
  -> RIP.Word32
  -> IO RIP.Int32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_multi_notify_disable@
hs_bindgen_00a2aacfbe929422 ::
     RIP.Ptr CURLM
  -> RIP.CUInt
  -> IO CURLMcode
hs_bindgen_00a2aacfbe929422 =
  RIP.fromFFIType hs_bindgen_00a2aacfbe929422_base

{-| __C declaration:__ @curl_multi_notify_disable@

    __defined at:__ @multi.h 540:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_notify_disable ::
     RIP.Ptr CURLM
     -- ^ __C declaration:__ @multi@
  -> RIP.CUInt
     -- ^ __C declaration:__ @notification@
  -> IO CURLMcode
curl_multi_notify_disable =
  hs_bindgen_00a2aacfbe929422

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_multi_notify_enable@
foreign import ccall unsafe "hs_bindgen_2bc85ea870c79691" hs_bindgen_2bc85ea870c79691_base ::
     RIP.Ptr RIP.Void
  -> RIP.Word32
  -> IO RIP.Int32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Unsafe_curl_multi_notify_enable@
hs_bindgen_2bc85ea870c79691 ::
     RIP.Ptr CURLM
  -> RIP.CUInt
  -> IO CURLMcode
hs_bindgen_2bc85ea870c79691 =
  RIP.fromFFIType hs_bindgen_2bc85ea870c79691_base

{-| __C declaration:__ @curl_multi_notify_enable@

    __defined at:__ @multi.h 543:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_notify_enable ::
     RIP.Ptr CURLM
     -- ^ __C declaration:__ @multi@
  -> RIP.CUInt
     -- ^ __C declaration:__ @notification@
  -> IO CURLMcode
curl_multi_notify_enable =
  hs_bindgen_2bc85ea870c79691
