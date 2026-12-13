{-# LANGUAGE AllowAmbiguousTypes #-}
{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.Elaborate
  ( elaborate
  , elaborateAfter
  , resolveFor
  , resolvedByProtocol
  , leaveOrigin
  , refine
  , unscopedSensitive
  , unscopedMessage
  ) where

import Control.Applicative ((<|>))
import Control.Exception (throwIO)
import Control.Monad (forM_, unless, when)
import Curl.Internal.Key hiding (URL)
import Curl.Internal.Key qualified as Key
import Curl.Internal.Options
import Curl.Internal.Options.Auth ()
import Curl.Internal.Options.HTTP
import Curl.Internal.Options.Mail (Envelope (..))
import Curl.Internal.Options.Network (Proxy (..))
import Curl.Internal.Options.Trace
import Curl.Internal.Options.WebSocket ()
import Curl.Internal.Protocol
import Curl.Internal.Secret (reveal)
import Curl.Internal.Settings
import Curl.Internal.Source
import Curl.Internal.Types
import Curl.Internal.Types.Auth qualified as Auth
import Curl.Internal.Types.HTTP
import Curl.Internal.URL
import Curl.Internal.Utils
import Data.ByteString qualified as BS
import Data.ByteString.Char8 qualified as BS8
import Data.Foldable (toList)
import Data.Map.Lazy qualified as LazyMap
import Data.Maybe (fromMaybe, isJust, mapMaybe)
import Data.Sequence qualified as Seq
import Data.Set (Set)
import Data.Set qualified as Set
import Data.Text (Text)
import Data.Text qualified as Text
import Data.Text.Encoding qualified as Text
import Data.Word (Word64)

-- | Turns a request, with its defaults already merged, into a plan.
elaborate :: forall p. IsProtocol p => Request p -> Either Error (Plan p)
elaborate req = do
  u <- requestURL req
  scoped <- scope (Just (protocolName p)) (Just (origin u)) (entries req)
  planFrom req u (resolve scoped)

-- | 'elaborate' for a request whose defaults 'resolveFor' already resolved.
-- The merged request must be those defaults followed by the request's own
-- settings.
elaborateAfter
  :: forall p. IsProtocol p => Resolved -> Request p -> Request p -> Either Error (Plan p)
elaborateAfter defaults merged own = do
  u <- requestURL merged
  scoped <- scope (Just (protocolName p)) (Just (origin u)) (entries own)
  planFrom merged u (resolveMore defaults scoped)

-- | The request after a redirect to another origin. A setting inside
-- 'forOrigin' is scoped again for the new origin. Other settings keep what
-- 'leavingOrigin' allows.
leaveOrigin :: Settings p -> Settings p
leaveOrigin (Settings es) = Settings (Seq.fromList (mapMaybe away (toList es)))
 where
  away e
    | any isOrigin e.conds = Just e
    | otherwise = case e.op of
        Set @opt v -> (\v' -> e{op = Set @opt v'}) <$> leavingOrigin @opt v
        SetRaw n _ | rawSensitive n && not (rawProxyBound n) -> Nothing
        _ -> Just e
  isOrigin = \case
    ForOrigin _ -> True
    _ -> False

-- | Scopes and resolves the settings outside any 'forOrigin'. It resolves for
-- the named protocol, or for every protocol that no setting names.
resolveFor :: Maybe Text -> [Entry] -> Either Error Resolved
resolveFor name es = resolve <$> scope name Nothing es

-- | Defaults resolved once per protocol name, for 'elaborateAfter'. 'Nothing'
-- if a setting is scoped to an origin, because only a request's URL decides the
-- origin. Every protocol that no setting names shares one resolution.
resolvedByProtocol :: [Entry] -> Maybe (Text -> Either Error Resolved)
resolvedByProtocol es
  | or [True | e <- es, ForOrigin _ <- e.conds] = Nothing
  | otherwise = Just (\name -> LazyMap.findWithDefault other name byName)
 where
  byName = LazyMap.fromList [(q, resolveFor (Just q) es) | e <- es, ForProtocol q <- e.conds]
  other = resolveFor Nothing es

planFrom :: forall p. IsProtocol p => Request p -> URL -> Resolved -> Either Error (Plan p)
planFrom req u given = do
  let http = isHTTPLike (protocol @p)
      upload' = lookupResolved Upload given
  when http (validate given)
  validateLines given
  verb <- if http then httpVerb (methodOf given) upload' else pure (otherVerb upload')
  let resolved = resolveMore given (entries (derived @p given))
      merged = [(k, m, redactWrites m (mergedWrites m)) | (k, m) <- resolvedEntries resolved]
  refuseReserved merged
  pure
    Plan
      { request = req
      , url = u
      , settings = resolved
      , writes =
          [optionAs "CURLOPT_URL" (shownURL u) textIn (render u)]
            <> concatMap (\(_, _, ws) -> ws) merged
            <> protocols (protocol @p) u given
            <> verb.writes
      , readFrom = verb.readFrom
      , mime = verb.mime
      }

