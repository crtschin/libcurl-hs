-- | A runner that shares connections and caches across transfers.
module Curl.Session
  ( Config (..)
  , defaultConfig
  , with
  , MultiOption
  , raw
  , Stats (..)
  , stats
  ) where

import Control.Exception (bracket, bracket_, throwIO, try)
import Control.Monad (forM_)
import Curl.Internal.Driver
import Curl.Internal.Elaborate
import Curl.Internal.Run
import Curl.Internal.Settings hiding (raw)
import Curl.Internal.TLSSession
import Curl.Internal.Types
import Curl.Internal.Utils
import Curl.Library
import Curl.Low.Codes
import Curl.Low.Codes qualified as C
import Curl.Low.Multi hiding (stats)
import Curl.Low.Multi qualified as Multi
import Curl.Low.Share
import Data.Foldable (toList, traverse_)
import Data.Maybe (isJust)
import Data.Proxy (Proxy (..))
import Data.Text (Text)
import Data.Text qualified as Text
import Data.Text.Display (Display (..))
import Foreign.C (CLong)
import GHC.TypeLits (KnownSymbol, symbolVal)

data Config = Config
  { defaults :: Defaults
  , maxConnections :: Maybe Int
  , maxHostConnections :: Maybe Int
  , tlsSessions :: Maybe SessionStore
  -- ^ Loaded at start and saved at close.
  , rawOptions :: [MultiOption]
  -- ^ These override the other fields.
  }

defaultConfig :: Config
defaultConfig =
  Config
    { defaults = mempty
    , maxConnections = Nothing
    , maxHostConnections = Nothing
    , tlsSessions = Nothing
    , rawOptions = []
    }

data MultiOption = MultiOption Text Int (Multi -> IO ())

instance Display MultiOption where
  displayBuilder (MultiOption name v _) = displayBuilder name <> " " <> displayBuilder v

-- | Sets any long option of the session by its C name.
--
-- >>> display (Session.raw "CURLMOPT_MAX_HOST_CONNECTIONS" 4)
-- "CURLMOPT_MAX_HOST_CONNECTIONS 4"
raw
  :: forall name -> (KnownSymbol name, MultiSetOpt name (CLong -> IO CURLMcode)) => Int -> MultiOption
raw name v = MultiOption (Text.pack (symbolVal (Proxy @name))) v (\m -> setLong name m v)

-- | 'Nothing' for a runner that is not a session. Throws on a closed session.
stats :: Runner -> IO (Maybe Stats)
stats r = sequence r.stats

-- | Runs with a session, reusing connections.
--
-- >>> :{
-- both = Session.with Session.defaultConfig $ \s -> do
--   a <- fetch s (HTTP.get u)
--   b <- fetch s (HTTP.get v)
--   pure (a.body, b.body)
-- :}
--
-- >>> :t both
-- both :: IO (ByteString, ByteString)
--
-- Settings for every transfer go in 'defaults':
--
-- >>> :{
-- config = Session.defaultConfig
--   { Session.defaults =
--       forOrigin api (Auth.bearer token) <> HTTP.expectSuccess
--   }
-- :}
with :: Config -> (Runner -> IO a) -> IO a
with cfg k = do
  traverse_ throwIO (rejection cfg)
  withShare cfg.tlsSessions $ \share ->
    bracket (newDriver configure) closeAndRethrow $ \d ->
      bracket_ (traverse_ (loadSessions d) share) (traverse_ (saveSessions d) share) $
        k
          Runner
            { defaults = prepareDefaults cfg.defaults
            , run = runOn d (map (shareWrite . fst) (toList share))
            , stats = Just (exec d Multi.stats)
            }
 where
  configure m = do
    forM_ cfg.maxConnections $ \c -> setLong "CURLMOPT_MAX_TOTAL_CONNECTIONS" m c
    forM_ cfg.maxHostConnections $ \c -> setLong "CURLMOPT_MAX_HOST_CONNECTIONS" m c
    forM_ cfg.rawOptions $ \(MultiOption _ _ set) -> set m

rejection :: Config -> Maybe Error
rejection cfg
  | names@(_ : _) <- unscopedSensitive cfg.defaults =
      Just (refusal (Text.intercalate ", " names) unscopedMessage)
  | not (supports AsynchDNS) =
      Just
        ( simpleError
            C.CURLE_NOT_BUILT_IN
            "this curl resolves hostnames synchronously. Use fresh, or a curl with AsynchDNS"
        )
  | isJust cfg.tlsSessions
  , not (supports SSLSExport) =
      Just (simpleError C.CURLE_NOT_BUILT_IN "this curl cannot export TLS sessions (SSLS-EXPORT)")
  | otherwise = Nothing

withShare :: Maybe SessionStore -> (Maybe (Share, SessionStore) -> IO a) -> IO a
withShare Nothing k = k Nothing
withShare (Just store) k = bracket (newShare [ShareTLSSessions]) cleanupShare (\sh -> k (Just (sh, store)))

closeAndRethrow :: Driver -> IO ()
closeAndRethrow d = closeDriver d >> driverCrash d >>= traverse_ (throwIO . DriverCrashed)

loadSessions :: Driver -> (Share, SessionStore) -> IO ()
loadSessions d (sh, store) =
  store.load >>= traverse_ (\blob -> exec d (\_ -> importSessions sh (decodeSessions blob)))

-- | A crashed driver exports nothing. That must not overwrite the store.
saveSessions :: Driver -> (Share, SessionStore) -> IO ()
saveSessions d (sh, store) =
  try (exec d (\_ -> exportSessions sh)) >>= \case
    Left DriverCrashed{} -> pure ()
    Right sessions -> store.save (encodeSessions sessions)

shareWrite :: Share -> Write
shareWrite = optionAs "CURLOPT_SHARE" "<share>" shareIn

-- $setup
-- >>> import Data.Text.Display (display)
-- >>> :set -XOverloadedStrings -XOverloadedRecordDot -XDataKinds
-- >>> import Curl
-- >>> import Curl.HTTP qualified as HTTP
-- >>> import Curl.Test qualified as Test
-- >>> import Curl.URL qualified as URL
-- >>> u <- URL.parse "https://example.com"
-- >>> v <- URL.parse "https://example.com/other"
-- >>> let s = Test.stubHTTP mempty (\_ -> pure (Test.ok "hello"))
-- >>> import Curl.Auth qualified as Auth
-- >>> import Curl.Session qualified as Session
-- >>> import Data.ByteString (ByteString)
-- >>> api <- URL.parse "https://api.example.com"
-- >>> let token = "a-token"
