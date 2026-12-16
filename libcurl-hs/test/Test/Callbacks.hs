module Test.Callbacks (tests) where

import Control.Concurrent.STM
import Control.Monad.IO.Class (liftIO)
import Curl.Internal.Callbacks
import Curl.Internal.Pipe
import Curl.Internal.Types
import Curl.Internal.WebSocket
import Curl.Low.Callback
import Data.ByteString qualified as BS
import Data.ByteString.Unsafe qualified as BS
import Data.IORef
import Foreign (allocaBytes)
import Foreign.C (CStringLen)
import Test.Sandwich

tests :: TopSpec
tests = describe "Callbacks" $ do
  describe "a body's write callback" $ do
    let staging limit used = do
          s <- newStaging
          ib <- newInbox @BS.ByteString limit
          refresh s ib used
          marks <- newIORef (0 :: Int)
          pure (s, ib, stage s (modifyIORef' marks (+ 1)), readIORef marks)
    it "stages the pieces that fit, and marks the transfer once" $ liftIO $ do
      (s, _, write, marks) <- staging 8 0
      bytes "abc" write >>= (`shouldBe` Go ())
      bytes "de" write >>= (`shouldBe` Go ())
      takeStaged s >>= (`shouldBe` (["abc", "de"], False))
      marks >>= (`shouldBe` 1)
    it "pauses a piece past the inbox's room" $ liftIO $ do
      (s, _, write, _) <- staging 4 0
      bytes "abc" write >>= (`shouldBe` Go ())
      bytes "de" write >>= (`shouldBe` Pause)
      takeStaged s >>= (`shouldBe` (["abc"], True))
    it "marks a pause, though nothing was staged" $ liftIO $ do
      (_, _, write, marks) <- staging 8 6
      bytes "abc" write >>= (`shouldBe` Pause)
      marks >>= (`shouldBe` 1)
    it "takes an oversized piece when nothing is staged or queued" $ liftIO $ do
      (s, _, write, _) <- staging 8 3
      bytes "abcdefghij" write >>= (`shouldBe` Go ())
      takeStaged s >>= (`shouldBe` (["abcdefghij"], False))
    it "pauses every piece while held, until unheld" $ liftIO $ do
      (s, _, write, _) <- staging 8 0
      hold s
      bytes "a" write >>= (`shouldBe` Pause)
      unhold s
      bytes "a" write >>= (`shouldBe` Go ())
      takeStaged s >>= (`shouldBe` (["a"], False))

  describe "an upload's read callback" $ do
    it "fills the buffer and keeps the rest" $ liftIO $ do
      sp <- newStreamPipe
      atomically (writeTBQueue sp.chunks (Just "abcdef"))
      r <- allocaBytes 4 $ \buf -> (,) <$> streamRead sp (Buffer buf 4) <*> BS.packCStringLen (buf, 4)
      r `shouldBe` (Go 4, "abcd")
      atomically (flushTBQueue sp.chunks) >>= (`shouldBe` [Just "ef"])
    it "pauses until the feeder has more" $ liftIO $ do
      sp <- newStreamPipe
      allocaBytes 4 (\buf -> streamRead sp (Buffer buf 4)) >>= (`shouldBe` Pause)
      readTVarIO sp.paused >>= (`shouldBe` True)
    it "ends once the feeder ended" $ liftIO $ do
      sp <- newStreamPipe
      atomically (writeTBQueue sp.chunks Nothing)
      allocaBytes 4 (\buf -> streamRead sp (Buffer buf 4)) >>= (`shouldBe` Go 0)
      allocaBytes 4 (\buf -> streamRead sp (Buffer buf 4)) >>= (`shouldBe` Go 0)

  describe "an upload's seek callback" $ do
    it "rewinds to the start, and counts a generation" $ liftIO $ do
      sp <- newStreamPipe
      g <- newTVarIO 0
      atomically (writeTBQueue sp.chunks (Just "left over") >> writeTBQueue sp.chunks Nothing)
      rewind sp (Just g) 0 0 >>= (`shouldBe` Seeked)
      readTVarIO g >>= (`shouldBe` (1 :: Int))
      atomically (flushTBQueue sp.chunks) >>= (`shouldBe` [])
    it "cannot seek elsewhere, or without a generation" $ liftIO $ do
      sp <- newStreamPipe
      g <- newTVarIO 0
      rewind sp (Just g) 5 0 >>= (`shouldBe` CantSeek)
      rewind sp Nothing 0 0 >>= (`shouldBe` CantSeek)

  describe "a WebSocket close" $ do
    it "reads back the code and the reason it writes" $
      liftIO $
        toMessage closeFlag (closePayload (Just (1001, "going away")))
          `shouldBe` Close (Just (1001, "going away"))
    it "has no code when the payload is too short for one" $
      liftIO $
        toMessage closeFlag "\3" `shouldBe` Close Nothing

  describe "RTSP's interleaved packets" $ do
    let feed = go newPackets []
         where
          go _ acc [] = Right (concat (reverse acc))
          go d acc (c : cs) = interleaved d c >>= \(ps, d') -> go d' (ps : acc) cs
    it "joins a packet that arrives in pieces" $
      liftIO $
        feed ["$\0\0\3ab", "c$\1\0", "\0"] `shouldBe` Right [(0, "abc"), (1, "")]
    it "splits the packets of one chunk" $
      liftIO $
        feed ["$\2\0\1x$\3\0\1y"] `shouldBe` Right [(2, "x"), (3, "y")]
    it "refuses bytes that are not a packet" $
      liftIO $
        shouldBeLeft (feed ["RTSP/1.0 200 OK"])

bytes :: BS.ByteString -> (CStringLen -> IO a) -> IO a
bytes = BS.unsafeUseAsCStringLen
