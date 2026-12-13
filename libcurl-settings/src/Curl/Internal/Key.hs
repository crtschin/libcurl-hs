{-# LANGUAGE TypeData #-}
{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.Key
  ( Key (..)
  , HTTPKey (..)
  , AuthKey (..)
  , Side (..)
  , TLSKey (..)
  , NetworkKey (..)
  , WebSocketKey (..)
  , FTPKey (..)
  , SSHKey (..)
  ) where

-- | The settings of "Curl", and of the modules that have only one setting.
type data Key
  = -- | Set by @Curl.url@, @Curl.transfer@ and the requests of "Curl.HTTP".
    URL
  | -- | Set by @Curl.upload@, @HTTP.body@, @HTTP.form@ and @MIME.body@.
    Upload
  | -- | Set by @Curl.timeout@.
    Timeout
  | -- | Set by @Curl.connectTimeout@.
    ConnectTimeout
  | -- | Set by @Curl.stallTimeout@.
    StallTimeout
  | -- | Set by @Curl.deadline@.
    Deadline
  | -- | Set by @Curl.maxFileSize@.
    MaxFileSize
  | -- | Set by @Curl.maxInMemory@.
    MaxInMemory
  | -- | Set by @FTP.resumeFrom@ and @SSH.resumeFrom@.
    ResumeFrom
  | -- | Set by @Curl.maxRecvSpeed@.
    MaxRecvSpeed
  | -- | Set by @Curl.maxSendSpeed@.
    MaxSendSpeed
  | -- | Set by @Curl.onProgress@.
    OnProgress
  | -- | Set by @Curl.onComplete@.
    OnComplete
  | -- | Set by @Curl.queueBytes@.
    QueueBytes
  | -- | Set by @FTP.customRequest@ and @Mail.customRequest@.
    CustomRequest
  | -- | Set by @FTP.noBody@.
    NoBody
  | -- | Set by @FTP.fileTime@, and by @Curl.download@ for every protocol.
    FileTime
  | -- | Set by @FTP.commands@ and @SSH.commands@.
    Commands
  | -- | Set by @Cookie.jar@ and @Cookie.shared@.
    CookieJar
  | -- | Set by @HSTS.cache@ and @HSTS.shared@.
    HSTSCache
  | -- | Set by @Mail.envelope@.
    MailEnvelope
  | -- | Set by @RTSP.request@.
    RTSPRequest
  | -- | Set by @Retry.retry@.
    Retry
  | -- | Set by @Trace.with@.
    TraceSink

-- | The settings of "Curl.HTTP".
type data HTTPKey
  = -- | Set by @HTTP.method@.
    HTTPMethod
  | -- | Set by @HTTP.header@, @HTTP.secretHeader@ and @HTTP.removeHeader@.
    HTTPHeader
  | -- | Set by @HTTP.userAgent@.
    HTTPUserAgent
  | -- | Set by @HTTP.versionPreference@.
    HTTPVersionPreference
  | -- | Set by @HTTP.expectSuccess@.
    HTTPExpectSuccess
  | -- | Set by @HTTP.followRedirects@.
    HTTPFollowRedirects
  | -- | Set by @HTTP.refuseDowngrade@.
    HTTPRefuseDowngrade
  | -- | Set by @HTTP.acceptEncoding@.
    HTTPAcceptEncoding
  | -- | Set by @HTTP.range@.
    HTTPRange
  | -- | Set by @HTTP.timeCondition@.
    HTTPTimeCondition
  | -- | Set by @HTTP.altSvc@.
    HTTPAltSvc
  | -- | Set by @HTTP.expect100Timeout@.
    HTTPExpect100Timeout
  | -- | Set by @HTTP.pathAsIs@.
    HTTPPathAsIs
  | -- | Set by @HTTP.requestTarget@.
    HTTPRequestTarget
  | -- | Set by @HTTP.keepEncoded@.
    HTTPKeepEncoded

-- | The settings of "Curl.Auth".
type data AuthKey
  = -- | Set by @Auth.credentials@.
    AuthCredentials
  | -- | Set by @Auth.methods@.
    AuthMethods
  | -- | Set by @Auth.proxyMethods@.
    AuthProxyMethods
  | -- | Set by @Auth.bearer@.
    AuthBearer
  | -- | Set by @Auth.awsSigV4@.
    AuthAWSSigV4
  | -- | Set by @Auth.netrc@.
    AuthNetrc
  | -- | Set by @Auth.unrestricted@.
    AuthUnrestricted

-- | The connection that a TLS setting applies to. To apply a setting to the
-- proxy, wrap it in @TLS.forProxy@.
type data Side = OnServer | OnProxy

-- | The settings of "Curl.TLS".
type data TLSKey
  = -- | Set by @TLS.insecure@.
    TLSInsecure Side
  | -- | Set by @TLS.caBundle@.
    TLSCABundle Side
  | -- | Set by @TLS.clientCert@.
    TLSClientCert Side
  | -- | Set by @TLS.pinnedKey@.
    TLSPinnedKey Side
  | -- | Set by @TLS.minVersion@ and @TLS.maxVersion@.
    TLSVersions Side
  | -- | Set by @TLS.options@.
    TLSOptions Side
  | -- | Set by @TLS.caPath@.
    TLSCAPath Side
  | -- | Set by @TLS.crlFile@.
    TLSCRLFile Side
  | -- | Set by @TLS.ciphers@.
    TLSCiphers Side
  | -- | Set by @TLS.tls13Ciphers@.
    TLS13Ciphers Side
  | -- | Set by @TLS.upgrade@.
    TLSUpgrade
  | -- | Set by @TLS.certInfo@.
    TLSCertInfo
  | -- | Set by @TLS.verifyStatus@.
    TLSVerifyStatus
  | -- | Set by @TLS.curves@.
    TLSCurves

-- | The settings of "Curl.Network".
type data NetworkKey
  = -- | Set by @Network.resolve@.
    NetworkResolve
  | -- | Set by @Network.connectTo@.
    NetworkConnectTo
  | -- | Set by @Network.ipVersion@.
    NetworkIPVersion
  | -- | Set by @Network.interface@.
    NetworkInterface
  | -- | Set by @Network.unixSocket@.
    NetworkUnixSocket
  | -- | Set by @Network.dnsOverHTTPS@.
    NetworkDNSOverHTTPS
  | -- | Set by @Network.tcpKeepAlive@.
    NetworkTCPKeepAlive
  | -- | Set by @Network.dnsServers@.
    NetworkDNSServers
  | -- | Set by @Network.dnsCache@.
    NetworkDNSCache
  | -- | Set by @Network.happyEyeballsTimeout@.
    NetworkHappyEyeballsTimeout
  | -- | Set by @Network.freshConnect@.
    NetworkFreshConnect
  | -- | Set by @Network.forbidReuse@.
    NetworkForbidReuse
  | -- | Set by @Network.maxConnectionIdle@.
    NetworkMaxConnectionIdle
  | -- | Set by @Network.maxConnectionLifetime@.
    NetworkMaxConnectionLifetime
  | -- | Set by @Network.proxy@.
    NetworkProxy
  | -- | Set by @Network.noProxy@.
    NetworkNoProxy
  | -- | Set by @Network.direct@.
    NetworkDirect

-- | The settings of "Curl.WebSocket".
type data WebSocketKey
  = -- | Set by @WebSocket.keepAlive@.
    WebSocketKeepAlive
  | -- | Set by @WebSocket.reconnect@.
    WebSocketReconnect
  | -- | Set by @WebSocket.maxMessageSize@.
    WebSocketMaxMessageSize
  | -- | Set by @WebSocket.subprotocols@.
    WebSocketSubprotocols

-- | The settings of "Curl.FTP".
type data FTPKey
  = -- | Set by @FTP.listing@.
    FTPListing
  | -- | Set by @FTP.appendUpload@.
    FTPAppendUpload
  | -- | Set by @FTP.createMissingDirs@.
    FTPCreateMissingDirs
  | -- | Set by @FTP.activeMode@.
    FTPActiveMode
  | -- | Set by @FTP.beforeTransfer@.
    FTPBeforeTransfer

-- | The settings of "Curl.SSH".
type data SSHKey
  = -- | Set by @SSH.keys@.
    SSHKeys
  | -- | Set by @SSH.agent@.
    SSHAgent
  | -- | Set by @SSH.knownHosts@.
    SSHKnownHosts
  | -- | Set by @SSH.hostKey@.
    SSHHostKey
