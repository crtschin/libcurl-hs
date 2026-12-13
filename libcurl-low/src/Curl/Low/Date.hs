-- | curl's date parser.
module Curl.Low.Date (parseDate) where

import Control.Exception (handle)
import Curl.Low.Internal.Combinators (EmbeddedNul (..), cStringIn, runMarshal)
import Data.ByteString (ByteString)
import Data.Time (UTCTime)
import Data.Time.Clock.POSIX (posixSecondsToUTCTime)
import Foreign (nullPtr)
import Foreign.C.Types (CTime (..))
import Generated.Curl.Curl.Unsafe qualified as Unsafe
import HsBindgen.Runtime.PtrConst qualified as PtrConst
import System.IO.Unsafe (unsafePerformIO)

-- | Accepts the formats of RFC 822, RFC 850 and asctime, among others.
parseDate :: ByteString -> Maybe UTCTime
parseDate s = unsafePerformIO . handle (\(EmbeddedNul _) -> pure Nothing) $ do
  CTime t <- runMarshal cStringIn s (\p -> Unsafe.curl_getdate p (PtrConst.unsafeFromPtr nullPtr))
  pure (if t == -1 then Nothing else Just (posixSecondsToUTCTime (fromIntegral t)))
