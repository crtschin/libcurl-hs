{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.Source
  ( Source (..)
  , Part (..)
  , UploadContent (..)
  , MIMEPartOf (..)
  , MIMEPart
  , MIMEContent (..)
  , Encoding (..)
  , bytes
  , lazyBytes
  , chunks
  , file
  , rewindable
  , oneShot
  , inMemory
  , isRewindable
  , sourceSize
  , openSource
  ) where

import Control.Exception (bracketOnError, mask_)
import Curl.Internal.Types
import Curl.Internal.Types.HTTP hiding (Encoding (..))
import Curl.Internal.Utils
import Data.ByteString (ByteString)
import Data.ByteString qualified as BS
import Data.ByteString.Lazy qualified as LBS
import Data.IORef
import Data.Maybe (fromMaybe)
import Data.String (IsString (..))
import Data.Text (Text)
import Data.Text qualified as Text
import Data.Text.Display (Display (..))
import Data.Text.Encoding qualified as Text
import Data.Word (Word64)
import System.File.OsPath (openBinaryFile, withBinaryFile)
import System.IO (IOMode (..), hClose, hFileSize)
import System.OsPath (OsPath)

data Part
  = PBytes ByteString
  | PLazy LBS.ByteString
  | PChunks [ByteString]
  | PFile OsPath
  | PRewindable (Maybe Word64) (IO BodyReader)
  | POneShot (Maybe Word64) BodyReader

-- | Parts sent one after the other.
data Source = Source {parts :: [Part], trailers :: Maybe (IO [(HeaderName, ByteString)])}

-- | The later source's trailers win.
instance Semigroup Source where
  a <> b = Source (a.parts <> b.parts) (maybe a.trailers Just b.trailers)

-- | A literal as its UTF-8 bytes.
instance IsString Source where
  fromString = bytes . Text.encodeUtf8 . Text.pack

instance Monoid Source where
  mempty = Source [] Nothing

instance Display Source where
  displayBuilder (Source ps _) = "<source of " <> displayBuilder (length ps) <> " parts>"

-- | A body to upload. A plain source has an optional content type.
data UploadContent = UploadSource (Maybe ByteString) Source | UploadMIME [MIMEPart]

instance Display UploadContent where
  displayBuilder = \case
    UploadSource ct s -> displayBuilder s <> maybe "" (\t -> " as " <> displayBuilder (Text.decodeUtf8Lenient t)) ct
    UploadMIME ps -> "<mime body of " <> displayBuilder (length ps) <> " parts>"

-- | A MIME part whose streams are @s@.
data MIMEPartOf s = MIMEPart
  { name :: Text
  , content :: MIMEContent s
  , filename :: Maybe Text
  , contentType :: Maybe Text
  , encoding :: Maybe Encoding
  , headers :: [(HeaderName, ByteString)]
  }
  deriving stock (Foldable, Functor, Traversable)

type MIMEPart = MIMEPartOf (IO BodyReader)

instance Display (MIMEPartOf s) where
  displayBuilder p = "<mime part " <> displayBuilder p.name <> ">"

data MIMEContent s
  = MField ByteString
  | MFile OsPath
  | MStream (Maybe Word64) s
  | MNested [MIMEPartOf s]
  deriving stock (Foldable, Functor, Traversable)

data Encoding = Binary | EightBit | SevenBit | Base64 | QuotedPrintable
  deriving stock (Eq, Show)

-- | Bytes in memory.
bytes :: ByteString -> Source
bytes b = Source [PBytes b] Nothing

-- | Bytes in memory, sent chunk by chunk.
lazyBytes :: LBS.ByteString -> Source
lazyBytes b = Source [PLazy b] Nothing

-- | The bytes of a lazy list, sent as the upload reads them. The size is
-- unknown, so HTTP/1.1 sends the body chunked.
--
-- Reading forces the list. An exception while forcing fails the upload. Each
-- attempt reads the list from its start, so forced chunks stay in memory as
-- long as the request does.
chunks :: [ByteString] -> Source
chunks cs = Source [PChunks cs] Nothing

-- | The file at this path. Each attempt opens the file again.
file :: OsPath -> Source
file p = Source [PFile p] Nothing

-- | A source that opens a new reader for each attempt.
rewindable :: Maybe Word64 -> IO BodyReader -> Source
rewindable n o = Source [PRewindable n o] Nothing

-- | A source that can be read once.
oneShot :: Maybe Word64 -> BodyReader -> Source
oneShot n r = Source [POneShot n r] Nothing

inMemory :: Source -> Maybe ByteString
inMemory (Source ps _) = BS.concat <$> traverse mem ps
 where
  mem = \case
    PBytes b -> Just b
    PLazy b -> Just (LBS.toStrict b)
    _ -> Nothing

isRewindable :: Source -> Bool
isRewindable (Source ps _) = all (\case POneShot{} -> False; _ -> True) ps

sourceSize :: Source -> IO (Maybe Word64)
sourceSize (Source ps _) = fmap sum . sequence <$> traverse partSize ps
 where
  partSize = \case
    PBytes b -> pure (Just (fromIntegral (BS.length b)))
    PLazy b -> pure (Just (fromIntegral (LBS.length b)))
    PChunks _ -> pure Nothing
    PFile f -> Just . fromIntegral <$> withBinaryFile f ReadMode hFileSize
    PRewindable n _ -> pure n
    POneShot n _ -> pure n

openSource :: Source -> IO (BodyReader, IO ())
openSource (Source parts _) = do
  state <- newIORef (pure BS.empty, pure (), parts)
  let next = do
        (reader, close, rest) <- readIORef state
        chunk <- reader
        if not (BS.null chunk)
          then pure chunk
          else do
            -- A cancelled feeder closes its current part. So the swap and the
            -- open must each finish once started.
            mask_ (writeIORef state (pure BS.empty, pure (), rest) >> close)
            case rest of
              [] -> pure BS.empty
              p : ps -> mask_ (openPart p >>= \(r, c) -> writeIORef state (r, c, ps)) >> next
  pure (next, readIORef state >>= \(_, close, _) -> close)

openPart :: Part -> IO (BodyReader, IO ())
openPart = \case
  PBytes b -> once [b]
  PLazy b -> once (LBS.toChunks b)
  PChunks cs -> once cs
  PFile f ->
    bracketOnError (openBinaryFile f ReadMode) hClose $ \h ->
      pure (BS.hGetSome h 65536, hClose h)
  PRewindable _ o -> (,pure ()) <$> o
  POneShot _ r -> pure (r, pure ())
 where
  once cs = do
    ref <- newIORef (filter (not . BS.null) cs)
    pure (fromMaybe BS.empty <$> popIORef ref, pure ())
