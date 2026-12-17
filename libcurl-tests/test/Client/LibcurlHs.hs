-- | libcurl-hs as a client of the shared scenarios.
module Client.LibcurlHs (client) where

import Client qualified as T
import Control.Concurrent.Async (mapConcurrently)
import Control.Exception (Handler (..), catches)
import Curl
  ( Error (..)
  , HTTP
  , Request
  , Response (..)
  , Runner
  , Streaming (..)
  , bytes
  , download
  , fetch
  , fetchWith
  , foldChunks
  , fresh
  , oneShot
  , timeout
  , upload
  , withResponse
  )
import Curl.Code (pattern CURLE_HTTP_RETURNED_ERROR)
import Curl.HTTP qualified as HTTP
import Curl.Session qualified as Session
import Curl.URL qualified as URL
import Data.ByteString (ByteString)
import Data.ByteString qualified as BS
import Data.CaseInsensitive qualified as CI
import Data.IORef
import System.Directory (getFileSize)
import System.OsPath qualified as OsPath

client :: T.Client
client =
  T.Client
    { name = "libcurl-hs"
    , fetch = fetchOn fresh
    , folds =
        [
          ( "withResponse"
          , T.Fold $ \f z r -> attempt $ do
              req <- request r
              withResponse fresh req $ \st -> do
                acc <- newIORef z
                let loop = st.body >>= \c -> if c == mempty then pure () else modifyIORef' acc (`f` c) >> loop
                loop
                resp <- st.finish
                (reply resp,) <$> readIORef acc
          )
        ,
          ( "fetchWith"
          , T.Fold $ \f z r -> attempt $ do
              resp <- request r >>= fetchWith fresh (foldChunks f z)
              pure (reply resp, resp.body)
          )
        ]
    , transfers =
        [
          ( "fetchWith"
          , T.Run $ \t r -> attempt $ (\resp -> (reply resp, resp.body)) <$> (request r >>= fetchWith fresh t)
          )
        ]
    , download = \r path -> attempt $ do
        req <- request r
        resp <- OsPath.encodeUtf path >>= download fresh req
        (reply resp,) . fromIntegral <$> getFileSize path
    , upload = \r size bs -> attempt $ do
        left <- newIORef (filter (not . BS.null) bs)
        let next = atomicModifyIORef' left (\case [] -> ([], mempty); x : xs -> (xs, x))
        req <- request r
        resp <- fetch fresh (req <> upload (oneShot (fromIntegral <$> size) next))
        pure (reply resp, resp.body)
    , fetchConcurrently = \rs -> Session.with Session.defaultConfig $ \s -> mapConcurrently (fetchOn s) rs
    , fetchMany = \rs -> Session.with Session.defaultConfig $ \s -> mapM (fetchOn s) rs
    }

fetchOn :: Runner -> T.Request -> IO (Either T.Failure (T.Reply, ByteString))
fetchOn runner r = attempt $ do
  resp <- request r >>= fetch runner
  pure (reply resp, resp.body)

-- | 'download' throws a 'HTTP.StatusError' outside 2xx. The failure gets the
-- code that curl's @FAILONERROR@ gives.
attempt :: IO a -> IO (Either T.Failure a)
attempt act =
  fmap Right act
    `catches` [ Handler (\(e :: Error) -> pure (Left (T.Failure e.code)))
              , Handler (\(_ :: HTTP.StatusError) -> pure (Left (T.Failure CURLE_HTTP_RETURNED_ERROR)))
              ]

request :: T.Request -> IO (Request HTTP)
request r = do
  u <- URL.parse r.url
  pure $
    verb r.method u
      <> foldMap (upload . bytes) r.body
      <> foldMap (\(n, v) -> HTTP.header (CI.mk n) v) r.headers
      <> foldMap (\ms -> timeout (fromIntegral ms / 1000)) r.timeoutMs
      <> r.settings
 where
  verb = \case
    T.GET -> HTTP.get
    T.HEAD -> HTTP.head
    T.POST -> HTTP.post
    T.PUT -> HTTP.put
    T.DELETE -> HTTP.delete

reply :: Response HTTP a -> T.Reply
reply resp =
  let HTTP.Status n = resp.code
   in T.Reply{status = n, headers = HTTP.headerList resp.meta.headers, url = URL.render resp.url}
