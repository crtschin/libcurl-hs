{-# LANGUAGE QuasiQuotes #-}

module Test.Pure (tests) where

import Control.Exception (displayException, throwIO, try)
import Control.Monad.IO.Class (liftIO)
import Control.Retry (RetryAction (..), defaultRetryStatus)
import Curl
import Curl.Auth qualified as Auth
import Curl.Code
import Curl.Cookie qualified as Cookie
import Curl.FTP qualified as FTP
import Curl.HTTP qualified as HTTP
import Curl.Internal qualified as Internal
import Curl.Internal.Decode
import Curl.Internal.Options.Trace (Redaction (..), redactChunk)
import Curl.Internal.Settings (retag)
import Curl.Internal.TLSSession
import Curl.Internal.Types.Cookie
import Curl.Key qualified as Key
import Curl.Low.Share
import Curl.MIME qualified as MIME
import Curl.Mail qualified as Mail
import Curl.Network qualified as Network
import Curl.Retry qualified as Retry
import Curl.SSH qualified as SSH
import Curl.TLS qualified as TLS
import Curl.Test qualified as Test
import Curl.URL qualified as URL
import Data.Bits ((.&.))
import Data.ByteString qualified as BS
import Data.ByteString.Lazy.Char8 qualified as LBS8
import Data.Either (fromRight, isLeft, isRight)
import Data.IORef (newIORef, readIORef, writeIORef)
import Data.Monoid (Any (..))
import Data.Text qualified as Text
import Data.Text.Display (Display, display)
import Data.Time.Clock.POSIX (posixSecondsToUTCTime)
import System.FilePath ((</>))
import System.IO.Temp (withSystemTempDirectory)
import System.OsPath (encodeFS, osp)
import System.Posix.Files (fileMode, getFileStatus)
import Test.Sandwich
import Test.Util (errorCode)

tests :: TopSpec
tests = describe "Pure" $ do
  describe "TLS session store" $ do
    let one = TLSSession{key = "k", shmac = "m", sdata = "dd"}
        two = TLSSession{key = "key", shmac = "", sdata = "data"}
    it "writes each field as a 32-bit big-endian length and its bytes" $
      liftIO $
        encodeSessions [one] `shouldBe` "\0\0\0\1k\0\0\0\1m\0\0\0\2dd"
    it "reads back what it writes" $
      liftIO $
        decodeSessions (encodeSessions [one, two]) `shouldBe` [one, two]
    it "keeps the sessions before one that is cut short" $ liftIO $ do
      let whole = encodeSessions [one, two]
      decodeSessions (BS.take (BS.length whole - 1) whole) `shouldBe` [one]
    it "saves for its owner only, and loads it back" $
      liftIO $
        withSystemTempDirectory "libcurl-hs-tls" $ \dir -> do
          path <- encodeFS (dir </> "sessions")
          (TLS.fileStore path).save "abc"
          (TLS.fileStore path).load >>= (`shouldBe` Just "abc")
          mode <- fileMode <$> getFileStatus (dir </> "sessions")
          (mode .&. 0o077) `shouldBe` 0
    it "loads nothing from a file that does not exist yet" $
      liftIO $
        withSystemTempDirectory "libcurl-hs-tls" $ \dir -> do
          path <- encodeFS (dir </> "sessions")
          (TLS.fileStore path).load >>= (`shouldBe` Nothing)

  describe "Cookies" $ do
    it "parses back every field that it renders" $ liftIO $ do
      let jar =
            Cookie.fromList
              [ Cookie.Cookie "example.com" True "/" True True (Just (posixSecondsToUTCTime 1700000000)) "a" "1"
              , Cookie.Cookie "127.0.0.1" False "/d\233j\224" False False Nothing "b" "v\233"
              ]
      Cookie.parseJar (Cookie.renderJar jar) >>= (`shouldBe` jar)
    it "keeps the cookies of curl's list around a line that does not parse" $
      liftIO $
        map
          (.name)
          ( jarToList
              ( parseNetscapeLines
                  ["127.0.0.1\tFALSE\t/\tFALSE\t0\ta\t1", "broken", "127.0.0.1\tFALSE\t/\tFALSE\t0\tb\t2"]
              )
          )
          `shouldBe` ["a", "b"]

  describe "Settings" $ do
    it "leaves curl's cookie engine off unless a request sets a jar" $ liftIO $ do
      u <- URL.parse "http://example.com"
      let names r = map fst (planned (Internal.mergeDefaults (Test.stubHTTP mempty (\_ -> pure (Test.ok ""))) r))
      ( "CURLOPT_COOKIEFILE" `elem` names (HTTP.get u)
        , "CURLOPT_COOKIEFILE" `elem` names (HTTP.get u <> Cookie.jar mempty)
        )
        `shouldBe` (False, True)
    it "a later header replaces an earlier one of the same name" $ liftIO $ do
      u <- URL.parse "http://example.com"
      let req = HTTP.get u <> HTTP.header "X-A" "1" <> HTTP.header "x-a" "2"
      headerList req `shouldBe` Just "[\"x-a: 2\"]"
    it "sends the ETags of a conditional request in one header" $ liftIO $ do
      u <- URL.parse "http://example.com"
      let req = HTTP.get u <> HTTP.ifNoneMatch [HTTP.ETag "\"a\"", HTTP.ETag "W/\"b\""]
      headerList req `shouldBe` Just "[\"If-None-Match: \\\"a\\\", W/\\\"b\\\"\"]"
    it "refuses a request with no URL, or with one inside forOrigin" $ liftIO $ do
      u <- URL.parse "http://example.com"
      let refusal req = either (\e -> Just (e.setting, e.sent)) (const Nothing) (Test.plan req)
      refusal (timeout 5 :: Request HTTP) `shouldBe` Just (Just "Curl.url", False)
      refusal (HTTP.get u <> forOrigin u (url u)) `shouldBe` Just (Just "Curl.url", False)
    it "refuses a setting inside two different origins" $ liftIO $ do
      a <- URL.parse "http://a.example"
      b <- URL.parse "http://b.example"
      let refusal req = either (\e -> Just (e.setting, e.sent)) (const Nothing) (Test.plan req)
      refusal (HTTP.get a <> forOrigin a (forOrigin b (timeout 5)))
        `shouldBe` Just (Just "Timeout", False)
      refusal (HTTP.get a <> forOrigin a (forOrigin a (timeout 5))) `shouldBe` Nothing
    it "takes the last URL, and the request's over the runner's defaults" $ liftIO $ do
      a <- URL.parse "http://a.example"
      b <- URL.parse "http://b.example"
      let runner = Test.stubHTTP (url a) (\_ -> pure (Test.ok ""))
          sentTo req = lookup "CURLOPT_URL" (planned (Internal.mergeDefaults runner req))
      sentTo (HTTP.get a <> url b) `shouldBe` Just "\"http://b.example/\""
      sentTo (HTTP.get b) `shouldBe` Just "\"http://b.example/\""
      sentTo (timeout 5) `shouldBe` Just "\"http://a.example/\""
    it "refuses a setting that writes one of the library's own options among others" $ liftIO $ do
      u <- URL.parse "http://example.com"
      let r = Test.plan (HTTP.get u <> Internal.setting Clash ())
      either (\e -> (e.code, e.setting, e.sent)) (const (CURLE_OK, Nothing, True)) r
        `shouldBe` (CURLE_BAD_FUNCTION_ARGUMENT, Just "Clash", False)
    it "refuses raw options that make curl follow redirects itself" $ liftIO $ do
      u <- URL.parse "http://example.com"
      let refused s = (.setting) <$> either Just (const Nothing) (Test.plan (HTTP.get u <> s))
      refused (raw "CURLOPT_FOLLOWLOCATION" 1) `shouldBe` Just (Just "CURLOPT_FOLLOWLOCATION")
      refused (raw "CURLOPT_MAXREDIRS" 5) `shouldBe` Just (Just "CURLOPT_MAXREDIRS")
      refused (raw "CURLOPT_POSTREDIR" 7) `shouldBe` Just (Just "CURLOPT_POSTREDIR")
      refused (raw "CURLOPT_UNRESTRICTED_AUTH" 1) `shouldBe` Just (Just "CURLOPT_UNRESTRICTED_AUTH")
      refused (raw "CURLOPT_REDIR_PROTOCOLS_STR" "http,https")
        `shouldBe` Just (Just "CURLOPT_REDIR_PROTOCOLS_STR")
    it "unset removes a setting" $ liftIO $ do
      u <- URL.parse "http://example.com"
      let req = HTTP.get u <> timeout 5 <> unset Key.Timeout
      lookup "Timeout" (Test.entries req) `shouldBe` Nothing
    it "grouping does not change the merge" $ liftIO $ do
      u <- URL.parse "http://example.com"
      let a = timeout 5 <> HTTP.header "X" "1"
          b = unset Key.Timeout <> HTTP.header "X" "2"
          c = timeout 7
          entries s = Test.entries (HTTP.get u <> s)
      entries ((a <> b) <> c) `shouldBe` entries (a <> b <> c)
    it "raw sets an option by its C name, and unsetRaw removes it" $ liftIO $ do
      u <- URL.parse "http://example.com"
      let names s = map fst (planned (HTTP.get u <> s))
          keepIdle = raw "CURLOPT_TCP_KEEPIDLE" 30
      ("CURLOPT_TCP_KEEPIDLE" `elem` names keepIdle) `shouldBe` True
      ("CURLOPT_TCP_KEEPIDLE" `elem` names (keepIdle <> unsetRaw "CURLOPT_TCP_KEEPIDLE"))
        `shouldBe` False
    it "refuses raw for the URL and the method, which the request sets" $ liftIO $ do
      u <- URL.parse "http://example.com"
      let refused s = either (\e -> (e.code, e.setting)) (const (CURLE_OK, Nothing)) (Test.plan (HTTP.get u <> s))
      refused (raw "CURLOPT_URL" "http://other.example")
        `shouldBe` (CURLE_BAD_FUNCTION_ARGUMENT, Just "CURLOPT_URL")
      refused (raw "CURLOPT_CUSTOMREQUEST" "POST")
        `shouldBe` (CURLE_BAD_FUNCTION_ARGUMENT, Just "CURLOPT_CUSTOMREQUEST")
    it "unset takes the key of a setting that several functions share" $ liftIO $ do
      u <- URL.parse "http://example.com"
      let req =
            HTTP.post u
              <> HTTP.body HTTP.textPlain (bytes "x")
              <> unset Key.Upload
      lookup "Upload" (Test.entries req) `shouldBe` Nothing
    it "shows settings by key, and redacts a secret" $ liftIO $ do
      let s = timeout 5 <> Auth.bearer "s3cret" :: Settings HTTP
      display s `shouldBe` "Settings [Timeout 5s, AuthBearer <redacted>]"
    it
      "hides secrets, and takes them in defaults only for one origin or the proxy"
      $ liftIO
      $ do
        u <- URL.parse "https://example.com"
        p <- URL.parse "http://proxy.example.com:8080"
        s <- URL.parse "sftp://example.com/x"
        let cert =
              TLS.ClientCert TLS.PEM (TLS.CertFile [osp|c.pem|]) (Just (TLS.CertBlob "s3cret")) (Just "s3cret")
            http :: [Settings HTTP]
            http =
              [ Auth.bearer "s3cret"
              , Auth.credentials (Auth.Credentials "u" "s3cret")
              , Auth.awsSigV4 "s3cret" Nothing Nothing
              , HTTP.header "Authorization" "s3cret"
              , HTTP.header "Cookie" "s3cret"
              , HTTP.secretHeader "X-Api-Key" "s3cret"
              , TLS.clientCert cert
              , TLS.forProxy (TLS.clientCert cert)
              , Network.proxy (Network.Proxy p (Just (Auth.Credentials "u" "s3cret")) False mempty)
              , Network.proxy
                  (Network.Proxy p Nothing False (HTTP.fromHeaderList [("Proxy-Authorization", "s3cret")]))
              ]
            sftp = SSH.keys [osp|id.pub|] [osp|id|] (Just "s3cret") :: Settings SFTP
            shows' :: Display a => a -> Bool
            shows' = Text.isInfixOf "s3cret" . display
            inDefaults :: IsProtocol q => Request q -> Settings q -> Bool
            inDefaults req d =
              isRight (Test.plan (Internal.mergeDefaults (Test.stubHTTP (retag d) (\_ -> pure (Test.ok ""))) req))
        map display (filter shows' http) `shouldBe` []
        shows' sftp `shouldBe` False
        let planShows :: IsProtocol q => Request q -> Bool
            planShows = any (Text.isInfixOf "s3cret" . snd) . planned
        map display (filter (planShows . (HTTP.get u <>)) http) `shouldBe` []
        planShows (transfer SFTP s <> sftp) `shouldBe` False
        map (inDefaults (HTTP.get u)) http `shouldBe` (replicate 7 False <> replicate 3 True)
        inDefaults (transfer SFTP s) sftp `shouldBe` False
        map (inDefaults (HTTP.get u) . forOrigin u) http `shouldBe` map (const True) http
    it "hides cookie values from Test.entries" $ liftIO $ do
      u <- URL.parse "http://example.com"
      jar <- Cookie.parseJar "example.com\tFALSE\t/\tFALSE\t0\tsession\ts3cret\n"
      let shown = lookup "CookieJar" (Test.entries (HTTP.get u <> Cookie.jar jar))
      fmap (Text.isInfixOf "s3cret") shown `shouldBe` Just False
    it "hides a bearer token from display, Test.entries and Test.plan" $ liftIO $ do
      let s = Auth.bearer "s3cret" :: Settings HTTP
      Text.isInfixOf "s3cret" (display s) `shouldBe` False
      u <- URL.parse "http://example.com"
      lookup "AuthBearer" (Test.entries (HTTP.get u <> s)) `shouldBe` Just "<redacted>"
      lookup "CURLOPT_XOAUTH2_BEARER" (planned (HTTP.get u <> s)) `shouldBe` Just "<redacted>"
    it "hides a URL's password from Test.plan" $ liftIO $ do
      u <- URL.parse "http://ada:s3cret@example.com"
      lookup "CURLOPT_URL" (planned (HTTP.get u))
        `shouldBe` Just "\"http://ada:<redacted>@example.com/\""

  describe "Elaboration" $ do
    it "forProtocol reaches its protocol and no other" $ liftIO $ do
      h <- URL.parse "http://example.com"
      f <- URL.parse "ftp://example.com/"
      let runner = Test.stubHTTP (forProtocol HTTP (HTTP.userAgent "agent")) (\_ -> pure (Test.ok ""))
          names req = map fst (planned (Internal.mergeDefaults runner req))
      ("CURLOPT_USERAGENT" `elem` names (HTTP.get h)) `shouldBe` True
      ("CURLOPT_USERAGENT" `elem` names (transfer FTP f)) `shouldBe` False
    it "sends HTTP.body's content type until another upload replaces it" $ liftIO $ do
      u <- URL.parse "http://example.com"
      let json = HTTP.body HTTP.applicationJSON (bytes "{}")
          sendsJSON s =
            any
              (\(n, v) -> n == "CURLOPT_HTTPHEADER" && "application/json" `Text.isInfixOf` v)
              (planned (HTTP.post u <> s))
      sendsJSON json `shouldBe` True
      sendsJSON (json <> upload (bytes "x")) `shouldBe` False
      sendsJSON (json <> HTTP.header "Content-Type" "text/plain") `shouldBe` False
    it "answers each protocol from its own stub handler" $ liftIO $ do
      f <- URL.parse "file:///x"
      h <- URL.parse "http://example.com"
      let runner =
            Test.stub
              mempty
              [ Test.handler (\(_ :: Request File) -> pure (Test.blank 0 "file"))
              , Test.handler (\(_ :: Request HTTP) -> pure (Test.ok "http"))
              ]
      a <- fetch runner (transfer File f)
      b <- fetch runner (HTTP.get h)
      (a.body, b.body) `shouldBe` ("file", "http")
    it "drops a WebSocket stall timeout from the defaults, and keeps the request's" $ liftIO $ do
      u <- URL.parse "ws://example.com"
      let runner = Test.stub (stallTimeout 5) []
          names req = map fst (planned (Internal.mergeDefaults runner req))
      ("CURLOPT_LOW_SPEED_TIME" `elem` names (transfer WS u)) `shouldBe` False
      ("CURLOPT_LOW_SPEED_TIME" `elem` names (transfer WS u <> stallTimeout 5)) `shouldBe` True
    it "caps fetch with a maxInMemory inside forOrigin" $ liftIO $ do
      u <- URL.parse "http://example.com"
      let runner = Test.stubHTTP mempty (\_ -> pure (Test.ok (LBS8.replicate 100000 'x')))
      r <- try (fetch runner (HTTP.get u <> forOrigin u (maxInMemory 1000)))
      errorCode r `shouldBe` CURLE_FILESIZE_EXCEEDED
    it "keeps a body past its Content-Length, and caps it with maxInMemory" $ liftIO $ do
      u <- URL.parse "http://example.com"
      let long = LBS8.fromChunks ["abcd", "efgh", "ijkl"]
          runner = Test.stubHTTP mempty (\_ -> pure (Test.reply HTTP.OK [("Content-Length", "4")] long))
      r <- fetch runner (HTTP.get u)
      r.body `shouldBe` "abcdefghijkl"
      capped <- try (fetch runner (HTTP.get u <> maxInMemory 6))
      errorCode capped `shouldBe` CURLE_FILESIZE_EXCEEDED
    it "caps readAll" $ liftIO $ do
      u <- URL.parse "http://example.com"
      let runner = Test.stubHTTP mempty (\_ -> pure (Test.ok (LBS8.replicate 100000 'x')))
      r <- try (withResponse runner (HTTP.get u) (readAll 1000 . (.body)))
      errorCode r `shouldBe` CURLE_FILESIZE_EXCEEDED
    it "points TLS settings at the proxy with TLS.forProxy" $ liftIO $ do
      u <- URL.parse "https://example.com"
      let names s = map fst (planned (HTTP.get u <> s))
          ca = TLS.caBundle (TLS.CertFile [osp|ca.pem|])
      ("CURLOPT_CAINFO" `elem` names ca, "CURLOPT_PROXY_CAINFO" `elem` names ca) `shouldBe` (True, False)
      ( "CURLOPT_CAINFO" `elem` names (TLS.forProxy ca)
        , "CURLOPT_PROXY_CAINFO" `elem` names (TLS.forProxy ca)
        )
        `shouldBe` (False, True)
    it "maps the connection and DNS settings to curl's units" $ liftIO $ do
      u <- URL.parse "http://example.com"
      let sent s = planned (HTTP.get u <> s)
      sent Network.freshConnect `shouldContain` [("CURLOPT_FRESH_CONNECT", "1")]
      sent Network.forbidReuse `shouldContain` [("CURLOPT_FORBID_REUSE", "1")]
      sent (Network.maxConnectionIdle 30) `shouldContain` [("CURLOPT_MAXAGE_CONN", "30")]
      sent (Network.maxConnectionLifetime 0.2) `shouldContain` [("CURLOPT_MAXLIFETIME_CONN", "1")]
      sent (Network.dnsServers ["10.0.0.1", "[::1]:53"])
        `shouldContain` [("CURLOPT_DNS_SERVERS", "\"10.0.0.1,[::1]:53\"")]
      sent (Network.dnsCache (Network.DNSCacheFor 5)) `shouldContain` [("CURLOPT_DNS_CACHE_TIMEOUT", "5")]
      sent (Network.dnsCache Network.DNSCacheForever)
        `shouldContain` [("CURLOPT_DNS_CACHE_TIMEOUT", "-1")]
      sent (Network.happyEyeballsTimeout 0.3)
        `shouldContain` [("CURLOPT_HAPPY_EYEBALLS_TIMEOUT_MS", "300")]
    it "maps the TLS settings to curl's options, for the server and the proxy" $ liftIO $ do
      u <- URL.parse "https://example.com"
      let opts s = planned (HTTP.get u <> s)
          der =
            TLS.ClientCert
              { TLS.format = TLS.DER
              , TLS.cert = TLS.CertFile [osp|c.der|]
              , TLS.key = Just (TLS.CertFile [osp|k.der|])
              , TLS.password = Nothing
              }
          tls =
            TLS.clientCert der
              <> TLS.caPath [osp|certs|]
              <> TLS.crlFile [osp|crl.pem|]
              <> TLS.ciphers ["A", "B"]
              <> TLS.tls13Ciphers ["C"]
              <> TLS.insecure
          server =
            [ ("CURLOPT_SSLCERTTYPE", quoted "DER")
            , ("CURLOPT_SSLKEYTYPE", quoted "DER")
            , ("CURLOPT_CAPATH", quoted "certs")
            , ("CURLOPT_CRLFILE", quoted "crl.pem")
            , ("CURLOPT_SSL_CIPHER_LIST", quoted "A:B")
            , ("CURLOPT_TLS13_CIPHERS", quoted "C")
            , ("CURLOPT_SSL_VERIFYPEER", "0")
            , ("CURLOPT_SSL_VERIFYHOST", "0")
            ]
          proxied = [(Text.replace "CURLOPT_" "CURLOPT_PROXY_" n, v) | (n, v) <- server]
      filter (`elem` server) (opts tls) `shouldBe` server
      filter (`elem` proxied) (opts (TLS.forProxy tls)) `shouldBe` proxied
      filter ((`elem` map fst server) . fst) (opts (TLS.forProxy tls)) `shouldBe` []
    it "reads the key from a P12 bundle, with no key type" $ liftIO $ do
      u <- URL.parse "https://example.com"
      let bundle =
            TLS.ClientCert
              { TLS.format = TLS.P12
              , TLS.cert = TLS.CertFile [osp|c.p12|]
              , TLS.key = Nothing
              , TLS.password = Just "pw"
              }
          names = map fst (planned (HTTP.get u <> TLS.clientCert bundle))
      filter (Text.isPrefixOf "CURLOPT_SSL") names `shouldBe` ["CURLOPT_SSLCERT", "CURLOPT_SSLCERTTYPE"]
      either
        (const Nothing)
        (lookup "CURLOPT_SSLCERTTYPE")
        (Test.plan (HTTP.get u <> TLS.clientCert bundle))
        `shouldBe` Just (quoted "P12")
    it "keeps OCSP stapling and curves on the server under TLS.forProxy" $ liftIO $ do
      u <- URL.parse "https://example.com"
      let opts s = planned (HTTP.get u <> s)
          tls = TLS.verifyStatus <> TLS.curves ["X25519", "P-256"]
          expected = [("CURLOPT_SSL_VERIFYSTATUS", "1"), ("CURLOPT_SSL_EC_CURVES", quoted "X25519:P-256")]
      filter (`elem` expected) (opts tls) `shouldBe` expected
      filter (`elem` expected) (opts (TLS.forProxy tls)) `shouldBe` expected
    it "sets each TLS option's bit from curl's header" $ liftIO $ do
      u <- URL.parse "https://example.com"
      let plan = Test.plan (HTTP.get u <> TLS.options [TLS.EarlyData])
      either (const Nothing) (lookup "CURLOPT_SSL_OPTIONS") plan `shouldBe` Just "64"
    it "merges addDefaults after the runner's own defaults" $ liftIO $ do
      u <- URL.parse "http://example.com"
      let runner = addDefaults (HTTP.userAgent "b") (Test.stubHTTP (HTTP.userAgent "a") (\_ -> pure (Test.ok "")))
      lookup "HTTPUserAgent" (Test.entries (Internal.mergeDefaults runner (HTTP.get u)))
        `shouldBe` Just "\"b\""
    it "takes the settings of one protocol in the defaults" $ liftIO $ do
      u <- URL.parse "ftp://example.com/dir/"
      let defaults = FTP.createMissingDirs <> HTTP.range 0 (Just 10)
          names = map fst (planned (Internal.mergeDefaults (Test.stub defaults []) (transfer FTP u)))
      ("CURLOPT_FTP_CREATE_MISSING_DIRS" `elem` names) `shouldBe` True
    it "takes an HTTP-only setting in the defaults without forProtocol" $ liftIO $ do
      u <- URL.parse "http://example.com"
      let runner = Test.stubHTTP HTTP.expectSuccess (\_ -> pure (Test.reply HTTP.InternalServerError [] "no"))
      r <- try (fetch runner (HTTP.get u))
      either (\(e :: HTTP.StatusError) -> Just e.response.code) (const Nothing) r
        `shouldBe` Just HTTP.InternalServerError
    it "leaves the value namespace to the program, with protocols as types" $ liftIO $ do
      getAny (Any True <> Any False) `shouldBe` True
      u <- URL.parse "ftp://example.com/"
      let names = map fst (planned (transfer FTP u <> timeout 5))
      ("CURLOPT_TIMEOUT_MS" `elem` names) `shouldBe` True
    it "refuses a header value with a line break" $ liftIO $ do
      u <- URL.parse "http://example.com"
      shouldBeLeft (Test.plan (HTTP.get u <> HTTP.header "X" "a\r\nEvil: 1"))
    it "refuses a line break in every value that becomes a line of the request" $ liftIO $ do
      u <- URL.parse "http://example.com"
      p <- URL.parse "http://proxy.example:3128"
      m <- URL.parse "smtp://example.com"
      let evil = "a\r\nEvil: 1"
          proxyHeader = HTTP.fromHeaderList [("X-Proxy", evil)]
      mapM_
        (shouldBeLeft . Test.plan . (HTTP.get u <>))
        [ HTTP.userAgent "a\r\nEvil: 1"
        , Auth.bearer "t\r\nEvil: 1"
        , Network.proxy (Network.Proxy p Nothing False proxyHeader)
        , MIME.body [MIME.field "a\r\nEvil: 1" "v"]
        ]
      shouldBeLeft
        (Test.plan (transfer SMTP m <> Mail.envelope (Mail.Envelope "a@x>\r\nRCPT TO:<b@y" [] False)))
    it "removes curl's form type from an empty POST" $ liftIO $ do
      u <- URL.parse "http://example.com"
      lookup "CURLOPT_HTTPHEADER" (planned (HTTP.post u)) `shouldBe` Just "[\"Content-Type:\"]"
    it "treats a raw option that holds a secret as sensitive, unless it goes to the proxy" $ liftIO $ do
      u <- URL.parse "http://example.com"
      let userpwd = raw "CURLOPT_USERPWD" ("u:s3cret" :: Text.Text) :: Settings HTTP
          proxyUserpwd = raw "CURLOPT_PROXYUSERPWD" ("u:s3cret" :: Text.Text) :: Settings HTTP
          inDefaults d =
            isRight
              (Test.plan (Internal.mergeDefaults (Test.stubHTTP (retag d) (\_ -> pure (Test.ok ""))) (HTTP.get u)))
      Text.isInfixOf "s3cret" (display userpwd) `shouldBe` False
      (inDefaults userpwd, inDefaults proxyUserpwd) `shouldBe` (False, True)
    it "refuses a method that is not a token" $ liftIO $ do
      u <- URL.parse "http://example.com"
      shouldBeLeft (Test.plan (HTTP.request "GET X" u))
    it "refuses a HEAD with an upload" $ liftIO $ do
      u <- URL.parse "http://example.com"
      shouldBeLeft (Test.plan (HTTP.head u <> upload (bytes "x")))
    it "refuses a bearer token in defaults outside forOrigin" $ liftIO $ do
      api <- URL.parse "https://api.example.com"
      other <- URL.parse "https://other.example.com"
      let unscoped = Test.stubHTTP (forProtocol HTTP (Auth.bearer "t")) (\_ -> pure (Test.ok ""))
          scoped = Test.stubHTTP (forOrigin api (forProtocol HTTP (Auth.bearer "t"))) (\_ -> pure (Test.ok ""))
          planFor r u = Test.plan (Internal.mergeDefaults r (HTTP.get u))
          hasBearer = either (const False) (elem "CURLOPT_XOAUTH2_BEARER" . map fst)
      shouldBeLeft (planFor unscoped api)
      shouldBeRight (planFor scoped api)
      hasBearer (planFor scoped api) `shouldBe` True
      hasBearer (planFor scoped other) `shouldBe` False
    it "puts bearer and Auth.methods together in CURLOPT_HTTPAUTH" $ liftIO $ do
      u <- URL.parse "http://example.com"
      let p = Test.plan (HTTP.get u <> Auth.bearer "t" <> Auth.methods [Auth.Digest])
      (lookup "CURLOPT_HTTPAUTH" =<< either (const Nothing) Just p)
        `shouldBe` Just "CURLAUTH_DIGEST|CURLAUTH_BEARER"

    it "maps the HTTP settings to their curl options" $ liftIO $ do
      u <- URL.parse "http://example.com"
      let set s = planned (HTTP.get u <> s)
          opt n s = lookup n (set s)
      opt "CURLOPT_EXPECT_100_TIMEOUT_MS" (HTTP.expect100Timeout 2.5) `shouldBe` Just "2500"
      opt "CURLOPT_PATH_AS_IS" HTTP.pathAsIs `shouldBe` Just "1"
      opt "CURLOPT_REQUEST_TARGET" (HTTP.requestTarget "*") `shouldBe` Just "\"*\""
      opt "CURLOPT_HTTP_CONTENT_DECODING" HTTP.keepEncoded `shouldBe` Just "0"
      opt "CURLOPT_ACCEPT_ENCODING" (HTTP.acceptEncoding [HTTP.Gzip] <> HTTP.keepEncoded)
        `shouldBe` Just "\"gzip\""
      opt "CURLOPT_UNRESTRICTED_AUTH" Auth.unrestricted `shouldBe` Nothing
      opt "CURLOPT_HTTPAUTH" (Auth.methods [Auth.NTLM, Auth.Only])
        `shouldBe` Just "CURLAUTH_NTLM|CURLAUTH_ONLY"
      opt "CURLOPT_HTTPAUTH" (Auth.methods []) `shouldBe` Nothing
      opt "CURLOPT_PROXYAUTH" (Auth.proxyMethods []) `shouldBe` Nothing
    it "refuses a request target with a space or a line break" $ liftIO $ do
      u <- URL.parse "http://example.com"
      map (isLeft . Test.plan . (HTTP.get u <>) . HTTP.requestTarget) ["*", "/a b", "/a\r\nEvil: 1"]
        `shouldBe` [False, True, True]
    it "plans on a runner's resolved defaults as on the merged request" $ liftIO $ do
      u <- URL.parse "https://example.com"
      other <- URL.parse "https://other.example.com"
      let defaults =
            [ mempty
            , timeout 5 <> raw "CURLOPT_TCP_KEEPIDLE" 30
            , forProtocol HTTP HTTP.keepEncoded
            , forOrigin other (timeout 1)
            , Auth.unrestricted
            ]
          requests =
            [ HTTP.get u
            , HTTP.get u <> HTTP.acceptEncoding [HTTP.Gzip] <> raw "CURLOPT_TCP_KEEPIDLE" 60
            , HTTP.get u <> forOrigin u (timeout 2)
            , HTTP.get u <> forOrigin u (timeout 2) <> forOrigin other (timeout 3)
            ]
          onRunner d req =
            let r = Test.stubHTTP d (\_ -> pure (Test.ok ""))
                written p = [(Text.intercalate ", " w.names, w.shown) | w <- p.writes]
             in ( either (Left . displayException) (Right . written) (Internal.planOn r req)
                , either (Left . displayException) Right (Test.plan (Internal.mergeDefaults r req))
                )
      sequence_ [uncurry shouldBe (onRunner d req) | d <- defaults, req <- requests]
    it "refuses Auth.unrestricted in defaults outside forOrigin" $ liftIO $ do
      api <- URL.parse "https://api.example.com"
      let planWith d = Test.plan (Internal.mergeDefaults (Test.stubHTTP d (\_ -> pure (Test.ok ""))) (HTTP.get api))
      shouldBeLeft (planWith Auth.unrestricted)
      shouldBeRight (planWith (forOrigin api Auth.unrestricted))
      shouldBeRight (Test.plan (HTTP.get api <> Auth.unrestricted))

  describe "Trace redaction" $ do
    let run =
          snd
            . foldl
              (\(st, out) c -> let (o, st') = redactChunk [] st c in (st', out <> o))
              (Redaction "" False, "")
    it "redacts a secret header that one event splits" $ liftIO $ do
      run ["GET / HTTP/1.1\r\nAuthori", "zation: Bearer tok\r\nX: y\r\n"]
        `shouldBe` "GET / HTTP/1.1\r\nAuthorization: <redacted>\r\nX: y\r\n"
      run ["Authorization: Bear", "er tok\r\n"] `shouldBe` "Authorization: <redacted>\r\n"
    it "redacts the arguments of a command that logs in" $ liftIO $ do
      run ["USER ada\r\n", "PASS s3cret\r\n"] `shouldBe` "USER ada\r\nPASS <redacted>\r\n"
      run ["A001 LOGIN ada s3cret\r\n"] `shouldBe` "A001 LOGIN <redacted>\r\n"
      run ["AUTH LOGIN\r\n", "YWRh\r\n", "czNjcmV0\r\n", "MAIL FROM:<ada@example.com>\r\n", "QUIT\r\n"]
        `shouldBe` "AUTH LOGIN\r\n<redacted>\r\n<redacted>\r\nMAIL FROM:<ada@example.com>\r\nQUIT\r\n"

  describe "Errors" $ do
    it "classifies an error by its code" $ liftIO $ do
      let classes e = (isTimeout e, isConnectFailure e, isTLSFailure e, isTransient e)
      classes (Test.failWith CURLE_OPERATION_TIMEDOUT) `shouldBe` (True, False, False, True)
      classes (Test.failWith CURLE_COULDNT_CONNECT) `shouldBe` (False, True, False, True)
      classes (Test.failWith CURLE_COULDNT_RESOLVE_HOST) `shouldBe` (False, True, False, False)
      classes (Test.failWith CURLE_PEER_FAILED_VERIFICATION) `shouldBe` (False, False, True, False)
      classes (Test.failWith CURLE_BAD_FUNCTION_ARGUMENT) `shouldBe` (False, False, False, False)
    it "retries an error exactly when isTransient accepts it" $ liftIO $ do
      let retried e = do
            act <- Retry.transient defaultRetryStatus (Retry.Error e)
            pure (case act of ConsultPolicy -> True; _ -> False)
      ftp <- URL.parse "ftp://example.com/f"
      let errors =
            map Test.failWith [CURLE_RECV_ERROR, CURLE_COULDNT_RESOLVE_HOST, CURLE_SSL_CONNECT_ERROR]
              <> [(Test.failWith CURLE_FTP_COULDNT_RETR_FILE){responseCode = Just 450, url = Just ftp}]
      mapM retried errors >>= (`shouldBe` map isTransient errors)
      map isTransient errors `shouldBe` [True, False, False, True]
    it "takes a 4xx reply code as transient for FTP only" $ liftIO $ do
      ftp <- URL.parse "ftp://example.com/f"
      http <- URL.parse "http://example.com/f"
      let failed u c = (Test.failWith c){responseCode = Just 404, url = Just u}
      map
        isTransient
        [ failed ftp CURLE_FTP_COULDNT_RETR_FILE
        , failed http CURLE_WRITE_ERROR
        , failed http CURLE_FILESIZE_EXCEEDED
        , (Test.failWith CURLE_WRITE_ERROR){responseCode = Just 404}
        ]
        `shouldBe` [True, False, False, False]

  describe "Content codings" $
    it "reads the codings of a Content-Encoding, and refuses an unknown one" $
      liftIO $ do
        either (const Nothing) Just (contentCodings "gzip, X-GZIP,br , zstd")
          `shouldBe` Just [HTTP.Gzip, HTTP.Gzip, HTTP.Brotli, HTTP.Zstd]
        shouldBeLeft (contentCodings "gzip, snappy")

  describe "Test accessors" $
    it "show a stub's handler the method, headers, body and settings it gets" $
      liftIO $ do
        u <- URL.parse "https://example.com"
        seen <- newIORef Nothing
        let s = Test.stubHTTP (timeout 9) $ \req -> do
              b <- Test.body req
              writeIORef seen (Just (Test.method req, Test.headers req, b, Test.setting Key.Timeout req))
              pure (Test.ok "")
        _ <- fetch s (HTTP.put u <> HTTP.secretHeader "X-Api-Key" "k" <> upload "abc")
        readIORef seen >>= (`shouldBe` Just (HTTP.PUT, [("X-Api-Key", "k")], Just "abc", Just 9))

  describe "Status checks" $ do
    let answer status b = Test.stubHTTP mempty (\_ -> pure (Test.reply status [] b))
    it "passes a 2xx response through" $ liftIO $ do
      u <- URL.parse "https://example.com"
      r <- fetch (answer HTTP.OK "fine") (HTTP.get u)
      either (const Nothing) (Just . (.body)) (HTTP.checkStatus r) `shouldBe` Just "fine"
      r.url `shouldBe` u
    it "turns another status into a StatusError, with its body cut at 64 KiB" $ liftIO $ do
      u <- URL.parse "https://example.com"
      r <- fetch (answer HTTP.NotFound (LBS8.replicate 100_000 'x')) (HTTP.get u)
      either
        (\e -> Just (e.response.code, BS.length e.response.body))
        (const Nothing)
        (HTTP.checkStatus r)
        `shouldBe` Just (HTTP.NotFound, 65536)
    it "lets one request opt out of a runner's expectSuccess" $ liftIO $ do
      u <- URL.parse "https://example.com"
      let strict = addDefaults (forProtocol HTTP HTTP.expectSuccess) (answer HTTP.NotFound "gone")
      thrown <- try (fetch strict (HTTP.get u))
      either (\(e :: HTTP.StatusError) -> Just e.response.code) (const Nothing) thrown
        `shouldBe` Just HTTP.NotFound
      r <- fetch strict (HTTP.get u <> unset Key.HTTPExpectSuccess)
      r.code `shouldBe` HTTP.NotFound

  describe "URL" $ do
    it "normalises" $ liftIO $ do
      u <- URL.parse "HTTP://Example.COM"
      URL.render u `shouldBe` "http://example.com/"
    it "escapes a slash inside a path segment" $ liftIO $ do
      u <- URL.parse "http://example.com/base/"
      (Text.toLower <$> URL.get URL.Path (URL.appendPath ["a/b", "c"] u)) `shouldBe` Just "/base/a%2fb/c"
    it "adds query parameters" $ liftIO $ do
      u <- URL.parse "http://example.com/"
      URL.get URL.Query (URL.addQuery [("q", "a b"), ("n", "1")] u) `shouldBe` Just "q=a+b&n=1"
    it "displays a StatusError without its body" $ liftIO $ do
      u <- URL.parse "http://example.com"
      let s =
            Test.stubHTTP
              mempty
              (\_ -> pure (Test.reply HTTP.InternalServerError [] (LBS8.replicate 100000 'x')))
      r <- try (fetch s (HTTP.get u <> HTTP.expectSuccess))
      either
        ( \(e :: HTTP.StatusError) -> (displayException e == Text.unpack (display e), Text.length (display e) < 1000)
        )
        (const (False, False))
        r
        `shouldBe` (True, True)
    it "displays a refusal before the transfer without an attempt" $ liftIO $ do
      u <- URL.parse "http://example.com"
      let s = addDefaults (Auth.bearer "t") (Test.stubHTTP mempty (\_ -> pure (Test.ok "")))
          failing = Test.stubHTTP mempty (\_ -> throwIO (Test.failWith CURLE_COULDNT_CONNECT))
          shown r =
            either
              (\(e :: Error) -> Text.takeWhileEnd (/= '(') (Text.takeWhile (/= '\n') (display e)))
              (const "")
              r
      refused <- try (fetch s (HTTP.get u))
      shown refused `shouldBe` "http://example.com/)"
      failed <- try (fetch failing (HTTP.get u))
      shown failed `shouldBe` "http://example.com/, attempt 1)"
    it "displays a proxy URL with its password redacted" $ liftIO $ do
      u <- URL.parseWith [URL.NonSupportedScheme] "socks5h://ada:s3cret@proxy.example.com:1080"
      let shown = display u
      (Text.isInfixOf "s3cret" shown, Text.isInfixOf "<redacted>" shown) `shouldBe` (False, True)
    it "hides only the password from Show" $ liftIO $ do
      u <- URL.parse "https://user:s3cret@example.com/"
      show u `shouldBe` "URL \"https://user:<redacted>@example.com/\""
      Text.isInfixOf "s3cret" (URL.render u) `shouldBe` True
      v <- URL.parse "https://example.com/a?b"
      show v `shouldBe` "URL \"https://example.com/a?b\""
    it "rejects a broken URL as a malformed one" $ liftIO $ do
      r <- try (URL.parse "http://[")
      errorCode r `shouldBe` CURLE_URL_MALFORMAT
    it "refuses a NUL inside a URL" $ liftIO $ do
      r <- try (URL.parse "http://example.com/a\NULb")
      errorCode r `shouldBe` CURLE_BAD_FUNCTION_ARGUMENT

headerList :: Request HTTP -> Maybe Text.Text
headerList req = lookup "CURLOPT_HTTPHEADER" (planned req)

-- | The options of a plan, or none for a refused request.
planned :: IsProtocol p => Request p -> [(Text.Text, Text.Text)]
planned = fromRight [] . Test.plan

data Clash

instance Internal.KnownOption Clash where
  type Value Clash = ()
  writes () = [Internal.Write ["CURLOPT_VERBOSE", "CURLOPT_WRITEFUNCTION"] "<clash>" (\_ _ -> pure ())]

-- | A text option's value as a plan shows it.
quoted :: Text.Text -> Text.Text
quoted = Text.pack . show
