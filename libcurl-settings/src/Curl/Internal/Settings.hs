{-# LANGUAGE AllowAmbiguousTypes #-}
{-# LANGUAGE DefaultSignatures #-}
{-# LANGUAGE UndecidableInstances #-}
{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.Settings
  ( -- * Definitions
    KnownOption (..)
  , Write (..)
  , Ctx (..)

    -- * Requests, plans and layers
  , Request
  , Plan (..)
  , ReadFrom (..)
  , Ended (..)
  , Step
  , AnyStep (..)
  , Layer (..)
  , Slot (..)
  , layer
  , layers
  , layered
  , setting
  , unset
  , raw
  , DefaultFor
  , HsFor
  , unsetRaw
  , lookupResolved
  , resolveUnscoped
  , keyOf
  , keyText

    -- * Settings
  , Settings (..)
  , Defaults
  , Entry (..)
  , Op (..)
  , Cond (..)
  , KeyId (..)
  , forProtocol
  , forOrigin
  , markDefaults
  , retag
  , entries
  , rawSensitive
  , rawProxyBound

    -- * Resolution
  , Resolved
  , Merged (..)
  , resolve
  , resolveMore
  , resolvedEntries

    -- * Marshalling one option
  , OptionMarshal
  , option
  , optionAs
  , shownURL
  , redactWrites
  , callbackWrite
  , setOption
  , reservedOptions
  , callbackIn
  , asIs
  , long
  , offT
  , textIn
  , pathIn
  , bytesIn
  , bytesInPlace
  , slistIn
  , appendSlist
  , blobIn
  ) where

import Control.Exception (SomeException, throwIO)
import Curl.Internal.Protocol
import Curl.Internal.Response
import Curl.Internal.Source
import Curl.Internal.Types
import Curl.Internal.URL
import Curl.Internal.Utils
import Curl.Low.Codes qualified as C
import Curl.Low.Easy hiding (setOption)
import Curl.Low.Marshal
import Curl.Low.Marshal qualified as Low
import Data.Foldable (toList)
import Data.IntMap.Strict (IntMap)
import Data.IntMap.Strict qualified as IntMap
import Data.Kind (Type)
import Data.List (sortOn)
import Data.Map.Strict (Map)
import Data.Map.Strict qualified as Map
import Data.Proxy (Proxy (..))
import Data.Sequence (Seq)
import Data.Sequence qualified as Seq
import Data.Set (Set)
import Data.Set qualified as Set
import Data.Text (Text)
import Data.Text qualified as Text
import Data.Text.Display (Display (..), display)
import Data.Typeable (Typeable)
import Data.Word (Word64)
import GHC.TypeLits (KnownSymbol, symbolVal)
import Type.Reflection
  ( SomeTypeRep (..)
  , eqTypeRep
  , typeRep
  , (:~~:) (..)
  )

-- | A setting, keyed by a type marker.
class Typeable opt => KnownOption opt where
  type Value opt :: Type

  -- | Combines an earlier value with a later one. The later one wins by default.
  merge :: Value opt -> Value opt -> Value opt
  merge _ new = new

  -- | The curl options that this setting sets.
  writes :: Value opt -> [Write]
  writes _ = []

  -- | The value as the settings' 'Display' and @Test.entries@ print it.
  describe :: Value opt -> Text
  default describe :: Show (Value opt) => Value opt -> Text
  describe = Text.pack . show

  -- | Whether the value contains a secret, such as a password or token. Shown
  -- settings hide these values.
  --
  -- Defaults apply to every host. So a runner's defaults refuse a sensitive
  -- value outside 'forOrigin', unless it is 'proxyBound'.
  sensitive :: Value opt -> Bool
  sensitive _ = False

  -- | Whether the secrets of a sensitive value go only to the proxy. The proxy
  -- is the same for every origin.
  proxyBound :: Value opt -> Bool
  proxyBound _ = False

  -- | What a request keeps of the value when a redirect leaves its origin. By
  -- default, it keeps nothing of a secret, as curl does with credentials.
  leavingOrigin :: Value opt -> Maybe (Value opt)
  leavingOrigin v
    | sensitive @opt v && not (proxyBound @opt v) = Nothing
    | otherwise = Just v

  -- | A policy that wraps the transfer, such as retries, timeouts or hooks.
  around :: Value opt -> [Layer]
  around _ = []

-- | Curl options that a setting sets on the handle.
data Write = Write {names :: [Text], shown :: Text, apply :: Ctx -> Handle -> IO ()}

-- | The runtime context of a setting.
data Ctx = Ctx
  { arena :: Arena
  -- ^ Frees objects together with the transfer's handle.
  , afterCleanup :: IO () -> IO ()
  -- ^ Runs an action on the driver thread once curl has cleaned the handle up.
  , failed :: SomeException -> IO ()
  -- ^ Records a callback's exception, which the transfer rethrows when it ends.
  , restricted :: Bool
  -- ^ Refuses 'reservedOptions', which only the library's own writes may set.
  , declared :: [Text]
  -- ^ The options that the setting declared. The setting may set only these.
  }

type Request p = Settings p

-- | A request after elaboration.
data Plan (p :: Protocol) = Plan
  { request :: Request p
  , url :: URL
  , settings :: Resolved
  -- ^ One value per key, after merging and scoping.
  , writes :: [Write]
  , readFrom :: Maybe ReadFrom
  , mime :: Maybe [MIMEPart]
  -- ^ The runner builds the MIME tree, with a feeder for each streamed part.
  }

-- | An upload that curl reads through the read callback.
data ReadFrom = ReadFrom
  { source :: Source
  , sizeAs :: Word64 -> Write
  -- ^ Announces the size. For a file, the runner reads the size only when the
  -- transfer starts.
  }

data Ended (p :: Protocol) = Ended {response :: Response p (), outcome :: Outcome}

-- | One transfer of a plan.
type Step p a = Plan p -> (Streaming p -> IO a) -> IO (a, Ended p)

-- | Code around a transfer. A layer receives the step below it and the
-- reader's continuation. The reply reaches the innermost layer first.
data Layer = Layer {slot :: Slot, wrap :: forall p a. IsProtocol p => AnyStep p -> Step p a}

-- | Where a layer sits, outermost first. Layers in one slot keep their order.
data Slot
  = -- | Hooks see the final outcome, after every retry.
    AtHooks
  | -- | The deadline bounds all attempts together.
    AtDeadline
  | AtExpectSuccess
  | AtReconnect
  | -- | Inside 'AtExpectSuccess', so a failing status reaches retry first.
    AtRetry
  | -- | Inside 'AtRetry' and 'AtExpectSuccess', so a refused range starts
    -- over before either sees it.
    AtResume
  | -- | Runs each redirect hop as a separate transfer. It sits inside retry and
    -- resume, and outside the cookie layer that passes cookies between hops.
    AtRedirect
  | AtCookies
  | AtProgress
  deriving stock (Eq, Ord, Show)

-- | Lets a layer run the step below with its own result type, such as the
-- retry layer's request for another attempt.
newtype AnyStep p = AnyStep (forall b. Step p b)

layer :: Slot -> (forall p a. IsProtocol p => Step p a -> Step p a) -> Layer
layer n f = Layer n (\(AnyStep s) -> f s)

layered :: Resolved -> [Text]
layered s = [keyText k | (k, MSet @opt v) <- resolvedEntries s, not (null (around @opt v))]

layers :: Resolved -> [Layer]
layers s = sortOn (.slot) $ concat [around @opt v | (_, MSet @opt v) <- resolvedEntries s]

data KeyId = Curated SomeTypeRep | Raw Text
  deriving stock (Eq, Ord, Show)

data Cond = ForProtocol Text | ForOrigin Origin
  deriving stock (Eq, Show)

data Op where
  Set :: forall opt. KnownOption opt => Value opt -> Op
  SetRaw :: Text -> Write -> Op
  Unset :: KeyId -> Op

data Entry = Entry {conds :: [Cond], fromDefaults :: Bool, op :: Op}

-- | Settings for transfers of protocol @p@.
newtype Settings (p :: Protocol) = Settings (Seq Entry)
  deriving newtype (Monoid, Semigroup)

-- | Settings for every transfer.
--
-- === Common type errors
--
-- A value of type @Settings HTTP@ does not fit in the defaults:
--
-- >>> let accept = HTTP.header "Accept" "text/html" :: Settings HTTP
-- >>> Session.defaultConfig{Session.defaults = accept}
-- ...
-- ...Couldn't match type ...HTTP... with ...AnyProtocol...
-- ...
--
-- Give it a constraint in place of the protocol, such as
-- @HTTPLike p => Settings p@. Or scope it with @forProtocol HTTP accept@.
--
-- A setting of another protocol names both protocols:
--
-- >>> HTTP.get u <> FTP.createMissingDirs
-- ...
-- ...FTP settings do not apply to HTTP...
-- ...
type Defaults = Settings AnyProtocol

-- | Redacts secrets, as in @Settings [Timeout 5s, AuthBearer <redacted>]@.
instance Display (Settings p) where
  displayBuilder (Settings es) =
    "Settings [" <> displayBuilder (Text.intercalate ", " (map showEntry (toList es))) <> "]"

entries :: Settings p -> [Entry]
entries (Settings es) = toList es

showEntry :: Entry -> Text
showEntry e = foldr scoped (showOp e.op) e.conds
 where
  scoped (ForProtocol p) t = "forProtocol " <> p <> " (" <> t <> ")"
  scoped (ForOrigin o) t = "forOrigin " <> Text.pack (show o) <> " (" <> t <> ")"

showOp :: Op -> Text
showOp = \case
  Set @key v -> keyText (keyOf key) <> " " <> shown v
   where
    shown x = if sensitive @key x then "<redacted>" else describe @key x
  SetRaw n w -> n <> " " <> if rawSensitive n then "<redacted>" else w.shown
  Unset k -> "unset " <> keyText k

-- | The 'rawSensitive' options whose secrets go only to the proxy.
rawProxyBound :: Text -> Bool
rawProxyBound n = "CURLOPT_PROXY" `Text.isPrefixOf` n || n == "CURLOPT_PRE_PROXY"

-- | Options that contain a secret, or that send a secret beyond its origin.
-- When set through 'raw', they count as sensitive.
rawSensitive :: Text -> Bool
rawSensitive n =
  n
    `Set.member` Set.fromList
      [ "CURLOPT_USERPWD"
      , "CURLOPT_PASSWORD"
      , "CURLOPT_PROXYUSERPWD"
      , "CURLOPT_PROXYPASSWORD"
      , "CURLOPT_XOAUTH2_BEARER"
      , "CURLOPT_COOKIE"
      , "CURLOPT_KEYPASSWD"
      , "CURLOPT_PROXY_KEYPASSWD"
      , "CURLOPT_SSLCERT"
      , "CURLOPT_SSLCERT_BLOB"
      , "CURLOPT_SSLKEY"
      , "CURLOPT_PROXY_SSLCERT"
      , "CURLOPT_PROXY_SSLCERT_BLOB"
      , "CURLOPT_PROXY_SSLKEY"
      , "CURLOPT_AWS_SIGV4"
      , "CURLOPT_COOKIELIST"
      , -- A proxy URL can hold credentials.
        "CURLOPT_PROXY"
      , "CURLOPT_PRE_PROXY"
      , "CURLOPT_TLSAUTH_PASSWORD"
      , "CURLOPT_PROXY_TLSAUTH_PASSWORD"
      , "CURLOPT_SSLKEY_BLOB"
      , "CURLOPT_PROXY_SSLKEY_BLOB"
      , "CURLOPT_HTTPHEADER"
      , "CURLOPT_PROXYHEADER"
      ]

keyText :: KeyId -> Text
keyText = \case
  Curated r -> Text.pack (show r)
  Raw t -> t

keyOf :: forall opt -> KnownOption opt => KeyId
keyOf opt = Curated (SomeTypeRep (typeRep @opt))

nameOf :: forall name -> KnownSymbol name => Text
nameOf name = Text.pack (symbolVal (Proxy @name))

single :: Op -> Settings p
single o = Settings (Seq.singleton (Entry [] False o))

setting :: forall opt -> forall p. KnownOption opt => Value opt -> Settings p
setting opt v = single (Set @opt v)

-- | Removes a set setting, including one from the runner's defaults.
-- @unset Key.HTTPHeader@ removes every header that @HTTP.header@ added.
unset :: forall opt -> forall p. KnownOption opt => Settings p
unset opt = single (Unset (keyOf opt))

-- | Sets any option by its C name. The protocol is not checked.
--
-- >>> display (raw "CURLOPT_TCP_KEEPIDLE" 30 :: Settings HTTP)
-- "Settings [CURLOPT_TCP_KEEPIDLE 30]"
raw
  :: forall c p
   . forall name
  ->(DefaultFor c, EasySetOpt name (c -> IO C.CURLcode), KnownSymbol name, Show (HsFor c))
  => HsFor c
  -> Settings p
raw name v = single (SetRaw (nameOf name) (option name (defaultFor @c) v))

-- | Removes a 'raw' option by its C name.
unsetRaw
  :: forall name -> forall c p. (EasySetOpt name (c -> IO C.CURLcode), KnownSymbol name) => Settings p
unsetRaw name = single (Unset (Raw (nameOf name)))

-- | Scopes settings to transfers of one protocol.
forProtocol :: forall p -> IsProtocol p => Settings p -> Defaults
forProtocol p = addCond (ForProtocol (protocolName p))

-- | Scopes settings to transfers to the URL's scheme, host and port. The path
-- is ignored. Each hop of a redirect checks the scope again.
forOrigin :: URL -> Settings p -> Settings p
forOrigin u = addCond (ForOrigin (origin u))

addCond :: Cond -> Settings p -> Settings q
addCond c (Settings es) = Settings (fmap (\e -> e{conds = c : e.conds}) es)

markDefaults :: Settings p -> Settings p
markDefaults (Settings es) = Settings (fmap (\e -> e{fromDefaults = True}) es)

retag :: Settings p -> Settings q
retag (Settings es) = Settings es

data Merged where
  MSet :: forall opt. KnownOption opt => Value opt -> Merged
  MRaw :: Text -> Write -> Merged

-- | One merged value per key.
data Resolved = Resolved
  { indexOf :: Map KeyId Int
  , byIndex :: IntMap (KeyId, Merged)
  -- ^ Keyed by when each key was last set. This key orders the entries.
  , next :: Int
  }

resolve :: [Entry] -> Resolved
resolve = resolveMore (Resolved Map.empty IntMap.empty 0)

-- | Resolves entries that come after the ones already resolved.
resolveMore :: Resolved -> [Entry] -> Resolved
resolveMore = foldl' step
 where
  step r e = case e.op of
    Unset k -> without k r
    SetRaw n w -> with (Raw n) (MRaw n w) r
    Set @opt v ->
      let k = keyOf opt
       in with k (maybe (MSet @opt v) (combineWith opt v) (lookupMerged k r)) r
  with k m r =
    let r' = without k r
     in r'
          { indexOf = Map.insert k r.next r'.indexOf
          , byIndex = IntMap.insert r.next (k, m) r'.byIndex
          , next = r.next + 1
          }
  without k r = case Map.lookup k r.indexOf of
    Nothing -> r
    Just i -> r{indexOf = Map.delete k r.indexOf, byIndex = IntMap.delete i r.byIndex}

lookupMerged :: KeyId -> Resolved -> Maybe Merged
lookupMerged k r = snd <$> (Map.lookup k r.indexOf >>= (`IntMap.lookup` r.byIndex))

combineWith :: forall opt -> KnownOption opt => Value opt -> Merged -> Merged
combineWith opt new = \case
  MSet @other old
    | Just HRefl <- eqTypeRep (typeRep @opt) (typeRep @other) ->
        MSet @opt (merge @opt old new)
  _ -> MSet @opt new

resolvedEntries :: Resolved -> [(KeyId, Merged)]
resolvedEntries r = IntMap.elems r.byIndex

lookupResolved :: forall opt -> KnownOption opt => Resolved -> Maybe (Value opt)
lookupResolved opt r = case lookupMerged (keyOf opt) r of
  Just (MSet @other v) | Just HRefl <- eqTypeRep (typeRep @opt) (typeRep @other) -> Just v
  _ -> Nothing

-- | Merges the settings that apply to every origin.
resolveUnscoped :: Settings p -> Resolved
resolveUnscoped s = resolve [e | e <- entries s, null e.conds]

option
  :: forall name
  ->forall c a
   . (EasySetOpt name (c -> IO C.CURLcode), KnownSymbol name, Show a)
  => OptionMarshal a c
  -> a
  -> Write
option name m a = optionAs name (Text.pack (show a)) m a

-- | 'option' with a custom display text for 'Curl.Test.plan'. Use it for a
-- bitmask or an enum whose number says little.
optionAs
  :: forall name
  ->forall c a
   . (EasySetOpt name (c -> IO C.CURLcode), KnownSymbol name)
  => Text
  -> OptionMarshal a c
  -> a
  -> Write
optionAs name shown m a = Write [nameOf name] shown (setOption name m a)

-- | A URL as 'optionAs' shows it, with its password hidden.
shownURL :: URL -> Text
shownURL u = Text.pack (show (display u))

-- | Hides the values that contain a setting's secret. These are the values of
-- its 'rawSensitive' options, or of every option if it has none.
redactWrites :: Merged -> [Write] -> [Write]
redactWrites m ws
  | not secret = ws
  | any carries ws = [if carries w then hide w else w | w <- ws]
  | otherwise = map hide ws
 where
  secret = case m of
    MSet @opt v -> sensitive @opt v
    MRaw n _ -> rawSensitive n
  carries w = any rawSensitive w.names
  hide w = w{shown = "<redacted>"}

-- | 'optionAs' for a value made per transfer, like a callback that reports to
-- 'failed'.
callbackWrite
  :: forall name
  ->forall c a
   . (EasySetOpt name (c -> IO C.CURLcode), KnownSymbol name)
  => Text
  -> OptionMarshal a c
  -> (Ctx -> Handle -> IO a)
  -> Write
callbackWrite name shown m make = Write [nameOf name] shown $ \ctx h -> make ctx h >>= \a -> setOption name m a ctx h

-- | Sets one curl option. Refuses reserved and undeclared options.
setOption
  :: forall name
  ->forall c a
   . (EasySetOpt name (c -> IO C.CURLcode), KnownSymbol name)
  => OptionMarshal a c
  -> a
  -> Ctx
  -> Handle
  -> IO ()
setOption name m a ctx h
  | ctx.restricted && nameOf name `Set.member` reservedOptions =
      throwIO (refusal (nameOf name) "option is reserved for library internals")
  | nameOf name `notElem` ctx.declared =
      throwIO (refusal (nameOf name) "option was not pre-declared as an allowed option")
  | otherwise = Low.setOptionIn name m a ctx.arena h

-- | The library sets these options itself, so a user must not override them.
-- The list includes the @*DATA@ option of each callback, because the library
-- does not use userdata pointers.
reservedOptions :: Set Text
reservedOptions =
  Set.fromList
    [ "CURLOPT_WRITEFUNCTION"
    , "CURLOPT_WRITEDATA"
    , "CURLOPT_READFUNCTION"
    , "CURLOPT_READDATA"
    , "CURLOPT_SEEKFUNCTION"
    , "CURLOPT_SEEKDATA"
    , "CURLOPT_HEADERFUNCTION"
    , "CURLOPT_HEADERDATA"
    , "CURLOPT_TRAILERFUNCTION"
    , "CURLOPT_TRAILERDATA"
    , "CURLOPT_INTERLEAVEFUNCTION"
    , "CURLOPT_INTERLEAVEDATA"
    , "CURLOPT_XFERINFOFUNCTION"
    , "CURLOPT_XFERINFODATA"
    , "CURLOPT_PRIVATE"
    , "CURLOPT_ERRORBUFFER"
    , -- curl's redirect handling would send secrets on to another origin. The
      -- library follows redirects itself, one transfer per hop, and drops them.
      "CURLOPT_FOLLOWLOCATION"
    , "CURLOPT_MAXREDIRS"
    , "CURLOPT_POSTREDIR"
    , "CURLOPT_UNRESTRICTED_AUTH"
    ]

-- $setup
-- >>> import Data.Text.Display (display)
-- >>> :set -XOverloadedStrings -XDataKinds
-- >>> import Curl.FTP qualified as FTP
-- >>> import Curl.HTTP qualified as HTTP
-- >>> import Curl.Session qualified as Session
-- >>> import Curl.URL qualified as URL
-- >>> u <- URL.parse "https://example.com"
-- >>> import Curl
