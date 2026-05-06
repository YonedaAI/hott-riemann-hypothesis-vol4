---
platform: twitter
topic: infra-mathlib-cache
title: "Cross-Cutting Infrastructure I — Pre-Warmed Mathlib Build Cache"
status: draft
created: 2026-05-05
---

Volume III had 29 incomplete Lean theorems. ~25% weren't mathematical gaps — they were a build failure: `lake build` tried to clone Mathlib fresh every run, timed out in sandboxed CI. One 530MB cache snapshot fixed all of them. 1/3

#LeanProver #FormalMath #SoftwareEngineering #MathLib

---

The fix: inherit Volume III's Mathlib source tree, re-pin toolchain (v4.13.0 → Mathlib v4.30.0-rc2 mismatch was the root cause), add `actions/cache@v4` keyed on lake-manifest.json. Result: cold builds in 5 seconds instead of 4 hours. 8020 .olean files precompiled. 2/3

---

Paper + CI workflow spec:
https://hott-riemann-hypothesis-vol4-cr2df1o9d-magnetonio-s-team.vercel.app/papers/infra-mathlib-cache

Infrastructure isn't glamorous — until a 25% false-incomplete rate in your theorem-proving pipeline traces back to a missing cache key. 3/3

#Lean4 #ContinuousIntegration #TheoremProving #ResearchSoftware
