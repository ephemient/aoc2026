{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE PatternSynonyms #-}
{-# LANGUAGE ViewPatterns #-}

module Day7 (part1, part2) where

import Control.Monad (forM_, join)
import Control.Monad.Trans.Accum (add, evalAccumT, looks)
import Control.Monad.Trans.Class (lift)
import Data.Functor (($>))
import Data.Map (Map)
import Data.Map qualified as M (assocs, empty, foldlWithKey', fromList, lookup, singleton, (!), (!?))
import Data.Maybe (catMaybes)
import Data.Ratio (Ratio, denominator, numerator, (%))
import Data.Text (Text)
import Data.Text qualified as T (lines, unpack, words, pattern Empty, pattern (:<))
import Data.Text.Read qualified as T (decimal, signed)
import Z3.Monad (assert, evalReal, evalZ3, mkAdd, mkEq, mkFreshRealVar, mkMul, mkReal, withModel)

data Location key value = Location
  { locationX :: value,
    locationY :: value,
    locationRefs :: Map key value
  }

parse :: (Integral value, Num value) => Text -> [(Text, Location Text (Ratio value))]
parse input =
  catMaybes
    [ case T.words line of
        [name, "is", "at", T.signed T.decimal -> Right (x, ',' T.:< (T.signed T.decimal -> Right (y, T.Empty)))] ->
          Just (name, Location (x % 1) (y % 1) M.empty)
        [name, "is", T.signed T.decimal -> Right (dx, ',' T.:< (T.signed T.decimal -> Right (dy, T.Empty))), "from", relativeTo] ->
          Just (name, Location (dx % 1) (dy % 1) $ M.singleton relativeTo 1)
        [name, "is", "between", name1, "and", name2] ->
          Just (name, Location 0 0 $ M.fromList [(name1, 1 % 2), (name2, 1 % 2)])
        _ -> Nothing
    | line <- T.lines input
    ]

part1 :: Text -> Maybe (Int, Int)
part1 input
  | Just (shovelX, shovelY) <- evaluated M.!? "SHOVEL",
    1 <- denominator shovelX,
    1 <- denominator shovelY =
      Just (numerator shovelX, numerator shovelY)
  | otherwise = Nothing
  where
    directives = M.fromList $ parse input
    evaluated = fmap evaluate directives
    evaluate (Location x y refs) = M.foldlWithKey' evaluate' (x, y) refs
    evaluate' (x, y) key scale = let (x', y') = evaluated M.! key in (x + x' * scale, y + y' * scale)

part2 :: Text -> IO (Maybe (Int, Int))
part2 input = (>>= proj) <$> evalZ3 script
  where
    newVar name = looks (M.lookup name) >>= maybe (newVar' name) pure
    newVar' name = do
      x <- lift . mkFreshRealVar $ 'x' : T.unpack name
      y <- lift . mkFreshRealVar $ 'y' : T.unpack name
      join (($>) . add . M.singleton name) (x, y)
    mkRat r = mkReal (numerator r) (denominator r)
    script = do
      targetX <- mkFreshRealVar "xX"
      targetY <- mkFreshRealVar "xY"
      flip evalAccumT (M.singleton "X" (targetX, targetY)) $ do
        forM_ (parse input) $ \(name, Location x y refs) -> do
          nameVar <- newVar name
          refVars <- sequence [(,scale) <$> newVar name' | (name', scale) <- M.assocs refs]
          let assert' z s =
                assert
                  =<< mkEq (s nameVar)
                  =<< mkAdd
                  =<< sequence (mkRat z : [mkMul . (: [s var]) =<< mkRat scale | (var, scale) <- refVars])
          lift $ assert' x fst
          lift $ assert' y snd
      fmap snd $ withModel $ \m -> (,) <$> evalReal m targetX <*> evalReal m targetY
    proj (Just x, Just y)
      | 1 <- denominator x,
        1 <- denominator y =
          Just (fromInteger $ numerator x, fromInteger $ numerator y)
    proj _ = Nothing
