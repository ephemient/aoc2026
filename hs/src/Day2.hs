module Day2 (part1, part2) where

import Data.Text (Text)
import Data.Text qualified as T (foldl')

part1, part2 :: Text -> Int
part1 = T.foldl' go 0
  where
    go pos ch
      | Just r <- colorIndex ch =
          (pos + 6 - r) `div` 6 * 6 + r
      | otherwise = pos
part2 = proj . T.foldl' go (0, 0)
  where
    proj (n, r) = 6 * n - r
    go k@(!n, !r) ch
      | Just r' <- colorIndex ch =
          (n + 1, max r r')
      | otherwise = k

colorIndex :: Char -> Maybe Int
colorIndex 'r' = Just 0
colorIndex 'o' = Just 1
colorIndex 'y' = Just 2
colorIndex 'g' = Just 3
colorIndex 'b' = Just 4
colorIndex 'v' = Just 5
colorIndex _ = Nothing
