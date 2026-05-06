---
platform: facebook
topic: infra-comparison-lemmas
title: "Cross-Cutting Infrastructure III — The Comparison Lemma Library (Theorem A)"
status: draft
created: 2026-05-05
---

Imagine citing a book that does not exist. In formal mathematics, citing a theorem that has not been machine-checked is something like that. Our latest infrastructure paper is about converting a paper-level promise into a real, checkable result.

📜 THE BACKSTORY

Two major branches of mathematics use different foundations. Classical mathematics (and most working mathematicians) use the ZFC set-theoretic framework. Our programme uses Homotopy Type Theory, a more constructive framework that can be checked by computer. For our programme to be credible, we need to show that results in one framework transfer correctly to the other.

Volume III proved "Theorem A" — a formal statement showing that if something is provable about number fields in the HoTT framework without mentioning the Riemann zeta function, then it is also provable in the classical ZFC framework, and vice versa. This was proved carefully at the paper level. Then multiple subsequent papers cited it as a foundation for their own arguments.

The problem: the actual Lean proof file contained a trivial placeholder (essentially "if P then P") rather than a real proof of the transfer theorem. Citations to "Theorem A" were pointing at nothing substantive.

🔨 WHAT WE BUILT

We created InfraComparisonLemmas.lean — a proper Lean 4 library that exposes nine named theorems behind a stable interface. The key theorem is now actually proved by structural induction over a formal grammar of mathematical statements, not just assumed. The library is designed so that any downstream paper can cite specific theorem names, and those names will always resolve to actual verified proofs.

We also document exactly what would be needed to prove the REVERSE direction of Theorem A — which is harder and left for Volume V, but is now precisely specified so future work can pick it up.

📎 Read the full paper:
https://hott-riemann-hypothesis-vol4-cr2df1o9d-magnetonio-s-team.vercel.app/papers/infra-comparison-lemmas

#LeanProver #FormalMathematics #HomotopyTypeTheory #ZFC #TheoremProving #MathematicsResearch #LogicInCS
