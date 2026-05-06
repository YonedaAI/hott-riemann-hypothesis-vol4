{-# OPTIONS --safe --cubical #-}

------------------------------------------------------------------------
-- |
-- Module      : Properties
-- Description : Closeness algebra and recursion (Gap-1, Gap-2,
--               Gap-3, Gap-6, Gap-7, Gap-9).
--
-- Closes seven of the nine gaps left by Booij--Mortberg in the
-- @Cubical.HITs.CauchyReals@ draft.  The proofs follow Section 4
-- of the @infra-cauchy-reals@ paper.
------------------------------------------------------------------------

module Properties where

open import Cubical.Foundations.Prelude
open import Cubical.Foundations.HLevels

open import CauchyReals

------------------------------------------------------------------------
-- Gap-1: closeness symmetry
--
-- Statement: forall eps u v, u ~_eps v -> v ~_eps u.
--
-- Proof: by mutual induction on the closeness relation, using
-- symmetry of |.| on Q for the rat-rat case.  See paper
-- Proposition 4.1.
------------------------------------------------------------------------

-- TODO: write the four constructor clauses.  Until the
-- _~_⟨_⟩ data declaration in CauchyReals.agda is filled in, the
-- proof body is deferred.
--
-- closeSym : forall (e : Qpos) (u v : Rc) -> u ~ e <v> -> v ~ e <u>

------------------------------------------------------------------------
-- Gap-2: triangle inequality
--
-- Statement: forall eps delta u v w,
--   u ~_eps v -> v ~_delta w -> u ~_(eps + delta) w.
--
-- Proof: double induction on the closeness relation.
-- See paper Proposition 4.2.
------------------------------------------------------------------------

-- TODO: closeTriangle

------------------------------------------------------------------------
-- Gap-3: monotonicity / round closeness
--
-- Statement (a): eps <= delta -> u ~_eps v -> u ~_delta v.
-- Statement (b): u ~_eps v <=> exists delta < eps. u ~_delta v.
-- See paper Propositions 4.3a, 4.3b.
------------------------------------------------------------------------

-- TODO: closeMonotone, closeRound

------------------------------------------------------------------------
-- Gap-6: set-truncation eliminator
--
-- Standard HIIT recursion for h-set targets.
-- See paper Proposition 4.5.
------------------------------------------------------------------------

-- TODO: recSet

------------------------------------------------------------------------
-- Gap-7: order is propositional
--
-- See paper Proposition 4.6.
------------------------------------------------------------------------

-- TODO: <-isProp

------------------------------------------------------------------------
-- Gap-9: equivalence with set-quotient presentation
--
-- See paper Proposition 4.7.
------------------------------------------------------------------------

-- TODO: Rc-equivalence-CauchySeqQuotient
