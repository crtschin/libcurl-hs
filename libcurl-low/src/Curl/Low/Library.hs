-- | The linked libcurl build, and its process-wide setup.
module Curl.Low.Library
  ( VersionInfo (..)
  , Feature (..)
  , versionInfo
  , supports
  , selectTLSBackend
  , traceConfig
  , globalInit
  , globalCleanup
  , rawVersionInfo
  ) where

import Control.Concurrent.MVar
import Control.Exception (throwIO)
import Control.Monad (unless, when, (>=>))
import Curl.Low.Error
import Curl.Low.Internal.Combinators
  ( cStringIn
  , nonNull
  , peekUntilNull
  , readConst
  , runMarshal
  , textIn
  )
import Data.ByteString qualified as BS
import Data.Text (Text)
import Data.Text.Encoding qualified as Text
import Foreign
import GHC.Generics (Generic)
import Generated.Curl.Curl qualified as C
import Generated.Curl.Curl.Safe qualified as Safe
import Generated.Curl.Curl.Unsafe qualified as Unsafe
import System.IO.Unsafe (unsafePerformIO)

data VersionInfo = VersionInfo
  { version :: Text
  , number :: (Int, Int, Int)
  , tlsBackend :: Maybe Text
  , protocols :: [Text]
  , features :: [Feature]
  }
  deriving stock (Generic, Show)

data Feature
  = AsynchDNS
  | HTTP2
  | HTTP3
  | HTTPSProxy
  | IPv6
  | Libz
  | Brotli
  | Zstd
  | PSL
  | HSTS
  | AltSvc
  | ThreadSafe
  | IDN
  | UnixSockets
  | GSSAPI
  | NTLM
  | LargeFile
  | Unicode
  | -- | Export and import of TLS sessions.
    SSLSExport
  deriving stock (Bounded, Enum, Eq, Generic, Show)

-- curl's feature_names also lists the features without a bit, such as
-- SSLS-EXPORT.
featureName :: Feature -> Text
featureName = \case
  AsynchDNS -> "AsynchDNS"
  HTTP2 -> "HTTP2"
  HTTP3 -> "HTTP3"
  HTTPSProxy -> "HTTPS-proxy"
  IPv6 -> "IPv6"
  Libz -> "libz"
  Brotli -> "brotli"
  Zstd -> "zstd"
  PSL -> "PSL"
  HSTS -> "HSTS"
  AltSvc -> "alt-svc"
  ThreadSafe -> "threadsafe"
  IDN -> "IDN"
  UnixSockets -> "UnixSockets"
  GSSAPI -> "GSS-API"
  NTLM -> "NTLM"
  LargeFile -> "Largefile"
  Unicode -> "Unicode"
  SSLSExport -> "SSLS-EXPORT"

versionInfo :: VersionInfo
versionInfo = unsafePerformIO $ do
  d <- rawVersionInfo >>= peek
  ver <- text d.curl_version_info_data_version
  ssl <- maybeText d.curl_version_info_data_ssl_version
  protos <- peekStrings d.curl_version_info_data_protocols
  names <- peekStrings d.curl_version_info_data_feature_names
  let n = fromIntegral d.curl_version_info_data_version_num :: Int
  pure
    VersionInfo
      { version = ver
      , number = (n `shiftR` 16, (n `shiftR` 8) .&. 0xff, n .&. 0xff)
      , tlsBackend = ssl
      , protocols = protos
      , features = [f | f <- [minBound .. maxBound], featureName f `elem` names]
      }
 where
  text = readConst decoded
  maybeText = readConst (nonNull decoded)
  decoded = fmap Text.decodeUtf8Lenient . BS.packCString
  peekStrings = peekUntilNull >=> traverse text
{-# NOINLINE versionInfo #-}

supports :: Feature -> Bool
supports f = f `elem` versionInfo.features

-- | Call it before the first transfer starts. It throws after that.
selectTLSBackend :: Text -> IO ()
selectTLSBackend name = modifyMVar_ globalLock $ \done -> do
  when done $
    throwIO (curlFailure C.CURLE_FAILED_INIT "select the TLS backend before the first transfer starts")
  rc <- refuseInvalid $ runMarshal cStringIn (Text.encodeUtf8 name) $ \p ->
    Safe.curl_global_sslset (C.Curl_sslbackend maxBound) p nullPtr
  case rc of
    C.CURLSSLSET_OK -> pure False
    C.CURLSSLSET_UNKNOWN_BACKEND ->
      throwIO (curlFailure C.CURLE_NOT_BUILT_IN "this curl has no TLS backend of that name")
    C.CURLSSLSET_NO_BACKENDS -> throwIO (curlFailure C.CURLE_NOT_BUILT_IN "this curl has no TLS")
    _ -> throwIO (curlFailure C.CURLE_FAILED_INIT "the TLS backend was selected too late")

-- | @curl_global_trace@.
traceConfig :: Text -> IO ()
traceConfig t = refuseInvalid (runMarshal textIn t Unsafe.curl_global_trace) >>= checkCode "curl_global_trace"

-- Guards global init for builds of curl that are not thread-safe.
globalLock :: MVar Bool
globalLock = unsafePerformIO (newMVar False)
{-# NOINLINE globalLock #-}

-- | Runs @curl_global_init@ once until 'globalCleanup'.
globalInit :: IO ()
globalInit = modifyMVar_ globalLock $ \done -> do
  unless done $
    Safe.curl_global_init (fromIntegral C.cURL_GLOBAL_ALL) >>= checkCode "curl_global_init"
  pure True

-- | No handle may be left. No other thread may call curl meanwhile.
globalCleanup :: IO ()
globalCleanup = modifyMVar_ globalLock $ \done -> False <$ when done Safe.curl_global_cleanup

-- | curl owns the returned struct.
rawVersionInfo :: IO (Ptr C.Curl_version_info_data)
rawVersionInfo = Unsafe.curl_version_info C.CURLVERSION_TWELFTH
