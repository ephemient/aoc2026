{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE PatternSynonyms #-}
{-# LANGUAGE RecordWildCards #-}

module Day11 (part1, part2) where

import Data.Text (Text)
import Data.Text qualified as T (breakOn, lines, unpack, words, pattern Empty)
import Data.Text.Read qualified as T (decimal, signed)

data Handler a b = Handler
  { handleIfLt :: (b -> b) -> a -> b -> b,
    handleIfGt :: (b -> b) -> a -> b -> b,
    handleAdd :: a -> b -> b,
    handleSub :: a -> b -> b
  }

eval :: (Integral a) => Handler a b -> b -> Text -> b
eval Handler {..} initial = foldl' (flip go) initial . T.lines
  where
    go line
      | (lhs, rhs) <- T.breakOn " if " line,
        [_, "acc", "<", word] <- T.words rhs,
        Right (value, T.Empty) <- T.signed T.decimal word =
          handleIfLt (go lhs) value
      | (lhs, rhs) <- T.breakOn " if " line,
        [_, "acc", ">", word] <- T.words rhs,
        Right (value, T.Empty) <- T.signed T.decimal word =
          handleIfGt (go lhs) value
      | ["acc", "=", "acc", "+", word] <- T.words line,
        Right (value, T.Empty) <- T.signed T.decimal word =
          handleAdd value
      | ["acc", "=", word, "-", "acc"] <- T.words line,
        Right (value, T.Empty) <- T.signed T.decimal word =
          handleSub value
      | otherwise = error $ T.unpack line

part1, part2 :: Text -> Int
part1 = eval Handler {..} 2026
  where
    handleIfLt f value acc = if acc < value then f acc else acc
    handleIfGt f value acc = if acc > value then f acc else acc
    handleAdd = (+)
    handleSub = (-)
part2 = get (2026 :: Int) . eval Handler {..} [(minBound, maxBound, 1)]
  where
    handleIfLt f value acc = let (lo, hi) = split value acc in merge hi $ f lo
    handleIfGt f value acc = let (lo, hi) = split (value + 1) acc in merge lo $ f hi
    handleAdd value acc = [(lo +: value, hi +: value, n) | (lo, hi, n) <- acc]
    handleSub value acc = [(value -: hi, value -: lo, n) | (lo, hi, n) <- reverse acc]
    x +: y
      | y < 0, x < z = minBound
      | y > 0, x > z = maxBound
      | otherwise = z
      where
        z = x + y
    x -: y
      | y > 0, x < z = minBound
      | y < 0, x > z = maxBound
      | otherwise = z
      where
        z = x - y
    split pivot = split' id
      where
        split' k (a@(lo, hi, n) : as)
          | hi < pivot = split' (k . (a :)) as
          | lo < pivot = (k [(lo, pivot - 1, n)], (pivot, hi, n) : as)
        split' k as = (k [], as)
    merge as@(a@(lo1, hi1, m) : as') bs@(b@(lo2, hi2, n) : bs')
      | hi1 < lo2 = a : merge as' bs
      | hi2 < lo1 = b : merge as bs'
      | lo1 < lo2 = (lo1, lo2 - 1, m) : merge ((lo2, hi1, m) : as') bs
      | lo2 < lo1 = (lo2, lo1 - 1, n) : merge as ((lo1, hi2, n) : bs')
      | otherwise =
          (lo1, min hi1 hi2, n + m) : case compare hi1 hi2 of
            LT -> merge as' ((hi1 + 1, hi2, n) : bs')
            EQ -> merge as' bs'
            GT -> merge ((hi2 + 1, hi1, m) : as') bs'
    merge as [] = as
    merge [] bs = bs
    get m ((lo, hi, n) : as)
      | lo <= m, m <= hi = n
      | otherwise = get m as
    get _ _ = 0
