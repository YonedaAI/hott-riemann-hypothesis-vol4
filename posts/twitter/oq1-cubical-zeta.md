---
platform: twitter
topic: oq1-cubical-zeta
title: "OQ1 — Full Cubical Agda Formalisation of Coinductive ζ(2k)"
status: draft
created: 2026-05-05
---

Euler's ζ(2k) formula is 250+ years old. We just put it inside a Cubical Agda proof where the witness IS a digit stream, not just a limit — and contractibility of its subtype is a single proof term. 🧵 1/4

#HoTT #CubicalAgda #FormalMath #LeanProver

---

The key move: ζ(2k)/2 lives in [0,1] as an equivalence class of carry-bisimilar digit streams. Path equality in Cubical Agda *is* the bisimilarity. Classical analytic identity becomes the *input*, not the output, of the contractibility proof. 2/4

---

A Lean 4 / Mathlib shadow verifies the k=1 case sorry-free. A Haskell prototype checks k=1..6 to machine precision (~10⁻¹³ for k≥2). The only remaining boundary postulates gate on the unmerged Cubical.HITs.CauchyReals — fixed in our infra-cauchy-reals paper. 3/4

---

Full paper + Cubical Agda source:
https://hott-riemann-hypothesis-vol4-cr2df1o9d-magnetonio-s-team.vercel.app/papers/oq1-cubical-zeta

Part of the HoTT-Riemann Hypothesis Vol. IV — 62 machine-checked theorems (Lean 4 + Mathlib). 4/4

#HoTT #CubicalAgda #Formalization #RiemannHypothesis
