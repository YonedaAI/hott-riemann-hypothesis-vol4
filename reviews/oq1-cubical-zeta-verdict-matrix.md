# Verdict Matrix — oq1-cubical-zeta

Phase 5b lean-verifier final verdict. The Codex gpt-5.5 xhigh read-only review
flagged 8 declarations as `incomplete` due to a stale Mathlib import path
(`Mathlib.Data.Real.Pi.Bounds` → `Mathlib.Analysis.Real.Pi.Bounds`), a renamed
pi bound (`Real.pi_lt_315` → `Real.pi_lt_d2`), `decide` not normalizing `ℚ`
equalities (needs `native_decide`), and a missing `noncomputable` on a real
definition. The Step 4 workspace-write repair applied a minimal patch (5 lines
changed; no theorem statements changed) and `lake build Oq1CubicalZeta` now
succeeds (2179 jobs, exit 0).

## Lean (lean/Oq1CubicalZeta.lean)

| Name | Kind | Verdict | Notes |
|---|---|---|---|
| factorial | def | valid | Recursive Nat definition; no proof obligation. |
| binom | def | valid | Recursive Nat definition; no proof obligation. |
| bernoulliTable | def | valid | Literal rational list. |
| bernoulliEven | def | valid | Table lookup with `getD ... 0`. |
| qk | def | valid | Rational definition, table-backed (not a general Bernoulli implementation). |
| qk_one | theorem | valid | Closed by `native_decide` (post-repair); was `decide` (failed to reduce `ℚ`). |
| qk_two | theorem | valid | Closed by `native_decide` (post-repair). |
| qk_three | theorem | valid | Closed by `native_decide` (post-repair). |
| zetaTwoOverTwo | def | valid | Marked `noncomputable` (post-repair) because `Real.pi` is noncomputable. |
| zetaTwoOverTwo_nonneg | theorem | valid | `unfold + positivity`. |
| zetaTwoOverTwo_le_one | theorem | valid | Uses `Real.pi_lt_d2` (post-repair) + `nlinarith` + `linarith`. |
| contractibility_k1_shadow | theorem | valid | Existence-and-uniqueness on `[0,1]`; trivial after `rfl` on the witness. |
| euler_k1_elementary | theorem | valid | `rw [qk_one]; push_cast; ring`. |
| StatementOfContractibilityK | def | valid | Vacuous marker (`Prop := True`); intentional placeholder. |
| StatementOfBBPForZeta2k | def | valid | Vacuous marker. |
| StatementOfStreamingIrrationality | def | valid | Vacuous marker. |

Lean post-repair build: `Build completed successfully (2179 jobs).` exit 0.

## Cubical Agda (agda/oq1-cubical-zeta/)

`agda` is not installed on this verifier host, so native `--safe --cubical`
type-checking was not run. Postulate / unsafe counts come from textual scan.

| File | Postulates | Unsafe | Type-checks (--safe --cubical) | Verdict |
|---|---|---|---|---|
| Bernoulli.agda | 0 | 0 | not run (agda not installed) | incomplete (no native check; no postulates so structurally clean) |
| Properties.agda | 2 | 0 | not run (agda not installed) | incomplete (postulates at line 49; carry-bisimulation `_~_` is itself a postulate per comment at line 90) |
| Zeta2k.agda | 4 | 0 | not run (agda not installed) | incomplete (postulates at lines 84, 103, 116, 134; B1–B4 boundary postulates gated on CauchyReals as documented) |

Agda layer is by design dependent on the `infra-cauchy-reals` topic; the
postulates are the documented B1–B4 boundary and the carry-bisimulation, which
the paper acknowledges as the formalisation gap that future work resolves.

## Aggregate

- Lean: 16 valid, 0 invalid, 0 incomplete (post-repair)
- Agda: 0 valid, 0 invalid, 3 incomplete (no native check ran; postulate count Bernoulli=0, Properties=2, Zeta2k=4)
- Total: 16 valid, 0 invalid, 3 incomplete

## Architectural risks for synthesis paper / website

- The Lean shadow's docstring (lines 11–14) claims to use
  `Mathlib's Real.zeta_two` and `Mathlib.NumberTheory.LSeries.RiemannZeta`;
  the actual Lean code does neither. The shadow is a *very weak* shadow:
  uniqueness on `[0,1]` of a single real number, not the HoTT contractibility
  statement, and not even the identity `ζ(2) = π²/6`. The synthesis should
  not over-claim what the Lean layer establishes.
- Three of the four `Section 4` declarations are literally `Prop := True`.
  These are placeholders, not statements. Any prose that calls these
  "formalized" should be tightened to "named open-problem markers."
- Cubical Agda layer is unverified by this run (no agda binary). The
  postulate counts (Bernoulli=0, Properties=2, Zeta2k=4) match the worker
  report. A follow-up infrastructure pass to install Agda + cubical lib on
  the verifier host is recommended before the website goes live.

VERDICT: PASS
