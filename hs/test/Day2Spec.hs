{-# LANGUAGE OverloadedStrings #-}

module Day2Spec (spec) where

import Day2 (part1, part2)
import Test.Hspec (Spec, describe, it, shouldBe)

spec :: Spec
spec = do
  describe "part 1" $ do
    it "examples" $ do
      part1 "obbvb" `shouldBe` 16
      part1 "roygbv" `shouldBe` 11
      part1 "vbgyor" `shouldBe` 30
      part1 "vvvvvv" `shouldBe` 35
  describe "part 2" $ do
    it "examples" $ do
      part2 "rybryb" `shouldBe` 32
      part2 "vrvbvg" `shouldBe` 33
      part2 "groovyyoyo" `shouldBe` 55
      part2 "roygbvroygbvroygbv" `shouldBe` 103
