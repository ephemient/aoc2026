{-# LANGUAGE MultiWayIf #-}
{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE PatternSynonyms #-}

module Day5 (Parsed, parse, part1, part2) where

import Data.Char (digitToInt, isDigit)
import Data.IntSet qualified as IS (elems, empty, foldl', fromList, isSubsetOf, singleton, union, unions)
import Data.List (find)
import Data.Maybe (catMaybes, fromJust)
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

part1, part2 :: Parsed -> Int
part1 (Operations operations) = IS.foldl' (+) 0 . IS.unions . take 4 . iterate apply $ IS.singleton 0
  where
    apply values = IS.fromList [operation value | operation <- operations, value <- IS.elems values]
part2 (Operations operations) =
  IS.foldl' (+) 0 . snd . fromJust . find (uncurry IS.isSubsetOf) . zip valuesList $
    scanl IS.union IS.empty valuesList
  where
    valuesList = iterate apply $ IS.singleton 0
    apply values =
      IS.fromList $
        filter (< 10000) [operation value | operation <- operations, value <- IS.elems values]
