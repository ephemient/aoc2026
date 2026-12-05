{-# LANGUAGE MultiWayIf #-}
{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE PatternSynonyms #-}

module Day5 (Parsed, parse, part1, part2) where

import Data.Char (digitToInt, isDigit)
import Data.IntSet qualified as IS (empty, foldl', insert, member)
import Data.Maybe (catMaybes)
import Data.Text (Text)
import Data.Text qualified as T (words, pattern Empty, pattern (:<), pattern (:>))
import Numeric (showOct)

newtype Parsed = Operations [Int -> Int]

parse :: Text -> Parsed
parse input =
  Operations $
    catMaybes
      [ if
          | ch T.:< T.Empty <- word, isDigit ch -> Just $ (+ digitToInt ch) . (* 10)
          | '*' T.:< ch T.:< T.Empty <- word, isDigit ch -> Just (* digitToInt ch)
          | '/' T.:< ch T.:< T.Empty <- word, isDigit ch -> Just (`div` digitToInt ch)
          | c T.:< ("->" T.:> d) <- word -> Just $ read . map (\e -> if c == e then d else e) . show
          | "oct" <- word -> Just $ read . flip showOct ""
          | "bksp" <- word -> Just (`div` 10)
          | otherwise -> Nothing
      | '[' T.:< (word T.:> ']') <- T.words input
      ]

solve :: (Int -> Bool) -> (Int -> Bool) -> Parsed -> Int
solve ckdepth ckvalue (Operations operations) = go IS.empty [(0, 0)] []
  where
    go values ((value, depth) : h) t
      | value `IS.member` values = go values h t
      | ckdepth depth' =
          go (IS.insert value values) h $
            [(value', depth') | operation <- operations, let value' = operation value, ckvalue value'] ++ t
      | otherwise = go (IS.insert value values) h t
      where
        depth' = depth + 1
    go values _ t@(_ : _) = go values (reverse t) []
    go values _ _ = IS.foldl' (+) 0 values

part1, part2 :: Parsed -> Int
part1 = solve (<= 3) (const True)
part2 = solve (const True) (<= 9999)
