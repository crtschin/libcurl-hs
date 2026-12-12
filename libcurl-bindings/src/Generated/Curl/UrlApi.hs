{-# LANGUAGE DataKinds #-}
{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DerivingVia #-}
{-# LANGUAGE EmptyDataDecls #-}
{-# LANGUAGE ExplicitForAll #-}
{-# LANGUAGE FlexibleContexts #-}
{-# LANGUAGE FlexibleInstances #-}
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

module Generated.Curl.UrlApi
    ( Generated.Curl.UrlApi.CURLUcode(..)
    , pattern Generated.Curl.UrlApi.CURLUE_OK
    , pattern Generated.Curl.UrlApi.CURLUE_BAD_HANDLE
    , pattern Generated.Curl.UrlApi.CURLUE_BAD_PARTPOINTER
    , pattern Generated.Curl.UrlApi.CURLUE_MALFORMED_INPUT
    , pattern Generated.Curl.UrlApi.CURLUE_BAD_PORT_NUMBER
    , pattern Generated.Curl.UrlApi.CURLUE_UNSUPPORTED_SCHEME
    , pattern Generated.Curl.UrlApi.CURLUE_URLDECODE
    , pattern Generated.Curl.UrlApi.CURLUE_OUT_OF_MEMORY
    , pattern Generated.Curl.UrlApi.CURLUE_USER_NOT_ALLOWED
    , pattern Generated.Curl.UrlApi.CURLUE_UNKNOWN_PART
    , pattern Generated.Curl.UrlApi.CURLUE_NO_SCHEME
    , pattern Generated.Curl.UrlApi.CURLUE_NO_USER
    , pattern Generated.Curl.UrlApi.CURLUE_NO_PASSWORD
    , pattern Generated.Curl.UrlApi.CURLUE_NO_OPTIONS
    , pattern Generated.Curl.UrlApi.CURLUE_NO_HOST
    , pattern Generated.Curl.UrlApi.CURLUE_NO_PORT
    , pattern Generated.Curl.UrlApi.CURLUE_NO_QUERY
    , pattern Generated.Curl.UrlApi.CURLUE_NO_FRAGMENT
    , pattern Generated.Curl.UrlApi.CURLUE_NO_ZONEID
    , pattern Generated.Curl.UrlApi.CURLUE_BAD_FILE_URL
    , pattern Generated.Curl.UrlApi.CURLUE_BAD_FRAGMENT
    , pattern Generated.Curl.UrlApi.CURLUE_BAD_HOSTNAME
    , pattern Generated.Curl.UrlApi.CURLUE_BAD_IPV6
    , pattern Generated.Curl.UrlApi.CURLUE_BAD_LOGIN
    , pattern Generated.Curl.UrlApi.CURLUE_BAD_PASSWORD
    , pattern Generated.Curl.UrlApi.CURLUE_BAD_PATH
    , pattern Generated.Curl.UrlApi.CURLUE_BAD_QUERY
    , pattern Generated.Curl.UrlApi.CURLUE_BAD_SCHEME
    , pattern Generated.Curl.UrlApi.CURLUE_BAD_SLASHES
    , pattern Generated.Curl.UrlApi.CURLUE_BAD_USER
    , pattern Generated.Curl.UrlApi.CURLUE_LACKS_IDN
    , pattern Generated.Curl.UrlApi.CURLUE_TOO_LARGE
    , pattern Generated.Curl.UrlApi.CURLUE_LAST
    , Generated.Curl.UrlApi.CURLUPart(..)
    , pattern Generated.Curl.UrlApi.CURLUPART_URL
    , pattern Generated.Curl.UrlApi.CURLUPART_SCHEME
    , pattern Generated.Curl.UrlApi.CURLUPART_USER
    , pattern Generated.Curl.UrlApi.CURLUPART_PASSWORD
    , pattern Generated.Curl.UrlApi.CURLUPART_OPTIONS
    , pattern Generated.Curl.UrlApi.CURLUPART_HOST
    , pattern Generated.Curl.UrlApi.CURLUPART_PORT
    , pattern Generated.Curl.UrlApi.CURLUPART_PATH
    , pattern Generated.Curl.UrlApi.CURLUPART_QUERY
    , pattern Generated.Curl.UrlApi.CURLUPART_FRAGMENT
    , pattern Generated.Curl.UrlApi.CURLUPART_ZONEID
    , Generated.Curl.UrlApi.cURLU_DEFAULT_PORT
    , Generated.Curl.UrlApi.cURLU_NO_DEFAULT_PORT
    , Generated.Curl.UrlApi.cURLU_DEFAULT_SCHEME
    , Generated.Curl.UrlApi.cURLU_NON_SUPPORT_SCHEME
    , Generated.Curl.UrlApi.cURLU_PATH_AS_IS
    , Generated.Curl.UrlApi.cURLU_DISALLOW_USER
    , Generated.Curl.UrlApi.cURLU_URLDECODE
    , Generated.Curl.UrlApi.cURLU_URLENCODE
    , Generated.Curl.UrlApi.cURLU_APPENDQUERY
    , Generated.Curl.UrlApi.cURLU_GUESS_SCHEME
    , Generated.Curl.UrlApi.cURLU_NO_AUTHORITY
    , Generated.Curl.UrlApi.cURLU_ALLOW_SPACE
    , Generated.Curl.UrlApi.cURLU_PUNYCODE
    , Generated.Curl.UrlApi.cURLU_PUNY2IDN
    , Generated.Curl.UrlApi.cURLU_GET_EMPTY
    , Generated.Curl.UrlApi.cURLU_NO_GUESS_SCHEME
    , Generated.Curl.UrlApi.CURLU
    )
  where

import qualified C.Expr.HostPlatform
import qualified HsBindgen.Runtime.CEnum as CEnum
import qualified HsBindgen.Runtime.HasCField as HasCField
import qualified HsBindgen.Runtime.Marshal as Marshal
import qualified HsBindgen.Runtime.Support as BG
import qualified HsBindgen.Runtime.Support.CompatHasField as BG.CompatHasField
import Prelude ((<*>), Eq, Int, Ord, Read, Show, pure, type (~))

{-| __C declaration:__ @enum CURLUcode@

    __defined at:__ @urlapi.h 34:9@

    __exported by:__ @curl\/curl.h@
-}
newtype CURLUcode = CURLUcode
  { unwrapCURLUcode :: BG.CUInt
  }
  deriving stock (Eq, BG.Generic, Ord)
  deriving newtype (BG.HasFFIType)

instance Marshal.StaticSize CURLUcode where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw CURLUcode where

  readRaw =
    \ptr0 ->
          pure CURLUcode
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw CURLUcode where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          CURLUcode unwrapCURLUcode2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCURLUcode2

deriving via Marshal.EquivStorable CURLUcode instance BG.Storable CURLUcode

deriving via BG.CUInt instance BG.Prim CURLUcode

instance CEnum.CEnum CURLUcode where

  type CEnumZ CURLUcode = BG.CUInt

  toCEnum = CURLUcode

  fromCEnum = BG.getField @"unwrapCURLUcode"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [ (0, BG.singleton "CURLUE_OK")
                                   , (1, BG.singleton "CURLUE_BAD_HANDLE")
                                   , (2, BG.singleton "CURLUE_BAD_PARTPOINTER")
                                   , (3, BG.singleton "CURLUE_MALFORMED_INPUT")
                                   , (4, BG.singleton "CURLUE_BAD_PORT_NUMBER")
                                   , (5, BG.singleton "CURLUE_UNSUPPORTED_SCHEME")
                                   , (6, BG.singleton "CURLUE_URLDECODE")
                                   , (7, BG.singleton "CURLUE_OUT_OF_MEMORY")
                                   , (8, BG.singleton "CURLUE_USER_NOT_ALLOWED")
                                   , (9, BG.singleton "CURLUE_UNKNOWN_PART")
                                   , (10, BG.singleton "CURLUE_NO_SCHEME")
                                   , (11, BG.singleton "CURLUE_NO_USER")
                                   , (12, BG.singleton "CURLUE_NO_PASSWORD")
                                   , (13, BG.singleton "CURLUE_NO_OPTIONS")
                                   , (14, BG.singleton "CURLUE_NO_HOST")
                                   , (15, BG.singleton "CURLUE_NO_PORT")
                                   , (16, BG.singleton "CURLUE_NO_QUERY")
                                   , (17, BG.singleton "CURLUE_NO_FRAGMENT")
                                   , (18, BG.singleton "CURLUE_NO_ZONEID")
                                   , (19, BG.singleton "CURLUE_BAD_FILE_URL")
                                   , (20, BG.singleton "CURLUE_BAD_FRAGMENT")
                                   , (21, BG.singleton "CURLUE_BAD_HOSTNAME")
                                   , (22, BG.singleton "CURLUE_BAD_IPV6")
                                   , (23, BG.singleton "CURLUE_BAD_LOGIN")
                                   , (24, BG.singleton "CURLUE_BAD_PASSWORD")
                                   , (25, BG.singleton "CURLUE_BAD_PATH")
                                   , (26, BG.singleton "CURLUE_BAD_QUERY")
                                   , (27, BG.singleton "CURLUE_BAD_SCHEME")
                                   , (28, BG.singleton "CURLUE_BAD_SLASHES")
                                   , (29, BG.singleton "CURLUE_BAD_USER")
                                   , (30, BG.singleton "CURLUE_LACKS_IDN")
                                   , (31, BG.singleton "CURLUE_TOO_LARGE")
                                   , (32, BG.singleton "CURLUE_LAST")
                                   ]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "CURLUcode"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "CURLUcode"

  isDeclared = CEnum.seqIsDeclared

  mkDeclared = CEnum.seqMkDeclared

instance CEnum.SequentialCEnum CURLUcode where

  minDeclaredValue = CURLUE_OK

  maxDeclaredValue = CURLUE_LAST

instance Show CURLUcode where

  showsPrec = CEnum.shows

instance Read CURLUcode where

  readPrec = CEnum.readPrec

  readList = BG.readListDefault

  readListPrec = BG.readListPrecDefault

instance ( ty ~ BG.CUInt
         ) => BG.CompatHasField.HasField "unwrapCURLUcode" CURLUcode ty where

  hasField =
    \x0 ->
      (\y1 ->
         CURLUcode {unwrapCURLUcode = y1}, BG.getField @"unwrapCURLUcode" x0)

instance ( ty ~ BG.CUInt
         ) => BG.HasField "unwrapCURLUcode" (BG.Ptr CURLUcode) (BG.Ptr ty) where

  getField =
    HasCField.fromPtr (BG.Proxy @"unwrapCURLUcode")

instance HasCField.HasCField CURLUcode "unwrapCURLUcode" where

  type CFieldType CURLUcode "unwrapCURLUcode" =
    BG.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURLUE_OK@

    __defined at:__ @urlapi.h 35:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUE_OK :: CURLUcode
pattern CURLUE_OK = CURLUcode 0

{-| __C declaration:__ @CURLUE_BAD_HANDLE@

    __defined at:__ @urlapi.h 36:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUE_BAD_HANDLE :: CURLUcode
pattern CURLUE_BAD_HANDLE = CURLUcode 1

{-| __C declaration:__ @CURLUE_BAD_PARTPOINTER@

    __defined at:__ @urlapi.h 37:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUE_BAD_PARTPOINTER :: CURLUcode
pattern CURLUE_BAD_PARTPOINTER = CURLUcode 2

{-| __C declaration:__ @CURLUE_MALFORMED_INPUT@

    __defined at:__ @urlapi.h 38:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUE_MALFORMED_INPUT :: CURLUcode
pattern CURLUE_MALFORMED_INPUT = CURLUcode 3

{-| __C declaration:__ @CURLUE_BAD_PORT_NUMBER@

    __defined at:__ @urlapi.h 39:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUE_BAD_PORT_NUMBER :: CURLUcode
pattern CURLUE_BAD_PORT_NUMBER = CURLUcode 4

{-| __C declaration:__ @CURLUE_UNSUPPORTED_SCHEME@

    __defined at:__ @urlapi.h 40:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUE_UNSUPPORTED_SCHEME :: CURLUcode
pattern CURLUE_UNSUPPORTED_SCHEME = CURLUcode 5

{-| __C declaration:__ @CURLUE_URLDECODE@

    __defined at:__ @urlapi.h 41:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUE_URLDECODE :: CURLUcode
pattern CURLUE_URLDECODE = CURLUcode 6

{-| __C declaration:__ @CURLUE_OUT_OF_MEMORY@

    __defined at:__ @urlapi.h 42:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUE_OUT_OF_MEMORY :: CURLUcode
pattern CURLUE_OUT_OF_MEMORY = CURLUcode 7

{-| __C declaration:__ @CURLUE_USER_NOT_ALLOWED@

    __defined at:__ @urlapi.h 43:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUE_USER_NOT_ALLOWED :: CURLUcode
pattern CURLUE_USER_NOT_ALLOWED = CURLUcode 8

{-| __C declaration:__ @CURLUE_UNKNOWN_PART@

    __defined at:__ @urlapi.h 44:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUE_UNKNOWN_PART :: CURLUcode
pattern CURLUE_UNKNOWN_PART = CURLUcode 9

{-| __C declaration:__ @CURLUE_NO_SCHEME@

    __defined at:__ @urlapi.h 45:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUE_NO_SCHEME :: CURLUcode
pattern CURLUE_NO_SCHEME = CURLUcode 10

{-| __C declaration:__ @CURLUE_NO_USER@

    __defined at:__ @urlapi.h 46:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUE_NO_USER :: CURLUcode
pattern CURLUE_NO_USER = CURLUcode 11

{-| __C declaration:__ @CURLUE_NO_PASSWORD@

    __defined at:__ @urlapi.h 47:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUE_NO_PASSWORD :: CURLUcode
pattern CURLUE_NO_PASSWORD = CURLUcode 12

{-| __C declaration:__ @CURLUE_NO_OPTIONS@

    __defined at:__ @urlapi.h 48:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUE_NO_OPTIONS :: CURLUcode
pattern CURLUE_NO_OPTIONS = CURLUcode 13

{-| __C declaration:__ @CURLUE_NO_HOST@

    __defined at:__ @urlapi.h 49:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUE_NO_HOST :: CURLUcode
pattern CURLUE_NO_HOST = CURLUcode 14

{-| __C declaration:__ @CURLUE_NO_PORT@

    __defined at:__ @urlapi.h 50:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUE_NO_PORT :: CURLUcode
pattern CURLUE_NO_PORT = CURLUcode 15

{-| __C declaration:__ @CURLUE_NO_QUERY@

    __defined at:__ @urlapi.h 51:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUE_NO_QUERY :: CURLUcode
pattern CURLUE_NO_QUERY = CURLUcode 16

{-| __C declaration:__ @CURLUE_NO_FRAGMENT@

    __defined at:__ @urlapi.h 52:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUE_NO_FRAGMENT :: CURLUcode
pattern CURLUE_NO_FRAGMENT = CURLUcode 17

{-| __C declaration:__ @CURLUE_NO_ZONEID@

    __defined at:__ @urlapi.h 53:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUE_NO_ZONEID :: CURLUcode
pattern CURLUE_NO_ZONEID = CURLUcode 18

{-| __C declaration:__ @CURLUE_BAD_FILE_URL@

    __defined at:__ @urlapi.h 54:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUE_BAD_FILE_URL :: CURLUcode
pattern CURLUE_BAD_FILE_URL = CURLUcode 19

{-| __C declaration:__ @CURLUE_BAD_FRAGMENT@

    __defined at:__ @urlapi.h 55:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUE_BAD_FRAGMENT :: CURLUcode
pattern CURLUE_BAD_FRAGMENT = CURLUcode 20

{-| __C declaration:__ @CURLUE_BAD_HOSTNAME@

    __defined at:__ @urlapi.h 56:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUE_BAD_HOSTNAME :: CURLUcode
pattern CURLUE_BAD_HOSTNAME = CURLUcode 21

{-| __C declaration:__ @CURLUE_BAD_IPV6@

    __defined at:__ @urlapi.h 57:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUE_BAD_IPV6 :: CURLUcode
pattern CURLUE_BAD_IPV6 = CURLUcode 22

{-| __C declaration:__ @CURLUE_BAD_LOGIN@

    __defined at:__ @urlapi.h 58:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUE_BAD_LOGIN :: CURLUcode
pattern CURLUE_BAD_LOGIN = CURLUcode 23

{-| __C declaration:__ @CURLUE_BAD_PASSWORD@

    __defined at:__ @urlapi.h 59:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUE_BAD_PASSWORD :: CURLUcode
pattern CURLUE_BAD_PASSWORD = CURLUcode 24

{-| __C declaration:__ @CURLUE_BAD_PATH@

    __defined at:__ @urlapi.h 60:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUE_BAD_PATH :: CURLUcode
pattern CURLUE_BAD_PATH = CURLUcode 25

{-| __C declaration:__ @CURLUE_BAD_QUERY@

    __defined at:__ @urlapi.h 61:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUE_BAD_QUERY :: CURLUcode
pattern CURLUE_BAD_QUERY = CURLUcode 26

{-| __C declaration:__ @CURLUE_BAD_SCHEME@

    __defined at:__ @urlapi.h 62:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUE_BAD_SCHEME :: CURLUcode
pattern CURLUE_BAD_SCHEME = CURLUcode 27

{-| __C declaration:__ @CURLUE_BAD_SLASHES@

    __defined at:__ @urlapi.h 63:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUE_BAD_SLASHES :: CURLUcode
pattern CURLUE_BAD_SLASHES = CURLUcode 28

{-| __C declaration:__ @CURLUE_BAD_USER@

    __defined at:__ @urlapi.h 64:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUE_BAD_USER :: CURLUcode
pattern CURLUE_BAD_USER = CURLUcode 29

{-| __C declaration:__ @CURLUE_LACKS_IDN@

    __defined at:__ @urlapi.h 65:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUE_LACKS_IDN :: CURLUcode
pattern CURLUE_LACKS_IDN = CURLUcode 30

{-| __C declaration:__ @CURLUE_TOO_LARGE@

    __defined at:__ @urlapi.h 66:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUE_TOO_LARGE :: CURLUcode
pattern CURLUE_TOO_LARGE = CURLUcode 31

{-| __C declaration:__ @CURLUE_LAST@

    __defined at:__ @urlapi.h 67:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUE_LAST :: CURLUcode
pattern CURLUE_LAST = CURLUcode 32

{-| __C declaration:__ @enum CURLUPart@

    __defined at:__ @urlapi.h 70:9@

    __exported by:__ @curl\/curl.h@
-}
newtype CURLUPart = CURLUPart
  { unwrapCURLUPart :: BG.CUInt
  }
  deriving stock (Eq, BG.Generic, Ord)
  deriving newtype (BG.HasFFIType)

instance Marshal.StaticSize CURLUPart where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw CURLUPart where

  readRaw =
    \ptr0 ->
          pure CURLUPart
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw CURLUPart where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          CURLUPart unwrapCURLUPart2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCURLUPart2

deriving via Marshal.EquivStorable CURLUPart instance BG.Storable CURLUPart

deriving via BG.CUInt instance BG.Prim CURLUPart

instance CEnum.CEnum CURLUPart where

  type CEnumZ CURLUPart = BG.CUInt

  toCEnum = CURLUPart

  fromCEnum = BG.getField @"unwrapCURLUPart"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [ (0, BG.singleton "CURLUPART_URL")
                                   , (1, BG.singleton "CURLUPART_SCHEME")
                                   , (2, BG.singleton "CURLUPART_USER")
                                   , (3, BG.singleton "CURLUPART_PASSWORD")
                                   , (4, BG.singleton "CURLUPART_OPTIONS")
                                   , (5, BG.singleton "CURLUPART_HOST")
                                   , (6, BG.singleton "CURLUPART_PORT")
                                   , (7, BG.singleton "CURLUPART_PATH")
                                   , (8, BG.singleton "CURLUPART_QUERY")
                                   , (9, BG.singleton "CURLUPART_FRAGMENT")
                                   , (10, BG.singleton "CURLUPART_ZONEID")
                                   ]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "CURLUPart"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "CURLUPart"

  isDeclared = CEnum.seqIsDeclared

  mkDeclared = CEnum.seqMkDeclared

instance CEnum.SequentialCEnum CURLUPart where

  minDeclaredValue = CURLUPART_URL

  maxDeclaredValue = CURLUPART_ZONEID

instance Show CURLUPart where

  showsPrec = CEnum.shows

instance Read CURLUPart where

  readPrec = CEnum.readPrec

  readList = BG.readListDefault

  readListPrec = BG.readListPrecDefault

instance ( ty ~ BG.CUInt
         ) => BG.CompatHasField.HasField "unwrapCURLUPart" CURLUPart ty where

  hasField =
    \x0 ->
      (\y1 ->
         CURLUPart {unwrapCURLUPart = y1}, BG.getField @"unwrapCURLUPart" x0)

instance ( ty ~ BG.CUInt
         ) => BG.HasField "unwrapCURLUPart" (BG.Ptr CURLUPart) (BG.Ptr ty) where

  getField =
    HasCField.fromPtr (BG.Proxy @"unwrapCURLUPart")

instance HasCField.HasCField CURLUPart "unwrapCURLUPart" where

  type CFieldType CURLUPart "unwrapCURLUPart" =
    BG.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURLUPART_URL@

    __defined at:__ @urlapi.h 71:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUPART_URL :: CURLUPart
pattern CURLUPART_URL = CURLUPart 0

{-| __C declaration:__ @CURLUPART_SCHEME@

    __defined at:__ @urlapi.h 72:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUPART_SCHEME :: CURLUPart
pattern CURLUPART_SCHEME = CURLUPart 1

{-| __C declaration:__ @CURLUPART_USER@

    __defined at:__ @urlapi.h 73:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUPART_USER :: CURLUPart
pattern CURLUPART_USER = CURLUPart 2

{-| __C declaration:__ @CURLUPART_PASSWORD@

    __defined at:__ @urlapi.h 74:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUPART_PASSWORD :: CURLUPart
pattern CURLUPART_PASSWORD = CURLUPart 3

{-| __C declaration:__ @CURLUPART_OPTIONS@

    __defined at:__ @urlapi.h 75:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUPART_OPTIONS :: CURLUPart
pattern CURLUPART_OPTIONS = CURLUPart 4

{-| __C declaration:__ @CURLUPART_HOST@

    __defined at:__ @urlapi.h 76:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUPART_HOST :: CURLUPart
pattern CURLUPART_HOST = CURLUPart 5

{-| __C declaration:__ @CURLUPART_PORT@

    __defined at:__ @urlapi.h 77:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUPART_PORT :: CURLUPart
pattern CURLUPART_PORT = CURLUPart 6

{-| __C declaration:__ @CURLUPART_PATH@

    __defined at:__ @urlapi.h 78:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUPART_PATH :: CURLUPart
pattern CURLUPART_PATH = CURLUPart 7

{-| __C declaration:__ @CURLUPART_QUERY@

    __defined at:__ @urlapi.h 79:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUPART_QUERY :: CURLUPart
pattern CURLUPART_QUERY = CURLUPart 8

{-| __C declaration:__ @CURLUPART_FRAGMENT@

    __defined at:__ @urlapi.h 80:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUPART_FRAGMENT :: CURLUPart
pattern CURLUPART_FRAGMENT = CURLUPart 9

{-| __C declaration:__ @CURLUPART_ZONEID@

    __defined at:__ @urlapi.h 81:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLUPART_ZONEID :: CURLUPart
pattern CURLUPART_ZONEID = CURLUPart 10

{-| __C declaration:__ @macro CURLU_DEFAULT_PORT@

    __defined at:__ @urlapi.h 84:9@

    __exported by:__ @curl\/curl.h@
-}
cURLU_DEFAULT_PORT :: BG.CInt
cURLU_DEFAULT_PORT =
  (C.Expr.HostPlatform.<<) (1 :: BG.CInt) (0 :: BG.CInt)

{-| __C declaration:__ @macro CURLU_NO_DEFAULT_PORT@

    __defined at:__ @urlapi.h 85:9@

    __exported by:__ @curl\/curl.h@
-}
cURLU_NO_DEFAULT_PORT :: BG.CInt
cURLU_NO_DEFAULT_PORT =
  (C.Expr.HostPlatform.<<) (1 :: BG.CInt) (1 :: BG.CInt)

{-| __C declaration:__ @macro CURLU_DEFAULT_SCHEME@

    __defined at:__ @urlapi.h 88:9@

    __exported by:__ @curl\/curl.h@
-}
cURLU_DEFAULT_SCHEME :: BG.CInt
cURLU_DEFAULT_SCHEME =
  (C.Expr.HostPlatform.<<) (1 :: BG.CInt) (2 :: BG.CInt)

{-| __C declaration:__ @macro CURLU_NON_SUPPORT_SCHEME@

    __defined at:__ @urlapi.h 90:9@

    __exported by:__ @curl\/curl.h@
-}
cURLU_NON_SUPPORT_SCHEME :: BG.CInt
cURLU_NON_SUPPORT_SCHEME =
  (C.Expr.HostPlatform.<<) (1 :: BG.CInt) (3 :: BG.CInt)

{-| __C declaration:__ @macro CURLU_PATH_AS_IS@

    __defined at:__ @urlapi.h 91:9@

    __exported by:__ @curl\/curl.h@
-}
cURLU_PATH_AS_IS :: BG.CInt
cURLU_PATH_AS_IS =
  (C.Expr.HostPlatform.<<) (1 :: BG.CInt) (4 :: BG.CInt)

{-| __C declaration:__ @macro CURLU_DISALLOW_USER@

    __defined at:__ @urlapi.h 92:9@

    __exported by:__ @curl\/curl.h@
-}
cURLU_DISALLOW_USER :: BG.CInt
cURLU_DISALLOW_USER =
  (C.Expr.HostPlatform.<<) (1 :: BG.CInt) (5 :: BG.CInt)

{-| __C declaration:__ @macro CURLU_URLDECODE@

    __defined at:__ @urlapi.h 93:9@

    __exported by:__ @curl\/curl.h@
-}
cURLU_URLDECODE :: BG.CInt
cURLU_URLDECODE =
  (C.Expr.HostPlatform.<<) (1 :: BG.CInt) (6 :: BG.CInt)

{-| __C declaration:__ @macro CURLU_URLENCODE@

    __defined at:__ @urlapi.h 94:9@

    __exported by:__ @curl\/curl.h@
-}
cURLU_URLENCODE :: BG.CInt
cURLU_URLENCODE =
  (C.Expr.HostPlatform.<<) (1 :: BG.CInt) (7 :: BG.CInt)

{-| __C declaration:__ @macro CURLU_APPENDQUERY@

    __defined at:__ @urlapi.h 95:9@

    __exported by:__ @curl\/curl.h@
-}
cURLU_APPENDQUERY :: BG.CInt
cURLU_APPENDQUERY =
  (C.Expr.HostPlatform.<<) (1 :: BG.CInt) (8 :: BG.CInt)

{-| __C declaration:__ @macro CURLU_GUESS_SCHEME@

    __defined at:__ @urlapi.h 96:9@

    __exported by:__ @curl\/curl.h@
-}
cURLU_GUESS_SCHEME :: BG.CInt
cURLU_GUESS_SCHEME =
  (C.Expr.HostPlatform.<<) (1 :: BG.CInt) (9 :: BG.CInt)

{-| __C declaration:__ @macro CURLU_NO_AUTHORITY@

    __defined at:__ @urlapi.h 97:9@

    __exported by:__ @curl\/curl.h@
-}
cURLU_NO_AUTHORITY :: BG.CInt
cURLU_NO_AUTHORITY =
  (C.Expr.HostPlatform.<<) (1 :: BG.CInt) (10 :: BG.CInt)

{-| __C declaration:__ @macro CURLU_ALLOW_SPACE@

    __defined at:__ @urlapi.h 99:9@

    __exported by:__ @curl\/curl.h@
-}
cURLU_ALLOW_SPACE :: BG.CInt
cURLU_ALLOW_SPACE =
  (C.Expr.HostPlatform.<<) (1 :: BG.CInt) (11 :: BG.CInt)

{-| __C declaration:__ @macro CURLU_PUNYCODE@

    __defined at:__ @urlapi.h 100:9@

    __exported by:__ @curl\/curl.h@
-}
cURLU_PUNYCODE :: BG.CInt
cURLU_PUNYCODE =
  (C.Expr.HostPlatform.<<) (1 :: BG.CInt) (12 :: BG.CInt)

{-| __C declaration:__ @macro CURLU_PUNY2IDN@

    __defined at:__ @urlapi.h 101:9@

    __exported by:__ @curl\/curl.h@
-}
cURLU_PUNY2IDN :: BG.CInt
cURLU_PUNY2IDN =
  (C.Expr.HostPlatform.<<) (1 :: BG.CInt) (13 :: BG.CInt)

{-| __C declaration:__ @macro CURLU_GET_EMPTY@

    __defined at:__ @urlapi.h 102:9@

    __exported by:__ @curl\/curl.h@
-}
cURLU_GET_EMPTY :: BG.CInt
cURLU_GET_EMPTY =
  (C.Expr.HostPlatform.<<) (1 :: BG.CInt) (14 :: BG.CInt)

{-| __C declaration:__ @macro CURLU_NO_GUESS_SCHEME@

    __defined at:__ @urlapi.h 105:9@

    __exported by:__ @curl\/curl.h@
-}
cURLU_NO_GUESS_SCHEME :: BG.CInt
cURLU_NO_GUESS_SCHEME =
  (C.Expr.HostPlatform.<<) (1 :: BG.CInt) (15 :: BG.CInt)

{-| __C declaration:__ @struct Curl_URL@

    __defined at:__ @urlapi.h 107:16@

    __exported by:__ @curl\/curl.h@
-}
data CURLU
