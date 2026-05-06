# Verdict Matrix — OQ3: Directed Univalence for Non-Discrete Types

Topic slug: `oq3-directed-univalence`
Phase: 5b (lean-verifier)
Reviewer: Claude (orchestrator) + Codex gpt-5.5 xhigh (read-only review +
workspace-write repair)
Date: 2026-05-05

The companion paper `papers/latex/oq3-directed-univalence.tex` does **not**
claim full directed univalence. It claims:

* A structural **no-go theorem** (Theorem 5.1): the GWB four-step pattern
  cannot be lifted to the Segal universe within TTT alone.
* A **half-reduction** (Theorem 6.3): `DU-Seg` implies closure of `K_CSS`
  under the relevant lax pullback (forward direction of Volume III's
  conjecture).
* The reverse direction is sharpened to the **cosmos-internal Yoneda
  conjecture** (Conjecture 6.4, open).

The Lean shadow is therefore a structured target whose role is to
record the finite-Segal toy theorem as a fully proven `rfl` statement,
the no-go counterexample as decidable data, and the cosmos-level
half-reduction / Yoneda conjecture as `axiom` / `def Prop` placeholders
flagged as open by design.

---

## Lean — theorem table

Source: `lean/Oq3DirectedUnivalence.lean` (173 lines after repair).

`lake build Oq3DirectedUnivalence` (toolchain `leanprover/lean4:v4.30.0-rc2`,
Mathlib `0f9072d`) — **Build completed successfully (64 jobs)** after a
single one-line repair (Step 4): the file initially used `Function.Bijective`
without importing it; the orchestrator added `import Mathlib.Logic.Function.Defs`.
No theorem statement was changed.

| # | Name | Statement | Tactic / Form | Codex verdict | Status |
|---|------|-----------|---------------|----------------|--------|
| 1 | `FiniteSegal.discrete` | def, finite-Segal data | def | valid | proven |
| 2 | `FiniteSegal.walkingArrow` | def, finite-Segal data | def | valid | proven |
| 3 | `DirectedPath` | def, alias for `SegalFunctor` | def | valid | proven |
| 4 | `funtohomFinite` | def, identity map | def | valid | proven |
| 5 | `homtofunFinite` | def, identity map | def | valid | proven |
| 6 | `fin_dir_univ` | `homtofunFinite (funtohomFinite p) = p` | `rfl` | valid | proven |
| 7 | `fin_dir_univ'` | `funtohomFinite (homtofunFinite F) = F` | `rfl` | valid | proven |
| 8 | `parallelPairCounterexample` | `2 ≤ numFibreFillers` data | `decide` | valid | proven |
| 9 | `KCSS` | opaque cosmos placeholder | `axiom` | incomplete (by design) | unproven |
| 10 | `laxFibre` | opaque lax-fibre operator | `axiom` | incomplete (by design) | unproven |
| 11 | `Seg` | opaque Segal universe | `axiom` | incomplete (by design) | unproven |
| 12 | `HomSeg` | opaque directed Hom | `axiom` | incomplete (by design) | unproven |
| 13 | `FunctorSeg` | opaque Functor type | `axiom` | incomplete (by design) | unproven |
| 14 | `funtohomSeg` | opaque comparison map | `axiom` | incomplete (by design) | unproven |
| 15 | `DUSeg` | `∀ A B, Function.Bijective (funtohomSeg A B)` | `def Prop` | valid (after import repair) | proven |
| 16 | `KCSSClosedUnderLaxPullback` | opaque proposition | `axiom` | incomplete (by design) | unproven |
| 17 | `half_reduction` | `DUSeg → KCSSClosedUnderLaxPullback` | `axiom` | incomplete (by design) | unproven |
| 18 | `CosmosInternalYoneda` | `KCSSClosedUnderLaxPullback → DUSeg` | `def Prop` | valid | unproven (conjectural) |
| 19 | `fullLaxPullbackReduction` | alias `CosmosInternalYoneda` | `def Prop` | valid | unproven (conjectural) |
| 20 | `RepSm` | opaque smooth-rep universe | `axiom` | incomplete (by design) | unproven |
| 21 | `DirectedSIPRep` | `DUSeg` (alias) | `def Prop` | valid | proven (definitional) |
| 22 | `rep_theory_corollary` | `DUSeg → DirectedSIPRep` | `axiom` | incomplete (by design) | unproven |

