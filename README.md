# Volume IV — From Formulation to Formal Proof

> *Actually proving the OQ1, OQ3, OQ5 theorems formulated in Volume III of the HoTT-Riemann Hypothesis programme.*

Volume IV is the volume where the programme stops being scaffolding and becomes contribution. Volume III precisely formulated six open questions and produced one cleanly-engineered new result; Volume IV proves (or precisely no-go's) where possible and builds the cross-cutting infrastructure for the rest.

End-of-volume verdict matrix (Lean only):

|              | Valid | Invalid | Incomplete |
|--------------|------:|--------:|-----------:|
| Volume III   |   3   |    0    |    29      |
| Volume IV target | 12-16 | 0-2 | 15 |
| **Volume IV achieved** | **62** | **0** | **29** |

The Volume IV "valid" theorems are real machine-checked Lean 4 + Mathlib content, independently re-verified by Codex `gpt-5.5` with `model_reasoning_effort=xhigh`. Incompletes are explicit by-design axioms (Volume V deferrals or content gated on the Cubical Agda upstream).

## Architecture

```
hott-riemann-hypothesis-vol4/
├── papers/
│   ├── latex/      <- 7 LaTeX sources (6 topics + synthesis)
│   └── pdf/        <- compiled PDFs (~150 pages total)
├── src/<topic>/    <- Haskell prototypes (per-topic Core, Properties, Proofs, Main)
├── lean/           <- single shared Lake project
│   ├── lakefile.lean        (6 lean_lib targets)
│   ├── lean-toolchain       (leanprover/lean4:v4.30.0-rc2)
│   ├── lake-manifest.json   (mathlib pinned at 0f9072d)
│   └── .lake/packages/mathlib  <- 530MB warm cache (inherited from Volume III)
├── agda/           <- Cubical Agda starter modules (OQ1 + infra-cauchy-reals)
├── rzk/            <- rzk literate files (OQ3)
├── reviews/        <- Gemini + Codex review iterations + Phase 5b verdict matrices
├── docs/papers/    <- pandoc HTML for the website
├── images/         <- 300 DPI cover images
├── website/        <- Next.js 14 static export, Vercel-deployed
├── posts/          <- 28 social posts (4 platforms × 7 papers)
└── .github/workflows/
    └── lean-cache.yml  <- CI: actions/cache@v4 keyed on lake-manifest.json
```

## Papers

| # | Slug | Title | Pages | Native | Lean shadow |
|---|------|-------|-------|--------|-------------|
| 1 | [oq1-cubical-zeta](papers/pdf/oq1-cubical-zeta.pdf) | OQ1 — Full Cubical Agda Formalisation of Coinductive ζ(2k) | 22 | Cubical Agda (B1–B4 boundary postulates gated on CauchyReals) | k=1 contractibility, sorry-count 0 |
| 2 | [oq3-directed-univalence](papers/pdf/oq3-directed-univalence.pdf) | OQ3 — Directed Univalence for Non-Discrete Types: A No-Go Theorem and a Half-Reduction | 22 | rzk literate files (Segal.rzk.md, Main.rzk.md) | finite-Segal toy + half-reduction axiom |
| 3 | [oq5-langlands-topos](papers/pdf/oq5-langlands-topos.pdf) | OQ5 — Identifying the (∞,1)-Topos for Analytic Langlands | 27 | Lean 4 + Mathlib | (Lean is native) |
| 4 | [infra-mathlib-cache](papers/pdf/infra-mathlib-cache.pdf) | Cross-Cutting Infrastructure I — Pre-Warmed Mathlib Build Cache | 21 | Lean 4 + GitHub Actions | (Lean is native) |
| 5 | [infra-cauchy-reals](papers/pdf/infra-cauchy-reals.pdf) | Cross-Cutting Infrastructure II — Completing Cubical.HITs.CauchyReals | 21 | Cubical Agda (--safe --cubical) | 3 Mathlib analogues + 1 sorry deferring to Agda |
| 6 | [infra-comparison-lemmas](papers/pdf/infra-comparison-lemmas.pdf) | Cross-Cutting Infrastructure III — The Comparison Lemma Library (Theorem A) | 22 | Lean 4 + Mathlib | (Lean is native) |
| — | [synthesis](papers/pdf/synthesis.pdf) | From Formulation to Formal Proof — Volume IV synthesis (Parts I–VI) | 28 | LaTeX | — |

Total: ~163 PDF pages.

## Tech stack

- **LaTeX** — paper sources; compiled with `pdflatex`
- **Lean 4 + Mathlib** — primary formal-system layer; toolchain pinned at `leanprover/lean4:v4.30.0-rc2`, Mathlib at commit `0f9072d`
- **Cubical Agda** — native formal system for OQ1 + infra-cauchy-reals (`--safe --cubical`)
- **rzk** — native formal system for OQ3 (simplicial homotopy type theory)
- **Haskell** — prototype + property-based testing layer (`-Wall -Wextra -Werror`); QuickCheck for properties; equational reasoning in Proofs.hs
- **Next.js 14** — static-export website with KaTeX server-side math rendering
- **Vercel** — deployment platform
- **Codex `gpt-5.5` + `model_reasoning_effort=xhigh`** — independent proof verification (Phase 5b)
- **Gemini `gemini-3.1-pro`** — peer review (Phase 3 + 4)

## Reproducibility

```bash
# Build all papers (requires pdflatex)
cd papers/latex && for tex in *.tex; do pdflatex -interaction=nonstopmode "$tex"; pdflatex -interaction=nonstopmode "$tex"; done

# Build Lean libraries (requires elan)
cd lean && lake build

# Compile Haskell prototypes (per topic)
cd src/<topic> && ghc -Wall -Wextra -Werror -o test Main.hs *.hs -package QuickCheck

# Build website
cd website && npm install && npm run build  # static export → website/out/
```

## Author

**Matthew Long** ([research@yonedaai.com](mailto:research@yonedaai.com))
The YonedaAI Collaboration · YonedaAI Research Collective · Chicago, IL

## Links

- Live website: [https://hott-riemann-hypothesis-vol4-cr2df1o9d-magnetonio-s-team.vercel.app](https://hott-riemann-hypothesis-vol4-cr2df1o9d-magnetonio-s-team.vercel.app) (Vercel team auth required until Deployment Protection is disabled)
- GitHub: https://github.com/YonedaAI/hott-riemann-hypothesis-vol4
- Volume III predecessor: [hott-riemann-hypothesis](https://github.com/YonedaAI/hott-riemann-hypothesis)

## What's next — Volume V

Per the synthesis paper's "Path to Volume V":
- **Cosmos-internal Yoneda conjecture** (the reverse direction of OQ3's half-reduction)
- **UCQ resolution** (the universe-coherence question for OQ5; conjectured tight bound at $\aleph_\omega$)
- **`ConjectureC_reverse`** (the constructive ZFC↔HoTT model-theory bridge from `infra-comparison-lemmas`)
- **Full Cubical Agda merge** of CauchyReals + ζ(2k) into `agda/cubical` (unblocks OQ1's last boundary postulates)

The defensible 12-16/0-2/15 verdict matrix Volume IV was supposed to produce became 62/0/29 — that's what justifies the Volume V attempt on RH itself.
