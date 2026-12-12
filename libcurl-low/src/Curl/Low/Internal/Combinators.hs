{-# LANGUAGE FunctionalDependencies #-}
{-# LANGUAGE UndecidableInstances #-}

module Curl.Low.Internal.Combinators
  ( -- * Closing a spec
    checked
  , resultNonNull

    -- * Marshallers
  , scalarIO
  , runMarshal
  , mapArg
  , textIn
  , cStringIn
  , EmbeddedNul (..)
  , integralIn
  , OutOfRange (..)

    -- * Out-parameters
  , unmarshalOut
  , unmarshalOutPure

    -- * Readers
  , nonNull
  , owned
  , readStruct
  , peekList
  , peekUntilNull
  , readConst

    -- * Arenas
  , Arena
  , newArena
  , freeArena
  , withArena
  , retain
  , ArenaFreed (..)
  , retained
  , funPtrRetained
  , retainedByteStringIn

    -- * Callbacks
  , inputFrom2
  , inputFrom3
  , ignore
  , Guard
  , guardingWith
  , catchingAll
  , Deferred
  , newDeferred
  , recordDeferred
  , rethrowDeferred
  , withDeferred
  , guardingDeferred
  , cStringLenFrom
  , Buffer (..)
  , fillBuffer
  , pokeCStringN
  ) where

import Binding.Combinators (ThreadIn, inputN, resultIO)
import Binding.Combinators.Internal.Spec (ToHighLevel (..))
import Binding.Combinators.Marshaller
  ( Marshal (..)
  , UnmarshalStruct (..)
  , Unmarshaller
  , bracket
  , scalar
  , unmarshalOutWith
  )
import Control.Exception (Exception, SomeException, catch, finally, mask_, throwIO, try)
import Control.Exception qualified as Exception
import Control.Monad ((>=>))
import Data.ByteString (ByteString)
import Data.ByteString qualified as BS
import Data.ByteString.Internal qualified as BSI
import Data.ByteString.Unsafe qualified as BSU
import Data.IORef (IORef, atomicModifyIORef', newIORef, readIORef)
import Data.Maybe (fromMaybe)
import Data.Text (Text)
import Data.Text.Encoding qualified as Text
import Foreign.C.String (CStringLen)
import Foreign.C.Types (CChar)
import Foreign.ForeignPtr (touchForeignPtr)
import Foreign.ForeignPtr.Unsafe (unsafeForeignPtrToPtr)
import Foreign.Marshal.Alloc (alloca)
import Foreign.Marshal.Utils (copyBytes, fillBytes)
import Foreign.Ptr (FunPtr, Ptr, castPtr, freeHaskellFunPtr, nullPtr)
import Foreign.Storable (Storable, peek, peekElemOff, pokeElemOff, sizeOf)
import HsBindgen.Runtime.Marshal (ReadRaw, readRaw)
import HsBindgen.Runtime.Prelude (ToFunPtr (..))
import HsBindgen.Runtime.PtrConst (PtrConst)
import HsBindgen.Runtime.PtrConst qualified as PtrConst

-- C may leave an out-parameter unfilled after a failed call.
checked
  :: (c -> Bool)
  -> ToHighLevel os (IO c) (IO hs)
  -> ToHighLevel os (IO c) (IO (Either c hs))
checked ok (ToHighLevel close) = ToHighLevel $ \pending cFn -> do
  c <- cFn
  if ok c then Right <$> close pending (pure c) else pure (Left c)
{-# INLINE checked #-}

resultNonNull :: Exception e => e -> ToHighLevel '[] (IO (Ptr a)) (IO (Ptr a))
resultNonNull e = resultIO $ \p -> if p == nullPtr then throwIO e else pure p
{-# INLINE resultNonNull #-}

scalarIO :: (hs -> IO c) -> Marshal hs (c -> lo') lo'
scalarIO f = bracket (\hs k -> f hs >>= k)
{-# INLINE scalarIO #-}

runMarshal :: Marshal hs lo (IO r) -> hs -> lo -> IO r
runMarshal (Marshal m) hs lo = m hs lo id
{-# INLINE runMarshal #-}

mapArg :: (c -> c') -> Marshal hs (c -> lo') lo' -> Marshal hs (c' -> lo') lo'
mapArg f (Marshal m) = Marshal $ \hs lo k -> m hs (lo . f) k
{-# INLINE mapArg #-}

textIn :: Marshal Text (PtrConst CChar -> lo') lo'
textIn = Marshal $ \t lo k -> let Marshal m = cStringIn in m (Text.encodeUtf8 t) lo k
{-# INLINE textIn #-}

cStringIn :: Marshal ByteString (PtrConst CChar -> lo') lo'
cStringIn = bracket $ \bs k ->
  if BS.elem 0 bs
    then throwIO (EmbeddedNul bs)
    else BS.useAsCString bs (k . PtrConst.unsafeFromPtr)
{-# INLINE cStringIn #-}

newtype EmbeddedNul = EmbeddedNul ByteString
  deriving stock (Eq, Show)

instance Exception EmbeddedNul

newtype OutOfRange = OutOfRange Integer
  deriving stock (Eq, Show)

instance Exception OutOfRange

integralIn :: (Bounded c, Integral c, Integral hs) => Marshal hs (c -> lo') lo'
integralIn = bracket $ \n k -> fromIntegralChecked n >>= k
{-# INLINE integralIn #-}

fromIntegralChecked :: forall b a. (Bounded b, Integral a, Integral b) => a -> IO b
fromIntegralChecked n
  | i < toInteger (minBound :: b) || i > toInteger (maxBound :: b) = throwIO (OutOfRange i)
  | otherwise = pure (fromInteger i)
 where
  i = toInteger n
{-# INLINE fromIntegralChecked #-}

-- The slot starts zeroed, so a pointer that C leaves untouched reads back as
-- NULL.
unmarshalOut :: Storable c => (c -> IO hs) -> Unmarshaller (Ptr c) hs
unmarshalOut f = unmarshalOutWith allocaZeroed (peek >=> f)
{-# INLINE unmarshalOut #-}

allocaZeroed :: forall c r. Storable c => (Ptr c -> IO r) -> IO r
allocaZeroed k = alloca $ \p -> fillBytes p 0 (sizeOf (undefined :: c)) >> k p
{-# INLINE allocaZeroed #-}

unmarshalOutPure :: Storable c => (c -> hs) -> Unmarshaller (Ptr c) hs
unmarshalOutPure f = unmarshalOut (pure . f)
{-# INLINE unmarshalOutPure #-}

nonNull :: (Ptr a -> IO b) -> Ptr a -> IO (Maybe b)
nonNull r p = if p == nullPtr then pure Nothing else Just <$> r p
{-# INLINE nonNull #-}

owned :: (Ptr a -> IO ()) -> (Ptr a -> IO b) -> Ptr a -> IO b
owned free r p = r p `finally` free p
{-# INLINE owned #-}

readStruct :: ReadRaw s => UnmarshalStruct s hi -> Ptr s -> IO hi
readStruct sm = readRaw >=> runUnmarshalStruct sm
{-# INLINE readStruct #-}

peekList :: Storable n => (n -> Ptr n) -> Ptr n -> IO [n]
peekList next = go
 where
  go p
    | p == nullPtr = pure []
    | otherwise = peek p >>= \n -> (n :) <$> go (next n)

-- The reader must only read.
readConst :: (Ptr a -> IO b) -> PtrConst a -> IO b
readConst r = r . PtrConst.unsafeToPtr
{-# INLINE readConst #-}

peekUntilNull :: PtrConst (PtrConst a) -> IO [PtrConst a]
peekUntilNull arr = go 0
 where
  go i = do
    p <- peekElemOff (PtrConst.unsafeToPtr arr) i
    if PtrConst.unsafeToPtr p == nullPtr then pure [] else (p :) <$> go (i + 1)

-- | Owns the memory that C points to after a call, until the arena is freed.
newtype Arena = Arena (IORef (Maybe [IO ()]))

data ArenaFreed = ArenaFreed
  deriving stock (Show)

instance Exception ArenaFreed

newArena :: IO Arena
newArena = Arena <$> newIORef (Just [])

-- | Runs every release action, newest first, even after one throws. A second
-- call does nothing.
freeArena :: Arena -> IO ()
freeArena (Arena ref) = mask_ $ do
  releases <- atomicModifyIORef' ref (\rs -> (Nothing, fromMaybe [] rs))
  results <- mapM (try @SomeException) releases
  case [e | Left e <- results] of
    e : _ -> throwIO e
    [] -> pure ()

withArena :: (Arena -> IO a) -> IO a
withArena = Exception.bracket newArena freeArena

-- | Acquisition and registration run masked. On a freed arena, it releases the
-- resource and throws.
retain :: Arena -> IO c -> (c -> IO ()) -> IO c
retain (Arena ref) acquire release = mask_ $ do
  c <- acquire
  registered <-
    atomicModifyIORef' ref $ \case
      Nothing -> (Nothing, False)
      Just rs -> (Just (release c : rs), True)
  if registered
    then pure c
    else release c >> throwIO ArenaFreed

retained :: Arena -> (hs -> IO c) -> (c -> IO ()) -> Marshal hs (c -> lo') lo'
retained arena acquire release =
  Marshal $ \hs lo k -> retain arena (acquire hs) release >>= k . lo
{-# INLINE retained #-}

funPtrRetained :: ToFunPtr a => Arena -> Marshal a (FunPtr a -> lo') lo'
funPtrRetained arena =
  Marshal $ \f lo k -> retain arena (toFunPtr f) freeHaskellFunPtr >>= k . lo
{-# INLINE funPtrRetained #-}

-- The bytes are not NUL-terminated.
retainedByteStringIn :: Arena -> Marshal ByteString (PtrConst a -> lo') lo'
retainedByteStringIn arena = Marshal $ \bs lo k -> do
  let (fp, _) = BSI.toForeignPtr0 bs
  _ <- retain arena (pure fp) touchForeignPtr
  k (lo (PtrConst.unsafeFromPtr (castPtr (unsafeForeignPtrToPtr fp))))
{-# INLINE retainedByteStringIn #-}

-- In a callback spec, lo is the Haskell function and hi is the C-shaped one.
inputFrom2
  :: ThreadIn hi
  => Marshal (c1, c2) lo lo'
  -> ToHighLevel os lo' hi
  -> ToHighLevel os lo (c1 -> c2 -> hi)
inputFrom2 m rest =
  let ToHighLevel f = inputN m rest
   in ToHighLevel $ \p lo c1 c2 -> f p lo (c1, c2)
{-# INLINE inputFrom2 #-}

inputFrom3
  :: ThreadIn hi
  => Marshal (c1, c2, c3) lo lo'
  -> ToHighLevel os lo' hi
  -> ToHighLevel os lo (c1 -> c2 -> c3 -> hi)
inputFrom3 m rest =
  let ToHighLevel f = inputN m rest
   in ToHighLevel $ \p lo c1 c2 c3 -> f p lo (c1, c2, c3)
{-# INLINE inputFrom3 #-}

ignore :: ToHighLevel os lo hi -> ToHighLevel os lo (c -> hi)
ignore (ToHighLevel f) = ToHighLevel $ \p lo _ -> f p lo
{-# INLINE ignore #-}

-- ThreadIn cannot return the error result, because its bracket is polymorphic
-- in the result.
class Guard hi c | hi -> c where
  guard :: (SomeException -> IO c) -> hi -> hi

instance Guard (IO c) c where
  guard h act = act `catch` h
  {-# INLINE guard #-}

instance Guard rest c => Guard (a -> rest) c where
  guard h f = guard h . f
  {-# INLINE guard #-}

-- The guard must head the spec. Every input reads its argument before the rest
-- of the spec runs, so a deeper guard would miss an exception from a reader.
guardingWith
  :: Guard hi c => (SomeException -> IO c) -> ToHighLevel os lo hi -> ToHighLevel os lo hi
guardingWith h (ToHighLevel f) = ToHighLevel $ \p lo -> guard h (f p lo)
{-# INLINE guardingWith #-}

catchingAll :: a -> IO a -> IO a
catchingAll onError act = act `catch` \(_ :: SomeException) -> pure onError
{-# INLINE catchingAll #-}

-- | The first exception that a callback recorded. Rethrow it after the C call
-- returns.
newtype Deferred = Deferred (IORef (Maybe SomeException))

newDeferred :: IO Deferred
newDeferred = Deferred <$> newIORef Nothing

-- A later exception is usually a consequence of the first.
recordDeferred :: Deferred -> SomeException -> IO ()
recordDeferred (Deferred ref) e = atomicModifyIORef' ref (\old -> (maybe (Just e) Just old, ()))

rethrowDeferred :: Deferred -> IO ()
rethrowDeferred (Deferred ref) = readIORef ref >>= mapM_ throwIO

-- | After the body returns or throws, rethrows the exception that a callback
-- recorded. That exception wins over the body's result.
withDeferred :: (Deferred -> IO a) -> IO a
withDeferred body = do
  d <- newDeferred
  r <- try (body d)
  rethrowDeferred d
  either (throwIO @SomeException) pure r

guardingDeferred :: Guard hi c => Deferred -> c -> ToHighLevel os lo hi -> ToHighLevel os lo hi
guardingDeferred d onError = guardingWith (\e -> onError <$ recordDeferred d e)
{-# INLINE guardingDeferred #-}

-- Not copied, so valid only during the call.
cStringLenFrom :: Integral n => Marshal (Ptr a, n) (CStringLen -> lo') lo'
cStringLenFrom = scalar $ \(p, n) -> (castPtr p, fromIntegral n)
{-# INLINE cStringLenFrom #-}

-- | Room that C provides for a callback to fill, valid only during the call.
data Buffer = Buffer {bufferPtr :: Ptr CChar, bufferSize :: Int}

-- | Returns the number of bytes copied and the bytes that did not fit.
fillBuffer :: Ptr a -> Int -> ByteString -> IO (Int, ByteString)
fillBuffer buf room bs = do
  let (now, later) = BS.splitAt (max 0 room) bs
  BSU.unsafeUseAsCStringLen now $ \(src, n) -> copyBytes (castPtr buf) src n
  pure (BS.length now, later)
{-# INLINE fillBuffer #-}

-- Truncates the bytes to leave room for the NUL.
pokeCStringN :: Ptr CChar -> Int -> ByteString -> IO ()
pokeCStringN buf cap bs
  | BS.elem 0 bs = throwIO (EmbeddedNul bs)
  | cap <= 0 = pure ()
  | otherwise = do
      (n, _) <- fillBuffer buf (cap - 1) bs
      pokeElemOff buf n 0
