-- | The curl pointers inside this package's handles, and the calls that skip
-- the release check.
--
-- Every pointer here is borrowed from its handle. Using it after the handle is
-- released crashes the process.
module Curl.Low.Raw
  ( -- * Easy handles
    Handle (..)
  , Easy (handle)

    -- * Unchecked calls on an easy handle
  , perform
  , pause
  , resume
  , upkeep
  , send
  , recv

    -- * Other handles
  , Multi (ptr)
  , Share (ptr)
  , MIME (ptr)
  , Part (..)
  , URLHandle (..)
  , URL (..)
  ) where

import Curl.Low.Handle
