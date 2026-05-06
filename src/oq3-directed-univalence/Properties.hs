{-# LANGUAGE ScopedTypeVariables #-}

-- |
-- Module      : Properties
-- Description : Segal/functor predicates and the mapping-cylinder construction.
-- Copyright   : (c) The YonedaAI Collaboration, 2026
-- License     : research-internal
--
-- This module supplies the mathematical predicates that 'Core' deliberately
-- omitted: the Segal property check ('isSegal'), the functoriality check
-- ('isFunctor'), and the mapping cylinder construction ('cylinderSegal') that
-- feeds both 'Proofs.checkFiniteDirectedUnivalence' and the no-go witness.
module Properties
  ( isSegal
  , isFibreSegal
  , isFunctor
  , enumerateFunctors
  , cylinderSegal
  , fibreOverParallelPair
    -- * QuickCheck properties (Volume IV theorems)
  , prop_libraryAllValid
  , prop_libraryAllSegal
  , prop_discreteIsSegal
  , prop_walkingArrowIsSegal
  , prop_pathCategory3IsSegal
  , prop_fibreOverParallelPair_NotFibreSegal
  , prop_parallelPairHom01IsTwo
  , prop_cylinderIsSegal_libraryFunctors
  , prop_halfReductionIsComputational
  , prop_funcEqIsReflexive
  , quickCheckCases
  , runProperties
  ) where

import qualified Data.Map.Strict as M
import           Data.Maybe      (fromMaybe, isJust)

import           Test.QuickCheck (Property, (===), (.&&.), counterexample
                                 , forAll, choose, conjoin
                                 , quickCheckResult, isSuccess, Result
                                 , property)

import           Core

------------------------------------------------------------------------------
-- Segal predicate.
------------------------------------------------------------------------------

-- | Finite-shadow Segal predicate.  Checks:
--
--   * the underlying record is structurally well-formed
--     (see 'validFiniteSegal'): no negative cardinalities, hom-table key
--     set is exactly the @nObj x nObj@ grid, and every recorded composite
--     entry is in range -- /including stray entries beyond the generated
--     composable keys/;
--   * identities exist in @Hom(i,i)@ for every object @i@;
--   * every composable pair @(g, f)@ has a recorded composite;
--   * each recorded composite is in range for the target Hom;
--   * identities act as left and right units;
--   * composition is associative on every composable triple
--     @(h, g, f)@ with @f : i -> j@, @g : j -> k@, @h : k -> l@:
--     @comp h (comp g f) = comp (comp h g) f@.
--
-- This is a finite shadow of \\cref{def:segal}.
isSegal :: FiniteSegal -> Bool
isSegal s =
  let n    = nObj s
      objs = [0 .. n - 1]
      hom i j = fromMaybe 0 (M.lookup (i,j) (homs s))
      idsExist = all (\i -> hom i i >= 1) objs
      composes =
        [ ((i,j,k),(g,f))
        | i <- objs, j <- objs, k <- objs
        , f <- [0 .. hom i j - 1]
        , g <- [0 .. hom j k - 1]
        ]
      existsAll = all (\key -> isJust (M.lookup key (compose s))) composes
      inRange ((i,_,k),(_,_)) v = v >= 0 && v < hom i k
      rangeOK = all
        (\key ->
            case M.lookup key (compose s) of
              Just h  -> inRange key h
              Nothing -> False)
        composes
      leftId = all
        (\(i,j) ->
            all (\f ->
                   M.lookup ((i,j,j),(0,f)) (compose s) == Just f)
                [0 .. hom i j - 1])
        [(i,j) | i <- objs, j <- objs]
      rightId = all
        (\(i,j) ->
            all (\f ->
                   M.lookup ((i,i,j),(f,0)) (compose s) == Just f)
                [0 .. hom i j - 1])
        [(i,j) | i <- objs, j <- objs]
      -- Associativity: for every composable triple f : i -> j, g : j -> k,
      -- h : k -> l, we require comp h (comp g f) = comp (comp h g) f, both
      -- as morphisms i -> l.  This is a finite shadow of the inner-horn
      -- filler condition that lives behind \\cref{def:segal}.
      assocOK = all checkAssoc
        [ (i, j, k, l, f, g, h)
        | i <- objs, j <- objs, k <- objs, l <- objs
        , f <- [0 .. hom i j - 1]
        , g <- [0 .. hom j k - 1]
        , h <- [0 .. hom k l - 1]
        ]
      checkAssoc (i, j, k, l, f, g, h) =
        case ( M.lookup ((i, j, k), (g, f)) (compose s)  -- gf : i -> k
             , M.lookup ((j, k, l), (h, g)) (compose s)  -- hg : j -> l
             ) of
          (Just gf, Just hg) ->
            M.lookup ((i, k, l), (h, gf)) (compose s)
              == M.lookup ((i, j, l), (hg, f)) (compose s)
          _ -> False
  in validFiniteSegal s
     && idsExist && existsAll && rangeOK
     && leftId && rightId && assocOK

-- | A strict refinement of 'isSegal' that demands @|Hom(i,k)| <= 1@ for every
-- pair @(i,k)@ that supports a composable pair.  This is a /1-truncated
-- proxy/ for the contractibility-of-fillers axiom that the paper requires of
-- the fibre in \\cref{nogo:fibre-prelim}.  It does NOT model 2-cell data,
-- so it can only flag the cardinality symptom (multiple distinct 1-cells
-- between the same endpoints), not a genuine 2-cell counterexample.
isFibreSegal :: FiniteSegal -> Bool
isFibreSegal s =
  let n = nObj s
      objs = [0 .. n - 1]
      hom i j = fromMaybe 0 (M.lookup (i,j) (homs s))
      uniqueFillers =
        all (\(i,k) -> hom i k <= 1)
            [(i,k) | i <- objs, k <- objs
                  , any (\j -> hom i j > 0 && hom j k > 0) objs]
  in isSegal s && uniqueFillers

------------------------------------------------------------------------------
-- Functoriality.
------------------------------------------------------------------------------

-- | Functoriality check on a candidate object/morphism pair.  Checks
-- preservation of identities (via 'onMor (i,i) 0 == 0') and preservation of
-- recorded composites.
isFunctor :: FiniteSegal -> FiniteSegal
          -> ((Int -> Int), ((Int, Int) -> Int -> Int)) -> Bool
isFunctor src tgt (om, mm) =
  let nS = nObj src
      idsOK = all (\i -> mm (i,i) 0 == 0) [0 .. nS - 1]
      compOK = all checkComp
        [ ((i,j,k), (g, f))
        | i <- [0 .. nS - 1], j <- [0 .. nS - 1], k <- [0 .. nS - 1]
        , let cIJ = fromMaybe 0 (M.lookup (i,j) (homs src))
        , let cJK = fromMaybe 0 (M.lookup (j,k) (homs src))
        , f <- [0 .. cIJ - 1], g <- [0 .. cJK - 1]
        , M.member ((i,j,k), (g, f)) (compose src) ]
      checkComp ((i,j,k), (g, f)) =
        case M.lookup ((i,j,k), (g, f)) (compose src) of
          Nothing -> True
          Just h ->
            let mf  = mm (i,j) f
                mg  = mm (j,k) g
                lhs = mm (i,k) h
                rhs = M.lookup ((om i, om j, om k), (mg, mf)) (compose tgt)
            in case rhs of
                 Just v  -> v == lhs
                 Nothing -> False
  in idsOK && compOK

-- | All functors from @src@ to @tgt@ as 'SegalFunctor' values.
enumerateFunctors :: FiniteSegal -> FiniteSegal -> [SegalFunctor]
enumerateFunctors src tgt =
  [ SegalFunctor om mm
  | (om, mm) <- candidateMaps src tgt
  , isFunctor src tgt (om, mm) ]

------------------------------------------------------------------------------
-- The mapping cylinder.
------------------------------------------------------------------------------

-- | Build the cylinder Segal type @A \\cup_F B@ for a given functor.  This
-- is the finite shadow of the construction in step~2 of the proof of
-- \\cref{thm:fin-dir-univ}.
cylinderSegal :: FiniteSegal -> FiniteSegal -> SegalFunctor -> FiniteSegal
cylinderSegal a b f =
  let nA = nObj a
      nB = nObj b
      n  = nA + nB
      leftIx  i = i
      rightIx j = nA + j
      hA = homs a
      hB = homs b
      homEntries =
        [ ((leftIx i, leftIx i'), fromMaybe 0 (M.lookup (i, i') hA))
        | i <- [0 .. nA - 1], i' <- [0 .. nA - 1] ] ++
        [ ((rightIx j, rightIx j'), fromMaybe 0 (M.lookup (j, j') hB))
        | j <- [0 .. nB - 1], j' <- [0 .. nB - 1] ] ++
        [ ((leftIx i, rightIx j),
           fromMaybe 0 (M.lookup (onObj f i, j) hB))
        | i <- [0 .. nA - 1], j <- [0 .. nB - 1] ] ++
        [ ((rightIx j, leftIx i), 0)
        | j <- [0 .. nB - 1], i <- [0 .. nA - 1] ]
      cA = compose a
      cB = compose b
      composeEntries =
        -- All in A.
        [ (((leftIx i, leftIx j, leftIx k), (g, ff)), h)
        | (((i,j,k),(g,ff)), h) <- M.toList cA
        ] ++
        -- All in B.
        [ (((rightIx i, rightIx j, rightIx k), (g, ff)), h)
        | (((i,j,k),(g,ff)), h) <- M.toList cB
        ] ++
        -- Cross right: (i in A, j in A, k in B).
        [ ( ( (leftIx i, leftIx j, rightIx k)
            , (g, ff))
          , h)
        | i  <- [0 .. nA - 1], j <- [0 .. nA - 1]
        , let cIJ = fromMaybe 0 (M.lookup (i, j) hA)
        , ff <- [0 .. cIJ - 1]
        , k  <- [0 .. nB - 1]
        , let cJK = fromMaybe 0 (M.lookup (onObj f j, k) hB)
        , g  <- [0 .. cJK - 1]
        , let mF = onMor f (i, j) ff
        , Just h <- [M.lookup ((onObj f i, onObj f j, k), (g, mF)) cB]
        ] ++
        -- Cross left: (i in A, j in B, k in B).
        [ ( ( (leftIx i, rightIx j, rightIx k)
            , (g, ff))
          , h)
        | i <- [0 .. nA - 1]
        , j <- [0 .. nB - 1]
        , let cIJ = fromMaybe 0 (M.lookup (onObj f i, j) hB)
        , ff <- [0 .. cIJ - 1]
        , k <- [0 .. nB - 1]
        , let cJK = fromMaybe 0 (M.lookup (j, k) hB)
        , g <- [0 .. cJK - 1]
        , Just h <- [M.lookup ((onObj f i, j, k), (g, ff)) cB]
        ]
  in FiniteSegal
       { nObj    = n
       , homs    = M.fromList homEntries
       , compose = M.fromList composeEntries
       }

------------------------------------------------------------------------------
-- The fibre witness for the no-go theorem.
------------------------------------------------------------------------------

-- | A finite-shadow witness for \\cref{nogo:fibre-prelim}: the universal
-- coCartesian fibration's fibre over the walking arrow includes two distinct
-- composites for the same composable pair, which symptomises non-Segal-ness
-- in the finite shadow.  The Hom-cardinality 2 in @(0, 2)@ encodes this
-- failure; @isFibreSegal fibreOverParallelPair@ is False.
fibreOverParallelPair :: FiniteSegal
fibreOverParallelPair = FiniteSegal
  { nObj = 3
  , homs = M.fromList
      [ ((0,0),1), ((0,1),1), ((0,2),2)
      , ((1,0),0), ((1,1),1), ((1,2),1)
      , ((2,0),0), ((2,1),0), ((2,2),1)
      ]
  , compose = M.fromList
      [ (((0,0,0), (0,0)), 0), (((1,1,1), (0,0)), 0), (((2,2,2), (0,0)), 0)
      , (((0,0,1), (0,0)), 0), (((0,1,1), (0,0)), 0)
      , (((1,1,2), (0,0)), 0), (((1,2,2), (0,0)), 0)
      , (((0,0,2), (0,0)), 0), (((0,0,2), (1,0)), 1)
      , (((0,2,2), (0,0)), 0), (((0,2,2), (0,1)), 1)
      , (((0,1,2), (0,0)), 0)
      ]
  }

------------------------------------------------------------------------------
-- QuickCheck properties.
------------------------------------------------------------------------------

-- | Named library used by random-pair QuickCheck properties below.  Listed
-- with display tags so @counterexample@ messages identify which pair failed.
namedLibrary :: [(String, FiniteSegal)]
namedLibrary =
  [ ("Disc(1)",     discreteSegal 1)
  , ("Disc(2)",     discreteSegal 2)
  , ("Disc(3)",     discreteSegal 3)
  , ("Arrow",       walkingArrow)
  , ("Parallel(2)", parallelPair)
  , ("A_3",         pathCategory3)
  ]

-- | Property: every entry of the library passes 'validFiniteSegal'.  This
-- witnesses that the raw record fields (object count, hom-table key set,
-- compose-table ranges) are well-formed before any Segal check runs.  See
-- 'Core.validFiniteSegal'.
prop_libraryAllValid :: Property
prop_libraryAllValid = conjoin
  [ counterexample ("Library member " ++ name ++ " failed validFiniteSegal")
                   (validFiniteSegal s)
  | (name, s) <- namedLibrary ]

-- | Property: every entry of the library satisfies 'isSegal'.  Witnesses the
-- well-typedness of the test bed used by \\cref{thm:fin-dir-univ}.
prop_libraryAllSegal :: Property
prop_libraryAllSegal = conjoin
  [ counterexample ("Library member " ++ name ++ " failed isSegal")
                   (isSegal s)
  | (name, s) <- namedLibrary ]

-- | Property: discrete Segal types are Segal at every cardinality up to 5.
prop_discreteIsSegal :: Property
prop_discreteIsSegal =
  forAll (choose (0, 5 :: Int)) $ \n ->
    counterexample ("discreteSegal " ++ show n ++ " not Segal")
                   (isSegal (discreteSegal n))

-- | Property: the walking arrow is Segal (the base of the no-go fibration).
prop_walkingArrowIsSegal :: Property
prop_walkingArrowIsSegal = property (isSegal walkingArrow)

-- | Property: the path category @A_3@ is Segal.
prop_pathCategory3IsSegal :: Property
prop_pathCategory3IsSegal = property (isSegal pathCategory3)

-- | Property: the fibre witness fails 'isFibreSegal'.  This is the
-- machine-checkable shadow of \\cref{nogo:fibre-prelim}.
prop_fibreOverParallelPair_NotFibreSegal :: Property
prop_fibreOverParallelPair_NotFibreSegal =
  counterexample
    "fibreOverParallelPair unexpectedly satisfies isFibreSegal"
    (not (isFibreSegal fibreOverParallelPair))

-- | Property: the walking parallel pair carries two arrows @0 -> 1@.  This is
-- the cardinality witness that feeds the no-go.
prop_parallelPairHom01IsTwo :: Property
prop_parallelPairHom01IsTwo =
  M.lookup (0, 1) (homs parallelPair) === Just 2

-- | Property: for every functor @f : a -> b@ between library members, the
-- mapping cylinder @cylinderSegal a b f@ is itself Segal.  This is the
-- finite-Segal closure used by \\cref{thm:fin-dir-univ} step 2.
--
-- Deterministic: 'conjoin' iterates over /all/ pairs of named library
-- members, so 100 QuickCheck reruns just rerun the same total witness.
prop_cylinderIsSegal_libraryFunctors :: Property
prop_cylinderIsSegal_libraryFunctors = conjoin
  [ let funs = enumerateFunctors a b
    in counterexample
         ("Empty functor enumeration on " ++ an ++ " -> " ++ bn)
         (not (null funs))
       .&&.
       conjoin
         [ counterexample
             ("Cylinder not Segal at " ++ an ++ " -> " ++ bn
              ++ " (functor index " ++ show k ++ ")")
             (isSegal (cylinderSegal a b f))
         | (k, f) <- zip [0 :: Int ..] funs
         ]
  | (an, a) <- namedLibrary
  , (bn, b) <- namedLibrary
  ]

-- | Property: half-reduction is computational on finite Segal types.  Every
-- enumerated functor between library members can be evaluated on every object
-- index of the source without running off the end of the target's object set.
-- This is the finite shadow of "morphism-on-objects half of directed
-- univalence is decidable" (Volume IV \\S\\ref{sec:half-reduction}).
--
-- Deterministic: 'conjoin' over all library pairs.
prop_halfReductionIsComputational :: Property
prop_halfReductionIsComputational = conjoin
  [ let funs = enumerateFunctors a b
        nT   = nObj b
        nS   = nObj a
    in conjoin
         [ counterexample
             ("Functor object map out of range on " ++ an ++ " -> " ++ bn)
             (let o = onObj f i in o >= 0 && o < nT)
         | f <- funs, i <- [0 .. nS - 1]
         ]
  | (an, a) <- namedLibrary
  , (bn, b) <- namedLibrary
  ]

-- | Property: extensional functor equality is reflexive on every enumerated
-- functor.  This is a sanity check on 'funcEq' from 'Core'.
--
-- Deterministic: 'conjoin' over all library pairs.
prop_funcEqIsReflexive :: Property
prop_funcEqIsReflexive = conjoin
  [ counterexample ("funcEq failed at " ++ an ++ " -> " ++ bn
                    ++ " (functor index " ++ show k ++ ")")
                   (funcEq a f f)
  | (an, a) <- namedLibrary
  , (bn, b) <- namedLibrary
  , (k, f)  <- zip [0 :: Int ..] (enumerateFunctors a b)
  ]

-- | Named QuickCheck properties exported by this module.  'Main' (or 'Proofs')
-- can extend this list with theorem-level wrappers from other modules.
quickCheckCases :: [(String, Property)]
quickCheckCases =
  [ ("prop_libraryAllValid",                     prop_libraryAllValid)
  , ("prop_libraryAllSegal",                     prop_libraryAllSegal)
  , ("prop_discreteIsSegal",                     prop_discreteIsSegal)
  , ("prop_walkingArrowIsSegal",                 prop_walkingArrowIsSegal)
  , ("prop_pathCategory3IsSegal",                prop_pathCategory3IsSegal)
  , ("prop_fibreOverParallelPair_NotFibreSegal", prop_fibreOverParallelPair_NotFibreSegal)
  , ("prop_parallelPairHom01IsTwo",              prop_parallelPairHom01IsTwo)
  , ("prop_cylinderIsSegal_libraryFunctors",     prop_cylinderIsSegal_libraryFunctors)
  , ("prop_halfReductionIsComputational",        prop_halfReductionIsComputational)
  , ("prop_funcEqIsReflexive",                   prop_funcEqIsReflexive)
  ]

-- | Run a labelled list of properties via 'quickCheckResult'.  Returns 'True'
-- iff every property succeeds.
runProperties :: [(String, Property)] -> IO Bool
runProperties cases = do
  results <- mapM
    (\(name, p) -> do
        putStrLn $ ">>> " ++ name
        r <- quickCheckResult p
        return (name, isSuccess (r :: Result)))
    cases
  let passed = length (filter snd results)
      total  = length results
  putStrLn $ "QuickCheck summary: " ++ show passed ++ "/" ++ show total
          ++ " properties passed"
  return (passed == total)
