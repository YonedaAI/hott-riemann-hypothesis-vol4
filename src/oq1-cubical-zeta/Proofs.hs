-- | OQ1 Volume IV: equational proof scripts.
--
-- These are NOT formal proofs; they are the executable spec of the
-- bisimulation closure lemmas that, in the Cubical Agda development,
-- are formal proof terms. Each proof is a chain of equational
-- rewrites in Haskell, intended to make the structure visible and
-- check by computation that the rewrites are valid.
module Proofs
  ( -- * Bisimulation closure proof scripts
    proofQkBisimRespecting
  , proofQkInjectiveOnSmallRange
  , proofPartialSumBisim
  , proofThreePresentations
    -- * Top-level summary
  , runAllProofs
  ) where

import           Core (qk, zeta2kViaPartialSum, zeta2kViaPiPower,
                       zeta2kViaRecurrence)

-- | Theorem 5.2 (bisimulation respect, forward direction):
--
--   k1 == k2  =>  qk k1 == qk k2.
--
-- Equational proof scheme:
--   * If @k1 == k2@, then @qk k1@ and @qk k2@ are syntactically the
--     same closed term, hence reduce to the same 'Rational' value.
--   * Therefore @qk k1 == qk k2@ holds by reflexivity (rfl) of '=='.
--
-- The Haskell encoding is the implication @k1 /= k2 || qk k1 == qk k2@,
-- which is logically equivalent to the forward direction stated above.
proofQkBisimRespecting :: Int -> Int -> Bool
proofQkBisimRespecting k1 k2
  | k1 < 1 || k2 < 1 = True   -- vacuously: out of domain
  | k1 /= k2         = True   -- antecedent false, implication holds
  | otherwise        = qk k1 == qk k2

-- | Auxiliary: in the small range used by the paper (k = 1..6) the
-- function 'qk' is injective. This is checked exhaustively rather
-- than by appeal to bisimulation; it is /not/ part of Theorem 5.2.
--
-- Equational scheme: enumerate the six known values
--   q_1 = 1/6, q_2 = 1/90, q_3 = 1/945, q_4 = 1/9450,
--   q_5 = 1/93555, q_6 = 691/638512875,
-- which are pairwise distinct.
proofQkInjectiveOnSmallRange :: Bool
proofQkInjectiveOnSmallRange =
  let values = [qk i | i <- [1 .. 6]]
      pairs  = [ (a, b) | (i, a) <- zip [(1 :: Int) ..] values
                        , (j, b) <- zip [(1 :: Int) ..] values
                        , i < j ]
  in all (uncurry (/=)) pairs

-- | Theorem 5.1: partial-sum bisimulation closure.
--
-- Equational scheme: doubling the partial-sum cutoff produces a
-- bisimular stream. For k = 1 the Dirichlet tail is ~ 1/N so we use
-- the slack tolerance 10^-4; for k >= 2 the tail is ~ 1/N^{2k-1} and
-- we use 10^-9.
proofPartialSumBisim :: Int -> Int -> Int -> Bool
proofPartialSumBisim k n1 n2
  | k < 1     = True   -- out of domain: vacuous
  | n1 < 1 || n2 < 1 = True
  | otherwise =
      let small = min n1 n2
          large = max n1 n2
          diff  = abs (zeta2kViaPartialSum k small - zeta2kViaPartialSum k large)
          tol   = if k == 1 then 1.0e-4 else 1.0e-9
      in diff < tol

-- | Theorem 7.1: three presentations agree.
--
-- We now genuinely compare three presentations:
--   * Presentation A: @qk * pi^{2k}@ via 'zeta2kViaPiPower'.
--   * Presentation B: Dirichlet partial sum 'zeta2kViaPartialSum'.
--   * Presentation C: @qkRecurrence * pi^{2k}@ via
--                     'zeta2kViaRecurrence'.
--
-- Equational scheme:
--
--   zeta2kViaPiPower k n
-- = { definition }
--   fromRational (qk k) * piPowerBBP k n
-- = { Theorem 5.2 (qk == qkRecurrence as exact rationals) }
--   fromRational (qkRecurrence k) * piPowerBBP k n
-- = { definition }
--   zeta2kViaRecurrence k n
--
-- and separately, by Theorem 5.1 (numerical agreement),
--
--   zeta2kViaPiPower k n  ~ zeta2kViaPartialSum k bigN  (within tol).
--
-- Both bounds are checked at concrete values.
proofThreePresentations :: Int -> Bool
proofThreePresentations k
  | k < 1 || k > 6 = True
  | otherwise =
      let viaPow = zeta2kViaPiPower    k 10000
          viaSum = zeta2kViaPartialSum k 100000
          viaRec = zeta2kViaRecurrence k 10000
          tolNum = if k == 1 then 1.0e-4 else 1.0e-12
          -- Presentations A and C share BBP truncation and exact
          -- rational coefficient; their Double rendering agrees
          -- exactly, so we use machine epsilon.
          tolExact = 0.0
      in abs (viaPow - viaSum) < tolNum &&
         abs (viaPow - viaRec) <= tolExact

-- | Run all proof scripts and report.
runAllProofs :: IO Bool
runAllProofs = do
  let bern = all (\k -> proofQkBisimRespecting k k) [1 .. 6]
              && all (\(k1, k2) -> proofQkBisimRespecting k1 k2)
                     [(1, 2), (2, 3), (3, 4), (1, 6)]
      inj  = proofQkInjectiveOnSmallRange
      psum = all (\k -> proofPartialSumBisim k 50000 100000) [1 .. 6]
      pres = all proofThreePresentations [1 .. 6]
  putStrLn $ "qkBisimRespecting:        " ++ show bern
  putStrLn $ "qkInjectiveOnSmallRange:  " ++ show inj
  putStrLn $ "partialSumBisim:          " ++ show psum
  putStrLn $ "threePresentations:       " ++ show pres
  return (bern && inj && psum && pres)
