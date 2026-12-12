{-# LANGUAGE AllowAmbiguousTypes #-}

-- | What a running or finished transfer reports.
module Curl.Low.Info
  ( Info
  , runInfo
  , getInfo
  , getLong
  , getOff
  , getString
  , getSlist
  , getCertificates
  , getTLSInternals
  , getHeaders
  , Header (..)
  , getHeader

    -- * From the bindings
  , C.Curl_socket_t (..)
  , C.cURLH_HEADER
  , C.cURLH_TRAILER
  ) where

import Binding.Combinators.Marshaller (UnmarshalStruct (..))
import Control.Exception (throwIO)
import Control.Monad (ap, forM, forM_, liftM, mfilter, (>=>))
import Control.Monad.IO.Class (MonadIO (..))
import Curl.Low.Error
import Curl.Low.Handle (Handle (..))
import Curl.Low.Internal.Combinators (cStringIn, nonNull, owned, peekList, readStruct, runMarshal)
import Curl.Low.Variadic
import Data.ByteString (ByteString)
import Data.ByteString qualified as BS
import Data.ByteString.Internal qualified as BS (create)
import Data.IORef (newIORef, readIORef, writeIORef)
import Data.Maybe (fromMaybe)
import Data.Text (Text)
import Data.Text.Encoding qualified as Text
import Foreign
import Foreign.C (CLong, CSize (..), CString)
import GHC.TypeLits (KnownSymbol)
import Generated.Curl.Curl qualified as C
import Generated.Curl.Curl.Unsafe qualified as Unsafe

-- The reads share one output buffer, because a buffer per read costs several
-- times the read itself.
newtype Info a = Info (Ptr Word64 -> Handle -> IO a)

instance Functor Info where
  fmap = liftM

instance Applicative Info where
  pure a = Info (\_ _ -> pure a)
  (<*>) = ap

instance Monad Info where
  Info m >>= k = Info (\buf h -> m buf h >>= \a -> let Info n = k a in n buf h)

instance MonadIO Info where
  liftIO io = Info (\_ _ -> io)

runInfo :: Handle -> Info a -> IO a
runInfo h (Info m) = alloca (\buf -> m buf h)

withHandle :: (Handle -> IO a) -> Info a
withHandle f = Info (\_ h -> f h)

-- | The reader returns 'Nothing' when curl has no value, such as a NULL string.
-- Throws a 'CurlError' when curl cannot read the info.
getInfo
  :: forall name
  ->forall c a
   . (EasyGetInfo name (Ptr c -> IO C.CURLcode), KnownSymbol name, Storable c)
  => (c -> IO (Maybe a))
  -> Info (Maybe a)
getInfo name r = Info $ \buf (Handle h) -> do
  poke buf 0
  let out = castPtr buf
  namingOption name (curl_easy_getinfo @name h out >>= checkCode "curl_easy_getinfo")
  peek out >>= r

getLong
  :: forall name -> (EasyGetInfo name (Ptr CLong -> IO C.CURLcode), KnownSymbol name) => Info (Maybe Int)
getLong name = getInfo name (pure . Just . fromIntegral)

getOff
  :: forall name
  ->(EasyGetInfo name (Ptr C.Curl_off_t -> IO C.CURLcode), KnownSymbol name) => Info (Maybe Int64)
getOff name = getInfo name (\(C.Curl_off_t x) -> pure (Just (fromIntegral x)))

getString
  :: forall name
  ->(EasyGetInfo name (Ptr CString -> IO C.CURLcode), KnownSymbol name) => Info (Maybe Text)
getString name = getInfo name (nonNull (fmap Text.decodeUtf8Lenient . BS.packCString))

-- | For an info whose list the caller must free. This call frees it.
getSlist
  :: forall name
  ->(EasyGetInfo name (Ptr (Ptr C.Curl_slist) -> IO C.CURLcode), KnownSymbol name) => Info [ByteString]
getSlist name = fromMaybe [] <$> getInfo name (fmap Just . owned Unsafe.curl_slist_free_all peekSlist)

peekSlist :: Ptr C.Curl_slist -> IO [ByteString]
peekSlist = peekList (.curl_slist_next) >=> traverse (BS.packCString . (.curl_slist_data))

-- | Each certificate is a list of @name:value@ lines. Needs @CURLOPT_CERTINFO@.
getCertificates :: Info [[ByteString]]
getCertificates =
  fromMaybe [] <$> getInfo "CURLINFO_CERTINFO" (nonNull (readStruct (UnmarshalStruct chain)))
 where
  chain ci = forM [0 .. fromIntegral ci.curl_certinfo_num_of_certs - 1] $ \i ->
    peekElemOff ci.curl_certinfo_certinfo i >>= peekSlist

-- | The TLS library's own handle, such as an OpenSSL @SSL *@, while the
-- transfer runs over TLS.
getTLSInternals :: Info (Maybe (Ptr ()))
getTLSInternals =
  mfilter (/= nullPtr)
    <$> getInfo "CURLINFO_TLS_SSL_PTR" (nonNull (readStruct (UnmarshalStruct internals)))
 where
  internals i = pure (castPtr i.curl_tlssessioninfo_internals)

-- | The headers of one origin, such as @CURLH_HEADER@, of one response in a
-- redirect chain. Request -1 is the last response.
getHeaders :: Word32 -> Int -> Info [(ByteString, ByteString)]
getHeaders origin request = withHandle (headerList origin request)

headerList :: Word32 -> Int -> Handle -> IO [(ByteString, ByteString)]
headerList origin request (Handle h) = do
  lengths <- walk (\n v -> (,) <$> cLength n <*> cLength v)
  let total = sum [a + b | (a, b) <- lengths]
  -- Many small pinned strings would fragment the heap.
  buffer <- BS.create total $ \out -> do
    offsets <- newIORef 0
    _ <- walk $ \n v -> forM_ [n, v] $ \s -> do
      len <- cLength s
      off <- readIORef offsets
      copyBytes (out `plusPtr` off) s len
      writeIORef offsets (off + len)
    pure ()
  pure (slices buffer lengths)
 where
  walk :: (CString -> CString -> IO a) -> IO [a]
  walk f = go nullPtr
   where
    go prev = do
      next <- Unsafe.curl_easy_nextheader h (fromIntegral origin) (fromIntegral request) prev
      if next == nullPtr
        then pure []
        else do
          hdr <- peek next
          (:) <$> f hdr.curl_header_name hdr.curl_header_value <*> go next
  cLength s = fromIntegral <$> c_strlen s
  slices _ [] = []
  slices b ((n, v) : rest) =
    let (name, afterName) = BS.splitAt n b
        (value, afterValue) = BS.splitAt v afterName
     in (name, value) : slices afterValue rest

-- | @amount@ is the number of values under that name.
data Header = Header {value :: ByteString, amount :: Int}
  deriving stock (Eq, Show)

-- | The name match ignores case. The origin and request work as in
-- 'getHeaders'.
getHeader :: Word32 -> Int -> ByteString -> Int -> Info (Maybe Header)
getHeader origin request name index = withHandle $ \(Handle h) ->
  refuseInvalid . runMarshal cStringIn name $ \n -> alloca $ \out -> do
    rc <-
      Unsafe.curl_easy_header h n (fromIntegral index) (fromIntegral origin) (fromIntegral request) out
    case rc of
      C.CURLHE_OK -> do
        hdr <- peek out >>= peek
        v <- BS.packCString hdr.curl_header_value
        pure (Just Header{value = v, amount = fromIntegral hdr.curl_header_amount})
      C.CURLHE_NOT_BUILT_IN -> throwIO (curlFailure C.CURLE_NOT_BUILT_IN "curl_easy_header: this curl has no headers API")
      C.CURLHE_OUT_OF_MEMORY -> throwIO (curlFailure C.CURLE_OUT_OF_MEMORY "curl_easy_header")
      C.CURLHE_BAD_ARGUMENT -> throwIO (curlFailure C.CURLE_BAD_FUNCTION_ARGUMENT "curl_easy_header")
      _ -> pure Nothing

foreign import ccall unsafe "string.h strlen" c_strlen :: CString -> IO CSize
