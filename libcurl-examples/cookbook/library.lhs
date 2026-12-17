libcurl-hs cookbook
===================

One recipe per common task in libcurl-hs.

> {-# LANGUAGE DeriveAnyClass #-}
> {-# LANGUAGE DerivingStrategies #-}
> {-# LANGUAGE LambdaCase #-}
> {-# LANGUAGE OverloadedRecordDot #-}
> {-# LANGUAGE OverloadedStrings #-}
> {-# LANGUAGE QuasiQuotes #-}
>
> module Main where

> import Control.Concurrent.Async (forConcurrently)
> import Control.Exception (displayException, try)
> import Control.Monad (unless, void)
> import Control.Retry (constantDelay, fibonacciBackoff, limitRetries)
> import Curl
> import Curl.Auth qualified as Auth
> import Curl.Code qualified as Code
> import Curl.Cookie qualified as Cookie
> import Curl.FTP qualified as FTP
> import Curl.HTTP qualified as HTTP
> import Curl.Key qualified as Key
> import Curl.Library qualified as Library
> import Curl.MIME qualified as MIME
> import Curl.Mail qualified as Mail
> import Curl.Network qualified as Network
> import Curl.Retry qualified as Retry
> import Curl.SSH qualified as SSH
> import Curl.Session qualified as Session
> import Curl.TLS qualified as TLS
> import Curl.Test qualified as Test
> import Curl.Trace qualified as Trace
> import Curl.URL qualified as URL
> import Curl.WebSocket qualified as WebSocket
> import Data.Aeson (FromJSON, ToJSON)
> import Data.Aeson qualified as Aeson
> import Data.ByteString (ByteString)
> import Data.ByteString qualified as BS
> import Data.Foldable (for_, toList)
> import Data.Function ((&))
> import Data.Text (Text)
> import Data.Text qualified as Text
> import GHC.Generics (Generic)
> import System.OsPath (OsPath, encodeUtf, osp)


First request
-------------

A request is a stack of settings joined with `<>`. A session runs it, and
keeps the connections open for the next request.

> printPage :: URL -> IO ()
> printPage u = Session.with Session.defaultConfig $ \s -> do
>   r <- fetch s (HTTP.get u <> timeout 10)
>   print (r.code, r.body)

`fresh` runs a request without a session, on a new connection.


JSON
----

> data User = User {name :: Text, email :: Text}
>   deriving stock (Generic, Show)
>   deriving anyclass (FromJSON, ToJSON)
>
> decodeJSON :: FromJSON a => ByteString -> IO a
> decodeJSON = either fail pure . Aeson.eitherDecodeStrict
>
> addUser :: Runner -> URL -> IO User
> addUser s service = do
>   r <- fetch s (HTTP.get (service & URL.appendPath ["users"] & URL.addQuery [("page", "2")]))
>   users :: [User] <- decodeJSON r.body
>   print (length users)
>   let ada = Aeson.encode User{name = "Ada", email = "ada@example.com"}
>   r' <- fetch s (HTTP.post (service & URL.appendPath ["users"]) <> HTTP.body HTTP.applicationJSON (lazyBytes ada))
>   decodeJSON r'.body


Headers and methods
-------------------

`HTTP.secretHeader` hides a credential, such as an API key, from `show` and
from traces.

> callInventory :: Runner -> URL -> IO ()
> callInventory s base = do
>   r <-
>     fetch s $
>       HTTP.get (base & URL.appendPath ["stock"])
>         <> HTTP.userAgent "inventory-sync/1.0"
>         <> HTTP.header "Accept-Language" "nl"
>         <> HTTP.secretHeader "X-Api-Key" "s3cret"
>   print (HTTP.lookupHeader "X-Request-Id" r.meta.headers)

> editItem :: Runner -> URL -> IO ()
> editItem s item = do
>   void (fetch s (HTTP.put item <> HTTP.body HTTP.applicationJSON "{\"name\": \"lamp\"}"))
>   void (fetch s (HTTP.patch item <> HTTP.body HTTP.applicationJSON "{\"price\": 30}"))
>   void (fetch s (HTTP.delete item))
>   void (fetch s (HTTP.request "PURGE" item))


URLs
----

`URL.literal` checks a URL at compile time. `URL.parse` checks one at
runtime. `URL.appendPath` escapes its segments.

> api :: URL
> api = [URL.literal|https://api.example.com/v2/|]
>
> searchPages :: Text -> IO (URL, URL)
> searchPages host = do
>   base <- URL.parse ("https://" <> host <> "/v2/")
>   let search = base & URL.appendPath ["search", "red shoes"] & URL.addQuery [("page", "2")]
>   next <- URL.relative "?page=3" search
>   pure (search, next)


Authentication
--------------

A session's defaults apply to every request it runs. Credentials in the
defaults only work under `forOrigin`, which scopes them to one origin.

> serviceConfig :: URL -> Secret Text -> Session.Config
> serviceConfig service token =
>   Session.defaultConfig
>     { Session.defaults =
>         forOrigin service (Auth.bearer token)
>           <> HTTP.expectSuccess
>           <> Retry.retry Retry.defaultConfig
>     }

> basicAuth :: Settings HTTP
> basicAuth = Auth.credentials Auth.Credentials{Auth.user = "ada", Auth.password = "s3cret"}
>
> s3Signing :: Settings HTTP
> s3Signing =
>   Auth.credentials Auth.Credentials{Auth.user = "AKIAEXAMPLE", Auth.password = "s3cret"}
>     <> Auth.awsSigV4 "aws:amz" (Just "eu-west-1") (Just "s3")


TLS
---

Plain `https` needs no TLS settings. A pinned key breaks as soon as the
server rotates it.

> privateCA :: URL -> OsPath -> Session.Config
> privateCA service ca =
>   Session.defaultConfig
>     { Session.defaults =
>         forOrigin service (TLS.caBundle (TLS.CertFile ca) <> TLS.pinnedKey pin)
>           <> TLS.minVersion TLS.TLS1_2
>     }
>  where
>   pin = "sha256//JLQep6jtvYDoWs/WgU+aQTM7jvuolwmpkpAv5FZexac="
>
> mutualTLS :: URL -> Defaults
> mutualTLS service =
>   forOrigin service . TLS.clientCert $
>     TLS.ClientCert
>       { TLS.format = TLS.PEM
>       , TLS.cert = TLS.CertFile [osp|client.pem|]
>       , TLS.key = Just (TLS.CertFile [osp|client-key.pem|])
>       , TLS.password = Nothing
>       }


Forms and uploads
-----------------

`HTTP.form` URL-encodes its fields. To send a file, use the multipart
`MIME.body`.

> submitForm :: URL -> IO ByteString
> submitForm endpoint = do
>   r <- fetch fresh (HTTP.post endpoint <> HTTP.form [("name", "Ada Lovelace"), ("role", "analyst")])
>   pure r.body
>
> uploadReport :: URL -> OsPath -> IO ()
> uploadReport endpoint report =
>   void . fetch fresh $
>     HTTP.post endpoint
>       <> MIME.body
>         [ MIME.field "title" "March"
>         , MIME.contentType "text/csv" (MIME.file "report" report)
>         ]

`file` streams the body from disk, so the file need not fit in memory.

> uploadNotes :: URL -> IO ()
> uploadNotes endpoint = void (fetch fresh (HTTP.post endpoint <> HTTP.body HTTP.textPlain (file [osp|notes.txt|])))


Streaming
---------

`fetch` reads the whole body into memory. `withResponse` passes the body
in chunks, and an empty chunk marks the end. curl pauses the transfer while
the reader is slow.

> countBytes :: URL -> IO Int
> countBytes u =
>   withResponse fresh (HTTP.get u) $ \st ->
>     let go n = st.body >>= \c -> if BS.null c then pure n else go (n + BS.length c)
>      in go 0


Downloads
---------

`download` writes to a part file, and resumes from it when the server
supports ranges. It throws on a status outside 2xx, so an error page never
reaches the file.

> downloadImage :: URL -> IO ()
> downloadImage u = void (download fresh (HTTP.get u <> onProgress print) [osp|image.iso|])

> downloadTo :: URL -> FilePath -> IO ()
> downloadTo u path = encodeUtf path >>= void . download fresh (HTTP.get u)


Redirects and caching
---------------------

Requests follow redirects by default. With the previous response's ETag,
the server can answer with a 304 and skip the body.

> refreshReport :: Runner -> URL -> IO Bool
> refreshReport s report = do
>   first <- fetch s (HTTP.get report <> HTTP.followRedirects HTTP.defaultRedirects{HTTP.limit = 3})
>   again <- fetch s (HTTP.get report <> HTTP.ifNoneMatch (toList (HTTP.etag first.meta)))
>   pure (again.code == HTTP.NotModified)


Timeouts
--------

By default nothing limits a whole transfer. A server that sends a byte
every few seconds can keep a request open forever. A `timeout` limits one
attempt. A `deadline` limits all attempts together.

> limits :: Settings HTTP
> limits = connectTimeout 5 <> timeout 30

The default stall timeout is 60 seconds. A feed that goes quiet on purpose
needs a longer one.

> followEvents :: URL -> IO ()
> followEvents feed =
>   withResponse fresh (HTTP.get feed <> stallTimeout 300) $ \st ->
>     let go = st.body >>= \c -> unless (BS.null c) (BS.putStr c >> go)
>      in go


Overriding defaults
-------------------

`unset` drops one of the session's defaults for a single request.

> statusOf :: Runner -> URL -> IO HTTP.Status
> statusOf s u = (.code) <$> fetch s (HTTP.get u <> unset Key.HTTPExpectSuccess)

`raw` sets any curl option by its C name.

> noDelay :: Settings HTTP
> noDelay = raw "CURLOPT_TCP_NODELAY" 1


Concurrency
-----------

Share one session between threads. The session runs the transfers of every
thread together, and reuses connections between them.

> fetchAll :: [URL] -> IO [ByteString]
> fetchAll us =
>   Session.with Session.defaultConfig{Session.maxHostConnections = Just 8} $ \s ->
>     forConcurrently us $ \u -> (.body) <$> fetch s (HTTP.get u)

`maxHostConnections` caps the open connections to each host. Transfers
beyond the cap wait for a free connection.


Many sessions
-------------

A session runs all its transfers on one thread. Past what one thread can
do, spread the work over several sessions.

> withSessions :: Int -> ([Runner] -> IO a) -> IO a
> withSessions 0 k = k []
> withSessions n k = Session.with Session.defaultConfig $ \s -> withSessions (n - 1) (k . (s :))
>
> fetchSpread :: [URL] -> IO [ByteString]
> fetchSpread us =
>   withSessions 4 $ \ss ->
>     forConcurrently (zip (cycle ss) us) $ \(s, u) -> (.body) <$> fetch s (HTTP.get u)

Separate sessions don't benefit from connection reuse. Prefer sending requests
to the same host, through the same session.


Retries
-------

A request's retry policy replaces the session's. The default policy only
resends requests that are safe to repeat.

> patiently :: Runner -> URL -> IO ()
> patiently s base =
>   void . fetch s $
>     HTTP.get base
>       <> Retry.retry Retry.defaultConfig{Retry.policy = fibonacciBackoff 100_000 <> limitRetries 8}
>       <> deadline 120


Errors
------

An error status still gives a response. `HTTP.checkStatus` checks for a
2xx.

> showStatus :: URL -> IO ()
> showStatus u = do
>   r <- fetch fresh (HTTP.get u)
>   case HTTP.checkStatus r of
>     Left e -> print e.response.code
>     Right ok -> print ok.body

A failed transfer throws an `Error`.

> classify :: URL -> IO ()
> classify u =
>   try (fetch fresh (HTTP.get u <> connectTimeout 2)) >>= \case
>     Left (e :: Error)
>       | isConnectFailure e -> putStrLn "nothing listens there"
>       | isTimeout e -> putStrLn "timed out"
>       | otherwise -> print e
>     Right _ -> putStrLn "answered"

Every exception of the library, such as `HTTP.StatusError`, is a
`CurlException`.

> fetchUser :: Runner -> URL -> IO (Maybe User)
> fetchUser s u =
>   try (fetch s (HTTP.get u <> HTTP.expectSuccess <> deadline 30)) >>= \case
>     Left (e :: CurlException) -> Nothing <$ putStrLn (displayException e)
>     Right r -> Just <$> decodeJSON r.body


Cookies
-------

curl keeps no cookies unless a request has a jar. The jar is a plain
value. Pass each response's jar on to the next request.

> signIn :: URL -> IO ByteString
> signIn base = do
>   r <- fetch fresh (HTTP.get (base & URL.appendPath ["login"]) <> Cookie.jar mempty)
>   r' <- fetch fresh (HTTP.get (base & URL.appendPath ["account"]) <> Cookie.jar r.meta.cookies)
>   pure r'.body


Logging and tracing
-------------------

`onComplete` runs once per request, after its last retry.

> loggedConfig :: Session.Config
> loggedConfig = Session.defaultConfig{Session.defaults = onComplete logged}
>  where
>   logged :: Completion -> IO ()
>   logged c =
>     putStrLn . unwords $
>       [Text.unpack (URL.render c.url), show c.code, show c.info.timings.total, show (length c.attempts + 1)]

`Trace.with` streams curl's debug output with the secrets hidden.

> traceRequest :: URL -> IO ()
> traceRequest u = Trace.with Trace.defaultConfig print $ \traced -> void (fetch fresh (HTTP.get u <> traced))


Networking
----------

`Network.resolve` points a host name at a chosen address. TLS and the
`Host` header still use the name.

> canary :: URL -> IO ()
> canary service = void (fetch fresh (HTTP.get service <> Network.resolve [Network.Resolve "api.example.com" 443 ["10.0.0.7"]]))
>
> dockerVersion :: IO ByteString
> dockerVersion = do
>   r <- fetch fresh (HTTP.get [URL.literal|http://localhost/v1.43/version|] <> Network.unixSocket [osp|/var/run/docker.sock|])
>   pure r.body
>
> companyProxy :: URL -> Defaults
> companyProxy p =
>   Network.proxy (Network.defaultProxy p)
>     <> Network.noProxy ["localhost", ".internal.example.com"]


curl's features
---------------

`Library.supports` asks whether the loaded curl has a feature.

> encodings :: [HTTP.Encoding]
> encodings = [HTTP.Brotli | Library.supports Library.Brotli] <> [HTTP.Gzip]


WebSockets
----------

`WebSocket.with` keeps the connection open until the callback returns.

> echoOnce :: URL -> IO WebSocket.Message
> echoOnce u =
>   WebSocket.with fresh (transfer WS u <> WebSocket.keepAlive (Just 20)) $ \ws -> do
>     ws.send (WebSocket.Text "hello")
>     ws.receive


FTP and SFTP
------------

Other protocols go through `transfer`. In FTP, a directory's URL ends in a
slash. Fetching a directory returns its listing.

> syncReports :: URL -> IO ()
> syncReports dir = Session.with Session.defaultConfig $ \s -> do
>   r <- fetch s (transfer FTP dir <> FTP.listing FTP.NamesOnly)
>   for_ (filter (Text.isSuffixOf ".csv") (FTP.names r.body)) $ \n ->
>     download s (transfer FTP (dir & URL.appendPath [n])) =<< encodeUtf (Text.unpack n)
>   void . fetch s $
>     transfer FTP (dir & URL.appendPath ["archive", "summary.csv"])
>       <> FTP.createMissingDirs
>       <> upload (bytes "id,total\n1,30\n")

SFTP logs in with a key pair. It checks the server against `known_hosts`
like `ssh` does.

> copyReport :: URL -> IO ()
> copyReport dir = do
>   let auth = SSH.keys [osp|id_ed25519.pub|] [osp|id_ed25519|] Nothing <> SSH.knownHosts [osp|known_hosts|]
>   void (download fresh (transfer SFTP (dir & URL.appendPath ["report.csv"]) <> auth) [osp|report.csv|])
>   void (fetch fresh (transfer SFTP (dir & URL.appendPath ["copy.csv"]) <> auth <> upload (file [osp|report.csv|])))


Mail
----

A mail has an envelope and a message. The envelope tells the server the
sender and the recipients. The message is an upload like any other body.

> sendReport :: URL -> IO ()
> sendReport server =
>   void . fetch fresh $
>     transfer SMTP server
>       <> TLS.upgrade TLS.Require
>       <> Auth.credentials Auth.Credentials{Auth.user = "ada@example.com", Auth.password = "s3cret"}
>       <> Mail.envelope Mail.Envelope{Mail.from = "ada@example.com", Mail.to = ["grace@example.com"], Mail.allowRecipientFailures = False}
>       <> upload (bytes message)
>  where
>   message =
>     "From: ada@example.com\r\nTo: grace@example.com\r\nSubject: The numbers\r\n\r\nThe March report is ready.\r\n"


Testing
-------

A test can pass a stub to code that takes a `Runner`. Stubs still apply
retries.

> listUsers :: Runner -> IO [Text]
> listUsers r = do
>   u <- URL.parse "https://api.example.com/users"
>   resp <- fetch r (HTTP.get u <> Retry.retry Retry.defaultConfig{Retry.policy = constantDelay 0})
>   decodeJSON resp.body
>
> testListUsers :: IO ()
> testListUsers = do
>   s <- Test.script mempty [Left (Test.failWith Code.CURLE_COULDNT_CONNECT), Right (Test.ok "[\"ada\"]")]
>   (r, sent) <- Test.recording s
>   users <- listUsers r
>   reqs <- sent
>   unless (users == ["ada"] && length reqs == 2) (fail "the retry did not recover")

> acceptsJSON :: Runner
> acceptsJSON = Test.stubHTTP mempty $ \req ->
>   pure $ case lookup "Accept" (Test.headers req) of
>     Just "application/json" -> Test.ok "[]"
>     _ -> Test.reply (HTTP.Status 406) [] ""

> main :: IO ()
> main = pure ()
