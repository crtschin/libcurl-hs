{-# LANGUAGE UndecidableInstances #-}
{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.Response
  ( Streaming (..)
  , Response (..)
  , Transfer (..)
  , setEarlier
  , setBody
  , mapMeta
  ) where

import Curl.Internal.Protocol
import Curl.Internal.Types
import Curl.Internal.URL (URL)
import Curl.Low.Easy

-- | A transfer whose body is still arriving. One consumer reads the body.
data Streaming (p :: Protocol) = Streaming
  { code :: ReplyCode p
  , meta :: Meta p
  , body :: BodyReader
  , stop :: IO ()
  -- ^ Ends the transfer from any thread. Later reads throw 'TransferStopped'.
  , finish :: IO (Response p ())
  -- ^ Drains the body and waits for the end.
  , transfer :: Transfer
  -- ^ For layers and "Curl.Internal" only.
  }

data Response (p :: Protocol) body = Response
  { url :: URL
  -- ^ The URL that answered. For a redirect chain, this is the last URL.
  , code :: ReplyCode p
  , meta :: Meta p
  , body :: body
  , info :: TransferInfo
  -- ^ The last attempt.
  , attempts :: [Attempt]
  -- ^ The earlier attempts.
  }
  deriving stock (Foldable, Functor, Traversable)

deriving stock instance (Show (Meta p), Show (ReplyCode p), Show b) => Show (Response p b)

-- | Access to a running transfer. Actions on the handle run on the driver thread.
data Transfer = Transfer
  { onHandle :: forall a. (Handle -> IO a) -> IO (Maybe a)
  , progress :: IO Progress
  }

setEarlier :: [Attempt] -> Response p b -> Response p b
setEarlier as r = Response r.url r.code r.meta r.body r.info as

setBody :: BodyReader -> Streaming p -> Streaming p
setBody b st = Streaming st.code st.meta b st.stop st.finish st.transfer

mapMeta :: (Meta p -> Meta p) -> Streaming p -> Streaming p
mapMeta f st = Streaming st.code (f st.meta) st.body st.stop st.finish st.transfer
