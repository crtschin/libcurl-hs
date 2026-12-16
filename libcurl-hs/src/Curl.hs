-- | Requests, responses, settings and errors.
--
-- > {-# LANGUAGE OverloadedRecordDot, OverloadedStrings #-}
-- > import Curl
-- > import Curl.HTTP qualified as HTTP
-- > import Curl.URL qualified as URL
-- >
-- > main :: IO ()
-- > main = do
-- >   u <- URL.parse "https://example.com"
-- >   r <- fetch fresh (HTTP.get u)
-- >   print (r.code, r.body)
--
-- A request is a 'Settings' value. Combine settings with @<>@.
--
-- Here @s@ is a runner and @u@ is a URL:
--
-- >>> r <- fetch s (HTTP.get u <> timeout 10)
-- >>> r.code
-- Status 200
module Curl
  ( -- * Protocols
    Protocol (..)
  , IsProtocol
  , HasBody
  , Meta
  , ReplyCode
    -- | Constraints for a helper whose settings work with several protocols:
    --
    -- >>> :{
    -- jsonHeaders :: HTTPLike p => Settings p
    -- jsonHeaders = HTTP.header "Accept" "application/json"
    -- :}
  , HTTPLike
  , HTTPOnly
  , OnlyFor
  , Secure
  , Proxied

    -- * Requests
  , Request
  , URL
  , url
  , urlOf
  , transfer

    -- * Running
  , Runner
  , addDefaults
  , fresh
  , withResponse
  , fetch
  , download

    -- * Folds over a body
  , fetchWith
  , Transfer
  , toStrict
  , toStrictUpTo
  , foldChunks
  , foldWith
  , toFile
  , Downloaded
  , downloaded
  , OnChunk
  , chunkLength
  , copyChunk
  , keepChunk
  , response
  , unsafeWithChunk
  , Head (..)
  , Reply (..)

    -- * Responses
  , Response (..)
  , Streaming (code, meta, body, stop, finish)
  , Outcome (..)
  , BodyReader
  , readAll
  , copyTo

    -- * Settings
  , Settings
  , Defaults
  , unset
  , unsetRaw
  , raw
  , DefaultFor
  , HsFor
  , forProtocol
  , forOrigin
  , upload
  , Source
  , bytes
  , lazyBytes
  , chunks
  , file
  , rewindable
  , oneShot
  , timeout
  , connectTimeout
  , stallTimeout
  , deadline
  , maxFileSize
  , maxInMemory
  , maxRecvSpeed
  , maxSendSpeed
  , onProgress
  , Progress (..)
  , onComplete
  , Completion (..)
  , queueBytes

    -- * Errors
  , CurlException (..)
  , Error (..)
  , Code
  , ProxyCode (..)
  , isTimeout
  , isConnectFailure
  , isTLSFailure
  , isTransient
  , TransferStopped (..)
  , DeadlineExceeded (..)
  , DriverCrashed (..)
  , SessionClosed (..)
  , NeedsThreadedRTS (..)

    -- * Secrets
  , Secret
  , secret

    -- * Transfer info
  , TransferInfo (..)
  , Timings (..)
  , Sizes (..)
  , ConnectionInfo (..)
  , RedirectInfo (..)
  , TLSInfo (..)
  , Certificate (..)
  ) where

import Curl.Internal.Download
import Curl.Internal.Fold
import Curl.Internal.Options
import Curl.Internal.Protocol
import Curl.Internal.Run hiding (Transfer (..))
import Curl.Internal.Secret
import Curl.Internal.Settings
import Curl.Internal.Source
import Curl.Internal.Types
import Curl.Internal.URL

-- 'unset' needs the instances of "Curl.Key".
import Curl.Key ()
import Curl.Low.Exception

-- $setup
-- >>> :set -XOverloadedStrings -XOverloadedRecordDot -XDataKinds
-- >>> import Curl
-- >>> import Curl.HTTP qualified as HTTP
-- >>> import Curl.Test qualified as Test
-- >>> import Curl.URL qualified as URL
-- >>> u <- URL.parse "https://example.com"
-- >>> v <- URL.parse "https://example.com/other"
-- >>> let s = Test.stubHTTP mempty (\_ -> pure (Test.ok "hello"))
