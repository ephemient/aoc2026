{-# LANGUAGE OverloadedStrings #-}

module Day7Spec (spec) where

import Data.Text (Text)
import Data.Text qualified as T (unlines)
import Data.Void (Void)
import Day7 (Pair (Pair), parser, part1)
import Test.HUnit.Lang (assertFailure)
import Test.Hspec (Spec, beforeAll, describe, it, shouldBe)
import Text.Megaparsec (eof, errorBundlePretty, runParser)

example :: Text
example =
  T.unlines
    [ "A is at 10606,13707",
      "B is +17,-161 from A",
      "C is -91,+60 from D",
      "E is at 10379,13888",
      "G is +0,-0 from H",
      "SHOVEL is between F and C",
      "F is at 9960,13817",
      "D is between E and B"
    ]

spec :: Spec
spec = beforeAll parse $ do
  describe "part 1" $ do
    it "examples" $ \parsed -> do
      part1 parsed `shouldBe` Just (Pair 10185 13797)
  where
    parse = either (assertFailure . errorBundlePretty) pure $ runParser @Void (parser <* eof) "" example
