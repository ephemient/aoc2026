{-# LANGUAGE OverloadedStrings #-}

module Day7 (Row, parser, part1, part2) where

import Control.Applicative ((<|>))
import Control.Monad (join)
import Data.Char (isAlphaNum)
import Data.Either (partitionEithers)
import Data.Functor ((<&>))
import Data.Map (Map)
import Data.Map qualified as M (assocs, delete, filter, findWithDefault, fromList, fromListWith, keys, keysSet, lookupMin, mapEitherWithKey, singleton, unionWith, (!?))
import Data.Ratio (Ratio, denominator, numerator, (%))
import Data.Set qualified as S (elems, empty, insert, member)
import Data.String (IsString)
import Data.Text (Text)
import Text.Megaparsec (MonadParsec (takeWhile1P), Stream (Token, Tokens), choice, chunk, sepEndBy, single)
import Text.Megaparsec.Char (newline)
import Text.Megaparsec.Char.Lexer (decimal, signed)

data Pair a = Pair !a !a deriving (Eq, Functor)

data Row f key value = Row (f value) (Map key value) deriving (Functor)

instance (Num a) => Num (Pair a) where
  Pair a b + Pair c d = Pair (a + c) (b + d)
  Pair a b * Pair c d = Pair (a * c) (b * d)
  abs (Pair a b) = Pair (abs a) (abs b)
  signum (Pair a b) = Pair (signum a) (signum b)
  fromInteger a = join Pair $ fromInteger a
  negate (Pair a b) = Pair (-a) (-b)

instance (Show a) => Show (Pair a) where
  showsPrec _ (Pair a b) = shows a . (',' :) . shows b

parser :: (MonadParsec e s m, IsString (Tokens s), Token s ~ Char, Integral a, Num a) => m [Row Pair (Tokens s) a]
parser = line `sepEndBy` newline
  where
    word = takeWhile1P (Just "name") isAlphaNum
    number = signed (pure ()) decimal
    pair = Pair <$> number <* single ',' <*> number
    line = do
      name <- word
      choice
        [ chunk " is at " *> pair <&> flip Row (M.singleton name 1),
          do
            name1 <- chunk " is between " *> word
            name2 <- chunk " and " *> word
            pure . Row 0 $ M.fromList [(name, 2), (name1, -1), (name2, -1)],
          do
            c <- chunk " is " *> pair
            name' <- chunk " from " *> word
            pure . Row c $ M.fromList [(name, 1), (name', -1)]
        ]

solve :: (Functor f, Ord key, Num value, Integral value, Num (f (Ratio value))) => key -> [Row f key value] -> Maybe (f (Ratio value))
solve root rows = solve' root rows'
  where
    related = M.fromListWith (<>) $ do
      Row _ vec <- rows
      let keys = M.keysSet vec
      (,keys) <$> S.elems keys
    allRelated seen key
      | key `S.member` seen = seen
      | otherwise = foldl' allRelated (S.insert key seen) $ M.findWithDefault S.empty key related
    relevantKeys = allRelated S.empty root
    rows' = [(% 1) <$> row | row@(Row _ vec) <- rows, any (`S.member` relevantKeys) $ M.keys vec]

solve' :: (Functor f, Ord key, Eq value, Fractional value, Num (f value)) => key -> [Row f key value] -> Maybe (f value)
solve' root rows =
  solved' M.!? root
    <|> if not $ null solved
      then solve' root unsolved'
      else do
        Row c0 vec0 : rows' <- pure rows
        (key0, scale0) <- M.lookupMin $ M.delete root vec0
        solve'
          root
          [ Row (c + fmap (m *) c0) . M.filter (/= 0) . M.unionWith (+) vec $ (m *) <$> vec0
          | Row c vec <- rows',
            let m = M.findWithDefault 0 key0 vec / negate scale0
          ]
  where
    (solved, unsolved) =
      partitionEithers
        [ case M.assocs vec of
            [(key, scale)] -> Left (key, fmap (/ scale) c)
            _ -> Right row
        | row@(Row c vec) <- rows
        ]
    solved' = M.fromList solved
    unsolved' =
      [ Row (c - sum c') vec'
      | Row c vec <- unsolved,
        let f key scale
              | Just value <- solved' M.!? key = Left $ (scale *) <$> value
              | otherwise = Right scale
            (c', vec') = M.mapEitherWithKey f vec
      ]

checkIntegralPair :: (Eq a, Num a) => Pair (Ratio a) -> Maybe (a, a)
checkIntegralPair (Pair a b)
  | 1 <- denominator a, 1 <- denominator b = Just (numerator a, numerator b)
  | otherwise = Nothing

part1, part2 :: [Row Pair Text Int] -> Maybe (Int, Int)
part1 rows = solve "SHOVEL" rows >>= checkIntegralPair
part2 rows = solve "X" rows >>= checkIntegralPair
