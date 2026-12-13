{-# OPTIONS_GHC -Wno-orphans #-}
{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.Options.Auth
  ( Credentials (..)
  , credentials
  , methods
  , proxyMethods
  , bearer
  , awsSigV4
  , Netrc (..)
  , netrc
  , unrestricted
  ) where

import Curl.Internal.Key
import Curl.Internal.Protocol
import Curl.Internal.Secret
import Curl.Internal.Settings
import Curl.Internal.Types.Auth qualified as Auth
import Curl.Low.Marshal qualified as C
import Data.Bits ((.|.))
import Data.Text (Text)
import Data.Text qualified as Text
import Foreign.C (CLong)
import GHC.Generics (Generic)
import System.OsPath (OsPath)

data Credentials = Credentials {user :: Text, password :: Secret Text}
  deriving stock (Generic, Show)

instance KnownOption AuthCredentials where
  type Value AuthCredentials = Credentials
  writes c =
    [ option "CURLOPT_USERNAME" textIn c.user
    , option "CURLOPT_PASSWORD" textIn (reveal c.password)
    ]
  sensitive _ = True

credentials :: Credentials -> Settings p
credentials = setting AuthCredentials

authNames :: [Auth.Method] -> Text
authNames = Text.intercalate "|" . map (fst . Auth.flag)

authBits :: [Auth.Method] -> CLong
authBits = foldl' (.|.) 0 . map (snd . Auth.flag)

instance KnownOption AuthMethods where
  type Value AuthMethods = [Auth.Method]
  writes ms = [optionAs "CURLOPT_HTTPAUTH" (authNames ms) long (authBits ms) | not (null ms)]

-- | Allows these authentication methods.
methods :: HTTPLike p => [Auth.Method] -> Settings p
methods = setting AuthMethods

instance KnownOption AuthProxyMethods where
  type Value AuthProxyMethods = [Auth.Method]
  writes ms = [optionAs "CURLOPT_PROXYAUTH" (authNames ms) long (authBits ms) | not (null ms)]

proxyMethods :: Proxied p => [Auth.Method] -> Settings p
proxyMethods = setting AuthProxyMethods

instance KnownOption AuthBearer where
  type Value AuthBearer = Secret Text
  writes t = [option "CURLOPT_XOAUTH2_BEARER" textIn (reveal t)]
  sensitive _ = True

-- | Authenticates with a bearer token.
bearer :: Secret Text -> Settings p
bearer = setting AuthBearer

instance KnownOption AuthAWSSigV4 where
  type Value AuthAWSSigV4 = Text
  writes t = [option "CURLOPT_AWS_SIGV4" textIn t]
  sensitive _ = True

-- | Signs requests with AWS Signature Version 4. The arguments are the
-- provider, an optional region and an optional service.
awsSigV4 :: HTTPOnly p => Text -> Maybe Text -> Maybe Text -> Settings p
awsSigV4 provider region service =
  setting
    AuthAWSSigV4
    (Text.intercalate ":" (provider : maybe [] pure region <> maybe [] pure service))

data Netrc = Ignore | Optional | Required
  deriving stock (Eq, Show)

instance KnownOption AuthNetrc where
  type Value AuthNetrc = (Netrc, Maybe OsPath)
  writes (n, f) =
    option "CURLOPT_NETRC" long (code n)
      : [option "CURLOPT_NETRC_FILE" pathIn p | Just p <- [f]]
   where
    code = \case
      Ignore -> C.cURL_NETRC_IGNORED
      Optional -> C.cURL_NETRC_OPTIONAL
      Required -> C.cURL_NETRC_REQUIRED

netrc :: Netrc -> Maybe OsPath -> Settings p
netrc n f = setting AuthNetrc (n, f)

instance KnownOption AuthUnrestricted where
  type Value AuthUnrestricted = ()
  sensitive () = True

-- | Sends the request's secrets, such as credentials and secret headers, after
-- a redirect to another origin. Any host that a redirect points to receives
-- them. A secret inside 'Curl.forOrigin' still goes only to its own origin.
unrestricted :: HTTPOnly p => Settings p
unrestricted = setting AuthUnrestricted ()
