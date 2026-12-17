-- | The behaviour that every client library has to show against the shared
-- server.
module Scenarios (scenarios) where

import Client
import Control.Concurrent.Async (forConcurrently)
import Control.Exception (ErrorCall (..), throw, try)
import Control.Monad (forM_, unless, when)
import Control.Monad.IO.Class (liftIO)
import Curl qualified as Hs
import Curl.Auth qualified as Auth
import Curl.Cookie qualified as Cookie
import Curl.HTTP qualified as HTTP
import Curl.Network qualified as Network
import Curl.URL qualified as URL
import Curl.Utils.Server (localUrl, patterned, withCountingServer, withSilentServer)
import Curl.Utils.Test (HasServer, onServer, within)
import Data.ByteString (ByteString)
import Data.ByteString qualified as BS
import Data.CaseInsensitive (CI)
import Data.Maybe (isNothing)
import Data.Text qualified as Text
import Generated.Curl.Curl
  ( CURLcode
  , pattern CURLE_COULDNT_CONNECT
  , pattern CURLE_COULDNT_RESOLVE_HOST
  , pattern CURLE_HTTP_RETURNED_ERROR
  , pattern CURLE_OPERATION_TIMEDOUT
  , pattern CURLE_PARTIAL_FILE
  , pattern CURLE_TOO_MANY_REDIRECTS
  , pattern CURLE_UNSUPPORTED_PROTOCOL
  , pattern CURLE_URL_MALFORMAT
  )
import System.Directory (doesFileExist, getFileSize)
import System.FilePath ((</>))
import System.IO.Temp (withSystemTempDirectory)
import System.OsPath qualified as OsPath
import System.Timeout (timeout)
import Test.Sandwich hiding (Failure)

