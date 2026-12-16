module Main (main) where

import Curl.Utils.Test (introduceServer)
import Test.Callbacks qualified as Callbacks
import Test.Features qualified as Features
import Test.Interrupts qualified as Interrupts
import Test.KeyDocs qualified as KeyDocs
import Test.Pure qualified as Pure
import Test.Sandwich
import Test.Transfer qualified as Transfer
import Test.Unset qualified as Unset

main :: IO ()
main = runSandwichWithCommandLineArgs defaultOptions $ introduceServer $ do
  Pure.tests
  KeyDocs.tests
  Unset.tests
  Callbacks.tests
  Transfer.tests
  Features.tests
  Interrupts.tests
