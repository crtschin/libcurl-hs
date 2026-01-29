{-# LANGUAGE MagicHash #-}

module Network.Curl.Linear.Internal.Buffer
  ( Buffer,
    new,
    write,
    writePtr,
    unsafeToByteString,
    capacity,
    size,
  )
where

import Control.Concurrent.STM
import Control.Monad (when)
import Data.ByteString (ByteString)
import Data.ByteString qualified as BS
import Data.ByteString.Internal qualified as BSI
import Data.ByteString.Unsafe qualified as BSU
import Foreign (ForeignPtr, copyBytes)
import Foreign.Ptr (plusPtr)
import GHC.Exts
import GHC.Word (Word8)
import Prelude

data Frame = Frame
  { buffer :: {-# UNPACK #-} !(ForeignPtr Word8),
    used :: {-# UNPACK #-} !Int
  }

-- A double buffer.
data Buffer = Buffer
  { primary :: {-# UNPACK #-} !(TVar Frame),
    secondary :: {-# UNPACK #-} !(TVar Frame),
    capacity :: {-# UNPACK #-} !Int
  }

capacity :: Buffer -> Int
capacity buffer = buffer.capacity

new :: Int -> (Buffer -> IO r) -> IO r
{-# INLINEABLE new #-}
new cap _ | cap <= 0 = error "Buffer.new: capacity must be positive"
new cap f = do
  primary <- BSI.mallocByteString cap
  secondary <- BSI.mallocByteString cap
  primaryPointer <- newTVarIO $ Frame primary 0
  secondaryPointer <- newTVarIO $ Frame secondary 0
  let buffer = Buffer primaryPointer secondaryPointer cap
  f buffer

write :: ByteString -> Buffer -> IO ByteString
{-# INLINEABLE write #-}
write bs buf =
  BSU.unsafeUseAsCStringLen
    bs
    ( \(Ptr src#, len) -> do
        !remaining <- writePtr (Ptr src#) len buf
        pure $! BS.drop (len - remaining) bs
    )

writePtr :: Ptr Word8 -> Int -> Buffer -> IO Int
{-# INLINEABLE writePtr #-}
writePtr src len buf
  | len <= 0 = pure 0
  | otherwise = do
      (buffer, offset, sz) <- atomically $ do
        Frame {buffer = bufferPtr, used = bufferSize} <- readTVar buf.primary
        let available = min len (capacity buf - bufferSize)
        writeTVar buf.primary $ Frame bufferPtr (bufferSize + available)
        pure (bufferPtr, bufferSize, available)

      when (sz > 0) $ BSI.unsafeWithForeignPtr buffer $ \dst ->
        copyBytes (dst `plusPtr` offset) src sz
      pure (len - sz)

-- | SAFETY: No references to a bytestring that is returned from this function
-- should be 'live' when it is called again, that includes thunks. It is _only_
-- safe when it is used linearly. Under the hood, every bytestring returned from
-- this function comes from the same buffer, no copying is done.
unsafeToByteString :: Buffer -> IO ByteString
{-# INLINEABLE unsafeToByteString #-}
unsafeToByteString buf = do
  (secondaryPtr, secondarySize) <- atomically $ do
    Frame primaryPtr sz <- readTVar buf.primary
    Frame secondaryPtr _ <- readTVar buf.secondary
    writeTVar buf.primary $ Frame secondaryPtr 0
    writeTVar buf.secondary $ Frame primaryPtr sz
    pure (primaryPtr, sz)
  pure $ BSI.fromForeignPtr secondaryPtr 0 secondarySize

size :: Buffer -> IO Int
size buf = (.used) <$> readTVarIO buf.primary
