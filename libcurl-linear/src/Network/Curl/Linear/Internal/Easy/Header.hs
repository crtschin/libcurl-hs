module Network.Curl.Linear.Internal.Easy.Header where

import Control.Functor.Linear qualified as L
import Data.Map.Strict qualified as M
import Data.Text (Text)
import Data.Text qualified as T
import Foreign
import Foreign.C (peekCString)
import Generated.Curl.Curl qualified as C
import Generated.Curl.Curl.Safe qualified as Safe
import Network.Curl.Linear.Internal.Types
import Prelude.Linear as L
import Streaming.Linear qualified as Linear
import Streaming.Prelude.Linear qualified as Linear
import System.IO.Linear qualified as Linear
import Unsafe.Linear qualified as Unsafe
import Prelude qualified as N

curlGetLastHeaders :: CurlEasy %1 -> Linear.IO (CurlEasy, CurlHeaders)
curlGetLastHeaders = Unsafe.toLinear helper
 where
  helper :: CurlEasy -> Linear.IO (CurlEasy, CurlHeaders)
  helper h = L.do
    let
      addHeader :: CurlHeaders %1 -> (Text, Text) -> Linear.IO CurlHeaders
      addHeader = Unsafe.toLinear $ \hs (hn, hv) -> case hs of
        CurlHeaders hs' -> L.pure $ CurlHeaders $ M.insert hn hv hs'
    (headers, handle) <- Linear.foldM addHeader (L.pure (CurlHeaders N.mempty)) L.pure $ headerStream h
    L.pure (handle, headers)

getLastHeadersIO :: CurlEasy -> IO CurlHeaders
getLastHeadersIO (CurlEasy h _) = do
  let
    loop prevPtr acc = do
      nextPtr <-
        Safe.curl_easy_nextheader
          h
          (fromIntegral C.cURLH_HEADER)
          (-1)
          prevPtr
      if nextPtr N.== nullPtr
        then N.return acc
        else do
          curlHeader <- peek nextPtr
          curlHeaderName <- T.pack N.<$> peekCString (C.curl_header_name curlHeader)
          curlHeaderValue <- T.pack N.<$> peekCString (C.curl_header_value curlHeader)
          loop nextPtr (M.insert curlHeaderName curlHeaderValue acc)
  CurlHeaders N.<$> loop nullPtr M.empty

getHeader :: (CurlEasy, Ptr C.Curl_header) %1 -> Linear.IO (CurlEasy, Maybe (Ur (Text, Text), Ptr C.Curl_header))
getHeader = Unsafe.toLinear $ \(h, prevPtr) -> Linear.fromSystemIO $ do
  headerPtr <-
    Safe.curl_easy_nextheader
      h.easyHandle
      (fromIntegral C.cURLH_HEADER)
      (-1)
      prevPtr
  if headerPtr N.== nullPtr
    then N.pure (h, Nothing)
    else do
      curlHeader <- peek headerPtr
      curlHeaderName <- T.pack N.<$> peekCString (C.curl_header_name curlHeader)
      curlHeaderValue <- T.pack N.<$> peekCString (C.curl_header_value curlHeader)
      N.pure (h, Just (Ur (curlHeaderName, curlHeaderValue), headerPtr))

headerStream :: CurlEasy %1 -> Linear.Stream (Linear.Of (Text, Text)) Linear.IO CurlEasy
headerStream = Linear.unfold (\s -> runState s) . (,nullPtr)
 where
   runState :: (CurlEasy, Ptr C.Curl_header) %1 -> Linear.IO (Either CurlEasy (Linear.Of (Text, Text) (CurlEasy, Ptr C.Curl_header)))
   runState = Unsafe.toLinear $ \s -> L.do
     (h, res) <- getHeader s
     case res of
       Nothing -> L.pure $ Left h
       Just (Ur val, nextPtr) -> L.pure $ Right (val Linear.:> (h, nextPtr))
