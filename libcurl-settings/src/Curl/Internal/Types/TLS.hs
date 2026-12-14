{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.Types.TLS
  ( Version (..)
  , Option (..)
  ) where

import GHC.Generics (Generic)

data Version = TLS1_0 | TLS1_1 | TLS1_2 | TLS1_3
  deriving stock (Bounded, Enum, Eq, Generic, Ord, Show)

data Option
  = -- | Trusts the operating system's CA store.
    NativeCA
  | -- | On OpenSSL, requires the chain to end in a trusted root certificate.
    NoPartialChain
  | -- | Sends TLS 1.3 early data on a resumed session.
    EarlyData
  deriving stock (Eq, Generic, Show)
