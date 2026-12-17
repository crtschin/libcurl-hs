module Main (main) where

import Control.Monad ((>=>))
import System.Directory (doesFileExist, getCurrentDirectory, setCurrentDirectory)
import System.Environment (getArgs)
import System.FilePath (takeDirectory, (</>))
import Test.DocTest (mainFromLibrary)
import Test.DocTest.Helpers (extractCabalLibrary, findCabalPackage, mergeLibraries)

main :: IO ()
main = do
  -- GHC reads the project's environment file only from the current directory.
  -- `cabal test` starts in the package's directory.
  getCurrentDirectory >>= projectRoot >>= setCurrentDirectory
  -- The examples in libcurl-settings use libcurl-hs, so both load from source.
  libs <- traverse (findCabalPackage >=> extractCabalLibrary) ["libcurl-hs", "libcurl-settings"]
  -- In a Nix shell, doctest-parallel skips the environment file by default. It
  -- then misses the packages in cabal's store.
  mainFromLibrary (mergeLibraries libs) . ("--no-nix" :) =<< getArgs
 where
  projectRoot dir = do
    found <- doesFileExist (dir </> "cabal.project")
    if found || takeDirectory dir == dir then pure dir else projectRoot (takeDirectory dir)
