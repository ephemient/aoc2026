module Day1 (day1) where

import Data.IntMap qualified as IM (fromListWith, toList)
import Data.List (sortOn)
import Data.Text (Text)
import Data.Text qualified as T (lines)
import Data.Text.Read qualified as T (decimal)

day1 :: (Ord a) => (Int -> a) -> Text -> Either String Int
day1 k =
  fmap (product . take 3 . map fst . sortOn (k . snd) . IM.toList . IM.fromListWith (+) . map (,1))
    . mapM (fmap fst . T.decimal)
    . T.lines
