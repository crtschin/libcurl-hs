-- | curl's callbacks as typed Haskell functions.
--
-- A callback's exception cannot unwind through curl. It goes to the 'Failed'
-- handler, and curl gets a fixed result.
--
-- Each call of a callback runs in a new unmasked Haskell thread, on the OS
-- thread that runs curl.
module Curl.Low.Callback
  ( -- * Results
    Flow (..)
  , Verdict (..)
  , Seek (..)
  , Failed
  , recording
  , Buffer (..)
  , fillBuffer

    -- * Rethrowing once curl returns
  , Deferred
  , newDeferred
  , recordDeferred
  , rethrowDeferred
  , withDeferred

    -- * Callbacks
  , writeCallback
  , readCallback
  , seekCallback
  , progressCallback
  , trailerCallback
  , debugCallback

    -- * SSH host keys
  , HostKey (..)
  , KnownHostMatch (..)
  , hostKeyCallback
  , Endpoints (..)
  , prereqCallback
  , resolverStartCallback
  , SocketPurpose (..)
  , SocketAddress (..)
  , openSocketCallback
  , SocketOption (..)
  , sockoptCallback
  , closeSocketCallback
  , sslCtxCallback
  , Interest (..)
  , socketCallback
  , timerCallback
  , PushVerdict (..)
  , pushCallback
  , Notification (..)
  , notifyCallback
  , M.Curl_socket_callback (..)
  , M.Curl_multi_timer_callback (..)
  , M.Curl_push_callback (..)
  , M.Curl_notify_callback (..)
  , C.Curl_prereq_callback (..)
  , C.Curl_resolver_start_callback (..)
  , C.Curl_opensocket_callback (..)
  , C.Curl_sockopt_callback (..)
  , C.Curl_closesocket_callback (..)
  , C.Curl_ssl_ctx_callback (..)

    -- * From the bindings
  , C.Curl_write_callback (..)
  , C.Curl_read_callback (..)
  , C.Curl_seek_callback (..)
  , C.Curl_xferinfo_callback (..)
  , C.Curl_trailer_callback (..)
  , C.Curl_debug_callback (..)
  , C.Curl_sshkeycallback (..)
  , C.Curl_infotype
  , pattern C.CURLINFO_TEXT
  , pattern C.CURLINFO_HEADER_IN
  , pattern C.CURLINFO_HEADER_OUT
  , pattern C.CURLINFO_DATA_IN
  , pattern C.CURLINFO_DATA_OUT
  , pattern C.CURLINFO_SSL_DATA_IN
  , pattern C.CURLINFO_SSL_DATA_OUT
  ) where

import Binding.Combinators (inputN, resultPure, toHighLevel)
import Binding.Combinators.Internal.Spec (ToHighLevel)
import Binding.Combinators.Marshaller (Marshal, scalar)
import Control.Exception (SomeException, catch)
import Control.Monad (forM)
import Curl.Low.Handle (Handle (..))
import Curl.Low.Internal.Combinators
  ( Buffer (..)
  , Deferred
  , Guard
  , cStringLenFrom
  , fillBuffer
  , guardingWith
  , ignore
  , inputFrom2
  , inputFrom3
  , newDeferred
  , nonNull
  , readConst
  , recordDeferred
  , rethrowDeferred
  , scalarIO
  , withDeferred
  )
import Data.ByteString (ByteString)
import Data.ByteString qualified as BS
import Data.Int (Int64)
import Data.Maybe (catMaybes)
import Data.Proxy (Proxy (..))
import Data.Text (Text)
import Data.Text.Encoding qualified as Text
import Foreign (Ptr, castPtr)
import Foreign.C (CChar, CStringLen)
import Foreign.Storable qualified as Storable
import Generated.Curl.Curl qualified as C
import Generated.Curl.Multi qualified as M
import Generated.Curl.Multi.Unsafe qualified as Unsafe
import HsBindgen.Runtime.HasCField qualified as HasCField
import HsBindgen.Runtime.LibC (CSize)
import HsBindgen.Runtime.PtrConst qualified as PtrConst

