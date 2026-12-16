-- | Only imports "Curl" and "Curl.Key", to check every key's instance is
-- reachable from them.
module Test.Unset (tests) where

import Control.Monad.IO.Class (liftIO)
import Curl
import Curl.Key qualified as Key
import Data.Text qualified as Text
import Data.Text.Display (display)
import Test.Sandwich

tests :: TopSpec
tests =
  describe "unset" $
    it "reaches every key from Curl and Curl.Key" $
      liftIO $
        Text.count "unset " (display (mconcat keys)) `shouldBe` length keys
 where
  keys :: [Settings HTTP]
  keys =
    [ unset Key.URL
    , unset Key.Upload
    , unset Key.Timeout
    , unset Key.ConnectTimeout
    , unset Key.StallTimeout
    , unset Key.Deadline
    , unset Key.MaxFileSize
    , unset Key.MaxInMemory
    , unset Key.ResumeFrom
    , unset Key.MaxRecvSpeed
    , unset Key.MaxSendSpeed
    , unset Key.OnProgress
    , unset Key.OnComplete
    , unset Key.QueueBytes
    , unset Key.CustomRequest
    , unset Key.NoBody
    , unset Key.FileTime
    , unset Key.Commands
    , unset Key.CookieJar
    , unset Key.HSTSCache
    , unset Key.MailEnvelope
    , unset Key.RTSPRequest
    , unset Key.Retry
    , unset Key.TraceSink
    , unset Key.HTTPMethod
    , unset Key.HTTPHeader
    , unset Key.HTTPUserAgent
    , unset Key.HTTPVersionPreference
    , unset Key.HTTPExpectSuccess
    , unset Key.HTTPFollowRedirects
    , unset Key.HTTPRefuseDowngrade
    , unset Key.HTTPAcceptEncoding
    , unset Key.HTTPRange
    , unset Key.HTTPTimeCondition
    , unset Key.HTTPAltSvc
    , unset Key.HTTPExpect100Timeout
    , unset Key.HTTPPathAsIs
    , unset Key.HTTPRequestTarget
    , unset Key.HTTPKeepEncoded
    , unset Key.AuthCredentials
    , unset Key.AuthMethods
    , unset Key.AuthProxyMethods
    , unset Key.AuthBearer
    , unset Key.AuthAWSSigV4
    , unset Key.AuthNetrc
    , unset Key.AuthUnrestricted
    , unset (Key.TLSInsecure Key.OnServer)
    , unset (Key.TLSCABundle Key.OnServer)
    , unset (Key.TLSClientCert Key.OnServer)
    , unset (Key.TLSPinnedKey Key.OnServer)
    , unset (Key.TLSVersions Key.OnServer)
    , unset (Key.TLSOptions Key.OnServer)
    , unset (Key.TLSCAPath Key.OnServer)
    , unset (Key.TLSCRLFile Key.OnServer)
    , unset (Key.TLSCiphers Key.OnServer)
    , unset (Key.TLS13Ciphers Key.OnServer)
    , unset Key.TLSUpgrade
    , unset Key.TLSCertInfo
    , unset Key.TLSVerifyStatus
    , unset Key.TLSCurves
    , unset Key.NetworkResolve
    , unset Key.NetworkConnectTo
    , unset Key.NetworkIPVersion
    , unset Key.NetworkInterface
    , unset Key.NetworkUnixSocket
    , unset Key.NetworkDNSOverHTTPS
    , unset Key.NetworkTCPKeepAlive
    , unset Key.NetworkDNSServers
    , unset Key.NetworkDNSCache
    , unset Key.NetworkHappyEyeballsTimeout
    , unset Key.NetworkFreshConnect
    , unset Key.NetworkForbidReuse
    , unset Key.NetworkMaxConnectionIdle
    , unset Key.NetworkMaxConnectionLifetime
    , unset Key.NetworkProxy
    , unset Key.NetworkNoProxy
    , unset Key.NetworkDirect
    , unset Key.WebSocketKeepAlive
    , unset Key.WebSocketReconnect
    , unset Key.WebSocketMaxMessageSize
    , unset Key.WebSocketSubprotocols
    , unset Key.FTPListing
    , unset Key.FTPAppendUpload
    , unset Key.FTPCreateMissingDirs
    , unset Key.FTPActiveMode
    , unset Key.FTPBeforeTransfer
    , unset Key.SSHKeys
    , unset Key.SSHAgent
    , unset Key.SSHKnownHosts
    , unset Key.SSHHostKey
    ]
