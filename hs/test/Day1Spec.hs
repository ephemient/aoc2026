{-# LANGUAGE OverloadedStrings #-}

module Day1Spec (spec) where

import Data.Text (Text)
import Data.Text qualified as T (unlines)
import Day1 (part1, part2)
import Test.Hspec (Spec, describe, it, shouldBe)

example :: Text
example =
  T.unlines
    [ "57",
      "57",
      "55",
      "57",
      "76",
      "78",
      "57",
      "45",
      "43",
      "78",
      "43",
      "76",
      "43",
      "78",
      "57",
      "45",
      "57",
      "76",
      "43",
      "43",
      "76"
    ]

spec :: Spec
spec = do
  describe "part 1" $ do
    it "examples" $ do
      part1 example `shouldBe` Right 186276
  describe "part 2" $ do
    it "examples" $ do
      part2 example `shouldBe` Right 193050
