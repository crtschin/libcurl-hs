{-# LANGUAGE CApiFFI #-}
{-# LANGUAGE TemplateHaskell #-}
{-# OPTIONS_HADDOCK prune #-}

module Generated.Curl.Multi.Safe
    ( Generated.Curl.Multi.Safe.curl_multi_init
    , Generated.Curl.Multi.Safe.curl_multi_add_handle
    , Generated.Curl.Multi.Safe.curl_multi_remove_handle
    , Generated.Curl.Multi.Safe.curl_multi_fdset
    , Generated.Curl.Multi.Safe.curl_multi_wait
    , Generated.Curl.Multi.Safe.curl_multi_poll
    , Generated.Curl.Multi.Safe.curl_multi_wakeup
    , Generated.Curl.Multi.Safe.curl_multi_perform
    , Generated.Curl.Multi.Safe.curl_multi_cleanup
    , Generated.Curl.Multi.Safe.curl_multi_info_read
    , Generated.Curl.Multi.Safe.curl_multi_strerror
    , Generated.Curl.Multi.Safe.curl_multi_socket_action
    , Generated.Curl.Multi.Safe.curl_multi_timeout
    , Generated.Curl.Multi.Safe.curl_multi_assign
    , Generated.Curl.Multi.Safe.curl_multi_get_handles
    , Generated.Curl.Multi.Safe.curl_multi_get_offt
    , Generated.Curl.Multi.Safe.curl_pushheader_bynum
    , Generated.Curl.Multi.Safe.curl_pushheader_byname
    , Generated.Curl.Multi.Safe.curl_multi_waitfds
    , Generated.Curl.Multi.Safe.curl_multi_notify_disable
    , Generated.Curl.Multi.Safe.curl_multi_notify_enable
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
  , "CURLM *hs_bindgen_7329291435952d70 (void)"
  , "{"
  , "  return (curl_multi_init)();"
  , "}"
  , "CURLMcode hs_bindgen_47a6c022aa083c39 ("
  , "  CURLM *arg1,"
  , "  CURL *arg2"
  , ")"
  , "{"
  , "  return (curl_multi_add_handle)(arg1, arg2);"
  , "}"
  , "CURLMcode hs_bindgen_59bba00fa84bfa5b ("
  , "  CURLM *arg1,"
  , "  CURL *arg2"
  , ")"
  , "{"
  , "  return (curl_multi_remove_handle)(arg1, arg2);"
  , "}"
  , "CURLMcode hs_bindgen_98ffdf2c89a81228 ("
  , "  CURLM *arg1,"
  , "  fd_set *arg2,"
  , "  fd_set *arg3,"
  , "  fd_set *arg4,"
  , "  signed int *arg5"
  , ")"
  , "{"
  , "  return (curl_multi_fdset)(arg1, arg2, arg3, arg4, arg5);"
  , "}"
  , "CURLMcode hs_bindgen_683480cdf314dc5b ("
  , "  CURLM *arg1,"
  , "  struct curl_waitfd *arg2,"
  , "  unsigned int arg3,"
  , "  signed int arg4,"
  , "  signed int *arg5"
  , ")"
  , "{"
  , "  return (curl_multi_wait)(arg1, arg2, arg3, arg4, arg5);"
  , "}"
  , "CURLMcode hs_bindgen_eb934a59cb92494d ("
  , "  CURLM *arg1,"
  , "  struct curl_waitfd *arg2,"
  , "  unsigned int arg3,"
  , "  signed int arg4,"
  , "  signed int *arg5"
  , ")"
  , "{"
  , "  return (curl_multi_poll)(arg1, arg2, arg3, arg4, arg5);"
  , "}"
  , "CURLMcode hs_bindgen_5d5fb615d922aad1 ("
  , "  CURLM *arg1"
  , ")"
  , "{"
  , "  return (curl_multi_wakeup)(arg1);"
  , "}"
  , "CURLMcode hs_bindgen_181c90b03b9c2ea5 ("
  , "  CURLM *arg1,"
  , "  signed int *arg2"
  , ")"
  , "{"
  , "  return (curl_multi_perform)(arg1, arg2);"
  , "}"
  , "CURLMcode hs_bindgen_07593b9d43c8b0bf ("
  , "  CURLM *arg1"
  , ")"
  , "{"
  , "  return (curl_multi_cleanup)(arg1);"
  , "}"
  , "CURLMsg *hs_bindgen_63616c4718f2c667 ("
  , "  CURLM *arg1,"
  , "  signed int *arg2"
  , ")"
  , "{"
  , "  return (curl_multi_info_read)(arg1, arg2);"
  , "}"
  , "char const *hs_bindgen_2e83dade820846fd ("
  , "  CURLMcode arg1"
  , ")"
  , "{"
  , "  return (curl_multi_strerror)(arg1);"
  , "}"
  , "CURLMcode hs_bindgen_3a00082516faec10 ("
  , "  CURLM *arg1,"
  , "  curl_socket_t arg2,"
  , "  signed int arg3,"
  , "  signed int *arg4"
  , ")"
  , "{"
  , "  return (curl_multi_socket_action)(arg1, arg2, arg3, arg4);"
  , "}"
  , "CURLMcode hs_bindgen_9e478fabfb7277b7 ("
  , "  CURLM *arg1,"
  , "  signed long *arg2"
  , ")"
  , "{"
  , "  return (curl_multi_timeout)(arg1, arg2);"
  , "}"
  , "CURLMcode hs_bindgen_1c0faedba39bc575 ("
  , "  CURLM *arg1,"
  , "  curl_socket_t arg2,"
  , "  void *arg3"
  , ")"
  , "{"
  , "  return (curl_multi_assign)(arg1, arg2, arg3);"
  , "}"
  , "CURL **hs_bindgen_43ed1670697661bf ("
  , "  CURLM *arg1"
  , ")"
  , "{"
  , "  return (curl_multi_get_handles)(arg1);"
  , "}"
  , "CURLMcode hs_bindgen_dc066ef5bf093840 ("
  , "  CURLM *arg1,"
  , "  CURLMinfo_offt arg2,"
  , "  curl_off_t *arg3"
  , ")"
  , "{"
  , "  return (curl_multi_get_offt)(arg1, arg2, arg3);"
  , "}"
  , "char *hs_bindgen_310d32f807c8fbb9 ("
  , "  struct curl_pushheaders *arg1,"
  , "  size_t arg2"
  , ")"
  , "{"
  , "  return (curl_pushheader_bynum)(arg1, arg2);"
  , "}"
  , "char *hs_bindgen_6ef59be08c20b23e ("
  , "  struct curl_pushheaders *arg1,"
  , "  char const *arg2"
  , ")"
  , "{"
  , "  return (curl_pushheader_byname)(arg1, arg2);"
  , "}"
  , "CURLMcode hs_bindgen_a8408c8881d63416 ("
  , "  CURLM *arg1,"
  , "  struct curl_waitfd *arg2,"
  , "  unsigned int arg3,"
  , "  unsigned int *arg4"
  , ")"
  , "{"
  , "  return (curl_multi_waitfds)(arg1, arg2, arg3, arg4);"
  , "}"
  , "CURLMcode hs_bindgen_598aa3d2b2dd8f87 ("
  , "  CURLM *arg1,"
  , "  unsigned int arg2"
  , ")"
  , "{"
  , "  return (curl_multi_notify_disable)(arg1, arg2);"
  , "}"
  , "CURLMcode hs_bindgen_af95132bac9fcc24 ("
  , "  CURLM *arg1,"
  , "  unsigned int arg2"
  , ")"
  , "{"
  , "  return (curl_multi_notify_enable)(arg1, arg2);"
  , "}"
  ]))

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_multi_init@
foreign import ccall safe "hs_bindgen_7329291435952d70" hs_bindgen_7329291435952d70_base ::
     IO (RIP.Ptr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_multi_init@
hs_bindgen_7329291435952d70 :: IO (RIP.Ptr CURLM)
hs_bindgen_7329291435952d70 =
  RIP.fromFFIType hs_bindgen_7329291435952d70_base

{-| __C declaration:__ @curl_multi_init@

    __defined at:__ @multi.h 126:20@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_init :: IO (RIP.Ptr CURLM)
curl_multi_init = hs_bindgen_7329291435952d70

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_multi_add_handle@
foreign import ccall safe "hs_bindgen_47a6c022aa083c39" hs_bindgen_47a6c022aa083c39_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> IO RIP.Int32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_multi_add_handle@
hs_bindgen_47a6c022aa083c39 ::
     RIP.Ptr CURLM
  -> RIP.Ptr Generated.Curl.Curl.CURL
  -> IO CURLMcode
hs_bindgen_47a6c022aa083c39 =
  RIP.fromFFIType hs_bindgen_47a6c022aa083c39_base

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
curl_multi_add_handle = hs_bindgen_47a6c022aa083c39

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_multi_remove_handle@
foreign import ccall safe "hs_bindgen_59bba00fa84bfa5b" hs_bindgen_59bba00fa84bfa5b_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> IO RIP.Int32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_multi_remove_handle@
hs_bindgen_59bba00fa84bfa5b ::
     RIP.Ptr CURLM
  -> RIP.Ptr Generated.Curl.Curl.CURL
  -> IO CURLMcode
hs_bindgen_59bba00fa84bfa5b =
  RIP.fromFFIType hs_bindgen_59bba00fa84bfa5b_base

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
  hs_bindgen_59bba00fa84bfa5b

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_multi_fdset@
foreign import ccall safe "hs_bindgen_98ffdf2c89a81228" hs_bindgen_98ffdf2c89a81228_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> IO RIP.Int32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_multi_fdset@
hs_bindgen_98ffdf2c89a81228 ::
     RIP.Ptr CURLM
  -> RIP.Ptr Fd_set
  -> RIP.Ptr Fd_set
  -> RIP.Ptr Fd_set
  -> RIP.Ptr RIP.CInt
  -> IO CURLMcode
hs_bindgen_98ffdf2c89a81228 =
  RIP.fromFFIType hs_bindgen_98ffdf2c89a81228_base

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
curl_multi_fdset = hs_bindgen_98ffdf2c89a81228

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_multi_wait@
foreign import ccall safe "hs_bindgen_683480cdf314dc5b" hs_bindgen_683480cdf314dc5b_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> RIP.Word32
  -> RIP.Int32
  -> RIP.Ptr RIP.Void
  -> IO RIP.Int32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_multi_wait@
hs_bindgen_683480cdf314dc5b ::
     RIP.Ptr CURLM
  -> RIP.Ptr (IsA.Elem (IA.IncompleteArray Curl_waitfd))
  -> RIP.CUInt
  -> RIP.CInt
  -> RIP.Ptr RIP.CInt
  -> IO CURLMcode
hs_bindgen_683480cdf314dc5b =
  RIP.fromFFIType hs_bindgen_683480cdf314dc5b_base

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
curl_multi_wait = hs_bindgen_683480cdf314dc5b

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_multi_poll@
foreign import ccall safe "hs_bindgen_eb934a59cb92494d" hs_bindgen_eb934a59cb92494d_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> RIP.Word32
  -> RIP.Int32
  -> RIP.Ptr RIP.Void
  -> IO RIP.Int32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_multi_poll@
hs_bindgen_eb934a59cb92494d ::
     RIP.Ptr CURLM
  -> RIP.Ptr (IsA.Elem (IA.IncompleteArray Curl_waitfd))
  -> RIP.CUInt
  -> RIP.CInt
  -> RIP.Ptr RIP.CInt
  -> IO CURLMcode
hs_bindgen_eb934a59cb92494d =
  RIP.fromFFIType hs_bindgen_eb934a59cb92494d_base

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
curl_multi_poll = hs_bindgen_eb934a59cb92494d

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_multi_wakeup@
foreign import ccall safe "hs_bindgen_5d5fb615d922aad1" hs_bindgen_5d5fb615d922aad1_base ::
     RIP.Ptr RIP.Void
  -> IO RIP.Int32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_multi_wakeup@
hs_bindgen_5d5fb615d922aad1 ::
     RIP.Ptr CURLM
  -> IO CURLMcode
hs_bindgen_5d5fb615d922aad1 =
  RIP.fromFFIType hs_bindgen_5d5fb615d922aad1_base

{-| __C declaration:__ @curl_multi_wakeup@

    __defined at:__ @multi.h 198:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_wakeup ::
     RIP.Ptr CURLM
     -- ^ __C declaration:__ @multi_handle@
  -> IO CURLMcode
curl_multi_wakeup = hs_bindgen_5d5fb615d922aad1

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_multi_perform@
foreign import ccall safe "hs_bindgen_181c90b03b9c2ea5" hs_bindgen_181c90b03b9c2ea5_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> IO RIP.Int32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_multi_perform@
hs_bindgen_181c90b03b9c2ea5 ::
     RIP.Ptr CURLM
  -> RIP.Ptr RIP.CInt
  -> IO CURLMcode
hs_bindgen_181c90b03b9c2ea5 =
  RIP.fromFFIType hs_bindgen_181c90b03b9c2ea5_base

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
curl_multi_perform = hs_bindgen_181c90b03b9c2ea5

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_multi_cleanup@
foreign import ccall safe "hs_bindgen_07593b9d43c8b0bf" hs_bindgen_07593b9d43c8b0bf_base ::
     RIP.Ptr RIP.Void
  -> IO RIP.Int32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_multi_cleanup@
hs_bindgen_07593b9d43c8b0bf ::
     RIP.Ptr CURLM
  -> IO CURLMcode
hs_bindgen_07593b9d43c8b0bf =
  RIP.fromFFIType hs_bindgen_07593b9d43c8b0bf_base

{-| __C declaration:__ @curl_multi_cleanup@

    __defined at:__ @multi.h 229:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_cleanup ::
     RIP.Ptr CURLM
     -- ^ __C declaration:__ @multi_handle@
  -> IO CURLMcode
curl_multi_cleanup = hs_bindgen_07593b9d43c8b0bf

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_multi_info_read@
foreign import ccall safe "hs_bindgen_63616c4718f2c667" hs_bindgen_63616c4718f2c667_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> IO (RIP.Ptr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_multi_info_read@
hs_bindgen_63616c4718f2c667 ::
     RIP.Ptr CURLM
  -> RIP.Ptr RIP.CInt
  -> IO (RIP.Ptr CURLMsg)
hs_bindgen_63616c4718f2c667 =
  RIP.fromFFIType hs_bindgen_63616c4718f2c667_base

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
curl_multi_info_read = hs_bindgen_63616c4718f2c667

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_multi_strerror@
foreign import ccall safe "hs_bindgen_2e83dade820846fd" hs_bindgen_2e83dade820846fd_base ::
     RIP.Int32
  -> IO (RIP.Ptr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_multi_strerror@
hs_bindgen_2e83dade820846fd ::
     CURLMcode
  -> IO (PtrConst.PtrConst RIP.CChar)
hs_bindgen_2e83dade820846fd =
  RIP.fromFFIType hs_bindgen_2e83dade820846fd_base

{-| __C declaration:__ @curl_multi_strerror@

    __defined at:__ @multi.h 271:25@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_strerror ::
     CURLMcode
     -- ^ __C declaration:__ @error@
  -> IO (PtrConst.PtrConst RIP.CChar)
curl_multi_strerror = hs_bindgen_2e83dade820846fd

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_multi_socket_action@
foreign import ccall safe "hs_bindgen_3a00082516faec10" hs_bindgen_3a00082516faec10_base ::
     RIP.Ptr RIP.Void
  -> RIP.Int32
  -> RIP.Int32
  -> RIP.Ptr RIP.Void
  -> IO RIP.Int32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_multi_socket_action@
hs_bindgen_3a00082516faec10 ::
     RIP.Ptr CURLM
  -> Generated.Curl.Curl.Curl_socket_t
  -> RIP.CInt
  -> RIP.Ptr RIP.CInt
  -> IO CURLMcode
hs_bindgen_3a00082516faec10 =
  RIP.fromFFIType hs_bindgen_3a00082516faec10_base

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
  hs_bindgen_3a00082516faec10

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_multi_timeout@
foreign import ccall safe "hs_bindgen_9e478fabfb7277b7" hs_bindgen_9e478fabfb7277b7_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> IO RIP.Int32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_multi_timeout@
hs_bindgen_9e478fabfb7277b7 ::
     RIP.Ptr CURLM
  -> RIP.Ptr RIP.CLong
  -> IO CURLMcode
hs_bindgen_9e478fabfb7277b7 =
  RIP.fromFFIType hs_bindgen_9e478fabfb7277b7_base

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
curl_multi_timeout = hs_bindgen_9e478fabfb7277b7

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_multi_assign@
foreign import ccall safe "hs_bindgen_1c0faedba39bc575" hs_bindgen_1c0faedba39bc575_base ::
     RIP.Ptr RIP.Void
  -> RIP.Int32
  -> RIP.Ptr RIP.Void
  -> IO RIP.Int32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_multi_assign@
hs_bindgen_1c0faedba39bc575 ::
     RIP.Ptr CURLM
  -> Generated.Curl.Curl.Curl_socket_t
  -> RIP.Ptr RIP.Void
  -> IO CURLMcode
hs_bindgen_1c0faedba39bc575 =
  RIP.fromFFIType hs_bindgen_1c0faedba39bc575_base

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
curl_multi_assign = hs_bindgen_1c0faedba39bc575

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_multi_get_handles@
foreign import ccall safe "hs_bindgen_43ed1670697661bf" hs_bindgen_43ed1670697661bf_base ::
     RIP.Ptr RIP.Void
  -> IO (RIP.Ptr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_multi_get_handles@
hs_bindgen_43ed1670697661bf ::
     RIP.Ptr CURLM
  -> IO (RIP.Ptr (RIP.Ptr Generated.Curl.Curl.CURL))
hs_bindgen_43ed1670697661bf =
  RIP.fromFFIType hs_bindgen_43ed1670697661bf_base

{-| __C declaration:__ @curl_multi_get_handles@

    __defined at:__ @multi.h 453:20@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_get_handles ::
     RIP.Ptr CURLM
     -- ^ __C declaration:__ @multi_handle@
  -> IO (RIP.Ptr (RIP.Ptr Generated.Curl.Curl.CURL))
curl_multi_get_handles = hs_bindgen_43ed1670697661bf

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_multi_get_offt@
foreign import ccall safe "hs_bindgen_dc066ef5bf093840" hs_bindgen_dc066ef5bf093840_base ::
     RIP.Ptr RIP.Void
  -> RIP.Word32
  -> RIP.Ptr RIP.Void
  -> IO RIP.Int32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_multi_get_offt@
hs_bindgen_dc066ef5bf093840 ::
     RIP.Ptr CURLM
  -> CURLMinfo_offt
  -> RIP.Ptr Generated.Curl.Curl.Curl_off_t
  -> IO CURLMcode
hs_bindgen_dc066ef5bf093840 =
  RIP.fromFFIType hs_bindgen_dc066ef5bf093840_base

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
curl_multi_get_offt = hs_bindgen_dc066ef5bf093840

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_pushheader_bynum@
foreign import ccall safe "hs_bindgen_310d32f807c8fbb9" hs_bindgen_310d32f807c8fbb9_base ::
     RIP.Ptr RIP.Void
  -> RIP.Word64
  -> IO (RIP.Ptr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_pushheader_bynum@
hs_bindgen_310d32f807c8fbb9 ::
     RIP.Ptr Curl_pushheaders
  -> HsBindgen.Runtime.LibC.CSize
  -> IO (RIP.Ptr RIP.CChar)
hs_bindgen_310d32f807c8fbb9 =
  RIP.fromFFIType hs_bindgen_310d32f807c8fbb9_base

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
curl_pushheader_bynum = hs_bindgen_310d32f807c8fbb9

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_pushheader_byname@
foreign import ccall safe "hs_bindgen_6ef59be08c20b23e" hs_bindgen_6ef59be08c20b23e_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> IO (RIP.Ptr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_pushheader_byname@
hs_bindgen_6ef59be08c20b23e ::
     RIP.Ptr Curl_pushheaders
  -> PtrConst.PtrConst RIP.CChar
  -> IO (RIP.Ptr RIP.CChar)
hs_bindgen_6ef59be08c20b23e =
  RIP.fromFFIType hs_bindgen_6ef59be08c20b23e_base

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
curl_pushheader_byname = hs_bindgen_6ef59be08c20b23e

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_multi_waitfds@
foreign import ccall safe "hs_bindgen_a8408c8881d63416" hs_bindgen_a8408c8881d63416_base ::
     RIP.Ptr RIP.Void
  -> RIP.Ptr RIP.Void
  -> RIP.Word32
  -> RIP.Ptr RIP.Void
  -> IO RIP.Int32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_multi_waitfds@
hs_bindgen_a8408c8881d63416 ::
     RIP.Ptr CURLM
  -> RIP.Ptr Curl_waitfd
  -> RIP.CUInt
  -> RIP.Ptr RIP.CUInt
  -> IO CURLMcode
hs_bindgen_a8408c8881d63416 =
  RIP.fromFFIType hs_bindgen_a8408c8881d63416_base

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
curl_multi_waitfds = hs_bindgen_a8408c8881d63416

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_multi_notify_disable@
foreign import ccall safe "hs_bindgen_598aa3d2b2dd8f87" hs_bindgen_598aa3d2b2dd8f87_base ::
     RIP.Ptr RIP.Void
  -> RIP.Word32
  -> IO RIP.Int32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_multi_notify_disable@
hs_bindgen_598aa3d2b2dd8f87 ::
     RIP.Ptr CURLM
  -> RIP.CUInt
  -> IO CURLMcode
hs_bindgen_598aa3d2b2dd8f87 =
  RIP.fromFFIType hs_bindgen_598aa3d2b2dd8f87_base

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
  hs_bindgen_598aa3d2b2dd8f87

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_multi_notify_enable@
foreign import ccall safe "hs_bindgen_af95132bac9fcc24" hs_bindgen_af95132bac9fcc24_base ::
     RIP.Ptr RIP.Void
  -> RIP.Word32
  -> IO RIP.Int32

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_Safe_curl_multi_notify_enable@
hs_bindgen_af95132bac9fcc24 ::
     RIP.Ptr CURLM
  -> RIP.CUInt
  -> IO CURLMcode
hs_bindgen_af95132bac9fcc24 =
  RIP.fromFFIType hs_bindgen_af95132bac9fcc24_base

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
  hs_bindgen_af95132bac9fcc24
