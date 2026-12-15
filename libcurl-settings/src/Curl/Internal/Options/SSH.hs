{-# OPTIONS_GHC -Wno-orphans #-}
{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.Options.SSH
  ( keys
  , agent
  , knownHosts
  , HostKey (..)
  , KnownHostMatch (..)
  , HostKeyCheck (..)
  , hostKey
  ) where

import Curl.Internal.Key
import Curl.Internal.Protocol
import Curl.Internal.Secret
import Curl.Internal.Settings
import Curl.Low.Callback
import Curl.Low.Callback qualified as C
import Curl.Low.Marshal qualified as M
import Data.Maybe (isJust)
import Data.Text (Text)
import System.OsPath (OsPath)

instance KnownOption SSHKeys where
  type Value SSHKeys = (OsPath, OsPath, Maybe (Secret Text))
  writes (pub, priv, pass) =
    [ option "CURLOPT_SSH_PUBLIC_KEYFILE" pathIn pub
    , option "CURLOPT_SSH_PRIVATE_KEYFILE" pathIn priv
    ]
      <> [option "CURLOPT_KEYPASSWD" textIn (reveal p) | Just p <- [pass]]
  sensitive (_, _, pass) = isJust pass

instance KnownOption SSHAgent where
  type Value SSHAgent = ()
  writes () = [option "CURLOPT_SSH_AUTH_TYPES" long M.cURLSSH_AUTH_AGENT]

instance KnownOption SSHKnownHosts where
  type Value SSHKnownHosts = OsPath
  writes f = [option "CURLOPT_SSH_KNOWNHOSTS" pathIn f]

knownHosts :: SSHLike p => OsPath -> Settings p
knownHosts = setting SSHKnownHosts

-- | How to check the server's host key. 'Policy' needs @SSH.knownHosts@.
data HostKeyCheck = PinSHA256 Text | Policy (HostKey -> KnownHostMatch -> Bool)

instance KnownOption SSHHostKey where
  type Value SSHHostKey = HostKeyCheck
  writes = \case
    PinSHA256 t -> [option "CURLOPT_SSH_HOST_PUBLIC_KEY_SHA256" textIn t]
    Policy f -> [hostKeyWrite f]
  describe = \case
    PinSHA256 t -> "PinSHA256 " <> t
    Policy _ -> "<host key policy>"

hostKeyWrite :: (HostKey -> KnownHostMatch -> Bool) -> Write
hostKeyWrite f =
  callbackWrite "CURLOPT_SSH_KEYFUNCTION" "<host key policy>" (callbackIn C.Curl_sshkeycallback) $ \ctx _ ->
    pure (hostKeyCallback ctx.failed (\k m -> pure (f k m)))

hostKey :: SSHLike p => HostKeyCheck -> Settings p
hostKey = setting SSHHostKey

-- | Authenticates with a key pair. The arguments are the public key file, the
-- private key file and the optional passphrase of the private key.
keys :: SSHLike p => OsPath -> OsPath -> Maybe (Secret Text) -> Settings p
keys pub priv pass = setting SSHKeys (pub, priv, pass)

-- | Authenticates only through the SSH agent. curl then tries no key file and
-- no password.
agent :: SSHLike p => Settings p
agent = setting SSHAgent ()
