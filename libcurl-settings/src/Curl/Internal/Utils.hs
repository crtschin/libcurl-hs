{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.Utils
  ( refusal
  , popIORef
  , pushBack
  , unlessStopped
  ) where

import Control.Concurrent.STM (atomically)
import Curl.Internal.Pipe
import Curl.Internal.Types
import Curl.Low.Callback
import Curl.Low.Codes qualified as C
import Data.ByteString qualified as BS
import Data.IORef (IORef, atomicModifyIORef', newIORef)
import Data.Text (Text)

-- | An error refusing a setting before curl sees it.
refusal :: Text -> Text -> Error
refusal what why = (simpleError C.CURLE_BAD_FUNCTION_ARGUMENT why){setting = Just what, sent = False}

popIORef :: IORef [a] -> IO (Maybe a)
popIORef r = atomicModifyIORef' r $ \case
  [] -> ([], Nothing)
  x : xs -> (xs, Just x)

-- | A reader that returns the chunk first.
pushBack :: BS.ByteString -> BodyReader -> IO BodyReader
pushBack c reader
  | BS.null c = pure reader
  | otherwise = do
      pending <- newIORef (Just c)
      pure (atomicModifyIORef' pending (Nothing,) >>= maybe reader pure)

-- | Aborts a callback once the transfer is stopped.
unlessStopped :: Pipe -> IO (Flow a) -> IO (Flow a)
unlessStopped pipe act = do
  live <- atomically (isLive pipe)
  if live then act else pure Abort
