module Main where

import Control.Applicative qualified as N
import Control.Functor.Linear qualified as L
import Data.Text (Text)
import Data.Text qualified as T
import Network.Curl.Linear.Easy
import Network.Curl.Linear.Internal.ByteView
import Network.Curl.Linear.Internal.Easy.Stream
import Network.Curl.Linear.Internal.Utils qualified as Linear
import Options.Applicative
import Prelude.Linear
import System.Directory
import System.IO
import System.IO.Linear qualified as Linear
import Prelude qualified as N

data Options = Options
  { url :: Text,
    output :: FilePath,
    verbose :: N.Bool
  }
  deriving (N.Show)

optionsParser :: Parser Options
optionsParser =
  Options
    N.<$> argument str (metavar "URL" N.<> help "URL to download")
    N.<*> strOption (short 'o' N.<> long "output" N.<> metavar "FILE" N.<> help "Output file path")
    N.<*> switch (short 'v' N.<> long "verbose" N.<> help "Enable verbose output")

opts :: ParserInfo Options
opts =
  info
    (optionsParser N.<**> helper)
    ( fullDesc
        N.<> progDesc "Download URL to file using libcurl"
        N.<> header "libcurl-linear-client - a simple downloader"
    )

main :: N.IO ()
main = do
  options <- execParser opts
  result <- withFile options.output WriteMode $ \file -> do
    let streamOptions = StreamOptions (256 * 1024)
    Linear.withLinearIO $ L.do
      L.pure $! move $! withCurlGlobal $ \global -> move $ withCurlEasy global $ \h ->
        let createHandle =
              setUrl options.url
                . setFollowLocation N.True
                . setTimeout 10
                . setVerbose options.verbose
                . setErrorBuffer
            performIt handle =
              performStream
                streamOptions
                handle
                ( \headers stream -> L.do
                    let writeHandle = writeView file
                    StreamResult result <- Linear.mapML_ @_ @Linear.IO writeHandle stream
                    L.pure (headers `lseq` move result)
                )
         in case createHandle h of
              handle' -> case performIt handle' of
                (handle'', result') ->
                  Linear.ScopedResult handle'' result'

  case result of
    CurlEasyResultOk -> do
      N.putStrLn $ "Downloaded " N.<> T.unpack options.url N.<> " to " N.<> options.output
    CurlEasyResultError err -> do
      removeFile options.output
      N.putStrLn $ "Error: " N.<> err.errorMessage
