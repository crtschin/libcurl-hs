-- | What a client library offers the shared scenarios.
module Client
  ( Client (..)
  , Fold (..)
  , Run (..)
  , Request (..)
  , Method (..)
  , get
  , withMethod
  , header
  , withBody
  , post
  , timeoutAfter
  , with
  , Reply (..)
  , Failure (..)
  ) where

import Curl qualified as Hs
import Data.ByteString (ByteString)
import Data.CaseInsensitive (CI)
import Data.Text (Text)
import Generated.Curl.Curl (CURLcode)

data Client = Client
  { name :: String
  , fetch :: Request -> IO (Either Failure (Reply, ByteString))
  , folds :: [(String, Fold)]
  -- ^ Each way the library reads a body piece by piece.
  , transfers :: [(String, Run)]
  -- ^ Each way the library runs a shared transfer.
  , download :: Request -> FilePath -> IO (Either Failure (Reply, Int))
  -- ^ The final reply and the size of the file.
  , fetchMany :: [Request] -> IO [Either Failure (Reply, ByteString)]
  -- ^ In order, on one handle that reuses its connections.
  , fetchConcurrently :: [Request] -> IO [Either Failure (Reply, ByteString)]
  -- ^ All at once, sharing connections, with the results in order.
  , upload :: Request -> Maybe Int -> [ByteString] -> IO (Either Failure (Reply, ByteString))
  -- ^ Streams the pieces as the request's body, reading each as the upload
  -- needs it. Sends the size when given. Ignores the request's own body.
  }

-- | A strict left fold over the body's pieces, in order.
newtype Fold = Fold (forall b. (b -> ByteString -> b) -> b -> Request -> IO (Either Failure (Reply, b)))

-- | Runs a transfer that both libraries interpret.
newtype Run = Run (forall a. Hs.Transfer a -> Request -> IO (Either Failure (Reply, a)))

data Request = Request
  { url :: Text
  , method :: Method
  , headers :: [(ByteString, ByteString)]
  , body :: Maybe ByteString
  , timeoutMs :: Maybe Int
  , settings :: Hs.Request Hs.HTTP
  -- ^ Added after the fields above, so it overrides them.
  }

data Method = GET | HEAD | POST | PUT | DELETE
  deriving stock (Eq, Show)

get :: Text -> Request
get u = Request u GET [] Nothing Nothing mempty

-- The fields that 'Reply' shares rule out a record update.

withMethod :: Method -> Request -> Request
withMethod m (Request u _ hs b t s) = Request u m hs b t s

header :: ByteString -> ByteString -> Request -> Request
header n v (Request u m hs b t s) = Request u m (hs <> [(n, v)]) b t s

withBody :: ByteString -> Request -> Request
withBody b (Request u m hs _ t s) = Request u m hs (Just b) t s

post :: ByteString -> Request -> Request
post b = withMethod POST . withBody b

timeoutAfter :: Int -> Request -> Request
timeoutAfter ms (Request u m hs b _ s) = Request u m hs b (Just ms) s

with :: Hs.Request Hs.HTTP -> Request -> Request
with s' (Request u m hs b t s) = Request u m hs b t (s <> s')

data Reply = Reply
  { status :: Int
  , headers :: [(CI ByteString, ByteString)]
  , url :: Text
  -- ^ The URL that answered, the last of a redirect chain.
  }
  deriving stock (Eq, Show)

newtype Failure = Failure CURLcode
  deriving stock (Eq, Show)
