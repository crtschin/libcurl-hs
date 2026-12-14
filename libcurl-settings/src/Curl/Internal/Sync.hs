{-# OPTIONS_HADDOCK hide #-}

-- | Makes writes durable before a rename publishes them.
module Curl.Internal.Sync
  ( syncHandle
  , syncDirectory
  ) where

import Control.Exception (bracket)
import GHC.IO.FD qualified as FD
import GHC.IO.Handle.FD (handleToFd)
import System.IO (Handle, hFlush)
import System.OsPath (OsPath)
import System.OsString.Internal.Types (OsString (..))
import System.Posix.IO.PosixString (OpenMode (..), closeFd, defaultFileFlags, openFd)
import System.Posix.Types (Fd (..))
import System.Posix.Unistd (fileSynchronise)

syncHandle :: Handle -> IO ()
syncHandle h = do
  hFlush h
  fd <- handleToFd h
  fileSynchronise (Fd (FD.fdFD fd))

-- | Makes a rename into the directory durable.
syncDirectory :: OsPath -> IO ()
syncDirectory dir = bracket (openFd (getOsString dir) ReadOnly defaultFileFlags) closeFd fileSynchronise
