module Day2 (part1, part2) where

import Data.List (sortOn)
import Data.Text (Text)
import Data.Text qualified as T (foldl, pack, unpack)

part1, part2 :: Text -> Int
part1 = T.foldl go 0
  where
    go pos ch
      | Just r <- colorIndex ch =
          (pos + 6 - r) `div` 6 * 6 + r
      | otherwise = pos
part2 = part1 . T.pack . sortOn k . T.unpack
  where
    k = fmap ((`mod` 6) . (6 -)) . colorIndex

colorIndex :: Char -> Maybe Int
colorIndex 'r' = Just 0
colorIndex 'o' = Just 1
colorIndex 'y' = Just 2
colorIndex 'g' = Just 3
colorIndex 'b' = Just 4
colorIndex 'v' = Just 5
colorIndex _ = Nothing