scenarios :: HasServer context => Client -> SpecFree context IO ()
scenarios c = describe c.name $ do
  describe "responses" $ do
    it "fetches the status, headers, body and final URL" $ onServer $ \port -> do
      (r, b) <- succeeds =<< c.fetch (get (localUrl port "/hello"))
      (r.status, b, r.url) `shouldBe` (200, "hello", localUrl port "/hello")
      lookup "content-type" r.headers `shouldBe` Just "text/plain"

    it "delivers exact bytes around curl's 16 KiB pieces" $ onServer $ \port ->
      forM_ [0, 1, 16383, 16384, 16385, 1048583] $ \n -> do
        (_, b) <- succeeds =<< c.fetch (get (localUrl port ("/bytes/" <> show n)))
        unless (b == patterned n) $ expectationFailure ("wrong body of " <> show n <> " bytes")

    it "reads a chunked body without a length" $ onServer $ \port -> do
      (_, b) <- succeeds =<< c.fetch (get (localUrl port "/chunked/100000"))
      (b == patterned 100000) `shouldBe` True

    it "returns a 204 without a body" $ onServer $ \port -> do
      (r, b) <- succeeds =<< c.fetch (get (localUrl port "/status/204"))
      (r.status, b) `shouldBe` (204, "")

    it "returns a non-2xx status as data" $ onServer $ \port -> do
      (r, b) <- succeeds =<< c.fetch (get (localUrl port "/status/404"))
      (r.status, b) `shouldBe` (404, "error body")

    it "keeps repeated headers in order" $ onServer $ \port -> do
      (r, _) <- succeeds =<< c.fetch (get (localUrl port "/cookies"))
      lookupAll "set-cookie" r.headers `shouldBe` ["a=1", "b=2"]

  forM_ c.folds $ \(name, Fold foldBody) -> describe ("folded by " <> name) $ do
    it "delivers exact bytes in order, in more than one piece" $ onServer $ \port ->
      forM_ [0, 1, 16383, 16384, 16385, 1048583] $ \n -> do
        (_, pieces) <- succeeds =<< foldBody (flip (:)) [] (get (localUrl port ("/bytes/" <> show n)))
        unless (BS.concat (reverse pieces) == patterned n) $
          expectationFailure ("wrong body of " <> show n <> " bytes")
        when (n > 1048576) $ (length pieces > 1) `shouldBe` True

    it "folds only the body of a redirect's last hop" $ onServer $ \port -> do
      (r, pieces) <- succeeds =<< foldBody (flip (:)) [] (get (localUrl port "/redirect-body"))
      (r.status, BS.concat (reverse pieces) == patterned 100000) `shouldBe` (200, True)

    it "folds a chunked body" $ onServer $ \port -> do
      (_, pieces) <- succeeds =<< foldBody (flip (:)) [] (get (localUrl port "/chunked/100000"))
      (BS.concat (reverse pieces) == patterned 100000) `shouldBe` True

    it "folds an empty body and keeps the status" $ onServer $ \port -> do
      (r, n) <- succeeds =<< foldBody (\k b -> k + BS.length b) 0 (get (localUrl port "/status/204"))
      (r.status, n) `shouldBe` (204, 0)

    it "reports a failure in the middle of the body" $ onServer $ \port ->
      foldBody (\k b -> k + BS.length b) 0 (get (localUrl port "/broken"))
        >>= failsWith CURLE_PARTIAL_FILE

    it "times out on curl's own timer" $ onServer $ \port -> do
      r <-
        within 10 (foldBody (\k b -> k + BS.length b) 0 (timeoutAfter 500 (get (localUrl port "/slow"))))
      maybe (expectationFailure "no timeout") (failsWith CURLE_OPERATION_TIMEDOUT) r

    it "cancels with System.Timeout halfway through the body" $ onServer $ \port -> do
      r <- within 10 (timeout 500_000 (foldBody (\n _ -> n + 1) (0 :: Int) (get (localUrl port "/slow"))))
      fmap (fmap (const ())) r `shouldBe` Just Nothing

  forM_ c.transfers $ \(name, Run run) -> describe ("transfers by " <> name) $ do
    it "stops a body read up to a count" $ onServer $ \port -> do
      (r, b) <- succeeds =<< run (Hs.toStrictUpTo 1000) (get (localUrl port "/bytes/4000000"))
      (r.status, b == BS.take 1000 (patterned 4000000)) `shouldBe` (200, True)

    it "gives every chunk to both sides until both stop" $ onServer $ \port -> do
      (_, (a, b)) <-
        succeeds =<< run ((,) <$> Hs.toStrictUpTo 10 <*> Hs.toStrict) (get (localUrl port "/bytes/100000"))
      (a == BS.take 10 (patterned 100000), b == patterned 100000) `shouldBe` (True, True)

    it "stops at once for a transfer that reads nothing" $ onServer $ \port -> do
      r <- within 10 (run (pure ()) (get (localUrl port "/big/400000000")))
      fmap (fmap (\(reply, ()) -> reply.status)) r `shouldBe` Just (Right 200)

    it "gives the response and the value of a transfer that reads nothing" $ onServer $ \port -> do
      (r, x) <- succeeds =<< run (pure 'x') (get (localUrl port "/hello"))
      (r.status, lookup "content-type" r.headers, x) `shouldBe` (200, Just "text/plain", 'x')

    it "gives the response and the value of a transfer that reads nothing of a HEAD" $ onServer $ \port -> do
      (r, x) <- succeeds =<< run (pure 'x') (withMethod HEAD (get (localUrl port "/hello")))
      (r.status, lookup "content-type" r.headers, x) `shouldBe` (200, Just "text/plain", 'x')

    it "reads the head and keeps the bytes of each chunk" $ onServer $ \port -> do
      let step (_, acc) = (\h bs -> (Hs.Continue, (h.status, bs : acc))) <$> Hs.response <*> Hs.keepChunk
      (_, (st, pieces)) <-
        succeeds =<< run (Hs.foldWith (0, []) step) (get (localUrl port "/bytes/100000"))
      (st, BS.concat (reverse pieces) == patterned 100000) `shouldBe` (200, True)

    it "writes a whole body to a file next to another read" $ onServer $ \port -> inTemp $ \path -> do
      p <- OsPath.encodeUtf path
      (_, (d, n)) <-
        succeeds
          =<< run
            ((,) <$> Hs.toFile p <*> Hs.foldChunks (\k b -> k + BS.length b) 0)
            (get (localUrl port "/bytes/100000"))
      (fmap (snd . Hs.downloaded) d, n) `shouldBe` (Just 100000, 100000)
      fileIs path (patterned 100000)

    it "keeps no file of a 404 and leaves the path as it was" $ onServer $ \port -> inTemp $ \path -> do
      BS.writeFile path "before"
      p <- OsPath.encodeUtf path
      (r, d) <- succeeds =<< run (Hs.toFile p) (get (localUrl port "/status/404"))
      (r.status, isNothing d) `shouldBe` (404, True)
      fileIs path "before"
      doesFileExist (path <> ".part") >>= (`shouldBe` False)

    it "throws an exception of a fold's step" $ onServer $ \port -> do
      r <-
        try (run (Hs.foldChunks (\_ _ -> errorWithoutStackTrace "boom") ()) (get (localUrl port "/hello")))
      either (\(ErrorCall m) -> Just m) (const Nothing) r `shouldBe` Just "boom"

  describe "requests" $ do
    it "sends a header" $ onServer $ \port -> do
      (r, _) <- succeeds =<< c.fetch (header "X-Test" "yes" (get (localUrl port "/echo")))
      lookup "x-test" r.headers `shouldBe` Just "yes"

    it "sends the path and query as given" $ onServer $ \port -> do
      (_, path) <- succeeds =<< c.fetch (get (localUrl port "/raw/a%20b"))
      path `shouldBe` "/raw/a%20b"
      (r, _) <- succeeds =<< c.fetch (get (localUrl port "/echo?x=1&y=%20"))
      lookup "x-query" r.headers `shouldBe` Just "?x=1&y=%20"

    it "posts a binary body exactly" $ onServer $ \port -> do
      (r, b) <- succeeds =<< c.fetch (post (patterned 100003) (get (localUrl port "/echo")))
      lookup "x-method" r.headers `shouldBe` Just "POST"
      (b == patterned 100003) `shouldBe` True

    it "puts a binary body exactly" $ onServer $ \port -> do
      (r, b) <-
        succeeds =<< c.fetch (withMethod PUT (withBody (patterned 100003) (get (localUrl port "/echo"))))
      lookup "x-method" r.headers `shouldBe` Just "PUT"
      (b == patterned 100003) `shouldBe` True

    it "sends PUT with a body and DELETE without" $ onServer $ \port -> do
      (put, b) <- succeeds =<< c.fetch (withMethod PUT (withBody "abc" (get (localUrl port "/echo"))))
      (lookup "x-method" put.headers, b) `shouldBe` (Just "PUT", "abc")
      (del, _) <- succeeds =<< c.fetch (withMethod DELETE (get (localUrl port "/echo")))
      lookup "x-method" del.headers `shouldBe` Just "DELETE"

    it "sends HEAD and reads no body" $ onServer $ \port -> do
      (r, b) <- succeeds =<< c.fetch (withMethod HEAD (get (localUrl port "/bytes/5000")))
      (r.status, b) `shouldBe` (200, "")

  describe "streamed uploads" $ do
    it "streams a body of known length" $ onServer $ \port -> do
      (r, b) <-
        succeeds
          =<< c.upload
            (withMethod PUT (get (localUrl port "/echo")))
            (Just 100003)
            (splitEvery 7001 (patterned 100003))
      (lookup "x-method" r.headers, lookup "x-content-length" r.headers)
        `shouldBe` (Just "PUT", Just "100003")
      (b == patterned 100003) `shouldBe` True

    it "streams a body of unknown length in chunks" $ onServer $ \port -> do
      (r, b) <-
        succeeds
          =<< c.upload
            (withMethod POST (get (localUrl port "/echo")))
            Nothing
            (splitEvery 7001 (patterned 100003))
      (lookup "x-method" r.headers, lookup "x-transfer-encoding" r.headers)
        `shouldBe` (Just "POST", Just "chunked")
      (b == patterned 100003) `shouldBe` True

    it "streams an empty body" $ onServer $ \port -> do
      (r, b) <- succeeds =<< c.upload (withMethod PUT (get (localUrl port "/echo"))) (Just 0) []
      (lookup "x-content-length" r.headers, b) `shouldBe` (Just "0", "")

    it "skips empty pieces" $ onServer $ \port -> do
      (_, b) <-
        succeeds =<< c.upload (withMethod POST (get (localUrl port "/echo"))) Nothing ["ab", "", "", "cd"]
      b `shouldBe` "abcd"

  describe "redirects" $ do
    it "follows a redirect" $ onServer $ \port -> do
      (r, b) <- succeeds =<< c.fetch (get (localUrl port "/redirect"))
      (r.status, b, r.url) `shouldBe` (200, "hello", localUrl port "/hello")

    it "follows a chain of redirects" $ onServer $ \port -> do
      (r, b) <- succeeds =<< c.fetch (get (localUrl port "/chain/3"))
      (b, r.url) `shouldBe` ("hello", localUrl port "/chain/0")

    it "gives up on a redirect loop" $ onServer $ \port ->
      c.fetch (get (localUrl port "/loop")) >>= failsWith CURLE_TOO_MANY_REDIRECTS

    it "follows exactly the redirect limit" $ onServer $ \port -> do
      let limited path = with (HTTP.followRedirects HTTP.defaultRedirects{HTTP.limit = 3}) (get (localUrl port path))
      (_, b) <- succeeds =<< c.fetch (limited "/chain/3")
      b `shouldBe` "hello"
      c.fetch (limited "/chain/4") >>= failsWith CURLE_TOO_MANY_REDIRECTS

    it "follows a Location with a space, and returns a 3xx with an empty one" $ onServer $ \port -> do
      (_, spaced) <- succeeds =<< c.fetch (get (localUrl port "/space-redirect"))
      (r, b) <- succeeds =<< c.fetch (get (localUrl port "/empty-location"))
      (spaced, r.status, b) `shouldBe` ("/raw/a%20b", 302, "moved nowhere")

    it "sends a secret header on a redirect to its origin and no other" $ onServer $ \port -> do
      let secret path =
            snd
              <$> ( succeeds
                      =<< c.fetch (with (HTTP.secretHeader "X-Api-Key" "k" <> otherTest port) (get (localUrl port path)))
                  )
      same <- secret "/same-secret"
      cross <- secret "/cross-secret"
      (same, cross) `shouldBe` ("k", "none")

    it "keeps a secret from another origin, and sends it again back at its own" $ onServer $ \port -> do
      let bodyOf path s = snd <$> (succeeds =<< c.fetch (with (otherTest port <> s) (get (localUrl port path))))
      back <- bodyOf "/cross-back" (HTTP.secretHeader "X-Api-Key" "k")
      unrestricted <- bodyOf "/cross-secret" (HTTP.secretHeader "X-Api-Key" "k" <> Auth.unrestricted)
      credentials <- bodyOf "/cross" (Auth.credentials (Auth.Credentials "u" "p"))
      credentialsEverywhere <-
        bodyOf "/cross" (Auth.credentials (Auth.Credentials "u" "p") <> Auth.unrestricted)
      (back, unrestricted, credentials, credentialsEverywhere) `shouldBe` ("k", "k", "none", "Basic dTpw")

    it "applies a setting for an origin at the hop that reaches it" $ onServer $ \port -> do
      let other = either throw id (URL.parse (Text.pack ("http://other.test:" <> show port)))
          forOther = Hs.forOrigin other (HTTP.header "X-Api-Key" "o")
      (_, b) <-
        succeeds =<< c.fetch (with (forOther <> otherTest port) (get (localUrl port "/cross-secret")))
      b `shouldBe` "o"

    it "changes the method after a redirect as curl does" $ onServer $ \port -> do
      let sent status s = do
            (r, b) <-
              succeeds =<< c.fetch (with s (get (localUrl port ("/redirect-with/" <> show (status :: Int)))))
            pure (lookup "x-method" r.headers, b)
          abc = HTTP.body HTTP.textPlain "abc"
          patch = HTTP.method "PATCH" <> abc
          following m = HTTP.followRedirects HTTP.defaultRedirects{HTTP.redirectMethod = m}
      found <- sent 302 (HTTP.method HTTP.POST <> abc)
      temporary <- sent 307 (HTTP.method HTTP.POST <> abc)
      emptyPost <- sent 302 (HTTP.method HTTP.POST)
      kept <- sent 303 (patch <> following HTTP.KeepMethod)
      firstOnly <- sent 307 (patch <> following HTTP.FirstOnly)
      (found, temporary, emptyPost, kept, firstOnly)
        `shouldBe` ( (Just "GET", "")
                   , (Just "POST", "abc")
                   , (Just "GET", "")
                   , (Just "PATCH", "")
                   , (Just "PUT", "abc")
                   )

    it "keeps a POST on a 303 that followRedirects lists" $ onServer $ \port -> do
      let post' keep = do
            (r, b) <-
              succeeds
                =<< c.fetch
                  ( with
                      ( HTTP.method HTTP.POST
                          <> HTTP.body HTTP.textPlain "abc"
                          <> HTTP.followRedirects HTTP.defaultRedirects{HTTP.keepPost = keep}
                      )
                      (get (localUrl port "/redirect-with/303"))
                  )
            pure (lookup "x-method" r.headers, b)
      listed <- post' [HTTP.SeeOther]
      unlisted <- post' []
      (listed, unlisted) `shouldBe` ((Just "POST", "abc"), (Just "GET", ""))

    it "carries a jar's cookies through a redirect, and drops them without one" $ onServer $ \port -> do
      (_, jarred) <- succeeds =<< c.fetch (with (Cookie.jar mempty) (get (localUrl port "/cookie/set")))
      (_, without) <- succeeds =<< c.fetch (get (localUrl port "/cookie/set"))
      (jarred, without) `shouldBe` ("session=abc", "none")

  describe "failures" $ do
    it "reports a refused connection" $
      liftIO $
        c.fetch (get "http://127.0.0.1:1/") >>= failsWith CURLE_COULDNT_CONNECT

    it "reports a malformed URL" $
      liftIO $
        c.fetch (get "http://exa mple/") >>= failsWith CURLE_URL_MALFORMAT

    it "reports an unsupported scheme" $
      liftIO $
        c.fetch (get "nope://127.0.0.1/") >>= failsWith CURLE_UNSUPPORTED_PROTOCOL

    it "reports a host that doesn't resolve" $
      liftIO $
        c.fetch (get "http://nowhere.invalid/") >>= failsWith CURLE_COULDNT_RESOLVE_HOST

    it "fails a body that the server cuts short" $ onServer $ \port ->
      c.fetch (get (localUrl port "/broken")) >>= failsWith CURLE_PARTIAL_FILE

  describe "timeouts" $ do
    it "times a silent server out on curl's own timer" $ liftIO $ withSilentServer $ \port -> do
      r <- within 10 (c.fetch (timeoutAfter 500 (get (localUrl port "/"))))
      maybe (expectationFailure "no timeout") (failsWith CURLE_OPERATION_TIMEDOUT) r

    it "times a slow body out on curl's own timer" $ onServer $ \port -> do
      r <- within 10 (c.fetch (timeoutAfter 500 (get (localUrl port "/slow"))))
      maybe (expectationFailure "no timeout") (failsWith CURLE_OPERATION_TIMEDOUT) r

    it "finishes within a generous timeout" $ onServer $ \port -> do
      (_, b) <- succeeds =<< c.fetch (timeoutAfter 10_000 (get (localUrl port "/hello")))
      b `shouldBe` "hello"

    it "cancels a fetch with System.Timeout at once" $ onServer $ \port -> do
      r <- within 10 (timeout 300_000 (c.fetch (get (localUrl port "/slow"))))
      fmap (fmap (const ())) r `shouldBe` Just Nothing

  describe "downloads" $ do
    it "downloads to a file" $ onServer $ \port -> inTemp $ \path -> do
      (r, size) <- succeeds =<< c.download (get (localUrl port "/bytes/100000")) path
      (r.status, size) `shouldBe` (200, 100000)
      fileIs path (patterned 100000)

    it "replaces a longer file" $ onServer $ \port -> inTemp $ \path -> do
      BS.writeFile path (BS.replicate 200000 1)
      _ <- succeeds =<< c.download (get (localUrl port "/bytes/1000")) path
      fileIs path (patterned 1000)

    it "fails a 404 and keeps the file as it was" $ onServer $ \port -> inTemp $ \path -> do
      BS.writeFile path "before"
      c.download (get (localUrl port "/status/404")) path >>= failsWith CURLE_HTTP_RETURNED_ERROR
      fileIs path "before"

  describe "handles" $ do
    it "reuses one connection" $ liftIO $ withCountingServer $ \port opened -> do
      rs <- c.fetchMany (replicate 3 (get (localUrl port "/hello")))
      map (fmap snd) rs `shouldBe` replicate 3 (Right "hello")
      opened >>= (`shouldBe` 1)

    it "stays usable after a failure" $ onServer $ \port -> do
      rs <-
        c.fetchMany [get (localUrl port "/hello"), get "http://127.0.0.1:1/", get (localUrl port "/hello")]
      map (fmap snd) rs `shouldBe` [Right "hello", Left (Failure CURLE_COULDNT_CONNECT), Right "hello"]

    it "keeps no request's settings for the next" $ onServer $ \port -> do
      rs <- c.fetchMany [post "x" (get (localUrl port "/echo")), get (localUrl port "/echo")]
      map (fmap (lookup "x-method" . (.headers) . fst)) rs
        `shouldBe` [Right (Just "POST"), Right (Just "GET")]

  describe "concurrency" $ do
    it "runs fetches from many threads" $ onServer $ \port -> do
      let sizes = [1000 * i | i <- [1 .. 20]]
      bodies <- forConcurrently sizes $ \n -> fmap snd <$> c.fetch (get (localUrl port ("/bytes/" <> show n)))
      (bodies == map (Right . patterned) sizes) `shouldBe` True

    it "runs many transfers at once, in order" $ onServer $ \port -> do
      let sizes = [(i * 7919) `mod` 200000 | i <- [1 .. 30]]
      rs <- c.fetchConcurrently [get (localUrl port ("/bytes/" <> show n)) | n <- sizes]
      (map (fmap snd) rs == map (Right . patterned) sizes) `shouldBe` True

    it "finishes each transfer on its own" $ onServer $ \port -> do
      rs <-
        c.fetchConcurrently
          [ timeoutAfter 500 (get (localUrl port "/slow"))
          , get (localUrl port "/hello")
          , get "http://127.0.0.1:1/"
          , get (localUrl port "/status/404")
          ]
      map (fmap (\(r, b) -> (r.status, b))) rs
        `shouldBe` [ Left (Failure CURLE_OPERATION_TIMEDOUT)
                   , Right (200, "hello")
                   , Left (Failure CURLE_COULDNT_CONNECT)
                   , Right (404, "error body")
                   ]

    it "returns nothing for no requests" $ liftIO $ do
      rs <- c.fetchConcurrently []
      length rs `shouldBe` 0

succeeds :: Either Failure a -> IO a
succeeds = either (expectationFailure . show) pure

failsWith :: CURLcode -> Either Failure a -> IO ()
failsWith code = either (`shouldBe` Failure code) (\_ -> expectationFailure ("succeeded, expected " <> show code))

splitEvery :: Int -> ByteString -> [ByteString]
splitEvery n b
  | BS.null b = []
  | otherwise = let (h, t) = BS.splitAt n b in h : splitEvery n t

lookupAll :: CI ByteString -> [(CI ByteString, ByteString)] -> [ByteString]
lookupAll n hs = [v | (k, v) <- hs, k == n]

inTemp :: (FilePath -> IO a) -> IO a
inTemp k = withSystemTempDirectory "download" (k . (</> "body"))

fileIs :: FilePath -> ByteString -> IO ()
fileIs path expected = do
  size <- getFileSize path
  size `shouldBe` fromIntegral (BS.length expected)
  got <- BS.readFile path
  (got == expected) `shouldBe` True

-- | Resolves other.test to the server, as a second origin.
otherTest :: Integral a => a -> Hs.Request Hs.HTTP
otherTest port = Network.resolve [Network.Resolve "other.test" (fromIntegral port) ["127.0.0.1"]]
