{-# LANGUAGE OverloadedStrings #-}

module Day3Spec (spec) where

import Data.Text qualified as T (unlines)
import Day3 (part1, part2)
import Test.Hspec (Spec, describe, it, shouldBe)

spec :: Spec
spec = do
  describe "part 1" $ do
    it "examples" $ do
      part1 (T.unlines ["#...#", ".....", ".....", ".....", "#...#"]) `shouldBe` 1
      part1 (T.unlines [".#..#", ".....", ".....", ".#..#", "....."]) `shouldBe` 1
      part1 (T.unlines [".....", ".....", ".##..", ".##..", "....."]) `shouldBe` 1
      part1 (T.unlines ["#.###", ".##.#", "##.##", ".#.#.", ".##.#"]) `shouldBe` 1
      part1 (T.unlines ["#..#", ".##.", ".##.", "#..#"]) `shouldBe` 2
      part1 (T.unlines ["#...#", ".....", "..#.#", ".....", "#.#.#"]) `shouldBe` 2
      part1 (T.unlines ["#...#..", ".......", "..#...#", ".......", "#...#..", ".......", "..#...#"]) `shouldBe` 2
      part1 (T.unlines [".##..", ".##.#", ".....", "#.##.", "..##."]) `shouldBe` 2
      part1 (T.unlines ["#.#.#", ".....", "#.#.#", ".....", "#.#.#"]) `shouldBe` 5
      part1 (T.unlines ["#####", "#####", "#####", "#####", "#####"]) `shouldBe` 30
  describe "part 2" $ do
    it "examples" $ do
      part2 (T.unlines ["#...#", ".....", ".....", ".....", "#...#"]) `shouldBe` 1
      part2 (T.unlines [".#...", "....#", ".....", "#....", "...#."]) `shouldBe` 1
      part2 (T.unlines ["..#..", ".....", "#...#", ".....", "..#.."]) `shouldBe` 1
      part2 (T.unlines ["....#..", ".......", "#......", ".......", "......#", ".......", "..#...."]) `shouldBe` 1
      part2 (T.unlines ["#..#..#", ".......", ".......", "#..#..#", ".......", ".......", "#..#..#"]) `shouldBe` 6
      part2 (T.unlines ["..#....", "....#..", ".#....#", "...#...", "#....#.", "..#....", "....#.."]) `shouldBe` 6
      part2 (T.unlines ["#.###", ".##.#", "##.##", ".#.#.", ".##.#"]) `shouldBe` 5
      part2 (T.unlines ["#######", "#######", "#######", "#######", "#######", "#######", "#######"]) `shouldBe` 196
