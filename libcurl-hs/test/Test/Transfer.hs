{-# LANGUAGE QuasiQuotes #-}

module Test.Transfer (tests) where

import Control.Concurrent (threadDelay)
import Control.Concurrent.Async (async, forConcurrently, waitCatch)
import Control.Concurrent.STM
import Control.Exception
  ( ErrorCall (..)
  , SomeException
  , displayException
  , finally
  , fromException
  , throwIO
  , toException
  , try
  )
import Control.Monad (filterM, forM_, unless, void)
import Control.Monad.IO.Class (liftIO)
import Control.Retry (RetryPolicyM (..), constantDelay, limitRetries, rsCumulativeDelay)
import Curl
import Curl.Code
import Curl.Cookie qualified as Cookie
import Curl.HTTP qualified as HTTP
import Curl.Internal qualified as Internal
import Curl.Internal.Driver qualified as Driver
import Curl.Internal.Pipe
import Curl.Low.Callback qualified as C
import Curl.Low.Easy qualified as LowEasy
import Curl.Low.Marshal (retain)
import Curl.Network qualified as Network
import Curl.Retry qualified as Retry
import Curl.Session qualified as Session
import Curl.Test qualified as Test
import Curl.URL qualified as URL
import Curl.Utils.Server (encodedBody, plainBody, withServer, withSilentServer)
import Curl.Utils.Test (HasServer, onServer, within)
import Data.ByteString (ByteString)
import Data.ByteString qualified as BS
import Data.ByteString.Char8 qualified as BS8
import Data.ByteString.Lazy qualified as LBS
import Data.Either (isRight)
import Data.Foldable (toList)
import Data.IORef
import Data.Maybe (fromMaybe, isJust, isNothing)
import Data.Text qualified as Text
import Data.Text.Encoding qualified as Text
import Data.Time (NominalDiffTime)
import System.Directory.OsPath
  ( doesFileExist
  , getFileSize
  , getTemporaryDirectory
  , removePathForcibly
  )
import System.File.OsPath qualified as File
import System.IO.Error (isAlreadyInUseError)
import System.OsPath (OsPath, encodeUtf, osp, (</>))
import System.Timeout qualified as System
import Test.Sandwich
import Test.Server (serving)
import Test.Util (at, errorCode, listReader, retries, retryPolicy)

tests :: HasServer context => SpecFree context IO ()
tests = describe "Transfers" $ do
  it "fetches on fresh" $ serving "/hello" $ \u -> do
    r <- fetch fresh (HTTP.get u)
    r.code `shouldBe` HTTP.OK
    r.body `shouldBe` "hello"
    HTTP.lookupHeader "content-type" r.meta.headers `shouldBe` Just "text/plain"

  it "fetches on a session, many times over one connection" $ onServer $ \port ->
    Session.with Session.defaultConfig $ \s -> do
      u <- at port "/hello"
      rs <- mapM (const (fetch s (HTTP.get u))) [1 .. 5 :: Int]
      map (.body) rs `shouldBe` replicate 5 "hello"
      (last rs).info.connection.connects `shouldBe` 0

  it "reuses a session's connection unless told to open a new one" $ serving "/hello" $ \u -> do
    let pair first second = within 10 . Session.with Session.defaultConfig $ \s -> do
          a <- fetch s (HTTP.get u <> first)
          b <- fetch s (HTTP.get u <> second)
          pure (a.info.connection.connectionId == b.info.connection.connectionId, b.info.connection.connects)
    pair mempty mempty >>= (`shouldBe` Just (True, 0))
    pair mempty Network.freshConnect >>= (`shouldBe` Just (False, 1))
    pair Network.forbidReuse mempty >>= (`shouldBe` Just (False, 1))

  it "sends a body with its content type" $ serving "/echo" $ \u -> do
    r <-
      fetch
        fresh
        (HTTP.post u <> HTTP.body HTTP.textPlain "abc")
    r.body `shouldBe` "abc"
    HTTP.lookupHeader "x-content-type" r.meta.headers `shouldBe` Just "text/plain"

  it "sends no form content type for a plain upload" $ serving "/echo" $ \u -> do
    r <- fetch fresh (HTTP.post u <> upload (bytes "x"))
    HTTP.lookupHeader "x-content-type" r.meta.headers `shouldBe` Just "none"

  it "streams an upload through the read callback" $ serving "/echo" $ \u -> do
    let pieces = replicate 50 (BS.replicate 10000 97)
        source = rewindable Nothing (listReader pieces)
    r <- fetch fresh (HTTP.put u <> upload source)
    r.body `shouldBe` BS.concat pieces
    HTTP.lookupHeader "x-method" r.meta.headers `shouldBe` Just "PUT"

  it "streams a lazy list as the upload reads it, in chunks" $ serving "/echo" $ \u -> do
    let pieces = replicate 50 (BS.replicate 10000 97) <> ["", "end"]
    r <- fetch fresh (HTTP.post u <> upload (chunks pieces))
    r.body `shouldBe` BS.concat pieces
    HTTP.lookupHeader "x-transfer-encoding" r.meta.headers `shouldBe` Just "chunked"

  it "throws what forcing an upload's list threw" $ serving "/echo" $ \u -> do
    r <- try (fetch fresh (HTTP.post u <> upload (chunks ("abc" : errorWithoutStackTrace "boom"))))
    either (\(ErrorCall m) -> Just m) (const Nothing) r `shouldBe` Just "boom"

  it "sends a header" $ serving "/echo" $ \u -> do
    r <- fetch fresh (HTTP.get u <> HTTP.header "X-Test" "yes")
    HTTP.lookupHeader "x-test" r.meta.headers `shouldBe` Just "yes"

  it "scopes a secret in a session's defaults again on each hop" $ onServer $ \port -> do
    origin' <- at port "/"
    let config =
          Session.defaultConfig{Session.defaults = forOrigin origin' (HTTP.secretHeader "X-Api-Key" "k")}
        resolve = Network.resolve [Network.Resolve "other.test" (fromIntegral port) ["127.0.0.1"]]
    r <- Session.with config $ \s -> do
      same <- at port "/same-secret" >>= \u -> fetch s (HTTP.get u <> resolve)
      cross <- at port "/cross-secret" >>= \u -> fetch s (HTTP.get u <> resolve)
      pure (same.body, cross.body)
    r `shouldBe` ("k", "none")

  it "times every hop together, as curl does" $ serving "/chain/2" $ \u -> do
    r <- fetch fresh (HTTP.get u)
    (r.info.timings.redirect > 0, r.info.timings.total >= r.info.timings.redirect)
      `shouldBe` (True, True)

  it "follows exactly the redirect limit, and counts every hop" $ onServer $ \port -> do
    within3 <-
      at port "/chain/3" >>= \u -> fetch fresh (HTTP.get u <> HTTP.followRedirects HTTP.defaultRedirects{HTTP.limit = 3})
    (within3.body, length within3.meta.redirects, within3.info.redirects.count)
      `shouldBe` ("hello", 3, 3)
    past <-
      at port "/chain/4" >>= \u ->
        try @Error (fetch fresh (HTTP.get u <> HTTP.followRedirects HTTP.defaultRedirects{HTTP.limit = 3}))
    errorCode past `shouldBe` CURLE_TOO_MANY_REDIRECTS

  it "refuses to send a one-shot body again after a redirect" $ onServer $ \port -> do
    u <- at port "/redirect-with/307"
    reader <- listReader ["abc"]
    r <- try @Error (fetch fresh (HTTP.put u <> upload (oneShot Nothing reader)))
    errorCode r `shouldBe` CURLE_SEND_FAIL_REWIND

  it "follows a stub's redirect" $ liftIO $ do
    u <- URL.parse "http://example.com/start"
    let s = Test.stubHTTP mempty $ \req -> pure $ case URL.render <$> urlOf req of
          Just "http://example.com/next" -> Test.ok "done"
          _ -> Test.reply HTTP.Found [("Location", "/next")] ""
    r <- fetch s (HTTP.get u)
    (r.body, map (.status) r.meta.redirects) `shouldBe` ("done", [HTTP.Found])

  it "sends dot segments with HTTP.pathAsIs, and a target with HTTP.requestTarget" $ onServer $ \port -> do
    u <- URL.parseWith [URL.PathAsIs] (Text.pack ("http://127.0.0.1:" <> show port <> "/raw/../raw/x"))
    squashed <- within 10 (fetch fresh (HTTP.get u))
    asIs <- within 10 (fetch fresh (HTTP.get u <> HTTP.pathAsIs))
    target <- within 10 (fetch fresh (HTTP.get u <> HTTP.requestTarget "/raw/target"))
    map (fmap (.body)) [squashed, asIs, target]
      `shouldBe` [Just "/raw/x", Just "/raw/../raw/x", Just "/raw/target"]

  it "returns a non-2xx status as data" $ serving "/status/404" $ \u -> do
    r <- fetch fresh (HTTP.get u)
    r.code `shouldBe` HTTP.NotFound

  it "names the URL and keeps the earlier attempts in a StatusError" $ liftIO $ do
    u <- URL.parse "http://example.com/busy"
    s <-
      Test.script
        mempty
        [ Right (Test.reply HTTP.ServiceUnavailable [] "busy")
        , Right (Test.reply HTTP.ServiceUnavailable [] "still busy")
        ]
    let retrying = retries 1
    r <- try (fetch s (HTTP.get u <> retrying <> HTTP.expectSuccess))
    case r of
      Left (e :: HTTP.StatusError) ->
        (URL.render e.response.url, length e.response.attempts, e.response.body)
          `shouldBe` (URL.render u, 1, "still busy")
      Right _ -> expectationFailure "no StatusError"

  it "throws StatusError with the body under expectSuccess" $ serving "/status/500" $ \u -> do
    r <- try (fetch fresh (HTTP.get u <> HTTP.expectSuccess))
    case r of
      Left (e :: HTTP.StatusError) -> (e.response.code, e.response.body) `shouldBe` (HTTP.InternalServerError, "error body")
      Right _ -> expectationFailure "no StatusError"

  it "reads a large body through a small queue" $ onServer $ \port ->
    Session.with Session.defaultConfig $ \s -> do
      u <- at port "/big/4000000"
      r <- fetch s (HTTP.get u <> queueBytes 32768)
      BS.length r.body `shouldBe` 4000000

  -- curl passes 16 KiB pieces. A queue under 32 KiB can be too full for one
  -- more piece, and too empty for its reader to wake the transfer.
  it "streams a large body through a queue smaller than two of curl's pieces" $ onServer $ \port ->
    Session.with Session.defaultConfig $ \s -> do
      u <- at port "/big/4000000"
      r <- within 10 . withResponse s (HTTP.get u <> queueBytes 20000) $ \st ->
        threadDelay 200_000 >> readAll maxBound st.body
      (LBS.length <$> r) `shouldBe` Just 4000000

  it "wakes a paused transfer once a reader empties a queue of fewer than 2 bytes" $ onServer $ \port ->
    Session.with Session.defaultConfig $ \s -> do
      u <- at port "/big/1000000"
      r <- within 10 . withResponse s (HTTP.get u <> queueBytes 1) $ \st ->
        threadDelay 200_000 >> readAll maxBound st.body
      (LBS.length <$> r) `shouldBe` Just 1000000

  it "reports the response's HTTP version" $ serving "/hello" $ \u -> do
    r <- fetch fresh (HTTP.get u)
    r.meta.version `shouldBe` Just HTTP.HTTP1_1

  it "fetches a HEAD that declares a length without a body" $ serving "/big/50000000" $ \u -> do
    r <- fetch fresh (HTTP.head u)
    (r.code, r.body) `shouldBe` (HTTP.OK, "")
    HTTP.lookupHeader "content-length" r.meta.headers `shouldBe` Just "50000000"

  it "reports progress while the reader holds the body back" $ serving "/big/4000000" $ \u -> do
    seen <- newIORef Nothing
    withResponse fresh (HTTP.get u <> queueBytes 32768 <> onProgress (writeIORef seen . Just)) $ \st -> do
      _ <- st.body
      threadDelay 600_000
    p <- readIORef seen
    fmap (.downloadTotal) p `shouldBe` Just (Just 4000000)
    fmap ((> 0) . (.downloaded)) p `shouldBe` Just True

  it "fails a body that its session closes, rather than end it early" $ serving "/big/50000000" $ \u -> do
    gate <- newEmptyTMVarIO
    reader <- Session.with Session.defaultConfig $ \s -> do
      started <- newEmptyTMVarIO
      a <- async . withResponse s (HTTP.get u <> queueBytes 32768) $ \st -> do
        _ <- st.body
        atomically (putTMVar started ())
        atomically (takeTMVar gate)
        let drain = st.body >>= \c -> if BS.null c then pure () else drain
        drain
      atomically (takeTMVar started)
      pure a
    atomically (putTMVar gate ())
    r <- waitCatch reader
    either (fmap (\SessionClosed -> True) . fromException) (const Nothing) r `shouldBe` Just True

  it "makes reads after stop throw TransferStopped" $ onServer $ \port ->
    Session.with Session.defaultConfig $ \s -> do
      u <- at port "/big/50000000"
      thrown <- withResponse s (HTTP.get u) $ \st -> do
        void st.body
        st.stop
        r <- try st.body
        void st.finish
        pure (either (== TransferStopped) (const False) r)
      thrown `shouldBe` True

  it "makes reads after withResponse returns throw ScopeEnded, whatever the size" $
    onServer $ \port ->
      Session.with Session.defaultConfig $ \s -> do
        let escape path = do
              u <- at port path
              st <- withResponse s (HTTP.get u) pure
              try st.body
        small <- escape "/hello"
        big <- escape "/big/50000000"
        ( either (Just . (== ScopeEnded)) (const Nothing) small
          , either (Just . (== ScopeEnded)) (const Nothing) big
          )
          `shouldBe` (Just True, Just True)

  it "leaves the session usable after an early return" $ onServer $ \port ->
    Session.with Session.defaultConfig $ \s -> do
      big <- at port "/big/50000000"
      hello <- at port "/hello"
      withResponse s (HTTP.get big) (const (pure ()))
      r <- fetch s (HTTP.get hello)
      r.body `shouldBe` "hello"

  it "cancels with System.Timeout at once" $ serving "/slow" $ \u -> do
    r <- System.timeout 300_000 (fetch fresh (HTTP.get u))
    isNothing r `shouldBe` True

  it "throws DeadlineExceeded" $ serving "/slow" $ \u -> do
    r <- try @DeadlineExceeded (fetch fresh (HTTP.get u <> deadline 0.3))
    shouldBeLeft r

  -- A server answers 503 only to its first /flaky request.
  it "retries a 503 and records the attempt" $ liftIO $ withServer $ \port ->
    at port "/flaky" >>= \u -> do
      let policy = retries 3
      r <- fetch fresh (HTTP.get u <> policy)
      r.body `shouldBe` "recovered"
      map (Retry.causeSent . (.cause)) r.attempts `shouldBe` [True]

  it "runs the completion hooks of the defaults and of the request" $ onServer $ \port -> do
    seen <- newIORef ([] :: [(String, Maybe Int)])
    let hook tag c = modifyIORef' seen ((tag, c.code) :)
        config = Session.defaultConfig{Session.defaults = onComplete (hook "defaults")}
    Session.with config $ \s -> do
      u <- at port "/hello"
      void (fetch s (HTTP.get u <> onComplete (hook "request")))
    readIORef seen >>= (`shouldBe` [("request", Just 200), ("defaults", Just 200)])

  it "wraps a runner through Curl.Internal" $ onServer $ \port -> do
    seen <- newIORef []
    let logged r =
          r{Internal.run = \plan k -> modifyIORef' seen (plan.url :) >> Internal.runOnce r plan k}
    u <- at port "/hello"
    r <- fetch (logged fresh) (HTTP.get u)
    r.body `shouldBe` "hello"
    readIORef seen >>= (`shouldBe` [u])

  it "explains a body over the cap, with the URL and the setting to change" $ serving "/big/100000" $ \u -> do
    r <- try (fetch fresh (HTTP.get u <> maxInMemory 1000))
    case r of
      Left (e :: Error) -> do
        e.url `shouldBe` Just u
        Text.isInfixOf "maxInMemory" (Text.pack (displayException e)) `shouldBe` True
      Right _ -> expectationFailure "no Error"

  it "caps a whole body in memory that another fold reads too" $ serving "/big/100000" $ \u -> do
    let both = (,) <$> toStrict <*> foldChunks (\n _ -> n + 1) (0 :: Int)
    r <- try (fetchWith fresh both (HTTP.get u <> maxInMemory 1000))
    either (\(e :: Error) -> (e.code, e.url)) (const (CURLE_OK, Nothing)) r
      `shouldBe` (CURLE_FILESIZE_EXCEEDED, Just u)

  it "explains a URL whose scheme the protocol does not take" $ liftIO $ do
    u <- URL.parse "ftp://127.0.0.1:1/x"
    r <- try (fetch fresh (HTTP.get u))
    case r of
      Left (e :: Error) -> Text.isInfixOf "transfer FTP" (fromMaybe "" e.hint) `shouldBe` True
      Right _ -> expectationFailure "no Error"

  it "times a silent transfer out on curl's own timer" $ liftIO $ withSilentServer $ \port -> do
    u <- at port "/"
    r <- within 10 (try @Error (fetch fresh (HTTP.get u <> timeout 0.5)))
    fmap errorCode r `shouldBe` Just CURLE_OPERATION_TIMEDOUT

  it "times a transfer out on a deadline later than the timer still registered" $
    serving "/hello" $ \hello -> withSilentServer $ \port -> do
      silent <- at port "/"
      r <- Session.with Session.defaultConfig $ \s -> do
        _ <- fetch s (HTTP.get hello <> timeout 0.3)
        within 10 (try @Error (fetch s (HTTP.get silent <> timeout 1.5)))
      fmap errorCode r `shouldBe` Just CURLE_OPERATION_TIMEDOUT

  it "runs concurrent transfers that each close their connection" $ serving "/hello" $ \u ->
    Session.with Session.defaultConfig $ \s -> do
      r <-
        within
          10
          (forConcurrently [1 .. 50 :: Int] (\_ -> (.body) <$> fetch s (HTTP.get u <> Network.forbidReuse)))
      r `shouldBe` Just (replicate 50 "hello")

  it "starts the transfers that wait behind a connection limit" $ serving "/hello" $ \u ->
    Session.with Session.defaultConfig{Session.maxHostConnections = Just 1} $ \s -> do
      r <- within 10 (forConcurrently [1 .. 5 :: Int] (\_ -> (.body) <$> fetch s (HTTP.get u)))
      r `shouldBe` Just (replicate 5 "hello")

  it "knows that a refused connection sent nothing" $ liftIO $ do
    u <- URL.parse "http://127.0.0.1:1/x"
    r <- try (fetch fresh (HTTP.get u))
    case r of
      Left (e :: Error) -> (e.code, e.sent) `shouldBe` (CURLE_COULDNT_CONNECT, False)
      Right _ -> expectationFailure "no Error"

  it "downloads to a file through a part file" $ onServer $ \port -> downloadTo "download" port $ \path -> do
    u <- at port "/big/100000"
    void (download fresh (HTTP.get u) path)
    getFileSize path >>= (`shouldBe` 100000)
    doesFileExist (path <> [osp|.part|]) >>= (`shouldBe` False)

  it "revalidates with an ETag, and gets NotModified for an unchanged body" $ serving "/tagged" $ \u -> do
    r <- fetch fresh (HTTP.get u)
    let tag = HTTP.etag r.meta
    tag `shouldBe` Just (HTTP.ETag "\"v1\"")
    r' <- fetch fresh (HTTP.get u <> HTTP.ifNoneMatch (toList tag))
    r'.code `shouldBe` HTTP.NotModified

  forM_
    [
      ( "resumes a download with the part file's saved ETag"
      , "tagged"
      , "01234"
      , Just "/tagged"
      , mempty
      , "0123456789"
      )
    , ("starts over on a part file without its meta file", "bare", "01234", Nothing, mempty, "fresh body")
    ,
      ( "starts over on a part file from another URL"
      , "other"
      , "01234"
      , Just "/elsewhere"
      , mempty
      , "fresh body"
      )
    ,
      ( "starts over when the server refuses the range"
      , "longer"
      , "0123456789X"
      , Just "/tagged"
      , mempty
      , "fresh body"
      )
    ,
      ( "starts over when the server refuses the range, under expectSuccess"
      , "longer-expect"
      , "0123456789X"
      , Just "/tagged"
      , HTTP.expectSuccess
      , "fresh body"
      )
    ,
      ( "starts over when the byte it asks for again differs"
      , "differs"
      , "0123X"
      , Just "/tagged"
      , mempty
      , "fresh body"
      )
    ]
    $ \(title, name, part, metaURL, extra, expected) ->
      it title $ onServer $ \port -> downloadTo name port $ \path -> do
        File.writeFile' (path <> [osp|.part|]) part
        forM_ metaURL $ \p -> File.writeFile' (path <> [osp|.part.meta|]) (resumeMeta port p "etag \"v1\"")
        u <- at port "/tagged"
        void (download fresh (HTTP.get u <> extra) path)
        File.readFile' path >>= (`shouldBe` expected)

  it "finishes a complete part file from a one-byte reply" $ onServer $ \port -> downloadTo "complete" port $ \path -> do
    File.writeFile' (path <> [osp|.part|]) "0123456789"
    File.writeFile' (path <> [osp|.part.meta|]) (resumeMeta port "/tagged" "etag \"v1\"")
    u <- at port "/tagged"
    r <- download fresh (HTTP.get u) path
    HTTP.lookupHeader "content-range" r.meta.headers `shouldBe` Just "bytes 9-9/10"
    File.readFile' path >>= (`shouldBe` "0123456789")

  it "decodes a body in each content coding" $ onServer $ \port ->
    forM_ ["gzip", "deflate", "rawdeflate", "br", "zstd"] $ \c -> downloadTo (Text.unpack c) port $ \path -> do
      u <- at port ("/encoded/" <> Text.unpack c)
      void (download fresh (HTTP.get u) path)
      File.readFile' path >>= (`shouldBe` plainBody)

  it "resumes an encoded body from the encoded bytes it holds" $ onServer $ \port ->
    forM_ ["gzip", "br", "zstd"] $ \c -> downloadTo ("half-" <> Text.unpack c) port $ \path -> do
      let coded = encodedBody c
          p = "/encoded/" <> Text.unpack c
      File.writeFile' (path <> [osp|.part|]) (BS.take (BS.length coded `div` 2) coded)
      File.writeFile'
        (path <> [osp|.part.meta|])
        (codedMeta port p (BS8.pack ("etag " <> show c)) (Text.encodeUtf8 c))
      u <- at port p
      r <- download fresh (HTTP.get u) path
      r.code `shouldBe` HTTP.PartialContent
      File.readFile' path >>= (`shouldBe` plainBody)

  it "decodes a complete encoded part file without downloading it again" $ onServer $ \port ->
    downloadTo "whole-gzip" port $ \path -> do
      let coded = encodedBody "gzip"
          n = BS.length coded
      File.writeFile' (path <> [osp|.part|]) coded
      File.writeFile' (path <> [osp|.part.meta|]) (codedMeta port "/encoded/gzip" "etag \"gzip\"" "gzip")
      u <- at port "/encoded/gzip"
      r <- download fresh (HTTP.get u) path
      HTTP.lookupHeader "content-range" r.meta.headers
        `shouldBe` Just (BS8.pack ("bytes " <> show (n - 1) <> "-" <> show (n - 1) <> "/" <> show n))
      File.readFile' path >>= (`shouldBe` plainBody)

  it "starts over when a resumed reply comes in another coding" $ onServer $ \port ->
    downloadTo "recoded" port $ \path -> do
      let coded = encodedBody "gzip"
      File.writeFile' (path <> [osp|.part|]) (BS.take 100 coded)
      File.writeFile' (path <> [osp|.part.meta|]) (codedMeta port "/encoded/gzip" "etag \"gzip\"" "br")
      u <- at port "/encoded/gzip"
      r <- download fresh (HTTP.get u) path
      r.code `shouldBe` HTTP.OK
      File.readFile' path >>= (`shouldBe` plainBody)

  it "fails a body that does not decode, and keeps none of it" $ onServer $ \port ->
    downloadTo "corrupt" port $ \path -> do
      u <- at port "/encoded/corrupt"
      r <- try (download fresh (HTTP.get u) path)
      errorCode r `shouldBe` CURLE_BAD_CONTENT_ENCODING
      doesFileExist path >>= (`shouldBe` False)

  it "takes an empty encoded body as an empty file" $ onServer $ \port ->
    downloadTo "empty-gzip" port $ \path -> do
      u <- at port "/empty-gzip"
      void (download fresh (HTTP.get u) path)
      File.readFile' path >>= (`shouldBe` "")

  it "applies maxFileSize to the decoded body" $ onServer $ \port ->
    withTempPath "capped" port $ \path -> do
      u <- at port "/encoded/gzip"
      let cap = fromIntegral (BS.length (encodedBody "gzip") * 2)
      r <- try (download fresh (HTTP.get u <> maxFileSize cap) path)
      errorCode r `shouldBe` CURLE_FILESIZE_EXCEEDED

  it "starts over when a partial reply starts elsewhere" $ onServer $ \port -> downloadTo "misranged" port $ \path -> do
    File.writeFile' (path <> [osp|.part|]) "01234"
    File.writeFile' (path <> [osp|.part.meta|]) (resumeMeta port "/misranged" "etag \"v1\"")
    u <- at port "/misranged"
    void (download fresh (HTTP.get u) path)
    File.readFile' path >>= (`shouldBe` "fresh body")

  it "keeps a resumable part file through an error status" $ onServer $ \port -> withTempPath "kept" port $ \path -> do
    let meta = resumeMeta port "/status/503" "etag \"v1\""
    File.writeFile' (path <> [osp|.part|]) "01234"
    File.writeFile' (path <> [osp|.part.meta|]) meta
    u <- at port "/status/503"
    r <- try @HTTP.StatusError (download fresh (HTTP.get u) path)
    shouldBeLeft r
    File.readFile' (path <> [osp|.part|]) >>= (`shouldBe` "01234")
    File.readFile' (path <> [osp|.part.meta|]) >>= (`shouldBe` meta)

  it "refuses one of two downloads to the same file" $ onServer $ \port -> downloadTo "busy" port $ \path -> do
    u <- at port "/slow"
    first <- async (download fresh (HTTP.get u) path)
    let waitForPart = doesFileExist (path <> [osp|.part|]) >>= \b -> unless b (threadDelay 10_000 >> waitForPart)
    waitForPart
    -- The file exists a moment before its opener holds it, so either may win.
    second <- try @SomeException (download fresh (HTTP.get u) path)
    first' <- waitCatch first
    let outcomes = [void first', void second]
        busy = either (maybe False isAlreadyInUseError . fromException) (const False)
    length (filter busy outcomes) `shouldBe` 1
    length (filter isRight outcomes) `shouldBe` 1
    File.readFile' path >>= (`shouldBe` BS.concat (replicate 20 "tick"))

  it "leaves no file behind for a 404" $ onServer $ \port -> downloadTo "missing" port $ \path -> do
    u <- at port "/status/404"
    r <- try @HTTP.StatusError (download fresh (HTTP.get u) path)
    shouldBeLeft r
    doesFileExist path >>= (`shouldBe` False)
    doesFileExist (path <> [osp|.part|]) >>= (`shouldBe` False)

  it "keeps a cookie through a redirect, and applies it to a shared jar" $ onServer $ \port -> do
    jar <- newTVarIO mempty
    u <- at port "/cookie/set"
    r <- fetch fresh (HTTP.get u <> Cookie.shared jar)
    r.body `shouldBe` "session=abc"
    names <- map (.name) . Cookie.toList <$> readTVarIO jar
    names `shouldBe` ["session"]

  it "reads Retry-After only from a response that has one" $ onServer $ \port -> do
    without <- at port "/status/503" >>= fetch fresh . HTTP.get
    with <- at port "/retry-after/2" >>= fetch fresh . HTTP.get
    (without.meta.retryAfter, with.meta.retryAfter) `shouldBe` (Nothing, Just 2)

  it "keeps an HttpOnly cookie that curl reports" $ onServer $ \port -> do
    jar <- newTVarIO mempty
    u <- at port "/cookie/httponly"
    r <- fetch fresh (HTTP.get u <> Cookie.shared jar)
    r.body `shouldBe` "session=abc"
    map (\c -> (c.name, c.httpOnly)) . Cookie.toList <$> readTVarIO jar
      >>= (`shouldBe` [("session", True)])

  it "sends an HttpOnly cookie from a jar" $ onServer $ \port -> do
    u <- at port "/cookie/check"
    let cookie = Cookie.Cookie "127.0.0.1" False "/" False True Nothing "session" "abc"
    r <- fetch fresh (HTTP.get u <> Cookie.jar (Cookie.fromList [cookie]))
    r.body `shouldBe` "session=abc"

  it "retries a stub's failure, and records both requests" $ liftIO $ do
    s <- Test.script mempty [Left (Test.failWith CURLE_COULDNT_CONNECT), Right (Test.ok "[]")]
    (r, sent) <- Test.recording s
    u <- URL.parse "http://example.com/users"
    let policy = retries 3
    resp <- fetch r (HTTP.get u <> policy)
    resp.body `shouldBe` "[]"
    length resp.attempts `shouldBe` 1
    length <$> sent >>= (`shouldBe` 2)

  it "asks the policy once per status retry, and records its wait" $ liftIO $ do
    asked <- newIORef (0 :: Int)
    let counted = RetryPolicyM (\_ -> Just 10_000 <$ modifyIORef' asked (+ 1))
        policy = retryPolicy (counted <> limitRetries 3)
        unavailable = Right (Test.reply HTTP.ServiceUnavailable [] "")
    s <- Test.script mempty [unavailable, unavailable, Right (Test.ok "[]")]
    u <- URL.parse "http://example.com/users"
    resp <- fetch s (HTTP.get u <> policy)
    resp.body `shouldBe` "[]"
    map (.delay) resp.attempts `shouldBe` [0.01, 0.01]
    readIORef asked >>= (`shouldBe` 2)

  it "hands over the last status as data once the policy gives up" $ liftIO $ do
    let policy = retries 1
        unavailable = Right (Test.reply HTTP.ServiceUnavailable [] "busy")
    s <- Test.script mempty [unavailable, unavailable]
    u <- URL.parse "http://example.com/users"
    resp <- fetch s (HTTP.get u <> policy)
    (resp.code, resp.body, length resp.attempts) `shouldBe` (HTTP.ServiceUnavailable, "busy", 1)

  it "waits a 429's Retry-After in place of the policy's delay" $ liftIO $ do
    s <- Test.script mempty [Right (retryAfter HTTP.TooManyRequests 0.02), Right (Test.ok "[]")]
    u <- URL.parse "http://example.com/users"
    resp <- fetch s (HTTP.get u <> retries 3)
    (resp.body, map (.delay) resp.attempts) `shouldBe` ("[]", [0.02])

  it "counts a Retry-After in the cumulative delay that retryOn sees" $ liftIO $ do
    seen <- newIORef []
    let cfg =
          Retry.defaultConfig
            { Retry.policy = constantDelay 0 <> limitRetries 3
            , Retry.retryOn = \rs f -> modifyIORef' seen (rsCumulativeDelay rs :) >> Retry.transient rs f
            }
        unavailable = Right (Test.reply HTTP.ServiceUnavailable [] "")
    s <-
      Test.script mempty [Right (retryAfter HTTP.TooManyRequests 0.02), unavailable, Right (Test.ok "[]")]
    u <- URL.parse "http://example.com/users"
    _ <- fetch s (HTTP.get u <> Retry.retry cfg)
    reverse <$> readIORef seen >>= (`shouldBe` [0, 20_000])

  it "hands over a status whose Retry-After is longer than maxRetryAfter" $ liftIO $ do
    s <- Test.script mempty [Right (retryAfter HTTP.ServiceUnavailable 5), Right (Test.ok "[]")]
    u <- URL.parse "http://example.com/users"
    let cfg =
          Retry.defaultConfig
            { Retry.policy = constantDelay 0 <> limitRetries 3
            , Retry.maxRetryAfter = 1
            }
    resp <- fetch s (HTTP.get u <> Retry.retry cfg)
    (resp.code, length resp.attempts) `shouldBe` (HTTP.ServiceUnavailable, 0)

  it "takes Retry-After only from a 429 or a 503" $ liftIO $ do
    s <- Test.script mempty [Right (retryAfter HTTP.InternalServerError 5), Right (Test.ok "[]")]
    u <- URL.parse "http://example.com/users"
    resp <- fetch s (HTTP.get u <> retries 3)
    (resp.body, map (.delay) resp.attempts) `shouldBe` ("[]", [0])

  it "does not repeat a POST that was sent, unless retryUnsafe" $ liftIO $ do
    u <- URL.parse "http://example.com/users"
    let replies = [Right (Test.reply HTTP.ServiceUnavailable [] ""), Right (Test.ok "[]")]
        cfg = Retry.defaultConfig{Retry.policy = constantDelay 0 <> limitRetries 3}
    (safe, sentSafe) <- Test.script mempty replies >>= Test.recording
    a <- fetch safe (HTTP.post u <> Retry.retry cfg)
    (unsafe, sentUnsafe) <- Test.script mempty replies >>= Test.recording
    b <- fetch unsafe (HTTP.post u <> Retry.retry cfg{Retry.retryUnsafe = True})
    (a.code, b.code) `shouldBe` (HTTP.ServiceUnavailable, HTTP.OK)
    (,) <$> (length <$> sentSafe) <*> (length <$> sentUnsafe) >>= (`shouldBe` (1, 2))

  it "rethrows the last error with the earlier attempts once the policy gives up" $ liftIO $ do
    s <-
      Test.script
        mempty
        [Left (Test.failWith CURLE_COULDNT_CONNECT), Left (Test.failWith CURLE_RECV_ERROR)]
    u <- URL.parse "http://example.com/users"
    r <- try (fetch s (HTTP.get u <> retries 1))
    let causes e = [c | Retry.Attempt{cause = Retry.Error c} <- e.attempts]
    either (\(e :: Error) -> (e.code, map (.code) (causes e))) (const (CURLE_OK, [])) r
      `shouldBe` (CURLE_RECV_ERROR, [CURLE_COULDNT_CONNECT])

  it "fails only the transfer whose reply reader throws" $ liftIO $ do
    d <- Driver.newDriver (const (pure ()))
    bad <- submitJob d [devNull] [] (\_ -> throwIO (ErrorCall "a reply reader that throws"))
    good <- submitJob d [devNull] [] (\_ -> pure ())
    badEnd <- within 5 (atomically (awaitEnded bad))
    goodEnd <- within 5 (atomically (awaitEnded good))
    (badEnd >>= either (fmap displayException . fromException @ErrorCall) (const Nothing))
      `shouldBe` Just "a reply reader that throws"
    fmap (either (const False) (== Completed)) goodEnd `shouldBe` Just True
    isNothing <$> Driver.driverCrash d >>= (`shouldBe` True)
    within 5 (Driver.closeDriver d) >>= (`shouldBe` Just ())

  it "fails only the transfer whose release throws" $ liftIO $ do
    d <- Driver.newDriver (const (pure ()))
    bad <- submitJob d [devNull, failingFree] [] (\_ -> pure ())
    good <- submitJob d [devNull] [] (\_ -> pure ())
    badEnd <- within 5 (atomically (awaitEnded bad))
    goodEnd <- within 5 (atomically (awaitEnded good))
    (badEnd >>= either (fmap displayException . fromException @ErrorCall) (const Nothing))
      `shouldBe` Just "a release that throws"
    fmap (either (const False) (== Completed)) goodEnd `shouldBe` Just True
    isNothing <$> Driver.driverCrash d >>= (`shouldBe` True)
    within 5 (Driver.closeDriver d) >>= (`shouldBe` Just ())

  it "closes a crashed driver, and keeps its crash" $ liftIO $ do
    d <- Driver.newDriver (const (pure ()))
    Driver.injectCrash d (toException (ErrorCall "a broken multi handle"))
    within 5 (Driver.closeDriver d) >>= (`shouldBe` Just ())
    isJust <$> Driver.driverCrash d >>= (`shouldBe` True)
    r <- try (submitJob d [devNull] [] (\_ -> pure ()))
    either (isJust . fromException @DriverCrashed) (const False) r `shouldBe` True

  it "releases the running transfers of a crashed driver" $ onServer $ \port -> do
    d <- Driver.newDriver (const (pure ()))
    released <- newIORef False
    let probe = Internal.Write [] "<probe>" (\ctx _ -> ctx.afterCleanup (writeIORef released True))
    running <-
      submitJob
        d
        [urlWrite (Text.pack ("http://127.0.0.1:" <> show port <> "/slow")), probe]
        [discardBody]
        (\_ -> pure ())
    threadDelay 100_000
    Driver.injectCrash d (toException (ErrorCall "a broken multi handle"))
    ended <- within 5 (atomically (awaitEnded running))
    maybe False (either (isJust . fromException @DriverCrashed) (const False)) ended `shouldBe` True
    readIORef released >>= (`shouldBe` True)
    within 5 (Driver.closeDriver d) >>= (`shouldBe` Just ())

submitJob
  :: Driver.Driver -> [Internal.Write] -> [Internal.Write] -> (LowEasy.Handle -> IO ()) -> IO Pipe
submitJob d writes own onEnd = do
  Driver.JobRef{jobId, pipe} <- Driver.newJobRef d
  Driver.submit d Driver.Job{jobId, pipe, writes, own, onEnd, receive = Nothing}
  pure pipe

urlWrite :: Text.Text -> Internal.Write
urlWrite = Internal.option "CURLOPT_URL" Internal.textIn

devNull :: Internal.Write
devNull = urlWrite "file:///dev/null"

discardBody :: Internal.Write
discardBody =
  Internal.Write ["CURLOPT_WRITEFUNCTION"] "<discard>" $
    Internal.setOption
      "CURLOPT_WRITEFUNCTION"
      (Internal.callbackIn C.Curl_write_callback)
      (Internal.writeCallback (\_ -> pure ()) (\_ -> pure (Internal.Go ())))

-- | Throws as the driver releases the handle.
failingFree :: Internal.Write
failingFree =
  Internal.Write [] "<failing free>" $ \ctx _ ->
    void (retain ctx.arena (pure ()) (\_ -> throwIO (ErrorCall "a release that throws")))

resumeMeta :: Int -> String -> ByteString -> ByteString
resumeMeta port p v = codedMeta port p v ""

codedMeta :: Int -> String -> ByteString -> ByteString -> ByteString
codedMeta port p v c = BS8.unlines [BS8.pack ("http://127.0.0.1:" <> show port <> p), v, "coding " <> c]

tempPath :: String -> Int -> IO OsPath
tempPath name port = do
  dir <- getTemporaryDirectory
  (dir </>) <$> encodeUtf ("libcurl-hs-" <> name <> "-" <> show port)

-- | Checks that a download to a fresh path in the temporary directory leaves
-- no part files.
downloadTo :: String -> Int -> (OsPath -> IO ()) -> IO ()
downloadTo name port k = withTempPath name port $ \path -> do
  k path
  filterM doesFileExist (leftovers path) >>= (`shouldBe` [])

-- | A fresh path in the temporary directory, removed after with its part files.
withTempPath :: String -> Int -> (OsPath -> IO a) -> IO a
withTempPath name port k = do
  path <- tempPath name port
  k path `finally` mapM_ removePathForcibly (path : leftovers path)

leftovers :: OsPath -> [OsPath]
leftovers path = map (path <>) [[osp|.part|], [osp|.part.meta|], [osp|.part.out|]]

retryAfter :: HTTP.Status -> NominalDiffTime -> Test.Reply HTTP
retryAfter status t =
  let r = Test.reply status [] ""
   in r{Test.meta = r.meta{HTTP.retryAfter = Just t}}
