-- | curl's HSTS entries, and the callbacks that load and save them.
module Curl.Low.HSTS
  ( Entry (..)
  , hstsTimeFormat
  , peekEntry
  , pokeEntry
  , hstsReadCallback
  , hstsWriteCallback

    -- * From the bindings
  , Curl_hstsread_callback (..)
  , Curl_hstswrite_callback (..)
  ) where

import Binding.Combinators (inputN, resultPure, toHighLevel)
import Binding.Combinators.Marshaller (scalar)
import Curl.Low.Callback
import Curl.Low.Internal.Combinators (ignore, pokeCStringN, scalarIO)
import Data.ByteString qualified as BS
import Data.ByteString.Char8 qualified as BS8
import Data.Text (Text)
import Data.Text.Encoding qualified as Text
import Data.Time (UTCTime, defaultTimeLocale, formatTime, parseTimeM)
import Foreign
import GHC.Generics (Generic)
import Generated.Curl.Curl (Curl_hstsread_callback (..), Curl_hstswrite_callback (..))
import Generated.Curl.Curl qualified as C

-- | An entry whose @expires@ is 'Nothing' never expires.
data Entry = Entry {host :: Text, includeSubdomains :: Bool, expires :: Maybe UTCTime}
  deriving stock (Eq, Generic, Show)

hstsTimeFormat :: String
hstsTimeFormat = "%Y%m%d %H:%M:%S"

-- | The action fills curl's entry and returns 'True'. It returns 'False' when
-- no entries are left.
hstsReadCallback :: Failed -> (Ptr C.Curl_hstsentry -> IO Bool) -> C.Curl_hstsread_callback_Aux
hstsReadCallback failed f =
  C.Curl_hstsread_callback_Aux
    $ toHighLevel f
    $ recording failed C.CURLSTS_FAIL
      . ignore
      . inputN (scalar id)
      . ignore
    $ resultPure more
 where
  more b = if b then C.CURLSTS_OK else C.CURLSTS_DONE

-- | curl calls the action for each of its entries at cleanup, and when it saves
-- the @CURLOPT_HSTS@ file.
hstsWriteCallback :: Failed -> (Entry -> IO ()) -> C.Curl_hstswrite_callback_Aux
hstsWriteCallback failed f =
  C.Curl_hstswrite_callback_Aux
    $ toHighLevel f
    $ recording failed C.CURLSTS_FAIL
      . ignore
      . inputN (scalarIO peekEntry)
      . ignore
      . ignore
    $ resultPure (const C.CURLSTS_OK)

pokeEntry :: Ptr C.Curl_hstsentry -> Entry -> IO ()
pokeEntry e entry = do
  C.Curl_hstsentry buf cap _ expire <- peek e
  poke e (C.Curl_hstsentry buf cap (if entry.includeSubdomains then 1 else 0) expire)
  pokeCStringN buf (fromIntegral cap) (Text.encodeUtf8 entry.host)
  let stamp = maybe "" (BS8.pack . formatTime defaultTimeLocale hstsTimeFormat) entry.expires
  pokeCStringN (castPtr e.curl_hstsentry_expire) (capacity e.curl_hstsentry_expire) stamp
 where
  capacity :: forall a. Storable a => Ptr a -> Int
  capacity _ = sizeOf (undefined :: a)

-- | If the expiry does not parse, the entry never expires.
peekEntry :: Ptr C.Curl_hstsentry -> IO Entry
peekEntry e = do
  C.Curl_hstsentry nameP _ subdomains _ <- peek e
  name <- BS.packCString nameP
  stamp <- BS.packCString (castPtr e.curl_hstsentry_expire)
  pure
    Entry
      { host = Text.decodeUtf8Lenient name
      , includeSubdomains = subdomains /= 0
      , expires = parseTimeM True defaultTimeLocale hstsTimeFormat (BS8.unpack stamp)
      }
