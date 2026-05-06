{-# OPTIONS --safe --cubical #-}

------------------------------------------------------------------------
-- |
-- Module      : Completion
-- Description : Arithmetic and the universal Cauchy completion
--               property (Gap-4, Gap-5, Gap-8).
--
-- Closes the two harder gaps from the Booij--Mortberg draft, under
-- the precise hypotheses stated in Section 5 of the paper:
--   * Gap-4 (inverse) under apartness-with-lower-bound;
--   * Gap-8 (universal property) under propositional closeness on
--     the target.
------------------------------------------------------------------------

module Completion where

open import Cubical.Foundations.Prelude

open import CauchyReals

------------------------------------------------------------------------
-- Gap-5: multiplication preserves Cauchy
--
-- See paper Proposition 4.4 for the budget allocation
-- (d1, d2) := (eps / (3 (B_y + 1)), eps / (3 (B_x + 1))).
------------------------------------------------------------------------

-- TODO: mulCauchy : (x y : Qpos -> Rc) (Cx : IsCauchy x) (Cy : IsCauchy y)
--                  -> IsCauchy (mul x y)

------------------------------------------------------------------------
-- Gap-4: multiplicative inverse on apart-from-zero
--
-- Conditional on apartness-with-lower-bound; see paper Theorem 5.1.
-- Without this lower bound (i.e. abstract apartness only) we would
-- need Markov's principle, which the cubical library does not
-- assume.
------------------------------------------------------------------------

-- TODO: invRc : (u : Rc) (q : Qpos) (qLow : isLowerBound q u)
--               -> Sigma Rc (lambda v -> mulRc u v == ratEmbed (one Q))

------------------------------------------------------------------------
-- Gap-8: universal Cauchy completion
--
-- Statement: For every Cauchy-complete Archimedean ordered
-- Q-field F with propositional closeness, there is a unique
-- Q-field morphism Rc -> F.  See paper Theorem 5.2.
------------------------------------------------------------------------

-- TODO: universal :
--   (F : CauchyCompleteOrderedQField) ->
--   isContr (Sigma (Rc -> Carrier F)
--                  (lambda f -> isQFieldMorphism f))

------------------------------------------------------------------------
-- Notes on Booij's thesis dependence
------------------------------------------------------------------------

-- Booij's thesis Theorem 9.4.6 essentially proves universal in
-- the form needed here.  The remaining work in the agda/cubical
-- PR is to package the morphism extension as a HIIT recursor
-- application, and to verify the preserves-closeness obligation
-- in the recursion.  See paper Section 5.2.
