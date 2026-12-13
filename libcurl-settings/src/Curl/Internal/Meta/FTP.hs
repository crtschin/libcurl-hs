{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.Meta.FTP
  ( Meta (..)
  ) where

import Data.Text (Text)
import GHC.Generics (Generic)

newtype Meta = Meta {entryPath :: Maybe Text}
  deriving stock (Generic, Show)
