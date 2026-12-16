{-# OPTIONS_HADDOCK hide #-}

-- | Decodes HTTP content codings for bodies that curl passes on encoded.
module Curl.Internal.Decode
  ( contentCodings
  , decoding
  ) where

import Codec.Compression.Brotli qualified as Brotli
import Codec.Compression.Zlib.Internal qualified as Zlib
import Codec.Compression.Zstd.Streaming qualified as Zstd
import Control.Exception (throwIO)
import Control.Monad (foldM)
import Curl.Internal.Types
import Curl.Internal.Types.HTTP
import Curl.Internal.Utils
import Curl.Low.Codes qualified as C
import Data.Bits ((.&.))
import Data.ByteString (ByteString)
import Data.ByteString qualified as BS
import Data.ByteString.Char8 qualified as BS8
import Data.IORef
import Data.Text qualified as Text
import Data.Text.Encoding qualified as Text

-- | The codings of a @Content-Encoding@ value, in the order the server
-- applied them.
contentCodings :: ByteString -> Either Error [Encoding]
contentCodings v = traverse coding (filter (not . BS.null) (map BS8.strip (BS8.split ',' v)))
 where
  coding c = case Text.toLower (Text.decodeLatin1 c) of
    "x-gzip" -> Right Gzip
    name
      | e : _ <- filter ((== name) . codingName) [minBound ..] -> Right e
      | otherwise -> Left (badCoding ("the server used the unknown content coding " <> name))

decoding :: [Encoding] -> BodyReader -> IO BodyReader
decoding cs input = foldM (flip decoder) input (reverse cs)

decoder :: Encoding -> BodyReader -> IO BodyReader
decoder = \case
  Identity -> pure
  Gzip -> zlib Zlib.gzipFormat
  -- Servers send raw deflate as often as the zlib format of RFC 9110.
  Deflate -> \input -> do
    first <- input
    rest <- pushBack first input
    zlib (if zlibHeader first then Zlib.zlibFormat else Zlib.rawFormat) rest
  Brotli -> \input -> Brotli.decompressIO Brotli.defaultDecompressParams >>= streaming input . fromBrotli
  Zstd -> \input -> Zstd.decompress >>= streaming input . fromZstd
 where
  zlib format input = streaming input (fromZlib (Zlib.decompressIO format Zlib.defaultDecompressParams))
  zlibHeader b = case BS.unpack (BS.take 2 b) of
    [cmf, flg] -> cmf .&. 0x0f == 8 && (fromIntegral cmf * 256 + fromIntegral flg :: Int) `mod` 31 == 0
    _ -> False

-- | One decoder's state. An empty input marks the end.
data Step
  = Need (ByteString -> IO Step)
  | Out ByteString (IO Step)
  | End
  | Failed String

streaming :: BodyReader -> Step -> IO BodyReader
streaming input start = do
  state <- newIORef start
  let next =
        readIORef state >>= \case
          Need k -> input >>= k >>= writeIORef state >> next
          Out out more -> do
            more >>= writeIORef state
            if BS.null out then next else pure out
          End -> pure BS.empty
          Failed e -> throwIO (badCoding (Text.pack e))
  pure next

fromZlib :: Zlib.DecompressStream IO -> Step
fromZlib = \case
  Zlib.DecompressInputRequired k -> Need (fmap fromZlib . k)
  Zlib.DecompressOutputAvailable out more -> Out out (fromZlib <$> more)
  Zlib.DecompressStreamEnd _ -> End
  Zlib.DecompressStreamError e -> Failed (show e)

fromBrotli :: Brotli.DecompressStream IO -> Step
fromBrotli = \case
  Brotli.DecompressInputRequired k -> Need (fmap fromBrotli . k)
  Brotli.DecompressOutputAvailable out more -> Out out (fromBrotli <$> more)
  Brotli.DecompressStreamEnd _ -> End
  Brotli.DecompressStreamError e -> Failed (Brotli.showBrotliDecoderErrorCode e)

fromZstd :: Zstd.Result -> Step
fromZstd = \case
  Zstd.Consume k -> Need (fmap fromZstd . k)
  Zstd.Produce out more -> Out out (fromZstd <$> more)
  Zstd.Done out -> Out out (pure End)
  Zstd.Error what e -> Failed (what <> ": " <> e)

badCoding :: Text.Text -> Error
badCoding = simpleError C.CURLE_BAD_CONTENT_ENCODING