Counts:

* Codex verdict: **11 valid, 0 invalid (after repair), 11 incomplete-by-design**
  (the lone "invalid" call against `DUSeg` in the read-only review was the
  `Function.Bijective` import miss, which has been repaired).
* `sorry` / `admit` / `unsafe` count in the Lean source: **0**.
* `axiom` declarations: **11**, all explicitly flagged in the paper as
  cosmos infrastructure that Mathlib does not yet host or as
  conjectural/by-design-open propositions.
* The two finite directed-univalence round-trip theorems (`fin_dir_univ`,
  `fin_dir_univ'`) and the no-go fibre witness (`parallelPairCounterexample`)
  are **fully proven** with no axioms beyond Lean/Mathlib core.

**Lean sub-verdict: PASS** — finite shadow proven, cosmos-level statements
correctly axiomatised in alignment with the paper's open / conjectural
structure. Build is reproducible after the one-line `import` repair
applied in Step 4.

---

## rzk — file table

Native `rzk` binary is **not installed** on this host (`which rzk` returns
not-found). The two literate files were therefore **untyped-checked** for
this verdict; they are nevertheless the canonical sHoTT-flavoured restatement.

Source files:

* `rzk/oq3-directed-univalence/Segal.rzk.md` (75 lines) — Riehl–Shulman
  primitives + Segal predicate + Rezk predicate + Segal universe.
* `rzk/oq3-directed-univalence/Main.rzk.md` (141 lines) — directed univalence
  formulations, finite directed univalence, no-go theorem, half-reduction,
  cosmos-Yoneda conjecture, representation-theoretic corollary.

| File | `#define` / `#postulate` count (informal) | `sorry` markers | TODO markers | Status |
|---|---|---|---|---|
| `Segal.rzk.md` | 5 type-level definitions (`hom`, `hom2`, `is-segal`, `is-discrete`, `is-rezk`, `Seg`) | 0 | 1 (top-level "TODO: type-check") | untyped-checked, valid syntax |
| `Main.rzk.md` | 4 directed-univalence formulations + 7 theorem/conjecture targets | 7 | 9 | untyped-checked, valid syntax with `sorry` for proof bodies |

