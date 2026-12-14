-- | Cookie jars as values.
module Curl.Cookie
  ( Jar
  , jar
  , Cookie (..)
  , toList
  , fromList
  , parseJar
  , renderJar
  , shared
  ) where

import Control.Monad.Catch (MonadThrow)
import Curl.Internal.Options.Cookie
import Curl.Internal.Types.Cookie
import Data.ByteString (ByteString)

toList :: Jar -> [Cookie]
toList = jarToList

fromList :: [Cookie] -> Jar
fromList = jarFromList

-- | Parses a cookie file in the Netscape format that curl writes.
parseJar :: MonadThrow m => ByteString -> m Jar
parseJar = parseNetscape

-- | Renders a jar as a cookie file in the Netscape format.
renderJar :: Jar -> ByteString
renderJar = renderNetscape
