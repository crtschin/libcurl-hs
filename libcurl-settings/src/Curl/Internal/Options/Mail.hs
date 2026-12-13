{-# OPTIONS_GHC -Wno-orphans #-}
{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.Options.Mail
  ( Envelope (..)
  , envelope
  ) where

import Curl.Internal.Key
import Curl.Internal.Protocol
import Curl.Internal.Settings
import Data.Text (Text)
import Data.Text.Encoding qualified as Text
import GHC.Generics (Generic)

data Envelope = Envelope {from :: Text, to :: [Text], allowRecipientFailures :: Bool}
  deriving stock (Eq, Generic, Show)

instance KnownOption MailEnvelope where
  type Value MailEnvelope = Envelope
  writes e =
    [ option "CURLOPT_MAIL_FROM" textIn e.from
    , option "CURLOPT_MAIL_RCPT" slistIn (map Text.encodeUtf8 e.to)
    , option "CURLOPT_MAIL_RCPT_ALLOWFAILS" long (fromEnum e.allowRecipientFailures)
    ]

envelope :: OnlyFor SMTP p => Envelope -> Settings p
envelope = setting MailEnvelope
