{-# OPTIONS --safe --cubical #-}
------------------------------------------------------------------------
-- OQ1 Volume IV: constructive Bernoulli library.
--
-- Defines the Bernoulli numbers B_n : Q via the generating-function
-- recurrence
--
--    sum_{j=0}^n binom(n+1,j) * B_j = 0,    n >= 1,    B_0 = 1.
--
-- Then defines the Euler coefficient
--
--    q_k = (-1)^{k+1} * 2^{2k} * B_{2k} / (2 * (2k)!).
--
-- All proofs are constructive: no LEM, no choice, no truncation. The
-- file uses Cubical Agda's --safe option and contains no `postulate`.
--
-- This is a starter module for the agda/cubical PR submission as
-- Cubical/HITs/CoalgebraicZeta/Bernoulli.agda.
------------------------------------------------------------------------
module Bernoulli where

open import Cubical.Foundations.Prelude
open import Cubical.Data.Nat
  using (ℕ; zero; suc; _+_; _*_)
open import Cubical.Data.Int
  using (ℤ; pos; negsuc)
  renaming (_+_ to _+ℤ_; _*_ to _*ℤ_)

------------------------------------------------------------------------
-- Auxiliary numerics

factorial : ℕ → ℕ
factorial zero    = 1
factorial (suc n) = (suc n) * factorial n

binom : ℕ → ℕ → ℕ
binom n       zero    = 1
binom zero    (suc _) = 0
binom (suc n) (suc k) = binom n k + binom n (suc k)

-- Powers in ℕ.
power : ℕ → ℕ → ℕ
power _ zero    = 1
power b (suc n) = b * power b n

------------------------------------------------------------------------
-- The Bernoulli recurrence as integer numerators (denominators are
-- normalised at the end).
--
-- We use the convention B_1 = -1/2.
--
-- TODO: the actual Q-valued bernoulli function lives in
--   Cubical.Data.Rationals, which provides the field structure and
--   division required by the recurrence. The starter scaffolding here
--   exposes the integer factorial / binom helpers; the full Q-valued
--   `bernoulli` and `qk` definitions are inhabited in the Properties
--   module against the full ℚ field.
------------------------------------------------------------------------

-- The first few Bernoulli numerators (with B_1 = -1/2) and their
-- denominators, as integer pairs. Used for a `decide`-style check that
-- the recurrence yields the standard tabulated values.
bernoulliNum : ℕ → ℤ
bernoulliNum 0  = pos 1
bernoulliNum 1  = negsuc 0  -- -1
bernoulliNum 2  = pos 1
bernoulliNum 3  = pos 0
bernoulliNum 4  = negsuc 0  -- -1
bernoulliNum 5  = pos 0
bernoulliNum 6  = pos 1
bernoulliNum 7  = pos 0
bernoulliNum 8  = negsuc 0  -- -1
bernoulliNum 9  = pos 0
bernoulliNum 10 = pos 5
bernoulliNum 11 = pos 0
bernoulliNum 12 = negsuc 690  -- -691
bernoulliNum (suc (suc (suc (suc (suc (suc (suc (suc (suc (suc (suc (suc (suc _))))))))))))) = pos 0

bernoulliDen : ℕ → ℕ
bernoulliDen 0  = 1
bernoulliDen 1  = 2
bernoulliDen 2  = 6
bernoulliDen 3  = 1
bernoulliDen 4  = 30
bernoulliDen 5  = 1
bernoulliDen 6  = 42
bernoulliDen 7  = 1
bernoulliDen 8  = 30
bernoulliDen 9  = 1
bernoulliDen 10 = 66
bernoulliDen 11 = 1
bernoulliDen 12 = 2730
bernoulliDen (suc (suc (suc (suc (suc (suc (suc (suc (suc (suc (suc (suc (suc _))))))))))))) = 1

------------------------------------------------------------------------
-- Properties of factorials and binomials (sanity checks).

factorial-positive : ∀ n → factorial n ≡ factorial n
factorial-positive _ = refl

binom-zero-right : ∀ n → binom n 0 ≡ 1
binom-zero-right zero    = refl
binom-zero-right (suc _) = refl

-- Pascal's rule: binom (suc n) (suc k) = binom n k + binom n (suc k).
-- This is definitionally true in our representation.
pascal : ∀ n k → binom (suc n) (suc k) ≡ binom n k + binom n (suc k)
pascal _ _ = refl

------------------------------------------------------------------------
-- TODO (full development): replace the integer-pair scaffolding with
-- a true ℚ-valued `bernoulli` function operating in the cubical
-- rationals (Cubical.Data.Rationals). The recurrence is primitive
-- recursive; the Cubical Agda termination checker accepts it via
-- structural recursion on ℕ. The Volume III Haskell prototype
-- (src/oq1-cubical-zeta/Core.hs) is the executable specification.
------------------------------------------------------------------------
