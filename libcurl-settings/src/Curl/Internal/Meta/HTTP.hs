{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.Meta.HTTP
  ( Meta (..)
  , etag
  , contentType
  ) where

import Curl.Internal.Types.Auth qualified as Auth
import Curl.Internal.Types.Cookie
import Curl.Internal.Types.HTTP
import Data.ByteString.Char8 qualified as BS8
import Data.Text (Text)
import Data.Text.Encoding qualified as Text
import Data.Time (NominalDiffTime)
import GHC.Generics (Generic)

data Meta = Meta
  { version :: Maybe Version
  -- ^ 'Nothing' when curl got no response.
  , headers :: Headers
  , trailers :: Headers
  , redirects :: [Hop]
  , retryAfter :: Maybe NominalDiffTime
  , unmet :: Bool
  , auth :: Auth.Info
  , proxyConnectCode :: Maybe Int
  , referer :: Maybe Text
  , cookies :: Jar
  }
  deriving stock (Generic, Show)

etag :: Meta -> Maybe ETag
etag m = ETag . BS8.strip <$> lookupHeader "etag" m.headers

contentType :: Meta -> Maybe Text
contentType m = Text.decodeUtf8Lenient . BS8.strip <$> lookupHeader "content-type" m.headers
