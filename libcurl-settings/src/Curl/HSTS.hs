-- | HSTS caches as values.
module Curl.HSTS
  ( Cache
  , cache
  , Entry (..)
  , toList
  , fromList
  , parseCache
  , renderCache
  , shared
  ) where

import Control.Monad.Catch (MonadThrow)
import Curl.Internal.Options.HSTS
import Curl.Internal.Types.Cookie
import Data.ByteString (ByteString)

toList :: Cache -> [Entry]
toList = cacheToList

fromList :: [Entry] -> Cache
fromList = cacheFromList

-- | Parses a file in curl's HSTS cache format.
parseCache :: MonadThrow m => ByteString -> m Cache
parseCache = parseHSTS

-- | Renders a cache in curl's HSTS file format.
renderCache :: Cache -> ByteString
renderCache = renderHSTS
