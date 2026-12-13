{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.Pipe
  ( -- * Shared by every transfer
    Pipe (..)
  , Phase (..)
  , newPipe
  , requestStop
  , failPipe
  , endPipe
  , isLive
  , isOver
  , stopRequested
  , awaitOver
  , awaitEnded
  , Inbox (..)
  , newInbox
  , inboxFits
  , inboxPut
  , holding
  , inboxTake
  , StreamPipe (..)
  , UploadPipe
  , newStreamPipe
  , streamPut
  , streamNext
  ) where

import Control.Concurrent.STM
import Control.Exception (SomeException)
import Control.Monad (unless, when)
import Curl.Internal.Types
import Data.ByteString (ByteString)
import Data.Functor ((<&>))

data Pipe = Pipe
  { phase :: TVar Phase
  , progress :: TVar Progress
  }

-- | A transfer's phase. Callbacks run only while it is 'Live'.
data Phase
  = Live
  | Stopping
  | -- | A callback failed, and the driver still holds the handle.
    Failing SomeException
  | Released (Either SomeException Outcome)

newPipe :: IO Pipe
newPipe =
  Pipe
    <$> newTVarIO Live
    <*> newTVarIO (Progress 0 Nothing 0 Nothing)

requestStop :: Pipe -> STM ()
requestStop p =
  modifyTVar' p.phase $ \case
    Live -> Stopping
    ph -> ph

-- | The first failure wins.
failPipe :: Pipe -> SomeException -> STM ()
failPipe p e =
  modifyTVar' p.phase $ \case
    Live -> Failing e
    Stopping -> Failing e
    ph -> ph

-- | A failure that a callback recorded wins over the driver's outcome.
endPipe :: Pipe -> Either SomeException Outcome -> STM ()
endPipe p o =
  modifyTVar' p.phase $ \case
    Failing e -> Released (Left e)
    Released o' -> Released o'
    _ -> Released o

isLive :: Pipe -> STM Bool
isLive p =
  readTVar p.phase <&> \case
    Live -> True
    _ -> False

-- | Whether the transfer failed or ended.
isOver :: Pipe -> STM Bool
isOver p =
  readTVar p.phase <&> \case
    Failing _ -> True
    Released _ -> True
    _ -> False

-- | Stays true after the stopped transfer ends.
stopRequested :: Pipe -> STM Bool
stopRequested p =
  readTVar p.phase <&> \case
    Stopping -> True
    Released (Right Stopped) -> True
    _ -> False

-- | Waits for the outcome, returning early when a callback fails.
awaitOver :: Pipe -> STM (Either SomeException Outcome)
awaitOver p =
  readTVar p.phase >>= \case
    Failing e -> pure (Left e)
    Released o -> pure o
    _ -> retry

awaitEnded :: Pipe -> STM (Either SomeException Outcome)
awaitEnded p =
  readTVar p.phase >>= \case
    Released o -> pure o
    _ -> retry

data Inbox a = Inbox
  { items :: TQueue a
  , used :: TVar Int
  , limit :: Int
  , paused :: TVar Bool
  }

newInbox :: Int -> IO (Inbox a)
newInbox lim = Inbox <$> newTQueueIO <*> newTVarIO 0 <*> pure lim <*> newTVarIO False

-- | Pauses the inbox when an item of that size does not fit.
inboxFits :: Inbox a -> Int -> STM Bool
inboxFits ib n = do
  u <- readTVar ib.used
  -- An oversized item fits an empty inbox, so it cannot stall the transfer.
  let ok = u == 0 || u + n <= ib.limit
  unless ok (writeTVar ib.paused True)
  pure ok

inboxPut :: Inbox a -> Int -> a -> STM ()
inboxPut ib n x = writeTQueue ib.items x >> modifyTVar' ib.used (+ n)

-- | Whether a reader of an inbox with this many bytes will wake its paused
-- transfer. A transfer may stay paused only while this is true. Otherwise
-- nothing wakes it.
holding :: Inbox a -> Int -> Bool
holding ib u = u > 0 && u >= ib.limit `div` 2

inboxTake :: (a -> Int) -> Inbox a -> STM (Maybe (a, Bool))
inboxTake weight ib =
  tryReadTQueue ib.items >>= \case
    Nothing -> pure Nothing
    Just x -> do
      u <- subtract (weight x) <$> readTVar ib.used
      writeTVar ib.used u
      p <- readTVar ib.paused
      let wake = p && not (holding ib u)
      when wake (writeTVar ib.paused False)
      pure (Just (x, wake))

data StreamPipe a = StreamPipe
  { chunks :: TBQueue a
  , paused :: TVar Bool
  }

-- | An upload's chunks. 'Nothing' marks the end.
type UploadPipe = StreamPipe (Maybe ByteString)

newStreamPipe :: IO (StreamPipe a)
newStreamPipe = StreamPipe <$> newTBQueueIO 4 <*> newTVarIO False

-- | Returns True if the reader needs an unpause.
streamPut :: StreamPipe a -> [a] -> STM Bool
streamPut sp xs = mapM_ (writeTBQueue sp.chunks) xs >> swapTVar sp.paused False

-- | Marks the reader as paused when the queue is empty.
streamNext :: StreamPipe a -> STM (Maybe a)
streamNext sp = tryReadTBQueue sp.chunks >>= maybe (Nothing <$ writeTVar sp.paused True) (pure . Just)
