{-# OPTIONS_GHC -Wno-orphans #-}
{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.Options.WebSocket
  ( keepAlive
  , reconnect
  , maxMessageSize
  , subprotocols
  ) where

import Control.Monad.Catch (Handler (..))
import Control.Retry
import Curl.Internal.Key
import Curl.Internal.Options.Retry qualified as Retry
import Curl.Internal.Protocol
import Curl.Internal.Response
import Curl.Internal.Settings
import Curl.Internal.Types
import Data.Text (Text)
import Data.Time (NominalDiffTime)
import Data.Word (Word64)

instance KnownOption WebSocketKeepAlive where
  type Value WebSocketKeepAlive = Maybe NominalDiffTime

-- | Pings the server after this long without incoming data. If nothing arrives
-- for the same time again, the connection fails. 'Nothing' turns off pings. The
-- baseline pings after 30 seconds.
keepAlive :: OnlyFor WS p => Maybe NominalDiffTime -> Settings p
keepAlive = setting WebSocketKeepAlive

instance KnownOption WebSocketReconnect where
  type Value WebSocketReconnect = Retry.Config
  describe _ = "<reconnect>"
  around cfg = [layer AtReconnect (reconnecting cfg)]

reconnecting :: forall p a. IsProtocol p => Retry.Config -> Step p a -> Step p a
reconnecting cfg step plan k = case protocol @p of
  SWS ->
    recoveringDynamic
      cfg.policy
      [\rs -> Handler (\(e :: Error) -> cfg.retryOn rs (CauseError e))]
      (\rs -> step plan (k . mapMeta (\ws -> ws{reconnects = rs})))
  _ -> step plan k

-- | When a connection fails, opens a new connection and runs the function of
-- @WebSocket.with@ again.
reconnect :: OnlyFor WS p => Retry.Config -> Settings p
reconnect = setting WebSocketReconnect

instance KnownOption WebSocketMaxMessageSize where
  type Value WebSocketMaxMessageSize = Word64

-- | Fails when a received message is larger than this size. The baseline limit
-- is 64 MiB.
maxMessageSize :: OnlyFor WS p => Word64 -> Settings p
maxMessageSize = setting WebSocketMaxMessageSize

instance KnownOption WebSocketSubprotocols where
  type Value WebSocketSubprotocols = [Text]

-- | Offers these subprotocols in the @Sec-WebSocket-Protocol@ header. List the
-- most preferred first. The @upgrade@ headers of the 'WebSocket' contain the
-- server's choice.
subprotocols :: OnlyFor WS p => [Text] -> Settings p
subprotocols = setting WebSocketSubprotocols
