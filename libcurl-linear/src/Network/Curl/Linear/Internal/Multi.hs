module Network.Curl.Linear.Internal.Multi where

import Control.Concurrent
import Control.Concurrent.Async
import Control.Concurrent.STM
import Control.Exception
import Control.Functor.Linear qualified as L
import Control.Monad (unless, void, when)
import Data.ByteString qualified as BS
import Data.ByteString.Unsafe qualified as BS
import Data.IORef
import Data.IntMap.Strict qualified as IntMap
import Foreign hiding (void)
import Foreign.C
import Generated.Curl.Curl qualified as C
import Generated.Curl.Multi qualified as C
import Generated.Curl.Multi.Safe qualified as Safe
import Generated.Curl.Multi.Unsafe qualified as Unsafe
import Network.Curl.Linear.Easy
import Network.Curl.Linear.Internal.Buffer qualified as Buffer
import Network.Curl.Linear.Internal.ByteView
import Network.Curl.Linear.Internal.Easy.Header
import Network.Curl.Linear.Internal.Easy.Perform
import Network.Curl.Linear.Internal.Easy.Stream
import Network.Curl.Linear.Internal.Handle
import Network.Curl.Linear.Internal.Multi.Option
import Network.Curl.Linear.Internal.Types
import Network.Curl.Linear.Internal.Utils qualified as Linear
import Prelude.Linear as L
import Streaming.Linear qualified as Linear
import System.IO.Linear qualified as Linear
import System.IO.Unsafe qualified as Unsafe
import System.Posix.Types (Fd (..))
import System.Timeout
import Unsafe.Linear qualified as Unsafe
import Prelude qualified as N

multiAdd
  :: CurlMulti
  %1 -> (CurlEasy %1 -> CurlEasy)
  %1 -> Linear.IO CurlMulti
