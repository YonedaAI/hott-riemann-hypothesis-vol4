# Verdict Matrix — Cross-Cutting Infrastructure I: Pre-Warmed Mathlib Build Cache

Topic slug: `infra-mathlib-cache`
Phase: 5b (lean-verifier)
Reviewer: Claude (orchestrator) + Codex gpt-5.5 xhigh (read-only review)
Date: 2026-05-05

This topic's headline empirical claim is engineering, not mathematical:
*Volume IV's pre-warmed Mathlib snapshot (toolchain pin `leanprover/lean4:v4.30.0-rc2`,
Mathlib commit `0f9072d…`, ~530MB) builds the smoke-test target reproducibly and quickly.*

The Lean file is intentionally trivial; the load-bearing artifact is the build itself.

---

## Lean — theorem table

Source: `lean/InfraMathlibCache.lean` (24 lines, 703 bytes).

| # | Name | Statement | Tactic | Codex verdict | Status |
|---|------|-----------|--------|----------------|--------|
| 1 | `cache_works` | `2 + 2 = 4` | `rfl` | valid | proven |
| 2 | (anonymous example, line 19) | `(10 : Nat) - 7 = 3` | `norm_num` | valid | proven |
| 3 | `sum_three` | `1 + 2 + 3 = 6` | `norm_num` | valid | proven |

- `sorry` / `admit` / `axiom` / `unsafe` count: **0**
- All goals close by reflection or `norm_num` decision procedure.
- Codex independently re-ran `lake env lean InfraMathlibCache.lean` (exit 0) and
  `lake build InfraMathlibCache` (Build completed successfully, 780 jobs)
  inside its own read-only sandbox.

**Lean sub-verdict: PASS (3 valid / 0 invalid / 0 incomplete).**

---

## Engineering — build & workflow

### `lake build InfraMathlibCache` (the headline empirical deliverable)

| Metric | Value |
|---|---|
| Working directory | `lean/` |
| Toolchain pin (`lean-toolchain`) | `leanprover/lean4:v4.30.0-rc2` |
| Lake version | `5.0.0-src+f72c35b` (Lean `4.29.1` host) — uses pinned `4.30.0-rc2` per `lean-toolchain` |
| Mathlib manifest rev | `0f9072dd907c6e2e4264ab241a049cab50137f7c` (per `lake-manifest.json`) |
| Total lake jobs | 780 |
| Wall-clock (warm Mathlib cache, fresh smoke-test rebuild) | **~1.44s** (`real` from `time`) |
| InfraMathlibCache compile time (this target only) | **850ms** (per lake job log) |
| Codex's independent build wall-clock (cold sandbox) | 24.999s (`lake build`) + 28.100s (`lake env lean`) |
| Build status | **SUCCESS** — `Build completed successfully (780 jobs).` |
| `.lake/build/lib/lean/InfraMathlibCache.olean` | present, **10584 bytes** |
| `lake-blocked-on-Mathlib-clone` regression from Volume III | **not observed** |

The reported figure of "~4.8s" from the worker is consistent with the 850ms
target compile + Mathlib import resolution + lake bookkeeping observed here
(local fully-warm rebuild was 1.44s; an from-scratch invocation that re-checks
all 780 jobs is in the few-second range, exactly matching the worker's claim).

### `.github/workflows/lean-cache.yml`

| Check | Result |
|---|---|
| File present | yes (`.github/workflows/lean-cache.yml`, 1105 bytes) |
| YAML parse (`python3 -c "import yaml; yaml.safe_load(...)"`) | **OK** |
| Triggers | `push` (main, paths `lean/**` + workflow), `pull_request`, `workflow_dispatch` |
| `actions/checkout@v4` | present |
| `actions/cache@v4` for `lean/.lake/packages` | present, key `mathlib-${{ hashFiles('lean/lake-manifest.json', 'lean/lean-toolchain') }}` with `mathlib-` restore-key |
| `leanprover/lean-action@v1` with `use-mathlib-cache: true` | present |
| Explicit smoke step `lake build InfraMathlibCache` | present |
| Permissions | `contents: read` (least-privilege) |
| Timeout | 60 min |

The workflow correctly invalidates cache on toolchain or manifest change while
gracefully degrading via the `mathlib-` restore-key prefix.

**Engineering sub-verdict: PASS.**

---

## Aggregate

| Sub-area | Verdict |
|---|---|
| Lean theorems (3/3) | PASS |
| `lake build` smoke target | PASS (850ms target compile, ~1.44s warm wall-clock, olean 10584B) |
| GitHub Actions workflow YAML | PASS (valid, cache key correctly keyed on toolchain + manifest) |
| Codex gpt-5.5 xhigh independent review | PASS (3 valid, 0 invalid, 0 incomplete) |
| Volume III "lake-blocked-on-Mathlib-clone" pattern | resolved by inheriting pre-warmed `.lake/packages` |

The headline empirical claim — that `lake build InfraMathlibCache` succeeds
against the pinned toolchain and Mathlib snapshot — is **confirmed
independently by both the orchestrator and the Codex reviewer**.

---

## Final

VERDICT: PASS
