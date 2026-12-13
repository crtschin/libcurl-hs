-- | A server that answers every request with one canned reply.
module Server (withReply, fetch) where

import Control.Concurrent.Async (withAsync)
import Control.Exception (bracket, finally)
import Control.Monad (forever)
import Curl.Low.Callback
import Curl.Low.Easy
import Curl.Low.Marshal
import Data.ByteString (ByteString)
import Data.ByteString qualified as BS
import Data.Text qualified as Text
import Generated.Curl.Curl qualified as C
import Network.Socket qualified as Net
import Network.Socket.ByteString qualified as NetBS

-- | The server reads only the head of each request.
withReply :: ByteString -> (Int -> IO a) -> IO a
withReply reply k = bracket listening Net.close $ \sock -> do
  port <- Net.socketPort sock
  withAsync (forever (Net.accept sock >>= answer . fst)) (const (k (fromIntegral port)))
 where
  listening = do
    sock <- Net.socket Net.AF_INET Net.Stream Net.defaultProtocol
    Net.setSocketOption sock Net.ReuseAddr 1
    Net.bind sock (Net.SockAddrInet 0 (Net.tupleToHostAddress (127, 0, 0, 1)))
    Net.listen sock 8
    pure sock
  answer conn = (readHead BS.empty >> NetBS.sendAll conn reply) `finally` Net.close conn
   where
    readHead acc
      | "\r\n\r\n" `BS.isInfixOf` acc = pure ()
      | otherwise = NetBS.recv conn 4096 >>= \b -> if BS.null b then pure () else readHead (acc <> b)

-- | Discards the body unless the configuration sets its own write callback.
fetch :: Int -> (Easy -> IO ()) -> (Easy -> IO a) -> IO (C.CURLcode, a)
fetch port configure inspect = withDeferred $ \d -> bracket newEasy releaseEasy $ \e -> do
  setOption
    "CURLOPT_URL"
    textIn
    (Text.pack ("http://127.0.0.1:" <> show port <> "/"))
    e
  setOption "CURLOPT_WRITEFUNCTION" (callbackIn C.Curl_write_callback) (discard d) e
  configure e
  rc <- perform e
  (rc,) <$> inspect e
 where
  discard d = writeCallback (recordDeferred d) (\_ -> pure (Go ()))
