-- | Easy handles. Every call here throws a 'CurlError' on a released handle.
module Curl.Low.Easy
  ( Easy (arena)
  , Handle
  , newEasy
  , duplicateEasy
  , adoptCopy
  , resetEasy
  , releaseEasy
  , afterRelease
  , withLive
  , errorMessage
  , setOption
  , perform
  , Paused (..)
  , pause
  , resume
  , upkeep
  , send
  , recv
  ) where

import Control.Exception (finally, mask_, onException)
import Control.Exception.Safe (catchAny)
import Control.Monad (when)
import Curl.Low.Error
import Curl.Low.Handle (Easy (..), Handle (..), Paused (..), withLive)
import Curl.Low.Handle qualified as Raw
import Curl.Low.Marshal
import Data.ByteString (ByteString)
import Data.ByteString qualified as BS
import Data.IORef
import Data.Map.Strict qualified as Map
import Data.Proxy (Proxy (..))
import Data.Text (Text)
import Data.Text qualified as Text
import Data.Text.Encoding qualified as Text
import Foreign
import Foreign.C (CChar)
import GHC.TypeLits (KnownSymbol, symbolVal)
import Generated.Curl.Curl qualified as C
import Generated.Curl.Easy.Safe qualified as Safe

-- | Creates a handle with @CURLOPT_ERRORBUFFER@ already set.
newEasy :: IO Easy
newEasy = mask_ (newHandle >>= owning)

owning :: Handle -> IO Easy
owning h = flip onException (release h) $ do
  a <- newArena
  flip onException (freeArena a) $ do
    buffer <- retain a (callocBytes (fromIntegral C.cURL_ERROR_SIZE)) free
    setErrorBuffer h a buffer
    Easy h a buffer <$> newIORef Map.empty <*> newIORef (Just [])

-- | The copy has the same options. It has none of the connections or cookies.
duplicateEasy :: Easy -> IO Easy
duplicateEasy e = withLive e $ \(Handle p) -> mask_ $ do
  copy <- checkNonNull C.CURLE_OUT_OF_MEMORY "curl_easy_duphandle" (Safe.curl_easy_duphandle p)
  adoptCopy e (Handle copy)

-- | Takes ownership of a handle that curl copied from the 'Easy'. If the copy
-- uses the original's 'arena', release the copy first.
adoptCopy :: Easy -> Handle -> IO Easy
adoptCopy e h = mask_ $ do
  copy <- owning h
  flip onException (releaseEasy copy) . withLive e $ \_ -> do
    shared <- atomicModifyIORef' e.slots (Map.empty,)
    left <- newIORef (2 :: Int)
    let unpin =
          atomicModifyIORef' left (\n -> (n - 1, n == 1)) >>= \done -> when done (mapM_ freeArena shared)
    afterRelease e unpin
    afterRelease copy unpin
  pure copy

setErrorBuffer :: Handle -> Arena -> Ptr CChar -> IO ()
setErrorBuffer h a buffer = setOptionIn "CURLOPT_ERRORBUFFER" asIs buffer a h

-- | Keeps the connections, caches and 'arena'. Remove the handle from any
-- multi handle first.
resetEasy :: Easy -> IO ()
resetEasy e = withLive e $ \h@(Handle p) -> mask_ $ do
  Safe.curl_easy_reset p
  freeSlots e
  setErrorBuffer h e.arena e.errorBuffer

freeSlots :: Easy -> IO ()
freeSlots e = atomicModifyIORef' e.slots (Map.empty,) >>= mapM_ freeArena

-- Safe, because the first call can run curl's global init.
newHandle :: IO Handle
newHandle =
  Handle
    <$> checkNonNull C.CURLE_FAILED_INIT "curl_easy_init" Safe.curl_easy_init

-- | Runs the cleanup actions newest first. A second release does nothing.
releaseEasy :: Easy -> IO ()
releaseEasy e =
  atomicModifyIORef' e.cleanups (Nothing,)
    >>= mapM_
      ( \acts -> do
          release e.handle
          (freeSlots e >> freeArena e.arena) `finally` mapM_ (`catchAny` \_ -> pure ()) acts
      )

-- | Runs the action at release, or now if the handle is already released.
afterRelease :: Easy -> IO () -> IO ()
afterRelease e act =
  atomicModifyIORef'
    e.cleanups
    ( \case
        Just acts -> (Just (act : acts), False)
        Nothing -> (Nothing, True)
    )
    >>= \now -> when now act

-- | Falls back to curl's message for the code when the error buffer is empty.
errorMessage :: Easy -> C.CURLcode -> IO Text
errorMessage e rc = do
  buffer <-
    readIORef e.cleanups >>= \case
      Nothing -> pure BS.empty
      Just _ -> BS.packCString e.errorBuffer
  if BS.null buffer then (.message) <$> curlError rc else pure (Text.decodeUtf8Lenient buffer)

release :: Handle -> IO ()
release (Handle h) = Safe.curl_easy_cleanup h

-- | A callback must not set its own option. Doing so frees the callback while
-- it runs.
setOption
  :: forall name
  ->forall c a
   . (EasySetOpt name (c -> IO C.CURLcode), KnownSymbol name)
  => OptionMarshal a c
  -> a
  -> Easy
  -> IO ()
setOption name m a e = withLive e $ \h -> mask_ $ do
  slot <- newArena
  setOptionIn name m a slot h `onException` freeArena slot
  atomicModifyIORef' e.slots (\s -> (Map.insert key slot s, Map.lookup key s)) >>= mapM_ freeArena
 where
  key = Text.pack (symbolVal (Proxy @name))

-- | Blocks the OS thread until the transfer ends. An async exception, such as
-- one from 'System.Timeout.timeout', arrives only after that.
perform :: Easy -> IO C.CURLcode
perform e = withLive e Raw.perform

-- | Unpausing can deliver buffered data before the call returns.
pause :: Easy -> Paused -> IO C.CURLcode
pause e p = withLive e (`Raw.pause` p)

resume :: Easy -> IO C.CURLcode
resume e = withLive e Raw.resume

-- | Keeps idle connections alive, for example with an HTTP/2 PING.
upkeep :: Easy -> IO ()
upkeep e = withLive e Raw.upkeep

-- | Works only on a @CURLOPT_CONNECT_ONLY@ handle. Returns the number of bytes
-- sent.
send :: Easy -> ByteString -> IO (C.CURLcode, Int)
send e b = withLive e (`Raw.send` b)

recv :: Easy -> Int -> IO (C.CURLcode, ByteString)
recv e n = withLive e (`Raw.recv` n)
