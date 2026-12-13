-- | Building a @curl_mime@ tree, part by part.
module Curl.Low.MIME
  ( MIME
  , Part
  , mimeIn
  , newMIME
  , freeMIME
  , addPart
  , setName
  , setData
  , setFileData
  , setDataCallback
  , setFilename
  , setType
  , setEncoder
  , setHeaders
  , attachSubparts
  ) where

import Binding.Combinators.Marshaller qualified as BC
import Binding.Combinators.Marshaller.Utils (unsafeByteStringLenIn)
import Control.Exception (mask_, onException)
import Curl.Low.Error
import Curl.Low.Handle (Handle (..), MIME (..), Part (..))
import Curl.Low.Internal.Combinators (cStringIn, runMarshal, textIn)
import Curl.Low.Marshal hiding (textIn)
import Curl.Low.Once
import Data.ByteString (ByteString)
import Data.Int (Int64)
import Data.Text (Text)
import Foreign (Ptr, nullFunPtr, nullPtr)
import Foreign.C (CChar)
import Generated.Curl.Curl qualified as C
import Generated.Curl.Curl.Unsafe qualified as Unsafe
import System.OsPath (OsPath)

-- | Free the tree with 'freeMIME' once no handle sends it.
mimeIn :: OptionMarshal MIME (Ptr C.Curl_mime)
mimeIn _ = BC.scalar (.ptr)

-- | Any handle may send the tree.
newMIME :: Handle -> IO MIME
newMIME (Handle h) = do
  m <-
    checkNonNull C.CURLE_OUT_OF_MEMORY "curl_mime_init" (Unsafe.curl_mime_init h)
  MIME m <$> newOnce

-- | Also frees the trees inside. Freeing twice, or freeing an attached tree,
-- does nothing.
freeMIME :: MIME -> IO ()
freeMIME m = once m.released (Unsafe.curl_mime_free m.ptr)

addPart :: MIME -> IO Part
addPart m =
  Part
    <$> checkNonNull C.CURLE_OUT_OF_MEMORY "curl_mime_addpart" (Unsafe.curl_mime_addpart m.ptr)

setName :: Part -> Text -> IO ()
setName (Part p) t = text "curl_mime_name" (Unsafe.curl_mime_name p) t

-- | curl copies the bytes, NUL bytes included.
setData :: Part -> ByteString -> IO ()
setData (Part p) b = runMarshal unsafeByteStringLenIn b (Unsafe.curl_mime_data p) >>= checkCode "curl_mime_data"

-- | curl reads the file during the transfer. The file's name becomes the part's
-- filename.
setFileData :: Part -> OsPath -> IO ()
setFileData (Part p) f =
  refuseInvalid (runMarshal cStringIn (pathBytes f) (Unsafe.curl_mime_filedata p))
    >>= checkCode "curl_mime_filedata"

-- | Without a seek callback, a resend after a redirect or an authentication
-- round fails with @CURLE_SEND_FAIL_REWIND@.
setDataCallback
  :: Arena -> Part -> Maybe Int64 -> C.Curl_read_callback_Aux -> Maybe C.Curl_seek_callback_Aux -> IO ()
setDataCallback arena (Part p) size cb seek = refuseInvalid $ do
  seekFn <-
    maybe
      (pure (C.Curl_seek_callback nullFunPtr))
      (\s -> runMarshal (callbackIn C.Curl_seek_callback arena) s pure)
      seek
  runMarshal
    (callbackIn C.Curl_read_callback arena)
    cb
    (\fn -> Unsafe.curl_mime_data_cb p len fn seekFn noFree nullPtr)
    >>= checkCode "curl_mime_data_cb"
 where
  len = C.Curl_off_t (maybe (-1) fromIntegral size)
  noFree = C.Curl_free_callback nullFunPtr

-- | No file needs to exist under that name.
setFilename :: Part -> Text -> IO ()
setFilename (Part p) t = text "curl_mime_filename" (Unsafe.curl_mime_filename p) t

setType :: Part -> Text -> IO ()
setType (Part p) t = text "curl_mime_type" (Unsafe.curl_mime_type p) t

-- | The transfer encoding of the part, such as @base64@.
setEncoder :: Part -> Text -> IO ()
setEncoder (Part p) t = text "curl_mime_encoder" (Unsafe.curl_mime_encoder p) t

setHeaders :: Part -> [ByteString] -> IO ()
setHeaders (Part p) hs = do
  list <- appendSlist nullPtr hs
  (Unsafe.curl_mime_headers p list 1 >>= checkCode "curl_mime_headers")
    `onException` Unsafe.curl_slist_free_all list

-- | The part then frees the tree.
attachSubparts :: Part -> MIME -> IO ()
attachSubparts (Part p) m = mask_ $ do
  (Unsafe.curl_mime_subparts p m.ptr >>= checkCode "curl_mime_subparts") `onException` freeMIME m
  once m.released (pure ())

text :: Text -> (PtrConst CChar -> IO C.CURLcode) -> Text -> IO ()
text name f t = refuseInvalid (runMarshal textIn t f) >>= checkCode name
