-- | Setting keys, for use with 'Curl.unset'.
--
-- >>> display (unset Key.Timeout <> unset Key.AuthBearer :: Settings HTTP)
-- "Settings [unset Timeout, unset AuthBearer]"
--
-- A setting @M.f@ usually has the key @Mf@. For example, @HTTP.header@ has the
-- key 'HTTPHeader'.
--
-- A 'Curl.raw' option has no key. To unset it, pass its C name to
-- 'Curl.unsetRaw'.
module Curl.Key
  ( Key (..)
  , HTTPKey (..)
  , AuthKey (..)
  , Side (..)
  , TLSKey (..)
  , NetworkKey (..)
  , WebSocketKey (..)
  , FTPKey (..)
  , SSHKey (..)
  ) where

import Curl.Internal.Key

-- 'Curl.unset' needs these orphan instances when a program imports only "Curl".
import Curl.Internal.Options.Auth ()
import Curl.Internal.Options.Cookie ()
import Curl.Internal.Options.FTP ()
import Curl.Internal.Options.HSTS ()
import Curl.Internal.Options.HTTP ()
import Curl.Internal.Options.MIME ()
import Curl.Internal.Options.Mail ()
import Curl.Internal.Options.Network ()
import Curl.Internal.Options.RTSP ()
import Curl.Internal.Options.Retry ()
import Curl.Internal.Options.SSH ()
import Curl.Internal.Options.TLS ()
import Curl.Internal.Options.Trace ()
import Curl.Internal.Options.WebSocket ()

-- $setup
-- >>> import Data.Text.Display (display)
-- >>> import Curl
-- >>> import Curl.Key qualified as Key
