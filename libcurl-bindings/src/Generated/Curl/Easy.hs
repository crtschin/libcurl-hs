{-# LANGUAGE DataKinds #-}
{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DerivingVia #-}
{-# LANGUAGE ExplicitForAll #-}
{-# LANGUAGE FlexibleContexts #-}
{-# LANGUAGE FlexibleInstances #-}
{-# LANGUAGE MagicHash #-}
{-# LANGUAGE MultiParamTypeClasses #-}
{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE StandaloneDeriving #-}
{-# LANGUAGE TypeApplications #-}
{-# LANGUAGE TypeFamilies #-}
{-# LANGUAGE TypeOperators #-}
{-# LANGUAGE UndecidableInstances #-}

module Generated.Curl.Easy
    ( Generated.Curl.Easy.cURL_BLOB_COPY
    , Generated.Curl.Easy.cURL_BLOB_NOCOPY
    , Generated.Curl.Easy.Curl_blob(..)
    )
  where

import qualified HsBindgen.Runtime.HasCField as HasCField
import qualified HsBindgen.Runtime.LibC
import qualified HsBindgen.Runtime.Marshal as Marshal
import qualified HsBindgen.Runtime.Struct as Struct
import qualified HsBindgen.Runtime.Support as BG
import qualified HsBindgen.Runtime.Support.CompatHasField as BG.CompatHasField
import Prelude ((<*>), (>>), Eq, Int, Show, pure, type (~))

{-| __C declaration:__ @macro CURL_BLOB_COPY@

    __defined at:__ @easy.h 31:9@

    __exported by:__ @curl\/curl.h@
-}
cURL_BLOB_COPY :: BG.CInt
cURL_BLOB_COPY = (1 :: BG.CInt)

{-| __C declaration:__ @macro CURL_BLOB_NOCOPY@

    __defined at:__ @easy.h 32:9@

    __exported by:__ @curl\/curl.h@
-}
cURL_BLOB_NOCOPY :: BG.CInt
cURL_BLOB_NOCOPY = (0 :: BG.CInt)

{-| __C declaration:__ @struct curl_blob@

    __defined at:__ @easy.h 34:8@

    __exported by:__ @curl\/curl.h@
-}
data Curl_blob = Curl_blob
  { curl_blob_data :: BG.Ptr BG.Void
    {- ^ __C declaration:__ @data@

         __defined at:__ @easy.h 35:9@

         __exported by:__ @curl\/curl.h@
    -}
  , curl_blob_len :: HsBindgen.Runtime.LibC.CSize
    {- ^ __C declaration:__ @len@

         __defined at:__ @easy.h 36:10@

         __exported by:__ @curl\/curl.h@
    -}
  , curl_blob_flags :: BG.CUInt
    {- ^ __C declaration:__ @flags@

         __defined at:__ @easy.h 37:16@

         __exported by:__ @curl\/curl.h@
    -}
  }
  deriving stock (Eq, BG.Generic, Show)

instance Marshal.StaticSize Curl_blob where

  staticSizeOf = \_ -> (24 :: Int)

  staticAlignment = \_ -> (8 :: Int)

instance Marshal.ReadRaw Curl_blob where

  readRaw =
    \ptr0 ->
          pure Curl_blob
      <*> HasCField.readRaw (BG.Proxy @"curl_blob_data") ptr0
      <*> HasCField.readRaw (BG.Proxy @"curl_blob_len") ptr0
      <*> HasCField.readRaw (BG.Proxy @"curl_blob_flags") ptr0

instance Marshal.WriteRaw Curl_blob where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curl_blob curl_blob_data2 curl_blob_len3 curl_blob_flags4 ->
               HasCField.writeRaw (BG.Proxy @"curl_blob_data") ptr0 curl_blob_data2
            >> HasCField.writeRaw (BG.Proxy @"curl_blob_len") ptr0 curl_blob_len3
            >> HasCField.writeRaw (BG.Proxy @"curl_blob_flags") ptr0 curl_blob_flags4

deriving via Marshal.EquivStorable Curl_blob instance BG.Storable Curl_blob

deriving via Struct.IsStructViaReadRaw Curl_blob instance Struct.IsStruct Curl_blob

{-| __C declaration:__ @data@

    __defined at:__ @easy.h 35:9@

    __exported by:__ @curl\/curl.h@
-}
instance ( ty ~ BG.Ptr BG.Void
         ) => BG.CompatHasField.HasField "curl_blob_data" Curl_blob ty where

  hasField =
    \x0 ->
      ( \y1 ->
          Curl_blob { curl_blob_data = y1
                    , curl_blob_len = BG.getField @"curl_blob_len" x0
                    , curl_blob_flags = BG.getField @"curl_blob_flags" x0
                    }
      , BG.getField @"curl_blob_data" x0
      )

instance ( ty ~ BG.Ptr BG.Void
         ) => BG.HasField "curl_blob_data" (BG.Ptr Curl_blob) (BG.Ptr ty) where

  getField =
    HasCField.fromPtr (BG.Proxy @"curl_blob_data")

instance HasCField.HasCField Curl_blob "curl_blob_data" where

  type CFieldType Curl_blob "curl_blob_data" =
    BG.Ptr BG.Void

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @len@

    __defined at:__ @easy.h 36:10@

    __exported by:__ @curl\/curl.h@
-}
instance ( ty ~ HsBindgen.Runtime.LibC.CSize
         ) => BG.CompatHasField.HasField "curl_blob_len" Curl_blob ty where

  hasField =
    \x0 ->
      ( \y1 ->
          Curl_blob { curl_blob_len = y1
                    , curl_blob_data = BG.getField @"curl_blob_data" x0
                    , curl_blob_flags = BG.getField @"curl_blob_flags" x0
                    }
      , BG.getField @"curl_blob_len" x0
      )

instance ( ty ~ HsBindgen.Runtime.LibC.CSize
         ) => BG.HasField "curl_blob_len" (BG.Ptr Curl_blob) (BG.Ptr ty) where

  getField =
    HasCField.fromPtr (BG.Proxy @"curl_blob_len")

instance HasCField.HasCField Curl_blob "curl_blob_len" where

  type CFieldType Curl_blob "curl_blob_len" =
    HsBindgen.Runtime.LibC.CSize

  offset# = \_ -> \_ -> 8

{-| __C declaration:__ @flags@

    __defined at:__ @easy.h 37:16@

    __exported by:__ @curl\/curl.h@
-}
instance ( ty ~ BG.CUInt
         ) => BG.CompatHasField.HasField "curl_blob_flags" Curl_blob ty where

  hasField =
    \x0 ->
      ( \y1 ->
          Curl_blob { curl_blob_flags = y1
                    , curl_blob_data = BG.getField @"curl_blob_data" x0
                    , curl_blob_len = BG.getField @"curl_blob_len" x0
                    }
      , BG.getField @"curl_blob_flags" x0
      )

instance ( ty ~ BG.CUInt
         ) => BG.HasField "curl_blob_flags" (BG.Ptr Curl_blob) (BG.Ptr ty) where

  getField =
    HasCField.fromPtr (BG.Proxy @"curl_blob_flags")

instance HasCField.HasCField Curl_blob "curl_blob_flags" where

  type CFieldType Curl_blob "curl_blob_flags" =
    BG.CUInt

  offset# = \_ -> \_ -> 16
