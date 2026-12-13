{-# LANGUAGE ViewPatterns #-}
{-# OPTIONS_HADDOCK hide #-}

-- | Parses and builds URLs with curl's URL API.
module Curl.Internal.URL
  ( URL
  , fromRendered
  , render
  , get
  , set
  , relative
  , redirectTo
  , Component (..)
  , escape
  , unescape
  , ParseOption (..)
  , Origin (..)
  , parse
  , parseWith
  , origin
  , appendPath
  , addQuery
  ) where

import Control.Monad.Catch (MonadThrow (..))
import Curl.Internal.Secret
import Curl.Low.Error
import Curl.Low.Raw qualified as Low (URL (..))
import Curl.Low.URL
  ( Component (..)
  , URLHandle
  , escape
  , getPart
  , getPartEither
  , setPart
  , tryURL
  , unescape
  , withHandle
  )
import Curl.Low.URL qualified as Low
import Data.Bits ((.|.))
import Data.Char (isAscii)
import Data.Either (fromRight)
import Data.Text (Text)
import Data.Text qualified as Text
import Data.Text.Display (Display (..), display)
import Data.Text.Encoding qualified as Text
import Foreign.C (CUInt)
import System.IO.Unsafe (unsafePerformIO)

-- | A URL in curl's normalised form. 'Show' and 'Display' hide its password.
-- 'render' returns it exactly.
data URL = URL
  { low :: Secret Low.URL
  , origin :: Origin
  -- ^ Every request scopes its settings by the origin. Parsing it needs curl's
  -- URL API, so the URL parses it once.
  }

instance Show URL where
  showsPrec d u = showParen (d > 10) (showString "URL " . showsPrec 11 (display u))

instance Eq URL where
  a == b = toLow a == toLow b

instance Ord URL where
  compare a b = compare (toLow a) (toLow b)

instance Display URL where
  displayBuilder u = displayBuilder $ case get Password u of
    Nothing -> render u
    Just _ -> either (const "<url with a redacted password>") render (set Password "<redacted>" u)

fromLow :: Low.URL -> URL
fromLow l = URL (secret l) (originOf l)

toLow :: URL -> Low.URL
toLow u = reveal u.low

-- | A URL from text that curl already rendered.
fromRendered :: Text -> URL
fromRendered = fromLow . Low.URL

-- | The exact URL, password included.
render :: URL -> Text
render = Low.render . toLow

get :: Component -> URL -> Maybe Text
get c = Low.get c . toLow

set :: MonadThrow m => Component -> Text -> URL -> m URL
set c v = fmap fromLow . Low.set c v . toLow

-- | Resolves a reference against a base, the way curl follows a redirect.
relative :: MonadThrow m => Text -> URL -> m URL
relative r = fmap fromLow . Low.relative r . toLow

data ParseOption
  = DefaultScheme Text
  | GuessScheme
  | NonSupportedScheme
  | AllowSpace
  | Encode
  | Punycode
  | -- | Keeps @/../@ and @/./@ in the path. With @HTTP.pathAsIs@, a request
    -- sends them unchanged.
    PathAsIs
  deriving stock (Eq, Show)

-- | Scheme, host and port, with the scheme's default port filled in.
data Origin = Origin {scheme :: !Text, host :: !Text, port :: !Text}
  deriving stock (Eq, Ord, Show)

parse :: MonadThrow m => Text -> m URL
parse = parseWith []

parseWith :: MonadThrow m => [ParseOption] -> Text -> m URL
parseWith opts = either throwM pure . parseEither opts

parseEither :: [ParseOption] -> Text -> Either CurlError URL
parseEither opts t = unsafePerformIO . tryURL $ do
  let flags = foldr ((.|.) . optionFlag) 0 opts
      withDefault = case [s | DefaultScheme s <- opts] of
        s : _ | not (Text.any (== ':') (Text.takeWhile (/= '/') t)) -> s <> "://" <> t
        _ -> t
  withHandle $ \h -> do
    setPart h Low.CURLUPART_URL withDefault flags
    lowerHost h
    fromRendered <$> getPart h Low.CURLUPART_URL 0

-- | Lowercases an ASCII host, so URLs of one host compare equal.
lowerHost :: URLHandle -> IO ()
lowerHost h =
  getPartEither h Low.CURLUPART_HOST 0 >>= \case
    Right host
      | Text.all isAscii host
      , Text.toLower host /= host ->
          setPart h Low.CURLUPART_HOST (Text.toLower host) 0
    _ -> pure ()

optionFlag :: ParseOption -> CUInt
optionFlag = \case
  DefaultScheme _ -> 0
  GuessScheme -> fromIntegral Low.cURLU_GUESS_SCHEME
  NonSupportedScheme -> fromIntegral Low.cURLU_NON_SUPPORT_SCHEME
  AllowSpace -> fromIntegral Low.cURLU_ALLOW_SPACE
  Encode -> fromIntegral Low.cURLU_URLENCODE
  Punycode -> fromIntegral Low.cURLU_PUNYCODE
  PathAsIs -> fromIntegral Low.cURLU_PATH_AS_IS

origin :: URL -> Origin
origin u = u.origin

originOf :: Low.URL -> Origin
originOf l = unsafePerformIO . Low.withURL l $ \h -> do
  let part p = fromRight "" <$> getPartEither h p (fromIntegral Low.cURLU_DEFAULT_PORT)
  Origin
    <$> part Low.CURLUPART_SCHEME
    <*> (Text.toLower <$> part Low.CURLUPART_HOST)
    <*> part Low.CURLUPART_PORT

-- | Resolves a redirect's @Location@ against the URL that sent it. It uses the
-- flags of curl's own redirect handling, which accept a space and encode it.
redirectTo :: Bool -> Text -> URL -> Either CurlError URL
redirectTo asIs location (render -> t) = unsafePerformIO . tryURL . Low.withURL (Low.URL t) $ \h -> do
  let flags = Low.cURLU_URLENCODE .|. Low.cURLU_ALLOW_SPACE .|. (if asIs then Low.cURLU_PATH_AS_IS else 0)
  setPart h Low.CURLUPART_URL location (fromIntegral flags)
  fromRendered <$> getPart h Low.CURLUPART_URL 0

-- | Appends path segments, escaping a @/@ inside one.
appendPath :: [Text] -> URL -> URL
appendPath segs u@(render -> t) = unsafePerformIO . Low.withURL (Low.URL t) $ \h -> do
  path <- fromRight "/" <$> getPartEither h Low.CURLUPART_PATH 0
  let base = Text.dropWhileEnd (== '/') path
      path' = base <> foldMap (("/" <>) . escape . Text.encodeUtf8) segs
  if null segs
    then pure u
    else do
      setPart h Low.CURLUPART_PATH path' 0
      fromRendered <$> getPart h Low.CURLUPART_URL 0

addQuery :: [(Text, Text)] -> URL -> URL
addQuery kvs (render -> t) = unsafePerformIO . Low.withURL (Low.URL t) $ \h -> do
  let flags = fromIntegral (Low.cURLU_APPENDQUERY .|. Low.cURLU_URLENCODE)
  mapM_ (\(k, v) -> setPart h Low.CURLUPART_QUERY (k <> "=" <> v) flags) kvs
  fromRendered <$> getPart h Low.CURLUPART_URL 0
