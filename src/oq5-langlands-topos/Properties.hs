{-# LANGUAGE ScopedTypeVariables #-}
-- |
-- Module      : Properties
-- Description : Toy verifiers + QuickCheck properties for OQ5.
--
-- This module implements finite-cardinality toy versions of the
-- replacement principle (RP) of the Volume IV OQ5 paper, a toy
-- object-classifier check, and QuickCheck properties for:
--
--   * topos-axiom checks (product preservation under finite limits);
--   * UCQ universe-stratification monotonicity;
--   * Gate 6 reduction (Hecke commutativity at fixed N collapses to
--     a centre-of-group-algebra check);
--   * cohesive-sheaf detection (positive and negative cases).
--
-- All properties are illustrative finite-cardinality witnesses for
-- the corresponding theorems of the paper.
module Properties
  ( -- * Replacement principle (toy)
    ReplacementVerdict(..)
  , replacementHolds
    -- * Object-classifier toy
  , classifierFires
    -- * Demonstration
  , demoCohesionVsNonCohesion
    -- * QuickCheck properties
  , prop_replacementMonotone
  , prop_replacementProductBound
  , prop_classifierMonotone
  , prop_classifierBoundsCardinality
  , prop_universeStratification
  , prop_cohesiveDetectsCohesion
  , prop_cohesiveDetectsNoncohesion
  , prop_gate6HeckeCommutes
  , runAllProperties
  ) where

import Data.List (nub, sort)
import qualified Data.Map.Strict as Map
import Test.QuickCheck
  ( Property, Gen, Arbitrary(..), choose, vectorOf, elements
  , (===), (==>), (.&&.), forAll, quickCheckResult, quickCheckWithResult
  , stdArgs, Args(..), counterexample, Result, isSuccess
  )
import Core ( CondensedSet, runCondensedSet
            , isCohesive
            , cantorProfinite, mkCondensedSet, liftCohesive
            , lpName, lpDepth )
import Proofs (verifyHeckeCommutes)

-- ---------------------------------------------------------------------------
-- Replacement principle (toy)
-- ---------------------------------------------------------------------------

-- | Verdict on the replacement principle at a given cardinality.
data ReplacementVerdict
  = RPHolds        -- ^ every observed @kappa@-small map factors @kappa@-small.
  | RPFails !Int   -- ^ a counter-example was found at observed size /n > kappa/.
  deriving (Eq, Show)

-- | Toy check: enumerate the cartesian product of values from source and
-- target 'CondensedSet's, and verify the total pair count fits within
-- /kappa/. This is a deliberately /loose/ proxy for the mathematical
-- replacement principle; its purpose is to demonstrate the cohesive
-- vs non-cohesive distinction at finite cardinality, not to prove the
-- principle itself.
replacementHolds :: Int -> CondensedSet -> CondensedSet -> ReplacementVerdict
replacementHolds kappa source target =
  let srcValues = concat (Map.elems (runCondensedSet source))
      tgtValues = concat (Map.elems (runCondensedSet target))
      pairCount = length srcValues * length tgtValues
  in if pairCount <= kappa
       then RPHolds
       else RPFails pairCount

-- ---------------------------------------------------------------------------
-- Object-classifier toy
-- ---------------------------------------------------------------------------

-- | Toy: does the candidate "universe" classify the given fibration?
-- For our finite toy, a fibration is a 'CondensedSet' and the universe
-- is a kappa-cardinality bound; the classifier "fires" iff the fibration
-- fits within the universe budget.
classifierFires :: Int -> CondensedSet -> Bool
classifierFires kappa cs =
  let totalSize = sum [ length v | v <- Map.elems (runCondensedSet cs) ]
  in totalSize <= kappa

-- ---------------------------------------------------------------------------
-- Independent reference cardinality (used in property tests)
-- ---------------------------------------------------------------------------

-- | Independent reference enumerator: fold over the underlying map and
-- count distinct values across all keys. Compared against
-- 'replacementHolds' / 'classifierFires' to detect tautological tests.
referenceCardinality :: CondensedSet -> Int
referenceCardinality cs =
  Map.foldr (\v acc -> acc + length v) 0 (runCondensedSet cs)

-- ---------------------------------------------------------------------------
-- Demo: cohesion vs non-cohesion at finite scale
-- ---------------------------------------------------------------------------

-- | Demonstrate the cohesive-vs-noncohesive distinction:
-- build two toy sheaves on the depth-3 Cantor profinite, one
-- satisfying the cohesive condition and one violating it; report
-- whether 'isCohesive' detects the difference.
demoCohesionVsNonCohesion :: IO ()
demoCohesionVsNonCohesion =
  case cantorProfinite 3 of
    Nothing -> putStrLn "  (skipped: cantorProfinite 3 unexpectedly empty)"
    Just lp -> do
      let depth  = lpDepth lp
          name   = lpName lp
          stratumYes :: a -> Int -> [Int]
          stratumYes _ k = [k]
          coheUnderlying = mkCondensedSet [(name, [0, 1, 2])]
          cohSheaf       = liftCohesive coheUnderlying stratumYes
          stratumNo :: a -> Int -> [Int]
          stratumNo  _ k = [k]
          nonUnderlying  = mkCondensedSet [(name, [0, 1, 2, 99])]
          nonSheaf       = liftCohesive nonUnderlying stratumNo
      putStrLn $ "Demo: cohesive condition at " ++ show lp ++ " (depth " ++ show depth ++ ")"
      putStrLn $ "  cohesive toy:     isCohesive = " ++ show (isCohesive cohSheaf lp)
      putStrLn $ "  non-cohesive toy: isCohesive = " ++ show (isCohesive nonSheaf lp)

-- ---------------------------------------------------------------------------
-- QuickCheck generators
-- ---------------------------------------------------------------------------

-- | Generate a small 'CondensedSet' over /multiple/ test profinite names,
-- so properties exercise more than the single-object case.
genCondensedSet :: Gen CondensedSet
genCondensedSet = do
  numKeys <- choose (1, 3)
  entries <- vectorOf numKeys $ do
    i  <- choose (0 :: Int, 6)
    k  <- choose (0, 6)
    vs <- vectorOf k (choose (0, 30 :: Int))
    return ("S_" ++ show i, vs)
  return (mkCondensedSet entries)

-- | Newtype wrapper for 'Arbitrary' instance.
newtype CSetGen = CSetGen { unCSetGen :: CondensedSet }
  deriving (Eq, Show)

instance Arbitrary CSetGen where
  arbitrary = fmap CSetGen genCondensedSet

-- ---------------------------------------------------------------------------
-- Properties
-- ---------------------------------------------------------------------------

-- | Property: 'replacementHolds' is monotone in @kappa@. If RP holds at
-- @kappa@ then it holds at any larger @kappa'@. This is the topos-theoretic
-- observation that a kappa-small map remains kappa'-small whenever
-- kappa' >= kappa.
prop_replacementMonotone :: CSetGen -> CSetGen -> Property
prop_replacementMonotone (CSetGen a) (CSetGen b) =
  forAll (choose (0, 5000)) $ \kappa ->
    forAll (choose (0, 5000)) $ \delta ->
      let k1 = kappa
          k2 = kappa + abs delta
      in (replacementHolds k1 a b == RPHolds)
           ==> (replacementHolds k2 a b === RPHolds)

-- | Property: pair-count is exactly @|A| * |B|@ as enumerated by an
-- independent reference function. Detects a regression where
-- 'replacementHolds' becomes loose with respect to the documented
-- product cardinality (toy expression of the topos product axiom).
-- We probe BOTH the holds-side and the fails-side at chosen kappas.
prop_replacementProductBound :: CSetGen -> CSetGen -> Property
prop_replacementProductBound (CSetGen a) (CSetGen b) =
  let -- Independent reference: enumerate the cartesian product directly
      -- and count ordered pairs of values.
      valuesOf cs = concat (Map.elems (runCondensedSet cs))
      pairs       = [(x, y) | x <- valuesOf a, y <- valuesOf b]
      refSize     = length pairs
      sa          = referenceCardinality a
      sb          = referenceCardinality b
      atRef       = replacementHolds refSize       a b
      -- Probe one below: only meaningful when refSize > 0; otherwise
      -- skip the lower probe to avoid the trivial empty-product corner.
  in counterexample
       ("ref=" ++ show refSize ++ " sa*sb=" ++ show (sa * sb))
       $ if refSize == 0
           then ((sa * sb) === 0) .&&. (atRef === RPHolds)
           else
             let belowRef = replacementHolds (refSize - 1) a b
             in       ((sa * sb) === refSize)
                .&&. (atRef    === RPHolds)
                .&&. (belowRef === RPFails refSize)

-- | Property: 'classifierFires' is monotone in @kappa@. If a fibration
-- fits within universe budget @kappa@, it also fits within any larger
-- budget. This is the cumulativity of the universe hierarchy
-- U_n c U_{n+1} (paper, stratified-universe object classifier).
prop_classifierMonotone :: CSetGen -> Property
prop_classifierMonotone (CSetGen cs) =
  forAll (choose (0, 5000)) $ \kappa ->
    forAll (choose (0, 5000)) $ \delta ->
      let k1 = kappa
          k2 = kappa + abs delta
      in classifierFires k1 cs ==> classifierFires k2 cs === True

-- | Property: 'classifierFires' at @kappa@ agrees with an INDEPENDENT
-- enumeration via 'referenceCardinality'. (Earlier this restated the
-- definition; we now compare against an independent foldr-based count.)
prop_classifierBoundsCardinality :: CSetGen -> Property
prop_classifierBoundsCardinality (CSetGen cs) =
  forAll (choose (0, 5000)) $ \kappa ->
    let n = referenceCardinality cs
    in classifierFires kappa cs === (n <= kappa)

-- | Property: UCQ universe stratification — for any two universe levels
-- @kappa1 <= kappa2@, the set of fibrations classified at @kappa1@ is
-- a subset of those classified at @kappa2@.
prop_universeStratification :: CSetGen -> Property
prop_universeStratification (CSetGen cs) =
  forAll (choose (0, 1000)) $ \k1 ->
    forAll (choose (0, 1000)) $ \dk ->
      let k2 = k1 + abs dk
      in classifierFires k1 cs ==> classifierFires k2 cs === True

-- | Property: 'isCohesive' returns 'True' on a sheaf constructed to
-- /satisfy/ the cohesive condition (positive case). Independent
-- reference: build the underlying value as the union of stratum values
-- and confirm 'isCohesive' agrees.
prop_cohesiveDetectsCohesion :: Property
prop_cohesiveDetectsCohesion =
  forAll (choose (1, 4 :: Int)) $ \depth ->
  forAll (vectorOf depth (choose (0, 9 :: Int))) $ \stratumPts ->
    case cantorProfinite depth of
      Nothing -> counterexample "cantorProfinite empty" (False === True)
      Just lp ->
        let name      = lpName lp
            value     = nub (sort stratumPts)
            evaluator :: a -> Int -> [Int]
            evaluator _ k
              | k < length stratumPts = [stratumPts !! k]
              | otherwise             = []
            sheaf = liftCohesive (mkCondensedSet [(name, value)]) evaluator
        in counterexample
             ("depth=" ++ show depth ++ " pts=" ++ show stratumPts)
             (isCohesive sheaf lp === True)

-- | Property: 'isCohesive' returns 'False' when an extra value is added
-- to the underlying that has no preimage in any stratum (negative case).
prop_cohesiveDetectsNoncohesion :: Property
prop_cohesiveDetectsNoncohesion =
  forAll (choose (1, 4 :: Int)) $ \depth ->
  forAll (vectorOf depth (choose (0, 9 :: Int))) $ \stratumPts ->
    case cantorProfinite depth of
      Nothing -> counterexample "cantorProfinite empty" (False === True)
      Just lp ->
        let name      = lpName lp
            -- Add an out-of-range value 999 that no stratum produces.
            value     = nub (sort (999 : stratumPts))
            evaluator :: a -> Int -> [Int]
            evaluator _ k
              | k < length stratumPts = [stratumPts !! k]
              | otherwise             = []
            sheaf = liftCohesive (mkCondensedSet [(name, value)]) evaluator
        in counterexample
             ("depth=" ++ show depth ++ " pts=" ++ show stratumPts)
             (isCohesive sheaf lp === False)

-- | Property: Gate 6 reduction — at modulus @N in {3,5}@ (kept small
-- so QuickCheck enumeration of GL_2(Z/N) stays within budget) and unit
-- residues @p, q@ coprime to @N@ that are distinct modulo @N@, the
-- class-sum Hecke operators @T_p@ and @T_q@ commute. The N=7 case is
-- separately covered by 'runHeckeDemo' and 'proof_oq3Composition'.
prop_gate6HeckeCommutes :: Property
prop_gate6HeckeCommutes =
  forAll (elements [3, 5 :: Int]) $ \n ->
    forAll (genUnit n) $ \p ->
      forAll (genUnit n) $ \q ->
        (p `mod` n) /= (q `mod` n)
          ==> verifyHeckeCommutes n p q === True
  where
    genUnit :: Int -> Gen Int
    genUnit n = do
      r <- choose (1, n - 1)
      if gcd r n == 1 then return r else genUnit n

-- ---------------------------------------------------------------------------
-- Runner
-- ---------------------------------------------------------------------------

-- | Run all QuickCheck properties; aggregate results and return @True@
-- iff every property succeeded. Caller (Main) is expected to exit
-- with failure when this returns 'False'.
runAllProperties :: IO Bool
runAllProperties = do
  putStrLn "--- QuickCheck Properties (OQ5) ---"
  rs <- sequence
    [ runProp "prop_replacementMonotone"
        (quickCheckResult prop_replacementMonotone)
    , runProp "prop_replacementProductBound"
        (quickCheckResult prop_replacementProductBound)
    , runProp "prop_classifierMonotone"
        (quickCheckResult prop_classifierMonotone)
    , runProp "prop_classifierBoundsCardinality"
        (quickCheckResult prop_classifierBoundsCardinality)
    , runProp "prop_universeStratification"
        (quickCheckResult prop_universeStratification)
    , runProp "prop_cohesiveDetectsCohesion"
        (quickCheckResult prop_cohesiveDetectsCohesion)
    , runProp "prop_cohesiveDetectsNoncohesion"
        (quickCheckResult prop_cohesiveDetectsNoncohesion)
    , runProp "prop_gate6HeckeCommutes (N in {3,5})"
        (quickCheckWithResult stdArgs { maxSuccess = 15 } prop_gate6HeckeCommutes)
    ]
  return (all id rs)

runProp :: String -> IO Result -> IO Bool
runProp label action = do
  putStrLn ("  " ++ label)
  r <- action
  return (isSuccess r)
