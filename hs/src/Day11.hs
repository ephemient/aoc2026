{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE PatternSynonyms #-}
{-# LANGUAGE RecordWildCards #-}

module Day11 (part1, part2) where

import Data.List (unsnoc)
import Data.Text (Text)
import Data.Text qualified as T (breakOn, lines, unpack, words, pattern Empty)
import Data.Text.Read qualified as T (decimal, signed)

data Range a = Range (Maybe a) (Maybe' a) deriving (Functor)

-- | Isomorphic to 'Maybe' but with comparison in the opposite order.
data Maybe' a = Just' a | Nothing' deriving (Eq, Functor, Ord)

toMaybe :: Maybe' a -> Maybe a
toMaybe (Just' a) = Just a
toMaybe _ = Nothing

toMaybe' :: Maybe a -> Maybe' a
toMaybe' = maybe Nothing' Just'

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
part2 = get (2026 :: Int) . eval Handler {..} [(Range Nothing Nothing', 1)]
  where
    handleIfLt f value acc = merge (setMin value acc) . f $ setMax (value - 1) acc
    handleIfGt f value acc = merge (setMax value acc) . f $ setMin (value + 1) acc
    handleAdd value acc = [((+ value) <$> range, n) | (range, n) <- acc]
    handleSub value acc =
      [ (Range ((value -) <$> toMaybe hi) ((value -) <$> toMaybe' lo), n)
      | (Range lo hi, n) <- reverse acc
      ]
    setMin lo ranges
      | (Range lo' hi, n) : ranges' <- dropWhile (\(Range _ hi, _) -> hi < Just' lo) ranges =
          (Range (max lo' $ Just lo) hi, n) : ranges'
      | otherwise = []
    setMax hi ranges
      | Just (ranges', (Range lo hi', n)) <- unsnoc $ takeWhile (\(Range lo _, _) -> lo <= Just hi) ranges =
          ranges' ++ [(Range lo (min hi' $ Just' hi), n)]
      | otherwise = []
    merge as@(a@(Range lo1 hi1, m) : as') bs@(b@(Range lo2 hi2, n) : bs') =
      case compare lo1 lo2 of
        LT -> case (hi1, lo2) of
          (Just' hi, Just lo) | hi < lo -> a : merge as' bs
          (_, Just lo) -> (Range lo1 (Just' $ lo - 1), m) : merge ((Range lo2 hi1, m) : as') bs
          _ -> error "unreachable"
        EQ -> case compare hi1 hi2 of
          LT -> case hi1 of
            Just' hi -> (Range lo1 hi1, m + n) : merge as' ((Range (Just $ hi + 1) hi2, n) : bs')
            _ -> error "unreachable"
          EQ -> (Range lo1 hi1, m + n) : merge as' bs'
          GT -> case hi2 of
            Just' hi -> (Range lo1 hi2, m + n) : merge ((Range (Just $ hi + 1) hi1, m) : as') bs'
            _ -> error "unreachable"
        GT -> case (hi2, lo1) of
          (Just' hi, Just lo) | hi < lo -> b : merge as bs'
          (_, Just lo) -> (Range lo2 (Just' $ lo - 1), n) : merge as ((Range lo1 hi2, n) : bs')
          _ -> error "unreachable"
    merge as [] = as
    merge [] bs = bs
    get m ((Range lo hi, n) : as)
      | lo <= Just m, Just' m <= hi = n
      | otherwise = get m as
    get _ _ = 0
