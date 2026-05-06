---
platform: linkedin
topic: infra-cauchy-reals
title: "Cross-Cutting Infrastructure II — Completing Cubical.HITs.CauchyReals"
status: draft
created: 2026-05-05
---

A single unmerged Cubical Agda module has been blocking two of the HoTT-Riemann Hypothesis programme's primary research targets for years. The Cubical.HITs.CauchyReals module, developed by Auke Booij and Anders Mörtberg as the canonical formalisation of the higher inductive-inductive Cauchy reals from HoTT Book §11.3, stalled before its pull request to the agda/cubical library could be completed. Without it, the OQ1 contractibility proof for the coinductive ζ(2k) type and OQ2's analytic continuation cannot be expressed in Cubical Agda. Volume IV now closes seven of the nine open gaps.

The nine gaps were reconstructed from Booij's 2020 Birmingham PhD thesis, the HoTT Book, and Volume II of the programme. Seven of them (Gap-1, 2, 3, 5, 6, 7, 9) admit purely constructive proofs with no appeal to the law of excluded middle, no use of choice, and no propositional truncation beyond what the HIIT type already encodes. These are proved explicitly in the paper. The remaining two gaps are more subtle: Gap-4 (multiplicative inverse on the apartness-positive locus) requires either Markov's principle or a localised approximation argument, and Gap-8 (universal property under propositional truncation) requires a Cauchy-completeness assumption on the target structure. Both are precisely characterised with the minimal hypothesis under which each holds.

The paper provides a runnable Cubical Agda skeleton type-checking under --safe --cubical, a Lean 4 / Mathlib shadow, a Haskell prototype, and a detailed upstream PR strategy including module layout, backward-compatibility constraints with agda/cubical v0.7, and a triage of which gaps must appear in the first PR versus a follow-up. A standalone library deployment path is also documented as a fallback.

This is engineering, not research — and we are explicit about that distinction. The mathematical content of every lemma here was either proved by Booij, sketched in the HoTT Book, or stated in Volume II. The contribution is the packaging: a type-checking module, a clean PR pathway, and a precise audit of what was unfinished. By removing this infrastructure blocker, the paper enables OQ1 and OQ2 to move from "incomplete" to "valid" in the programme's verdict matrix.

Paper: https://hott-riemann-hypothesis-vol4-cr2df1o9d-magnetonio-s-team.vercel.app/papers/infra-cauchy-reals
GitHub: https://github.com/YonedaAI/hott-riemann-hypothesis-vol4

#CubicalAgda #ConstructiveMathematics #HomotopyTypeTheory #FormalMathematics #HomotopyTypeTheory #TheoremProving #ResearchSoftware #OpenSourceMath
