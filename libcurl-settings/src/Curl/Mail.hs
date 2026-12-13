-- | SMTP envelopes, and custom IMAP and POP3 commands.
module Curl.Mail
  ( envelope
  , Envelope (..)
  , customRequest
  ) where

import Curl.Internal.Key
import Curl.Internal.Options ()
import Curl.Internal.Options.Mail
import Curl.Internal.Protocol
import Curl.Internal.Settings
import Data.Text (Text)

-- | Replaces the default command. For example, use @"EXAMINE INBOX"@ for IMAP.
customRequest :: MailLike p => Text -> Settings p
customRequest = setting CustomRequest
