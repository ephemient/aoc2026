module Day3 (part1, part2) where

import Data.Functor ((<&>))
import Data.List (tails, (!?))
import Data.Maybe (maybeToList)
import Data.Text (Text)
import Data.Text qualified as T (drop, index, length, lines, unpack)

part1, part2 :: Text -> Int
part1 input =
  length
    [ ()
    | row : rest <- tails $ T.lines input,
      (i, '#') <- zip [0 ..] $ T.unpack row,
      (j, row') <- zip [i + 1 .. T.length row - 1] rest,
      row `T.index` j == '#',
      row' `T.index` i == '#',
      row' `T.index` j == '#'
    ]
part2 input =
  length
    [ ()
    | rows@(row : _) <- tails $ T.lines input,
      (x0, '#') <- zip [0 ..] $ T.unpack row,
      (dy, rows'@(row' : _)) <- zip [0 .. x0] $ tails rows,
      (x1, '#') <- zip [x0 + 1 ..] $ T.unpack $ T.drop (x0 + 1) row',
      let dx = x1 - x0,
      '#' <- maybeToList $ rows !? dx <&> flip T.index (x0 - dy),
      '#' <- maybeToList $ rows' !? dx <&> flip T.index (x1 - dy)
    ]
