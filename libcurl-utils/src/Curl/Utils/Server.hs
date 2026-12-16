-- | The HTTP server that the client tests and benchmarks share.
module Curl.Utils.Server
  ( localUrl
  , withServer
  , benchPort
  , serve
  , withServerProcess
  , awaitServer
  , withCountingServer
  , patterned
  , newApp
  , quiet
  , withSilentServer
  , withRawServer
  , withListener
  , listening
  , plainBody
  , encodedBody
  ) where

import Codec.Compression.Brotli qualified as Brotli
import Codec.Compression.GZip qualified as GZip
import Codec.Compression.Zlib qualified as Zlib
import Codec.Compression.Zlib.Raw qualified as Deflate
import Codec.Compression.Zstd qualified as Zstd
import Control.Concurrent (threadDelay)
import Control.Concurrent.Async (withAsync)
import Control.Exception (SomeException, bracket, finally, throwIO, try)
import Control.Monad (forever, unless, void)
import Data.ByteString qualified as BS
import Data.ByteString.Builder qualified as Builder
import Data.ByteString.Char8 qualified as BS8
import Data.IORef
import Data.Maybe (fromMaybe)
import Data.Text qualified as Text
import Data.Text.Encoding qualified as Text
import GHC.IO.Handle.Lock (LockMode (..), hLock)
import Network.HTTP.Types
import Network.Socket qualified as Net
import Network.Socket.ByteString qualified as NetBS
import Network.Wai
import Network.Wai.Handler.Warp
  ( Settings
  , defaultSettings
  , run
  , setOnException
  , setOnOpen
  , withApplicationSettings
  )
import System.Directory (getTemporaryDirectory)
import System.Environment (getExecutablePath)
import System.FilePath ((</>))
import System.IO (IOMode (..), withFile)
import System.Process (proc, terminateProcess, waitForProcess, withCreateProcess)

localUrl :: Int -> String -> Text.Text
localUrl port path = Text.pack ("http://127.0.0.1:" <> show port <> path)

withServer :: (Int -> IO a) -> IO a
withServer = withApplicationSettings quiet newApp

benchPort :: Int
benchPort = 18080

serve :: IO ()
serve = newApp >>= run benchPort

-- | Runs the executable again with the argument @serve@, which must call
-- 'serve'. A separate process keeps the server's work and GC out of the
-- client's numbers. Holds a lock throughout, because cabal runs benchmarks in
-- parallel on the same port and CPUs.
withServerProcess :: IO a -> IO a
withServerProcess act = do
  lockFile <- (</> "libcurl-bench.lock") <$> getTemporaryDirectory
  withFile lockFile AppendMode $ \lock -> do
    hLock lock ExclusiveLock
    self <- getExecutablePath
    withCreateProcess (proc self ["serve"]) $ \_ _ _ server ->
      -- The next run binds the same port, so the server must be gone.
      act `finally` (terminateProcess server >> void (waitForProcess server))

awaitServer :: IO () -> IO ()
awaitServer request =
  try @SomeException request >>= \case
    Right () -> pure ()
    Left _ -> threadDelay 50_000 >> awaitServer request

