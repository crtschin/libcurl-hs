{-# LANGUAGE AllowAmbiguousTypes #-}
{-# LANGUAGE RecordWildCards #-}
{-# OPTIONS_GHC -Wno-orphans #-}
{-# OPTIONS_HADDOCK hide #-}

-- | Follows redirects with one transfer per hop. Each hop elaborates the
-- request again, so a setting scoped to an origin stays with that origin.
module Curl.Internal.Options.Redirect
  ( RedirectMethod (..)
  , followRedirects
  , Redirects (..)
  , defaultRedirects
  , Chain (..)
  , chainFrom
  , nextHop
  , spanHops
  , spanning
  ) where

import Control.Exception (SomeException, throwIO, toException)
import Control.Monad (mfilter, unless, when)
import Curl.Internal.Elaborate (elaborate, leaveOrigin)
import Curl.Internal.Key hiding (URL)
import Curl.Internal.Meta.HTTP qualified as HTTP
import Curl.Internal.Options (url)
import Curl.Internal.Options.Auth ()
import Curl.Internal.Options.Cookie ()
import Curl.Internal.Options.HTTP ()
import Curl.Internal.Protocol
import Curl.Internal.Response
import Curl.Internal.Settings
import Curl.Internal.Source
import Curl.Internal.Types
import Curl.Internal.Types.Cookie (Jar)
import Curl.Internal.Types.HTTP
import Curl.Internal.URL (origin)
import Curl.Internal.URL qualified as URL
import Curl.Low.Codes qualified as C
import Data.ByteString qualified as BS
import Data.ByteString.Char8 qualified as BS8
import Data.Maybe (fromMaybe, isJust, isNothing)
import Data.Text (Text)
import Data.Text qualified as Text
import Data.Text.Encoding qualified as Text

import GHC.Generics (Generic)

-- | The method of the request after a redirect. It applies when curl sends the
-- request's method as a custom method, such as DELETE or a GET with a body.
data RedirectMethod
  = -- | Sends the custom method on every request. Drops the body once a status
    -- switches the request to GET.
    KeepMethod
  | -- | Switches to GET on a 303, and a POST to GET on a 301 or 302.
    ObeyStatus
  | -- | Sends a custom method on the first request only.
    FirstOnly
  deriving stock (Eq, Generic, Show)

-- | How to follow redirects.
data Redirects = Redirects
  { limit :: Int
  -- ^ The maximum number of redirects to follow. A negative limit follows any
  -- number.
  , keepPost :: [Status]
  -- ^ The statuses on which a POST stays a POST.
  , redirectMethod :: RedirectMethod
  }
  deriving stock (Eq, Generic, Show)

-- | The baseline redirect policy. It follows up to 10 redirects, with the
-- method that the status asks for.
defaultRedirects :: Redirects
defaultRedirects = Redirects{limit = 10, keepPost = [], redirectMethod = ObeyStatus}

instance KnownOption HTTPFollowRedirects where
  type Value HTTPFollowRedirects = Redirects
  around v = [Layer AtRedirect (following v)]

-- | Follows redirects with this policy. For example:
-- @HTTP.followRedirects HTTP.defaultRedirects{HTTP.limit = 3}@.
followRedirects :: HTTPOnly p => Redirects -> Settings p
followRedirects = setting HTTPFollowRedirects

following :: forall p a. IsProtocol p => Redirects -> AnyStep p -> Step p a
following cfg (AnyStep step) plan k = case protocol @p of
  SHTTP -> followHTTP cfg step plan k
  _ -> step plan k

-- | A redirect chain so far. The @changes@ are what the hops changed in the
-- method, the body and the cookies.
data Chain = Chain {initial :: Plan HTTP, changes :: Request HTTP, hops :: Int}

chainFrom :: Plan HTTP -> Chain
chainFrom p = Chain p mempty 0

-- | Builds the request of the next hop after the plan's reply. The other
-- arguments describe that reply:
--
-- * Its status.
-- * The target that curl resolved from @Location@.
-- * The cookie jar after the reply.
--
-- Fails with a 'CurlError' if the target does not parse. Fails with an 'Error'
-- for any other problem.
nextHop
  :: Redirects
  -> Chain
  -> Plan HTTP
  -> Status
  -> Text
  -> Jar
  -> Either SomeException (Chain, URL.URL, Request HTTP)
nextHop Redirects{limit, keepPost, redirectMethod = mode} chain plan status target jar = do
  -- curl reports CURLINFO_REDIRECT_URL unencoded. To follow it, curl resolves
  -- it again with these flags.
  t <-
    either
      (Left . toException)
      Right
      (URL.redirectTo (isJust (lookupResolved HTTPPathAsIs plan.settings)) target plan.url)
  either (Left . toException . explain (Just plan.url)) Right $ do
    when (limit >= 0 && chain.hops >= limit) $
      Left
        ( simpleError
            C.CURLE_TOO_MANY_REDIRECTS
            ("Maximum (" <> Text.pack (show limit) <> ") redirects followed")
        )
    when
      ( isJust (lookupResolved HTTPRefuseDowngrade first.settings)
          && (origin first.url).scheme == "https"
          && (origin t).scheme /= "https"
      )
      $ Left (simpleError C.CURLE_UNSUPPORTED_PROTOCOL "a redirect from https to http is refused")
    changes <- (chain.changes <>) <$> hopChanges mode keepPost status jar plan
    let leaving = origin t /= origin first.url && isNothing (lookupResolved AuthUnrestricted first.settings)
        request = (if leaving then leaveOrigin first.request else first.request) <> changes <> url t
    pure (Chain first changes (chain.hops + 1), t, request)
 where
  first = chain.initial

-- | curl's rules for the method after a redirect:
--
-- * curl sends every request as GET, POST or PUT. A custom method only renames
--   the request.
-- * A status switches the underlying request to GET. The custom name stays.
-- * curl's documentation says that a 303 switches any method except HEAD.
--   curl's code keeps a custom method, without a body.
hopChanges
  :: RedirectMethod -> [Status] -> Status -> Jar -> Plan HTTP -> Either Error (Request HTTP)
hopChanges mode keepPost status jar plan = do
  let m = fromMaybe GET (lookupResolved HTTPMethod plan.settings)
      upload' = lookupResolved Upload plan.settings
      request = case upload' of
        Nothing | m == POST -> POST
        Nothing -> GET
        Just (UploadSource _ _) | m /= POST -> PUT
        Just _ -> POST
      custom = m `notElem` [request, HEAD]
      toGet =
        (status == SeeOther && m /= HEAD && not (request == POST && SeeOther `elem` keepPost))
          || (status `elem` [MovedPermanently, Found] && request == POST && status `notElem` keepPost)
      m'
        | toGet = if mode == KeepMethod && custom then m else GET
        | mode == FirstOnly && custom = request
        | otherwise = m
      -- curl's own redirect handling would pass the reply's cookies to the next
      -- hop.
      cookies = case lookupResolved CookieJar plan.settings of
        Just (Left _) -> setting CookieJar (Left jar)
        _ -> mempty
  unless toGet $ case upload' of
    Just (UploadSource _ src)
      | not (isRewindable src) ->
          Left
            ( simpleError
                C.CURLE_SEND_FAIL_REWIND
                "a redirect that keeps the body sends it again, which a one-shot source can't"
            )
    _ -> pure ()
  pure $
    cookies
      <> (if toGet then unset Upload else mempty)
      <> (if m' /= m then setting HTTPMethod m' else mempty)

-- | The transfer info of the last hop, combined with the earlier hops. The
-- redirect count includes every hop.
spanHops :: Int -> Maybe TransferInfo -> TransferInfo -> TransferInfo
spanHops n before i =
  let TransferInfo{redirects = RedirectInfo{count = _, ..}, ..} = spanning before i
   in TransferInfo{redirects = RedirectInfo{count = n, ..}, ..}

followHTTP :: forall a. Redirects -> (forall b. Step HTTP b) -> Step HTTP a
followHTTP cfg step first k = go (chainFrom first) [] Nothing first
 where
  -- The arguments are the chain, its hops so far (oldest first), and curl's
  -- combined transfer info for those hops.
  go :: Chain -> [Hop] -> Maybe TransferInfo -> Plan HTTP -> IO (a, Ended HTTP)
  go chain hops before plan = do
    -- curl records the Location of a 3xx reply. It resolves the Location only
    -- when the transfer ends, so read the body to its end. curl ignores an
    -- empty Location.
    (r, ended) <- step plan $ \st -> case httpReply @HTTP st.code st.meta of
      Just (status@(Status c), meta)
        | c >= 300 && c < 400
        , Just location <- mfilter (not . BS.null) (BS8.strip <$> lookupHeader "location" meta.headers) ->
            Left (status, meta, location) <$ drain st.body
      _ -> Right <$> k (withHops hops before st)
    case r of
      Right a -> pure (a, ended{response = finished hops before ended.response})
      Left (status, meta, location) -> do
        -- A stub reports no redirect URL.
        let target = fromMaybe (Text.decodeUtf8Lenient location) ended.response.info.redirects.nextURL
        (chain', t, request) <- either throwIO pure (nextHop cfg chain plan status target meta.cookies)
        next <- either (throwIO . explain (Just t)) pure (elaborate request)
        go
          chain'
          (hops <> [Hop{url = plan.url, status, headers = meta.headers}])
          (Just (spanning before ended.response.info))
          next

  drain body = body >>= \c -> unless (BS.null c) (drain body)

  withHops :: [Hop] -> Maybe TransferInfo -> Streaming HTTP -> Streaming HTTP
  withHops hops before Streaming{meta, finish, ..} =
    Streaming{meta = chained hops meta, finish = finished hops before <$> finish, ..}

  finished :: [Hop] -> Maybe TransferInfo -> Response HTTP () -> Response HTTP ()
  finished hops before r = r{meta = chained hops r.meta, info = spanHops (length hops) before r.info}

  chained :: [Hop] -> HTTP.Meta -> HTTP.Meta
  chained hops m = let HTTP.Meta{redirects = later, ..} = m in HTTP.Meta{redirects = hops <> later, ..}

-- | Combines the transfer info of a hop with that of the earlier hops. It
-- matches what curl reports when it follows redirects itself:
--
-- * The times of every phase add up.
-- * The header and request sizes add up.
-- * The redirect time is the total time of the earlier hops.
spanning :: Maybe TransferInfo -> TransferInfo -> TransferInfo
spanning Nothing i = i
spanning (Just b) i =
  let TransferInfo{timings = t, sizes = z, ..} = i
      add f = f b.timings + f t
   in TransferInfo
        { timings =
            Timings
              { nameLookup = add (.nameLookup)
              , connect = add (.connect)
              , tlsHandshake = add (.tlsHandshake)
              , preTransfer = add (.preTransfer)
              , postTransfer = add (.postTransfer)
              , firstByte = add (.firstByte)
              , total = add (.total)
              , redirect = b.timings.total
              , queue = add (.queue)
              }
        , sizes =
            z{headerSize = b.sizes.headerSize + z.headerSize, requestSize = b.sizes.requestSize + z.requestSize}
        , ..
        }
