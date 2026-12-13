{-# LANGUAGE QuasiQuotes #-}
{-# OPTIONS_HADDOCK hide #-}

-- | Descriptions of how to read a response body.
module Curl.Internal.Fold
  ( -- * Reads of one chunk
    OnChunk (..)
  , chunkLength
  , copyChunk
  , keepChunk
  , response
  , unsafeWithChunk
  , Head (..)
  , Reply (..)

    -- * Folds over a body
  , Transfer (..)
  , toStrict
  , toStrictUpTo
  , foldChunks
  , foldWith
  , toFile
  , Downloaded
  , downloaded

    -- * Interpreting
  , ChunkOps (..)
  , readChunk
  , Machine (..)
  , compile
  , TooLarge (..)
  ) where

import Control.DeepSeq (NFData)
import Control.Exception (Exception, evaluate, finally, onException, throwIO)
import Control.Monad (when)
import Data.ByteString (ByteString)
import Data.ByteString qualified as BS
import Data.IORef
import Data.Word (Word64, Word8)
import Foreign.Ptr (Ptr, castPtr)
import GHC.Generics (Generic)
import System.Directory.OsPath (removePathForcibly, renameFile)
import System.File.OsPath qualified as File
import System.IO (IOMode (WriteMode), hClose, hPutBuf)
import System.OsPath (OsPath, osp)

-- | One read of the current chunk. Reads do not change the chunk, so their
-- order within '<*>' does not matter. An 'unsafeWithChunk' action can break
-- this.
data OnChunk a where
  CPure :: a -> OnChunk a
  CMap :: (a -> b) -> OnChunk a -> OnChunk b
  CAp :: OnChunk (a -> b) -> OnChunk a -> OnChunk b
  CLength :: OnChunk Int
  CCopy :: OnChunk ByteString
  CKeep :: OnChunk ByteString
  CHead :: OnChunk Head
  CWith :: (Ptr Word8 -> Int -> IO a) -> OnChunk a

instance Functor OnChunk where
  fmap = CMap

instance Applicative OnChunk where
  pure = CPure
  (<*>) = CAp

chunkLength :: OnChunk Int
chunkLength = CLength

-- | The bytes in fresh memory.
copyChunk :: OnChunk ByteString
copyChunk = CCopy

-- | The bytes, without a copy if the library owns their memory.
keepChunk :: OnChunk ByteString
keepChunk = CKeep

-- | The response head, as much of it as has arrived.
response :: OnChunk Head
response = CHead

-- | The pointer is valid only during the action.
unsafeWithChunk :: (Ptr Word8 -> Int -> IO a) -> OnChunk a
unsafeWithChunk = CWith

-- | The status and headers of a response, whatever its protocol.
data Head = Head
  { status :: Int
  , headers :: [(ByteString, ByteString)]
  -- ^ Empty for a protocol without headers.
  }
  deriving stock (Eq, Generic, Show)

instance NFData Head

-- | Whether a fold takes the next chunk.
data Reply = Continue | Stop
  deriving stock (Eq, Show)

-- | A fold over a response body, with its start state. Folds combined with
-- '<*>' each receive every chunk until they stop. The transfer stops once all
-- of them have stopped. A stopped fold ignores later chunks.
data Transfer a where
  TPure :: a -> Transfer a
  TMap :: (a -> b) -> Transfer a -> Transfer b
  TAp :: Transfer (a -> b) -> Transfer a -> Transfer b
  TFold :: s -> (s -> OnChunk (Reply, s)) -> Transfer s
  TStrict :: Maybe Word64 -> Transfer ByteString
  TFile :: OsPath -> Transfer (Maybe Downloaded)

instance Functor Transfer where
  fmap = TMap

-- | 'pure' reads no chunk. On its own, it stops the transfer at the first
-- chunk.
instance Applicative Transfer where
  pure = TPure
  (<*>) = TAp

-- | The whole body in memory. Past @Curl.maxInMemory@, the transfer fails
-- with @CURLE_FILESIZE_EXCEEDED@.
toStrict :: Transfer ByteString
toStrict = TStrict Nothing

-- | The first bytes of the body, up to the count. The fold stops once it has
-- them.
toStrictUpTo :: Word64 -> Transfer ByteString
toStrictUpTo = TStrict . Just

-- | A strict left fold over the chunks' bytes, in fresh memory.
foldChunks :: (b -> ByteString -> b) -> b -> Transfer b
foldChunks f z = foldWith z (\b -> (\bs -> let !b' = f b bs in (Continue, b')) <$> copyChunk)

-- | A fold whose step reads each chunk and says whether to continue. Each step
-- evaluates the state to weak head normal form.
foldWith :: s -> (s -> OnChunk (Reply, s)) -> Transfer s
foldWith = TFold

-- | Writes the body to @path.part@. Once the whole body has arrived with a
-- success status, it renames the part file to the path. Over HTTP, a success
-- status is a 2xx.
--
-- Any other outcome, including an exception, removes the part file and leaves
-- the path unchanged. A process killed by @SIGKILL@ leaves the part file
-- behind.
toFile :: OsPath -> Transfer (Maybe Downloaded)
toFile = TFile

-- | Proof that a transfer ended with its whole body at the path, and a
-- success status.
data Downloaded = Downloaded OsPath Int
  deriving stock (Show)

-- | The path and the size in bytes.
downloaded :: Downloaded -> (OsPath, Int)
downloaded (Downloaded p n) = (p, n)

-- | How an interpreter reads the chunk at hand.
data ChunkOps = ChunkOps
  { size :: Int
  , copy :: IO ByteString
  , keep :: IO ByteString
  , readHead :: IO Head
  , withBytes :: forall a. (Ptr Word8 -> Int -> IO a) -> IO a
  -- ^ Match it in a pattern. A field of this type has no @HasField@
  -- instance.
  }

readChunk :: ChunkOps -> OnChunk a -> IO a
readChunk ops@ChunkOps{withBytes} = go
 where
  go :: OnChunk x -> IO x
  go = \case
    CPure a -> pure a
    CMap f c -> f <$> go c
    CAp f c -> go f <*> go c
    CLength -> pure ops.size
    CCopy -> ops.copy
    CKeep -> ops.keep
    CHead -> ops.readHead
    CWith k -> withBytes k >>= evaluate

-- | A running transfer.
data Machine a = Machine
  { live :: Bool
  -- ^ Whether it takes the first chunk.
  , feed :: ChunkOps -> IO Bool
  -- ^ Whether it takes the next chunk.
  , finish :: Bool -> IO a
  -- ^ Receives whether the whole body arrived with a success status.
  , abandon :: IO ()
  -- ^ Runs after an exception. A second call, or a call after 'finish', does
  -- nothing.
  }

-- | 'toStrict' throws 'TooLarge' past the cap.
compile :: Maybe Word64 -> Transfer a -> IO (Machine a)
compile strictCap = go
 where
  go :: Transfer x -> IO (Machine x)
  go = \case
    TPure a -> pure Machine{live = False, feed = \_ -> pure False, finish = \_ -> pure a, abandon = pure ()}
    TMap f t -> (\m -> m{finish = fmap f . m.finish}) <$> go t
    TAp tf tx -> do
      mf <- go tf
      mx <- go tx `onException` mf.abandon
      lf <- newIORef mf.live
      lx <- newIORef mx.live
      let side l m ops =
            readIORef l >>= \case
              False -> pure False
              True -> m.feed ops >>= \more -> more <$ writeIORef l more
      pure
        Machine
          { live = mf.live || mx.live
          , feed = \ops -> (||) <$> side lf mf ops <*> side lx mx ops
          , finish = \ok -> ((mf.finish ok `onException` mx.abandon) <*> mx.finish ok)
          , abandon = mf.abandon `finally` mx.abandon
          }
    TFold s0 step -> do
      ref <- newIORef s0
      let feed ops = do
            (r, s) <- readIORef ref >>= readChunk ops . step
            writeIORef ref $! s
            case r of
              Continue -> pure True
              Stop -> pure False
      pure Machine{live = True, feed, finish = \_ -> readIORef ref, abandon = pure ()}
    TStrict upTo -> do
      ref <- newIORef ([], 0 :: Word64)
      let feed ops@ChunkOps{withBytes} = do
            (acc, n) <- readIORef ref
            let n' = n + fromIntegral ops.size
            case upTo of
              Just limit -> do
                let k = fromIntegral (limit - n)
                c <- if n' > limit then withBytes (\p _ -> BS.packCStringLen (castPtr p, k)) else ops.copy
                writeIORef ref (c : acc, min n' limit)
                pure (n' < limit)
              Nothing -> do
                mapM_ (\cap -> when (n' > cap) (throwIO TooLarge)) strictCap
                c <- ops.copy
                writeIORef ref (c : acc, n')
                pure True
      pure
        Machine
          { live = maybe True (> 0) upTo
          , feed
          , finish = \_ -> BS.concat . reverse . fst <$> readIORef ref
          , abandon = pure ()
          }
    TFile path -> fileMachine path

-- | A 'toStrict' body past the cap. Each interpreter reports it in its own
-- way.
data TooLarge = TooLarge
  deriving stock (Show)

instance Exception TooLarge

-- | 'toFile' through a part file of its own, which never resumes.
fileMachine :: OsPath -> IO (Machine (Maybe Downloaded))
fileMachine path = do
  let part = path <> [osp|.part|]
  h <- File.openBinaryFile part WriteMode
  written <- newIORef 0
  open <- newIORef True
  let close = atomicModifyIORef' open (False,) >>= \was -> was <$ when was (hClose h)
      discard = close >>= \was -> when was (removePathForcibly part)
  pure
    Machine
      { live = True
      , feed = \ChunkOps{size, withBytes} -> True <$ (withBytes (hPutBuf h) >> modifyIORef' written (+ size))
      , finish = \ok ->
          if ok
            then close >> renameFile part path >> Just . Downloaded path <$> readIORef written
            else Nothing <$ discard
      , abandon = discard
      }