-- | The callback also gets an action that counts the connections opened so
-- far.
withCountingServer :: (Int -> IO Int -> IO a) -> IO a
withCountingServer k = do
  opened <- newIORef (0 :: Int)
  let counting = setOnOpen (\_ -> True <$ atomicModifyIORef' opened (\n -> (n + 1, ()))) quiet
  withApplicationSettings counting newApp (\port -> k port (readIORef opened))

-- | @n@ bytes that cycle through every byte value. A dropped, repeated or
-- reordered piece changes them.
patterned :: Int -> BS.ByteString
patterned n = BS.pack (take n (cycle [0 .. 255]))

-- | The start of an open @bytes=n-@ range.
rangeStart :: Request -> Maybe Int
rangeStart req =
  lookup "Range" (requestHeaders req)
    >>= BS8.stripPrefix "bytes="
    >>= BS8.stripSuffix "-"
    >>= fmap fst . BS8.readInt

quiet :: Settings
quiet = setOnException (\_ _ -> pure ()) defaultSettings

newApp :: IO Application
newApp = app <$> newIORef 0

app :: IORef Int -> Application
app flaky req respond = case pathInfo req of
  ["hello"] -> respond (responseLBS status200 [("Content-Type", "text/plain")] "hello")
  ["delay", ms] -> threadDelay (read (Text.unpack ms) * 1000) >> respond (responseLBS status200 [] "done")
  ["retry-after", n] -> respond (responseLBS status503 [("Retry-After", BS8.pack (Text.unpack n))] "busy")
  ["status", n] -> respond (responseLBS (mkStatus (read (Text.unpack n)) "x") [] "error body")
  ["echo"] -> do
    b <- strictRequestBody req
    let h n = fromMaybe "none" (lookup n (requestHeaders req))
    respond $
      responseLBS
        status200
        [ ("X-Method", requestMethod req)
        , ("X-Query", rawQueryString req)
        , ("X-Test", h "X-Test")
        , ("X-Content-Type", h "Content-Type")
        , ("X-Content-Length", h "Content-Length")
        , ("X-Transfer-Encoding", h "Transfer-Encoding")
        ]
        b
  ["big", n] -> do
    let total = read (Text.unpack n) :: Int
        chunk = BS.replicate (1024 * 1024) 120
    respond . responseStream status200 [("Content-Length", BS8.pack (show total))] $ \write flush -> do
      let go left
            | left <= 0 = flush
            | otherwise = write (Builder.byteString (BS.take left chunk)) >> go (left - BS.length chunk)
      go total
  -- A tick a second, each stream at its own offset within the second.
  ["trickle", n] -> respond . responseStream status200 [] $ \write flush -> do
    flush
    threadDelay ((read (Text.unpack n) * 7919) `mod` 1_000_000)
    forever (write (Builder.byteString "0123456789abcdef") >> flush >> threadDelay 1_000_000)
  ["slow"] -> respond . responseStream status200 [] $ \write flush ->
    mapM_ (\_ -> write "tick" >> flush >> threadDelay 200_000) [1 .. 20 :: Int]
  ["tagged"] -> do
    let tag = "\"v1\""
        full = "0123456789"
        h n = lookup n (requestHeaders req)
        from = rangeStart req
    respond $ case (h "If-None-Match", h "If-Range", from) of
      (Just t, _, _) | t == tag -> responseLBS status304 [("ETag", tag)] ""
      (_, Just t, Just n)
        | t == tag && n >= 10 -> responseLBS status416 [("Content-Range", "bytes */10")] ""
        | t == tag ->
            responseLBS
              status206
              [("ETag", tag), ("Content-Range", BS8.pack ("bytes " <> show n <> "-9/10"))]
              (BS.fromStrict (BS.drop n full))
      _ -> responseLBS status200 [("ETag", tag)] "fresh body"
  ["encoded", c] -> do
    let coded = encodedBody c
        len = BS.length coded
        tag = BS8.pack (show c)
        h n = lookup n (requestHeaders req)
        from = rangeStart req
        named =
          [ ("ETag", tag)
          ,
            ( "Content-Encoding"
            , if c == "rawdeflate" || c == "corrupt" then encodingOf c else Text.encodeUtf8 c
            )
          ]
    respond $ case (h "If-Range", from) of
      (Just t, Just n)
        | t == tag && n < len ->
            responseLBS
              status206
              (("Content-Range", BS8.pack ("bytes " <> show n <> "-" <> show (len - 1) <> "/" <> show len)) : named)
              (BS.fromStrict (BS.drop n coded))
        | t == tag -> responseLBS status416 [("Content-Range", BS8.pack ("bytes */" <> show len))] ""
      _ -> responseLBS status200 named (BS.fromStrict coded)
  ["empty-gzip"] -> respond (responseLBS status200 [("Content-Encoding", "gzip")] "")
  ["misranged"] ->
    respond $ case lookup "If-Range" (requestHeaders req) of
      Just "\"v1\"" -> responseLBS status206 [("ETag", "\"v1\""), ("Content-Range", "bytes 0-9/10")] "0123456789"
      _ -> responseLBS status200 [("ETag", "\"v1\"")] "fresh body"
  ["bytes", n] -> respond (responseLBS status200 [] (BS.fromStrict (patterned (read (Text.unpack n)))))
  ["chunked", n] -> do
    let body = patterned (read (Text.unpack n))
    -- No length, so warp sends the body chunked, in uneven pieces.
    respond . responseStream status200 [] $ \write flush -> do
      let go b
            | BS.null b = flush
            | otherwise = write (Builder.byteString (BS.take 7001 b)) >> flush >> go (BS.drop 7001 b)
      go body
  ["cookies"] -> respond (responseLBS status200 [("Set-Cookie", "a=1"), ("Set-Cookie", "b=2")] "")
  ["redirect"] -> respond (responseLBS status302 [("Location", "/hello")] "")
  ["redirect-body"] ->
    respond (responseLBS status302 [("Location", "/bytes/100000")] (BS.fromStrict (patterned 50000)))
  ["cross"] -> do
    let port = maybe "" (BS8.takeWhileEnd (/= ':')) (requestHeaderHost req)
    respond (responseLBS status302 [("Location", "http://other.test:" <> port <> "/auth")] "")
  ["cross-secret"] -> do
    let port = maybe "" (BS8.takeWhileEnd (/= ':')) (requestHeaderHost req)
    respond (responseLBS status302 [("Location", "http://other.test:" <> port <> "/secret")] "")
  ["same-secret"] -> respond (responseLBS status302 [("Location", "/secret")] "")
  ["secret"] ->
    respond
      ( responseLBS
          status200
          []
          (BS.fromStrict (fromMaybe "none" (lookup "X-Api-Key" (requestHeaders req))))
      )
  ["redirect-with", n] ->
    respond (responseLBS (mkStatus (read (Text.unpack n)) "x") [("Location", "/echo")] "")
  ["space-redirect"] -> respond (responseLBS status302 [("Location", "/raw/a b")] "")
  ["empty-location"] -> respond (responseLBS status302 [("Location", "")] "moved nowhere")
  ["loop"] -> respond (responseLBS status302 [("Location", "/loop")] "")
  ["chain", n] -> case read (Text.unpack n) :: Int of
    0 -> respond (responseLBS status200 [] "hello")
    i -> respond (responseLBS status302 [("Location", "/chain/" <> BS8.pack (show (i - 1)))] "")
  ["cross-back"] -> do
    let port = maybe "" (BS8.takeWhileEnd (/= ':')) (requestHeaderHost req)
    respond (responseLBS status302 [("Location", "http://other.test:" <> port <> "/back")] "")
  ["back"] -> do
    let port = maybe "" (BS8.takeWhileEnd (/= ':')) (requestHeaderHost req)
    respond (responseLBS status302 [("Location", "http://127.0.0.1:" <> port <> "/secret")] "")
  ["auth"] ->
    respond
      ( responseLBS
          status200
          []
          (BS.fromStrict (fromMaybe "none" (lookup "Authorization" (requestHeaders req))))
      )
  "raw" : _ -> respond (responseLBS status200 [] (BS.fromStrict (rawPathInfo req)))
  ["flaky"] -> do
    c <- atomicModifyIORef' flaky (\x -> (x + 1, x))
    if c == 0
      then respond (responseLBS status503 [] "not yet")
      else respond (responseLBS status200 [] "recovered")
  ["cookie", "set"] ->
    respond
      (responseLBS status302 [("Set-Cookie", "session=abc; Path=/"), ("Location", "/cookie/check")] "")
  ["cookie", "httponly"] ->
    respond
      ( responseLBS
          status302
          [("Set-Cookie", "session=abc; Path=/; HttpOnly"), ("Location", "/cookie/check")]
          ""
      )
  ["cookie", "check"] ->
    respond
      (responseLBS status200 [] (BS.fromStrict (fromMaybe "none" (lookup "Cookie" (requestHeaders req)))))
  ["broken"] ->
    respond . responseStream status200 [("Content-Length", "200000")] $ \write flush -> do
      write (Builder.byteString (BS.replicate 50000 0))
      flush
      throwIO (userError "the test server cuts the body")
  _ -> respond (responseLBS status404 [] "not found")

-- | Accepts and never answers. Only the client's own timer can end the
-- transfer.
withSilentServer :: (Int -> IO a) -> IO a
withSilentServer = withRawServer $ \conn ->
  let drain = NetBS.recv conn 4096 >>= \b -> unless (BS.null b) drain in drain

withRawServer :: (Net.Socket -> IO ()) -> (Int -> IO a) -> IO a
withRawServer handler = withListener acceptLoop
 where
  acceptLoop sock = do
    (conn, _) <- Net.accept sock
    withAsync (handler conn `finally` Net.close conn) (const (acceptLoop sock))

withListener :: (Net.Socket -> IO ()) -> (Int -> IO a) -> IO a
withListener accept k =
  bracket listening Net.close $ \sock -> do
    port <- Net.socketPort sock
    withAsync (accept sock) (const (k (fromIntegral port)))

listening :: IO Net.Socket
listening = do
  sock <- Net.socket Net.AF_INET Net.Stream Net.defaultProtocol
  Net.setSocketOption sock Net.ReuseAddr 1
  Net.bind sock (Net.SockAddrInet 0 (Net.tupleToHostAddress (127, 0, 0, 1)))
  Net.listen sock 16
  pure sock

-- | Compressible, and long enough to span several reads.
plainBody :: BS.ByteString
plainBody = BS8.pack (concatMap (\i -> "line " <> show i <> "\n") [1 .. 20000 :: Int])

encodedBody :: Text.Text -> BS.ByteString
encodedBody = \case
  "gzip" -> lazily GZip.compress
  "deflate" -> lazily Zlib.compress
  "rawdeflate" -> lazily Deflate.compress
  "br" -> lazily Brotli.compress
  "zstd" -> Zstd.compress 3 plainBody
  _ -> BS8.replicate 4096 'x'
 where
  lazily f = BS.toStrict (f (BS.fromStrict plainBody))

encodingOf :: Text.Text -> BS.ByteString
encodingOf = \case
  "rawdeflate" -> "deflate"
  _ -> "gzip"
