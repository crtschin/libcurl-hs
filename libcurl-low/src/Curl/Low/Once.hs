module Curl.Low.Once
  ( Once
  , newOnce
  , once
  , onceDone
  , ran
  ) where

import Control.Exception (onException)
import Control.Monad (unless)
import Data.IORef (IORef, atomicModifyIORef', newIORef, readIORef, writeIORef)

newtype Once = Once (IORef Bool)

newOnce :: IO Once
newOnce = Once <$> newIORef False

-- The action counts as run even when it throws. A second free is worse than a
-- leak.
once :: Once -> IO () -> IO ()
once (Once r) act = atomicModifyIORef' r (True,) >>= \done -> unless done act

-- For a release that frees nothing when it throws. A later call runs it again.
onceDone :: Once -> IO () -> IO ()
onceDone (Once r) act =
  atomicModifyIORef' r (True,) >>= \done -> unless done (act `onException` writeIORef r False)

ran :: Once -> IO Bool
ran (Once r) = readIORef r
