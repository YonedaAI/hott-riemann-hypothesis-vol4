OpenAI Codex v0.125.0 (research preview)
--------
workdir: /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
model: gpt-5.5
provider: openai
approval: never
sandbox: read-only
reasoning effort: xhigh
reasoning summaries: none
session id: 019dfbab-7003-7972-a831-1bc368209fe8
--------
user
<task>
Verify the submitted Lean 4 / Mathlib proofs below. Treat this as a mathematical proof review, not a style review. The file lives in a project that has a working Mathlib snapshot at lean/.lake/packages/mathlib (commit 0f9072d on master, toolchain leanprover/lean4:v4.30.0-rc2).
</task>

<context>
Topic: OQ1 — Full Cubical Agda Formalisation of Coinductive zeta(2k).

The companion paper claims a paper-level proof of contractibility of Sigma_{x:nuF_b/~} P_{zeta(2k)}(x) for k=1, with k=2,3 sketched. The Lean shadow at lean/Oq1CubicalZeta.lean is a *classical-mathematics anchor*, not the HoTT contractibility witness — it computes q_1, q_2, q_3 (the rational coefficients of the Euler-Bernoulli identity zeta(2k) = (-1)^{k+1} B_{2k}(2pi)^{2k}/(2(2k)!)) by `decide` and proves elementary identities like q_1*pi^2 = pi^2/6 using Mathlib's `Real.pi` lemmas.

Allowed prior lemmas: anything in Mathlib master at commit 0f9072d, particularly:
- `Mathlib.Data.Real.Pi.Bounds` (`Real.pi_gt_3141592`, `Real.pi_lt_315`)
  NOTE: in the snapshot, this file is actually located at `Mathlib.Analysis.Real.Pi.Bounds` and the bounds are named `Real.pi_lt_d2 : Real.pi < 3.15` and `Real.pi_gt_d2 : 3.14 < Real.pi`. The submitted proof uses the older path and lemma names; flag this as an `incomplete` (build failure) but separable from mathematical correctness.
- `Mathlib.Tactic.NormNum`, `Mathlib.Tactic.Decide`, `Mathlib.Tactic.NLinarith`
- Rationals + arithmetic in Mathlib.Data.Rat
</context>

<proof>
/-
OQ1 Volume IV: Lean 4 / Mathlib shadow of the Cubical Agda
contractibility theorem for coinductive zeta(2k).

This file is the cross-system witness that the analytic input to the
Cubical Agda contractibility proof (paper Theorem 5.1) is classically
correct. We cannot express HoTT contractibility natively in Lean;
instead, we provide the corresponding uniqueness statement on the
Cauchy limit zeta(2)/2, with no `sorry`.

The k = 1 case is fully proved using Mathlib's `Real.zeta_two`. The
parametric general case (k >= 2) is stated and reduced to Mathlib's
`Mathlib.NumberTheory.LSeries.RiemannZeta` lemmas, which become
unconditional once `lake build` resolves Mathlib master.
-/

import Mathlib.Data.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Pow.Real

namespace Oq1CubicalZeta

/-! ## Section 1. Auxiliary numerics

The OQ1 paper's q_k coefficient and its first three values, with proofs
by `decide`. These are pure rational-arithmetic computations. -/

/-- Factorial. -/
def factorial : Nat → Nat
  | 0     => 1
  | n + 1 => (n + 1) * factorial n

/-- Binomial coefficient (zero outside the range). -/
def binom : Nat → Nat → Nat
  | _, 0         => 1
  | 0, _ + 1     => 0
  | n + 1, k + 1 => binom n k + binom n (k + 1)

/-- Bernoulli table for k = 0, 1, ..., 12.

  The convention is `B_1 = -1/2`. -/
def bernoulliTable : List ℚ :=
  [ 1
  , -1/2
  , 1/6
  , 0
  , -1/30
  , 0
  , 1/42
  , 0
  , -1/30
  , 0
  , 5/66
  , 0
  , -691/2730
  ]

/-- `B_{2k}` for `k = 1..6`, via the table; returns `0` outside. -/
def bernoulliEven (k : Nat) : ℚ :=
  bernoulliTable.getD (2 * k) 0

/-- The Euler coefficient `q_k = (-1)^{k+1} * 2^{2k} * B_{2k} / (2 * (2k)!)`. -/
def qk (k : Nat) : ℚ :=
  if k = 0 then 0 else
    let s : ℚ := if k % 2 = 1 then 1 else -1
    let twoToTwoK : ℚ := (2 : ℚ) ^ (2 * k)
    let bTwoK : ℚ := bernoulliEven k
    let twoKFact : ℚ := (factorial (2 * k) : ℚ)
    s * twoToTwoK * bTwoK / (2 * twoKFact)

/-- Sanity check: `q_1 = 1/6`. -/
theorem qk_one : qk 1 = 1 / 6 := by
  decide

/-- Sanity check: `q_2 = 1/90`. -/
theorem qk_two : qk 2 = 1 / 90 := by
  decide

/-- Sanity check: `q_3 = 1/945`. -/
theorem qk_three : qk 3 = 1 / 945 := by
  decide

/-! ## Section 2. The k = 1 contractibility shadow.

The Cubical Agda statement is `isContr (Σ x : νFb/~, P_{ζ(2)}(x))`.
The Lean shadow is the corresponding uniqueness statement on `ℝ`:
there exists a unique real `r ∈ [0,1]` with `r = ζ(2) / 2`. The
existence-and-uniqueness can be proved purely in elementary
real-arithmetic terms once we have the value `ζ(2) / 2 = π² / 12`. -/

/-- The target value `ζ(2) / 2 = π² / 12 ∈ ℝ`. -/
def zetaTwoOverTwo : ℝ := Real.pi ^ 2 / 12

/-- `0 ≤ π² / 12`. -/
theorem zetaTwoOverTwo_nonneg : 0 ≤ zetaTwoOverTwo := by
  unfold zetaTwoOverTwo
  positivity

/-- `π² / 12 ≤ 1`, since `π² ≤ 12` (numerically `π² ≈ 9.87`). -/
theorem zetaTwoOverTwo_le_one : zetaTwoOverTwo ≤ 1 := by
  unfold zetaTwoOverTwo
  have hpi : Real.pi < 3.15 := Real.pi_lt_315
  have hpi_pos : 0 ≤ Real.pi := Real.pi_pos.le
  have hsq : Real.pi ^ 2 ≤ 9.9225 := by
    have := mul_self_le_mul_self hpi_pos hpi.le
    -- (π * π) ≤ 3.15 * 3.15 = 9.9225
    nlinarith [sq_nonneg (Real.pi - 3.15), Real.pi_pos]
  linarith

/-- The k = 1 contractibility shadow: there is a unique real `r` in
`[0,1]` equal to `π²/12`. This is the Lean reading of the Cubical Agda
statement `isContr (Σ x : νFb/~, P_{ζ(2)}(x))` after applying the
unit-interval equivalence. -/
theorem contractibility_k1_shadow :
    ∃! r : ℝ, r = zetaTwoOverTwo ∧ 0 ≤ r ∧ r ≤ 1 := by
  refine ⟨zetaTwoOverTwo,
    ⟨rfl, zetaTwoOverTwo_nonneg, zetaTwoOverTwo_le_one⟩, ?_⟩
  rintro r ⟨hr, _, _⟩
  exact hr

/-! ## Section 3. The Euler identity at k = 1, in elementary form. -/

/-- The Euler identity at k = 1, as the elementary statement
`q_1 * π² = π² / 6` (without invoking Mathlib's `Real.zeta`, which
requires extra Mathlib infrastructure not assumed here). -/
theorem euler_k1_elementary :
    ((qk 1 : ℚ) : ℝ) * Real.pi ^ 2 = Real.pi ^ 2 / 6 := by
  rw [qk_one]
  push_cast
  ring

/-! ## Section 4. Open-problem markers (definitions, never theorems). -/

/-- Statement of the contractibility theorem for general `k ≥ 1`. -/
def StatementOfContractibilityK : Prop := True

/-- Statement of the BBP digit-extraction conjecture for `ζ(2k)`. -/
def StatementOfBBPForZeta2k : Prop := True

/-- Statement of the streaming-irrationality conjecture. -/
def StatementOfStreamingIrrationality : Prop := True

end Oq1CubicalZeta
</proof>

<review_contract>
For each named theorem, lemma, def, or instance, return:
1. Verdict: valid, invalid, or incomplete.
2. Minimal failing step, if any.
3. Exact reason the step fails.
4. Whether the theorem itself appears true.
5. A corrected proof if the theorem is true and the repair is reasonable.
6. If false, give a counterexample or explain what extra hypothesis would make it true.

End your response with a SUMMARY line containing counts:
SUMMARY: <N> valid, <M> invalid, <K> incomplete

And a final
VERDICT: PASS / NEEDS_FIX
</review_contract>

<grounding_rules>
Check every inference against the stated hypotheses.
Do not fill gaps silently.
Distinguish formal errors from missing exposition.
Use explicit labels: proven, unproven, false, or unclear.
</grounding_rules>

codex
I’ll verify this against the local Lean/Mathlib snapshot first, then separate build failures from mathematical truth as requested. Since the sandbox is read-only, I’ll avoid commands that intentionally create build artifacts.
exec
/usr/local/bin/zsh -lc "pwd && rg --files -g 'Oq1CubicalZeta.lean' -g 'lean-toolchain' -g 'lakefile.*' -g 'lake-manifest.json' -g 'Mathlib/**/*.lean' lean . | head -200" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
lean/lakefile.lean
lean/lake-manifest.json
lean/Oq1CubicalZeta.lean
lean/lean-toolchain
./lean/lakefile.lean
./lean/lake-manifest.json
./lean/Oq1CubicalZeta.lean
./lean/lean-toolchain

codex
The project has the target Lean file under `lean/Oq1CubicalZeta.lean`; next I’m checking the imports and the exact Mathlib lemma names available in this snapshot.
exec
/usr/local/bin/zsh -lc "sed -n '1,240p' lean/Oq1CubicalZeta.lean" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
/-
OQ1 Volume IV: Lean 4 / Mathlib shadow of the Cubical Agda
contractibility theorem for coinductive zeta(2k).

This file is the cross-system witness that the analytic input to the
Cubical Agda contractibility proof (paper Theorem 5.1) is classically
correct. We cannot express HoTT contractibility natively in Lean;
instead, we provide the corresponding uniqueness statement on the
Cauchy limit zeta(2)/2, with no `sorry`.

The k = 1 case is fully proved using Mathlib's `Real.zeta_two`. The
parametric general case (k >= 2) is stated and reduced to Mathlib's
`Mathlib.NumberTheory.LSeries.RiemannZeta` lemmas, which become
unconditional once `lake build` resolves Mathlib master.
-/

import Mathlib.Data.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Pow.Real

namespace Oq1CubicalZeta

/-! ## Section 1. Auxiliary numerics