data Flow a = Go a | Pause | Abort
  deriving stock (Eq, Show)

data Verdict = Continue | Stop
  deriving stock (Eq, Show)

-- | 'CantSeek' lets curl reach the offset another way, such as by reading past
-- the data.
data Seek = Seeked | CantSeek | SeekFailed
  deriving stock (Eq, Show)

-- | Receives a callback's exception, inside curl's call. An exception that it
-- throws is dropped.
type Failed = SomeException -> IO ()

-- | Passes the callback's exception to the 'Failed', and returns the given
-- result to curl.
recording :: Guard hi c => Failed -> c -> ToHighLevel os lo hi -> ToHighLevel os lo hi
recording failed onError =
  guardingWith (\e -> onError <$ (failed e `catch` \(_ :: SomeException) -> pure ()))

-- Not copied, so a callback that pauses wastes no copy.
chunk :: Marshal (Ptr CChar, CSize, CSize) (CStringLen -> lo') lo'
chunk = scalar $ \(p, size, n) -> (p, fromIntegral (size * n))

room :: Marshal (Ptr CChar, CSize, CSize) (Buffer -> lo') lo'
room = scalar $ \(p, size, n) -> Buffer p (fromIntegral (size * n))

-- | The bytes are valid only during the call. As @CURLOPT_HEADERFUNCTION@, it
-- gets one header line per call, with its CRLF.
writeCallback :: Failed -> (CStringLen -> IO (Flow ())) -> C.Curl_write_callback_Aux
writeCallback failed f =
  C.Curl_write_callback_Aux
    $ toHighLevel (\c -> (,) (snd c) <$> f c)
    $ recording failed 0
      . inputFrom3 chunk
      . ignore
    $ resultPure encode
 where
  -- curl treats any count other than the chunk's length as a failure.
  encode = \case
    (n, Go ()) -> fromIntegral n
    (_, Pause) -> fromIntegral C.cURL_WRITEFUNC_PAUSE
    (_, Abort) -> 0

-- | Fills the buffer with up to its size in bytes. @Go 0@ ends the upload.
readCallback :: Failed -> (Buffer -> IO (Flow Int)) -> C.Curl_read_callback_Aux
readCallback failed f =
  C.Curl_read_callback_Aux
    $ toHighLevel f
    $ recording failed abort
      . inputFrom3 room
      . ignore
    $ resultPure encode
 where
  abort = fromIntegral C.cURL_READFUNC_ABORT
  encode = \case
    Go n -> fromIntegral n
    Pause -> fromIntegral C.cURL_READFUNC_PAUSE
    Abort -> abort

-- | Seeks the upload to the offset. The origin is @SEEK_SET@, @SEEK_CUR@ or
-- @SEEK_END@.
seekCallback :: Failed -> (Int64 -> Int -> IO Seek) -> C.Curl_seek_callback_Aux
seekCallback failed f =
  C.Curl_seek_callback_Aux
    $ toHighLevel f
    $ recording failed seekFailed
      . ignore
      . inputN (scalar (\(C.Curl_off_t o) -> fromIntegral o))
      . inputN (scalar fromIntegral)
    $ resultPure encode
 where
  seekFailed = fromIntegral C.cURL_SEEKFUNC_FAIL
  encode = \case
    Seeked -> fromIntegral C.cURL_SEEKFUNC_OK
    CantSeek -> fromIntegral C.cURL_SEEKFUNC_CANTSEEK
    SeekFailed -> seekFailed

-- | The arguments are the download total and progress, then the upload total
-- and progress.
progressCallback
  :: Failed -> (Int64 -> Int64 -> Int64 -> Int64 -> IO Verdict) -> C.Curl_xferinfo_callback_Aux
progressCallback failed f =
  C.Curl_xferinfo_callback_Aux
    $ toHighLevel f
    $ recording failed 1
      . ignore
      . inputN count
      . inputN count
      . inputN count
      . inputN count
    $ resultPure verdict
 where
  count = scalar (\(C.Curl_off_t o) -> fromIntegral o)
  verdict = \case
    Continue -> 0
    Stop -> 1

-- | The callback sets the trailers' list through the pointer.
trailerCallback :: Failed -> (Ptr (Ptr C.Curl_slist) -> IO Verdict) -> C.Curl_trailer_callback_Aux
trailerCallback failed f =
  C.Curl_trailer_callback_Aux
    $ toHighLevel f
    $ recording failed abort
      . inputN (scalar id)
      . ignore
    $ resultPure verdict
 where
  abort = C.cURL_TRAILERFUNC_ABORT
  verdict = \case
    Continue -> C.cURL_TRAILERFUNC_OK
    Stop -> abort

debugCallback
  :: Failed -> (Handle -> C.Curl_infotype -> CStringLen -> IO ()) -> C.Curl_debug_callback_Aux
debugCallback failed f =
  C.Curl_debug_callback_Aux
    $ toHighLevel f
    $ recording failed 0
      . inputN (scalar Handle)
      . inputN (scalar id)
      . inputFrom2 cStringLenFrom
      . ignore
    $ resultPure (const 0)

-- | The key that an SSH server showed, base64 encoded.
newtype HostKey = HostKey ByteString
  deriving stock (Eq, Show)

data KnownHostMatch = Match | Mismatch | Missing
  deriving stock (Eq, Show)

hostKeyCallback :: Failed -> (HostKey -> KnownHostMatch -> IO Bool) -> C.Curl_sshkeycallback_Aux
hostKeyCallback failed f =
  C.Curl_sshkeycallback_Aux
    $ toHighLevel f
    $ recording failed (status C.CURLKHSTAT_REJECT)
      . ignore
      . ignore
      . inputN (scalarIO hostKeyOf)
      . inputN (scalar matchOf)
      . ignore
    $ resultPure (\ok -> status (if ok then C.CURLKHSTAT_FINE else C.CURLKHSTAT_REJECT))
 where
  status = fromIntegral . C.unwrapCurl_khstat
  hostKeyOf found = do
    k <- PtrConst.peek found
    HostKey
      <$> if k.curl_khkey_len == 0
        then readConst BS.packCString k.curl_khkey_key
        else readConst (\p -> BS.packCStringLen (p, fromIntegral k.curl_khkey_len)) k.curl_khkey_key
  matchOf = \case
    C.CURLKHMATCH_OK -> Match
    C.CURLKHMATCH_MISMATCH -> Mismatch
    _ -> Missing

data Endpoints = Endpoints {remoteIp :: Text, remotePort :: Int, localIp :: Text, localPort :: Int}
  deriving stock (Eq, Show)

-- | Runs after the connection is made and before the request is sent. It also
-- runs on a reused connection.
prereqCallback :: Failed -> (Endpoints -> IO Verdict) -> C.Curl_prereq_callback_Aux
prereqCallback failed f =
  C.Curl_prereq_callback_Aux
    $ toHighLevel (\rip lip rport lport -> f (Endpoints rip rport lip lport))
    $ recording failed C.cURL_PREREQFUNC_ABORT
      . ignore
      . inputN text
      . inputN text
      . inputN (scalar fromIntegral)
      . inputN (scalar fromIntegral)
    $ resultPure verdict
 where
  text = scalarIO (fmap Text.decodeUtf8Lenient . BS.packCString)
  verdict = \case
    Continue -> C.cURL_PREREQFUNC_OK
    Stop -> C.cURL_PREREQFUNC_ABORT

resolverStartCallback :: Failed -> IO Verdict -> C.Curl_resolver_start_callback_Aux
resolverStartCallback failed f =
  C.Curl_resolver_start_callback_Aux
    $ toHighLevel f
    $ recording failed 1
      . ignore
      . ignore
      . ignore
    $ resultPure (\case Continue -> 0; Stop -> 1)

-- | 'Accepting' is a socket that accepts the server's connection, as FTP does
-- in active mode.
data SocketPurpose = ToServer | Accepting
  deriving stock (Eq, Show)

-- | @address@ is the bytes of a @struct sockaddr@.
data SocketAddress = SocketAddress {family :: Int, socketType :: Int, protocol :: Int, address :: ByteString}
  deriving stock (Eq, Show)

purposeOf :: C.Curlsocktype -> SocketPurpose
purposeOf = \case
  C.CURLSOCKTYPE_ACCEPT -> Accepting
  _ -> ToServer

-- | curl owns the socket that the callback opens. 'Nothing' fails the
-- connection.
openSocketCallback
  :: Failed -> (SocketPurpose -> SocketAddress -> IO (Maybe Int)) -> C.Curl_opensocket_callback_Aux
openSocketCallback failed f =
  C.Curl_opensocket_callback_Aux
    $ toHighLevel f
    $ recording failed bad
      . ignore
      . inputN (scalar purposeOf)
      . inputN (scalarIO addressOf)
    $ resultPure (maybe bad (C.Curl_socket_t . fromIntegral))
 where
  bad = C.Curl_socket_t C.cURL_SOCKET_BAD
  addressOf p = do
    a <- Storable.peek p
    bytes <-
      BS.packCStringLen
        (castPtr (HasCField.fromPtr (Proxy @"curl_sockaddr_addr") p), fromIntegral a.curl_sockaddr_addrlen)
    pure
      SocketAddress
        { family = fromIntegral a.curl_sockaddr_family
        , socketType = fromIntegral a.curl_sockaddr_socktype
        , protocol = fromIntegral a.curl_sockaddr_protocol
        , address = bytes
        }

data SocketOption = SocketReady | SocketConnected | SocketFailed
  deriving stock (Eq, Show)

-- | Runs on a socket that curl opened, before it connects.
-- 'SocketConnected' tells curl that the socket is already connected.
sockoptCallback
  :: Failed -> (Int -> SocketPurpose -> IO SocketOption) -> C.Curl_sockopt_callback_Aux
sockoptCallback failed f =
  C.Curl_sockopt_callback_Aux
    $ toHighLevel f
    $ recording failed C.cURL_SOCKOPT_ERROR
      . ignore
      . inputN (scalar (\(C.Curl_socket_t s) -> fromIntegral s))
      . inputN (scalar purposeOf)
    $ resultPure
      ( \case
          SocketReady -> C.cURL_SOCKOPT_OK
          SocketConnected -> C.cURL_SOCKOPT_ALREADY_CONNECTED
          SocketFailed -> C.cURL_SOCKOPT_ERROR
      )

-- | curl calls it for pooled connections after the transfer ends. Its 'FunPtr'
-- must live as long as the connection pool.
closeSocketCallback :: Failed -> (Int -> IO Bool) -> C.Curl_closesocket_callback_Aux
closeSocketCallback failed f =
  C.Curl_closesocket_callback_Aux
    $ toHighLevel f
    $ recording failed 1
      . ignore
      . inputN (scalar (\(C.Curl_socket_t s) -> fromIntegral s))
    $ resultPure (\ok -> if ok then 0 else 1)

-- | Receives the TLS library's context, such as an OpenSSL @SSL_CTX@, before
-- the handshake. Only some TLS backends call it.
sslCtxCallback :: Failed -> (Handle -> Ptr () -> IO Verdict) -> C.Curl_ssl_ctx_callback_Aux
sslCtxCallback failed f =
  C.Curl_ssl_ctx_callback_Aux
    $ toHighLevel f
    $ recording failed C.CURLE_ABORTED_BY_CALLBACK
      . inputN (scalar Handle)
      . inputN (scalar castPtr)
      . ignore
    $ resultPure (\case Continue -> C.CURLE_OK; Stop -> C.CURLE_ABORTED_BY_CALLBACK)

data Interest = WatchIn | WatchOut | WatchBoth | Unwatch
  deriving stock (Eq, Show)

-- | Runs inside the multi handle's calls, @curl_multi_cleanup@ included. It
-- must not call curl.
socketCallback :: Failed -> (Handle -> Int -> Interest -> IO ()) -> M.Curl_socket_callback_Aux
socketCallback failed f =
  M.Curl_socket_callback_Aux
    $ toHighLevel f
    $ recording failed (-1)
      . inputN (scalar Handle)
      . inputN (scalar (\(C.Curl_socket_t s) -> fromIntegral s))
      . inputN (scalar interestOf)
      . ignore
      . ignore
    $ resultPure (const 0)
 where
  interestOf w
    | w == M.cURL_POLL_IN = WatchIn
    | w == M.cURL_POLL_OUT = WatchOut
    | w == M.cURL_POLL_INOUT = WatchBoth
    | otherwise = Unwatch

-- | When to call 'Curl.Low.Multi.socketAction' with no socket next, in
-- milliseconds. 'Nothing' cancels the timer.
timerCallback :: Failed -> (Maybe Int -> IO ()) -> M.Curl_multi_timer_callback_Aux
timerCallback failed f =
  M.Curl_multi_timer_callback_Aux
    $ toHighLevel f
    $ recording failed (-1)
      . ignore
      . inputN (scalar (\ms -> if ms < 0 then Nothing else Just (fromIntegral ms)))
      . ignore
    $ resultPure (const 0)

-- | 'FailParent' also fails the transfer that the push came on.
data PushVerdict = Accept | Deny | FailParent
  deriving stock (Eq, Show)

-- | The first handle is the parent transfer. On 'Accept', the caller owns the
-- pushed handle. Adopt it with 'Curl.Low.Easy.adoptCopy' as the callback's
-- last step, because on any other result curl keeps it.
pushCallback
  :: Failed -> (Handle -> Handle -> [ByteString] -> IO PushVerdict) -> M.Curl_push_callback_Aux
pushCallback failed f =
  M.Curl_push_callback_Aux
    $ toHighLevel f
    $ recording failed M.cURL_PUSH_ERROROUT
      . inputN (scalar Handle)
      . inputN (scalar Handle)
      . inputFrom2 (scalarIO headersOf)
      . ignore
    $ resultPure
      ( \case
          Accept -> M.cURL_PUSH_OK
          Deny -> M.cURL_PUSH_DENY
          FailParent -> M.cURL_PUSH_ERROROUT
      )
 where
  headersOf (n, hs) =
    catMaybes
      <$> forM
        (take (fromIntegral n) [0 ..])
        (\i -> Unsafe.curl_pushheader_bynum hs i >>= nonNull BS.packCString)

data Notification
  = -- | 'Curl.Low.Multi.finished' has transfers to report again.
    InfoRead
  | EasyDone
  deriving stock (Bounded, Enum, Eq, Show)

-- | The transfer can be one of curl's own. The callback must not run transfers
-- or clean up the multi handle.
notifyCallback :: Failed -> (Notification -> Handle -> IO ()) -> M.Curl_notify_callback_Aux
notifyCallback failed f =
  M.Curl_notify_callback_Aux
    $ toHighLevel (\n h -> mapM_ (`f` h) n)
    $ recording failed ()
      . ignore
      . inputN (scalar notificationOf)
      . inputN (scalar Handle)
      . ignore
    $ resultPure id
 where
  notificationOf n
    | n == fromIntegral M.cURLMNOTIFY_INFO_READ = Just InfoRead
    | n == fromIntegral M.cURLMNOTIFY_EASY_DONE = Just EasyDone
    | otherwise = Nothing
