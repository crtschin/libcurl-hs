module Curl.FTP
  ( listing
  , Listing (..)
  , appendUpload
  , createMissingDirs
  , activeMode
  , beforeTransfer
  , names
  , commands
  , When (..)
  , customRequest
  , noBody
  , fileTime
  , resumeFrom
  , Meta (..)
  ) where

import Curl.Internal.Key
import Curl.Internal.Meta.FTP
import Curl.Internal.Options hiding (fileTime, resumeFrom)
import Curl.Internal.Options qualified as O
import Curl.Internal.Options.FTP
import Curl.Internal.Protocol hiding (Meta)
import Curl.Internal.Settings
import Data.ByteString (ByteString)
import Data.ByteString.Char8 qualified as BS8
import Data.Text (Text)
import Data.Text.Encoding qualified as Text
import Data.Word (Word64)

-- | Splits a 'NamesOnly' listing into its file names.
names :: ByteString -> [Text]
names = map (Text.decodeUtf8Lenient . BS8.filter (/= '\r')) . filter (not . BS8.null) . BS8.lines

-- | Runs raw FTP commands before the request or after the transfer.
commands :: OnlyFor FTP p => When -> [Text] -> Settings p
commands w cs = setting Commands (map (w,) cs)

-- | Replaces @LIST@ with this listing command.
customRequest :: OnlyFor FTP p => Text -> Settings p
customRequest = setting CustomRequest

-- | Fetches only the size and time of the file.
noBody :: OnlyFor FTP p => Settings p
noBody = setting NoBody ()

-- | Asks the server for the modification time of the file.
fileTime :: OnlyFor FTP p => Settings p
fileTime = O.fileTime

-- | Sets a byte offset. A download starts at this offset. An upload resumes
-- writing the remote file at this offset.
resumeFrom :: OnlyFor FTP p => Word64 -> Settings p
resumeFrom = O.resumeFrom
