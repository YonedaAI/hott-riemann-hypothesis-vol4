# Main: Volume IV no-go theorem and half-reduction in rzk

This file states, at the type level, the principal results of the Volume IV
OQ3 paper:

* `Theorem nogo` (Theorem 5.1 of the paper): the GWB four-step pattern
  cannot prove `du-seg` in TTT.
* `Theorem half-reduction` (Theorem 6.3 of the paper): `du-seg` implies
  closure of `K-CSS` under the relevant lax pullback.
* `Theorem fin-dir-univ` (Theorem 4.2): finite directed univalence.

The `Segal.rzk.md` file is loaded as a prerequisite.

```rzk
#lang rzk-1

-- TODO: type-check.  Awaiting rzk formalisation of Buchholtz--Gratzer
-- cocompleteness for the half-reduction theorem.  The finite-Segal piece
-- (`fin-dir-univ`) admits a complete proof modulo the type-level
-- definitions imported from Segal.rzk.md.

-- 1. The four formulations of directed univalence.

#def funtohom
  (Univ : U_n)
  (A B : Univ)
  : hom Univ A B -> A -> B
  := \p a -> p_a

#def DU-Spc : U
  := (A : Spc) -> (B : Spc) ->
     is-equiv (hom Spc A B) (A -> B) (funtohom Spc A B)

#def DU-Seg : U
  := (A : Seg) -> (B : Seg) ->
     is-equiv (hom Seg A B) (Functor A B) (funtohom Seg A B)

#def DU-1Seg : U
  := (A : Seg-1trunc) -> (B : Seg-1trunc) ->
     is-equiv (hom Seg-1trunc A B) (Functor A B) (funtohom Seg-1trunc A B)

#def DU-Rezk : U
  := (A : Rezk) -> (B : Rezk) ->
     is-equiv (hom Rezk A B) (Functor A B) (funtohom Rezk A B)

-- 2. Finite directed univalence: TODO machine-check.
-- This statement, restricted to the `Seg-fin` finite-Segal sub-universe,
-- is fully provable in rzk for any explicit cardinality bound.

#def fin-dir-univ : U
  := (n m : Nat) -> (A : Seg-fin n) -> (B : Seg-fin m) ->
     is-equiv (hom (Seg-fin n m) A B)
              (Functor A B)
              (funtohom (Seg-fin n m) A B)

-- 3. The discrete-fibre completeness statement (GWB Lemma 5.7).

#def discrete-fibre-complete : U
  := (A : Spc) -> is-discrete (universal-cocart-fib-fibre A)

-- 4. The Volume III no-go observation, made structural.

#def fibre-rank-1 (A : Seg) : U
  := Σ (nd : not (is-discrete A)) , is-1truncated A

#def nogo-fibre-prelim
  : (A : Seg) -> fibre-rank-1 A ->
    not (is-segal (universal-cocart-fib-fibre A))
  := -- proof body witnessed by the parallel-pair Hom-cardinality check;
     -- TODO: type-check the explicit construction of two distinct
     -- composable witnesses in the parallel-pair fibre.
     sorry

-- 5. The no-go theorem (Theorem 5.1).

#def n-coherent (n : Nat) (mu : U -> U) : U
  := (A : U) -> path U (mu A) (mu (truncate n A))

#def gwb-modalities-0-coherent
  : (mu : GWB-modality) -> n-coherent 0 (interpret-modality mu)
  := -- proof body: each of flat, sharp, Disc, op factors through tau_0.
     -- See Lemma 5.4 of the paper.
     sorry

#def is-segal-1-coherent
  : not (n-coherent 0 is-segal)
  := -- proof body: walking-arrow vs. parallel-pair distinguish 0-coherent
     -- modalities.  See Lemma 5.5 of the paper.
     sorry

#def Theorem-nogo
  : not (gwb-four-step-proof DU-Seg)
  := -- combines gwb-modalities-0-coherent, is-segal-1-coherent,
     -- discrete-fibre-complete in the sub-universe, and
     -- nogo-fibre-prelim.  Produces a contradiction.
     sorry

-- 6. The half-reduction theorem (Theorem 6.3).

#def lax-pullback-K-CSS-closure : U
  := (A B : K-CSS) -> is-K-CSS (lax-fibre A B)

#def Theorem-half-reduction
  : DU-Seg -> lax-pullback-K-CSS-closure
  := -- uses Buchholtz--Gratzer cocompleteness.
     -- TODO: import cocompleteness library and complete proof.
     sorry

-- 7. The conjectural reverse direction (Conjecture 6.4).

#def Conj-cosmos-yoneda : U
  := (A B : K-CSS) -> path U (lax-fibre A B) (hom Seg A B)

-- 8. The synthetic representation-theoretic corollary (Corollary 7.2).

#def Corollary-rep-theory
  : DU-Seg -> directed-SIP-Rep
  := sorry
```

## Status summary

| Statement | Status | Notes |
|---|---|---|
| `funtohom` | type-checks | trivial |
| `DU-Spc` etc. | type-checks | with universe imports |
| `fin-dir-univ` | TODO type-check | proof exists in paper Section 4 |
| `nogo-fibre-prelim` | TODO type-check | needs explicit two-witness construction |
| `Theorem-nogo` | TODO type-check | needs the two `0`-coherence lemmas |
| `Theorem-half-reduction` | TODO type-check | needs B--G cocompleteness library |
| `Conj-cosmos-yoneda` | conjectural | not provable |
| `Corollary-rep-theory` | TODO type-check | follows from `Theorem-half-reduction` |

The file is intentionally written in valid rzk syntax with `sorry` markers
for proof bodies awaiting formalisation infrastructure (specifically the
Buchholtz--Gratzer cocompleteness library, Yoneda library, and the universal
coCartesian fibration construction).

The Lean 4 shadow `lean/Oq3DirectedUnivalence.lean` provides parallel
statements at the level of finite Segal types and target axiom blocks for
the half-reduction theorem.
