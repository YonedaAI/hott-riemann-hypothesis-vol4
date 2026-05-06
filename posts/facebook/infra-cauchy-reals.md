---
platform: facebook
topic: infra-cauchy-reals
title: "Cross-Cutting Infrastructure II — Completing Cubical.HITs.CauchyReals"
status: draft
created: 2026-05-05
---

A single unfinished mathematical module, sitting in a software repository for years, was blocking multiple major research results in our programme. This paper is about closing those gaps — and why finishing someone else's unfinished work is a real scientific contribution.

📦 THE MISSING MODULE

In mathematics, "real numbers" can be defined in multiple ways. For computer proof assistants, one of the most useful is the "Cauchy real" — a real number constructed as the limit of a sequence of rational numbers that get closer and closer together. Two researchers, Auke Booij and Anders Mörtberg, developed a sophisticated version of this construction for the Cubical Agda proof assistant around 2020. Their work was nearly complete, but nine specific lemmas were left unproven — and the pull request to merge their module into the official library stalled.

Without this module, two of our programme's major goals literally cannot be stated in Cubical Agda, let alone proved.

🔍 WHAT WE FOUND AND FIXED

We catalogued all nine unproven lemmas by cross-referencing Booij's PhD thesis, the HoTT Book, and our own previous volumes. Here is the breakdown:

Seven of the nine admit purely constructive proofs — no shortcuts, no assumed axioms beyond the core type theory. We proved all seven.

Two are genuinely harder. One requires either an additional logical principle (Markov's principle) or a workaround argument. The other requires a completeness assumption on the target structure. Both are now precisely characterised with minimal hypotheses.

🚀 WHAT THIS UNLOCKS

With these gaps closed, the main result of our OQ1 paper (the coinductive Euler identity contractibility proof) can move from "incomplete pending upstream merge" to fully verified. We also document the pull request strategy for merging the completed module into the official Cubical Agda library.

Full paper:
https://hott-riemann-hypothesis-vol4-cr2df1o9d-magnetonio-s-team.vercel.app/papers/infra-cauchy-reals

#CubicalAgda #ConstructiveMathematics #HomotopyTypeTheory #FormalMathematics #OpenSourceMath #TheoremProving
