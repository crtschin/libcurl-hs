-- | URLs over curl's URL API.
module Curl.Low.URL
  ( URL
  , Component (..)
  , render
  , get
  , set
  , parse
  , relative
  , escape
  , unescape
  , URLHandle
  , withHandle
  , withURL
  , withCopy
  , tryURL
  , setPart
  , getPart
  , getPartEither

    -- * From the bindings
  , U.CURLUPart
  , pattern U.CURLUPART_URL
  , pattern U.CURLUPART_SCHEME
  , pattern U.CURLUPART_HOST
  , pattern U.CURLUPART_PORT
  , pattern U.CURLUPART_PATH
  , pattern U.CURLUPART_QUERY
  , U.cURLU_ALLOW_SPACE
  , U.cURLU_APPENDQUERY
  , U.cURLU_DEFAULT_PORT
  , U.cURLU_GUESS_SCHEME
  , U.cURLU_NON_SUPPORT_SCHEME
  , U.cURLU_PATH_AS_IS
  , U.cURLU_PUNYCODE
  , U.cURLU_URLENCODE
  ) where

import Binding.Combinators
  ( input2
  , output
  , resultIO
  , resultPure
  , toHighLevel
  )
import Binding.Combinators.Marshaller.Utils (unsafeByteStringLenIn)
import Control.Exception (bracket)
import Control.Exception qualified as E
import Control.Monad.Catch (MonadThrow (..))
import Curl.Low.Error
import Curl.Low.Handle (URL (..), URLHandle (..))
import Curl.Low.Internal.Combinators
  ( checked
  , nonNull
  , owned
  , runMarshal
  , textIn
  , unmarshalOut
  , unmarshalOutPure
  )
import Data.ByteString (ByteString)
import Data.ByteString qualified as BS
import Data.Text (Text)
import Data.Text.Encoding qualified as Text
import Foreign
import Foreign.C (CInt, CUInt)
import Generated.Curl.Curl qualified as C
import Generated.Curl.Curl.Unsafe qualified as Unsafe
import Generated.Curl.UrlApi qualified as U
import Generated.Curl.UrlApi.Unsafe qualified as Unsafe
import HsBindgen.Runtime.PtrConst qualified as PtrConst
import System.IO.Unsafe (unsafePerformIO)

data Component = Scheme | User | Password | Host | Port | Path | Query | Fragment
  deriving stock (Bounded, Enum, Eq, Show)

-- | The exact URL, password included.
render :: URL -> Text
render (URL t) = t

get :: Component -> URL -> Maybe Text
get c u = unsafePerformIO . withURL u $ \h ->
  either (const Nothing) Just <$> getPartEither h (componentPart c) 0

set :: MonadThrow m => Component -> Text -> URL -> m URL
set c v = either throwM pure . setEither c v

setEither :: Component -> Text -> URL -> Either CurlError URL
setEither c = setPartEither (componentPart c)

componentPart :: Component -> U.CURLUPart
componentPart = \case
  Scheme -> U.CURLUPART_SCHEME
  User -> U.CURLUPART_USER
  Password -> U.CURLUPART_PASSWORD
  Host -> U.CURLUPART_HOST
  Port -> U.CURLUPART_PORT
  Path -> U.CURLUPART_PATH
  Query -> U.CURLUPART_QUERY
  Fragment -> U.CURLUPART_FRAGMENT

-- | The flags are @CURLU_*@ flags, such as 'U.cURLU_GUESS_SCHEME'.
parse :: MonadThrow m => CUInt -> Text -> m URL
parse flags t = either throwM pure . unsafePerformIO . tryURL . withHandle $ \h -> do
  setPart h U.CURLUPART_URL t flags
  URL <$> getPart h U.CURLUPART_URL 0

-- | Resolves a reference against a base, the way curl follows a redirect.
relative :: MonadThrow m => Text -> URL -> m URL
relative ref = either throwM pure . relativeEither ref

relativeEither :: Text -> URL -> Either CurlError URL
relativeEither = setPartEither U.CURLUPART_URL

