OpenAI Codex v0.125.0 (research preview)
--------
workdir: /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
model: gpt-5.5
provider: openai
approval: never
sandbox: read-only
reasoning effort: xhigh
reasoning summaries: none
session id: 019dfbab-8243-7b62-a4fd-c55ff9babe98
--------
user
<task>
Verify the submitted Lean 4 / Mathlib file below. Treat this as a mathematical proof review, not a style review. The project has a working Mathlib snapshot at lean/.lake/packages/mathlib (commit 0f9072d on master, toolchain leanprover/lean4:v4.30.0-rc2).
</task>

<context>
Topic: OQ3 — Directed Univalence for Non-Discrete Types: A No-Go Theorem and a Half-Reduction.

The companion paper does NOT claim full directed univalence. It claims:
- A structural no-go theorem (Theorem 5.1): the GWB four-step pattern cannot be lifted to the Segal universe within TTT alone.
- A half-reduction (Theorem 6.3): DU-Seg implies closure of K_CSS under lax pullback (forward direction of Volume III's conjecture).
- Reverse direction is sharpened to the cosmos-internal Yoneda conjecture (open).

The Lean shadow contains: finite-Segal toy (`fin_dir_univ`, `fin_dir_univ'`) provable by rfl; no-go counterexample data (`parallelPairCounterexample`) by decide; half-reduction as `axiom` (open by design); cosmos-internal Yoneda as a `def Prop` (conjectural).

Allowed prior lemmas: anything in Mathlib master at 0f9072d. Note that Mathlib does NOT yet host (∞,1)-cosmos infrastructure, so KCSS, Seg, etc. ARE meant to be opaque — `axiom` declarations are correct here pending future Mathlib.

When evaluating, distinguish:
- "Valid" = lake builds, theorem statement is reasonable, proof is correct
- "Incomplete" = `axiom` declarations that the paper explicitly identifies as open by design (NOT a failure)
- "Invalid" = statement is false / proof has a real gap

Important: an initial `lake build Oq3DirectedUnivalence` call FAILED with:
  error: Oq3DirectedUnivalence.lean:128:17: Unknown identifier `Function.Bijective`
The file contains NO `import` lines. `Function.Bijective` lives in Mathlib (or Std/Init); without an import the file does not even elaborate. This is a real build failure that must be repaired before the Lean shadow can be considered Valid.
</context>

<proof>
/-
Oq3DirectedUnivalence.lean
==========================

Lean 4 shadow for Volume IV OQ3: Directed Univalence for Non-Discrete Types.

This file is a Lean 4 shadow of the principal results of the paper.  It is
NOT a complete machine-verified proof; it is a structured target consisting
of:

  * The finite-Segal toy theorem (Theorem 4.2 of the paper) at the level of
    Lean records, with `rfl`-level proofs valid for the finite shadow.
  * The half-reduction theorem (Theorem 6.3) stated as a target with
    explicit `axiom` placeholders for the (∞,1)-cosmos infrastructure that
    Mathlib does not yet host.
  * The cosmos-internal Yoneda conjecture (Conjecture 6.4) stated as a
    `def` of `Prop`.
  * The no-go counterexample (Lemma 5.2) recorded as data.

(c) The YonedaAI Collaboration, 2026.
-/

namespace Oq3DirectedUnivalence

/-! ## 1. Finite-Segal toy theorem -/

/-- A finite Segal type, as a finite combinatorial shadow. -/
structure FiniteSegal where
  nObj      : Nat
  homCard   : Nat → Nat → Nat
  compose   : (Nat × Nat × Nat) → (Nat × Nat) → Option Nat

namespace FiniteSegal

/-- The discrete Segal type on `n` objects. -/
def discrete (n : Nat) : FiniteSegal where
  nObj    := n
  homCard := fun i j => if i = j then 1 else 0
  compose := fun (i, _, k) _ => if i = k then some 0 else none

/-- The walking arrow `\\twoI`. -/
def walkingArrow : FiniteSegal where
  nObj    := 2
  homCard := fun i j =>
    match i, j with
    | 0, 0 => 1
    | 0, 1 => 1
    | 1, 0 => 0
    | 1, 1 => 1
    | _, _ => 0
  compose := fun _ _ => none

end FiniteSegal

/-- A functor between finite Segal types. -/
structure SegalFunctor (A B : FiniteSegal) where
  onObj : Nat → Nat
  onMor : (i j : Nat) → Nat → Nat

/-- Directed paths in the finite Segal universe coincide with functors,
    in the finite-shadow representation. -/
def DirectedPath (A B : FiniteSegal) : Type :=
  SegalFunctor A B

/-- The finite directed univalence map. -/
def funtohomFinite {A B : FiniteSegal} (p : DirectedPath A B) : SegalFunctor A B :=
  p

/-- The mapping-cylinder inverse. -/
def homtofunFinite {A B : FiniteSegal} (F : SegalFunctor A B) : DirectedPath A B :=
  F

/-- Theorem 4.2 of the paper, finite version. -/
theorem fin_dir_univ (A B : FiniteSegal) (p : DirectedPath A B) :
    homtofunFinite (funtohomFinite p) = p := by
  rfl

/-- The other roundtrip. -/
theorem fin_dir_univ' (A B : FiniteSegal) (F : SegalFunctor A B) :
    funtohomFinite (homtofunFinite F) = F := by
  rfl

/-! ## 2. The no-go theorem (Theorem 5.1) -/

/-- The no-go fibre counterexample, recorded as data.  This is the finite
    shadow of Lemma 5.2 of the paper: the parallel-pair fibre carries two
    composable fillers for the same composable pair.

    `failsSegal : 2 ≤ numFibreFillers` records that the fibre's
    Hom-cardinality on the relevant composable pair is at least 2,
    breaking Segal contractibility. -/
structure NoGoFibreCounterexample where
  baseSegal       : FiniteSegal
  numFibreFillers : Nat
  failsSegal      : 2 ≤ numFibreFillers

/-- The explicit walking-arrow / parallel-pair witness. -/
def parallelPairCounterexample : NoGoFibreCounterexample where
  baseSegal       := FiniteSegal.walkingArrow
  numFibreFillers := 2
  failsSegal      := by decide

/-! ## 3. The cosmos / category infrastructure axiomatised -/

/-- Placeholder for the `(∞,1)`-cosmos K_CSS of complete Segal spaces.

    Mathlib does not yet host the Riehl--Verity (∞,1)-cosmos formalism, so
    we declare K_CSS as an opaque type. -/
axiom KCSS : Type

/-- Placeholder for the lax fibre operation in K_CSS. -/
axiom laxFibre : KCSS → KCSS → KCSS

/-- Placeholder for the Segal universe `Seg`. -/
axiom Seg : Type

/-- Placeholder for the directed Hom-type in `Seg`. -/
axiom HomSeg : Seg → Seg → Type

/-- Placeholder for the Functor type. -/
axiom FunctorSeg : Seg → Seg → Type

/-- Placeholder for the canonical comparison map `funtohom`. -/
axiom funtohomSeg : (A B : Seg) → HomSeg A B → FunctorSeg A B

/-- The DU-Seg principle as a Prop. -/
def DUSeg : Prop :=
  ∀ (A B : Seg), Function.Bijective (funtohomSeg A B)

/-- Closure of K_CSS under the lax pullback. -/
axiom KCSSClosedUnderLaxPullback : Prop

/-! ## 4. The half-reduction theorem (Theorem 6.3) -/

/-- The half-reduction theorem.  Stated as a target target.  The proof in
    the paper uses Buchholtz--Gratzer cocompleteness which is not yet in
    Mathlib; we therefore state it as an `axiom` to be proved once the
    cosmos infrastructure is available. -/
axiom half_reduction : DUSeg → KCSSClosedUnderLaxPullback

/-- The conjectural reverse direction (Conjecture 6.4).  Stated as a
    `def Prop` to mark its conjectural status.  Lean cannot verify
    conjectures; the surrounding text and Section 6.4 of the paper provide
    the informal justification. -/
def CosmosInternalYoneda : Prop :=
  KCSSClosedUnderLaxPullback → DUSeg

/-! ## 5. Composition: the conjectural full reduction -/

/-- Combining `half_reduction` and `CosmosInternalYoneda` would yield the
    full lax-pullback reduction (an iff).  We state this as a `def`, not a
    theorem: the forward direction is `axiom`-ised and the reverse is
    conjectural. -/
def fullLaxPullbackReduction : Prop :=
  CosmosInternalYoneda

/-! ## 6. The synthetic representation-theoretic corollary -/

/-- Placeholder for the universe of smooth representations. -/
axiom RepSm : Type

/-- The directed structure-identity principle for smooth representations
    (Corollary 7.2 of the paper).  This is a `def Prop` because its proof
    requires `DUSeg` together with the cosmos infrastructure. -/
def DirectedSIPRep : Prop :=
  DUSeg

/-- Statement of Corollary 7.2: under DUSeg, RepSm satisfies the directed
    structure-identity principle.  Stated as `axiom`. -/
axiom rep_theory_corollary : DUSeg → DirectedSIPRep

end Oq3DirectedUnivalence
</proof>

<review_contract>
For each named theorem, def, axiom, or instance, return:
1. Verdict: valid, invalid, or incomplete.
2. Minimal failing step, if any.
3. Exact reason the step fails.
4. Whether the theorem itself appears true.
5. A corrected proof if the theorem is true and the repair is reasonable.
6. If false, give a counterexample or explain what extra hypothesis would make it true.

Treat axioms documented in the paper as "incomplete by design" rather than invalid.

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
I’ll verify this against the local project shape first, then check the submitted declarations one by one against Lean’s import/elaboration requirements. Since the sandbox is read-only, I can inspect and run read-only checks but cannot patch the file in place.
exec
/usr/local/bin/zsh -lc "pwd && rg --files -g 'Oq3DirectedUnivalence.lean' -g 'lakefile.*' -g 'lean-toolchain' -g '*.lean' | sed -n '1,120p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
lean/InfraComparisonLemmas.lean
lean/lakefile.lean
lean/Oq1CubicalZeta.lean
lean/InfraCauchyReals.lean
lean/lean-toolchain
lean/Oq5LanglandsTopos.lean
lean/Vol4.lean
lean/InfraMathlibCache.lean
lean/Oq3DirectedUnivalence.lean

exec
/usr/local/bin/zsh -lc "rg -n \"Oq3DirectedUnivalence|Function\\.Bijective|def DUSeg|axiom half_reduction|namespace Oq3DirectedUnivalence\" /Users/mlong/.codex/memories/MEMORY.md /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4 2>/dev/null" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean/lakefile.lean:17:--   Oq1CubicalZeta, Oq3DirectedUnivalence, Oq5LanglandsTopos,
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean/lakefile.lean:33:lean_lib «Oq3DirectedUnivalence» where
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean/lakefile.lean:34:  roots := #[`Oq3DirectedUnivalence]
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean/Oq3DirectedUnivalence.lean:2:Oq3DirectedUnivalence.lean
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean/Oq3DirectedUnivalence.lean:23:namespace Oq3DirectedUnivalence
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean/Oq3DirectedUnivalence.lean:127:def DUSeg : Prop :=
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean/Oq3DirectedUnivalence.lean:128:  ∀ (A B : Seg), Function.Bijective (funtohomSeg A B)
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean/Oq3DirectedUnivalence.lean:139:axiom half_reduction : DUSeg → KCSSClosedUnderLaxPullback
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean/Oq3DirectedUnivalence.lean:172:end Oq3DirectedUnivalence
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/oq3-directed-univalence.tex:1148:The file \texttt{lean/Oq3DirectedUnivalence.lean} contains:
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/infra-mathlib-cache-lean-codex-review.md:242:./lean/Oq3DirectedUnivalence.lean:101:  failsSegal      := by decide
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/rzk/oq3-directed-univalence/Main.rzk.md:139:The Lean 4 shadow `lean/Oq3DirectedUnivalence.lean` provides parallel
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/oq3-directed-univalence-codex-review-round-1.md:797:   263	no-go theorem; a Lean~4 shadow in \texttt{lean/Oq3DirectedUnivalence.lean}
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/oq3-directed-univalence-codex-review-round-1.md:1678:  1136	The file \texttt{lean/Oq3DirectedUnivalence.lean} contains:
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/oq3-directed-univalence-codex-review-round-1.md:3783:   263	no-go theorem; a Lean~4 shadow in \texttt{lean/Oq3DirectedUnivalence.lean}
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/oq3-directed-univalence-codex-review-round-1.md:4468:263:no-go theorem; a Lean~4 shadow in \texttt{lean/Oq3DirectedUnivalence.lean}
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/oq3-directed-univalence-codex-review-round-1.md:5341:1136:The file \texttt{lean/Oq3DirectedUnivalence.lean} contains:
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/oq3-directed-univalence-codex-review-round-1.md:5809:   Fix: use breakable paths, e.g. `\path{rzk/oq3-directed-univalence/}`, `\path{lean/Oq3DirectedUnivalence.lean}`, `\path{src/oq3-directed-univalence/}`.
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/oq3-directed-univalence-codex-review-round-1.md:5836:   Fix: use breakable paths, e.g. `\path{rzk/oq3-directed-univalence/}`, `\path{lean/Oq3DirectedUnivalence.lean}`, `\path{src/oq3-directed-univalence/}`.
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/oq5-langlands-topos-lean-codex-review.md:333:lean/Oq3DirectedUnivalence.lean
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/oq5-langlands-topos-lean-codex-review.md:359:    17	--   Oq1CubicalZeta, Oq3DirectedUnivalence, Oq5LanglandsTopos,
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/oq5-langlands-topos-lean-codex-review.md:375:    33	lean_lib «Oq3DirectedUnivalence» where
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/oq5-langlands-topos-lean-codex-review.md:376:    34	  roots := #[`Oq3DirectedUnivalence]
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/oq3-directed-univalence-lean-codex-review.md:34:Important: an initial `lake build Oq3DirectedUnivalence` call FAILED with:
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/oq3-directed-univalence-lean-codex-review.md:35:  error: Oq3DirectedUnivalence.lean:128:17: Unknown identifier `Function.Bijective`
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/oq3-directed-univalence-lean-codex-review.md:36:The file contains NO `import` lines. `Function.Bijective` lives in Mathlib (or Std/Init); without an import the file does not even elaborate. This is a real build failure that must be repaired before the Lean shadow can be considered Valid.
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/oq3-directed-univalence-lean-codex-review.md:41:Oq3DirectedUnivalence.lean
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/oq3-directed-univalence-lean-codex-review.md:62:namespace Oq3DirectedUnivalence
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/oq3-directed-univalence-lean-codex-review.md:166:def DUSeg : Prop :=
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/oq3-directed-univalence-lean-codex-review.md:167:  ∀ (A B : Seg), Function.Bijective (funtohomSeg A B)
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/oq3-directed-univalence-lean-codex-review.md:178:axiom half_reduction : DUSeg → KCSSClosedUnderLaxPullback
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/oq3-directed-univalence-lean-codex-review.md:211:end Oq3DirectedUnivalence
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/oq1-cubical-zeta-lean-codex-review.md:380:--   Oq1CubicalZeta, Oq3DirectedUnivalence, Oq5LanglandsTopos,
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/oq1-cubical-zeta-lean-codex-review.md:396:lean_lib «Oq3DirectedUnivalence» where
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/oq1-cubical-zeta-lean-codex-review.md:397:  roots := #[`Oq3DirectedUnivalence]
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/synthesis-codex-review-round-3.md:415:lean/Oq3DirectedUnivalence.lean
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/infra-comparison-lemmas-haskell-codex-review-round-1.md:34:lean/Oq3DirectedUnivalence.lean
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/synthesis-codex-review-round-2.md:406:lean/Oq3DirectedUnivalence.lean
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/oq3-directed-univalence-codex-review-round-2.md:1309:  1147	The file \texttt{lean/Oq3DirectedUnivalence.lean} contains:
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/oq3-directed-univalence-codex-review-round-3.md:1287:  1148	The file \texttt{lean/Oq3DirectedUnivalence.lean} contains:
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/infra-comparison-lemmas-haskell-codex-review-round-2.md:159:lean/Oq3DirectedUnivalence.lean
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/infra-comparison-lemmas-haskell-codex-review-round-2.md:345:./lean/Oq3DirectedUnivalence.lean:131:axiom KCSSClosedUnderLaxPullback : Prop
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/infra-comparison-lemmas-haskell-codex-review-round-2.md:346:./lean/Oq3DirectedUnivalence.lean:139:axiom half_reduction : DUSeg → KCSSClosedUnderLaxPullback
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/infra-comparison-lemmas-haskell-codex-review-round-2.md:347:./lean/Oq3DirectedUnivalence.lean:146:  KCSSClosedUnderLaxPullback → DUSeg
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/infra-comparison-lemmas-haskell-codex-review-round-2.md:4889:    34	lean/Oq3DirectedUnivalence.lean
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/synthesis-codex-review.md:415:lean/Oq3DirectedUnivalence.lean
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/oq3-directed-univalence-codex-review.md:1287:  1148	The file \texttt{lean/Oq3DirectedUnivalence.lean} contains:
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/infra-comparison-lemmas-haskell-codex-review.md:159:lean/Oq3DirectedUnivalence.lean
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/infra-comparison-lemmas-haskell-codex-review.md:345:./lean/Oq3DirectedUnivalence.lean:131:axiom KCSSClosedUnderLaxPullback : Prop
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/infra-comparison-lemmas-haskell-codex-review.md:346:./lean/Oq3DirectedUnivalence.lean:139:axiom half_reduction : DUSeg → KCSSClosedUnderLaxPullback
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/infra-comparison-lemmas-haskell-codex-review.md:347:./lean/Oq3DirectedUnivalence.lean:146:  KCSSClosedUnderLaxPullback → DUSeg
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/reviews/infra-comparison-lemmas-haskell-codex-review.md:4889:    34	lean/Oq3DirectedUnivalence.lean

codex
The local file exists under `lean/Oq3DirectedUnivalence.lean`, and the project registers it as its own Lean library root. I found the same `Function.Bijective` use at line 128, so I’m now checking the actual elaborator failure and the minimum import repair.
exec
/usr/local/bin/zsh -lc "nl -ba Oq3DirectedUnivalence.lean | sed -n '1,190p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean
 succeeded in 0ms:
     1	/-
     2	Oq3DirectedUnivalence.lean
     3	==========================
     4	
     5	Lean 4 shadow for Volume IV OQ3: Directed Univalence for Non-Discrete Types.
     6	
     7	This file is a Lean 4 shadow of the principal results of the paper.  It is
     8	NOT a complete machine-verified proof; it is a structured target consisting
     9	of:
    10	
    11	  * The finite-Segal toy theorem (Theorem 4.2 of the paper) at the level of
    12	    Lean records, with `rfl`-level proofs valid for the finite shadow.
    13	  * The half-reduction theorem (Theorem 6.3) stated as a target with
    14	    explicit `axiom` placeholders for the (∞,1)-cosmos infrastructure that
    15	    Mathlib does not yet host.
    16	  * The cosmos-internal Yoneda conjecture (Conjecture 6.4) stated as a
    17	    `def` of `Prop`.
    18	  * The no-go counterexample (Lemma 5.2) recorded as data.
    19	
    20	(c) The YonedaAI Collaboration, 2026.
    21	-/
    22	
    23	namespace Oq3DirectedUnivalence
    24	
    25	/-! ## 1. Finite-Segal toy theorem -/
    26	
    27	/-- A finite Segal type, as a finite combinatorial shadow. -/
    28	structure FiniteSegal where
    29	  nObj      : Nat
    30	  homCard   : Nat → Nat → Nat
    31	  compose   : (Nat × Nat × Nat) → (Nat × Nat) → Option Nat
    32	
    33	namespace FiniteSegal
    34	
    35	/-- The discrete Segal type on `n` objects. -/
    36	def discrete (n : Nat) : FiniteSegal where
    37	  nObj    := n
    38	  homCard := fun i j => if i = j then 1 else 0
    39	  compose := fun (i, _, k) _ => if i = k then some 0 else none
    40	
    41	/-- The walking arrow `\\twoI`. -/
    42	def walkingArrow : FiniteSegal where
    43	  nObj    := 2
    44	  homCard := fun i j =>
    45	    match i, j with
    46	    | 0, 0 => 1
    47	    | 0, 1 => 1
    48	    | 1, 0 => 0
    49	    | 1, 1 => 1
    50	    | _, _ => 0
    51	  compose := fun _ _ => none
    52	
    53	end FiniteSegal
    54	
    55	/-- A functor between finite Segal types. -/
    56	structure SegalFunctor (A B : FiniteSegal) where
    57	  onObj : Nat → Nat
    58	  onMor : (i j : Nat) → Nat → Nat
    59	
    60	/-- Directed paths in the finite Segal universe coincide with functors,
    61	    in the finite-shadow representation. -/
    62	def DirectedPath (A B : FiniteSegal) : Type :=
    63	  SegalFunctor A B
    64	
    65	/-- The finite directed univalence map. -/
    66	def funtohomFinite {A B : FiniteSegal} (p : DirectedPath A B) : SegalFunctor A B :=
    67	  p
    68	
    69	/-- The mapping-cylinder inverse. -/
    70	def homtofunFinite {A B : FiniteSegal} (F : SegalFunctor A B) : DirectedPath A B :=
    71	  F
    72	
    73	/-- Theorem 4.2 of the paper, finite version. -/
    74	theorem fin_dir_univ (A B : FiniteSegal) (p : DirectedPath A B) :
    75	    homtofunFinite (funtohomFinite p) = p := by
    76	  rfl
    77	
    78	/-- The other roundtrip. -/
    79	theorem fin_dir_univ' (A B : FiniteSegal) (F : SegalFunctor A B) :
    80	    funtohomFinite (homtofunFinite F) = F := by
    81	  rfl
    82	
    83	/-! ## 2. The no-go theorem (Theorem 5.1) -/
    84	
    85	/-- The no-go fibre counterexample, recorded as data.  This is the finite
    86	    shadow of Lemma 5.2 of the paper: the parallel-pair fibre carries two
    87	    composable fillers for the same composable pair.
    88	
    89	    `failsSegal : 2 ≤ numFibreFillers` records that the fibre's
    90	    Hom-cardinality on the relevant composable pair is at least 2,
    91	    breaking Segal contractibility. -/
    92	structure NoGoFibreCounterexample where
    93	  baseSegal       : FiniteSegal
    94	  numFibreFillers : Nat
    95	  failsSegal      : 2 ≤ numFibreFillers
    96	
    97	/-- The explicit walking-arrow / parallel-pair witness. -/
    98	def parallelPairCounterexample : NoGoFibreCounterexample where
    99	  baseSegal       := FiniteSegal.walkingArrow
   100	  numFibreFillers := 2
   101	  failsSegal      := by decide
   102	
   103	/-! ## 3. The cosmos / category infrastructure axiomatised -/
   104	
   105	/-- Placeholder for the `(∞,1)`-cosmos K_CSS of complete Segal spaces.
   106	
   107	    Mathlib does not yet host the Riehl--Verity (∞,1)-cosmos formalism, so
   108	    we declare K_CSS as an opaque type. -/
   109	axiom KCSS : Type
   110	
   111	/-- Placeholder for the lax fibre operation in K_CSS. -/
   112	axiom laxFibre : KCSS → KCSS → KCSS
   113	
   114	/-- Placeholder for the Segal universe `Seg`. -/
   115	axiom Seg : Type
   116	
   117	/-- Placeholder for the directed Hom-type in `Seg`. -/
   118	axiom HomSeg : Seg → Seg → Type
   119	
   120	/-- Placeholder for the Functor type. -/
   121	axiom FunctorSeg : Seg → Seg → Type
   122	
   123	/-- Placeholder for the canonical comparison map `funtohom`. -/
   124	axiom funtohomSeg : (A B : Seg) → HomSeg A B → FunctorSeg A B
   125	
   126	/-- The DU-Seg principle as a Prop. -/
   127	def DUSeg : Prop :=
   128	  ∀ (A B : Seg), Function.Bijective (funtohomSeg A B)
   129	
   130	/-- Closure of K_CSS under the lax pullback. -/
   131	axiom KCSSClosedUnderLaxPullback : Prop
   132	
   133	/-! ## 4. The half-reduction theorem (Theorem 6.3) -/
   134	
   135	/-- The half-reduction theorem.  Stated as a target target.  The proof in
   136	    the paper uses Buchholtz--Gratzer cocompleteness which is not yet in
   137	    Mathlib; we therefore state it as an `axiom` to be proved once the
   138	    cosmos infrastructure is available. -/
   139	axiom half_reduction : DUSeg → KCSSClosedUnderLaxPullback
   140	
   141	/-- The conjectural reverse direction (Conjecture 6.4).  Stated as a
   142	    `def Prop` to mark its conjectural status.  Lean cannot verify
   143	    conjectures; the surrounding text and Section 6.4 of the paper provide
   144	    the informal justification. -/
   145	def CosmosInternalYoneda : Prop :=
   146	  KCSSClosedUnderLaxPullback → DUSeg
   147	
   148	/-! ## 5. Composition: the conjectural full reduction -/
   149	
   150	/-- Combining `half_reduction` and `CosmosInternalYoneda` would yield the
   151	    full lax-pullback reduction (an iff).  We state this as a `def`, not a
   152	    theorem: the forward direction is `axiom`-ised and the reverse is
   153	    conjectural. -/
   154	def fullLaxPullbackReduction : Prop :=
   155	  CosmosInternalYoneda
   156	
   157	/-! ## 6. The synthetic representation-theoretic corollary -/
   158	
   159	/-- Placeholder for the universe of smooth representations. -/
   160	axiom RepSm : Type
   161	
   162	/-- The directed structure-identity principle for smooth representations
   163	    (Corollary 7.2 of the paper).  This is a `def Prop` because its proof
   164	    requires `DUSeg` together with the cosmos infrastructure. -/
   165	def DirectedSIPRep : Prop :=
   166	  DUSeg
   167	
   168	/-- Statement of Corollary 7.2: under DUSeg, RepSm satisfies the directed
   169	    structure-identity principle.  Stated as `axiom`. -/
   170	axiom rep_theory_corollary : DUSeg → DirectedSIPRep
   171	
   172	end Oq3DirectedUnivalence

exec
/usr/local/bin/zsh -lc "find .lake/packages/mathlib -maxdepth 2 -type f \\( -name '*.lean' -o -name 'lake-manifest.json' \\) | sed -n '1,80p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean
 succeeded in 0ms:
.lake/packages/mathlib/Mathlib/Init.lean
.lake/packages/mathlib/Mathlib/Tactic.lean
.lake/packages/mathlib/Counterexamples/HeawoodUnitDistance.lean
.lake/packages/mathlib/Counterexamples/IrrationalPowerOfIrrational.lean
.lake/packages/mathlib/Counterexamples/SorgenfreyLine.lean
.lake/packages/mathlib/Counterexamples/QuadraticForm.lean
.lake/packages/mathlib/Counterexamples/Girard.lean
.lake/packages/mathlib/Counterexamples/CharPZeroNeCharZero.lean
.lake/packages/mathlib/Counterexamples/CliffordAlgebraNotInjective.lean
.lake/packages/mathlib/Counterexamples/NowhereDifferentiable.lean
.lake/packages/mathlib/Counterexamples/TopologistsSineCurve.lean
.lake/packages/mathlib/Counterexamples/DimensionPolynomial.lean
.lake/packages/mathlib/Counterexamples/Pseudoelement.lean
.lake/packages/mathlib/Counterexamples/PeanoCurve.lean
.lake/packages/mathlib/Counterexamples/AharoniKorman.lean
.lake/packages/mathlib/Counterexamples/PolynomialIsDomain.lean
.lake/packages/mathlib/Counterexamples/ZeroDivisorsInAddMonoidAlgebras.lean
.lake/packages/mathlib/Counterexamples/Phillips.lean
.lake/packages/mathlib/Counterexamples/DirectSumIsInternal.lean
.lake/packages/mathlib/Counterexamples/Motzkin.lean
.lake/packages/mathlib/Counterexamples/EulerSumOfPowers.lean
.lake/packages/mathlib/Counterexamples/DiscreteTopologyNonDiscreteUniformity.lean
.lake/packages/mathlib/Counterexamples/CanonicallyOrderedCommSemiringTwoMul.lean
.lake/packages/mathlib/Counterexamples/OrderedCancelAddCommMonoidWithBounds.lean
.lake/packages/mathlib/Counterexamples/HomogeneousPrimeNotPrime.lean
.lake/packages/mathlib/Counterexamples/SeminormLatticeNotDistrib.lean
.lake/packages/mathlib/Counterexamples/Cyclotomic105.lean
.lake/packages/mathlib/Counterexamples/MapFloor.lean
.lake/packages/mathlib/Counterexamples/InvertibleModuleNotIdeal.lean
.lake/packages/mathlib/Counterexamples/MonicNonRegular.lean
.lake/packages/mathlib/Counterexamples/SeparableNotSecondCountable.lean
.lake/packages/mathlib/Mathlib.lean
.lake/packages/mathlib/Cache/IO.lean
.lake/packages/mathlib/Cache/Requests.lean
.lake/packages/mathlib/Cache/Lean.lean
.lake/packages/mathlib/Cache/Init.lean
.lake/packages/mathlib/Cache/Hashing.lean
.lake/packages/mathlib/Cache/Main.lean
.lake/packages/mathlib/Archive/MinimalSheffer.lean
.lake/packages/mathlib/Archive/Sensitivity.lean
.lake/packages/mathlib/Archive/ZagierTwoSquares.lean
.lake/packages/mathlib/Archive/Kuratowski.lean
.lake/packages/mathlib/Archive/Hairer.lean
.lake/packages/mathlib/Archive/Arithcc.lean
.lake/packages/mathlib/MathlibTest/TacticAnalysis.lean
.lake/packages/mathlib/MathlibTest/DeprecatedModuleNew.lean
.lake/packages/mathlib/MathlibTest/deriving_countable_module.lean
.lake/packages/mathlib/MathlibTest/toAdditiveIrredDef.lean
.lake/packages/mathlib/MathlibTest/toAdditive.lean
.lake/packages/mathlib/MathlibTest/algebraize.lean
.lake/packages/mathlib/MathlibTest/delabLinearIndependent.lean
.lake/packages/mathlib/MathlibTest/basicTactics.lean
.lake/packages/mathlib/MathlibTest/Check.lean
.lake/packages/mathlib/MathlibTest/norm_cast.lean
.lake/packages/mathlib/MathlibTest/ExtractGoal.lean
.lake/packages/mathlib/MathlibTest/FunLike.lean
.lake/packages/mathlib/MathlibTest/Clear_.lean
.lake/packages/mathlib/MathlibTest/observe.lean
.lake/packages/mathlib/MathlibTest/fin_cases.lean
.lake/packages/mathlib/MathlibTest/Replace.lean
.lake/packages/mathlib/MathlibTest/aesop_cat.lean
.lake/packages/mathlib/MathlibTest/RegularMeasure.lean
.lake/packages/mathlib/MathlibTest/ModuleCasing.lean
.lake/packages/mathlib/MathlibTest/FindSyntax.lean
.lake/packages/mathlib/MathlibTest/UnusedTactic.lean
.lake/packages/mathlib/MathlibTest/tactic_timeout.lean
.lake/packages/mathlib/MathlibTest/DoubleUnderscore.lean
.lake/packages/mathlib/MathlibTest/borelize.lean
.lake/packages/mathlib/MathlibTest/LongFile.lean
.lake/packages/mathlib/MathlibTest/TermReduce.lean
.lake/packages/mathlib/MathlibTest/GuardGoalNums.lean
.lake/packages/mathlib/MathlibTest/Lint.lean
.lake/packages/mathlib/MathlibTest/DeprecatedModuleTest.lean
.lake/packages/mathlib/MathlibTest/DeprecateTo.lean
.lake/packages/mathlib/MathlibTest/eval_elab.lean
.lake/packages/mathlib/MathlibTest/convert2.lean
.lake/packages/mathlib/MathlibTest/apply_rules.lean
.lake/packages/mathlib/MathlibTest/congrm.lean
.lake/packages/mathlib/MathlibTest/TransImports.lean
.lake/packages/mathlib/MathlibTest/sqrt.lean

exec
/usr/local/bin/zsh -lc 'lake env lean Oq3DirectedUnivalence.lean' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean
 exited 1 in 23509ms:
Oq3DirectedUnivalence.lean:128:17: error(lean.unknownIdentifier): Unknown identifier `Function.Bijective`

codex
The elaborator reproduces the reported failure exactly: no declarations after `DUSeg` can be considered formally checked until the missing import is added. I’m checking the narrowest import now, so the repair recommendation is concrete rather than just “import Mathlib.”
exec
/usr/local/bin/zsh -lc 'cat lean-toolchain && lake --version && lean --version' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean
 succeeded in 0ms:
leanprover/lean4:v4.30.0-rc2
Lake version 5.0.0-src+3dc1a08 (Lean version 4.30.0-rc2)
Lean (version 4.30.0-rc2, arm64-apple-darwin24.6.0, commit 3dc1a088b6d2d8eafe25a7cd7ec7b58d731bd7cc, Release)

exec
/usr/local/bin/zsh -lc "rg -n \"def Bijective|abbrev Bijective|theorem .*Bijective|class .*Bijective|Bijective\" .lake/packages/mathlib/Mathlib .lake/packages/std/Std .lake/packages/batteries/Batteries 2>/dev/null | sed -n '1,80p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean
exec
/usr/local/bin/zsh -lc "find .lake/packages -path '*Init*Function*.lean' -o -path '*Logic*Function*.lean' | sed -n '1,120p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean
 succeeded in 131ms:
.lake/packages/mathlib/Mathlib/Algebra/WithConv.lean:57:lemma ofConv_bijective : Function.Bijective (@ofConv A) := ⟨ofConv_injective, ofConv_surjective⟩
.lake/packages/mathlib/Mathlib/Algebra/WithConv.lean:58:lemma toConv_bijective : Function.Bijective (@toConv A) := ⟨toConv_injective, toConv_surjective⟩
.lake/packages/mathlib/Mathlib/Condensed/Epi.lean:38:  [(coherentTopology CompHaus).WEqualsLocallyBijective A]
.lake/packages/mathlib/Mathlib/Condensed/Epi.lean:55:  [(extensiveTopology Stonean).WEqualsLocallyBijective A]
.lake/packages/mathlib/Mathlib/Logic/IsEmpty/Basic.lean:129:theorem Function.Bijective.of_isEmpty (f : α → β) [IsEmpty β] : f.Bijective :=
.lake/packages/mathlib/Mathlib/Logic/Equiv/Bool.lean:27:theorem not_bijective : Bijective not := Equiv.boolNot.bijective
.lake/packages/mathlib/Mathlib/Condensed/Light/TopCatAdjunction.lean:100:    Function.Bijective (topCatAdjunctionCounit X) :=
.lake/packages/mathlib/Mathlib/Logic/Unique.lean:241:theorem Unique.bijective {A B} [Unique A] [Unique B] {f : A → B} : Function.Bijective f := by
.lake/packages/mathlib/Mathlib/NumberTheory/NumberField/CanonicalEmbedding/FundamentalCone.lean:397:  Equiv.ofBijective
.lake/packages/mathlib/Mathlib/NumberTheory/NumberField/CanonicalEmbedding/FundamentalCone.lean:514:  Equiv.ofBijective (fun a ↦ ⟨idealSetMap K J a, preimage_of_IdealSetMap K J a⟩)
.lake/packages/mathlib/Mathlib/Algebra/GroupWithZero/Equiv.lean:55:    Function.Bijective f.toMonoidWithZeroHom :=
.lake/packages/mathlib/Mathlib/Logic/Equiv/Set.lean:608:  Equiv.ofBijective _ h.bijective
.lake/packages/mathlib/Mathlib/Logic/Equiv/Defs.lean:182:protected theorem bijective (e : α ≃ β) : Bijective e := EquivLike.bijective e
.lake/packages/mathlib/Mathlib/Logic/Equiv/Defs.lean:300:theorem symm_bijective : Function.Bijective (Equiv.symm : (α ≃ β) → β ≃ α) :=
.lake/packages/mathlib/Mathlib/Logic/Equiv/Defs.lean:340:theorem bijective_comp (e : α ≃ β) (f : β → γ) : Bijective (f ∘ e) ↔ Bijective f :=
.lake/packages/mathlib/Mathlib/Logic/Equiv/Defs.lean:343:theorem comp_bijective (f : α → β) (e : β ≃ γ) : Bijective (e ∘ f) ↔ Bijective f :=
.lake/packages/mathlib/Mathlib/Logic/Equiv/Defs.lean:691:    Function.Bijective (@Function.swap _ _ γ) :=
.lake/packages/mathlib/Mathlib/Logic/Equiv/Defs.lean:815:noncomputable def ofBijective (f : α → β) (hf : Bijective f) : α ≃ β where
.lake/packages/mathlib/Mathlib/Logic/Equiv/Defs.lean:821:@[simp] lemma coe_ofBijective (f : α → β) (hf : Bijective f) : ⇑(ofBijective f hf) = f := rfl
.lake/packages/mathlib/Mathlib/Logic/Equiv/Defs.lean:823:lemma ofBijective_apply_symm_apply (f : α → β) (hf : Bijective f) (x : β) :
.lake/packages/mathlib/Mathlib/Logic/Equiv/Defs.lean:824:    f ((ofBijective f hf).symm x) = x :=
.lake/packages/mathlib/Mathlib/Logic/Equiv/Defs.lean:825:  (ofBijective f hf).apply_symm_apply x
.lake/packages/mathlib/Mathlib/Logic/Equiv/Defs.lean:828:lemma ofBijective_symm_apply_apply (f : α → β) (hf : Bijective f) (x : α) :
.lake/packages/mathlib/Mathlib/Logic/Equiv/Defs.lean:829:    (ofBijective f hf).symm (f x) = x :=
.lake/packages/mathlib/Mathlib/Logic/Equiv/Defs.lean:830:  (ofBijective f hf).symm_apply_apply x
.lake/packages/mathlib/Mathlib/Logic/Equiv/Defs.lean:832:/-- Bijective functions are equivalent to equivalences. -/
.lake/packages/mathlib/Mathlib/Logic/Equiv/Defs.lean:834:noncomputable def bijectiveEquiv : { f : α → β // Bijective f } ≃ (α ≃ β) where
.lake/packages/mathlib/Mathlib/Logic/Equiv/Defs.lean:835:  toFun f := .ofBijective f f.prop
.lake/packages/mathlib/Mathlib/Algebra/Algebra/Epi.lean:160:  .ofBijective
.lake/packages/mathlib/Mathlib/AlgebraicTopology/SimplexCategory/Basic.lean:676:    (hf : Function.Bijective f.toOrderHom.toFun) : IsIso f :=
.lake/packages/mathlib/Mathlib/NumberTheory/NumberField/CanonicalEmbedding/Basic.lean:529:  refine Equiv.ofBijective (fun c => ?_)
.lake/packages/mathlib/Mathlib/AlgebraicTopology/SimplexCategory/ToMkOne.lean:164:lemma toMk₁_bijective {n : ℕ} : Function.Bijective (toMk₁ (n := n)) :=
.lake/packages/mathlib/Mathlib/AlgebraicTopology/SimplexCategory/ToMkOne.lean:172:  Equiv.ofBijective _ toMk₁_bijective
.lake/packages/mathlib/Mathlib/Algebra/Algebra/Unitization.lean:104:lemma toProd_bijective : (toProd : Unitization R A → R × A).Bijective :=
.lake/packages/mathlib/Mathlib/Algebra/Algebra/Unitization.lean:113:lemma mk_bijective : (mk : R × A → Unitization R A).Bijective :=
.lake/packages/mathlib/Mathlib/Logic/Equiv/Basic.lean:538:instance : CanLift (α → β) (α ≃ β) (↑) Bijective where prf f hf := ⟨ofBijective f hf, rfl⟩
.lake/packages/mathlib/Mathlib/Topology/Homotopy/Path.lean:112:theorem symm_bijective : Function.Bijective (Homotopy.symm : Homotopy p₀ p₁ → Homotopy p₁ p₀) :=
.lake/packages/mathlib/Mathlib/Computability/Language.lean:359:lemma reverse_bijective : Function.Bijective (reverse : Language α → _) :=
.lake/packages/mathlib/Mathlib/Algebra/Algebra/Equiv.lean:209:protected theorem bijective : Function.Bijective e :=
.lake/packages/mathlib/Mathlib/Algebra/Algebra/Equiv.lean:273:theorem symm_bijective : Function.Bijective (symm : (A₁ ≃ₐ[R] A₂) → A₂ ≃ₐ[R] A₁) :=
.lake/packages/mathlib/Mathlib/Algebra/Algebra/Equiv.lean:562:noncomputable def ofBijective (f : A₁ →ₐ[R] A₂) (hf : Function.Bijective f) : A₁ ≃ₐ[R] A₂ :=
.lake/packages/mathlib/Mathlib/Algebra/Algebra/Equiv.lean:563:  { RingEquiv.ofBijective (f : A₁ →+* A₂) hf, f with }
.lake/packages/mathlib/Mathlib/Algebra/Algebra/Equiv.lean:566:lemma coe_ofBijective (f : A₁ →ₐ[R] A₂) (hf : Function.Bijective f) :
.lake/packages/mathlib/Mathlib/Algebra/Algebra/Equiv.lean:567:    (ofBijective f hf : A₁ → A₂) = f := rfl
.lake/packages/mathlib/Mathlib/Algebra/Algebra/Equiv.lean:569:lemma ofBijective_apply (f : A₁ →ₐ[R] A₂) (hf : Function.Bijective f) (a : A₁) :
.lake/packages/mathlib/Mathlib/Algebra/Algebra/Equiv.lean:570:    (ofBijective f hf) a = f a := rfl
.lake/packages/mathlib/Mathlib/Algebra/Algebra/Equiv.lean:573:lemma toLinearMap_ofBijective (f : A₁ →ₐ[R] A₂) (hf : Function.Bijective f) :
.lake/packages/mathlib/Mathlib/Algebra/Algebra/Equiv.lean:574:    (ofBijective f hf).toLinearMap = f := rfl
.lake/packages/mathlib/Mathlib/Algebra/Algebra/Equiv.lean:577:lemma toAlgHom_ofBijective (f : A₁ →ₐ[R] A₂) (hf : Function.Bijective f) :
.lake/packages/mathlib/Mathlib/Algebra/Algebra/Equiv.lean:578:    (ofBijective f hf).toAlgHom = f := rfl
.lake/packages/mathlib/Mathlib/Algebra/Algebra/Equiv.lean:580:lemma ofBijective_apply_symm_apply (f : A₁ →ₐ[R] A₂) (hf : Function.Bijective f) (x : A₂) :
.lake/packages/mathlib/Mathlib/Algebra/Algebra/Equiv.lean:581:    f ((ofBijective f hf).symm x) = x :=
.lake/packages/mathlib/Mathlib/Algebra/Algebra/Equiv.lean:582:  (ofBijective f hf).apply_symm_apply x
.lake/packages/mathlib/Mathlib/Algebra/Algebra/Equiv.lean:585:lemma ofBijective_symm_apply_apply (f : A₁ →ₐ[R] A₂) (hf : Function.Bijective f) (x : A₁) :
.lake/packages/mathlib/Mathlib/Algebra/Algebra/Equiv.lean:586:    (ofBijective f hf).symm (f x) = x :=
.lake/packages/mathlib/Mathlib/Algebra/Algebra/Equiv.lean:587:  (ofBijective f hf).symm_apply_apply x
.lake/packages/mathlib/Mathlib/Condensed/Light/Instances.lean:44:instance : (coherentTopology LightProfinite.{u}).WEqualsLocallyBijective A :=
.lake/packages/mathlib/Mathlib/Condensed/Light/Instances.lean:45:  GrothendieckTopology.WEqualsLocallyBijective.ofEssentiallySmall _
.lake/packages/mathlib/Mathlib/Topology/Homotopy/Basic.lean:220:    Function.Bijective (Homotopy.symm : Homotopy f₀ f₁ → Homotopy f₁ f₀) :=
.lake/packages/mathlib/Mathlib/Topology/Homotopy/Basic.lean:467:    Function.Bijective (HomotopyWith.symm : HomotopyWith f₀ f₁ P → HomotopyWith f₁ f₀ P) :=
.lake/packages/mathlib/Mathlib/Topology/Homotopy/Basic.lean:581:    Function.Bijective (HomotopyRel.symm : HomotopyRel f₀ f₁ S → HomotopyRel f₁ f₀ S) :=
.lake/packages/mathlib/Mathlib/Condensed/TopCatAdjunction.lean:110:    Function.Bijective (topCatAdjunctionCounit X) :=
.lake/packages/mathlib/Mathlib/Topology/Sheaves/Sheafify.lean:125:  (Equiv.ofBijective _ ⟨stalkToFiber_injective _ _, stalkToFiber_surjective _ _⟩).toIso
.lake/packages/mathlib/Mathlib/Logic/Function/Defs.lean:56:def Bijective (f : α → β) :=
.lake/packages/mathlib/Mathlib/Logic/Function/Defs.lean:59:theorem Bijective.comp {g : β → φ} {f : α → β} : Bijective g → Bijective f → Bijective (g ∘ f)
.lake/packages/mathlib/Mathlib/Logic/Function/Defs.lean:62:theorem bijective_id : Bijective (@id α) :=
.lake/packages/mathlib/Mathlib/NumberTheory/NumberField/Units/DirichletTheorem.lean:413:  LinearEquiv.ofBijective ((logEmbeddingQuot K).codRestrict (unitLattice K)
.lake/packages/mathlib/Mathlib/Algebra/Algebra/Subalgebra/Lattice.lean:288:    [Algebra R A] : Function.Bijective (algebraMap R A) ↔ (⊤ : Subalgebra R A) = ⊥ :=
.lake/packages/mathlib/Mathlib/Algebra/Algebra/Subalgebra/Lattice.lean:296:    AlgEquiv.ofBijective (Algebra.ofId R _)
.lake/packages/mathlib/Mathlib/Algebra/GroupWithZero/Action/Basic.lean:60:protected lemma MulAction.bijective₀ (ha : a ≠ 0) : Bijective (a • · : α → α) :=
.lake/packages/mathlib/Mathlib/Logic/Function/Basic.lean:180:protected theorem Bijective.injective {f : α → β} (hf : Bijective f) : Injective f := hf.1
.lake/packages/mathlib/Mathlib/Logic/Function/Basic.lean:181:protected theorem Bijective.surjective {f : α → β} (hf : Bijective f) : Surjective f := hf.2
.lake/packages/mathlib/Mathlib/Logic/Function/Basic.lean:212:    (I : Injective (f ∘ g)) : Bijective f ∧ Bijective g :=
.lake/packages/mathlib/Mathlib/Logic/Function/Basic.lean:216:theorem Injective.of_comp_iff' (f : α → β) {g : γ → α} (hg : Bijective g) :
.lake/packages/mathlib/Mathlib/Logic/Function/Basic.lean:236:@[nontriviality] theorem bijective_of_subsingleton [Subsingleton α] (f : α → α) : Bijective f :=
.lake/packages/mathlib/Mathlib/Logic/Function/Basic.lean:259:    (S : Surjective (f ∘ g)) : Bijective f ∧ Bijective g :=
.lake/packages/mathlib/Mathlib/Logic/Function/Basic.lean:263:theorem Surjective.of_comp_iff' (hf : Bijective f) (g : γ → α) :
.lake/packages/mathlib/Mathlib/Logic/Function/Basic.lean:320:theorem bijective_iff_existsUnique (f : α → β) : Bijective f ↔ ∀ b : β, ∃! a : α, f a = b :=
.lake/packages/mathlib/Mathlib/Logic/Function/Basic.lean:327:protected theorem Bijective.existsUnique {f : α → β} (hf : Bijective f) (b : β) :
.lake/packages/mathlib/Mathlib/Logic/Function/Basic.lean:331:theorem Bijective.existsUnique_iff {f : α → β} (hf : Bijective f) {p : β → Prop} :

 succeeded in 710ms:
.lake/packages/mathlib/Mathlib/Logic/Function/Iterate.lean
.lake/packages/mathlib/Mathlib/Logic/Function/Conjugate.lean
.lake/packages/mathlib/Mathlib/Logic/Function/FiberPartition.lean
.lake/packages/mathlib/Mathlib/Logic/Function/DependsOn.lean
.lake/packages/mathlib/Mathlib/Logic/Function/FromTypes.lean
.lake/packages/mathlib/Mathlib/Logic/Function/Basic.lean
.lake/packages/mathlib/Mathlib/Logic/Function/ULift.lean
.lake/packages/mathlib/Mathlib/Logic/Function/Defs.lean
.lake/packages/mathlib/Mathlib/Logic/Function/OfArity.lean
.lake/packages/mathlib/Mathlib/Logic/Function/Coequalizer.lean
.lake/packages/mathlib/Mathlib/Logic/Function/CompTypeclasses.lean
.lake/packages/mathlib/Mathlib/Logic/Godel/GodelBetaFunction.lean

exec
/usr/local/bin/zsh -lc "{ printf 'import Mathlib.Logic.Function.Defs\\n\\n'; cat Oq3DirectedUnivalence.lean; } | lake env lean /dev/stdin" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean
 succeeded in 25208ms:
exec
/usr/local/bin/zsh -lc "nl -ba .lake/packages/mathlib/Mathlib/Logic/Function/Defs.lean | sed -n '1,75p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean
 succeeded in 0ms:
     1	/-
     2	Copyright (c) 2014 Microsoft Corporation. All rights reserved.
     3	Released under Apache 2.0 license as described in the file LICENSE.
     4	Authors: Leonardo de Moura, Jeremy Avigad, Haitao Zhang
     5	-/
     6	module
     7	
     8	public import Mathlib.Init
     9	
    10	import Mathlib.Tactic.Attr.Register
    11	
    12	/-!
    13	# General operations on functions
    14	-/
    15	
    16	@[expose] public section
    17	
    18	universe u₁ u₂ u₃ u₄ u₅
    19	
    20	namespace Function
    21	
    22	variable {α : Sort u₁} {β : Sort u₂} {φ : Sort u₃} {δ : Sort u₄} {ζ : Sort u₅}
    23	
    24	lemma flip_def {f : α → β → φ} : flip f = fun b a => f a b := rfl
    25	
    26	/-- Composition of dependent functions: `(f ∘' g) x = f (g x)`, where type of `g x` depends on `x`
    27	and type of `f (g x)` depends on `x` and `g x`. -/
    28	@[inline, reducible]
    29	def dcomp {β : α → Sort u₂} {φ : ∀ {x : α}, β x → Sort u₃} (f : ∀ {x : α} (y : β x), φ y)
    30	    (g : ∀ x, β x) : ∀ x, φ (g x) := fun x => f (g x)
    31	
    32	@[inherit_doc] infixr:80 " ∘' " => Function.dcomp
    33	
    34	/-- Given functions `f : β → β → φ` and `g : α → β`, produce a function `α → α → φ` that evaluates
    35	`g` on each argument, then applies `f` to the results. Can be used, e.g., to transfer a relation
    36	from `β` to `α`. -/
    37	abbrev onFun (f : β → β → φ) (g : α → β) : α → α → φ := fun x y => f (g x) (g y)
    38	
    39	@[inherit_doc onFun]
    40	scoped infixl:2 " on " => onFun
    41	
    42	/-- For a two-argument function `f`, `swap f` is the same function but taking the arguments
    43	in the reverse order. `swap f y x = f x y`. -/
    44	abbrev swap {φ : α → β → Sort u₃} (f : ∀ x y, φ x y) : ∀ y x, φ x y := fun y x => f x y
    45	
    46	theorem swap_def {φ : α → β → Sort u₃} (f : ∀ x y, φ x y) : swap f = fun y x => f x y := rfl
    47	
    48	theorem onFun_swap_comm (f : β → β → φ) (g : α → β) : (swap f on g) = swap (f on g) := rfl
    49	
    50	attribute [mfld_simps] id_comp comp_id
    51	
    52	theorem comp_assoc (f : φ → δ) (g : β → φ) (h : α → β) : (f ∘ g) ∘ h = f ∘ g ∘ h :=
    53	  rfl
    54	
    55	/-- A function is called bijective if it is both injective and surjective. -/
    56	def Bijective (f : α → β) :=
    57	  Injective f ∧ Surjective f
    58	
    59	theorem Bijective.comp {g : β → φ} {f : α → β} : Bijective g → Bijective f → Bijective (g ∘ f)
    60	  | ⟨h_ginj, h_gsurj⟩, ⟨h_finj, h_fsurj⟩ => ⟨h_ginj.comp h_finj, h_gsurj.comp h_fsurj⟩
    61	
    62	theorem bijective_id : Bijective (@id α) :=
    63	  ⟨injective_id, surjective_id⟩
    64	
    65	variable {f : α → β}
    66	
    67	theorem Injective.beq_eq {α β : Type*} [BEq α] [LawfulBEq α] [BEq β] [LawfulBEq β] {f : α → β}
    68	    (I : Injective f) {a b : α} : (f a == f b) = (a == b) := by
    69	  by_cases h : a == b <;> simp [h] <;> simpa [I.eq_iff] using h
    70	
    71	section Bicomp
    72	
    73	variable {α β γ δ ε : Sort*}
    74	
    75	/-- Compose a binary function `f` with a pair of unary functions `g` and `h`.

exec
/usr/local/bin/zsh -lc "nl -ba lakefile.lean | sed -n '1,55p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean
 succeeded in 0ms:
     1	import Lake
     2	open Lake DSL
     3	
     4	package «hott-riemann-hypothesis-vol4» where
     5	  -- Volume IV shared Lean project. All six topic shadows live as sub-libraries
     6	  -- under this package so they share a single .lake/packages/mathlib cache
     7	  -- (~530MB), inherited from Volume III at pipeline setup time.
     8	
     9	require mathlib from git
    10	  "https://github.com/leanprover-community/mathlib4.git" @ "master"
    11	
    12	-- Topic libraries are added by per-topic research-workers as they
    13	-- run. Each topic produces a sub-directory `<TopicSlug>/` with its
    14	-- own .lean source files; this lakefile declares each as a lean_lib.
    15	--
    16	-- Slugs follow the project topic list:
    17	--   Oq1CubicalZeta, Oq3DirectedUnivalence, Oq5LanglandsTopos,
    18	--   InfraMathlibCache, InfraCauchyReals, InfraComparisonLemmas
    19	
    20	@[default_target]
    21	lean_lib «Vol4» where
    22	  roots := #[`Vol4]
    23	
    24	lean_lib «InfraMathlibCache» where
    25	  roots := #[`InfraMathlibCache]
    26	
    27	lean_lib «Oq1CubicalZeta» where
    28	  roots := #[`Oq1CubicalZeta]
    29	
    30	lean_lib «InfraComparisonLemmas» where
    31	  roots := #[`InfraComparisonLemmas]
    32	
    33	lean_lib «Oq3DirectedUnivalence» where
    34	  roots := #[`Oq3DirectedUnivalence]
    35	
    36	lean_lib «Oq5LanglandsTopos» where
    37	  roots := #[`Oq5LanglandsTopos]
    38	
    39	lean_lib «InfraCauchyReals» where
    40	  roots := #[`InfraCauchyReals]

exec
/usr/local/bin/zsh -lc 'git -C .lake/packages/mathlib rev-parse --short HEAD && git -C .lake/packages/mathlib status --short' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean
 succeeded in 2631ms:
2026-05-05 23:06:25.991 xcodebuild[98797:3238774]  DVTFilePathFSEvents: Failed to start fs event stream.
2026-05-05 23:06:26.096 xcodebuild[98797:3238768] [MT] DVTDeveloperPaths: Failed to get length of DARWIN_USER_CACHE_DIR from confstr(3), error = Error Domain=NSPOSIXErrorDomain Code=5 "Input/output error". Using NSCachesDirectory instead.
git: warning: confstr() failed with code 5: couldn't get path of DARWIN_USER_TEMP_DIR; using /tmp instead
git: error: couldn't create cache file '/tmp/xcrun_db-yT7gPp78' (errno=Operation not permitted)
2026-05-05 23:06:26.441 xcodebuild[98807:3238808]  DVTFilePathFSEvents: Failed to start fs event stream.
2026-05-05 23:06:26.536 xcodebuild[98807:3238807] [MT] DVTDeveloperPaths: Failed to get length of DARWIN_USER_CACHE_DIR from confstr(3), error = Error Domain=NSPOSIXErrorDomain Code=5 "Input/output error". Using NSCachesDirectory instead.
0f9072dd90
git: warning: confstr() failed with code 5: couldn't get path of DARWIN_USER_TEMP_DIR; using /tmp instead
git: error: couldn't create cache file '/tmp/xcrun_db-aLfDp4sv' (errno=Operation not permitted)
2026-05-05 23:06:27.314 xcodebuild[98820:3238866]  DVTFilePathFSEvents: Failed to start fs event stream.
2026-05-05 23:06:27.411 xcodebuild[98820:3238862] [MT] DVTDeveloperPaths: Failed to get length of DARWIN_USER_CACHE_DIR from confstr(3), error = Error Domain=NSPOSIXErrorDomain Code=5 "Input/output error". Using NSCachesDirectory instead.
git: warning: confstr() failed with code 5: couldn't get path of DARWIN_USER_TEMP_DIR; using /tmp instead
git: error: couldn't create cache file '/tmp/xcrun_db-ySRjdB26' (errno=Operation not permitted)
2026-05-05 23:06:27.744 xcodebuild[98898:3238990]  DVTFilePathFSEvents: Failed to start fs event stream.
2026-05-05 23:06:27.841 xcodebuild[98898:3238988] [MT] DVTDeveloperPaths: Failed to get length of DARWIN_USER_CACHE_DIR from confstr(3), error = Error Domain=NSPOSIXErrorDomain Code=5 "Input/output error". Using NSCachesDirectory instead.

exec
/usr/local/bin/zsh -lc 'rg -n "''^(structure|def|theorem|axiom|instance)'"\\b\" Oq3DirectedUnivalence.lean" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean
 succeeded in 0ms:
28:structure FiniteSegal where
36:def discrete (n : Nat) : FiniteSegal where
42:def walkingArrow : FiniteSegal where
56:structure SegalFunctor (A B : FiniteSegal) where
62:def DirectedPath (A B : FiniteSegal) : Type :=
66:def funtohomFinite {A B : FiniteSegal} (p : DirectedPath A B) : SegalFunctor A B :=
70:def homtofunFinite {A B : FiniteSegal} (F : SegalFunctor A B) : DirectedPath A B :=
74:theorem fin_dir_univ (A B : FiniteSegal) (p : DirectedPath A B) :
79:theorem fin_dir_univ' (A B : FiniteSegal) (F : SegalFunctor A B) :
92:structure NoGoFibreCounterexample where
98:def parallelPairCounterexample : NoGoFibreCounterexample where
109:axiom KCSS : Type
112:axiom laxFibre : KCSS → KCSS → KCSS
115:axiom Seg : Type
118:axiom HomSeg : Seg → Seg → Type
121:axiom FunctorSeg : Seg → Seg → Type
124:axiom funtohomSeg : (A B : Seg) → HomSeg A B → FunctorSeg A B
127:def DUSeg : Prop :=
131:axiom KCSSClosedUnderLaxPullback : Prop
139:axiom half_reduction : DUSeg → KCSSClosedUnderLaxPullback
145:def CosmosInternalYoneda : Prop :=
154:def fullLaxPullbackReduction : Prop :=
160:axiom RepSm : Type
165:def DirectedSIPRep : Prop :=
170:axiom rep_theory_corollary : DUSeg → DirectedSIPRep

codex
**Result**
As submitted, [Oq3DirectedUnivalence.lean](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean/Oq3DirectedUnivalence.lean:127) is not valid Lean: `lake env lean Oq3DirectedUnivalence.lean` fails at line 128 with `Unknown identifier Function.Bijective`.

Minimal repair:

```lean
import Mathlib.Logic.Function.Defs
```

`Function.Bijective` is defined in [Mathlib/Logic/Function/Defs.lean](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean/.lake/packages/mathlib/Mathlib/Logic/Function/Defs.lean:56). I verified the submitted file with that import prepended via stdin; it elaborates with no further errors.

| Declaration | Verdict | Label | Minimal failing step / reason | Truth / correction |
|---|---:|---|---|---|
| `FiniteSegal.discrete` | valid | proven | None. | Reasonable toy definition. |
| `FiniteSegal.walkingArrow` | valid | proven | None. | Reasonable toy data. |
| `DirectedPath` | valid | proven | None. | Definitional alias to `SegalFunctor`. |
| `funtohomFinite` | valid | proven | None. | Identity map. |
| `homtofunFinite` | valid | proven | None. | Identity map. |
| `fin_dir_univ` | valid | proven | None. | `by rfl` is correct. |
| `fin_dir_univ'` | valid | proven | None. | `by rfl` is correct. |
| `parallelPairCounterexample` | valid | proven | None. | `by decide` proves `2 ≤ 2`; this is data, not a full no-go theorem. |
| `KCSS` | incomplete | unproven | Opaque infrastructure placeholder. | Acceptable by design. |
| `laxFibre` | incomplete | unproven | Opaque infrastructure placeholder. | Acceptable by design. |
| `Seg` | incomplete | unproven | Opaque infrastructure placeholder. | Acceptable by design. |
| `HomSeg` | incomplete | unproven | Opaque infrastructure placeholder. | Acceptable by design. |
| `FunctorSeg` | incomplete | unproven | Opaque infrastructure placeholder. | Acceptable by design. |
| `funtohomSeg` | incomplete | unproven | Opaque comparison map. | Acceptable by design. |
| `DUSeg` | invalid | unclear | `Function.Bijective` is unavailable without an import. | Add `import Mathlib.Logic.Function.Defs`; then the definition is well-formed. |
| `KCSSClosedUnderLaxPullback` | incomplete | unproven | Opaque proposition. | Acceptable by design after the import repair. |
| `half_reduction` | incomplete | unproven | Axiom for cosmos infrastructure not in Mathlib. | Matches the stated open/formalization gap; not invalid. |
| `CosmosInternalYoneda` | valid | unproven | None after import repair. | Valid as a `Prop` definition of the conjectural reverse direction. |
| `fullLaxPullbackReduction` | valid | unproven | None after import repair. | Valid as an alias, but it is not itself an iff theorem. |
| `RepSm` | incomplete | unproven | Opaque infrastructure placeholder. | Acceptable by design. |
| `DirectedSIPRep` | valid | unproven | None after import repair. | Valid placeholder, definitionally equal to `DUSeg`. |
| `rep_theory_corollary` | incomplete | unproven | Axiom. | By design, though in this toy shadow it could be proved by `fun h => h`. |

Reasonable de-axiomatization for the last toy corollary, if desired:

```lean
theorem rep_theory_corollary : DUSeg → DirectedSIPRep := fun h => h
```

The three structures `FiniteSegal`, `SegalFunctor`, and `NoGoFibreCounterexample` also elaborate; they carry data, not proof obligations.

SUMMARY: 11 valid, 1 invalid, 10 incomplete  
VERDICT: NEEDS_FIX
2026-05-06T05:08:16.144315Z ERROR codex_core::session: failed to record rollout items: thread 019dfbab-8243-7b62-a4fd-c55ff9babe98 not found
tokens used
52,893
**Result**
As submitted, [Oq3DirectedUnivalence.lean](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean/Oq3DirectedUnivalence.lean:127) is not valid Lean: `lake env lean Oq3DirectedUnivalence.lean` fails at line 128 with `Unknown identifier Function.Bijective`.

Minimal repair:

```lean
import Mathlib.Logic.Function.Defs
```

`Function.Bijective` is defined in [Mathlib/Logic/Function/Defs.lean](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/lean/.lake/packages/mathlib/Mathlib/Logic/Function/Defs.lean:56). I verified the submitted file with that import prepended via stdin; it elaborates with no further errors.

| Declaration | Verdict | Label | Minimal failing step / reason | Truth / correction |
|---|---:|---|---|---|
| `FiniteSegal.discrete` | valid | proven | None. | Reasonable toy definition. |
| `FiniteSegal.walkingArrow` | valid | proven | None. | Reasonable toy data. |
| `DirectedPath` | valid | proven | None. | Definitional alias to `SegalFunctor`. |
| `funtohomFinite` | valid | proven | None. | Identity map. |
| `homtofunFinite` | valid | proven | None. | Identity map. |
| `fin_dir_univ` | valid | proven | None. | `by rfl` is correct. |
| `fin_dir_univ'` | valid | proven | None. | `by rfl` is correct. |
| `parallelPairCounterexample` | valid | proven | None. | `by decide` proves `2 ≤ 2`; this is data, not a full no-go theorem. |
| `KCSS` | incomplete | unproven | Opaque infrastructure placeholder. | Acceptable by design. |
| `laxFibre` | incomplete | unproven | Opaque infrastructure placeholder. | Acceptable by design. |
| `Seg` | incomplete | unproven | Opaque infrastructure placeholder. | Acceptable by design. |
| `HomSeg` | incomplete | unproven | Opaque infrastructure placeholder. | Acceptable by design. |
| `FunctorSeg` | incomplete | unproven | Opaque infrastructure placeholder. | Acceptable by design. |
| `funtohomSeg` | incomplete | unproven | Opaque comparison map. | Acceptable by design. |
| `DUSeg` | invalid | unclear | `Function.Bijective` is unavailable without an import. | Add `import Mathlib.Logic.Function.Defs`; then the definition is well-formed. |
| `KCSSClosedUnderLaxPullback` | incomplete | unproven | Opaque proposition. | Acceptable by design after the import repair. |
| `half_reduction` | incomplete | unproven | Axiom for cosmos infrastructure not in Mathlib. | Matches the stated open/formalization gap; not invalid. |
| `CosmosInternalYoneda` | valid | unproven | None after import repair. | Valid as a `Prop` definition of the conjectural reverse direction. |
| `fullLaxPullbackReduction` | valid | unproven | None after import repair. | Valid as an alias, but it is not itself an iff theorem. |
| `RepSm` | incomplete | unproven | Opaque infrastructure placeholder. | Acceptable by design. |
| `DirectedSIPRep` | valid | unproven | None after import repair. | Valid placeholder, definitionally equal to `DUSeg`. |
| `rep_theory_corollary` | incomplete | unproven | Axiom. | By design, though in this toy shadow it could be proved by `fun h => h`. |

Reasonable de-axiomatization for the last toy corollary, if desired:

```lean
theorem rep_theory_corollary : DUSeg → DirectedSIPRep := fun h => h
```

The three structures `FiniteSegal`, `SegalFunctor`, and `NoGoFibreCounterexample` also elaborate; they carry data, not proof obligations.

SUMMARY: 11 valid, 1 invalid, 10 incomplete  
VERDICT: NEEDS_FIX
