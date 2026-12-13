{-# OPTIONS_GHC -Wno-orphans #-}
{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.Options.Network
  ( Resolve (..)
  , resolve
  , ConnectTo (..)
  , connectTo
  , IPVersion (..)
  , ipVersion
  , interface
  , unixSocket
  , dnsOverHTTPS
  , tcpKeepAlive
  , dnsServers
  , DNSCache (..)
  , dnsCache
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

import Curl.Internal.Key hiding (URL)
import Curl.Internal.Options
import Curl.Internal.Options.Auth
import Curl.Internal.Protocol
import Curl.Internal.Secret
import Curl.Internal.Settings hiding (resolve)
import Curl.Internal.Types.HTTP
import Curl.Internal.URL
import Curl.Low.Marshal qualified as M
import Data.Maybe (fromMaybe, isJust)
import Data.Text (Text)
import Data.Text qualified as Text
import Data.Text.Encoding qualified as Text
import Data.Time (NominalDiffTime)
import Data.Word (Word16)
import GHC.Generics (Generic)
import System.OsPath (OsPath)

-- | An entry of curl's DNS cache.
data Resolve
  = -- | Resolves the host at that port to these addresses, in place of DNS.
    Resolve {host :: Text, port :: Word16, addresses :: [Text]}
  | -- | Drops the host at that port from a session's cache.
    Unresolve Text Word16
  deriving stock (Eq, Generic, Show)

instance KnownOption NetworkResolve where
  type Value NetworkResolve = [Resolve]
  merge = (<>)
  writes rs = [option "CURLOPT_RESOLVE" slistIn (map render1 rs)]
   where
    render1 = \case
      Resolve h p as -> Text.encodeUtf8 (h <> ":" <> showT p <> ":" <> Text.intercalate "," as)
      Unresolve h p -> Text.encodeUtf8 ("-" <> h <> ":" <> showT p)

-- | Adds entries to curl's DNS cache. A session keeps the entries for its later
-- transfers, until 'Unresolve' removes them.
resolve :: [Resolve] -> Settings p
resolve = setting NetworkResolve

-- | Connects to @toHost@ and @toPort@ for a URL with @fromHost@ and @fromPort@.
-- In a @from@ field, 'Nothing' matches any host or port. In a @to@ field,
-- 'Nothing' keeps the host or port of the URL.
data ConnectTo = ConnectTo
  { fromHost :: Maybe Text
  , fromPort :: Maybe Word16
  , toHost :: Maybe Text
  , toPort :: Maybe Word16
  }
  deriving stock (Eq, Generic, Show)

instance KnownOption NetworkConnectTo where
  type Value NetworkConnectTo = [ConnectTo]
  merge = (<>)
  writes cs = [option "CURLOPT_CONNECT_TO" slistIn (map render1 cs)]
   where
    render1 c =
      Text.encodeUtf8 . Text.intercalate ":" $
        [ fromMaybe "" c.fromHost
        , maybe "" showT c.fromPort
        , fromMaybe "" c.toHost
        , maybe "" showT c.toPort
        ]

-- | Connects to another host than the URL names. The request, TLS and cookies
-- still use the URL's host.
connectTo :: [ConnectTo] -> Settings p
connectTo = setting NetworkConnectTo

data IPVersion = IPv4Only | IPv6Only | AnyIP
  deriving stock (Eq, Show)

instance KnownOption NetworkIPVersion where
  type Value NetworkIPVersion = IPVersion
  writes v = [option "CURLOPT_IPRESOLVE" long (code v)]
   where
    code = \case
      AnyIP -> M.cURL_IPRESOLVE_WHATEVER
      IPv4Only -> M.cURL_IPRESOLVE_V4
      IPv6Only -> M.cURL_IPRESOLVE_V6

-- | Connects only over IPv4 or only over IPv6.
ipVersion :: IPVersion -> Settings p
ipVersion = setting NetworkIPVersion

instance KnownOption NetworkInterface where
  type Value NetworkInterface = Text
  writes t = [option "CURLOPT_INTERFACE" textIn t]

-- | Sends from this network interface, local address or host name.
interface :: Text -> Settings p
interface = setting NetworkInterface

instance KnownOption NetworkUnixSocket where
  type Value NetworkUnixSocket = OsPath
  writes f = [option "CURLOPT_UNIX_SOCKET_PATH" pathIn f]

-- | Connects over the Unix socket at this path. The request still names the
-- URL's host and port.
unixSocket :: OsPath -> Settings p
unixSocket = setting NetworkUnixSocket

instance KnownOption NetworkDNSOverHTTPS where
  type Value NetworkDNSOverHTTPS = URL
  writes u = [optionAs "CURLOPT_DOH_URL" (shownURL u) textIn (render u)]

-- | Resolves names through this DNS-over-HTTPS server.
dnsOverHTTPS :: URL -> Settings p
dnsOverHTTPS = setting NetworkDNSOverHTTPS

instance KnownOption NetworkTCPKeepAlive where
  type Value NetworkTCPKeepAlive = (NominalDiffTime, NominalDiffTime, Int)
  writes (idle, interval, count) =
    [ option "CURLOPT_TCP_KEEPALIVE" long (1 :: Int)
    , option "CURLOPT_TCP_KEEPIDLE" long (seconds idle)
    , option "CURLOPT_TCP_KEEPINTVL" long (seconds interval)
    , option "CURLOPT_TCP_KEEPCNT" long count
    ]
   where
    seconds :: NominalDiffTime -> Integer
    seconds = max 1 . round

-- | Enables TCP keepalive with the idle time, interval and probe count.
tcpKeepAlive :: NominalDiffTime -> NominalDiffTime -> Int -> Settings p
tcpKeepAlive i n c = setting NetworkTCPKeepAlive (i, n, c)

instance KnownOption NetworkDNSServers where
  type Value NetworkDNSServers = [Text]
  writes hs = [option "CURLOPT_DNS_SERVERS" textIn (Text.intercalate "," hs)]

-- | Resolves names through these servers, written as @host[:port]@. This needs
-- a curl built with c-ares.
dnsServers :: [Text] -> Settings p
dnsServers = setting NetworkDNSServers

-- | How long a resolved name stays cached.
data DNSCache = DNSCacheFor NominalDiffTime | DNSCacheForever
  deriving stock (Eq, Show)

instance KnownOption NetworkDNSCache where
  type Value NetworkDNSCache = DNSCache
  writes c = [option "CURLOPT_DNS_CACHE_TIMEOUT" long (seconds c)]
   where
    seconds :: DNSCache -> Integer
    seconds = \case
      DNSCacheFor d -> max 0 (round d)
      DNSCacheForever -> -1

-- | @'DNSCacheFor' 0@ turns the cache off. curl's default is a minute.
dnsCache :: DNSCache -> Settings p
dnsCache = setting NetworkDNSCache

instance KnownOption NetworkHappyEyeballsTimeout where
  type Value NetworkHappyEyeballsTimeout = NominalDiffTime
  writes d = [option "CURLOPT_HAPPY_EYEBALLS_TIMEOUT_MS" long (millis d)]

-- | How long curl tries the first address family before it also tries the
-- other.
happyEyeballsTimeout :: NominalDiffTime -> Settings p
happyEyeballsTimeout = setting NetworkHappyEyeballsTimeout

instance KnownOption NetworkFreshConnect where
  type Value NetworkFreshConnect = ()
  writes () = [option "CURLOPT_FRESH_CONNECT" long (1 :: Int)]

-- | Skips the connection cache and opens a new connection.
freshConnect :: Settings p
freshConnect = setting NetworkFreshConnect ()

instance KnownOption NetworkForbidReuse where
  type Value NetworkForbidReuse = ()
  writes () = [option "CURLOPT_FORBID_REUSE" long (1 :: Int)]

-- | Closes the connection once the transfer ends.
forbidReuse :: Settings p
forbidReuse = setting NetworkForbidReuse ()

instance KnownOption NetworkMaxConnectionIdle where
  type Value NetworkMaxConnectionIdle = NominalDiffTime
  writes d = [option "CURLOPT_MAXAGE_CONN" long (max 0 (round d) :: Integer)]

-- | Reuses a cached connection only if it was idle for at most this long.
-- curl's default is 118 seconds.
maxConnectionIdle :: NominalDiffTime -> Settings p
maxConnectionIdle = setting NetworkMaxConnectionIdle

instance KnownOption NetworkMaxConnectionLifetime where
  type Value NetworkMaxConnectionLifetime = NominalDiffTime
  writes d = [option "CURLOPT_MAXLIFETIME_CONN" long (max 1 (round d) :: Integer)]

-- | Reuses a cached connection only if it was opened at most this long ago. The
-- minimum is one second, because curl reads 0 as no limit.
maxConnectionLifetime :: NominalDiffTime -> Settings p
maxConnectionLifetime = setting NetworkMaxConnectionLifetime

data Proxy = Proxy
  { url :: URL
  -- ^ The scheme selects the kind of proxy: @http@, @https@, @socks4@,
  -- @socks4a@, @socks5@ or @socks5h@. With @socks5h@, the proxy resolves names.
  , credentials :: Maybe Credentials
  -- ^ Sent only to the proxy. They stay through a redirect to another origin.
  , tunnel :: Bool
  -- ^ Tunnels every protocol through an HTTP proxy with @CONNECT@. HTTPS
  -- always uses a tunnel.
  , headers :: Headers
  -- ^ Sent only to the proxy.
  }
  deriving stock (Generic, Show)

-- | A proxy at this URL, with no credentials, no tunnel for plain HTTP and no
-- headers.
defaultProxy :: URL -> Proxy
defaultProxy u = Proxy{url = u, credentials = Nothing, tunnel = False, headers = mempty}

instance KnownOption NetworkProxy where
  type Value NetworkProxy = Proxy
  writes p =
    [ optionAs "CURLOPT_PROXY" (shownURL p.url) textIn (render p.url)
    , option "CURLOPT_HTTPPROXYTUNNEL" long (fromEnum p.tunnel)
    ]
      <> concat
        [ [ option "CURLOPT_PROXYUSERNAME" textIn c.user
          , option "CURLOPT_PROXYPASSWORD" textIn (reveal c.password)
          ]
        | Just c <- [p.credentials]
        ]
      <> [ w
         | not (null (headerList p.headers))
         , w <-
             [ option "CURLOPT_PROXYHEADER" slistIn (map (renderHeader . fmap Just) (headerList p.headers))
             , option "CURLOPT_HEADEROPT" long M.cURLHEADER_SEPARATE
             ]
         ]
  sensitive p = isJust p.credentials || any (isSecretHeader . fst) (headerList p.headers)
  proxyBound _ = True

-- | Sends transfers through the proxy. It overrides a proxy from the
-- environment, such as @https_proxy@.
proxy :: Proxied p => Proxy -> Settings p
proxy = setting NetworkProxy

instance KnownOption NetworkNoProxy where
  type Value NetworkNoProxy = [Text]
  writes hs = [option "CURLOPT_NOPROXY" textIn (Text.intercalate "," hs)]

-- | Connects to these hosts directly, without a proxy.
--
-- * A name also matches its subdomains.
-- * An address can have a CIDR suffix, such as @/24@.
-- * @*@ matches every host.
noProxy :: Proxied p => [Text] -> Settings p
noProxy = setting NetworkNoProxy

instance KnownOption NetworkDirect where
  type Value NetworkDirect = ()
  writes () = [option "CURLOPT_PROXY" textIn ""]

-- | Ignores proxies set in the environment.
direct :: Proxied p => Settings p
direct = setting NetworkDirect ()

showT :: Show a => a -> Text
showT = Text.pack . show
