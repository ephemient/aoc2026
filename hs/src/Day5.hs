{-# LANGUAGE BlockArguments #-}
{-# LANGUAGE OverloadedStrings #-}

module Day5 (part1, part2) where

import Data.IntSet qualified as IS (empty, foldl', insert, member)
import Data.String (IsString)
import Data.Text (Text)
import Data.Void (Void)
import Numeric (showOct)
import Text.Megaparsec (MonadParsec, ParseErrorBundle, Token, Tokens, between, chunk, eof, runParser, sepEndBy, single, try, (<|>))
import Text.Megaparsec.Char (digitChar, space)
import Text.Megaparsec.Char.Lexer (decimal)

newtype Parsed = Operations [Int -> Int]

parser :: (MonadParsec e s m, IsString (Tokens s), Token s ~ Char) => m Parsed
parser =
  Operations
    <$> between (single '[') (single ']') do
      try do
        (old, new) <- (,) <$> digitChar <* chunk "->" <*> digitChar
        pure $ read . map (\c -> if c == old then new else c) . show
        <|> (\d x -> 10 * x + d) <$> decimal
        <|> single '*' *> ((*) <$> decimal)
        <|> single '/' *> (flip div <$> decimal)
        <|> read . flip showOct "" <$ chunk "oct"
        <|> (`div` 10) <$ chunk "bksp"
      `sepEndBy` space

solve :: (Int -> Bool) -> (Int -> Bool) -> Parsed -> Int
solve ckdepth ckvalue (Operations operations) = go IS.empty [(0, 0)] []
  where
    go values ((value, depth) : h) t
      | value `IS.member` values = go values h t
      | ckdepth depth' =
          go (IS.insert value values) h $
            [(value', depth') | operation <- operations, let value' = operation value, ckvalue value'] ++ t
      | otherwise = go (IS.insert value values) h t
      where
        depth' = depth + 1
    go values _ t@(_ : _) = go values (reverse t) []
    go values _ _ = IS.foldl' (+) 0 values

part1, part2 :: Text -> Either (ParseErrorBundle Text Void) Int
part1 = runParser (solve (<= 3) (const True) <$> parser <* eof) ""
part2 = runParser (solve (const True) (<= 9999) <$> parser <* eof) ""
