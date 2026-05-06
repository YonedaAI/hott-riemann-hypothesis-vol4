---
reviewer: codex (OpenAI)
type: haskell
topic: oq1-cubical-zeta
round: 2
date: 2026-05-05T00:00:00Z
---

**Findings**

1. **Total `Maybe` wrappers still admit overflowing `k`.**
   `Core.hs:114` correctly guards `qkMaybe` with `k > maxBound div 2` before computing `2 * k`, but the zeta/BBP paths do not. `piPowerBBP` computes `2 * k` directly at `Core.hs:185`, `zeta2kViaPartialSum` does the same at `Core.hs:208`, and the `Maybe` wrappers at `Core.hs:197` and `Core.hs:218` only reject `k < 1`. For very large `Int` values these wrappers can return `Just` around a crashing thunk or compute with overflowed exponents, so the "total wrapper" contract is not actually total.

2. **`qkRecurrence` is not an independent recurrence presentation.**
   The comments claim an independent/even-index recurrence presentation at `Core.hs:10` and `Properties.hs:8`, but `qkRecurrence` reuses the same `bernoullis !! twoK` and `factorial twoK` as `qk`, only moving the factor of `1/2` into `2^(2k-1)` at `Core.hs:138`. As a result, `propQkAgreesWithRecurrence` at `Properties.hs:66` cannot catch errors in the Bernoulli stream or factorial path, and `proofThreePresentations` inherits that weakness at `Proofs.hs:98`. Either implement a genuinely separate recurrence or narrow the claims.

3. **The added total APIs have no property coverage.**
   The runner exercises agreement, recurrence equality, fixed exact values, and the tail bound at `Properties.hs:113`, but none of the `Maybe` APIs exported from `Core.hs:29` are tested for invalid inputs, boundary inputs, or parity with the partial APIs on valid inputs. That is exactly where finding 1 lives, so this is a meaningful missing coverage gap.

VERDICT: NEEDS_FIX
