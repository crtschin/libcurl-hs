-- | WebSocket connections.
--
-- >>> :{
-- hello = WebSocket.with s (transfer WS u) $ \ws -> do
--   ws.send (WebSocket.Text "hello")
--   ws.receive
-- :}
--
-- >>> :t hello
-- hello :: IO Message
module Curl.WebSocket
  ( with
  , WebSocket (..)
  , Message (..)
  , FrameType (..)
  , reconnect
  , keepAlive
  , maxMessageSize
  , subprotocols
  ) where

import Curl.Internal.Options.WebSocket
import Curl.Internal.Protocol
import Curl.Internal.Run
import Curl.Internal.Settings
import Curl.Internal.Types

-- | Reruns the function on each 'reconnect'.
with :: Runner -> Request WS -> (WebSocket -> IO a) -> IO a
with r req k = withTransfer r req (k . (.meta))

-- $setup
-- >>> :set -XOverloadedStrings -XOverloadedRecordDot -XDataKinds
-- >>> import Curl
-- >>> import Curl.HTTP qualified as HTTP
-- >>> import Curl.Test qualified as Test
-- >>> import Curl.URL qualified as URL
-- >>> u <- URL.parse "https://example.com"
-- >>> v <- URL.parse "https://example.com/other"
-- >>> let s = Test.stubHTTP mempty (\_ -> pure (Test.ok "hello"))
-- >>> import Curl.WebSocket qualified as WebSocket
