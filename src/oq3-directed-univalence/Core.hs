{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE ScopedTypeVariables #-}

-- |
-- Module      : Core
-- Description : Volume IV core API for finite Segal types and functors.
-- Copyright   : (c) The YonedaAI Collaboration, 2026
-- License     : research-internal
--
-- Volume IV port of the Volume III @DirectedSegal.hs@ infrastructure for
-- the OQ3 directed-univalence paper.  The @Core@ module exposes:
--
--   * the 'FiniteSegal' record for a finite combinatorial Segal type;
--   * a small library of named examples used by the no-go theorem
--     (\cref{thm:nogo}) and the finite directed univalence theorem
--     (\cref{thm:fin-dir-univ}); and
--   * the 'SegalFunctor' record together with structural-equality and
--     enumeration utilities.
--
-- The intent is that 'Properties' adds Segal/functoriality predicates and
-- the cylinder construction; 'Proofs' assembles these into the directed
-- univalence checker for the finite case and the no-go witness.
module Core
  ( FiniteSegal (..)
  , SegalFunctor (..)
  , validFiniteSegal
  , discreteSegal
  , walkingArrow
  , parallelPair
  , pathCategory3
  , funcEq
  , candidateMaps
  ) where

import qualified Data.Map.Strict as M
import           Data.Map.Strict (Map)
import           Data.Maybe      (fromMaybe)
import qualified Data.Set        as S
import           GHC.Generics    (Generic)

-- | A finite Segal type.  Objects are 'Int' indices @0, 1, ..., nObj-1@.
-- 'homs' gives the Hom-cardinality matrix; 'compose' gives the partial
-- composition table.  Identities are the morphism with index 0 in each
-- @homs ! (i,i)@.
data FiniteSegal = FiniteSegal
  { nObj    :: !Int
  , homs    :: Map (Int, Int) Int
      -- ^ @(i,j) -> |Hom(i,j)|@
  , compose :: Map ((Int, Int, Int), (Int, Int)) Int
      -- ^ @((i,j,k), (g, f)) -> h@, where @g : j -> k@, @f : i -> j@,
      -- @h : i -> k@.
  } deriving (Eq, Show, Generic)

-- | A functor between finite Segal types: object map plus per-Hom morphism
-- map.  Functoriality (preservation of identities and composition) is checked
-- separately in 'Properties.isFunctor'.
data SegalFunctor = SegalFunctor
  { onObj :: Int -> Int
  , onMor :: (Int, Int) -> Int -> Int
  }

-- | Structural well-formedness of a 'FiniteSegal' record:
--
--   * @nObj >= 0@;
--   * the @homs@ table has exactly one entry for every @(i,j)@ with
--     @0 <= i, j < nObj@, and every cardinality is @>= 0@;
--   * every entry of @compose@ has @0 <= i,j,k < nObj@, the source
--     @(g, f)@ pair is in range for @homs (j,k)@ and @homs (i,j)@, and
--     the recorded composite is in range for @homs (i,k)@.
--
-- Note this does NOT check the Segal axioms themselves (existence,
-- identities, well-typedness of every composable pair); that is the role
-- of 'Properties.isSegal'.  This validator only rules out malformed raw
-- tables such as negative cardinalities or out-of-range entries.
validFiniteSegal :: FiniteSegal -> Bool
validFiniteSegal s =
  let n   = nObj s
      hm  = homs s
      cm  = compose s
      expectedHomKeys =
        S.fromList [ (i, j) | i <- [0 .. n - 1], j <- [0 .. n - 1] ]
      homKeysOK =
        M.keysSet hm == expectedHomKeys &&
        all (>= 0) (M.elems hm)
      hom i j = fromMaybe 0 (M.lookup (i, j) hm)
      composeKeyOK ((i,j,k), (g, f)) =
        i >= 0 && i < n && j >= 0 && j < n && k >= 0 && k < n &&
        f >= 0 && f < hom i j && g >= 0 && g < hom j k
      composeValueOK ((i, _, k), _) v =
        v >= 0 && v < hom i k
      composeOK = all
        (\(key, v) -> composeKeyOK key && composeValueOK key v)
        (M.toList cm)
  in n >= 0 && homKeysOK && composeOK

-- | Extensional equality of functors on a given source.
funcEq :: FiniteSegal -> SegalFunctor -> SegalFunctor -> Bool
funcEq src f g =
  all (\i -> onObj f i == onObj g i) [0 .. nObj src - 1] &&
  all (\(i,j,m) -> onMor f (i,j) m == onMor g (i,j) m)
      [ (i,j,m)
      | i <- [0 .. nObj src - 1]
      , j <- [0 .. nObj src - 1]
      , let card = fromMaybe 0 (M.lookup (i,j) (homs src))
      , m <- [0 .. card - 1]
      ]

------------------------------------------------------------------------------
-- Library of named examples.
------------------------------------------------------------------------------

-- | The discrete Segal type on @n@ objects: only identity morphisms.
discreteSegal :: Int -> FiniteSegal
discreteSegal n = FiniteSegal
  { nObj = n
  , homs = M.fromList [((i, j), if i == j then 1 else 0)
                      | i <- [0 .. n - 1], j <- [0 .. n - 1]]
  , compose = M.fromList [(((i, i, i), (0, 0)), 0) | i <- [0 .. n - 1]]
  }

-- | The walking arrow @\\twoI@: 2 objects, one non-identity morphism
-- @0 -> 1@.  Used as the witness type in the no-go theorem.
walkingArrow :: FiniteSegal
walkingArrow = FiniteSegal
  { nObj = 2
  , homs = M.fromList [((0,0),1), ((0,1),1), ((1,0),0), ((1,1),1)]
  , compose = M.fromList
      [ (((0,0,0), (0,0)), 0)
      , (((1,1,1), (0,0)), 0)
      , (((0,0,1), (0,0)), 0)
      , (((0,1,1), (0,0)), 0)
      ]
  }

-- | The walking parallel pair @0 \\rightrightarrows 1@: 2 objects, 2 parallel
-- arrows, used by the no-go observation in Volume III and as a sub-object of
-- the witness in the structural no-go of Volume IV.
parallelPair :: FiniteSegal
parallelPair = FiniteSegal
  { nObj = 2
  , homs = M.fromList [((0,0),1), ((0,1),2), ((1,0),0), ((1,1),1)]
  , compose = M.fromList
      [ (((0,0,0), (0,0)), 0)
      , (((1,1,1), (0,0)), 0)
      , (((0,0,1), (0,0)), 0)
      , (((0,0,1), (1,0)), 1)
      , (((0,1,1), (0,0)), 0)
      , (((0,1,1), (0,1)), 1)
      ]
  }

-- | The path category @A_3 = \\bullet \\to \\bullet \\to \\bullet@.
pathCategory3 :: FiniteSegal
pathCategory3 = FiniteSegal
  { nObj = 3
  , homs = M.fromList [ ((0,0),1), ((0,1),1), ((0,2),1)
                      , ((1,0),0), ((1,1),1), ((1,2),1)
                      , ((2,0),0), ((2,1),0), ((2,2),1) ]
  , compose = M.fromList
      [ (((0,0,0), (0,0)), 0), (((1,1,1), (0,0)), 0), (((2,2,2), (0,0)), 0)
      , (((0,0,1), (0,0)), 0), (((0,1,1), (0,0)), 0)
      , (((0,0,2), (0,0)), 0), (((0,2,2), (0,0)), 0)
      , (((1,1,2), (0,0)), 0), (((1,2,2), (0,0)), 0)
      , (((0,1,2), (0,0)), 0)
      ]
  }

------------------------------------------------------------------------------
-- Enumeration of candidate functor data.
------------------------------------------------------------------------------

-- | Enumerate all object/morphism map pairs from @src@ to @tgt@, with no
-- functoriality check.  Each candidate is a pair of total functions
-- @(Int -> Int, (Int, Int) -> Int -> Int)@ that out-of-range to @0@.
candidateMaps :: FiniteSegal -> FiniteSegal
              -> [(Int -> Int, (Int, Int) -> Int -> Int)]
candidateMaps src tgt =
  let nS = nObj src
      nT = nObj tgt
      objMaps = sequence (replicate nS [0 .. nT - 1])
      mkObjFun obs i
        | i >= 0 && i < length obs = obs !! i
        | otherwise                = 0
      morForObjs obs =
        let pairs = [(i,j) | i <- [0 .. nS - 1], j <- [0 .. nS - 1]]
            choices = [ choicesFor obs (i,j) | (i,j) <- pairs ]
        in sequence choices
      choicesFor obs (i,j) =
        let card  = fromMaybe 0 (M.lookup (i,j) (homs src))
            tCard = fromMaybe 0
                       (M.lookup (mkObjFun obs i, mkObjFun obs j) (homs tgt))
        in if card == 0
              then [[]]
              else sequence (replicate card [0 .. tCard - 1])
      mkMorFun morLists (i,j) =
        let ix = i * nS + j
            row = if ix >= 0 && ix < length morLists
                     then morLists !! ix
                     else []
        in \m ->
             if m >= 0 && m < length row then row !! m else 0
  in do
    obs <- objMaps
    morLists <- morForObjs obs
    return (mkObjFun obs, mkMorFun morLists)
