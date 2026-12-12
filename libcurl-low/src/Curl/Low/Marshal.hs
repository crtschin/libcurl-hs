{-# LANGUAGE AllowAmbiguousTypes #-}

-- | Haskell values as the C types of curl's options, and setting one.
module Curl.Low.Marshal
  ( OptionMarshal
  , setOptionIn
  , asIs
  , long
  , offT
  , textIn
  , bytesIn
  , pathIn
  , pathBytes
  , bytesInPlace
  , slistIn
  , appendSlist
  , blobIn
  , callbackIn
  , DefaultFor (..)

    -- * Arenas
  , Arena
  , newArena
  , freeArena
  , withArena
  , retain
  , PtrConst

    -- * From the bindings
  , EasySetOpt
  , C.cURLALTSVC_H1
  , C.cURLALTSVC_H2
  , C.cURLALTSVC_H3
  , C.cURLFOLLOW_ALL
  , C.cURLFOLLOW_FIRSTONLY
  , C.cURLFOLLOW_OBEYCODE
  , C.cURLHEADER_SEPARATE
  , C.cURLSSH_AUTH_AGENT
  , C.cURLSSLOPT_EARLYDATA
  , C.cURLSSLOPT_NATIVE_CA
  , C.cURLSSLOPT_NO_PARTIALCHAIN
  , C.cURLUSESSL_ALL
  , C.cURLUSESSL_CONTROL
  , C.cURLUSESSL_TRY
  , C.cURL_HTTP_VERSION_1_0
  , C.cURL_HTTP_VERSION_1_1
  , C.cURL_HTTP_VERSION_2TLS
  , C.cURL_HTTP_VERSION_2_0
  , C.cURL_HTTP_VERSION_2_PRIOR_KNOWLEDGE
  , C.cURL_HTTP_VERSION_3
  , C.cURL_HTTP_VERSION_3ONLY
  , C.cURL_IPRESOLVE_V4
  , C.cURL_IPRESOLVE_V6
  , C.cURL_IPRESOLVE_WHATEVER
  , C.cURL_NETRC_IGNORED
  , C.cURL_NETRC_OPTIONAL
  , C.cURL_NETRC_REQUIRED
  , C.cURL_REDIR_POST_301
  , C.cURL_REDIR_POST_302
  , C.cURL_REDIR_POST_303
  , C.cURL_RTSPREQ_ANNOUNCE
  , C.cURL_RTSPREQ_DESCRIBE
  , C.cURL_RTSPREQ_GET_PARAMETER
  , C.cURL_RTSPREQ_OPTIONS
  , C.cURL_RTSPREQ_PAUSE
  , C.cURL_RTSPREQ_PLAY
  , C.cURL_RTSPREQ_RECEIVE
  , C.cURL_RTSPREQ_RECORD
  , C.cURL_RTSPREQ_SETUP
  , C.cURL_RTSPREQ_SET_PARAMETER
  , C.cURL_RTSPREQ_TEARDOWN
  , C.cURL_SSLVERSION_MAX_TLSv1_0
  , C.cURL_SSLVERSION_MAX_TLSv1_1
  , C.cURL_SSLVERSION_MAX_TLSv1_2
  , C.cURL_SSLVERSION_MAX_TLSv1_3
  , C.cURL_SSLVERSION_TLSv1_0
  , C.cURL_SSLVERSION_TLSv1_1
  , C.cURL_SSLVERSION_TLSv1_2
  , C.cURL_SSLVERSION_TLSv1_3
  , C.cURL_TIMECOND_IFMODSINCE
  , C.cURL_TIMECOND_IFUNMODSINCE
  ) where

import Binding.Combinators.Marshaller qualified as BC
import Control.Exception (onException, throwIO)
import Curl.Low.Error
import Curl.Low.Handle (Handle (..))
import Curl.Low.Internal.Combinators
  ( Arena
  , cStringIn
  , freeArena
  , funPtrRetained
  , integralIn
  , mapArg
  , newArena
  , retain
  , retained
  , retainedByteStringIn
  , runMarshal
  , withArena
  )
import Curl.Low.Internal.Combinators qualified as Combinators
import Curl.Low.Variadic
import Data.ByteString (ByteString)
import Data.ByteString.Short qualified as SBS
import Data.ByteString.Unsafe qualified as BS
import Data.Int (Int64)
import Data.Kind (Type)
import Data.Text (Text)
import Foreign (FunPtr, Ptr, castPtr, nullPtr, with)
import Foreign.C (CChar, CLong)
import GHC.TypeLits (KnownSymbol)
import Generated.Curl.Curl qualified as C
import Generated.Curl.Curl.Unsafe qualified as Unsafe
import Generated.Curl.Easy qualified as E
import HsBindgen.Runtime.Prelude (ToFunPtr)
import HsBindgen.Runtime.PtrConst (PtrConst)
import System.OsPath (OsPath)
import System.OsString.Internal.Types (OsString (..), PosixString (..))

-- | Converts a Haskell value to the C type of one option. Memory that curl
-- points to lives in the arena.
type OptionMarshal a c = forall lo'. Arena -> BC.Marshal a (c -> lo') lo'

