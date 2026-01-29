{- HLINT ignore "Use <$>" -}
module Network.Curl.Linear.Internal.Handle where

import Control.Exception (evaluate)
import Control.Functor.Linear qualified as L
import Control.Monad qualified as C
import Foreign
import Generated.Curl.Curl qualified as C
import Generated.Curl.Curl.Unsafe qualified as Unsafe
import Generated.Curl.Easy.Unsafe qualified as Unsafe
import Generated.Curl.Multi.Unsafe qualified as Unsafe
import Network.Curl.Linear.Internal.Types
import Network.Curl.Linear.Internal.Utils qualified as Utils
import Prelude.Linear as PL
import System.IO.Linear qualified as Linear
import System.IO.Unsafe qualified as Unsafe
import Unsafe.Linear qualified as Unsafe
import Prelude qualified as N

withCurlGlobal
  :: (GlobalCurlHandle -> Ur r)
  %1 -> r
withCurlGlobal = Unsafe.toLinear $ \g -> Unsafe.unsafePerformIO $ Linear.withLinearIO $ L.do
  Ur _ <- Linear.fromSystemIOU $ Unsafe.curl_global_init (fromIntegral C.cURL_GLOBAL_ALL)
  Linear.fromSystemIO (evaluate (g GlobalCurlHandle))
    `Utils.finally` Linear.fromSystemIO Unsafe.curl_global_cleanup

withCurlEasy
  :: GlobalCurlHandle
  -> (CurlEasy %1 -> Utils.ScopedResult CurlEasy r)
  %1 -> r
withCurlEasy _global = Unsafe.toLinear $ \g -> Unsafe.unsafePerformIO $ Linear.withLinearIO $ L.do
  Ur handle <- curlEasyInit
  let doAction = Linear.fromSystemIO $ evaluate (Utils.unsafeScopedResult (g handle))
  doAction `Utils.finally` curlEasyCleanup handle

withCurlMulti
  :: GlobalCurlHandle
  -> (CurlMulti %1 -> Linear.IO (Utils.ScopedResult CurlMulti r))
  %1 -> Linear.IO (Ur r)
withCurlMulti _global = Unsafe.toLinear $ \g -> L.do
  Ur handle <- curlMultiInit
  let doAction = Utils.unsafeScopedResult L.<$> g handle
  doAction `Utils.finally` curlMultiCleanup handle

curlEasyInit :: Linear.IO (Ur CurlEasy)
curlEasyInit = Linear.fromSystemIOU $ do
  h <- Unsafe.curl_easy_init
  bufRef <- callocBytes (fromIntegral C.cURL_ERROR_SIZE)
  N.pure $ CurlEasy h bufRef

curlEasyCleanup :: CurlEasy %1 -> Linear.IO ()
curlEasyCleanup = Unsafe.toLinear $ \(CurlEasy h bufRef) -> Linear.fromSystemIO $ do
  Unsafe.curl_easy_cleanup h
  free bufRef

curlMultiInit :: Linear.IO (Ur CurlMulti)
curlMultiInit = Linear.fromSystemIOU $ do
  h <- Unsafe.curl_multi_init
  N.pure (CurlMulti (Ur h) N.mempty N.mempty)

curlMultiCleanup :: CurlMulti %1 -> Linear.IO ()
curlMultiCleanup = Unsafe.toLinear $ \(CurlMulti h _ _) -> L.do
  Linear.fromSystemIO $ C.void $ Unsafe.curl_multi_cleanup (unur h)
  L.pure ()

-- | Reset a CURL handle to default state, keeping the connection cache.
reset :: CurlEasy %1 -> CurlEasy
reset = Unsafe.toLinear doReset
 where
  doReset handle@(CurlEasy h _) = Unsafe.unsafePerformIO $ do
    Unsafe.curl_easy_reset h
    N.pure handle
