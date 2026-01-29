module Network.Curl.Linear.Internal.Easy.Perform
  ( curlResult,
    perform,
    perform_,
    performStream,
  )
where

import Control.Concurrent.Async (link, withAsync)
import Control.Concurrent.STM
import Control.Exception (bracket, finally)
import Control.Monad (when)
import Data.ByteString qualified as BS
import Data.ByteString.Unsafe qualified as BS
import Data.Void (Void)
import Foreign
import Foreign.C.String (peekCString)
import Generated.Curl.Curl qualified as C
import Generated.Curl.Easy.Safe qualified as Safe
import Generated.Curl.Easy.SetOpt.Instances.Unsafe qualified as Opt
import Network.Curl.Linear.Internal.Buffer qualified as Buffer
import Network.Curl.Linear.Internal.ByteView
import Network.Curl.Linear.Internal.Easy.Header
import Network.Curl.Linear.Internal.Easy.Option
import Network.Curl.Linear.Internal.Easy.Stream
import Network.Curl.Linear.Internal.Types
import Network.Curl.Linear.Internal.Utils qualified as Utils
import Prelude.Linear
import Streaming.Linear qualified as S
import System.IO.Linear qualified as LIO
import System.IO.Linear qualified as Linear
import System.IO.Unsafe qualified as Unsafe
import Unsafe.Linear qualified as Unsafe
import Prelude qualified as N

-- | Perform the CURL request.
--
-- Note that this will swallow failures.
perform_ :: CurlEasy %1 -> CurlEasy
perform_ curlHandle =
  case perform curlHandle of
    (handle', result) -> (result `lseq` handle')

-- | Perform the CURL request and return the result.
--
-- Requires 'CurloptErrorbuffer' to be set, otherwise a placeholder error
-- message will be used to derive the result.
perform :: CurlEasy %1 -> (CurlEasy, Ur CurlEasyResult)
perform = Unsafe.toLinear doPerform
  where
    doPerform curlHandle@(CurlEasy h _) =
      let code = Unsafe.unsafePerformIO $ Safe.curl_easy_perform h
          result = curlResult curlHandle code
       in result

-- | Perform the CURL request and return the result.
--
-- This function implements a zero-copy, double-buffered streaming interface.
-- It runs the libcurl 'perform' operation in a background thread and provides
-- the results to the caller as a linear stream.
--
-- Overwrites the following options:
-- - CurloptWritedata
-- - CurloptWritefunction
--
-- Requires 'CurloptErrorbuffer' to be set, otherwise a placeholder error
-- message will be used to derive the result.
performStream ::
  StreamOptions ->
  CurlEasy %1 ->
  ( CurlHeaders ->
    S.Stream (S.Of ByteView) LIO.IO StreamResult %1 ->
    LIO.IO (Ur r)
  ) %1 ->
  (CurlEasy, Ur r)
