{-# LANGUAGE AllowAmbiguousTypes #-}
{-# LANGUAGE DefaultSignatures #-}
{-# LANGUAGE TypeData #-}
{-# LANGUAGE UndecidableInstances #-}
{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.Protocol
  ( Protocol (..)
  , SProtocol (..)
  , IsProtocol (..)
  , protocolName
  , isHTTPLike
  , schemes
  , Meta
  , ReplyCode
  , HTTPLike
  , OnlyFor
  , HTTPOnly
  , Secure
  , StartTLS
  , SSHLike
  , Proxied
  , MIMELike
  , MailLike
  , HasBody
  ) where

import Curl.Internal.Meta.FTP qualified as FTP
import Curl.Internal.Meta.HTTP qualified as HTTP
import Curl.Internal.Meta.RTSP qualified as RTSP
import Curl.Internal.Types hiding (Text)
import Curl.Internal.Types.HTTP
import Data.Kind (Constraint, Type)
import Data.Text (Text)
import Data.Text qualified as Text
import GHC.TypeLits (ErrorMessage (..), Symbol, TypeError)
import Type.Reflection (Typeable, typeRep)

-- | The protocols, as types only, as in @transfer FTP u@ and @Settings HTTP@.
type data Protocol
  = HTTP
  | WS
  | FTP
  | SFTP
  | SCP
  | SMTP
  | IMAP
  | POP3
  | MQTT
  | RTSP
  | TFTP
  | Telnet
  | Dict
  | SMB
  | LDAP
  | Gopher
  | File
  | -- | Settings for every protocol. Only a runner's defaults can hold them.
    AnyProtocol

data SProtocol (p :: Protocol) where
  SHTTP :: SProtocol HTTP
  SWS :: SProtocol WS
  SFTP_ :: SProtocol FTP
  SSFTP :: SProtocol SFTP
  SSCP :: SProtocol SCP
  SSMTP :: SProtocol SMTP
  SIMAP :: SProtocol IMAP
  SPOP3 :: SProtocol POP3
  SMQTT :: SProtocol MQTT
  SRTSP :: SProtocol RTSP
  STFTP :: SProtocol TFTP
  STelnet :: SProtocol Telnet
  SDict :: SProtocol Dict
  SSMB :: SProtocol SMB
  SLDAP :: SProtocol LDAP
  SGopher :: SProtocol Gopher
  SFile :: SProtocol File

-- | The protocols a transfer can have. @AnyProtocol@ has no instance.
class Typeable p => IsProtocol (p :: Protocol) where
  protocol :: SProtocol p
  toReplyCode :: Int -> ReplyCode p
  default toReplyCode :: ReplyCode p ~ Int => Int -> ReplyCode p
  toReplyCode = id
  fromReplyCode :: ReplyCode p -> Int
  default fromReplyCode :: ReplyCode p ~ Int => ReplyCode p -> Int
  fromReplyCode = id

  httpReply :: ReplyCode p -> Meta p -> Maybe (Status, HTTP.Meta)
  httpReply _ _ = Nothing

instance IsProtocol HTTP where
  protocol = SHTTP
  toReplyCode = Status
  fromReplyCode (Status n) = n
  httpReply s m = Just (s, m)

instance IsProtocol WS where protocol = SWS
instance IsProtocol FTP where protocol = SFTP_
instance IsProtocol SFTP where protocol = SSFTP
instance IsProtocol SCP where protocol = SSCP
instance IsProtocol SMTP where protocol = SSMTP
instance IsProtocol IMAP where protocol = SIMAP
instance IsProtocol POP3 where protocol = SPOP3
instance IsProtocol MQTT where protocol = SMQTT
instance IsProtocol RTSP where protocol = SRTSP
instance IsProtocol TFTP where protocol = STFTP
instance IsProtocol Telnet where protocol = STelnet
instance IsProtocol Dict where protocol = SDict
instance IsProtocol SMB where protocol = SSMB
instance IsProtocol LDAP where protocol = SLDAP
instance IsProtocol Gopher where protocol = SGopher
instance IsProtocol File where protocol = SFile

-- | The protocol's name, as 'Curl.forProtocol' scopes it.
protocolName :: forall p -> IsProtocol p => Text
protocolName p = Text.pack (show (typeRep @p))

isHTTPLike :: SProtocol p -> Bool
isHTTPLike = \case
  SHTTP -> True
  SWS -> True
  _ -> False

schemes :: SProtocol p -> [Text]
schemes = \case
  SHTTP -> ["http", "https"]
  SWS -> ["ws", "wss"]
  SFTP_ -> ["ftp", "ftps"]
  SSFTP -> ["sftp"]
  SSCP -> ["scp"]
  SSMTP -> ["smtp", "smtps"]
  SIMAP -> ["imap", "imaps"]
  SPOP3 -> ["pop3", "pop3s"]
  SMQTT -> ["mqtt"]
  SRTSP -> ["rtsp"]
  STFTP -> ["tftp"]
  STelnet -> ["telnet"]
  SDict -> ["dict"]
  SSMB -> ["smb", "smbs"]
  SLDAP -> ["ldap", "ldaps"]
  SGopher -> ["gopher", "gophers"]
  SFile -> ["file"]

type family Meta (p :: Protocol) :: Type where
  Meta HTTP = HTTP.Meta
  Meta WS = WebSocket
  Meta FTP = FTP.Meta
  Meta RTSP = RTSP.Meta
  Meta p = ()

-- | The response code, as a 'Status' for HTTP.
type family ReplyCode (p :: Protocol) :: Type where
  ReplyCode HTTP = Status
  ReplyCode p = Int

type Refuse (what :: Symbol) (p :: Protocol) =
  TypeError ('Text what ':<>: 'Text " settings do not apply to " ':<>: 'ShowType p)

type HTTPLike :: Protocol -> Constraint
type family HTTPLike p where
  HTTPLike HTTP = ()
  HTTPLike WS = ()
  HTTPLike AnyProtocol = ()
  HTTPLike p = Refuse "HTTP" p

-- | Settings of protocol @q@ only, as in @OnlyFor FTP p => Settings p@. A
-- runner's defaults accept them for every transfer. 'Curl.forProtocol' limits
-- them to @q@.
type OnlyFor :: Protocol -> Protocol -> Constraint
type family OnlyFor q p where
  OnlyFor q q = ()
  OnlyFor q AnyProtocol = ()
  OnlyFor q p =
    TypeError ('ShowType q ':<>: 'Text " settings do not apply to " ':<>: 'ShowType p)

-- | The settings of "Curl.HTTP" that a WebSocket does not accept.
type HTTPOnly p = OnlyFor HTTP p

type Secure :: Protocol -> Constraint
type family Secure p where
  Secure HTTP = ()
  Secure WS = ()
  Secure FTP = ()
  Secure SMTP = ()
  Secure IMAP = ()
  Secure POP3 = ()
  Secure SMB = ()
  Secure LDAP = ()
  Secure Gopher = ()
  Secure MQTT = ()
  Secure AnyProtocol = ()
  Secure p = Refuse "TLS" p

type StartTLS :: Protocol -> Constraint
type family StartTLS p where
  StartTLS FTP = ()
  StartTLS SMTP = ()
  StartTLS IMAP = ()
  StartTLS POP3 = ()
  StartTLS AnyProtocol = ()
  StartTLS p = Refuse "STARTTLS" p

type SSHLike :: Protocol -> Constraint
type family SSHLike p where
  SSHLike SFTP = ()
  SSHLike SCP = ()
  SSHLike AnyProtocol = ()
  SSHLike p = Refuse "SSH" p

type Proxied :: Protocol -> Constraint
type family Proxied p where
  Proxied File = Refuse "proxy" File
  Proxied TFTP = Refuse "proxy" TFTP
  Proxied p = ()

type MIMELike :: Protocol -> Constraint
type family MIMELike p where
  MIMELike HTTP = ()
  MIMELike SMTP = ()
  MIMELike IMAP = ()
  MIMELike AnyProtocol = ()
  MIMELike p = Refuse "MIME" p

type MailLike :: Protocol -> Constraint
type family MailLike p where
  MailLike SMTP = ()
  MailLike IMAP = ()
  MailLike POP3 = ()
  MailLike AnyProtocol = ()
  MailLike p = Refuse "mail" p

type HasBody :: Protocol -> Constraint
type family HasBody p where
  HasBody WS =
    TypeError ('Text "A WebSocket has messages: use WebSocket.with for a Request WS")
  HasBody p = ()
