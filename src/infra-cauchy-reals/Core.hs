{-# LANGUAGE GADTs #-}

-- |
-- Module      : Core
-- Description : Haskell prototype of the Booij--Mortberg HIIT Cauchy reals
-- Copyright   : (c) YonedaAI Research, 2026
--
-- Shallow, /sampling-based/ encoding of the Cauchy-real HIIT used
-- by the @infra-cauchy-reals@ paper.  We provide:
--
--   * The 'Rc' data type with 'Rat' and 'Lim' constructors;
--   * The closeness /sampler/ 'closeRc' (an observational
--     approximation of the existential four-case definition of
--     Definition 2.1, /not/ the recursive HIIT predicate itself);
--   * Arithmetic ('addR', 'negR', 'subR', 'mulR') with budget
--     /heuristics/ illustrating the allocation of Proposition 4.4
--     (\textsc{Gap-5}) of the paper; the heuristics rely on the
--     caller providing well-formed (Cauchy) inputs;
--   * A partial inverse 'invRcWithBound' implementing the
--     apartness-with-lower-bound construction of Theorem 5.1
--     (\textsc{Gap-4}).  The lower-bound premise is a
--     /runtime/ assumption checked at each output precision.
--
-- This module is the runtime oracle for the Cubical Agda
-- formalisation.  It is /not/ a proof; the formal proofs (with
-- HIIT-faithful closeness witnesses, Cauchy modulus carriers,
-- and certified bound witnesses) live in
-- @agda/infra-cauchy-reals/CauchyReals.agda@.

module Core
  ( -- * Rationals
    Q
  , QPos
  , qpos
  , unQPos
    -- * The Cauchy-real type
  , Rc(..)
  , rat
  , limR
    -- * Closeness predicate
  , closeRc
  , approxAt
    -- * Arithmetic
  , addR
  , negR
  , subR
  , mulR
    -- * Partial inverse with a positive lower-bound witness
  , LowerBound
  , mkLowerBound
  , lowerBound
  , invRcWithBound
    -- * Cauchy-property check
  , isCauchyApprox
  ) where

-- | Type synonym for the rationals.
type Q = Rational

-- | Strictly positive rationals.
--
-- This is currently a transparent alias to 'Rational'; the smart
-- constructor 'qpos' below enforces positivity at /entry/ points
-- but the alias allows arithmetic on precisions to use ordinary
-- 'Rational' operations.  Internal Cauchy invariants assume
-- @eps > 0@ for every 'QPos' argument.  See note in the module
-- header: an opaque 'newtype' wrapper is the next refactoring step
-- and is the representation used in the Agda formalisation.
type QPos = Rational

-- | Smart constructor for 'QPos'.  Use this at every public entry
-- point that originates a precision from untrusted input.
qpos :: Rational -> QPos
qpos x
  | x > 0     = x
  | otherwise = error ("Core.qpos: precision must be > 0, got " ++ show x)

-- | Underlying rational of a 'QPos'.
unQPos :: QPos -> Rational
unQPos = id

-- | The Cauchy-real type.  Either a rational or a precision-indexed
-- approximation function.  Well-formed @Lim f@ values are expected
-- to satisfy @forall delta eps. closeRc (delta + eps) (f delta) (f eps)@.
data Rc where
  Rat :: Q -> Rc
  Lim :: (QPos -> Rc) -> Rc

-- | Embed a rational.
rat :: Q -> Rc
rat = Rat

-- | Form a Cauchy limit.  Cauchy property is unchecked statically.
limR :: (QPos -> Rc) -> Rc
limR = Lim

-- | The closeness /sampler/ at precision @eps > 0@.
--
-- The HIIT closeness predicate of Definition 2.1 has four
-- existential cases:
--
--   * Rat \/ Rat:    @|p - q| < eps@
--   * Rat \/ Lim y:  exists delta. @Rat q ~_{eps - delta} y delta@
--   * Lim x \/ Rat:  exists delta. @x delta ~_{eps - delta} Rat q@
--   * Lim x \/ Lim y: exists d1, d2. @x d1 ~_{eps - d1 - d2} y d2@
--
-- This Haskell oracle implements an /observational sampler/: we
-- approximate both arguments at @eps/4@ and compare.  This is
-- /not/ the recursive HIIT predicate (which carries witnesses);
-- soundness w.r.t. the HIIT predicate requires the inputs to be
-- well-formed Cauchy approximants.  The faithful HIIT predicate
-- with explicit witnesses is in
-- @agda/infra-cauchy-reals/CauchyReals.agda@.
closeRc :: QPos -> Rc -> Rc -> Bool
closeRc eps u v =
  abs (approxAt (eps / 4) u - approxAt (eps / 4) v) < eps

-- | The approximation map.
approxAt :: QPos -> Rc -> Q
approxAt _ (Rat q) = q
approxAt eps (Lim x) = approxAt (eps / 2) (x (eps / 2))

-- | Addition.  Halving the budget on each operand suffices:
-- if x is delta_x-Cauchy and y is delta_y-Cauchy with
-- delta_x + delta_y < eps, then x + y is eps-Cauchy.
addR :: Rc -> Rc -> Rc
addR (Rat p) (Rat q) = Rat (p + q)
addR (Rat p) (Lim y) = Lim (\eps -> addR (Rat p) (y eps))
addR (Lim x) (Rat q) = Lim (\eps -> addR (x eps) (Rat q))
addR (Lim x) (Lim y) =
  Lim (\eps -> addR (x (eps / 2)) (y (eps / 2)))

-- | Negation.
negR :: Rc -> Rc
negR (Rat q) = Rat (negate q)
negR (Lim x) = Lim (\eps -> negR (x eps))

-- | Subtraction.
subR :: Rc -> Rc -> Rc
subR u v = addR u (negR v)

-- | Multiplication implementing the budget allocation of
-- Proposition 4.4 of the paper.  See discussion in the paper for
-- the choice of factor 3.
mulR :: Rc -> Rc -> Rc
mulR (Rat p) (Rat q) = Rat (p * q)
mulR u v =
  Lim (\eps ->
    let coarse = max 1 eps
        a0 = approxAt coarse u
        b0 = approxAt coarse v
        bu = abs a0 + coarse
        bv = abs b0 + coarse
        d1 = eps / (3 * (bv + 1))
        d2 = eps / (3 * (bu + 1))
        q1 = approxAt d1 u
        q2 = approxAt d2 v
    in Rat (q1 * q2))

-- | A certified strictly-positive lower bound on @|u|@ for some
-- 'Rc' value @u@.  The constructor is private; use 'mkLowerBound'
-- to build one and 'lowerBound' to project the underlying
-- positive rational.  This is the apartness/lower-bound witness
-- carrier for \textsc{Gap-4}: a value of type @LowerBound@
-- corresponds (in the Agda formalisation) to a proof that
-- @|u| >= q/2@ uniformly.
newtype LowerBound = LowerBound { unLowerBound :: QPos }

-- | Smart constructor for 'LowerBound'.  Produces 'Just q' iff
-- @q > 0@; otherwise 'Nothing'.  In the runtime oracle we cannot
-- check the apartness premise, so the obligation falls on the
-- caller.
mkLowerBound :: Rational -> Maybe LowerBound
mkLowerBound r
  | r > 0     = Just (LowerBound r)
  | otherwise = Nothing

-- | Project the underlying positive rational from a 'LowerBound'.
lowerBound :: LowerBound -> QPos
lowerBound = unLowerBound

-- | Partial multiplicative inverse.
--
-- @invRcWithBound lb u@ returns @1 / u@ assuming the supplied
-- 'LowerBound' witnesses @|u| >= q / 2@ at every fine-enough
-- precision.  The 'LowerBound' newtype rules out non-positive
-- @q@ at the type level, addressing the safety concern of the
-- previous review (\textsc{Gap-4} apartness witness).
invRcWithBound :: LowerBound -> Rc -> Rc
invRcWithBound lb u =
  let q = unLowerBound lb
  in Lim (\eps ->
       let -- Lipschitz constant of @1/x@ on the interval bounded
           -- below by @q/2@ is @4/q^2@.
           d  = eps * q * q / 4
           ax = approxAt d u
       in if abs ax < q / 2
            then error "Core.invRcWithBound: bound q is not a valid lower bound"
            else Rat (1 / ax))

-- | Check that an approximating function satisfies the Cauchy
-- modulus @delta + eps@.
isCauchyApprox :: (QPos -> Rc) -> QPos -> QPos -> Bool
isCauchyApprox x delta eps =
  closeRc (delta + eps) (x delta) (x eps)
