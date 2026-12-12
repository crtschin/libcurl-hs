{-# LANGUAGE TemplateHaskell #-}

module Curl.Low.Variadic.Internal
  ( OptionKind (..)
  , easyKind
  , easySetOptDecls
  , easyGetInfoDecls
  , multiDecls
  , shareDecls
  ) where

import Control.Monad (forM, replicateM, unless)
import Data.Bits ((.&.))
import Data.List (elemIndex, nub)
import Data.Maybe (fromMaybe, listToMaybe, mapMaybe)
import Data.Void (Void)
import Foreign.C.String (CString)
import Foreign.C.Types
import Foreign.Ptr (Ptr)
import GHC.TypeLits (Symbol)
import Generated.Curl.Curl
import Generated.Curl.Easy
import Generated.Curl.Multi
import Generated.Curl.OptionTypes
import HsBindgen.Runtime.CEnum (AsCEnum (..), CEnum (..), getNames)
import HsBindgen.Runtime.PtrConst
import HsBindgen.Runtime.PtrConst qualified as PtrConst
import Language.Haskell.TH

data OptionKind = KLong | KOffT | KString | KSlist | KObject | KCallbackData | KCallback | KBlob
  deriving (Eq, Show)

easySetOptDecls :: Safety -> Q [Dec]
easySetOptDecls safety =
  variadic
    safety
    "EasySetOpt"
    "curl_easy_setopt"
    [t|Ptr CURL -> CURLoption -> IO CURLcode|]
    (fmap snd . easyOption)

easyGetInfoDecls :: Safety -> Q [Dec]
easyGetInfoDecls safety =
  variadic
    safety
    "EasyGetInfo"
    "curl_easy_getinfo"
    [t|Ptr CURL -> CURLINFO -> IO CURLcode|]
    info

multiDecls :: Safety -> Q [Dec]
multiDecls safety =
  variadic
    safety
    "MultiSetOpt"
    "curl_multi_setopt"
    [t|Ptr CURLM -> CURLMoption -> IO CURLMcode|]
    multiOption

shareDecls :: Safety -> Q [Dec]
shareDecls safety =
  variadic
    safety
    "ShareSetOpt"
    "curl_share_setopt"
    [t|Ptr CURLSH -> CURLSHoption -> IO CURLSHcode|]
    shareOption

-- A share that one thread uses needs no lock callbacks.
shareOption :: CURLSHoption -> Maybe (Q Type)
shareOption o
  | any (`elem` names) ["CURLSHOPT_SHARE", "CURLSHOPT_UNSHARE"] = Just [t|CLong|]
  | "CURLSHOPT_USERDATA" `elem` names = Just [t|Ptr Void|]
  | otherwise = Nothing
 where
  names = getNames o

easyKind :: CURLoption -> Maybe OptionKind
easyKind = fmap fst . easyOption

-- Object and callback options need the pointee type, which only curl's manual
-- has. One missing from its table gets no instance.
easyOption :: CURLoption -> Maybe (OptionKind, Q Type)
easyOption o = case mapMaybe (`lookup` optionTypes) names of
  [] -> Nothing
  ty : _ -> case ty of
    CURLOPTTYPE_LONG -> Just (KLong, [t|CLong|])
    CURLOPTTYPE_VALUES -> Just (KLong, [t|CLong|])
    CURLOPTTYPE_OFF_T -> Just (KOffT, [t|Curl_off_t|])
    CURLOPTTYPE_BLOB -> Just (KBlob, [t|Ptr Curl_blob|])
    CURLOPTTYPE_STRINGPOINT -> Just (KString, [t|PtrConst CChar|])
    CURLOPTTYPE_SLISTPOINT -> Just (KSlist, [t|Ptr Curl_slist|])
    CURLOPTTYPE_CBPOINT -> Just (KCallbackData, [t|Ptr Void|])
    CURLOPTTYPE_OBJECTPOINT -> (KObject,) <$> named objectTable
    CURLOPTTYPE_FUNCTIONPOINT -> (KCallback,) <$> named callbackTable
 where
  names = getNames o
  named table = listToMaybe (mapMaybe (`lookup` table) names)

objectTable :: [(String, Q Type)]
objectTable =
  map
    (\(n, t) -> ("CURLOPT_" <> n, t))
    [ ("COPYPOSTFIELDS", [t|PtrConst CChar|])
    , ("CURLU", [t|Ptr Void|])
    , ("ERRORBUFFER", [t|Ptr CChar|])
    , ("HTTPPOST", [t|Ptr Curl_httppost|])
    , ("MIMEPOST", [t|Ptr Curl_mime|])
    , ("POSTFIELDS", [t|Ptr CChar|])
    , ("PRIVATE", [t|Ptr Void|])
    , ("SHARE", [t|Ptr CURLSH|])
    , ("STDERR", [t|Ptr CFile|])
    , ("STREAM_DEPENDS", [t|Ptr CURL|])
    , ("STREAM_DEPENDS_E", [t|Ptr CURL|])
    ]

callbackTable :: [(String, Q Type)]
callbackTable =
  map
    (\(n, t) -> ("CURLOPT_" <> n, t))
    [ ("CHUNK_BGN_FUNCTION", [t|Curl_chunk_bgn_callback|])
    , ("CHUNK_END_FUNCTION", [t|Curl_chunk_end_callback|])
    , ("CLOSESOCKETFUNCTION", [t|Curl_closesocket_callback|])
    , ("CONV_FROM_NETWORK_FUNCTION", [t|Curl_conv_callback|])
    , ("CONV_FROM_UTF8_FUNCTION", [t|Curl_conv_callback|])
    , ("CONV_TO_NETWORK_FUNCTION", [t|Curl_conv_callback|])
    , ("DEBUGFUNCTION", [t|Curl_debug_callback|])
    , ("FNMATCH_FUNCTION", [t|Curl_fnmatch_callback|])
    , ("HEADERFUNCTION", [t|Curl_write_callback|])
    , ("HSTSREADFUNCTION", [t|Curl_hstsread_callback|])
    , ("HSTSWRITEFUNCTION", [t|Curl_hstswrite_callback|])
    , ("INTERLEAVEFUNCTION", [t|Curl_write_callback|])
    , ("IOCTLFUNCTION", [t|Curl_ioctl_callback|])
    , ("OPENSOCKETFUNCTION", [t|Curl_opensocket_callback|])
    , ("PREREQFUNCTION", [t|Curl_prereq_callback|])
    , ("PROGRESSFUNCTION", [t|Curl_progress_callback|])
    , ("READFUNCTION", [t|Curl_read_callback|])
    , ("RESOLVER_START_FUNCTION", [t|Curl_resolver_start_callback|])
    , ("SEEKFUNCTION", [t|Curl_seek_callback|])
    , ("SOCKOPTFUNCTION", [t|Curl_sockopt_callback|])
    , ("SSH_HOSTKEYFUNCTION", [t|Curl_sshhostkeycallback|])
    , ("SSH_KEYFUNCTION", [t|Curl_sshkeycallback|])
    , ("SSL_CTX_FUNCTION", [t|Curl_ssl_ctx_callback|])
    , ("TRAILERFUNCTION", [t|Curl_trailer_callback|])
    , ("WRITEFUNCTION", [t|Curl_write_callback|])
    , ("XFERINFOFUNCTION", [t|Curl_xferinfo_callback|])
    ]

-- curl has no metadata for multi options to check this table against.
multiOption :: CURLMoption -> Maybe (Q Type)
multiOption o
  | "CURLMOPT_LASTENTRY" `elem` names = Nothing
  | Just t <- listToMaybe (mapMaybe (`lookup` multiTable) names) = Just t
  | n < 10000 = Just [t|CLong|]
  | n < 30000 = Nothing
  | otherwise = Just [t|Curl_off_t|]
 where
  names = getNames o
  n = toInteger (fromCEnum o)

multiTable :: [(String, Q Type)]
multiTable =
  map
    (\(n, t) -> ("CURLMOPT_" <> n, t))
    [ ("SOCKETFUNCTION", [t|Curl_socket_callback|])
    , ("SOCKETDATA", [t|Ptr Void|])
    , ("TIMERFUNCTION", [t|Curl_multi_timer_callback|])
    , ("TIMERDATA", [t|Ptr Void|])
    , ("PUSHFUNCTION", [t|Curl_push_callback|])
    , ("PUSHDATA", [t|Ptr Void|])
    , ("NOTIFYFUNCTION", [t|Curl_notify_callback|])
    , ("NOTIFYDATA", [t|Ptr Void|])
    , ("PIPELINING_SITE_BL", [t|Ptr (Ptr CChar)|])
    , ("PIPELINING_SERVER_BL", [t|Ptr (Ptr CChar)|])
    ]

-- CURLINFO_NONE and CURLINFO_LASTONE have no type bits. CURLINFO_PTR shares its
-- bits with CURLINFO_SLIST.
info :: CURLINFO -> Maybe (Q Type)
info i = case fromCEnum i .&. 0xF00000 of
  0x100000 -> Just [t|Ptr CString|]
  0x200000 -> Just [t|Ptr CLong|]
  0x300000 -> Just [t|Ptr CDouble|]
  0x400000
    | "CURLINFO_CERTINFO" `elem` names -> Just [t|Ptr (Ptr Curl_certinfo)|]
    | any (`elem` names) ["CURLINFO_TLS_SSL_PTR", "CURLINFO_TLS_SESSION"] ->
        Just [t|Ptr (Ptr Curl_tlssessioninfo)|]
    | otherwise -> Just [t|Ptr (Ptr Curl_slist)|]
  0x500000 -> Just [t|Ptr Curl_socket_t|]
  0x600000 -> Just [t|Ptr Curl_off_t|]
  _ -> Nothing
 where
  names = getNames i

-- One capi import per argument type makes GHC call the variadic C function
-- through a C stub that sees its prototype. The module with the splice must
-- hide the generated method_N imports from its export list.
variadic
  :: forall t
   . CEnum t
  => Safety
  -> String
  -> String
  -> Q Type
  -> (t -> Maybe (Q Type))
  -> Q [Dec]
variadic safety cls method fixedQ classify = do
  ts <- arrows <$> fixedQ
  unless (length ts >= 2) $
    fail "variadic: the signature needs a tag argument and a result"
  let res = last ts
      tagT = last (init ts)
      prefix = init (init ts)
      clsN = mkName cls
      methN = mkName method
  tags <- fmap concat . forM declared $ \v -> case classify v of
    Nothing -> pure []
    Just q -> do
      a <- q
      pure [(name, toInteger (fromCEnum v), a) | name <- getNames v]
  let args = nub [a | (_, _, a) <- tags]
      importOf a =
        mkName $
          method ++ "_" ++ show (fromMaybe 0 (elemIndex a args))
      imports =
        [ ForeignD $
            ImportF
              CApi
              safety
              ("curl/curl.h " ++ method)
              (importOf a)
              (fn (prefix ++ [tagT, fst (ffiRep a)]) res)
        | a <- args
        ]
  nameV <- newName "name"
  fV <- newName "f"
  let classDec =
        ClassD
          []
          clsN
          [classBinder nameV (ConT ''Symbol), classBinder fV StarT]
          [FunDep [nameV] [fV]]
          [SigD methN (fn prefix (VarT fV))]
  instances <- forM tags $ \(name, value, a) -> do
    xs <- replicateM (length prefix) (newName "x")
    y <- newName "y"
    let tagE = VarE 'toCEnum `AppE` (VarE 'fromInteger `AppE` LitE (IntegerL value))
        body =
          foldl AppE (VarE (importOf a)) $
            map VarE xs ++ [tagE, snd (ffiRep a) `AppE` VarE y]
    pure $
      InstanceD
        Nothing
        []
        (ConT clsN `AppT` LitT (StrTyLit name) `AppT` fn [a] res)
        [ FunD methN [Clause (map VarP (xs ++ [y])) (NormalB body) []]
        , PragmaD (InlineP methN Inline FunLike AllPhases)
        ]
  pure (classDec : imports ++ instances)
 where
  declared = map unwrapCEnum [minBound .. maxBound :: AsCEnum t]

-- The FFI needs a newtype's constructor, and PtrConst hides it.
ffiRep :: Type -> (Type, Exp)
ffiRep (AppT (ConT n) a)
  | -- On newer base 'PtrConst' is a synonym for @ConstPtr@, so we match both names.
    n == ''PtrConst || nameBase n == "ConstPtr" =
      (ConT ''Ptr `AppT` a, VarE 'PtrConst.unsafeToPtr)
ffiRep t = (t, VarE 'id)

arrows :: Type -> [Type]
arrows (AppT (AppT ArrowT a) b) = a : arrows b
arrows (ForallT _ _ t) = arrows t
arrows t = [t]

fn :: [Type] -> Type -> Type
fn as r = foldr (\a b -> ArrowT `AppT` a `AppT` b) r as

classBinder :: Name -> Kind -> TyVarBndr BndrVis
classBinder n k = KindedTV n BndrReq k
