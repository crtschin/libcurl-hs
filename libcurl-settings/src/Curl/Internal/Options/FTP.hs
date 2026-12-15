{-# OPTIONS_GHC -Wno-orphans #-}
{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.Options.FTP
  ( Listing (..)
  , listing
  , appendUpload
  , createMissingDirs
  , activeMode
  , beforeTransfer
  ) where

import Curl.Internal.Key hiding (URL)
import Curl.Internal.Protocol
import Curl.Internal.Settings
import Data.Text (Text)
import Data.Text.Encoding qualified as Text

data Listing = Full | NamesOnly
  deriving stock (Eq, Show)

instance KnownOption FTPListing where
  type Value FTPListing = Listing
  writes l = [option "CURLOPT_DIRLISTONLY" long (fromEnum (l == NamesOnly))]

-- | Chooses the format of a directory listing. It applies only to a URL that
-- ends in a slash.
listing :: OnlyFor FTP p => Listing -> Settings p
listing = setting FTPListing

instance KnownOption FTPAppendUpload where
  type Value FTPAppendUpload = ()
  writes () = [option "CURLOPT_APPEND" long (1 :: Int)]

appendUpload :: OnlyFor FTP p => Settings p
appendUpload = setting FTPAppendUpload ()

instance KnownOption FTPCreateMissingDirs where
  type Value FTPCreateMissingDirs = ()
  writes () = [option "CURLOPT_FTP_CREATE_MISSING_DIRS" long (1 :: Int)]

createMissingDirs :: OnlyFor FTP p => Settings p
createMissingDirs = setting FTPCreateMissingDirs ()

instance KnownOption FTPActiveMode where
  type Value FTPActiveMode = Text
  writes t = [option "CURLOPT_FTPPORT" textIn t]

activeMode :: OnlyFor FTP p => Text -> Settings p
activeMode = setting FTPActiveMode

instance KnownOption FTPBeforeTransfer where
  type Value FTPBeforeTransfer = [Text]
  merge = (<>)
  writes cs = [option "CURLOPT_PREQUOTE" slistIn (map Text.encodeUtf8 cs)]

beforeTransfer :: OnlyFor FTP p => [Text] -> Settings p
beforeTransfer = setting FTPBeforeTransfer
