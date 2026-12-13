{-# OPTIONS_GHC -Wno-orphans #-}
{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.Options
  ( url
  , urlOf
  , transfer
  , upload
  , timeout
  , connectTimeout
  , stallTimeout
  , deadline
  , maxFileSize
  , maxInMemory
  , resumeFrom
  , maxRecvSpeed
  , maxSendSpeed
  , onProgress
  , onComplete
  , Completion (..)
  , queueBytes
  , queueLimit
  , fileTime
  , When (..)
  , collect
  , Collect
  , millis
  ) where

import Control.Concurrent (threadDelay)
import Control.Concurrent.Async (race)
import Control.Exception (fromException, mask_, throwIO, try)
import Control.Exception.Safe (tryAny)
import Control.Monad (forever)
import Curl.Internal.Key hiding (URL)
import Curl.Internal.Key qualified as Key
import Curl.Internal.Protocol
import Curl.Internal.Response
import Curl.Internal.Settings
import Curl.Internal.Source
import Curl.Internal.Types
import Curl.Internal.URL
import Curl.Low.Exception
import Data.Foldable (toList)
import Data.Sequence qualified as Seq
import Data.Text (Text)
import Data.Text qualified as Text
import Data.Text.Display qualified as Text.Display
import Data.Text.Encoding qualified as Text
import Data.Time (NominalDiffTime)
import Data.Void (Void, absurd)
import Data.Word (Word64)
import System.Timeout qualified as System
import Type.Reflection (eqTypeRep, typeRep, (:~~:) (..))

instance KnownOption Key.URL where
  type Value Key.URL = URL

-- | If several settings set a URL, the last one wins.
url :: URL -> Settings p
url = setting Key.URL

-- | The URL that the request's unscoped settings set.
urlOf :: Request p -> Maybe URL
urlOf (Settings es) = go (toList (Seq.reverse es))
 where
  go :: [Entry] -> Maybe URL
  go = \case
    [] -> Nothing
    e : rest
      | not (null e.conds) -> go rest
      | otherwise -> case e.op of
          Set @opt v | Just HRefl <- eqTypeRep (typeRep @opt) (typeRep @Key.URL) -> Just v
          Unset k | k == keyOf Key.URL -> Nothing
          _ -> go rest

transfer :: forall p -> IsProtocol p => URL -> Request p
transfer _ = url

millis :: NominalDiffTime -> Integer
millis d = round (d * 1000)

instance KnownOption Upload where
  type Value Upload = UploadContent
  describe = Text.Display.display

-- | Uploads the source over any protocol. Each upload setting replaces the
-- others.
upload :: Source -> Settings p
upload = setting Upload . UploadSource Nothing

instance KnownOption Timeout where
  type Value Timeout = NominalDiffTime
  writes d = [option "CURLOPT_TIMEOUT_MS" long (millis d)]

-- | Limits the duration of one attempt, including time paused for a slow
-- reader.
timeout :: NominalDiffTime -> Settings p
timeout = setting Timeout

instance KnownOption ConnectTimeout where
  type Value ConnectTimeout = NominalDiffTime
  writes d = [option "CURLOPT_CONNECTTIMEOUT_MS" long (millis d)]

connectTimeout :: NominalDiffTime -> Settings p
connectTimeout = setting ConnectTimeout

instance KnownOption StallTimeout where
  type Value StallTimeout = NominalDiffTime
  writes d =
    [ option "CURLOPT_LOW_SPEED_LIMIT" long (1 :: Int)
    , option "CURLOPT_LOW_SPEED_TIME" long (max 1 (millis d `div` 1000))
    ]

-- | Fails a transfer that receives less than one byte per second for this long.
-- Pauses for a slow reader do not count.
stallTimeout :: NominalDiffTime -> Settings p
stallTimeout = setting StallTimeout

instance KnownOption Deadline where
  type Value Deadline = NominalDiffTime
  around dl = [layer AtDeadline (deadlined dl)]

deadlined :: NominalDiffTime -> Step p a -> Step p a
deadlined dl step plan k =
  System.timeout (round (dl * 1_000_000)) (step plan k) >>= maybe (throwIO (DeadlineExceeded dl)) pure

-- | Limits the total duration of all attempts, including the delays between
-- retries.
deadline :: NominalDiffTime -> Settings p
deadline = setting Deadline

instance KnownOption MaxFileSize where
  type Value MaxFileSize = Word64
  writes n = [option "CURLOPT_MAXFILESIZE_LARGE" offT n]

maxFileSize :: Word64 -> Settings p
maxFileSize = setting MaxFileSize

instance KnownOption MaxInMemory where
  type Value MaxInMemory = Word64

-- | Limits the size of a response body that is read into memory.
maxInMemory :: Word64 -> Settings p
maxInMemory = setting MaxInMemory

instance KnownOption ResumeFrom where
  type Value ResumeFrom = Word64
  writes n = [option "CURLOPT_RESUME_FROM_LARGE" offT n]

resumeFrom :: Word64 -> Settings p
resumeFrom = setting ResumeFrom

instance KnownOption MaxRecvSpeed where
  type Value MaxRecvSpeed = Word64
  writes n = [option "CURLOPT_MAX_RECV_SPEED_LARGE" offT n]

maxRecvSpeed :: Word64 -> Settings p
maxRecvSpeed = setting MaxRecvSpeed

instance KnownOption MaxSendSpeed where
  type Value MaxSendSpeed = Word64
  writes n = [option "CURLOPT_MAX_SEND_SPEED_LARGE" offT n]

maxSendSpeed :: Word64 -> Settings p
maxSendSpeed = setting MaxSendSpeed

instance KnownOption OnProgress where
  type Value OnProgress = [Progress -> IO ()]
  merge = (<>)
  describe hs = Text.pack (show (length hs)) <> " progress functions"
  around fns = [layer AtProgress (progressing fns)]

progressing :: [Progress -> IO ()] -> Step p a -> Step p a
progressing fns step plan k = step plan (\st -> either absurd id <$> race (sampler st) (k st))
 where
  sampler :: Streaming p -> IO Void
  sampler st = forever $ do
    threadDelay 250_000
    p <- st.transfer.progress
    mapM_ ($ p) fns

-- | Calls the function with the transfer's progress, at most every 250
-- milliseconds. The function runs on its own thread.
onProgress :: (Progress -> IO ()) -> Settings p
onProgress f = setting OnProgress [f]

-- | A finished transfer, successful or failed.
data Completion = Completion
  { url :: URL
  , code :: Maybe Int
  , outcome :: Either CurlException Outcome
  , info :: TransferInfo
  , attempts :: [Attempt]
  }
  deriving stock (Show)

instance KnownOption OnComplete where
  type Value OnComplete = [Completion -> IO ()]
  merge = (<>)
  describe hs = Text.pack (show (length hs)) <> " completion hooks"
  around hs = [layer AtHooks (completing hs)]

completing :: forall p a. IsProtocol p => [Completion -> IO ()] -> Step p a -> Step p a
completing hooks step plan k = do
  r <- try (step plan k)
  let ended = either (const Nothing) (Just . snd) r
      completion =
        Completion
          { url = plan.url
          , code = (\e -> fromReplyCode @p e.response.code) <$> ended
          , outcome = either (Left . CurlException) ((Right . (.outcome)) . snd) r
          , info = maybe emptyInfo (.response.info) ended
          , attempts = case r of
              Left x -> maybe [] (\(e :: Error) -> e.attempts) (fromException x)
              Right (_, e) -> e.response.attempts
          }
  hookResult <- tryAny (mask_ (mapM_ ($ completion) hooks))
  case r of
    Left x -> throwIO x
    Right v -> either throwIO (const (pure v)) hookResult

-- | Runs a hook on the caller's thread when the transfer ends. If the transfer
-- succeeds and the hook throws, the transfer throws the hook's exception.
onComplete :: (Completion -> IO ()) -> Settings p
onComplete f = setting OnComplete [f]

instance KnownOption QueueBytes where
  type Value QueueBytes = Word64

-- | Sets how many bytes the library buffers for the reader before it pauses the
-- transfer. The default is 1 MiB.
queueBytes :: Word64 -> Settings p
queueBytes = setting QueueBytes

queueLimit :: Resolved -> Int
queueLimit = maybe (1024 * 1024) fromIntegral . lookupResolved QueueBytes

instance KnownOption CustomRequest where
  type Value CustomRequest = Text
  writes t = [option "CURLOPT_CUSTOMREQUEST" textIn t]

instance KnownOption NoBody where
  type Value NoBody = ()
  writes () = [option "CURLOPT_NOBODY" long (1 :: Int)]

instance KnownOption FileTime where
  type Value FileTime = ()
  writes () = [option "CURLOPT_FILETIME" long (1 :: Int)]

fileTime :: Settings p
fileTime = setting FileTime ()

data When = BeforeRequest | AfterTransfer
  deriving stock (Eq, Show)

instance KnownOption Commands where
  type Value Commands = [(When, Text)]
  merge = (<>)
  writes cs =
    [ option "CURLOPT_QUOTE" slistIn [Text.encodeUtf8 c | (BeforeRequest, c) <- cs]
    , option "CURLOPT_POSTQUOTE" slistIn [Text.encodeUtf8 c | (AfterTransfer, c) <- cs]
    ]

data Collect

instance KnownOption Collect where
  type Value Collect = ()

collect :: Settings p
collect = setting Collect ()
