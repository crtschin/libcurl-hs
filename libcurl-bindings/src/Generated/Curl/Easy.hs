{-# LANGUAGE DataKinds #-}
{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DerivingVia #-}
{-# LANGUAGE ExplicitForAll #-}
{-# LANGUAGE FlexibleContexts #-}
{-# LANGUAGE FlexibleInstances #-}
{-# LANGUAGE MagicHash #-}
{-# LANGUAGE MultiParamTypeClasses #-}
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
import qualified HsBindgen.Runtime.Internal.Prelude as RIP
import qualified HsBindgen.Runtime.LibC
import qualified HsBindgen.Runtime.Marshal as Marshal

{-| __C declaration:__ @macro CURL_BLOB_COPY@

    __defined at:__ @easy.h 31:9@

    __exported by:__ @curl\/curl.h@
-}
cURL_BLOB_COPY :: RIP.CInt
cURL_BLOB_COPY = (1 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_BLOB_NOCOPY@

    __defined at:__ @easy.h 32:9@

    __exported by:__ @curl\/curl.h@
-}
cURL_BLOB_NOCOPY :: RIP.CInt
cURL_BLOB_NOCOPY = (0 :: RIP.CInt)

{-| __C declaration:__ @struct curl_blob@

    __defined at:__ @easy.h 34:8@

    __exported by:__ @curl\/curl.h@
-}
data Curl_blob = Curl_blob
  { curl_blob_data :: RIP.Ptr RIP.Void
    {- ^ __C declaration:__ @data@

         __defined at:__ @easy.h 35:9@

         __exported by:__ @curl\/curl.h@
    -}
  , curl_blob_len :: HsBindgen.Runtime.LibC.CSize
    {- ^ __C declaration:__ @len@

         __defined at:__ @easy.h 36:10@

         __exported by:__ @curl\/curl.h@
    -}
  , curl_blob_flags :: RIP.CUInt
    {- ^ __C declaration:__ @flags@

         __defined at:__ @easy.h 37:16@

         __exported by:__ @curl\/curl.h@
    -}
  }
  deriving stock (Eq, RIP.Generic, Show)

instance Marshal.StaticSize Curl_blob where

  staticSizeOf = \_ -> (24 :: Int)

  staticAlignment = \_ -> (8 :: Int)

instance Marshal.ReadRaw Curl_blob where

  readRaw =
    \ptr0 ->
          pure Curl_blob
      <*> HasCField.readRaw (RIP.Proxy @"curl_blob_data") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_blob_len") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_blob_flags") ptr0

instance Marshal.WriteRaw Curl_blob where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curl_blob curl_blob_data2 curl_blob_len3 curl_blob_flags4 ->
               HasCField.writeRaw (RIP.Proxy @"curl_blob_data") ptr0 curl_blob_data2
            >> HasCField.writeRaw (RIP.Proxy @"curl_blob_len") ptr0 curl_blob_len3
            >> HasCField.writeRaw (RIP.Proxy @"curl_blob_flags") ptr0 curl_blob_flags4

deriving via Marshal.EquivStorable Curl_blob instance RIP.Storable Curl_blob

instance HasCField.HasCField Curl_blob "curl_blob_data" where

  type CFieldType Curl_blob "curl_blob_data" =
    RIP.Ptr RIP.Void

  offset# = \_ -> \_ -> 0

instance ( ty ~ RIP.Ptr RIP.Void
         ) => RIP.HasField "curl_blob_data" (RIP.Ptr Curl_blob) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_blob_data")

instance HasCField.HasCField Curl_blob "curl_blob_len" where

  type CFieldType Curl_blob "curl_blob_len" =
    HsBindgen.Runtime.LibC.CSize

  offset# = \_ -> \_ -> 8

instance ( ty ~ HsBindgen.Runtime.LibC.CSize
         ) => RIP.HasField "curl_blob_len" (RIP.Ptr Curl_blob) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_blob_len")

instance HasCField.HasCField Curl_blob "curl_blob_flags" where

  type CFieldType Curl_blob "curl_blob_flags" =
    RIP.CUInt

  offset# = \_ -> \_ -> 16

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "curl_blob_flags" (RIP.Ptr Curl_blob) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_blob_flags")