setPartEither :: U.CURLUPart -> Text -> URL -> Either CurlError URL
setPartEither part v u = unsafePerformIO . tryURL . withURL u $ \h -> do
  setPart h part v 0
  URL <$> getPart h U.CURLUPART_URL 0

-- | Percent-encodes every byte except the unreserved ones.
escape :: ByteString -> Text
escape bs =
  sized "curl_easy_escape" "" bs $
    runMarshal unsafeByteStringLenIn bs (Unsafe.curl_easy_escape nullPtr)
      >>= allocated "curl_easy_escape" (fmap Text.decodeLatin1 . BS.packCString)

unescape :: Text -> ByteString
unescape t = sized "curl_easy_unescape" "" b (decode b)
 where
  b = Text.encodeUtf8 t
  decode =
    toHighLevel
      (Unsafe.curl_easy_unescape nullPtr)
      ( input2 unsafeByteStringLenIn
          . output (unmarshalOutPure (fromIntegral @CInt))
          $ resultIO (\len -> allocated "curl_easy_unescape" (\out -> BS.packCStringLen (out, len)))
      )

sized :: Text -> a -> ByteString -> IO a -> a
sized name empty bs act
  -- curl reads a length of 0 as a NUL-terminated string.
  | BS.null bs = empty
  | BS.length bs > fromIntegral (maxBound :: CInt) =
      E.throw (curlFailure C.CURLE_BAD_FUNCTION_ARGUMENT (name <> ": input longer than an int"))
  | otherwise = unsafePerformIO act

allocated :: Text -> (Ptr a -> IO b) -> Ptr a -> IO b
allocated name r p
  | p == nullPtr = E.throwIO (curlFailure C.CURLE_OUT_OF_MEMORY name)
  | otherwise = owned curlFree r p

curlFree :: Ptr a -> IO ()
curlFree = Unsafe.curl_free . castPtr

tryURL :: IO a -> IO (Either CurlError a)
tryURL = E.try

withHandle :: (URLHandle -> IO a) -> IO a
withHandle k = bracket newHandle Unsafe.curl_url_cleanup (k . URLHandle)
 where
  newHandle =
    checkNonNull C.CURLE_OUT_OF_MEMORY "curl_url" Unsafe.curl_url

withCopy :: URLHandle -> (URLHandle -> IO a) -> IO a
withCopy (URLHandle h) k = bracket copy Unsafe.curl_url_cleanup (k . URLHandle)
 where
  copy =
    checkNonNull C.CURLE_OUT_OF_MEMORY "curl_url_dup" (Unsafe.curl_url_dup (PtrConst.unsafeFromPtr h))

withURL :: URL -> (URLHandle -> IO a) -> IO a
withURL (URL t) k = withHandle $ \h ->
  -- curl checked the scheme when it first parsed the URL. The scheme may be one
  -- that curl accepts only for a proxy.
  setPart h U.CURLUPART_URL t (fromIntegral U.cURLU_NON_SUPPORT_SCHEME) >> k h

setPart :: URLHandle -> U.CURLUPart -> Text -> CUInt -> IO ()
setPart (URLHandle h) part v flags =
  refuseInvalid (runMarshal textIn v (\p -> Unsafe.curl_url_set h part p flags))
    >>= checkURL "curl_url_set"

-- | Throws a 'CurlError' when the URL lacks the part.
getPart :: URLHandle -> U.CURLUPart -> CUInt -> IO Text
getPart h part flags = getPartEither h part flags >>= either (throwURL "curl_url_get") pure

getPartEither :: URLHandle -> U.CURLUPart -> CUInt -> IO (Either U.CURLUcode Text)
getPartEither (URLHandle h) part flags =
  fmap (maybe "" Text.decodeUtf8Lenient)
    <$> toHighLevel
      (\out -> Unsafe.curl_url_get (PtrConst.unsafeFromPtr h) part out flags)
      ( output (unmarshalOut (nonNull (owned curlFree BS.packCString)))
          . checked (== U.CURLUE_OK)
          $ resultPure const
      )
