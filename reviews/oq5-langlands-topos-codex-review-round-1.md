---
reviewer: codex (OpenAI)
type: formatting
paper: oq5-langlands-topos
round: 1
date: 2026-05-06T03:19:27Z
---

Reviewed source plus current `oq5-langlands-topos.log`. The PDF build completed, but warnings remain.

1. [Line 22](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/oq5-langlands-topos.tex:22), [81](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/oq5-langlands-topos.tex:81): `everypage` is legacy and the log warns breakage may occur.
Fix: remove `\usepackage{everypage}` and replace `\AddEverypageHook{...}` with LaTeX’s native `\AddToHook{shipout/background}{...}`.

2. [Lines 116, 423, 436](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/oq5-langlands-topos.tex:116): current log has undefined `def:open-compact-internal` references. The label exists at line 412, so this is likely an incomplete LaTeX pass issue, not a missing label.
Fix: build with `latexmk -pdf papers/latex/oq5-langlands-topos.tex` or run `pdflatex` twice.

3. [Lines 176, 226, 270, 491](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/oq5-langlands-topos.tex:176): section/subsection headings contain math, causing `hyperref` PDF-string warnings and degraded bookmarks.
Fix: wrap headings with `\texorpdfstring{...}{...}` or define `\pdfstringdefDisableCommands` for `\Topos`, `\infty`, `\kappa`.

4. [Line 267](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/oq5-langlands-topos.tex:267): mixed math/text bracing: `\{$locally constant maps $S \to \N\}$`.
Fix: use one math expression: `$N(S)=...=\{\,\text{locally constant maps } S\to\N\,\}$`.

5. Overfull boxes remain:
[237-238](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/oq5-langlands-topos.tex:237), [400-401](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/oq5-langlands-topos.tex:400), [413-414](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/oq5-langlands-topos.tex:413), [500-501](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/oq5-langlands-topos.tex:500), [547-548](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/oq5-langlands-topos.tex:547), [557-558](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/oq5-langlands-topos.tex:557), [565-566](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/oq5-langlands-topos.tex:565), [627-628](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/oq5-langlands-topos.tex:627).
Fix: split long prose, move long math/code identifiers to display/list form, especially the theorem-name list at line 547, which is 121pt overfull.

6. [Lines 691-692](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/oq5-langlands-topos.tex:691): bibliography has an underfull hbox.
Fix: add `\raggedright` or `\emergencystretch=2em` inside `thebibliography`.

7. [Lines 112 and 116](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/oq5-langlands-topos.tex:112): abstract uses raw arXiv/journal references while the body uses `\cite`.
Fix: replace raw parentheticals with `\cite{Shulman2019}`, `\cite{Rasekh2018}`, `\cite{Schreiber2013,Shulman2018}`.

No missing packages, fatal compilation errors, missing source labels, or missing bibliography entries found.

VERDICT: NEEDS_FIX
