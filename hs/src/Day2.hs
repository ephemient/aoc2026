{-# LANGUAGE OverloadedStrings #-}

module Day2 (part1, part2) where

import Data.Text (Text)
import Data.Text qualified as T (findIndex, foldl')

part1, part2 :: Text -> Int
part1 = T.foldl' go 0
  where
    go pos ch
      | Just r <- T.findIndex (== ch) "roygbv" =
          (pos + 6 - r) `div` 6 * 6 + r
    go pos _ = pos
part2 = proj . T.foldl' go (0, 0)
  where
    proj (n, r) = 6 * n - r
    go k ch
      | Just r' <- T.findIndex (== ch) "rvbgyo" =
          let (!n, !r) = k in (n + 1, max r r')
    go k _ = k
