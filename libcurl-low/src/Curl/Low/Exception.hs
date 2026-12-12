{-# LANGUAGE ExistentialQuantification #-}

module Curl.Low.Exception
  ( CurlException (..)
  , toCurlException
  , fromCurlException
  ) where

import Control.Exception qualified as E
import Data.Typeable (cast)

-- | Catch this type to catch every exception that the library throws.
data CurlException = forall e. E.Exception e => CurlException e

deriving stock instance Show CurlException

instance E.Exception CurlException where
  displayException (CurlException e) = E.displayException e

-- | Use as 'E.toException' to place an exception under 'CurlException'.
toCurlException :: E.Exception e => e -> E.SomeException
toCurlException = E.toException . CurlException

-- | Use as 'E.fromException' to find an exception under 'CurlException'.
fromCurlException :: E.Exception e => E.SomeException -> Maybe e
fromCurlException x = do
  CurlException e <- E.fromException x
  cast e
