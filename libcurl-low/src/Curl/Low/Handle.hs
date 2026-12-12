module Curl.Low.Handle
  ( Handle (..)
  , Easy (..)
  , withLive
  , Multi (..)
  , liveMulti
  , Share (..)
  , liveShare
  , MIME (..)
  , Part (..)
  , URLHandle (..)
  , URL (..)
  , perform
  , Paused (..)
  , pause
  , resume
  , upkeep
  , send
  , recv
  ) where

import Control.Exception (throwIO)
import Curl.Low.Error
import Curl.Low.Internal.Combinators (Arena)
import Curl.Low.Once (Once, ran)
import Data.ByteString (ByteString)
import Data.ByteString qualified as BS
import Data.ByteString.Unsafe qualified as BS
import Data.IORef (IORef, readIORef)
import Data.Map.Strict (Map)
import Data.Text (Text)
import Foreign
import Foreign.C (CChar)
import Generated.Curl.Curl qualified as C
import Generated.Curl.Curl.Safe qualified as Safe
import Generated.Curl.Easy.Safe qualified as Safe
import Generated.Curl.Multi qualified as M
import Generated.Curl.UrlApi qualified as U
import HsBindgen.Runtime.PtrConst qualified as PtrConst

-- | Borrowed. Using it after its owner frees it crashes the process.
newtype Handle = Handle (Ptr C.CURL)
  deriving stock (Eq, Ord, Show)

-- Reading the handle field directly skips the release check.
data Easy = Easy
  { handle :: Handle
  , arena :: Arena
  -- ^ Freed only when the handle is released.
  , errorBuffer :: Ptr CChar
  , -- curl points into these, one arena per option.
    slots :: IORef (Map Text Arena)
  , -- Nothing once released.
    cleanups :: IORef (Maybe [IO ()])
  }

-- | Throws a 'CurlError' if the 'Easy' was released. Another thread can still
-- release it during the action.
withLive :: Easy -> (Handle -> IO a) -> IO a
withLive e k =
  readIORef e.cleanups >>= \case
    Nothing -> throwIO (released "easy handle")
    Just _ -> k e.handle

-- The arena outlives curl_multi_cleanup, because that call runs the socket
-- callback.
data Multi = Multi {ptr :: Ptr M.CURLM, arena :: Arena, released :: Once}

liveMulti :: Multi -> IO (Ptr M.CURLM)
liveMulti m = ran m.released >>= \done -> if done then throwIO (released "multi handle") else pure m.ptr

data Share = Share {ptr :: Ptr C.CURLSH, released :: Once}

liveShare :: Share -> IO (Ptr C.CURLSH)
liveShare sh = ran sh.released >>= \done -> if done then throwIO (released "share handle") else pure sh.ptr

-- | Either the caller frees it, or the part that uses it as content frees it.
data MIME = MIME {ptr :: Ptr C.Curl_mime, released :: Once}

newtype Part = Part (Ptr C.Curl_mimepart)

-- | Borrowed from 'Curl.Low.URL.withHandle'.
newtype URLHandle = URLHandle (Ptr U.CURLU)

-- The constructor accepts any text without parsing it.

-- | Two URLs are equal when curl renders them the same.
newtype URL = URL Text
  deriving stock (Eq, Ord, Show)

perform :: Handle -> IO C.CURLcode
perform (Handle h) = Safe.curl_easy_perform h

data Paused = Paused {receiving :: Bool, sending :: Bool}
  deriving stock (Eq, Show)

pause :: Handle -> Paused -> IO C.CURLcode
pause (Handle h) p =
  Safe.curl_easy_pause h $
    (if p.receiving then C.cURLPAUSE_RECV else 0) .|. (if p.sending then C.cURLPAUSE_SEND else 0)

resume :: Handle -> IO C.CURLcode
resume h = pause h Paused{receiving = False, sending = False}

upkeep :: Handle -> IO ()
upkeep (Handle h) = Safe.curl_easy_upkeep h >>= checkCode "curl_easy_upkeep"

send :: Handle -> ByteString -> IO (C.CURLcode, Int)
send (Handle h) b = BS.unsafeUseAsCStringLen b $ \(p, len) -> alloca $ \sent -> do
  rc <- Safe.curl_easy_send h (PtrConst.unsafeFromPtr (castPtr p)) (fromIntegral len) sent
  (rc,) . fromIntegral <$> peek sent

recv :: Handle -> Int -> IO (C.CURLcode, ByteString)
recv (Handle h) size = allocaBytes size $ \buf -> alloca $ \got -> do
  rc <- Safe.curl_easy_recv h (castPtr buf) (fromIntegral size) got
  n <- if rc == C.CURLE_OK then fromIntegral <$> peek got else pure 0
  (rc,) <$> BS.packCStringLen (buf, n)
