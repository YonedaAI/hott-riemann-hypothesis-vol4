---
platform: linkedin
topic: oq3-directed-univalence
title: "OQ3 — Directed Univalence for Non-Discrete Types: A No-Go Theorem and a Half-Reduction"
status: draft
created: 2026-05-05
---

Voevodsky's univalence axiom is symmetric: equivalence of types is the same as identity of types. For mathematics with intrinsically directed content — functors, intertwining operators, restriction maps — a directed version is needed. Gratzer, Weinberger, and Buchholtz established directed univalence for the universe of discrete types in 2024. The question of whether their argument extends to non-discrete Segal types remained open. Volume IV now gives a definitive structural answer.

We prove a no-go theorem showing that the GWB four-step argument cannot be lifted to the Segal universe by any proof that follows the GWB pattern. The obstruction is not a single counterexample: we identify the precise hypothesis (closure of the universal coCartesian fibration's fibres under finite limits in the discrete sub-universe) that GWB Lemma 5.7 requires, and show that this hypothesis is structurally incompatible with the Segal predicate in the fibre-rank-one case. Any attempt to build a directed univalence proof for Segal types using the GWB technique derives False from the existence of the walking-arrow type. This converts Volume III's informal "no-go observation" into a theorem.

We also prove the forward direction of the lax-pullback reduction conjecture — that directed univalence for Segal types (DU-Seg) implies closure of the complete Segal space universe under the relevant lax pullback — using the Buchholtz-Gratzer cocompleteness result that became available in 2025. The reverse direction reduces to a cosmos-internal synthetic Yoneda lemma, precisely identified as the principal Volume V deliverable. A representation-theoretic corollary follows: under DU-Seg, the universe of smooth representations of a directed group object satisfies a directed structure-identity principle.

The paper includes an rzk formalisation of the finite-Segal partial result and the no-go statement, a Lean 4 shadow with the half-reduction theorem, and a Haskell simulator mechanising the no-go witness for finite cardinalities. The broader lesson for the HoTT-Riemann programme: a precise structural impossibility result is a positive contribution. It tells us exactly what stronger axiom is needed — and therefore what Volume V must build.

Paper: https://hott-riemann-hypothesis-vol4-cr2df1o9d-magnetonio-s-team.vercel.app/papers/oq3-directed-univalence
GitHub: https://github.com/YonedaAI/hott-riemann-hypothesis-vol4

#HomotopyTypeTheory #CategoryTheory #TypeTheory #FormalMathematics #DirectedUnivalence #InfinityCategories #LeanProver #MathematicsResearch
