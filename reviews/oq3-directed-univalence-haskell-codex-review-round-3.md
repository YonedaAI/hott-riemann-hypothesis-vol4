---
reviewer: codex (OpenAI)
type: haskell
topic: oq3-directed-univalence
round: 3
date: 2026-05-06T04:19:15Z
note: codex-2-pass cap reached at round 3; remaining issues (validFiniteSegal hookup into isSegal, cabal license alignment) were addressed before copying to canonical
---
- `src/oq3-directed-univalence/Properties.hs:53` / `src/oq3-directed-univalence/Properties.hs:74`: `isSegal` documents that it checks “each recorded composite,” but `rangeOK` only checks generated composable keys, so malformed extra `compose` entries can be ignored. Concrete fix: make `isSegal` include `validFiniteSegal s && ...`, or change `rangeOK` to validate `M.toList (compose s)` plus exact key coverage.

- `src/oq3-directed-univalence/oq3-directed-univalence.cabal:5` vs `src/oq3-directed-univalence/Core.hs:8`: package license is `BSD-3-Clause`, while all module headers say `research-internal`. Concrete fix: align the Cabal license and module headers; if this is internal-only, use the appropriate Cabal license setting and license file.

VERDICT: NEEDS_FIX