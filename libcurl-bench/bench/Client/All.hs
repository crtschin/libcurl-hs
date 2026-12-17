-- | Every client that the benchmarks compare.
module Client.All (clients, withClients) where

import Client
import Client.HttpClient qualified as HttpClient
import Client.LibcurlHs qualified as LibcurlHs

clients :: [(String, Acquire)]
clients =
  [ ("libcurl-hs", Acquire LibcurlHs.client)
  , ("http-client", Acquire HttpClient.client)
  ]

withClients :: ([(String, Client)] -> IO a) -> IO a
withClients k = go clients []
 where
  go [] acc = k (reverse acc)
  go ((name, Acquire with) : rest) acc = with (\c -> go rest ((name, c) : acc))
