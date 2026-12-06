module Day6 (Parsed, Part2 (..), parser, part1, part2, part2') where

import Control.Monad (when)
import Data.IntMap (IntMap)
import Data.IntMap qualified as IM (assocs, empty, findWithDefault, fromListWith, insert, keys, keysSet, member, null, unionsWith, (!), (!?))
import Data.IntSet (IntSet)
import Data.IntSet qualified as IS (elems, empty, fromDistinctAscList, fromList, isSubsetOf, member, singleton, size)
import Data.List (minimumBy)
import Data.Maybe (listToMaybe)
import Data.Ord (comparing)
import Data.String (IsString)
import Text.Megaparsec (MonadParsec, Stream (Token, Tokens), sepBy1, sepEndBy, single)
import Text.Megaparsec.Char (newline)
import Text.Megaparsec.Char.Lexer (decimal)

data Parsed = Parsed
  { edges :: IntMap IntSet,
    corners :: IntSet,
    sides :: IntSet
  }

parser :: (MonadParsec e s m, MonadFail m, IsString (Tokens s), Token s ~ Char) => m Parsed
parser = do
  input <- ((,) <$> decimal <* single '-' <*> (decimal `sepBy1` single ',')) `sepEndBy` newline
  let edges = IM.fromListWith (<>) $ do
        (a, bs) <- input
        (a, IS.fromList bs) : [(b, IS.singleton a) | b <- bs]
      ranks = IM.fromListWith (<>) [(IS.size bs, IS.singleton a) | (a, bs) <- IM.assocs edges]
  when (not $ IM.keysSet ranks `IS.isSubsetOf` IS.fromDistinctAscList [2 .. 4]) $ fail "Invalid input"
  pure Parsed {edges, corners = IM.findWithDefault IS.empty 2 ranks, sides = IM.findWithDefault IS.empty 3 ranks}

distances :: IntMap IntSet -> [Int] -> IntMap Int
distances edges starts = go IM.empty [(start, 0) | start <- starts] []
  where
    go k ((a, d) : h) t
      | a `IM.member` k = go k h t
      | otherwise = go (IM.insert a d k) h $ [(b, d + 1) | b <- maybe [] IS.elems $ edges IM.!? a] ++ t
    go k _ t@(_ : _) = go k (reverse t) []
    go k _ _ = k

part1 :: Parsed -> Maybe Int
part1 Parsed {edges, corners}
  | IM.null edges = Nothing
  | otherwise = Just $ minimumBy (comparing (cornerDistances IM.!?)) $ IM.keys edges
  where
    cornerDistances = IM.unionsWith max [distances edges [corner] | corner <- IS.elems corners]

data Part2 = Part2
  { point1 :: (Int, Int),
    point2 :: (Int, Int),
    point3 :: (Int, Int),
    target :: Int
  }

part2' :: Part2 -> Parsed -> Maybe (Int, Int)
part2' Part2 {point1 = (p1x, p1y), point2 = (p2x, p2y), point3 = (p3x, p3y), target} Parsed {edges, corners, sides}
  | corner : _ <- IS.elems corners,
    axes <- axis [] corner <$> IS.elems (edges IM.! corner),
    all ((IS.fromList [1, 2, 3, target] `IS.isSubsetOf`) . IM.keysSet) axes = listToMaybe $ do
      [x, y] <- [axes, reverse axes]
      (mx, my) <- (,) <$> [1, -1] <*> [1, -1]
      let dx = p1x - mx * x IM.! 1
          dy = p1y - my * y IM.! 1
      [ (mx * x IM.! target + dx, my * y IM.! target + dy)
        | mx * x IM.! 2 + dx == p2x,
          my * y IM.! 2 + dy == p2y,
          mx * x IM.! 3 + dx == p3x,
          my * y IM.! 3 + dy == p3y
        ]
  | otherwise = Nothing
  where
    axis k a b
      | b `IS.member` sides,
        [c] <- [c | c <- IS.elems $ edges IM.! b, c /= a, c `IS.member` sides || c `IS.member` corners] =
          axis (a : k) b c
      | otherwise = distances edges $ a : b : k

part2 :: Parsed -> Maybe (Int, Int)
part2 = part2' Part2 {point1 = (47, 30), point2 = (29, 59), point3 = (56, 35), target = 2026}
