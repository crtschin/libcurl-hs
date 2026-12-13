-- | curl's WebSocket API.
module Curl.Low.WebSocket
  ( FrameMeta (..)
  , frameMeta
  , startFrame
  , sendFrame
  , recvFrame

    -- * From the bindings
  , W.cURLWS_BINARY
  , W.cURLWS_CLOSE
  , W.cURLWS_CONT
  , W.cURLWS_NOAUTOPONG
  , W.cURLWS_OFFSET
  , W.cURLWS_PING
  , W.cURLWS_PONG
  , W.cURLWS_RAW_MODE
  , W.cURLWS_TEXT
  ) where

import Curl.Low.Error
import Curl.Low.Handle (Easy, Handle (..), withLive)
import Data.ByteString (ByteString)
import Data.ByteString qualified as BS
import Data.ByteString.Unsafe qualified as BS
import Data.Int (Int64)
import Foreign (alloca, allocaBytes, castPtr, nullPtr, peek, poke)
import Foreign.C (CUInt)
import Generated.Curl.Curl qualified as C
import Generated.Curl.WebSockets qualified as W
import Generated.Curl.WebSockets.Safe qualified as Safe
import Generated.Curl.WebSockets.Unsafe qualified as Unsafe
import HsBindgen.Runtime.PtrConst (PtrConst)
import HsBindgen.Runtime.PtrConst qualified as PtrConst

data FrameMeta = FrameMeta {flags :: CUInt, bytesLeft :: Int64}
  deriving stock (Eq, Show)

-- | The frame of the data in the current write callback. 'Nothing' outside a
-- write callback.
frameMeta :: Handle -> IO (Maybe FrameMeta)
frameMeta (Handle h) = Unsafe.curl_ws_meta h >>= readMeta

-- curl's frame struct is valid only until the next WebSocket call.
readMeta :: PtrConst W.Curl_ws_frame -> IO (Maybe FrameMeta)
readMeta p
  | PtrConst.unsafeToPtr p == nullPtr = pure Nothing
  | otherwise = do
      m <- PtrConst.peek p
      let C.Curl_off_t left = m.curl_ws_frame_bytesleft
      pure (Just FrameMeta{flags = fromIntegral m.curl_ws_frame_flags, bytesLeft = fromIntegral left})

-- | Starts a frame of that many bytes from inside a read callback.
startFrame :: Handle -> CUInt -> Int -> IO ()
startFrame (Handle h) fl len =
  Safe.curl_ws_start_frame h fl (C.Curl_off_t (fromIntegral len))
    >>= checkCode "curl_ws_start_frame"

-- | Can send fewer bytes than given. With @CURLWS_OFFSET@, pass the size of the
-- whole frame on the first piece. Pass 0 on the others.
sendFrame :: Easy -> CUInt -> Int64 -> ByteString -> IO (C.CURLcode, Int)
sendFrame e fl size b = withLive e $ \(Handle h) -> BS.unsafeUseAsCStringLen b $ \(p, len) -> alloca $ \sent -> do
  rc <-
    Safe.curl_ws_send
      h
      (PtrConst.unsafeFromPtr (castPtr p))
      (fromIntegral len)
      sent
      (C.Curl_off_t (fromIntegral size))
      fl
  (rc,) . fromIntegral <$> peek sent

-- | The frame's @bytesLeft@ is the number of its bytes that later calls return.
recvFrame :: Easy -> Int -> IO (C.CURLcode, ByteString, Maybe FrameMeta)
recvFrame e size = withLive e $ \(Handle h) -> allocaBytes size $ \buf -> alloca $ \got -> alloca $ \meta -> do
  poke meta (PtrConst.unsafeFromPtr nullPtr)
  rc <- Safe.curl_ws_recv h (castPtr buf) (fromIntegral size) got meta
  if rc /= C.CURLE_OK
    then pure (rc, BS.empty, Nothing)
    else do
      n <- fromIntegral <$> peek got
      (,,) rc <$> BS.packCStringLen (buf, n) <*> (peek meta >>= readMeta)
