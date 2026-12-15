-- | RTSP requests, and their interleaved data.
module Curl.RTSP
  ( request
  , Command (..)
  , interleaved
  , Meta (..)
  ) where

import Curl.Internal.Meta.RTSP
import Curl.Internal.Options.RTSP
import Curl.Internal.Protocol hiding (Meta)
import Curl.Internal.Response (Streaming (..))
import Data.ByteString (ByteString)
import Data.Word (Word8)

-- | Reads the next interleaved packet, or 'Nothing' after the last one.
interleaved :: Streaming RTSP -> IO (Maybe (Word8, ByteString))
interleaved st = st.meta.interleaved
