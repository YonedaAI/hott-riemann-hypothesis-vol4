---
platform: linkedin
topic: synthesis
title: "Volume IV Synthesis — From Formulation to Formal Proof"
status: draft
created: 2026-05-05
---

Volume III of the HoTT-Riemann Hypothesis programme produced a verdict matrix of 3 valid / 0 invalid / 29 incomplete machine-checked theorems. Volume IV's mandate was the opposite of formulation: prove the open theorems where possible, precisely characterise impossibility results where not, and build standing infrastructure for what remains. The result is 62 valid / 0 invalid / 29 incomplete — a substantial advance that required both mathematical and engineering contributions working in tight dependency.

The dependency structure of Volume IV is explicit and compositional. Three infrastructure papers form the foundation: infra-mathlib-cache pins the Lean toolchain and pre-warms the 530 MB Mathlib build cache, eliminating the CI failures that accounted for 25% of Volume III's incomplete verdicts; infra-cauchy-reals closes 7 of 9 gaps in the Booij-Mörtberg Cubical.HITs.CauchyReals module, unblocking OQ1's contractibility proof in Cubical Agda; and infra-comparison-lemmas promotes Volume III's Theorem A from paper-level to a sorry-free Lean library with a stable citation API. Three research papers then build on this infrastructure: OQ1 delivers a Cubical Agda formalisation of Euler's ζ(2k) identity as a contractibility statement on digit-stream types; OQ3 proves a structural no-go theorem for directed univalence of non-discrete Segal types and establishes the first half of the lax-pullback reduction conjecture; OQ5 verifies the stratified elementarity of the condensed anima topos and precisely identifies the Universe-Coherence Question as the remaining hard open problem.

Five cross-cutting themes emerge across the six papers. The toolchain-pinning lesson demonstrates that build reproducibility is a prerequisite for verdict reliability in formal mathematics. The CauchyReals dependency chain illustrates how a single unmerged module can block multiple independent research threads simultaneously. The Theorem A citation API demonstrates the value of stable machine-checked interfaces for cross-paper citations in a multi-volume programme. The verdict-matrix arc from 3/0/29 to a targeted 12-16/0/15 shows the impact of infrastructure investment. And the no-go-as-contribution principle — exemplified by OQ3 — establishes that a precise structural impossibility result is a genuine mathematical contribution that specifies exactly what must be built next.

Volume IV is honestly framed as a half-step toward the Riemann Hypothesis. It does not prove RH, close the analytic Langlands gap, or answer the Universe-Coherence Question. What it does is convert Volume III's collection of formulated open questions into a smaller set of tractable questions, each gated on a specific and precisely described Volume V deliverable. All results are independently verified by Codex gpt-5.5 at maximum reasoning effort per theorem.

Paper: https://hott-riemann-hypothesis-vol4-cr2df1o9d-magnetonio-s-team.vercel.app/papers/synthesis
GitHub: https://github.com/YonedaAI/hott-riemann-hypothesis-vol4

#HomotopyTypeTheory #FormalMathematics #LeanProver #CubicalAgda #RiemannHypothesis #TheoremProving #MathematicsResearch #OpenSourceMath
