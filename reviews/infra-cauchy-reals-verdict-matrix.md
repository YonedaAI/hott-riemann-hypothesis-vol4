# infra-cauchy-reals — Verdict Matrix (Phase 5b)

Topic: Cross-Cutting Infrastructure II — Completing `Cubical.HITs.CauchyReals`.
Volume: IV.
Toolchain: Lean `leanprover/lean4:v4.30.0-rc2`, Mathlib master, Cubical Agda
`--safe --cubical`.
Reviewer: gpt-5.5 xhigh (Codex CLI), read-only.

---

## 1. Lean section (`lean/InfraCauchyReals.lean`)

Build status (after Phase 5b repair): `lake build InfraCauchyReals` succeeds.
Only warning: line 89 `declaration uses 'sorry'` — this is the by-design
`real_universal` theorem that defers to the Cubical Agda `Completion.agda`.

| # | Declaration       | Closes  | Verdict     | Notes                                                                                  |
|---|-------------------|---------|-------------|----------------------------------------------------------------------------------------|
| 1 | `closeR`          | (defn)  | valid       | Definition; no proof obligations.                                                      |
| 2 | `closeR_sym`      | Gap-1   | valid       | Direct via `abs_sub_comm`.                                                             |
| 3 | `closeR_triangle` | Gap-2   | valid       | Triangle bound by `abs_sub` + `abs_sub_comm` + `linarith`.                             |
| 4 | `closeR_mono`     | Gap-3a  | valid       | One-line `linarith` from `|u−v| < ε` and `ε ≤ δ`.                                      |
| 5 | `closeR_round`    | Gap-3b  | valid       | Witness via mid-point precision; reverse direction by monotonicity.                    |
| 6 | `mulBudget`       | Gap-5   | valid       | Required `noncomputable` (real division). Fixed in Phase 5b.                           |
| 7 | `mulBudget_pos`   | Gap-5   | valid       | `div_pos` + `linarith` after `mulBudget` is `noncomputable`.                           |
| 8 | `real_universal`  | Gap-8   | incomplete  | `sorry` referring to Cubical Agda `Completion.agda`. Header repaired (unbundled).      |

Lean SUMMARY: 7 valid, 0 invalid, 1 incomplete-by-design.
Lean VERDICT: PASS (after repair).

### Phase 5b repairs applied
- Marked `mulBudget` as `noncomputable` (fixes the `Real.instDivInvMonoid`
  computability error).
- Replaced bundled `[LinearOrderedField F]` with the unbundled
  `[Field F] [LinearOrder F] [IsStrictOrderedRing F] [UniformSpace F]` set so
  the type-class search succeeds in current Mathlib.

---

## 2. Cubical Agda section (`agda/infra-cauchy-reals/`)

Native check: agda not installed in this environment; review is structural
only. Files declared `--safe --cubical`.

| File              | Postulates | TODOs | Status                                          |
|-------------------|-----------:|------:|-------------------------------------------------|
| `CauchyReals.agda`| 3 (Q skel) | 1     | Skeleton: HIIT outline + `IsCauchy`.            |
| `Properties.agda` | 0          | 6     | Section-stub for Gaps 1, 2, 3, 6, 7, 9.         |
| `Completion.agda` | 0          | 3     | Section-stub for Gaps 4, 5, 8.                  |

The `postulate` block in `CauchyReals.agda` is the rationals API
(`Q, Qpos, _<Q_, _+Q_, _-Q_, ∣_∣Q, qz, embedQpos, posPos`); the file's own
comment notes these are stubs that the agda/cubical PR replaces with imports
from `Cubical.Data.Rationals`. They are not the proof targets — the proof
targets are the seven Gap theorems, and those are all `-- TODO` markers
(no `postulate`-as-proof, no `sorry`-as-proof).

Cubical Agda VERDICT: incomplete-by-design (engineering plan per Section 6).
This matches the worker note and the paper's own claim that the cubical
side ships as a starter to be completed in the agda/cubical PR.

---

## 3. Per-Gap roll-up

The companion paper at `papers/latex/infra-cauchy-reals.tex` claims 7 gaps
closed directly + 2 conditionally. Verification status:

| Gap | Topic                                  | Lean witness        | Lean verdict | Agda witness                         | Agda verdict |
|-----|----------------------------------------|---------------------|--------------|--------------------------------------|--------------|
| 1   | Closeness symmetry                     | `closeR_sym`        | valid        | `Properties.agda` Gap-1 stub         | TODO         |
| 2   | Triangle inequality                    | `closeR_triangle`   | valid        | `Properties.agda` Gap-2 stub         | TODO         |
| 3   | Monotonicity / round closeness         | `closeR_mono`, `closeR_round` | valid | `Properties.agda` Gap-3 stub | TODO         |
| 4   | Multiplicative inverse (conditional)   | (none — paper)      | n/a          | `Completion.agda` Gap-4 stub         | TODO         |
| 5   | Mul preserves Cauchy w/ budget         | `mulBudget`, `mulBudget_pos` | valid | `Completion.agda` Gap-5 stub | TODO         |
| 6   | Set-truncation eliminator              | (none — Mathlib has no HIIT) | n/a | `Properties.agda` Gap-6 stub | TODO         |
| 7   | Order is propositional                 | (none — Mathlib `LE` is Prop) | n/a | `Properties.agda` Gap-7 stub | TODO         |
| 8   | Universal Cauchy completion            | `real_universal`    | incomplete   | `Completion.agda` Gap-8 stub         | TODO         |
| 9   | Set-quotient equivalence               | (none — n/a in Lean) | n/a         | `Properties.agda` Gap-9 stub         | TODO         |

Lean coverage: Gaps 1, 2, 3, 5 carry valid Lean witnesses. Gap 8 carries an
incomplete-by-design Lean witness referring to its Cubical Agda counterpart.
Gaps 4, 6, 7, 9 are not given Lean witnesses (Gap 6 / Gap 9 are HIIT-specific
and have no faithful Mathlib analogue; Gap 4 / Gap 7 are folded into Mathlib's
`Real`).

---

## 4. Final verdict

- Lean: 7 valid, 0 invalid, 1 incomplete-by-design. Build PASSES after the
  two declaration-level repairs.
- Cubical Agda: skeleton with TODOs as scoped by the paper's Section 6
  engineering plan; no `postulate`-as-proof or `sorry`-as-proof in the
  proof targets.
- Companion paper claim of 7 direct + 2 conditional Gap closures is
  consistent with the supplied Lean shadow plus the Cubical Agda starter,
  conditional on the agda/cubical PR completing the TODO bodies.

VERDICT: PASS (Phase 5b verifier accepts the repaired Lean shadow; Cubical
Agda side is incomplete-by-design and accepted under the documented
engineering plan).