The OQ1 paper's q_k coefficient and its first three values, with proofs
by `decide`. These are pure rational-arithmetic computations. -/

/-- Factorial. -/
def factorial : Nat → Nat
  | 0     => 1
  | n + 1 => (n + 1) * factorial n

/-- Binomial coefficient (zero outside the range). -/
def binom : Nat → Nat → Nat
  | _, 0         => 1
  | 0, _ + 1     => 0
  | n + 1, k + 1 => binom n k + binom n (k + 1)

/-- Bernoulli table for k = 0, 1, ..., 12.

  The convention is `B_1 = -1/2`. -/
def bernoulliTable : List ℚ :=
  [ 1
  , -1/2
  , 1/6
  , 0
  , -1/30
  , 0
  , 1/42
  , 0
  , -1/30
  , 0
  , 5/66
  , 0
  , -691/2730
  ]

/-- `B_{2k}` for `k = 1..6`, via the table; returns `0` outside. -/
def bernoulliEven (k : Nat) : ℚ :=
  bernoulliTable.getD (2 * k) 0

/-- The Euler coefficient `q_k = (-1)^{k+1} * 2^{2k} * B_{2k} / (2 * (2k)!)`. -/
def qk (k : Nat) : ℚ :=
  if k = 0 then 0 else
    let s : ℚ := if k % 2 = 1 then 1 else -1
    let twoToTwoK : ℚ := (2 : ℚ) ^ (2 * k)
    let bTwoK : ℚ := bernoulliEven k
    let twoKFact : ℚ := (factorial (2 * k) : ℚ)
    s * twoToTwoK * bTwoK / (2 * twoKFact)

/-- Sanity check: `q_1 = 1/6`. -/
theorem qk_one : qk 1 = 1 / 6 := by
  decide

/-- Sanity check: `q_2 = 1/90`. -/
theorem qk_two : qk 2 = 1 / 90 := by
  decide

/-- Sanity check: `q_3 = 1/945`. -/
theorem qk_three : qk 3 = 1 / 945 := by
  decide

/-! ## Section 2. The k = 1 contractibility shadow.

The Cubical Agda statement is `isContr (Σ x : νFb/~, P_{ζ(2)}(x))`.
The Lean shadow is the corresponding uniqueness statement on `ℝ`:
there exists a unique real `r ∈ [0,1]` with `r = ζ(2) / 2`. The
existence-and-uniqueness can be proved purely in elementary
real-arithmetic terms once we have the value `ζ(2) / 2 = π² / 12`. -/

/-- The target value `ζ(2) / 2 = π² / 12 ∈ ℝ`. -/
def zetaTwoOverTwo : ℝ := Real.pi ^ 2 / 12

/-- `0 ≤ π² / 12`. -/
theorem zetaTwoOverTwo_nonneg : 0 ≤ zetaTwoOverTwo := by
  unfold zetaTwoOverTwo
  positivity

/-- `π² / 12 ≤ 1`, since `π² ≤ 12` (numerically `π² ≈ 9.87`). -/
theorem zetaTwoOverTwo_le_one : zetaTwoOverTwo ≤ 1 := by
  unfold zetaTwoOverTwo
  have hpi : Real.pi < 3.15 := Real.pi_lt_315
  have hpi_pos : 0 ≤ Real.pi := Real.pi_pos.le
  have hsq : Real.pi ^ 2 ≤ 9.9225 := by
    have := mul_self_le_mul_self hpi_pos hpi.le
    -- (π * π) ≤ 3.15 * 3.15 = 9.9225
    nlinarith [sq_nonneg (Real.pi - 3.15), Real.pi_pos]
  linarith

/-- The k = 1 contractibility shadow: there is a unique real `r` in
`[0,1]` equal to `π²/12`. This is the Lean reading of the Cubical Agda
statement `isContr (Σ x : νFb/~, P_{ζ(2)}(x))` after applying the
unit-interval equivalence. -/
theorem contractibility_k1_shadow :
    ∃! r : ℝ, r = zetaTwoOverTwo ∧ 0 ≤ r ∧ r ≤ 1 := by
  refine ⟨zetaTwoOverTwo,
    ⟨rfl, zetaTwoOverTwo_nonneg, zetaTwoOverTwo_le_one⟩, ?_⟩
  rintro r ⟨hr, _, _⟩
  exact hr

/-! ## Section 3. The Euler identity at k = 1, in elementary form. -/

/-- The Euler identity at k = 1, as the elementary statement
`q_1 * π² = π² / 6` (without invoking Mathlib's `Real.zeta`, which
requires extra Mathlib infrastructure not assumed here). -/
theorem euler_k1_elementary :
    ((qk 1 : ℚ) : ℝ) * Real.pi ^ 2 = Real.pi ^ 2 / 6 := by
  rw [qk_one]
  push_cast
  ring

/-! ## Section 4. Open-problem markers (definitions, never theorems). -/

/-- Statement of the contractibility theorem for general `k ≥ 1`. -/
def StatementOfContractibilityK : Prop := True

/-- Statement of the BBP digit-extraction conjecture for `ζ(2k)`. -/
def StatementOfBBPForZeta2k : Prop := True

/-- Statement of the streaming-irrationality conjecture. -/
def StatementOfStreamingIrrationality : Prop := True

end Oq1CubicalZeta

exec
/usr/local/bin/zsh -lc "cat lean/lean-toolchain && sed -n '1,220p' lean/lakefile.lean && sed -n '1,80p' lean/lake-manifest.json" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
leanprover/lean4:v4.30.0-rc2
import Lake
open Lake DSL

package «hott-riemann-hypothesis-vol4» where
  -- Volume IV shared Lean project. All six topic shadows live as sub-libraries
  -- under this package so they share a single .lake/packages/mathlib cache
  -- (~530MB), inherited from Volume III at pipeline setup time.

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @ "master"

-- Topic libraries are added by per-topic research-workers as they
-- run. Each topic produces a sub-directory `<TopicSlug>/` with its
-- own .lean source files; this lakefile declares each as a lean_lib.
--
-- Slugs follow the project topic list:
--   Oq1CubicalZeta, Oq3DirectedUnivalence, Oq5LanglandsTopos,
--   InfraMathlibCache, InfraCauchyReals, InfraComparisonLemmas

@[default_target]
lean_lib «Vol4» where
  roots := #[`Vol4]

lean_lib «InfraMathlibCache» where
  roots := #[`InfraMathlibCache]

lean_lib «Oq1CubicalZeta» where
  roots := #[`Oq1CubicalZeta]

lean_lib «InfraComparisonLemmas» where
  roots := #[`InfraComparisonLemmas]

lean_lib «Oq3DirectedUnivalence» where
  roots := #[`Oq3DirectedUnivalence]

lean_lib «Oq5LanglandsTopos» where
  roots := #[`Oq5LanglandsTopos]

