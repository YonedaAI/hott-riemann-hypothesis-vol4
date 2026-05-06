---
reviewer: codex (OpenAI)
type: haskell
topic: oq3-directed-univalence
round: 1
date: 2026-05-06T04:09:28Z
---
**Findings**

- `src/oq3-directed-univalence/Proofs.hs:209` and `src/oq3-directed-univalence/Proofs.hs:401`: the reverse inverse check only tests cylinders produced by `homtofunFinite` from enumerated functors. The paper states the reverse equation for all `p : Hom` / directed paths (`papers/latex/oq3-directed-univalence.tex:682`). Fix: iterate over `dps = enumerateDirectedPaths src tgt`, extract `g <- funtohomFinite p`, rebuild `homtofunFinite src tgt g`, and compare against `p`.

- `src/oq3-directed-univalence/Proofs.hs:224` and `src/oq3-directed-univalence/Proofs.hs:282`: theorem-level and equational proof libraries omit `parallelPair`, while the paper says the computational cross-check includes the parallel pair and a 6-type library (`papers/latex/oq3-directed-univalence.tex:690`, `papers/latex/oq3-directed-univalence.tex:1185`). Fix: add `parallelPair` to `libUniv` and `proofLibrary`, or weaken the paper/output claims to match the actual 5-type theorem/proof suite.

- `src/oq3-directed-univalence/Proofs.hs:224`: `prop_finiteDirectedUnivalence` is presented as a wrapper for `thm:fin-dir-univ`, but it checks only a fixed library, whereas the theorem quantifies over all finite Segal types (`papers/latex/oq3-directed-univalence.tex:573`). Fix: rename this as a bounded/library regression property, or add a bounded well-formed `FiniteSegal` generator and state the bound explicitly.

- `src/oq3-directed-univalence/Properties.hs:90` and `src/oq3-directed-univalence/Properties.hs:218`: the no-go witness reduces non-Segalness to `hom i k <= 1`, but the paper’s argument is about two distinct 2-cell fillers for the same fibre-composable pair (`papers/latex/oq3-directed-univalence.tex:763`). Fix: model fibre objects/morphisms/2-cells explicitly, or downgrade the Haskell claim to “cardinality proxy” rather than a sound check of `nogo:fibre-prelim`.

- `src/oq3-directed-univalence/Properties.hs:292`: several “for every library pair” properties use `forAll (elements namedLibrary)`, so 100 QuickCheck tests are probabilistic coverage, not exhaustive coverage of the finite library. Fix: replace these with deterministic `conjoin` over all named pairs, as done in `prop_finiteDirectedUnivalence`.

- `src/oq3-directed-univalence/Core.hs:43`: `FiniteSegal` exposes raw `Int` fields and the record constructor, so invalid states such as negative `nObj`, negative Hom cardinalities, incomplete Hom matrices, or ill-typed extra composition entries are representable. Fix: hide the constructor behind a smart constructor/validator, use `Natural` or checked newtypes for cardinalities, and make `isSegal` reject invalid finite tables before checking identities/composition.

I did not find missing top-level type signatures or incomplete pattern matches in the reviewed source. The cabal file does include `-Wall -Wextra -Werror` at `src/oq3-directed-univalence/oq3-directed-univalence.cabal:17`.

VERDICT: NEEDS_FIX