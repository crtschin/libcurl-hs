module Curl.Low.Error
  ( CurlError (..)
  , Code (..)
  , Refusal (..)
  , curlFailure
  , checkNonNull
  , curlError
  , checkCode
  , checkMulti
  , checkShare
  , checkURL
  , throwURL
  , refuseInvalid
  , released
  , namingOption
  ) where

import Binding.Combinators (toHighLevel)
import Control.Exception qualified as E
import Control.Monad (unless)
import Curl.Low.Exception
import Curl.Low.Internal.Combinators
  ( ArenaFreed (..)
  , EmbeddedNul (..)
  , OutOfRange (..)
  , readConst
  , resultNonNull
  )
import Data.ByteString qualified as BS
import Data.Proxy (Proxy (..))
import Data.Text (Text)
import Data.Text qualified as Text
import Data.Text.Encoding qualified as Text
import Foreign.C (CChar)
import Foreign.Ptr (Ptr)
import GHC.TypeLits (KnownSymbol, symbolVal)
import Generated.Curl.Curl qualified as C
import Generated.Curl.Curl.Unsafe qualified as Unsafe
import Generated.Curl.Multi qualified as M
import Generated.Curl.Multi.Unsafe qualified as Unsafe
import Generated.Curl.UrlApi qualified as U
import Generated.Curl.UrlApi.Unsafe qualified as Unsafe
import HsBindgen.Runtime.PtrConst (PtrConst)

data CurlError = CurlError
  { code :: Code
  , message :: Text
  , option :: Maybe Text
  }
  deriving stock (Eq, Show)

instance E.Exception CurlError where
  toException = toCurlException
  fromException = fromCurlException
  displayException e =
    "curl error "
      <> show e.code
      <> ": "
      <> Text.unpack e.message
      <> maybe "" (\o -> " (option " <> Text.unpack o <> ")") e.option

data Code
  = EasyCode C.CURLcode
  | MultiCode M.CURLMcode
  | ShareCode C.CURLSHcode
  | URLCode U.CURLUcode
  | Refused Refusal
  deriving stock (Eq, Show)

-- | Why a value never reached curl.
data Refusal = NulInString | NumberOutOfRange | Released
  deriving stock (Eq, Show)

curlFailure :: C.CURLcode -> Text -> CurlError
curlFailure c = failure (EasyCode c)

failure :: Code -> Text -> CurlError
failure c m = CurlError{code = c, message = m, option = Nothing}

-- | Throws the given code when the C call returns NULL.
checkNonNull :: C.CURLcode -> Text -> IO (Ptr a) -> IO (Ptr a)
checkNonNull c fn act = toHighLevel act (resultNonNull (curlFailure c (fn <> ": returned NULL")))

curlError :: C.CURLcode -> IO CurlError
curlError rc =
  curlFailure rc . Text.decodeUtf8Lenient
    <$> (Unsafe.curl_easy_strerror rc >>= readConst BS.packCString)

-- | Throws a 'CurlError' if the code is not OK. The text is the name of the
-- call.
checkCode :: Text -> C.CURLcode -> IO ()
checkCode = checkWith C.CURLE_OK Unsafe.curl_easy_strerror EasyCode

checkMulti :: Text -> M.CURLMcode -> IO ()
checkMulti = checkWith M.CURLM_OK Unsafe.curl_multi_strerror MultiCode

checkShare :: Text -> C.CURLSHcode -> IO ()
checkShare = checkWith C.CURLSHE_OK Unsafe.curl_share_strerror ShareCode

checkURL :: Text -> U.CURLUcode -> IO ()
checkURL = checkWith U.CURLUE_OK Unsafe.curl_url_strerror URLCode

-- | Throws a URL code with curl's message, even when the code is OK.
throwURL :: Text -> U.CURLUcode -> IO a
throwURL = throwWith Unsafe.curl_url_strerror URLCode

checkWith :: Eq c => c -> (c -> IO (PtrConst CChar)) -> (c -> Code) -> Text -> c -> IO ()
checkWith ok strerror code what rc = unless (rc == ok) (throwWith strerror code what rc)

throwWith :: (c -> IO (PtrConst CChar)) -> (c -> Code) -> Text -> c -> IO a
throwWith strerror code what rc = do
  msg <- strerror rc >>= readConst BS.packCString
  E.throwIO (failure (code rc) (what <> ": " <> Text.decodeUtf8Lenient msg))

-- | Turns a 'Refusal' into a 'CurlError'.
refuseInvalid :: IO a -> IO a
refuseInvalid act =
  act
    `E.catches` [ E.Handler $ \(EmbeddedNul _) -> refuse NulInString "string contains a NUL byte"
                , E.Handler $ \(OutOfRange _) -> refuse NumberOutOfRange "number is out of range for its C type"
                , E.Handler $ \ArenaFreed -> E.throwIO (released "arena")
                ]
 where
  refuse why = E.throwIO . failure (Refused why)

released :: Text -> CurlError
released what = failure (Refused Released) (what <> " was already released")

-- | Adds the option name to a 'CurlError' that the action throws.
namingOption :: forall name -> KnownSymbol name => IO a -> IO a
namingOption name act =
  act `E.catch` \e -> E.throwIO e{option = Just (Text.pack (symbolVal (Proxy @name)))}
