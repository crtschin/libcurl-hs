-- | Retries that use the policies of the @retry@ package. Retrying stops once
-- the reader receives the transfer.
module Curl.Retry
  ( Config (..)
  , retry
  , defaultConfig
  , transient
  , Attempt (..)
  , causeSent
  , Cause (Error, Status)

    -- * Types from the retry package
  , RetryPolicyM
  , RetryStatus
  , RetryAction
  ) where

import Control.Retry (RetryAction, RetryPolicyM, RetryStatus)

import Curl.Internal.Options.Retry
import Curl.Internal.Types hiding (Error)
import Curl.Internal.Types qualified as T
import Curl.Internal.Types.HTTP qualified as H

pattern Error :: T.Error -> Cause
pattern Error e = CauseError e

pattern Status :: H.Status -> H.Headers -> Cause
pattern Status s hs = CauseStatus s hs

{-# COMPLETE Error, Status #-}
