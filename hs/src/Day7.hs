{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE PatternSynonyms #-}
{-# LANGUAGE ViewPatterns #-}

module Day7 (part1) where

import Data.Map (Map)
import Data.Map qualified as M (empty, foldlWithKey', fromList, singleton, (!), (!?))
import Data.Maybe (catMaybes)
import Data.Ratio (Ratio, denominator, numerator, (%))
import Data.Text (Text)
import Data.Text qualified as T (lines, words, pattern Empty, pattern (:<))
import Data.Text.Read qualified as T (decimal, signed)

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
