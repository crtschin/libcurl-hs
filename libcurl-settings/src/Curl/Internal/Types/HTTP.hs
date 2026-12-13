{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.Types.HTTP
  ( -- * Methods
    Method (..)
  , pattern GET
  , pattern HEAD
  , pattern POST
  , pattern PUT
  , pattern DELETE
  , pattern PATCH
  , pattern OPTIONS
  , pattern TRACE
  , pattern CONNECT
  , isToken

    -- * Statuses
  , Status (..)
  , pattern OK
  , pattern Created
  , pattern Accepted
  , pattern NoContent
  , pattern PartialContent
  , pattern MovedPermanently
  , pattern Found
  , pattern SeeOther
  , pattern NotModified
  , pattern TemporaryRedirect
  , pattern PermanentRedirect
  , pattern BadRequest
  , pattern Unauthorized
  , pattern Forbidden
  , pattern NotFound
  , pattern MethodNotAllowed
  , pattern RequestTimeout
  , pattern Conflict
  , pattern Gone
  , pattern PayloadTooLarge
  , pattern TooManyRequests
  , pattern InternalServerError
  , pattern BadGateway
  , pattern ServiceUnavailable
  , pattern GatewayTimeout
  , informational
  , success
  , redirection
  , clientError
  , serverError

    -- * Headers
  , HeaderName
  , headerName
  , headerNameBytes
  , renderHeader
  , Headers (..)
  , fromHeaderList
  , HeaderValue (..)
  , headerValue
  , valueBytes
  , lookupHeader
  , lookupHeaders
  , headerList
  , isSecretHeader

    -- * Content types
  , ContentType (..)
  , applicationJSON
  , applicationFormURLEncoded
  , textPlain

    -- * Content codings
  , Encoding (..)
  , codingName

    -- * Responses
  , Version (..)
  , Hop (..)

    -- * Entity tags
  , ETag (..)
  , weak
  ) where

import Curl.Internal.Secret
import Curl.Internal.URL
import Data.ByteString (ByteString)
import Data.ByteString.Char8 qualified as BS8
import Data.CaseInsensitive (CI)
import Data.CaseInsensitive qualified as CI
import Data.String (IsString (..))
import Data.Text (Text)
import GHC.Generics (Generic)

-- | A request method. Must be a token.
newtype Method = Method ByteString
  deriving stock (Eq, Generic, Ord, Show)
  deriving newtype (IsString)

pattern GET, HEAD, POST, PUT, DELETE, PATCH, OPTIONS, TRACE, CONNECT :: Method
pattern GET = Method "GET"
pattern HEAD = Method "HEAD"
pattern POST = Method "POST"
pattern PUT = Method "PUT"
pattern DELETE = Method "DELETE"
pattern PATCH = Method "PATCH"
pattern OPTIONS = Method "OPTIONS"
pattern TRACE = Method "TRACE"
pattern CONNECT = Method "CONNECT"

-- | Checks for an RFC 9110 token.
isToken :: ByteString -> Bool
isToken bs = not (BS8.null bs) && BS8.all tchar bs
 where
  tchar c = c `elem` ("!#$%&'*+-.^_`|~" :: String) || isAsciiAlphaNum c
  isAsciiAlphaNum c = (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || (c >= '0' && c <= '9')

newtype Status = Status Int
  deriving stock (Eq, Generic, Ord, Show)

pattern OK, Created, Accepted, NoContent, PartialContent :: Status
pattern OK = Status 200
pattern Created = Status 201
pattern Accepted = Status 202
pattern NoContent = Status 204
pattern PartialContent = Status 206

pattern
  MovedPermanently
  , Found
  , SeeOther
  , NotModified
  , TemporaryRedirect
  , PermanentRedirect
    :: Status
pattern MovedPermanently = Status 301
pattern Found = Status 302
pattern SeeOther = Status 303
pattern NotModified = Status 304
pattern TemporaryRedirect = Status 307
pattern PermanentRedirect = Status 308

pattern BadRequest, Unauthorized, Forbidden, NotFound, MethodNotAllowed, RequestTimeout :: Status
pattern BadRequest = Status 400
pattern Unauthorized = Status 401
pattern Forbidden = Status 403
pattern NotFound = Status 404
pattern MethodNotAllowed = Status 405
pattern RequestTimeout = Status 408

pattern Conflict, Gone, PayloadTooLarge, TooManyRequests :: Status
pattern Conflict = Status 409
pattern Gone = Status 410
pattern PayloadTooLarge = Status 413
pattern TooManyRequests = Status 429

pattern InternalServerError, BadGateway, ServiceUnavailable, GatewayTimeout :: Status
pattern InternalServerError = Status 500
pattern BadGateway = Status 502
pattern ServiceUnavailable = Status 503
pattern GatewayTimeout = Status 504

informational, success, redirection, clientError, serverError :: Status -> Bool
informational (Status s) = s >= 100 && s < 200
success (Status s) = s >= 200 && s < 300
redirection (Status s) = s >= 300 && s < 400
clientError (Status s) = s >= 400 && s < 500
serverError (Status s) = s >= 500 && s < 600

-- | A case-insensitive header name. Must be a token.
type HeaderName = CI ByteString

headerName :: ByteString -> HeaderName
headerName = CI.mk

headerNameBytes :: HeaderName -> ByteString
headerNameBytes = CI.original

-- | Headers in the order they arrived, including duplicates.
newtype Headers = Headers [(HeaderName, HeaderValue)]
  deriving stock (Show)
  deriving newtype (Monoid, Semigroup)

-- | 'Show' hides the value of a secret header.
data HeaderValue = Plain ByteString | Hidden (Secret ByteString)
  deriving stock (Show)

-- | Hides the values of 'isSecretHeader' headers.
fromHeaderList :: [(HeaderName, ByteString)] -> Headers
fromHeaderList hs = Headers [(n, headerValue n v) | (n, v) <- hs]

-- | Hides the value of an 'isSecretHeader' header.
headerValue :: HeaderName -> ByteString -> HeaderValue
headerValue n v
  | isSecretHeader n = Hidden (secret v)
  | otherwise = Plain v

valueBytes :: HeaderValue -> ByteString
valueBytes = \case
  Plain v -> v
  Hidden v -> reveal v

lookupHeader :: HeaderName -> Headers -> Maybe ByteString
lookupHeader n (Headers hs) = valueBytes <$> lookup n hs

lookupHeaders :: HeaderName -> Headers -> [ByteString]
lookupHeaders n (Headers hs) = [valueBytes v | (k, v) <- hs, k == n]

headerList :: Headers -> [(HeaderName, ByteString)]
headerList (Headers hs) = [(n, valueBytes v) | (n, v) <- hs]

isSecretHeader :: HeaderName -> Bool
isSecretHeader n = n `elem` ["authorization", "proxy-authorization", "cookie", "set-cookie"]

data Version = HTTP1_0 | HTTP1_1 | HTTP2 | HTTP3
  deriving stock (Bounded, Enum, Eq, Generic, Ord, Show)

-- | An earlier response of a redirect chain.
data Hop = Hop {url :: URL, status :: Status, headers :: Headers}
  deriving stock (Generic, Show)

-- | A media type for an upload.
newtype ContentType = ContentType ByteString
  deriving stock (Eq, Show)

applicationJSON, applicationFormURLEncoded, textPlain :: ContentType
applicationJSON = ContentType "application/json"
applicationFormURLEncoded = ContentType "application/x-www-form-urlencoded"
textPlain = ContentType "text/plain"

-- | Renders a header for curl, where 'Nothing' removes it.
renderHeader :: (HeaderName, Maybe ByteString) -> ByteString
renderHeader (n, v) = case v of
  -- curl removes its own header on "name:". It sends "name;" as an empty
  -- header.
  Nothing -> headerNameBytes n <> ":"
  Just "" -> headerNameBytes n <> ";"
  Just x -> headerNameBytes n <> ": " <> x

-- | An entity tag, including its quotes and any @W/@ prefix.
newtype ETag = ETag ByteString
  deriving stock (Eq, Ord, Show)

-- | Checks for a weak tag.
weak :: ETag -> Bool
weak (ETag t) = "W/" `BS8.isPrefixOf` t

data Encoding = Identity | Gzip | Deflate | Brotli | Zstd
  deriving stock (Bounded, Enum, Eq, Generic, Show)

-- | The name in @Accept-Encoding@ and @Content-Encoding@.
codingName :: Encoding -> Text
codingName = \case
  Identity -> "identity"
  Gzip -> "gzip"
  Deflate -> "deflate"
  Brotli -> "br"
  Zstd -> "zstd"
