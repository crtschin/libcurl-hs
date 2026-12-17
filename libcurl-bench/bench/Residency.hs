-- | The resources that each client's process uses with many slow streams open.
-- Each client and run gets its own process. Prints a markdown table of means.
module Main (main) where

import Client
import Client.All (clients)
import Control.Concurrent (threadDelay)
import Control.Concurrent.Async (race, wait, withAsync)
import Control.Monad (forM, unless)
import Curl.Utils.Server (awaitServer, benchPort, serve, withServerProcess)
import Curl.Utils.Usage
import Data.List (intercalate, transpose)
import Data.Time.Clock (diffUTCTime, getCurrentTime)
import Numeric (showFFloat)
import System.Environment (getArgs, getExecutablePath)
import System.IO (hFlush, hPutStrLn, stderr, stdout)
import System.Posix.Resource
  ( Resource (..)
  , ResourceLimits (..)
  , getResourceLimit
  , setResourceLimit
  )
import System.Process (readProcess)

-- | Stream counts.
scenarios :: [Int]
scenarios = [1000, 10000]

-- | RTS flags that trade CPU for memory with many open streams.
rtsFlags :: [String]
rtsFlags = ["+RTS", "-kc2k", "-kb512", "-c", "-RTS"]

runs :: Int
runs = 3

main :: IO ()
main = do
  -- A soft limit of 1024 is common. Each stream uses a descriptor in the
  -- client and one in the server. The children inherit the limit.
  limit <- getResourceLimit ResourceOpenFiles
  setResourceLimit ResourceOpenFiles limit{softLimit = hardLimit limit}
  getArgs >>= \case
    ["serve"] -> serve
    [] -> withServerProcess matrix
    ["run", client, n]
      | Just (Acquire with) <- lookup client clients -> with (measure (read n))
    _ ->
      fail
        ( "no arguments, serve, or run with a client and a stream count. Clients: "
            <> unwords (map fst clients)
        )

-- | Alternates the clients within each scenario, so a drift in the machine's
-- state hits all of them. cabal runs benchmarks concurrently into one
-- terminal. Progress goes to stderr, and the table prints in one piece at the
-- end.
matrix :: IO ()
matrix = do
  self <- getExecutablePath
  rows <- fmap concat . forM scenarios $ \n -> do
    results <- forM [1 .. runs] $ \i -> forM clients $ \(client, _) -> do
      hPutStrLn
        stderr
        ("residency: " <> client <> ", " <> show n <> " streams, run " <> show i <> " of " <> show runs)
      read @[Double] . last . lines <$> readProcess self (["run", client, show n] <> rtsFlags) ""
    pure
      [ line (client : show n : zipWith cell (map snd measured) means)
      | (client, rs) <- zip (map fst clients) (transpose results)
      , let means = map ((/ fromIntegral runs) . sum) (transpose rs)
      ]
  putStr . unlines $
    line ("client" : "streams" : map fst measured)
      : line (replicate (2 + length measured) "---")
      : rows
  hFlush stdout
 where
  line cells = "| " <> intercalate " | " cells <> " |"
  cell decimals x = showFFloat (Just decimals) x ""

-- | 'columns', and the CPU per chunk that the streams deliver.
measured :: [(String, Int)]
measured = columns <> [("cpu us/chunk", 2)]

-- | Opens the streams, and waits until all are connected plus two seconds.
-- Then prints what the process used over ten seconds.
measure :: Int -> Client -> IO ()
measure n c = do
  awaitServer (c.fetches "/hello" 1)
  withAsync (c.hold ["/trickle/" <> show i | i <- [1 .. n]]) $ \streams -> do
    race (wait streams) awaitConnections >>= either (\_ -> fail "the streams ended early") pure
    threadDelay 2_000_000
    a <- snapshot
    t0 <- getCurrentTime
    threadDelay 10_000_000
    t1 <- getCurrentTime
    b <- snapshot
    let wall = realToFrac (diffUTCTime t1 t0)
        -- Each stream gets a chunk a second.
        perChunk = fromIntegral (b.cpu - a.cpu) / 1e3 / (fromIntegral n * wall)
    print (row wall a b <> [perChunk])
    hFlush stdout
 where
  -- A pooling client reuses its idle connection from 'awaitServer' for one
  -- stream, so the count reaches n, never n + 1.
  awaitConnections = connections benchPort >>= \k -> unless (k >= n) (threadDelay 100_000 >> awaitConnections)
