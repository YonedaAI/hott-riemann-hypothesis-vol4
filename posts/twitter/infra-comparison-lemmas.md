---
platform: twitter
topic: infra-comparison-lemmas
title: "Cross-Cutting Infrastructure III — The Comparison Lemma Library (Theorem A)"
status: draft
created: 2026-05-05
---

Volume III proved "Theorem A" (ZFC↔HoTT transfer for ζ-free field sentences) at paper level. Then every downstream paper cited it — but there was no machine-checked version. That's a citation with no referent. Volume IV fixes it. 1/3

#LeanProver #FormalMath #HoTT #LogicInCS

---

InfraComparisonLemmas.lean: 9 sorry-free named theorems behind a stable type-class API. TheoremA_forward, TheoremA_reverse (deferred), 3 corollaries OQ1 and OQ5 cite by name. Parameterised over InterpretationFunctor so any concrete choice plugs in without forking the file. 2/3

---

When "by Theorem A" needs to mean something checkable:
https://hott-riemann-hypothesis-vol4-cr2df1o9d-magnetonio-s-team.vercel.app/papers/infra-comparison-lemmas

Reverse direction (Conjecture C) is the Vol. V target — full infrastructure gap documented. 3/3

#Lean4 #Mathlib #ZFCvsHoTT #TheoremProving
