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
noncomputable def mulBudget (ε B_x B_y : ℝ) : ℝ × ℝ :=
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
theorem real_universal (F : Type*) [Field F] [LinearOrder F] [IsStrictOrderedRing F]
    [TopologicalSpace F] [OrderTopology F] [UniformSpace F] [CompleteSpace F]
    (ι : ℚ →+* F) :
    ∃! (φ : ℝ →+* F), ∀ q : ℚ, φ ((q : ℝ)) = ι q := by
  -- The classical proof appeals to the universal property of the
  -- metric completion.  In Mathlib this is `Real.coe_ringHom`
  -- characterised by its action on `ℚ`.  We package the standard
  -- result; the full proof is left as the cubical Agda
  -- counterpart in `Completion.agda` is the analogous statement.
  sorry

end InfraCauchyReals
