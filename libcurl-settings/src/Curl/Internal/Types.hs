{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.Types
  ( -- * Errors
    Code
  , Error (..)
  , ProxyCode (..)
  , TransferStopped (..)
  , DeadlineExceeded (..)
  , DriverCrashed (..)
  , SessionClosed (..)
  , NeedsThreadedRTS (..)
  , isTimeout
  , isConnectFailure
  , isTLSFailure
  , isTransient
  , simpleError
  , setAttempts
  , explain

    -- * Transfer info
  , TransferInfo (..)
  , Timings (..)
  , Sizes (..)
  , ConnectionInfo (..)
  , RedirectInfo (..)
  , TLSInfo (..)
  , Certificate (..)
  , emptyInfo

    -- * Retries
  , Attempt (..)
  , causeSent
  , Cause (..)

    -- * Progress and outcomes
  , Outcome (..)
  , Progress (..)
  , BodyReader

    -- * Protocol metas
  , WebSocket (..)
  , Message (..)
  , FrameType (..)
  ) where

import Control.DeepSeq (NFData)
import Control.Exception qualified as E
import Control.Retry (RetryStatus)
import Curl.Internal.Meta.HTTP qualified as HTTP
import Curl.Internal.Types.HTTP
import Curl.Internal.URL
import Curl.Internal.URL qualified as URL
import Curl.Low.Codes qualified as C
import Curl.Low.Error hiding (Code)
import Curl.Low.Error qualified as Low
import Curl.Low.Exception
import Data.ByteString (ByteString)
import Data.Int (Int64)
import Data.Maybe (isJust)
import Data.Text (Text)
import Data.Text qualified as Text
import Data.Text.Display (Display (..), display)
import Data.Time (NominalDiffTime, UTCTime)
import Data.Word (Word16, Word64)
import GHC.Generics (Generic)

-- | A @CURLcode@.
type Code = C.CURLcode

-- | A @CURLproxycode@, saying why a proxy handshake failed.
newtype ProxyCode = ProxyCode Int
  deriving stock (Eq, Generic, Show)

-- | A failed transfer, a rejected setting, or a missing curl feature.
data Error = Error
  { code :: Code
  , message :: Text
  , url :: Maybe URL
  , setting :: Maybe Text
  , attempts :: [Attempt]
  , responseCode :: Maybe Int
  , osErrno :: Maybe Int
  , proxyError :: Maybe ProxyCode
  -- ^ Set when a proxy handshake failed.
  , hint :: Maybe Text
  -- ^ A suggested fix.
  , sent :: Bool
  -- ^ Whether the request may have reached the server.
  }
  deriving stock (Generic, Show)

instance Display Error where
  displayBuilder e =
    displayBuilder (Text.pack (show e.code))
      <> ": "
      <> displayBuilder e.message
      <> maybe "" (\s -> " (setting " <> displayBuilder s <> ")") e.setting
      <> maybe "" (\u -> " (" <> displayBuilder u <> attempt <> ")") e.url
      <> maybe "" (\h -> "\n  " <> displayBuilder h) e.hint
   where
    -- An error about a setting comes before curl starts the transfer.
    attempt
      | isJust e.setting = ""
      | otherwise = ", attempt " <> displayBuilder (length e.attempts + 1)

-- | Also catches a 'CurlError' from "Curl.Low".
instance E.Exception Error where
  toException = toCurlException
  fromException e = maybe (fromCurlError <$> E.fromException e) Just (fromCurlException e)
  displayException = Text.unpack . display

fromCurlError :: CurlError -> Error
fromCurlError e = (simpleError (easyCode e.code) e.message){setting = e.option}

-- | Maps a multi, share or URL code to the closest easy code.
easyCode :: Low.Code -> C.CURLcode
easyCode = \case
  Low.EasyCode c -> c
  Low.MultiCode c
    | c == C.CURLM_OUT_OF_MEMORY -> C.CURLE_OUT_OF_MEMORY
    | c == C.CURLM_UNKNOWN_OPTION -> C.CURLE_UNKNOWN_OPTION
    | c == C.CURLM_BAD_FUNCTION_ARGUMENT -> C.CURLE_BAD_FUNCTION_ARGUMENT
    | otherwise -> C.CURLE_FAILED_INIT
  Low.ShareCode c
    | c == C.CURLSHE_NOMEM -> C.CURLE_OUT_OF_MEMORY
    | c == C.CURLSHE_BAD_OPTION -> C.CURLE_UNKNOWN_OPTION
    | otherwise -> C.CURLE_FAILED_INIT
  -- As curl maps them when it parses a URL itself.
  Low.URLCode c
    | c == C.CURLUE_UNSUPPORTED_SCHEME -> C.CURLE_UNSUPPORTED_PROTOCOL
    | c == C.CURLUE_OUT_OF_MEMORY -> C.CURLE_OUT_OF_MEMORY
    | c == C.CURLUE_USER_NOT_ALLOWED -> C.CURLE_LOGIN_DENIED
    | otherwise -> C.CURLE_URL_MALFORMAT
  Low.Refused _ -> C.CURLE_BAD_FUNCTION_ARGUMENT

simpleError :: Code -> Text -> Error
simpleError c m =
  Error
    { code = c
    , message = m
    , url = Nothing
    , setting = Nothing
    , attempts = []
    , responseCode = Nothing
    , osErrno = Nothing
    , proxyError = Nothing
    , hint = Nothing
    , sent = True
    }

explain :: Maybe URL -> Error -> Error
explain u e =
  e
    { url = maybe u Just e.url
    , hint = maybe (hintFor e) Just e.hint
    }

hintFor :: Error -> Maybe Text
hintFor e = case e.code of
  C.CURLE_FILESIZE_EXCEEDED ->
    Just
      "The body passed a size limit. Raise maxInMemory (Key.MaxInMemory) for fetch, or \
      \maxFileSize (Key.MaxFileSize), or read the body as it arrives with withResponse."
  C.CURLE_OPERATION_TIMEDOUT
    | "too slow" `Text.isInfixOf` Text.toLower e.message ->
        Just
          "Nothing arrived for the stall timeout. Set a longer stallTimeout, or unset \
          \Key.StallTimeout for a stream that is quiet on purpose."
    | otherwise ->
        Just
          "timeout (Key.Timeout) limits one attempt, and connectTimeout (Key.ConnectTimeout) \
          \the connect. deadline limits all attempts together."
  C.CURLE_UNSUPPORTED_PROTOCOL ->
    Just
      "The URL's scheme is not one that the request's protocol allows: HTTP.get takes http and \
      \https, and an ftp URL needs transfer FTP. A redirect from https to http is refused \
      \too, unless the request unsets Key.HTTPRefuseDowngrade."
  C.CURLE_TOO_MANY_REDIRECTS ->
    Just "Raise the redirect limit with HTTP.followRedirects (Key.HTTPFollowRedirects)."
  C.CURLE_PEER_FAILED_VERIFICATION ->
    Just "The server's certificate did not verify. Pass the CA that signed it with TLS.caBundle."
  _ -> Nothing

-- | A transfer that ran out of time. The cause is one of:
--
-- * 'Curl.timeout', 'Curl.connectTimeout' or 'Curl.stallTimeout'.
-- * An FTP server that never connected back.
--
-- A passed 'Curl.deadline' throws 'DeadlineExceeded'.
isTimeout :: Error -> Bool
isTimeout e = e.code `elem` [C.CURLE_OPERATION_TIMEDOUT, C.CURLE_FTP_ACCEPT_TIMEOUT]

-- | A connection that never opened. The cause is one of:
--
-- * The host or proxy did not resolve.
-- * The server refused the connection.
-- * The proxy handshake failed.
--
-- A connect that ran out of time counts as 'isTimeout'.
isConnectFailure :: Error -> Bool
isConnectFailure e =
  e.code
    `elem` [ C.CURLE_COULDNT_RESOLVE_HOST
           , C.CURLE_COULDNT_RESOLVE_PROXY
           , C.CURLE_COULDNT_CONNECT
           , C.CURLE_PROXY
           , C.CURLE_QUIC_CONNECT_ERROR
           ]

-- | A failed TLS handshake, a certificate that did not verify, or a TLS setting
-- that the TLS library rejected.
isTLSFailure :: Error -> Bool
isTLSFailure e =
  e.code
    `elem` [ C.CURLE_SSL_CONNECT_ERROR
           , C.CURLE_PEER_FAILED_VERIFICATION
           , C.CURLE_SSL_CERTPROBLEM
           , C.CURLE_SSL_CIPHER
           , C.CURLE_SSL_CACERT_BADFILE
           , C.CURLE_SSL_CRL_BADFILE
           , C.CURLE_SSL_ISSUER_ERROR
           , C.CURLE_SSL_PINNEDPUBKEYNOTMATCH
           , C.CURLE_SSL_INVALIDCERTSTATUS
           , C.CURLE_SSL_SHUTDOWN_FAILED
           , C.CURLE_SSL_CLIENTCERT
           , C.CURLE_SSL_ENGINE_NOTFOUND
           , C.CURLE_SSL_ENGINE_SETFAILED
           , C.CURLE_SSL_ENGINE_INITFAILED
           , C.CURLE_USE_SSL_FAILED
           , C.CURLE_ECH_REQUIRED
           ]

-- | A failure that may succeed on a retry:
--
-- * A failure that curl's @--retry@ retries.
-- * A connection that broke or never opened.
-- * An FTP error with a 4xx reply code. FTP uses 4xx for transient failures.
isTransient :: Error -> Bool
isTransient e =
  e.code
    `elem` [ C.CURLE_OPERATION_TIMEDOUT
           , C.CURLE_COULDNT_CONNECT
           , C.CURLE_SEND_ERROR
           , C.CURLE_RECV_ERROR
           , C.CURLE_GOT_NOTHING
           , C.CURLE_PARTIAL_FILE
           , C.CURLE_HTTP2
           , C.CURLE_HTTP2_STREAM
           , C.CURLE_HTTP3
           , C.CURLE_QUIC_CONNECT_ERROR
           ]
    || (ftp && maybe False (\c -> c >= 400 && c < 500) e.responseCode)
 where
  -- An HTTP status uses the same field. An HTTP 4xx is not a transient failure.
  ftp = maybe False ((`elem` ["ftp", "ftps"]) . Text.toLower) (URL.get URL.Scheme =<< e.url)

setAttempts :: [Attempt] -> Error -> Error
setAttempts as e = e{attempts = as}

-- | A body read that cannot continue.
data TransferStopped
  = -- | After 'Curl.stop'.
    TransferStopped
  | -- | After the callback of 'Curl.withResponse' returned.
    ScopeEnded
  deriving stock (Eq, Show)

instance E.Exception TransferStopped where
  toException = toCurlException
  fromException = fromCurlException
  displayException = \case
    TransferStopped ->
      "TransferStopped: the body was read after the transfer's stop, which ended it. \
      \A reader on another thread sees this instead of a body that looks complete."
    ScopeEnded ->
      "TransferStopped: the body was read after the function that withResponse gave it \
      \to returned, which ended the transfer. Read the body inside that function."

-- | A 'Curl.deadline' that passed, with its length.
newtype DeadlineExceeded = DeadlineExceeded NominalDiffTime
  deriving stock (Show)

instance E.Exception DeadlineExceeded where
  toException = toCurlException
  fromException = fromCurlException
  displayException (DeadlineExceeded d) =
    "DeadlineExceeded: the transfer and its retries took longer than Curl.deadline " <> show d

-- | A library bug that closed the session.
newtype DriverCrashed = DriverCrashed E.SomeException
  deriving stock (Show)

instance E.Exception DriverCrashed where
  toException = toCurlException
  fromException = fromCurlException
  displayException (DriverCrashed e) =
    "DriverCrashed: a bug in libcurl-hs closed the session: " <> E.displayException e

-- | A transfer on a session that has closed.
data SessionClosed = SessionClosed
  deriving stock (Show)

instance E.Exception SessionClosed where
  toException = toCurlException
  fromException = fromCurlException
  displayException _ = "SessionClosed: the session is closed"

-- | A session or transfer in a program built without @-threaded@.
data NeedsThreadedRTS = NeedsThreadedRTS
  deriving stock (Show)

instance E.Exception NeedsThreadedRTS where
  toException = toCurlException
  fromException = fromCurlException
  displayException _ = "NeedsThreadedRTS: libcurl-hs needs the threaded RTS, link with -threaded"

-- | What curl reports about a transfer.
data TransferInfo = TransferInfo
  { timings :: Timings
  , sizes :: Sizes
  , connection :: ConnectionInfo
  , redirects :: RedirectInfo
  , tls :: TLSInfo
  , fileTime :: Maybe UTCTime
  }
  deriving stock (Generic, Show)

data Timings = Timings
  { nameLookup :: NominalDiffTime
  , connect :: NominalDiffTime
  , tlsHandshake :: NominalDiffTime
  , preTransfer :: NominalDiffTime
  , postTransfer :: NominalDiffTime
  , firstByte :: NominalDiffTime
  , total :: NominalDiffTime
  , redirect :: NominalDiffTime
  , queue :: NominalDiffTime
  }
  deriving stock (Generic, Show)

data Sizes = Sizes
  { progress :: Progress
  -- ^ The bytes transferred, and the sizes that the transfer declared.
  , downloadSpeed :: Word64
  , uploadSpeed :: Word64
  , headerSize :: Word64
  , requestSize :: Word64
  }
  deriving stock (Generic, Show)

data ConnectionInfo = ConnectionInfo
  { primaryAddress :: Maybe Text
  , primaryPort :: Maybe Int
  , localAddress :: Maybe Text
  , localPort :: Maybe Int
  , connectionId :: Maybe Int64
  , transferId :: Maybe Int64
  , connects :: Int
  , usedProxy :: Bool
  , scheme :: Maybe Text
  }
  deriving stock (Generic, Show)

data RedirectInfo = RedirectInfo
  { count :: Int
  , effectiveURL :: Maybe Text
  , effectiveMethod :: Maybe Text
  , nextURL :: Maybe Text
  }
  deriving stock (Generic, Show)

data TLSInfo = TLSInfo
  { verifyResult :: Int
  , proxyVerifyResult :: Int
  , certificates :: [Certificate]
  , earlyDataSent :: Int64
  -- ^ Bytes sent as TLS 1.3 early data. Negative if the server rejected them.
  }
  deriving stock (Generic, Show)

newtype Certificate = Certificate {fields :: [(Text, Text)]}
  deriving stock (Generic, Show)

instance NFData TransferInfo

instance NFData Timings

instance NFData Sizes

instance NFData ConnectionInfo

instance NFData RedirectInfo

instance NFData TLSInfo

instance NFData Certificate

instance NFData Progress

emptyInfo :: TransferInfo
emptyInfo =
  TransferInfo
    { timings = Timings 0 0 0 0 0 0 0 0 0
    , sizes = Sizes (Progress 0 Nothing 0 Nothing) 0 0 0 0
    , connection = ConnectionInfo Nothing Nothing Nothing Nothing Nothing Nothing 0 False Nothing
    , redirects = RedirectInfo 0 Nothing Nothing Nothing
    , tls = TLSInfo 0 0 [] 0
    , fileTime = Nothing
    }

-- | A failed attempt that was retried.
data Attempt = Attempt {cause :: Cause, delay :: NominalDiffTime, info :: TransferInfo}
  deriving stock (Generic, Show)

data Cause = CauseError Error | CauseStatus Status Headers
  deriving stock (Generic, Show)

-- | Whether the request may have reached the server. Always true for a
-- status.
causeSent :: Cause -> Bool
causeSent = \case
  CauseError e -> e.sent
  CauseStatus _ _ -> True

data Outcome = Completed | Stopped
  deriving stock (Eq, Generic, Show)

data Progress = Progress
  { downloaded :: Word64
  , downloadTotal :: Maybe Word64
  , uploaded :: Word64
  , uploadTotal :: Maybe Word64
  }
  deriving stock (Eq, Generic, Show)

-- | The next chunk of a body. Empty at the end.
type BodyReader = IO ByteString

-- | An open WebSocket.
data WebSocket = WebSocket
  { send :: Message -> IO ()
  , sendStream :: FrameType -> Word64 -> BodyReader -> IO ()
  , receive :: IO Message
  , close :: Word16 -> Text -> IO ()
  , upgrade :: HTTP.Meta
  , reconnects :: RetryStatus
  }

data Message = Text Text | Binary ByteString | Close (Maybe (Word16, Text))
  deriving stock (Eq, Generic, Show)

data FrameType = TextFrame | BinaryFrame
  deriving stock (Eq, Generic, Show)
