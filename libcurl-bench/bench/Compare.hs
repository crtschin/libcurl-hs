-- | Time and allocation per scenario for every client, each against
-- libcurl-hs. Allocation needs @+RTS -T@. The build sets it.
module Main (main) where

import Client
import Client.All (withClients)
import Control.Concurrent.STM (TVar, newTVarIO)
import Control.Monad (forM_, replicateM_, unless, void)
import Curl qualified
import Curl.Cookie qualified as Cookie
import Curl.HTTP qualified as HTTP
import Curl.Session qualified as Session
import Curl.URL qualified as URL
import Curl.Utils.Server (awaitServer, serve, withServerProcess)
import Data.Text qualified as Text
import System.Environment (getArgs)
import Test.Tasty.Bench

main :: IO ()
main =
  getArgs >>= \case
    ["serve"] -> serve
    _ -> withServerProcess $ withClients $ \cs -> do
      forM_ cs (\(_, c) -> awaitServer (c.fetches "/hello" 1))
      hello <- URL.parse (url "/hello")
      shared <- newTVarIO (jar 200)
      Session.with Session.defaultConfig $ \s ->
        defaultMain (map (scenario cs) scenarios <> [cookies s hello shared])

scenarios :: [(String, Client -> IO ())]
scenarios =
  [ ("seq 100", \c -> c.fetches "/hello" 100)
  , ("par 10x50", \c -> c.parallel 10 "/hello" 50)
  ,
    ( "bulk 256 MiB"
    , \c -> c.drain ("/big/" <> show big) >>= \n -> unless (n == big) (fail ("drained " <> show n))
    )
  ]
 where
  big = 256 * 1024 * 1024 :: Int

baseline :: String
baseline = "libcurl-hs"

scenario :: [(String, Client)] -> (String, Client -> IO ()) -> Benchmark
scenario cs (name, act) = bgroup name [against client (bench client (whnfIO (act c))) | (client, c) <- cs]
 where
  against client
    | client == baseline = id
    | otherwise = versus name

-- | Compares with the baseline client in the scenario.
versus :: String -> Benchmark -> Benchmark
versus name = bcompare ("$NF == \"" <> baseline <> "\" && $(NF-1) == \"" <> name <> "\"")

-- | libcurl-hs's cookie jars, each against the same requests without one.
cookies :: Curl.Runner -> URL.URL -> TVar Cookie.Jar -> Benchmark
cookies s hello shared =
  bgroup
    "cookies"
    [ versus "seq 100" (bench "jar of 200" (whnfIO (run (Cookie.jar (jar 200)))))
    , versus "seq 100" (bench "shared jar of 200" (whnfIO (run (Cookie.shared shared))))
    ]
 where
  run settings = replicateM_ 100 (void (Curl.fetch s (HTTP.get hello <> settings)))

jar :: Int -> Cookie.Jar
jar n =
  Cookie.fromList
    [ Cookie.Cookie "127.0.0.1" False "/" False False Nothing (Text.pack ("c" <> show i)) "v"
    | i <- [1 .. n]
    ]
