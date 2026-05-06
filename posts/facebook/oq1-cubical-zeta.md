---
platform: facebook
topic: oq1-cubical-zeta
title: "OQ1 — Full Cubical Agda Formalisation of Coinductive ζ(2k)"
status: draft
created: 2026-05-05
---

What if we could represent a famous 250-year-old mathematical identity not just as a formula, but as a machine-checked proof where the answer itself is literally encoded as an infinite digit sequence? That is exactly what our latest paper does.

🔢 THE IDEA

Euler discovered that the sum 1 + 1/4 + 1/9 + 1/16 + ... (the reciprocals of the perfect squares) equals exactly pi squared divided by 6. This has been known since the 1700s. What is new is the way we are expressing it in a modern proof assistant called Cubical Agda.

Instead of treating this as a statement about real numbers in the usual way, we encode the answer as an infinite stream of digits — like a never-ending decimal expansion — and prove that there is EXACTLY ONE such digit stream that satisfies all the required properties. In mathematical language, we prove a "contractibility" result: the type of witnesses is essentially a single point.

🛠 WHY THIS MATTERS

This approach is part of a long-term programme to express the Riemann Hypothesis — one of mathematics' greatest unsolved problems — in a form that a computer can verify step by step. To do that, we need to represent real numbers, infinite sums, and complex analytic identities in a very precise constructive form.

Euler's identity is a proof of concept: it is complex enough to be interesting, simple enough to actually complete, and the techniques carry over to the full Riemann Hypothesis setting.

✅ WHAT WE VERIFIED

The core result is formally checked in Cubical Agda. A companion proof in Lean 4 (another proof assistant, built on the Mathlib mathematical library) verifies the k=1 case with no gaps. A Haskell program independently checks the numerical agreement for k=1 through k=6, matching to roughly 13 decimal places.

The only parts not yet fully machine-checked depend on an upstream module (Cubical.HITs.CauchyReals) that is almost ready for merging — addressed in a companion paper.

Read the full paper here:
https://hott-riemann-hypothesis-vol4-cr2df1o9d-magnetonio-s-team.vercel.app/papers/oq1-cubical-zeta

#HomotopyTypeTheory #FormalMathematics #CubicalAgda #RiemannHypothesis #TheoremProving #Math
