{-# LANGUAGE AllowAmbiguousTypes #-}
{-# LANGUAGE RecordWildCards #-}
{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.Info
  ( Info
  , runInfo
  , readInfo
  , readCookies
  , readCode
  , readMeta
  , refreshMeta
  , readReplyCode
  , getInfo
  , getLong
  , getOff
  , MetaContext (..)
  , readFileTime
  , readProgress
  ) where

import Control.Monad (forM, mfilter)
import Control.Monad.IO.Class (liftIO)
import Curl.Internal.Meta.FTP qualified as FTP
import Curl.Internal.Meta.HTTP qualified as HTTP
import Curl.Internal.Meta.RTSP qualified as RTSP
import Curl.Internal.Protocol
import Curl.Internal.Types
import Curl.Internal.Types.Auth qualified as Auth
import Curl.Internal.Types.Cookie
import Curl.Internal.Types.HTTP
import Curl.Internal.URL hiding (origin)
import Curl.Internal.URL qualified as URL
import Curl.Low.Info
import Curl.Low.Info qualified as C
import Curl.Low.Marshal qualified as M
import Data.ByteString qualified as BS
import Data.IORef (IORef, readIORef)
import Data.Maybe (fromMaybe, isJust)
import Data.Text.Encoding qualified as Text
import Data.Time (NominalDiffTime, UTCTime)
import Data.Time.Clock.POSIX (posixSecondsToUTCTime)
import Foreign

micros :: Maybe Int64 -> NominalDiffTime
micros = maybe 0 (\x -> fromIntegral x / 1_000_000)

amount :: Maybe Int64 -> Word64
amount = maybe 0 (fromIntegral . max 0)

known :: Maybe Int64 -> Maybe Word64
known = \case
  Just x | x >= 0 -> Just (fromIntegral x)
  _ -> Nothing

readCode :: Info Int
readCode = fromMaybe 0 <$> getLong "CURLINFO_RESPONSE_CODE"

readReplyCode :: forall p. IsProtocol p => Info (ReplyCode p)
readReplyCode = toReplyCode @p <$> readCode

readProgress :: Info Progress
readProgress =
  Progress
    <$> (amount <$> getOff "CURLINFO_SIZE_DOWNLOAD_T")
    <*> (known <$> getOff "CURLINFO_CONTENT_LENGTH_DOWNLOAD_T")
    <*> (amount <$> getOff "CURLINFO_SIZE_UPLOAD_T")
    <*> (known <$> getOff "CURLINFO_CONTENT_LENGTH_UPLOAD_T")

readInfo :: Info TransferInfo
readInfo = do
  timings <- readTimings
  sizes <- readSizes
  connection <- readConnectionInfo
  redirects <- readRedirectInfo
  tls <- readTLSInfo
  fileTime <- readFileTime
  pure TransferInfo{..}

readTimings :: Info Timings
readTimings = do
  nameLookup <- micros <$> getOff "CURLINFO_NAMELOOKUP_TIME_T"
  connect <- micros <$> getOff "CURLINFO_CONNECT_TIME_T"
  tlsHandshake <- micros <$> getOff "CURLINFO_APPCONNECT_TIME_T"
  preTransfer <- micros <$> getOff "CURLINFO_PRETRANSFER_TIME_T"
  postTransfer <- micros <$> getOff "CURLINFO_POSTTRANSFER_TIME_T"
  firstByte <- micros <$> getOff "CURLINFO_STARTTRANSFER_TIME_T"
  total <- micros <$> getOff "CURLINFO_TOTAL_TIME_T"
  redirect <- micros <$> getOff "CURLINFO_REDIRECT_TIME_T"
  queue <- micros <$> getOff "CURLINFO_QUEUE_TIME_T"
  pure Timings{..}

readSizes :: Info Sizes
readSizes = do
  progress <- readProgress
  downloadSpeed <- amount <$> getOff "CURLINFO_SPEED_DOWNLOAD_T"
  uploadSpeed <- amount <$> getOff "CURLINFO_SPEED_UPLOAD_T"
  headerSize <- maybe 0 fromIntegral <$> getLong "CURLINFO_HEADER_SIZE"
  requestSize <- maybe 0 fromIntegral <$> getLong "CURLINFO_REQUEST_SIZE"
  pure Sizes{..}

readConnectionInfo :: Info ConnectionInfo
readConnectionInfo = do
  primaryAddress <- getString "CURLINFO_PRIMARY_IP"
  primaryPort <- getLong "CURLINFO_PRIMARY_PORT"
  localAddress <- getString "CURLINFO_LOCAL_IP"
  localPort <- getLong "CURLINFO_LOCAL_PORT"
  connectionId <- getOff "CURLINFO_CONN_ID"
  transferId <- getOff "CURLINFO_XFER_ID"
  connects <- fromMaybe 0 <$> getLong "CURLINFO_NUM_CONNECTS"
  usedProxy <- (== Just 1) <$> getLong "CURLINFO_USED_PROXY"
  scheme <- getString "CURLINFO_SCHEME"
  pure ConnectionInfo{..}

readRedirectInfo :: Info RedirectInfo
readRedirectInfo = do
  count <- fromMaybe 0 <$> getLong "CURLINFO_REDIRECT_COUNT"
  effectiveURL <- getString "CURLINFO_EFFECTIVE_URL"
  effectiveMethod <- getString "CURLINFO_EFFECTIVE_METHOD"
  nextURL <- getString "CURLINFO_REDIRECT_URL"
  pure RedirectInfo{..}

readTLSInfo :: Info TLSInfo
readTLSInfo = do
  verifyResult <- fromMaybe 0 <$> getLong "CURLINFO_SSL_VERIFYRESULT"
  proxyVerifyResult <- fromMaybe 0 <$> getLong "CURLINFO_PROXY_SSL_VERIFYRESULT"
  certificates <- readCertificates
  earlyDataSent <- fromMaybe 0 <$> getOff "CURLINFO_EARLYDATA_SENT_T"
  pure TLSInfo{..}

readFileTime :: Info (Maybe UTCTime)
readFileTime =
  -- curl reports a date that it cannot parse as 0.
  fmap (posixSecondsToUTCTime . fromIntegral) . mfilter (> 0) <$> getOff "CURLINFO_FILETIME_T"

-- | Request -1 is the last response of the chain.
readHeaders :: Word32 -> Int -> Info Headers
readHeaders origin request = fromHeaderList . map (\(n, v) -> (headerName n, v)) <$> getHeaders origin request

data MetaContext = MetaContext
  { url :: URL
  , statuses :: IORef [Int]
  -- ^ Newest first.
  , interleaved :: IO (Maybe (Word8, BS.ByteString))
  }

readCookies :: Info Jar
readCookies = parseNetscapeLines <$> getSlist "CURLINFO_COOKIELIST"

-- | Only HTTP's trailers arrive after the body starts.
refreshMeta :: SProtocol p -> Meta p -> Info (Meta p)
refreshMeta sp m = case sp of
  SHTTP -> do
    let HTTP.Meta{..} = m
    t <- readHeaders (fromIntegral C.cURLH_TRAILER) (-1)
    pure HTTP.Meta{trailers = t, ..}
  _ -> pure m

readMeta :: SProtocol p -> MetaContext -> Info (Meta p)
readMeta sp ctx = case sp of
  SHTTP -> readHTTPMeta ctx
  SWS -> liftIO (fail "Curl.Internal.Info: a WebSocket's meta is its connection")
  SFTP_ -> FTP.Meta <$> getString "CURLINFO_FTP_ENTRY_PATH"
  SRTSP -> readRTSPMeta ctx
  SSFTP -> pure ()
  SSCP -> pure ()
  SSMTP -> pure ()
  SIMAP -> pure ()
  SPOP3 -> pure ()
  SMQTT -> pure ()
  STFTP -> pure ()
  STelnet -> pure ()
  SDict -> pure ()
  SSMB -> pure ()
  SLDAP -> pure ()
  SGopher -> pure ()
  SFile -> pure ()

readRTSPMeta :: MetaContext -> Info RTSP.Meta
readRTSPMeta ctx = do
  sessionId <- getString "CURLINFO_RTSP_SESSION_ID"
  clientCSeq <- fromMaybe 0 <$> getLong "CURLINFO_RTSP_CLIENT_CSEQ"
  serverCSeq <- fromMaybe 0 <$> getLong "CURLINFO_RTSP_SERVER_CSEQ"
  receivedCSeq <- fromMaybe 0 <$> getLong "CURLINFO_RTSP_CSEQ_RECV"
  let interleaved = ctx.interleaved
  pure RTSP.Meta{..}

readHTTPMeta :: MetaContext -> Info HTTP.Meta
readHTTPMeta ctx = do
  version <- versionOf <$> getLong "CURLINFO_HTTP_VERSION"
  headers <- readHeaders (fromIntegral C.cURLH_HEADER) (-1)
  trailers <- readHeaders (fromIntegral C.cURLH_TRAILER) (-1)
  -- Without the header, curl reports 0. It also keeps the value of an earlier
  -- response.
  retryAfter <-
    if isJust (lookupHeader "retry-after" headers)
      then fmap fromIntegral . known <$> getOff "CURLINFO_RETRY_AFTER"
      else pure Nothing
  unmet <- (== Just 1) <$> getLong "CURLINFO_CONDITION_UNMET"
  auth <- readAuthInfo
  proxyConnectCode <-
    (\c -> if c == Just 0 then Nothing else c) <$> getLong "CURLINFO_HTTP_CONNECTCODE"
  referer <- getString "CURLINFO_REFERER"
  cookies <- readCookies
  redirects <- readHops ctx
  pure HTTP.Meta{..}
 where
  versionOf v = v >>= \n -> lookup (fromIntegral n) versions
  versions =
    [ (M.cURL_HTTP_VERSION_1_0, HTTP1_0)
    , (M.cURL_HTTP_VERSION_1_1, HTTP1_1)
    , (M.cURL_HTTP_VERSION_2_0, HTTP2)
    , (M.cURL_HTTP_VERSION_3, HTTP3)
    ]

readAuthInfo :: Info Auth.Info
readAuthInfo = do
  offered <- methodsOf <$> getLong "CURLINFO_HTTPAUTH_AVAIL"
  used <- methodsOf <$> getLong "CURLINFO_HTTPAUTH_USED"
  proxyOffered <- methodsOf <$> getLong "CURLINFO_PROXYAUTH_AVAIL"
  proxyUsed <- methodsOf <$> getLong "CURLINFO_PROXYAUTH_USED"
  pure Auth.Info{..}
 where
  methodsOf = \case
    Nothing -> []
    Just bits -> [m | m <- Auth.single, fromIntegral bits .&. snd (Auth.flag m) /= 0]

readHops :: MetaContext -> Info [Hop]
readHops ctx = do
  -- A 1xx response belongs to the request it answers.
  codes <- filter (>= 200) . reverse <$> liftIO (readIORef ctx.statuses)
  let earlier = zip [0 ..] (take (length codes - 1) codes)
  hops <- forM earlier $ \(i, code) -> do
    hs <- readHeaders (fromIntegral C.cURLH_HEADER) i
    pure (code, hs)
  pure (go ctx.url hops)
 where
  go _ [] = []
  go u ((code, hs) : rest) =
    let next = fromMaybe u (lookupHeader "location" hs >>= \l -> URL.relative (Text.decodeUtf8Lenient l) u)
     in Hop{url = u, status = Status code, headers = hs} : go next rest

readCertificates :: Info [Certificate]
readCertificates = map (Certificate . map field) <$> getCertificates
 where
  field l =
    let (k, v) = BS.break (== 58) l in (Text.decodeUtf8Lenient k, Text.decodeUtf8Lenient (BS.drop 1 v))
