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

module Generated.Curl.WebSockets
    ( Generated.Curl.WebSockets.Curl_ws_frame(..)
    , Generated.Curl.WebSockets.cURLWS_TEXT
    , Generated.Curl.WebSockets.cURLWS_BINARY
    , Generated.Curl.WebSockets.cURLWS_CONT
    , Generated.Curl.WebSockets.cURLWS_CLOSE
    , Generated.Curl.WebSockets.cURLWS_PING
    , Generated.Curl.WebSockets.cURLWS_OFFSET
    , Generated.Curl.WebSockets.cURLWS_PONG
    , Generated.Curl.WebSockets.cURLWS_RAW_MODE
    , Generated.Curl.WebSockets.cURLWS_NOAUTOPONG
    )
  where

import qualified C.Expr.HostPlatform
import qualified Generated.Curl.Curl
import qualified HsBindgen.Runtime.HasCField as HasCField
import qualified HsBindgen.Runtime.LibC
import qualified HsBindgen.Runtime.Marshal as Marshal
import qualified HsBindgen.Runtime.Struct as Struct
import qualified HsBindgen.Runtime.Support as BG
import qualified HsBindgen.Runtime.Support.CompatHasField as BG.CompatHasField
import Prelude ((<*>), (>>), Eq, Int, Show, pure, type (~))

{-| __C declaration:__ @struct curl_ws_frame@

    __defined at:__ @websockets.h 31:8@

    __exported by:__ @curl\/curl.h@
-}
data Curl_ws_frame = Curl_ws_frame
  { curl_ws_frame_age :: BG.CInt
    {- ^ __C declaration:__ @age@

         __defined at:__ @websockets.h 32:7@

         __exported by:__ @curl\/curl.h@
    -}
  , curl_ws_frame_flags :: BG.CInt
    {- ^ __C declaration:__ @flags@

         __defined at:__ @websockets.h 33:7@

         __exported by:__ @curl\/curl.h@
    -}
  , curl_ws_frame_offset :: Generated.Curl.Curl.Curl_off_t
    {- ^ __C declaration:__ @offset@

         __defined at:__ @websockets.h 34:14@

         __exported by:__ @curl\/curl.h@
    -}
  , curl_ws_frame_bytesleft :: Generated.Curl.Curl.Curl_off_t
    {- ^ __C declaration:__ @bytesleft@

         __defined at:__ @websockets.h 35:14@

         __exported by:__ @curl\/curl.h@
    -}
  , curl_ws_frame_len :: HsBindgen.Runtime.LibC.CSize
    {- ^ __C declaration:__ @len@

         __defined at:__ @websockets.h 36:10@

         __exported by:__ @curl\/curl.h@
    -}
  }
  deriving stock (Eq, BG.Generic, Show)

instance Marshal.StaticSize Curl_ws_frame where

  staticSizeOf = \_ -> (32 :: Int)

  staticAlignment = \_ -> (8 :: Int)

instance Marshal.ReadRaw Curl_ws_frame where

  readRaw =
    \ptr0 ->
          pure Curl_ws_frame
      <*> HasCField.readRaw (BG.Proxy @"curl_ws_frame_age") ptr0
      <*> HasCField.readRaw (BG.Proxy @"curl_ws_frame_flags") ptr0
      <*> HasCField.readRaw (BG.Proxy @"curl_ws_frame_offset") ptr0
      <*> HasCField.readRaw (BG.Proxy @"curl_ws_frame_bytesleft") ptr0
      <*> HasCField.readRaw (BG.Proxy @"curl_ws_frame_len") ptr0

instance Marshal.WriteRaw Curl_ws_frame where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curl_ws_frame
            curl_ws_frame_age2
            curl_ws_frame_flags3
            curl_ws_frame_offset4
            curl_ws_frame_bytesleft5
            curl_ws_frame_len6 ->
                 HasCField.writeRaw (BG.Proxy @"curl_ws_frame_age") ptr0 curl_ws_frame_age2
              >> HasCField.writeRaw (BG.Proxy @"curl_ws_frame_flags") ptr0 curl_ws_frame_flags3
              >> HasCField.writeRaw (BG.Proxy @"curl_ws_frame_offset") ptr0 curl_ws_frame_offset4
              >> HasCField.writeRaw (BG.Proxy @"curl_ws_frame_bytesleft") ptr0 curl_ws_frame_bytesleft5
              >> HasCField.writeRaw (BG.Proxy @"curl_ws_frame_len") ptr0 curl_ws_frame_len6

deriving via Marshal.EquivStorable Curl_ws_frame instance BG.Storable Curl_ws_frame

deriving via Struct.IsStructViaReadRaw Curl_ws_frame instance Struct.IsStruct Curl_ws_frame

