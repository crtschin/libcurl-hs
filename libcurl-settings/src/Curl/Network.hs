-- | Name resolution, connections and proxies.
module Curl.Network
  ( resolve
  , Resolve (..)
  , connectTo
  , ConnectTo (..)
  , ipVersion
  , IPVersion (..)
  , interface
  , unixSocket
  , dnsOverHTTPS
  , tcpKeepAlive
  , dnsServers
  , dnsCache
  , DNSCache (..)
  , happyEyeballsTimeout
  , freshConnect
  , forbidReuse
  , maxConnectionIdle
  , maxConnectionLifetime
  , Proxy (..)
  , defaultProxy
  , proxy
  , noProxy
  , direct
  ) where

import Curl.Internal.Options.Network
