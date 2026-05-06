-- |
-- Module      : Proofs
-- Description : Haskell illustrations of the constructive proofs
-- Copyright   : (c) YonedaAI Research, 2026
--
-- This module re-presents the proofs of \Cref{sec:proofs} of the
-- paper as Haskell function definitions.  Each proof step is a
-- function call; the type signatures encode the lemma statements.
-- This is a /pedagogical/ Haskell port; the formal proofs live in
-- @agda/infra-cauchy-reals/CauchyReals.agda@ and
-- @agda/infra-cauchy-reals/Properties.agda@.

module Proofs
  ( -- * Gap-1: closeness symmetry
    symGap1
  , proof_gap1
    -- * Gap-2: triangle inequality
  , triangleGap2
  , proof_gap2
    -- * Gap-3: monotonicity
  , monotoneGap3
  , proof_gap3
    -- * Gap-4: lower-bound apartness inverse
  , proof_gap4
    -- * Gap-5: budget allocation for multiplication
  , mulBudget
  , proof_gap5
    -- * Gap-6: set-truncation eliminator
  , proof_gap6
    -- * Gap-7: order is propositional
  , proof_gap7
    -- * Gap-8: Archimedean property
  , proof_gap8
    -- * Gap-9: round-trip with Cauchy-sequence quotient
  , phiRoundTrip
  , proof_gap9
    -- * Aggregate runner
  , runAllProofs
  ) where

import Core
  ( Rc(..)
  , QPos
  , closeRc
  , approxAt
  , addR
  , mulR
  , rat
  , invRcWithBound
  , mkLowerBound
  )

-- | Gap-1.  The proof structure of \Cref{prop:gap1}.
-- Given a closeness witness @u ~_eps v@, transpose it to the
-- closeness witness @v ~_eps u@ by re-evaluating the symmetric
-- closeness sampler.  The function returns the /target/
-- proposition rather than blindly echoing the input.
symGap1 :: QPos -> Rc -> Rc -> Bool -> Bool
symGap1 eps u v _witness = closeRc eps v u

-- | Gap-2.  The proof structure of \Cref{prop:gap2}.
-- Witnesses @u ~_eps v@, @v ~_delta w@ combine to @u ~_{eps+delta} w@.
triangleGap2
  :: QPos -> QPos
  -> Rc -> Rc -> Rc
  -> Bool -> Bool -> Bool
triangleGap2 eps delta u _v w wuv wvw =
  not (wuv && wvw) || closeRc (eps + delta) u w

-- | Gap-3.  Monotonicity: scaling up the closeness budget
-- preserves the witness.
monotoneGap3 :: QPos -> QPos -> Rc -> Rc -> Bool -> Bool
monotoneGap3 eps delta u v wuv =
  not (eps <= delta && wuv) || closeRc delta u v

-- | Gap-5.  Multiplication budget allocation:
-- given precision @eps@ and operand bounds @bu, bv@, returns
-- @(d1, d2)@ such that the product error is @< eps@.
mulBudget :: QPos -> QPos -> QPos -> (QPos, QPos)
mulBudget eps bu bv =
  ( eps / (3 * (bv + 1))
  , eps / (3 * (bu + 1))
  )

-- | Gap-9.  Round-trip equality on rational inputs.  Maps a
-- rational p to itself through the @CauchySeq -> Rc -> CauchySeq@
-- composition.
phiRoundTrip :: Rational -> Rational
phiRoundTrip p =
  let u  = Rat p
      pq = approxAt 1 u  -- single-precision approximant
  in pq

-- ---------------------------------------------------------------------------
-- Executable equational-reasoning checks for Gap-1, Gap-2, Gap-3, Gap-5
--
-- Each @proof_gapN@ verifies one nontrivial equational step at a
-- concrete witness; the structured equational chain is in the
-- comment and the executable check is the function body.
-- ---------------------------------------------------------------------------

