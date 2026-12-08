{-# LANGUAGE OverloadedStrings #-}

module Day8 (part1, part2) where

import Data.Text (Text)
import Data.Text qualified as T
import Data.Text.Read qualified as T

part1, part2 :: Text -> Maybe String
part1 = solve (-1)
part2 = solve 99999999999999

solve :: Int -> Text -> Maybe String
solve offset input = do
  [line1, line2, line3] <- pure $ T.lines input
  seed <- T.stripPrefix "Seed: " line1
  Right (start, T.Empty) <- T.decimal <$> T.stripPrefix "Password start: " line2
  Right (len, T.Empty) <- T.decimal <$> T.stripPrefix "Password length: " line3
  let f i
        | i < T.length seed = T.index seed i
        | otherwise = f $ 2 * n - k
        where
          n = floor $ sqrt (0.25 + 2 * fromIntegral (i - T.length seed)) - 0.5
          k = i - (T.length seed + n * (n + 1) `div` 2)
  pure $ map f [offset + start .. offset + start + len - 1]
