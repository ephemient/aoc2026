{-# LANGUAGE OverloadedStrings #-}

module Day5Spec (spec) where

import Data.Text (Text)
import Data.Void (Void)
import Day5 (parser, part1, part2)
import Test.HUnit.Lang (assertFailure)
import Test.Hspec (Spec, beforeAll, describe, it, shouldBe)
import Text.Megaparsec (eof, errorBundlePretty, runParser)

example :: Text
example = "[9] [*9] [/2] [1->9] [oct] [bksp]\n"

spec :: Spec
spec = beforeAll parse $ do
  describe "part 1" $ do
    it "examples" $ \parsed -> do
      part1 parsed `shouldBe` 4268
  describe "part 2" $ do
    it "examples" $ \parsed -> do
      part2 parsed `shouldBe` 35332647
  where
    parse = either (assertFailure . errorBundlePretty) pure $ runParser @Void (parser <* eof) "" example
