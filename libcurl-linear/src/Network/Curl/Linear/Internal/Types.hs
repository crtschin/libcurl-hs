{-# LANGUAGE ExistentialQuantification #-}

module Network.Curl.Linear.Internal.Types where

import Control.Concurrent.Async (Async)
import Control.Concurrent.STM (TVar)
import Control.DeepSeq
import Data.IORef
import Data.IntMap.Strict qualified as IntMap
import Data.Map.Strict qualified as M
import Data.Text (Text)
import Data.Void (Void)
import Foreign
import Foreign.C
import GHC.Generics (Generic)
import Generated.Curl.Curl
import Generated.Curl.Multi
import Network.Curl.Linear.Internal.Buffer qualified as Buffer
import Prelude.Linear as L
import Unsafe.Linear qualified as Unsafe
import Prelude qualified as N

-- | Global CURL state. Must be initialized before creating easy handles.
data GlobalCurlHandle = GlobalCurlHandle
  deriving (Generic)

instance NFData GlobalCurlHandle

instance Consumable GlobalCurlHandle where
  consume GlobalCurlHandle = ()

instance Dupable GlobalCurlHandle where
  dup2 GlobalCurlHandle = (GlobalCurlHandle, GlobalCurlHandle)

instance Movable GlobalCurlHandle where
  move GlobalCurlHandle = Ur GlobalCurlHandle

-- | A CURL easy handle. Must be used linearly to prevent resource leaks.
data CurlEasy = CurlEasy
  { easyHandle :: Ptr CURL
  , easyErrorBuffer :: Ptr CChar
  }
  deriving (Generic)

-- | A CURL easy handle. Must be used linearly to prevent resource leaks.
data CurlMulti = CurlMulti
  { multiHandle :: Ur (Ptr CURLM)
  , multiEasyHandles :: IntMap.IntMap CurlEasy
  , multiStreamHandles :: IntMap.IntMap SomeMultiStreamHandle
  }
  deriving (Generic)

instance NFData CurlMulti where
  rnf (CurlMulti (Ur _) h s) = seq h (seq s ())

newtype CurlCode = CurlCode CURLcode

-- | Result of a CURL operation
data CurlEasyResult
  = CurlEasyResultOk
  | CurlEasyResultError CurlError
  deriving (Generic, N.Eq, N.Show)

instance NFData CurlEasyResult

instance Consumable CurlEasyResult where
  consume r = case r of
    CurlEasyResultOk -> ()
    CurlEasyResultError e -> consume e

instance Dupable CurlEasyResult where
  dup2 = Unsafe.toLinear $ \e -> (e, e)

instance Movable CurlEasyResult where
  move = Unsafe.toLinear Ur

-- | CURL error information
data CurlError = CurlError
  { errorCode :: N.Int
  , errorMessage :: N.String
  }
  deriving (Generic, N.Eq, N.Show)

instance NFData CurlError

instance Consumable CurlError where
  consume CurlError{..} = consume (errorCode, errorMessage)

instance Dupable CurlError where
  dup2 = Unsafe.toLinear $ \e -> (e, e)

instance Movable CurlError where
  move = Unsafe.toLinear Ur

newtype StreamOptions = StreamOptions
  { bufferSizeBytes :: Int
  }
  deriving (Consumable, Dupable, Movable)

newtype CurlWriteFunction a = CurlWriteFunction
  { unCurlWriteFunction :: CString -> CSize -> CSize -> StablePtr a -> IO CSize
  }

newtype CurlSocketFunction a = CurlSocketFunction
  { unCurlSocketFunction :: Ptr CURL -> Curl_socket_t -> CInt -> StablePtr a -> Ptr Void -> IO CInt
  }

newtype CurlHeaders = CurlHeaders
  { getCurlHeaders :: M.Map Text Text
  }

instance Consumable CurlHeaders where
  consume = Unsafe.toLinear (const ())

instance Dupable CurlHeaders where
  dup2 = Unsafe.toLinear $ \e -> (e, e)

instance Movable CurlHeaders where
  move = Unsafe.toLinear Ur

data SomeMultiStreamHandle = forall r. SomeMultiStreamHandle (IORef (MultiStreamHandle r))

data MultiStreamHandle r = MultiStreamHandle
  { multiStreamAsync :: Async CURLcode
  , multiStreamBuffer :: Buffer.Buffer
  , multiStreamBufferEmpty :: TVar Bool
  , multiStreamViewActive :: TVar Bool
  , multiStreamFinished :: TVar Bool
  , multiStreamHeaders :: TVar (Maybe CurlHeaders)
  }
