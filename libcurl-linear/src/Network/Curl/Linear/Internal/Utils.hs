module Network.Curl.Linear.Internal.Utils where

import Control.Exception (SomeException)
import Control.Functor.Linear as L
import Control.Functor.Linear qualified as Control
import GHC.IO qualified as N
import Prelude.Linear as L
import Streaming.Prelude.Linear
import System.IO.Linear qualified as Linear
import Unsafe.Linear qualified as Unsafe

data ScopedResult a b = ScopedResult
  { _scoped :: !a,
    _scopedResult :: {-# UNPACK #-} !(Ur b)
  }

-- | Unsafe forget a reference.
-- TODO: Need to think of a way to avoid this.
unsafeScopedResult :: ScopedResult a b %1 -> Ur b
unsafeScopedResult (ScopedResult a b) = Unsafe.toLinear (const b) a

finally :: Linear.IO (L.Ur a) -> Linear.IO () -> Linear.IO (L.Ur a)
finally action after = L.do
  result <-
    action `Linear.catch` \(e :: SomeException) -> L.do
      Linear.mask_ after
      Linear.throwIO e
  Linear.mask_ after
  L.pure result

-- | Convert a linear IO action to a "System.IO" action.
toSystemIO :: Linear.IO a %1 -> N.IO a
toSystemIO (Linear.IO f) = N.IO $ \s -> f s

mapML_ ::
  forall a m b r p.
  (Consumable b, Control.Monad m) =>
  (a %p -> m b) ->
  Stream (Of a) m r %1 ->
  m r
mapML_ f = loop
  where
    loop :: Stream (Of a) m r %1 -> m r
    loop s =
      case s of
        Return r -> Control.return r
        Effect ms -> ms Control.>>= mapML_ f
        Step (a :> stream') -> Control.do
          b <- f a
          b `lseq` mapML_ f stream'
