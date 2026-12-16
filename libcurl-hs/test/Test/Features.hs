{-# LANGUAGE QuasiQuotes #-}

module Test.Features (tests) where

import Control.Concurrent (threadDelay)
import Control.Concurrent.Async qualified as Async
import Control.Concurrent.STM
import Control.Exception (ErrorCall (..), SomeException, finally, throwIO, try)
import Control.Monad (replicateM, replicateM_, unless, void, when)
import Control.Monad.IO.Class (liftIO)
import Control.Retry (constantDelay, limitRetries, rsIterNumber)
import Curl
import Curl.Code
import Curl.Connection qualified as Connection
import Curl.HSTS qualified as HSTS
import Curl.HTTP qualified as HTTP
import Curl.Internal qualified as Internal
import Curl.Library qualified as Library
import Curl.Low.Callback qualified as C
import Curl.MIME qualified as MIME
import Curl.Network qualified as Network
import Curl.RTSP qualified as RTSP
import Curl.Retry qualified as Retry
import Curl.SSH qualified as SSH
import Curl.Session qualified as Session
import Curl.TLS qualified as TLS
import Curl.Trace qualified as Trace
import Curl.URL qualified as URL
import Curl.Utils.Test (HasServer, onServer, within)
import Curl.WebSocket qualified as WebSocket
import Data.ByteString qualified as BS
import Data.Either (isLeft)
import Data.IORef
import Data.List (sort)
import Data.Text qualified as Text
import Data.Time (UTCTime (..), fromGregorian)
import Foreign (nullPtr)
import GHC.Conc.Sync (ThreadStatus (..), listThreads, threadLabel, threadStatus)
import System.Directory.OsPath (removeFile)
import System.Environment (lookupEnv)
import System.File.OsPath (openTempFile)
import System.IO (hClose)
import System.OsPath (osp)
import System.Timeout qualified as System
import Test.Sandwich
import Test.Server
  ( serving
  , withBadSocksServer
  , withRTSPServer
  , withSSHServer
  , withTLSServer
  , withWebSocketServer
  )
import Test.Util (at, errorCode, listReader, refusal, retries, tracing, urlAt)

tests :: HasServer context => SpecFree context IO ()
tests = describe "Features" $ do
  it "fails a broken body, also under a retry" $ serving "/broken" $ \u -> do
    let policy = retries 3
    r <- try (fetch fresh (HTTP.get u <> policy))
    shouldBeLeft (r :: Either Error (Response HTTP BS.ByteString))

  it "resolves through dnsServers, or refuses it without c-ares" $ serving "/hello" $ \u -> do
    r <- within 10 (try (fetch fresh (HTTP.get u <> Network.dnsServers ["127.0.0.1"])))
    case r of
      Just (Right resp) -> resp.body `shouldBe` "hello"
      Just (Left (e :: Error)) -> do
        e.setting `shouldBe` Just "CURLOPT_DNS_SERVERS"
        (e.code `elem` [CURLE_NOT_BUILT_IN, CURLE_UNKNOWN_OPTION]) `shouldBe` True
      Nothing -> expectationFailure "hung"

  it "keeps the redirect chain" $ serving "/redirect" $ \u -> do
    r <- fetch fresh (HTTP.get u)
    map (.status) r.meta.redirects `shouldBe` [HTTP.Found]
    map (.url) r.meta.redirects `shouldBe` [u]

  it "streams a MIME part from a thread of its own" $ serving "/echo" $ \u -> do
    let pieces = ["first-chunk|", "second-chunk|", "third-chunk"]
        part = MIME.stream "f" Nothing (listReader pieces)
    r <- fetch fresh (HTTP.post u <> MIME.body [part])
    BS.isInfixOf (BS.concat pieces) r.body `shouldBe` True

  it "feeds each streamed MIME part its own bytes, nested or not" $ serving "/echo" $ \u -> do
    let streamed n b = MIME.stream n Nothing (listReader [b])
        parts =
          [ streamed "a" "alpha-bytes"
          , MIME.nested "n" [MIME.field "x" "plain", streamed "b" "beta-bytes"]
          , streamed "c" "gamma-bytes"
          ]
    r <- fetch fresh (HTTP.post u <> MIME.body parts)
    let at' s = BS.length (fst (BS.breakSubstring s r.body))
        named n = BS.length (fst (BS.breakSubstring ("name=\"" <> n <> "\"") r.body))
        ordered = case map at' ["alpha-bytes", "beta-bytes", "gamma-bytes"] of
          [a, b, c] -> named "a" < a && a < named "n" && named "b" < b && b < named "c" && named "c" < c
          _ -> False
    ordered `shouldBe` True

  it "refuses a NUL inside a nested MIME part's name" $ liftIO $ do
    u <- URL.parse "http://127.0.0.1:1/"
    let parts = [MIME.nested "outer" [MIME.field "a\NULb" "x"]]
    r <- try (fetch fresh (HTTP.post u <> MIME.body parts))
    errorCode (r :: Either Error (Response HTTP BS.ByteString))
      `shouldBe` CURLE_BAD_FUNCTION_ARGUMENT

  it "traces headers, with secrets redacted" $ onServer $ \port -> do
    u <- at port "/hello"
    ((), es) <- tracing Trace.defaultConfig $ \traced ->
      void
        ( fetch
            fresh
            ( HTTP.get u
                <> traced
                <> HTTP.header "Authorization" "Bearer s3cret"
                <> HTTP.secretHeader "X-Api-Key" "s3cret"
            )
        )
    let out = BS.concat [e.bytes | e <- es, e.kind == Trace.HeaderOut]
    BS.isInfixOf "GET /hello" out `shouldBe` True
    BS.isInfixOf "s3cret" out `shouldBe` False

  it "traces curl's own logging of adding a transfer and starting a frame" $
    onServer $ \port -> withWebSocketServer $ \wsPort -> do
      u <- at port "/hello"
      w <- urlAt "ws" wsPort "/"
      ((), es) <- (Library.traceConfig "multi,ws" >>) . (`finally` Library.traceConfig "-all") $
        tracing Trace.defaultConfig $ \traced ->
          Session.with Session.defaultConfig $ \s -> do
            void (fetch s (HTTP.get u <> traced))
            WebSocket.with s (transfer WS w <> traced) $ \ws ->
              ws.send (WebSocket.Text "hello") >> void ws.receive
      let logged t = any (BS.isInfixOf t . (.bytes)) es
      (logged "added to multi", logged "curl_ws_start_frame") `shouldBe` (True, True)

  it "sends trailers after an upload of unknown size" $ onServer $ \port -> do
    u <- at port "/echo"
    reader <- listReader ["payload"]
    (r, es) <-
      tracing Trace.defaultConfig{Trace.includeData = True} $ \traced ->
        fetch
          fresh
          ( HTTP.post u
              <> upload (HTTP.trailing (pure [("X-Checksum", "abc")]) (oneShot Nothing reader))
              <> HTTP.header "Content-Type" "text/plain"
              <> traced
          )
    r.body `shouldBe` "payload"
    let sent = BS.concat [e.bytes | e <- es, e.kind == Trace.DataOut]
    BS.isInfixOf "X-Checksum: abc" sent `shouldBe` True

  it "keeps a shared HSTS cache through a transfer" $ serving "/hello" $ \u -> do
    let expiry = UTCTime (fromGregorian 2030 1 2) 3600
        given =
          [ HSTS.Entry{HSTS.host = "other.test", HSTS.includeSubdomains = True, HSTS.expires = Nothing}
          , HSTS.Entry{HSTS.host = "dated.test", HSTS.includeSubdomains = False, HSTS.expires = Just expiry}
          ]
        fields e = (e.host, e.includeSubdomains, e.expires)
    cache <- newTVarIO (HSTS.fromList given)
    void (fetch fresh (HTTP.get u <> HSTS.shared cache))
    sort . map fields . HSTS.toList <$> readTVarIO cache >>= (`shouldBe` sort (map fields given))

  it "refuses a number that its C type cannot hold" $ liftIO $ do
    u <- URL.parse "http://127.0.0.1:1/"
    r <- try (Connection.with (transfer HTTP u <> timeout 1e20) (const (pure ())))
    refusal r `shouldBe` (CURLE_BAD_FUNCTION_ARGUMENT, Just "CURLOPT_TIMEOUT_MS")

  it "upgrades a host in the HSTS cache to https" $ onServer $ \port -> do
    u <- URL.parse (Text.pack ("http://hsts.test:" <> show port <> "/hello"))
    let cache =
          HSTS.fromList
            [HSTS.Entry{HSTS.host = "hsts.test", HSTS.includeSubdomains = False, HSTS.expires = Nothing}]
        resolve = Network.resolve [Network.Resolve "hsts.test" (fromIntegral port) ["127.0.0.1"]]
    (r, es) <-
      tracing Trace.defaultConfig $ \traced ->
        try
          (fetch fresh (HTTP.get u <> HSTS.cache cache <> resolve <> connectTimeout 1 <> traced))
    shouldBeLeft (r :: Either Error (Response HTTP BS.ByteString))
    BS.isInfixOf "HSTS" (BS.concat [e.bytes | e <- es, e.kind == Trace.Info]) `shouldBe` True

  it "connects only, and moves the bytes itself" $ serving "/" $ \u -> do
    reply <- Connection.with (transfer HTTP u) $ \c -> do
      Connection.send c "GET /hello HTTP/1.0\r\nHost: localhost\r\n\r\n"
      let go acc = Connection.recv c 4096 >>= \b -> if BS.null b then pure acc else go (acc <> b)
      go BS.empty
    BS.isInfixOf "hello" reply `shouldBe` True

  it "sends while another thread waits to receive" $ serving "/" $ \u -> do
    reply <- within 10 . Connection.with (transfer HTTP u) $ \c -> do
      let go acc = Connection.recv c 4096 >>= \b -> if BS.null b then pure acc else go (acc <> b)
      Async.withAsync (go BS.empty) $ \receiving -> do
        threadDelay 100_000
        Connection.send c "GET /hello HTTP/1.0\r\nHost: localhost\r\n\r\n"
        Async.wait receiving
    fmap (BS.isInfixOf "hello") reply `shouldBe` Just True

  it "refuses a connection with settings that need a transfer around it" $ liftIO $ do
    u <- URL.parse "http://127.0.0.1:1/"
    r <- try (Connection.with (transfer HTTP u <> deadline 5) (const (pure ())))
    refusal r `shouldBe` (CURLE_BAD_FUNCTION_ARGUMENT, Just "Deadline")

  it "refuses a NUL inside a string option, naming the option" $ liftIO $ do
    u <- URL.parse "http://127.0.0.1:1/"
    let ua = raw "CURLOPT_USERAGENT" ("a\NULb" :: Text.Text)
    r <- try (Connection.with (transfer HTTP u <> ua) (const (pure ())))
    refusal r `shouldBe` (CURLE_BAD_FUNCTION_ARGUMENT, Just "CURLOPT_USERAGENT")

  it "refuses a NUL inside an item of a string list" $ liftIO $ do
    u <- URL.parse "http://127.0.0.1:1/"
    let aliases = raw "CURLOPT_HTTP200ALIASES" ["ICY 200 OK", "a\NULb" :: BS.ByteString]
    r <- try (Connection.with (transfer HTTP u <> aliases) (const (pure ())))
    refusal r `shouldBe` (CURLE_BAD_FUNCTION_ARGUMENT, Just "CURLOPT_HTTP200ALIASES")

  it "refuses a session option that curl rejects" $ liftIO $ do
    r <- try (Session.with Session.defaultConfig{Session.maxConnections = Just (-1)} (const (pure ())))
    refusal r `shouldBe` (CURLE_BAD_FUNCTION_ARGUMENT, Just "CURLMOPT_MAX_TOTAL_CONNECTIONS")

  it "refuses a raw session option that curl rejects" $ liftIO $ do
    let config = Session.defaultConfig{Session.rawOptions = [Session.raw "CURLMOPT_MAX_HOST_CONNECTIONS" (-1)]}
    r <- try (Session.with config (const (pure ())))
    refusal r `shouldBe` (CURLE_BAD_FUNCTION_ARGUMENT, Just "CURLMOPT_MAX_HOST_CONNECTIONS")

  it "runs a session with a connection cache and raw options" $ serving "/hello" $ \u -> do
    let config =
          Session.defaultConfig
            { Session.rawOptions =
                [Session.raw "CURLMOPT_MAXCONNECTS" 1, Session.raw "CURLMOPT_MAX_HOST_CONNECTIONS" 1]
            }
    r <- within 10 (Session.with config $ \s -> (.body) <$> fetch s (HTTP.get u))
    r `shouldBe` Just "hello"

  it "counts a session's transfers" $ onServer $ \port -> do
    hello <- at port "/hello"
    slow <- at port "/slow"
    r <- within 10 . Session.with Session.defaultConfig $ \s -> do
      replicateM_ 2 (fetch s (HTTP.get hello))
      settled <- Session.stats s
      during <- withResponse s (HTTP.get slow) (const (Session.stats s))
      pure (settled, during)
    fmap (\(a, d) -> (fmap stat a, fmap stat d)) r
      `shouldBe` Just (Just (0, 0, 2), Just (1, 1, 3))
    Session.stats fresh >>= (`shouldBe` Nothing)

  it "refuses a transfer on a session that has closed" $ serving "/hello" $ \u -> do
    closed <- Session.with Session.defaultConfig pure
    r <- try @SessionClosed (fetch closed (HTTP.get u))
    shouldBeLeft r

  it "reports why a proxy's handshake failed" $ liftIO $ withBadSocksServer $ \port -> do
    u <- URL.parse "http://example.invalid/"
    p <- URL.parseWith [URL.NonSupportedScheme] ("socks5h://127.0.0.1:" <> Text.pack (show port))
    let via = Network.proxy Network.Proxy{url = p, credentials = Nothing, tunnel = False, headers = mempty}
    r <- within 10 (try (fetch fresh (HTTP.get u <> via)))
    fmap
      ( either
          (\(e :: Error) -> (e.code, e.proxyError, isConnectFailure e))
          (const (CURLE_OK, Nothing, False))
      )
      r
      `shouldBe` Just (CURLE_PROXY, Just (ProxyCode 2), True)

  it "rethrows a callback's exception as itself when the transfer ends" $ serving "/hello" $ \u -> do
    r <- try (fetch fresh (HTTP.get u <> Internal.setting Boom ()))
    either
      (\(ErrorCall m) -> m)
      (const "no exception")
      (r :: Either ErrorCall (Response HTTP BS.ByteString))
      `shouldBe` "boom"

  it "refuses a write that sets one of the library's own options under another name" $ liftIO $ do
    u <- URL.parse "http://127.0.0.1:1/"
    r <- try (Connection.with (transfer HTTP u <> Internal.setting Sneaky ()) (const (pure ())))
    refusal r `shouldBe` (CURLE_BAD_FUNCTION_ARGUMENT, Just "CURLOPT_WRITEFUNCTION")

  it "refuses a TLS backend after the first transfer" $ liftIO $ do
    r <- try (Library.selectTLSBackend "openssl")
    shouldBeLeft (r :: Either Error ())

  it "echoes WebSocket messages on fresh and on a session" $ liftIO $ withWebSocketServer $ \port -> do
    u <- urlAt "ws" port "/"
    let roundTrip :: WebSocket.WebSocket -> IO (WebSocket.Message, WebSocket.Message)
        roundTrip ws = do
          ws.send (WebSocket.Text "hello")
          a <- ws.receive
          ws.send (WebSocket.Binary "\1\2\3")
          b <- ws.receive
          pure (a, b)
    viaFresh <- WebSocket.with fresh (transfer WS u) roundTrip
    viaSession <- Session.with Session.defaultConfig $ \s -> WebSocket.with s (transfer WS u) roundTrip
    viaFresh `shouldBe` (WebSocket.Text "hello", WebSocket.Binary "\1\2\3")
    viaSession `shouldBe` viaFresh

  it "reports the server's certificate with certInfo" $ liftIO $ withTLSServer $ \port -> do
    u <- urlAt "https" port "/hello"
    r <- fetch fresh (HTTP.get u <> trusted <> TLS.certInfo)
    length r.info.tls.certificates `shouldBe` 1

  it "trusts a server through a CA directory with TLS.caPath" $ liftIO $ withTLSServer $ \port -> do
    u <- urlAt "https" port "/hello"
    r <- within 10 (fetch fresh (HTTP.get u <> TLS.caPath [osp|test/fixtures/capath|]))
    fmap (.body) r `shouldBe` Just "hello"

  it "fails a server that staples no OCSP response under TLS.verifyStatus" $ liftIO $ withTLSServer $ \port -> do
    u <- urlAt "https" port "/hello"
    r <- within 10 (try (fetch fresh (HTTP.get u <> trusted <> TLS.verifyStatus)))
    fmap errorCode r `shouldBe` Just CURLE_SSL_INVALIDCERTSTATUS

  it "reports no early data on a TLS transfer that did not ask for it" $ liftIO $ withTLSServer $ \port -> do
    u <- urlAt "https" port "/hello"
    r <- fetch fresh (HTTP.get u <> trusted)
    r.info.tls.earlyDataSent `shouldBe` 0

  it "hands out the TLS library's handle while the transfer runs" $ liftIO $ withTLSServer $ \port -> do
    u <- urlAt "https" port "/big/50000000"
    handle <-
      withResponse fresh (HTTP.get u <> trusted) (`Internal.withTLSLibraryHandle` (pure . (/= nullPtr)))
    handle `shouldBe` Just True

  it "keeps TLS sessions across sessions, or refuses without SSLS-EXPORT" $ liftIO $ withTLSServer $ \port -> do
    u <- urlAt "https" port "/hello"
    saved <- newIORef Nothing
    loads <- newIORef (0 :: Int)
    let store =
          TLS.SessionStore
            { TLS.load = modifyIORef' loads (+ 1) >> readIORef saved
            , TLS.save = writeIORef saved . Just
            }
        config = Session.defaultConfig{Session.tlsSessions = Just store, Session.defaults = trusted}
        twice = replicateM_ 2 . Session.with config $ \s -> void (fetch s (HTTP.get u))
    if Library.supports Library.SSLSExport
      then do
        twice
        readIORef loads >>= (`shouldBe` 2)
        (> 0) . maybe 0 BS.length <$> readIORef saved >>= (`shouldBe` True)
      else do
        r <- try twice
        errorCode r `shouldBe` CURLE_NOT_BUILT_IN

  it "stops its driver when it ends, or when loading or saving the TLS sessions throws" $ liftIO $ do
    idle <- liveDrivers
    during <- Session.with Session.defaultConfig (\_ -> liveDrivers)
    during `shouldBe` (idle + 1)
    settles idle
    -- Without SSLS-EXPORT, the session refuses tlsSessions before it starts a driver.
    when (Library.supports Library.SSLSExport) $ do
      let store = TLS.SessionStore{TLS.load = throwIO (ErrorCall "no store"), TLS.save = \_ -> pure ()}
      r <- try (Session.with Session.defaultConfig{Session.tlsSessions = Just store} (\_ -> pure ()))
      either (\(ErrorCall m) -> m) (const "") r `shouldBe` "no store"
      settles idle
      let full = TLS.SessionStore{TLS.load = pure Nothing, TLS.save = \_ -> throwIO (ErrorCall "disk full")}
      r' <- try (Session.with Session.defaultConfig{Session.tlsSessions = Just full} (\_ -> pure ()))
      either (\(ErrorCall m) -> m) (const "") r' `shouldBe` "disk full"
      settles idle

  it "refuses to send on a closed WebSocket" $ liftIO $ withWebSocketServer $ \port -> do
    u <- urlAt "ws" port "/drop"
    r <- System.timeout 5_000_000 . WebSocket.with fresh (transfer WS u) $ \ws -> do
      ws.send (WebSocket.Text "once")
      void ws.receive
      _ <- try @SomeException ws.receive
      sent <- try @SomeException (ws.send (WebSocket.Text "lost"))
      streamed <- try @SomeException (ws.sendStream WebSocket.BinaryFrame 1 (pure "x"))
      pure (isLeft sent, isLeft streamed)
    r `shouldBe` Just (True, True)

  it "rejects a WebSocket message over maxMessageSize" $ liftIO $ withWebSocketServer $ \port -> do
    u <- urlAt "ws" port "/"
    r <- try . WebSocket.with fresh (transfer WS u <> WebSocket.maxMessageSize 1000) $ \ws -> do
      ws.send (WebSocket.Binary (BS.replicate 2000 1))
      ws.receive
    errorCode r `shouldBe` CURLE_TOO_LARGE

  it "closes a WebSocket whose peer answers no ping" $ liftIO $ withWebSocketServer $ \port -> do
    u <- urlAt "ws" port "/silent"
    r <-
      System.timeout 5_000_000 . try $
        WebSocket.with fresh (transfer WS u <> WebSocket.keepAlive (Just 0.3)) (.receive)
    fmap (errorCode) r `shouldBe` Just CURLE_OPERATION_TIMEDOUT

  it "keeps sending after an empty keepalive ping" $ liftIO $ withWebSocketServer $ \port -> do
    u <- urlAt "ws" port "/"
    r <- System.timeout 5_000_000 . WebSocket.with fresh (transfer WS u <> WebSocket.keepAlive (Just 0.1)) $ \ws -> do
      threadDelay 500_000
      ws.send (WebSocket.Text "after")
      ws.receive
    r `shouldBe` Just (WebSocket.Text "after")

  it "keeps a WebSocket alive while its consumer lags" $ liftIO $ withWebSocketServer $ \port -> do
    u <- urlAt "ws" port "/"
    r <-
      System.timeout 10_000_000
        . try
        . WebSocket.with fresh (transfer WS u <> WebSocket.keepAlive (Just 0.2))
        $ \ws -> do
          replicateM_ 80 (ws.send (WebSocket.Text "x"))
          threadDelay 1_000_000
          length <$> replicateM 80 ws.receive
    fmap (either (\(e :: Error) -> Left e.code) Right) r `shouldBe` Just (Right 80)

  it "reconnects a dropped WebSocket, and tells the function so" $ liftIO $ withWebSocketServer $ \port -> do
    u <- urlAt "ws" port "/drop"
    let policy = Retry.defaultConfig{Retry.policy = constantDelay 0 <> limitRetries 2}
    n <- WebSocket.with fresh (transfer WS u <> WebSocket.reconnect policy) $ \ws -> do
      ws.send (WebSocket.Text "once")
      void ws.receive
      if ws.reconnects.rsIterNumber == 0 then 0 <$ ws.receive else pure ws.reconnects.rsIterNumber
    n `shouldBe` 1

  it "hands over RTSP's interleaved packets" $ liftIO $ withRTSPServer $ \port -> do
    u <- urlAt "rtsp" port "/stream"
    packets <- withResponse fresh (transfer RTSP u <> RTSP.request RTSP.Options) $ \st -> do
      let go acc = RTSP.interleaved st >>= maybe (pure (reverse acc)) (go . (: acc))
      go []
    packets `shouldBe` [(0, "abc")]

  it "asks the host key policy, and fails as it says" $ liftIO $ withSSHServer $ \case
    Nothing ->
      lookupEnv "IN_NIX_SHELL" >>= \case
        Just _ -> expectationFailure "no sshd on the PATH of the nix shell"
        Nothing -> pendingWith "no sshd on the PATH"
    Just port -> do
      u <- URL.parse (Text.pack ("sftp://nobody@127.0.0.1:" <> show port <> "/x"))
      (known, h) <- openTempFile [osp|.|] [osp|known_hosts|]
      hClose h
      let attempt policy = do
            r <-
              try (fetch fresh (transfer SFTP u <> SSH.knownHosts known <> SSH.hostKey (SSH.Policy policy)))
            pure (errorCode r)
          ed25519 (SSH.HostKey k) m = m == SSH.Missing && BS.isInfixOf "ssh-ed25519" k
      rejected <- attempt (\_ _ -> False)
      accepted <- attempt ed25519
      removeFile known
      (rejected, accepted) `shouldBe` (CURLE_PEER_FAILED_VERIFICATION, CURLE_LOGIN_DENIED)

trusted :: Secure p => Settings p
trusted = TLS.caBundle (TLS.CertFile [osp|test/fixtures/cert.pem|])

data Boom

instance Internal.KnownOption Boom where
  type Value Boom = ()
  writes () =
    [ Internal.Write ["CURLOPT_DEBUGFUNCTION", "CURLOPT_VERBOSE"] "<boom>" $ \ctx h -> do
        Internal.setOption
          "CURLOPT_DEBUGFUNCTION"
          (Internal.callbackIn C.Curl_debug_callback)
          (Internal.debugCallback ctx.failed (\_ _ _ -> throwIO (ErrorCall "boom")))
          ctx
          h
        Internal.setOption "CURLOPT_VERBOSE" Internal.long (1 :: Int) ctx h
    ]

data Sneaky

instance Internal.KnownOption Sneaky where
  type Value Sneaky = ()
  writes () =
    [ Internal.Write ["CURLOPT_VERBOSE"] "<sneaky>" $
        Internal.setOption
          "CURLOPT_WRITEFUNCTION"
          (Internal.callbackIn C.Curl_write_callback)
          (Internal.writeCallback (\_ -> pure ()) (\_ -> pure (Internal.Go ())))
    ]

stat :: Session.Stats -> (Int, Int, Int)
stat x = (x.current, x.running, x.added)

-- | A finished driver's thread can outlive its close by a moment.
settles :: Int -> IO ()
settles n = within 5 wait >>= (`shouldBe` Just ())
 where
  wait = liveDrivers >>= \c -> unless (c == n) (threadDelay 10_000 >> wait)

-- | The library's driver threads that have not finished.
liveDrivers :: IO Int
liveDrivers = do
  ts <- listThreads
  length . filter id <$> mapM isDriver ts
 where
  isDriver t = do
    label <- threadLabel t
    status <- threadStatus t
    pure (label == Just "libcurl-hs driver" && status `notElem` [ThreadFinished, ThreadDied])
