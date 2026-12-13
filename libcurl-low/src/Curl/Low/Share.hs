-- | Share handles, which let transfers share caches.
module Curl.Low.Share
  ( Share
  , shareIn
  , Shared (..)
  , newShare
  , cleanupShare
  , TLSSession (..)
  , importSessions
  , exportSessions
  ) where

import Binding.Combinators (inputN, resultPure, toHighLevel)
import Binding.Combinators.Marshaller (at, (>>>))
import Binding.Combinators.Marshaller.Utils (funPtrIn, unsafeByteStringLenIn)
import Control.Exception (bracket, catch, mask_, onException)
import Control.Monad (forM_, when)
import Curl.Low.Easy
import Curl.Low.Error
import Curl.Low.Handle (Handle (..), Share (..), liveShare)
import Curl.Low.Internal.Combinators
  ( EmbeddedNul (..)
  , cStringIn
  , guardingDeferred
  , ignore
  , inputFrom2
  , readConst
  , runMarshal
  , scalarIO
  , withDeferred
  )
import Curl.Low.Marshal
import Curl.Low.Once
import Curl.Low.Variadic
import Data.ByteString (ByteString)
import Data.ByteString qualified as BS
import Data.IORef
import Foreign (Ptr, castPtr, nullPtr)
import Generated.Curl.Curl qualified as C
import Generated.Curl.Curl.Safe qualified as Safe
import Generated.Curl.Curl.Unsafe qualified as Unsafe

-- | Refused once the share is cleaned up.
shareIn :: OptionMarshal Share (Ptr C.CURLSH)
shareIn _ = scalarIO liveShare

data Shared = ShareCookies | ShareDNS | ShareTLSSessions | ShareConnections | SharePSL | ShareHSTS
  deriving stock (Bounded, Enum, Eq, Show)

-- | The share has no lock. Use it from one thread at a time.
newShare :: [Shared] -> IO Share
newShare kinds = mask_ $ do
  sh <-
    checkNonNull C.CURLE_OUT_OF_MEMORY "curl_share_init" Safe.curl_share_init
  let share k =
        namingOption "CURLSHOPT_SHARE" $
          curl_share_setopt @"CURLSHOPT_SHARE" sh (fromIntegral (C.unwrapCurl_lock_data (lockData k)))
            >>= checkShare "curl_share_setopt"
  mapM_ share kinds `onException` Safe.curl_share_cleanup sh
  Share sh <$> newOnce
 where
  lockData = \case
    ShareCookies -> C.CURL_LOCK_DATA_COOKIE
    ShareDNS -> C.CURL_LOCK_DATA_DNS
    ShareTLSSessions -> C.CURL_LOCK_DATA_SSL_SESSION
    ShareConnections -> C.CURL_LOCK_DATA_CONNECT
    SharePSL -> C.CURL_LOCK_DATA_PSL
    ShareHSTS -> C.CURL_LOCK_DATA_HSTS

-- | Throws while an easy handle still uses the share. Cleaning up twice does
-- nothing.
cleanupShare :: Share -> IO ()
cleanupShare sh = mask_ (onceDone sh.released (Safe.curl_share_cleanup sh.ptr >>= checkShare "curl_share_cleanup"))

-- | @shmac@ is the key's salted hash.
data TLSSession = TLSSession {key :: ByteString, shmac :: ByteString, sdata :: ByteString}
  deriving stock (Eq, Show)

withShareHandle :: Share -> (Ptr C.CURL -> IO a) -> IO a
withShareHandle sh k =
  bracket newEasy releaseEasy $ \e -> do
    setOption "CURLOPT_SHARE" shareIn sh e
    withLive e (\(Handle h) -> k h)

-- | Skips a session that curl refuses, such as an expired one. Throws when curl
-- cannot import at all.
importSessions :: Share -> [TLSSession] -> IO ()
importSessions sh sessions = withShareHandle sh $ \h ->
  forM_ sessions $ \s -> do
    rc <-
      runMarshal entry s (Unsafe.curl_easy_ssls_import h) `catch` \(EmbeddedNul _) -> pure C.CURLE_OK
    when
      (rc `elem` [C.CURLE_OUT_OF_MEMORY, C.CURLE_NOT_BUILT_IN])
      (checkCode "curl_easy_ssls_import" rc)
 where
  entry = at (.key) cStringIn >>> at (.shmac) unsafeByteStringLenIn >>> at (.sdata) unsafeByteStringLenIn

-- | Throws when this curl lacks 'Curl.Low.Library.SSLSExport'.
exportSessions :: Share -> IO [TLSSession]
exportSessions sh = withShareHandle sh $ \h -> do
  out <- newIORef []
  -- curl calls it only during the export. Its exception waits until then.
  withDeferred $ \d -> do
    let bytesAt = scalarIO $ \(p, n) -> readConst (\q -> BS.packCStringLen (castPtr q, fromIntegral n)) p
        collect =
          toHighLevel (\k mac dat -> modifyIORef' out (TLSSession k mac dat :))
            $ guardingDeferred d C.CURLE_ABORTED_BY_CALLBACK
              . ignore
              . ignore
              . inputN (scalarIO (readConst BS.packCString))
              . inputFrom2 bytesAt
              . inputFrom2 bytesAt
              . ignore
              . ignore
              . ignore
              . ignore
            $ resultPure (const C.CURLE_OK)
    runMarshal
      funPtrIn
      (C.Curl_ssls_export_cb collect)
      (\fn -> Safe.curl_easy_ssls_export h fn nullPtr)
      >>= checkCode "curl_easy_ssls_export"
  reverse <$> readIORef out
