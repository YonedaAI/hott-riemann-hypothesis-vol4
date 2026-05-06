---
reviewer: codex (OpenAI)
type: haskell
topic: oq3-directed-univalence
round: 2
date: 2026-05-06T04:15:25Z
---
- `src/oq3-directed-univalence/Properties.hs:52`: `isSegal` never checks associativity, so non-associative composition tables with identities can still pass as Segal. Concrete fix: add an associativity conjunct over all composable triples and compare `(h . g) . f` with `h . (g . f)` via `compose`.

- `src/oq3-directed-univalence/Proofs.hs:425`: `proof_homtofunFuntohomOnCylinder` is still quantified over `enumerateFunctors`, not `enumerateDirectedPaths`, while the stated reverse round-trip is over cylinders/paths. Concrete fix: iterate over `enumerateDirectedPaths a b`, call `funtohomFinite p`, rebuild with `homtofunFinite a b g`, and compare against `p`.

- `src/oq3-directed-univalence/Main.hs:79`: CLI output still says the fibre is “non-Segal in TTT”, overstating the documented proxy. Concrete fix: change it to say the `1-truncated cardinality proxy` is expected to return `False`.

VERDICT: NEEDS_FIX