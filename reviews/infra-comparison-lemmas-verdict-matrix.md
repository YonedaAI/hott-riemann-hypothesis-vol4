# infra-comparison-lemmas — Phase 5b Verdict Matrix

Topic: Cross-Cutting Infrastructure III — The Comparison Lemma Library (Theorem A).
Library: `lean/InfraComparisonLemmas.lean`
Reviewer: Codex `gpt-5.5` with `model_reasoning_effort=xhigh`, sandbox `read-only`.
Mathlib snapshot: commit `0f9072d`, toolchain `leanprover/lean4:v4.30.0-rc2`.
Date: 2026-05-05.

## API stability check

| Check | Result |
|---|---|
| `lake build InfraComparisonLemmas` | PASS — completes successfully (3,307 jobs, exit 0, no errors) |
| `.lake/build/lib/lean/InfraComparisonLemmas.olean` present | PASS — 631,856 bytes |
| `sorry` outside comments | PASS — every occurrence of the literal `sorry` is inside doc-comment text (lines 7, 129, 273, 276) |
| Codex independent re-build (`lake env lean InfraComparisonLemmas.lean`) | PASS — exit 0; only a Lean linter warning about an unused instance variable in `TheoremB_forward` (no soundness impact) |
| Codex axiom-scan on the 9 named theorems | PASS — none depend on `ConjectureC_reverse`; the axiom is genuinely isolated |
| Citation API stable for Volume IV downstream papers (oq1, oq5) | PASS — type-class parameterisation; swapping the proxy instance does not break `TheoremA_forward`, `TheoremA_reverse`, `TheoremB_forward`, the three corollaries, or the two preservation lemmas |

### Presence-of-named-theorems grep (Step 2)

| Symbol | Status |
|---|---|
| `TheoremA_forward` | FOUND |
| `TheoremA_reverse` | FOUND |
| `TheoremB_forward` | FOUND |
| `corollary_polynomial` | FOUND |
| `corollary_field_axioms_transfer` | FOUND |
| `corollary_zeta_free_RH_substatements` | FOUND |
| `interpretation_preserves_terms` | FOUND |
| `interpretation_preserves_atomic` | FOUND |
| `proxy_instance_satisfies` | FOUND |
| `ConjectureC_reverse` (axiom, by design) | FOUND |

All 9 named theorems Volume IV's other papers cite by name are present in the file, plus the documented `ConjectureC_reverse` axiom.

## Theorem-by-theorem matrix

| # | Declaration | Kind | Verdict | Notes |
|---|---|---|---|---|
| 1 | `TheoremA_forward` | theorem | valid | Modus ponens through the class field `preserves_first_order`. True as stated. |
| 2 | `TheoremA_reverse` | theorem | valid | Reverse modus ponens through the class field. True as stated. |
| 3 | `TheoremB_forward` | theorem | valid | DC_zeta-conditional version. The instance argument `[I]` is harmlessly unused (Lean linter warning only); proof is correct. |
| 4 | `corollary_polynomial` | theorem | valid | Wrapper around `TheoremA_forward`; the polynomial-specific content sits in the caller-supplied `hIff`. |
| 5 | `corollary_field_axioms_transfer` | theorem | valid | Wrapper around `TheoremA_forward`; field-axiom semantics not internally re-asserted (consistent with the paper's design — the work lives in `preserves_field_axioms`, which the proxy instance discharges trivially). |
| 6 | `corollary_zeta_free_RH_substatements` | theorem | valid | Wrapper around `TheoremA_forward`; the LEM-free / zeta-free side condition is documented in the docstring (Remark 4.4) and is the caller's obligation. |
| 7 | `interpretation_preserves_terms` | theorem | valid | Direct conjunction of `I_add`, `I_mul`, `I_neg` from the class. True. |
| 8 | `interpretation_preserves_atomic` | theorem | valid | One-line `rw [h]`; true for any function (the class hypotheses are stronger than needed, but that is fine for a citable lemma). |
| 9 | `proxy_instance_satisfies` | theorem | valid | Proves `I_zero = rfl ∧ I_one = rfl` for the proxy instance. The docstring's prose is broader than the formal statement, but the formal claim is correct. |
| 10 | `ConjectureC_reverse` | axiom | incomplete (by design) | Explicitly deferred to Volume V per the paper. Acceptable per the review contract; would be unsound if asserted as a free-standing mathematical claim, but downstream papers only cite it inside conditional theorems "assuming Conjecture C, …". |
| — | `proxyInterpretation` | instance | valid | Identity on `Complex`; all class fields by `rfl` or identity on the supplied iff. |

## Aggregate

- 9 valid named theorems (entries #1–#9)
- 1 valid instance (`proxyInterpretation`)
- 1 incomplete-by-design axiom (`ConjectureC_reverse`, Volume V)
- 0 invalid declarations
- 0 hidden proof gaps in the 9 proved theorem declarations
- Codex `SUMMARY: 14 valid, 0 invalid, 1 incomplete` (Codex broke out additional non-API declarations like `VarName`, `Term`, `FOFormula`, `InterpretationFunctor`, all of which are valid type/definition declarations)

## Final VERDICT

VERDICT: PASS

- The headline build claim is reproduced: `lake build InfraComparisonLemmas` succeeds with 3,307 jobs and produces the olean.
- All 9 named theorems Volume IV's downstream papers cite by name are present in `lean/InfraComparisonLemmas.lean`, type-correct, and `sorry`-free.
- The single `ConjectureC_reverse` axiom is exposed exactly as the paper documents (Volume V deferral) and is not used by any of the 9 named theorems (Codex axiom-scan confirmed).
- Type-class parameterisation guarantees the citation API is stable when the proxy instance is later replaced by a genuine cubical interpretation.

No repair required. The Codex review is at `reviews/infra-comparison-lemmas-lean-codex-review.md`.
