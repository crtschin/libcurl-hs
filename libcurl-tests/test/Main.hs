module Main (main) where

import Client.LibcurlHs qualified as LibcurlHs
import Curl.Utils.Test (introduceServer)
import Scenarios (scenarios)
import Test.Sandwich

main :: IO ()
main = runSandwichWithCommandLineArgs defaultOptions $ introduceServer $ do
  scenarios LibcurlHs.client
