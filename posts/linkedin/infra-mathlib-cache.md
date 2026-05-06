---
platform: linkedin
topic: infra-mathlib-cache
title: "Cross-Cutting Infrastructure I — Pre-Warmed Mathlib Build Cache"
status: draft
created: 2026-05-05
---

In formal mathematics, infrastructure failures can masquerade as mathematical incompleteness. Volume III of the HoTT-Riemann Hypothesis programme produced a verdict matrix of 3 valid / 0 invalid / 29 incomplete machine-checked theorems. On closer examination, approximately 25% of the 29 incompletes were not mathematical gaps — they were a CI failure with a known root cause: every Lean topic attempted to clone the full Mathlib repository from scratch at build time, the sandboxed build environment had no network access or insufficient timeout, and the build failed before any mathematics was checked.

The fix required three coordinated changes. First, a cache transfer protocol: the 530 MB Mathlib source snapshot from Volume III's working tree is physically inherited into Volume IV's repository at project setup, eliminating the network clone entirely for local builds. Second, a toolchain re-pinning: the root cause of Mathlib master being uncloneable was a version mismatch between Lean v4.13.0 and Mathlib v4.30.0-rc2, which this paper diagnoses and resolves by coordinating the lake-manifest.json with the toolchain string. Third, a GitHub Actions workflow using actions/cache@v4 keyed on lake-manifest.json together with the official leanprover/lean-action, producing reproducible CI builds that restore the olean cache across runs.

The empirical result: after running `lake update` and `lake exe cache get` on the inherited tree, 8020 .olean files (Mathlib precompiled binaries) are populated on disk, and `lake build InfraMathlibCache` compiles cleanly in approximately five seconds. Volume IV's four Lean topics all build against this shared cache.

The broader lesson for research software engineering in formal mathematics: build reproducibility is a prerequisite for verdict reliability. A theorem marked "incomplete" because the build timed out is not the same as a theorem marked "incomplete" because the proof strategy is unknown. Distinguishing these requires documented, reproducible build infrastructure — and this paper provides exactly that.

Paper: https://hott-riemann-hypothesis-vol4-cr2df1o9d-magnetonio-s-team.vercel.app/papers/infra-mathlib-cache
GitHub: https://github.com/YonedaAI/hott-riemann-hypothesis-vol4

#LeanProver #FormalMathematics #ResearchSoftware #ContinuousIntegration #Mathlib #TheoremProving #SoftwareEngineering #ReproducibleResearch
