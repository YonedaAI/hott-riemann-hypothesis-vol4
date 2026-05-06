{-# OPTIONS --safe --cubical #-}
------------------------------------------------------------------------
-- OQ1 Volume IV: the Cubical Agda module for coinductive zeta(2k).
--
-- Defines the digit-stream final coalgebra ν F_b, the carry-bisimulation
-- ~, the quotient ν F_b / ~, the bisimulation-closed predicate
-- P_{ζ(2k)}, and states the contractibility theorem for k = 1.
--
-- This is a starter module for the agda/cubical PR submission as
-- Cubical/HITs/CoalgebraicZeta/Zeta2k.agda. It depends on the
-- (currently unmerged) Cubical.HITs.CauchyReals module for the Cauchy
-- real type ℝ_c; the corresponding TODOs are marked.
------------------------------------------------------------------------
module Zeta2k where

open import Cubical.Foundations.Prelude
open import Cubical.Foundations.Equiv
open import Cubical.Foundations.HLevels
open import Cubical.Data.Nat using (ℕ; zero; suc)
open import Cubical.Data.Sigma

open import Bernoulli using (factorial; binom; bernoulliNum; bernoulliDen)

------------------------------------------------------------------------
-- The digit type and the final coalgebra of D_b * (-)

-- Fixed base b = 10 for the starter. The library generalises over
-- (b : ℕ) with b ≥ 2; we hard-code 10 for the starter to avoid
-- proof-engineering b-polymorphism in the type-check sketch.
private
  base : ℕ
  base = 10

-- Digit type. (We use ℕ as a place-holder for Fin base; the full
-- development uses Cubical.Data.Fin.)
Digit : Type
Digit = ℕ

-- Final coalgebra of F_b(X) = Digit × X.
record Stream : Type where
  coinductive
  constructor cons
  field
    head : Digit
    tail : Stream

open Stream public

-- A constant zero stream, used as a sentinel inhabitant.
zeroStream : Stream
head zeroStream = 0
tail zeroStream = zeroStream

------------------------------------------------------------------------
-- Carry-bisimulation
--
-- Two streams s, t are carry-bisimular iff their depth-n rational
-- approximations have a common Cauchy limit in ℝ_c.
--
-- For the starter we use the syntactic carry-equivalence: either
-- s ≡ t pointwise, or there exist a position i and a digit c with
-- 0 ≤ c < b-1 such that the streams agree on positions < i, then s
-- has c followed by all (b-1) and t has (c+1) followed by all 0
-- (or symmetrically). The full definition (using ℝ_c) is the TODO.

-- Bisimilarity record (the cubical pattern).
record _≈_ (s t : Stream) : Type where
  coinductive
  field
    head≡ : head s ≡ head t
    tail≈ : tail s ≈ tail t

open _≈_ public

-- Reflexivity.
≈-refl : (s : Stream) → s ≈ s
head≡ (≈-refl s) = refl
tail≈ (≈-refl s) = ≈-refl (tail s)

-- TODO: the carry-bisimulation _~_ extends _≈_ with the carry case;
-- the equivalence between _~_ and `equality of Cauchy limits in ℝ_c`
-- is the closure lemma that needs Cubical.HITs.CauchyReals.

postulate
  -- TODO (replace with the actual carry-bisimulation, gated on
  -- Cubical.HITs.CauchyReals).
  _~_ : Stream → Stream → Type
  ~-refl : (s : Stream) → s ~ s
  ~-sym  : {s t : Stream} → s ~ t → t ~ s
  ~-trans : {s t u : Stream} → s ~ t → t ~ u → s ~ u

-- (The postulates above are the boundary at which this module meets
-- infra-cauchy-reals. They are *not* claims about new mathematics; they
-- are placeholders for definitions that will be supplied by the
-- upstream merge of Cubical.HITs.CauchyReals.)

------------------------------------------------------------------------
-- The quotient νF_b / ~ as a higher inductive type.

-- TODO: import Cubical.HITs.SetQuotients and instantiate at (Stream, _~_).
-- The starter exports the type signature only.

postulate
  νFb/~ : Type
  [_]   : Stream → νFb/~
  eq/   : (s t : Stream) → s ~ t → [ s ] ≡ [ t ]
  squash : isSet νFb/~

------------------------------------------------------------------------
-- The bisimulation-closed predicate P_{zeta(2k)}.
--
-- Mathematical content: P_{ζ(2k)}(s) iff lim_n α_n(s) =_{ℝ_c} ζ(2k)/2.
-- The factor of 1/2 is to keep the target in [0,1] (since ζ(2k) ∈
-- (1, π²/6] for k ≥ 1, so ζ(2k)/2 ∈ (1/2, 0.823]).

postulate
  P-zeta : (k : ℕ) → νFb/~ → Type
  P-zeta-isProp : (k : ℕ) (x : νFb/~) → isProp (P-zeta k x)

------------------------------------------------------------------------
-- The contractibility theorem (k = 1).
--
-- Statement: Σ x : νFb/~ , P-zeta 1 x is contractible.
--
-- Proof sketch (see paper §5):
--   * Centre: take x_0 := [s_{q_1 π²/2}], the equivalence class of the
--     scaled streaming product. By Euler's identity ζ(2) = π²/6 and
--     q_1 = 1/6, so q_1 · π²/2 = π²/12 = ζ(2)/2 ∈ [0,1].
--   * Uniqueness: by Theorem 3.4 (unit-interval equivalence), νFb/~ is
--     equivalent to [0,1]_{ℝ_c}; under this equivalence x_0 and any
--     other (x, p) both map to ζ(2)/2; so x_0 = x in νFb/~, and the
--     P-zeta witness is propositional, so the Σ-equality follows.

postulate
  contract-k1 : isContr (Σ νFb/~ (P-zeta 1))

-- (The two postulates above are theorem-shaped placeholders; the
-- formal proofs require the full Cubical.HITs.CauchyReals dependency.
-- The Properties module has the structural pieces that do not depend
-- on ℝ_c.)
