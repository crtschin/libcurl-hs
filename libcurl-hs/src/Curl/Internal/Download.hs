{-# LANGUAGE AllowAmbiguousTypes #-}
{-# LANGUAGE QuasiQuotes #-}
{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.Download
  ( download
  ) where

import Control.Applicative ((<|>))
import Control.Exception
import Control.Exception.Safe (tryAny)
import Control.Monad
import Curl.Internal.Decode
import Curl.Internal.Elaborate
import Curl.Internal.Info
import Curl.Internal.Key hiding (URL)
import Curl.Internal.Meta.HTTP qualified as HTTP
import Curl.Internal.Options hiding (transfer)
import Curl.Internal.Options.HTTP
import Curl.Internal.Protocol
import Curl.Internal.Response
import Curl.Internal.Run
import Curl.Internal.Settings
import Curl.Internal.Sync
import Curl.Internal.Types
import Curl.Internal.Types.HTTP
import Curl.Internal.URL
import Curl.Internal.URL qualified as URL
import Curl.Internal.Utils
import Curl.Low.Codes qualified as C
import Curl.Low.Date (parseDate)
import Data.ByteString (ByteString)
import Data.ByteString qualified as BS
import Data.ByteString.Char8 qualified as BS8
import Data.Char (toLower)
import Data.Either (isLeft)
import Data.Maybe (fromMaybe)
import Data.Text (Text)
import Data.Text qualified as Text
import Data.Text.Encoding qualified as Text
import Data.Time (UTCTime, defaultTimeLocale, formatTime, parseTimeM)
import Data.Word (Word64)
import GHC.IO.Handle.Lock (FileLockingNotSupported (..), LockMode (..), hTryLock)
import System.Directory.OsPath (doesFileExist, removePathForcibly, renameFile, setModificationTime)
import System.File.OsPath qualified as File
import System.IO
  ( Handle
  , IOMode (..)
  , SeekMode (..)
  , hFileSize
  , hSeek
  , hSetFileSize
  )
import System.IO.Error (alreadyInUseErrorType, isDoesNotExistError, mkIOError)
import System.OsPath (OsPath, decodeFS, osp, takeDirectory)

-- | Downloads the body to a file through @file.part@, and resumes a partial
-- download. Over HTTP, a status outside 2xx throws a @StatusError@, so only a
-- successful body reaches the file.
--
-- A resume needs the record in @file.part.meta@, and starts over without it.
-- A download to a file that another download is writing fails with an
-- 'alreadyInUseErrorType' error.
--
-- >>> :t download s (HTTP.get u) [osp|big.iso|]
-- download s (HTTP.get u) [osp|big.iso|] :: IO (Response HTTP ())
download
  :: forall p. (HasBody p, IsProtocol p) => Runner -> Request p -> OsPath -> IO (Response p ())
download r req path = withPartFile path (maybe "" identify (urlOf req)) $ \pf ->
  withPlan r (req <> fileTime <> overHTTP <> setting Resuming pf) $ \plan st -> do
    copyTo pf.handle st.body
    resp <- st.finish
    let reply = snd <$> httpReply @p st.code st.meta
    publish
      pf
      (lookupResolved MaxFileSize plan.settings)
      (maybe "" served reply)
      (maybe resp.info.fileTime lastModified reply)
    pure resp
 where
  overHTTP = case protocol @p of
    SHTTP -> keepEncoded <> expectSuccess
    _ -> mempty
  identify u =
    let o = origin u
     in o.scheme <> "://" <> o.host <> ":" <> o.port <> fromMaybe "" (URL.get URL.Path u)

data PartFile = PartFile
  { handle :: Handle
  , path :: OsPath
  , part :: OsPath
  , meta :: OsPath
  , out :: OsPath
  , target :: Text
  }

withPartFile :: OsPath -> Text -> (PartFile -> IO a) -> IO a
withPartFile path target k = File.withBinaryFile part ReadWriteMode $ \h -> do
  locked <- hTryLock h ExclusiveLock `catch` \FileLockingNotSupported -> pure True
  -- A download that finished between our open and our lock renamed the file.
  present <- doesFileExist part
  unless (locked && present) $ do
    shown <- decodeFS part
    throwIO (mkIOError alreadyInUseErrorType "download" Nothing (Just shown))
  let pf = PartFile{handle = h, path, part, meta = part <> [osp|.meta|], out = part <> [osp|.out|], target}
  k pf `onException` void (tryAny (cleanup pf))
 where
  part = path <> [osp|.part|]
  -- A part file stays only while it can resume.
  cleanup pf = do
    removePathForcibly pf.out
    keep <- (&&) <$> doesFileExist pf.meta <*> ((> 0) <$> hFileSize pf.handle)
    unless keep (removePathForcibly pf.part >> removePathForcibly pf.meta)

data Resuming

instance KnownOption Resuming where
  type Value Resuming = PartFile
  describe pf = Text.pack (show pf.part)
  around pf = [Layer AtResume (resuming pf)]

-- | Resumes if the part file's record matches. Otherwise starts over in a new
-- transfer.
resuming :: forall p a. IsProtocol p => PartFile -> AnyStep p -> Step p a
resuming pf (AnyStep step) plan k = do
  size <- hFileSize pf.handle
  saved <- readResume pf.meta
  case mfilter (\s -> size > 0 && s.target == pf.target) saved of
    Nothing -> step plan whole
    Just s -> do
      resumed <- refine (askFrom (size - 1) s.validator) plan
      try (step resumed (continue size s)) >>= \case
        Right (Just a, ended) -> pure (a, ended)
        Right (Nothing, _) -> startOver
        Left (e :: Error)
          | e.code == C.CURLE_BAD_DOWNLOAD_RESUME -> startOver
          | otherwise -> throwIO e
 where
  startOver = removePathForcibly pf.meta >> step plan whole
  cap = lookupResolved MaxFileSize plan.settings

  whole :: Streaming p -> IO a
  whole st = case httpReply @p st.code st.meta of
    Just (status, _) | not (success status) -> k st
    reply -> do
      serverTime <- fileTimeOf st
      let coding = maybe "" (served . snd) reply
          validator = Tag <$> (strongTag . snd =<< reply) <|> Modified <$> serverTime
      void (either throwIO pure (contentCodings coding))
      -- The truncation must be durable before a new validator claims the part file.
      removePathForcibly pf.meta
      hSetFileSize pf.handle 0
      hSeek pf.handle AbsoluteSeek 0
      syncHandle pf.handle
      forM_ validator $ \v -> File.writeFile' pf.meta (encodeResume (Resume pf.target v coding))
      k st

  continue :: Integer -> Resume -> Streaming p -> IO (Maybe a)
  continue size s st = case httpReply @p st.code st.meta of
    Just (status, m)
      | status == PartialContent -> case rangeToEnd m of
          Just (_, total)
            | Just c <- cap
            , total > fromIntegral c -> do
                removePathForcibly pf.meta
                throwIO (simpleError C.CURLE_FILESIZE_EXCEEDED "the file is larger than maxFileSize")
          Just (start, _) | start == size - 1 && served m == s.coding && current s.validator m -> overlap
          _ -> stop
      | status == Status 416 -> stop
      | otherwise -> Just <$> whole st
    Nothing -> do
      serverTime <- fileTimeOf st
      if Just s.validator == (Modified <$> serverTime) then overlap else stop
   where
    stop = Nothing <$ st.stop
    overlap = do
      hSeek pf.handle AbsoluteSeek (size - 1)
      held <- BS.hGet pf.handle 1
      first <- st.body
      if BS.null held || BS.take 1 first /= held || isLeft (contentCodings s.coding)
        then stop
        else do
          hSeek pf.handle SeekFromEnd 0
          rest <- pushBack (BS.drop 1 first) st.body
          Just <$> k (setBody rest st)

  fileTimeOf :: Streaming p -> IO (Maybe UTCTime)
  fileTimeOf st = case httpReply @p st.code st.meta of
    Just (_, m) -> pure (lastModified m)
    Nothing -> case st.transfer of Transfer onHandle _ -> join <$> onHandle (`runInfo` readFileTime)

-- | After a redirect, curl still reports the file time of an earlier response.
-- So the time of an HTTP reply comes from its own header.
lastModified :: HTTP.Meta -> Maybe UTCTime
lastModified m = lookupHeader "last-modified" m.headers >>= parseDate

-- | Asks again for the last byte of the part file. A complete part file then
-- still gets a confirming reply.
askFrom :: forall p. IsProtocol p => Integer -> Validator -> Settings p
askFrom from v = case protocol @p of
  SHTTP ->
    range (fromIntegral from) Nothing
      <> header "If-Range" (case v of Tag (ETag e) -> e; Modified t -> httpDate t)
  _ -> resumeFrom (fromIntegral from)

-- | Decodes the part file if it's encoded, then moves it into place.
publish :: PartFile -> Maybe Word64 -> ByteString -> Maybe UTCTime -> IO ()
publish pf cap coding serverTime = do
  syncHandle pf.handle
  cs <- either throwIO pure (contentCodings coding)
  encoded <- hFileSize pf.handle
  if all (== Identity) cs || encoded == 0
    then do
      -- curl caps each transfer, and a resume appends to the part file.
      forM_ cap $ \c -> when (fromIntegral encoded > c) $ do
        removePathForcibly pf.meta
        throwIO (simpleError C.CURLE_FILESIZE_EXCEEDED "the file is larger than maxFileSize")
      moveIn pf.part
    else do
      hSeek pf.handle AbsoluteSeek 0
      decoded <- decoding cs (BS.hGetSome pf.handle 65536)
      File.withBinaryFile
        pf.out
        WriteMode
        ( \o ->
            eachChunk ((,"the decoded body is larger than maxFileSize") <$> cap) (BS.hPut o) decoded
              >> syncHandle o
        )
        `catch` \(e :: Error) -> do
          -- The same bytes would fail again on every resume.
          when (e.code == C.CURLE_BAD_CONTENT_ENCODING) (removePathForcibly pf.meta)
          throwIO e
      moveIn pf.out
      removePathForcibly pf.part
  removePathForcibly pf.meta
  syncDirectory (takeDirectory pf.path)
 where
  moveIn f = do
    mapM_ (setModificationTime f) serverTime
    renameFile f pf.path

-- | Several header lines list their codings in order, like one line does.
served :: HTTP.Meta -> ByteString
served m = BS.intercalate ", " (map BS8.strip (lookupHeaders "content-encoding" m.headers))

strongTag :: HTTP.Meta -> Maybe ETag
strongTag m = mfilter (not . weak) (HTTP.etag m)

-- | The start of a range that runs to the end of the file, and the file's
-- size. curl does not check the range of the reply, and a server may answer a
-- shorter one. A range with an unknown total cannot show that it reaches the
-- end.
rangeToEnd :: HTTP.Meta -> Maybe (Integer, Integer)
rangeToEnd m = do
  value <- lookupHeader "content-range" m.headers
  let (unit, spec) = BS8.splitAt 6 value
  guard (BS8.map toLower unit == "bytes ")
  (start, rest) <- BS8.readInteger spec
  (end, rest') <- BS8.stripPrefix "-" rest >>= BS8.readInteger
  (total, rest'') <- BS8.stripPrefix "/" rest' >>= BS8.readInteger
  (start, total) <$ guard (BS.null rest'' && end + 1 == total)

-- | A cache or server that ignores @If-Range@ answers a changed file with a
-- range of the new one. A 206 may leave the validator out.
current :: Validator -> HTTP.Meta -> Bool
current v m = case v of
  Tag e -> maybe True (== e) (strongTag m)
  Modified t -> maybe True (== t) (lastModified m)

data Resume = Resume {target :: Text, validator :: Validator, coding :: ByteString}

data Validator = Tag ETag | Modified UTCTime
  deriving stock (Eq)

readResume :: OsPath -> IO (Maybe Resume)
readResume f =
  either (const Nothing) decodeResume <$> tryJust (guard . isDoesNotExistError) (File.readFile' f)

encodeResume :: Resume -> ByteString
encodeResume s =
  BS8.unlines
    [ Text.encodeUtf8 s.target
    , case s.validator of
        Tag (ETag e) -> "etag " <> e
        Modified t -> "time " <> httpDate t
    , "coding " <> s.coding
    ]

-- | A torn write fails to parse, or yields a tag or a coding that matches no
-- reply.
decodeResume :: ByteString -> Maybe Resume
decodeResume bs = case BS8.lines bs of
  [t, v, c] -> do
    target <- either (const Nothing) Just (Text.decodeUtf8' t)
    validator <- case BS8.break (== ' ') v of
      ("etag", e) -> Just (Tag (ETag (BS.drop 1 e)))
      ("time", d) -> Modified <$> parseTimeM False defaultTimeLocale httpDateFormat (BS8.unpack (BS.drop 1 d))
      _ -> Nothing
    Resume target validator <$> BS8.stripPrefix "coding " c
  _ -> Nothing

httpDateFormat :: String
httpDateFormat = "%a, %d %b %Y %H:%M:%S GMT"

httpDate :: UTCTime -> ByteString
httpDate = BS8.pack . formatTime defaultTimeLocale httpDateFormat

-- $setup
-- >>> :set -XOverloadedStrings -XOverloadedRecordDot -XDataKinds -XQuasiQuotes
-- >>> import Curl
-- >>> import Curl.HTTP qualified as HTTP
-- >>> import Curl.Test qualified as Test
-- >>> import Curl.URL qualified as URL
-- >>> import System.OsPath (osp)
-- >>> u <- URL.parse "https://example.com"
-- >>> let s = Test.stubHTTP mempty (\_ -> pure (Test.ok "hello"))
