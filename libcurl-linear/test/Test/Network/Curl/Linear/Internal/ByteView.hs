{-# LANGUAGE LinearTypes #-}
{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE NoImplicitPrelude #-}

module Test.Network.Curl.Linear.Internal.ByteView where

import Control.Concurrent.STM
import Control.Functor.Linear qualified as Linear
import Control.Monad.IO.Class qualified as N
import Network.Curl.Linear.Internal.ByteView
import Prelude.Linear
import System.IO.Linear qualified as Linear
import System.IO.Unsafe qualified as N
import Test.Sandwich
import Prelude qualified as N

tests :: TopSpec
tests = describe "ByteView" $ do
  it "can be cloned" $ do
    flag <- N.pure $ N.unsafePerformIO $ newTVarIO False
    let bs = "test data"
        view = ByteView bs (writeTVar flag True)

    cloned <- N.liftIO $ Linear.withLinearIO $ cloneView view

    cloned `shouldBe` bs
    (N.unsafePerformIO $ readTVarIO flag) `shouldBe` True

  it "can be discarded" $ do
    flag <- N.pure $ N.unsafePerformIO $ newTVarIO False
    let bs = "test data"
        view = ByteView bs (writeTVar flag True)

    _ <- N.liftIO $ Linear.withLinearIO $ Linear.do
      discardView view
      Linear.pure $ move ()

    -- Releases lock on write
    (N.unsafePerformIO $ readTVarIO flag) `shouldBe` True
