{-# LANGUAGE CApiFFI #-}

-- | The resources that the client process uses, from Linux's /proc and GHC's
-- RTS statistics. The statistics need @+RTS -T@.
module Curl.Utils.Usage (Usage (..), snapshot, columns, row, connections) where

import Control.Exception (IOException, try)
import Control.Monad (forM)
import Data.ByteString.Char8 qualified as BS8
import Data.Maybe (fromMaybe, mapMaybe)
import Foreign.C.Types (CSize (..))
import GHC.Stats (RTSStats (..), getRTSStats, getRTSStatsEnabled)
import System.CPUTime (getCPUTime)
import System.Directory (listDirectory)
import Text.Printf (printf)

data Usage = Usage
  { cpu :: Integer
  -- ^ Process CPU time in nanoseconds, including threads that ended.
  , switches :: Integer
  -- ^ Voluntary and involuntary context switches of the threads alive now.
  , rss :: Integer
  , peakRss :: Integer
  -- ^ In KiB.
  , threads :: Int
  , allocated :: Integer
  , maxLive :: Integer
  , malloced :: Integer
  -- ^ Bytes that C code allocated with malloc, as glibc counts them.
  }

-- The bytes in use from the main arena, the thread arenas and mmap, through
-- glibc's mallinfo2.
foreign import capi unsafe "malloced.h malloced" c_malloced :: IO CSize

snapshot :: IO Usage
snapshot = do
  c <- getCPUTime
  status <- BS8.lines <$> BS8.readFile "/proc/self/status"
  tids <- listDirectory "/proc/self/task"
  sw <- fmap sum . forM tids $ \tid ->
    try @IOException (BS8.readFile ("/proc/self/task/" <> tid <> "/status")) >>= \case
      Right s ->
        pure
          (sum (mapMaybe (field (BS8.lines s)) ["voluntary_ctxt_switches:", "nonvoluntary_ctxt_switches:"]))
      Left _ -> pure 0
  heapBytes <- c_malloced
  rts <- getRTSStatsEnabled >>= \on -> if on then Just <$> getRTSStats else pure Nothing
  pure
    Usage
      { cpu = c `div` 1000
      , switches = sw
      , rss = fromMaybe 0 (field status "VmRSS:")
      , peakRss = fromMaybe 0 (field status "VmHWM:")
      , threads = length tids
      , allocated = maybe 0 (fromIntegral . (.allocated_bytes)) rts
      , maxLive = maybe 0 (fromIntegral . (.max_live_bytes)) rts
      , malloced = fromIntegral heapBytes
      }
 where
  -- A line like "VmRSS:\t  1234 kB".
  field ls name = case [l | l <- ls, name `BS8.isPrefixOf` l] of
    l : _ -> fst <$> BS8.readInteger (BS8.dropWhile (`elem` [' ', '\t']) (BS8.drop (BS8.length name) l))
    [] -> Nothing

-- | The column names of 'row', each with its number of decimals.
columns :: [(String, Int)]
columns =
  [ ("wall ms", 0)
  , ("cpu ms", 0)
  , ("switches", 0)
  , ("rss MiB", 1)
  , ("peak rss MiB", 1)
  , ("max live MiB", 1)
  , ("malloc MiB", 1)
  , ("alloc MiB", 0)
  , ("threads", 0)
  ]

-- | What changed between the snapshots, and the state at the end.
row :: Double -> Usage -> Usage -> [Double]
row wall a b =
  [ wall * 1000
  , fromIntegral (b.cpu - a.cpu) / 1e6
  , fromIntegral (b.switches - a.switches)
  , fromIntegral b.rss / 1024
  , fromIntegral b.peakRss / 1024
  , fromIntegral b.maxLive / 1048576
  , fromIntegral b.malloced / 1048576
  , fromIntegral (b.allocated - a.allocated) / 1048576
  , fromIntegral b.threads
  ]

-- | The established IPv4 connections to the port, from any process on the
-- host. This counts a client's connections without asking the client.
connections :: Int -> IO Int
connections port = do
  rows <- drop 1 . BS8.lines <$> BS8.readFile "/proc/net/tcp"
  -- A row reads "sl local_address rem_address st ...", addresses as
  -- "0100007F:46A0" and the state ESTABLISHED as "01".
  pure (length [() | (_ : _ : remote : "01" : _) <- map BS8.words rows, BS8.drop 9 remote == hexPort])
 where
  hexPort = BS8.pack (printf "%04X" port)
