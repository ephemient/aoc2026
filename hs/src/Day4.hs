module Day4 (part1, part2) where

import Control.Arrow (first)
import Data.Maybe (fromMaybe, listToMaybe)
import Data.Text (Text)
import Data.Text qualified as T (all, chunksOf, filter, length, lines, transpose, uncons)

part1, part2 :: Text -> Int
part1 = sum . map solve1 . T.lines
part2 = solve1 . T.filter (/= '\n')

solve1 :: Text -> Int
solve1 input =
  fromMaybe 0 . listToMaybe $
    filter (all ok . T.transpose . flip T.chunksOf input) [1 .. T.length input]
  where
    ok = maybe True (uncurry T.all . first (==)) . T.uncons . T.filter (/= '?')
