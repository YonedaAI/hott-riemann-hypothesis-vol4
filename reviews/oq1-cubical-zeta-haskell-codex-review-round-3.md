---
reviewer: codex (OpenAI)
type: haskell
topic: oq1-cubical-zeta
round: 3
date: 2026-05-05T00:00:00Z
---

Findings:

1. **High: clean cabal builds are missing the QuickCheck dependency.** `Properties.hs:43` imports `Test.QuickCheck`, but `oq1-cubical-zeta.cabal:20` lists only `base`. Fix: add `QuickCheck >= 2.14 && < 3` to `build-depends`.

2. **High: `zeta2kViaPartialSumMaybe` still accepts oversized `bigN`.** `Core.hs:283` guards `k` overflow and `bigN < 1`, but unlike the other wrappers it has no `bigN > maxBound div 2` check. The partial implementation increments `i + 1` in `Core.hs:277`, so `bigN = maxBound` can overflow the loop counter. The new totality property also misses this exact case: `Properties.hs:144` checks invalid `k` and `N=0`, but not oversized `N`. Fix: add the guard and a `zeta2kViaPartialSumMaybe 1 maxBound === Nothing` test.

3. **Medium: the "independent" recurrence still shares the factorial denominator path.** `qk` uses `factorial twoK` at `Core.hs:126`, and `qkRecurrence` uses the same helper at `Core.hs:161`. The Worpitzky Bernoulli computation is now independent, but `propQkAgreesWithRecurrence` at `Properties.hs:74` still cannot detect a shared factorial-denominator defect. Fix: either use an independently implemented factorial/product denominator in the recurrence path, or narrow the comments and add explicit denominator/table coverage.

VERDICT: NEEDS_FIX
