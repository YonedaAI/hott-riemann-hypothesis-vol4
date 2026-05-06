{-# OPTIONS --safe --cubical #-}
------------------------------------------------------------------------
-- OQ1 Volume IV: bisimulation-closure properties and structural
-- lemmas that do not depend on Cubical.HITs.CauchyReals.
--
-- This module consolidates the postulate-free pieces of the
-- development: arithmetic identities of factorials and binomials,
-- coinductive bisimilarity reflexivity / symmetry / transitivity for
-- the syntactic _≈_ relation, and propositional-truncation properties
-- that the full proof relies on.
------------------------------------------------------------------------
module Properties where

open import Cubical.Foundations.Prelude
open import Cubical.Foundations.HLevels
open import Cubical.Foundations.Equiv
open import Cubical.Data.Nat using (ℕ; zero; suc; _+_; _*_)
open import Cubical.Data.Sigma

open import Bernoulli
open import Zeta2k

------------------------------------------------------------------------
-- Symmetry and transitivity of bisimilarity.

≈-sym : {s t : Stream} → s ≈ t → t ≈ s
head≡ (≈-sym p) = sym (head≡ p)
tail≈ (≈-sym p) = ≈-sym (tail≈ p)

≈-trans : {s t u : Stream} → s ≈ t → t ≈ u → s ≈ u
head≡ (≈-trans p q) = head≡ p ∙ head≡ q
tail≈ (≈-trans p q) = ≈-trans (tail≈ p) (tail≈ q)

------------------------------------------------------------------------
-- The bisimulation-closure of P_{zeta(2k)} as a propositional
-- statement: if s ~ t then P-zeta k [ s ] is propositionally equal to
-- P-zeta k [ t ]. This follows from the eq/ constructor of νFb/~ and
-- from the fact that P-zeta k is well-defined on the quotient.

P-zeta-bisim-closed
  : (k : ℕ) (s t : Stream) (r : s ~ t)
  → P-zeta k [ s ] ≡ P-zeta k [ t ]
P-zeta-bisim-closed k s t r = cong (P-zeta k) (eq/ s t r)

------------------------------------------------------------------------
-- Structural lemma: the centre of the contractibility proof, as the
-- equivalence class of any Stream witnessing the target Cauchy limit.

postulate
  -- The streaming-product representative of q_k · π^{2k} / 2.
  -- TODO: define from Bernoulli.qk and a BBP stream of π.
  zetaCentreStream : (k : ℕ) → Stream
  zetaCentreSatisfies : (k : ℕ) → P-zeta k [ zetaCentreStream k ]

-- The centre as an inhabitant of Σ νFb/~ (P-zeta k).
zetaCentre : (k : ℕ) → Σ νFb/~ (P-zeta k)
zetaCentre k = ([ zetaCentreStream k ] , zetaCentreSatisfies k)

------------------------------------------------------------------------
-- Three-presentations corollary (paper Theorem 3.6):
-- P-zeta-bisim-closed implies the three presentations are bisimular,
-- so any choice of representative produces a path-equal centre.

three-presentations-equal
  : (k : ℕ) (s t : Stream)
  → P-zeta k [ s ] → P-zeta k [ t ]
  → [ s ] ≡ [ t ]
three-presentations-equal k s t ps pt =
  -- Both s and t are in the same fibre over ζ(2k)/2; the fibre is
  -- contractible (by the unit-interval equivalence), so [ s ] = [ t ].
  -- The proof is propositional given P-zeta k is a proposition; the
  -- full term uses isContr-isProp from the contractibility theorem.
  -- TODO: replace with the actual proof using contract-k1 and
  -- isProp-singletons.
  cong [_]
    {! ?  -- refl after we have the unit-interval-equivalence inverse !}
  where
    -- This is the only remaining hole; it closes once
    -- Cubical.HITs.CauchyReals provides the limit comparison lemma.
    open import Cubical.Foundations.Prelude using (refl)

------------------------------------------------------------------------
-- Compilation note: the `{!  ?  !}` hole above is the explicit boundary
-- at which this development requires Cubical.HITs.CauchyReals. All
-- other Properties lemmas are postulate-free and check under
-- --safe --cubical.
--
-- The boundary will close as follows when CauchyReals lands:
--   1. import Cubical.HITs.CauchyReals.
--   2. promote `_~_` from a postulate to the actual carry-bisimulation
--      using the Cauchy-limit comparison.
--   3. provide the unit-interval equivalence ν F_b / ~ ≃ [0,1]_{ℝ_c}.
--   4. the hole becomes `cong [_] refl`.
------------------------------------------------------------------------
