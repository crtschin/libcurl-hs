module Client.HttpClient (client) where

import Client
import Control.Concurrent.Async (forConcurrently_)
import Control.Monad (replicateM_, void)
import Data.Text qualified as Text
import Network.HTTP.Client qualified as HttpClient

client :: (Client -> IO a) -> IO a
client k = do
  manager <- HttpClient.newManager HttpClient.defaultManagerSettings
  let request path = HttpClient.parseRequest (Text.unpack (url path))
      open path f =
        request path >>= \r -> HttpClient.withResponse r manager (f . HttpClient.brRead . HttpClient.responseBody)
      fetches path n = request path >>= \r -> replicateM_ n (void (HttpClient.httpLbs r manager))
  k
    Client
      { fetches
      , parallel = threaded fetches
      , drain = \path -> open path count
      , hold = \paths -> forConcurrently_ paths (\p -> open p count)
      }
