{-# LANGUAGE TemplateHaskell #-}

-- | URLs, parsed by curl's URL API.
module Curl.URL
  ( URL
  , literal
  , parse
  , parseWith
  , ParseOption (..)
  , render
  , get
  , set
  , Component (..)
  , appendPath
  , addQuery
  , relative
  , escape
  , unescape
  ) where

import Control.Exception (displayException)
import Curl.Internal.URL
import Data.Text qualified as Text
import Language.Haskell.TH.Quote (QuasiQuoter (..))

-- | A URL literal, parsed at compile time.
--
-- >>> :set -XQuasiQuotes
-- >>> render [literal|https://example.com|]
-- "https://example.com/"
literal :: QuasiQuoter
literal =
  QuasiQuoter
    { quoteExp = \s -> case parse (Text.pack (trim s)) of
        Left e -> fail ("Curl.URL.literal: " <> displayException e)
        Right u -> let t = Text.unpack (render u) in [|fromRendered (Text.pack t)|]
    , quotePat = const (fail "Curl.URL.literal: only expressions")
    , quoteType = const (fail "Curl.URL.literal: only expressions")
    , quoteDec = const (fail "Curl.URL.literal: only expressions")
    }
 where
  trim = reverse . dropWhile (== ' ') . reverse . dropWhile (== ' ')