-- | The value lives as long as the arena. Does not check whether the handle
-- was released.
setOptionIn
  :: forall name
  ->forall c a
   . (EasySetOpt name (c -> IO C.CURLcode), KnownSymbol name)
  => OptionMarshal a c
  -> a
  -> Arena
  -> Handle
  -> IO ()
setOptionIn name m a arena (Handle h) =
  namingOption name $
    refuseInvalid (runMarshal (m arena) a (curl_easy_setopt @name h))
      >>= checkCode "curl_easy_setopt"

asIs :: OptionMarshal c c
asIs _ = BC.scalar id

-- | Refuses an integer that does not fit a long.
long :: Integral a => OptionMarshal a CLong
long _ = integralIn

-- | Refuses an integer that does not fit a @curl_off_t@.
offT :: Integral a => OptionMarshal a C.Curl_off_t
offT _ = mapArg C.Curl_off_t integralIn

-- | Refuses text with a NUL inside.
textIn :: OptionMarshal Text (PtrConst CChar)
textIn _ = Combinators.textIn

-- | Refuses bytes with a NUL inside.
bytesIn :: OptionMarshal ByteString (PtrConst CChar)
bytesIn _ = cStringIn

pathIn :: OptionMarshal OsPath (PtrConst CChar)
pathIn _ = BC.at pathBytes cStringIn

pathBytes :: OsPath -> ByteString
pathBytes (OsString (PosixString s)) = SBS.fromShort s

slistIn :: OptionMarshal [ByteString] (Ptr C.Curl_slist)
slistIn a = retained a (appendSlist nullPtr) Unsafe.curl_slist_free_all

-- | Frees the whole list when an append fails. Refuses a NUL inside an item.
appendSlist :: Ptr C.Curl_slist -> [ByteString] -> IO (Ptr C.Curl_slist)
appendSlist acc [] = pure acc
appendSlist acc (x : xs) = do
  next <-
    runMarshal cStringIn x (Unsafe.curl_slist_append acc)
      `onException` Unsafe.curl_slist_free_all acc
  if next == nullPtr
    then
      Unsafe.curl_slist_free_all acc >> throwIO (curlFailure C.CURLE_OUT_OF_MEMORY "curl_slist_append")
    else appendSlist next xs

bytesInPlace :: OptionMarshal ByteString (Ptr CChar)
bytesInPlace a = BC.asMutableArg (retainedByteStringIn a)

blobIn :: OptionMarshal ByteString (Ptr E.Curl_blob)
blobIn _ = BC.bracket $ \b k -> BS.unsafeUseAsCStringLen b $ \(p, n) ->
  with (E.Curl_blob (castPtr p) (fromIntegral n) (fromIntegral E.cURL_BLOB_COPY)) k

callbackIn :: ToFunPtr f => (FunPtr f -> c) -> OptionMarshal f c
callbackIn wrap a = mapArg wrap (funPtrRetained a)

class DefaultFor c where
  type HsFor c :: Type
  defaultFor :: OptionMarshal (HsFor c) c

instance DefaultFor CLong where
  type HsFor CLong = Int
  defaultFor = long

instance DefaultFor (PtrConst CChar) where
  type HsFor (PtrConst CChar) = Text
  defaultFor = textIn

instance DefaultFor C.Curl_off_t where
  type HsFor C.Curl_off_t = Int64
  defaultFor = offT

instance DefaultFor (Ptr C.Curl_slist) where
  type HsFor (Ptr C.Curl_slist) = [ByteString]
  defaultFor = slistIn

instance DefaultFor (Ptr E.Curl_blob) where
  type HsFor (Ptr E.Curl_blob) = ByteString
  defaultFor = blobIn