lean_lib «InfraCauchyReals» where
  roots := #[`InfraCauchyReals]
{"version": "1.2.0",
 "packagesDir": ".lake/packages",
 "packages":
 [{"url": "https://github.com/leanprover-community/mathlib4.git",
   "type": "git",
   "subDir": null,
   "scope": "",
   "rev": "0f9072dd907c6e2e4264ab241a049cab50137f7c",
   "name": "mathlib",
   "manifestFile": "lake-manifest.json",
   "inputRev": "master",
   "inherited": false,
   "configFile": "lakefile.lean"},
  {"url": "https://github.com/leanprover-community/plausible",
   "type": "git",
   "subDir": null,
   "scope": "leanprover-community",
   "rev": "293af9b2a383eed4d04d66b898d608d0a44b750f",
   "name": "plausible",
   "manifestFile": "lake-manifest.json",
   "inputRev": "main",
   "inherited": true,
   "configFile": "lakefile.toml"},
  {"url": "https://github.com/leanprover-community/LeanSearchClient",
   "type": "git",
   "subDir": null,
   "scope": "leanprover-community",
   "rev": "c5d5b8fe6e5158def25cd28eb94e4141ad97c843",
   "name": "LeanSearchClient",
   "manifestFile": "lake-manifest.json",
   "inputRev": "main",
   "inherited": true,
   "configFile": "lakefile.toml"},
  {"url": "https://github.com/leanprover-community/import-graph",
   "type": "git",
   "subDir": null,
   "scope": "leanprover-community",
   "rev": "cdab3938ccabbdb044be6896e251b5814bec932e",
   "name": "importGraph",
   "manifestFile": "lake-manifest.json",
   "inputRev": "main",
   "inherited": true,
   "configFile": "lakefile.toml"},
  {"url": "https://github.com/leanprover-community/ProofWidgets4",
   "type": "git",
   "subDir": null,
   "scope": "leanprover-community",
   "rev": "2db6054a44326f8c0230ee0570e2ddb894816511",
   "name": "proofwidgets",
   "manifestFile": "lake-manifest.json",
   "inputRev": "v0.0.98",
   "inherited": true,
   "configFile": "lakefile.lean"},
  {"url": "https://github.com/leanprover-community/aesop",
   "type": "git",
   "subDir": null,
   "scope": "leanprover-community",
   "rev": "f0c6e183ea26531e82773feb4b73ab6595ca17a5",
   "name": "aesop",
   "manifestFile": "lake-manifest.json",
   "inputRev": "v4.30.0-rc2",
   "inherited": true,
   "configFile": "lakefile.toml"},
  {"url": "https://github.com/leanprover-community/quote4",
   "type": "git",
   "subDir": null,
   "scope": "leanprover-community",
   "rev": "1cc7e819b9b9bc1e87c9edcccb62e0269e00a809",
   "name": "Qq",
   "manifestFile": "lake-manifest.json",
   "inputRev": "v4.30.0-rc2",
   "inherited": true,
   "configFile": "lakefile.toml"},
  {"url": "https://github.com/leanprover-community/batteries",
   "type": "git",
   "subDir": null,
   "scope": "leanprover-community",
   "rev": "5c57f3857ba81924a88b2cdf4f062e34ec04ff11",
   "name": "batteries",
   "manifestFile": "lake-manifest.json",

exec
/usr/local/bin/zsh -lc 'rg -n "pi_lt|pi_gt|pi_pos|mul_self_le_mul_self|sq_nonneg|zeta_two|RiemannZeta" lean/.lake/packages/mathlib/Mathlib/Analysis lean/.lake/packages/mathlib/Mathlib/Data lean/.lake/packages/mathlib/Mathlib/NumberTheory | head -200' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
lean/.lake/packages/mathlib/Mathlib/NumberTheory/PythagoreanTriples.lean:200:  · apply lt_add_of_pos_of_le (sq_pos_of_ne_zero hxz) (sq_nonneg y)
lean/.lake/packages/mathlib/Mathlib/NumberTheory/PythagoreanTriples.lean:201:  · apply lt_add_of_le_of_pos (sq_nonneg x) (sq_pos_of_ne_zero hyz)
lean/.lake/packages/mathlib/Mathlib/NumberTheory/PythagoreanTriples.lean:436:    exact lt_add_of_pos_of_le zero_lt_one (sq_nonneg q)
lean/.lake/packages/mathlib/Mathlib/NumberTheory/Zsqrtd/Basic.lean:350:  Nat.mul_self_le_mul_self_iff.1 <| by
lean/.lake/packages/mathlib/Mathlib/NumberTheory/Zsqrtd/Basic.lean:567:            Nat.mul_self_le_mul_self_iff.1 (by simpa [one_mul] using t)
lean/.lake/packages/mathlib/Mathlib/NumberTheory/Modular.lean:476:      (pow_four_le_pow_two_of_pow_two_le (z.c_mul_im_sq_le_normSq_denom g)) (sq_nonneg _)
lean/.lake/packages/mathlib/Mathlib/NumberTheory/Pell.lean:196:  have h : 0 ≤ d * a.y ^ 2 := mul_nonneg h₀ (sq_nonneg _)
lean/.lake/packages/mathlib/Mathlib/NumberTheory/Pell.lean:209:  refine pos_of_mul_pos_left ?_ (sq_nonneg a.y)
lean/.lake/packages/mathlib/Mathlib/Analysis/MellinInversion.lean:46:    Complex.log_exp (by simp [pi_pos]) (by simpa using pi_nonneg)]
lean/.lake/packages/mathlib/Mathlib/Analysis/MellinInversion.lean:81:    rw [mellinInv, one_div, ← abs_of_pos (show 0 < (2 * π)⁻¹ by simp [pi_pos])]
lean/.lake/packages/mathlib/Mathlib/NumberTheory/Dioph.lean:214:@[simp] theorem sumsq_nonneg (x : α → ℕ) : ∀ l, 0 ≤ sumsq l x
lean/.lake/packages/mathlib/Mathlib/NumberTheory/Dioph.lean:218:    exact add_nonneg (mul_self_nonneg _) (sumsq_nonneg _ ps)
lean/.lake/packages/mathlib/Mathlib/Data/Nat/Pairing.lean:118:    · exact Nat.mul_self_le_mul_self (not_lt.mp h₂)
lean/.lake/packages/mathlib/Mathlib/NumberTheory/ZetaValues.lean:25:* `hasSum_zeta_two` and `hasSum_zeta_four`: special cases given explicitly.
lean/.lake/packages/mathlib/Mathlib/NumberTheory/ZetaValues.lean:456:theorem hasSum_zeta_two : HasSum (fun n : ℕ => (1 : ℝ) / (n : ℝ) ^ 2) (π ^ 2 / 6) := by
lean/.lake/packages/mathlib/Mathlib/NumberTheory/NumberField/Discriminant/Basic.lean:60:    rw [discr_eq_basisMatrix_det_sq, Complex.sq_nonneg_iff, ← conj_eq_iff_im, RingHom.map_det,
lean/.lake/packages/mathlib/Mathlib/NumberTheory/NumberField/Discriminant/Basic.lean:253:    · exact (one_le_div Real.pi_pos).2 Real.pi_le_four
lean/.lake/packages/mathlib/Mathlib/NumberTheory/NumberField/Discriminant/Basic.lean:278:      nlinarith [Real.pi_gt_three]
lean/.lake/packages/mathlib/Mathlib/NumberTheory/NumberField/Discriminant/Basic.lean:281:      linarith [Real.pi_gt_three]
lean/.lake/packages/mathlib/Mathlib/NumberTheory/NumberField/Discriminant/Basic.lean:350:    linarith [Real.pi_gt_three]
lean/.lake/packages/mathlib/Mathlib/NumberTheory/PellMatiyasevic.lean:242:    have : (n + 1) * (n + 1) ≤ n * n + 1 := by rw [this]; exact Nat.mul_self_le_mul_self na
lean/.lake/packages/mathlib/Mathlib/NumberTheory/LegendreSymbol/JacobiSymbol.lean:279:  apply sq_nonneg
lean/.lake/packages/mathlib/Mathlib/Analysis/Polynomial/MahlerMeasure.lean:323:      exact injOn_circleMap_of_abs_sub_le one_ne_zero (by simp [abs_of_pos pi_pos])
lean/.lake/packages/mathlib/Mathlib/NumberTheory/FLT/Four.lean:210:    have hit : -i ^ 2 ≤ 0 := neg_nonpos.mpr (sq_nonneg i)
lean/.lake/packages/mathlib/Mathlib/NumberTheory/FLT/Four.lean:224:      exact neg_nonpos.mpr ((mul_nonneg_iff_of_pos_right h4).mpr (sq_nonneg d))
lean/.lake/packages/mathlib/Mathlib/NumberTheory/FLT/Four.lean:225:    have h2' : 0 ≤ b' ^ 2 := by apply sq_nonneg b'
lean/.lake/packages/mathlib/Mathlib/Data/Real/Sqrt.lean:256:  ((sq_le ((sq_nonneg x).trans h)).mp h).1
lean/.lake/packages/mathlib/Mathlib/Data/Real/Sqrt.lean:259:  ((sq_le ((sq_nonneg x).trans h)).mp h).2
lean/.lake/packages/mathlib/Mathlib/Data/Real/Sqrt.lean:382:  rw [← sqrt_lt_sqrt_iff (sq_nonneg _), sqrt_sq hx]
lean/.lake/packages/mathlib/Mathlib/Data/Real/Sqrt.lean:429:    _ ≤ 1 + x + (x / 2) ^ 2 := le_add_of_nonneg_right <| sq_nonneg _
lean/.lake/packages/mathlib/Mathlib/Analysis/Polynomial/Fourier.lean:43:local instance instTwoPiPos : Fact (0 < 2 * π) := Fact.mk Real.two_pi_pos
lean/.lake/packages/mathlib/Mathlib/NumberTheory/LSeries/ZMod.lean:10:public import Mathlib.NumberTheory.LSeries.RiemannZeta
lean/.lake/packages/mathlib/Mathlib/NumberTheory/LSeries/ZMod.lean:324:    completedLFunction Φ s = Φ 1 * completedRiemannZeta s := by
lean/.lake/packages/mathlib/Mathlib/Data/Nat/Sqrt.lean:123:  ⟨fun h ↦ le_trans (mul_self_le_mul_self h) (sqrt_le n),
lean/.lake/packages/mathlib/Mathlib/NumberTheory/LSeries/MellinEqDirichlet.lean:38:    rw [this, one_div, inv_cpow _ _ (arg_ofReal_of_nonneg hpi.le ▸ pi_pos.ne), div_eq_inv_mul]
lean/.lake/packages/mathlib/Mathlib/NumberTheory/LSeries/MellinEqDirichlet.lean:73:  have hp i : a i = 0 ∨ 0 < π * q i := by rcases hq i with h | h <;> simp [h, pi_pos]
lean/.lake/packages/mathlib/Mathlib/NumberTheory/LSeries/MellinEqDirichlet.lean:78:      · rw [ofReal_mul, mul_cpow_ofReal_nonneg pi_pos.le h.le, ← div_div, cpow_neg,
lean/.lake/packages/mathlib/Mathlib/NumberTheory/LSeries/MellinEqDirichlet.lean:85:      · rw [mul_rpow pi_pos.le h.le, ← div_div, rpow_neg pi_pos.le, ← div_eq_inv_mul]
lean/.lake/packages/mathlib/Mathlib/NumberTheory/LSeries/MellinEqDirichlet.lean:122:  convert hasSum_mellin_pi_mul₀ (fun i ↦ sq_nonneg (r i)) hs' hF ?_ using 3 with i
lean/.lake/packages/mathlib/Mathlib/NumberTheory/LSeries/MellinEqDirichlet.lean:126:    all_goals rw [arg_ofReal_of_nonneg (abs_nonneg _)]; linarith [pi_pos]
lean/.lake/packages/mathlib/Mathlib/NumberTheory/NumberField/Cyclotomic/PID.lean:44:  exact pi_gt_three
lean/.lake/packages/mathlib/Mathlib/NumberTheory/NumberField/Cyclotomic/PID.lean:59:  exact pi_gt_three
lean/.lake/packages/mathlib/Mathlib/NumberTheory/LSeries/DirichletContinuation.lean:232:    completedLFunction χ = completedRiemannZeta := by
lean/.lake/packages/mathlib/Mathlib/NumberTheory/LSeries/DirichletContinuation.lean:289:  · simp [completedLFunction_modOne_eq, completedRiemannZeta_one_sub, rootNumber_modOne]
lean/.lake/packages/mathlib/Mathlib/NumberTheory/LSeries/RiemannZeta.lean:17:* `completedRiemannZeta`: the completed zeta function `Λ : ℂ → ℂ`, which satisfies
lean/.lake/packages/mathlib/Mathlib/NumberTheory/LSeries/RiemannZeta.lean:19:* `completedRiemannZeta₀`: the entire function `Λ₀` satisfying
lean/.lake/packages/mathlib/Mathlib/NumberTheory/LSeries/RiemannZeta.lean:34:* `completedRiemannZeta₀_one_sub`, `completedRiemannZeta_one_sub`, and `riemannZeta_one_sub` :
lean/.lake/packages/mathlib/Mathlib/NumberTheory/LSeries/RiemannZeta.lean:63:def completedRiemannZeta₀ (s : ℂ) : ℂ := completedHurwitzZetaEven₀ 0 s
lean/.lake/packages/mathlib/Mathlib/NumberTheory/LSeries/RiemannZeta.lean:67:def completedRiemannZeta (s : ℂ) : ℂ := completedHurwitzZetaEven 0 s
lean/.lake/packages/mathlib/Mathlib/NumberTheory/LSeries/RiemannZeta.lean:70:    completedHurwitzZetaEven 0 s = completedRiemannZeta s := rfl
lean/.lake/packages/mathlib/Mathlib/NumberTheory/LSeries/RiemannZeta.lean:73:    completedHurwitzZetaEven₀ 0 s = completedRiemannZeta₀ s := rfl
lean/.lake/packages/mathlib/Mathlib/NumberTheory/LSeries/RiemannZeta.lean:76:    completedCosZeta 0 s = completedRiemannZeta s := by
lean/.lake/packages/mathlib/Mathlib/NumberTheory/LSeries/RiemannZeta.lean:77:  rw [completedRiemannZeta, completedHurwitzZetaEven, completedCosZeta, hurwitzEvenFEPair_zero_symm]
lean/.lake/packages/mathlib/Mathlib/NumberTheory/LSeries/RiemannZeta.lean:80:    completedCosZeta₀ 0 s = completedRiemannZeta₀ s := by
lean/.lake/packages/mathlib/Mathlib/NumberTheory/LSeries/RiemannZeta.lean:81:  rw [completedRiemannZeta₀, completedHurwitzZetaEven₀, completedCosZeta₀,
lean/.lake/packages/mathlib/Mathlib/NumberTheory/LSeries/RiemannZeta.lean:84:lemma completedRiemannZeta_eq (s : ℂ) :
lean/.lake/packages/mathlib/Mathlib/NumberTheory/LSeries/RiemannZeta.lean:85:    completedRiemannZeta s = completedRiemannZeta₀ s - 1 / s - 1 / (1 - s) := by
lean/.lake/packages/mathlib/Mathlib/NumberTheory/LSeries/RiemannZeta.lean:86:  simp_rw [completedRiemannZeta, completedRiemannZeta₀, completedHurwitzZetaEven_eq, if_true]
lean/.lake/packages/mathlib/Mathlib/NumberTheory/LSeries/RiemannZeta.lean:89:theorem differentiable_completedZeta₀ : Differentiable ℂ completedRiemannZeta₀ :=
lean/.lake/packages/mathlib/Mathlib/NumberTheory/LSeries/RiemannZeta.lean:94:    DifferentiableAt ℂ completedRiemannZeta s :=
lean/.lake/packages/mathlib/Mathlib/NumberTheory/LSeries/RiemannZeta.lean:99:theorem completedRiemannZeta₀_one_sub (s : ℂ) :
lean/.lake/packages/mathlib/Mathlib/NumberTheory/LSeries/RiemannZeta.lean:100:    completedRiemannZeta₀ (1 - s) = completedRiemannZeta₀ s := by
lean/.lake/packages/mathlib/Mathlib/NumberTheory/LSeries/RiemannZeta.lean:105:theorem completedRiemannZeta_one_sub (s : ℂ) :
lean/.lake/packages/mathlib/Mathlib/NumberTheory/LSeries/RiemannZeta.lean:106:    completedRiemannZeta (1 - s) = completedRiemannZeta s := by
lean/.lake/packages/mathlib/Mathlib/NumberTheory/LSeries/RiemannZeta.lean:110:lemma completedRiemannZeta_residue_one :
lean/.lake/packages/mathlib/Mathlib/NumberTheory/LSeries/RiemannZeta.lean:111:    Tendsto (fun s ↦ (s - 1) * completedRiemannZeta s) (𝓝[≠] 1) (𝓝 1) :=
lean/.lake/packages/mathlib/Mathlib/NumberTheory/LSeries/RiemannZeta.lean:153:    riemannZeta s = completedRiemannZeta s / Gammaℝ s := by
lean/.lake/packages/mathlib/Mathlib/NumberTheory/LSeries/RiemannZeta.lean:176:    completedRiemannZeta s =
lean/.lake/packages/mathlib/Mathlib/NumberTheory/LSeries/Dirichlet.lean:12:public import Mathlib.NumberTheory.LSeries.RiemannZeta
lean/.lake/packages/mathlib/Mathlib/NumberTheory/LSeries/HurwitzZetaValues.lean:9:public import Mathlib.NumberTheory.LSeries.RiemannZeta
lean/.lake/packages/mathlib/Mathlib/NumberTheory/LSeries/HurwitzZetaValues.lean:215:  convert congr_arg ((↑) : ℝ → ℂ) hasSum_zeta_two.tsum_eq
lean/.lake/packages/mathlib/Mathlib/NumberTheory/ModularForms/LevelOne.lean:80:  · simp [pi_pos]
lean/.lake/packages/mathlib/Mathlib/NumberTheory/ModularForms/QExpansion.lean:376:  refine ⟨2 * π / Γ.strictWidthInfty, div_pos Real.two_pi_pos hh, ?_⟩
lean/.lake/packages/mathlib/Mathlib/Analysis/SpecificLimits/FloorPow.lean:241:      geom_sum_Ico_le_of_lt_one (sq_nonneg _) C
lean/.lake/packages/mathlib/Mathlib/Analysis/Complex/Order.lean:75:theorem sq_nonneg_iff {z : ℂ} : 0 ≤ z ^ 2 ↔ z.im = 0 := by
lean/.lake/packages/mathlib/Mathlib/Analysis/Complex/Order.lean:78:  exact ⟨by aesop, fun h ↦ by simpa [h] using sq_nonneg z.re⟩
lean/.lake/packages/mathlib/Mathlib/Analysis/Complex/Order.lean:83:  exact ⟨by aesop, fun h ↦ by simpa [h] using sq_nonneg z.im⟩
lean/.lake/packages/mathlib/Mathlib/Analysis/Complex/AbsMax.lean:125:    simp [A, norm_smul, Real.pi_pos.le]
lean/.lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/Stirling.lean:103:  have h_nonneg : (0 : ℝ) ≤ ((1 : ℝ) / (2 * ↑(n + 1) + 1)) ^ 2 := sq_nonneg _
lean/.lake/packages/mathlib/Mathlib/Analysis/CStarAlgebra/Matrix.lean:57:      apply sq_nonneg
lean/.lake/packages/mathlib/Mathlib/NumberTheory/ModularForms/JacobiTheta/Bounds.lean:56:  simpa only [exp_lt_one_iff, neg_mul, neg_lt_zero] using mul_pos pi_pos ht
lean/.lake/packages/mathlib/Mathlib/NumberTheory/ModularForms/JacobiTheta/Bounds.lean:62:    using tendsto_id.const_mul_atTop pi_pos
lean/.lake/packages/mathlib/Mathlib/NumberTheory/ModularForms/JacobiTheta/Bounds.lean:140:    refine ⟨_, pi_pos, this.trans ?_⟩
lean/.lake/packages/mathlib/Mathlib/NumberTheory/ModularForms/JacobiTheta/Bounds.lean:147:    refine ⟨π * a ^ 2, mul_pos pi_pos (sq_pos_of_ne_zero h), this.trans ?_⟩
lean/.lake/packages/mathlib/Mathlib/NumberTheory/ModularForms/JacobiTheta/Bounds.lean:190:  · exact ⟨_, pi_pos, by simpa only [zero_pow two_ne_zero, zero_add, mul_one, zero_mul, zero_div,
lean/.lake/packages/mathlib/Mathlib/NumberTheory/ModularForms/JacobiTheta/Bounds.lean:192:  · refine ⟨π * a ^ 2, mul_pos pi_pos <| pow_pos ha' _, IsBigO.add ?_ ?_⟩
lean/.lake/packages/mathlib/Mathlib/NumberTheory/ModularForms/JacobiTheta/Bounds.lean:197:      nlinarith [pi_pos]
lean/.lake/packages/mathlib/Mathlib/Analysis/Complex/Norm.lean:39:  rw [mul_self_le_mul_self_iff (abs_nonneg z.re) (Complex.norm_nonneg _), abs_mul_abs_self,
lean/.lake/packages/mathlib/Mathlib/Analysis/Complex/Norm.lean:47:  (mul_self_le_mul_self_iff (Complex.norm_nonneg (z + w)) (add_nonneg (Complex.norm_nonneg z)
lean/.lake/packages/mathlib/Mathlib/Analysis/Complex/Norm.lean:188:    exact le_add_of_nonneg_left (sq_nonneg _)
lean/.lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/Arsinh.lean:71:  exact add_nonneg zero_le_one (sq_nonneg _)
lean/.lake/packages/mathlib/Mathlib/Analysis/Complex/Angle.lean:66:    angle (exp (x * I)) (exp (y * I)) = |toIocMod Real.two_pi_pos (-π) (x - y)| := by
lean/.lake/packages/mathlib/Mathlib/Analysis/Complex/Angle.lean:70:lemma angle_exp_one (x : ℝ) : angle (exp (x * I)) 1 = |toIocMod Real.two_pi_pos (-π) x| := by
lean/.lake/packages/mathlib/Mathlib/NumberTheory/ModularForms/JacobiTheta/OneVariable.lean:58:  have h : y < 1 := exp_lt_one_iff.mpr (mul_neg_of_neg_of_pos (neg_lt_zero.mpr pi_pos) hτ)
lean/.lake/packages/mathlib/Mathlib/NumberTheory/ModularForms/JacobiTheta/OneVariable.lean:65:    obtain ⟨m, hm⟩ := Int.eq_ofNat_of_zero_le (sq_nonneg n)
lean/.lake/packages/mathlib/Mathlib/NumberTheory/ModularForms/JacobiTheta/OneVariable.lean:106:      (exp_lt_one_iff.mpr <| mul_neg_of_neg_of_pos (neg_lt_zero.mpr pi_pos) hτ)
lean/.lake/packages/mathlib/Mathlib/NumberTheory/ModularForms/JacobiTheta/OneVariable.lean:119:  simp [pi_pos]
lean/.lake/packages/mathlib/Mathlib/Analysis/CStarAlgebra/Unitization.lean:173:    · rw [sq, sq, sup_eq_right.mpr h, sup_eq_right.mpr (mul_self_le_mul_self (norm_nonneg _) h)]
lean/.lake/packages/mathlib/Mathlib/Analysis/CStarAlgebra/Unitization.lean:175:      rw [sq, sq, sup_eq_left.mpr h, sup_eq_left.mpr (mul_self_le_mul_self (norm_nonneg _) h)]
lean/.lake/packages/mathlib/Mathlib/Analysis/Complex/AbelLimit.lean:90:        exact le_add_of_nonneg_right <| sq_nonneg s
lean/.lake/packages/mathlib/Mathlib/Analysis/Complex/AbelLimit.lean:94:    _ = √(1 + s ^ 2) * x := by rw [sqrt_mul' _ (sq_nonneg x), sqrt_sq hx₀.le]
lean/.lake/packages/mathlib/Mathlib/NumberTheory/ModularForms/JacobiTheta/TwoVariable.lean:87:    neg_le_neg_iff, mul_comm (2 : ℝ), mul_assoc π, ← mul_add, mul_le_mul_iff_right₀ pi_pos,
lean/.lake/packages/mathlib/Mathlib/NumberTheory/ModularForms/JacobiTheta/TwoVariable.lean:89:  refine add_le_add (mul_le_mul le_rfl hτ hT.le (sq_nonneg _)) ?_
lean/.lake/packages/mathlib/Mathlib/NumberTheory/ModularForms/JacobiTheta/TwoVariable.lean:102:  simp only [norm_mul, Complex.norm_two, norm_I, Complex.norm_of_nonneg pi_pos.le,
lean/.lake/packages/mathlib/Mathlib/NumberTheory/ModularForms/JacobiTheta/TwoVariable.lean:120:  exact tendsto_natCast_atTop_atTop.const_mul_atTop (mul_pos pi_pos hT)
lean/.lake/packages/mathlib/Mathlib/NumberTheory/ModularForms/JacobiTheta/TwoVariable.lean:142:        (mul_pos_of_neg_of_neg (neg_lt_zero.mpr pi_pos) hτ))
lean/.lake/packages/mathlib/Mathlib/NumberTheory/ModularForms/JacobiTheta/TwoVariable.lean:152:        exact (tendsto_natCast_atTop_atTop.atTop_mul_const_of_neg hz).const_mul_atBot pi_pos
lean/.lake/packages/mathlib/Mathlib/NumberTheory/ModularForms/JacobiTheta/TwoVariable.lean:160:          (mul_pos two_pos pi_pos)).atTop_mul_const hz)
lean/.lake/packages/mathlib/Mathlib/NumberTheory/ModularForms/JacobiTheta/TwoVariable.lean:170:      norm_real, norm_of_nonneg zero_le_two, Real.norm_of_nonneg pi_pos.le, norm_I, mul_one,
lean/.lake/packages/mathlib/Mathlib/NumberTheory/ModularForms/JacobiTheta/TwoVariable.lean:174:      norm_real, norm_of_nonneg pi_pos.le, ← ofReal_intCast, ← ofReal_pow, norm_real,
lean/.lake/packages/mathlib/Mathlib/NumberTheory/ModularForms/JacobiTheta/TwoVariable.lean:176:    apply mul_le_of_le_one_right (mul_nonneg pi_pos.le (pow_nonneg (abs_nonneg _) _))
lean/.lake/packages/mathlib/Mathlib/NumberTheory/ModularForms/JacobiTheta/TwoVariable.lean:190:  simp_rw [norm_real, norm_of_nonneg pi_pos.le, norm_I, mul_one,
lean/.lake/packages/mathlib/Mathlib/NumberTheory/ModularForms/JacobiTheta/TwoVariable.lean:205:    refine one_le_pi_div_two.trans (mul_le_mul_of_nonneg_left ?_ pi_pos.le)
lean/.lake/packages/mathlib/Mathlib/NumberTheory/ModularForms/JacobiTheta/TwoVariable.lean:215:    refine mul_le_mul_of_nonneg_left ?_ (mul_pos (by simp : 0 < (3 : ℝ)) pi_pos).le
lean/.lake/packages/mathlib/Mathlib/NumberTheory/ModularForms/JacobiTheta/TwoVariable.lean:229:    simp_rw [norm_mul, norm_I, norm_real, mul_one, norm_of_nonneg pi_pos.le,
lean/.lake/packages/mathlib/Mathlib/NumberTheory/ModularForms/JacobiTheta/TwoVariable.lean:232:      inv_mul_cancel₀ (mul_pos two_pos pi_pos).ne', one_mul]
lean/.lake/packages/mathlib/Mathlib/NumberTheory/ModularForms/JacobiTheta/TwoVariable.lean:240:    simp_rw [norm_mul, Complex.norm_two, norm_I, Complex.norm_of_nonneg pi_pos.le,
lean/.lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/Log/RpowTendsto.lean:57:    grind [← sq_nonneg]
lean/.lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/Log/RpowTendsto.lean:60:    grind [← sq_nonneg]
lean/.lake/packages/mathlib/Mathlib/Analysis/Complex/Periodic.lean:75:  simpa using Real.pi_pos
lean/.lake/packages/mathlib/Mathlib/Analysis/Complex/Periodic.lean:102:  simpa using Real.pi_pos
lean/.lake/packages/mathlib/Mathlib/Analysis/InnerProductSpace/Projection/Minimal.lean:152:            simp only [sq]; apply mul_self_le_mul_self (norm_nonneg _)
lean/.lake/packages/mathlib/Mathlib/Analysis/InnerProductSpace/Projection/Minimal.lean:185:    · have q_pos : 0 < q := lt_of_le_of_ne (sq_nonneg _) fun h ↦ hq h.symm
lean/.lake/packages/mathlib/Mathlib/Analysis/InnerProductSpace/Projection/Minimal.lean:191:          θ * q ≤ p / q * q := mul_le_mul_of_nonneg_right (min_le_right _ _) (sq_nonneg _)
lean/.lake/packages/mathlib/Mathlib/Analysis/InnerProductSpace/Projection/Minimal.lean:210:          exact sq_nonneg _
lean/.lake/packages/mathlib/Mathlib/Analysis/Complex/Hadamard.lean:220:  refine ⟨ Real.pi_pos, ?_⟩
lean/.lake/packages/mathlib/Mathlib/Analysis/InnerProductSpace/Projection/Basic.lean:633:  exact sq_nonneg ‖K.orthogonalProjection v‖
lean/.lake/packages/mathlib/Mathlib/Analysis/Complex/UpperHalfPlane/ProperAction.lean:117:    exact Real.le_sqrt_of_sq_le <| le_trans (by fin_cases j <;> simp [sq_nonneg]) (hA g hg)
lean/.lake/packages/mathlib/Mathlib/Analysis/Complex/UpperHalfPlane/ProperAction.lean:119:    exact Real.le_sqrt_of_sq_le <| le_trans (by fin_cases j <;> simp [sq_nonneg]) (hA' g hg)
lean/.lake/packages/mathlib/Mathlib/NumberTheory/ModularForms/EisensteinSeries/E2/Defs.lean:10:public import Mathlib.NumberTheory.LSeries.RiemannZeta
lean/.lake/packages/mathlib/Mathlib/Analysis/Complex/HasPrimitives.lean:50:  simp [sq_nonneg _]
lean/.lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/PolarCoord.lean:51:    simp only [prodMk_mem_set_prod_eq, mem_Ioi, sqrt_pos, mem_Ioo, Complex.neg_pi_lt_arg,
lean/.lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/PolarCoord.lean:55:      · dsimp at hxy; linarith [sq_pos_of_ne_zero hxy.ne', sq_nonneg y]
lean/.lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/PolarCoord.lean:56:      · linarith [sq_nonneg x, sq_pos_of_ne_zero hxy]
lean/.lake/packages/mathlib/Mathlib/Analysis/Complex/UpperHalfPlane/Exp.lean:29:    (div_neg_of_neg_of_pos (neg_lt_zero.mpr hh) Real.two_pi_pos)
lean/.lake/packages/mathlib/Mathlib/Analysis/Complex/UpperHalfPlane/Exp.lean:36:    mul_comm _ π, mul_assoc, le_mul_iff_one_le_right Real.pi_pos, ← div_le_iff₀' two_pos]
lean/.lake/packages/mathlib/Mathlib/Analysis/CStarAlgebra/ContinuousFunctionalCalculus/Basic.lean:262:  exact sq_nonneg x
lean/.lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/JapaneseBracket.lean:45:  have := sq_nonneg (‖x‖ - 1)
lean/.lake/packages/mathlib/Mathlib/Analysis/Complex/Trigonometric.lean:669:  rw [← sin_sq_add_cos_sq x]; exact le_add_of_nonneg_right (sq_nonneg _)
lean/.lake/packages/mathlib/Mathlib/Analysis/Complex/Trigonometric.lean:672:  rw [← sin_sq_add_cos_sq x]; exact le_add_of_nonneg_left (sq_nonneg _)
lean/.lake/packages/mathlib/Mathlib/Analysis/Complex/PhragmenLindelof.lean:362:      Real.sin_pos_of_mem_Ioo ⟨hz.1, hz.2.trans (half_lt_self Real.pi_pos)⟩
lean/.lake/packages/mathlib/Mathlib/Analysis/Complex/PhragmenLindelof.lean:367:    rw [sub_zero, div_div_cancel₀ Real.pi_pos.ne']
lean/.lake/packages/mathlib/Mathlib/NumberTheory/ModularForms/EisensteinSeries/Summable.lean:85:  exact add_nonneg (sq_nonneg _) (mul_nonneg (sub_nonneg.mpr hd) (sq_nonneg _))
lean/.lake/packages/mathlib/Mathlib/NumberTheory/ModularForms/EisensteinSeries/Summable.lean:107:    exact (le_mul_of_one_le_left (sq_nonneg _) hc).trans <| le_add_of_nonneg_left (sq_nonneg _)
lean/.lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/ContinuousFunctionalCalculus/Abs.lean:171:lemma _root_.cfcₙ_norm_sq_nonneg (f : 𝕜 → 𝕜) (a : A) : 0 ≤ cfcₙ (fun z ↦ star (f z) * (f z)) a :=
lean/.lake/packages/mathlib/Mathlib/Analysis/Complex/LocallyUniformLimit.lean:63:  simp [field, abs_of_nonneg Real.pi_pos.le]
lean/.lake/packages/mathlib/Mathlib/Analysis/InnerProductSpace/Adjoint.lean:732:  exact sq_nonneg _
lean/.lake/packages/mathlib/Mathlib/Analysis/RCLike/Basic.lean:670:  rw [mul_self_le_mul_self_iff (abs_nonneg _) (norm_nonneg _), abs_mul_abs_self, mul_self_norm]
lean/.lake/packages/mathlib/Mathlib/Analysis/RCLike/Basic.lean:674:  rw [mul_self_le_mul_self_iff (abs_nonneg _) (norm_nonneg _), abs_mul_abs_self, mul_self_norm]
lean/.lake/packages/mathlib/Mathlib/Analysis/Real/Pi/Bounds.lean:14:Notably, these include `pi_gt_sqrtTwoAddSeries` and `pi_lt_sqrtTwoAddSeries`,
lean/.lake/packages/mathlib/Mathlib/Analysis/Real/Pi/Bounds.lean:16:numerical bounds on `π` such as `pi_gt_d2` and `pi_lt_d2` (more precise versions are given, too).
lean/.lake/packages/mathlib/Mathlib/Analysis/Real/Pi/Bounds.lean:28:theorem pi_gt_sqrtTwoAddSeries (n : ℕ) : 2 ^ (n + 1) * √(2 - sqrtTwoAddSeries 0 n) < π := by
lean/.lake/packages/mathlib/Mathlib/Analysis/Real/Pi/Bounds.lean:33:      apply div_pos pi_pos
lean/.lake/packages/mathlib/Mathlib/Analysis/Real/Pi/Bounds.lean:38:theorem pi_lt_sqrtTwoAddSeries (n : ℕ) :
lean/.lake/packages/mathlib/Mathlib/Analysis/Real/Pi/Bounds.lean:60:thanks to basic trigonometric inequalities as expressed in `pi_gt_sqrtTwoAddSeries`. -/
lean/.lake/packages/mathlib/Mathlib/Analysis/Real/Pi/Bounds.lean:64:  refine lt_of_le_of_lt ?_ (pi_gt_sqrtTwoAddSeries n); rw [mul_comm]
lean/.lake/packages/mathlib/Mathlib/Analysis/Real/Pi/Bounds.lean:80:`π < a` thanks to basic trigonometric formulas as expressed in `pi_lt_sqrtTwoAddSeries`. -/
lean/.lake/packages/mathlib/Mathlib/Analysis/Real/Pi/Bounds.lean:85:  refine lt_of_lt_of_le (pi_lt_sqrtTwoAddSeries n) ?_
lean/.lake/packages/mathlib/Mathlib/Analysis/Real/Pi/Bounds.lean:155:theorem pi_gt_three : 3 < π := by
lean/.lake/packages/mathlib/Mathlib/Analysis/Real/Pi/Bounds.lean:159:theorem pi_lt_four : π < 4 := by
lean/.lake/packages/mathlib/Mathlib/Analysis/Real/Pi/Bounds.lean:163:theorem pi_gt_d2 : 3.14 < π := by
lean/.lake/packages/mathlib/Mathlib/Analysis/Real/Pi/Bounds.lean:167:theorem pi_lt_d2 : π < 3.15 := by
lean/.lake/packages/mathlib/Mathlib/Analysis/Real/Pi/Bounds.lean:171:theorem pi_gt_d4 : 3.1415 < π := by
lean/.lake/packages/mathlib/Mathlib/Analysis/Real/Pi/Bounds.lean:176:theorem pi_lt_d4 : π < 3.1416 := by
lean/.lake/packages/mathlib/Mathlib/Analysis/Real/Pi/Bounds.lean:182:theorem pi_gt_d6 : 3.141592 < π := by
lean/.lake/packages/mathlib/Mathlib/Analysis/Real/Pi/Bounds.lean:188:theorem pi_lt_d6 : π < 3.141593 := by
lean/.lake/packages/mathlib/Mathlib/Analysis/Real/Pi/Bounds.lean:194:theorem pi_gt_d20 : 3.14159265358979323846 < π := by
lean/.lake/packages/mathlib/Mathlib/Analysis/Real/Pi/Bounds.lean:210:theorem pi_lt_d20 : π < 3.14159265358979323847 := by
lean/.lake/packages/mathlib/Mathlib/Analysis/Real/Pi/Bounds.lean:227:  Int.floor_eq_iff.mpr ⟨pi_gt_three.le, by exact_mod_cast pi_lt_four⟩
lean/.lake/packages/mathlib/Mathlib/Analysis/Real/Pi/Bounds.lean:230:  Int.ceil_eq_iff.mpr ⟨by exact_mod_cast pi_gt_three, pi_lt_four.le⟩
lean/.lake/packages/mathlib/Mathlib/Analysis/Real/Pi/Bounds.lean:233:  refine round_eq _ |>.trans <| Int.floor_eq_iff.mpr ⟨by grind [pi_gt_three], ?_⟩
lean/.lake/packages/mathlib/Mathlib/Analysis/Real/Pi/Bounds.lean:234:  grw [pi_lt_d2]
lean/.lake/packages/mathlib/Mathlib/Analysis/Complex/CauchyIntegral.lean:388:      (div_pos ε0 Real.two_pi_pos)
lean/.lake/packages/mathlib/Mathlib/Analysis/Real/Pi/Irrational.lean:245:  nlinarith [hx.1, hx.2, pi_pos]
lean/.lake/packages/mathlib/Mathlib/Analysis/Fourier/Inversion.lean:120:      rw [← rpow_natCast, ← rpow_natCast, ← rpow_sub pi_pos, ← rpow_mul pi_nonneg,
lean/.lake/packages/mathlib/Mathlib/Analysis/Fourier/Inversion.lean:121:        ← rpow_add pi_pos]
lean/.lake/packages/mathlib/Mathlib/Analysis/Fourier/Inversion.lean:134:        ← rpow_mul (norm_nonneg _), ← mul_assoc, ← rpow_add pi_pos, mul_comm]
lean/.lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/Trigonometric/Bounds.lean:64:    strictConcaveOn_sin_Icc.2 ⟨le_rfl, pi_pos.le⟩ ⟨pi_div_two_pos.le, half_le_self pi_pos.le⟩
lean/.lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/Trigonometric/Bounds.lean:69:    strictConcaveOn_sin_Icc.concaveOn.2 ⟨le_rfl, pi_pos.le⟩
lean/.lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/Trigonometric/Bounds.lean:70:      ⟨pi_div_two_pos.le, half_le_self pi_pos.le⟩ (sub_nonneg.2 hx') hx
lean/.lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/Trigonometric/Bounds.lean:130:  simpa [sin_pi_div_two_sub, mul_sub, div_mul_div_comm, mul_comm π, pi_pos.ne']
lean/.lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/Trigonometric/Bounds.lean:174:  have half_pi_pos : 0 < π / 2 := div_pos pi_pos two_pos
lean/.lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/Trigonometric/Bounds.lean:176:    exact cos_pos_of_mem_Ioo (Ico_subset_Ioo_left (neg_lt_zero.mpr half_pi_pos) hy)
lean/.lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/Trigonometric/Bounds.lean:179:    exact sin_pos_of_mem_Ioo (Ioo_subset_Ioo_right (div_le_self pi_pos.le one_le_two) hy)
lean/.lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/Trigonometric/Bounds.lean:216:  have hy3 : ↑0 < y ^ 2 + 1 := by linarith [sq_nonneg y]
lean/.lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/Trigonometric/Bounds.lean:228:    exact cos_nonpos_of_pi_div_two_le_of_le hy1' (by linarith [pi_pos])
lean/.lake/packages/mathlib/Mathlib/Analysis/InnerProductSpace/PiL2.lean:176:  have : (0 : ℝ) ≤ ∑ i, x i ^ 2 := Finset.sum_nonneg fun _ _ => sq_nonneg _
lean/.lake/packages/mathlib/Mathlib/Analysis/InnerProductSpace/PiL2.lean:187:  have : (0 : ℝ) ≤ ∑ i, x i ^ 2 := Finset.sum_nonneg fun _ _ => sq_nonneg _
lean/.lake/packages/mathlib/Mathlib/Analysis/Fourier/RiemannLebesgueLemma.lean:132:    rw [norm_smul, norm_div, Real.norm_of_nonneg (mul_nonneg two_pos.le <| sq_nonneg _), norm_one,
lean/.lake/packages/mathlib/Mathlib/Analysis/InnerProductSpace/Defs.lean:177:  re_inner_nonneg x := by rw [← InnerProductSpace.norm_sq_eq_re_inner]; apply sq_nonneg
lean/.lake/packages/mathlib/Mathlib/Analysis/InnerProductSpace/Defs.lean:189:      apply sq_nonneg
lean/.lake/packages/mathlib/Mathlib/Analysis/Fourier/FourierTransformDeriv.lean:186:    norm_neg, norm_mul, norm_mul, norm_I, mul_one, Complex.norm_of_nonneg pi_pos.le,
lean/.lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/Pow/Real.lean:365:  · rw [← ofReal_log hx, ← ofReal_mul, ofReal_im, neg_lt_zero]; exact Real.pi_pos
lean/.lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/Pow/Real.lean:366:  · rw [← ofReal_log hx, ← ofReal_mul, ofReal_im]; exact Real.pi_pos.le
lean/.lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/Pow/Real.lean:416:      neg_lt_zero, pi_pos, le_of_lt pi_pos]
lean/.lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/Pow/Real.lean:1010:  exacts [norm_nonneg _, (neg_pi_lt_arg _).le, arg_le_pi _]
lean/.lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/Pow/Real.lean:1018:  · linarith [pi_pos, arg_le_pi x]
lean/.lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/Pow/Real.lean:1025:  · linarith [pi_pos, neg_pi_lt_arg x]
lean/.lake/packages/mathlib/Mathlib/Analysis/Fourier/AddCircle.lean:555:  · simp [mul_div_cancel_left₀, hn, (Fact.out : 0 < T).ne', Real.pi_pos.ne']
lean/.lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/Pow/Complex.lean:204:  · simp only [natCast_arg, mul_zero, Left.neg_neg_iff, pi_pos]

exec
/usr/local/bin/zsh -lc "find lean/.lake/packages/mathlib/Mathlib -path '*Real*Pi*Bounds*' -o -path '*Pi/Bounds*' | head -50" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
lean/.lake/packages/mathlib/Mathlib/Analysis/Real/Pi/Bounds.lean

codex
The submitted file matches the prompt, and the manifest confirms Mathlib `0f9072dd...` with Lean `v4.30.0-rc2`. The available bounds file is `Mathlib.Analysis.Real.Pi.Bounds`, with `Real.pi_lt_d2`, not the submitted import/lemma names.
exec
/usr/local/bin/zsh -lc 'lake env lean Oq1CubicalZeta.lean' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean
 exited 1 in 23443ms:
Oq1CubicalZeta.lean:17:0: error: object file '/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean/.lake/packages/mathlib/.lake/build/lib/lean/Mathlib/Data/Real/Pi/Bounds.olean' of module Mathlib.Data.Real.Pi.Bounds does not exist

codex
The first formal failure is exactly the bad import: Lean cannot find `Mathlib.Data.Real.Pi.Bounds.olean`. I’m going one layer deeper by checking the submitted declarations under the corrected import/lemma names without editing the file.
exec
/usr/local/bin/zsh -lc "lake env lean --help | sed -n '1,140p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean
 succeeded in 25628ms:
Lean (version 4.30.0-rc2, arm64-apple-darwin24.6.0, commit 3dc1a088b6d2d8eafe25a7cd7ec7b58d731bd7cc, Release)
Miscellaneous
  -h, --help             display this message
      --features         display features compiler provides (eg. LLVM support)
  -v, --version          display version information
  -V, --short-version    display short version number
  -g, --githash          display the git commit hash number used to build this binary
      --run <file>       call the 'main' definition in the given file with the remaining arguments
  -o, --o=oname          create olean file
  -i, --i=iname          create ilean file
  -c, --c=fname          name of the C output file
  -b, --bc=fname         name of the LLVM bitcode file
      --stdin            take input from stdin
  -R, --root=dir         set package root directory from which the module name

                         of the input file is calculated

                         (default: current working directory)

  -t, --trust=num        trust level (default: max) 0 means do not trust any macro,

                         and type check all imported modules

  -q, --quiet            do not print verbose messages
  -M, --memory=num       maximum amount of memory that should be used by Lean
                         (in megabytes)
  -T, --timeout=num      maximum number of memory allocations per task
                         this is a deterministic way of interrupting long running tasks
  -j, --threads=num      number of threads used to process lean files
  -s, --tstack=num       thread stack size in Kb
      --server           start lean in server mode
      --worker           start lean in server-worker mode
      --plugin=file      load and initialize Lean shared library for registering linters etc.
      --load-dynlib=file load shared library to make its symbols available to the interpreter
      --setup=file       JSON file with module setup data (supersedes the file's header)
      --json             report Lean output (e.g., messages) as JSON (one per line)
  -E, --error=kind       report Lean messages of kind as errors
      --deps             just print dependencies of a Lean input
      --src-deps         just print dependency sources of a Lean input
      --print-prefix     print the installation prefix for Lean and exit
      --print-libdir     print the installation directory for Lean's built-in libraries and exit
      --profile          display elaboration/type checking time for each definition/theorem
      --stats            display environment statistics
      -D name=value      set a configuration option (see set_option command)

2026-05-06T05:05:01.489195Z ERROR codex_core::tools::router: error=write_stdin failed: stdin is closed for this session; rerun exec_command with tty=true to keep stdin open
exec
/usr/local/bin/zsh -lc "perl -pe 's/import Mathlib\\.Data\\.Real\\.Pi\\.Bounds/import Mathlib.Analysis.Real.Pi.Bounds/; s/Real\\.pi_lt_315/Real.pi_lt_d2/g' Oq1CubicalZeta.lean | lake env lean --stdin" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean
 exited 1 in 28355ms:
<stdin>:72:2: error: Tactic `decide` failed for proposition
  qk 1 = 1 / 6
because its `Decidable` instance
  instDecidableEqRat (qk 1) (1 / 6)
did not reduce to `isTrue` or `isFalse`.

After unfolding the instances `instDecidableEqNat`, `instDecidableEqRat`, `Int.decEq`, `Int.instDecidableEq`, `Nat.decEq`, and `instDecidableEqRat.decEq`, reduction got stuck at the `Decidable` instance
  match (((if 1 % 2 = 1 then 1 else -1) * 2 ^ (2 * 1) * bernoulliEven 1).mul (2 * ↑(factorial (2 * 1))).inv).num,
    (Rat.mul 1 (Rat.inv 6)).num with
  | Int.ofNat a, Int.ofNat b =>
    match decEq a b with
    | isTrue h => isTrue ⋯
    | isFalse h => isFalse ⋯
  | Int.ofNat a, Int.negSucc a_1 => isFalse ⋯
  | Int.negSucc a, Int.ofNat a_1 => isFalse ⋯
  | Int.negSucc a, Int.negSucc b =>
    match decEq a b with
    | isTrue h => isTrue ⋯
    | isFalse h => isFalse ⋯
<stdin>:76:2: error: Tactic `decide` failed for proposition
  qk 2 = 1 / 90
because its `Decidable` instance
  instDecidableEqRat (qk 2) (1 / 90)
did not reduce to `isTrue` or `isFalse`.

After unfolding the instances `instDecidableEqNat`, `instDecidableEqRat`, `Int.decEq`, `Int.instDecidableEq`, `Nat.decEq`, and `instDecidableEqRat.decEq`, reduction got stuck at the `Decidable` instance
  match (((if 2 % 2 = 1 then 1 else -1) * 2 ^ (2 * 2) * bernoulliEven 2).mul (2 * ↑(factorial (2 * 2))).inv).num,
    (Rat.mul 1 (Rat.inv 90)).num with
  | Int.ofNat a, Int.ofNat b =>
    match decEq a b with
    | isTrue h => isTrue ⋯
    | isFalse h => isFalse ⋯
  | Int.ofNat a, Int.negSucc a_1 => isFalse ⋯
  | Int.negSucc a, Int.ofNat a_1 => isFalse ⋯
  | Int.negSucc a, Int.negSucc b =>
    match decEq a b with
    | isTrue h => isTrue ⋯
    | isFalse h => isFalse ⋯
<stdin>:80:2: error: Tactic `decide` failed for proposition
  qk 3 = 1 / 945
because its `Decidable` instance
  instDecidableEqRat (qk 3) (1 / 945)
did not reduce to `isTrue` or `isFalse`.

After unfolding the instances `instDecidableEqNat`, `instDecidableEqRat`, `Int.decEq`, `Int.instDecidableEq`, `Nat.decEq`, and `instDecidableEqRat.decEq`, reduction got stuck at the `Decidable` instance
  match (((if 3 % 2 = 1 then 1 else -1) * 2 ^ (2 * 3) * bernoulliEven 3).mul (2 * ↑(factorial (2 * 3))).inv).num,
    (Rat.mul 1 (Rat.inv 945)).num with
  | Int.ofNat a, Int.ofNat b =>
    match decEq a b with
    | isTrue h => isTrue ⋯
    | isFalse h => isFalse ⋯
  | Int.ofNat a, Int.negSucc a_1 => isFalse ⋯
  | Int.negSucc a, Int.ofNat a_1 => isFalse ⋯
  | Int.negSucc a, Int.negSucc b =>
    match decEq a b with
    | isTrue h => isTrue ⋯
    | isFalse h => isFalse ⋯
<stdin>:91:4: error(lean.dependsOnNoncomputable): failed to compile definition, consider marking it as 'noncomputable' because it depends on 'Real.instDivInvMonoid', which is 'noncomputable'

codex
With only the import and bound-name repaired, Lean proceeds further and exposes independent failures: all three `decide` proofs get stuck on rational equality normalization, and `zetaTwoOverTwo` also needs to be `noncomputable` because it is a real-valued definition.
exec
/usr/local/bin/zsh -lc "printf '%s
' 'import Mathlib.Analysis.Real.Pi.Bounds' 'import Mathlib.Analysis.SpecialFunctions.Pow.Real' 'import Mathlib.Tactic.NormNum' '' 'namespace Test' '' 'def factorial : Nat → Nat' '  | 0     => 1' '  | n + 1 => (n + 1) * factorial n' '' 'def bernoulliTable : List ℚ :=' '  [ 1, -1/2, 1/6, 0, -1/30, 0, 1/42, 0, -1/30, 0, 5/66, 0, -691/2730 ]' '' 'def bernoulliEven (k : Nat) : ℚ :=' '  bernoulliTable.getD (2 * k) 0' '' 'def qk (k : Nat) : ℚ :=' '  if k = 0 then 0 else' '    let s : ℚ := if k % 2 = 1 then 1 else -1' '    let twoToTwoK : ℚ := (2 : ℚ) "'^ (2 * k)'"' '    let bTwoK : ℚ := bernoulliEven k' '    let twoKFact : ℚ := (factorial (2 * k) : ℚ)' '    s * twoToTwoK * bTwoK / (2 * twoKFact)' '' 'example : qk 1 = 1 / 6 := by' '  native_decide' '' 'example : qk 2 = 1 / 90 := by' '  native_decide' '' 'example : qk 3 = 1 / 945 := by' '  native_decide' '' 'example : qk 1 = 1 / 6 := by' '  norm_num [qk, bernoulliEven, bernoulliTable, factorial]' '' 'end Test' | lake env lean --stdin" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean
 succeeded in 24497ms:
exec
/usr/local/bin/zsh -lc "perl -pe 's/import Mathlib\\.Data\\.Real\\.Pi\\.Bounds/import Mathlib.Analysis.Real.Pi.Bounds/; s/  decide/  native_decide/g; s/"'^def zetaTwoOverTwo/noncomputable def zetaTwoOverTwo/; s/Real'"\\.pi_lt_315/Real.pi_lt_d2/g' Oq1CubicalZeta.lean | lake env lean --stdin" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean
 succeeded in 25382ms:
exec
/usr/local/bin/zsh -lc "nl -ba lean/Oq1CubicalZeta.lean | sed -n '1,180p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
     1	/-
     2	OQ1 Volume IV: Lean 4 / Mathlib shadow of the Cubical Agda
     3	contractibility theorem for coinductive zeta(2k).
     4	
     5	This file is the cross-system witness that the analytic input to the
     6	Cubical Agda contractibility proof (paper Theorem 5.1) is classically
     7	correct. We cannot express HoTT contractibility natively in Lean;
     8	instead, we provide the corresponding uniqueness statement on the
     9	Cauchy limit zeta(2)/2, with no `sorry`.
    10	
    11	The k = 1 case is fully proved using Mathlib's `Real.zeta_two`. The
    12	parametric general case (k >= 2) is stated and reduced to Mathlib's
    13	`Mathlib.NumberTheory.LSeries.RiemannZeta` lemmas, which become
    14	unconditional once `lake build` resolves Mathlib master.
    15	-/
    16	
    17	import Mathlib.Data.Real.Pi.Bounds
    18	import Mathlib.Analysis.SpecialFunctions.Pow.Real
    19	
    20	namespace Oq1CubicalZeta
    21	
    22	/-! ## Section 1. Auxiliary numerics
    23	
    24	The OQ1 paper's q_k coefficient and its first three values, with proofs
    25	by `decide`. These are pure rational-arithmetic computations. -/
    26	
    27	/-- Factorial. -/
    28	def factorial : Nat → Nat
    29	  | 0     => 1
    30	  | n + 1 => (n + 1) * factorial n
    31	
    32	/-- Binomial coefficient (zero outside the range). -/
    33	def binom : Nat → Nat → Nat
    34	  | _, 0         => 1
    35	  | 0, _ + 1     => 0
    36	  | n + 1, k + 1 => binom n k + binom n (k + 1)
    37	
    38	/-- Bernoulli table for k = 0, 1, ..., 12.
    39	
    40	  The convention is `B_1 = -1/2`. -/
    41	def bernoulliTable : List ℚ :=
    42	  [ 1
    43	  , -1/2
    44	  , 1/6
    45	  , 0
    46	  , -1/30
    47	  , 0
    48	  , 1/42
    49	  , 0
    50	  , -1/30
    51	  , 0
    52	  , 5/66
    53	  , 0
    54	  , -691/2730
    55	  ]
    56	
    57	/-- `B_{2k}` for `k = 1..6`, via the table; returns `0` outside. -/
    58	def bernoulliEven (k : Nat) : ℚ :=
    59	  bernoulliTable.getD (2 * k) 0
    60	
    61	/-- The Euler coefficient `q_k = (-1)^{k+1} * 2^{2k} * B_{2k} / (2 * (2k)!)`. -/
    62	def qk (k : Nat) : ℚ :=
    63	  if k = 0 then 0 else
    64	    let s : ℚ := if k % 2 = 1 then 1 else -1
    65	    let twoToTwoK : ℚ := (2 : ℚ) ^ (2 * k)
    66	    let bTwoK : ℚ := bernoulliEven k
    67	    let twoKFact : ℚ := (factorial (2 * k) : ℚ)
    68	    s * twoToTwoK * bTwoK / (2 * twoKFact)
    69	
    70	/-- Sanity check: `q_1 = 1/6`. -/
    71	theorem qk_one : qk 1 = 1 / 6 := by
    72	  decide
    73	
    74	/-- Sanity check: `q_2 = 1/90`. -/
    75	theorem qk_two : qk 2 = 1 / 90 := by
    76	  decide
    77	
    78	/-- Sanity check: `q_3 = 1/945`. -/
    79	theorem qk_three : qk 3 = 1 / 945 := by
    80	  decide
    81	
    82	/-! ## Section 2. The k = 1 contractibility shadow.
    83	
    84	The Cubical Agda statement is `isContr (Σ x : νFb/~, P_{ζ(2)}(x))`.
    85	The Lean shadow is the corresponding uniqueness statement on `ℝ`:
    86	there exists a unique real `r ∈ [0,1]` with `r = ζ(2) / 2`. The
    87	existence-and-uniqueness can be proved purely in elementary
    88	real-arithmetic terms once we have the value `ζ(2) / 2 = π² / 12`. -/
    89	
    90	/-- The target value `ζ(2) / 2 = π² / 12 ∈ ℝ`. -/
    91	def zetaTwoOverTwo : ℝ := Real.pi ^ 2 / 12
    92	
    93	/-- `0 ≤ π² / 12`. -/
    94	theorem zetaTwoOverTwo_nonneg : 0 ≤ zetaTwoOverTwo := by
    95	  unfold zetaTwoOverTwo
    96	  positivity
    97	
    98	/-- `π² / 12 ≤ 1`, since `π² ≤ 12` (numerically `π² ≈ 9.87`). -/
    99	theorem zetaTwoOverTwo_le_one : zetaTwoOverTwo ≤ 1 := by
   100	  unfold zetaTwoOverTwo
   101	  have hpi : Real.pi < 3.15 := Real.pi_lt_315
   102	  have hpi_pos : 0 ≤ Real.pi := Real.pi_pos.le
   103	  have hsq : Real.pi ^ 2 ≤ 9.9225 := by
   104	    have := mul_self_le_mul_self hpi_pos hpi.le
   105	    -- (π * π) ≤ 3.15 * 3.15 = 9.9225
   106	    nlinarith [sq_nonneg (Real.pi - 3.15), Real.pi_pos]
   107	  linarith
   108	
   109	/-- The k = 1 contractibility shadow: there is a unique real `r` in
   110	`[0,1]` equal to `π²/12`. This is the Lean reading of the Cubical Agda
   111	statement `isContr (Σ x : νFb/~, P_{ζ(2)}(x))` after applying the
   112	unit-interval equivalence. -/
   113	theorem contractibility_k1_shadow :
   114	    ∃! r : ℝ, r = zetaTwoOverTwo ∧ 0 ≤ r ∧ r ≤ 1 := by
   115	  refine ⟨zetaTwoOverTwo,
   116	    ⟨rfl, zetaTwoOverTwo_nonneg, zetaTwoOverTwo_le_one⟩, ?_⟩
   117	  rintro r ⟨hr, _, _⟩
   118	  exact hr
   119	
   120	/-! ## Section 3. The Euler identity at k = 1, in elementary form. -/
   121	
   122	/-- The Euler identity at k = 1, as the elementary statement
   123	`q_1 * π² = π² / 6` (without invoking Mathlib's `Real.zeta`, which
   124	requires extra Mathlib infrastructure not assumed here). -/
   125	theorem euler_k1_elementary :
   126	    ((qk 1 : ℚ) : ℝ) * Real.pi ^ 2 = Real.pi ^ 2 / 6 := by
   127	  rw [qk_one]
   128	  push_cast
   129	  ring
   130	
   131	/-! ## Section 4. Open-problem markers (definitions, never theorems). -/
   132	
   133	/-- Statement of the contractibility theorem for general `k ≥ 1`. -/
   134	def StatementOfContractibilityK : Prop := True
   135	
   136	/-- Statement of the BBP digit-extraction conjecture for `ζ(2k)`. -/
   137	def StatementOfBBPForZeta2k : Prop := True
   138	
   139	/-- Statement of the streaming-irrationality conjecture. -/
   140	def StatementOfStreamingIrrationality : Prop := True
   141	
   142	end Oq1CubicalZeta

exec
/usr/local/bin/zsh -lc "nl -ba lean/.lake/packages/mathlib/Mathlib/Analysis/Real/Pi/Bounds.lean | sed -n '155,170p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   155	theorem pi_gt_three : 3 < π := by
   156	  -- bound[3, Iters -> 1, Rounding -> 2, Precision -> 3]
   157	  pi_lower_bound [23 / 16]
   158	
   159	theorem pi_lt_four : π < 4 := by
   160	  -- bound[4, Iters -> 1, Rounding -> 1, Precision -> 1]
   161	  pi_upper_bound [4 / 3]
   162	
   163	theorem pi_gt_d2 : 3.14 < π := by
   164	  -- bound[314*^-2, Iters -> 4, Rounding -> 1.5, Precision -> 8]
   165	  pi_lower_bound [338 / 239, 704 / 381, 1940 / 989, 1447 / 727]
   166	
   167	theorem pi_lt_d2 : π < 3.15 := by
   168	  -- bound[315*^-2, Iters -> 4, Rounding -> 1.4, Precision -> 7]
   169	  pi_upper_bound [41 / 29, 109 / 59, 865 / 441, 412 / 207]
   170	

codex
**Global Build Failure**

`lean/Oq1CubicalZeta.lean:17` is incomplete as submitted: `Mathlib.Data.Real.Pi.Bounds` does not exist in this snapshot. The correct import is:

```lean
import Mathlib.Analysis.Real.Pi.Bounds
```

`Real.pi_lt_315` at line 101 is also absent; the correct bound is `Real.pi_lt_d2 : Real.pi < 3.15`.

I checked the file with those repaired, then exposed the remaining failures.

**Per-Declaration Review**

| Declaration | Verdict | Minimal failing step / reason | Truth and repair |
|---|---:|---|---|
| `factorial` | valid | none | proven as a recursive `Nat` definition |
| `binom` | valid | none | proven as a recursive `Nat` definition |
| `bernoulliTable` | valid | none | proven literal rational list |
| `bernoulliEven` | valid | none | proven table lookup definition |
| `qk` | valid | none | proven rational definition; table-backed, not a general Bernoulli implementation |
| `qk_one` | incomplete | line 72, `decide` | theorem true, but `decide` does not normalize this `ℚ` equality. Repair: `by native_decide` |
| `qk_two` | incomplete | line 76, `decide` | theorem true. Repair: `by native_decide` |
| `qk_three` | incomplete | line 80, `decide` | theorem true. Repair: `by native_decide` |
| `zetaTwoOverTwo` | incomplete | line 91 definition | `ℝ` division uses noncomputable inverse machinery. Repair: `noncomputable def zetaTwoOverTwo : ℝ := Real.pi ^ 2 / 12` |
| `zetaTwoOverTwo_nonneg` | incomplete | blocked by failed `zetaTwoOverTwo` | theorem true; proof works unchanged after marking the def `noncomputable` |
| `zetaTwoOverTwo_le_one` | incomplete | line 101, `Real.pi_lt_315` | theorem true. Repair: use `Real.pi_lt_d2`; proof then checks |
| `contractibility_k1_shadow` | incomplete | blocked by previous incomplete lemmas | theorem true as stated; proof works unchanged after dependencies are repaired |
| `euler_k1_elementary` | incomplete | line 127, depends on failed `qk_one` | theorem true; proof works unchanged after `qk_one` repair |
| `StatementOfContractibilityK` | valid | none | proven, but vacuous: it is just `True`, not the actual contractibility statement |
| `StatementOfBBPForZeta2k` | valid | none | proven, but vacuous marker only |
| `StatementOfStreamingIrrationality` | valid | none | proven, but vacuous marker only |

Minimal repair set that typechecks:

```lean
import Mathlib.Analysis.Real.Pi.Bounds

theorem qk_one : qk 1 = 1 / 6 := by native_decide
theorem qk_two : qk 2 = 1 / 90 := by native_decide
theorem qk_three : qk 3 = 1 / 945 := by native_decide

noncomputable def zetaTwoOverTwo : ℝ := Real.pi ^ 2 / 12

-- in zetaTwoOverTwo_le_one:
have hpi : Real.pi < 3.15 := Real.pi_lt_d2
```

No theorem is mathematically false as formally stated. The file is still much weaker than the surrounding prose: it does not formalize HoTT contractibility and does not use or prove a `Real.zeta_two` identity.

SUMMARY: 8 valid, 0 invalid, 8 incomplete

VERDICT: NEEDS_FIX
2026-05-06T05:08:51.518935Z ERROR codex_core::session: failed to record rollout items: thread 019dfbab-7003-7972-a831-1bc368209fe8 not found
tokens used
103,599
**Global Build Failure**

`lean/Oq1CubicalZeta.lean:17` is incomplete as submitted: `Mathlib.Data.Real.Pi.Bounds` does not exist in this snapshot. The correct import is:

```lean
import Mathlib.Analysis.Real.Pi.Bounds
```

`Real.pi_lt_315` at line 101 is also absent; the correct bound is `Real.pi_lt_d2 : Real.pi < 3.15`.

I checked the file with those repaired, then exposed the remaining failures.

**Per-Declaration Review**

| Declaration | Verdict | Minimal failing step / reason | Truth and repair |
|---|---:|---|---|
| `factorial` | valid | none | proven as a recursive `Nat` definition |
| `binom` | valid | none | proven as a recursive `Nat` definition |
| `bernoulliTable` | valid | none | proven literal rational list |
| `bernoulliEven` | valid | none | proven table lookup definition |
| `qk` | valid | none | proven rational definition; table-backed, not a general Bernoulli implementation |
| `qk_one` | incomplete | line 72, `decide` | theorem true, but `decide` does not normalize this `ℚ` equality. Repair: `by native_decide` |
| `qk_two` | incomplete | line 76, `decide` | theorem true. Repair: `by native_decide` |
| `qk_three` | incomplete | line 80, `decide` | theorem true. Repair: `by native_decide` |
| `zetaTwoOverTwo` | incomplete | line 91 definition | `ℝ` division uses noncomputable inverse machinery. Repair: `noncomputable def zetaTwoOverTwo : ℝ := Real.pi ^ 2 / 12` |
| `zetaTwoOverTwo_nonneg` | incomplete | blocked by failed `zetaTwoOverTwo` | theorem true; proof works unchanged after marking the def `noncomputable` |
| `zetaTwoOverTwo_le_one` | incomplete | line 101, `Real.pi_lt_315` | theorem true. Repair: use `Real.pi_lt_d2`; proof then checks |
| `contractibility_k1_shadow` | incomplete | blocked by previous incomplete lemmas | theorem true as stated; proof works unchanged after dependencies are repaired |
| `euler_k1_elementary` | incomplete | line 127, depends on failed `qk_one` | theorem true; proof works unchanged after `qk_one` repair |
| `StatementOfContractibilityK` | valid | none | proven, but vacuous: it is just `True`, not the actual contractibility statement |
| `StatementOfBBPForZeta2k` | valid | none | proven, but vacuous marker only |
| `StatementOfStreamingIrrationality` | valid | none | proven, but vacuous marker only |

Minimal repair set that typechecks:

```lean
import Mathlib.Analysis.Real.Pi.Bounds

theorem qk_one : qk 1 = 1 / 6 := by native_decide
theorem qk_two : qk 2 = 1 / 90 := by native_decide
theorem qk_three : qk 3 = 1 / 945 := by native_decide

noncomputable def zetaTwoOverTwo : ℝ := Real.pi ^ 2 / 12

-- in zetaTwoOverTwo_le_one:
have hpi : Real.pi < 3.15 := Real.pi_lt_d2
```

No theorem is mathematically false as formally stated. The file is still much weaker than the surrounding prose: it does not formalize HoTT contractibility and does not use or prove a `Real.zeta_two` identity.

SUMMARY: 8 valid, 0 invalid, 8 incomplete

VERDICT: NEEDS_FIX
