module Network.Curl.Linear.Internal.Easy.Stream
  ( StreamResult (..),
    StreamState (..),
    StreamBuffer (..),
  )
where

import Control.Concurrent.STM
import Data.ByteString qualified as BS
import Network.Curl.Linear.Internal.Buffer qualified as Buffer
import Network.Curl.Linear.Internal.Types
import Prelude.Linear as L

-- | Stream buffer state from the POV of a downstream consumer.
data StreamState
  = Awaiting
  | Available BS.ByteString
  | Finished StreamResult

-- | Internal buffer for streaming data.
data StreamBuffer = StreamBuffer
  { easyHandle :: CurlEasy,
    getStreamBuffer :: Buffer.Buffer,
    streamState :: TVar StreamState,
    cancelFlag :: TVar Bool,
    responseHeaders :: TVar (Maybe CurlHeaders)
  }

newtype StreamResult = StreamResult
  { getStreamResult :: CurlEasyResult
  }

instance Consumable StreamResult where
  consume StreamResult {getStreamResult} = getStreamResult `lseq` ()
