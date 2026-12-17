module Client.LibcurlHs (client) where

import Client
import Control.Concurrent.Async (forConcurrently_)
import Control.Monad (replicateM_, void)
import Curl qualified
import Curl.HTTP qualified as HTTP
import Curl.Session qualified as Session
import Curl.URL qualified as URL

client :: (Client -> IO a) -> IO a
client k = Session.with Session.defaultConfig $ \s ->
  let parse path = URL.parse (url path)
      open path f = parse path >>= \u -> Curl.withResponse s (HTTP.get u) (\st -> f st.body)
      fetches path n = parse path >>= \u -> replicateM_ n (void (Curl.fetch s (HTTP.get u)))
   in k
        Client
          { fetches
          , parallel = threaded fetches
          , drain = \path -> open path count
          , hold = \paths -> forConcurrently_ paths (\p -> open p count)
          }
