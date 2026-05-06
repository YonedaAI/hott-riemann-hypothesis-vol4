---
platform: twitter
topic: oq3-directed-univalence
title: "OQ3 — Directed Univalence for Non-Discrete Types: A No-Go Theorem and a Half-Reduction"
status: draft
created: 2026-05-05
---

New result: the GWB four-step directed univalence argument CANNOT be lifted to the Segal universe — proved structurally, not just by counterexample. Any attempt forces the fibre to be discrete. That's a no-go theorem, not an observation. 1/4

#HoTT #CategoryTheory #FormalMath #TypeTheory

---

The precise obstruction: GWB Lemma 5.7 requires finite limits in the discrete sub-universe. The Segal predicate alone cannot replace it. Proved by showing any GWB-pattern proof derives False from the walking-arrow type being Segal. 2/4

---

We also prove the FORWARD direction of the lax-pullback reduction (DU-Seg implies closure of complete Segal spaces under the relevant lax pullback) — the first half of a conjectural biconditional. Reverse direction needs a cosmos-internal Yoneda lemma. 3/4

---

rzk formalisation + Lean 4 shadow + Haskell no-go witness (finite cardinalities up to 4):
https://hott-riemann-hypothesis-vol4-cr2df1o9d-magnetonio-s-team.vercel.app/papers/oq3-directed-univalence

No-go is also a contribution. 4/4

#HoTT #DirectedUnivalence #InfinityCategories #Research
