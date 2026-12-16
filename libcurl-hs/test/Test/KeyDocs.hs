{-# LANGUAGE TemplateHaskell #-}

-- | Checks the setting keys of "Curl.Internal.Key" against the public API.
module Test.KeyDocs (tests) where

import Control.Monad (filterM)
import Control.Monad.IO.Class (liftIO)
import Curl qualified
import Curl.Auth qualified as Auth
import Curl.Cookie qualified as Cookie
import Curl.FTP qualified as FTP
import Curl.HSTS qualified as HSTS
import Curl.HTTP qualified as HTTP
import Curl.Key qualified as Key
import Curl.MIME qualified as MIME
import Curl.Mail qualified as Mail
import Curl.Network qualified as Network
import Curl.RTSP qualified as RTSP
import Curl.Retry qualified as Retry
import Curl.SSH qualified as SSH
import Curl.TLS qualified as TLS
import Curl.Trace qualified as Trace
import Curl.WebSocket qualified as WebSocket
import Data.Char (isAlphaNum, isUpper)
import Data.List (isInfixOf)
import Data.Maybe (isNothing)
import Data.Text (Text)
import Data.Text qualified as Text
import Data.Text.Display (display)
import Language.Haskell.TH (Exp (..), Type (..), listE, lookupValueName, mkName, runIO)
import Language.Haskell.TH.Syntax (addDependentFile, lift)
import Test.Sandwich

-- | The keys without a "Set by" line, and the names in @...@ that are not in
-- scope here, read when this module compiles.
keyDocs :: ([String], [String])
keyDocs =
  $( do
       let path = "../libcurl-settings/src/Curl/Internal/Key.hs"
           quoted = \case
             '@' : rest -> let (n, r) = break (== '@') rest in n : quoted (drop 1 r)
             _ : rest -> quoted rest
             [] -> []
           isKey l = case words l of
             [w@(c : _)] -> isUpper c && all isAlphaNum w
             _ -> False
       addDependentFile path
       ls <- lines <$> runIO (readFile path)
       let undocumented = [unwords (words l) | (doc, l) <- zip ("" : ls) ls, isKey l, not ("Set by" `isInfixOf` doc)]
       missing <- filterM (fmap isNothing . lookupValueName) (concatMap quoted ls)
       lift (undocumented, missing)
   )

-- | Read from the source, so a new key with a side gets checked too.
sidedKeys :: [(String, Text)]
sidedKeys =
  $( do
       let path = "../libcurl-settings/src/Curl/Internal/Key.hs"
           key k = pure (TypeE (AppT (ConT (mkName ("Key." <> k))) (ConT (mkName "Key.OnServer"))))
       addDependentFile path
       ls <- lines <$> runIO (readFile path)
       listE
         [ [|(k, display (TLS.forProxy (Curl.unset $(key k)) :: Curl.Settings Curl.HTTP))|]
         | [k, "Side"] <- map words ls
         ]
   )

tests :: TopSpec
tests = describe "Key docs" $ do
  it "gives every key a Set by line" $
    liftIO $
      fst keyDocs `shouldBe` []
  it "names only setters that exist" $
    liftIO $
      snd keyDocs `shouldBe` []
  it "moves every key with a side to the proxy under TLS.forProxy" $
    liftIO $
      sidedKeys `shouldBe` [(k, "Settings [unset " <> Text.pack k <> " OnProxy]") | (k, _) <- sidedKeys]