multiAdd = Unsafe.toLinear2 $ \(CurlMulti m handles streams) setupHandle -> L.do
  Ur c <- curlEasyInit
  let h@(CurlEasy c' _) = setupHandle c
  Linear.fromSystemIO $ do
    _ <- Unsafe.curl_multi_add_handle (unur m) c'
    let IntPtr key = ptrToIntPtr c'
        assertionError = throw $ AssertionFailed "The same easy handle has already been registered in the multi handle."
        handles' = IntMap.insertWith assertionError key h handles
    N.pure (CurlMulti m handles' streams)

multiAddWithStream
  :: forall r
   . StreamOptions
  -> ( Ur CurlHeaders
       %1 -> Linear.Stream (Linear.Of ByteView) Linear.IO StreamResult
       %1 -> Linear.IO (Ur r)
     )
  %1 -> CurlMulti
  %1 -> CurlEasy
  %1 -> Linear.IO (CurlMulti, Async (Ur r))
multiAddWithStream streamOption = Unsafe.toLinear3 doAddWithStream
 where
  doAddWithStream
    :: ( Ur CurlHeaders
         %1 -> Linear.Stream (Linear.Of ByteView) Linear.IO StreamResult
         %1 -> Linear.IO (Ur r)
       )
    -> CurlMulti
    -> CurlEasy
    -> Linear.IO (CurlMulti, Async (Ur r))
  doAddWithStream act (CurlMulti m handles streams) curlEasyHandle = Linear.fromSystemIO $ do
    Buffer.new streamOption.bufferSizeBytes $ \payloadBuffer ->
      ( do
          streamHandleRef <- newIORef undefined
          bufferEmpty <- newTVarIO True
          viewActive <- newTVarIO False
          requestFinished <- newTVarIO False
          responseHeaders <- newTVarIO Nothing

          let streamHandle = MultiStreamHandle undefined payloadBuffer bufferEmpty viewActive requestFinished responseHeaders
          writeIORef streamHandleRef streamHandle

          bracket (newStablePtr streamHandleRef) freeStablePtr $ \stableStreamHandle -> do
            let handle' =
                  setWriteFunction @(IORef (MultiStreamHandle r))
                    stableStreamHandle
                    multiStreamWriteFunction
                    curlEasyHandle

            resultTuple <- withAsync (N.pure ()) $ \_ -> Linear.toSystemIO $ L.do
              headers <- Linear.fromSystemIOU $ atomically $ do
                isFinished <- readTVar requestFinished
                headers <- readTVar responseHeaders
                let checkWait = if isFinished then N.pure (CurlHeaders N.mempty) else retry
                N.maybe checkWait N.pure headers

              result <- act headers $ flip Linear.unfold streamHandleRef $ Unsafe.toLinear $ \ref -> L.do
                shouldStop <- Linear.fromSystemIO $ atomically $ do
                  isFinished <- readTVar requestFinished
                  if not isFinished
                    then do
                      isEmpty <- readTVar bufferEmpty
                      when isEmpty retry
                      isViewActive <- readTVar viewActive
                      when isViewActive retry
                      N.pure False
                    else do
                      readTVar bufferEmpty

                Linear.fromSystemIO $ if shouldStop
                  then do
                    code <- wait streamHandle.multiStreamAsync
                    case curlResult handle' code of
                      (_, result) -> N.pure $ Left $ StreamResult (unur result)
                  else do
                    contents <- Buffer.unsafeToByteString payloadBuffer
                    atomically $ writeTVar viewActive True
                    let release = do
                          writeTVar viewActive False
                          writeTVar bufferEmpty True
                    N.pure $ Right (ByteView contents release Linear.:> ref)

              Linear.fromSystemIO $ atomically $ do
                isFinished <- readTVar requestFinished
                unless isFinished retry
              L.pure result

            let IntPtr key = ptrToIntPtr handle'.easyHandle
                assertionError = throw $ AssertionFailed "The same easy handle has already been registered in the multi handle."
                handles' = IntMap.insertWith assertionError key handle' handles
                streams' = IntMap.insert key (SomeMultiStreamHandle streamHandleRef) streams

            _ <- Unsafe.curl_multi_add_handle (unur m) handle'.easyHandle

            let dummyAsync = undefined :: Async C.CURLcode
            writeIORef streamHandleRef
              $ MultiStreamHandle dummyAsync payloadBuffer bufferEmpty viewActive requestFinished responseHeaders
            N.pure (CurlMulti m handles' streams', undefined)
      )

multiStreamWriteFunction :: forall r. CurlWriteFunction (IORef (MultiStreamHandle r))
multiStreamWriteFunction = CurlWriteFunction $ \content _ bsLen streamHandleRefPtr -> do
  streamHandleRef <- deRefStablePtr streamHandleRefPtr
  streamHandle <- readIORef streamHandleRef

  headers <- readTVarIO streamHandle.multiStreamHeaders
  case headers of
    Nothing -> do
      let dummyEasy = undefined
      (h, headers') <- Linear.toSystemIO $ curlGetLastHeaders dummyEasy
      atomically $ writeTVar streamHandle.multiStreamHeaders (Just headers')
    Just _ -> N.pure ()

  next <- BS.unsafePackCStringLen (content, fromIntegral bsLen)

  let continueWriting toWrite = do
        atomically $ writeTVar streamHandle.multiStreamBufferEmpty False
        unwritten <- Buffer.write toWrite streamHandle.multiStreamBuffer
        if BS.null unwritten
          then N.pure ()
          else do
            atomically $ do
              isEmpty <- readTVar streamHandle.multiStreamBufferEmpty
              unless isEmpty retry
            continueWriting unwritten

  continueWriting next
  N.pure bsLen

data CurlMultiResult
  = CurlMultiMessage CurlMulti CurlEasyResult CInt
  | CurlMultiNoMessage CurlMulti CInt

multiRemove
  :: CurlMulti
  %1 -> CurlMultiResult
multiRemove = Unsafe.toLinear $ \multi@(CurlMulti m handles streams) -> Unsafe.unsafePerformIO $ do
  alloca $ \msgsInQueue -> do
    msgPtr <- Unsafe.curl_multi_info_read (unur m) msgsInQueue
    if msgPtr N./= nullPtr
      then CurlMultiNoMessage multi N.<$> peek msgsInQueue
      else do
        msg <- peek msgPtr
        case C.cURLMsg_msg msg of
          C.CURLMSG_DONE -> do
            let msgData = C.cURLMsg_data msg
                IntPtr key = ptrToIntPtr $ C.cURLMsg_easy_handle msg
            case IntMap.lookup key handles of
              Nothing -> throwIO $ AssertionFailed "The finished easy handle couldn't be found in the multi handle."
              Just h -> do
                let handles' = IntMap.delete key handles
                    streams' = IntMap.delete key streams
                    (_, result) = curlResult h (C.get_cURLMsg_data_result msgData)
                CurlMultiMessage (CurlMulti m handles' streams') (unur result) N.<$> peek msgsInQueue

          -- The documentation says that CURLMSG_DONE is the only message type.
          -- There are a few other enum values though, so error out if we do
          -- see those.
          e -> throwIO $ AssertionFailed ("unexpected message type: " <> show e)

multiPerform :: Int -> CurlMulti %1 -> Linear.IO CurlMulti
multiPerform timeoutUs = Unsafe.toLinear $ \h -> Linear.fromSystemIO $ do
  bracket (newStablePtr ()) freeStablePtr $ \ptr -> do
    waitOnAction <- newTVarIO Nothing
    let h' = setSocketFunction ptr (multiSocketWatchSTM waitOnAction) h
        timeoutAction = doAction (C.Curl_socket_t C.cURL_SOCKET_TIMEOUT) 0
        doAction socket events =
          alloca $ \resultPtr -> do
            actionCode <-
              Safe.curl_multi_socket_action
                (unur h'.multiHandle)
                socket
                events
                resultPtr
            numberOfRunning <- peek resultPtr
            N.pure (actionCode, numberOfRunning)

    (_, n) <- timeoutAction
    let continue = do
          result <- timeout timeoutUs $ atomically $ do
            waitResult <- readTVar waitOnAction
            case waitResult of
              Nothing -> retry
              Just c -> N.pure c

          case result of
            Nothing -> void timeoutAction
            Just (socket, eventSet) -> do
              (_curlCode, numberOfRunning) <- doAction socket eventSet
              unless (numberOfRunning N.== 0) continue

    when (n N.> 0) continue
    N.pure h'

multiSocketWatchSTM :: TVar (Maybe (C.Curl_socket_t, CInt)) -> CurlSocketFunction a
multiSocketWatchSTM waiter = CurlSocketFunction $ \_ socket@(C.Curl_socket_t s) what _ _ -> do
  let socketFd = Fd s
      getMonitor on which = if on then which else N.pure (N.pure (), N.pure ())
      waitOn waitAction event = waitAction N.>> writeTVar waiter (Just (socket, event))
      threadWaitSTM fd waitSTMFd flag = do
        (whichWait, unregister) <- waitSTMFd fd
        N.pure (waitOn whichWait flag, unregister)
      threadWaitReadSTM' fd = threadWaitSTM fd threadWaitReadSTM C.cURL_POLL_IN
      threadWaitWriteSTM' fd = threadWaitSTM fd threadWaitWriteSTM C.cURL_POLL_IN
      threadWaitReadWriteSTM fd = do
        (waitOnRead, unregisterReads) <- threadWaitReadSTM fd
        (waitOnWrite, unregisterWrite) <- threadWaitReadSTM fd
        N.pure
          ( waitOn (waitOnRead N.<> waitOnWrite) C.cURL_POLL_INOUT
              `orElse` waitOn waitOnRead C.cURL_POLL_IN
              `orElse` waitOn waitOnWrite C.cURL_POLL_OUT
          , unregisterReads N.<> unregisterWrite
          )

  -- NB: `threadWait*STM` functions are one-shot, I need to recall
  -- `threadWait*STM` when the socket is called again. Would it be beneficial to
  -- avoid that and have these wait actions be cached? Having it be cached would
  -- better fit curl's internal model, where we also get an explicit instruction
  -- that a socket is not relevant anymore in `CURL_POLL_REMOVE`.
  --
  -- Would have to reimplement `threadWait*STM` manually against `ghc-internal`
  -- which is >9.10, to support multishot registrations.
  (wait, unregister) <-
    getMonitor (what .&. C.cURL_POLL_IN N.> 0) (threadWaitReadSTM' socketFd)
      N.<> getMonitor (what .&. C.cURL_POLL_OUT N.> 0) (threadWaitWriteSTM' socketFd)
      N.<> getMonitor (what .&. C.cURL_POLL_INOUT N.> 0) (threadWaitReadWriteSTM socketFd)

  atomically wait
  unregister
  N.pure 0
