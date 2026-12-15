{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.Driver
  ( Driver
  , newDriver
  , closeDriver
  , driverCrash
  , Job (..)
  , submit
  , JobRef (..)
  , newJobRef
  , Running (..)
  , withJob
  , newEasy
  , easyError
  , failTransfer
  , unpause
  , waking
  , exec
  , injectCrash
  ) where

import Control.Applicative ((<|>))
import Control.Concurrent.Async (Async, async, asyncThreadId, wait)
import Control.Concurrent.MVar
import Control.Concurrent.STM
import Control.Exception
import Control.Exception.Safe (tryAny)
import Control.Monad
import Curl.Internal.Callbacks (Staging, hold, newStaging, refresh, stageWrite, takeStaged, unhold)
import Curl.Internal.Info
import Curl.Internal.Pipe
import Curl.Internal.Response
import Curl.Internal.Settings hiding (setOption, writes)
import Curl.Internal.Types
import Curl.Low.Callback hiding (SocketReady)
import Curl.Low.Codes qualified as C
import Curl.Low.Easy hiding (newEasy)
import Curl.Low.Easy qualified as Low
import Curl.Low.Internal.Combinators (catchingAll)
import Curl.Low.Library
import Curl.Low.Multi hiding (setOption, wait)
import Curl.Low.Multi qualified as Multi
import Curl.Low.Raw (Easy (handle))
import Data.ByteString (ByteString)
import Data.ByteString qualified as BS
import Data.Functor ((<&>))
import Data.IORef
import Data.IntMap.Strict (IntMap)
import Data.IntMap.Strict qualified as IntMap
import Data.Map.Strict (Map)
import Data.Map.Strict qualified as Map
import Data.Maybe (fromMaybe)
import Foreign hiding (void)
import GHC.Clock (getMonotonicTimeNSec)
import GHC.Conc (labelThread)
import GHC.Event qualified as Event
import System.IO (fixIO)
import System.Posix.Types (Fd (..))

data Job = Job
  { jobId :: Int
  , pipe :: Pipe
  , writes :: [Write]
  , own :: [Write]
  , onEnd :: Handle -> IO ()
  , receive :: Maybe (Inbox ByteString, Handle -> IO ())
  -- ^ The body's inbox, and the action to run when the body starts.
  }

data JobRef = JobRef {driver :: Driver, jobId :: Int, pipe :: Pipe}

newJobRef :: Driver -> IO JobRef
newJobRef d = JobRef d <$> nextJobId d <*> newPipe

data Running r = Running
  { reply :: r
  , stop :: IO ()
  , ended :: IO (r, TransferInfo)
  , transfer :: Transfer
  }

-- | Runs a transfer. Passes on its reply once @settle@ stops retrying.
withJob
  :: JobRef
  -> (Handle -> IO r)
  -> (r -> Handle -> IO r)
  -> [Write]
  -> ((Handle -> IO ()) -> [Write])
  -> Maybe (Inbox ByteString)
  -> STM ()
  -> (Running r -> IO a)
  -> IO a
withJob ref capture refreshReply writes own receive settle k = do
  let JobRef d jid pipe = ref
  readyVar <- newEmptyTMVarIO
  finalVar <- newEmptyTMVarIO
  let onReady h =
        atomically (isEmptyTMVar readyVar) >>= \pending ->
          when pending (capture h >>= atomically . void . tryPutTMVar readyVar)
      -- A capture that throws fails the pipe, so 'ended' never reads 'finalVar'.
      onEnd h = do
        onReady h
        catchingAll () $
          atomically (tryReadTMVar readyVar)
            >>= mapM_
              ( \r -> do
                  final <- (,) <$> refreshReply r h <*> runInfo h readInfo
                  atomically (void (tryPutTMVar finalVar final))
              )
      stop = atomically (requestStop pipe) >> cancel d jid
      cancelUnlessEnded =
        readTVarIO pipe.phase >>= \case
          Released _ -> pure ()
          _ -> stop
      noReply = toException (simpleError C.CURLE_GOT_NOTHING "the transfer ended without a reply")
      ended = do
        atomically (awaitEnded pipe) >>= either throwIO (const (pure ()))
        atomically $
          readTMVar finalVar
            `orElse` ((,emptyInfo) <$> readTMVar readyVar)
            `orElse` throwSTM noReply
      job = Job{jobId = jid, pipe, writes, own = own onReady, onEnd, receive = (,onReady) <$> receive}
      progress =
        tryAny (withEasy d jid (`runInfo` readProgress)) >>= \case
          Right (Just p) -> pure p
          _ -> readTVarIO pipe.progress
      transfer = Transfer{onHandle = withEasy d jid, progress}
  -- A second async exception must not skip the cancel. A skipped cancel
  -- leaves a paused transfer in the multi.
  bracket_ (submit d job) (uninterruptibleMask_ cancelUnlessEnded) $ do
    reply <-
      atomically $
        (settle >> readTMVar readyVar)
          `orElse` (awaitOver pipe >>= throwSTM . either id (const noReply))
    k Running{reply, stop, ended, transfer}

data Command
  = Add Job
  | Do (IO ()) (SomeException -> IO ())
  | Shutdown
  | -- | From the event manager, for a socket that curl watches.
    SocketReady Event.FdKey Multi.Ready
  | -- | From the timer manager, for the registration of that deadline.
    TimerFired Word64

data Active = Active {easy :: Easy, job :: Job, body :: Maybe Receiving}

data Receiving = Receiving
  { staging :: Staging
  , inbox :: Inbox ByteString
  , ready :: Handle -> IO ()
  , readied :: IORef Bool
  }

newEasy :: (SomeException -> IO ()) -> [Write] -> [Write] -> IO Easy
newEasy failed writes own = do
  e <- Low.newEasy
  let ctx =
        Ctx
          { arena = e.arena
          , afterCleanup = Low.afterRelease e
          , failed = failed
          , restricted = True
          , declared = []
          }
  flip onException (releaseEasy e) $ do
    forM_ writes $ \w -> w.apply ctx{declared = w.names} e.handle
    forM_ own $ \w -> w.apply ctx{restricted = False, declared = w.names} e.handle
    pure e

data Driver = Driver
  { multi :: Multi
  , inbox :: TQueue Command
  , state :: TVar DriverState
  , watcher :: Watcher
  , thread :: Async ()
  , active :: IORef (Map Int Active)
  , jobs :: IORef Int
  , dirty :: IORef [Int]
  -- ^ The jobs whose body callback ran since the driver last collected.
  }

-- | The sockets and the timer that curl asked the driver to watch. curl runs
-- its callbacks inside the driver's own curl calls. So only one thread touches
-- the references.
data Watcher = Watcher
  { manager :: Event.EventManager
  , timers :: Event.TimerManager
  , watched :: IORef (IntMap (Event.Event, Event.FdKey))
  , deadline :: IORef (Maybe Word64)
  -- ^ When curl's timeout runs out, in monotonic nanoseconds.
  , armed :: IORef (Maybe Armed)
  -- ^ Stays registered when curl moves its deadline later or deletes it. Each
  -- change of registration wakes the timer manager's thread. A registration
  -- that fires early arms again for the deadline.
  , immediate :: IORef Bool
  -- ^ curl asked for its timeout to run now. The driver runs it before it
  -- waits again, without the timer manager.
  , failure :: IORef (Maybe SomeException)
  -- ^ The first exception of a callback. After it, curl's multi is dead.
  }

data Armed = Armed {at :: Word64, key :: Event.TimeoutKey}

data DriverState = Open | Closed | Crashed SomeException

nextJobId :: Driver -> IO Int
nextJobId d = atomicModifyIORef' d.jobs (\n -> (n + 1, n))

newDriver :: (Multi -> IO ()) -> IO Driver
newDriver setup = do
  -- Only the threaded RTS has an event manager. The managers are per
  -- capability, and the callbacks can run on any capability. So the driver
  -- picks the managers once.
  manager <- Event.getSystemEventManager >>= maybe (throwIO NeedsThreadedRTS) pure
  timers <- Event.getSystemTimerManager
  globalInit
  w <-
    Watcher manager timers
      <$> newIORef IntMap.empty
      <*> newIORef Nothing
      <*> newIORef Nothing
      <*> newIORef False
      <*> newIORef Nothing
  inbox <- newTQueueIO
  m <- Multi.newMulti
  (setup m >> watch w inbox m) `onException` Multi.cleanupMulti m
  state <- newTVarIO Open
  active <- newIORef Map.empty
  jobs <- newIORef 0
  dirty <- newIORef []
  -- The thread reads the record only once fixIO has built it.
  d <- fixIO $ \d ->
    (\t -> Driver m inbox state w t active jobs dirty)
      <$> async (loop d `finally` (Multi.cleanupMulti m `finally` forgetTimer w))
  d <$ labelThread (asyncThreadId d.thread) "libcurl-hs driver"

-- | The callbacks of GHC's event and timer managers only queue the event for
-- the driver.
watch :: Watcher -> TQueue Command -> Multi -> IO ()
watch w inbox m = do
  let record e = modifyIORef' w.failure (<|> Just e)
      onSocket _ fd interest = do
        old <- IntMap.lookup fd <$> readIORef w.watched
        modifyIORef' w.watched (IntMap.delete fd)
        mapM_ (Event.unregisterFd w.manager . snd) old
        mapM_ (arm w inbox fd) (eventOf interest)
      onTimer = \case
        Nothing -> writeIORef w.deadline Nothing
        Just 0 -> writeIORef w.deadline Nothing >> writeIORef w.immediate True
        Just ms -> do
          due <- (+ fromIntegral ms * 1_000_000) <$> getMonotonicTimeNSec
          writeIORef w.deadline (Just due)
          readIORef w.armed >>= \case
            Just a | a.at <= due -> pure ()
            _ -> armTimer w inbox due
  Multi.setOption
    "CURLMOPT_SOCKETFUNCTION"
    (callbackIn Curl_socket_callback)
    (socketCallback record onSocket)
    m
  Multi.setOption
    "CURLMOPT_TIMERFUNCTION"
    (callbackIn Curl_multi_timer_callback)
    (timerCallback record onTimer)
    m
 where
  eventOf = \case
    WatchIn -> Just Event.evtRead
    WatchOut -> Just Event.evtWrite
    WatchBoth -> Just (Event.evtRead <> Event.evtWrite)
    Unwatch -> Nothing

-- | Watches the socket for the events once. The driver arms it again after
-- each event that curl handled.
arm :: Watcher -> TQueue Command -> Int -> Event.Event -> IO ()
arm w inbox fd ev = do
  k <- Event.registerFd w.manager ready (Fd (fromIntegral fd)) ev Event.OneShot
  modifyIORef' w.watched (IntMap.insert fd (ev, k))
 where
  ready k got = atomically (writeTQueue inbox (SocketReady k (readyOf got)))
  -- GHC reports an error or a hang-up as both readable and writable.
  readyOf got =
    Multi.Ready
      { readable = got <> Event.evtRead == got
      , writable = got <> Event.evtWrite == got
      , failed = False
      }

armTimer :: Watcher -> TQueue Command -> Word64 -> IO ()
armTimer w inbox due = do
  forgetTimer w
  now <- getMonotonicTimeNSec
  let micros = fromIntegral ((max due now - now) `div` 1000)
  k <- Event.registerTimeout w.timers micros (atomically (writeTQueue inbox (TimerFired due)))
  writeIORef w.armed (Just (Armed due k))

forgetTimer :: Watcher -> IO ()
forgetTimer w = readIORef w.armed >>= mapM_ (Event.unregisterTimeout w.timers . (.key))

-- | Whether curl's timeout is due after the registration for that deadline
-- fired. A fire before curl's deadline arms the timer again.
timerDue :: Watcher -> TQueue Command -> Word64 -> IO Bool
timerDue w inbox at =
  readIORef w.armed >>= \case
    Just a | a.at == at -> do
      writeIORef w.armed Nothing
      now <- getMonotonicTimeNSec
      readIORef w.deadline >>= \case
        Just due | due > now -> False <$ armTimer w inbox due
        Just _ -> True <$ writeIORef w.deadline Nothing
        Nothing -> pure False
    -- An earlier deadline replaced it.
    _ -> pure False

closeDriver :: Driver -> IO ()
closeDriver d = do
  _ <- offer d Shutdown
  wait d.thread

driverCrash :: Driver -> IO (Maybe SomeException)
driverCrash d =
  readTVarIO d.state <&> \case
    Crashed e -> Just e
    _ -> Nothing

-- | Enqueues the command while the driver runs.
offer :: Driver -> Command -> IO DriverState
offer d c = atomically $ do
  st <- readTVar d.state
  case st of
    Open -> writeTQueue d.inbox c
    _ -> pure ()
  pure st

submitCommand :: Driver -> Command -> IO ()
submitCommand d c =
  offer d c >>= \case
    Open -> pure ()
    Closed -> throwIO SessionClosed
    Crashed e -> throwIO (DriverCrashed e)

submit :: Driver -> Job -> IO ()
submit d j = submitCommand d (Add j)

-- | Throws on the driver thread, like a broken multi handle. For tests.
injectCrash :: Driver -> SomeException -> IO ()
injectCrash d e = submitCommand d (Do (throwIO e) (const (pure ())))

onActive :: Driver -> Int -> (Active -> IO ()) -> IO ()
onActive d i act = void (offer d (Do (readIORef d.active >>= mapM_ act . Map.lookup i) (const (pure ()))))

cancel :: Driver -> Int -> IO ()
cancel d i = onActive d i (\a -> retire d a (Right Stopped))

unpause :: Driver -> Int -> IO ()
unpause d i = onActive d i $ \a -> do
  -- An unpause for an upload keeps the body on hold while its reader still
  -- has enough to wake it.
  forM_ a.body $ \r -> do
    u <- readTVarIO r.inbox.used
    refresh r.staging r.inbox u
    unless (holding r.inbox u) (unhold r.staging)
  rc <- Low.resume a.easy
  -- curl refuses to resume a transfer without a connection, such as a redirect
  -- that waits behind a connection limit. That transfer waits on no socket.
  unless (rc `elem` [C.CURLE_OK, C.CURLE_BAD_FUNCTION_ARGUMENT]) $
    easyError a.easy rc >>= retire d a . Left . toException

-- | Once the transaction clears the pause, the unpause must run. Otherwise the
-- transfer stays paused.
waking :: JobRef -> STM (a, Bool) -> IO a
waking ref tx = mask_ $ do
  (a, wake) <- atomically tx
  when wake (unpause ref.driver ref.jobId)
  pure a

exec :: Driver -> (Multi -> IO a) -> IO a
exec d act = do
  box <- newEmptyMVar
  submitCommand d (Do (try (act d.multi) >>= putMVar box) (putMVar box . Left))
  takeMVar box >>= either (throwIO @SomeException) pure

withEasy :: Driver -> Int -> (Handle -> IO a) -> IO (Maybe a)
withEasy d i act = exec d (\_ -> readIORef d.active >>= traverse (act . (.easy.handle)) . Map.lookup i)

loop :: Driver -> IO ()
loop d = do
  pending <- newIORef []
  let go = do
        runNow <- readIORef d.watcher.immediate
        batch <-
          atomically $
            if runNow then flushTQueue d.inbox else (:) <$> readTQueue d.inbox <*> flushTQueue d.inbox
        writeIORef pending [c | c <- batch, not (isTimer c)]
        continue <- commands
        when continue $ do
          fired <- or <$> mapM (timerDue d.watcher d.inbox) [at | TimerFired at <- batch]
          immediate <- atomicModifyIORef' d.watcher.immediate (False,)
          -- One run for the batch. A burst of adds asks for one run each.
          when (fired || immediate) (void (Multi.socketAction d.multi Nothing) >> rethrow)
          collect d >> rethrow
          drainMessages d >> rethrow
          go
      commands =
        readIORef pending >>= \case
          [] -> pure True
          Shutdown : _ -> pure False
          -- A transfer that a command finished must leave 'active' before a
          -- later command of the batch pauses or cancels it.
          c : cs ->
            writeIORef pending cs
              >> command c
              >> rethrow
              >> collect d
              >> rethrow
              >> drainMessages d
              >> rethrow
              >> commands
      -- A dead multi fails every transfer on it. So no curl call may follow a
      -- callback's failure.
      rethrow = readIORef d.watcher.failure >>= mapM_ throwIO
  (go >> shutdown pending) `catch` \(caught :: SomeException) -> do
    e <- fromMaybe caught <$> readIORef d.watcher.failure
    let crash = toException (DriverCrashed e)
    readIORef pending >>= closeInbox (Crashed e) crash
    -- curl_easy_cleanup takes a handle out of its multi first.
    readIORef d.active >>= mapM_ (\a -> catchingAll () (release d a) >> finish a.job.pipe (Left crash))
 where
  command = \case
    Add j -> addJob d j
    Do act _ -> act
    SocketReady k r -> socketReady d k r
    _ -> pure ()
  refuse e = \case
    Add j -> finish j.pipe (Left e)
    Do _ failed -> failed e
    _ -> pure ()
  isTimer = \case
    TimerFired _ -> True
    _ -> False
  -- Refuses the commands that never ran, and those still queued.
  closeInbox st e unrun = do
    leftover <- atomically (writeTVar d.state st >> flushTQueue d.inbox)
    mapM_ (refuse e) (unrun <> leftover)
  shutdown pending = do
    let closed = toException SessionClosed
    readIORef pending >>= closeInbox Closed closed
    readIORef d.active >>= mapM_ (\a -> retire d a (Left closed))

-- | Runs the socket's transfers, unless curl registered the socket again since
-- the event. Then watches the socket again, unless curl changed it meanwhile.
-- A fired registration has removed itself, so there is nothing to unregister.
socketReady :: Driver -> Event.FdKey -> Multi.Ready -> IO ()
socketReady d k r = do
  let fd = fromIntegral (Event.keyFd k)
      current = IntMap.lookup fd <$> readIORef d.watcher.watched
  current >>= \case
    Just (_, k') | k' == k -> do
      void (Multi.socketAction d.multi (Just (fd, r)))
      current >>= \case
        Just (ev, k'') | k'' == k -> arm d.watcher d.inbox fd ev
        _ -> pure ()
    _ -> pure ()

addJob :: Driver -> Job -> IO ()
addJob d j =
  atomically (isOver j.pipe) >>= \case
    -- The feeder's failure wins, so the outcome doesn't matter.
    True -> finish j.pipe (Right Stopped)
    False -> start d j

start :: Driver -> Job -> IO ()
start d j = do
  -- The handle's callbacks retain the failure action for the whole transfer.
  -- A lazy field of the job would retain its writes too.
  let !kept = j{writes = [], own = [], receive = Nothing}
      !p = j.pipe
  body <- forM j.receive $ \(ib, ready) -> do
    s <- newStaging
    refresh s ib 0
    Receiving s ib ready <$> newIORef False
  let staged = [stageWrite r.staging (modifyIORef' d.dirty (j.jobId :)) | Just r <- [body]]
  r <- try . bracketOnError (newEasy (atomically . failPipe p) j.writes (staged <> j.own)) releaseEasy $ \e -> do
    setOption "CURLOPT_PRIVATE" asIs (intPtrToPtr (fromIntegral j.jobId)) e
    Multi.addHandle d.multi e
    pure e
  case r of
    Right e -> modifyIORef' d.active (Map.insert j.jobId (Active e kept body))
    Left (err :: SomeException) -> finish j.pipe (Left err)

-- | Ends a transfer. Every end goes through here.
retire :: Driver -> Active -> Either SomeException Outcome -> IO ()
retire d a outcome = do
  Multi.removeHandle d.multi a.easy
  -- Removing the handle can still stage a piece that nobody reads.
  forM_ a.body (void . takeStaged . (.staging))
  a.job.onEnd a.easy.handle `catch` (atomically . failPipe a.job.pipe)
  catchingAll () (runInfo a.easy.handle readProgress >>= atomically . writeTVar a.job.pipe.progress)
  released <- tryAny (release d a)
  finish a.job.pipe (outcome <* released)

-- | The handle is out of the multi by now, so a release that throws costs only
-- this transfer.
release :: Driver -> Active -> IO ()
release d a = releaseEasy a.easy `finally` modifyIORef' d.active (Map.delete a.job.jobId)

finish :: Pipe -> Either SomeException Outcome -> IO ()
finish p o = atomically (endPipe p o)

failTransfer :: JobRef -> SomeException -> IO ()
failTransfer ref e = atomically (failPipe ref.pipe e) >> cancel ref.driver ref.jobId

-- | Moves the staged bodies to their readers, until a resume stages no more.
-- Runs after every curl call that can run a write callback. It runs before
-- 'drainMessages', so a transfer's body reaches its inbox before its end.
collect :: Driver -> IO ()
collect d = do
  ids <- atomicModifyIORef' d.dirty ([],)
  unless (null ids) $ do
    forM_ (reverse ids) $ \i ->
      readIORef d.active >>= mapM_ (\a -> mapM_ (collectOne d a) a.body) . Map.lookup i
    collect d

-- | A transfer stays paused only while its reader is sure to wake it. See
-- 'holding'.
collectOne :: Driver -> Active -> Receiving -> IO ()
collectOne d a r = tryAny step >>= either failed pure
 where
  -- A retire that threw mid-step may already have taken the job out.
  failed e = readIORef d.active >>= \m -> when (Map.member a.job.jobId m) (retire d a (Left e))
  ib = r.inbox
  step = do
    (pieces, paused) <- takeStaged r.staging
    first <- not <$> readIORef r.readied
    when (first && not (null pieces)) (writeIORef r.readied True >> r.ready a.easy.handle)
    decision <-
      atomically $
        isLive a.job.pipe >>= \case
          False -> pure Nothing
          True -> do
            mapM_ (\c -> inboxPut ib (BS.length c) c) pieces
            u <- readTVar ib.used
            let held = paused && holding ib u
            when held (writeTVar ib.paused True)
            pure (Just (u, held))
    case decision of
      -- A failure that a callback recorded wins over Stopped.
      Nothing -> retire d a (Right Stopped)
      Just (u, held) -> do
        refresh r.staging ib u
        if held
          then hold r.staging
          else when paused $ do
            unhold r.staging
            rc <- Low.resume a.easy
            unless (rc `elem` [C.CURLE_OK, C.CURLE_BAD_FUNCTION_ARGUMENT]) $
              easyError a.easy rc >>= retire d a . Left . toException

drainMessages :: Driver -> IO ()
drainMessages d =
  Multi.finished d.multi
    >>= mapM_
      ( \(h, rc) -> do
          jid <- fmap (fromIntegral . ptrToIntPtr) <$> runInfo h (getInfo "CURLINFO_PRIVATE" (pure . Just))
          active <- readIORef d.active
          forM_ (jid >>= (`Map.lookup` active)) (\a -> done a rc)
      )
 where
  done a rc = do
    stopping <- atomically (stopRequested a.job.pipe)
    outcome <-
      if rc == C.CURLE_OK
        then pure (Right Completed)
        else
          if stopping && rc `elem` [C.CURLE_WRITE_ERROR, C.CURLE_ABORTED_BY_CALLBACK]
            then pure (Right Stopped)
            else Left . toException <$> easyError a.easy rc
    retire d a outcome

easyError :: Easy -> C.CURLcode -> IO Error
easyError e rc = do
  msg <- Low.errorMessage e rc
  (code, errno, requestSize, proxyCode) <-
    runInfo e.handle $
      (,,,)
        <$> readCode
        <*> getLong "CURLINFO_OS_ERRNO"
        <*> getLong "CURLINFO_REQUEST_SIZE"
        <*> getLong "CURLINFO_PROXY_ERROR"
  pure
    (simpleError rc msg)
      { responseCode = if code == 0 then Nothing else Just code
      , osErrno = mfilter (/= 0) errno
      , proxyError = ProxyCode <$> mfilter (/= 0) proxyCode
      , sent = maybe True (> 0) requestSize
      }
