{-# LANGUAGE OverloadedStrings #-}

module Day4Spec (spec) where

import Data.Text (Text)
import Data.Text qualified as T (unlines)
import Day4 (part1, part2)
import Test.Hspec (Spec, describe, it, shouldBe)

example1, example2 :: Text
example1 =
  T.unlines
    [ "rgbrgbrgbr",
      "?rv",
      "o??v???y",
      "??bg?v??",
      "??b?????",
      "???"
    ]
example2 =
  T.unlines
    [ "rro??",
      "?g",
      "?g???",
      "??r?????",
      "??g?",
      "??",
      "yy?v?o",
      "???v",
      "b?g??",
      "?y??v?or",
      "????r?o",
      "??",
      "?????",
      "?r??v?r"
    ]

spec :: Spec
spec = do
  describe "part 1" $ do
    it "examples" $ do
      part1 example1 `shouldBe` 16
  describe "part 2" $ do
    it "examples" $ do
      part2 example2 `shouldBe` 16
