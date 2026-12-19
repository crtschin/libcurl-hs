{-# LANGUAGE DataKinds #-}
{-# LANGUAGE DeriveAnyClass #-}
{-# LANGUAGE DerivingStrategies #-}

-- | The libc types that curl.h exposes, kept as bytes. Their fields differ
-- between Linux and macOS, their sizes do not, so one set of bindings serves
-- both.
module Curl.Bindings.LibC
  ( Sockaddr (..)
  , Fd_set (..)
  ) where

import Data.Word (Word8)
import Foreign.Ptr (castPtr)
import Foreign.Storable (Storable (..))
import HsBindgen.Runtime.ConstantArray (ConstantArray)
import HsBindgen.Runtime.Marshal (ReadRaw, StaticSize, WriteRaw)

-- | @struct sockaddr@.
newtype Sockaddr = Sockaddr (ConstantArray 16 Word8)
  deriving stock (Eq, Show)
  deriving anyclass (ReadRaw, StaticSize, WriteRaw)

-- Linux aligns it to 2, macOS to 1.
instance Storable Sockaddr where
  sizeOf _ = 16
  alignment _ = 2
  peek p = Sockaddr <$> peek (castPtr p)
  poke p (Sockaddr a) = poke (castPtr p) a

-- | @fd_set@.
newtype Fd_set = Fd_set (ConstantArray 128 Word8)
  deriving stock (Eq, Show)
  deriving anyclass (ReadRaw, StaticSize, WriteRaw)

-- Linux aligns it to 8, macOS to 4.
instance Storable Fd_set where
  sizeOf _ = 128
  alignment _ = 8
  peek p = Fd_set <$> peek (castPtr p)
  poke p (Fd_set a) = poke (castPtr p) a
