-- | Patterns for matching an 'Error'\'s @CURLcode@.
--
-- >>> :{
-- case (Test.failWith Code.CURLE_COULDNT_CONNECT).code of
--   Code.CURLE_COULDNT_CONNECT -> "refused"
--   _ -> "another failure"
-- :}
-- "refused"
module Curl.Code
  ( Code
  , module Curl.Low.Codes
  ) where

import Curl.Internal.Types
import Curl.Low.Codes hiding
  ( CURLMcode
  , CURLSHcode
  , CURLcode
  , pattern CURLM_BAD_FUNCTION_ARGUMENT
  , pattern CURLM_OUT_OF_MEMORY
  , pattern CURLM_UNKNOWN_OPTION
  , pattern CURLSHE_BAD_OPTION
  , pattern CURLSHE_NOMEM
  )

-- $setup
-- >>> :set -XOverloadedStrings -XOverloadedRecordDot -XDataKinds
-- >>> import Curl
-- >>> import Curl.HTTP qualified as HTTP
-- >>> import Curl.Test qualified as Test
-- >>> import Curl.URL qualified as URL
-- >>> u <- URL.parse "https://example.com"
-- >>> v <- URL.parse "https://example.com/other"
-- >>> let s = Test.stubHTTP mempty (\_ -> pure (Test.ok "hello"))
-- >>> import Curl.Code qualified as Code
