-- | HTTP requests, settings and replies.
module Curl.HTTP
  ( request
  , get
  , head
  , post
  , put
  , delete
  , patch

    -- * Replies
  , Meta (..)
  , Hop (..)
  , Version (..)
  , Headers
  , fromHeaderList
  , HeaderName
  , lookupHeader
  , lookupHeaders
  , headerList
  , StatusError (..)
  , checkStatus

    -- * Methods and statuses
  , Method (..)
  , pattern GET
  , pattern HEAD
  , pattern POST
  , pattern PUT
  , pattern DELETE
  , pattern PATCH
  , pattern OPTIONS
  , pattern TRACE
  , pattern CONNECT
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

    -- * Settings
  , method
  , header
  , secretHeader
  , removeHeader
  , body
  , ContentType (..)
  , applicationJSON
  , applicationFormURLEncoded
  , textPlain
  , form
  , userAgent
  , versionPreference
  , VersionPreference (..)
  , expectSuccess
  , followRedirects
  , Redirects (..)
  , defaultRedirects
  , RedirectMethod (..)
  , refuseDowngrade
  , acceptEncoding
  , Encoding (..)
  , range
  , timeCondition
  , TimeCondition (..)
  , ifNoneMatch
  , ifMatch
  , ETag (..)
  , etag
  , contentType
  , weak
  , trailing
  , altSvc
  , expect100Timeout
  , pathAsIs
  , requestTarget
  , keepEncoded
  ) where

import Curl.Internal.Meta.HTTP
import Curl.Internal.Options
import Curl.Internal.Options.HTTP
import Curl.Internal.Options.Redirect
import Curl.Internal.Protocol hiding (Meta)
import Curl.Internal.Settings
import Curl.Internal.Types.HTTP
import Curl.Internal.URL hiding (get)
import Prelude hiding (head)

-- | Builds a request with any method, for example
-- @HTTP.request "PROPFIND" u@.
request :: Method -> URL -> Request HTTP
request m u = transfer HTTP u <> method m

get :: URL -> Request HTTP
get = request GET

head :: URL -> Request HTTP
head = request HEAD

-- | Add a body with a setting, for example
-- @HTTP.post u <> HTTP.form [("q", "x")]@.
post :: URL -> Request HTTP
post = request POST

put :: URL -> Request HTTP
put = request PUT

delete :: URL -> Request HTTP
delete = request DELETE

patch :: URL -> Request HTTP
patch = request PATCH
