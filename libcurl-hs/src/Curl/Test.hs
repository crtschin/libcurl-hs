{-# LANGUAGE AllowAmbiguousTypes #-}

-- | Runners for tests. Defaults, validation, retries and hooks still apply.
module Curl.Test
  ( -- * Stubs
    stub
  , Handler
  , handler
  , stubHTTP
  , script
  , Reply (..)
  , blank
  , reply
  , ok
  , failWith

    -- * Inspecting a request
  , entries
  , plan
  , method
  , headers
  , body
  , setting

    -- * Recording
  , recording
  , SomeRequest (..)
  ) where

import Control.Exception (bracket, throwIO)
import Curl.Internal.Elaborate
import Curl.Internal.Key (HTTPKey (..), Key (Upload))
import Curl.Internal.Meta.HTTP qualified as HTTP
import Curl.Internal.Options.HTTP (applyHeaderEdits)
import Curl.Internal.Protocol
import Curl.Internal.Run
import Curl.Internal.Settings hiding (entries, setting)
import Curl.Internal.Source (UploadContent (..), openSource)
import Curl.Internal.Types
import Curl.Internal.Types.Auth qualified as Auth
import Curl.Internal.Types.HTTP
import Curl.Internal.URL (URL)
import Curl.Internal.Utils
import Curl.Low.Codes qualified as C
import Data.ByteString (ByteString)
import Data.ByteString qualified as BS
import Data.ByteString.Lazy qualified as LBS
import Data.IORef
import Data.Maybe (fromMaybe)
import Data.Text (Text)
import Data.Text qualified as Text
import Type.Reflection (eqTypeRep, typeRep, (:~~:) (..))

data Reply p = Reply
  { code :: ReplyCode p
  , meta :: Meta p
  , body :: LBS.ByteString
  }

-- | Answers the transfers of one protocol.
data Handler = forall p. IsProtocol p => Handler (Request p -> IO (Reply p))

handler :: IsProtocol p => (Request p -> IO (Reply p)) -> Handler
handler = Handler

-- | Answers each transfer from the first handler for its protocol.
stub :: Defaults -> [Handler] -> Runner
stub d hs =
  Runner
    { defaults = prepareDefaults d
    , run = \p k -> answer hs p.request >>= streamReply p.url >>= k
    , stats = Nothing
    }
 where
  answer :: forall p. IsProtocol p => [Handler] -> Request p -> IO (Reply p)
  answer [] _ = throwIO (simpleError C.CURLE_UNSUPPORTED_PROTOCOL "no stub handler takes this protocol")
  answer (Handler @q f : rest) req = case eqTypeRep (typeRep @p) (typeRep @q) of
    Just HRefl -> f req
    Nothing -> answer rest req

stubHTTP :: Defaults -> (Request HTTP -> IO (Reply HTTP)) -> Runner
stubHTTP d f = stub d [handler f]

-- | Answers each transfer with the next reply.
--
-- >>> s <- Test.script mempty [Left (Test.failWith CURLE_COULDNT_CONNECT), Right (Test.ok "[]")]
-- >>> (r, sent) <- Test.recording s
-- >>> resp <- fetch r (HTTP.get u <> Retry.retry Retry.defaultConfig{Retry.policy = constantDelay 0})
-- >>> resp.body
-- "[]"
-- >>> length <$> sent
-- 2
script :: Defaults -> [Either Error (Reply HTTP)] -> IO Runner
script d replies = do
  ref <- newIORef replies
  pure . stubHTTP d $ \_ ->
    popIORef ref >>= \case
      Nothing -> throwIO (simpleError C.CURLE_GOT_NOTHING "the script has no reply left")
      Just (Left e) -> throwIO e
      Just (Right r) -> pure r

streamReply :: URL -> Reply p -> IO (Streaming p)
streamReply u r = do
  chunks <- newIORef (filter (not . BS.null) (LBS.toChunks r.body))
  let next = fromMaybe BS.empty <$> popIORef chunks
      size = fromIntegral (LBS.length r.body)
  pure
    Streaming
      { code = r.code
      , meta = r.meta
      , body = next
      , stop = pure ()
      , finish = pure (Response u r.code r.meta () emptyInfo [])
      , transfer =
          Transfer{onHandle = \_ -> pure Nothing, progress = pure (Progress size (Just size) 0 Nothing)}
      }

-- | A reply for any protocol whose meta is empty.
blank
  :: forall p. (IsProtocol p, Meta p ~ (), ReplyCode p ~ Int) => Int -> LBS.ByteString -> Reply p
blank c b = Reply{code = c, meta = (), body = b}

reply :: Status -> [(HeaderName, ByteString)] -> LBS.ByteString -> Reply HTTP
reply s hs b =
  Reply
    { code = s
    , meta =
        HTTP.Meta
          { version = Just HTTP1_1
          , headers = fromHeaderList hs
          , trailers = mempty
          , redirects = []
          , retryAfter = Nothing
          , unmet = False
          , auth = Auth.Info [] [] [] []
          , proxyConnectCode = Nothing
          , referer = Nothing
          , cookies = mempty
          }
    , body = b
    }

-- | A 200 with no headers.
ok :: LBS.ByteString -> Reply HTTP
ok = reply OK []

failWith :: Code -> Error
failWith c = simpleError c (Text.pack (show c))

-- | Lists the merged settings by qualified name.
entries :: Request p -> [(Text, Text)]
entries req =
  [ case m of
      MSet @opt v -> (keyText key, describe @opt v)
      MRaw _ w -> (keyText key, w.shown)
  | (key, m) <- resolvedEntries (resolveUnscoped req)
  ]

-- | Lists the curl options that a request sets, with secrets hidden. Returns
-- the 'Error' for a refused request.
plan :: IsProtocol p => Request p -> Either Error [(Text, Text)]
plan req = (\p -> [(Text.intercalate ", " w.names, w.shown) | w <- p.writes]) <$> elaborate req

-- | Falls back to the unscoped settings for a request that 'plan' refuses.
resolved :: IsProtocol p => Request p -> Resolved
resolved req = either (const (resolveUnscoped req)) (.settings) (elaborate req)

-- | The method the request sends, as a stub's handler sees it.
--
-- >>> Test.method (HTTP.post u <> HTTP.form [("q", "x")])
-- Method "POST"
method :: Request HTTP -> Method
method = fromMaybe GET . lookupResolved HTTPMethod . resolved

-- | The headers the request sets, secrets included, and the content type of
-- its upload.
--
-- >>> Test.headers (HTTP.post u <> HTTP.header "Accept" "text/html" <> HTTP.body HTTP.textPlain "hi")
-- [("Accept","text/html"),("Content-Type","text/plain")]
headers :: Request HTTP -> [(HeaderName, ByteString)]
headers req =
  [(n, v) | (n, Just v) <- applyHeaderEdits (fromMaybe [] (lookupResolved HTTPHeader (resolved req)))]

-- | Reads the upload. 'Nothing' for a request without an upload or with a
-- multipart one.
--
-- >>> Test.body (HTTP.post u <> HTTP.form [("q", "a b")])
-- Just "q=a%20b"
body :: IsProtocol p => Request p -> IO (Maybe LBS.ByteString)
body req = case lookupResolved Upload (resolved req) of
  Just (UploadSource _ src) -> Just <$> bracket (openSource src) snd (readAll maxBound . fst)
  _ -> pure Nothing

-- | The value of a setting by its key from "Curl.Key".
--
-- >>> Test.setting Key.Timeout (HTTP.get u <> timeout 5)
-- Just 5s
setting :: forall key -> forall p. (IsProtocol p, KnownOption key) => Request p -> Maybe (Value key)
setting key = lookupResolved key . resolved

data SomeRequest = forall p. IsProtocol p => SomeRequest (Request p)

-- | Records each request after merging defaults.
recording :: Runner -> IO (Runner, IO [SomeRequest])
recording r = do
  ref <- newIORef []
  let r' =
        Runner
          { defaults = r.defaults
          , run = \p k -> modifyIORef' ref (SomeRequest p.request :) >> runOnce r p k
          , stats = r.stats
          }
  pure (r', reverse <$> readIORef ref)

-- $setup
-- >>> :set -XOverloadedStrings -XOverloadedRecordDot -XDataKinds
-- >>> import Curl
-- >>> import Curl.HTTP qualified as HTTP
-- >>> import Curl.Test qualified as Test
-- >>> import Curl.URL qualified as URL
-- >>> import Curl.Key qualified as Key
-- >>> u <- URL.parse "https://example.com"
-- >>> v <- URL.parse "https://example.com/other"
-- >>> let s = Test.stubHTTP mempty (\_ -> pure (Test.ok "hello"))
-- >>> import Curl.Code
-- >>> import Curl.Retry qualified as Retry
-- >>> import Control.Retry (constantDelay)
