{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.Baseline (baseline) where

import Curl.Internal.Options (connectTimeout, maxInMemory, stallTimeout)
import Curl.Internal.Options.HTTP (acceptEncoding, refuseDowngrade)
import Curl.Internal.Options.Redirect (defaultRedirects, followRedirects)
import Curl.Internal.Protocol (Protocol (HTTP))
import Curl.Internal.Settings (Defaults, forProtocol, raw)

-- | The defaults that both libraries apply before every request.
baseline :: Defaults
baseline =
  connectTimeout 30
    <> stallTimeout 60
    <> maxInMemory (64 * 1024 * 1024)
    -- curl calls back once per buffer. At its 16 KiB default, those calls took
    -- 40% of a bulk download.
    <> raw "CURLOPT_BUFFERSIZE" (64 * 1024 :: Int)
    <> forProtocol HTTP (followRedirects defaultRedirects <> acceptEncoding [] <> refuseDowngrade)
