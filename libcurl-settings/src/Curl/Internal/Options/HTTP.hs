{-# OPTIONS_GHC -Wno-orphans #-}
{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.Options.HTTP
  ( method
  , HeaderEdit (..)
  , header
  , secretHeader
  , secretHeaderNames
  , removeHeader
  , editName
  , applyHeaderEdits
  , body
  , form
  , userAgent
  , VersionPreference (..)
  , versionPreference
  , expectSuccess
  , StatusError (..)
  , checkStatus
  , refuseDowngrade
  , acceptEncoding
  , range
  , TimeCondition (..)
  , timeCondition
  , ifNoneMatch
  , ifMatch
  , trailing
  , altSvc
  , expect100Timeout
  , pathAsIs
  , requestTarget
  , keepEncoded
  ) where

import Control.Exception (throwIO)
import Control.Exception qualified as E
import Control.Monad (forM_, unless)
import Curl.Internal.Key hiding (URL)
import Curl.Internal.Meta.HTTP qualified as HTTP
import Curl.Internal.Options
import Curl.Internal.Protocol
import Curl.Internal.Response
import Curl.Internal.Secret
import Curl.Internal.Settings
import Curl.Internal.Source hiding (Encoding (..))
import Curl.Internal.Types.HTTP
import Curl.Internal.URL qualified as URL
import Curl.Low.Exception
import Curl.Low.Marshal qualified as C
import Data.Bits ((.|.))
import Data.ByteString (ByteString)
import Data.ByteString qualified as BS
import Data.Text (Text)
import Data.Text qualified as Text
import Data.Text.Display (Display (..), display)
import Data.Text.Encoding qualified as Text
import Data.Time (NominalDiffTime, UTCTime)
import Data.Time.Clock.POSIX (utcTimeToPOSIXSeconds)
import Data.Word (Word64)
import GHC.Generics (Generic)
import System.OsPath (OsPath)

instance KnownOption HTTPMethod where
  type Value HTTPMethod = Method

method :: HTTPLike p => Method -> Settings p
method = setting HTTPMethod

data HeaderEdit
  = SetHeader HeaderName HeaderValue
  | RemoveHeader HeaderName
  deriving stock (Show)

editName :: HeaderEdit -> HeaderName
editName = \case
  SetHeader n _ -> n
  RemoveHeader n -> n

applyHeaderEdits :: [HeaderEdit] -> [(HeaderName, Maybe ByteString)]
applyHeaderEdits = foldl' step []
 where
  step hs = \case
    SetHeader n v -> filter ((/= n) . fst) hs <> [(n, Just (valueBytes v))]
    RemoveHeader n -> filter ((/= n) . fst) hs <> [(n, Nothing)]

instance KnownOption HTTPHeader where
  type Value HTTPHeader = [HeaderEdit]
  merge = (<>)
  writes es = [option "CURLOPT_HTTPHEADER" slistIn (map renderHeader (applyHeaderEdits es))]
  describe es = Text.pack (show (map shown es))
   where
    shown = \case
      SetHeader n (Plain v) -> (n, Text.decodeUtf8Lenient v)
      SetHeader n (Hidden _) -> (n, "<redacted>")
      RemoveHeader n -> (n, "<removed>")
  sensitive = any isSecretEdit
  leavingOrigin es = Just (filter (not . isSecretEdit) es)

isSecretEdit :: HeaderEdit -> Bool
isSecretEdit = \case
  SetHeader _ (Hidden _) -> True
  _ -> False

secretHeaderNames :: [HeaderEdit] -> [HeaderName]
secretHeaderNames es = [n | SetHeader n (Hidden _) <- es]

-- | Replaces every header of that name.
header :: HTTPLike p => HeaderName -> ByteString -> Settings p
header n v = setting HTTPHeader [SetHeader n (headerValue n v)]

-- | Sets a header that contains a secret, such as an API key. 'Show' and a
-- trace hide its value. By default, a runner accepts it only inside
-- 'Curl.forOrigin'. The headers @Authorization@, @Proxy-Authorization@ and
-- @Cookie@ are always secret.
--
-- A redirect to another origin drops the header, unless
-- 'Curl.Auth.unrestricted' is set.
secretHeader :: HTTPLike p => HeaderName -> ByteString -> Settings p
secretHeader n v = setting HTTPHeader [SetHeader n (Hidden (secret v))]

-- | Removes every header of that name. This includes headers that curl adds
-- itself.
removeHeader :: HTTPLike p => HeaderName -> Settings p
removeHeader n = setting HTTPHeader [RemoveHeader n]

-- | Uploads the source with a content type.
body :: HTTPLike p => ContentType -> Source -> Settings p
body (ContentType ct) src = setting Upload (UploadSource (Just ct) src)

-- | Uploads a URL-encoded form.
form :: HTTPLike p => [(Text, Text)] -> Settings p
form kvs =
  body applicationFormURLEncoded . bytes . Text.encodeUtf8 $
    Text.intercalate "&" [esc k <> "=" <> esc v | (k, v) <- kvs]
 where
  esc = URL.escape . Text.encodeUtf8

instance KnownOption HTTPUserAgent where
  type Value HTTPUserAgent = Text
  writes t = [option "CURLOPT_USERAGENT" textIn t]

userAgent :: HTTPLike p => Text -> Settings p
userAgent = setting HTTPUserAgent

data VersionPreference
  = Only1_0
  | Only1_1
  | Prefer2
  | Prefer2OverTLS
  | Only2PriorKnowledge
  | Prefer3
  | Only3
  deriving stock (Eq, Generic, Show)

instance KnownOption HTTPVersionPreference where
  type Value HTTPVersionPreference = VersionPreference
  writes v = [optionAs "CURLOPT_HTTP_VERSION" name long code]
   where
    (code, name) = case v of
      Only1_0 -> (C.cURL_HTTP_VERSION_1_0, "CURL_HTTP_VERSION_1_0")
      Only1_1 -> (C.cURL_HTTP_VERSION_1_1, "CURL_HTTP_VERSION_1_1")
      Prefer2 -> (C.cURL_HTTP_VERSION_2_0, "CURL_HTTP_VERSION_2_0")
      Prefer2OverTLS -> (C.cURL_HTTP_VERSION_2TLS, "CURL_HTTP_VERSION_2TLS")
      Only2PriorKnowledge -> (C.cURL_HTTP_VERSION_2_PRIOR_KNOWLEDGE, "CURL_HTTP_VERSION_2_PRIOR_KNOWLEDGE")
      Prefer3 -> (C.cURL_HTTP_VERSION_3, "CURL_HTTP_VERSION_3")
      Only3 -> (C.cURL_HTTP_VERSION_3ONLY, "CURL_HTTP_VERSION_3ONLY")

-- | Sets the HTTP versions to offer. A response's @meta.version@ is the version
-- that the transfer used.
versionPreference :: HTTPLike p => VersionPreference -> Settings p
versionPreference = setting HTTPVersionPreference

instance KnownOption HTTPExpectSuccess where
  type Value HTTPExpectSuccess = ()
  around () = [layer AtExpectSuccess expecting]

expecting :: forall p a. IsProtocol p => Step p a -> Step p a
expecting step plan k = step plan $ \st -> do
  forM_ (httpReply @p st.code st.meta) $ \(status, meta) ->
    unless (success status) (statusError status meta st >>= throwIO)
  k st

-- | A reply with a status outside 2xx. Its body is cut at 64 KiB.
newtype StatusError = StatusError {response :: Response HTTP ByteString}
  deriving stock (Generic, Show)

instance Display StatusError where
  displayBuilder e =
    "StatusError: HTTP "
      <> displayBuilder (let Status s = e.response.code in s)
      <> " from "
      <> displayBuilder e.response.url
      <> ", under HTTP.expectSuccess or Curl.download: "
      <> displayBuilder (Text.take 200 (Text.decodeUtf8Lenient e.response.body))

instance E.Exception StatusError where
  toException = toCurlException
  fromException = fromCurlException
  displayException = Text.unpack . display

-- | Cuts the body at 'statusBodyLimit'. It copies the cut body, so that the
-- error does not keep a large body alive.
statusErrorFrom :: Response HTTP ByteString -> StatusError
statusErrorFrom r = StatusError{response = cut <$> r}
 where
  cut b
    | BS.length b > statusBodyLimit = BS.copy (BS.take statusBodyLimit b)
    | otherwise = b

statusBodyLimit :: Int
statusBodyLimit = 65536

-- | Reads about 64 KiB of the body, then stops the transfer.
statusError :: Status -> HTTP.Meta -> Streaming p -> IO StatusError
statusError status meta st = do
  let go n acc
        | n >= statusBodyLimit = pure acc
        | otherwise = do
            c <- st.body
            if BS.null c then pure acc else go (n + BS.length c) (c : acc)
  pieces <- go 0 []
  st.stop
  ended <- st.finish
  pure $
    statusErrorFrom
      Response
        { url = ended.url
        , code = status
        , meta = meta
        , body = BS.concat (reverse pieces)
        , info = ended.info
        , attempts = ended.attempts
        }

-- | Throws 'StatusError' on a status outside 2xx, after any retries.
expectSuccess :: HTTPOnly p => Settings p
expectSuccess = setting HTTPExpectSuccess ()

-- | Returns the response, or a 'StatusError' for a status outside 2xx. As with
-- 'expectSuccess', the error cuts the body at 64 KiB.
--
-- >>> let strict = Test.stubHTTP (forProtocol HTTP HTTP.expectSuccess) (\_ -> pure (Test.reply HTTP.NotFound [] "gone"))
-- >>> r <- fetch strict (HTTP.get u <> unset Key.HTTPExpectSuccess)
-- >>> either (\e -> (e.response.code, e.response.body)) (\fine -> (fine.code, fine.body)) (HTTP.checkStatus r)
-- (Status 404,"gone")
checkStatus :: Response HTTP ByteString -> Either StatusError (Response HTTP ByteString)
checkStatus r
  | success r.code = Right r
  | otherwise = Left (statusErrorFrom r)

instance KnownOption HTTPRefuseDowngrade where
  type Value HTTPRefuseDowngrade = ()

-- | Refuses a redirect from https to http.
refuseDowngrade :: HTTPOnly p => Settings p
refuseDowngrade = setting HTTPRefuseDowngrade ()

instance KnownOption HTTPAcceptEncoding where
  type Value HTTPAcceptEncoding = [Encoding]
  writes es = [option "CURLOPT_ACCEPT_ENCODING" textIn (Text.intercalate ", " (map codingName es))]

-- | Offers these encodings. @[]@ offers every encoding that curl supports.
acceptEncoding :: HTTPOnly p => [Encoding] -> Settings p
acceptEncoding = setting HTTPAcceptEncoding

instance KnownOption HTTPRange where
  type Value HTTPRange = (Word64, Maybe Word64)
  writes (a, b) = [option "CURLOPT_RANGE" textIn (Text.pack (show a <> "-" <> maybe "" show b))]

range :: HTTPOnly p => Word64 -> Maybe Word64 -> Settings p
range a b = setting HTTPRange (a, b)

data TimeCondition = IfModifiedSince UTCTime | IfUnmodifiedSince UTCTime
  deriving stock (Eq, Show)

instance KnownOption HTTPTimeCondition where
  type Value HTTPTimeCondition = TimeCondition
  writes tc =
    [ option "CURLOPT_TIMECONDITION" long kind
    , option "CURLOPT_TIMEVALUE_LARGE" offT (floor (utcTimeToPOSIXSeconds t) :: Integer)
    ]
   where
    (kind, t) = case tc of
      IfModifiedSince x -> (C.cURL_TIMECOND_IFMODSINCE, x)
      IfUnmodifiedSince x -> (C.cURL_TIMECOND_IFUNMODSINCE, x)

timeCondition :: HTTPOnly p => TimeCondition -> Settings p
timeCondition = setting HTTPTimeCondition

-- | Asks for the body only if the resource matches none of these tags.
ifNoneMatch :: HTTPLike p => [ETag] -> Settings p
ifNoneMatch = conditional "If-None-Match"

-- | Applies the request only if the resource matches one of these tags.
ifMatch :: HTTPLike p => [ETag] -> Settings p
ifMatch = conditional "If-Match"

conditional :: HTTPLike p => HeaderName -> [ETag] -> Settings p
conditional _ [] = mempty
conditional n ts = header n (BS.intercalate ", " [t | ETag t <- ts])

-- | Adds trailers to the source. The action computes them once the body ends.
-- curl sends trailers only with an upload of unknown size.
trailing :: IO [(HeaderName, ByteString)] -> Source -> Source
trailing t src = Source src.parts (Just t)

instance KnownOption HTTPAltSvc where
  type Value HTTPAltSvc = OsPath
  writes f =
    [ option "CURLOPT_ALTSVC_CTRL" long (C.cURLALTSVC_H1 .|. C.cURLALTSVC_H2 .|. C.cURLALTSVC_H3)
    , option "CURLOPT_ALTSVC" pathIn f
    ]

-- | Stores the alt-svc cache in this file.
altSvc :: HTTPOnly p => OsPath -> Settings p
altSvc = setting HTTPAltSvc

instance KnownOption HTTPExpect100Timeout where
  type Value HTTPExpect100Timeout = NominalDiffTime
  writes d = [option "CURLOPT_EXPECT_100_TIMEOUT_MS" long (millis d)]

-- | Sets how long to wait for a @100 Continue@ before sending an upload's body.
-- By default, curl waits one second.
expect100Timeout :: HTTPOnly p => NominalDiffTime -> Settings p
expect100Timeout = setting HTTPExpect100Timeout

instance KnownOption HTTPPathAsIs where
  type Value HTTPPathAsIs = ()
  writes () = [option "CURLOPT_PATH_AS_IS" long (1 :: Int)]

-- | Sends @/../@ and @/./@ in the path unchanged. The parsed URL must keep them
-- too. Parse it with @URL.parseWith [URL.PathAsIs]@.
pathAsIs :: HTTPLike p => Settings p
pathAsIs = setting HTTPPathAsIs ()

instance KnownOption HTTPRequestTarget where
  type Value HTTPRequestTarget = Text
  writes t = [option "CURLOPT_REQUEST_TARGET" textIn t]

-- | Replaces the URL's path in the request line with this text. For example:
-- @HTTP.request HTTP.OPTIONS u <> HTTP.requestTarget "*"@.
requestTarget :: HTTPOnly p => Text -> Settings p
requestTarget = setting HTTPRequestTarget

instance KnownOption HTTPKeepEncoded where
  type Value HTTPKeepEncoded = ()
  writes () = [option "CURLOPT_HTTP_CONTENT_DECODING" long (0 :: Int)]

-- | Returns the body as the server encoded it. The request still offers the
-- encodings of 'acceptEncoding'.
keepEncoded :: HTTPOnly p => Settings p
keepEncoded = setting HTTPKeepEncoded ()

-- $setup
-- >>> :set -XOverloadedStrings -XOverloadedRecordDot -XDataKinds -XRequiredTypeArguments
-- >>> import Curl
-- >>> import Curl.HTTP qualified as HTTP
-- >>> import Curl.Key qualified as Key
-- >>> import Curl.Test qualified as Test
-- >>> import Curl.URL qualified as URL
-- >>> u <- URL.parse "https://example.com"
