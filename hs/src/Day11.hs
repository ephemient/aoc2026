{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE PatternSynonyms #-}
{-# LANGUAGE RecordWildCards #-}

module Day11 (part1, part2) where

import Data.Maybe (fromJust)
import Data.Text (Text)
import Data.Text qualified as T (breakOn, lines, unpack, words, pattern Empty)
import Data.Text.Read qualified as T (decimal, signed)

-- | Isomorphic to 'Maybe' but with comparison in the opposite order.
data Maybe' a = Just' a | Nothing' deriving (Eq, Functor, Ord)

toMaybe :: Maybe' a -> Maybe a
toMaybe (Just' a) = Just a
toMaybe _ = Nothing

toMaybe' :: Maybe a -> Maybe' a
toMaybe' = maybe Nothing' Just'

fromJust' :: Maybe' a -> a
fromJust' (Just' a) = a
fromJust' Nothing' = error "Day11.fromJust': Nothing'"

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
part2 = get (2026 :: Int) . eval Handler {..} [(Nothing, Nothing', 1)]
  where
    handleIfLt f value acc = let (lo, hi) = split value acc in merge hi $ f lo
    handleIfGt f value acc = let (lo, hi) = split (value + 1) acc in merge lo $ f hi
    handleAdd value acc = [((+ value) <$> lo, (+ value) <$> hi, n) | (lo, hi, n) <- acc]
    handleSub value acc =
      [ ((value -) <$> toMaybe hi, (value -) <$> toMaybe' lo, n)
      | (lo, hi, n) <- reverse acc
      ]
    split pivot = split' id
      where
        split' k (a@(lo, hi, n) : as)
          | hi < Just' pivot = split' (k . (a :)) as
          | lo < Just pivot = (k [(lo, Just' $ pivot - 1, n)], (Just pivot, hi, n) : as)
        split' k as = (k [], as)
    merge as@(a@(lo1, hi1, m) : as') bs@(b@(lo2, hi2, n) : bs')
      | Just' hi <- hi1, Just hi < lo2 = a : merge as' bs
      | Just' hi <- hi2, Just hi < lo1 = b : merge as bs'
      | lo1 < lo2 = (lo1, Just' $ fromJust lo2 - 1, m) : merge ((lo2, hi1, m) : as') bs
      | lo2 < lo1 = (lo2, Just' $ fromJust lo1 - 1, n) : merge as ((lo1, hi2, n) : bs')
      | otherwise =
          (lo1, min hi1 hi2, n + m) : case compare hi1 hi2 of
            LT -> merge as' ((Just $ fromJust' hi1 + 1, hi2, n) : bs')
            EQ -> merge as' bs'
            GT -> merge ((Just $ fromJust' hi2 + 1, hi1, m) : as') bs'
    merge as [] = as
    merge [] bs = bs
    get m ((lo, hi, n) : as)
      | lo <= Just m, Just' m <= hi = n
      | otherwise = get m as
    get _ _ = 0
