{-# LANGUAGE ForeignFunctionInterface #-}
{-# LANGUAGE NoImplicitPrelude #-}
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

import qualified Curl.Bindings.LibC
import qualified Generated.Curl.Curl
import qualified HsBindgen.Runtime.IncompleteArray as IA
import qualified HsBindgen.Runtime.IsArray as IsA
import qualified HsBindgen.Runtime.LibC
import qualified HsBindgen.Runtime.PtrConst as PtrConst
import qualified HsBindgen.Runtime.Support as BG
import qualified HsBindgen.Runtime.Support.CAPI
import Generated.Curl.Multi
import Prelude (IO, fmap)

$(HsBindgen.Runtime.Support.CAPI.addCSource (HsBindgen.Runtime.Support.CAPI.unlines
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
     IO (BG.FunPtr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_init@
hs_bindgen_588e23ddafe2460c :: IO (BG.FunPtr (IO (BG.Ptr CURLM)))
hs_bindgen_588e23ddafe2460c =
  fmap BG.fromFFIType hs_bindgen_588e23ddafe2460c_base

{-# NOINLINE curl_multi_init #-}
{-| __C declaration:__ @curl_multi_init@

    __defined at:__ @multi.h 126:20@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_init :: BG.FunPtr (IO (BG.Ptr CURLM))
curl_multi_init =
  BG.unsafePerformIO hs_bindgen_588e23ddafe2460c

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_add_handle@
foreign import ccall unsafe "hs_bindgen_567745e4dea6efd5" hs_bindgen_567745e4dea6efd5_base ::
     IO (BG.FunPtr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_add_handle@
hs_bindgen_567745e4dea6efd5 :: IO (BG.FunPtr (BG.Ptr CURLM -> BG.Ptr Generated.Curl.Curl.CURL -> IO CURLMcode))
hs_bindgen_567745e4dea6efd5 =
  fmap BG.fromFFIType hs_bindgen_567745e4dea6efd5_base

{-# NOINLINE curl_multi_add_handle #-}
{-| __C declaration:__ @curl_multi_add_handle@

    __defined at:__ @multi.h 135:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_add_handle :: BG.FunPtr (BG.Ptr CURLM -> BG.Ptr Generated.Curl.Curl.CURL -> IO CURLMcode)
curl_multi_add_handle =
  BG.unsafePerformIO hs_bindgen_567745e4dea6efd5

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_remove_handle@
foreign import ccall unsafe "hs_bindgen_dfd62d16f78ccf45" hs_bindgen_dfd62d16f78ccf45_base ::
     IO (BG.FunPtr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_remove_handle@
hs_bindgen_dfd62d16f78ccf45 :: IO (BG.FunPtr (BG.Ptr CURLM -> BG.Ptr Generated.Curl.Curl.CURL -> IO CURLMcode))
hs_bindgen_dfd62d16f78ccf45 =
  fmap BG.fromFFIType hs_bindgen_dfd62d16f78ccf45_base

{-# NOINLINE curl_multi_remove_handle #-}
{-| __C declaration:__ @curl_multi_remove_handle@

    __defined at:__ @multi.h 145:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_remove_handle :: BG.FunPtr (BG.Ptr CURLM -> BG.Ptr Generated.Curl.Curl.CURL -> IO CURLMcode)
curl_multi_remove_handle =
  BG.unsafePerformIO hs_bindgen_dfd62d16f78ccf45

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_fdset@
foreign import ccall unsafe "hs_bindgen_cac6cccb3012d05b" hs_bindgen_cac6cccb3012d05b_base ::
     IO (BG.FunPtr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_fdset@
hs_bindgen_cac6cccb3012d05b :: IO (BG.FunPtr (BG.Ptr CURLM -> BG.Ptr Curl.Bindings.LibC.Fd_set -> BG.Ptr Curl.Bindings.LibC.Fd_set -> BG.Ptr Curl.Bindings.LibC.Fd_set -> BG.Ptr BG.CInt -> IO CURLMcode))
hs_bindgen_cac6cccb3012d05b =
  fmap BG.fromFFIType hs_bindgen_cac6cccb3012d05b_base

{-# NOINLINE curl_multi_fdset #-}
{-| __C declaration:__ @curl_multi_fdset@

    __defined at:__ @multi.h 157:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_fdset :: BG.FunPtr (BG.Ptr CURLM -> BG.Ptr Curl.Bindings.LibC.Fd_set -> BG.Ptr Curl.Bindings.LibC.Fd_set -> BG.Ptr Curl.Bindings.LibC.Fd_set -> BG.Ptr BG.CInt -> IO CURLMcode)
curl_multi_fdset =
  BG.unsafePerformIO hs_bindgen_cac6cccb3012d05b

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_wait@
foreign import ccall unsafe "hs_bindgen_81aa976f67244fb1" hs_bindgen_81aa976f67244fb1_base ::
     IO (BG.FunPtr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_wait@
hs_bindgen_81aa976f67244fb1 :: IO (BG.FunPtr (BG.Ptr CURLM -> BG.Ptr (IsA.Elem (IA.IncompleteArray Curl_waitfd)) -> BG.CUInt -> BG.CInt -> BG.Ptr BG.CInt -> IO CURLMcode))
hs_bindgen_81aa976f67244fb1 =
  fmap BG.fromFFIType hs_bindgen_81aa976f67244fb1_base

{-# NOINLINE curl_multi_wait #-}
{-| __C declaration:__ @curl_multi_wait@

    __defined at:__ @multi.h 171:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_wait :: BG.FunPtr (BG.Ptr CURLM -> BG.Ptr (IsA.Elem (IA.IncompleteArray Curl_waitfd)) -> BG.CUInt -> BG.CInt -> BG.Ptr BG.CInt -> IO CURLMcode)
curl_multi_wait =
  BG.unsafePerformIO hs_bindgen_81aa976f67244fb1

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_poll@
foreign import ccall unsafe "hs_bindgen_03230a33811d6e16" hs_bindgen_03230a33811d6e16_base ::
     IO (BG.FunPtr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_poll@
hs_bindgen_03230a33811d6e16 :: IO (BG.FunPtr (BG.Ptr CURLM -> BG.Ptr (IsA.Elem (IA.IncompleteArray Curl_waitfd)) -> BG.CUInt -> BG.CInt -> BG.Ptr BG.CInt -> IO CURLMcode))
hs_bindgen_03230a33811d6e16 =
  fmap BG.fromFFIType hs_bindgen_03230a33811d6e16_base

{-# NOINLINE curl_multi_poll #-}
{-| __C declaration:__ @curl_multi_poll@

    __defined at:__ @multi.h 185:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_poll :: BG.FunPtr (BG.Ptr CURLM -> BG.Ptr (IsA.Elem (IA.IncompleteArray Curl_waitfd)) -> BG.CUInt -> BG.CInt -> BG.Ptr BG.CInt -> IO CURLMcode)
curl_multi_poll =
  BG.unsafePerformIO hs_bindgen_03230a33811d6e16

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_wakeup@
foreign import ccall unsafe "hs_bindgen_e4d29370cd7115c9" hs_bindgen_e4d29370cd7115c9_base ::
     IO (BG.FunPtr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_wakeup@
hs_bindgen_e4d29370cd7115c9 :: IO (BG.FunPtr (BG.Ptr CURLM -> IO CURLMcode))
hs_bindgen_e4d29370cd7115c9 =
  fmap BG.fromFFIType hs_bindgen_e4d29370cd7115c9_base

{-# NOINLINE curl_multi_wakeup #-}
{-| __C declaration:__ @curl_multi_wakeup@

    __defined at:__ @multi.h 198:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_wakeup :: BG.FunPtr (BG.Ptr CURLM -> IO CURLMcode)
curl_multi_wakeup =
  BG.unsafePerformIO hs_bindgen_e4d29370cd7115c9

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_perform@
foreign import ccall unsafe "hs_bindgen_178858de89968f67" hs_bindgen_178858de89968f67_base ::
     IO (BG.FunPtr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_perform@
hs_bindgen_178858de89968f67 :: IO (BG.FunPtr (BG.Ptr CURLM -> BG.Ptr BG.CInt -> IO CURLMcode))
hs_bindgen_178858de89968f67 =
  fmap BG.fromFFIType hs_bindgen_178858de89968f67_base

{-# NOINLINE curl_multi_perform #-}
{-| __C declaration:__ @curl_multi_perform@

    __defined at:__ @multi.h 216:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_perform :: BG.FunPtr (BG.Ptr CURLM -> BG.Ptr BG.CInt -> IO CURLMcode)
curl_multi_perform =
  BG.unsafePerformIO hs_bindgen_178858de89968f67

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_cleanup@
foreign import ccall unsafe "hs_bindgen_f6ea2a6a477969c1" hs_bindgen_f6ea2a6a477969c1_base ::
     IO (BG.FunPtr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_cleanup@
hs_bindgen_f6ea2a6a477969c1 :: IO (BG.FunPtr (BG.Ptr CURLM -> IO CURLMcode))
hs_bindgen_f6ea2a6a477969c1 =
  fmap BG.fromFFIType hs_bindgen_f6ea2a6a477969c1_base

{-# NOINLINE curl_multi_cleanup #-}
{-| __C declaration:__ @curl_multi_cleanup@

    __defined at:__ @multi.h 229:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_cleanup :: BG.FunPtr (BG.Ptr CURLM -> IO CURLMcode)
curl_multi_cleanup =
  BG.unsafePerformIO hs_bindgen_f6ea2a6a477969c1

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_info_read@
foreign import ccall unsafe "hs_bindgen_7e1d39f50dd17930" hs_bindgen_7e1d39f50dd17930_base ::
     IO (BG.FunPtr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_info_read@
hs_bindgen_7e1d39f50dd17930 :: IO (BG.FunPtr (BG.Ptr CURLM -> BG.Ptr BG.CInt -> IO (BG.Ptr CURLMsg)))
hs_bindgen_7e1d39f50dd17930 =
  fmap BG.fromFFIType hs_bindgen_7e1d39f50dd17930_base

{-# NOINLINE curl_multi_info_read #-}
{-| __C declaration:__ @curl_multi_info_read@

    __defined at:__ @multi.h 259:22@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_info_read :: BG.FunPtr (BG.Ptr CURLM -> BG.Ptr BG.CInt -> IO (BG.Ptr CURLMsg))
curl_multi_info_read =
  BG.unsafePerformIO hs_bindgen_7e1d39f50dd17930

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_strerror@
foreign import ccall unsafe "hs_bindgen_00b8d1cd60727e44" hs_bindgen_00b8d1cd60727e44_base ::
     IO (BG.FunPtr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_strerror@
hs_bindgen_00b8d1cd60727e44 :: IO (BG.FunPtr (CURLMcode -> IO (PtrConst.PtrConst BG.CChar)))
hs_bindgen_00b8d1cd60727e44 =
  fmap BG.fromFFIType hs_bindgen_00b8d1cd60727e44_base

{-# NOINLINE curl_multi_strerror #-}
{-| __C declaration:__ @curl_multi_strerror@

    __defined at:__ @multi.h 271:25@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_strerror :: BG.FunPtr (CURLMcode -> IO (PtrConst.PtrConst BG.CChar))
curl_multi_strerror =
  BG.unsafePerformIO hs_bindgen_00b8d1cd60727e44

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_socket_action@
foreign import ccall unsafe "hs_bindgen_f505e02a56c56465" hs_bindgen_f505e02a56c56465_base ::
     IO (BG.FunPtr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_socket_action@
hs_bindgen_f505e02a56c56465 :: IO (BG.FunPtr (BG.Ptr CURLM -> Generated.Curl.Curl.Curl_socket_t -> BG.CInt -> BG.Ptr BG.CInt -> IO CURLMcode))
hs_bindgen_f505e02a56c56465 =
  fmap BG.fromFFIType hs_bindgen_f505e02a56c56465_base

{-# NOINLINE curl_multi_socket_action #-}
{-| __C declaration:__ @curl_multi_socket_action@

    __defined at:__ @multi.h 319:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_socket_action :: BG.FunPtr (BG.Ptr CURLM -> Generated.Curl.Curl.Curl_socket_t -> BG.CInt -> BG.Ptr BG.CInt -> IO CURLMcode)
curl_multi_socket_action =
  BG.unsafePerformIO hs_bindgen_f505e02a56c56465

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_timeout@
foreign import ccall unsafe "hs_bindgen_62e9e3abaafeb437" hs_bindgen_62e9e3abaafeb437_base ::
     IO (BG.FunPtr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_timeout@
hs_bindgen_62e9e3abaafeb437 :: IO (BG.FunPtr (BG.Ptr CURLM -> BG.Ptr BG.CLong -> IO CURLMcode))
hs_bindgen_62e9e3abaafeb437 =
  fmap BG.fromFFIType hs_bindgen_62e9e3abaafeb437_base

{-# NOINLINE curl_multi_timeout #-}
{-| __C declaration:__ @curl_multi_timeout@

    __defined at:__ @multi.h 343:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_timeout :: BG.FunPtr (BG.Ptr CURLM -> BG.Ptr BG.CLong -> IO CURLMcode)
curl_multi_timeout =
  BG.unsafePerformIO hs_bindgen_62e9e3abaafeb437

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_assign@
foreign import ccall unsafe "hs_bindgen_6d520cab14803e56" hs_bindgen_6d520cab14803e56_base ::
     IO (BG.FunPtr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_assign@
hs_bindgen_6d520cab14803e56 :: IO (BG.FunPtr (BG.Ptr CURLM -> Generated.Curl.Curl.Curl_socket_t -> BG.Ptr BG.Void -> IO CURLMcode))
hs_bindgen_6d520cab14803e56 =
  fmap BG.fromFFIType hs_bindgen_6d520cab14803e56_base

{-# NOINLINE curl_multi_assign #-}
{-| __C declaration:__ @curl_multi_assign@

    __defined at:__ @multi.h 440:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_assign :: BG.FunPtr (BG.Ptr CURLM -> Generated.Curl.Curl.Curl_socket_t -> BG.Ptr BG.Void -> IO CURLMcode)
curl_multi_assign =
  BG.unsafePerformIO hs_bindgen_6d520cab14803e56

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_get_handles@
foreign import ccall unsafe "hs_bindgen_7e37fafb51c94c65" hs_bindgen_7e37fafb51c94c65_base ::
     IO (BG.FunPtr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_get_handles@
hs_bindgen_7e37fafb51c94c65 :: IO (BG.FunPtr (BG.Ptr CURLM -> IO (BG.Ptr (BG.Ptr Generated.Curl.Curl.CURL))))
hs_bindgen_7e37fafb51c94c65 =
  fmap BG.fromFFIType hs_bindgen_7e37fafb51c94c65_base

{-# NOINLINE curl_multi_get_handles #-}
{-| __C declaration:__ @curl_multi_get_handles@

    __defined at:__ @multi.h 453:20@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_get_handles :: BG.FunPtr (BG.Ptr CURLM -> IO (BG.Ptr (BG.Ptr Generated.Curl.Curl.CURL)))
curl_multi_get_handles =
  BG.unsafePerformIO hs_bindgen_7e37fafb51c94c65

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_get_offt@
foreign import ccall unsafe "hs_bindgen_228ce3b7b66e47a3" hs_bindgen_228ce3b7b66e47a3_base ::
     IO (BG.FunPtr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_get_offt@
hs_bindgen_228ce3b7b66e47a3 :: IO (BG.FunPtr (BG.Ptr CURLM -> CURLMinfo_offt -> BG.Ptr Generated.Curl.Curl.Curl_off_t -> IO CURLMcode))
hs_bindgen_228ce3b7b66e47a3 =
  fmap BG.fromFFIType hs_bindgen_228ce3b7b66e47a3_base

{-# NOINLINE curl_multi_get_offt #-}
{-| __C declaration:__ @curl_multi_get_offt@

    __defined at:__ @multi.h 482:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_get_offt :: BG.FunPtr (BG.Ptr CURLM -> CURLMinfo_offt -> BG.Ptr Generated.Curl.Curl.Curl_off_t -> IO CURLMcode)
curl_multi_get_offt =
  BG.unsafePerformIO hs_bindgen_228ce3b7b66e47a3

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_pushheader_bynum@
foreign import ccall unsafe "hs_bindgen_284d41b4ca90f30e" hs_bindgen_284d41b4ca90f30e_base ::
     IO (BG.FunPtr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_pushheader_bynum@
hs_bindgen_284d41b4ca90f30e :: IO (BG.FunPtr (BG.Ptr Curl_pushheaders -> HsBindgen.Runtime.LibC.CSize -> IO (BG.Ptr BG.CChar)))
hs_bindgen_284d41b4ca90f30e =
  fmap BG.fromFFIType hs_bindgen_284d41b4ca90f30e_base

{-# NOINLINE curl_pushheader_bynum #-}
{-| __C declaration:__ @curl_pushheader_bynum@

    __defined at:__ @multi.h 501:19@

    __exported by:__ @curl\/curl.h@
-}
curl_pushheader_bynum :: BG.FunPtr (BG.Ptr Curl_pushheaders -> HsBindgen.Runtime.LibC.CSize -> IO (BG.Ptr BG.CChar))
curl_pushheader_bynum =
  BG.unsafePerformIO hs_bindgen_284d41b4ca90f30e

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_pushheader_byname@
foreign import ccall unsafe "hs_bindgen_abb1b41f348671c4" hs_bindgen_abb1b41f348671c4_base ::
     IO (BG.FunPtr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_pushheader_byname@
hs_bindgen_abb1b41f348671c4 :: IO (BG.FunPtr (BG.Ptr Curl_pushheaders -> PtrConst.PtrConst BG.CChar -> IO (BG.Ptr BG.CChar)))
hs_bindgen_abb1b41f348671c4 =
  fmap BG.fromFFIType hs_bindgen_abb1b41f348671c4_base

{-# NOINLINE curl_pushheader_byname #-}
{-| __C declaration:__ @curl_pushheader_byname@

    __defined at:__ @multi.h 503:19@

    __exported by:__ @curl\/curl.h@
-}
curl_pushheader_byname :: BG.FunPtr (BG.Ptr Curl_pushheaders -> PtrConst.PtrConst BG.CChar -> IO (BG.Ptr BG.CChar))
curl_pushheader_byname =
  BG.unsafePerformIO hs_bindgen_abb1b41f348671c4

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_waitfds@
foreign import ccall unsafe "hs_bindgen_5163188510dad346" hs_bindgen_5163188510dad346_base ::
     IO (BG.FunPtr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_waitfds@
hs_bindgen_5163188510dad346 :: IO (BG.FunPtr (BG.Ptr CURLM -> BG.Ptr Curl_waitfd -> BG.CUInt -> BG.Ptr BG.CUInt -> IO CURLMcode))
hs_bindgen_5163188510dad346 =
  fmap BG.fromFFIType hs_bindgen_5163188510dad346_base

{-# NOINLINE curl_multi_waitfds #-}
{-| __C declaration:__ @curl_multi_waitfds@

    __defined at:__ @multi.h 521:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_waitfds :: BG.FunPtr (BG.Ptr CURLM -> BG.Ptr Curl_waitfd -> BG.CUInt -> BG.Ptr BG.CUInt -> IO CURLMcode)
curl_multi_waitfds =
  BG.unsafePerformIO hs_bindgen_5163188510dad346

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_notify_disable@
foreign import ccall unsafe "hs_bindgen_8a386f6b66c7aaba" hs_bindgen_8a386f6b66c7aaba_base ::
     IO (BG.FunPtr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_notify_disable@
hs_bindgen_8a386f6b66c7aaba :: IO (BG.FunPtr (BG.Ptr CURLM -> BG.CUInt -> IO CURLMcode))
hs_bindgen_8a386f6b66c7aaba =
  fmap BG.fromFFIType hs_bindgen_8a386f6b66c7aaba_base

{-# NOINLINE curl_multi_notify_disable #-}
{-| __C declaration:__ @curl_multi_notify_disable@

    __defined at:__ @multi.h 540:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_notify_disable :: BG.FunPtr (BG.Ptr CURLM -> BG.CUInt -> IO CURLMcode)
curl_multi_notify_disable =
  BG.unsafePerformIO hs_bindgen_8a386f6b66c7aaba

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_notify_enable@
foreign import ccall unsafe "hs_bindgen_b3a9c21c8b4178ba" hs_bindgen_b3a9c21c8b4178ba_base ::
     IO (BG.FunPtr BG.Void)

-- __unique:__ @org_libcurlbindgen_curl_Generated.Curl.Multi_get_curl_multi_notify_enable@
hs_bindgen_b3a9c21c8b4178ba :: IO (BG.FunPtr (BG.Ptr CURLM -> BG.CUInt -> IO CURLMcode))
hs_bindgen_b3a9c21c8b4178ba =
  fmap BG.fromFFIType hs_bindgen_b3a9c21c8b4178ba_base

{-# NOINLINE curl_multi_notify_enable #-}
{-| __C declaration:__ @curl_multi_notify_enable@

    __defined at:__ @multi.h 543:23@

    __exported by:__ @curl\/curl.h@
-}
curl_multi_notify_enable :: BG.FunPtr (BG.Ptr CURLM -> BG.CUInt -> IO CURLMcode)
curl_multi_notify_enable =
  BG.unsafePerformIO hs_bindgen_b3a9c21c8b4178ba
