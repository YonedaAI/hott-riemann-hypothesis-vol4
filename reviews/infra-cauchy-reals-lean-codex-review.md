OpenAI Codex v0.125.0 (research preview)
--------
workdir: /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
model: gpt-5.5
provider: openai
approval: never
sandbox: read-only
reasoning effort: xhigh
reasoning summaries: none
session id: 019dfbac-87f7-7e81-a0e9-63a0a0560a0c
--------
user
<task>
Verify the submitted Lean 4 / Mathlib file below. Treat this as a mathematical proof review, not a style review.
</task>

<context>
Topic: Cross-Cutting Infrastructure II — Completing Cubical.HITs.CauchyReals.

The companion paper identifies 9 Booij-Mörtberg gaps and claims:
- 7 closed by direct constructive proof (Gap-1 closeness symmetry, Gap-2 triangle inequality, Gap-3 monotonicity, Gap-5 Lipschitz multiplication preserves Cauchy with explicit budget, Gap-6 set-truncation eliminator, Gap-7 order is propositional, Gap-9 set-quotient equivalence)
- 2 closed conditionally (Gap-4 multiplicative inverse on apartness-positive locus / Markov; Gap-8 universal Cauchy completion / propositional closeness)

The Lean shadow at lean/InfraCauchyReals.lean contains Mathlib analogues of Gaps 1, 2, 3, 5, 8 using Mathlib.Topology.MetricSpace.Cauchy. Three theorems are proved cleanly. The universal-property theorem is stated with `sorry` referring back to the Cubical Agda counterpart at agda/infra-cauchy-reals/.

Mathlib snapshot at commit 0f9072d, toolchain leanprover/lean4:v4.30.0-rc2.

When evaluating:
- "Valid" = compiles + proof is correct
- "Incomplete" = sorry referring back to the Cubical Agda layer (this is by design here — not a failure)
- "Invalid" = wrong statement or proof gap not justified by the design pattern

Build status (lake build InfraCauchyReals):
- error: InfraCauchyReals.lean:70:4: failed to compile definition, consider marking it as 'noncomputable' because it depends on 'Real.instDivInvMonoid', which is 'noncomputable'
- error: InfraCauchyReals.lean:89:36: invalid binder annotation, type is not a class instance ?m.2
- Build FAILED.
</context>

<proof>
/-
Volume IV: infra-cauchy-reals
Lean 4 / Mathlib shadow of the Booij--Mortberg HIIT Cauchy reals.

The HIIT presentation is not available in Lean 4; we instead use
the classical Cauchy-sequence quotient construction from Mathlib.
The aim is to provide a Lean-side analogue of every theorem we
prove in Cubical Agda, so that the verdict matrix has a Lean
witness for every cubical witness.
-/

import Mathlib.Topology.MetricSpace.Cauchy
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Data.Real.Basic

namespace InfraCauchyReals

/-- The closeness predicate at precision `ε`. -/
def closeR (ε : ℝ) (u v : ℝ) : Prop := |u - v| < ε

/-- Gap-1 shadow: closeness is symmetric. -/
theorem closeR_sym (ε : ℝ) (u v : ℝ) : closeR ε u v → closeR ε v u := by
  intro h
  unfold closeR at *
  rw [abs_sub_comm]
  exact h

/-- Gap-2 shadow: triangle inequality. -/
theorem closeR_triangle (ε δ : ℝ) (u v w : ℝ) :
    closeR ε u v → closeR δ v w → closeR (ε + δ) u w := by
  intro h₁ h₂
  unfold closeR at *
  have : |u - w| ≤ |u - v| + |v - w| := by
    have := abs_sub_abs_le_abs_sub (u - v) (w - v)
    calc |u - w| = |(u - v) - (w - v)| := by ring_nf
      _ ≤ |u - v| + |w - v| := abs_sub _ _
      _ = |u - v| + |v - w| := by rw [abs_sub_comm w v]
  linarith

/-- Gap-3 shadow: monotonicity of closeness. -/
theorem closeR_mono (ε δ : ℝ) (h : ε ≤ δ) (u v : ℝ) :
    closeR ε u v → closeR δ u v := by
  intro h'
  unfold closeR at *
  linarith

/-- Gap-3 shadow (b): round closeness. -/
theorem closeR_round (ε : ℝ) (hε : 0 < ε) (u v : ℝ) :
    closeR ε u v ↔ ∃ δ : ℝ, 0 < δ ∧ δ < ε ∧ closeR δ u v := by
  constructor
  · intro h
    unfold closeR at h
    by_cases hzero : u = v
    · refine ⟨ε / 2, by linarith, by linarith, ?_⟩
      unfold closeR
      rw [hzero]
      simp
      linarith
    · refine ⟨(|u - v| + ε) / 2, ?_, ?_, ?_⟩
      · have : 0 ≤ |u - v| := abs_nonneg _
        linarith
      · linarith
      · unfold closeR
        linarith
  · rintro ⟨δ, _, hδε, h⟩
    unfold closeR at *
    linarith

/-- Gap-5 shadow: budget allocation for multiplication. -/
def mulBudget (ε B_x B_y : ℝ) : ℝ × ℝ :=
  (ε / (3 * (B_y + 1)), ε / (3 * (B_x + 1)))

/-- Gap-5 shadow: the budget allocation produces positive
sub-precisions whenever ε is positive. -/
theorem mulBudget_pos (ε B_x B_y : ℝ)
    (hε : 0 < ε) (hBx : 0 ≤ B_x) (hBy : 0 ≤ B_y) :
    0 < (mulBudget ε B_x B_y).1 ∧ 0 < (mulBudget ε B_x B_y).2 := by
  unfold mulBudget
  refine ⟨?_, ?_⟩
  · apply div_pos hε
    linarith
  · apply div_pos hε
    linarith

/-- Gap-8 shadow: universal property of ℝ as the metric
completion of ℚ.  This is the classical universal property; in
Mathlib it is encoded via the `Completion` functor on uniform
spaces.  We state the existence of the unique extension. -/
theorem real_universal (F : Type*) [LinearOrderedField F] [TopologicalSpace F]
    [OrderTopology F] [CompleteSpace F]
    (ι : ℚ →+* F) :
    ∃! (φ : ℝ →+* F), ∀ q : ℚ, φ ((q : ℝ)) = ι q := by
  -- The classical proof appeals to the universal property of the
  -- metric completion.  In Mathlib this is `Real.coe_ringHom`
  -- characterised by its action on `ℚ`.  We package the standard
  -- result; the full proof is left as the cubical Agda
  -- counterpart in `Completion.agda` is the analogous statement.
  sorry

end InfraCauchyReals
</proof>

<review_contract>
For each named theorem/def, return:
1. Verdict: valid, invalid, or incomplete.
2. Minimal failing step, if any.
3. Exact reason.
4. Whether the theorem itself appears true.
5. A corrected proof if the theorem is true and the repair is reasonable.
6. If false, give a counterexample or explain what extra hypothesis would make it true.

Treat sorry'd theorems that explicitly reference the Cubical Agda counterpart as "incomplete by design".

End with:
SUMMARY: <N> valid, <M> invalid, <K> incomplete
VERDICT: PASS / NEEDS_FIX
</review_contract>

<grounding_rules>
Check every inference against the stated hypotheses.
Do not fill gaps silently.
Distinguish formal errors from missing exposition.
Use explicit labels: proven, unproven, false, or unclear.
</grounding_rules>

codex
I’ll verify the Lean shape against Mathlib’s typeclass requirements and the proof terms in the submitted file. Since the workspace is read-only, I’ll keep this to inspection/type reasoning rather than editing.
exec
/usr/local/bin/zsh -lc "pwd && rg --files | rg '("'^|/)InfraCauchyReals'"\\.lean"'$|lakefile|lean-toolchain'"'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
lean/lakefile.lean
lean/InfraCauchyReals.lean
lean/lean-toolchain

exec
/usr/local/bin/zsh -lc "nl -ba lean/InfraCauchyReals.lean | sed -n '1,140p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
     1	/-
     2	Volume IV: infra-cauchy-reals
     3	Lean 4 / Mathlib shadow of the Booij--Mortberg HIIT Cauchy reals.
     4	
     5	The HIIT presentation is not available in Lean 4; we instead use
     6	the classical Cauchy-sequence quotient construction from Mathlib.
     7	The aim is to provide a Lean-side analogue of every theorem we
     8	prove in Cubical Agda, so that the verdict matrix has a Lean
     9	witness for every cubical witness.
    10	-/
    11	
    12	import Mathlib.Topology.MetricSpace.Cauchy
    13	import Mathlib.Analysis.SpecificLimits.Basic
    14	import Mathlib.Data.Real.Basic
    15	
    16	namespace InfraCauchyReals
    17	
    18	/-- The closeness predicate at precision `ε`. -/
    19	def closeR (ε : ℝ) (u v : ℝ) : Prop := |u - v| < ε
    20	
    21	/-- Gap-1 shadow: closeness is symmetric. -/
    22	theorem closeR_sym (ε : ℝ) (u v : ℝ) : closeR ε u v → closeR ε v u := by
    23	  intro h
    24	  unfold closeR at *
    25	  rw [abs_sub_comm]
    26	  exact h
    27	
    28	/-- Gap-2 shadow: triangle inequality. -/
    29	theorem closeR_triangle (ε δ : ℝ) (u v w : ℝ) :
    30	    closeR ε u v → closeR δ v w → closeR (ε + δ) u w := by
    31	  intro h₁ h₂
    32	  unfold closeR at *
    33	  have : |u - w| ≤ |u - v| + |v - w| := by
    34	    have := abs_sub_abs_le_abs_sub (u - v) (w - v)
    35	    calc |u - w| = |(u - v) - (w - v)| := by ring_nf
    36	      _ ≤ |u - v| + |w - v| := abs_sub _ _
    37	      _ = |u - v| + |v - w| := by rw [abs_sub_comm w v]
    38	  linarith
    39	
    40	/-- Gap-3 shadow: monotonicity of closeness. -/
    41	theorem closeR_mono (ε δ : ℝ) (h : ε ≤ δ) (u v : ℝ) :
    42	    closeR ε u v → closeR δ u v := by
    43	  intro h'
    44	  unfold closeR at *
    45	  linarith
    46	
    47	/-- Gap-3 shadow (b): round closeness. -/
    48	theorem closeR_round (ε : ℝ) (hε : 0 < ε) (u v : ℝ) :
    49	    closeR ε u v ↔ ∃ δ : ℝ, 0 < δ ∧ δ < ε ∧ closeR δ u v := by
    50	  constructor
    51	  · intro h
    52	    unfold closeR at h
    53	    by_cases hzero : u = v
    54	    · refine ⟨ε / 2, by linarith, by linarith, ?_⟩
    55	      unfold closeR
    56	      rw [hzero]
    57	      simp
    58	      linarith
    59	    · refine ⟨(|u - v| + ε) / 2, ?_, ?_, ?_⟩
    60	      · have : 0 ≤ |u - v| := abs_nonneg _
    61	        linarith
    62	      · linarith
    63	      · unfold closeR
    64	        linarith
    65	  · rintro ⟨δ, _, hδε, h⟩
    66	    unfold closeR at *
    67	    linarith
    68	
    69	/-- Gap-5 shadow: budget allocation for multiplication. -/
    70	def mulBudget (ε B_x B_y : ℝ) : ℝ × ℝ :=
    71	  (ε / (3 * (B_y + 1)), ε / (3 * (B_x + 1)))
    72	
    73	/-- Gap-5 shadow: the budget allocation produces positive
    74	sub-precisions whenever ε is positive. -/
    75	theorem mulBudget_pos (ε B_x B_y : ℝ)
    76	    (hε : 0 < ε) (hBx : 0 ≤ B_x) (hBy : 0 ≤ B_y) :
    77	    0 < (mulBudget ε B_x B_y).1 ∧ 0 < (mulBudget ε B_x B_y).2 := by
    78	  unfold mulBudget
    79	  refine ⟨?_, ?_⟩
    80	  · apply div_pos hε
    81	    linarith
    82	  · apply div_pos hε
    83	    linarith
    84	
    85	/-- Gap-8 shadow: universal property of ℝ as the metric
    86	completion of ℚ.  This is the classical universal property; in
    87	Mathlib it is encoded via the `Completion` functor on uniform
    88	spaces.  We state the existence of the unique extension. -/
    89	theorem real_universal (F : Type*) [LinearOrderedField F] [TopologicalSpace F]
    90	    [OrderTopology F] [CompleteSpace F]
    91	    (ι : ℚ →+* F) :
    92	    ∃! (φ : ℝ →+* F), ∀ q : ℚ, φ ((q : ℝ)) = ι q := by
    93	  -- The classical proof appeals to the universal property of the
    94	  -- metric completion.  In Mathlib this is `Real.coe_ringHom`
    95	  -- characterised by its action on `ℚ`.  We package the standard
    96	  -- result; the full proof is left as the cubical Agda
    97	  -- counterpart in `Completion.agda` is the analogous statement.
    98	  sorry
    99	
   100	end InfraCauchyReals

