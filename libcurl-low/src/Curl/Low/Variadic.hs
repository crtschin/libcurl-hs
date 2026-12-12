{-# LANGUAGE AllowAmbiguousTypes #-}
{-# LANGUAGE CApiFFI #-}
{-# LANGUAGE DataKinds #-}
{-# LANGUAGE FunctionalDependencies #-}
{-# LANGUAGE TemplateHaskell #-}
{-# LANGUAGE UndecidableInstances #-}

-- | curl's variadic calls, typed by the C name of the option or info.
module Curl.Low.Variadic
  ( EasySetOpt (..)
  , EasyGetInfo (..)
  , MultiSetOpt (..)
  , ShareSetOpt (..)
  ) where

import Curl.Low.Variadic.Internal

-- The FFI needs the constructor of every newtype in a foreign import in scope.
-- The tables use dozens of them.
import Foreign.C.Types
import GHC.TypeError (ErrorMessage (..), Unsatisfiable, unsatisfiable)
import Generated.Curl.Curl
import Generated.Curl.Multi
import Language.Haskell.TH (Safety (..))

easySetOptDecls Safe
easyGetInfoDecls Unsafe
multiDecls Safe
shareDecls Unsafe

instance {-# OVERLAPPABLE #-} Unsatisfiable ('Text "Unknown curl option " ':<>: 'ShowType name) => EasySetOpt name f where
  curl_easy_setopt = unsatisfiable

instance {-# OVERLAPPABLE #-} Unsatisfiable ('Text "Unknown curl info " ':<>: 'ShowType name) => EasyGetInfo name f where
  curl_easy_getinfo = unsatisfiable

instance {-# OVERLAPPABLE #-} Unsatisfiable ('Text "Unknown curl multi option " ':<>: 'ShowType name) => MultiSetOpt name f where
  curl_multi_setopt = unsatisfiable

instance {-# OVERLAPPABLE #-} Unsatisfiable ('Text "Unknown curl share option " ':<>: 'ShowType name) => ShareSetOpt name f where
  curl_share_setopt = unsatisfiable