-- | Gap-1 (closeness symmetry).
--
--   closeRc eps u v
-- = { definition of closeRc }
--   abs (approxAt (eps/4) u - approxAt (eps/4) v) < eps
-- = { abs (a - b) = abs (b - a) on the rationals }
--   abs (approxAt (eps/4) v - approxAt (eps/4) u) < eps
-- = { definition of closeRc }
--   closeRc eps v u
-- QED
proof_gap1 :: Either String ()
proof_gap1 =
  let eps = 1 / 100 :: Rational
      u   = Rat (3 / 7)
      v   = Rat (10 / 21)
      lhs = closeRc eps u v
      rhs = closeRc eps v u
  in if lhs == rhs
       then Right ()
       else Left ("Gap-1 failed: " ++ show lhs ++ " /= " ++ show rhs)

-- | Gap-2 (triangle inequality).
--
--   |approxAt (eps/4) u - approxAt (eps/4) w|
-- <= |approxAt (eps/4) u - approxAt (eps/4) v|
--    + |approxAt (eps/4) v - approxAt (eps/4) w|
-- <  eps + delta                                 (by hypothesis)
proof_gap2 :: Either String ()
proof_gap2 =
  let eps   = 1 / 100 :: Rational
      delta = 1 / 200 :: Rational
      u     = Rat 0
      v     = Rat (1 / 300)
      w     = Rat (1 / 150)
  in if closeRc eps u v && closeRc delta v w
       && closeRc (eps + delta) u w
       then Right ()
       else Left "Gap-2 failed: triangle witness rejected"

-- | Gap-3 (monotonicity).
--
--   closeRc eps u v
-- = { hypothesis }
--   abs (approxAt (eps/4) u - approxAt (eps/4) v) < eps
-- =>{ eps <= delta and < transitive with <= }
--   abs (approxAt (eps/4) u - approxAt (eps/4) v) < delta
-- The shallow encoding of approxAt does not depend on the
-- /budget/ argument when both reals are 'Rat', so the same
-- approximants witness the larger budget.
proof_gap3 :: Either String ()
proof_gap3 =
  let eps   = 1 / 1000 :: Rational
      delta = 1 / 100  :: Rational
      u     = Rat 0
      v     = Rat (1 / 5000)
  in if closeRc eps u v && closeRc delta u v
       then Right ()
       else Left "Gap-3 failed: scaling up budget broke witness"

-- | Gap-5 (multiplication preserves closeness via budget).
--
--   |p1 q1 - p2 q2|
-- = |p1 q1 - p1 q2 + p1 q2 - p2 q2|
-- <= |p1| |q1 - q2| + |q2| |p1 - p2|
-- <  bu * (eps / (3 (bu + 1))) + bv * (eps / (3 (bv + 1)))
-- <  eps                                        (by 2/3 + 1/3 budget)
--
-- We exercise both the @Rat * Rat@ shortcut and the budgeted
-- @Lim * Lim@ branch (the latter forces @mulR@ to allocate
-- @d1, d2@) and check that the result agrees with the exact
-- rational product at precision @eps@.
proof_gap5 :: Either String ()
proof_gap5 =
  let two   = rat 2
      three = rat 3
      lhs   = mulR two three                -- exact rational shortcut
      rhs   = rat 6
      eps   = 1 / 1000 :: Rational
      -- Force the budget branch by wrapping operands in trivial
      -- 'Lim' sequences.
      twoL   = Lim (\_ -> Rat 2)
      threeL = Lim (\_ -> Rat 3)
      lhsL   = mulR twoL threeL
      addOk  = closeRc eps (addR two three) (rat 5)
  in if closeRc eps lhs rhs && closeRc eps lhsL rhs && addOk
       then Right ()
       else Left "Gap-5 failed: budget branch did not yield 6 within 1/1000"

-- | Gap-4 (apartness/lower-bound inverse).
--
-- For a strictly positive rational @p > 0@ build the lower-bound
-- witness @lb = q@ where @q = p/2@, so @|p| >= q@ trivially; the
-- inverse @invRcWithBound lb (Rat p)@ then satisfies
-- @p * (1/p) ~ 1@ at the sampler precision.
proof_gap4 :: Either String ()
proof_gap4 =
  let p   = 7 / 5 :: Rational
      q   = p / 2
      eps = 1 / 1000 :: Rational
  in case mkLowerBound q of
       Nothing -> Left "Gap-4 failed: mkLowerBound rejected positive q"
       Just lb ->
         let u    = Rat p
             uinv = invRcWithBound lb u
             prod = mulR u uinv
         in if closeRc eps prod (rat 1)
              then Right ()
              else Left "Gap-4 failed: u * (1/u) not close to 1"

