---
reviewer: codex (OpenAI)
type: haskell
topic: oq1-cubical-zeta
round: 1
date: 2026-05-05T00:00:00Z
---

Findings:

1. `src/oq1-cubical-zeta/Proofs.hs:49` claims `proofThreePresentations`, but `src/oq1-cubical-zeta/Proofs.hs:53-56` compares only `zeta2kViaPiPower` and `zeta2kViaPartialSum`; `src/oq1-cubical-zeta/Proofs.hs:47-48` explicitly says the third presentation is omitted. This proof can pass while Theorem 7.1 is not checked. Fix: either implement the third presentation and check all pairwise equalities, or rename the proof/output to `proofTwoPresentations` and stop claiming Theorem 7.1.

2. `src/oq1-cubical-zeta/Proofs.hs:24` proves `(k1 == k2) == (qk k1 == qk k2)`, which is stronger than the stated forward theorem at `src/oq1-cubical-zeta/Proofs.hs:21-22` and depends on injectivity. The runner hides this by only calling `proofBernoulliAbsorption k k` at `src/oq1-cubical-zeta/Proofs.hs:61`. Fix: encode the actual implication: `k1 /= k2 || qk k1 == qk k2`, with an explicit valid-domain guard/newtype; make injectivity a separate named property if needed.

3. `src/oq1-cubical-zeta/Properties.hs:38-41` is a tautology: `qk k == qk k`. It cannot catch an incorrect `qk`, a constant `qk`, or a broken stream implementation. Fix: replace it with an independently checked property, e.g. compare `qk k` against independently generated Bernoulli coefficients or a trusted table/recurrence beyond the six hard-coded values.

4. `src/oq1-cubical-zeta/Properties.hs:1` and `src/oq1-cubical-zeta/Main.hs:23-24` present this as a QuickCheck suite, but `runAllProperties` at `src/oq1-cubical-zeta/Properties.hs:70-80` is just fixed enumeration over `[1..6]` and `[1..12]`. Fix: either wire actual QuickCheck generators and `quickCheck`/`quickCheckResult`, or rename the suite as deterministic smoke tests.

5. `src/oq1-cubical-zeta/Core.hs:35-39`, `src/oq1-cubical-zeta/Core.hs:70-85`, `src/oq1-cubical-zeta/Core.hs:102-117`, and `src/oq1-cubical-zeta/Core.hs:120-137` expose partial APIs over raw `Int` and fail with `error` for invalid domains. The exported proof functions then call these partial APIs without guarding their own arguments. Fix: introduce domain types such as `PositiveInt`/`K`/`TermCount`, or return `Either String a`/`Maybe a` from the public API; keep unchecked helpers private.

6. `src/oq1-cubical-zeta/Properties.hs:57-67` labels a two-cutoff numerical comparison as uniqueness of a Cauchy limit. That does not establish uniqueness and would pass for many wrong implementations that merely stabilize between `100000` and `200000`. Fix: test a quantified tail-bound property over generated `k` and `n`, or make this a narrower `partialSumsCloseAtFixedCutoffs` smoke test.

VERDICT: NEEDS_FIX
