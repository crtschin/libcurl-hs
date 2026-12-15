-- | For packages that define their own settings or runners.
module Curl.Internal
  ( -- * Defining settings
    KnownOption (..)
  , setting

    -- * Plans
  , Plan (..)
  , ReadFrom (..)
  , Resolved
  , lookupResolved
  , refine
  , reservedOptions

    -- * One curl option
  , Write (..)
  , option
  , OptionMarshal
  , long
  , offT
  , textIn
  , bytesIn
  , slistIn
  , blobIn
  , Ctx (..)
  , optionAs
  , setOption
  , asIs
  , checkCode

    -- * Callbacks
  , callbackIn
  , Flow (..)
  , Verdict (..)
  , Seek (..)
  , Failed
  , recording
  , writeCallback
  , readCallback
  , seekCallback
  , progressCallback
  , trailerCallback
  , debugCallback

    -- * Layers
  , Layer (..)
  , Slot (..)
  , layer
  , Step
  , AnyStep (..)
  , Ended (..)

    -- * Arenas
  , Arena

    -- * Runners
  , Runner (..)
  , RunnerDefaults
  , prepareDefaults
  , defaultSettings
  , runOnce
  , mergeDefaults
  , planOn
  , baseline
  , Streaming (..)
  , Transfer (..)

    -- * Exceptions of a package's own, under 'Curl.CurlException'
  , toCurlException
  , fromCurlException

    -- * Raw handles
  , withTLSLibraryHandle
  , rawVersionInfo
  ) where

import Control.Monad (join)
import Curl.Internal.Elaborate
import Curl.Internal.Run
import Curl.Internal.Settings
import Curl.Low.Callback
import Curl.Low.Error
import Curl.Low.Exception
import Curl.Low.Info
import Curl.Low.Library
import Curl.Low.Marshal (Arena)
import Foreign (Ptr)

-- | The TLS library's handle of a running transfer, such as an OpenSSL @SSL *@.
-- The handle is valid only during the call. The call blocks the runner's
-- driver thread, so do not wait on another of its transfers.
withTLSLibraryHandle :: Streaming p -> (Ptr () -> IO a) -> IO (Maybe a)
withTLSLibraryHandle Streaming{transfer = Transfer{onHandle = on}} k =
  join <$> on (\h -> runInfo h getTLSInternals >>= traverse k)
