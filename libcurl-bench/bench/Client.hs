module Client (Client (..), Acquire (..), url, count, threaded) where

import Control.Concurrent.Async (replicateConcurrently_)
import Curl.Utils.Server (benchPort, localUrl)
import Data.ByteString (ByteString)
import Data.ByteString qualified as BS
import Data.Text (Text)

-- | What a scenario asks of a client. Each operation is whole, so each client
-- can do it its own way.
data Client = Client
  { fetches :: String -> Int -> IO ()
  -- ^ That many requests for the path in sequence on one connection. Reads
  -- each body whole.
  , parallel :: Int -> String -> Int -> IO ()
  -- ^ That many 'fetches' sequences at once.
  , drain :: String -> IO Int
  -- ^ Streams the path's body and drops it. Returns its length.
  , hold :: [String] -> IO ()
  -- ^ Opens every path at once and reads them until cancelled.
  }

-- | A client on its own defaults, for the length of the callback.
newtype Acquire = Acquire (forall a. (Client -> IO a) -> IO a)

url :: String -> Text
url = localUrl benchPort

-- | Reads until the empty chunk at the end, and returns the length.
count :: IO ByteString -> IO Int
count body = go 0
 where
  go !n = body >>= \c -> if BS.null c then pure n else go (n + BS.length c)

-- | 'parallel' for a client whose 'fetches' can run on several threads.
threaded :: (String -> Int -> IO ()) -> Int -> String -> Int -> IO ()
threaded fetches w path n = replicateConcurrently_ w (fetches path n)
