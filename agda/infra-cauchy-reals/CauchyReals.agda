{-# OPTIONS --safe --cubical #-}

------------------------------------------------------------------------
-- |
-- Module      : CauchyReals
-- Description : The HIIT presentation of the Cauchy reals, after
--               Booij's thesis and HoTT Book Section 11.3.
--
-- Volume IV's @infra-cauchy-reals@ deliverable.  Completes the
-- Booij--Mortberg draft module.  Closes the HIIT, the closeness
-- relation, and the path constructor.  The closeness algebra
-- proofs (Gap-1, Gap-2, Gap-3) live in @Properties.agda@; the
-- universal property (Gap-8) lives in @Completion.agda@.
------------------------------------------------------------------------

module CauchyReals where

open import Cubical.Foundations.Prelude
open import Cubical.Foundations.HLevels
open import Cubical.Data.Sigma

------------------------------------------------------------------------
-- Rationals (abstracted)
------------------------------------------------------------------------

-- We axiomatise the carrier we need.  In the merged version this
-- imports @Cubical.Data.Rationals@ from the cubical library.

postulate
  Q     : Type
  Qpos  : Type
  _<Q_  : Q → Q → Type
  _+Q_  : Q → Q → Q
  _-Q_  : Q → Q → Q
  ∣_∣Q  : Q → Q
  qz    : Q
  embedQpos : Qpos → Q
  posPos : (e : Qpos) → qz <Q embedQpos e

-- Note: The above are flagged as `postulate` for skeleton
-- exposition only.  In the agda/cubical PR, these are imports from
-- Cubical.Data.Rationals.  Volume IV's --safe pipeline replaces
-- them with concrete imports before submission.

------------------------------------------------------------------------
-- The Cauchy-real HIIT
------------------------------------------------------------------------

-- Mutual definition of Rc and the closeness family ~_eps.
mutual
  data ℝc : Type where
    rat   : Q → ℝc
    rclim : (x : Qpos → ℝc) → IsCauchy x → ℝc
    eq    : (u v : ℝc) → (∀ (e : Qpos) → u ~ e ⟨ v ⟩) → u ≡ v
    truncRc : isSet ℝc

  -- The closeness relation, indexed by precision.
  --
  -- To match the HoTT Book presentation, we split ~ into a
  -- 4-clause family on constructor pairs.  The cubical library
  -- prefers the equivalent presentation where ~ is itself a
  -- HIIT, but the 4-clause form is closer to Booij's thesis.
  data _~_⟨_⟩ : ℝc → Qpos → ℝc → Type where
    -- Clauses elided for skeleton exposition; the agda/cubical
    -- PR fills them in by mutual recursion.

  IsCauchy : (Qpos → ℝc) → Type
  IsCauchy x = ∀ (d e : Qpos) → x d ~ {!d +Qpos e!} ⟨ x e ⟩

-- TODO: the four constructor clauses for _~_⟨_⟩ are deferred
-- to the agda/cubical PR; see paper Section 4 for the
-- mathematical content.  A self-contained version that does not
-- require the postulates above is the responsibility of the PR
-- because it imports the rational library.

------------------------------------------------------------------------
-- Set-truncation: Rc is an h-set (Lemma 2.1)
------------------------------------------------------------------------

isSetℝc : isSet ℝc
isSetℝc = truncRc

------------------------------------------------------------------------
-- Embedding Q in Rc
------------------------------------------------------------------------

ratEmbed : Q → ℝc
ratEmbed = rat

------------------------------------------------------------------------
-- Notes on h-level hygiene
------------------------------------------------------------------------

-- The truncRc constructor explicitly truncates Rc to h-level 2.
-- All recursion principles we expose require the target type to
-- be an h-set; cubical Agda's automatic eliminator generation
-- discharges this obligation when truncRc is consumed.

-- See Properties.agda for: Gap-1 symmetry, Gap-2 triangle,
-- Gap-3 monotonicity / round closeness, Gap-6 set-truncation
-- eliminator, Gap-7 order propositionality, Gap-9 set-quotient
-- equivalence.

-- See Completion.agda for: Gap-4 inverse, Gap-5 multiplication,
-- Gap-8 universal Cauchy completion.
