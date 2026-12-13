-- | curl's table of the easy options.
module Curl.Low.OptionInfo
  ( OptionInfo (..)
  , options
  , optionByName
  , optionById
  , O.Curl_easytype
  , pattern O.CURLOT_LONG
  , pattern O.CURLOT_VALUES
  , pattern O.CURLOT_OFF_T
  , pattern O.CURLOT_OBJECT
  , pattern O.CURLOT_STRING
  , pattern O.CURLOT_SLIST
  , pattern O.CURLOT_CBPTR
  , pattern O.CURLOT_BLOB
  , pattern O.CURLOT_FUNCTION
  ) where

import Control.Exception (handle)
import Curl.Low.Internal.Combinators (EmbeddedNul (..), cStringIn, runMarshal)
import Data.Bits ((.&.))
import Data.ByteString qualified as BS
import Data.Text (Text)
import Data.Text.Encoding qualified as Text
import Foreign (nullPtr)
import Generated.Curl.Curl qualified as C
import Generated.Curl.Options qualified as O
import Generated.Curl.Options.Unsafe qualified as Unsafe
import HsBindgen.Runtime.PtrConst (PtrConst)
import HsBindgen.Runtime.PtrConst qualified as PtrConst
import System.IO.Unsafe (unsafePerformIO)

data OptionInfo = OptionInfo
  { name :: Text
  -- ^ Without the @CURLOPT_@ prefix.
  , option :: C.CURLoption
  , kind :: O.Curl_easytype
  , alias :: Bool
  -- ^ The table also lists the option under its own name.
  }
  deriving stock (Eq, Show)

-- | Every option of the linked curl, aliases included.
options :: [OptionInfo]
options = unsafePerformIO (go (PtrConst.unsafeFromPtr nullPtr))
 where
  go prev =
    Unsafe.curl_easy_option_next prev >>= readOption >>= \case
      Nothing -> pure []
      Just (o, p) -> (o :) <$> go p
{-# NOINLINE options #-}

-- | Ignores case. Leave out the @CURLOPT_@ prefix.
optionByName :: Text -> Maybe OptionInfo
optionByName n =
  unsafePerformIO . handle (\(EmbeddedNul _) -> pure Nothing) $
    fmap fst
      <$> (runMarshal cStringIn (Text.encodeUtf8 n) Unsafe.curl_easy_option_by_name >>= readOption)

-- | Never returns an alias.
optionById :: C.CURLoption -> Maybe OptionInfo
optionById i = unsafePerformIO (fmap fst <$> (Unsafe.curl_easy_option_by_id i >>= readOption))

-- curl's table is static. An entry stays valid for the life of the process.
readOption :: PtrConst O.Curl_easyoption -> IO (Maybe (OptionInfo, PtrConst O.Curl_easyoption))
readOption p
  | PtrConst.unsafeToPtr p == nullPtr = pure Nothing
  | otherwise = do
      o <- PtrConst.peek p
      n <- BS.packCString (PtrConst.unsafeToPtr o.curl_easyoption_name)
      pure $
        Just
          ( OptionInfo
              { name = Text.decodeUtf8Lenient n
              , option = o.curl_easyoption_id
              , kind = o.curl_easyoption_type
              , alias = fromIntegral o.curl_easyoption_flags .&. O.cURLOT_FLAG_ALIAS /= 0
              }
          , p
          )
