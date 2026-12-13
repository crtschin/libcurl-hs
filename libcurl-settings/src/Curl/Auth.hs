-- | Credentials and authentication methods. By default, a runner refuses
-- credentials that are not inside 'Curl.forOrigin'.
module Curl.Auth
  ( Credentials (..)
  , credentials
  , methods
  , proxyMethods
  , Method (..)
  , bearer
  , awsSigV4
  , netrc
  , Netrc (..)
  , unrestricted
  , Info (..)
  ) where

import Curl.Internal.Options.Auth
import Curl.Internal.Types.Auth