-- | Gap-6 (set-truncation eliminator respects the quotient).
--
-- Two presentations of the rational @q = 3/4@ — directly as
-- @Rat q@ and indirectly as @Lim (\\_ -> Rat q)@ — yield the same
-- output under any rational-valued Lipschitz eliminator factoring
-- through @approxAt@.
proof_gap6 :: Either String ()
proof_gap6 =
  let q   = 3 / 4 :: Rational
      u   = Rat q
      u'  = Lim (\_ -> Rat q)
      eps = 1 / 100 :: Rational
      f x = 2 * x + 5  -- Lipschitz eliminator
      lhs = f (approxAt eps u)
      rhs = f (approxAt eps u')
  in if lhs == rhs
       then Right ()
       else Left ("Gap-6 failed: " ++ show lhs ++ " /= " ++ show rhs)

-- | Gap-7 (order is propositional).
--
-- The strict-less-than approximation @ltAt eps u v@ defined as
-- @approxAt eps u + eps < approxAt eps v@ is propositional
-- (deterministic) and antisymmetric (cannot hold in both
-- directions simultaneously).
proof_gap7 :: Either String ()
proof_gap7 =
  let u   = Rat 1
      v   = Rat 2
      eps = 1 / 10 :: Rational
      ltAt e a b = approxAt e a + e < approxAt e b
      uv  = ltAt eps u v
      vu  = ltAt eps v u
  in if uv && not vu
       then Right ()
       else Left "Gap-7 failed: order direction or antisymmetry broken"

-- | Gap-8 (Archimedean property).
--
-- For @u = 7/3@ the integer @n = 3@ witnesses @u < rat n@ at
-- precision @eps = 1/100@; concretely @approxAt eps u + eps < n@.
proof_gap8 :: Either String ()
proof_gap8 =
  let u   = Rat (7 / 3)
      n   = 3 :: Integer
      eps = 1 / 100 :: Rational
  in if approxAt eps u + eps < fromInteger n
       then Right ()
       else Left "Gap-8 failed: Archimedean witness fails strict bound"

-- | Gap-9 (Cauchy-sequence/HIIT quotient round trip).
--
-- The composite @q -> Rat q -> approxAt eps@ is the identity on
-- rationals and the converse direction
-- @Lim (\\d -> Rat (base + d/2)) -> approxAt eps@ recovers
-- @base@ within precision @eps@.
proof_gap9 :: Either String ()
proof_gap9 =
  let qIn  = 11 / 13 :: Rational
      eps  = 1 / 1000 :: Rational
      back = approxAt eps (Rat qIn)
      base = 1 / 7 :: Rational
      seq_ = Lim (\d -> Rat (base + d / 2))
      out  = approxAt eps seq_
  in if back == qIn && abs (out - base) < eps
       then Right ()
       else Left "Gap-9 failed: round-trip identity broken"

-- | Run every equational-reasoning check and return @True@ iff every
-- check succeeded.  Callers propagate the boolean to control the
-- executable exit code, ensuring failed gap checks do /not/ exit 0.
runAllProofs :: IO Bool
runAllProofs = do
  putStrLn "--- Equational proof checks ---"
  results <- sequence
    [ report "Gap-1 (symmetry)"        proof_gap1
    , report "Gap-2 (triangle)"        proof_gap2
    , report "Gap-3 (monotonicity)"    proof_gap3
    , report "Gap-4 (inverse witness)" proof_gap4
    , report "Gap-5 (mul budget)"      proof_gap5
    , report "Gap-6 (eliminator)"      proof_gap6
    , report "Gap-7 (order prop)"      proof_gap7
    , report "Gap-8 (Archimedean)"     proof_gap8
    , report "Gap-9 (quotient)"        proof_gap9
    ]
  return (and results)
  where
    report :: String -> Either String () -> IO Bool
    report label r = case r of
      Right () -> putStrLn ("  " ++ label ++ ": OK")        >> return True
      Left msg -> putStrLn ("  " ++ label ++ ": FAIL -- " ++ msg) >> return False
