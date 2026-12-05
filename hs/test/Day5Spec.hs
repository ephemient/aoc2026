{-# LANGUAGE OverloadedStrings #-}

module Day5Spec (spec) where

import Data.Text (Text)
import Day5 (parse, part1, part2)
import Test.Hspec (Spec, describe, it, shouldBe)

example :: Text
example = "[9] [*9] [/2] [1->9] [oct] [bksp]\n"

spec :: Spec
spec = do
  describe "part 1" $ do
    it "examples" $ do
      part1 (parse example) `shouldBe` 4268
  describe "part 2" $ do
    it "examples" $ do
      part2 (parse example) `shouldBe` 35332647
