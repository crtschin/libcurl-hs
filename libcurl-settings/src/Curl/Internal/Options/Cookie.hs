{-# OPTIONS_GHC -Wno-orphans #-}
{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.Options.Cookie
  ( jar
  , shared
  ) where

import Control.Concurrent.STM (TVar, atomically, modifyTVar', readTVarIO)
import Control.Monad (forM_)
import Curl.Internal.Elaborate
import Curl.Internal.Key
import Curl.Internal.Meta.HTTP qualified as HTTP
import Curl.Internal.Protocol
import Curl.Internal.Response
import Curl.Internal.Settings
import Curl.Internal.Types
import Curl.Internal.Types.Cookie
import Data.Text qualified as Text

instance KnownOption CookieJar where
  type Value CookieJar = Either Jar (TVar Jar)
  writes = \case
    Left j -> jarWrites j
    Right _ -> []
  around = \case
    Left _ -> []
    Right tv -> [layer AtCookies (sharing tv)]
  describe (Left j) = Text.pack (show (length (jarToList j))) <> " cookies"
  describe (Right _) = "<shared jar>"

jarWrites :: Jar -> [Write]
jarWrites j =
  option "CURLOPT_COOKIEFILE" textIn ""
    : [option "CURLOPT_COOKIELIST" bytesIn (renderCookieLine c) | c <- jarToList j]

sharing :: forall p a. IsProtocol p => TVar Jar -> Step p a -> Step p a
sharing tv step plan k = do
  snapshot <- readTVarIO tv
  -- curl's jar contains every cookie of the reply once the reply's headers
  -- arrive.
  let apply st = forM_ (cookiesOf st) $ \after ->
        atomically (modifyTVar' tv (rebaseJar snapshot after))
  plan' <- refine (setting CookieJar (Left snapshot)) plan
  step plan' (\st -> apply st >> k st)
 where
  cookiesOf :: Streaming p -> Maybe Jar
  cookiesOf st = case protocol @p of
    SHTTP -> Just st.meta.cookies
    SWS -> Just st.meta.upgrade.cookies
    _ -> Nothing

-- | Enables cookies. The transfer starts with the cookies in this jar.
jar :: HTTPLike p => Jar -> Settings p
jar = setting CookieJar . Left

-- | Shares one jar between transfers. Each transfer reads the jar when it
-- starts. It applies its changes once the response headers arrive.
shared :: HTTPLike p => TVar Jar -> Settings p
shared = setting CookieJar . Right