-- | The plan with more settings after the request's own, for the steps below.
refine :: IsProtocol p => Settings p -> Plan p -> IO (Plan p)
refine s plan = either (throwIO . explain (Just plan.url)) pure (elaborate (plan.request <> s))

-- | Gets the URL. Refuses a URL inside a scope.
requestURL :: Request p -> Either Error URL
requestURL req
  | any (\e -> not (null e.conds) && setsURL e.op) (entries req) =
      Left (refusal "Curl.url" "URL cannot be scoped with forOrigin or forProtocol")
  | otherwise = maybe (Left (refusal "Curl.url" "URL was not set")) Right (urlOf req)
 where
  setsURL = \case
    Set @opt _ -> keyOf opt == keyOf Key.URL
    _ -> False

-- | Drops the settings for other protocols and origins. 'Nothing' matches no
-- scope. Refuses:
--
-- * An unscoped sensitive setting from the defaults.
-- * A setting inside two different origins, which would never apply.
scope :: Maybe Text -> Maybe Origin -> [Entry] -> Either Error [Entry]
scope name o es = do
  mapM_ oneOrigin es
  traverse keep (filter (all holds . (.conds)) es)
 where
  oneOrigin e = case [o' | ForOrigin o' <- e.conds] of
    o' : rest
      | any (/= o') rest -> Left (refusal (opName e.op) "setting is scoped to two different origins")
    _ -> Right ()
  holds = \case
    ForProtocol q -> Just q == name
    ForOrigin o' -> Just o' == o
  keep e
    | e.fromDefaults && unscoped e = Left (refusal (opName e.op) unscopedMessage)
    | otherwise = Right e{conds = []}

validate :: Resolved -> Either Error ()
validate given = do
  validateMethod (methodOf given)
  mapM_ validateTarget (lookupResolved HTTPRequestTarget given)

-- | Validates every value that becomes a header line, for any protocol.
validateLines :: Resolved -> Either Error ()
validateLines given = do
  mapM_ (validateEdit "HTTP.header") (headerEdits given <> subprotocols given <> contentType given)
  mapM_
    (validateValue "HTTP.userAgent" "user agent" . Text.encodeUtf8)
    (lookupResolved HTTPUserAgent given)
  mapM_
    (validateValue "Auth.bearer" "bearer token" . Text.encodeUtf8 . reveal)
    (lookupResolved AuthBearer given)
  -- curl sends these as protocol commands, one line each.
  mapM_
    (validateValue "customRequest" "custom request" . Text.encodeUtf8)
    (lookupResolved CustomRequest given)
  forM_ (lookupResolved MailEnvelope given) $ \e ->
    mapM_ (validateValue "Mail.envelope" "address" . Text.encodeUtf8) (e.from : e.to)
  forM_ (lookupResolved NetworkProxy given) $ \p ->
    mapM_ (validateHeader "Network.proxy") (headerList p.headers)
  forM_ (lookupResolved Upload given) $ \case
    UploadMIME parts -> mapM_ validatePart parts
    UploadSource _ _ -> pure ()
 where
  validatePart p = do
    validateValue "MIME.name" "part name" (Text.encodeUtf8 p.name)
    mapM_ (validateHeader "MIME.header") p.headers
    mapM_ (validateValue "MIME.contentType" "content type" . Text.encodeUtf8) p.contentType
    mapM_ (validateValue "MIME.filename" "file name" . Text.encodeUtf8) p.filename
    case p.content of
      MNested sub -> mapM_ validatePart sub
      _ -> pure ()

-- | Settings built from several others.
derived :: forall p. IsProtocol p => Resolved -> Settings p
derived given =
  mconcat
    [setting HTTPHeader hs | http, let hs = subprotocols given <> contentType given, not (null hs)]
    <> mconcat [setting AuthMethods ms | http, Just ms <- [authMethods given]]
    <> mconcat [setting MaxFileSize n | isJust (lookupResolved Collect given), Just n <- [bodyCap given]]
    <> mconcat
      [ setting TraceSink s{secretNames = names}
      | Just s <- [lookupResolved TraceSink given]
      , let names = secretHeaderNames (headerEdits given)
      , not (null names)
      ]
 where
  http = isHTTPLike (protocol @p)

subprotocols :: Resolved -> [HeaderEdit]
subprotocols given =
  [ SetHeader "Sec-WebSocket-Protocol" (Plain (BS.intercalate ", " (map Text.encodeUtf8 ps)))
  | Just ps <- [lookupResolved WebSocketSubprotocols given]
  , not (null ps)
  ]

-- | The upload's content type, unless a header sets one. A POST without a
-- content type removes curl's default form type.
contentType :: Resolved -> [HeaderEdit]
contentType given
  | any ((== "content-type") . editName) (headerEdits given) = []
  | otherwise = case (methodOf given, lookupResolved Upload given) of
      (_, Just (UploadSource (Just ct) _)) -> [SetHeader "Content-Type" (Plain ct)]
      (POST, Just (UploadSource Nothing _)) -> [RemoveHeader "Content-Type"]
      (POST, Nothing) -> [RemoveHeader "Content-Type"]
      _ -> []

-- | Adds the methods that a bearer token or AWS signing needs.
authMethods :: Resolved -> Maybe [Auth.Method]
authMethods given
  | null needed = Nothing
  | otherwise = Just (fromMaybe [] (lookupResolved AuthMethods given) <> needed)
 where
  needed =
    [Auth.Bearer | isJust (lookupResolved AuthBearer given)]
      <> [Auth.AWSSigV4 | isJust (lookupResolved AuthAWSSigV4 given)]

-- | The smaller of the in-memory cap and the file size cap.
bodyCap :: Resolved -> Maybe Word64
bodyCap given = case (lookupResolved MaxInMemory given, lookupResolved MaxFileSize given) of
  (Just a, Just b) -> Just (min a b)
  (a, b) -> a <|> b

-- | The schemes the transfer and its redirects may use.
protocols :: SProtocol p -> URL -> Resolved -> [Write]
protocols proto u given =
  [ option "CURLOPT_PROTOCOLS_STR" textIn (Text.intercalate "," (schemes proto))
  , option "CURLOPT_REDIR_PROTOCOLS_STR" textIn (Text.intercalate "," redirSchemes)
  ]
 where
  scheme = Text.toLower (origin u).scheme
  downgrade = isJust (lookupResolved HTTPRefuseDowngrade given) && scheme `elem` ["https", "wss"]
  redirSchemes = if downgrade then filter (`elem` ["https", "wss"]) (schemes proto) else schemes proto

refuseReserved :: [(KeyId, Merged, [Write])] -> Either Error ()
refuseReserved merged =
  sequence_ $
    [ Left
        ( refusal
            (keyText k)
            (Text.intercalate ", " w.names <> " is reserved for library internals")
        )
    | (k, _, ws) <- merged
    , w <- ws
    , any (`Set.member` reservedOptions) w.names
    ]
      <> [ Left (refusal n (n <> " is set from the request, so raw cannot set it"))
         | (_, MRaw n _, _) <- merged
         , n `Set.member` requestOptions
         ]

-- | Options that elaboration derives from the URL, the method and the upload.
-- The plan, retries and origin scoping rely on them.
requestOptions :: Set Text
requestOptions =
  Set.fromList
    [ "CURLOPT_URL"
    , "CURLOPT_PROTOCOLS_STR"
    , "CURLOPT_REDIR_PROTOCOLS_STR"
    , "CURLOPT_CUSTOMREQUEST"
    , "CURLOPT_NOBODY"
    , "CURLOPT_HTTPGET"
    , "CURLOPT_POST"
    , "CURLOPT_UPLOAD"
    , "CURLOPT_POSTFIELDS"
    , "CURLOPT_COPYPOSTFIELDS"
    , "CURLOPT_POSTFIELDSIZE"
    , "CURLOPT_POSTFIELDSIZE_LARGE"
    , "CURLOPT_INFILESIZE"
    , "CURLOPT_INFILESIZE_LARGE"
    , "CURLOPT_MIMEPOST"
    , -- Deprecated names of the same options.
      "CURLOPT_PUT"
    , "CURLOPT_PROTOCOLS"
    , "CURLOPT_REDIR_PROTOCOLS"
    ]

methodOf :: Resolved -> Method
methodOf = fromMaybe GET . lookupResolved HTTPMethod

headerEdits :: Resolved -> [HeaderEdit]
headerEdits = fromMaybe [] . lookupResolved HTTPHeader

unscopedSensitive :: Settings p -> [Text]
unscopedSensitive s = [opName e.op | e <- entries s, unscoped e]

unscoped :: Entry -> Bool
unscoped e = opSensitive e.op && not (opProxyBound e.op) && not (any isOrigin e.conds)
 where
  isOrigin = \case
    ForOrigin _ -> True
    _ -> False

unscopedMessage :: Text
unscopedMessage = "sensitive setting must be scoped with forOrigin in a runner's defaults"

opSensitive :: Op -> Bool
opSensitive = \case
  Set @key v -> sensitive @key v
  SetRaw n _ -> rawSensitive n
  Unset _ -> False

opProxyBound :: Op -> Bool
opProxyBound = \case
  Set @key v -> proxyBound @key v
  SetRaw n _ -> rawProxyBound n
  Unset _ -> False

opName :: Op -> Text
opName = \case
  Set @key _ -> keyText (keyOf key)
  SetRaw n _ -> n
  Unset _ -> "unset"

mergedWrites :: Merged -> [Write]
mergedWrites = \case
  MSet @key v -> writes @key v
  MRaw _ w -> [w]

validateMethod :: Method -> Either Error ()
validateMethod (Method m) =
  unless (isToken m) $
    Left (refusal "HTTP.method" ("method " <> Text.decodeUtf8Lenient m <> " is not a valid token"))

validateTarget :: Text -> Either Error ()
validateTarget t =
  when (Text.any (`elem` [' ', '\r', '\n', '\0']) t) $
    Left (refusal "HTTP.requestTarget" "request target contains a space, CR, LF or NUL")

validateEdit :: Text -> HeaderEdit -> Either Error ()
validateEdit name = \case
  SetHeader n v -> validateHeader name (n, valueBytes v)
  RemoveHeader n -> validateHeader name (n, "")

validateHeader :: Text -> (HeaderName, BS.ByteString) -> Either Error ()
validateHeader name (n, v) = do
  let shown = Text.decodeUtf8Lenient (headerNameBytes n)
  unless (isToken (headerNameBytes n)) $
    Left (refusal name ("header name " <> shown <> " is not a valid token"))
  validateValue name ("header value of " <> shown) v

validateValue :: Text -> Text -> BS.ByteString -> Either Error ()
validateValue name what v =
  when (BS8.any (`elem` ['\r', '\n', '\0']) v) $
    Left (refusal name (what <> " contains a CR, LF or NUL"))

data Verb = Verb {writes :: [Write], readFrom :: Maybe ReadFrom, mime :: Maybe [MIMEPart]}

httpVerb :: Method -> Maybe UploadContent -> Either Error Verb
httpVerb m@(Method name) up = case (m, up) of
  (HEAD, Just _) -> Left (refusal "HTTP.method" "HEAD request cannot have a body")
  (HEAD, Nothing) -> pure (plain [option "CURLOPT_NOBODY" long (1 :: Int)])
  (GET, Nothing) -> pure (plain [])
  (POST, Nothing) ->
    pure
      ( plain
          [option "CURLOPT_POSTFIELDSIZE_LARGE" offT (0 :: Int), option "CURLOPT_COPYPOSTFIELDS" bytesIn ""]
      )
  (_, Nothing) -> pure (plain [custom])
  (_, Just (UploadMIME parts)) -> pure (Verb [custom | m /= POST] Nothing (Just parts))
  (POST, Just (UploadSource _ src)) -> case inMemory src of
    Just bs ->
      pure
        ( plain
            [ option "CURLOPT_POSTFIELDSIZE_LARGE" offT (BS.length bs)
            , option "CURLOPT_POSTFIELDS" bytesInPlace bs
            ]
        )
    Nothing ->
      pure
        ( Verb
            [option "CURLOPT_POST" long (1 :: Int)]
            (Just (ReadFrom src (option "CURLOPT_POSTFIELDSIZE_LARGE" offT)))
            Nothing
        )
  (_, Just (UploadSource _ src)) -> pure (uploadVerb src [custom | m /= PUT])
 where
  custom = option "CURLOPT_CUSTOMREQUEST" bytesIn name

otherVerb :: Maybe UploadContent -> Verb
otherVerb = \case
  Nothing -> plain []
  Just (UploadMIME parts) -> Verb [] Nothing (Just parts)
  Just (UploadSource _ src) -> uploadVerb src []

plain :: [Write] -> Verb
plain ws = Verb ws Nothing Nothing

-- | An upload sized by @CURLOPT_INFILESIZE_LARGE@, with more writes after.
uploadVerb :: Source -> [Write] -> Verb
uploadVerb src ws =
  Verb
    (option "CURLOPT_UPLOAD" long (1 :: Int) : ws)
    (Just (ReadFrom src (option "CURLOPT_INFILESIZE_LARGE" offT)))
    Nothing
