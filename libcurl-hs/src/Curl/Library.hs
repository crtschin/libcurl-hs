-- | The linked libcurl build and its features.
module Curl.Library
  ( VersionInfo (..)
  , Feature (..)
  , versionInfo
  , supports
  , selectTLSBackend
  , traceConfig
  ) where

import Curl.Low.Library
