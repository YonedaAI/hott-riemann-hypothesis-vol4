{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE ScopedTypeVariables #-}

-- |
-- Module      : Proofs
-- Description : Volume IV directed univalence checker and no-go witness.
-- Copyright   : (c) The YonedaAI Collaboration, 2026
-- License     : research-internal
--
-- This module assembles the pieces in 'Core' and 'Properties' into the two
-- main computational artefacts of the Volume IV OQ3 paper:
--
--  * 'checkFiniteDirectedUnivalence': a finite-cardinality witness of
--    \\cref{thm:fin-dir-univ}.  Compares the count of validated mapping
--    cylinders against the count of functors and verifies both round-trips.
--  * 'noGoWalkingArrowFibre': a finite-cardinality witness of
--    \\cref{nogo:fibre-prelim}.  Reports the symptom that the fibre carries
--    a Hom-cardinality @>= 2@ for a composable pair, breaking
--    'Properties.isFibreSegal'.
module Proofs
  ( MappingCylinder (..)
  , validateMappingCylinder
  , funtohomFinite
  , homtofunFinite
  , enumerateDirectedPaths
  , checkFiniteDirectedUnivalence
  , prop_finiteDirectedUnivalence
  , prop_finiteDirectedUnivalenceQC
  , prop_noGoWitnessQC
  , noGoWalkingArrowFibre
    -- * Equational reasoning proof checks
  , proof_homtofunFunctorial
  , proof_funtohomInverseOfHomtofun
  , proof_homtofunFuntohomOnCylinder
  , proof_cylinderIsSegal
  , proof_noGoWitnessShape
  , runEquationalProofs
  ) where

import           Test.QuickCheck (Property, counterexample, property)

import qualified Data.Map.Strict as M
import           Data.Map.Strict (Map)
import           Data.Maybe      (fromMaybe)
import qualified Data.Set        as S
import           GHC.Generics    (Generic)

import           Core
import           Properties

------------------------------------------------------------------------------
-- Mapping cylinder data.
------------------------------------------------------------------------------

-- | A mapping cylinder data structure tracking source, target, the implicit
-- functor's tables, and the assembled cylinder.  This is what the paper calls
-- a "directed path" in the finite case.
data MappingCylinder = MappingCylinder
  { mcSrc :: !FiniteSegal
  , mcTgt :: !FiniteSegal
  , mcObj :: Map Int Int
  , mcMor :: Map (Int, Int, Int) Int
  , mcCyl :: !FiniteSegal
  } deriving (Eq, Show, Generic)

-- | Validity predicate for a mapping cylinder.  Checks: object/morphism
-- key-sets are exact, all entries are in range, the implicit functor is
-- functorial, the assembled cylinder agrees with @cylinderSegal@'s output, and
-- the cylinder itself is Segal.
validateMappingCylinder :: MappingCylinder -> Bool
validateMappingCylinder mc =
  let src = mcSrc mc
      tgt = mcTgt mc
      expectedObjKeys =
        S.fromList [0 .. nObj src - 1]
      morSlots =
        [ (i,j,m)
        | i <- [0 .. nObj src - 1]
        , j <- [0 .. nObj src - 1]
        , let card = fromMaybe 0 (M.lookup (i,j) (homs src))
        , m <- [0 .. card - 1]
        ]
      expectedMorKeys = S.fromList morSlots
      objKeysExact = M.keysSet (mcObj mc) == expectedObjKeys
      morKeysExact = M.keysSet (mcMor mc) == expectedMorKeys
      objsInRange = all
        (\i -> case M.lookup i (mcObj mc) of
                 Just o  -> o >= 0 && o < nObj tgt
                 Nothing -> False)
        [0 .. nObj src - 1]
      morsInRange = all
        (\(i,j,m) ->
            case (M.lookup i (mcObj mc), M.lookup j (mcObj mc),
                  M.lookup (i,j,m) (mcMor mc)) of
              (Just oi, Just oj, Just om') ->
                let card = fromMaybe 0 (M.lookup (oi,oj) (homs tgt))
                in om' >= 0 && om' < card
              _ -> False)
        morSlots
      tablesOK = objKeysExact && morKeysExact && objsInRange && morsInRange
      f = SegalFunctor
            { onObj = \i -> fromMaybe 0 (M.lookup i (mcObj mc))
            , onMor = \(i,j) m -> fromMaybe 0 (M.lookup (i,j,m) (mcMor mc))
            }
      functorOK    = isFunctor src tgt (onObj f, onMor f)
      cylAgreesOK  = mcCyl mc == cylinderSegal src tgt f
      cylIsSegalOK = isSegal (mcCyl mc)
  in tablesOK && functorOK && cylAgreesOK && cylIsSegalOK

------------------------------------------------------------------------------
-- The funtohom and homtofun maps in the finite case.
------------------------------------------------------------------------------

-- | Extract the underlying functor from a validated mapping cylinder.  The
-- @Maybe@ wrapping registers the validity gate.
funtohomFinite :: MappingCylinder -> Maybe SegalFunctor
funtohomFinite mc
  | not (validateMappingCylinder mc) = Nothing
  | otherwise = Just SegalFunctor
      { onObj = \i -> fromMaybe 0 (M.lookup i (mcObj mc))
      , onMor = \(i,j) m -> fromMaybe 0 (M.lookup (i,j,m) (mcMor mc))
      }

-- | Build the mapping-cylinder data for a functor.  Constructive inverse of
-- @funtohomFinite@.
homtofunFinite :: FiniteSegal -> FiniteSegal -> SegalFunctor -> MappingCylinder
homtofunFinite src tgt f = MappingCylinder
  { mcSrc = src
  , mcTgt = tgt
  , mcObj = M.fromList
      [ (i, onObj f i) | i <- [0 .. nObj src - 1] ]
  , mcMor = M.fromList
      [ ((i, j, m), onMor f (i, j) m)
      | i <- [0 .. nObj src - 1]
      , j <- [0 .. nObj src - 1]
      , let card = fromMaybe 0 (M.lookup (i, j) (homs src))
      , m <- [0 .. card - 1]
      ]
  , mcCyl = cylinderSegal src tgt f
  }

-- | Enumerate validated mapping cylinders from @src@ to @tgt@.  Independent
-- enumeration: this does NOT call 'enumerateFunctors'.  Equality of lengths
-- with 'enumerateFunctors' is the cardinal half of finite directed univalence.
enumerateDirectedPaths :: FiniteSegal -> FiniteSegal -> [MappingCylinder]
enumerateDirectedPaths src tgt =
  let nS = nObj src
      nT = nObj tgt
      objMaps = sequence (replicate nS [0 .. nT - 1])
      mkOnObj obs i
        | i >= 0 && i < length obs = obs !! i
        | otherwise                = 0
      morSlots obs =
        [ (i,j,m, fromMaybe 0 (M.lookup (mkOnObj obs i, mkOnObj obs j) (homs tgt)))
        | i <- [0 .. nS - 1]
        , j <- [0 .. nS - 1]
        , let card = fromMaybe 0 (M.lookup (i,j) (homs src))
        , m <- [0 .. card - 1]
        ]
      morChoices obs =
        let slots = morSlots obs
            opts  = [ [0 .. tCard - 1] | (_,_,_,tCard) <- slots ]
        in [ zipWith (\(i,j,m,_) v -> ((i,j,m), v)) slots vs
           | vs <- sequence opts
           ]
      mkCylinder obs morList =
        let f = SegalFunctor
                  { onObj = mkOnObj obs
                  , onMor = \(i,j) m ->
                              fromMaybe 0
                                (lookup (i,j,m) morList)
                  }
        in MappingCylinder
             { mcSrc = src
             , mcTgt = tgt
             , mcObj = M.fromList (zip [0 ..] obs)
             , mcMor = M.fromList morList
             , mcCyl = cylinderSegal src tgt f
             }
  in [ mc
     | obs     <- objMaps
     , morList <- morChoices obs
     , let mc = mkCylinder obs morList
     , validateMappingCylinder mc
     ]

------------------------------------------------------------------------------
-- The finite directed univalence check.
------------------------------------------------------------------------------

-- | Aggregate finite directed univalence witness on a pair @(src, tgt)@.
-- Conjuncts:
--
--  * cardinality match between functors and validated cylinders;
--  * forward round-trip @funtohom . homtofun = id@ on every enumerated
--    functor;
--  * reverse round-trip @homtofun . funtohom = id@ on every enumerated
--    directed path (i.e. validated cylinder), checked against the cylinder
--    record itself, not just against the functor it was built from;
--  * validity of every cylinder produced by @homtofun@.
checkFiniteDirectedUnivalence :: FiniteSegal -> FiniteSegal -> Bool
checkFiniteDirectedUnivalence src tgt =
  let dps = enumerateDirectedPaths src tgt
      fns = enumerateFunctors src tgt
      cardOK  = length dps == length fns
      validOK = all validateMappingCylinder dps
      forward g =
        case funtohomFinite (homtofunFinite src tgt g) of
          Just g' -> funcEq src g g'
          Nothing -> False
      forwardOK = all forward fns
      -- Reverse check now iterates over directed paths (cylinders), as the
      -- paper's @homtofun . funtohom = id@ statement quantifies over @p :
      -- Hom_Seg(src,tgt)@, not over functors.
      reverseOK = all
        (\p ->
            case funtohomFinite p of
              Nothing -> False
              Just g  ->
                let p' = homtofunFinite src tgt g
                in mcObj p == mcObj p' &&
                   mcMor p == mcMor p' &&
                   mcCyl p == mcCyl p')
        dps
  in cardOK && validOK && forwardOK && reverseOK

-- | Aggregate property: finite directed univalence holds on every pair drawn
-- from the bounded six-type test library
-- @{Disc(1), Disc(2), Disc(3), Arrow, Parallel(2), A_3}@.
--
-- This is a /library regression/ check, not a universal statement.  The
-- paper's \\cref{thm:fin-dir-univ} quantifies over all finite Segal types;
-- this property witnesses the theorem on the six representatives we ship
-- and is intended to fail loudly if a refactor breaks any of them.
prop_finiteDirectedUnivalence :: Bool
prop_finiteDirectedUnivalence =
  and [ checkFiniteDirectedUnivalence a b
      | a <- libUniv, b <- libUniv ]
  where
    libUniv =
      [ discreteSegal 1
      , discreteSegal 2
      , discreteSegal 3
      , walkingArrow
      , parallelPair
      , pathCategory3
      ]

------------------------------------------------------------------------------
-- The no-go witness.
------------------------------------------------------------------------------

-- | A no-go /cardinality proxy/ for \\cref{nogo:fibre-prelim} (Volume IV).
--
-- This is NOT a sound type-theoretic check of the no-go: the paper's
-- argument is about two distinct 2-cell fillers for the same fibre-
-- composable pair, while @isFibreSegal@ only inspects the 1-truncated
-- Hom-cardinalities.  We use Hom-cardinality @>= 2@ on a composable pair
-- as a /finite-shadow proxy/ for "two distinct fillers exist".  The triple
-- @(isSegal_base, isFibreSegal_fibre, parallelPairCardinality)@ records:
--
--   * the base (walking arrow) is Segal;
--   * the fibre fails @isFibreSegal@ via the proxy (Hom @(0,2) = 2@);
--   * the explicit parallel-pair Hom-cardinality is 2.
--
-- Reading the third value as 2 confirms the cardinality witness; reading
-- the second as 'False' confirms the proxy fires.  A genuine
-- type-theoretic refutation requires the explicit 2-cell model that this
-- finite shadow does not carry.
noGoWalkingArrowFibre :: (Bool, Bool, Int)
noGoWalkingArrowFibre =
  let base   = walkingArrow
      fibre  = fibreOverParallelPair
      ppCard = fromMaybe 0 (M.lookup (0, 1) (homs parallelPair))
  in ( isSegal base
     , isFibreSegal fibre
     , ppCard
     )

-- | QuickCheck wrapper for the finite directed univalence theorem
-- (\\cref{thm:fin-dir-univ}).  Wraps 'prop_finiteDirectedUnivalence' as a
-- 'Property' so it integrates with the property runner in 'Properties'.
prop_finiteDirectedUnivalenceQC :: Property
prop_finiteDirectedUnivalenceQC =
  counterexample
    "prop_finiteDirectedUnivalence failed: cardinality / round-trip mismatch"
    (property prop_finiteDirectedUnivalence)

-- | QuickCheck wrapper for the no-go witness (\\cref{nogo:fibre-prelim}):
-- base is Segal, fibre fails 'isFibreSegal', and the parallel-pair hom
-- cardinality is exactly 2.
prop_noGoWitnessQC :: Property
prop_noGoWitnessQC =
  let (b1, b2, ppCard) = noGoWalkingArrowFibre
  in counterexample
       ("noGoWalkingArrowFibre = " ++ show (b1, b2, ppCard))
       (property (b1 && not b2 && ppCard == 2))

------------------------------------------------------------------------------
-- Equational reasoning proofs.
------------------------------------------------------------------------------

-- | The standard library used by every equational proof check below.
-- Matches the paper's six-type bounded library.
proofLibrary :: [(String, FiniteSegal)]
proofLibrary =
  [ ("Disc(1)",     discreteSegal 1)
  , ("Disc(2)",     discreteSegal 2)
  , ("Disc(3)",     discreteSegal 3)
  , ("Arrow",       walkingArrow)
  , ("Parallel(2)", parallelPair)
  , ("A_3",         pathCategory3)
  ]

-- | Lemma 4.1 (Cylinder is Segal).  For every functor @f@ between finite
-- Segal types,
--
-- @
--   isSegal (cylinderSegal a b f) = True
-- @
--
-- /Proof./
--   isSegal (cylinderSegal a b f)
-- = { definition of cylinderSegal: hom-table is the disjoint union of
--     hom_a, hom_b, and the f-mediated cross-rows; compose-table is the
--     disjoint union of compose_a, compose_b, and the two cross-cases }
--   all the local Segal conditions in a, b, and across f
-- = { isSegal a = True, isSegal b = True, and f is a functor (it
--     preserves composition by 'isFunctor'), so the cross-cases reduce to
--     compose_b after one application of f }
--   True
-- QED.
--
-- Executable check: verify the equation pointwise on every functor between
-- members of 'proofLibrary'.
proof_cylinderIsSegal :: Either String ()
proof_cylinderIsSegal =
  case [ (an, bn, k)
       | (an, a) <- proofLibrary
       , (bn, b) <- proofLibrary
       , (k, f)  <- zip [0 :: Int ..] (enumerateFunctors a b)
       , not (isSegal (cylinderSegal a b f))
       ] of
    []   -> Right ()
    bads -> Left $ "Cylinder failed Segal at: " ++ show bads

-- | Lemma 4.2 (homtofun is functorial data).  For every functor @f@ between
-- library members,
--
-- @
--   validateMappingCylinder (homtofunFinite a b f) = True
-- @
--
-- /Proof./
--   validateMappingCylinder (homtofunFinite a b f)
-- = { definition of homtofunFinite: tables are extracted from f, cylinder is
--     'cylinderSegal a b f' }
--   tablesOK && functorOK && cylAgreesOK && cylIsSegalOK
-- = { tablesOK by construction (every src key is recorded, range is
--     onObj/onMor of f); functorOK by hypothesis (f is a functor);
--     cylAgreesOK by reflexivity of (==); cylIsSegalOK by Lemma 4.1 }
--   True
-- QED.
proof_homtofunFunctorial :: Either String ()
proof_homtofunFunctorial =
  case [ (an, bn, k)
       | (an, a) <- proofLibrary
       , (bn, b) <- proofLibrary
       , (k, f)  <- zip [0 :: Int ..] (enumerateFunctors a b)
       , not (validateMappingCylinder (homtofunFinite a b f))
       ] of
    []   -> Right ()
    bads -> Left $ "homtofunFinite produced invalid cylinder at: " ++ show bads

-- | Theorem 4.2 — half a (funtohom . homtofun = id).  For every functor @f@
-- between library members,
--
-- @
--   funtohomFinite (homtofunFinite a b f) = Just g  with funcEq a f g = True
-- @
--
-- /Proof./
--   funtohomFinite (homtofunFinite a b f)
-- = { homtofunFinite produces a valid cylinder by Lemma 4.2, so
--     funtohomFinite passes its validity gate }
--   Just (SegalFunctor (lookup mcObj) (curry (lookup mcMor)))
-- = { mcObj a b f i = onObj f i and mcMor a b f (i,j,m) = onMor f (i,j) m
--     by construction }
--   Just f  (extensionally on src)
-- QED.
proof_funtohomInverseOfHomtofun :: Either String ()
proof_funtohomInverseOfHomtofun =
  case [ (an, bn, k)
       | (an, a) <- proofLibrary
       , (bn, b) <- proofLibrary
       , (k, f)  <- zip [0 :: Int ..] (enumerateFunctors a b)
       , let mc = homtofunFinite a b f
       , case funtohomFinite mc of
           Nothing -> True
           Just g  -> not (funcEq a f g)
       ] of
    []   -> Right ()
    bads -> Left $ "funtohom . homtofun /= id at: " ++ show bads

-- | Theorem 4.2 — other half (homtofun . funtohom = id on the cylinder
-- record).  For every directed path (validated mapping cylinder)
-- @p \\in enumerateDirectedPaths a b@:
--
-- @
--   homtofunFinite a b (fromJust (funtohomFinite p)) = p
-- @
--
-- on the @mcObj@, @mcMor@, and @mcCyl@ components.  Quantifying over
-- directed paths (rather than over functors) matches the paper's reverse
-- round-trip statement, which is over @p : Hom_Seg(a, b)@.
--
-- /Proof./
--   homtofunFinite a b (fromJust (funtohomFinite p))
-- = { p is a validated cylinder, so funtohomFinite p = Just g with
--     onObj g = lookup mcObj p, onMor g = curry (lookup mcMor p) }
--   homtofunFinite a b g
-- = { homtofunFinite is a function of (onObj, onMor); g recovers exactly
--     mcObj p and mcMor p; by validity of p, mcCyl p = cylinderSegal a b g
--     by reflexivity of the cylinder construction }
--   p
-- QED.
proof_homtofunFuntohomOnCylinder :: Either String ()
proof_homtofunFuntohomOnCylinder =
  case [ (an, bn, k)
       | (an, a) <- proofLibrary
       , (bn, b) <- proofLibrary
       , (k, p)  <- zip [0 :: Int ..] (enumerateDirectedPaths a b)
       , case funtohomFinite p of
           Nothing -> True
           Just g  ->
             let p' = homtofunFinite a b g
             in not (mcObj p == mcObj p' &&
                     mcMor p == mcMor p' &&
                     mcCyl p == mcCyl p')
       ] of
    []   -> Right ()
    bads -> Left $ "homtofun . funtohom /= id (on cylinder record) at: " ++ show bads

-- | Theorem 5.1 (No-go shape).  In the finite shadow,
--
-- @
--   noGoWalkingArrowFibre = (True, False, 2)
-- @
--
-- /Proof./
--   noGoWalkingArrowFibre
-- = { definition }
--   (isSegal walkingArrow, isFibreSegal fibreOverParallelPair,
--    fromMaybe 0 (M.lookup (0,1) (homs parallelPair)))
-- = { isSegal walkingArrow = True (walking arrow is Segal: identities,
--     unique composites, identity laws all hold); isFibreSegal =
--     isSegal && uniqueFillers, and fibreOverParallelPair has hom (0,2) of
--     cardinality 2 with two distinct fillers, so uniqueFillers = False;
--     parallelPair has hom (0,1) = 2 by definition }
--   (True, False, 2)
-- QED.
proof_noGoWitnessShape :: Either String ()
proof_noGoWitnessShape =
  case noGoWalkingArrowFibre of
    (True, False, 2) -> Right ()
    bad              -> Left $ "noGoWalkingArrowFibre = " ++ show bad
                              ++ ", expected (True, False, 2)"

-- | Run all equational proof checks; print one line per check; return 'True'
-- iff every check returned 'Right ()'.
runEquationalProofs :: IO Bool
runEquationalProofs = do
  let checks =
        [ ("proof_cylinderIsSegal",            proof_cylinderIsSegal)
        , ("proof_homtofunFunctorial",         proof_homtofunFunctorial)
        , ("proof_funtohomInverseOfHomtofun",  proof_funtohomInverseOfHomtofun)
        , ("proof_homtofunFuntohomOnCylinder", proof_homtofunFuntohomOnCylinder)
        , ("proof_noGoWitnessShape",           proof_noGoWitnessShape)
        ]
      report (name, res) = case res of
        Right () -> do
          putStrLn $ "  [PASS] " ++ name
          return True
        Left err -> do
          putStrLn $ "  [FAIL] " ++ name ++ " -- " ++ err
          return False
  oks <- mapM report checks
  let total  = length checks
      passed = length (filter id oks)
  putStrLn $ "Equational proofs summary: "
          ++ show passed ++ "/" ++ show total ++ " checks passed"
  return (passed == total)
