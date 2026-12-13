{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.Meta.RTSP
  ( Meta (..)
  ) where

import Data.ByteString (ByteString)
import Data.Text (Text)
import Data.Word (Word8)
import GHC.Generics (Generic)

data Meta = Meta
  { sessionId :: Maybe Text
  , clientCSeq :: Int
  , serverCSeq :: Int
  , receivedCSeq :: Int
  , interleaved :: IO (Maybe (Word8, ByteString))
  -- ^ The next packet, or 'Nothing' after the last one.
  }
  deriving stock (Generic)
