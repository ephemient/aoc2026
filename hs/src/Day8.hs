{-# LANGUAGE OverloadedStrings #-}

module Day8 (part1, part2) where

import Data.Text (Text)
import Data.Text qualified as T
import Data.Text.Read qualified as T

part1, part2 :: Text -> Maybe String
part1 = solve 0
part2 = solve 100000000000000

solve :: Int -> Text -> Maybe String
solve offset input = do
  [line1, line2, line3] <- pure $ T.lines input
  seed <- T.stripPrefix "Seed: " line1
  Right (start, T.Empty) <- T.decimal <$> T.stripPrefix "Password start: " line2
  Right (len, T.Empty) <- T.decimal <$> T.stripPrefix "Password length: " line3
  let f i
        | i <= T.length seed = T.index seed $ i - 1
        | otherwise = f $ T.length seed + (n + 1) * (n + 4) `div` 2 - i
        where
          n = floor $ sqrt (0.25 + 2 * fromIntegral (i - T.length seed - 1)) - 0.5
  pure $ map f [offset + start .. offset + start + len - 1]
