{-# LANGUAGE QuasiQuotes #-}
{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.TLSSession
  ( SessionStore (..)
  , fileStore
  , encodeSessions
  , decodeSessions
  ) where

import Control.Applicative (many)
import Control.Exception (finally, onException, tryJust)
import Control.Monad (guard)
import Curl.Internal.Sync (syncDirectory, syncHandle)
import Curl.Low.Share
import Data.Binary.Get (Get, getByteString, getWord32be, runGet)
import Data.Binary.Put (putByteString, putWord32be, runPut)
import Data.ByteString (ByteString)
import Data.ByteString qualified as BS
import Data.ByteString.Lazy qualified as LBS
import System.Directory.OsPath (removePathForcibly, renameFile)
import System.File.OsPath qualified as File
import System.IO (hClose)
import System.IO.Error (isDoesNotExistError)
import System.OsPath (OsPath, osp, takeDirectory, takeFileName)

-- | Storage that keeps TLS sessions across restarts.
data SessionStore = SessionStore {load :: IO (Maybe ByteString), save :: ByteString -> IO ()}

fileStore :: OsPath -> SessionStore
fileStore f =
  SessionStore
    { load = either (const Nothing) Just <$> tryJust (guard . isDoesNotExistError) (File.readFile' f)
    , save = save
    }
 where
  -- A ticket resumes a session without the handshake. So only the owner may
  -- read the file, and a crash mid-write must keep the old file.
  save bs = do
    (tmp, h) <- File.openBinaryTempFile (takeDirectory f) (takeFileName f <> [osp|.tmp|])
    flip onException (removePathForcibly tmp) $ do
      (BS.hPut h bs >> syncHandle h) `finally` hClose h
      renameFile tmp f
    syncDirectory (takeDirectory f)

-- | Encodes each session as three length-prefixed fields.
encodeSessions :: [TLSSession] -> ByteString
encodeSessions = LBS.toStrict . runPut . mapM_ (\s -> mapM_ field [s.key, s.shmac, s.sdata])
 where
  field b = putWord32be (fromIntegral (BS.length b)) >> putByteString b

-- | Decodes the sessions up to the first truncated one.
decodeSessions :: ByteString -> [TLSSession]
decodeSessions = runGet (many session) . LBS.fromStrict
 where
  session :: Get TLSSession
  session = TLSSession <$> field <*> field <*> field
  field = getWord32be >>= getByteString . fromIntegral
