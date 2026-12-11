module Main (main) where

import Control.Arrow ((&&&))
import Control.Monad (forM_)
import Data.List (find)
import Data.Maybe (fromMaybe)
import Data.Set qualified as Set (fromList, member)
import Data.Text (Text)
import Data.Text.IO qualified as TIO (readFile)
import Data.Void (Void)
import Day1 qualified (part1, part2)
import Day11 qualified (part1, part2)
import Day2 qualified (part1, part2)
import Day3 qualified (part1, part2)
import Day4 qualified (part1, part2)
import Day5 qualified (part1, part2)
import Day6 qualified (parser, part1, part2)
import Day7 qualified (parser, part1, part2)
import Day8 qualified (part1, part2)
import System.Environment (getArgs, lookupEnv)
import System.FilePath (combine)
import Text.Megaparsec (eof, errorBundlePretty, runParser)

getDayInput :: Int -> IO Text
getDayInput day = do
  dataDir <- fromMaybe "." . find (not . null) <$> lookupEnv "AOC2026_DATADIR"
  TIO.readFile . combine dataDir $ "day" <> show day <> ".txt"

days :: [(Int, String, Text -> IO ())]
days =
  [ run 1 (either putStrLn print) [Day1.part1, Day1.part2],
    run 2 print [Day2.part1, Day2.part2],
    run 3 print [Day3.part1, Day3.part2],
    run 4 print [Day4.part1, Day4.part2],
    run 5 (either (putStr . errorBundlePretty) print) [Day5.part1, Day5.part2],
    run 6 (either (putStr . errorBundlePretty) $ both putStrLn) $
      [runParser @Void ((maybe "⊥" show . Day6.part1 &&& maybe "⊥" showTuple . Day6.part2) <$> Day6.parser <* eof) ""],
    run 7 (either (putStr . errorBundlePretty) . both $ putStrLn . maybe "⊥" showTuple) $
      [runParser @Void ((Day7.part1 &&& Day7.part2) <$> Day7.parser <* eof) ""],
    run 8 (putStrLn . fromMaybe "⊥") [Day8.part1, Day8.part2],
    run 11 print [Day11.part1, Day11.part2]
  ]
  where
    run day showIO funcs = (day, show day, run' showIO funcs)
    run' showIO funcs input = mapM_ (showIO . ($ input)) funcs
    both f (a, b) = f a >> f b
    showTuple (a, b) = shows a $ ',' : show b

main :: IO ()
main = do
  args <- Set.fromList <$> getArgs
  let days' = [spec | spec@(_, name, _) <- days, name `Set.member` args]
  forM_ (if null days' then days else days') $ \(day, name, run) -> do
    putStrLn $ "Day " <> name
    run =<< getDayInput day
    putStrLn ""