performStream streamOption = Unsafe.toLinear2 (doPerform streamOption)
  where
    doPerform ::
      StreamOptions ->
      CurlEasy ->
      ( CurlHeaders ->
        S.Stream (S.Of ByteView) LIO.IO StreamResult %1 ->
        LIO.IO (Ur r)
      ) ->
      (CurlEasy, Ur r)
    doPerform streamOptions curlHandle act = Unsafe.unsafePerformIO $ do
      Buffer.new streamOptions.bufferSizeBytes $ \payloadBuffer -> do
        buffer <-
          StreamBuffer curlHandle payloadBuffer
            N.<$> newTVarIO Awaiting
            N.<*> newTVarIO False
            N.<*> newTVarIO Nothing

        let actionOn handle' = do
              -- Wait for headers before starting the user-provided action.
              headers <- atomically $ do
                headers <- readTVar buffer.responseHeaders
                N.maybe retry N.pure headers

              -- Wait for the user-provided action to complete.
              res <- Utils.toSystemIO $ act headers $ flip S.unfold buffer $ Unsafe.toLinear createStream

              N.pure (handle', res)

        bracket (newStablePtr buffer) freeStablePtr $ \stableBuffer -> do
          let handle' = setWriteFunction @StreamBuffer stableBuffer performStreamWriteFunction curlHandle
          (handle_out, result) <- withAsync (doDownload handle' buffer payloadBuffer) $ \thread ->
            link thread N.>> do
              actionOn handle' `finally` atomically (writeTVar buffer.cancelFlag True)

          -- Reset callbacks to avoid use-after-free of the StablePtr after
          -- bracket exits. Need to do this after the background thread has
          -- joined, as the perform needs to be done.
          let handle_final =
                setOption Opt.CurloptWritefunction (nullPtr :: Ptr Void)
                  . setOption Opt.CurloptWritedata (nullPtr :: Ptr Void)
                  $ handle_out

          N.pure (handle_final, result)

-- | The consumer loop (unfolded into a linear stream).
-- It waits for data to become ready, then hands it to the user.
createStream ::
  StreamBuffer %1 ->
  Linear.IO (Either StreamResult (S.Of ByteView StreamBuffer))
createStream = Unsafe.toLinear $ \performBuffer -> Linear.fromSystemIO $ do
  res <- atomically $ do
    canceled <- readTVar performBuffer.cancelFlag
    if canceled
      then N.pure $ N.Left (StreamResult CurlEasyResultOk)
      else do
        state <- readTVar performBuffer.streamState
        case state of
          -- Wait for the producer to provide data or finish.
          Awaiting -> retry
          Available bs -> N.pure $ N.Right bs
          Finished res -> N.pure $ N.Left res

  case res of
    N.Left result -> N.pure $ Left result
    N.Right bs -> do
      -- The release action for the ByteView.
      -- Transition: Available -> Awaiting
      let release = writeTVar performBuffer.streamState Awaiting
      N.pure $ Right (ByteView bs release S.:> performBuffer)

-- | STM action that waits for the stream state to reach 'Awaiting' (buffer
-- free), or returns early if the cancel flag is set.
-- Returns 'True' if 'Awaiting' was reached, 'False' if cancelled.
waitForAwaiting :: StreamBuffer -> STM Bool
waitForAwaiting buffer = do
  c <- readTVar buffer.cancelFlag
  if c
    then N.pure False
    else do
      state <- readTVar buffer.streamState
      case state of
        Awaiting -> N.pure True
        _ -> retry

-- | The background download thread logic.
-- It runs libcurl, flushes the final buffer, and signals completion.
doDownload :: CurlEasy -> StreamBuffer -> Buffer.Buffer -> N.IO C.CURLcode
doDownload (curlHandle) buffer payloadBuffer = do
  result <- Safe.curl_easy_perform curlHandle.easyHandle
  canceled <- readTVarIO buffer.cancelFlag

  if canceled
    then N.pure result
    else do
      -- Ensure headers are populated even if body was empty
      h <- readTVarIO buffer.responseHeaders
      when (N.null h) $ do
        headers <- getLastHeadersIO curlHandle
        atomically $ writeTVar buffer.responseHeaders (Just headers)

      -- Flush the final primary buffer.
      sz <- Buffer.size payloadBuffer
      when (sz N.> 0) $ do
        canFlush <- atomically $ waitForAwaiting buffer
        when canFlush $ do
          bs <- Buffer.unsafeToByteString payloadBuffer
          atomically $ writeTVar buffer.streamState (Available bs)

      -- Wait for the consumer to finish the just emitted last block.
      canFinish <- atomically $ waitForAwaiting buffer

      -- Wrap up and return the result.
      when canFinish $ do
        let (_, code) = curlResult curlHandle result
        atomically $ writeTVar buffer.streamState (Finished $ StreamResult $ unur code)

      N.pure result

-- | The write callback provided to libcurl.
-- It writes data into the primary buffer. If the buffer is full, it blocks
-- until the secondary buffer is free, swaps them, and signals the consumer.
performStreamWriteFunction :: CurlWriteFunction StreamBuffer
performStreamWriteFunction = CurlWriteFunction $ \content _ bsLen innerBufferPtr -> do
  buffer <- deRefStablePtr innerBufferPtr

  -- Check for cancellation signal at the start
  canceled <- readTVarIO buffer.cancelFlag
  if canceled
    then N.pure 0
    else do
      headers <- readTVarIO buffer.responseHeaders
      case headers of
        Nothing -> do
          (_, h) <- Utils.toSystemIO $ curlGetLastHeaders buffer.easyHandle
          atomically $ writeTVar buffer.responseHeaders (Just h)
        Just _ -> N.pure ()

      -- SAFETY: Writing entails copying over the bytes from the given pointer to
      -- the destination buffer. We do not keep references to the buffer around.
      next <- BS.unsafePackCStringLen (castPtr content, fromIntegral bsLen)
      let continueWriting toWrite = do
            unwritten <- Buffer.write toWrite buffer.getStreamBuffer

            if BS.null unwritten
              then N.pure bsLen
              else do
                -- The primary buffer is full.
                -- Wait for the secondary buffer to be released by the consumer or cancellation.
                bufferFree <- atomically $ waitForAwaiting buffer

                if N.not bufferFree
                  then N.pure 0
                  else do
                    -- Transition: Awaiting -> Available
                    -- Swap the primary buffer contents into a ByteString and signal availability.
                    bs <- Buffer.unsafeToByteString buffer.getStreamBuffer
                    atomically $ writeTVar buffer.streamState (Available bs)
                    continueWriting unwritten

      continueWriting next

curlResult :: CurlEasy %1 -> C.CURLcode %1 -> (CurlEasy, Ur CurlEasyResult)
curlResult = Unsafe.toLinear2 $ \curlHandle@(CurlEasy _ errorBuffer) code -> do
  if code N.== C.CURLE_OK
    then (curlHandle, move CurlEasyResultOk)
    else
      -- Try to read error message from buffer if one was set
      let errMsg = Unsafe.unsafePerformIO $ peekCString errorBuffer
       in errMsg `seq` (curlHandle, move (CurlEasyResultError (CurlError (N.fromIntegral (C.unwrapCURLcode code)) errMsg)))
