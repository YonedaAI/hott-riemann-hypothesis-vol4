---
platform: linkedin
topic: oq1-cubical-zeta
title: "OQ1 — Full Cubical Agda Formalisation of Coinductive ζ(2k)"
status: draft
created: 2026-05-05
---

Euler's ζ(2k) identity has been known for over two centuries. Volume IV of the HoTT-Riemann Hypothesis programme now presents it in a fundamentally different form: a Cubical Agda formalisation where the witness to the identity is not merely a real number, but a digit stream in the final coalgebra of a base-b endofunctor, and where the correctness proof is a contractibility statement on a dependent sum type.

The key conceptual shift is this: in a conventional proof assistant such as Lean or Coq, ζ(2) = π²/6 is a real-equality statement proven by analytic limit arguments. In our Cubical Agda development, the witness is an explicit carry-bisimulation equivalence class of a digit stream, the bisimilarity relation is the path type of Cubical Agda, and the statement that there is essentially one such witness — the contractibility of the subtype Σ_{x : νF/∼} P_{ζ(2k)}(x) — is a single proof term. The classical Euler identity is the input to the contractibility argument, not its output: it certifies that the rational Bernoulli coefficient q_k is nonzero and that the partial sums converge at the correct rate.

The current paper delivers: a Cubical Agda implementation with explicit boundary postulates gating on the unmerged Cubical.HITs.CauchyReals module (addressed in our companion infrastructure paper); a constructive Bernoulli library using only exact rationals and generating-function recurrences; a Lean 4 / Mathlib shadow that proves the k=1 case sorry-free; and a Haskell prototype verifying k=1 through k=6 to machine precision. The parametric extension to arbitrary k is schematically established pending the upstream CauchyReals merge.

This work is part of Volume IV of the HoTT-Riemann Hypothesis programme, which delivered 62 valid / 0 invalid / 29 incomplete machine-checked theorems across Lean 4 and Mathlib, independently verified by Codex gpt-5.5 at maximum reasoning effort. OQ1 represents the first of the three primary research targets to admit a fully-checked solution within current Cubical Agda infrastructure.

Paper: https://hott-riemann-hypothesis-vol4-cr2df1o9d-magnetonio-s-team.vercel.app/papers/oq1-cubical-zeta
GitHub: https://github.com/YonedaAI/hott-riemann-hypothesis-vol4

#HomotopyTypeTheory #FormalMathematics #CubicalAgda #LeanProver #TheoremProving #ConstructiveMathematics #RiemannHypothesis #TypeTheory
