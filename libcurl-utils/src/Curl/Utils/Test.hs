-- | Sandwich glue for the client test suites.
module Curl.Utils.Test (HasServer, introduceServer, onServer, within) where

import Control.Concurrent.Async (async, wait)
import Control.Monad (void)
import Control.Monad.IO.Class (liftIO)
import Control.Monad.IO.Unlift (withRunInIO)
import Curl.Utils.Server (withServer)
import System.Timeout (timeout)
import Test.Sandwich
  ( ExampleT
  , HasLabel
  , Label (..)
  , LabelValue
  , SpecFree
  , getContext
  , introduceWith
  , (:>)
  )

type HasServer context = HasLabel context "server" Int

server :: Label "server" Int
server = Label

-- | Runs one server for every test inside, so they share its state.
introduceServer :: SpecFree (LabelValue "server" Int :> context) IO () -> SpecFree context IO ()
introduceServer = introduceWith "server" server (\k -> withRunInIO (\inIO -> withServer (inIO . void . k)))

onServer :: HasServer context => (Int -> IO a) -> ExampleT context IO a
onServer k = getContext server >>= liftIO . k

-- | Returns 'Nothing' when the action takes longer than the seconds. An action
-- that overran keeps running, because cancelling one that ignores exceptions
-- would hang the suite.
within :: Int -> IO a -> IO (Maybe a)
within seconds act = async act >>= timeout (seconds * 1_000_000) . wait
