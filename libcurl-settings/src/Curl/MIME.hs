-- | Multipart bodies. The reader of a streamed part runs on its own thread.
module Curl.MIME
  ( Part
  , body
  , field
  , file
  , stream
  , nested
  , filename
  , contentType
  , encoding
  , headers
  , Encoding (..)
  ) where

import Curl.Internal.Key
import Curl.Internal.Options ()
import Curl.Internal.Protocol
import Curl.Internal.Settings
import Curl.Internal.Source hiding (Part, file)
import Curl.Internal.Types
import Curl.Internal.Types.HTTP hiding (Encoding, Hop (..))
import Data.ByteString (ByteString)
import Data.Text (Text)
import Data.Word (Word64)
import System.OsPath (OsPath)

type Part = MIMEPart

-- | Uploads the parts as a multipart body. This replaces any other upload.
body :: MIMELike p => [Part] -> Settings p
body = setting Upload . UploadMIME

part :: Text -> MIMEContent (IO BodyReader) -> Part
part n c =
  MIMEPart
    { name = n
    , content = c
    , filename = Nothing
    , contentType = Nothing
    , encoding = Nothing
    , headers = []
    }

field :: Text -> ByteString -> Part
field n = part n . MField

file :: Text -> OsPath -> Part
file n = part n . MFile

stream :: Text -> Maybe Word64 -> IO BodyReader -> Part
stream n size = part n . MStream size

nested :: Text -> [Part] -> Part
nested n = part n . MNested

filename :: Text -> Part -> Part
filename t p = p{filename = Just t}

contentType :: Text -> Part -> Part
contentType t p = p{contentType = Just t}

encoding :: Encoding -> Part -> Part
encoding e p = p{encoding = Just e}

headers :: [(HeaderName, ByteString)] -> Part -> Part
headers hs p = p{headers = hs}
