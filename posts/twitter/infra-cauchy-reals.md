---
platform: twitter
topic: infra-cauchy-reals
title: "Cross-Cutting Infrastructure II — Completing Cubical.HITs.CauchyReals"
status: draft
created: 2026-05-05
---

The Booij-Mörtberg Cubical.HITs.CauchyReals module has been stalled before merge for years. It's the single most load-bearing piece of missing infrastructure in the HoTT-Riemann programme. We just closed 7 of its 9 open gaps. 🧵 1/3

#CubicalAgda #HoTT #ConstructiveMath #FormalMath

---

Gap inventory: 9 total. 7 admit purely constructive proofs (no LEM, no choice, no truncation). The remaining 2: multiplicative inverse on apartness-positive locus (needs Markov's principle) and universal property under prop truncation (needs Cauchy-completeness). Both are isolated and documented. 2/3

---

Full gap catalogue + Cubical Agda skeleton + Lean 4 shadow + PR pathway to agda/cubical:
https://hott-riemann-hypothesis-vol4-cr2df1o9d-magnetonio-s-team.vercel.app/papers/infra-cauchy-reals

Unblocks OQ1's contractibility proof and OQ2's analytic continuation in Cubical Agda. 3/3

#ConstructiveAnalysis #AgdaCubical #TheoremProving #HIIT
