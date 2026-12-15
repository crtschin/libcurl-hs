{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.Options.MIME
  ( mimeWrite
  ) where

import Control.Exception (onException)
import Control.Monad (forM_, unless)
import Curl.Internal.Callbacks
import Curl.Internal.Pipe
import Curl.Internal.Settings
import Curl.Internal.Source
import Curl.Internal.Types.HTTP
import Curl.Low.Callback
import Curl.Low.MIME qualified as MIME
import Curl.Low.Marshal (retain)
import Data.Text.Display (display)

mimeWrite :: [MIMEPartOf UploadPipe] -> Write
mimeWrite parts = Write ["CURLOPT_MIMEPOST"] (display parts) $ \ctx h -> do
  top <- retain ctx.arena (MIME.newMIME h) MIME.freeMIME
  build ctx h top parts
  setOption "CURLOPT_MIMEPOST" MIME.mimeIn top ctx h
 where
  build ctx h mime ps = forM_ ps $ \p -> do
    part <- MIME.addPart mime
    MIME.setName part p.name
    case p.content of
      MField b -> MIME.setData part b
      MFile f -> MIME.setFileData part f
      MStream size pipe ->
        MIME.setDataCallback
          ctx.arena
          part
          (fromIntegral <$> size)
          (readCallback ctx.failed (streamRead pipe))
          Nothing
      MNested sub -> do
        m <- MIME.newMIME h
        build ctx h m sub `onException` MIME.freeMIME m
        MIME.attachSubparts part m
    forM_ p.filename (MIME.setFilename part)
    forM_ p.contentType (MIME.setType part)
    forM_ p.encoding (MIME.setEncoder part . encodingName)
    unless (null p.headers) $ MIME.setHeaders part (map (renderHeader . fmap Just) p.headers)
  encodingName = \case
    Curl.Internal.Source.Binary -> "binary"
    EightBit -> "8bit"
    SevenBit -> "7bit"
    Base64 -> "base64"
    QuotedPrintable -> "quoted-printable"