{-| __C declaration:__ @age@

    __defined at:__ @websockets.h 32:7@

    __exported by:__ @curl\/curl.h@
-}
instance ( ty ~ BG.CInt
         ) => BG.CompatHasField.HasField "curl_ws_frame_age" Curl_ws_frame ty where

  hasField =
    \x0 ->
      ( \y1 ->
          Curl_ws_frame { curl_ws_frame_age = y1
                        , curl_ws_frame_flags = BG.getField @"curl_ws_frame_flags" x0
                        , curl_ws_frame_offset = BG.getField @"curl_ws_frame_offset" x0
                        , curl_ws_frame_bytesleft = BG.getField @"curl_ws_frame_bytesleft" x0
                        , curl_ws_frame_len = BG.getField @"curl_ws_frame_len" x0
                        }
      , BG.getField @"curl_ws_frame_age" x0
      )

instance ( ty ~ BG.CInt
         ) => BG.HasField "curl_ws_frame_age" (BG.Ptr Curl_ws_frame) (BG.Ptr ty) where

  getField =
    HasCField.fromPtr (BG.Proxy @"curl_ws_frame_age")

instance HasCField.HasCField Curl_ws_frame "curl_ws_frame_age" where

  type CFieldType Curl_ws_frame "curl_ws_frame_age" =
    BG.CInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @flags@

    __defined at:__ @websockets.h 33:7@

    __exported by:__ @curl\/curl.h@
-}
instance ( ty ~ BG.CInt
         ) => BG.CompatHasField.HasField "curl_ws_frame_flags" Curl_ws_frame ty where

  hasField =
    \x0 ->
      ( \y1 ->
          Curl_ws_frame { curl_ws_frame_flags = y1
                        , curl_ws_frame_age = BG.getField @"curl_ws_frame_age" x0
                        , curl_ws_frame_offset = BG.getField @"curl_ws_frame_offset" x0
                        , curl_ws_frame_bytesleft = BG.getField @"curl_ws_frame_bytesleft" x0
                        , curl_ws_frame_len = BG.getField @"curl_ws_frame_len" x0
                        }
      , BG.getField @"curl_ws_frame_flags" x0
      )

instance ( ty ~ BG.CInt
         ) => BG.HasField "curl_ws_frame_flags" (BG.Ptr Curl_ws_frame) (BG.Ptr ty) where

  getField =
    HasCField.fromPtr (BG.Proxy @"curl_ws_frame_flags")

instance HasCField.HasCField Curl_ws_frame "curl_ws_frame_flags" where

  type CFieldType Curl_ws_frame "curl_ws_frame_flags" =
    BG.CInt

  offset# = \_ -> \_ -> 4

{-| __C declaration:__ @offset@

    __defined at:__ @websockets.h 34:14@

    __exported by:__ @curl\/curl.h@
-}
instance ( ty ~ Generated.Curl.Curl.Curl_off_t
         ) => BG.CompatHasField.HasField "curl_ws_frame_offset" Curl_ws_frame ty where

  hasField =
    \x0 ->
      ( \y1 ->
          Curl_ws_frame { curl_ws_frame_offset = y1
                        , curl_ws_frame_age = BG.getField @"curl_ws_frame_age" x0
                        , curl_ws_frame_flags = BG.getField @"curl_ws_frame_flags" x0
                        , curl_ws_frame_bytesleft = BG.getField @"curl_ws_frame_bytesleft" x0
                        , curl_ws_frame_len = BG.getField @"curl_ws_frame_len" x0
                        }
      , BG.getField @"curl_ws_frame_offset" x0
      )

instance ( ty ~ Generated.Curl.Curl.Curl_off_t
         ) => BG.HasField "curl_ws_frame_offset" (BG.Ptr Curl_ws_frame) (BG.Ptr ty) where

  getField =
    HasCField.fromPtr (BG.Proxy @"curl_ws_frame_offset")

instance HasCField.HasCField Curl_ws_frame "curl_ws_frame_offset" where

  type CFieldType Curl_ws_frame "curl_ws_frame_offset" =
    Generated.Curl.Curl.Curl_off_t

  offset# = \_ -> \_ -> 8

{-| __C declaration:__ @bytesleft@

    __defined at:__ @websockets.h 35:14@

    __exported by:__ @curl\/curl.h@
-}
instance ( ty ~ Generated.Curl.Curl.Curl_off_t
         ) => BG.CompatHasField.HasField "curl_ws_frame_bytesleft" Curl_ws_frame ty where

  hasField =
    \x0 ->
      ( \y1 ->
          Curl_ws_frame { curl_ws_frame_bytesleft = y1
                        , curl_ws_frame_age = BG.getField @"curl_ws_frame_age" x0
                        , curl_ws_frame_flags = BG.getField @"curl_ws_frame_flags" x0
                        , curl_ws_frame_offset = BG.getField @"curl_ws_frame_offset" x0
                        , curl_ws_frame_len = BG.getField @"curl_ws_frame_len" x0
                        }
      , BG.getField @"curl_ws_frame_bytesleft" x0
      )

instance ( ty ~ Generated.Curl.Curl.Curl_off_t
         ) => BG.HasField "curl_ws_frame_bytesleft" (BG.Ptr Curl_ws_frame) (BG.Ptr ty) where

  getField =
    HasCField.fromPtr (BG.Proxy @"curl_ws_frame_bytesleft")

