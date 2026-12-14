-- | TLS settings for the server. To apply a setting to an HTTPS proxy, wrap it
-- in 'forProxy'.
--
-- >>> display (TLS.caBundle (TLS.CertFile [osp|ca.pem|]) <> TLS.forProxy (TLS.pinnedKey key) :: Settings HTTP)
-- "Settings [TLSCABundle OnServer CertFile \"ca.pem\", TLSPinnedKey OnProxy \"sha256//AAAA\"]"
module Curl.TLS
  ( CertSource (..)
  , ClientCert (..)
  , CertFormat (..)
  , Version (..)
  , Option (..)
  , forProxy
  , caBundle
  , clientCert
  , pinnedKey
  , minVersion
  , maxVersion
  , options
  , caPath
  , crlFile
  , ciphers
  , tls13Ciphers
  , verifyStatus
  , curves
  , insecure
  , upgrade
  , Upgrade (..)
  , certInfo
  , SessionStore (..)
  , fileStore
  ) where

import Curl.Internal.Options.TLS
import Curl.Internal.TLSSession
import Curl.Internal.Types.TLS

-- $setup
-- >>> import Data.Text.Display (display)
-- >>> :set -XOverloadedStrings -XOverloadedRecordDot -XDataKinds -XQuasiQuotes
-- >>> import Curl
-- >>> import Curl.HTTP qualified as HTTP
-- >>> import Curl.Test qualified as Test
-- >>> import Curl.URL qualified as URL
-- >>> u <- URL.parse "https://example.com"
-- >>> v <- URL.parse "https://example.com/other"
-- >>> let s = Test.stubHTTP mempty (\_ -> pure (Test.ok "hello"))
-- >>> import Curl.TLS qualified as TLS
-- >>> let key = "sha256//AAAA"
-- >>> import System.OsPath (osp)
