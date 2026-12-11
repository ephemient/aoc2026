{-# LANGUAGE OverloadedStrings #-}

module Day11Spec (spec) where

import Data.Text (Text)
import Data.Text qualified as T (unlines)
import Day11 (part1, part2)
import Test.Hspec (Spec, describe, it, shouldBe)

example :: Text
example =
  T.unlines
    [ "acc = acc + 48 if acc < 460",
      "acc = 1538 - acc",
      "acc = 2109 - acc if acc > 1055",
      "acc = acc + 513",
      "acc = acc + -8 if acc > 1554",
      "acc = 3937 - acc",
      "acc = 4773 - acc if acc > 2385",
      "acc = acc + 1 if acc > 2380",
      "acc = 4765 - acc if acc < 2382",
      "acc = acc + -1 if acc < 2384",
      "acc = 4769 - acc if acc < 2385",
      "acc = acc + -359"
    ]

spec :: Spec
spec = do
  describe "part 1" $ do
    it "examples" $ do
      part1 example `shouldBe` 3545
  describe "part 2" $ do
    it "examples" $ do
      part2 example `shouldBe` 40