codex
The local file matches the submitted proof. The two reported build errors are real surface failures: `mulBudget` is computability, and `real_universal` has a malformed typeclass binder before Lean even reaches the `sorry`.
exec
/usr/local/bin/zsh -lc 'cat lean/lean-toolchain' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
leanprover/lean4:v4.30.0-rc2

exec
/usr/local/bin/zsh -lc "sed -n '1,160p' lean/lakefile.lean" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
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

exec
/usr/local/bin/zsh -lc "rg -n \"OrderTopology|TopologicalSpace F|real_universal|mulBudget\" lean . -g '*.lean'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
lean/InfraCauchyReals.lean:70:def mulBudget (ε B_x B_y : ℝ) : ℝ × ℝ :=
lean/InfraCauchyReals.lean:75:theorem mulBudget_pos (ε B_x B_y : ℝ)
lean/InfraCauchyReals.lean:77:    0 < (mulBudget ε B_x B_y).1 ∧ 0 < (mulBudget ε B_x B_y).2 := by
lean/InfraCauchyReals.lean:78:  unfold mulBudget
lean/InfraCauchyReals.lean:89:theorem real_universal (F : Type*) [LinearOrderedField F] [TopologicalSpace F]
lean/InfraCauchyReals.lean:90:    [OrderTopology F] [CompleteSpace F]
./lean/InfraCauchyReals.lean:70:def mulBudget (ε B_x B_y : ℝ) : ℝ × ℝ :=
./lean/InfraCauchyReals.lean:75:theorem mulBudget_pos (ε B_x B_y : ℝ)
./lean/InfraCauchyReals.lean:77:    0 < (mulBudget ε B_x B_y).1 ∧ 0 < (mulBudget ε B_x B_y).2 := by
./lean/InfraCauchyReals.lean:78:  unfold mulBudget
./lean/InfraCauchyReals.lean:89:theorem real_universal (F : Type*) [LinearOrderedField F] [TopologicalSpace F]
./lean/InfraCauchyReals.lean:90:    [OrderTopology F] [CompleteSpace F]

exec
/usr/local/bin/zsh -lc 'lake env lean InfraCauchyReals.lean' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean
 exited 1 in 25558ms:
InfraCauchyReals.lean:70:4: error(lean.dependsOnNoncomputable): failed to compile definition, consider marking it as 'noncomputable' because it depends on 'Real.instDivInvMonoid', which is 'noncomputable'
InfraCauchyReals.lean:89:36: error: invalid binder annotation, type is not a class instance
  ?m.2

Note: Use the command `set_option checkBinderAnnotations false` to disable the check

codex
I’m going one layer deeper than the reported errors now: checking whether the earlier theorems typecheck once the syntactic blockers are isolated, and whether the universal-property statement is mathematically true as stated.
exec
/usr/local/bin/zsh -lc 'rg -n "Completion|extension|extend|uniform|DenseInducing|denseInducing|Rat.*Real|Real.*Rat" .lake/packages/mathlib/Mathlib/Data/Real .lake/packages/mathlib/Mathlib/Topology/MetricSpace .lake/packages/mathlib/Mathlib/Topology/Algebra | head -120' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean
 succeeded in 0ms:
