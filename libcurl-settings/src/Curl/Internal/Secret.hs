{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.Secret
  ( Secret
  , secret
  , reveal
  ) where

import Data.String (IsString)
import Data.Text.Display (Display (..))

-- | A value that 'Show' and 'Display' print as @<redacted>@, such as a
-- password or a token.
newtype Secret a = Secret a
  deriving newtype (Eq, IsString, Ord)

instance Show (Secret a) where
  show _ = "<redacted>"

instance Display (Secret a) where
  displayBuilder _ = "<redacted>"

secret :: a -> Secret a
secret = Secret

reveal :: Secret a -> a
reveal (Secret a) = a
