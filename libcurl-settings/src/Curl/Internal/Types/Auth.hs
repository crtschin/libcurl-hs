{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.Types.Auth
  ( Method (..)
  , Info (..)
  , flag
  , single
  ) where

import Curl.Low.Constants
import Data.Text (Text)
import Foreign.C (CLong)
import GHC.Generics (Generic)

data Method
  = Basic
  | Digest
  | Negotiate
  | NTLM
  | Bearer
  | AWSSigV4
  | AnyMethod
  | AnySafe
  | -- | Combined with one other method. curl first asks without credentials,
    -- then uses only that method.
    Only
  deriving stock (Bounded, Enum, Eq, Generic, Ord, Show)

-- | The CURLAUTH name and bits of a method.
flag :: Method -> (Text, CLong)
flag = \case
  Basic -> ("CURLAUTH_BASIC", cURLAUTH_BASIC)
  Digest -> ("CURLAUTH_DIGEST", cURLAUTH_DIGEST)
  Negotiate -> ("CURLAUTH_NEGOTIATE", cURLAUTH_NEGOTIATE)
  NTLM -> ("CURLAUTH_NTLM", cURLAUTH_NTLM)
  Bearer -> ("CURLAUTH_BEARER", cURLAUTH_BEARER)
  AWSSigV4 -> ("CURLAUTH_AWS_SIGV4", cURLAUTH_AWS_SIGV4)
  AnyMethod -> ("CURLAUTH_ANY", cURLAUTH_ANY)
  AnySafe -> ("CURLAUTH_ANYSAFE", cURLAUTH_ANYSAFE)
  Only -> ("CURLAUTH_ONLY", cURLAUTH_ONLY)

-- | The methods that stand for one scheme, as curl reports them.
single :: [Method]
single = [Basic, Digest, Negotiate, NTLM, Bearer, AWSSigV4]

data Info = Info
  { offered :: [Method]
  , used :: [Method]
  , proxyOffered :: [Method]
  , proxyUsed :: [Method]
  }
  deriving stock (Generic, Show)
