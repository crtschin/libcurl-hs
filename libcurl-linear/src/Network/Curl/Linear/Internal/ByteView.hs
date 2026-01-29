module Network.Curl.Linear.Internal.ByteView
  ( ByteView (..)
  , writeView
  , cloneView
  , discardView
  ) where

import Control.Concurrent.STM
import Data.ByteString qualified as BS
import Prelude.Linear as L
import System.IO qualified as System
import System.IO.Linear qualified as Linear
import System.IO.Unsafe (unsafePerformIO)
import Unsafe.Linear qualified as Unsafe
import Prelude qualified as N

-- | A view into the download buffer.
-- Must be consumed to release the buffer back to libcurl.
--
-- SAFETY: The @dataView@ ByteString points directly into a mutable buffer
-- that will be reused once this 'ByteView' is consumed. Do not keep
-- references to @dataView@ (e.g. in thunks or long-lived structures)
-- after consumption. Use 'cloneView' if you need to persist the data.
data ByteView = ByteView
  { dataView :: {-# UNPACK #-} !BS.ByteString
  , release :: STM ()
  }

instance Show ByteView where
  show bv = show bv.dataView

instance L.Consumable ByteView where
  consume = Unsafe.toLinear $ \(ByteView _ release) ->
    unsafePerformIO (atomically release)

-- | Write the view to a system Handle.
writeView :: System.Handle -> ByteView %1 -> Linear.IO ()
writeView h = Unsafe.toLinear $ \(ByteView bs release) -> Linear.fromSystemIO $ do
  BS.hPut h bs
  atomically release

-- | Explicitly copy the data to a new ByteString.
cloneView :: ByteView %1 -> Linear.IO (Ur BS.ByteString)
cloneView = Unsafe.toLinear $ \(ByteView bs release) -> Linear.fromSystemIO $ do
  let copy = BS.copy bs
  atomically release
  N.pure (Ur copy)

-- | Discard the view without using it.
discardView :: ByteView %1 -> Linear.IO ()
discardView = Unsafe.toLinear $ \(ByteView _ release) -> Linear.fromSystemIO $ do
  atomically release
