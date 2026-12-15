{-# OPTIONS_GHC -Wno-orphans #-}
{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.Options.RTSP
  ( Command (..)
  , request
  ) where

import Curl.Internal.Key
import Curl.Internal.Protocol
import Curl.Internal.Settings
import Curl.Low.Marshal qualified as M
import Data.Text (Text)

data Command
  = Options
  | Describe
  | Announce
  | Setup Text
  | Play
  | Pause
  | Teardown
  | GetParameter
  | SetParameter
  | Record
  | Receive
  deriving stock (Eq, Show)

instance KnownOption RTSPRequest where
  type Value RTSPRequest = Command
  writes r = option "CURLOPT_RTSP_REQUEST" long code : transport
   where
    (code, transport) = case r of
      Options -> (M.cURL_RTSPREQ_OPTIONS, [])
      Describe -> (M.cURL_RTSPREQ_DESCRIBE, [])
      Announce -> (M.cURL_RTSPREQ_ANNOUNCE, [])
      Setup t -> (M.cURL_RTSPREQ_SETUP, [option "CURLOPT_RTSP_TRANSPORT" textIn t])
      Play -> (M.cURL_RTSPREQ_PLAY, [])
      Pause -> (M.cURL_RTSPREQ_PAUSE, [])
      Teardown -> (M.cURL_RTSPREQ_TEARDOWN, [])
      GetParameter -> (M.cURL_RTSPREQ_GET_PARAMETER, [])
      SetParameter -> (M.cURL_RTSPREQ_SET_PARAMETER, [])
      Record -> (M.cURL_RTSPREQ_RECORD, [])
      Receive -> (M.cURL_RTSPREQ_RECEIVE, [])

request :: OnlyFor RTSP p => Command -> Settings p
request = setting RTSPRequest
