{-# LANGUAGE DerivingVia #-}
{-# LANGUAGE RecordWildCards #-}
{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.Types.Cookie
  ( -- * Cookies
    Cookie (..)
  , Jar
  , jarToList
  , jarFromList
  , rebaseJar
  , parseNetscape
  , parseNetscapeLines
  , renderNetscape
  , renderCookieLine

    -- * HSTS
  , Entry (..)
  , Cache
  , cacheToList
  , cacheFromList
  , rebaseCache
  , parseHSTS
  , renderHSTS
  ) where

import Control.Exception (IOException)
import Control.Monad.Catch (MonadThrow (..))
import Curl.Internal.Secret
import Curl.Low.HSTS
import Data.ByteString (ByteString)
import Data.ByteString qualified as BS
import Data.ByteString.Char8 qualified as BS8
import Data.Char (toLower)
import Data.Either (fromRight)
import Data.Map.Merge.Strict qualified as Merge
import Data.Map.Strict (Map)
import Data.Map.Strict qualified as Map
import Data.Maybe (isJust)
import Data.Monoid (Dual (..))
import Data.Text (Text)
import Data.Text qualified as Text
import Data.Text.Encoding qualified as Text
import Data.Time (UTCTime, defaultTimeLocale, formatTime, parseTimeM)
import Data.Time.Clock.POSIX (posixSecondsToUTCTime, utcTimeToPOSIXSeconds)
import GHC.Generics (Generic)

data Cookie = Cookie
  { domain :: Text
  , includeSubdomains :: Bool
  , path :: Text
  , secure :: Bool
  , httpOnly :: Bool
  , expires :: Maybe UTCTime
  , name :: Text
  , value :: Secret Text
  }
  deriving stock (Eq, Generic, Show)

type CookieKey = (Text, Text, Text)

cookieKey :: Cookie -> CookieKey
cookieKey c = (Text.toLower c.domain, c.path, c.name)

-- | Right-biased by domain, path and name.
newtype Jar = Jar (Map CookieKey Cookie)
  deriving stock (Eq, Show)
  deriving (Monoid, Semigroup) via Dual (Map CookieKey Cookie)

jarToList :: Jar -> [Cookie]
jarToList (Jar m) = Map.elems m

jarFromList :: [Cookie] -> Jar
jarFromList cs = Jar (Map.fromList [(cookieKey c, c) | c <- cs])

-- | @rebaseJar before after current@ applies the changes from @before@ to @after@
-- onto @current@.
rebaseJar :: Jar -> Jar -> Jar -> Jar
rebaseJar (Jar before) (Jar after) (Jar current) = Jar (rebaseMap before after current)

rebaseMap :: (Eq v, Ord k) => Map k v -> Map k v -> Map k v -> Map k v
rebaseMap before after current = Map.foldrWithKey (\k v -> maybe (Map.delete k) (Map.insert k) v) current changes
 where
  changes =
    Merge.merge
      (Merge.mapMissing (\_ _ -> Nothing))
      (Merge.mapMissing (\_ v -> Just v))
      (Merge.zipWithMaybeMatched (\_ a b -> if a == b then Nothing else Just (Just b)))
      before
      after

parseNetscape :: MonadThrow m => ByteString -> m Jar
parseNetscape = either throwM pure . parseNetscapeEither

parseNetscapeEither :: ByteString -> Either IOException Jar
parseNetscapeEither = fmap jarFromList . netscapeCookies

netscapeCookies :: ByteString -> Either IOException [Cookie]
netscapeCookies = traverse line . filter keep . BS8.lines . dropReturns
 where
  dropReturns b = if BS8.elem '\r' b then BS8.filter (/= '\r') b else b
  keep l = not (BS8.null l) && (not ("#" `BS8.isPrefixOf` l) || isJust (httpOnly l))
  line l = case BS8.split '\t' l of
    [d, sub, p, sec, ex, n, v] -> do
      let (http, dom) = maybe (False, d) (True,) (httpOnly d)
      includeSubdomains <- flag sub
      secure <- flag sec
      expires <- case BS8.readInteger ex of
        Just (0, "") -> pure Nothing
        Just (t, "") -> pure (Just (posixSecondsToUTCTime (fromInteger t)))
        _ -> bad
      pure
        Cookie
          { domain = text dom
          , path = text p
          , httpOnly = http
          , name = text n
          , value = secret (text v)
          , ..
          }
    _ -> bad
   where
    bad :: Either IOException a
    bad = Left (userError ("Curl.Cookie: not a Netscape cookie line: " <> BS8.unpack l))
    flag = \case
      "TRUE" -> pure True
      "FALSE" -> pure False
      _ -> bad
  text = Text.decodeUtf8Lenient

-- | curl writes the prefix as @#HttpOnly_@. Other tools vary its case.
httpOnly :: ByteString -> Maybe ByteString
httpOnly d
  | BS8.map toLower (BS8.take 10 d) == "#httponly_" = Just (BS8.drop 10 d)
  | otherwise = Nothing

-- | Skips a line that does not parse.
parseNetscapeLines :: [ByteString] -> Jar
parseNetscapeLines = jarFromList . concatMap (fromRight [] . netscapeCookies)

renderNetscape :: Jar -> ByteString
renderNetscape = BS8.unlines . map renderCookieLine . jarToList

renderCookieLine :: Cookie -> ByteString
renderCookieLine c =
  BS.intercalate
    "\t"
    [ (if c.httpOnly then "#HttpOnly_" else "") <> Text.encodeUtf8 c.domain
    , bool c.includeSubdomains
    , Text.encodeUtf8 c.path
    , bool c.secure
    , maybe "0" (BS8.pack . show @Integer . floor . utcTimeToPOSIXSeconds) c.expires
    , Text.encodeUtf8 c.name
    , Text.encodeUtf8 (reveal c.value)
    ]
 where
  bool b = if b then "TRUE" else "FALSE"

-- | Right-biased by host.
newtype Cache = Cache (Map Text Entry)
  deriving stock (Eq, Show)
  deriving (Monoid, Semigroup) via Dual (Map Text Entry)

cacheToList :: Cache -> [Entry]
cacheToList (Cache m) = Map.elems m

cacheFromList :: [Entry] -> Cache
cacheFromList es = Cache (Map.fromList [(Text.toLower e.host, e) | e <- es])

-- | 'rebaseJar' for a cache.
rebaseCache :: Cache -> Cache -> Cache -> Cache
rebaseCache (Cache before) (Cache after) (Cache current) = Cache (rebaseMap before after current)

parseHSTS :: MonadThrow m => ByteString -> m Cache
parseHSTS =
  either throwM pure
    . fmap cacheFromList
    . traverse line
    . filter keep
    . BS8.lines
    . BS8.filter (/= '\r')
 where
  keep l = not (BS8.null l || "#" `BS8.isPrefixOf` l)
  line l = do
    let (h, rest) = BS8.break (== ' ') l
        hostT = Text.decodeUtf8Lenient h
        (includeSubdomains, host) = maybe (False, hostT) (True,) (Text.stripPrefix "." hostT)
    stamp <-
      maybe bad pure (BS8.stripPrefix "\"" (BS8.dropWhile (== ' ') rest) >>= BS8.stripSuffix "\"")
    expires <-
      if stamp == "unlimited"
        then pure Nothing
        else maybe bad (pure . Just) (parseTimeM True defaultTimeLocale hstsTimeFormat (BS8.unpack stamp))
    if Text.null host then bad else pure Entry{..}
   where
    bad :: Either IOException a
    bad = Left (userError ("Curl.HSTS: not an HSTS line: " <> BS8.unpack l))

renderHSTS :: Cache -> ByteString
renderHSTS = BS8.unlines . map renderHSTSLine . cacheToList

renderHSTSLine :: Entry -> ByteString
renderHSTSLine e =
  Text.encodeUtf8 $
    (if e.includeSubdomains then "." else "")
      <> e.host
      <> " \""
      <> maybe "unlimited" (Text.pack . formatTime defaultTimeLocale hstsTimeFormat) e.expires
      <> "\""
