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
