# Segal types in rzk for OQ3 directed univalence

This file restates the simplicial type theory primitives from Riehl--Shulman
(arXiv:1705.07442) and the `rzk-lang/sHoTT` library, providing the precise
type-level statement of the Segal predicate.  The `rzk` proof assistant
implementation lives at `https://github.com/rzk-lang/rzk` (version 0.7.0 as
of 2026-05).

```rzk
#lang rzk-1

-- TODO: type-check.  This file follows rzk-lang/sHoTT conventions and is
-- intended to be type-checked by `rzk typecheck Segal.rzk.md` once the
-- Buchholtz--Gratzer cocompleteness library is finalised in rzk.

-- 1. Hom-types as extension types from the directed interval.

#def hom (A : U) (x y : A) : U
  := (t : 2) -> A [t === 0_2 |-> x, t === 1_2 |-> y]

#def hom2
  (A : U)
  (x y z : A)
  (f : hom A x y)
  (g : hom A y z)
  (h : hom A x z)
  : U
  := (t : Δ²) -> A
       [ t === (0_2 , 0_2) |-> x
       , t === (1_2 , 0_2) |-> y
       , t === (1_2 , 1_2) |-> z
       , Δ¹×Δ¹-rest t |-> piecewise-fgh f g h t
       ]

-- 2. The Segal predicate.

#def is-segal (A : U) : U
  := (x : A) -> (y : A) -> (z : A) ->
     (f : hom A x y) -> (g : hom A y z) ->
     is-contr (Σ (h : hom A x z) , hom2 A x y z f g h)

-- 3. Discrete sub-universe.

#def is-discrete (A : U) : U
  := (x : A) -> (y : A) -> is-equiv (path A x y) (hom A x y) (path-to-hom A x y)

-- 4. The Rezk predicate (Segal + completeness).

#def is-rezk (A : U) : U
  := Σ (s : is-segal A) ,
     ((x : A) -> (y : A) -> is-equiv (Σ (f : hom A x y) , is-iso A x y f) (path A x y) (iso-to-path A x y))

-- 5. Segal universe Seg.

#def Seg : U_n_plus_1
  := Σ (A : U_n) , is-segal A
```

## Notes

* The `Δ²` shape and tope-based restriction `Δ¹×Δ¹-rest` are sHoTT
  conventions; the auxiliary `piecewise-fgh` is the standard horn-filler.
* `path A x y` is the symmetric identity type; `path-to-hom` is the
  canonical injection of identities into Hom-types.
* The discrete sub-universe `Spc` is the Σ over `U_n` of `is-discrete A`.

## Relationship to the paper

The definitions here correspond to:

* `hom` ~ Definition 2.1 of the paper (Hom-type).
* `is-segal` ~ Definition 2.2 of the paper (Segal predicate).
* `is-discrete` ~ Definition 2.4 of the paper (discrete type).
* `is-rezk` ~ Definition 2.3 of the paper (Rezk type).
* `Seg` ~ Definition 3.5 of the paper (Segal universe).
