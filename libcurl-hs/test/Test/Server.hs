-- | The servers that only libcurl-hs's tests need.
module Test.Server
  ( serving
  , withBadSocksServer
  , withWebSocketServer
  , withRTSPServer
  , withTLSServer
  , withSSHServer
  ) where

import Control.Concurrent (threadDelay)
import Control.Exception (SomeException, bracket, catch)
import Control.Monad (unless)
import Curl (URL)
import Curl.Utils.Server (listening, newApp, quiet, withListener, withRawServer)
import Curl.Utils.Test (HasServer, onServer)
import Data.ByteString qualified as BS
import Network.Socket qualified as Net
import Network.Socket.ByteString qualified as NetBS
import Network.Wai.Handler.WarpTLS (runTLSSocket, tlsSettings)
import Network.WebSockets qualified as WS
import System.Directory (findExecutable)
import System.FilePath ((</>))
import System.IO.Temp (withSystemTempDirectory)
import System.Process
import Test.Sandwich (ExampleT)
import Test.Util (at)

-- | The suite's server, with the URL of one of its paths.
serving :: HasServer context => String -> (URL -> IO a) -> ExampleT context IO a
serving path k = onServer (\port -> at port path >>= k)

withWebSocketServer :: (Int -> IO a) -> IO a
withWebSocketServer = withRawServer $ \conn -> do
  pending <- WS.makePendingConnection conn WS.defaultConnectionOptions
  c <- WS.acceptRequest pending
  let echo = WS.receiveDataMessage c >>= WS.sendDataMessage c >> echo
  case WS.requestPath (WS.pendingRequest pending) of
    "/drop" -> WS.receiveDataMessage c >>= WS.sendDataMessage c
    "/silent" -> threadDelay 10_000_000
    _ -> echo

-- | An RTSP server that announces channel 0 in its reply to the first
-- request, and sends an interleaved packet on it. curl drops a packet on a
-- channel that no @Transport@ header announced.
withRTSPServer :: (Int -> IO a) -> IO a
withRTSPServer = withRawServer $ \conn -> do
  let request acc
        | "\r\n\r\n" `BS.isInfixOf` acc = pure ()
        | otherwise = NetBS.recv conn 4096 >>= \b -> if BS.null b then pure () else request (acc <> b)
  request BS.empty
  NetBS.sendAll
    conn
    "RTSP/1.0 200 OK\r\nCSeq: 1\r\nTransport: RTP/AVP/TCP;interleaved=0-1\r\nContent-Length: 0\r\n\r\n$\0\0\3abc"
  threadDelay 1_000_000

withTLSServer :: (Int -> IO a) -> IO a
withTLSServer k = do
  a <- newApp
  withListener (\sock -> runTLSSocket tls quiet sock a) k
 where
  tls = tlsSettings "test/fixtures/cert.pem" "test/fixtures/key.pem"

-- | Answers a SOCKS5 greeting with a SOCKS4 version byte.
withBadSocksServer :: (Int -> IO a) -> IO a
withBadSocksServer = withRawServer $ \conn -> do
  _ <- NetBS.recv conn 16
  NetBS.sendAll conn "\4\0"

withSSHServer :: (Maybe Int -> IO a) -> IO a
withSSHServer k =
  findExecutable "sshd" >>= \case
    Nothing -> k Nothing
    Just sshd -> withSystemTempDirectory "libcurl-hs-sshd" $ \dir -> do
      let hostKey = dir </> "host"
          configFile = dir </> "sshd_config"
      callProcess "ssh-keygen" ["-q", "-t", "ed25519", "-N", "", "-f", hostKey]
      port <- bracket listening Net.close (fmap fromIntegral . Net.socketPort)
      writeFile configFile . unlines $
        [ "Port " <> show port
        , "ListenAddress 127.0.0.1"
        , "HostKey " <> hostKey
        , "PidFile none"
        , "UsePAM no"
        , "StrictModes no"
        , "AuthenticationMethods publickey"
        ]
      let start = createProcess (proc sshd ["-D", "-e", "-f", configFile]){std_err = NoStream}
          stop (_, _, _, ph) = terminateProcess ph >> waitForProcess ph
      bracket start stop $ \_ -> waitForPort port (100 :: Int) >> k (Just port)
 where
  waitForPort port tries = do
    up <-
      bracket (Net.socket Net.AF_INET Net.Stream Net.defaultProtocol) Net.close $ \s ->
        (True <$ Net.connect s (Net.SockAddrInet (fromIntegral port) (Net.tupleToHostAddress (127, 0, 0, 1))))
          `catch` \(_ :: SomeException) -> pure False
    unless up $
      if tries <= 0
        then fail "sshd did not start listening"
        else threadDelay 50_000 >> waitForPort port (tries - 1)
