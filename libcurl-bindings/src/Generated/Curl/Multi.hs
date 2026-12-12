{-# LANGUAGE DataKinds #-}
{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DerivingVia #-}
{-# LANGUAGE EmptyDataDecls #-}
{-# LANGUAGE ExplicitForAll #-}
{-# LANGUAGE FlexibleContexts #-}
{-# LANGUAGE FlexibleInstances #-}
{-# LANGUAGE ForeignFunctionInterface #-}
{-# LANGUAGE GeneralizedNewtypeDeriving #-}
{-# LANGUAGE MagicHash #-}
{-# LANGUAGE MultiParamTypeClasses #-}
{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE PatternSynonyms #-}
{-# LANGUAGE StandaloneDeriving #-}
{-# LANGUAGE TypeApplications #-}
{-# LANGUAGE TypeFamilies #-}
{-# LANGUAGE TypeOperators #-}
{-# LANGUAGE UnboxedTuples #-}
{-# LANGUAGE UndecidableInstances #-}

module Generated.Curl.Multi
    ( Generated.Curl.Multi.C__Fd_mask(..)
    , Generated.Curl.Multi.Fd_set(..)
    , Generated.Curl.Multi.cURL_SOCKET_BAD
    , Generated.Curl.Multi.CURLM
    , Generated.Curl.Multi.CURLMcode(..)
    , pattern Generated.Curl.Multi.CURLM_CALL_MULTI_PERFORM
    , pattern Generated.Curl.Multi.CURLM_OK
    , pattern Generated.Curl.Multi.CURLM_BAD_HANDLE
    , pattern Generated.Curl.Multi.CURLM_BAD_EASY_HANDLE
    , pattern Generated.Curl.Multi.CURLM_OUT_OF_MEMORY
    , pattern Generated.Curl.Multi.CURLM_INTERNAL_ERROR
    , pattern Generated.Curl.Multi.CURLM_BAD_SOCKET
    , pattern Generated.Curl.Multi.CURLM_UNKNOWN_OPTION
    , pattern Generated.Curl.Multi.CURLM_ADDED_ALREADY
    , pattern Generated.Curl.Multi.CURLM_RECURSIVE_API_CALL
    , pattern Generated.Curl.Multi.CURLM_WAKEUP_FAILURE
    , pattern Generated.Curl.Multi.CURLM_BAD_FUNCTION_ARGUMENT
    , pattern Generated.Curl.Multi.CURLM_ABORTED_BY_CALLBACK
    , pattern Generated.Curl.Multi.CURLM_UNRECOVERABLE_POLL
    , pattern Generated.Curl.Multi.CURLM_LAST
    , Generated.Curl.Multi.cURLPIPE_NOTHING
    , Generated.Curl.Multi.cURLPIPE_HTTP1
    , Generated.Curl.Multi.cURLPIPE_MULTIPLEX
    , Generated.Curl.Multi.CURLMSG(..)
    , pattern Generated.Curl.Multi.CURLMSG_NONE
    , pattern Generated.Curl.Multi.CURLMSG_DONE
    , pattern Generated.Curl.Multi.CURLMSG_LAST
    , Generated.Curl.Multi.CURLMsg_data(..)
    , Generated.Curl.Multi.CURLMsg(..)
    , Generated.Curl.Multi.cURL_WAIT_POLLIN
    , Generated.Curl.Multi.cURL_WAIT_POLLPRI
    , Generated.Curl.Multi.cURL_WAIT_POLLOUT
    , Generated.Curl.Multi.Curl_waitfd(..)
    , Generated.Curl.Multi.cURL_POLL_NONE
    , Generated.Curl.Multi.cURL_POLL_IN
    , Generated.Curl.Multi.cURL_POLL_OUT
    , Generated.Curl.Multi.cURL_POLL_INOUT
    , Generated.Curl.Multi.cURL_POLL_REMOVE
    , Generated.Curl.Multi.cURL_SOCKET_TIMEOUT
    , Generated.Curl.Multi.cURL_CSELECT_IN
    , Generated.Curl.Multi.cURL_CSELECT_OUT
    , Generated.Curl.Multi.cURL_CSELECT_ERR
    , Generated.Curl.Multi.Curl_socket_callback_Aux(..)
    , Generated.Curl.Multi.Curl_socket_callback(..)
    , Generated.Curl.Multi.Curl_multi_timer_callback_Aux(..)
    , Generated.Curl.Multi.Curl_multi_timer_callback(..)
    , Generated.Curl.Multi.CURLMoption(..)
    , pattern Generated.Curl.Multi.CURLMOPT_SOCKETFUNCTION
    , pattern Generated.Curl.Multi.CURLMOPT_SOCKETDATA
    , pattern Generated.Curl.Multi.CURLMOPT_PIPELINING
    , pattern Generated.Curl.Multi.CURLMOPT_TIMERFUNCTION
    , pattern Generated.Curl.Multi.CURLMOPT_TIMERDATA
    , pattern Generated.Curl.Multi.CURLMOPT_MAXCONNECTS
    , pattern Generated.Curl.Multi.CURLMOPT_MAX_HOST_CONNECTIONS
    , pattern Generated.Curl.Multi.CURLMOPT_MAX_PIPELINE_LENGTH
    , pattern Generated.Curl.Multi.CURLMOPT_CONTENT_LENGTH_PENALTY_SIZE
    , pattern Generated.Curl.Multi.CURLMOPT_CHUNK_LENGTH_PENALTY_SIZE
    , pattern Generated.Curl.Multi.CURLMOPT_PIPELINING_SITE_BL
    , pattern Generated.Curl.Multi.CURLMOPT_PIPELINING_SERVER_BL
    , pattern Generated.Curl.Multi.CURLMOPT_MAX_TOTAL_CONNECTIONS
    , pattern Generated.Curl.Multi.CURLMOPT_PUSHFUNCTION
    , pattern Generated.Curl.Multi.CURLMOPT_PUSHDATA
    , pattern Generated.Curl.Multi.CURLMOPT_MAX_CONCURRENT_STREAMS
    , pattern Generated.Curl.Multi.CURLMOPT_NETWORK_CHANGED
    , pattern Generated.Curl.Multi.CURLMOPT_NOTIFYFUNCTION
    , pattern Generated.Curl.Multi.CURLMOPT_NOTIFYDATA
    , pattern Generated.Curl.Multi.CURLMOPT_LASTENTRY
    , Generated.Curl.Multi.cURLMNWC_CLEAR_CONNS
    , Generated.Curl.Multi.cURLMNWC_CLEAR_DNS
    , Generated.Curl.Multi.CURLMinfo_offt(..)
    , pattern Generated.Curl.Multi.CURLMINFO_NONE
    , pattern Generated.Curl.Multi.CURLMINFO_XFERS_CURRENT
    , pattern Generated.Curl.Multi.CURLMINFO_XFERS_RUNNING
    , pattern Generated.Curl.Multi.CURLMINFO_XFERS_PENDING
    , pattern Generated.Curl.Multi.CURLMINFO_XFERS_DONE
    , pattern Generated.Curl.Multi.CURLMINFO_XFERS_ADDED
    , pattern Generated.Curl.Multi.CURLMINFO_LASTENTRY
    , Generated.Curl.Multi.cURL_PUSH_OK
    , Generated.Curl.Multi.cURL_PUSH_DENY
    , Generated.Curl.Multi.cURL_PUSH_ERROROUT
    , Generated.Curl.Multi.Curl_pushheaders
    , Generated.Curl.Multi.Curl_push_callback_Aux(..)
    , Generated.Curl.Multi.Curl_push_callback(..)
    , Generated.Curl.Multi.cURLMNOTIFY_INFO_READ
    , Generated.Curl.Multi.cURLMNOTIFY_EASY_DONE
    , Generated.Curl.Multi.Curl_notify_callback_Aux(..)
    , Generated.Curl.Multi.Curl_notify_callback(..)
    )
  where

import qualified C.Expr.HostPlatform
import qualified Generated.Curl.Curl
import qualified HsBindgen.Runtime.CEnum as CEnum
import qualified HsBindgen.Runtime.ConstantArray as CA
import qualified HsBindgen.Runtime.HasCField as HasCField
import qualified HsBindgen.Runtime.LibC
import qualified HsBindgen.Runtime.Marshal as Marshal
import qualified HsBindgen.Runtime.Struct as Struct
import qualified HsBindgen.Runtime.Support
import qualified HsBindgen.Runtime.Support as BG
import qualified HsBindgen.Runtime.Support.CompatHasField as BG.CompatHasField
import qualified HsBindgen.Runtime.Union as Union
import Prelude ((<*>), (>>), Bounded, Enum, Eq, IO, Int, Integral, Num, Ord, Read, Real, Show, fmap, pure, type (~))

{-| __C declaration:__ @__fd_mask@

    __defined at:__ @sys\/select.h 49:18@

    __exported by:__ @curl\/curl.h@
-}
newtype C__Fd_mask = C__Fd_mask
  { unwrapC__Fd_mask :: BG.CLong
  }
  deriving stock (Eq, BG.Generic, Ord, Read, Show)
  deriving newtype
    ( BG.Bitfield
    , BG.Bits
    , Bounded
    , Enum
    , BG.FiniteBits
    , BG.HasFFIType
    , Integral
    , BG.Ix
    , Num
    , BG.Prim
    , Marshal.ReadRaw
    , Real
    , Marshal.StaticSize
    , BG.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ BG.CLong
         ) => BG.CompatHasField.HasField "unwrapC__Fd_mask" C__Fd_mask ty where

  hasField =
    \x0 ->
      ( \y1 -> C__Fd_mask {unwrapC__Fd_mask = y1}
      , BG.getField @"unwrapC__Fd_mask" x0
      )

instance ( ty ~ BG.CLong
         ) => BG.HasField "unwrapC__Fd_mask" (BG.Ptr C__Fd_mask) (BG.Ptr ty) where

  getField =
    HasCField.fromPtr (BG.Proxy @"unwrapC__Fd_mask")

instance HasCField.HasCField C__Fd_mask "unwrapC__Fd_mask" where

  type CFieldType C__Fd_mask "unwrapC__Fd_mask" =
    BG.CLong

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @struct fd_set@

    __defined at:__ @sys\/select.h 59:9@

    __exported by:__ @curl\/curl.h@
-}
data Fd_set = Fd_set
  { fd_set___fds_bits :: CA.ConstantArray 16 C__Fd_mask
    {- ^ __C declaration:__ @__fds_bits@

         __defined at:__ @sys\/select.h 67:15@

         __exported by:__ @curl\/curl.h@
    -}
  }
  deriving stock (Eq, BG.Generic, Show)

instance Marshal.StaticSize Fd_set where

  staticSizeOf = \_ -> (128 :: Int)

  staticAlignment = \_ -> (8 :: Int)

instance Marshal.ReadRaw Fd_set where

  readRaw =
    \ptr0 ->
          pure Fd_set
      <*> HasCField.readRaw (BG.Proxy @"fd_set___fds_bits") ptr0

instance Marshal.WriteRaw Fd_set where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Fd_set fd_set___fds_bits2 ->
            HasCField.writeRaw (BG.Proxy @"fd_set___fds_bits") ptr0 fd_set___fds_bits2

deriving via Marshal.EquivStorable Fd_set instance BG.Storable Fd_set

deriving via Struct.IsStructViaReadRaw Fd_set instance Struct.IsStruct Fd_set

{-| __C declaration:__ @__fds_bits@

    __defined at:__ @sys\/select.h 67:15@

    __exported by:__ @curl\/curl.h@
-}
instance ( ty ~ CA.ConstantArray 16 C__Fd_mask
         ) => BG.CompatHasField.HasField "fd_set___fds_bits" Fd_set ty where

  hasField =
    \x0 ->
      (\y1 ->
         Fd_set {fd_set___fds_bits = y1}, BG.getField @"fd_set___fds_bits" x0)

instance ( ty ~ CA.ConstantArray 16 C__Fd_mask
         ) => BG.HasField "fd_set___fds_bits" (BG.Ptr Fd_set) (BG.Ptr ty) where

  getField =
    HasCField.fromPtr (BG.Proxy @"fd_set___fds_bits")

instance HasCField.HasCField Fd_set "fd_set___fds_bits" where

  type CFieldType Fd_set "fd_set___fds_bits" =
    CA.ConstantArray 16 C__Fd_mask

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @macro CURL_SOCKET_BAD@

    __defined at:__ @curl\/curl.h 145:9@

    __exported by:__ @curl\/curl.h@
-}
cURL_SOCKET_BAD :: BG.CInt
cURL_SOCKET_BAD =
  C.Expr.HostPlatform.negate (1 :: BG.CInt)

{-| __C declaration:__ @CURLM@

    __defined at:__ @multi.h 57:14@

    __exported by:__ @curl\/curl.h@
-}
data CURLM

{-| __C declaration:__ @enum CURLMcode@

    __defined at:__ @multi.h 59:9@

    __exported by:__ @curl\/curl.h@
-}
newtype CURLMcode = CURLMcode
  { unwrapCURLMcode :: BG.CInt
  }
  deriving stock (Eq, BG.Generic, Ord)
  deriving newtype (BG.HasFFIType)

instance Marshal.StaticSize CURLMcode where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw CURLMcode where

  readRaw =
    \ptr0 ->
          pure CURLMcode
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw CURLMcode where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          CURLMcode unwrapCURLMcode2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCURLMcode2

deriving via Marshal.EquivStorable CURLMcode instance BG.Storable CURLMcode

deriving via BG.CInt instance BG.Prim CURLMcode

instance CEnum.CEnum CURLMcode where

  type CEnumZ CURLMcode = BG.CInt

  toCEnum = CURLMcode

  fromCEnum = BG.getField @"unwrapCURLMcode"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [ (-1, BG.singleton "CURLM_CALL_MULTI_PERFORM")
                                   , (0, BG.singleton "CURLM_OK")
                                   , (1, BG.singleton "CURLM_BAD_HANDLE")
                                   , (2, BG.singleton "CURLM_BAD_EASY_HANDLE")
                                   , (3, BG.singleton "CURLM_OUT_OF_MEMORY")
                                   , (4, BG.singleton "CURLM_INTERNAL_ERROR")
                                   , (5, BG.singleton "CURLM_BAD_SOCKET")
                                   , (6, BG.singleton "CURLM_UNKNOWN_OPTION")
                                   , (7, BG.singleton "CURLM_ADDED_ALREADY")
                                   , (8, BG.singleton "CURLM_RECURSIVE_API_CALL")
                                   , (9, BG.singleton "CURLM_WAKEUP_FAILURE")
                                   , (10, BG.singleton "CURLM_BAD_FUNCTION_ARGUMENT")
                                   , (11, BG.singleton "CURLM_ABORTED_BY_CALLBACK")
                                   , (12, BG.singleton "CURLM_UNRECOVERABLE_POLL")
                                   , (13, BG.singleton "CURLM_LAST")
                                   ]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "CURLMcode"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "CURLMcode"

  isDeclared = CEnum.seqIsDeclared

  mkDeclared = CEnum.seqMkDeclared

instance CEnum.SequentialCEnum CURLMcode where

  minDeclaredValue = CURLM_CALL_MULTI_PERFORM

  maxDeclaredValue = CURLM_LAST

instance Show CURLMcode where

  showsPrec = CEnum.shows

instance Read CURLMcode where

  readPrec = CEnum.readPrec

  readList = BG.readListDefault

  readListPrec = BG.readListPrecDefault

instance ( ty ~ BG.CInt
         ) => BG.CompatHasField.HasField "unwrapCURLMcode" CURLMcode ty where

  hasField =
    \x0 ->
      (\y1 ->
         CURLMcode {unwrapCURLMcode = y1}, BG.getField @"unwrapCURLMcode" x0)

instance ( ty ~ BG.CInt
         ) => BG.HasField "unwrapCURLMcode" (BG.Ptr CURLMcode) (BG.Ptr ty) where

  getField =
    HasCField.fromPtr (BG.Proxy @"unwrapCURLMcode")

instance HasCField.HasCField CURLMcode "unwrapCURLMcode" where

  type CFieldType CURLMcode "unwrapCURLMcode" = BG.CInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURLM_CALL_MULTI_PERFORM@

    __defined at:__ @multi.h 60:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLM_CALL_MULTI_PERFORM :: CURLMcode
pattern CURLM_CALL_MULTI_PERFORM = CURLMcode (-1)

{-| __C declaration:__ @CURLM_OK@

    __defined at:__ @multi.h 62:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLM_OK :: CURLMcode
pattern CURLM_OK = CURLMcode 0

{-| __C declaration:__ @CURLM_BAD_HANDLE@

    __defined at:__ @multi.h 63:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLM_BAD_HANDLE :: CURLMcode
pattern CURLM_BAD_HANDLE = CURLMcode 1

{-| __C declaration:__ @CURLM_BAD_EASY_HANDLE@

    __defined at:__ @multi.h 64:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLM_BAD_EASY_HANDLE :: CURLMcode
pattern CURLM_BAD_EASY_HANDLE = CURLMcode 2

{-| __C declaration:__ @CURLM_OUT_OF_MEMORY@

    __defined at:__ @multi.h 65:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLM_OUT_OF_MEMORY :: CURLMcode
pattern CURLM_OUT_OF_MEMORY = CURLMcode 3

{-| __C declaration:__ @CURLM_INTERNAL_ERROR@

    __defined at:__ @multi.h 66:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLM_INTERNAL_ERROR :: CURLMcode
pattern CURLM_INTERNAL_ERROR = CURLMcode 4

{-| __C declaration:__ @CURLM_BAD_SOCKET@

    __defined at:__ @multi.h 67:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLM_BAD_SOCKET :: CURLMcode
pattern CURLM_BAD_SOCKET = CURLMcode 5

{-| __C declaration:__ @CURLM_UNKNOWN_OPTION@

    __defined at:__ @multi.h 68:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLM_UNKNOWN_OPTION :: CURLMcode
pattern CURLM_UNKNOWN_OPTION = CURLMcode 6

{-| __C declaration:__ @CURLM_ADDED_ALREADY@

    __defined at:__ @multi.h 69:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLM_ADDED_ALREADY :: CURLMcode
pattern CURLM_ADDED_ALREADY = CURLMcode 7

{-| __C declaration:__ @CURLM_RECURSIVE_API_CALL@

    __defined at:__ @multi.h 71:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLM_RECURSIVE_API_CALL :: CURLMcode
pattern CURLM_RECURSIVE_API_CALL = CURLMcode 8

{-| __C declaration:__ @CURLM_WAKEUP_FAILURE@

    __defined at:__ @multi.h 73:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLM_WAKEUP_FAILURE :: CURLMcode
pattern CURLM_WAKEUP_FAILURE = CURLMcode 9

{-| __C declaration:__ @CURLM_BAD_FUNCTION_ARGUMENT@

    __defined at:__ @multi.h 74:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLM_BAD_FUNCTION_ARGUMENT :: CURLMcode
pattern CURLM_BAD_FUNCTION_ARGUMENT = CURLMcode 10

{-| __C declaration:__ @CURLM_ABORTED_BY_CALLBACK@

    __defined at:__ @multi.h 75:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLM_ABORTED_BY_CALLBACK :: CURLMcode
pattern CURLM_ABORTED_BY_CALLBACK = CURLMcode 11

{-| __C declaration:__ @CURLM_UNRECOVERABLE_POLL@

    __defined at:__ @multi.h 76:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLM_UNRECOVERABLE_POLL :: CURLMcode
pattern CURLM_UNRECOVERABLE_POLL = CURLMcode 12

{-| __C declaration:__ @CURLM_LAST@

    __defined at:__ @multi.h 77:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLM_LAST :: CURLMcode
pattern CURLM_LAST = CURLMcode 13

{-| __C declaration:__ @macro CURLPIPE_NOTHING@

    __defined at:__ @multi.h 85:9@

    __exported by:__ @curl\/curl.h@
-}
cURLPIPE_NOTHING :: BG.CLong
cURLPIPE_NOTHING = (0 :: BG.CLong)

{-| __C declaration:__ @macro CURLPIPE_HTTP1@

    __defined at:__ @multi.h 86:9@

    __exported by:__ @curl\/curl.h@
-}
cURLPIPE_HTTP1 :: BG.CLong
cURLPIPE_HTTP1 = (1 :: BG.CLong)

{-| __C declaration:__ @macro CURLPIPE_MULTIPLEX@

    __defined at:__ @multi.h 87:9@

    __exported by:__ @curl\/curl.h@
-}
cURLPIPE_MULTIPLEX :: BG.CLong
cURLPIPE_MULTIPLEX = (2 :: BG.CLong)

{-| __C declaration:__ @enum CURLMSG@

    __defined at:__ @multi.h 89:9@

    __exported by:__ @curl\/curl.h@
-}
newtype CURLMSG = CURLMSG
  { unwrapCURLMSG :: BG.CUInt
  }
  deriving stock (Eq, BG.Generic, Ord)
  deriving newtype (BG.HasFFIType)

instance Marshal.StaticSize CURLMSG where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw CURLMSG where

  readRaw =
    \ptr0 ->
          pure CURLMSG
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw CURLMSG where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          CURLMSG unwrapCURLMSG2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCURLMSG2

deriving via Marshal.EquivStorable CURLMSG instance BG.Storable CURLMSG

deriving via BG.CUInt instance BG.Prim CURLMSG

instance CEnum.CEnum CURLMSG where

  type CEnumZ CURLMSG = BG.CUInt

  toCEnum = CURLMSG

  fromCEnum = BG.getField @"unwrapCURLMSG"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [ (0, BG.singleton "CURLMSG_NONE")
                                   , (1, BG.singleton "CURLMSG_DONE")
                                   , (2, BG.singleton "CURLMSG_LAST")
                                   ]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "CURLMSG"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "CURLMSG"

  isDeclared = CEnum.seqIsDeclared

  mkDeclared = CEnum.seqMkDeclared

instance CEnum.SequentialCEnum CURLMSG where

  minDeclaredValue = CURLMSG_NONE

  maxDeclaredValue = CURLMSG_LAST

instance Show CURLMSG where

  showsPrec = CEnum.shows

instance Read CURLMSG where

  readPrec = CEnum.readPrec

  readList = BG.readListDefault

  readListPrec = BG.readListPrecDefault

instance ( ty ~ BG.CUInt
         ) => BG.CompatHasField.HasField "unwrapCURLMSG" CURLMSG ty where

  hasField =
    \x0 ->
      (\y1 ->
         CURLMSG {unwrapCURLMSG = y1}, BG.getField @"unwrapCURLMSG" x0)

instance ( ty ~ BG.CUInt
         ) => BG.HasField "unwrapCURLMSG" (BG.Ptr CURLMSG) (BG.Ptr ty) where

  getField =
    HasCField.fromPtr (BG.Proxy @"unwrapCURLMSG")

instance HasCField.HasCField CURLMSG "unwrapCURLMSG" where

  type CFieldType CURLMSG "unwrapCURLMSG" = BG.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURLMSG_NONE@

    __defined at:__ @multi.h 90:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLMSG_NONE :: CURLMSG
pattern CURLMSG_NONE = CURLMSG 0

{-| __C declaration:__ @CURLMSG_DONE@

    __defined at:__ @multi.h 91:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLMSG_DONE :: CURLMSG
pattern CURLMSG_DONE = CURLMSG 1

{-| __C declaration:__ @CURLMSG_LAST@

    __defined at:__ @multi.h 93:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLMSG_LAST :: CURLMSG
pattern CURLMSG_LAST = CURLMSG 2

{-| __C declaration:__ @union \@CURLMsg_data@

    __defined at:__ @multi.h 99:3@

    __exported by:__ @curl\/curl.h@
-}
newtype CURLMsg_data = CURLMsg_data
  { unwrapCURLMsg_data :: BG.ByteArray
  }
  deriving stock (BG.Generic)

deriving via BG.SizedByteArray 8 8 instance Marshal.StaticSize CURLMsg_data

deriving via BG.SizedByteArray 8 8 instance Marshal.ReadRaw CURLMsg_data

deriving via BG.SizedByteArray 8 8 instance Marshal.WriteRaw CURLMsg_data

deriving via Marshal.EquivStorable CURLMsg_data instance BG.Storable CURLMsg_data

deriving via BG.SizedByteArray 8 8 instance Union.IsUnion CURLMsg_data

{-| __C declaration:__ @whatever@

    __defined at:__ @multi.h 100:11@

    __exported by:__ @curl\/curl.h@
-}
instance ( ty ~ BG.Ptr BG.Void
         ) => BG.HasField "cURLMsg_data_whatever" CURLMsg_data ty where

  getField = BG.getUnionPayload

{-| __C declaration:__ @whatever@

    __defined at:__ @multi.h 100:11@

    __exported by:__ @curl\/curl.h@
-}
instance ( ty ~ BG.Ptr BG.Void
         ) => BG.CompatHasField.HasField "cURLMsg_data_whatever" CURLMsg_data ty where

  hasField =
    \x0 ->
      (\y1 ->
         BG.setUnionPayload y1 x0, BG.getField @"cURLMsg_data_whatever" x0)

instance ( ty ~ BG.Ptr BG.Void
         ) => BG.HasField "cURLMsg_data_whatever" (BG.Ptr CURLMsg_data) (BG.Ptr ty) where

  getField =
    HasCField.fromPtr (BG.Proxy @"cURLMsg_data_whatever")

instance HasCField.HasCField CURLMsg_data "cURLMsg_data_whatever" where

  type CFieldType CURLMsg_data "cURLMsg_data_whatever" =
    BG.Ptr BG.Void

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @result@

    __defined at:__ @multi.h 101:14@

    __exported by:__ @curl\/curl.h@
-}
instance ( ty ~ Generated.Curl.Curl.CURLcode
         ) => BG.HasField "cURLMsg_data_result" CURLMsg_data ty where

  getField = BG.getUnionPayload

{-| __C declaration:__ @result@

    __defined at:__ @multi.h 101:14@

    __exported by:__ @curl\/curl.h@
-}
instance ( ty ~ Generated.Curl.Curl.CURLcode
         ) => BG.CompatHasField.HasField "cURLMsg_data_result" CURLMsg_data ty where

  hasField =
    \x0 ->
      (\y1 ->
         BG.setUnionPayload y1 x0, BG.getField @"cURLMsg_data_result" x0)

instance ( ty ~ Generated.Curl.Curl.CURLcode
         ) => BG.HasField "cURLMsg_data_result" (BG.Ptr CURLMsg_data) (BG.Ptr ty) where

  getField =
    HasCField.fromPtr (BG.Proxy @"cURLMsg_data_result")

instance HasCField.HasCField CURLMsg_data "cURLMsg_data_result" where

  type CFieldType CURLMsg_data "cURLMsg_data_result" =
    Generated.Curl.Curl.CURLcode

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @struct CURLMsg@

    __defined at:__ @multi.h 96:8@

    __exported by:__ @curl\/curl.h@
-}
data CURLMsg = CURLMsg
  { cURLMsg_msg :: CURLMSG
    {- ^ __C declaration:__ @msg@

         __defined at:__ @multi.h 97:11@

         __exported by:__ @curl\/curl.h@
    -}
  , cURLMsg_easy_handle :: BG.Ptr Generated.Curl.Curl.CURL
    {- ^ __C declaration:__ @easy_handle@

         __defined at:__ @multi.h 98:9@

         __exported by:__ @curl\/curl.h@
    -}
  , cURLMsg_data :: CURLMsg_data
    {- ^ __C declaration:__ @data@

         __defined at:__ @multi.h 102:5@

         __exported by:__ @curl\/curl.h@
    -}
  }
  deriving stock (BG.Generic)

instance Marshal.StaticSize CURLMsg where

  staticSizeOf = \_ -> (24 :: Int)

  staticAlignment = \_ -> (8 :: Int)

instance Marshal.ReadRaw CURLMsg where

  readRaw =
    \ptr0 ->
          pure CURLMsg
      <*> HasCField.readRaw (BG.Proxy @"cURLMsg_msg") ptr0
      <*> HasCField.readRaw (BG.Proxy @"cURLMsg_easy_handle") ptr0
      <*> HasCField.readRaw (BG.Proxy @"cURLMsg_data") ptr0

instance Marshal.WriteRaw CURLMsg where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          CURLMsg cURLMsg_msg2 cURLMsg_easy_handle3 cURLMsg_data4 ->
               HasCField.writeRaw (BG.Proxy @"cURLMsg_msg") ptr0 cURLMsg_msg2
            >> HasCField.writeRaw (BG.Proxy @"cURLMsg_easy_handle") ptr0 cURLMsg_easy_handle3
            >> HasCField.writeRaw (BG.Proxy @"cURLMsg_data") ptr0 cURLMsg_data4

deriving via Marshal.EquivStorable CURLMsg instance BG.Storable CURLMsg

deriving via Struct.IsStructViaReadRaw CURLMsg instance Struct.IsStruct CURLMsg

{-| __C declaration:__ @msg@

    __defined at:__ @multi.h 97:11@

    __exported by:__ @curl\/curl.h@
-}
instance ( ty ~ CURLMSG
         ) => BG.CompatHasField.HasField "cURLMsg_msg" CURLMsg ty where

  hasField =
    \x0 ->
      ( \y1 ->
          CURLMsg { cURLMsg_msg = y1
                  , cURLMsg_easy_handle = BG.getField @"cURLMsg_easy_handle" x0
                  , cURLMsg_data = BG.getField @"cURLMsg_data" x0
                  }
      , BG.getField @"cURLMsg_msg" x0
      )

instance ( ty ~ CURLMSG
         ) => BG.HasField "cURLMsg_msg" (BG.Ptr CURLMsg) (BG.Ptr ty) where

  getField =
    HasCField.fromPtr (BG.Proxy @"cURLMsg_msg")

instance HasCField.HasCField CURLMsg "cURLMsg_msg" where

  type CFieldType CURLMsg "cURLMsg_msg" = CURLMSG

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @easy_handle@

    __defined at:__ @multi.h 98:9@

    __exported by:__ @curl\/curl.h@
-}
instance ( ty ~ BG.Ptr Generated.Curl.Curl.CURL
         ) => BG.CompatHasField.HasField "cURLMsg_easy_handle" CURLMsg ty where

  hasField =
    \x0 ->
      ( \y1 ->
          CURLMsg { cURLMsg_easy_handle = y1
                  , cURLMsg_msg = BG.getField @"cURLMsg_msg" x0
                  , cURLMsg_data = BG.getField @"cURLMsg_data" x0
                  }
      , BG.getField @"cURLMsg_easy_handle" x0
      )

instance ( ty ~ BG.Ptr Generated.Curl.Curl.CURL
         ) => BG.HasField "cURLMsg_easy_handle" (BG.Ptr CURLMsg) (BG.Ptr ty) where

  getField =
    HasCField.fromPtr (BG.Proxy @"cURLMsg_easy_handle")

instance HasCField.HasCField CURLMsg "cURLMsg_easy_handle" where

  type CFieldType CURLMsg "cURLMsg_easy_handle" =
    BG.Ptr Generated.Curl.Curl.CURL

  offset# = \_ -> \_ -> 8

{-| __C declaration:__ @data@

    __defined at:__ @multi.h 102:5@

    __exported by:__ @curl\/curl.h@
-}
instance ( ty ~ CURLMsg_data
         ) => BG.CompatHasField.HasField "cURLMsg_data" CURLMsg ty where

  hasField =
    \x0 ->
      ( \y1 ->
          CURLMsg { cURLMsg_data = y1
                  , cURLMsg_msg = BG.getField @"cURLMsg_msg" x0
                  , cURLMsg_easy_handle = BG.getField @"cURLMsg_easy_handle" x0
                  }
      , BG.getField @"cURLMsg_data" x0
      )

instance ( ty ~ CURLMsg_data
         ) => BG.HasField "cURLMsg_data" (BG.Ptr CURLMsg) (BG.Ptr ty) where

  getField =
    HasCField.fromPtr (BG.Proxy @"cURLMsg_data")

instance HasCField.HasCField CURLMsg "cURLMsg_data" where

  type CFieldType CURLMsg "cURLMsg_data" = CURLMsg_data

  offset# = \_ -> \_ -> 16

{-| __C declaration:__ @macro CURL_WAIT_POLLIN@

    __defined at:__ @multi.h 109:9@

    __exported by:__ @curl\/curl.h@
-}
cURL_WAIT_POLLIN :: BG.CInt
cURL_WAIT_POLLIN = (1 :: BG.CInt)

{-| __C declaration:__ @macro CURL_WAIT_POLLPRI@

    __defined at:__ @multi.h 110:9@

    __exported by:__ @curl\/curl.h@
-}
cURL_WAIT_POLLPRI :: BG.CInt
cURL_WAIT_POLLPRI = (2 :: BG.CInt)

{-| __C declaration:__ @macro CURL_WAIT_POLLOUT@

    __defined at:__ @multi.h 111:9@

    __exported by:__ @curl\/curl.h@
-}
cURL_WAIT_POLLOUT :: BG.CInt
cURL_WAIT_POLLOUT = (4 :: BG.CInt)

{-| __C declaration:__ @struct curl_waitfd@

    __defined at:__ @multi.h 113:8@

    __exported by:__ @curl\/curl.h@
-}
data Curl_waitfd = Curl_waitfd
  { curl_waitfd_fd :: Generated.Curl.Curl.Curl_socket_t
    {- ^ __C declaration:__ @fd@

         __defined at:__ @multi.h 114:17@

         __exported by:__ @curl\/curl.h@
    -}
  , curl_waitfd_events :: BG.CShort
    {- ^ __C declaration:__ @events@

         __defined at:__ @multi.h 115:9@

         __exported by:__ @curl\/curl.h@
    -}
  , curl_waitfd_revents :: BG.CShort
    {- ^ __C declaration:__ @revents@

         __defined at:__ @multi.h 116:9@

         __exported by:__ @curl\/curl.h@
    -}
  }
  deriving stock (Eq, BG.Generic, Show)

instance Marshal.StaticSize Curl_waitfd where

  staticSizeOf = \_ -> (8 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw Curl_waitfd where

  readRaw =
    \ptr0 ->
          pure Curl_waitfd
      <*> HasCField.readRaw (BG.Proxy @"curl_waitfd_fd") ptr0
      <*> HasCField.readRaw (BG.Proxy @"curl_waitfd_events") ptr0
      <*> HasCField.readRaw (BG.Proxy @"curl_waitfd_revents") ptr0

instance Marshal.WriteRaw Curl_waitfd where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curl_waitfd curl_waitfd_fd2 curl_waitfd_events3 curl_waitfd_revents4 ->
               HasCField.writeRaw (BG.Proxy @"curl_waitfd_fd") ptr0 curl_waitfd_fd2
            >> HasCField.writeRaw (BG.Proxy @"curl_waitfd_events") ptr0 curl_waitfd_events3
            >> HasCField.writeRaw (BG.Proxy @"curl_waitfd_revents") ptr0 curl_waitfd_revents4

deriving via Marshal.EquivStorable Curl_waitfd instance BG.Storable Curl_waitfd

deriving via Struct.IsStructViaReadRaw Curl_waitfd instance Struct.IsStruct Curl_waitfd

{-| __C declaration:__ @fd@

    __defined at:__ @multi.h 114:17@

    __exported by:__ @curl\/curl.h@
-}
instance ( ty ~ Generated.Curl.Curl.Curl_socket_t
         ) => BG.CompatHasField.HasField "curl_waitfd_fd" Curl_waitfd ty where

  hasField =
    \x0 ->
      ( \y1 ->
          Curl_waitfd { curl_waitfd_fd = y1
                      , curl_waitfd_events = BG.getField @"curl_waitfd_events" x0
                      , curl_waitfd_revents = BG.getField @"curl_waitfd_revents" x0
                      }
      , BG.getField @"curl_waitfd_fd" x0
      )

instance ( ty ~ Generated.Curl.Curl.Curl_socket_t
         ) => BG.HasField "curl_waitfd_fd" (BG.Ptr Curl_waitfd) (BG.Ptr ty) where

  getField =
    HasCField.fromPtr (BG.Proxy @"curl_waitfd_fd")

instance HasCField.HasCField Curl_waitfd "curl_waitfd_fd" where

  type CFieldType Curl_waitfd "curl_waitfd_fd" =
    Generated.Curl.Curl.Curl_socket_t

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @events@

    __defined at:__ @multi.h 115:9@

    __exported by:__ @curl\/curl.h@
-}
instance ( ty ~ BG.CShort
         ) => BG.CompatHasField.HasField "curl_waitfd_events" Curl_waitfd ty where

  hasField =
    \x0 ->
      ( \y1 ->
          Curl_waitfd { curl_waitfd_events = y1
                      , curl_waitfd_fd = BG.getField @"curl_waitfd_fd" x0
                      , curl_waitfd_revents = BG.getField @"curl_waitfd_revents" x0
                      }
      , BG.getField @"curl_waitfd_events" x0
      )

instance ( ty ~ BG.CShort
         ) => BG.HasField "curl_waitfd_events" (BG.Ptr Curl_waitfd) (BG.Ptr ty) where

  getField =
    HasCField.fromPtr (BG.Proxy @"curl_waitfd_events")

instance HasCField.HasCField Curl_waitfd "curl_waitfd_events" where

  type CFieldType Curl_waitfd "curl_waitfd_events" =
    BG.CShort

  offset# = \_ -> \_ -> 4

{-| __C declaration:__ @revents@

    __defined at:__ @multi.h 116:9@

    __exported by:__ @curl\/curl.h@
-}
instance ( ty ~ BG.CShort
         ) => BG.CompatHasField.HasField "curl_waitfd_revents" Curl_waitfd ty where

  hasField =
    \x0 ->
      ( \y1 ->
          Curl_waitfd { curl_waitfd_revents = y1
                      , curl_waitfd_fd = BG.getField @"curl_waitfd_fd" x0
                      , curl_waitfd_events = BG.getField @"curl_waitfd_events" x0
                      }
      , BG.getField @"curl_waitfd_revents" x0
      )

instance ( ty ~ BG.CShort
         ) => BG.HasField "curl_waitfd_revents" (BG.Ptr Curl_waitfd) (BG.Ptr ty) where

  getField =
    HasCField.fromPtr (BG.Proxy @"curl_waitfd_revents")

instance HasCField.HasCField Curl_waitfd "curl_waitfd_revents" where

  type CFieldType Curl_waitfd "curl_waitfd_revents" =
    BG.CShort

  offset# = \_ -> \_ -> 6

{-| __C declaration:__ @macro CURL_POLL_NONE@

    __defined at:__ @multi.h 282:9@

    __exported by:__ @curl\/curl.h@
-}
cURL_POLL_NONE :: BG.CInt
cURL_POLL_NONE = (0 :: BG.CInt)

{-| __C declaration:__ @macro CURL_POLL_IN@

    __defined at:__ @multi.h 283:9@

    __exported by:__ @curl\/curl.h@
-}
cURL_POLL_IN :: BG.CInt
cURL_POLL_IN = (1 :: BG.CInt)

{-| __C declaration:__ @macro CURL_POLL_OUT@

    __defined at:__ @multi.h 284:9@

    __exported by:__ @curl\/curl.h@
-}
cURL_POLL_OUT :: BG.CInt
cURL_POLL_OUT = (2 :: BG.CInt)

{-| __C declaration:__ @macro CURL_POLL_INOUT@

    __defined at:__ @multi.h 285:9@

    __exported by:__ @curl\/curl.h@
-}
cURL_POLL_INOUT :: BG.CInt
cURL_POLL_INOUT = (3 :: BG.CInt)

{-| __C declaration:__ @macro CURL_POLL_REMOVE@

    __defined at:__ @multi.h 286:9@

    __exported by:__ @curl\/curl.h@
-}
cURL_POLL_REMOVE :: BG.CInt
cURL_POLL_REMOVE = (4 :: BG.CInt)

{-| __C declaration:__ @macro CURL_SOCKET_TIMEOUT@

    __defined at:__ @multi.h 288:9@

    __exported by:__ @curl\/curl.h@
-}
cURL_SOCKET_TIMEOUT :: BG.CInt
cURL_SOCKET_TIMEOUT = cURL_SOCKET_BAD

{-| __C declaration:__ @macro CURL_CSELECT_IN@

    __defined at:__ @multi.h 290:9@

    __exported by:__ @curl\/curl.h@
-}
cURL_CSELECT_IN :: BG.CInt
cURL_CSELECT_IN = (1 :: BG.CInt)

{-| __C declaration:__ @macro CURL_CSELECT_OUT@

    __defined at:__ @multi.h 291:9@

    __exported by:__ @curl\/curl.h@
-}
cURL_CSELECT_OUT :: BG.CInt
cURL_CSELECT_OUT = (2 :: BG.CInt)

{-| __C declaration:__ @macro CURL_CSELECT_ERR@

    __defined at:__ @multi.h 292:9@

    __exported by:__ @curl\/curl.h@
-}
cURL_CSELECT_ERR :: BG.CInt
cURL_CSELECT_ERR = (4 :: BG.CInt)

{-| Auxiliary type used by 'Curl_socket_callback'

    __C declaration:__ @curl_socket_callback@

    __defined at:__ @multi.h 294:15@

    __exported by:__ @curl\/curl.h@
-}
newtype Curl_socket_callback_Aux = Curl_socket_callback_Aux
  { unwrapCurl_socket_callback_Aux :: BG.Ptr Generated.Curl.Curl.CURL -> Generated.Curl.Curl.Curl_socket_t -> BG.CInt -> BG.Ptr BG.Void -> BG.Ptr BG.Void -> IO BG.CInt
  }
  deriving stock (BG.Generic)

-- __unique:__ @toCurl_socket_callback_Aux@
foreign import ccall safe "wrapper" hs_bindgen_e3ffbcf379c43a42_base ::
     (BG.Ptr BG.Void -> HsBindgen.Runtime.Support.CInt -> BG.CInt -> BG.Ptr BG.Void -> BG.Ptr BG.Void -> IO BG.CInt)
  -> IO (BG.FunPtr (BG.Ptr BG.Void -> HsBindgen.Runtime.Support.CInt -> BG.CInt -> BG.Ptr BG.Void -> BG.Ptr BG.Void -> IO BG.CInt))

-- __unique:__ @toCurl_socket_callback_Aux@
hs_bindgen_e3ffbcf379c43a42 ::
     Curl_socket_callback_Aux
  -> IO (BG.FunPtr Curl_socket_callback_Aux)
hs_bindgen_e3ffbcf379c43a42 =
  \fun0 ->
    fmap BG.castFunPtr (hs_bindgen_e3ffbcf379c43a42_base (\x1 ->
                                                            \x2 ->
                                                              \x3 ->
                                                                \x4 ->
                                                                  \x5 ->
                                                                    fmap BG.toFFIType (BG.getField @"unwrapCurl_socket_callback_Aux" fun0 (BG.fromFFIType x1) (BG.fromFFIType x2) (BG.fromFFIType x3) (BG.fromFFIType x4) (BG.fromFFIType x5))))

-- __unique:__ @fromCurl_socket_callback_Aux@
foreign import ccall safe "dynamic" hs_bindgen_26e9fc8a44e4fbd2_base ::
     BG.FunPtr (BG.Ptr BG.Void -> HsBindgen.Runtime.Support.CInt -> BG.CInt -> BG.Ptr BG.Void -> BG.Ptr BG.Void -> IO BG.CInt)
  -> BG.Ptr BG.Void -> HsBindgen.Runtime.Support.CInt -> BG.CInt -> BG.Ptr BG.Void -> BG.Ptr BG.Void -> IO BG.CInt

-- __unique:__ @fromCurl_socket_callback_Aux@
hs_bindgen_26e9fc8a44e4fbd2 ::
     BG.FunPtr Curl_socket_callback_Aux
  -> Curl_socket_callback_Aux
hs_bindgen_26e9fc8a44e4fbd2 =
  \funPtr0 ->
    Curl_socket_callback_Aux (\x1 ->
                                \x2 ->
                                  \x3 ->
                                    \x4 ->
                                      \x5 ->
                                        fmap BG.fromFFIType (hs_bindgen_26e9fc8a44e4fbd2_base (BG.castFunPtr funPtr0) (BG.toFFIType x1) (BG.toFFIType x2) (BG.toFFIType x3) (BG.toFFIType x4) (BG.toFFIType x5)))

instance BG.ToFunPtr Curl_socket_callback_Aux where

  toFunPtr = hs_bindgen_e3ffbcf379c43a42

instance BG.FromFunPtr Curl_socket_callback_Aux where

  fromFunPtr = hs_bindgen_26e9fc8a44e4fbd2

instance ( ty ~ (BG.Ptr Generated.Curl.Curl.CURL -> Generated.Curl.Curl.Curl_socket_t -> BG.CInt -> BG.Ptr BG.Void -> BG.Ptr BG.Void -> IO BG.CInt)
         ) => BG.CompatHasField.HasField "unwrapCurl_socket_callback_Aux" Curl_socket_callback_Aux ty where

  hasField =
    \x0 ->
      ( \y1 ->
          Curl_socket_callback_Aux {unwrapCurl_socket_callback_Aux = y1}
      , BG.getField @"unwrapCurl_socket_callback_Aux" x0
      )

instance ( ty ~ (BG.Ptr Generated.Curl.Curl.CURL -> Generated.Curl.Curl.Curl_socket_t -> BG.CInt -> BG.Ptr BG.Void -> BG.Ptr BG.Void -> IO BG.CInt)
         ) => BG.HasField "unwrapCurl_socket_callback_Aux" (BG.Ptr Curl_socket_callback_Aux) (BG.Ptr ty) where

  getField =
    HasCField.fromPtr (BG.Proxy @"unwrapCurl_socket_callback_Aux")

instance HasCField.HasCField Curl_socket_callback_Aux "unwrapCurl_socket_callback_Aux" where

  type CFieldType Curl_socket_callback_Aux "unwrapCurl_socket_callback_Aux" =
    BG.Ptr Generated.Curl.Curl.CURL -> Generated.Curl.Curl.Curl_socket_t -> BG.CInt -> BG.Ptr BG.Void -> BG.Ptr BG.Void -> IO BG.CInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @curl_socket_callback@

    __defined at:__ @multi.h 294:15@

    __exported by:__ @curl\/curl.h@
-}
newtype Curl_socket_callback = Curl_socket_callback
  { unwrapCurl_socket_callback :: BG.FunPtr Curl_socket_callback_Aux
  }
  deriving stock (Eq, BG.Generic, Ord, Show)
  deriving newtype
    ( BG.HasFFIType
    , Marshal.ReadRaw
    , Marshal.StaticSize
    , BG.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ BG.FunPtr Curl_socket_callback_Aux
         ) => BG.CompatHasField.HasField "unwrapCurl_socket_callback" Curl_socket_callback ty where

  hasField =
    \x0 ->
      ( \y1 ->
          Curl_socket_callback {unwrapCurl_socket_callback = y1}
      , BG.getField @"unwrapCurl_socket_callback" x0
      )

instance ( ty ~ BG.FunPtr Curl_socket_callback_Aux
         ) => BG.HasField "unwrapCurl_socket_callback" (BG.Ptr Curl_socket_callback) (BG.Ptr ty) where

  getField =
    HasCField.fromPtr (BG.Proxy @"unwrapCurl_socket_callback")

instance HasCField.HasCField Curl_socket_callback "unwrapCurl_socket_callback" where

  type CFieldType Curl_socket_callback "unwrapCurl_socket_callback" =
    BG.FunPtr Curl_socket_callback_Aux

  offset# = \_ -> \_ -> 0

{-| Auxiliary type used by 'Curl_multi_timer_callback'

    __C declaration:__ @curl_multi_timer_callback@

    __defined at:__ @multi.h 311:15@

    __exported by:__ @curl\/curl.h@
-}
newtype Curl_multi_timer_callback_Aux = Curl_multi_timer_callback_Aux
  { unwrapCurl_multi_timer_callback_Aux :: BG.Ptr CURLM -> BG.CLong -> BG.Ptr BG.Void -> IO BG.CInt
  }
  deriving stock (BG.Generic)

-- __unique:__ @toCurl_multi_timer_callback_Aux@
foreign import ccall safe "wrapper" hs_bindgen_c6c5e4ef34ce9551_base ::
     (BG.Ptr BG.Void -> BG.CLong -> BG.Ptr BG.Void -> IO BG.CInt)
  -> IO (BG.FunPtr (BG.Ptr BG.Void -> BG.CLong -> BG.Ptr BG.Void -> IO BG.CInt))

-- __unique:__ @toCurl_multi_timer_callback_Aux@
hs_bindgen_c6c5e4ef34ce9551 ::
     Curl_multi_timer_callback_Aux
  -> IO (BG.FunPtr Curl_multi_timer_callback_Aux)
hs_bindgen_c6c5e4ef34ce9551 =
  \fun0 ->
    fmap BG.castFunPtr (hs_bindgen_c6c5e4ef34ce9551_base (\x1 ->
                                                            \x2 ->
                                                              \x3 ->
                                                                fmap BG.toFFIType (BG.getField @"unwrapCurl_multi_timer_callback_Aux" fun0 (BG.fromFFIType x1) (BG.fromFFIType x2) (BG.fromFFIType x3))))

-- __unique:__ @fromCurl_multi_timer_callback_Aux@
foreign import ccall safe "dynamic" hs_bindgen_fe42ec3eec82dd7a_base ::
     BG.FunPtr (BG.Ptr BG.Void -> BG.CLong -> BG.Ptr BG.Void -> IO BG.CInt)
  -> BG.Ptr BG.Void -> BG.CLong -> BG.Ptr BG.Void -> IO BG.CInt

-- __unique:__ @fromCurl_multi_timer_callback_Aux@
hs_bindgen_fe42ec3eec82dd7a ::
     BG.FunPtr Curl_multi_timer_callback_Aux
  -> Curl_multi_timer_callback_Aux
hs_bindgen_fe42ec3eec82dd7a =
  \funPtr0 ->
    Curl_multi_timer_callback_Aux (\x1 ->
                                     \x2 ->
                                       \x3 ->
                                         fmap BG.fromFFIType (hs_bindgen_fe42ec3eec82dd7a_base (BG.castFunPtr funPtr0) (BG.toFFIType x1) (BG.toFFIType x2) (BG.toFFIType x3)))

instance BG.ToFunPtr Curl_multi_timer_callback_Aux where

  toFunPtr = hs_bindgen_c6c5e4ef34ce9551

instance BG.FromFunPtr Curl_multi_timer_callback_Aux where

  fromFunPtr = hs_bindgen_fe42ec3eec82dd7a

instance ( ty ~ (BG.Ptr CURLM -> BG.CLong -> BG.Ptr BG.Void -> IO BG.CInt)
         ) => BG.CompatHasField.HasField "unwrapCurl_multi_timer_callback_Aux" Curl_multi_timer_callback_Aux ty where

  hasField =
    \x0 ->
      ( \y1 ->
          Curl_multi_timer_callback_Aux {unwrapCurl_multi_timer_callback_Aux = y1}
      , BG.getField @"unwrapCurl_multi_timer_callback_Aux" x0
      )

instance ( ty ~ (BG.Ptr CURLM -> BG.CLong -> BG.Ptr BG.Void -> IO BG.CInt)
         ) => BG.HasField "unwrapCurl_multi_timer_callback_Aux" (BG.Ptr Curl_multi_timer_callback_Aux) (BG.Ptr ty) where

  getField =
    HasCField.fromPtr (BG.Proxy @"unwrapCurl_multi_timer_callback_Aux")

instance HasCField.HasCField Curl_multi_timer_callback_Aux "unwrapCurl_multi_timer_callback_Aux" where

  type CFieldType Curl_multi_timer_callback_Aux "unwrapCurl_multi_timer_callback_Aux" =
    BG.Ptr CURLM -> BG.CLong -> BG.Ptr BG.Void -> IO BG.CInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @curl_multi_timer_callback@

    __defined at:__ @multi.h 311:15@

    __exported by:__ @curl\/curl.h@
-}
newtype Curl_multi_timer_callback = Curl_multi_timer_callback
  { unwrapCurl_multi_timer_callback :: BG.FunPtr Curl_multi_timer_callback_Aux
  }
  deriving stock (Eq, BG.Generic, Ord, Show)
  deriving newtype
    ( BG.HasFFIType
    , Marshal.ReadRaw
    , Marshal.StaticSize
    , BG.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ BG.FunPtr Curl_multi_timer_callback_Aux
         ) => BG.CompatHasField.HasField "unwrapCurl_multi_timer_callback" Curl_multi_timer_callback ty where

  hasField =
    \x0 ->
      ( \y1 ->
          Curl_multi_timer_callback {unwrapCurl_multi_timer_callback = y1}
      , BG.getField @"unwrapCurl_multi_timer_callback" x0
      )

instance ( ty ~ BG.FunPtr Curl_multi_timer_callback_Aux
         ) => BG.HasField "unwrapCurl_multi_timer_callback" (BG.Ptr Curl_multi_timer_callback) (BG.Ptr ty) where

  getField =
    HasCField.fromPtr (BG.Proxy @"unwrapCurl_multi_timer_callback")

instance HasCField.HasCField Curl_multi_timer_callback "unwrapCurl_multi_timer_callback" where

  type CFieldType Curl_multi_timer_callback "unwrapCurl_multi_timer_callback" =
    BG.FunPtr Curl_multi_timer_callback_Aux

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @enum CURLMoption@

    __defined at:__ @multi.h 346:9@

    __exported by:__ @curl\/curl.h@
-}
newtype CURLMoption = CURLMoption
  { unwrapCURLMoption :: BG.CUInt
  }
  deriving stock (Eq, BG.Generic, Ord)
  deriving newtype (BG.HasFFIType)

instance Marshal.StaticSize CURLMoption where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw CURLMoption where

  readRaw =
    \ptr0 ->
          pure CURLMoption
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw CURLMoption where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          CURLMoption unwrapCURLMoption2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCURLMoption2

deriving via Marshal.EquivStorable CURLMoption instance BG.Storable CURLMoption

deriving via BG.CUInt instance BG.Prim CURLMoption

instance CEnum.CEnum CURLMoption where

  type CEnumZ CURLMoption = BG.CUInt

  toCEnum = CURLMoption

  fromCEnum = BG.getField @"unwrapCURLMoption"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [ (3, BG.singleton "CURLMOPT_PIPELINING")
                                   , (6, BG.singleton "CURLMOPT_MAXCONNECTS")
                                   , (7, BG.singleton "CURLMOPT_MAX_HOST_CONNECTIONS")
                                   , (8, BG.singleton "CURLMOPT_MAX_PIPELINE_LENGTH")
                                   , (13, BG.singleton "CURLMOPT_MAX_TOTAL_CONNECTIONS")
                                   , (16, BG.singleton "CURLMOPT_MAX_CONCURRENT_STREAMS")
                                   , (17, BG.singleton "CURLMOPT_NETWORK_CHANGED")
                                   , (10002, BG.singleton "CURLMOPT_SOCKETDATA")
                                   , (10005, BG.singleton "CURLMOPT_TIMERDATA")
                                   , (10011, BG.singleton "CURLMOPT_PIPELINING_SITE_BL")
                                   , (10012, BG.singleton "CURLMOPT_PIPELINING_SERVER_BL")
                                   , (10015, BG.singleton "CURLMOPT_PUSHDATA")
                                   , (10019, BG.singleton "CURLMOPT_NOTIFYDATA")
                                   , (10020, BG.singleton "CURLMOPT_LASTENTRY")
                                   , (20001, BG.singleton "CURLMOPT_SOCKETFUNCTION")
                                   , (20004, BG.singleton "CURLMOPT_TIMERFUNCTION")
                                   , (20014, BG.singleton "CURLMOPT_PUSHFUNCTION")
                                   , (20018, BG.singleton "CURLMOPT_NOTIFYFUNCTION")
                                   , (30009, BG.singleton "CURLMOPT_CONTENT_LENGTH_PENALTY_SIZE")
                                   , (30010, BG.singleton "CURLMOPT_CHUNK_LENGTH_PENALTY_SIZE")
                                   ]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "CURLMoption"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "CURLMoption"

instance Show CURLMoption where

  showsPrec = CEnum.shows

instance Read CURLMoption where

  readPrec = CEnum.readPrec

  readList = BG.readListDefault

  readListPrec = BG.readListPrecDefault

instance ( ty ~ BG.CUInt
         ) => BG.CompatHasField.HasField "unwrapCURLMoption" CURLMoption ty where

  hasField =
    \x0 ->
      ( \y1 -> CURLMoption {unwrapCURLMoption = y1}
      , BG.getField @"unwrapCURLMoption" x0
      )

instance ( ty ~ BG.CUInt
         ) => BG.HasField "unwrapCURLMoption" (BG.Ptr CURLMoption) (BG.Ptr ty) where

  getField =
    HasCField.fromPtr (BG.Proxy @"unwrapCURLMoption")

instance HasCField.HasCField CURLMoption "unwrapCURLMoption" where

  type CFieldType CURLMoption "unwrapCURLMoption" =
    BG.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURLMOPT_SOCKETFUNCTION@

    __defined at:__ @multi.h 348:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLMOPT_SOCKETFUNCTION :: CURLMoption
pattern CURLMOPT_SOCKETFUNCTION = CURLMoption 20001

{-| __C declaration:__ @CURLMOPT_SOCKETDATA@

    __defined at:__ @multi.h 351:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLMOPT_SOCKETDATA :: CURLMoption
pattern CURLMOPT_SOCKETDATA = CURLMoption 10002

{-| __C declaration:__ @CURLMOPT_PIPELINING@

    __defined at:__ @multi.h 354:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLMOPT_PIPELINING :: CURLMoption
pattern CURLMOPT_PIPELINING = CURLMoption 3

{-| __C declaration:__ @CURLMOPT_TIMERFUNCTION@

    __defined at:__ @multi.h 357:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLMOPT_TIMERFUNCTION :: CURLMoption
pattern CURLMOPT_TIMERFUNCTION = CURLMoption 20004

{-| __C declaration:__ @CURLMOPT_TIMERDATA@

    __defined at:__ @multi.h 360:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLMOPT_TIMERDATA :: CURLMoption
pattern CURLMOPT_TIMERDATA = CURLMoption 10005

{-| __C declaration:__ @CURLMOPT_MAXCONNECTS@

    __defined at:__ @multi.h 363:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLMOPT_MAXCONNECTS :: CURLMoption
pattern CURLMOPT_MAXCONNECTS = CURLMoption 6

{-| __C declaration:__ @CURLMOPT_MAX_HOST_CONNECTIONS@

    __defined at:__ @multi.h 366:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLMOPT_MAX_HOST_CONNECTIONS :: CURLMoption
pattern CURLMOPT_MAX_HOST_CONNECTIONS = CURLMoption 7

{-| __C declaration:__ @CURLMOPT_MAX_PIPELINE_LENGTH@

    __defined at:__ @multi.h 369:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLMOPT_MAX_PIPELINE_LENGTH :: CURLMoption
pattern CURLMOPT_MAX_PIPELINE_LENGTH = CURLMoption 8

{-| __C declaration:__ @CURLMOPT_CONTENT_LENGTH_PENALTY_SIZE@

    __defined at:__ @multi.h 373:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLMOPT_CONTENT_LENGTH_PENALTY_SIZE :: CURLMoption
pattern CURLMOPT_CONTENT_LENGTH_PENALTY_SIZE = CURLMoption 30009

{-| __C declaration:__ @CURLMOPT_CHUNK_LENGTH_PENALTY_SIZE@

    __defined at:__ @multi.h 377:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLMOPT_CHUNK_LENGTH_PENALTY_SIZE :: CURLMoption
pattern CURLMOPT_CHUNK_LENGTH_PENALTY_SIZE = CURLMoption 30010

{-| __C declaration:__ @CURLMOPT_PIPELINING_SITE_BL@

    __defined at:__ @multi.h 380:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLMOPT_PIPELINING_SITE_BL :: CURLMoption
pattern CURLMOPT_PIPELINING_SITE_BL = CURLMoption 10011

{-| __C declaration:__ @CURLMOPT_PIPELINING_SERVER_BL@

    __defined at:__ @multi.h 383:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLMOPT_PIPELINING_SERVER_BL :: CURLMoption
pattern CURLMOPT_PIPELINING_SERVER_BL = CURLMoption 10012

{-| __C declaration:__ @CURLMOPT_MAX_TOTAL_CONNECTIONS@

    __defined at:__ @multi.h 386:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLMOPT_MAX_TOTAL_CONNECTIONS :: CURLMoption
pattern CURLMOPT_MAX_TOTAL_CONNECTIONS = CURLMoption 13

{-| __C declaration:__ @CURLMOPT_PUSHFUNCTION@

    __defined at:__ @multi.h 389:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLMOPT_PUSHFUNCTION :: CURLMoption
pattern CURLMOPT_PUSHFUNCTION = CURLMoption 20014

{-| __C declaration:__ @CURLMOPT_PUSHDATA@

    __defined at:__ @multi.h 392:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLMOPT_PUSHDATA :: CURLMoption
pattern CURLMOPT_PUSHDATA = CURLMoption 10015

{-| __C declaration:__ @CURLMOPT_MAX_CONCURRENT_STREAMS@

    __defined at:__ @multi.h 395:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLMOPT_MAX_CONCURRENT_STREAMS :: CURLMoption
pattern CURLMOPT_MAX_CONCURRENT_STREAMS = CURLMoption 16

{-| __C declaration:__ @CURLMOPT_NETWORK_CHANGED@

    __defined at:__ @multi.h 398:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLMOPT_NETWORK_CHANGED :: CURLMoption
pattern CURLMOPT_NETWORK_CHANGED = CURLMoption 17

{-| __C declaration:__ @CURLMOPT_NOTIFYFUNCTION@

    __defined at:__ @multi.h 401:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLMOPT_NOTIFYFUNCTION :: CURLMoption
pattern CURLMOPT_NOTIFYFUNCTION = CURLMoption 20018

{-| __C declaration:__ @CURLMOPT_NOTIFYDATA@

    __defined at:__ @multi.h 404:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLMOPT_NOTIFYDATA :: CURLMoption
pattern CURLMOPT_NOTIFYDATA = CURLMoption 10019

{-| __C declaration:__ @CURLMOPT_LASTENTRY@

    __defined at:__ @multi.h 406:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLMOPT_LASTENTRY :: CURLMoption
pattern CURLMOPT_LASTENTRY = CURLMoption 10020

{-| __C declaration:__ @macro CURLMNWC_CLEAR_CONNS@

    __defined at:__ @multi.h 414:9@

    __exported by:__ @curl\/curl.h@
-}
cURLMNWC_CLEAR_CONNS :: BG.CLong
cURLMNWC_CLEAR_CONNS =
  (C.Expr.HostPlatform.<<) (1 :: BG.CLong) (0 :: BG.CInt)

{-| __C declaration:__ @macro CURLMNWC_CLEAR_DNS@

    __defined at:__ @multi.h 419:9@

    __exported by:__ @curl\/curl.h@
-}
cURLMNWC_CLEAR_DNS :: BG.CLong
cURLMNWC_CLEAR_DNS =
  (C.Expr.HostPlatform.<<) (1 :: BG.CLong) (0 :: BG.CInt)

{-| __C declaration:__ @enum CURLMinfo_offt@

    __defined at:__ @multi.h 455:9@

    __exported by:__ @curl\/curl.h@
-}
newtype CURLMinfo_offt = CURLMinfo_offt
  { unwrapCURLMinfo_offt :: BG.CUInt
  }
  deriving stock (Eq, BG.Generic, Ord)
  deriving newtype (BG.HasFFIType)

instance Marshal.StaticSize CURLMinfo_offt where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw CURLMinfo_offt where

  readRaw =
    \ptr0 ->
          pure CURLMinfo_offt
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw CURLMinfo_offt where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          CURLMinfo_offt unwrapCURLMinfo_offt2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCURLMinfo_offt2

deriving via Marshal.EquivStorable CURLMinfo_offt instance BG.Storable CURLMinfo_offt

deriving via BG.CUInt instance BG.Prim CURLMinfo_offt

instance CEnum.CEnum CURLMinfo_offt where

  type CEnumZ CURLMinfo_offt = BG.CUInt

  toCEnum = CURLMinfo_offt

  fromCEnum = BG.getField @"unwrapCURLMinfo_offt"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [ (0, BG.singleton "CURLMINFO_NONE")
                                   , (1, BG.singleton "CURLMINFO_XFERS_CURRENT")
                                   , (2, BG.singleton "CURLMINFO_XFERS_RUNNING")
                                   , (3, BG.singleton "CURLMINFO_XFERS_PENDING")
                                   , (4, BG.singleton "CURLMINFO_XFERS_DONE")
                                   , (5, BG.singleton "CURLMINFO_XFERS_ADDED")
                                   , (6, BG.singleton "CURLMINFO_LASTENTRY")
                                   ]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "CURLMinfo_offt"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "CURLMinfo_offt"

  isDeclared = CEnum.seqIsDeclared

  mkDeclared = CEnum.seqMkDeclared

instance CEnum.SequentialCEnum CURLMinfo_offt where

  minDeclaredValue = CURLMINFO_NONE

  maxDeclaredValue = CURLMINFO_LASTENTRY

instance Show CURLMinfo_offt where

  showsPrec = CEnum.shows

instance Read CURLMinfo_offt where

  readPrec = CEnum.readPrec

  readList = BG.readListDefault

  readListPrec = BG.readListPrecDefault

instance ( ty ~ BG.CUInt
         ) => BG.CompatHasField.HasField "unwrapCURLMinfo_offt" CURLMinfo_offt ty where

  hasField =
    \x0 ->
      ( \y1 -> CURLMinfo_offt {unwrapCURLMinfo_offt = y1}
      , BG.getField @"unwrapCURLMinfo_offt" x0
      )

instance ( ty ~ BG.CUInt
         ) => BG.HasField "unwrapCURLMinfo_offt" (BG.Ptr CURLMinfo_offt) (BG.Ptr ty) where

  getField =
    HasCField.fromPtr (BG.Proxy @"unwrapCURLMinfo_offt")

instance HasCField.HasCField CURLMinfo_offt "unwrapCURLMinfo_offt" where

  type CFieldType CURLMinfo_offt "unwrapCURLMinfo_offt" =
    BG.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURLMINFO_NONE@

    __defined at:__ @multi.h 456:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLMINFO_NONE :: CURLMinfo_offt
pattern CURLMINFO_NONE = CURLMinfo_offt 0

{-| __C declaration:__ @CURLMINFO_XFERS_CURRENT@

    __defined at:__ @multi.h 459:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLMINFO_XFERS_CURRENT :: CURLMinfo_offt
pattern CURLMINFO_XFERS_CURRENT = CURLMinfo_offt 1

{-| __C declaration:__ @CURLMINFO_XFERS_RUNNING@

    __defined at:__ @multi.h 461:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLMINFO_XFERS_RUNNING :: CURLMinfo_offt
pattern CURLMINFO_XFERS_RUNNING = CURLMinfo_offt 2

{-| __C declaration:__ @CURLMINFO_XFERS_PENDING@

    __defined at:__ @multi.h 465:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLMINFO_XFERS_PENDING :: CURLMinfo_offt
pattern CURLMINFO_XFERS_PENDING = CURLMinfo_offt 3

{-| __C declaration:__ @CURLMINFO_XFERS_DONE@

    __defined at:__ @multi.h 468:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLMINFO_XFERS_DONE :: CURLMinfo_offt
pattern CURLMINFO_XFERS_DONE = CURLMinfo_offt 4

{-| __C declaration:__ @CURLMINFO_XFERS_ADDED@

    __defined at:__ @multi.h 470:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLMINFO_XFERS_ADDED :: CURLMinfo_offt
pattern CURLMINFO_XFERS_ADDED = CURLMinfo_offt 5

{-| __C declaration:__ @CURLMINFO_LASTENTRY@

    __defined at:__ @multi.h 472:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLMINFO_LASTENTRY :: CURLMinfo_offt
pattern CURLMINFO_LASTENTRY = CURLMinfo_offt 6

{-| __C declaration:__ @macro CURL_PUSH_OK@

    __defined at:__ @multi.h 495:9@

    __exported by:__ @curl\/curl.h@
-}
cURL_PUSH_OK :: BG.CInt
cURL_PUSH_OK = (0 :: BG.CInt)

{-| __C declaration:__ @macro CURL_PUSH_DENY@

    __defined at:__ @multi.h 496:9@

    __exported by:__ @curl\/curl.h@
-}
cURL_PUSH_DENY :: BG.CInt
cURL_PUSH_DENY = (1 :: BG.CInt)

{-| __C declaration:__ @macro CURL_PUSH_ERROROUT@

    __defined at:__ @multi.h 497:9@

    __exported by:__ @curl\/curl.h@
-}
cURL_PUSH_ERROROUT :: BG.CInt
cURL_PUSH_ERROROUT = (2 :: BG.CInt)

{-| __C declaration:__ @struct curl_pushheaders@

    __defined at:__ @multi.h 499:8@

    __exported by:__ @curl\/curl.h@
-}
data Curl_pushheaders

{-| Auxiliary type used by 'Curl_push_callback'

    __C declaration:__ @curl_push_callback@

    __defined at:__ @multi.h 506:15@

    __exported by:__ @curl\/curl.h@
-}
newtype Curl_push_callback_Aux = Curl_push_callback_Aux
  { unwrapCurl_push_callback_Aux :: BG.Ptr Generated.Curl.Curl.CURL -> BG.Ptr Generated.Curl.Curl.CURL -> HsBindgen.Runtime.LibC.CSize -> BG.Ptr Curl_pushheaders -> BG.Ptr BG.Void -> IO BG.CInt
  }
  deriving stock (BG.Generic)

-- __unique:__ @toCurl_push_callback_Aux@
foreign import ccall safe "wrapper" hs_bindgen_0f755ad055df963e_base ::
     (BG.Ptr BG.Void -> BG.Ptr BG.Void -> HsBindgen.Runtime.LibC.CSize -> BG.Ptr BG.Void -> BG.Ptr BG.Void -> IO BG.CInt)
  -> IO (BG.FunPtr (BG.Ptr BG.Void -> BG.Ptr BG.Void -> HsBindgen.Runtime.LibC.CSize -> BG.Ptr BG.Void -> BG.Ptr BG.Void -> IO BG.CInt))

-- __unique:__ @toCurl_push_callback_Aux@
hs_bindgen_0f755ad055df963e ::
     Curl_push_callback_Aux
  -> IO (BG.FunPtr Curl_push_callback_Aux)
hs_bindgen_0f755ad055df963e =
  \fun0 ->
    fmap BG.castFunPtr (hs_bindgen_0f755ad055df963e_base (\x1 ->
                                                            \x2 ->
                                                              \x3 ->
                                                                \x4 ->
                                                                  \x5 ->
                                                                    fmap BG.toFFIType (BG.getField @"unwrapCurl_push_callback_Aux" fun0 (BG.fromFFIType x1) (BG.fromFFIType x2) (BG.fromFFIType x3) (BG.fromFFIType x4) (BG.fromFFIType x5))))

-- __unique:__ @fromCurl_push_callback_Aux@
foreign import ccall safe "dynamic" hs_bindgen_19729b84a8c7d80f_base ::
     BG.FunPtr (BG.Ptr BG.Void -> BG.Ptr BG.Void -> HsBindgen.Runtime.LibC.CSize -> BG.Ptr BG.Void -> BG.Ptr BG.Void -> IO BG.CInt)
  -> BG.Ptr BG.Void -> BG.Ptr BG.Void -> HsBindgen.Runtime.LibC.CSize -> BG.Ptr BG.Void -> BG.Ptr BG.Void -> IO BG.CInt

-- __unique:__ @fromCurl_push_callback_Aux@
hs_bindgen_19729b84a8c7d80f ::
     BG.FunPtr Curl_push_callback_Aux
  -> Curl_push_callback_Aux
hs_bindgen_19729b84a8c7d80f =
  \funPtr0 ->
    Curl_push_callback_Aux (\x1 ->
                              \x2 ->
                                \x3 ->
                                  \x4 ->
                                    \x5 ->
                                      fmap BG.fromFFIType (hs_bindgen_19729b84a8c7d80f_base (BG.castFunPtr funPtr0) (BG.toFFIType x1) (BG.toFFIType x2) (BG.toFFIType x3) (BG.toFFIType x4) (BG.toFFIType x5)))

instance BG.ToFunPtr Curl_push_callback_Aux where

  toFunPtr = hs_bindgen_0f755ad055df963e

instance BG.FromFunPtr Curl_push_callback_Aux where

  fromFunPtr = hs_bindgen_19729b84a8c7d80f

instance ( ty ~ (BG.Ptr Generated.Curl.Curl.CURL -> BG.Ptr Generated.Curl.Curl.CURL -> HsBindgen.Runtime.LibC.CSize -> BG.Ptr Curl_pushheaders -> BG.Ptr BG.Void -> IO BG.CInt)
         ) => BG.CompatHasField.HasField "unwrapCurl_push_callback_Aux" Curl_push_callback_Aux ty where

  hasField =
    \x0 ->
      ( \y1 ->
          Curl_push_callback_Aux {unwrapCurl_push_callback_Aux = y1}
      , BG.getField @"unwrapCurl_push_callback_Aux" x0
      )

instance ( ty ~ (BG.Ptr Generated.Curl.Curl.CURL -> BG.Ptr Generated.Curl.Curl.CURL -> HsBindgen.Runtime.LibC.CSize -> BG.Ptr Curl_pushheaders -> BG.Ptr BG.Void -> IO BG.CInt)
         ) => BG.HasField "unwrapCurl_push_callback_Aux" (BG.Ptr Curl_push_callback_Aux) (BG.Ptr ty) where

  getField =
    HasCField.fromPtr (BG.Proxy @"unwrapCurl_push_callback_Aux")

instance HasCField.HasCField Curl_push_callback_Aux "unwrapCurl_push_callback_Aux" where

  type CFieldType Curl_push_callback_Aux "unwrapCurl_push_callback_Aux" =
    BG.Ptr Generated.Curl.Curl.CURL -> BG.Ptr Generated.Curl.Curl.CURL -> HsBindgen.Runtime.LibC.CSize -> BG.Ptr Curl_pushheaders -> BG.Ptr BG.Void -> IO BG.CInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @curl_push_callback@

    __defined at:__ @multi.h 506:15@

    __exported by:__ @curl\/curl.h@
-}
newtype Curl_push_callback = Curl_push_callback
  { unwrapCurl_push_callback :: BG.FunPtr Curl_push_callback_Aux
  }
  deriving stock (Eq, BG.Generic, Ord, Show)
  deriving newtype
    ( BG.HasFFIType
    , Marshal.ReadRaw
    , Marshal.StaticSize
    , BG.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ BG.FunPtr Curl_push_callback_Aux
         ) => BG.CompatHasField.HasField "unwrapCurl_push_callback" Curl_push_callback ty where

  hasField =
    \x0 ->
      ( \y1 ->
          Curl_push_callback {unwrapCurl_push_callback = y1}
      , BG.getField @"unwrapCurl_push_callback" x0
      )

instance ( ty ~ BG.FunPtr Curl_push_callback_Aux
         ) => BG.HasField "unwrapCurl_push_callback" (BG.Ptr Curl_push_callback) (BG.Ptr ty) where

  getField =
    HasCField.fromPtr (BG.Proxy @"unwrapCurl_push_callback")

instance HasCField.HasCField Curl_push_callback "unwrapCurl_push_callback" where

  type CFieldType Curl_push_callback "unwrapCurl_push_callback" =
    BG.FunPtr Curl_push_callback_Aux

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @macro CURLMNOTIFY_INFO_READ@

    __defined at:__ @multi.h 529:9@

    __exported by:__ @curl\/curl.h@
-}
cURLMNOTIFY_INFO_READ :: BG.CInt
cURLMNOTIFY_INFO_READ = (0 :: BG.CInt)

{-| __C declaration:__ @macro CURLMNOTIFY_EASY_DONE@

    __defined at:__ @multi.h 530:9@

    __exported by:__ @curl\/curl.h@
-}
cURLMNOTIFY_EASY_DONE :: BG.CInt
cURLMNOTIFY_EASY_DONE = (1 :: BG.CInt)

{-| Auxiliary type used by 'Curl_notify_callback'

    __C declaration:__ @curl_notify_callback@

    __defined at:__ @multi.h 535:16@

    __exported by:__ @curl\/curl.h@
-}
newtype Curl_notify_callback_Aux = Curl_notify_callback_Aux
  { unwrapCurl_notify_callback_Aux :: BG.Ptr CURLM -> BG.CUInt -> BG.Ptr Generated.Curl.Curl.CURL -> BG.Ptr BG.Void -> IO ()
  }
  deriving stock (BG.Generic)

-- __unique:__ @toCurl_notify_callback_Aux@
foreign import ccall safe "wrapper" hs_bindgen_10a9f25de289da08_base ::
     (BG.Ptr BG.Void -> BG.CUInt -> BG.Ptr BG.Void -> BG.Ptr BG.Void -> IO ())
  -> IO (BG.FunPtr (BG.Ptr BG.Void -> BG.CUInt -> BG.Ptr BG.Void -> BG.Ptr BG.Void -> IO ()))

-- __unique:__ @toCurl_notify_callback_Aux@
hs_bindgen_10a9f25de289da08 ::
     Curl_notify_callback_Aux
  -> IO (BG.FunPtr Curl_notify_callback_Aux)
hs_bindgen_10a9f25de289da08 =
  \fun0 ->
    fmap BG.castFunPtr (hs_bindgen_10a9f25de289da08_base (\x1 ->
                                                            \x2 ->
                                                              \x3 ->
                                                                \x4 ->
                                                                  BG.getField @"unwrapCurl_notify_callback_Aux" fun0 (BG.fromFFIType x1) (BG.fromFFIType x2) (BG.fromFFIType x3) (BG.fromFFIType x4)))

-- __unique:__ @fromCurl_notify_callback_Aux@
foreign import ccall safe "dynamic" hs_bindgen_c78eaf9cfee876a6_base ::
     BG.FunPtr (BG.Ptr BG.Void -> BG.CUInt -> BG.Ptr BG.Void -> BG.Ptr BG.Void -> IO ())
  -> BG.Ptr BG.Void -> BG.CUInt -> BG.Ptr BG.Void -> BG.Ptr BG.Void -> IO ()

-- __unique:__ @fromCurl_notify_callback_Aux@
hs_bindgen_c78eaf9cfee876a6 ::
     BG.FunPtr Curl_notify_callback_Aux
  -> Curl_notify_callback_Aux
hs_bindgen_c78eaf9cfee876a6 =
  \funPtr0 ->
    Curl_notify_callback_Aux (\x1 ->
                                \x2 ->
                                  \x3 ->
                                    \x4 ->
                                      hs_bindgen_c78eaf9cfee876a6_base (BG.castFunPtr funPtr0) (BG.toFFIType x1) (BG.toFFIType x2) (BG.toFFIType x3) (BG.toFFIType x4))

instance BG.ToFunPtr Curl_notify_callback_Aux where

  toFunPtr = hs_bindgen_10a9f25de289da08

instance BG.FromFunPtr Curl_notify_callback_Aux where

  fromFunPtr = hs_bindgen_c78eaf9cfee876a6

instance ( ty ~ (BG.Ptr CURLM -> BG.CUInt -> BG.Ptr Generated.Curl.Curl.CURL -> BG.Ptr BG.Void -> IO ())
         ) => BG.CompatHasField.HasField "unwrapCurl_notify_callback_Aux" Curl_notify_callback_Aux ty where

  hasField =
    \x0 ->
      ( \y1 ->
          Curl_notify_callback_Aux {unwrapCurl_notify_callback_Aux = y1}
      , BG.getField @"unwrapCurl_notify_callback_Aux" x0
      )

instance ( ty ~ (BG.Ptr CURLM -> BG.CUInt -> BG.Ptr Generated.Curl.Curl.CURL -> BG.Ptr BG.Void -> IO ())
         ) => BG.HasField "unwrapCurl_notify_callback_Aux" (BG.Ptr Curl_notify_callback_Aux) (BG.Ptr ty) where

  getField =
    HasCField.fromPtr (BG.Proxy @"unwrapCurl_notify_callback_Aux")

instance HasCField.HasCField Curl_notify_callback_Aux "unwrapCurl_notify_callback_Aux" where

  type CFieldType Curl_notify_callback_Aux "unwrapCurl_notify_callback_Aux" =
    BG.Ptr CURLM -> BG.CUInt -> BG.Ptr Generated.Curl.Curl.CURL -> BG.Ptr BG.Void -> IO ()

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @curl_notify_callback@

    __defined at:__ @multi.h 535:16@

    __exported by:__ @curl\/curl.h@
-}
newtype Curl_notify_callback = Curl_notify_callback
  { unwrapCurl_notify_callback :: BG.FunPtr Curl_notify_callback_Aux
  }
  deriving stock (Eq, BG.Generic, Ord, Show)
  deriving newtype
    ( BG.HasFFIType
    , Marshal.ReadRaw
    , Marshal.StaticSize
    , BG.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ BG.FunPtr Curl_notify_callback_Aux
         ) => BG.CompatHasField.HasField "unwrapCurl_notify_callback" Curl_notify_callback ty where

  hasField =
    \x0 ->
      ( \y1 ->
          Curl_notify_callback {unwrapCurl_notify_callback = y1}
      , BG.getField @"unwrapCurl_notify_callback" x0
      )

instance ( ty ~ BG.FunPtr Curl_notify_callback_Aux
         ) => BG.HasField "unwrapCurl_notify_callback" (BG.Ptr Curl_notify_callback) (BG.Ptr ty) where

  getField =
    HasCField.fromPtr (BG.Proxy @"unwrapCurl_notify_callback")

instance HasCField.HasCField Curl_notify_callback "unwrapCurl_notify_callback" where

  type CFieldType Curl_notify_callback "unwrapCurl_notify_callback" =
    BG.FunPtr Curl_notify_callback_Aux

  offset# = \_ -> \_ -> 0
