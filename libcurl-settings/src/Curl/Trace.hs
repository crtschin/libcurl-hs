-- | curl's debug stream, consumed on a separate thread.
--
-- >>> Trace.with Trace.defaultConfig print $ \traced -> void (fetch s (HTTP.get u <> traced))
module Curl.Trace
  ( with
  , Config (..)
  , defaultConfig
  , Event (..)
  , Kind (..)
  ) where

import Curl.Internal.Options.Trace

-- $setup
-- >>> :set -XOverloadedStrings -XOverloadedRecordDot -XDataKinds
-- >>> import Curl
-- >>> import Curl.HTTP qualified as HTTP
-- >>> import Curl.Test qualified as Test
-- >>> import Curl.URL qualified as URL
-- >>> u <- URL.parse "https://example.com"
-- >>> v <- URL.parse "https://example.com/other"
-- >>> let s = Test.stubHTTP mempty (\_ -> pure (Test.ok "hello"))
-- >>> import Control.Monad (void)
-- >>> import Curl.Trace qualified as Trace
