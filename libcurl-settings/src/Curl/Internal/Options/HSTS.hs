{-# OPTIONS_GHC -Wno-orphans #-}
{-# OPTIONS_HADDOCK hide #-}

module Curl.Internal.Options.HSTS
  ( cache
  , shared
  ) where

import Control.Concurrent.STM (TVar, atomically, modifyTVar', readTVarIO)
import Curl.Internal.Key
import Curl.Internal.Protocol
import Curl.Internal.Settings hiding (Entry)
import Curl.Internal.Types.Cookie
import Curl.Internal.Utils
import Curl.Low.Error
import Curl.Low.HSTS
import Curl.Low.HSTS qualified as C
import Data.IORef
import Data.Text qualified as Text

instance KnownOption HSTSCache where
  type Value HSTSCache = Either Cache (TVar Cache)
  describe = \case
    Left c -> Text.pack (show (length (cacheToList c))) <> " hosts"
    Right _ -> "<shared cache>"
  writes = \case
    Left c -> [hstsWrite (pure c) (\_ _ -> pure ())]
    Right tv -> [hstsWrite (readTVarIO tv) (apply tv)]
   where
    apply tv snapshot learned =
      atomically (modifyTVar' tv (rebaseCache snapshot (cacheFromList learned)))

-- | Enables HSTS. The transfer starts with the entries in this cache.
cache :: HTTPLike p => Cache -> Settings p
cache = setting HSTSCache . Left

-- | Shares one cache between transfers. Each transfer reads the cache when it
-- starts. It applies its changes when it ends.
shared :: HTTPLike p => TVar Cache -> Settings p
shared = setting HSTSCache . Right

-- | curl writes the cache back during @curl_easy_cleanup@.
hstsWrite :: IO Cache -> (Cache -> [Entry] -> IO ()) -> Write
hstsWrite load done = Write
  ["CURLOPT_HSTSREADFUNCTION", "CURLOPT_HSTSWRITEFUNCTION", "CURLOPT_HSTS_CTRL"]
  "CURLHSTS_ENABLE"
  $ \ctx h -> do
    start <- load
    pending <- newIORef (cacheToList start)
    out <- newIORef []
    setOption
      "CURLOPT_HSTSREADFUNCTION"
      (callbackIn C.Curl_hstsread_callback)
      (hstsReadCallback ctx.failed (readEntry pending))
      ctx
      h
    setOption
      "CURLOPT_HSTSWRITEFUNCTION"
      (callbackIn C.Curl_hstswrite_callback)
      (hstsWriteCallback ctx.failed (\e -> modifyIORef' out (e :)))
      ctx
      h
    setOption "CURLOPT_HSTS_CTRL" long (1 :: Int) ctx h
    ctx.afterCleanup (readIORef out >>= done start . reverse)
 where
  readEntry pending e =
    popIORef pending
      >>= maybe (pure False) (\entry -> True <$ refuseInvalid (pokeEntry e entry))
