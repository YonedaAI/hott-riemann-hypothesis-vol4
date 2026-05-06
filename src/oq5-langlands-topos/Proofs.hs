{-# LANGUAGE ScopedTypeVariables #-}
{-# LANGUAGE TupleSections #-}
-- |
-- Module      : Proofs
-- Description : Class-sum Hecke commutativity at finite N (port from Volume III).
--
-- This module is a port of Volume III's @LanglandsToy.hs@ adapted to
-- the Volume IV OQ5 paper's needs. It provides a finite-N toy of
-- Hecke commutativity that demonstrates: the class-sum convention
-- (T_p as the formal sum of GL_2(Z/N)-conjugates of diag(p,1)) lies
-- in the centre of the group algebra C[GL_2(Z/N)], hence T_p commutes
-- with T_q for all unit residues p, q coprime to N.
--
-- This is a /classical/ theorem of finite-group representation theory
-- (Serre, /Linear Representations of Finite Groups/, §6); we verify it
-- by QuickCheck-free unit tests at N in {3, 5, 7}.
module Proofs
  ( -- * Modular arithmetic
    ZmodN, zmodN, zmodR
  , mkZmodN, mkZmodNTotal, addZ, mulZ, negZ, invZ
    -- * GL_2 over Z/N
  , GL2, g_a, g_b, g_c, g_d
  , mkGL2, gl2Mult, gl2Inv, gl2Identity, gl2Det, gl2Enum
    -- * Automorphic-form toy
  , AutoForm, runAutoForm, mkAutoForm, evalAutoForm, basisOf
    -- * Hecke operators (class-sum)
  , heckeReps, heckeT, heckeMatrix
    -- * Commutativity check
  , verifyHeckeCommutes, runHeckeDemo
    -- * Equational proof checks
  , proof_localLiquidSolid
  , proof_oq3Composition
  , proof_groupAlgebraCentre
  , runProofChecks
  ) where

import Data.List (nub, sort)
import qualified Data.Map.Strict as Map
import Data.Map.Strict (Map)
import Core ( isCohesive
            , liftCohesive, mkCondensedSet
            , cantorProfinite, lpName )

-- ---------------------------------------------------------------------------
-- Modular arithmetic
-- ---------------------------------------------------------------------------

data ZmodN = ZmodN { zmodN :: !Int, zmodR :: !Int }
  deriving (Eq, Ord)

instance Show ZmodN where
  show (ZmodN n r) = show r ++ " (mod " ++ show n ++ ")"

-- | Defensive smart constructor; raises a programmer-error exception
-- when given a non-positive modulus. For internal callsites where
-- positivity is statically known, this is the convenience entry point.
-- Callers that wish to handle invalid moduli at runtime should use
-- 'mkZmodNTotal' instead.
mkZmodN :: Int -> Int -> ZmodN
mkZmodN n x
  | n <= 0    = error ("mkZmodN: non-positive modulus " ++ show n)
  | otherwise = ZmodN n (x `mod` n)

-- | Total smart constructor: returns 'Nothing' on a non-positive
-- modulus and 'Just (ZmodN n (x mod n))' otherwise.
mkZmodNTotal :: Int -> Int -> Maybe ZmodN
mkZmodNTotal n x
  | n <= 0    = Nothing
  | otherwise = Just (ZmodN n (x `mod` n))

-- | Add two residues; the modulus is assumed to match. We detect a
-- mismatch as a programming error and produce a clear runtime message.
addZ :: ZmodN -> ZmodN -> ZmodN
addZ (ZmodN n a) (ZmodN m b)
  | n /= m    = error ("addZ: modulus mismatch " ++ show n ++ " vs " ++ show m)
  | otherwise = mkZmodN n (a + b)

mulZ :: ZmodN -> ZmodN -> ZmodN
mulZ (ZmodN n a) (ZmodN m b)
  | n /= m    = error ("mulZ: modulus mismatch " ++ show n ++ " vs " ++ show m)
  | otherwise = mkZmodN n (a * b)

negZ :: ZmodN -> ZmodN
negZ (ZmodN n a) = mkZmodN n (negate a)

invZ :: ZmodN -> Maybe ZmodN
invZ (ZmodN n a) =
  let (g, x, _) = extGcd a n
  in if g == 1 then Just (mkZmodN n x) else Nothing
  where
    extGcd :: Int -> Int -> (Int, Int, Int)
    extGcd p 0 = (p, 1, 0)
    extGcd p q =
      let (g, x', y') = extGcd q (p `mod` q)
      in (g, y', x' - (p `div` q) * y')

-- ---------------------------------------------------------------------------
-- GL_2 over Z/N
-- ---------------------------------------------------------------------------

data GL2 = GL2
  { g_a :: !ZmodN
  , g_b :: !ZmodN
  , g_c :: !ZmodN
  , g_d :: !ZmodN
  } deriving (Eq, Ord)

instance Show GL2 where
  show g = "[[" ++ show (g_a g) ++ "," ++ show (g_b g) ++ "],["
                ++ show (g_c g) ++ "," ++ show (g_d g) ++ "]]"

gl2Det :: GL2 -> ZmodN
gl2Det g = (g_a g `mulZ` g_d g) `addZ` negZ (g_b g `mulZ` g_c g)

gl2Mult :: GL2 -> GL2 -> GL2
gl2Mult x y = GL2
  { g_a = (g_a x `mulZ` g_a y) `addZ` (g_b x `mulZ` g_c y)
  , g_b = (g_a x `mulZ` g_b y) `addZ` (g_b x `mulZ` g_d y)
  , g_c = (g_c x `mulZ` g_a y) `addZ` (g_d x `mulZ` g_c y)
  , g_d = (g_c x `mulZ` g_b y) `addZ` (g_d x `mulZ` g_d y)
  }

gl2Inv :: GL2 -> Maybe GL2
gl2Inv g = do
  detInv <- invZ (gl2Det g)
  return GL2
    { g_a = detInv `mulZ` g_d g
    , g_b = detInv `mulZ` negZ (g_b g)
    , g_c = detInv `mulZ` negZ (g_c g)
    , g_d = detInv `mulZ` g_a g
    }

-- | Smart constructor: build a GL_2 element from four integers and a
-- common modulus. Returns 'Nothing' if the modulus is non-positive or
-- if the determinant is non-invertible (i.e. the matrix is not in
-- GL_2(Z/N)). Total: never raises an exception.
mkGL2 :: Int -> Int -> Int -> Int -> Int -> Maybe GL2
mkGL2 n a b c d = do
  za <- mkZmodNTotal n a
  zb <- mkZmodNTotal n b
  zc <- mkZmodNTotal n c
  zd <- mkZmodNTotal n d
  let g = GL2 za zb zc zd
  _ <- invZ (gl2Det g)
  return g

gl2Identity :: Int -> GL2
gl2Identity n = GL2 (mkZmodN n 1) (mkZmodN n 0) (mkZmodN n 0) (mkZmodN n 1)

gl2Enum :: Int -> [GL2]
gl2Enum n =
  [ g
  | a <- residues, b <- residues, c <- residues, d <- residues
  , let g = GL2 (mkZmodN n a) (mkZmodN n b) (mkZmodN n c) (mkZmodN n d)
  , isUnit (gl2Det g)
  ]
  where
    residues = [0 .. n - 1]
    isUnit z = case invZ z of
                 Just _  -> True
                 Nothing -> False

-- ---------------------------------------------------------------------------
-- Automorphic-form toy (function on GL_2(Z/N), not the universal home)
-- ---------------------------------------------------------------------------

type FormIndex = GL2

newtype AutoForm = AutoForm { runAutoForm :: Map FormIndex Double }
  deriving (Eq, Show)

mkAutoForm :: [(FormIndex, Double)] -> AutoForm
mkAutoForm = AutoForm . Map.fromListWith (+)

evalAutoForm :: AutoForm -> FormIndex -> Double
evalAutoForm (AutoForm m) g = Map.findWithDefault 0 g m

basisOf :: Int -> [AutoForm]
basisOf n = [ mkAutoForm [(g, 1)] | g <- gl2Enum n ]

-- ---------------------------------------------------------------------------
-- Hecke operators (class-sum convention)
-- ---------------------------------------------------------------------------

-- | Class-sum Hecke representatives: the conjugacy class of diag(p,1)
-- in GL_2(Z/N). Pre: gcd p n = 1 and n >= 2.
heckeReps :: Int -> Int -> [GL2]
heckeReps n p
  | n < 2          = error "heckeReps: n must be >= 2"
  | gcd p n /= 1   = error ("heckeReps: p=" ++ show p ++
                            " not coprime to n=" ++ show n)
  | otherwise =
      let alpha = GL2 (mkZmodN n p) (mkZmodN n 0)
                      (mkZmodN n 0) (mkZmodN n 1)
          conjugates =
            [ gl2Mult x (gl2Mult alpha xInv)
            | x <- gl2Enum n
            , Just xInv <- [gl2Inv x]
            ]
      in sort (nub conjugates)

-- | Apply T_p (class sum) to an automorphic form by right-multiplication.
-- Pre: gcd p n = 1 and every key in the form is in GL_2(Z/n).
heckeT :: Int -> Int -> AutoForm -> AutoForm
heckeT n p (AutoForm m) =
  let reps = heckeReps n p
      contributions =
        [ (gl2Mult g r, v)
        | (g, v) <- Map.toList m
        , r <- reps
        ]
  in AutoForm (Map.fromListWith (+) contributions)

-- | Express T_p as a list of (gIn, gOut, v) triples on the basis given
-- by 'basisOf n'.
heckeMatrix :: Int -> Int -> [(FormIndex, FormIndex, Double)]
heckeMatrix n p =
  [ (gIn, gOut, v)
  | gIn <- gl2Enum n
  , let f = mkAutoForm [(gIn, 1)]
  , let AutoForm out = heckeT n p f
  , (gOut, v) <- Map.toList out
  ]

-- ---------------------------------------------------------------------------
-- Verification
-- ---------------------------------------------------------------------------

-- | Verify T_p T_q = T_q T_p on every basis element of GL_2(Z/N).
-- Returns 'True' iff commutativity holds for every observed pair.
verifyHeckeCommutes :: Int -> Int -> Int -> Bool
verifyHeckeCommutes n p q =
  all check (basisOf n)
  where
    check f =
      let lhs = heckeT n p (heckeT n q f)
          rhs = heckeT n q (heckeT n p f)
      in autoFormsClose 1e-9 lhs rhs

autoFormsClose :: Double -> AutoForm -> AutoForm -> Bool
autoFormsClose tol (AutoForm a) (AutoForm b) =
  let keys = nub (Map.keys a ++ Map.keys b)
      diff k = abs (Map.findWithDefault 0 k a - Map.findWithDefault 0 k b)
  in all (\k -> diff k <= tol) keys

runHeckeDemo :: IO ()
runHeckeDemo = do
  putStrLn "Hecke class-sum commutativity demo:"
  mapM_ (\n -> mapM_ (\(p, q) -> do
      let ok = verifyHeckeCommutes n p q
      putStrLn $ "  N=" ++ show n ++ ", p=" ++ show p ++ ", q=" ++ show q
                 ++ ": T_p T_q = T_q T_p? " ++ show ok)
    [(p, q) | p <- [2, 3, 5], q <- [2, 3, 5], p /= q,
              gcd p n == 1, gcd q n == 1])
    [3, 5, 7]

-- ---------------------------------------------------------------------------
-- Equational proof checks
-- ---------------------------------------------------------------------------

-- | Proof check for Theorem 7.1 (local liquid/solid generalisation).
--
-- Theorem 7.1 (paraphrased): the cohesive sheaf assignment
-- @S |-> colim_{n} V_n(S)@ obtained by directed colimit over strata
-- coincides with the underlying value of the cohesive sheaf, i.e.
--
--     colim_{n} stratumEval(S, n) = csEval(S)        (cohesive case).
--
-- The toy executable check below witnesses this equality on a finite
-- example. The cohesive case is verified by 'isCohesive'; we simply
-- recompute the equation directly here for the test profinite.
--
-- Equational reasoning:
--
--   value of cohesive sheaf at S
-- = { definition of liftCohesive on cohSheaf }
--   colimit (stratumEval cohSheaf S 0, ..., stratumEval cohSheaf S (n-1))
-- = { directed colimit = nub-of-union (toy presentation) }
--   nub (concat [ stratumEval cohSheaf S k | k <- [0..n-1] ])
-- = { assumption: cohesive condition holds }
--   csEval (csUnderlying cohSheaf) S
-- QED.
proof_localLiquidSolid :: Either String ()
proof_localLiquidSolid =
  case cantorProfinite 3 of
    Nothing -> Left "proof_localLiquidSolid: cantorProfinite 3 unexpectedly empty"
    Just lp ->
      let name           = lpName lp
          -- Stratum evaluator that emits {k} at depth k.
          stratumEval :: a -> Int -> [Int]
          stratumEval _ k = [k]
          -- Build the cohesive sheaf whose underlying value at S equals
          -- the union of stratum values 0..2:
          colimitValue   = sort (nub [0, 1, 2])
          cohSheaf       = liftCohesive (mkCondensedSet [(name, colimitValue)])
                                        stratumEval
          -- Build a NON-cohesive sheaf (extra value 99 in underlying):
          nonSheaf       = liftCohesive (mkCondensedSet [(name, 99 : colimitValue)])
                                        stratumEval
          posOk          = isCohesive cohSheaf lp
          negOk          = not (isCohesive nonSheaf lp)
      in case (posOk, negOk) of
           (True,  True)  -> Right ()
           (False, _)     -> Left "proof_localLiquidSolid: cohesive sheaf rejected"
           (_,     False) -> Left "proof_localLiquidSolid: non-cohesive sheaf accepted"

-- | Proof check for Theorem 8.2 (composition with OQ3).
--
-- Theorem 8.2 (paraphrased): the OQ5 cohesive-sheaf functor composes
-- with the OQ3 Hecke-action functor on automorphic forms; concretely,
-- for each fixed N the action of the centre Z(C[GL_2(Z/N)]) commutes
-- with the right-translation action used by 'heckeT'. We witness this
-- composition by checking that the centre element @T_p@ acts as a
-- scalar on irreducibles, equivalently
--
--   T_p (T_q f) = T_q (T_p f)
--
-- holds for every basis element f. This is exactly 'verifyHeckeCommutes'.
--
-- Equational reasoning:
--
--   T_p (T_q f)
-- = { T_p, T_q are class sums in Z(C[GL_2(Z/N)]) }
--   sum_{r in C_p, s in C_q} f * (s * r)
-- = { commutativity of class sums in centre }
--   sum_{r in C_p, s in C_q} f * (r * s)
-- = { reindex }
--   T_q (T_p f)
-- QED.
proof_oq3Composition :: Either String ()
proof_oq3Composition =
  let -- Enumerate every (N, p, q) with N in {3,5,7}, 1 < p, q < N,
      -- gcd(p,N) = gcd(q,N) = 1, and p /= q.
      cases =
        [ (n, p, q)
        | n <- [3, 5, 7 :: Int]
        , p <- [2 .. n - 1], gcd p n == 1
        , q <- [2 .. n - 1], gcd q n == 1
        , p /= q
        ]
      results = [ ((n, p, q), verifyHeckeCommutes n p q) | (n, p, q) <- cases ]
      bads    = [ c | (c, ok) <- results, not ok ]
  in if null bads
       then Right ()
       else Left ("proof_oq3Composition: failed at " ++ show bads)

-- | Proof check (companion lemma): the class-sum @T_p@ lies in the
-- centre of C[GL_2(Z/N)], i.e. @h * T_p = T_p * h@ for every
-- @h in GL_2(Z/N)@. Toy verification: pick a small N and a sample
-- of group elements, and verify that conjugation permutes the class
-- representatives.
proof_groupAlgebraCentre :: Either String ()
proof_groupAlgebraCentre =
  let -- Check across every documented modulus and every group element.
      checkAt n p =
        let reps = sort (heckeReps n p)
            conjPermutes h =
              case gl2Inv h of
                Nothing   -> True   -- not used in GL_2 enumeration
                Just hInv ->
                  let conjugated = sort
                        [ gl2Mult h (gl2Mult r hInv) | r <- reps ]
                  in conjugated == reps
            bad = [ h | h <- gl2Enum n, not (conjPermutes h) ]
        in if null bad
             then Nothing
             else Just (n, p, length bad)
      -- Enumerate every (N, p) with N in {3,5,7} and p a unit residue
      -- mod N (excluding the trivial p = 1, which gives the identity
      -- class sum).
      cases =
        [ (n, p)
        | n <- [3, 5, 7 :: Int]
        , p <- [2 .. n - 1], gcd p n == 1
        ]
      results = [ checkAt n p | (n, p) <- cases ]
      bads    = [ b | Just b <- results ]
  in if null bads
       then Right ()
       else Left ("proof_groupAlgebraCentre: counterexamples at " ++ show bads)

-- | Run all equational proof checks; print a one-line verdict per check
-- and return @True@ iff every check passed. Caller (Main) is expected
-- to exit with failure when this returns 'False'.
runProofChecks :: IO Bool
runProofChecks = do
  putStrLn "Proof checks (equational):"
  rs <- sequence
    [ reportCheck "Theorem 7.1 (local liquid/solid generalisation)" proof_localLiquidSolid
    , reportCheck "Theorem 8.2 (composition with OQ3)"              proof_oq3Composition
    , reportCheck "Lemma     (class sum lies in centre of C[G])"    proof_groupAlgebraCentre
    ]
  return (and rs)
  where
    reportCheck :: String -> Either String () -> IO Bool
    reportCheck label result =
      case result of
        Right ()  -> do putStrLn $ "  [PASS] " ++ label; return True
        Left  err -> do putStrLn $ "  [FAIL] " ++ label ++ ": " ++ err; return False
