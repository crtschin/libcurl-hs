{-# LANGUAGE AllowAmbiguousTypes #-}
{-# OPTIONS_GHC -Wno-orphans #-}
{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.Options.TLS
  ( CertSource (..)
  , ClientCert (..)
  , CertFormat (..)
  , forProxy
  , caBundle
  , clientCert
  , pinnedKey
  , minVersion
  , maxVersion
  , options
  , caPath
  , crlFile
  , ciphers
  , tls13Ciphers
  , insecure
  , upgrade
  , Upgrade (..)
  , certInfo
  , verifyStatus
  , curves
  ) where

import Control.Applicative ((<|>))
import Curl.Internal.Key
import Curl.Internal.Protocol
import Curl.Internal.Secret
import Curl.Internal.Settings
import Curl.Internal.Types.TLS
import Curl.Internal.Types.TLS qualified as TLS
import Curl.Low.Codes
import Curl.Low.Marshal
import Curl.Low.Marshal qualified as M
import Data.Bits ((.|.))
import Data.ByteString (ByteString)
import Data.Foldable (asum)
import Data.Text (Text)
import Data.Text qualified as Text
import GHC.Generics (Generic)
import GHC.TypeLits (KnownSymbol)
import System.OsPath (OsPath)
import Type.Reflection (Typeable, eqTypeRep, typeRep, (:~~:) (..))

data CertSource = CertFile OsPath | CertBlob (Secret ByteString)
  deriving stock (Eq, Generic, Show)

-- | The encoding of a client certificate and its key. A P12 bundle contains
-- both.
data CertFormat = PEM | DER | P12
  deriving stock (Eq, Generic, Show)

data ClientCert = ClientCert
  { format :: CertFormat
  , cert :: CertSource
  , key :: Maybe CertSource
  , password :: Maybe (Secret Text)
  }
  deriving stock (Generic, Show)

-- | Which connection a TLS setting applies to.
class Typeable s => KnownSide (s :: Side) where
  -- | Picks the server's or the proxy's variant.
  onSide :: a -> a -> a

instance KnownSide OnServer where
  onSide server _ = server

instance KnownSide OnProxy where
  onSide _ proxy = proxy

instance KnownSide s => KnownOption (TLSInsecure s) where
  type Value (TLSInsecure s) = ()
  writes () =
    [ sideOption @s "CURLOPT_SSL_VERIFYPEER" "CURLOPT_PROXY_SSL_VERIFYPEER" long (0 :: Int)
    , sideOption @s "CURLOPT_SSL_VERIFYHOST" "CURLOPT_PROXY_SSL_VERIFYHOST" long (0 :: Int)
    ]

instance KnownSide s => KnownOption (TLSCABundle s) where
  type Value (TLSCABundle s) = CertSource
  writes =
    source
      (sideOption @s "CURLOPT_CAINFO" "CURLOPT_PROXY_CAINFO" pathIn)
      (sideOption @s "CURLOPT_CAINFO_BLOB" "CURLOPT_PROXY_CAINFO_BLOB" blobIn)

instance KnownSide s => KnownOption (TLSClientCert s) where
  type Value (TLSClientCert s) = ClientCert
  writes c =
    source
      (sideOption @s "CURLOPT_SSLCERT" "CURLOPT_PROXY_SSLCERT" pathIn)
      (sideOption @s "CURLOPT_SSLCERT_BLOB" "CURLOPT_PROXY_SSLCERT_BLOB" blobIn)
      c.cert
      <> [ sideOption @s "CURLOPT_SSLCERTTYPE" "CURLOPT_PROXY_SSLCERTTYPE" textIn (certType c.format)
         ]
      <> foldMap
        ( source
            (sideOption @s "CURLOPT_SSLKEY" "CURLOPT_PROXY_SSLKEY" pathIn)
            (sideOption @s "CURLOPT_SSLKEY_BLOB" "CURLOPT_PROXY_SSLKEY_BLOB" blobIn)
        )
        c.key
      <> [ sideOption @s "CURLOPT_SSLKEYTYPE" "CURLOPT_PROXY_SSLKEYTYPE" textIn t
         | Just t <- [keyType c.format]
         ]
      <> [ sideOption @s "CURLOPT_KEYPASSWD" "CURLOPT_PROXY_KEYPASSWD" textIn p
         | Just p <- [reveal <$> c.password]
         ]
  sensitive _ = True
  proxyBound _ = onSide @s False True

instance KnownSide s => KnownOption (TLSPinnedKey s) where
  type Value (TLSPinnedKey s) = Text
  writes k =
    [ sideOption @s "CURLOPT_PINNEDPUBLICKEY" "CURLOPT_PROXY_PINNEDPUBLICKEY" textIn k
    ]

-- | curl sets the oldest and the newest version in one option.
instance KnownSide s => KnownOption (TLSVersions s) where
  type Value (TLSVersions s) = (Maybe TLS.Version, Maybe TLS.Version)
  merge (lo, hi) (lo', hi') = (lo' <|> lo, hi' <|> hi)
  writes (lo, hi) =
    [ sideOption @s "CURLOPT_SSLVERSION" "CURLOPT_PROXY_SSLVERSION" long $
        maybe 0 least lo .|. maybe 0 most hi
    ]
   where
    least = \case
      TLS.TLS1_0 -> M.cURL_SSLVERSION_TLSv1_0
      TLS.TLS1_1 -> M.cURL_SSLVERSION_TLSv1_1
      TLS.TLS1_2 -> M.cURL_SSLVERSION_TLSv1_2
      TLS.TLS1_3 -> M.cURL_SSLVERSION_TLSv1_3
    most = \case
      TLS.TLS1_0 -> M.cURL_SSLVERSION_MAX_TLSv1_0
      TLS.TLS1_1 -> M.cURL_SSLVERSION_MAX_TLSv1_1
      TLS.TLS1_2 -> M.cURL_SSLVERSION_MAX_TLSv1_2
      TLS.TLS1_3 -> M.cURL_SSLVERSION_MAX_TLSv1_3

instance KnownSide s => KnownOption (TLSOptions s) where
  type Value (TLSOptions s) = [TLS.Option]
  writes os =
    [ sideOption @s "CURLOPT_SSL_OPTIONS" "CURLOPT_PROXY_SSL_OPTIONS" long $
        foldl' (.|.) 0 (map bit os)
    ]
   where
    bit = \case
      NoPartialChain -> M.cURLSSLOPT_NO_PARTIALCHAIN
      NativeCA -> M.cURLSSLOPT_NATIVE_CA
      EarlyData -> M.cURLSSLOPT_EARLYDATA

instance KnownSide s => KnownOption (TLSCAPath s) where
  type Value (TLSCAPath s) = OsPath
  writes p = [sideOption @s "CURLOPT_CAPATH" "CURLOPT_PROXY_CAPATH" pathIn p]

instance KnownSide s => KnownOption (TLSCRLFile s) where
  type Value (TLSCRLFile s) = OsPath
  writes p = [sideOption @s "CURLOPT_CRLFILE" "CURLOPT_PROXY_CRLFILE" pathIn p]

instance KnownSide s => KnownOption (TLSCiphers s) where
  type Value (TLSCiphers s) = [Text]
  writes cs =
    [ sideOption @s "CURLOPT_SSL_CIPHER_LIST" "CURLOPT_PROXY_SSL_CIPHER_LIST" textIn $
        Text.intercalate ":" cs
    ]

instance KnownSide s => KnownOption (TLS13Ciphers s) where
  type Value (TLS13Ciphers s) = [Text]
  writes cs =
    [ sideOption @s "CURLOPT_TLS13_CIPHERS" "CURLOPT_PROXY_TLS13_CIPHERS" textIn $
        Text.intercalate ":" cs
    ]

-- | One option for either side, with one marshaller for both sides.
sideOption
  :: forall s
   . KnownSide s
  => forall server
  ->forall proxy
  ->forall c a
   . ( EasySetOpt proxy (c -> IO CURLcode)
     , EasySetOpt server (c -> IO CURLcode)
     , KnownSymbol proxy
     , KnownSymbol server
     , Show a
     )
  => OptionMarshal a c
  -> a
  -> Write
sideOption server proxy m = onSide @s (option server m) (option proxy m)

source :: (OsPath -> Write) -> (ByteString -> Write) -> CertSource -> [Write]
source file blob = \case
  CertFile p -> [file p]
  CertBlob b -> [blob (reveal b)]

certType :: CertFormat -> Text
certType = \case
  PEM -> "PEM"
  DER -> "DER"
  P12 -> "P12"

-- | curl takes the key from a P12 bundle, and has no P12 key type.
keyType :: CertFormat -> Maybe Text
keyType = \case
  PEM -> Just "PEM"
  DER -> Just "DER"
  P12 -> Nothing

-- | A TLS setting that 'forProxy' moves to the proxy.
data Sided
  = forall (k :: Side -> TLSKey).
    (KnownOption (k OnProxy), KnownOption (k OnServer), Value (k OnServer) ~ Value (k OnProxy)) =>
    Sided

sided :: [Sided]
sided =
  [ Sided @TLSInsecure
  , Sided @TLSCABundle
  , Sided @TLSClientCert
  , Sided @TLSPinnedKey
  , Sided @TLSVersions
  , Sided @TLSOptions
  , Sided @TLSCAPath
  , Sided @TLSCRLFile
  , Sided @TLSCiphers
  , Sided @TLS13Ciphers
  ]

-- | Applies these TLS settings to the proxy connection. 'verifyStatus' and
-- 'curves' stay on the server connection, because curl has no proxy variant of
-- them.
forProxy :: Proxied p => Settings p -> Settings p
forProxy (Settings es) = Settings (fmap toProxy es)
 where
  toProxy e = maybe e (Entry e.conds e.fromDefaults) (asum (map (onProxy e.op) sided))
  onProxy :: Op -> Sided -> Maybe Op
  onProxy op (Sided @k) = case op of
    Set @o v
      | Just HRefl <- eqTypeRep (typeRep @o) (typeRep @(k OnServer)) -> Just (Set @(k OnProxy) v)
    Unset i
      | i == keyOf (k OnServer) -> Just (Unset (keyOf (k OnProxy)))
    _ -> Nothing

data Upgrade = Try | Control | Require
  deriving stock (Enum, Eq, Show)

instance KnownOption TLSUpgrade where
  type Value TLSUpgrade = Upgrade
  writes u = [option "CURLOPT_USE_SSL" long (code u)]
   where
    code = \case
      Try -> M.cURLUSESSL_TRY
      Control -> M.cURLUSESSL_CONTROL
      Require -> M.cURLUSESSL_ALL

instance KnownOption TLSCertInfo where
  type Value TLSCertInfo = ()
  writes () = [option "CURLOPT_CERTINFO" long (1 :: Int)]

certInfo :: Settings p
certInfo = setting TLSCertInfo ()

instance KnownOption TLSVerifyStatus where
  type Value TLSVerifyStatus = ()
  writes () = [option "CURLOPT_SSL_VERIFYSTATUS" long (1 :: Int)]

-- | Requires a stapled OCSP response that says the server's certificate is
-- good. curl fails the transfer if the TLS library cannot check this.
verifyStatus :: Secure p => Settings p
verifyStatus = setting TLSVerifyStatus ()

instance KnownOption TLSCurves where
  type Value TLSCurves = [Text]
  writes cs = [option "CURLOPT_SSL_EC_CURVES" textIn (Text.intercalate ":" cs)]

-- | The key exchange groups to offer, such as @X25519@ or @P-256@. Use the
-- names of the TLS library.
curves :: Secure p => [Text] -> Settings p
curves = setting TLSCurves

-- | Verifies the server against these CA certificates. They replace the
-- certificates that curl was built to trust.
caBundle :: Secure p => CertSource -> Settings p
caBundle = setting (TLSCABundle OnServer)

-- | Sends a client certificate. Without a key, curl reads the key from the
-- certificate, as for a P12 bundle.
clientCert :: Secure p => ClientCert -> Settings p
clientCert = setting (TLSClientCert OnServer)

-- | Fails the connection unless the server's public key matches. The argument
-- is one of:
--
-- * The path of a PEM or DER key file.
-- * One or more base64 SHA-256 hashes of the key. Prefix each hash with
--   @sha256\/\/@ and separate the hashes with @;@. For example:
--   @"sha256\/\/YhKJKSzoTt2b5FP18fvpHo7fJYqQCjAa3HWY3tvRMwE="@.
pinnedKey :: Secure p => Text -> Settings p
pinnedKey = setting (TLSPinnedKey OnServer)

-- | The oldest TLS version to accept.
minVersion :: Secure p => Version -> Settings p
minVersion v = setting (TLSVersions OnServer) (Just v, Nothing)

-- | The newest TLS version to offer.
maxVersion :: Secure p => Version -> Settings p
maxVersion v = setting (TLSVersions OnServer) (Nothing, Just v)

-- | Flags of curl's @CURLOPT_SSL_OPTIONS@. Some flags apply to only one TLS
-- library.
options :: Secure p => [Option] -> Settings p
options = setting (TLSOptions OnServer)

-- | A directory of CA certificates named by subject hash, in the layout of
-- @openssl rehash@. curl uses it in addition to the CA bundle.
caPath :: Secure p => OsPath -> Settings p
caPath = setting (TLSCAPath OnServer)

-- | A PEM file of certificate revocation lists to check the peer against.
crlFile :: Secure p => OsPath -> Settings p
crlFile = setting (TLSCRLFile OnServer)

-- | The cipher suites for TLS 1.2 and below. Use the names of the TLS
-- library.
ciphers :: Secure p => [Text] -> Settings p
ciphers = setting (TLSCiphers OnServer)

-- | The cipher suites for TLS 1.3, like @TLS_AES_128_GCM_SHA256@.
tls13Ciphers :: Secure p => [Text] -> Settings p
tls13Ciphers = setting (TLS13Ciphers OnServer)

-- | Turns off peer and host name verification.
insecure :: Secure p => Settings p
insecure = setting (TLSInsecure OnServer) ()

-- | Upgrades the connection to TLS with STARTTLS.
upgrade :: StartTLS p => Upgrade -> Settings p
upgrade = setting TLSUpgrade
