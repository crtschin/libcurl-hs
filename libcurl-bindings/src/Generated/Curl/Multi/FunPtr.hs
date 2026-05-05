{-# LANGUAGE CApiFFI #-}
{-# LANGUAGE TemplateHaskell #-}
{-# OPTIONS_HADDOCK prune #-}

module Generated.Curl.Multi.FunPtr
    ( Generated.Curl.Multi.FunPtr.curl_multi_init
    , Generated.Curl.Multi.FunPtr.curl_multi_add_handle
    , Generated.Curl.Multi.FunPtr.curl_multi_remove_handle
    , Generated.Curl.Multi.FunPtr.curl_multi_fdset
    , Generated.Curl.Multi.FunPtr.curl_multi_wait
    , Generated.Curl.Multi.FunPtr.curl_multi_poll
    , Generated.Curl.Multi.FunPtr.curl_multi_wakeup
    , Generated.Curl.Multi.FunPtr.curl_multi_perform
    , Generated.Curl.Multi.FunPtr.curl_multi_cleanup
    , Generated.Curl.Multi.FunPtr.curl_multi_info_read
    , Generated.Curl.Multi.FunPtr.curl_multi_strerror
    , Generated.Curl.Multi.FunPtr.curl_multi_socket_action
    , Generated.Curl.Multi.FunPtr.curl_multi_timeout
    , Generated.Curl.Multi.FunPtr.curl_multi_assign
    , Generated.Curl.Multi.FunPtr.curl_multi_get_handles
    , Generated.Curl.Multi.FunPtr.curl_multi_get_offt
    , Generated.Curl.Multi.FunPtr.curl_pushheader_bynum
    , Generated.Curl.Multi.FunPtr.curl_pushheader_byname
    , Generated.Curl.Multi.FunPtr.curl_multi_waitfds
    , Generated.Curl.Multi.FunPtr.curl_multi_notify_disable
    , Generated.Curl.Multi.FunPtr.curl_multi_notify_enable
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
  , "/* org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_init */"
  , "__attribute__ ((const))"
  , "CURLM *(*hs_bindgen_588e23ddafe2460c (void)) (void)"
  , "{"
  , "  return &curl_multi_init;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_add_handle */"
  , "__attribute__ ((const))"
  , "CURLMcode (*hs_bindgen_567745e4dea6efd5 (void)) ("
  , "  CURLM *arg1,"
  , "  CURL *arg2"
  , ")"
  , "{"
  , "  return &curl_multi_add_handle;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_remove_handle */"
  , "__attribute__ ((const))"
  , "CURLMcode (*hs_bindgen_dfd62d16f78ccf45 (void)) ("
  , "  CURLM *arg1,"
  , "  CURL *arg2"
  , ")"
  , "{"
  , "  return &curl_multi_remove_handle;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_fdset */"
  , "__attribute__ ((const))"
  , "CURLMcode (*hs_bindgen_cac6cccb3012d05b (void)) ("
  , "  CURLM *arg1,"
  , "  fd_set *arg2,"
  , "  fd_set *arg3,"
  , "  fd_set *arg4,"
  , "  signed int *arg5"
  , ")"
  , "{"
  , "  return &curl_multi_fdset;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_wait */"
  , "__attribute__ ((const))"
  , "CURLMcode (*hs_bindgen_81aa976f67244fb1 (void)) ("
  , "  CURLM *arg1,"
  , "  struct curl_waitfd *arg2,"
  , "  unsigned int arg3,"
  , "  signed int arg4,"
  , "  signed int *arg5"
  , ")"
  , "{"
  , "  return &curl_multi_wait;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_poll */"
  , "__attribute__ ((const))"
  , "CURLMcode (*hs_bindgen_03230a33811d6e16 (void)) ("
  , "  CURLM *arg1,"
  , "  struct curl_waitfd *arg2,"
  , "  unsigned int arg3,"
  , "  signed int arg4,"
  , "  signed int *arg5"
  , ")"
  , "{"
  , "  return &curl_multi_poll;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_wakeup */"
  , "__attribute__ ((const))"
  , "CURLMcode (*hs_bindgen_e4d29370cd7115c9 (void)) ("
  , "  CURLM *arg1"
  , ")"
  , "{"
  , "  return &curl_multi_wakeup;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_perform */"
  , "__attribute__ ((const))"
  , "CURLMcode (*hs_bindgen_178858de89968f67 (void)) ("
  , "  CURLM *arg1,"
  , "  signed int *arg2"
  , ")"
  , "{"
  , "  return &curl_multi_perform;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_cleanup */"
  , "__attribute__ ((const))"
  , "CURLMcode (*hs_bindgen_f6ea2a6a477969c1 (void)) ("
  , "  CURLM *arg1"
  , ")"
  , "{"
  , "  return &curl_multi_cleanup;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_info_read */"
  , "__attribute__ ((const))"
  , "CURLMsg *(*hs_bindgen_7e1d39f50dd17930 (void)) ("
  , "  CURLM *arg1,"
  , "  signed int *arg2"
  , ")"
  , "{"
  , "  return &curl_multi_info_read;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_strerror */"
  , "__attribute__ ((const))"
  , "char const *(*hs_bindgen_00b8d1cd60727e44 (void)) ("
  , "  CURLMcode arg1"
  , ")"
  , "{"
  , "  return &curl_multi_strerror;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_socket_action */"
  , "__attribute__ ((const))"
  , "CURLMcode (*hs_bindgen_f505e02a56c56465 (void)) ("
  , "  CURLM *arg1,"
  , "  curl_socket_t arg2,"
  , "  signed int arg3,"
  , "  signed int *arg4"
  , ")"
  , "{"
  , "  return &curl_multi_socket_action;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_timeout */"
  , "__attribute__ ((const))"
  , "CURLMcode (*hs_bindgen_62e9e3abaafeb437 (void)) ("
  , "  CURLM *arg1,"
  , "  signed long *arg2"
  , ")"
  , "{"
  , "  return &curl_multi_timeout;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_assign */"
  , "__attribute__ ((const))"
  , "CURLMcode (*hs_bindgen_6d520cab14803e56 (void)) ("
  , "  CURLM *arg1,"
  , "  curl_socket_t arg2,"
  , "  void *arg3"
  , ")"
  , "{"
  , "  return &curl_multi_assign;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_get_handles */"
  , "__attribute__ ((const))"
  , "CURL **(*hs_bindgen_7e37fafb51c94c65 (void)) ("
  , "  CURLM *arg1"
  , ")"
  , "{"
  , "  return &curl_multi_get_handles;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_get_offt */"
  , "__attribute__ ((const))"
  , "CURLMcode (*hs_bindgen_228ce3b7b66e47a3 (void)) ("
  , "  CURLM *arg1,"
  , "  CURLMinfo_offt arg2,"
  , "  curl_off_t *arg3"
  , ")"
  , "{"
  , "  return &curl_multi_get_offt;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_pushheader_bynum */"
  , "__attribute__ ((const))"
  , "char *(*hs_bindgen_284d41b4ca90f30e (void)) ("
  , "  struct curl_pushheaders *arg1,"
  , "  size_t arg2"
  , ")"
  , "{"
  , "  return &curl_pushheader_bynum;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_pushheader_byname */"
  , "__attribute__ ((const))"
  , "char *(*hs_bindgen_abb1b41f348671c4 (void)) ("
  , "  struct curl_pushheaders *arg1,"
  , "  char const *arg2"
  , ")"
  , "{"
  , "  return &curl_pushheader_byname;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_waitfds */"
  , "__attribute__ ((const))"
  , "CURLMcode (*hs_bindgen_5163188510dad346 (void)) ("
  , "  CURLM *arg1,"
  , "  struct curl_waitfd *arg2,"
  , "  unsigned int arg3,"
  , "  unsigned int *arg4"
  , ")"
  , "{"
  , "  return &curl_multi_waitfds;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_notify_disable */"
  , "__attribute__ ((const))"
  , "CURLMcode (*hs_bindgen_8a386f6b66c7aaba (void)) ("
  , "  CURLM *arg1,"
  , "  unsigned int arg2"
  , ")"
  , "{"
  , "  return &curl_multi_notify_disable;"
  , "}"
  , "/* org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_notify_enable */"
  , "__attribute__ ((const))"
  , "CURLMcode (*hs_bindgen_b3a9c21c8b4178ba (void)) ("
  , "  CURLM *arg1,"
  , "  unsigned int arg2"
  , ")"
  , "{"
  , "  return &curl_multi_notify_enable;"
  , "}"
  ]))

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_init@
foreign import ccall unsafe "hs_bindgen_588e23ddafe2460c" hs_bindgen_588e23ddafe2460c_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_init@
hs_bindgen_588e23ddafe2460c :: IO (RIP.FunPtr (IO (RIP.Ptr CURLM)))
hs_bindgen_588e23ddafe2460c =
  RIP.fromFFIType hs_bindgen_588e23ddafe2460c_base

{-# NOINLINE curl_multi_init #-}
{-| __C declaration:__ @curl_multi_init@

    __defined at:__ @multi.h 126:20@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_init :: RIP.FunPtr (IO (RIP.Ptr CURLM))
curl_multi_init =
  RIP.unsafePerformIO hs_bindgen_588e23ddafe2460c

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_add_handle@
foreign import ccall unsafe "hs_bindgen_567745e4dea6efd5" hs_bindgen_567745e4dea6efd5_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_add_handle@
hs_bindgen_567745e4dea6efd5 :: IO (RIP.FunPtr (RIP.Ptr CURLM -> RIP.Ptr Generated.Curl.Curl.CURL -> IO CURLMcode))
hs_bindgen_567745e4dea6efd5 =
  RIP.fromFFIType hs_bindgen_567745e4dea6efd5_base

{-# NOINLINE curl_multi_add_handle #-}
{-| __C declaration:__ @curl_multi_add_handle@

    __defined at:__ @multi.h 135:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_add_handle :: RIP.FunPtr (RIP.Ptr CURLM -> RIP.Ptr Generated.Curl.Curl.CURL -> IO CURLMcode)
curl_multi_add_handle =
  RIP.unsafePerformIO hs_bindgen_567745e4dea6efd5

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_remove_handle@
foreign import ccall unsafe "hs_bindgen_dfd62d16f78ccf45" hs_bindgen_dfd62d16f78ccf45_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_remove_handle@
hs_bindgen_dfd62d16f78ccf45 :: IO (RIP.FunPtr (RIP.Ptr CURLM -> RIP.Ptr Generated.Curl.Curl.CURL -> IO CURLMcode))
hs_bindgen_dfd62d16f78ccf45 =
  RIP.fromFFIType hs_bindgen_dfd62d16f78ccf45_base

{-# NOINLINE curl_multi_remove_handle #-}
{-| __C declaration:__ @curl_multi_remove_handle@

    __defined at:__ @multi.h 145:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_remove_handle :: RIP.FunPtr (RIP.Ptr CURLM -> RIP.Ptr Generated.Curl.Curl.CURL -> IO CURLMcode)
curl_multi_remove_handle =
  RIP.unsafePerformIO hs_bindgen_dfd62d16f78ccf45

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_fdset@
foreign import ccall unsafe "hs_bindgen_cac6cccb3012d05b" hs_bindgen_cac6cccb3012d05b_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_fdset@
hs_bindgen_cac6cccb3012d05b :: IO (RIP.FunPtr (RIP.Ptr CURLM -> RIP.Ptr Fd_set -> RIP.Ptr Fd_set -> RIP.Ptr Fd_set -> RIP.Ptr RIP.CInt -> IO CURLMcode))
hs_bindgen_cac6cccb3012d05b =
  RIP.fromFFIType hs_bindgen_cac6cccb3012d05b_base

{-# NOINLINE curl_multi_fdset #-}
{-| __C declaration:__ @curl_multi_fdset@

    __defined at:__ @multi.h 157:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_fdset :: RIP.FunPtr (RIP.Ptr CURLM -> RIP.Ptr Fd_set -> RIP.Ptr Fd_set -> RIP.Ptr Fd_set -> RIP.Ptr RIP.CInt -> IO CURLMcode)
curl_multi_fdset =
  RIP.unsafePerformIO hs_bindgen_cac6cccb3012d05b

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_wait@
foreign import ccall unsafe "hs_bindgen_81aa976f67244fb1" hs_bindgen_81aa976f67244fb1_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_wait@
hs_bindgen_81aa976f67244fb1 :: IO (RIP.FunPtr (RIP.Ptr CURLM -> RIP.Ptr (IsA.Elem (IA.IncompleteArray Curl_waitfd)) -> RIP.CUInt -> RIP.CInt -> RIP.Ptr RIP.CInt -> IO CURLMcode))
hs_bindgen_81aa976f67244fb1 =
  RIP.fromFFIType hs_bindgen_81aa976f67244fb1_base

{-# NOINLINE curl_multi_wait #-}
{-| __C declaration:__ @curl_multi_wait@

    __defined at:__ @multi.h 171:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_wait :: RIP.FunPtr (RIP.Ptr CURLM -> RIP.Ptr (IsA.Elem (IA.IncompleteArray Curl_waitfd)) -> RIP.CUInt -> RIP.CInt -> RIP.Ptr RIP.CInt -> IO CURLMcode)
curl_multi_wait =
  RIP.unsafePerformIO hs_bindgen_81aa976f67244fb1

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_poll@
foreign import ccall unsafe "hs_bindgen_03230a33811d6e16" hs_bindgen_03230a33811d6e16_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_poll@
hs_bindgen_03230a33811d6e16 :: IO (RIP.FunPtr (RIP.Ptr CURLM -> RIP.Ptr (IsA.Elem (IA.IncompleteArray Curl_waitfd)) -> RIP.CUInt -> RIP.CInt -> RIP.Ptr RIP.CInt -> IO CURLMcode))
hs_bindgen_03230a33811d6e16 =
  RIP.fromFFIType hs_bindgen_03230a33811d6e16_base

{-# NOINLINE curl_multi_poll #-}
{-| __C declaration:__ @curl_multi_poll@

    __defined at:__ @multi.h 185:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_poll :: RIP.FunPtr (RIP.Ptr CURLM -> RIP.Ptr (IsA.Elem (IA.IncompleteArray Curl_waitfd)) -> RIP.CUInt -> RIP.CInt -> RIP.Ptr RIP.CInt -> IO CURLMcode)
curl_multi_poll =
  RIP.unsafePerformIO hs_bindgen_03230a33811d6e16

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_wakeup@
foreign import ccall unsafe "hs_bindgen_e4d29370cd7115c9" hs_bindgen_e4d29370cd7115c9_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_wakeup@
hs_bindgen_e4d29370cd7115c9 :: IO (RIP.FunPtr (RIP.Ptr CURLM -> IO CURLMcode))
hs_bindgen_e4d29370cd7115c9 =
  RIP.fromFFIType hs_bindgen_e4d29370cd7115c9_base

{-# NOINLINE curl_multi_wakeup #-}
{-| __C declaration:__ @curl_multi_wakeup@

    __defined at:__ @multi.h 198:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_wakeup :: RIP.FunPtr (RIP.Ptr CURLM -> IO CURLMcode)
curl_multi_wakeup =
  RIP.unsafePerformIO hs_bindgen_e4d29370cd7115c9

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_perform@
foreign import ccall unsafe "hs_bindgen_178858de89968f67" hs_bindgen_178858de89968f67_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_perform@
hs_bindgen_178858de89968f67 :: IO (RIP.FunPtr (RIP.Ptr CURLM -> RIP.Ptr RIP.CInt -> IO CURLMcode))
hs_bindgen_178858de89968f67 =
  RIP.fromFFIType hs_bindgen_178858de89968f67_base

{-# NOINLINE curl_multi_perform #-}
{-| __C declaration:__ @curl_multi_perform@

    __defined at:__ @multi.h 216:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_perform :: RIP.FunPtr (RIP.Ptr CURLM -> RIP.Ptr RIP.CInt -> IO CURLMcode)
curl_multi_perform =
  RIP.unsafePerformIO hs_bindgen_178858de89968f67

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_cleanup@
foreign import ccall unsafe "hs_bindgen_f6ea2a6a477969c1" hs_bindgen_f6ea2a6a477969c1_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_cleanup@
hs_bindgen_f6ea2a6a477969c1 :: IO (RIP.FunPtr (RIP.Ptr CURLM -> IO CURLMcode))
hs_bindgen_f6ea2a6a477969c1 =
  RIP.fromFFIType hs_bindgen_f6ea2a6a477969c1_base

{-# NOINLINE curl_multi_cleanup #-}
{-| __C declaration:__ @curl_multi_cleanup@

    __defined at:__ @multi.h 229:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_cleanup :: RIP.FunPtr (RIP.Ptr CURLM -> IO CURLMcode)
curl_multi_cleanup =
  RIP.unsafePerformIO hs_bindgen_f6ea2a6a477969c1

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_info_read@
foreign import ccall unsafe "hs_bindgen_7e1d39f50dd17930" hs_bindgen_7e1d39f50dd17930_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_info_read@
hs_bindgen_7e1d39f50dd17930 :: IO (RIP.FunPtr (RIP.Ptr CURLM -> RIP.Ptr RIP.CInt -> IO (RIP.Ptr CURLMsg)))
hs_bindgen_7e1d39f50dd17930 =
  RIP.fromFFIType hs_bindgen_7e1d39f50dd17930_base

{-# NOINLINE curl_multi_info_read #-}
{-| __C declaration:__ @curl_multi_info_read@

    __defined at:__ @multi.h 259:22@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_info_read :: RIP.FunPtr (RIP.Ptr CURLM -> RIP.Ptr RIP.CInt -> IO (RIP.Ptr CURLMsg))
curl_multi_info_read =
  RIP.unsafePerformIO hs_bindgen_7e1d39f50dd17930

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_strerror@
foreign import ccall unsafe "hs_bindgen_00b8d1cd60727e44" hs_bindgen_00b8d1cd60727e44_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_strerror@
hs_bindgen_00b8d1cd60727e44 :: IO (RIP.FunPtr (CURLMcode -> IO (PtrConst.PtrConst RIP.CChar)))
hs_bindgen_00b8d1cd60727e44 =
  RIP.fromFFIType hs_bindgen_00b8d1cd60727e44_base

{-# NOINLINE curl_multi_strerror #-}
{-| __C declaration:__ @curl_multi_strerror@

    __defined at:__ @multi.h 271:25@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_strerror :: RIP.FunPtr (CURLMcode -> IO (PtrConst.PtrConst RIP.CChar))
curl_multi_strerror =
  RIP.unsafePerformIO hs_bindgen_00b8d1cd60727e44

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_socket_action@
foreign import ccall unsafe "hs_bindgen_f505e02a56c56465" hs_bindgen_f505e02a56c56465_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_socket_action@
hs_bindgen_f505e02a56c56465 :: IO (RIP.FunPtr (RIP.Ptr CURLM -> Generated.Curl.Curl.Curl_socket_t -> RIP.CInt -> RIP.Ptr RIP.CInt -> IO CURLMcode))
hs_bindgen_f505e02a56c56465 =
  RIP.fromFFIType hs_bindgen_f505e02a56c56465_base

{-# NOINLINE curl_multi_socket_action #-}
{-| __C declaration:__ @curl_multi_socket_action@

    __defined at:__ @multi.h 319:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_socket_action :: RIP.FunPtr (RIP.Ptr CURLM -> Generated.Curl.Curl.Curl_socket_t -> RIP.CInt -> RIP.Ptr RIP.CInt -> IO CURLMcode)
curl_multi_socket_action =
  RIP.unsafePerformIO hs_bindgen_f505e02a56c56465

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_timeout@
foreign import ccall unsafe "hs_bindgen_62e9e3abaafeb437" hs_bindgen_62e9e3abaafeb437_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_timeout@
hs_bindgen_62e9e3abaafeb437 :: IO (RIP.FunPtr (RIP.Ptr CURLM -> RIP.Ptr RIP.CLong -> IO CURLMcode))
hs_bindgen_62e9e3abaafeb437 =
  RIP.fromFFIType hs_bindgen_62e9e3abaafeb437_base

{-# NOINLINE curl_multi_timeout #-}
{-| __C declaration:__ @curl_multi_timeout@

    __defined at:__ @multi.h 343:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_timeout :: RIP.FunPtr (RIP.Ptr CURLM -> RIP.Ptr RIP.CLong -> IO CURLMcode)
curl_multi_timeout =
  RIP.unsafePerformIO hs_bindgen_62e9e3abaafeb437

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_assign@
foreign import ccall unsafe "hs_bindgen_6d520cab14803e56" hs_bindgen_6d520cab14803e56_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_assign@
hs_bindgen_6d520cab14803e56 :: IO (RIP.FunPtr (RIP.Ptr CURLM -> Generated.Curl.Curl.Curl_socket_t -> RIP.Ptr RIP.Void -> IO CURLMcode))
hs_bindgen_6d520cab14803e56 =
  RIP.fromFFIType hs_bindgen_6d520cab14803e56_base

{-# NOINLINE curl_multi_assign #-}
{-| __C declaration:__ @curl_multi_assign@

    __defined at:__ @multi.h 440:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_assign :: RIP.FunPtr (RIP.Ptr CURLM -> Generated.Curl.Curl.Curl_socket_t -> RIP.Ptr RIP.Void -> IO CURLMcode)
curl_multi_assign =
  RIP.unsafePerformIO hs_bindgen_6d520cab14803e56

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_get_handles@
foreign import ccall unsafe "hs_bindgen_7e37fafb51c94c65" hs_bindgen_7e37fafb51c94c65_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_get_handles@
hs_bindgen_7e37fafb51c94c65 :: IO (RIP.FunPtr (RIP.Ptr CURLM -> IO (RIP.Ptr (RIP.Ptr Generated.Curl.Curl.CURL))))
hs_bindgen_7e37fafb51c94c65 =
  RIP.fromFFIType hs_bindgen_7e37fafb51c94c65_base

{-# NOINLINE curl_multi_get_handles #-}
{-| __C declaration:__ @curl_multi_get_handles@

    __defined at:__ @multi.h 453:20@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_get_handles :: RIP.FunPtr (RIP.Ptr CURLM -> IO (RIP.Ptr (RIP.Ptr Generated.Curl.Curl.CURL)))
curl_multi_get_handles =
  RIP.unsafePerformIO hs_bindgen_7e37fafb51c94c65

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_get_offt@
foreign import ccall unsafe "hs_bindgen_228ce3b7b66e47a3" hs_bindgen_228ce3b7b66e47a3_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_get_offt@
hs_bindgen_228ce3b7b66e47a3 :: IO (RIP.FunPtr (RIP.Ptr CURLM -> CURLMinfo_offt -> RIP.Ptr Generated.Curl.Curl.Curl_off_t -> IO CURLMcode))
hs_bindgen_228ce3b7b66e47a3 =
  RIP.fromFFIType hs_bindgen_228ce3b7b66e47a3_base

{-# NOINLINE curl_multi_get_offt #-}
{-| __C declaration:__ @curl_multi_get_offt@

    __defined at:__ @multi.h 482:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_get_offt :: RIP.FunPtr (RIP.Ptr CURLM -> CURLMinfo_offt -> RIP.Ptr Generated.Curl.Curl.Curl_off_t -> IO CURLMcode)
curl_multi_get_offt =
  RIP.unsafePerformIO hs_bindgen_228ce3b7b66e47a3

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_pushheader_bynum@
foreign import ccall unsafe "hs_bindgen_284d41b4ca90f30e" hs_bindgen_284d41b4ca90f30e_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_pushheader_bynum@
hs_bindgen_284d41b4ca90f30e :: IO (RIP.FunPtr (RIP.Ptr Curl_pushheaders -> HsBindgen.Runtime.LibC.CSize -> IO (RIP.Ptr RIP.CChar)))
hs_bindgen_284d41b4ca90f30e =
  RIP.fromFFIType hs_bindgen_284d41b4ca90f30e_base

{-# NOINLINE curl_pushheader_bynum #-}
{-| __C declaration:__ @curl_pushheader_bynum@

    __defined at:__ @multi.h 501:19@

    __exported by:__ @curl\/curl.h@
-}
curl_pushheader_bynum :: RIP.FunPtr (RIP.Ptr Curl_pushheaders -> HsBindgen.Runtime.LibC.CSize -> IO (RIP.Ptr RIP.CChar))
curl_pushheader_bynum =
  RIP.unsafePerformIO hs_bindgen_284d41b4ca90f30e

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_pushheader_byname@
foreign import ccall unsafe "hs_bindgen_abb1b41f348671c4" hs_bindgen_abb1b41f348671c4_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_pushheader_byname@
hs_bindgen_abb1b41f348671c4 :: IO (RIP.FunPtr (RIP.Ptr Curl_pushheaders -> PtrConst.PtrConst RIP.CChar -> IO (RIP.Ptr RIP.CChar)))
hs_bindgen_abb1b41f348671c4 =
  RIP.fromFFIType hs_bindgen_abb1b41f348671c4_base

{-# NOINLINE curl_pushheader_byname #-}
{-| __C declaration:__ @curl_pushheader_byname@

    __defined at:__ @multi.h 503:19@

    __exported by:__ @curl\/curl.h@
-}
curl_pushheader_byname :: RIP.FunPtr (RIP.Ptr Curl_pushheaders -> PtrConst.PtrConst RIP.CChar -> IO (RIP.Ptr RIP.CChar))
curl_pushheader_byname =
  RIP.unsafePerformIO hs_bindgen_abb1b41f348671c4

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_waitfds@
foreign import ccall unsafe "hs_bindgen_5163188510dad346" hs_bindgen_5163188510dad346_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_waitfds@
hs_bindgen_5163188510dad346 :: IO (RIP.FunPtr (RIP.Ptr CURLM -> RIP.Ptr Curl_waitfd -> RIP.CUInt -> RIP.Ptr RIP.CUInt -> IO CURLMcode))
hs_bindgen_5163188510dad346 =
  RIP.fromFFIType hs_bindgen_5163188510dad346_base

{-# NOINLINE curl_multi_waitfds #-}
{-| __C declaration:__ @curl_multi_waitfds@

    __defined at:__ @multi.h 521:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_waitfds :: RIP.FunPtr (RIP.Ptr CURLM -> RIP.Ptr Curl_waitfd -> RIP.CUInt -> RIP.Ptr RIP.CUInt -> IO CURLMcode)
curl_multi_waitfds =
  RIP.unsafePerformIO hs_bindgen_5163188510dad346

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_notify_disable@
foreign import ccall unsafe "hs_bindgen_8a386f6b66c7aaba" hs_bindgen_8a386f6b66c7aaba_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_notify_disable@
hs_bindgen_8a386f6b66c7aaba :: IO (RIP.FunPtr (RIP.Ptr CURLM -> RIP.CUInt -> IO CURLMcode))
hs_bindgen_8a386f6b66c7aaba =
  RIP.fromFFIType hs_bindgen_8a386f6b66c7aaba_base

{-# NOINLINE curl_multi_notify_disable #-}
{-| __C declaration:__ @curl_multi_notify_disable@

    __defined at:__ @multi.h 540:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_notify_disable :: RIP.FunPtr (RIP.Ptr CURLM -> RIP.CUInt -> IO CURLMcode)
curl_multi_notify_disable =
  RIP.unsafePerformIO hs_bindgen_8a386f6b66c7aaba

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_notify_enable@
foreign import ccall unsafe "hs_bindgen_b3a9c21c8b4178ba" hs_bindgen_b3a9c21c8b4178ba_base ::
     IO (RIP.FunPtr RIP.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_notify_enable@
hs_bindgen_b3a9c21c8b4178ba :: IO (RIP.FunPtr (RIP.Ptr CURLM -> RIP.CUInt -> IO CURLMcode))
hs_bindgen_b3a9c21c8b4178ba =
  RIP.fromFFIType hs_bindgen_b3a9c21c8b4178ba_base

{-# NOINLINE curl_multi_notify_enable #-}
{-| __C declaration:__ @curl_multi_notify_enable@

    __defined at:__ @multi.h 543:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_notify_enable :: RIP.FunPtr (RIP.Ptr CURLM -> RIP.CUInt -> IO CURLMcode)
curl_multi_notify_enable =
  RIP.unsafePerformIO hs_bindgen_b3a9c21c8b4178ba
