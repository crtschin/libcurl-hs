{-# LANGUAGE DataKinds #-}
{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DerivingVia #-}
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

module Generated.Curl.Options
    ( Generated.Curl.Options.Curl_easytype(..)
    , pattern Generated.Curl.Options.CURLOT_LONG
    , pattern Generated.Curl.Options.CURLOT_VALUES
    , pattern Generated.Curl.Options.CURLOT_OFF_T
    , pattern Generated.Curl.Options.CURLOT_OBJECT
    , pattern Generated.Curl.Options.CURLOT_STRING
    , pattern Generated.Curl.Options.CURLOT_SLIST
    , pattern Generated.Curl.Options.CURLOT_CBPTR
    , pattern Generated.Curl.Options.CURLOT_BLOB
    , pattern Generated.Curl.Options.CURLOT_FUNCTION
    , Generated.Curl.Options.cURLOT_FLAG_ALIAS
    , Generated.Curl.Options.Curl_easyoption(..)
    )
  where

import qualified C.Expr.HostPlatform
import qualified Generated.Curl.Curl
import qualified HsBindgen.Runtime.CEnum as CEnum
import qualified HsBindgen.Runtime.HasCField as HasCField
import qualified HsBindgen.Runtime.Marshal as Marshal
import qualified HsBindgen.Runtime.PtrConst as PtrConst
import qualified HsBindgen.Runtime.Struct as Struct
import qualified HsBindgen.Runtime.Support as BG
import qualified HsBindgen.Runtime.Support.CompatHasField as BG.CompatHasField
import Prelude ((<*>), (>>), Eq, Int, Ord, Read, Show, pure, type (~))

{-| __C declaration:__ @enum curl_easytype@

    __defined at:__ @options.h 31:9@

    __exported by:__ @curl\/curl.h@
-}
newtype Curl_easytype = Curl_easytype
  { unwrapCurl_easytype :: BG.CUInt
  }
  deriving stock (Eq, BG.Generic, Ord)
  deriving newtype (BG.HasFFIType)

instance Marshal.StaticSize Curl_easytype where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw Curl_easytype where

  readRaw =
    \ptr0 ->
          pure Curl_easytype
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw Curl_easytype where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curl_easytype unwrapCurl_easytype2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCurl_easytype2

deriving via Marshal.EquivStorable Curl_easytype instance BG.Storable Curl_easytype

deriving via BG.CUInt instance BG.Prim Curl_easytype

instance CEnum.CEnum Curl_easytype where

  type CEnumZ Curl_easytype = BG.CUInt

  toCEnum = Curl_easytype

  fromCEnum = BG.getField @"unwrapCurl_easytype"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [ (0, BG.singleton "CURLOT_LONG")
                                   , (1, BG.singleton "CURLOT_VALUES")
                                   , (2, BG.singleton "CURLOT_OFF_T")
                                   , (3, BG.singleton "CURLOT_OBJECT")
                                   , (4, BG.singleton "CURLOT_STRING")
                                   , (5, BG.singleton "CURLOT_SLIST")
                                   , (6, BG.singleton "CURLOT_CBPTR")
                                   , (7, BG.singleton "CURLOT_BLOB")
                                   , (8, BG.singleton "CURLOT_FUNCTION")
                                   ]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "Curl_easytype"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "Curl_easytype"

  isDeclared = CEnum.seqIsDeclared

  mkDeclared = CEnum.seqMkDeclared

instance CEnum.SequentialCEnum Curl_easytype where

  minDeclaredValue = CURLOT_LONG

  maxDeclaredValue = CURLOT_FUNCTION

instance Show Curl_easytype where

  showsPrec = CEnum.shows

instance Read Curl_easytype where

  readPrec = CEnum.readPrec

  readList = BG.readListDefault

  readListPrec = BG.readListPrecDefault

instance ( ty ~ BG.CUInt
         ) => BG.CompatHasField.HasField "unwrapCurl_easytype" Curl_easytype ty where

  hasField =
    \x0 ->
      ( \y1 -> Curl_easytype {unwrapCurl_easytype = y1}
      , BG.getField @"unwrapCurl_easytype" x0
      )

instance ( ty ~ BG.CUInt
         ) => BG.HasField "unwrapCurl_easytype" (BG.Ptr Curl_easytype) (BG.Ptr ty) where

  getField =
    HasCField.fromPtr (BG.Proxy @"unwrapCurl_easytype")

instance HasCField.HasCField Curl_easytype "unwrapCurl_easytype" where

  type CFieldType Curl_easytype "unwrapCurl_easytype" =
    BG.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURLOT_LONG@

    __defined at:__ @options.h 32:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLOT_LONG :: Curl_easytype
pattern CURLOT_LONG = Curl_easytype 0

{-| __C declaration:__ @CURLOT_VALUES@

    __defined at:__ @options.h 33:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLOT_VALUES :: Curl_easytype
pattern CURLOT_VALUES = Curl_easytype 1

{-| __C declaration:__ @CURLOT_OFF_T@

    __defined at:__ @options.h 34:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLOT_OFF_T :: Curl_easytype
pattern CURLOT_OFF_T = Curl_easytype 2

{-| __C declaration:__ @CURLOT_OBJECT@

    __defined at:__ @options.h 35:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLOT_OBJECT :: Curl_easytype
pattern CURLOT_OBJECT = Curl_easytype 3

{-| __C declaration:__ @CURLOT_STRING@

    __defined at:__ @options.h 36:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLOT_STRING :: Curl_easytype
pattern CURLOT_STRING = Curl_easytype 4

{-| __C declaration:__ @CURLOT_SLIST@

    __defined at:__ @options.h 37:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLOT_SLIST :: Curl_easytype
pattern CURLOT_SLIST = Curl_easytype 5

{-| __C declaration:__ @CURLOT_CBPTR@

    __defined at:__ @options.h 38:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLOT_CBPTR :: Curl_easytype
pattern CURLOT_CBPTR = Curl_easytype 6

{-| __C declaration:__ @CURLOT_BLOB@

    __defined at:__ @options.h 39:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLOT_BLOB :: Curl_easytype
pattern CURLOT_BLOB = Curl_easytype 7

{-| __C declaration:__ @CURLOT_FUNCTION@

    __defined at:__ @options.h 40:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLOT_FUNCTION :: Curl_easytype
pattern CURLOT_FUNCTION = Curl_easytype 8

{-| __C declaration:__ @macro CURLOT_FLAG_ALIAS@

    __defined at:__ @options.h 47:9@

    __exported by:__ @curl\/curl.h@
-}
cURLOT_FLAG_ALIAS :: BG.CInt
cURLOT_FLAG_ALIAS =
  (C.Expr.HostPlatform.<<) (1 :: BG.CInt) (0 :: BG.CInt)

{-| __C declaration:__ @struct curl_easyoption@

    __defined at:__ @options.h 51:8@

    __exported by:__ @curl\/curl.h@
-}
data Curl_easyoption = Curl_easyoption
  { curl_easyoption_name :: PtrConst.PtrConst BG.CChar
    {- ^ __C declaration:__ @name@

         __defined at:__ @options.h 52:15@

         __exported by:__ @curl\/curl.h@
    -}
  , curl_easyoption_id :: Generated.Curl.Curl.CURLoption
    {- ^ __C declaration:__ @id@

         __defined at:__ @options.h 53:14@

         __exported by:__ @curl\/curl.h@
    -}
  , curl_easyoption_type :: Curl_easytype
    {- ^ __C declaration:__ @type@

         __defined at:__ @options.h 54:17@

         __exported by:__ @curl\/curl.h@
    -}
  , curl_easyoption_flags :: BG.CUInt
    {- ^ __C declaration:__ @flags@

         __defined at:__ @options.h 55:16@

         __exported by:__ @curl\/curl.h@
    -}
  }
  deriving stock (Eq, BG.Generic, Show)

instance Marshal.StaticSize Curl_easyoption where

  staticSizeOf = \_ -> (24 :: Int)

  staticAlignment = \_ -> (8 :: Int)

instance Marshal.ReadRaw Curl_easyoption where

  readRaw =
    \ptr0 ->
          pure Curl_easyoption
      <*> HasCField.readRaw (BG.Proxy @"curl_easyoption_name") ptr0
      <*> HasCField.readRaw (BG.Proxy @"curl_easyoption_id") ptr0
      <*> HasCField.readRaw (BG.Proxy @"curl_easyoption_type") ptr0
      <*> HasCField.readRaw (BG.Proxy @"curl_easyoption_flags") ptr0

instance Marshal.WriteRaw Curl_easyoption where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curl_easyoption
            curl_easyoption_name2
            curl_easyoption_id3
            curl_easyoption_type4
            curl_easyoption_flags5 ->
                 HasCField.writeRaw (BG.Proxy @"curl_easyoption_name") ptr0 curl_easyoption_name2
              >> HasCField.writeRaw (BG.Proxy @"curl_easyoption_id") ptr0 curl_easyoption_id3
              >> HasCField.writeRaw (BG.Proxy @"curl_easyoption_type") ptr0 curl_easyoption_type4
              >> HasCField.writeRaw (BG.Proxy @"curl_easyoption_flags") ptr0 curl_easyoption_flags5

deriving via Marshal.EquivStorable Curl_easyoption instance BG.Storable Curl_easyoption

deriving via Struct.IsStructViaReadRaw Curl_easyoption instance Struct.IsStruct Curl_easyoption

{-| __C declaration:__ @name@

    __defined at:__ @options.h 52:15@

    __exported by:__ @curl\/curl.h@
-}
instance ( ty ~ PtrConst.PtrConst BG.CChar
         ) => BG.CompatHasField.HasField "curl_easyoption_name" Curl_easyoption ty where

  hasField =
    \x0 ->
      ( \y1 ->
          Curl_easyoption { curl_easyoption_name = y1
                          , curl_easyoption_id = BG.getField @"curl_easyoption_id" x0
                          , curl_easyoption_type = BG.getField @"curl_easyoption_type" x0
                          , curl_easyoption_flags = BG.getField @"curl_easyoption_flags" x0
                          }
      , BG.getField @"curl_easyoption_name" x0
      )

instance ( ty ~ PtrConst.PtrConst BG.CChar
         ) => BG.HasField "curl_easyoption_name" (BG.Ptr Curl_easyoption) (BG.Ptr ty) where

  getField =
    HasCField.fromPtr (BG.Proxy @"curl_easyoption_name")

instance HasCField.HasCField Curl_easyoption "curl_easyoption_name" where

  type CFieldType Curl_easyoption "curl_easyoption_name" =
    PtrConst.PtrConst BG.CChar

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @id@

    __defined at:__ @options.h 53:14@

    __exported by:__ @curl\/curl.h@
-}
instance ( ty ~ Generated.Curl.Curl.CURLoption
         ) => BG.CompatHasField.HasField "curl_easyoption_id" Curl_easyoption ty where

  hasField =
    \x0 ->
      ( \y1 ->
          Curl_easyoption { curl_easyoption_id = y1
                          , curl_easyoption_name = BG.getField @"curl_easyoption_name" x0
                          , curl_easyoption_type = BG.getField @"curl_easyoption_type" x0
                          , curl_easyoption_flags = BG.getField @"curl_easyoption_flags" x0
                          }
      , BG.getField @"curl_easyoption_id" x0
      )

instance ( ty ~ Generated.Curl.Curl.CURLoption
         ) => BG.HasField "curl_easyoption_id" (BG.Ptr Curl_easyoption) (BG.Ptr ty) where

  getField =
    HasCField.fromPtr (BG.Proxy @"curl_easyoption_id")

instance HasCField.HasCField Curl_easyoption "curl_easyoption_id" where

  type CFieldType Curl_easyoption "curl_easyoption_id" =
    Generated.Curl.Curl.CURLoption

  offset# = \_ -> \_ -> 8

{-| __C declaration:__ @type@

    __defined at:__ @options.h 54:17@

    __exported by:__ @curl\/curl.h@
-}
instance ( ty ~ Curl_easytype
         ) => BG.CompatHasField.HasField "curl_easyoption_type" Curl_easyoption ty where

  hasField =
    \x0 ->
      ( \y1 ->
          Curl_easyoption { curl_easyoption_type = y1
                          , curl_easyoption_name = BG.getField @"curl_easyoption_name" x0
                          , curl_easyoption_id = BG.getField @"curl_easyoption_id" x0
                          , curl_easyoption_flags = BG.getField @"curl_easyoption_flags" x0
                          }
      , BG.getField @"curl_easyoption_type" x0
      )

instance ( ty ~ Curl_easytype
         ) => BG.HasField "curl_easyoption_type" (BG.Ptr Curl_easyoption) (BG.Ptr ty) where

  getField =
    HasCField.fromPtr (BG.Proxy @"curl_easyoption_type")

instance HasCField.HasCField Curl_easyoption "curl_easyoption_type" where

  type CFieldType Curl_easyoption "curl_easyoption_type" =
    Curl_easytype

  offset# = \_ -> \_ -> 12

{-| __C declaration:__ @flags@

    __defined at:__ @options.h 55:16@

    __exported by:__ @curl\/curl.h@
-}
instance ( ty ~ BG.CUInt
         ) => BG.CompatHasField.HasField "curl_easyoption_flags" Curl_easyoption ty where

  hasField =
    \x0 ->
      ( \y1 ->
          Curl_easyoption { curl_easyoption_flags = y1
                          , curl_easyoption_name = BG.getField @"curl_easyoption_name" x0
                          , curl_easyoption_id = BG.getField @"curl_easyoption_id" x0
                          , curl_easyoption_type = BG.getField @"curl_easyoption_type" x0
                          }
      , BG.getField @"curl_easyoption_flags" x0
      )

instance ( ty ~ BG.CUInt
         ) => BG.HasField "curl_easyoption_flags" (BG.Ptr Curl_easyoption) (BG.Ptr ty) where

  getField =
    HasCField.fromPtr (BG.Proxy @"curl_easyoption_flags")

instance HasCField.HasCField Curl_easyoption "curl_easyoption_flags" where

  type CFieldType Curl_easyoption "curl_easyoption_flags" =
    BG.CUInt

  offset# = \_ -> \_ -> 16
