{-# LANGUAGE OverloadedStrings #-}

module Day6Spec (spec) where

import Data.Text (Text)
import Data.Text qualified as T (unlines)
import Data.Void (Void)
import Day6 (Part2 (..), parser, part1, part2')
import Test.HUnit.Lang (assertFailure)
import Test.Hspec (Spec, beforeAll, describe, it, shouldBe)
import Text.Megaparsec (eof, errorBundlePretty, runParser)

example :: Text
example =
  T.unlines
    [ "7-8",
      "6-9,8",
      "1-4,6",
      "5-7,6,2",
      "9-2,4",
      "3-1",
      "8-3"
    ]

spec :: Spec
spec = beforeAll parse $ do
  describe "part 1" $ do
    it "examples" $ \parsed -> do
      part1 parsed `shouldBe` Just 6
  describe "part 2" $ do
    it "examples" $ \parsed -> do
      part2 parsed `shouldBe` Just (12, 22)
  where
    parse = either (assertFailure . errorBundlePretty) pure $ runParser @Void (parser <* eof) "" example
    part2 = part2' Part2 {point1 = (11, 20), point2 = (10, 22), point3 = (12, 20), target = 7}
