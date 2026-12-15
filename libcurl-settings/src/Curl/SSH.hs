-- | Authentication and host keys for SFTP and SCP, and SFTP commands.
module Curl.SSH
  ( keys
  , agent
  , knownHosts
  , hostKey
  , HostKeyCheck (..)
  , HostKey (..)
  , KnownHostMatch (..)
  , commands
  , When (..)
  , resumeFrom
  ) where

import Curl.Internal.Key
import Curl.Internal.Options hiding (resumeFrom)
import Curl.Internal.Options qualified as O
import Curl.Internal.Options.SSH
import Curl.Internal.Protocol
import Curl.Internal.Settings
import Data.Text (Text)
import Data.Word (Word64)

-- | Runs SFTP commands before the request or after the transfer.
commands :: OnlyFor SFTP p => When -> [Text] -> Settings p
commands w cs = setting Commands (map (w,) cs)

-- | Sets a byte offset. A download starts at this offset. An upload resumes
-- writing the remote file at this offset.
resumeFrom :: SSHLike p => Word64 -> Settings p
resumeFrom = O.resumeFrom