instance HasCField.HasCField Curl_ws_frame "curl_ws_frame_bytesleft" where

  type CFieldType Curl_ws_frame "curl_ws_frame_bytesleft" =
    Generated.Curl.Curl.Curl_off_t

  offset# = \_ -> \_ -> 16

{-| __C declaration:__ @len@

    __defined at:__ @websockets.h 36:10@

    __exported by:__ @curl\/curl.h@
-}
instance ( ty ~ HsBindgen.Runtime.LibC.CSize
         ) => BG.CompatHasField.HasField "curl_ws_frame_len" Curl_ws_frame ty where

  hasField =
    \x0 ->
      ( \y1 ->
          Curl_ws_frame { curl_ws_frame_len = y1
                        , curl_ws_frame_age = BG.getField @"curl_ws_frame_age" x0
                        , curl_ws_frame_flags = BG.getField @"curl_ws_frame_flags" x0
                        , curl_ws_frame_offset = BG.getField @"curl_ws_frame_offset" x0
                        , curl_ws_frame_bytesleft = BG.getField @"curl_ws_frame_bytesleft" x0
                        }
      , BG.getField @"curl_ws_frame_len" x0
      )

instance ( ty ~ HsBindgen.Runtime.LibC.CSize
         ) => BG.HasField "curl_ws_frame_len" (BG.Ptr Curl_ws_frame) (BG.Ptr ty) where

  getField =
    HasCField.fromPtr (BG.Proxy @"curl_ws_frame_len")

instance HasCField.HasCField Curl_ws_frame "curl_ws_frame_len" where

  type CFieldType Curl_ws_frame "curl_ws_frame_len" =
    HsBindgen.Runtime.LibC.CSize

  offset# = \_ -> \_ -> 24

{-| __C declaration:__ @macro CURLWS_TEXT@

    __defined at:__ @websockets.h 40:9@

    __exported by:__ @curl\/curl.h@
-}
cURLWS_TEXT :: BG.CInt
cURLWS_TEXT =
  (C.Expr.HostPlatform.<<) (1 :: BG.CInt) (0 :: BG.CInt)

{-| __C declaration:__ @macro CURLWS_BINARY@

    __defined at:__ @websockets.h 41:9@

    __exported by:__ @curl\/curl.h@
-}
cURLWS_BINARY :: BG.CInt
cURLWS_BINARY =
  (C.Expr.HostPlatform.<<) (1 :: BG.CInt) (1 :: BG.CInt)

{-| __C declaration:__ @macro CURLWS_CONT@

    __defined at:__ @websockets.h 42:9@

    __exported by:__ @curl\/curl.h@
-}
cURLWS_CONT :: BG.CInt
cURLWS_CONT =
  (C.Expr.HostPlatform.<<) (1 :: BG.CInt) (2 :: BG.CInt)

{-| __C declaration:__ @macro CURLWS_CLOSE@

    __defined at:__ @websockets.h 43:9@

    __exported by:__ @curl\/curl.h@
-}
cURLWS_CLOSE :: BG.CInt
cURLWS_CLOSE =
  (C.Expr.HostPlatform.<<) (1 :: BG.CInt) (3 :: BG.CInt)

{-| __C declaration:__ @macro CURLWS_PING@

    __defined at:__ @websockets.h 44:9@

    __exported by:__ @curl\/curl.h@
-}
cURLWS_PING :: BG.CInt
cURLWS_PING =
  (C.Expr.HostPlatform.<<) (1 :: BG.CInt) (4 :: BG.CInt)

{-| __C declaration:__ @macro CURLWS_OFFSET@

    __defined at:__ @websockets.h 45:9@

    __exported by:__ @curl\/curl.h@
-}
cURLWS_OFFSET :: BG.CInt
cURLWS_OFFSET =
  (C.Expr.HostPlatform.<<) (1 :: BG.CInt) (5 :: BG.CInt)

{-| __C declaration:__ @macro CURLWS_PONG@

    __defined at:__ @websockets.h 60:9@

    __exported by:__ @curl\/curl.h@
-}
cURLWS_PONG :: BG.CInt
cURLWS_PONG =
  (C.Expr.HostPlatform.<<) (1 :: BG.CInt) (6 :: BG.CInt)

{-| __C declaration:__ @macro CURLWS_RAW_MODE@

    __defined at:__ @websockets.h 89:9@

    __exported by:__ @curl\/curl.h@
-}
cURLWS_RAW_MODE :: BG.CLong
cURLWS_RAW_MODE =
  (C.Expr.HostPlatform.<<) (1 :: BG.CLong) (0 :: BG.CInt)

{-| __C declaration:__ @macro CURLWS_NOAUTOPONG@

    __defined at:__ @websockets.h 90:9@

    __exported by:__ @curl\/curl.h@
-}
cURLWS_NOAUTOPONG :: BG.CLong
cURLWS_NOAUTOPONG =
  (C.Expr.HostPlatform.<<) (1 :: BG.CLong) (1 :: BG.CInt)