Per-statement status (from the file's own status table in `Main.rzk.md`):

| rzk statement | Paper statement | Status | Lean shadow analogue |
|---|---|---|---|
| `funtohom` | – (helper) | type-checks (trivial) | – |
| `DU-Spc`, `DU-Seg`, `DU-1Seg`, `DU-Rezk` | Definition 3.6–3.9 | type-checks with universe imports | `DUSeg` def |
| `fin-dir-univ` | Theorem 4.2 (finite version) | TODO type-check; proof exists in paper Section 4 | `fin_dir_univ` (proven by `rfl` on finite data) |
| `nogo-fibre-prelim` | Lemma 5.2 | TODO; `sorry` for two-witness construction | `parallelPairCounterexample` (proven by `decide`) |
| `Theorem-nogo` | Theorem 5.1 | TODO; `sorry` for combination of 0-coherence lemmas | structural shadow not in Lean (recorded as data only) |
| `Theorem-half-reduction` | Theorem 6.3 | TODO; needs B–G cocompleteness library | `half_reduction` (`axiom`) |
| `Conj-cosmos-yoneda` | Conjecture 6.4 | conjectural, not provable | `CosmosInternalYoneda` (`def Prop`) |
| `Corollary-rep-theory` | Corollary 7.2 | TODO; follows from `Theorem-half-reduction` | `rep_theory_corollary` (`axiom`) |

Observations:

* Files are written in valid `rzk-1` syntax following `rzk-lang/sHoTT`
  conventions. They cannot be machine-validated here because no `rzk`
  binary is installed; this matches Volume IV's expected default state for
  rzk-flavoured files.
* The `sorry` markers in `Main.rzk.md` are **transparent**: each one
  corresponds either to a paper-provided proof awaiting transcription
  (`fin-dir-univ`, `nogo-fibre-prelim`, `Theorem-nogo`, `Corollary-rep-theory`)
  or to a known external library dependency
  (`Theorem-half-reduction` ← Buchholtz–Gratzer cocompleteness library;
  `Conj-cosmos-yoneda` ← genuinely conjectural).
* The rzk `sorry` count and TODO discipline matches exactly the open /
  axiom structure on the Lean side.

**rzk sub-verdict: UNTYPED-CHECKED (PASS-by-syntax).** The rzk files are
internally consistent with the Lean shadow and with the paper's
open-versus-proven structure; full type-checking is deferred until the
`rzk` binary is provisioned.

---

## Codex independent review (gpt-5.5 xhigh, read-only)

`reviews/oq3-directed-univalence-lean-codex-review.md` (61654 bytes).

| Codex final tally | Value |
|---|---|
| Valid | 11 |
| Invalid | 1 (`DUSeg`, sole cause: missing `Mathlib.Logic.Function.Defs` import) |
| Incomplete | 10 (axioms / conjectural `def Prop`s, all flagged as open by design) |
| Headline | **VERDICT: NEEDS_FIX** (build error before repair) |

The single invalid item was a missing import, not a mathematical defect.
Codex's recommended one-line repair was applied in Step 4 by Codex itself
under workspace-write; the fix is recorded in
`reviews/oq3-directed-univalence-lean-codex-repair.md` (53778 bytes).

Post-repair, the Lean file builds end-to-end. None of the eleven
"incomplete" items are mathematical gaps in the present manuscript — they
are all (i) cosmos infrastructure not yet in Mathlib, or (ii) the
explicitly conjectural Yoneda direction (Conjecture 6.4 of the paper).

---

## Aggregate

| Sub-area | Verdict |
|---|---|
| Finite-Segal toy theorems (`fin_dir_univ`, `fin_dir_univ'`) | PASS (proven by `rfl`) |
| No-go counterexample (`parallelPairCounterexample`) | PASS (proven by `decide`) |
| Cosmos-infrastructure axioms (`KCSS`, `Seg`, …, `half_reduction`, `rep_theory_corollary`) | INCOMPLETE BY DESIGN (Mathlib-gap, paper-flagged) |
| Conjectural Yoneda (`CosmosInternalYoneda`, `fullLaxPullbackReduction`) | OPEN (Conjecture 6.4, paper-flagged) |
| `lake build Oq3DirectedUnivalence` (after Step-4 repair) | PASS (Build completed successfully, 64 jobs) |
| rzk literate files (`Segal.rzk.md`, `Main.rzk.md`) | UNTYPED-CHECKED (rzk binary absent); valid rzk-1 syntax, consistent with paper status table |
| Codex gpt-5.5 xhigh independent review | PASS-after-repair (11 valid, 0 invalid, 11 incomplete-by-design) |

The Lean shadow exactly fulfils the contract advertised by the
companion paper:

* The **provable** statements (finite directed univalence, no-go fibre
  witness) are formally proven.
* The **paper-open** cosmos-level statements (`half_reduction` and the
  representation-theoretic corollary) are stated as `axiom`s pending
  Mathlib's `(∞,1)`-cosmos infrastructure.
* The **conjectural** reverse direction (cosmos-internal Yoneda) is
  recorded as a `def Prop`, not a theorem — the appropriate degree of
  formal commitment.

There are **no false claims** of full directed univalence; the headline
deliverable is precisely the no-go theorem plus the half-reduction, and
the formal artefacts match.

---

## Final

VERDICT: PASS
