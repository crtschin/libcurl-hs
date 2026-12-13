{-# OPTIONS_GHC -Wno-orphans #-}
{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.Options.Retry
  ( Config (..)
  , retry
  , defaultConfig
  , transient
  ) where

import Control.Concurrent (threadDelay)
import Control.Exception (throwIO, try)
import Control.Retry
import Curl.Internal.Key
import Curl.Internal.Meta.HTTP qualified as HTTP
import Curl.Internal.Options ()
import Curl.Internal.Options.HTTP ()
import Curl.Internal.Protocol
import Curl.Internal.Response
import Curl.Internal.Settings hiding (resolve)
import Curl.Internal.Source
import Curl.Internal.Types
import Curl.Internal.Types.HTTP
import Data.IORef (newIORef, readIORef, writeIORef)
import Data.Maybe (fromMaybe, isJust)
import Data.Time (NominalDiffTime)

data Config = Config
  { policy :: RetryPolicyM IO
  , retryOn :: RetryStatus -> Cause -> IO RetryAction
  , retryUnsafe :: Bool
  , maxRetryAfter :: NominalDiffTime
  }

instance KnownOption Retry where
  type Value Retry = Config
  describe _ = "<retry>"
  around cfg = [Layer AtRetry (retryLayer cfg)]

-- | A failure to retry, with the 'RetryStatus' of the next attempt.
data Again = Again Cause RetryStatus

-- | How far an attempt got. The stage decides what an 'Error' from the attempt
-- means.
data Stage = Trying | Retrying Again | HandedOver

-- | Retries a failed attempt until the reader gets the transfer.
retryLayer :: forall p a. IsProtocol p => Config -> AnyStep p -> Step p a
retryLayer cfg (AnyStep step) plan k = go defaultRetryStatus []
 where
  go rs earlier = do
    stage <- newIORef Trying
    let again (Again cause rs') info = do
          threadDelay (fromMaybe 0 (rsPreviousDelay rs'))
          go rs' (Attempt cause (waited rs') info : earlier)
    r <- try (step plan (attempt stage rs (reverse earlier)))
    case r of
      Right (Right a, ended) -> pure (a, Ended (setEarlier (reverse earlier) ended.response) ended.outcome)
      Right (Left next, ended) -> again next ended.response.info
      Left (e :: Error) ->
        readIORef stage >>= \case
          HandedOver -> throwIO (setAttempts (reverse earlier) e)
          -- The stopped attempt threw while finishing, after the decision to
          -- retry it.
          Retrying next -> again next emptyInfo
          Trying -> do
            nextAttempt rs (CauseError e) Nothing >>= \case
              Nothing -> throwIO (setAttempts (reverse earlier) e)
              Just rs' -> again (Again (CauseError e) rs') emptyInfo

  -- Judge the status inside the continuation. When the policy gives up, the
  -- reader gets this response.
  attempt stage rs earlier st = case statusFailure st of
    Just (cause, after) ->
      nextAttempt rs cause after >>= \case
        Just rs' -> do
          let next = Again cause rs'
          writeIORef stage (Retrying next)
          Left next <$ st.stop
        Nothing -> handOver
    Nothing -> handOver
   where
    handOver = do
      writeIORef stage HandedOver
      Right <$> k st{finish = setEarlier earlier <$> st.finish}

  statusFailure :: Streaming p -> Maybe (Cause, Maybe NominalDiffTime)
  statusFailure st = case httpReply @p st.code st.meta of
    Just (status, meta)
      | not (success status) ->
          Just
            ( CauseStatus status meta.headers
            , if status `elem` [TooManyRequests, ServiceUnavailable] then meta.retryAfter else Nothing
            )
    _ -> Nothing

  -- A Retry-After header replaces the policy's delay. A Retry-After longer than
  -- maxRetryAfter stops the retries.
  nextAttempt :: RetryStatus -> Cause -> Maybe NominalDiffTime -> IO (Maybe RetryStatus)
  nextAttempt rs cause after =
    decide rs cause >>= \case
      DontRetry -> pure Nothing
      ConsultPolicyOverrideDelay us -> applyPolicy (delayed us) rs
      ConsultPolicy -> case after of
        Nothing -> applyPolicy cfg.policy rs
        Just t
          | t <= cfg.maxRetryAfter -> applyPolicy (delayed (round (t * 1_000_000))) rs
          | otherwise -> pure Nothing

  -- Override the delay inside the policy, so that the cumulative delay
  -- includes it.
  delayed us = RetryPolicyM $ \rs -> (us <$) <$> getRetryPolicyM cfg.policy rs

  decide rs cause
    | causeSent cause && not cfg.retryUnsafe && not (repeatable plan) = pure DontRetry
    | otherwise = cfg.retryOn rs cause

  waited rs' = maybe 0 (\us -> fromIntegral us / 1_000_000) (rsPreviousDelay rs')

-- | Whether sending the request twice leaves the server in the same state as
-- sending it once.
repeatable :: forall p. IsProtocol p => Plan p -> Bool
repeatable plan
  | isHTTPLike (protocol @p) =
      method' `elem` [GET, HEAD, PUT, DELETE, OPTIONS, TRACE] && not oneShotUpload
  | otherwise = not (isJust upload' || isJust (look Commands) || isJust (look CustomRequest))
 where
  oneShotUpload = case upload' of
    Just (UploadSource _ src) -> not (isRewindable src)
    _ -> False
  upload' = look Upload
  method' = fromMaybe GET (look HTTPMethod)
  look :: forall key -> KnownOption key => Maybe (Value key)
  look key = lookupResolved key plan.settings

retry :: Config -> Settings p
retry = setting Retry

defaultConfig :: Config
defaultConfig =
  Config
    { policy = capDelay 10_000_000 (fullJitterBackoff 250_000) <> limitRetries 5
    , retryOn = transient
    , retryUnsafe = False
    , maxRetryAfter = 60
    }

-- | Retries a status that curl's @--retry@ retries. Also retries an 'Error' for
-- which 'Curl.isTransient' returns 'True'.
transient :: RetryStatus -> Cause -> IO RetryAction
transient _ c = pure $ case c of
  CauseStatus (Status s) _
    | s `elem` [408, 429, 500, 502, 503, 504, 522, 524] -> ConsultPolicy
  CauseError e
    | isTransient e -> ConsultPolicy
  _ -> DontRetry
