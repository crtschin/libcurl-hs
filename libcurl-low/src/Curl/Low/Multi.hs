{-# LANGUAGE AllowAmbiguousTypes #-}

-- | A multi handle, which runs many transfers from one thread.
module Curl.Low.Multi
  ( Multi
  , newMulti
  , cleanupMulti
  , MultiSetOpt
  , setLong
  , setOption
  , Stats (..)
  , stats
  , addHandle
  , removeHandle
  , perform
  , poll
  , wait
  , wakeup
  , timeout
  , WaitFd (..)
  , waitFds
  , handles
  , finished
  , Ready (..)
  , socketAction
  , assign
  , Notification (..)
  , enableNotification
  , disableNotification
  ) where

import Control.Exception (mask_, onException)
import Control.Monad (when)
import Curl.Low.Callback (Notification (..))
import Curl.Low.Error
import Curl.Low.Handle (Easy, Handle (..), Multi (..), withLive)
import Curl.Low.Handle qualified as Handle
import Curl.Low.Internal.Combinators (freeArena, newArena, owned, runMarshal)
import Curl.Low.Marshal (OptionMarshal, long)
import Curl.Low.Once
import Curl.Low.Variadic
import Data.Text (Text)
import Foreign
import Foreign.C (CLong, CUInt)
import GHC.TypeLits (KnownSymbol)
import Generated.Curl.Curl qualified as C
import Generated.Curl.Curl.Unsafe qualified as Unsafe
import Generated.Curl.Multi qualified as M
import Generated.Curl.Multi.Safe qualified as Safe
import Generated.Curl.Multi.Unsafe qualified as Unsafe

newMulti :: IO Multi
newMulti = mask_ $ do
  a <- newArena
  flip onException (freeArena a) $
    Multi
      <$> checkNonNull C.CURLE_FAILED_INIT "curl_multi_init" Safe.curl_multi_init
      <*> pure a
      <*> newOnce

-- | Throws when called from inside a curl callback. Cleaning up twice does
-- nothing.
cleanupMulti :: Multi -> IO ()
cleanupMulti m = do
  -- curl frees the handle whatever the code, except on a call from its
  -- callbacks.
  mask_ (onceDone m.released (Safe.curl_multi_cleanup m.ptr >>= refuseRecursive "curl_multi_cleanup"))
  freeArena m.arena

setLong
  :: forall name
  ->(KnownSymbol name, MultiSetOpt name (CLong -> IO M.CURLMcode)) => Multi -> Int -> IO ()
setLong name m v = setOption name long v m

setOption
  :: forall name
  ->forall a c
   . (KnownSymbol name, MultiSetOpt name (c -> IO M.CURLMcode))
  => OptionMarshal a c
  -> a
  -> Multi
  -> IO ()
setOption name marshal v m =
  namingOption name $
    refuseInvalid (Handle.liveMulti m >>= runMarshal (marshal m.arena) v . curl_multi_setopt @name)
      >>= checkMulti "curl_multi_setopt"

data Stats = Stats
  { current :: Int
  -- ^ Added and not yet removed.
  , running :: Int
  , pending :: Int
  , done :: Int
  -- ^ Ended, with the message of the end not yet read.
  , added :: Int
  -- ^ Every transfer added so far.
  }
  deriving stock (Eq, Show)

stats :: Multi -> IO Stats
stats m =
  Stats
    <$> count M.CURLMINFO_XFERS_CURRENT
    <*> count M.CURLMINFO_XFERS_RUNNING
    <*> count M.CURLMINFO_XFERS_PENDING
    <*> count M.CURLMINFO_XFERS_DONE
    <*> count M.CURLMINFO_XFERS_ADDED
 where
  count i = alloca $ \p -> do
    Handle.liveMulti m >>= \mp -> Safe.curl_multi_get_offt mp i p >>= checkMulti "curl_multi_get_offt"
    fromIntegral <$> peek p

addHandle :: Multi -> Easy -> IO ()
addHandle m e = withLive e $ \(Handle h) ->
  Handle.liveMulti m >>= \p -> Safe.curl_multi_add_handle p h >>= checkMulti "curl_multi_add_handle"

-- | Stops the transfer. The easy handle stays alive.
removeHandle :: Multi -> Easy -> IO ()
removeHandle m e = withLive e $ \(Handle h) ->
  Handle.liveMulti m >>= \p -> Safe.curl_multi_remove_handle p h >>= checkMulti "curl_multi_remove_handle"

refuseRecursive :: Text -> M.CURLMcode -> IO ()
refuseRecursive name rc = when (rc == M.CURLM_RECURSIVE_API_CALL) (checkMulti name rc)

perform :: Multi -> IO ()
perform m =
  Handle.liveMulti m >>= \p -> alloca (Safe.curl_multi_perform p) >>= checkMulti "curl_multi_perform"

-- | Waits for activity, a 'wakeup', or the timeout in milliseconds.
poll :: Multi -> Int -> IO ()
poll m ms =
  Handle.liveMulti m >>= \p -> Safe.curl_multi_poll p nullPtr 0 (fromIntegral ms) nullPtr >>= checkMulti "curl_multi_poll"

-- | Like 'poll', except a 'wakeup' does not end it. Returns the number of
-- descriptors with activity.
wait :: Multi -> Int -> IO Int
wait m ms =
  Handle.liveMulti m >>= \p -> alloca $ \n -> do
    Safe.curl_multi_wait p nullPtr 0 (fromIntegral ms) n >>= checkMulti "curl_multi_wait"
    fromIntegral <$> peek n

-- | Milliseconds until the next 'perform' is due. 'Nothing' when curl has no
-- timer set.
timeout :: Multi -> IO (Maybe Int)
timeout m =
  Handle.liveMulti m >>= \mp -> alloca $ \p -> do
    Safe.curl_multi_timeout mp p >>= checkMulti "curl_multi_timeout"
    ms <- peek p
    pure (if ms < 0 then Nothing else Just (fromIntegral ms))

data WaitFd = WaitFd {fd :: Int, readable :: Bool, urgent :: Bool, writable :: Bool}
  deriving stock (Eq, Show)

waitFds :: Multi -> IO [WaitFd]
waitFds m =
  Handle.liveMulti m >>= \p -> alloca $ \count -> do
    Safe.curl_multi_waitfds p nullPtr 0 count >>= checkMulti "curl_multi_waitfds"
    n <- fromIntegral <$> peek count
    allocaArray n $ \fds -> do
      Safe.curl_multi_waitfds p fds (fromIntegral n) count >>= checkMulti "curl_multi_waitfds"
      got <- fromIntegral <$> peek count
      map toWaitFd <$> peekArray (min n got) fds
 where
  toWaitFd w =
    let has flag = fromIntegral w.curl_waitfd_events .&. flag /= 0
        C.Curl_socket_t s = w.curl_waitfd_fd
     in WaitFd
          { fd = fromIntegral s
          , readable = has M.cURL_WAIT_POLLIN
          , urgent = has M.cURL_WAIT_POLLPRI
          , writable = has M.cURL_WAIT_POLLOUT
          }

handles :: Multi -> IO [Handle]
handles m =
  Handle.liveMulti m >>= \p ->
    checkNonNull C.CURLE_OUT_OF_MEMORY "curl_multi_get_handles" (Unsafe.curl_multi_get_handles p)
      >>= owned (Unsafe.curl_free . castPtr) (fmap (map Handle) . peekArray0 nullPtr)

-- | Ends a 'poll' early, from any thread.
wakeup :: Multi -> IO ()
wakeup m = Handle.liveMulti m >>= Unsafe.curl_multi_wakeup >>= checkMulti "curl_multi_wakeup"

-- | The transfers that finished since the last call.
finished :: Multi -> IO [(Handle, C.CURLcode)]
finished m =
  Handle.liveMulti m >>= \p -> alloca $ \left -> do
    let go = do
          msg <- Unsafe.curl_multi_info_read p left
          if msg == nullPtr
            then pure []
            else do
              d <- peek msg
              rest <- go
              pure $
                if d.cURLMsg_msg == M.CURLMSG_DONE
                  then (Handle d.cURLMsg_easy_handle, d.cURLMsg_data.cURLMsg_data_result) : rest
                  else rest
    go

enableNotification :: Multi -> Notification -> IO ()
enableNotification m n =
  Handle.liveMulti m >>= \p ->
    Unsafe.curl_multi_notify_enable p (notificationCode n) >>= checkMulti "curl_multi_notify_enable"

disableNotification :: Multi -> Notification -> IO ()
disableNotification m n =
  Handle.liveMulti m >>= \p ->
    Unsafe.curl_multi_notify_disable p (notificationCode n) >>= checkMulti "curl_multi_notify_disable"

notificationCode :: Notification -> CUInt
notificationCode = \case
  InfoRead -> fromIntegral M.cURLMNOTIFY_INFO_READ
  EasyDone -> fromIntegral M.cURLMNOTIFY_EASY_DONE

-- | Sets the pointer that curl passes to the socket callback for that socket.
-- 'Curl.Low.Callback.socketCallback' ignores it.
assign :: Multi -> Int -> Ptr () -> IO ()
assign m fd p =
  Handle.liveMulti m >>= \mp ->
    Unsafe.curl_multi_assign mp (C.Curl_socket_t (fromIntegral fd)) (castPtr p)
      >>= checkMulti "curl_multi_assign"

data Ready = Ready {readable :: Bool, writable :: Bool, failed :: Bool}
  deriving stock (Eq, Show)

-- | With 'Nothing', runs the transfers whose timer ran out. Returns the number
-- of transfers still running.
socketAction :: Multi -> Maybe (Int, Ready) -> IO Int
socketAction m event =
  Handle.liveMulti m >>= \p -> alloca $ \running -> do
    Safe.curl_multi_socket_action p socket events running >>= checkMulti "curl_multi_socket_action"
    fromIntegral <$> peek running
 where
  (socket, events) = case event of
    Nothing -> (C.Curl_socket_t M.cURL_SOCKET_TIMEOUT, 0)
    Just (fd, r) ->
      ( C.Curl_socket_t (fromIntegral fd)
      , flag r.readable M.cURL_CSELECT_IN
          .|. flag r.writable M.cURL_CSELECT_OUT
          .|. flag r.failed M.cURL_CSELECT_ERR
      )
  flag b f = if b then f else 0
