/-
  InfraMathlibCache.lean
  Empirical validation of Volume IV's pre-warmed Mathlib cache.

  This file is intentionally tiny. The mathematical content is trivial;
  the engineering content is "Mathlib imports succeed and the toolchain
  pin matches".
-/

import Mathlib.Data.Nat.Basic
import Mathlib.Tactic.NormNum

namespace InfraMathlibCache

/-- The Mathlib cache works iff this theorem compiles. -/
theorem cache_works : 2 + 2 = 4 := by rfl

/-- A more interesting check: a Mathlib tactic is in scope. -/
example : (10 : Nat) - 7 = 3 := by norm_num

/-- Sum-of-first-three naturals as a smoke test of Mathlib lemma reuse. -/
theorem sum_three : 1 + 2 + 3 = 6 := by norm_num

end InfraMathlibCache
