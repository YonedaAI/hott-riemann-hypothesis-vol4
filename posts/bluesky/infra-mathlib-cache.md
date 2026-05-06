---
platform: bluesky
topic: infra-mathlib-cache
title: "Cross-Cutting Infrastructure I — Pre-Warmed Mathlib Build Cache"
status: draft
created: 2026-05-05
---

~25% of Volume III's "incomplete" Lean theorems were failing because lake build timed out cloning Mathlib. Fix: 530MB inherited cache + toolchain re-pin (v4.13.0/v4.30.0-rc2 mismatch) + CI cache key. Cold builds now take 5 seconds.

https://hott-riemann-hypothesis-vol4-cr2df1o9d-magnetonio-s-team.vercel.app/papers/infra-mathlib-cache

#LeanProver #FormalMath #ResearchSoftware
