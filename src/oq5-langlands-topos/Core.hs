{-# LANGUAGE ScopedTypeVariables #-}
-- |
-- Module      : Core
-- Description : Toy datatypes for the OQ5 Langlands topos paper (Volume IV).
--
-- This module provides finite-N approximations of:
--   * 'LightProfinite'  — a light profinite set, modelled by a sequence
--                         of finite sets with cofiltering surjections;
--   * 'CondensedSet'    — a presheaf on 'LightProfinite' valued in 'Set';
--   * 'CohesiveSheaf'   — a sheaf in the cohesive subcategory, i.e.\ a
--                         'CondensedSet' that is the colimit of its
--                         finite-truncation values.
--
-- These are illustrative; they do not realise the full $(\infty,1)$-topos
-- structure (which is impossible at the level of finite computation).
module Core
  ( -- * Light profinite sets (toy)
    LightProfinite, lpName, lpStrata
  , mkLightProfinite, lpDepth, lpStratum
    -- * Condensed sets (toy)
  , CondensedSet, runCondensedSet
  , mkCondensedSet, csEval
    -- * Cohesive sheaves (toy)
  , CohesiveSheaf, csUnderlying, csStratumEval
  , liftCohesive, isCohesive
    -- * Cantor profinite test set
  , cantorProfinite
  ) where

import Data.List (nub, sort)
import qualified Data.Map.Strict as Map
import Data.Map.Strict (Map)

-- ---------------------------------------------------------------------------
-- Light profinite sets (toy)
-- ---------------------------------------------------------------------------

-- | A toy light profinite set, presented as a finite cofiltering tower.
-- The 'lpStrata' field gives the finite sets at each depth, and we
-- understand the 'LightProfinite' to be the (formal) inverse limit.
-- Each stratum is a list of distinguishable points (we use 'Int' as
-- the alphabet).
data LightProfinite = LightProfinite
  { lpName   :: !String
  , lpStrata :: ![[Int]]   -- noncoherent: only depth count + cardinality matter
  } deriving (Eq, Ord)

instance Show LightProfinite where
  show lp = "LP{" ++ lpName lp ++ ", depth=" ++ show (lpDepth lp) ++ "}"

-- | Smart constructor for 'LightProfinite'. Returns @Left err@ for the
-- two ill-formed cases (empty tower, empty stratum), and @Right lp@
-- otherwise. Total: never raises an exception.
mkLightProfinite :: String -> [[Int]] -> Either String LightProfinite
mkLightProfinite name strata
  | null strata        = Left "mkLightProfinite: empty strata list"
  | any null strata    = Left "mkLightProfinite: empty stratum"
  | otherwise          = Right (LightProfinite name strata)

lpDepth :: LightProfinite -> Int
lpDepth = length . lpStrata

-- | Total stratum lookup. Returns 'Nothing' for an out-of-range index.
lpStratum :: LightProfinite -> Int -> Maybe [Int]
lpStratum lp n
  | n < 0 || n >= lpDepth lp = Nothing
  | otherwise                = Just (lpStrata lp !! n)

-- | The Cantor profinite set as a depth-@n@ tower {0,1}^k for k = 1..n.
-- Returns 'Nothing' for non-positive depth.
cantorProfinite :: Int -> Maybe LightProfinite
cantorProfinite n
  | n < 1     = Nothing
  | otherwise =
      either (const Nothing) Just $
        mkLightProfinite ("Cantor_" ++ show n)
                         [ [0 .. 2 ^ k - 1] | k <- [1 .. n :: Int] ]

-- ---------------------------------------------------------------------------
-- Condensed sets (toy)
-- ---------------------------------------------------------------------------

-- | A toy condensed set is a function from light profinite sets to
-- finite anima (here: finite sets, modelled as 'Set Int'). For the toy
-- we only evaluate on a finite collection of test profinite sets.
newtype CondensedSet = CondensedSet
  { runCondensedSet :: Map String [Int]
    -- ^ map from light-profinite name to the value (a finite set, encoded
    -- as a sorted, deduplicated list of Int).
  } deriving (Eq, Show)

-- | Build a condensed set. Duplicate names are merged (their values
-- unioned and sorted), so construction is deterministic and order-
-- independent. Each value list is sorted-deduplicated.
mkCondensedSet :: [(String, [Int])] -> CondensedSet
mkCondensedSet =
  CondensedSet . Map.map sortNub . Map.fromListWith (++)

csEval :: CondensedSet -> LightProfinite -> [Int]
csEval (CondensedSet m) lp = Map.findWithDefault [] (lpName lp) m

-- | Sort and deduplicate; used to enforce the documented invariant
-- that values are stored in sorted, deduplicated form.
sortNub :: Ord a => [a] -> [a]
sortNub = nub . sort

-- ---------------------------------------------------------------------------
-- Cohesive sheaves (toy)
-- ---------------------------------------------------------------------------

-- | A 'CohesiveSheaf' is a 'CondensedSet' that satisfies the
-- discrete-finite cohesive condition: for every test profinite @S@
-- of depth @n@, the value at @S@ equals the colimit of values at
-- the strata of @S@. In the toy this means csEval cs S == colimit
-- (csEval cs of strata-projections).
--
-- We model the cohesive condition by storing both the underlying
-- 'CondensedSet' and a separate @stratumEval@ function giving values
-- on individual strata; cohesion is then checked by 'isCohesive'.
data CohesiveSheaf = CohesiveSheaf
  { csUnderlying  :: !CondensedSet
  , csStratumEval :: !(LightProfinite -> Int -> [Int])
    -- ^ stratumEval lp n is the value at the n-th stratum of lp.
  }

instance Show CohesiveSheaf where
  show cs = "CohesiveSheaf{" ++ show (csUnderlying cs) ++ "}"

-- | Lift a 'CondensedSet' to a 'CohesiveSheaf' using a stratum evaluator.
-- The cohesive condition is /not/ enforced; the user must verify with
-- 'isCohesive'.
liftCohesive :: CondensedSet -> (LightProfinite -> Int -> [Int]) -> CohesiveSheaf
liftCohesive = CohesiveSheaf

-- | Check the cohesive condition at a single profinite. We implement the
-- colimit as nub-of-union over all stratum values; this matches the toy
-- presentation in which the cohesive sheafification is the directed-union
-- closure of the stratum evaluations.
isCohesive :: CohesiveSheaf -> LightProfinite -> Bool
isCohesive cs lp =
  let strataValues = [ csStratumEval cs lp n | n <- [0 .. lpDepth lp - 1] ]
      colimitValue = sortNub (concat strataValues)
      sheafValue   = sortNub (csEval (csUnderlying cs) lp)
  in colimitValue == sheafValue
