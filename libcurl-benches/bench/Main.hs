{-# LANGUAGE LinearTypes #-}
{-# LANGUAGE QualifiedDo #-}
{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE TypeApplications #-}

module Main (main) where

import Test.Tasty.Bench
import Test.Tasty (withResource)
import Network.Curl.Linear.Easy
import Network.Curl.Linear.Internal.Utils (ScopedResult (..))
import Network.Curl.Linear.Internal.ByteView (discardView, ByteView)
import Network.Curl.Linear.Internal.Types (CurlEasy(..), CurlErrorBuffer(..), GlobalCurlHandle(..))
import Prelude.Linear qualified as Linear
import Prelude qualified as N
import System.IO.Linear qualified as LIO
import Control.Functor.Linear as Linear
import Foreign.StablePtr
import Control.DeepSeq (NFData(..))
import GHC.Generics (Generic)
import System.IO (hSetFileSize, withFile, IOMode(..))
import System.Directory (removeFile)
import Streaming.Linear qualified as S
import Data.Text qualified as T
import Generated.Curl.Curl qualified as C
import Generated.Curl.Curl.Unsafe qualified as Unsafe
import Generated.Curl.Easy.Unsafe qualified as Unsafe
import Data.IORef (newIORef, readIORef)
import Foreign.Marshal.Alloc (free)

-- | Shared state for benchmarks to avoid repeated global setup/teardown
data BenchEnv = BenchEnv
  { beGlobal :: GlobalCurlHandle
  , beHandle :: CurlEasy
  , beStablePtr :: StablePtr ()
  } deriving (Generic)

instance NFData BenchEnv where
  rnf (BenchEnv g h _) = N.seq (rnf g) (rnf h)

main :: N.IO ()
main = do
  -- Global init once for the entire process lifetime.
  _ <- Unsafe.curl_global_init (N.fromIntegral C.cURL_GLOBAL_ALL)

  Test.Tasty.Bench.defaultMain
    [ withResource setupBenchEnv teardownBenchEnv N.$ \getEnv ->
        bgroup "libcurl-linear"
          [ bgroup "lifecycle"
              [ bench "withCurlEasy" N.$ whnfIO N.$ do
                  bEnv <- getEnv
                  LIO.withLinearIO Linear.$ withCurlEasy (beGlobal bEnv) Linear.$ \h ->
                    Linear.pure (ScopedResult h (Linear.move ()))
              ]
          , bgroup "options"
              [ bench "setUrl" N.$ whnfIO N.$ do
                  bEnv <- getEnv
                  N.pure Linear.$ setUrl "http://example.com" (beHandle bEnv)
              , bench "multi-option (5)" N.$ whnfIO N.$ do
                  bEnv <- getEnv
                  N.pure Linear.$ setFiveOptions (beHandle bEnv)
              ]
          , bgroup "execution"
              [ withFileResource "1G" (1024 N.* 1024 N.* 1024) N.$ fileBenches getEnv "1G"
              , withFileResource "2G" (2 N.* 1024 N.* 1024 N.* 1024) N.$ fileBenches getEnv "2G"
              , withFileResource "5G" (5 N.* 1024 N.* 1024 N.* 1024) N.$ fileBenches getEnv "5G"
              ]
          ]
    ]
 where
  withFileResource name size = withResource (createSparseFile name size) removeFile
  fileBenches getEnv name getFilePath =
    bgroup name
      [ bench "perform (no-op sink)" N.$ whnfIO N.$ do
          bEnv <- getEnv
          path <- getFilePath
          LIO.withLinearIO Linear.$ Linear.do
            (h', Linear.Ur res) <- perform
              Linear.$ setWriteFunction (beStablePtr bEnv) discardWriteFunction
              Linear.$ setUrl (T.pack ("file://" N.++ path))
              Linear.$ beHandle bEnv
            Linear.pure (h' `Linear.lseq` Linear.move res)
      , bench "performStream (discard)" N.$ whnfIO N.$ do
          bEnv <- getEnv
          path <- getFilePath
          LIO.withLinearIO Linear.$ Linear.do
            (h', Linear.Ur res) <- performStream
              (StreamOptions (64 N.* 1024))
              (setUrl (T.pack ("file://" N.++ path)) (beHandle bEnv))
              (\(Linear.Ur _headers) stream -> Linear.do
                StreamResult res <- S.mapsM_ @(S.Of ByteView) @LIO.IO (\(bv S.:> next) -> discardView bv Linear.>> Linear.pure next) stream
                Linear.pure res)
            Linear.pure (h' `Linear.lseq` Linear.move res)
      ]

setupBenchEnv :: N.IO BenchEnv
setupBenchEnv = do
  sp <- newStablePtr ()
  h <- Unsafe.curl_easy_init
  ref <- newIORef N.Nothing
  N.pure N.$ BenchEnv GlobalCurlHandle (CurlEasy h (CurlErrorBuffer (Linear.Ur ref))) sp

teardownBenchEnv :: BenchEnv -> N.IO ()
teardownBenchEnv bEnv = do
  let (CurlEasy h (CurlErrorBuffer (Linear.Ur ref))) = beHandle bEnv
  Unsafe.curl_easy_cleanup h
  mBuf <- readIORef ref
  N.mapM_ free mBuf
  freeStablePtr (beStablePtr bEnv)

createSparseFile :: N.String -> N.Integer -> N.IO N.FilePath
createSparseFile name size = do
  let path = "/tmp/libcurl-bench-" N.++ name
  withFile path WriteMode N.$ \h -> hSetFileSize h size
  N.pure path

setFiveOptions :: CurlEasy %1 -> CurlEasy
setFiveOptions h =
  setUrl "http://example.com"
  Linear.. setTimeout 30
  Linear.. setFollowLocation N.True
  Linear.. setVerbose N.False
  Linear.. setErrorBuffer
  Linear.$ h

discardWriteFunction :: CurlWriteFunction ()
discardWriteFunction = CurlWriteFunction N.$ \_ size nmemb _ -> N.pure (size N.* nmemb)
