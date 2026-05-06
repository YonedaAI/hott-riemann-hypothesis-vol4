---
platform: linkedin
topic: infra-comparison-lemmas
title: "Cross-Cutting Infrastructure III — The Comparison Lemma Library (Theorem A)"
status: draft
created: 2026-05-05
---

In formal mathematics, a theorem cited by name without a machine-checked artefact is a promise, not a proof. Volume III of the HoTT-Riemann Hypothesis programme proved "Theorem A" — the forward direction of a ZFC-to-HoTT transfer principle for ζ-free first-order field-language sentences — at the mathematical paper level. Multiple downstream papers then cited it as background context. But the accompanying Lean stub contained a trivial tautology (FE → FE) rather than an actual proof, and no downstream citation resolved to a real theorem declaration. Volume IV fixes this by constructing a proper Lean library.

InfraComparisonLemmas.lean exposes nine sorry-free named theorems behind a stable API. The library defines an InterpretationFunctor type class abstractly parameterising the functor from ZFC-structures to HoTT-structures, so that any concrete interpretation — the proxy identity-on-Mathlib-types version used now, or a genuinely cubical one once OQ1 lands — plugs in without modifying downstream citation code. TheoremA_forward is proved in full by structural induction on a concrete FOFormula inductive type, with two named axioms (preserves_field_axioms and preserves_first_order) as the only remaining hypotheses. Three corollaries — corollary_polynomial, corollary_field_axioms_transfer, corollary_zeta_free_RH_substatements — are exported for Volume IV's OQ1 and OQ5 papers to cite by name.

The reverse direction (Volume III's Conjecture C) is explicitly out of scope. Proving it requires constructive model theory, internal Henkin completeness, sheaf-semantic transfer, the cubical analytic continuation library from OQ2, and a LEM-detection programme. Each of these infrastructure items is precisely documented in the paper's infrastructure gap section. The reverse direction is the Volume V target, and this paper provides the exact specification of what must be built.

The interface contract is documented explicitly: what "by Theorem A" means for a downstream citation, what an external caller commits to when instantiating the interpretation functor, and what is and is not proved. This kind of documented API surface is what makes a multi-volume formal mathematics programme maintainable over time.

Paper: https://hott-riemann-hypothesis-vol4-cr2df1o9d-magnetonio-s-team.vercel.app/papers/infra-comparison-lemmas
GitHub: https://github.com/YonedaAI/hott-riemann-hypothesis-vol4

#LeanProver #FormalMathematics #HomotopyTypeTheory #TypeTheory #Mathlib #ZFCvsHoTT #TheoremProving #ResearchSoftware