.lake/packages/mathlib/Mathlib/Data/Real/Basic.lean:8:public import Mathlib.Algebra.Order.CauSeq.Completion
.lake/packages/mathlib/Mathlib/Data/Real/Basic.lean:37:  cauchy : CauSeq.Completion.Cauchy (abs : ℚ → ℚ)
.lake/packages/mathlib/Mathlib/Data/Real/Basic.lean:42:namespace CauSeq.Completion
.lake/packages/mathlib/Mathlib/Data/Real/Basic.lean:44:-- this can't go in `Data.Real.CauSeqCompletion` as the structure on `ℚ` isn't available
.lake/packages/mathlib/Mathlib/Data/Real/Basic.lean:50:end CauSeq.Completion
.lake/packages/mathlib/Mathlib/Data/Real/Basic.lean:54:open CauSeq CauSeq.Completion
.lake/packages/mathlib/Mathlib/Data/Real/Basic.lean:65:def equivCauchy : ℝ ≃ CauSeq.Completion.Cauchy (abs : ℚ → ℚ) :=
.lake/packages/mathlib/Mathlib/Data/Real/Basic.lean:211:def ringEquivCauchy : ℝ ≃+* CauSeq.Completion.Cauchy (abs : ℚ → ℚ) :=
.lake/packages/mathlib/Mathlib/Data/Real/Basic.lean:263:  ⟨CauSeq.Completion.mk x⟩
.lake/packages/mathlib/Mathlib/Data/Real/Basic.lean:266:  ext_cauchy_iff.trans CauSeq.Completion.mk_eq
.lake/packages/mathlib/Mathlib/Data/Real/Basic.lean:505:    exact CauSeq.Completion.inv_mul_cancel h
.lake/packages/mathlib/Mathlib/Topology/MetricSpace/Snowflaking.lean:16:Given a (pseudo) (extended) metric space `X` and a number `0 < α ≤ 1`,
.lake/packages/mathlib/Mathlib/Topology/MetricSpace/Snowflaking.lean:233:The uniform space structure on `Snowflaking X α hα₀ hα₁` is induced from `X`.
.lake/packages/mathlib/Mathlib/Topology/MetricSpace/Snowflaking.lean:243:theorem uniformContinuous_ofSnowflaking :
.lake/packages/mathlib/Mathlib/Topology/MetricSpace/Snowflaking.lean:245:  uniformContinuous_comap
.lake/packages/mathlib/Mathlib/Topology/MetricSpace/Snowflaking.lean:247:theorem uniformContinuous_toSnowflaking :
.lake/packages/mathlib/Mathlib/Topology/MetricSpace/Snowflaking.lean:249:  uniformContinuous_comap' uniformContinuous_id
.lake/packages/mathlib/Mathlib/Topology/MetricSpace/Snowflaking.lean:251:/-- The natural uniform space equivalence between `Snowflaking X α hα hα₁`
.lake/packages/mathlib/Mathlib/Topology/MetricSpace/Snowflaking.lean:254:def uniformEquiv : Snowflaking X α hα₀ hα₁ ≃ᵤ X where
.lake/packages/mathlib/Mathlib/Topology/MetricSpace/Snowflaking.lean:256:  uniformContinuous_toFun := uniformContinuous_ofSnowflaking
.lake/packages/mathlib/Mathlib/Topology/MetricSpace/Snowflaking.lean:257:  uniformContinuous_invFun := uniformContinuous_toSnowflaking
.lake/packages/mathlib/Mathlib/Topology/MetricSpace/Snowflaking.lean:262:### Extended distance and a (pseudo) extended metric space structure
.lake/packages/mathlib/Mathlib/Topology/MetricSpace/Snowflaking.lean:264:Th extended distance on `Snowflaking X α hα₀ hα₁`
.lake/packages/mathlib/Mathlib/Topology/MetricSpace/Snowflaking.lean:267:If the original space is a (pseudo) extended metric space, then so is `Snowflaking X α hα₀ hα₁`.
.lake/packages/mathlib/Mathlib/Topology/MetricSpace/Snowflaking.lean:305:  uniformity_edist := by
.lake/packages/mathlib/Mathlib/Topology/MetricSpace/Snowflaking.lean:307:      refine EMetric.mk_uniformity_basis (fun _ _ ↦ by positivity) fun ε hε ↦
.lake/packages/mathlib/Mathlib/Topology/MetricSpace/Snowflaking.lean:310:    simp (disch := positivity) [uniformity_comap, H.eq_biInf, ENNReal.rpow_lt_rpow_iff]
.lake/packages/mathlib/Mathlib/Topology/MetricSpace/Snowflaking.lean:416:Th extended distance on `Snowflaking X α hα₀ hα₁`
.lake/packages/mathlib/Mathlib/Data/Real/ConjExponents.lean:20:These notions mimic the same notions for extended nonnegative reals where `p q r : ℝ≥0∞` are allowed
.lake/packages/mathlib/Mathlib/Data/Real/ConjExponents.lean:31:* `ENNReal.conjExponent`: Conjugate exponent of an extended nonnegative real number.
.lake/packages/mathlib/Mathlib/Topology/Algebra/ValuativeRel/ValuativeTopology.lean:22:* `ValuativeRel.uniformSpace`: The uniform structure introduced by a `ValuativeRel`.
.lake/packages/mathlib/Mathlib/Topology/Algebra/ValuativeRel/ValuativeTopology.lean:26:(or `[ValuativeRel R] [TopologicalSpace R] [IsValuativeTopology R]` when the uniformity is
.lake/packages/mathlib/Mathlib/Topology/Algebra/ValuativeRel/ValuativeTopology.lean:32:2. Then define the `UniformSpace` structure using `ValuativeRel.uniformSpace`.
.lake/packages/mathlib/Mathlib/Topology/Algebra/ValuativeRel/ValuativeTopology.lean:76:/-- The uniform structure induced by a valuative relation. Note that this is not made into a
.lake/packages/mathlib/Mathlib/Topology/Algebra/ValuativeRel/ValuativeTopology.lean:77:global instance to avoid diamonds. If desired, one can equip a ring with a uniform space
.lake/packages/mathlib/Mathlib/Topology/Algebra/ValuativeRel/ValuativeTopology.lean:79:valuative and nonarchimedean, and the addition is uniformly continuous,
.lake/packages/mathlib/Mathlib/Topology/Algebra/ValuativeRel/ValuativeTopology.lean:81:local instance uniformSpace : UniformSpace R := IsTopologicalAddGroup.rightUniformSpace R
.lake/packages/mathlib/Mathlib/Topology/Algebra/ValuativeRel/ValuativeTopology.lean:201:theorem hasBasis_uniformity : (𝓤 R).HasBasis (fun _ ↦ True)
.lake/packages/mathlib/Mathlib/Topology/Algebra/ValuativeRel/ValuativeTopology.lean:204:  rw [uniformity_eq_comap_nhds_zero]
.lake/packages/mathlib/Mathlib/Topology/Algebra/ValuativeRel/ValuativeTopology.lean:209:  refine UniformSpace.ext (v.hasBasis_uniformity.eq_of_same_basis ?_)
.lake/packages/mathlib/Mathlib/Topology/Algebra/Polynomial.lean:200:uniformly bounded. -/
.lake/packages/mathlib/Mathlib/Topology/Algebra/GroupWithZero.lean:240:the `⊤` filter.  Note: `tendsto_prod_top_iff` characterizes this convergence in uniform spaces.  See
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:30:Then we extend the valuation given on `K` to a valuation on `hat K`.
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:165:local notation "hat " => Completion
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:229:/-- The extension of the valuation of a valued field to the completion of the field. -/
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:230:noncomputable def extension : hat K → ValueGroup₀ hv.v :=
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:231:  Completion.isDenseInducing_coe.extend (v.restrict : K → (ValueGroup₀ hv.v))
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:234:theorem continuous_extension : Continuous (Valued.extension : hat K → ValueGroup₀ hv.v) := by
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:235:  refine Completion.isDenseInducing_coe.continuous_extend ?_
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:239:    rw [← Completion.coe_zero, ← Completion.isDenseInducing_coe.isInducing.nhds_eq_comap]
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:249:      rwa [Completion.isDenseInducing_coe.nhds_eq_comap, mem_comap] at preimage_one
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:281:      rcases Completion.denseRange_coe.mem_nhds nhds_right with ⟨z₀, y₀, y₀_in, H : y₀ * x₀ = z₀⟩
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:294:      have : (z₀⁻¹ : K) = (z₀ : hat K)⁻¹ := map_inv₀ (Completion.coeRingHom : K →+* hat K) z₀
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:295:      rw [Completion.coe_mul, this, ha, hz₀, mul_inv, mul_comm y₀⁻¹, ← mul_assoc, mul_assoc y,
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:304:theorem extension_extends (x : K) : extension (x : hat K) = v.restrict x := by
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:305:  refine Completion.isDenseInducing_coe.extend_eq_of_tendsto ?_
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:306:  rw [← Completion.isDenseInducing_coe.nhds_eq_comap]
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:312:/-- the extension of a valuation on a division ring to its completion. -/
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:313:noncomputable def extensionValuation : Valuation (hat K) Γ₀ where
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:314:  toFun := ValueGroup₀.embedding ∘ Valued.extension
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:317:      ← Valued.extension_extends (0 : K), Completion.coe_zero]
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:319:    rw [Function.comp_apply, ← Completion.coe_one, Valued.extension_extends (1 : K),
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:324:    apply Completion.induction_on₂ x y
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:325:      (p := fun x y => extension (x * y) = extension x * extension y)
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:326:    · have c1 : Continuous fun x : hat K × hat K => Valued.extension (x.1 * x.2) :=
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:327:        Valued.continuous_extension.comp (continuous_fst.mul continuous_snd)
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:328:      have c2 : Continuous fun x : hat K × hat K => Valued.extension x.1 * Valued.extension x.2 :=
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:329:        (Valued.continuous_extension.comp continuous_fst).mul
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:330:          (Valued.continuous_extension.comp continuous_snd)
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:338:    apply Completion.induction_on₂ x y
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:339:      (p := fun x y => extension (x + y) ≤ extension x ∨ extension (x + y) ≤ extension y)
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:340:    · have cont : Continuous (Valued.extension : hat K → _) := Valued.continuous_extension
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:347:lemma extensionValuation_toFun (x : hat K) : Valued.extensionValuation x =
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:348:    ValueGroup₀.embedding (Valued.extension x) := rfl
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:351:lemma extensionValuation_apply_coe (x : K) :
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:352:    Valued.extensionValuation (x : hat K) = v x := by
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:353:  rw [extensionValuation_toFun, extension_extends, Valuation.restrict_def, embedding_restrict₀]
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:356:lemma extension_eq_zero_iff {x : hat K} : extension x = 0 ↔ x = 0 := by
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:357:  suffices extensionValuation x = 0 ↔ x = 0 by
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:358:    simpa only [extensionValuation_toFun, map_eq_zero]
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:362:lemma exists_coe_eq_v (x : hat K) : ∃ r : K, extensionValuation x = v r := by
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:364:  · exact ⟨0, extensionValuation_apply_coe 0⟩
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:365:  · refine Completion.denseRange_coe.induction_on x ?_
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:366:      (fun a ↦ by simp [extensionValuation_apply_coe a])
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:367:    · simp only [extensionValuation_toFun]
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:373:      convert valuation_isClosedMap.isClosed_range.preimage (continuous_extension (hv := hv))
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:374:      simp_rw [eq_comm (a := extension _)]
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:384:    { x : hat K | extensionValuation x < (γ : Γ₀) } := by
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:386:  set γ₀' := extension x with hγ₀'_def
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:387:  set γ₀ := extensionValuation x with hγ₀_def
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:398:  have hγ₀ : extension ⁻¹' {γ₀'} ∈ 𝓝 x :=
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:399:    continuous_extension.continuousAt.preimage_mem_nhds
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:405:      simp only [mem_preimage, extension_extends, mem_singleton_iff, v.restrict_def] at hy₂
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:408:  · obtain ⟨y, hy₁, hy₂⟩ := Completion.denseRange_coe.mem_nhds (inter_mem hγ₀ hs)
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:410:      simp only [mem_preimage, extension_extends, mem_singleton_iff, v.restrict_def] at hy₁
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:417:    { x : hat K | extensionValuation x * v r < v s } := by
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:424:  that of the extension to its completion. -/
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:425:noncomputable def valueGroup₀_hom_extensionValuation :
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:426:    (ValueGroup₀ hv.v) →*₀ (ValueGroup₀ hv.extensionValuation) where
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:427:  toFun x := hv.extensionValuation.restrict (restrict₀_surjective hv.v x).choose
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:433:      extensionValuation_toFun, extension_extends, ← map_one (embedding (f := hv.v))]
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:437:    simp only [restrict₀_apply, map_eq_zero, Valuation.restrict_def, extensionValuation_apply_coe,
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:466:        · rw [extensionValuation_apply_coe, ← restrict₀_eq_zero_iff, hxy, ← hx, ← hy]
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:471:  that of the extension to its completion. -/
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:472:noncomputable def valueGroup₀_equiv_extensionValuation :
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:473:    (ValueGroup₀ hv.v) ≃* (ValueGroup₀ hv.extensionValuation) := by
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:474:  refine MulEquiv.ofBijective (valueGroup₀_hom_extensionValuation (hv := hv)) ⟨?_, ?_⟩
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:480:    simp only [valueGroup₀_hom_extensionValuation, coe_mk, ZeroHom.coe_mk] at hab
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:481:    have : hv.extensionValuation.restrict (algebraMap K _ x) =
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:482:       hv.extensionValuation.restrict (algebraMap _ _ y) := hab
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:483:    simp only [restrict₀_apply, map_eq_zero, extensionValuation_toFun,
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:486:    · have h0 : extension ((algebraMap K (hat K)) x) = 0 := by
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:487:        simp only [extension_eq_zero_iff, map_eq_zero]
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:490:      simp only [h0, ↓reduceDIte, extension_eq_zero_iff, map_eq_zero, embedding_apply,
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:495:    · have h0 : extension ((algebraMap K (hat K)) x) ≠ 0 := by
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:496:        simp only [ne_eq, extension_eq_zero_iff, map_eq_zero]
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:499:      have h0' : extension ((algebraMap K (hat K)) y) ≠ 0 := by
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:501:          rw [← hx_def, ← hy_def, Valuation.restrict_inj, extensionValuation_toFun,
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:502:            extensionValuation_toFun, embedding_strictMono.injective.eq_iff,
.lake/packages/mathlib/Mathlib/Topology/Algebra/Valued/ValuedField.lean:503:            extension_extends, extension_extends, v.restrict_def, v.restrict_def,

exec
/usr/local/bin/zsh -lc "rg -n \"Real\\.coe_ringHom|ratCast|Rat.cast|existsUnique.*RingHom|RingHom.*Rat|Real.*RingHom\" .lake/packages/mathlib/Mathlib/Data/Real .lake/packages/mathlib/Mathlib/Topology .lake/packages/mathlib/Mathlib/Analysis | head -80" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean
 succeeded in 0ms:
.lake/packages/mathlib/Mathlib/Data/Real/Hom.lean:19:* `Real.nonemptyOrderRingHom`: For any archimedean ordered field `α`, there exists
.lake/packages/mathlib/Mathlib/Data/Real/Hom.lean:21:* `Real.RingHom.unique`: There exists no nontrivial ring homomorphism `ℝ →+* ℝ`.
.lake/packages/mathlib/Mathlib/Data/Real/Hom.lean:28:instance Real.nonemptyOrderRingHom (α : Type*)
.lake/packages/mathlib/Mathlib/Data/Real/Hom.lean:39:instance Real.RingHom.unique : Unique (ℝ →+* ℝ) where
.lake/packages/mathlib/Mathlib/Data/Real/Hom.lean:45:theorem Real.ringHom_apply {F : Type*} [FunLike F ℝ ℝ] [RingHomClass F ℝ ℝ] (f : F) (r : ℝ) :
.lake/packages/mathlib/Mathlib/Data/Real/Embedding.lean:80:abbrev ratLt' (x : M) : Set ℝ := (Rat.castHom ℝ) '' (ratLt x)
.lake/packages/mathlib/Mathlib/Data/Real/Embedding.lean:150:  Monotone.map_bddAbove Rat.cast_mono <| ratLt_bddAbove x
.lake/packages/mathlib/Mathlib/Data/Real/Embedding.lean:166:    rw [← hyx, Rat.cast_nonpos, ← Rat.num_nonpos]
.lake/packages/mathlib/Mathlib/Data/Real/Basic.lean:173:instance instNNRatCast : NNRatCast ℝ where nnratCast q := ⟨q⟩
.lake/packages/mathlib/Mathlib/Data/Real/Basic.lean:174:instance instRatCast : RatCast ℝ where ratCast q := ⟨q⟩
.lake/packages/mathlib/Mathlib/Data/Real/Basic.lean:178:lemma ofCauchy_nnratCast (q : ℚ≥0) : (⟨q⟩ : ℝ) = q := rfl
.lake/packages/mathlib/Mathlib/Data/Real/Basic.lean:179:lemma ofCauchy_ratCast (q : ℚ) : (⟨q⟩ : ℝ) = q := rfl
.lake/packages/mathlib/Mathlib/Data/Real/Basic.lean:183:lemma cauchy_nnratCast (q : ℚ≥0) : (q : ℝ).cauchy = q := rfl
.lake/packages/mathlib/Mathlib/Data/Real/Basic.lean:184:lemma cauchy_ratCast (q : ℚ) : (q : ℝ).cauchy = q := rfl
.lake/packages/mathlib/Mathlib/Data/Real/Basic.lean:347:theorem ratCast_lt {x y : ℚ} : (x : ℝ) < (y : ℝ) ↔ x < y := by
.lake/packages/mathlib/Mathlib/Data/Real/Basic.lean:352:  convert ratCast_lt.2 zero_lt_one <;> simp [← ofCauchy_ratCast, ofCauchy_one, ofCauchy_zero]
.lake/packages/mathlib/Mathlib/Data/Real/Basic.lean:511:  nnratCast_def q := by
.lake/packages/mathlib/Mathlib/Data/Real/Basic.lean:512:    rw [← ofCauchy_nnratCast, NNRat.cast_def, ofCauchy_div, ofCauchy_natCast, ofCauchy_natCast]
.lake/packages/mathlib/Mathlib/Data/Real/Basic.lean:513:  ratCast_def q := by
.lake/packages/mathlib/Mathlib/Data/Real/Basic.lean:514:    rw [← ofCauchy_ratCast, Rat.cast_def, ofCauchy_div, ofCauchy_natCast, ofCauchy_intCast]
.lake/packages/mathlib/Mathlib/Data/Real/Archimedean.lean:35:      ⟨M, mk_le_of_forall_le ⟨0, fun i _ => Rat.cast_le.2 <| le_of_lt (abs_lt.1 (H i)).2⟩⟩
.lake/packages/mathlib/Mathlib/Data/Real/Archimedean.lean:45:    (H _ (Rat.cast_pos.2 ε0)).imp fun i hi j ij => by dsimp at hi; exact mod_cast hi _ ij
.lake/packages/mathlib/Mathlib/Data/Real/Archimedean.lean:77:    simp only [Rat.cast_div, Rat.cast_intCast, Rat.cast_natCast, gt_iff_lt]
.lake/packages/mathlib/Mathlib/Data/Real/Archimedean.lean:92:    refine lt_of_lt_of_le ((Rat.cast_lt (K := ℝ)).1 ?_) ((inv_le_comm₀ ε0 (Nat.cast_pos.2 k0)).1 ik)
.lake/packages/mathlib/Mathlib/Data/Real/ENatENNReal.lean:45:def toENNRealRingHom : ℕ∞ →+* ℝ≥0∞ :=
.lake/packages/mathlib/Mathlib/Data/Real/ENatENNReal.lean:88:  map_zero toENNRealRingHom
.lake/packages/mathlib/Mathlib/Data/Real/ENatENNReal.lean:92:  map_add toENNRealRingHom m n
.lake/packages/mathlib/Mathlib/Data/Real/ENatENNReal.lean:96:  map_one toENNRealRingHom
.lake/packages/mathlib/Mathlib/Data/Real/ENatENNReal.lean:100:  map_mul toENNRealRingHom m n
.lake/packages/mathlib/Mathlib/Data/Real/ENatENNReal.lean:104:  map_pow toENNRealRingHom x n
.lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/Log/Basic.lean:538:      simpa using (Rat.cast_lt (K := ℝ)).2 (of_decide_eq_true h)
.lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/Log/Basic.lean:553:      simpa using (Rat.cast_pos (K := ℝ)).2 (of_decide_eq_true h₁)
.lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/Log/Basic.lean:555:      simpa using (Rat.cast_lt (K := ℝ)).2 (of_decide_eq_true h₂)
.lake/packages/mathlib/Mathlib/Topology/Order/Real.lean:42:lemma denseRange_ratCast : DenseRange (fun r : ℚ ↦ ((r : ℝ) : EReal)) :=
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/CompareReals.lean:65:  simp only [Rat.dist_eq, AbsoluteValue.abs_apply, ← Rat.cast_sub, ← Rat.cast_abs, Rat.cast_lt,
.lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/Elliptic/Weierstrass.lean:99:    simp only [Rat.cast_intCast, ← zsmul_eq_mul]
.lake/packages/mathlib/Mathlib/Analysis/AbsoluteValue/Equivalence.lean:318:  rw [← Rat.num_div_den q, Rat.cast_div, Rat.cast_intCast, Rat.cast_natCast] at hq₁ hq₂
.lake/packages/mathlib/Mathlib/Analysis/Normed/Order/Lattice.lean:62:instance : HasSolidNorm ℚ := ⟨fun _ _ _ => by simpa only [norm, ← Rat.cast_abs, Rat.cast_le]⟩
.lake/packages/mathlib/Mathlib/Topology/Instances/Rat.lean:28:  fast_instance% MetricSpace.induced (↑) Rat.cast_injective Real.metricSpace
.lake/packages/mathlib/Mathlib/Topology/Instances/Rat.lean:40:  isUniformEmbedding_comap Rat.cast_injective
.lake/packages/mathlib/Mathlib/Topology/Instances/Rat.lean:79:    simp only [Function.comp_def, Rat.cast_add]
.lake/packages/mathlib/Mathlib/Topology/Instances/Rat.lean:93:instance : OrderTopology ℚ := induced_orderTopology _ Rat.cast_lt exists_rat_btwn
.lake/packages/mathlib/Mathlib/Topology/Instances/Rat.lean:138:    conv in _ • _ => rw [← NNRat.cast_smul_eq_nnqsmul ℚ]
.lake/packages/mathlib/Mathlib/Topology/Instances/AddCircle/DenseSubgroup.lean:41:    · simp [field, mul_div_left_comm _ b, ← Rat.cast_def, hr]
.lake/packages/mathlib/Mathlib/Topology/Instances/AddCircle/Defs.lean:608:  rw [← q.num_divInt_den, Rat.cast_divInt_of_ne_zero _ this, Int.cast_natCast, Rat.num_divInt_den,
.lake/packages/mathlib/Mathlib/Topology/Instances/Irrational.lean:50:  exact exists_irrational_btwn (Rat.cast_lt.2 hlt)
.lake/packages/mathlib/Mathlib/Topology/Instances/Irrational.lean:95:    simpa only [Rat.cast_def] using H r.den hr r.num
.lake/packages/mathlib/Mathlib/Topology/Instances/Complex.lean:43:    simp only [Function.comp_apply, ofReal_ratCast, SetLike.mem_coe, SubfieldClass.ratCast_mem]
.lake/packages/mathlib/Mathlib/Topology/Instances/Real/Lemmas.lean:42:      exact ⟨q, p, Rat.cast_lt.1 <| hqa.trans hap, rfl⟩, ⟨hqa, hap⟩, fun _ ⟨hqa', ha'p⟩ =>
.lake/packages/mathlib/Mathlib/Topology/Instances/Real/Lemmas.lean:84:  exact SubfieldClass.ratCast_mem K _
.lake/packages/mathlib/Mathlib/Topology/Instances/Real/Lemmas.lean:88:  Rat.denseRange_cast.exists_seq_strictMono_tendsto Rat.cast_strictMono.monotone x
.lake/packages/mathlib/Mathlib/Topology/Instances/Real/Lemmas.lean:92:  Rat.denseRange_cast.exists_seq_strictAnti_tendsto Rat.cast_strictMono.monotone x
.lake/packages/mathlib/Mathlib/Topology/Instances/Real/Lemmas.lean:97:    closure (s ∩ .range Rat.cast) = closure s :=
.lake/packages/mathlib/Mathlib/Topology/Instances/RealVectorSpace.lean:31:    (continuous_id.smul continuous_const) (funext fun r => map_ratCast_smul f ℝ ℝ r x)
.lake/packages/mathlib/Mathlib/Topology/Instances/RatLemmas.lean:84:  rcases exists_irrational_btwn (Rat.cast_lt.2 hlt) with ⟨z, hz, hxz, hzy⟩
.lake/packages/mathlib/Mathlib/Topology/Instances/RatLemmas.lean:87:  have : z ∈ Rat.cast '' s :=
.lake/packages/mathlib/Mathlib/Analysis/Normed/Field/Lemmas.lean:287:  norm_mul a b := by simp only [norm, Rat.cast_mul, abs_mul]
.lake/packages/mathlib/Mathlib/Analysis/Complex/Norm.lean:136:lemma norm_ratCast (q : ℚ) : ‖(q : ℂ)‖ = |(q : ℝ)| := norm_real _
.lake/packages/mathlib/Mathlib/Analysis/Complex/Norm.lean:139:lemma norm_nnratCast (q : ℚ≥0) : ‖(q : ℂ)‖ = q := Complex.norm_of_nonneg q.cast_nonneg
.lake/packages/mathlib/Mathlib/Analysis/Complex/Norm.lean:142:lemma nnnorm_ratCast (q : ℚ) : ‖(q : ℂ)‖₊ = ‖(q : ℝ)‖₊ := nnnorm_real q
.lake/packages/mathlib/Mathlib/Analysis/Complex/Norm.lean:145:lemma nnnorm_nnratCast (q : ℚ≥0) : ‖(q : ℂ)‖₊ = q := by simp [nnnorm]; rfl
.lake/packages/mathlib/Mathlib/Topology/MetricSpace/Pseudo/Defs.lean:673:  Metric.mk_uniformity_basis (fun _ => Rat.cast_pos.2) fun _ε hε =>
.lake/packages/mathlib/Mathlib/Topology/MetricSpace/Pseudo/Defs.lean:675:    ⟨r, Rat.cast_pos.1 hr0, hrε.le⟩
.lake/packages/mathlib/Mathlib/Analysis/RCLike/Basic.lean:581:lemma ofReal_nnratCast (q : ℚ≥0) : ((q : ℝ) : K) = q := map_nnratCast (algebraMap ℝ K) _
.lake/packages/mathlib/Mathlib/Analysis/RCLike/Basic.lean:618:theorem ofReal_ratCast (n : ℚ) : ((n : ℝ) : K) = n :=
.lake/packages/mathlib/Mathlib/Analysis/RCLike/Basic.lean:619:  map_ratCast _ n
.lake/packages/mathlib/Mathlib/Analysis/RCLike/Basic.lean:622:theorem ratCast_re (q : ℚ) : re (q : K) = q := by rw [← ofReal_ratCast, ofReal_re]
.lake/packages/mathlib/Mathlib/Analysis/RCLike/Basic.lean:625:theorem ratCast_im (q : ℚ) : im (q : K) = 0 := by rw [← ofReal_ratCast, ofReal_im]
.lake/packages/mathlib/Mathlib/Analysis/RCLike/Basic.lean:651:lemma norm_nnratCast (q : ℚ≥0) : ‖(q : K)‖ = q := by
.lake/packages/mathlib/Mathlib/Analysis/RCLike/Basic.lean:652:  rw [← ofReal_nnratCast]; exact norm_of_nonneg q.cast_nonneg
.lake/packages/mathlib/Mathlib/Analysis/RCLike/Basic.lean:655:lemma nnnorm_nnratCast (q : ℚ≥0) : ‖(q : K)‖₊ = q := by simp [nnnorm]; rfl
.lake/packages/mathlib/Mathlib/Analysis/RCLike/Basic.lean:779:  simpa [NNRat.cast_smul_eq_nnqsmul] using norm_smul (q : K) x
.lake/packages/mathlib/Mathlib/Analysis/RCLike/Basic.lean:783:  simpa [NNRat.cast_smul_eq_nnqsmul] using nnnorm_smul (q : K) x
.lake/packages/mathlib/Mathlib/Analysis/RCLike/Inner.lean:55:  simp [wInner, smul_sum, ← NNRat.cast_smul_eq_nnqsmul ℝ]
.lake/packages/mathlib/Mathlib/Analysis/RCLike/Inner.lean:105:  simp [wInner, expect, smul_sum, ← NNRat.cast_smul_eq_nnqsmul ℝ]
.lake/packages/mathlib/Mathlib/Analysis/RCLike/Inner.lean:151:      simpa [wInner_cWeight_eq_smul_wInner_one, ← NNRat.cast_smul_eq_nnqsmul 𝕜] using hinner
.lake/packages/mathlib/Mathlib/Topology/MetricSpace/ProperSpace/Real.lean:34:  have : SeparableSpace EReal := ⟨⟨_, countable_range _, denseRange_ratCast⟩⟩
.lake/packages/mathlib/Mathlib/Analysis/Normed/Group/Real.lean:85:lemma norm_nnratCast (q : ℚ≥0) : ‖(q : ℝ)‖ = q := norm_of_nonneg q.cast_nonneg
.lake/packages/mathlib/Mathlib/Analysis/Normed/Group/Real.lean:88:lemma nnnorm_nnratCast (q : ℚ≥0) : ‖(q : ℝ)‖₊ = q := by
.lake/packages/mathlib/Mathlib/Analysis/InnerProductSpace/OfNorm.lean:176:  · simp only [Function.comp_apply, RCLike.ofReal_ratCast, rat_prop _ _]

exec
/usr/local/bin/zsh -lc 'rg -n "class LinearOrderedField|structure LinearOrderedField|def LinearOrderedField|abbrev LinearOrderedField|class OrderTopology|structure OrderTopology|def OrderTopology|abbrev OrderTopology" .lake/packages/mathlib/Mathlib .lake/packages/Qq .lake/packages | head -50' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean
 succeeded in 171ms:
.lake/packages/mathlib/Mathlib/Topology/Order/Basic.lean:79:class OrderTopology (α : Type*) [t : TopologicalSpace α] [Preorder α] : Prop where
.lake/packages/mathlib/Mathlib/Topology/Order/Basic.lean:79:class OrderTopology (α : Type*) [t : TopologicalSpace α] [Preorder α] : Prop where

exec
/usr/local/bin/zsh -lc "printf '#check LinearOrderedField\\n#check OrderTopology\\n#check CompleteSpace\\n#check TopologicalSpace\\n' | lake env lean --stdin" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean
 exited 1 in 23375ms:
<stdin>:1:7: error(lean.unknownIdentifier): Unknown identifier `LinearOrderedField`
<stdin>:2:7: error(lean.unknownIdentifier): Unknown identifier `OrderTopology`
<stdin>:3:7: error(lean.unknownIdentifier): Unknown identifier `CompleteSpace`
<stdin>:4:7: error(lean.unknownIdentifier): Unknown identifier `TopologicalSpace`

exec
/usr/local/bin/zsh -lc "printf 'import Mathlib.Topology.MetricSpace.Cauchy\\nimport Mathlib.Analysis.SpecificLimits.Basic\\nimport Mathlib.Data.Real.Basic\\n#check LinearOrderedField\\n#check OrderTopology\\n#check CompleteSpace\\n#check TopologicalSpace\\n#check Real.instDivInvMonoid\\n' | lake env lean --stdin" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean
 exited 1 in 25052ms:
<stdin>:4:7: error(lean.unknownIdentifier): Unknown identifier `LinearOrderedField`
OrderTopology.{u_1} (α : Type u_1) [t : TopologicalSpace α] [Preorder α] : Prop
CompleteSpace.{u} (α : Type u) [UniformSpace α] : Prop
TopologicalSpace.{u} (X : Type u) : Type u
Real.instDivInvMonoid : DivInvMonoid ℝ

exec
/usr/local/bin/zsh -lc 'rg -n "class .*Ordered.*Field|abbrev .*Ordered.*Field|structure .*Ordered.*Field|OrderedField|LinearOrdered" .lake/packages/mathlib/Mathlib/Algebra .lake/packages/mathlib/Mathlib/Order .lake/packages/mathlib/Mathlib/Data | head -120' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean
 succeeded in 0ms:
.lake/packages/mathlib/Mathlib/Data/EReal/Operations.lean:18:The construction of `EReal` as `WithBot (WithTop ℝ)` endows a `LinearOrderedAddCommMonoid` structure
.lake/packages/mathlib/Mathlib/Algebra/ContinuedFractions/Computation/ApproximationCorollaries.lean:121:  simpa [LinearOrderedAddCommGroup.tendsto_nhds, abs_sub_comm] using of_convergence_epsilon v
.lake/packages/mathlib/Mathlib/Data/ENNReal/Basic.lean:170:noncomputable instance : LinearOrderedAddCommMonoidWithTop ℝ≥0∞ :=
.lake/packages/mathlib/Mathlib/Data/ENNReal/Basic.lean:171:  inferInstanceAs (LinearOrderedAddCommMonoidWithTop (WithTop ℝ≥0))
.lake/packages/mathlib/Mathlib/Order/Interval/Set/OrdConnected.lean:18:`LinearOrderedField`, then this condition is also equivalent to `Convex α s`.
.lake/packages/mathlib/Mathlib/Order/Interval/Set/Defs.lean:86:`LinearOrderedField`, then this condition is also equivalent to `Convex α s`. -/
.lake/packages/mathlib/Mathlib/Data/Sign/Basic.lean:96:section LinearOrderedRing
.lake/packages/mathlib/Mathlib/Data/Sign/Basic.lean:132:end LinearOrderedRing
.lake/packages/mathlib/Mathlib/Data/Sign/Basic.lean:134:section LinearOrderedAddCommGroup
.lake/packages/mathlib/Mathlib/Data/Sign/Basic.lean:148:end LinearOrderedAddCommGroup
.lake/packages/mathlib/Mathlib/Order/Filter/AtTopBot/Ring.lean:70:section LinearOrderedSemiring
.lake/packages/mathlib/Mathlib/Order/Filter/AtTopBot/Ring.lean:88:end LinearOrderedSemiring
.lake/packages/mathlib/Mathlib/Order/Filter/AtTopBot/Field.lean:21:section LinearOrderedSemifield
.lake/packages/mathlib/Mathlib/Order/Filter/AtTopBot/Field.lean:109:end LinearOrderedSemifield
.lake/packages/mathlib/Mathlib/Order/Filter/AtTopBot/Field.lean:112:section LinearOrderedField
.lake/packages/mathlib/Mathlib/Order/Filter/AtTopBot/Field.lean:318:end LinearOrderedField
.lake/packages/mathlib/Mathlib/Order/Filter/AtTopBot/Group.lean:134:section LinearOrderedCommGroup
.lake/packages/mathlib/Mathlib/Order/Filter/AtTopBot/Group.lean:158:end LinearOrderedCommGroup
.lake/packages/mathlib/Mathlib/Data/Nat/Cast/Order/Field.lean:13:This file concerns the canonical homomorphism `ℕ → F`, where `F` is a `LinearOrderedSemifield`.
.lake/packages/mathlib/Mathlib/Data/Nat/Cast/Order/Field.lean:25:section LinearOrderedSemifield
.lake/packages/mathlib/Mathlib/Data/Nat/Cast/Order/Field.lean:66:end LinearOrderedSemifield
.lake/packages/mathlib/Mathlib/Data/Nat/Cast/Order/Field.lean:68:section LinearOrderedField
.lake/packages/mathlib/Mathlib/Data/Nat/Cast/Order/Field.lean:80:end LinearOrderedField
.lake/packages/mathlib/Mathlib/Order/Filter/AtTopBot/Archimedean.lean:170:section LinearOrderedSemiring
.lake/packages/mathlib/Mathlib/Order/Filter/AtTopBot/Archimedean.lean:210:end LinearOrderedSemiring
.lake/packages/mathlib/Mathlib/Order/Filter/AtTopBot/Archimedean.lean:212:section LinearOrderedRing
.lake/packages/mathlib/Mathlib/Order/Filter/AtTopBot/Archimedean.lean:217:`LinearOrderedField`s which does not require the `Archimedean` assumption. -/
.lake/packages/mathlib/Mathlib/Order/Filter/AtTopBot/Archimedean.lean:223:`LinearOrderedField`s which does not require the `Archimedean` assumption. -/
.lake/packages/mathlib/Mathlib/Order/Filter/AtTopBot/Archimedean.lean:230:`LinearOrderedField`s which does not require the `Archimedean` assumption. -/
.lake/packages/mathlib/Mathlib/Order/Filter/AtTopBot/Archimedean.lean:235:end LinearOrderedRing
.lake/packages/mathlib/Mathlib/Order/Filter/AtTopBot/Archimedean.lean:237:section LinearOrderedCancelAddCommMonoid
.lake/packages/mathlib/Mathlib/Order/Filter/AtTopBot/Archimedean.lean:247:end LinearOrderedCancelAddCommMonoid
.lake/packages/mathlib/Mathlib/Order/Filter/AtTopBot/Archimedean.lean:249:section LinearOrderedAddCommGroup
.lake/packages/mathlib/Mathlib/Order/Filter/AtTopBot/Archimedean.lean:274:end LinearOrderedAddCommGroup
.lake/packages/mathlib/Mathlib/Algebra/QuadraticDiscriminant.lean:119:section LinearOrderedField
.lake/packages/mathlib/Mathlib/Algebra/QuadraticDiscriminant.lean:165:end LinearOrderedField
.lake/packages/mathlib/Mathlib/Algebra/DirectSum/Internal.lean:429:section LinearOrderedAddCommMonoid
.lake/packages/mathlib/Mathlib/Algebra/DirectSum/Internal.lean:514:end LinearOrderedAddCommMonoid
.lake/packages/mathlib/Mathlib/Algebra/Module/ZLattice/Basic.lean:18:Let `E` be a finite-dimensional vector space over a `NormedLinearOrderedField` `K` with a solid
.lake/packages/mathlib/Mathlib/Algebra/Module/ZLattice/Basic.lean:445:section NormedLinearOrderedField
.lake/packages/mathlib/Mathlib/Algebra/Module/ZLattice/Basic.lean:677:end NormedLinearOrderedField
.lake/packages/mathlib/Mathlib/Algebra/Module/ZLattice/Basic.lean:772:section NormedLinearOrderedField_comap
.lake/packages/mathlib/Mathlib/Algebra/Module/ZLattice/Basic.lean:788:end NormedLinearOrderedField_comap
.lake/packages/mathlib/Mathlib/Data/Rat/Defs.lean:274:-- `LinearOrderedField ℚ` (which implies characteristic zero).
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Cast.lean:72:section LinearOrderedRing
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Cast.lean:109:end LinearOrderedRing
.lake/packages/mathlib/Mathlib/Algebra/Order/Interval/Set/Group.lean:133:section LinearOrderedAddCommGroup
.lake/packages/mathlib/Mathlib/Algebra/Order/Interval/Set/Group.lean:146:end LinearOrderedAddCommGroup
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Unbundled/Basic.lean:47:* `LinearOrderedSemiring`: Nontrivial semiring with a linear order such that `+` respects `≤` and
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Unbundled/Basic.lean:49:* `LinearOrderedCommSemiring`: Nontrivial commutative semiring with a linear order such that `+`
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Unbundled/Basic.lean:51:* `LinearOrderedRing`: Nontrivial ring with a linear order such that `+` respects `≤` and `*`
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Unbundled/Basic.lean:53:* `LinearOrderedCommRing`: Nontrivial commutative ring with a linear order such that `+` respects
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Unbundled/Basic.lean:91:* `LinearOrderedSemiring`
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Unbundled/Basic.lean:93:  - `LinearOrderedAddCommMonoid` & multiplication & nontriviality & `*` respects `<`
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Unbundled/Basic.lean:94:* `LinearOrderedCommSemiring`
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Unbundled/Basic.lean:96:  - `LinearOrderedSemiring` & commutativity of multiplication
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Unbundled/Basic.lean:97:* `LinearOrderedRing`
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Unbundled/Basic.lean:99:  - `LinearOrderedSemiring` & additive inverses
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Unbundled/Basic.lean:100:  - `LinearOrderedAddCommGroup` & multiplication & `*` respects `<`
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Unbundled/Basic.lean:102:* `LinearOrderedCommRing`
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Unbundled/Basic.lean:104:  - `LinearOrderedRing` & commutativity of multiplication
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Unbundled/Basic.lean:105:  - `LinearOrderedCommSemiring` & additive inverses
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Unbundled/Basic.lean:411:section LinearOrderedSemiring
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Unbundled/Basic.lean:584:/-- Out of three elements of a `LinearOrderedRing`, two must have the same sign. -/
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Unbundled/Basic.lean:742:end LinearOrderedSemiring
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Unbundled/Basic.lean:744:section LinearOrderedCommSemiring
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Unbundled/Basic.lean:790:end LinearOrderedCommSemiring
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Unbundled/Basic.lean:792:section LinearOrderedRing
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Unbundled/Basic.lean:861:end LinearOrderedRing
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Unbundled/Rat.lean:20:For the bundled `LinearOrderedCommRing` instance on `ℚ`, see `Algebra.Order.Ring.Rat`.
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Abs.lean:24:section LinearOrderedAddCommGroup
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Abs.lean:35:end LinearOrderedAddCommGroup
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Abs.lean:40:section LinearOrderedRing
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Abs.lean:85:end LinearOrderedRing
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Abs.lean:154:section LinearOrderedCommRing
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Abs.lean:194:end LinearOrderedCommRing
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Abs.lean:221:section LinearOrderedRing
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Abs.lean:250:end LinearOrderedRing
.lake/packages/mathlib/Mathlib/Data/Rat/Cast/Order.lean:27:section LinearOrderedField
.lake/packages/mathlib/Mathlib/Data/Rat/Cast/Order.lean:142:end LinearOrderedField
.lake/packages/mathlib/Mathlib/Algebra/Order/Archimedean/Basic.lean:191:section LinearOrderedSemiring
.lake/packages/mathlib/Mathlib/Algebra/Order/Archimedean/Basic.lean:208:end LinearOrderedSemiring
.lake/packages/mathlib/Mathlib/Algebra/Order/Archimedean/Basic.lean:210:section LinearOrderedSemifield
.lake/packages/mathlib/Mathlib/Algebra/Order/Archimedean/Basic.lean:307:end LinearOrderedSemifield
.lake/packages/mathlib/Mathlib/Algebra/Order/Archimedean/Basic.lean:309:section LinearOrderedField
.lake/packages/mathlib/Mathlib/Algebra/Order/Archimedean/Basic.lean:448:end LinearOrderedField
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Defs.lean:47:* `LinearOrderedSemiring`: Nontrivial semiring with a linear order such that `+` respects `≤` and
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Defs.lean:49:* `LinearOrderedCommSemiring`: Nontrivial commutative semiring with a linear order such that `+`
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Defs.lean:51:* `LinearOrderedRing`: Nontrivial ring with a linear order such that `+` respects `≤` and `*`
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Defs.lean:53:* `LinearOrderedCommRing`: Nontrivial commutative ring with a linear order such that `+` respects
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Defs.lean:89:* `LinearOrderedSemiring`
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Defs.lean:91:  - `LinearOrderedAddCommMonoid` & multiplication & nontriviality & `*` respects `<`
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Defs.lean:92:* `LinearOrderedCommSemiring`
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Defs.lean:94:  - `LinearOrderedSemiring` & commutativity of multiplication
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Defs.lean:95:* `LinearOrderedRing`
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Defs.lean:97:  - `LinearOrderedSemiring` & additive inverses
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Defs.lean:98:  - `LinearOrderedAddCommGroup` & multiplication & `*` respects `<`
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Defs.lean:100:* `LinearOrderedCommRing`
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Defs.lean:102:  - `LinearOrderedRing` & commutativity of multiplication
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Defs.lean:103:  - `LinearOrderedCommSemiring` & additive inverses
.lake/packages/mathlib/Mathlib/Algebra/Order/Monovary.lean:140:section LinearOrderedCommGroup
.lake/packages/mathlib/Mathlib/Algebra/Order/Monovary.lean:188:end LinearOrderedCommGroup
.lake/packages/mathlib/Mathlib/Algebra/Order/Monovary.lean:224:section LinearOrderedSemiring
.lake/packages/mathlib/Mathlib/Algebra/Order/Monovary.lean:254:end LinearOrderedSemiring
.lake/packages/mathlib/Mathlib/Algebra/Order/Monovary.lean:256:section LinearOrderedSemifield
.lake/packages/mathlib/Mathlib/Algebra/Order/Monovary.lean:360:end LinearOrderedSemifield
.lake/packages/mathlib/Mathlib/Algebra/Order/Monovary.lean:364:section LinearOrderedAddCommGroup
.lake/packages/mathlib/Mathlib/Algebra/Order/Monovary.lean:419:end LinearOrderedAddCommGroup
.lake/packages/mathlib/Mathlib/Algebra/Order/Monovary.lean:421:section LinearOrderedRing
.lake/packages/mathlib/Mathlib/Algebra/Order/Monovary.lean:469:end LinearOrderedRing
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Basic.lean:76:section LinearOrderedSemiring
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Basic.lean:99:The slightly unusual typeclass assumptions `[LinearOrderedSemiring R] [ExistsAddOfLE R]` cover two
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Basic.lean:101:* `[LinearOrderedRing R]`, e.g. `ℤ`, `ℚ` or `ℝ`
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Basic.lean:102:* `[CanonicallyLinearOrderedSemiring R]` (although we don't actually have this typeclass), e.g. `ℕ`,
.lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Basic.lean:215:end LinearOrderedSemiring
.lake/packages/mathlib/Mathlib/Algebra/Order/Round.lean:39:section LinearOrderedRing
.lake/packages/mathlib/Mathlib/Algebra/Order/Round.lean:170:end LinearOrderedRing
.lake/packages/mathlib/Mathlib/Algebra/Order/Round.lean:172:section LinearOrderedField
.lake/packages/mathlib/Mathlib/Algebra/Order/Round.lean:218:end LinearOrderedField
.lake/packages/mathlib/Mathlib/Data/ENat/Basic.lean:48:  AddMonoidWithOne, CommSemiring, LinearOrderedAddCommMonoidWithTop,

exec
/usr/local/bin/zsh -lc "sed -n '1,90p' .lake/packages/mathlib/Mathlib/Data/Rat/Cast/Order.lean && sed -n '1,140p' .lake/packages/mathlib/Mathlib/Algebra/Order/Ring/Defs.lean" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean
 succeeded in 0ms:
/-
Copyright (c) 2019 Johannes Hölzl. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Johannes Hölzl, Mario Carneiro
-/
module

public import Mathlib.Algebra.Order.Field.Rat
public import Mathlib.Data.Rat.Cast.CharZero
public import Mathlib.Tactic.Positivity.Core

/-!
# Casts of rational numbers into linear ordered fields.
-/

@[expose] public section

variable {F ι α β : Type*}

namespace Rat
variable {p q : ℚ}

@[simp]
theorem castHom_rat : castHom ℚ = RingHom.id ℚ :=
  RingHom.ext cast_id

section LinearOrderedField

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

theorem cast_pos_of_pos (hq : 0 < q) : (0 : K) < q := by
  rw [Rat.cast_def]
  exact div_pos (Int.cast_pos.2 <| num_pos.2 hq) (Nat.cast_pos.2 q.pos)

@[gcongr, mono]
theorem cast_strictMono : StrictMono ((↑) : ℚ → K) := fun p q => by
  simpa only [sub_pos, cast_sub] using cast_pos_of_pos (K := K) (q := q - p)

@[gcongr, mono]
theorem cast_mono : Monotone ((↑) : ℚ → K) :=
  cast_strictMono.monotone

/-- Coercion from `ℚ` as an order embedding. -/
@[simps!]
def castOrderEmbedding : ℚ ↪o K :=
  OrderEmbedding.ofStrictMono (↑) cast_strictMono

@[simp, norm_cast] lemma cast_le : (p : K) ≤ q ↔ p ≤ q := castOrderEmbedding.le_iff_le

@[simp, norm_cast] lemma cast_lt : (p : K) < q ↔ p < q := cast_strictMono.lt_iff_lt

@[simp] lemma cast_nonneg : 0 ≤ (q : K) ↔ 0 ≤ q := by norm_cast

@[simp] lemma cast_nonpos : (q : K) ≤ 0 ↔ q ≤ 0 := by norm_cast

@[simp] lemma cast_pos : (0 : K) < q ↔ 0 < q := by norm_cast

@[simp] lemma cast_lt_zero : (q : K) < 0 ↔ q < 0 := by norm_cast

@[simp, norm_cast]
theorem cast_le_natCast {m : ℚ} {n : ℕ} : (m : K) ≤ n ↔ m ≤ (n : ℚ) := by
  rw [← cast_le (K := K), cast_natCast]

@[simp, norm_cast]
theorem natCast_le_cast {m : ℕ} {n : ℚ} : (m : K) ≤ n ↔ (m : ℚ) ≤ n := by
  rw [← cast_le (K := K), cast_natCast]

@[simp, norm_cast]
theorem cast_le_intCast {m : ℚ} {n : ℤ} : (m : K) ≤ n ↔ m ≤ (n : ℚ) := by
  rw [← cast_le (K := K), cast_intCast]

@[simp, norm_cast]
theorem intCast_le_cast {m : ℤ} {n : ℚ} : (m : K) ≤ n ↔ (m : ℚ) ≤ n := by
  rw [← cast_le (K := K), cast_intCast]

@[simp, norm_cast]
theorem cast_lt_natCast {m : ℚ} {n : ℕ} : (m : K) < n ↔ m < (n : ℚ) := by
  rw [← cast_lt (K := K), cast_natCast]

@[simp, norm_cast]
theorem natCast_lt_cast {m : ℕ} {n : ℚ} : (m : K) < n ↔ (m : ℚ) < n := by
  rw [← cast_lt (K := K), cast_natCast]

@[simp, norm_cast]
theorem cast_lt_intCast {m : ℚ} {n : ℤ} : (m : K) < n ↔ m < (n : ℚ) := by
  rw [← cast_lt (K := K), cast_intCast]

@[simp, norm_cast]
theorem intCast_lt_cast {m : ℤ} {n : ℚ} : (m : K) < n ↔ (m : ℚ) < n := by
  rw [← cast_lt (K := K), cast_intCast]
/-
Copyright (c) 2016 Jeremy Avigad. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Jeremy Avigad, Leonardo de Moura, Mario Carneiro, Yaël Dillies, Yuyang Zhao
-/
module

public import Mathlib.Algebra.Order.Ring.Unbundled.Basic
public import Mathlib.Algebra.CharZero.Defs
public import Mathlib.Algebra.Order.Group.Defs
public import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
public import Mathlib.Algebra.Order.Monoid.NatCast
public import Mathlib.Algebra.Order.Monoid.Unbundled.MinMax
public import Mathlib.Algebra.Ring.Defs
public import Mathlib.Algebra.Ring.GrindInstances
public import Mathlib.Tactic.Tauto
public import Mathlib.Algebra.Order.Monoid.Unbundled.ExistsOfLE

/-!
# Ordered rings and semirings

This file develops the basics of ordered (semi)rings.

Each typeclass here comprises
* an algebraic class (`Semiring`, `CommSemiring`, `Ring`, `CommRing`)
* an order class (`PartialOrder`, `LinearOrder`)
* assumptions on how both interact ((strict) monotonicity, canonicity)

For short,
* "`+` respects `≤`" means "monotonicity of addition"
* "`+` respects `<`" means "strict monotonicity of addition"
* "`*` respects `≤`" means "monotonicity of multiplication by a nonnegative number".
* "`*` respects `<`" means "strict monotonicity of multiplication by a positive number".

## Typeclasses

* `OrderedSemiring`: Semiring with a partial order such that `+` and `*` respect `≤`.
* `StrictOrderedSemiring`: Nontrivial semiring with a partial order such that `+` and `*` respects
  `<`.
* `OrderedCommSemiring`: Commutative semiring with a partial order such that `+` and `*` respect
  `≤`.
* `StrictOrderedCommSemiring`: Nontrivial commutative semiring with a partial order such that `+`
  and `*` respect `<`.
* `OrderedRing`: Ring with a partial order such that `+` respects `≤` and `*` respects `<`.
* `OrderedCommRing`: Commutative ring with a partial order such that `+` respects `≤` and
  `*` respects `<`.
* `LinearOrderedSemiring`: Nontrivial semiring with a linear order such that `+` respects `≤` and
  `*` respects `<`.
* `LinearOrderedCommSemiring`: Nontrivial commutative semiring with a linear order such that `+`
  respects `≤` and `*` respects `<`.
* `LinearOrderedRing`: Nontrivial ring with a linear order such that `+` respects `≤` and `*`
  respects `<`.
* `LinearOrderedCommRing`: Nontrivial commutative ring with a linear order such that `+` respects
  `≤` and `*` respects `<`.

## Hierarchy

The hardest part of proving order lemmas might be to figure out the correct generality and its
corresponding typeclass. Here's an attempt at demystifying it. For each typeclass, we list its
immediate predecessors and what conditions are added to each of them.

* `OrderedSemiring`
  - `OrderedAddCommMonoid` & multiplication & `*` respects `≤`
  - `Semiring` & partial order structure & `+` respects `≤` & `*` respects `≤`
* `StrictOrderedSemiring`
  - `OrderedCancelAddCommMonoid` & multiplication & `*` respects `<` & nontriviality
  - `OrderedSemiring` & `+` respects `<` & `*` respects `<` & nontriviality
* `OrderedCommSemiring`
  - `OrderedSemiring` & commutativity of multiplication
  - `CommSemiring` & partial order structure & `+` respects `≤` & `*` respects `<`
* `StrictOrderedCommSemiring`
  - `StrictOrderedSemiring` & commutativity of multiplication
  - `OrderedCommSemiring` & `+` respects `<` & `*` respects `<` & nontriviality
* `OrderedRing`
  - `OrderedSemiring` & additive inverses
  - `OrderedAddCommGroup` & multiplication & `*` respects `<`
  - `Ring` & partial order structure & `+` respects `≤` & `*` respects `<`
* `StrictOrderedRing`
  - `StrictOrderedSemiring` & additive inverses
  - `OrderedSemiring` & `+` respects `<` & `*` respects `<` & nontriviality
* `OrderedCommRing`
  - `OrderedRing` & commutativity of multiplication
  - `OrderedCommSemiring` & additive inverses
  - `CommRing` & partial order structure & `+` respects `≤` & `*` respects `<`
* `StrictOrderedCommRing`
  - `StrictOrderedCommSemiring` & additive inverses
  - `StrictOrderedRing` & commutativity of multiplication
  - `OrderedCommRing` & `+` respects `<` & `*` respects `<` & nontriviality
* `LinearOrderedSemiring`
  - `StrictOrderedSemiring` & totality of the order
  - `LinearOrderedAddCommMonoid` & multiplication & nontriviality & `*` respects `<`
* `LinearOrderedCommSemiring`
  - `StrictOrderedCommSemiring` & totality of the order
  - `LinearOrderedSemiring` & commutativity of multiplication
* `LinearOrderedRing`
  - `StrictOrderedRing` & totality of the order
  - `LinearOrderedSemiring` & additive inverses
  - `LinearOrderedAddCommGroup` & multiplication & `*` respects `<`
  - `Ring` & `IsDomain` & linear order structure
* `LinearOrderedCommRing`
  - `StrictOrderedCommRing` & totality of the order
  - `LinearOrderedRing` & commutativity of multiplication
  - `LinearOrderedCommSemiring` & additive inverses
  - `CommRing` & `IsDomain` & linear order structure
-/

public section

assert_not_exists MonoidHom

open Function

universe u

variable {R : Type u}

-- TODO: assume weaker typeclasses

/-- An ordered semiring is a semiring with a partial order such that addition is monotone and
multiplication by a nonnegative number is monotone. -/
class IsOrderedRing (R : Type*) [Semiring R] [PartialOrder R] extends
    IsOrderedAddMonoid R, ZeroLEOneClass R, PosMulMono R, MulPosMono R where

-- See note [lower instance priority]
attribute [instance 100] IsOrderedRing.toZeroLEOneClass
attribute [instance 200] IsOrderedRing.toPosMulMono
attribute [instance 200] IsOrderedRing.toMulPosMono

/-- A strict ordered semiring is a nontrivial semiring with a partial order such that addition is
strictly monotone and multiplication by a positive number is strictly monotone. -/
class IsStrictOrderedRing (R : Type*) [Semiring R] [PartialOrder R] extends
    IsOrderedCancelAddMonoid R, ZeroLEOneClass R, Nontrivial R, PosMulStrictMono R,
    MulPosStrictMono R where

-- See note [lower instance priority]
attribute [instance 100] IsStrictOrderedRing.toZeroLEOneClass
attribute [instance 100] IsStrictOrderedRing.toNontrivial
attribute [instance 200] IsStrictOrderedRing.toPosMulStrictMono
attribute [instance 200] IsStrictOrderedRing.toMulPosStrictMono


exec
/usr/local/bin/zsh -lc "sed 's/"'^def mulBudget/noncomputable def mulBudget/; s/'"\\[LinearOrderedField F\\]/[Field F] [LinearOrder F] [IsStrictOrderedRing F]/; s/\\[CompleteSpace F\\]/[UniformSpace F] [CompleteSpace F]/' InfraCauchyReals.lean | lake env lean --stdin" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean
 succeeded in 24394ms:
<stdin>:89:8: warning: declaration uses `sorry`

exec
/usr/local/bin/zsh -lc 'rg -n "class UniformSpace|structure UniformSpace|toTopologicalSpace" .lake/packages/mathlib/Mathlib/Topology/UniformSpace/Basic.lean .lake/packages/mathlib/Mathlib/Topology/UniformSpace/Defs.lean .lake/packages/mathlib/Mathlib/Topology/Basic.lean | head -80' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean
 succeeded in 0ms:
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Basic.lean:354:  ⟨{  toTopologicalSpace := ⊥
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Basic.lean:367:      toTopologicalSpace := u₁.toTopologicalSpace ⊓ u₂.toTopologicalSpace
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Basic.lean:369:        rw [@nhds_inf _ u₁.toTopologicalSpace _, @nhds_eq_comap_uniformity _ u₁,
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Basic.lean:420:  toTopologicalSpace := u.toTopologicalSpace.induced f
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Basic.lean:476:    @nhds _ (@UniformSpace.toTopologicalSpace _ u₁) a ≤
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Basic.lean:477:      @nhds _ (@UniformSpace.toTopologicalSpace _ u₂) a := by
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Basic.lean:480:theorem toTopologicalSpace_mono {u₁ u₂ : UniformSpace α} (h : u₁ ≤ u₂) :
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Basic.lean:481:    @UniformSpace.toTopologicalSpace _ u₁ ≤ @UniformSpace.toTopologicalSpace _ u₂ :=
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Basic.lean:484:theorem toTopologicalSpace_comap {f : α → β} {u : UniformSpace β} :
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Basic.lean:485:    @UniformSpace.toTopologicalSpace _ (UniformSpace.comap f u) =
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Basic.lean:486:      TopologicalSpace.induced f (@UniformSpace.toTopologicalSpace β u) :=
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Basic.lean:497:theorem toTopologicalSpace_bot : @UniformSpace.toTopologicalSpace α ⊥ = ⊥ := rfl
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Basic.lean:499:theorem toTopologicalSpace_top : @UniformSpace.toTopologicalSpace α ⊤ = ⊤ := rfl
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Basic.lean:501:theorem toTopologicalSpace_iInf {ι : Sort*} {u : ι → UniformSpace α} :
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Basic.lean:502:    (iInf u).toTopologicalSpace = ⨅ i, (u i).toTopologicalSpace :=
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Basic.lean:506:theorem toTopologicalSpace_sInf {s : Set (UniformSpace α)} :
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Basic.lean:507:    (sInf s).toTopologicalSpace = ⨅ i ∈ s, @UniformSpace.toTopologicalSpace α i := by
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Basic.lean:509:  simp only [← toTopologicalSpace_iInf]
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Basic.lean:511:theorem toTopologicalSpace_inf {u v : UniformSpace α} :
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Basic.lean:512:    (u ⊓ v).toTopologicalSpace = u.toTopologicalSpace ⊓ v.toTopologicalSpace :=
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Basic.lean:522:  continuous_iff_le_induced.mpr <| UniformSpace.toTopologicalSpace_mono <|
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Basic.lean:730:    (instTopologicalSpaceProd : TopologicalSpace (α × β)) = UniformSpace.toTopologicalSpace := by
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Basic.lean:850:theorem toTopologicalSpace_prod {α} {β} [u : UniformSpace α] [v : UniformSpace β] :
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Basic.lean:851:    @UniformSpace.toTopologicalSpace (α × β) instUniformSpaceProd =
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Basic.lean:852:      @instTopologicalSpaceProd α β u.toTopologicalSpace v.toTopologicalSpace :=
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Basic.lean:931:theorem toTopologicalSpace_subtype [u : UniformSpace α] {p : α → Prop} :
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Basic.lean:932:    @UniformSpace.toTopologicalSpace (Subtype p) instUniformSpaceSubtype =
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Basic.lean:933:      @instTopologicalSpaceSubtype α p u.toTopologicalSpace :=
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Defs.lean:307:structure UniformSpace.Core (α : Type u) where
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Defs.lean:343:def UniformSpace.Core.toTopologicalSpace {α : Type u} (u : UniformSpace.Core α) :
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Defs.lean:351:theorem UniformSpace.Core.nhds_toTopologicalSpace {α : Type u} (u : Core α) (x : α) :
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Defs.lean:352:    @nhds α u.toTopologicalSpace x = comap (Prod.mk x) u.uniformity := by
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Defs.lean:370:class UniformSpace (α : Type u) extends TopologicalSpace α where
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Defs.lean:395:that is equal to `u.toTopologicalSpace`. -/
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Defs.lean:397:    (h : t = u.toTopologicalSpace) : UniformSpace α where
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Defs.lean:399:  toTopologicalSpace := t
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Defs.lean:400:  nhds_eq_comap_uniformity x := by rw [h, u.nhds_toTopologicalSpace]
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Defs.lean:416:theorem UniformSpace.toCore_toTopologicalSpace (u : UniformSpace α) :
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Defs.lean:417:    u.toCore.toTopologicalSpace = u.toTopologicalSpace :=
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Defs.lean:419:    rw [u.nhds_eq_comap_uniformity, u.toCore.nhds_toTopologicalSpace]
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Defs.lean:427:  have : u₁.toTopologicalSpace = u₂.toTopologicalSpace := TopologicalSpace.ext_nhds fun x ↦ by
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Defs.lean:437:    (h : t = u.toCore.toTopologicalSpace) : .ofCoreEq u.toCore t h = u :=
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Defs.lean:443:    (h : i = u.toTopologicalSpace) : UniformSpace α where
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Defs.lean:445:  toTopologicalSpace := i
.lake/packages/mathlib/Mathlib/Topology/UniformSpace/Defs.lean:449:    (h : i = u.toTopologicalSpace) : u.replaceTopology h = u :=

exec
/usr/local/bin/zsh -lc "printf 'import Mathlib.Topology.MetricSpace.Cauchy\\nimport Mathlib.Analysis.SpecificLimits.Basic\\nimport Mathlib.Data.Real.Basic\\n\\ntheorem t (F : Type*) [Field F] [LinearOrder F] [IsStrictOrderedRing F] [TopologicalSpace F] [OrderTopology F] [CompleteSpace F] : True := by trivial\\n#print t\\n' | lake env lean --stdin" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean
 exited 1 in 24327ms:
<stdin>:5:112: error(lean.synthInstanceFailed): failed to synthesize instance of type class
  UniformSpace F

Hint: Type class instance resolution failures can be inspected with the `set_option trace.Meta.synthInstance true` command.
<stdin>:6:7: error(lean.unknownIdentifier): Unknown constant `t`

exec
/usr/local/bin/zsh -lc "sed -n '1,90p' .lake/packages/mathlib/Mathlib/Data/Real/Hom.lean" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean
 succeeded in 0ms:
/-
Copyright (c) 2024 Alex J. Best. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Alex J. Best
-/
module

public import Mathlib.Algebra.Order.Archimedean.Hom  -- shake: keep (Subsingleton (ℝ →+*o ℝ)), cf. lean#13417
public import Mathlib.Data.Real.Sqrt
import Mathlib.Algebra.Order.CompleteField

/-!
# Uniqueness of ring homomorphisms to the real numbers

This file contains results about ring homomorphisms to `ℝ`.

## Main results

* `Real.nonemptyOrderRingHom`: For any archimedean ordered field `α`, there exists
  a monotone ring homomorphism `α →+*o ℝ`.
* `Real.RingHom.unique`: There exists no nontrivial ring homomorphism `ℝ →+* ℝ`.
-/

public section

-- Note that we already know `Subsingleton (α →+*o ℝ)` here.
-- We intentionally do not define instance `Unique (α →+*o ℝ)` to avoid instance diamonds.
instance Real.nonemptyOrderRingHom (α : Type*)
    [Field α] [LinearOrder α] [IsStrictOrderedRing α] [Archimedean α] : Nonempty (α →+*o ℝ) :=
  ⟨ConditionallyCompleteLinearOrderedField.inducedOrderRingHom α ℝ⟩

theorem ringHom_monotone {R S : Type*} [Ring R] [PartialOrder R] [IsOrderedAddMonoid R]
    [Ring S] [LinearOrder S] [IsOrderedAddMonoid S] [PosMulMono S]
    (hR : ∀ r : R, 0 ≤ r → IsSquare r) (f : R →+* S) : Monotone f :=
  (monotone_iff_map_nonneg f).2 fun r h => by
    obtain ⟨s, rfl⟩ := hR r h; rw [map_mul]; apply mul_self_nonneg

/-- There exists no nontrivial ring homomorphism `ℝ →+* ℝ`. -/
instance Real.RingHom.unique : Unique (ℝ →+* ℝ) where
  default := RingHom.id ℝ
  uniq f := congr_arg OrderRingHom.toRingHom (@Subsingleton.elim (ℝ →+*o ℝ) _
      ⟨f, ringHom_monotone (fun _ ↦ Real.isSquare_iff.mpr) f⟩ default)

@[simp]
theorem Real.ringHom_apply {F : Type*} [FunLike F ℝ ℝ] [RingHomClass F ℝ ℝ] (f : F) (r : ℝ) :
    f r = r :=
  DFunLike.congr_fun (Unique.eq_default (RingHomClass.toRingHom f)) r

codex
I verified the local file. The non-`sorry` proofs typecheck after the `mulBudget` computability fix; the original file fails at the two reported declaration-level errors.

1. `closeR`: valid. Proven by definition; no failing step. The definition is mathematically fine.

2. `closeR_sym`: valid. Proven; no failing step. `abs_sub_comm` exactly proves symmetry. Submitted proof is acceptable.

3. `closeR_triangle`: valid. Proven; no failing step. The proof reduces to `|u - w| ≤ |u - v| + |v - w|` and `linarith`. The theorem is true.

4. `closeR_mono`: valid. Proven; no failing step. From `|u - v| < ε` and `ε ≤ δ`, `linarith` proves `|u - v| < δ`.

5. `closeR_round`: valid. Proven; no failing step. The chosen midpoint precision works, and the reverse direction is direct monotonicity. The theorem is true.

6. `mulBudget`: invalid as submitted. Minimal failing step: line 70 declaration compilation. Exact reason: division on `ℝ` depends on noncomputable `Real.instDivInvMonoid`. The definition is mathematically fine. Minimal repair:
```lean
noncomputable def mulBudget (ε B_x B_y : ℝ) : ℝ × ℝ :=
  (ε / (3 * (B_y + 1)), ε / (3 * (B_x + 1)))
```

7. `mulBudget_pos`: valid, dependency-blocked by `mulBudget`. The proof itself is correct once `mulBudget` is marked `noncomputable`: `hBy` and `hBx` make the denominators positive, then `div_pos hε` applies.

8. `real_universal`: incomplete by design, but the declaration header also needs repair before the intended `sorry` stub compiles. Minimal failing step: line 89, `[LinearOrderedField F]`; in this Mathlib snapshot the ordered-field assumptions are unbundled. A compiling stub header is:
```lean
theorem real_universal (F : Type*) [Field F] [LinearOrder F] [IsStrictOrderedRing F]
    [TopologicalSpace F] [OrderTopology F] [UniformSpace F] [CompleteSpace F]
    (ι : ℚ →+* F) :
    ∃! (φ : ℝ →+* F), ∀ q : ℚ, φ ((q : ℝ)) = ι q := by
  sorry
```
The proof remains unproven by design. Caution: as a general universal-property statement, this is too broad unless the topology/uniformity and completion hypotheses are made precise. The Mathlib-style theorem should be phrased through `Completion` and uniformly continuous extension, or restricted with appropriate Archimedean/compatible-completion hypotheses.

SUMMARY: 6 valid, 1 invalid, 1 incomplete  
VERDICT: NEEDS_FIX
2026-05-06T05:11:46.709744Z ERROR codex_core::session: failed to record rollout items: thread 019dfbac-87f7-7e81-a0e9-63a0a0560a0c not found
tokens used
184,117
I verified the local file. The non-`sorry` proofs typecheck after the `mulBudget` computability fix; the original file fails at the two reported declaration-level errors.

1. `closeR`: valid. Proven by definition; no failing step. The definition is mathematically fine.

2. `closeR_sym`: valid. Proven; no failing step. `abs_sub_comm` exactly proves symmetry. Submitted proof is acceptable.

3. `closeR_triangle`: valid. Proven; no failing step. The proof reduces to `|u - w| ≤ |u - v| + |v - w|` and `linarith`. The theorem is true.

4. `closeR_mono`: valid. Proven; no failing step. From `|u - v| < ε` and `ε ≤ δ`, `linarith` proves `|u - v| < δ`.

5. `closeR_round`: valid. Proven; no failing step. The chosen midpoint precision works, and the reverse direction is direct monotonicity. The theorem is true.

6. `mulBudget`: invalid as submitted. Minimal failing step: line 70 declaration compilation. Exact reason: division on `ℝ` depends on noncomputable `Real.instDivInvMonoid`. The definition is mathematically fine. Minimal repair:
```lean
noncomputable def mulBudget (ε B_x B_y : ℝ) : ℝ × ℝ :=
  (ε / (3 * (B_y + 1)), ε / (3 * (B_x + 1)))
```

7. `mulBudget_pos`: valid, dependency-blocked by `mulBudget`. The proof itself is correct once `mulBudget` is marked `noncomputable`: `hBy` and `hBx` make the denominators positive, then `div_pos hε` applies.

8. `real_universal`: incomplete by design, but the declaration header also needs repair before the intended `sorry` stub compiles. Minimal failing step: line 89, `[LinearOrderedField F]`; in this Mathlib snapshot the ordered-field assumptions are unbundled. A compiling stub header is:
```lean
theorem real_universal (F : Type*) [Field F] [LinearOrder F] [IsStrictOrderedRing F]
    [TopologicalSpace F] [OrderTopology F] [UniformSpace F] [CompleteSpace F]
    (ι : ℚ →+* F) :
    ∃! (φ : ℝ →+* F), ∀ q : ℚ, φ ((q : ℝ)) = ι q := by
  sorry
```
The proof remains unproven by design. Caution: as a general universal-property statement, this is too broad unless the topology/uniformity and completion hypotheses are made precise. The Mathlib-style theorem should be phrased through `Completion` and uniformly continuous extension, or restricted with appropriate Archimedean/compatible-completion hypotheses.

SUMMARY: 6 valid, 1 invalid, 1 incomplete  
VERDICT: NEEDS_FIX
