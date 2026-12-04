module Day4 (part1, part2) where

import Data.Maybe (fromMaybe, listToMaybe)
import Data.Text (Text)
import Data.Text qualified as T (all, chunksOf, filter, head, length, lines, null, transpose)

part1, part2 :: Text -> Int
part1 = sum . map part2 . T.lines
part2 input =
  fromMaybe 0 $
    listToMaybe
      [ x
      | let input' = T.filter (/= '\n') input,
        x <- [1 .. T.length input'],
        let ok t = T.null t || T.all (== T.head t) t,
        all (ok . T.filter (/= '?')) . T.transpose $ T.chunksOf x input'
      ]
