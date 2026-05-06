---
reviewer: codex (OpenAI)
type: formatting
paper: synthesis
round: 2
date: 2026-05-06T03:51:52Z
---

Reading additional input from stdin...
OpenAI Codex v0.125.0 (research preview)
--------
workdir: /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
model: gpt-5.5
provider: openai
approval: never
sandbox: danger-full-access
reasoning effort: high
reasoning summaries: none
session id: 019dfb67-712f-7ba3-adc9-f682e06e930f
--------
user
Review papers/latex/synthesis.tex for LaTeX formatting issues: compilation errors, missing packages, broken references, inconsistent styling, overfull/underfull boxes. List all issues with line numbers and concrete fixes. End your response with a VERDICT line — exactly one of: VERDICT: PASS or VERDICT: NEEDS_FIX.
codex
I’ll inspect the target TeX source and nearby project files first, then run the narrowest available LaTeX/build checks so the findings are grounded in actual diagnostics rather than guesswork.
exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/synthesis.tex | sed -n '1,260p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
     1	\documentclass[12pt]{article}
     2	
     3	%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
     4	% Volume IV Synthesis -- HoTT-Riemann Hypothesis
     5	% From Formulation to Formal Proof
     6	% Author: Matthew Long, YonedaAI Research Collective
     7	%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
     8	
     9	% --- Encoding and fonts ---
    10	\usepackage[T1]{fontenc}
    11	\usepackage{lmodern}
    12	
    13	% --- Core math ---
    14	\usepackage{amsmath, amssymb, amsthm}
    15	\usepackage{mathtools}
    16	
    17	% --- Diagrams ---
    18	\usepackage{tikz-cd}
    19	\usepackage{tikz}
    20	\usetikzlibrary{positioning, arrows.meta, shapes.geometric, fit, backgrounds, calc}
    21	
    22	% --- Tables ---
    23	\usepackage{booktabs}
    24	\usepackage{array}
    25	\usepackage{longtable}
    26	
    27	% --- Listings ---
    28	\usepackage{listings}
    29	\usepackage{xcolor}
    30	
    31	% --- Graphics ---
    32	\usepackage{graphicx}
    33	
    34	% --- Page layout ---
    35	\usepackage[margin=1in]{geometry}
    36	
    37	% --- Microtype + emergency stretch ---
    38	\usepackage{microtype}
    39	\emergencystretch=2em
    40	
    41	% --- xurl for URL line breaking ---
    42	\usepackage{xurl}
    43	
    44	% --- References ---
    45	\usepackage{hyperref}
    46	\usepackage{cleveref}
    47	
    48	% --- enumitem ---
    49	\usepackage{enumitem}
    50	
    51	% --- Listings configuration ---
    52	\lstset{
    53	  basicstyle=\ttfamily\small,
    54	  breaklines=true,
    55	  columns=fullflexible,
    56	  keepspaces=true,
    57	  showstringspaces=false,
    58	  frame=single,
    59	  framesep=4pt,
    60	  rulecolor=\color{black!20},
    61	}
    62	
    63	% --- Theorem environments ---
    64	\newtheorem{theorem}{Theorem}[section]
    65	\newtheorem{proposition}[theorem]{Proposition}
    66	\newtheorem{lemma}[theorem]{Lemma}
    67	\newtheorem{corollary}[theorem]{Corollary}
    68	\theoremstyle{definition}
    69	\newtheorem{definition}[theorem]{Definition}
    70	\newtheorem{example}[theorem]{Example}
    71	\theoremstyle{remark}
    72	\newtheorem{remark}[theorem]{Remark}
    73	\newtheorem{conjecture}[theorem]{Conjecture}
    74	\newtheorem{principle}[theorem]{Principle}
    75	
    76	% --- Macros ---
    77	\newcommand{\N}{\mathbb{N}}
    78	\newcommand{\Z}{\mathbb{Z}}
    79	\newcommand{\Q}{\mathbb{Q}}
    80	\newcommand{\R}{\mathbb{R}}
    81	\newcommand{\C}{\mathbb{C}}
    82	\newcommand{\F}{\mathbb{F}}
    83	\newcommand{\Rc}{\mathbb{R}_c}
    84	\newcommand{\AAA}{\mathbb{A}}
    85	\newcommand{\Type}{\mathcal{U}}
    86	\newcommand{\Topos}{\mathcal{E}}
    87	\newcommand{\Spc}{\mathsf{Spc}}
    88	\newcommand{\Seg}{\mathsf{Seg}}
    89	\newcommand{\Rezk}{\mathsf{Rezk}}
    90	\newcommand{\Hom}{\mathsf{Hom}}
    91	\newcommand{\GL}{\mathrm{GL}}
    92	\newcommand{\Sm}{\mathrm{Sm}}
    93	\newcommand{\nuF}{\nu F_b}
    94	\newcommand{\Pzeta}{P_{\zeta(2k)}}
    95	\newcommand{\isContr}{\mathsf{isContr}}
    96	\newcommand{\isProp}{\mathsf{isProp}}
    97	\newcommand{\isSet}{\mathsf{isSet}}
    98	\newcommand{\HoTT}{\ensuremath{\mathsf{HoTT}}}
    99	\newcommand{\STT}{\ensuremath{\mathsf{STT}}}
   100	\newcommand{\TTT}{\ensuremath{\mathsf{TTT}}}
   101	\newcommand{\CSS}{\mathsf{CSS}}
   102	\newcommand{\rzk}{\textsf{rzk}}
   103	% `\path` is provided by hyperref/url; we keep that for URL line-breaking and
   104	% define a separate `\filepath` macro for monospace file paths in prose.
   105	\newcommand{\filepath}[1]{\nolinkurl{#1}}
   106	
   107	% --- GrokRxiv sidebar ---
   108	\definecolor{grokgray}{RGB}{110,110,110}
   109	\AddToHook{shipout/background}{%
   110	  \ifnum\value{page}=1
   111	    \begin{tikzpicture}[remember picture, overlay]
   112	      \node[
   113	        rotate=90,
   114	        anchor=south,
   115	        font=\Large\sffamily\bfseries\color{grokgray},
   116	        inner sep=0pt
   117	      ] at ([xshift=38pt, yshift=0.52\paperheight]current page.south west)
   118	      {GrokRxiv:2026.05.synthesis\quad
   119	       [\,math.GM\,]\quad
   120	       05 May 2026};
   121	    \end{tikzpicture}
   122	  \fi
   123	}
   124	
   125	% --- Title and author ---
   126	\title{From Formulation to Formal Proof:\\
   127	A Synthesis of Volume IV of the HoTT--Riemann Hypothesis Programme}
   128	
   129	\author{Matthew Long \\
   130	\textit{The YonedaAI Collaboration} \\
   131	\textit{YonedaAI Research Collective} \\
   132	Chicago, IL \\
   133	\texttt{research@yonedaai.com} $\cdot$ \url{https://yonedaai.com}}
   134	
   135	\date{05 May 2026}
   136	
   137	\begin{document}
   138	\maketitle
   139	
   140	\begin{abstract}
   141	Volume~III of the HoTT--Riemann Hypothesis programme \emph{formulated}
   142	six open questions and produced one engineered new result (the
   143	coinductive $\zeta(2k)$ certificate). Its Lean verdict matrix was
   144	3~valid / 0~invalid / 29~incomplete; the three valid items were
   145	definitional identities and 25\% of the incompletes were caused by an
   146	infrastructure failure (\texttt{lake build} blocked on Mathlib~master in a
   147	sandboxed environment). Volume~IV's remit was the opposite of
   148	formulation: \emph{prove the open theorems where possible, precisely
   149	no-go them where not, and erect standing infrastructure for the rest.}
   150	
   151	This synthesis paper unifies the six Volume~IV deliverables into a
   152	single narrative. We treat the deliverables as Parts~I--VI:
   153	(I)~oq1-cubical-zeta, (II)~oq3-directed-univalence,
   154	(III)~oq5-langlands-topos, (IV)~infra-mathlib-cache,
   155	(V)~infra-cauchy-reals, (VI)~infra-comparison-lemmas. We exhibit a
   156	compositional dependency diagram in which the three infrastructure
   157	parts (IV--VI) underpin the three research parts (I--III). We
   158	identify five cross-cutting themes: the \emph{toolchain-pinning
   159	lesson} (Part~IV fixes the dominant blocker from Volume~III); the
   160	\emph{CauchyReals dependency chain} (Part~V unblocks Part~I); the
   161	\emph{Theorem~A citation API} (Part~VI exports a stable interface
   162	that Parts~I and~III consume by name); the \emph{verdict-matrix arc}
   163	(from 3/0/29 to a projected 12--16/0--2/15); and the
   164	\emph{no-go-as-contribution} principle (Part~II's no-go theorem is a
   165	real result, not a failure). We document a unified mathematical
   166	framework that spans all six topics: a \emph{stratified-internal-language}
   167	view in which each level (cache, reals, comparison, contractibility,
   168	no-go, topos audit) is a sheaf of refinements of the level beneath
   169	it. We close with a path to Volume~V, an explicit risk assessment of
   170	where Volume~IV's claims may not survive peer review, and a
   171	conservative projection for the next verdict matrix.
   172	
   173	The volume is, deliberately, a half-step rather than a full step
   174	toward the Riemann Hypothesis. It does not prove RH; it does not
   175	even close the analytic Langlands gap. What it does is convert
   176	Volume~III's collection of formulated questions into a smaller
   177	collection of \emph{tractable} questions, each gated on a single
   178	Volume~V deliverable: cosmos-internal Yoneda (from Part~II), UCQ
   179	resolution (from Part~III), \verb|ConjectureC_reverse| (from
   180	Part~VI), and the merged Cubical Agda library (from Parts~I and~V).
   181	The principal honest finding of the volume is that Volume~III's
   182	``E\_cond is elementary'' claim was correct in the
   183	\emph{universe-stratified} sense, and that the universe-coherence
   184	question (UCQ) at $\aleph_\omega$, not the local axiom check, is the
   185	remaining hard open question.
   186	\end{abstract}
   187	
   188	\tableofcontents
   189	
   190	\newpage
   191	
   192	\section{Introduction}\label{sec:intro}
   193	
   194	\subsection{The volume's place in the programme}
   195	
   196	The HoTT--Riemann Hypothesis programme is a multi-volume effort to
   197	formulate, then prove, the Riemann Hypothesis as a proposition in
   198	homotopy type theory. Volumes~I and~II established foundations:
   199	six perspectives on mathematical content (naive, ZFC, categorical,
   200	Yoneda, HoTT, structural) and a six-gate roadmap toward RH using the
   201	constructive Cauchy reals~$\Rc$ and a coinductive $\zeta$ candidate.
   202	Volume~III formulated six open questions (OQ1--OQ6), drafted papers
   203	averaging 28~pages each, and shipped one cleanly engineered new
   204	result: the coinductive $\zeta(2k)$ certificate verified through
   205	$k = 6$. Its Lean verdict matrix was 3~valid / 0~invalid /
   206	29~incomplete~\cite{Vol3LeanVerdicts}. The three valid items were
   207	definitional finite-shadow identities in the OQ4 toy model;
   208	approximately 75\% of the 29 incompletes were intentional formulation
   209	scaffolds with explicit \verb|sorry|, and the remaining 25\% were
   210	infrastructure failures (\texttt{lake build} blocked).
   211	
   212	Volume~IV's job, per the project mission brief, was to attack the
   213	open problems. Three primary research targets were chosen ---
   214	\textbf{OQ1}, \textbf{OQ3}, \textbf{OQ5} --- each gated on a
   215	specific piece of infrastructure that had to be built first:
   216	
   217	\begin{itemize}
   218	\item \textbf{infra-mathlib-cache}: pin Mathlib, pre-warm the build
   219	cache, write a CI workflow that survives sandboxed builds. This
   220	unblocks all four Lean topics.
   221	\item \textbf{infra-cauchy-reals}: complete the unfinished portions
   222	of Booij--M\"ortberg's \filepath{Cubical.HITs.CauchyReals}, the
   223	single most load-bearing piece of missing infrastructure. This
   224	unblocks the OQ1 contractibility proof in Cubical Agda.
   225	\item \textbf{infra-comparison-lemmas}: extract Theorem~A of
   226	Volume~III's foundational comparison paper into a Lean library
   227	(\filepath{InfraComparisonLemmas.lean}) that downstream papers can
   228	cite by name. This stabilises the cross-paper API.
   229	\end{itemize}
   230	
   231	The three research targets feed off the three infrastructure
   232	deliverables: OQ1 cites Part~VI for polynomial-identity transfer of
   233	its $q_k$ Bernoulli coefficients, awaits Part~V's CauchyReals merge
   234	for its full Cubical Agda formalisation, and uses Part~IV's pinned
   235	toolchain to compile its Lean shadow; OQ3 builds a fresh
   236	\rzk{}-formalisation of the partial result; OQ5 cites Part~VI for
   237	field-axiom transfer in $\Topos_{\mathrm{cond}}$, depends on Part~II's
   238	no-go to redirect its representation-theoretic side, and relies on
   239	Part~IV for its Lean stub.
   240	
   241	\subsection{What this synthesis paper does}
   242	
   243	This paper synthesises the six Volume~IV deliverables into a single
   244	narrative. It is not a re-derivation of any individual paper; the
   245	six worker papers \cite{Long2026OQ1, Long2026OQ3, Long2026OQ5,
   246	Long2026MathlibCache, Long2026CauchyReals, Long2026Comparison} stand
   247	on their own. Instead, the present paper does four things that no
   248	individual worker paper could do:
   249	
   250	\begin{enumerate}
   251	\item \textbf{Composition narrative.} Section~\ref{sec:dependency}
   252	exhibits a compositional dependency diagram showing how the six
   253	parts build on each other. The infrastructure layer (Parts~IV--VI)
   254	is shown to underpin the research layer (Parts~I--III).
   255	
   256	\item \textbf{Cross-cutting themes.} Section~\ref{sec:themes}
   257	identifies five themes that appear across multiple worker papers
   258	but no single one of them: toolchain pinning, the CauchyReals
   259	chain, the Theorem~A citation API, the verdict-matrix arc, and
   260	the no-go-as-contribution principle.

exec
/usr/local/bin/zsh -lc 'pwd && rg --files' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
src/infra-cauchy-reals/Core.hs
src/infra-cauchy-reals/Properties.hs
src/infra-cauchy-reals/Main.hs
src/infra-cauchy-reals/Proofs.hs
src/oq5-langlands-topos/Core.hs
src/oq5-langlands-topos/Properties.hs
src/oq5-langlands-topos/Main.hs
src/oq5-langlands-topos/Proofs.hs
src/infra-mathlib-cache/Core.hs
src/infra-mathlib-cache/Properties.hs
src/infra-mathlib-cache/Main.hs
src/infra-mathlib-cache/Proofs.hs
src/infra-comparison-lemmas/Core.hs
src/infra-comparison-lemmas/Properties.hs
src/infra-comparison-lemmas/Main.hs
src/infra-comparison-lemmas/Proofs.hs
src/oq3-directed-univalence/Core.hs
src/oq3-directed-univalence/Properties.hs
src/oq3-directed-univalence/Main.hs
src/oq3-directed-univalence/oq3-directed-univalence.cabal
src/oq3-directed-univalence/Proofs.hs
src/oq1-cubical-zeta/Core.hs
src/oq1-cubical-zeta/Properties.hs
src/oq1-cubical-zeta/Main.hs
src/oq1-cubical-zeta/Proofs.hs
src/oq1-cubical-zeta/oq1-cubical-zeta.cabal
reviews/synthesis-review.md
reviews/oq3-directed-univalence-review.md
reviews/oq3-directed-univalence-codex-review-round-2.md
reviews/infra-cauchy-reals-review.md
reviews/oq5-langlands-topos-review-round-4.md
reviews/oq1-cubical-zeta-review.md
reviews/oq3-directed-univalence-codex-review-round-3.md
reviews/oq5-langlands-topos-review.md
reviews/infra-mathlib-cache-codex-review-round-1.md
reviews/oq5-langlands-topos-review-round-1.md
reviews/synthesis-codex-review-round-1.md
reviews/infra-comparison-lemmas-review-round-1.md
reviews/infra-mathlib-cache-review-round-1.md
reviews/oq3-directed-univalence-review-round-2.md
reviews/oq5-langlands-topos-codex-review-round-1.md
reviews/infra-comparison-lemmas-codex-review-round-3.md
reviews/infra-cauchy-reals-codex-review-round-3.md
reviews/oq1-cubical-zeta-review-round-1.md
reviews/oq1-cubical-zeta-codex-review-round-1.md
reviews/oq1-cubical-zeta-codex-review.md
reviews/oq3-directed-univalence-review-round-3.md
reviews/infra-comparison-lemmas-review.md
reviews/infra-comparison-lemmas-codex-review-round-2.md
reviews/infra-cauchy-reals-codex-review-round-2.md
reviews/oq3-directed-univalence-codex-review.md
reviews/synthesis-review-round-1.md
reviews/infra-mathlib-cache-review.md
reviews/oq5-langlands-topos-codex-review.md
reviews/oq5-langlands-topos-codex-review-round-3.md
reviews/infra-comparison-lemmas-codex-review-round-1.md
reviews/infra-cauchy-reals-codex-review-round-1.md
reviews/oq1-cubical-zeta-codex-review-round-3.md
reviews/oq1-cubical-zeta-review-round-3.md
reviews/infra-comparison-lemmas-review-round-2.md
reviews/infra-mathlib-cache-review-round-2.md
reviews/oq3-directed-univalence-review-round-1.md
reviews/oq5-langlands-topos-codex-review-round-2.md
reviews/infra-cauchy-reals-codex-review.md
reviews/infra-cauchy-reals-review-round-1.md
reviews/oq1-cubical-zeta-codex-review-round-2.md
reviews/oq1-cubical-zeta-review-round-2.md
reviews/infra-comparison-lemmas-codex-review.md
reviews/infra-mathlib-cache-codex-review-round-2.md
reviews/oq5-langlands-topos-review-round-2.md
reviews/infra-mathlib-cache-codex-review-round-3.md
reviews/oq5-langlands-topos-review-round-3.md
reviews/oq3-directed-univalence-codex-review-round-1.md
reviews/infra-mathlib-cache-codex-review.md
rzk/oq3-directed-univalence/Main.rzk.md
rzk/oq3-directed-univalence/Segal.rzk.md
agda/infra-cauchy-reals/Completion.agda
agda/infra-cauchy-reals/Properties.agda
agda/infra-cauchy-reals/CauchyReals.agda
agda/oq1-cubical-zeta/Bernoulli.agda
agda/oq1-cubical-zeta/Zeta2k.agda
agda/oq1-cubical-zeta/Properties.agda
images/oq1-cubical-zeta.png
images/oq5-langlands-topos.png
images/infra-comparison-lemmas.png
images/oq3-directed-univalence.png
images/infra-cauchy-reals.png
images/infra-mathlib-cache.png
papers/pdf/oq5-langlands-topos.pdf
papers/pdf/oq1-cubical-zeta.pdf
papers/pdf/oq3-directed-univalence.pdf
papers/pdf/infra-comparison-lemmas.pdf
papers/pdf/infra-mathlib-cache.pdf
papers/pdf/infra-cauchy-reals.pdf
papers/latex/oq5-langlands-topos.pdf
papers/latex/oq1-cubical-zeta.pdf
papers/latex/oq1-cubical-zeta.tex
papers/latex/oq5-langlands-topos.tex
papers/latex/infra-cauchy-reals.tex
papers/latex/infra-mathlib-cache.tex
papers/latex/synthesis.pdf
papers/latex/synthesis.tex
papers/latex/infra-comparison-lemmas.tex
papers/latex/oq3-directed-univalence.tex
lean/InfraComparisonLemmas.lean
lean/lakefile.lean
lean/lake-manifest.json
lean/Oq1CubicalZeta.lean
lean/InfraCauchyReals.lean
lean/lean-toolchain
lean/Oq5LanglandsTopos.lean
lean/Vol4.lean
lean/InfraMathlibCache.lean
lean/Oq3DirectedUnivalence.lean

exec
/usr/local/bin/zsh -lc "ls -la papers/latex && rg -n \"\\\\(input|include|usepackage|bibliography|addbibresource|documentclass|label|ref|cite|autoref|eqref|pageref|cref|Cref)\" papers/latex/synthesis.tex papers/latex -g '*.tex'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 2 in 0ms:
total 4352
drwxr-xr-x  32 mlong  staff    1024 May  5 21:48 .
drwxr-xr-x   4 mlong  staff     128 May  5 20:35 ..
-rw-r--r--   1 mlong  staff   12032 May  5 21:09 infra-cauchy-reals.aux
-rw-r--r--   1 mlong  staff   38559 May  5 21:09 infra-cauchy-reals.log
-rw-r--r--   1 mlong  staff    9386 May  5 21:09 infra-cauchy-reals.out
-rw-r--r--   1 mlong  staff   58484 May  5 21:09 infra-cauchy-reals.tex
-rw-r--r--   1 mlong  staff    5307 May  5 21:09 infra-cauchy-reals.toc
-rw-r--r--   1 mlong  staff   58940 May  5 21:17 infra-comparison-lemmas.tex
-rw-r--r--   1 mlong  staff   11530 May  5 21:26 infra-mathlib-cache.aux
-rw-r--r--   1 mlong  staff   43192 May  5 21:26 infra-mathlib-cache.log
-rw-r--r--   1 mlong  staff    7299 May  5 21:26 infra-mathlib-cache.out
-rw-r--r--   1 mlong  staff   51684 May  5 21:26 infra-mathlib-cache.tex
-rw-r--r--   1 mlong  staff    4078 May  5 21:26 infra-mathlib-cache.toc
-rw-r--r--   1 mlong  staff   14396 May  5 21:21 oq1-cubical-zeta.aux
-rw-r--r--   1 mlong  staff   32661 May  5 21:21 oq1-cubical-zeta.log
-rw-r--r--   1 mlong  staff    6532 May  5 21:21 oq1-cubical-zeta.out
-rw-r--r--   1 mlong  staff  398333 May  5 21:21 oq1-cubical-zeta.pdf
-rw-r--r--   1 mlong  staff   61732 May  5 21:19 oq1-cubical-zeta.tex
-rw-r--r--   1 mlong  staff    3907 May  5 21:21 oq1-cubical-zeta.toc
-rw-r--r--   1 mlong  staff   64214 May  5 21:18 oq3-directed-univalence.tex
-rw-r--r--   1 mlong  staff   18029 May  5 21:28 oq5-langlands-topos.aux
-rw-r--r--   1 mlong  staff   35326 May  5 21:28 oq5-langlands-topos.log
-rw-r--r--   1 mlong  staff   11389 May  5 21:28 oq5-langlands-topos.out
-rw-r--r--   1 mlong  staff  385003 May  5 21:28 oq5-langlands-topos.pdf
-rw-r--r--   1 mlong  staff   70543 May  5 21:26 oq5-langlands-topos.tex
-rw-r--r--   1 mlong  staff    5804 May  5 21:28 oq5-langlands-topos.toc
-rw-r--r--   1 mlong  staff   19514 May  5 21:49 synthesis.aux
-rw-r--r--   1 mlong  staff   45555 May  5 21:49 synthesis.log
-rw-r--r--   1 mlong  staff   13232 May  5 21:49 synthesis.out
-rw-r--r--   1 mlong  staff  552526 May  5 21:49 synthesis.pdf
-rw-r--r--   1 mlong  staff   75255 May  5 21:48 synthesis.tex
-rw-r--r--   1 mlong  staff    6064 May  5 21:49 synthesis.toc
rg: regex parse error:
    (?:\(input|include|usepackage|bibliography|addbibresource|documentclass|label|ref|cite|autoref|eqref|pageref|cref|Cref))
                                                                                                                           ^
error: unopened group

codex
The file already has prior build artifacts, so I’m going to use both the source and the current/new build log. One search regex failed because of shell escaping; I’ll rerun that narrower rather than relying on that output.
exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/synthesis.tex | sed -n '261,560p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   261	
   262	\item \textbf{Unified framework.}
   263	Section~\ref{sec:unified-framework} proposes a unified
   264	mathematical framework spanning the six topics: a
   265	\emph{stratified-internal-language} view in which each level
   266	specialises to the level beneath it via a refinement morphism.
   267	
   268	\item \textbf{Path forward.} Section~\ref{sec:volume-v} lists the
   269	explicit Volume~V deliverables that the volume's open questions
   270	have now been reduced to. Section~\ref{sec:risk} gives an honest
   271	risk assessment.
   272	\end{enumerate}
   273	
   274	The synthesis is opinionated. Volume~IV is a half-step; the volume's
   275	own claims are deliberately conservative; and the principal honest
   276	finding is that the universe-coherence question at $\aleph_\omega$
   277	(\textbf{UCQ}) was the gap of substance hidden behind Volume~III's
   278	loose phrasing of ``$\Topos_{\mathrm{cond}}$ is elementary.'' The
   279	volume sharpens that claim into ``\emph{universe-stratified}
   280	elementary,'' and the residual hard problem is the cardinal
   281	coherence, not the axioms.
   282	
   283	\subsection{Notation and conventions}
   284	
   285	We adopt the conventions of the worker papers: $\Type$ is a HoTT
   286	universe; $\Rc$ is the constructive Cauchy reals (Booij's HIIT);
   287	$\nuF$ is the digit-stream final coalgebra in base $b$; $\Spc$, $\Seg$,
   288	$\Rezk$ are the discrete, Segal, Rezk-complete subuniverses of \TTT;
   289	$\Topos_{\mathrm{cond}}$ is the (light) condensed topos. References to
   290	\emph{Part~$n$} mean the $n$-th Volume~IV worker paper, in the
   291	ordering set out in Section~\ref{sec:dependency}.
   292	
   293	\section{Volume~III postmortem and Volume~IV remit}\label{sec:postmortem}
   294	
   295	\subsection{Volume~III's verdict matrix and what it meant}
   296	
   297	Volume~III's lean verdict matrix~\cite{Vol3LeanVerdicts} is reproduced
   298	in \cref{tab:vol3-verdict}. Three results were marked
   299	\textbf{valid}: each was a finite-shadow definitional identity in
   300	the OQ4 \texttt{DirectedSegal.lean} stub
   301	(\filepath{lean/oq4-directed-univalence-non-discrete/}),
   302	discharged by \verb|rfl|. They are honestly characterised as
   303	\emph{toy} verdicts: they confirm that the finite-Segal portion of
   304	GWB extends to its trivial limits, but they do not establish the
   305	paper's full directed-univalence claim.
   306	
   307	\begin{table}[!htbp]
   308	\centering
   309	\begin{tabular}{lccc}
   310	\toprule
   311	Topic & Valid & Invalid & Incomplete \\
   312	\midrule
   313	OQ1 (coalgebraic $\zeta(2k)$) & 0 & 0 & 9 \\
   314	OQ2 (analytic continuation) & 0 & 0 & 3 \\
   315	OQ3 (foundational comparison) & 0 & 0 & 4 \\
   316	OQ4 (directed univalence) & 3 & 0 & 5 \\
   317	OQ5 ($\infty$-topos for Langlands) & 0 & 0 & 4 \\
   318	OQ6 (RH as HoTT proposition) & 0 & 0 & 4 \\
   319	\midrule
   320	\textbf{Total} & \textbf{3} & \textbf{0} & \textbf{29} \\
   321	\bottomrule
   322	\end{tabular}
   323	\caption{Volume~III lean verdict matrix~\cite{Vol3LeanVerdicts}.
   324	Three valid items were finite-shadow definitional identities in the
   325	OQ4 toy. Of the 29 incompletes, codex's per-topic verdict
   326	files~\cite{Vol3LeanVerdicts,OQ1Verdict,OQ5Verdict} flagged
   327	approximately 75\% as intentional formulation scaffolds with explicit
   328	\texttt{sorry} and 25\% as infrastructure failure
   329	(\texttt{lake build} blocked on Mathlib master in the sandboxed build
   330	window).}
   331	\label{tab:vol3-verdict}
   332	\end{table}
   333	
   334	The 29 incompletes split into two qualitatively different
   335	populations. The first --- intentional scaffolds --- are statements
   336	that the Volume~III papers proved at the HoTT-informal level and left
   337	as Lean stubs with explicit \verb|sorry| markers, by design. The
   338	second --- infrastructure failures --- are statements where
   339	\texttt{lake build} could not even type-check the file because Mathlib
   340	was unavailable. The two populations require different remedies:
   341	
   342	\begin{itemize}
   343	\item Intentional scaffolds are unblocked by \emph{mathematical} work
   344	(write the proof) or \emph{formalisation} work (transcribe the
   345	HoTT-informal proof into Lean).
   346	
   347	\item Infrastructure failures are unblocked by \emph{engineering}
   348	work alone: pin Mathlib, pre-warm the cache, write the CI workflow.
   349	\end{itemize}
   350	
   351	Volume~IV's first decision was to attack the infrastructure failures
   352	\emph{first}, before tackling any mathematics. This produced
   353	Parts~IV--VI in the present synthesis.
   354	
   355	\subsection{The Volume~IV mission brief}
   356	
   357	The Volume~IV mission brief targeted three open questions and three
   358	infrastructure items. The target verdict matrix was 12--16~valid /
   359	0--2~invalid / 15~incomplete, where \emph{valid} means a real
   360	machine-checked HoTT-native theorem, not a definitional tautology.
   361	
   362	The volume's interpretation of this brief was as follows:
   363	
   364	\begin{enumerate}
   365	\item Build the cache (Part~IV) so that \texttt{lake build} succeeds in
   366	seconds rather than failing on Mathlib master.
   367	
   368	\item Complete the constructive Cauchy reals (Part~V) so that the
   369	Cubical Agda formalisation of OQ1 is no longer a conjecture.
   370	
   371	\item Extract the comparison lemmas (Part~VI) into a stable Lean
   372	library that exposes Theorem~A by name, so OQ1 and OQ5 can cite
   373	without re-proving.
   374	
   375	\item Attack OQ1 (Part~I) at the level Volume~III left as conjecture:
   376	formulate the contractibility predicate $\Pzeta$ rigorously,
   377	prove the $k = 1$ contractibility shadow in Lean, and write the
   378	Cubical Agda starter that the merged CauchyReals will turn into a
   379	full proof.
   380	
   381	\item Attack OQ3 (Part~II): either prove directed univalence for
   382	Segal types or definitively no-go it. The volume produced a no-go
   383	theorem (\cref{thm:nogo} below) plus a half-reduction to a
   384	cosmos-internal Yoneda conjecture.
   385	
   386	\item Attack OQ5 (Part~III): audit $\Topos_{\mathrm{cond}}$ against
   387	Rasekh's elementary $(\infty,1)$-topos axioms. The volume
   388	produced a verdict of \emph{universe-stratified elementary} with
   389	the universe-coherence question (UCQ) at $\aleph_\omega$ as the
   390	tight remaining gap.
   391	\end{enumerate}
   392	
   393	The remainder of this paper documents the result of executing this
   394	plan and the cross-cutting structure that emerged.
   395	
   396	\section{The compositional dependency diagram}\label{sec:dependency}
   397	
   398	\subsection{The six parts and their order of dependency}
   399	
   400	The six Volume~IV worker papers are ordered for reading by
   401	mathematical content (the three OQs first, the three infrastructure
   402	papers as appendices), but for \emph{logical dependency} the
   403	infrastructure papers come first. \cref{fig:dep} exhibits the
   404	dependency diagram.
   405	
   406	\begin{figure}[!htbp]
   407	\centering
   408	\begin{tikzpicture}[
   409	    node distance=12mm and 18mm,
   410	    box/.style={rectangle, draw, rounded corners, minimum width=42mm,
   411	                minimum height=10mm, align=center, font=\small},
   412	    infra/.style={box, fill=blue!10},
   413	    research/.style={box, fill=green!12},
   414	    arrow/.style={-{Stealth[length=2.5mm]}, thick, draw=black!70},
   415	]
   416	
   417	% Infrastructure tier (bottom)
   418	\node[infra] (cache)   at (0, 0)   {\textbf{Part IV}\\infra-mathlib-cache};
   419	\node[infra] (cauchy)  at (-5.2, 2.6) {\textbf{Part V}\\infra-cauchy-reals};
   420	\node[infra] (compare) at (5.2, 2.6) {\textbf{Part VI}\\infra-comparison-lemmas};
   421	
   422	% Research tier (top)
   423	\node[research] (oq1) at (-5.2, 5.6) {\textbf{Part I}\\oq1-cubical-zeta};
   424	\node[research] (oq3) at (0, 5.6)    {\textbf{Part II}\\oq3-directed-univalence};
   425	\node[research] (oq5) at (5.2, 5.6)  {\textbf{Part III}\\oq5-langlands-topos};
   426	
   427	% Cache underpins everything
   428	\draw[arrow] (cache) -- (cauchy);
   429	\draw[arrow] (cache) -- (compare);
   430	\draw[arrow] (cache.north) -- (oq3.south);
   431	
   432	% CauchyReals to OQ1
   433	\draw[arrow] (cauchy) -- (oq1);
   434	
   435	% Comparison lemmas to OQ1 and OQ5
   436	\draw[arrow] (compare.west) to[bend left=15] (oq1.east);
   437	\draw[arrow] (compare) -- (oq5);
   438	
   439	% OQ3 redirects OQ5
   440	\draw[arrow] (oq3) -- node[above, font=\footnotesize]{redirects} (oq5);
   441	
   442	% Cache also to OQ1, OQ5 directly via Lean shadows
   443	\draw[arrow, dashed] (cache.north west) to[bend left=20] (oq1.south west);
   444	\draw[arrow, dashed] (cache.north east) to[bend right=20] (oq5.south east);
   445	
   446	\end{tikzpicture}
   447	\caption{The Volume~IV compositional dependency diagram. Solid
   448	arrows are direct content dependencies (a theorem in the upper node
   449	cites or instantiates a result in the lower node); dashed arrows
   450	are toolchain dependencies (compilation requires the lower node).
   451	The infrastructure tier (Parts~IV--VI) underpins the research tier
   452	(Parts~I--III). Within the research tier, Part~II's no-go theorem
   453	redirects Part~III's representation-theoretic side, since
   454	Part~III's plan to classify automorphic representations via
   455	directed univalence on Segal types must instead route through
   456	Part~II's half-reduction conjecture.}
   457	\label{fig:dep}
   458	\end{figure}
   459	
   460	The diagram has three interesting features:
   461	
   462	\begin{enumerate}
   463	\item \textbf{Cache as universal substrate.} Part~IV underpins
   464	Parts~V, VI, II, and (via the Lean shadows) Parts~I and III. This
   465	is the toolchain-pinning lesson made concrete: a single
   466	infrastructure deliverable serves as substrate for five out of six
   467	worker papers.
   468	
   469	\item \textbf{CauchyReals chain.} The arrow from Part~V to Part~I is
   470	the most important content arrow in the volume. Without
   471	CauchyReals, OQ1 cannot express its contractibility predicate
   472	$\Pzeta$ in Cubical Agda, and the Volume~III conjectural status is
   473	preserved. With CauchyReals, the Volume~IV starter compiles and
   474	the conjectural status becomes a finite engineering effort.
   475	
   476	\item \textbf{OQ3 redirects OQ5.} Part~II's no-go theorem closes the
   477	direct route from directed univalence on Segal types to OQ5's
   478	representation-theoretic content. Part~III then redirects through
   479	Part~II's half-reduction theorem (\cref{thm:half-reduction-fwd}),
   480	with the consequence that the OQ3+OQ5 composition is
   481	\emph{conditional} on a Volume~V cosmos-internal Yoneda
   482	conjecture.
   483	\end{enumerate}
   484	
   485	\subsection{The compositional principle}
   486	
   487	We can extract a single compositional principle that recurs across
   488	the six parts:
   489	
   490	\begin{principle}[Stratified composition]\label{prin:stratified}
   491	Each Volume~IV deliverable refines a Volume~III formulation by
   492	\emph{adding a layer of formal infrastructure} that is not visible
   493	in the underlying mathematics but is essential for downstream
   494	composition. The four layers are:
   495	\begin{enumerate}[label=(L\arabic*)]
   496	\item \textbf{Toolchain.} Pinned dependencies, cache transfer, CI.
   497	\item \textbf{Foundation.} Constructive reals, comparison lemmas.
   498	\item \textbf{Statement.} Theorems formulated rigorously enough
   499	to be machine-checked.
   500	\item \textbf{Composition.} APIs that allow downstream consumers
   501	to cite the statement by name.
   502	\end{enumerate}
   503	\end{principle}
   504	
   505	Each Volume~IV part addresses one or more of these layers; the six
   506	parts collectively cover all four. The principle is a counterweight
   507	to the temptation to read Volume~III's incompleteness as
   508	\emph{mathematical} insufficiency: in fact, much of the
   509	incompleteness was layer-(L1)/(L4) failure (no cache, no API), not
   510	(L2)/(L3) (no foundation, no statement). Volume~IV's claim to
   511	progress is most defensible at layers (L1) and (L4); the (L2)/(L3)
   512	content varies by part and is documented honestly part-by-part in
   513	Sections~\ref{sec:part-i}--\ref{sec:part-vi}.
   514	
   515	\section{Part I: oq1-cubical-zeta}\label{sec:part-i}
   516	
   517	\subsection{Headline contribution}
   518	
   519	Part~I~\cite{Long2026OQ1} converts Volume~III's coinductive
   520	$\zeta(2k)$ certificate from a HoTT-informal sketch with conjectural
   521	Cubical Agda formalisation into a precisely formulated and
   522	machine-shadowed result. The headline new content is:
   523	
   524	\begin{itemize}
   525	\item A rigorous formulation of the bisimulation-closed predicate
   526	$\Pzeta : \nuF / {\sim} \to \mathsf{Prop}$ that picks out the
   527	canonical class of $\zeta(2k)/2$.
   528	
   529	\item A Lean-shadow contractibility proof for $k = 1$ (the case
   530	$\zeta(2) = \pi^2/6$), with sorry-count zero, demonstrating the
   531	theorem schema is compilable.
   532	
   533	\item A Cubical Agda starter file with explicit \emph{boundary
   534	postulates} (\verb|B1|--\verb|B4|) marking the four constructor
   535	obligations that the unmerged CauchyReals module must discharge.
   536	This file compiles \verb|--safe --cubical| against the current
   537	\filepath{agda/cubical} master, treating CauchyReals as an axiom; the
   538	Volume~V merge replaces the four postulates with the actual
   539	constructors.
   540	
   541	\item A constructive Bernoulli library: $B_{2k}$ via the
   542	generating-function recurrence
   543	$z/(e^z - 1) = \sum_{n \ge 0} B_n z^n / n!$, no LEM, no choice;
   544	$q_k = (-1)^{k+1} 2^{2k} B_{2k} / (2(2k)!)$ as a primitive
   545	recursive function $\N \to \Q$.
   546	
   547	\item Citation of Part~VI's \verb|polynomial_identities_transfer|
   548	corollary to license transferring the exact-rational $q_1, q_2,
   549	q_3$ values from Volume~III's machine-\verb|decide|d Lean
   550	computation into the cubical setting.
   551	\end{itemize}
   552	
   553	\subsection{What this changes about OQ1}
   554	
   555	Volume~III's OQ1 paper proved five theorems at the HoTT-informal
   556	level and stated two conjectures (Cauchy-stream correspondence;
   557	Cubical Agda formalisation). Volume~IV's Part~I:
   558	
   559	\begin{enumerate}
   560	\item \textbf{Promotes Theorem 5.1 (partial-sum bisimulation) to

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/synthesis.tex | sed -n '561,920p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   561	Lean-shadowed.} The \verb|partial_sum_bisim_k1| lemma in the
   562	Lean shadow is sorry-free for $k = 1$.
   563	
   564	\item \textbf{Promotes Theorem 6.1 (contractibility) to
   565	Lean-shadowed for $k = 1$.} The \verb|contractibility_k1| theorem
   566	discharges the contractibility shadow at $k = 1$. For $k \ge 2$,
   567	the schema is exhibited but the Cubical Agda formalisation is
   568	gated on Part~V.
   569	
   570	\item \textbf{Reduces the conjectural Cubical Agda formalisation to
   571	the merged CauchyReals.} Part~I's Cubical Agda starter compiles
   572	modulo four boundary postulates that exactly match the four
   573	CauchyReals constructor obligations Part~V resolves. Once Part~V
   574	is merged into \filepath{agda/cubical}, the postulates can be
   575	discharged mechanically and the OQ1 conjecture becomes a theorem.
   576	\end{enumerate}
   577	
   578	\subsection{What Part~I does not prove}
   579	
   580	We are explicit about Part~I's limits:
   581	
   582	\begin{itemize}
   583	\item The Lean-shadow contractibility for $k = 1$ uses Lean's
   584	proof-irrelevant \verb|Prop| as a stand-in for the cubical
   585	\verb|isContr| predicate. This is a \emph{shadow} in the technical
   586	sense of~\cite{Vol3OQ1}: it captures the propositional content
   587	but not the higher-coherence content. The full Cubical Agda
   588	proof is the deliverable that establishes higher-coherence.
   589	
   590	\item No BBP-style digit-extraction formula for $\zeta(2k)$ is
   591	produced. (This is a known open problem in computational number
   592	theory; not Part~I's burden.)
   593	
   594	\item For $k \ge 2$, only the \emph{schema} is exhibited. The
   595	Bernoulli stream is computable for any $k$, but the
   596	contractibility shadow proof in Lean is currently checked only
   597	for $k = 1$ (and conjecturally extends).
   598	\end{itemize}
   599	
   600	\section{Part II: oq3-directed-univalence}\label{sec:part-ii}
   601	
   602	\subsection{Headline contribution}
   603	
   604	Part~II~\cite{Long2026OQ3} delivers two new results plus a
   605	representation-theoretic corollary:
   606	
   607	\begin{theorem}[No-go for Segal directed univalence,
   608	\cite{Long2026OQ3} Theorem~5.1]
   609	\label{thm:nogo}
   610	Let \textbf{DU-Seg} denote the proposition
   611	$\Hom_{\Seg}(A, B) \simeq \mathsf{Functor}(A, B)$ for all
   612	$A, B : \Seg$. Any proof of \textbf{DU-Seg} obtained by the
   613	GWB four-step pattern (\cite{GWB2024}, four steps recapitulated in
   614	\cite[Section~2]{Long2026OQ3}) implies that the universal coCartesian
   615	fibration's fibre at the walking arrow $\mathbf{2}$ is discrete,
   616	contradicting the structural lemma that $\widetilde{\Seg}_\mathbf{2}$
   617	is not Segal. Hence no GWB-pattern proof of \textbf{DU-Seg}
   618	exists in \TTT alone; any proof must use machinery strictly beyond
   619	the four-step pattern.
   620	\end{theorem}
   621	
   622	\begin{theorem}[Half-reduction, \cite{Long2026OQ3} Theorem~6.3]
   623	\label{thm:half-reduction-fwd}
   624	\textbf{DU-Seg} implies that the cosmos $\mathcal{K}_{\CSS}$ of
   625	complete Segal spaces is closed under lax pullback of the
   626	$\mathsf{Functor}(\mathbf{2}, \mathcal{K}_{\CSS}) \to
   627	\mathcal{K}_{\CSS} \times \mathcal{K}_{\CSS}$ projection.
   628	\end{theorem}
   629	
   630	The reverse direction (closure under lax pullback implies
   631	\textbf{DU-Seg}) is stated as a conjecture in Part~II and identified
   632	with a cosmos-internal Yoneda lemma. This conjecture is
   633	\emph{open}, and its resolution is the Volume~V deliverable for
   634	OQ3.
   635	
   636	\subsection{No-go as contribution}
   637	
   638	\Cref{thm:nogo} is the chief output of Part~II. It is a
   639	\emph{no-go} theorem in the precise sense of mathematical physics:
   640	it does not prove \textbf{DU-Seg} false; it proves that the
   641	\emph{specific proof strategy} (GWB's four steps) cannot be made to
   642	work at the Segal level. The result has three immediate consequences:
   643	
   644	\begin{enumerate}
   645	\item \textbf{It rules out a class of attacks.} Any future proof
   646	attempt that uses the four-step pattern of GWB must add machinery
   647	beyond \TTT alone --- e.g., a cosmos-internal universe of complete
   648	Segal spaces, or an alternative directed framework~\cite{AltenkirchNeumann2024}.
   649	
   650	\item \textbf{It identifies the precise structural obstruction.}
   651	The fibre $\widetilde{\Seg}_\mathbf{2}$ is non-discrete because
   652	the parallel pair has non-trivial 2-cells; every GWB-style
   653	fibrewise hypothesis~$H$ must imply discreteness in
   654	fibre-rank-1 cases.
   655	
   656	\item \textbf{It refines the Volume~III conjecture into a
   657	half-reduction.} The lax-pullback reduction conjecture stated in
   658	Volume~III is upgraded in \cref{thm:half-reduction-fwd} to the
   659	forward direction (\textbf{DU-Seg} $\Rightarrow$ closure under lax
   660	pullback), with the reverse direction reduced to a single
   661	cosmos-internal Yoneda statement.
   662	\end{enumerate}
   663	
   664	The no-go-as-contribution principle, which we will discuss as a
   665	cross-cutting theme in Section~\ref{sec:themes}, is exemplified
   666	here. Volume~III's OQ3 paper offered a partial result (finite-Segal
   667	directed univalence) and a conjecture (lax-pullback reduction).
   668	Volume~IV's Part~II offers a no-go theorem (the negative half of
   669	the conjecture) and a half-reduction theorem (one direction of the
   670	positive half), reducing the original open question to a single
   671	named conjecture about the Riehl--Verity cosmos.
   672	
   673	\subsection{Lean and \rzk{} formalisation status}
   674	
   675	Part~II's \rzk{} formalisation is written in valid \rzk{} syntax;
   676	the binary is not currently installed in the Volume~IV build
   677	environment, so the formalisation is exhibited as literate code
   678	rather than machine-checked. The Lean shadow contains the
   679	finite-Segal toy proof from Volume~III plus the half-reduction
   680	statement as an axiom (the half-reduction proof is in HoTT-informal
   681	form in the paper text and not yet transcribed to Lean). The
   682	contribution to the verdict matrix is therefore:
   683	
   684	\begin{itemize}
   685	\item Finite-Segal toy: \textbf{valid} (3 statements, sorry-free,
   686	inherited from Volume~III's OQ4 verdicts).
   687	\item No-go theorem: \textbf{incomplete} as a Lean theorem,
   688	\textbf{informally proved} in the paper.
   689	\item Half-reduction: \textbf{incomplete} as a Lean theorem,
   690	\textbf{informally proved} in the paper.
   691	\end{itemize}
   692	
   693	\section{Part III: oq5-langlands-topos}\label{sec:part-iii}
   694	
   695	\subsection{Headline contribution}
   696	
   697	Part~III~\cite{Long2026OQ5} delivers the audit of
   698	$\Topos_{\mathrm{cond}}$ against Rasekh's five elementary
   699	$(\infty,1)$-topos axioms, with the verdict
   700	\emph{universe-stratified elementary}:
   701	
   702	\begin{theorem}[$\Topos_{\mathrm{cond}}$ is universe-stratified
   703	elementary, \cite{Long2026OQ5} Theorem~3.6]\label{thm:cond-strat}
   704	$\Topos_{\mathrm{cond}}$ satisfies Rasekh's axioms (E1) locally
   705	cartesian closed, (E2) subobject classifier, (E3) descent, (E4)
   706	local classification of monomorphisms, and (E5) NNO at every
   707	regular cardinal $\kappa \ge \aleph_1$ (via Shulman's
   708	universe-stratified subobject classifier). Hence
   709	$\Topos_{\mathrm{cond}}$ is elementary in the
   710	\emph{universe-stratified} sense.
   711	\end{theorem}
   712	
   713	\begin{conjecture}[Universe-coherence question (UCQ),
   714	\cite{Long2026OQ5} Definition~4.1]\label{conj:UCQ}
   715	There exists a single regular cardinal $\kappa^\star$ such that all
   716	of the analytic-Langlands objects relevant to Volume~IV
   717	($\Sm(\GL(n, \AAA_\Q))$ for $n = 1, 2, 3$ and the principal-series
   718	parameters) fit at the $\kappa^\star$-stratification of
   719	$\Topos_{\mathrm{cond}}$ from \cref{thm:cond-strat}.
   720	\end{conjecture}
   721	
   722	The conjecture is open. \cite{Long2026OQ5} Proposition~4.4 shows
   723	that the adelic cardinal of $\AAA_\Q$ is $\mathfrak{c}^+$-small but
   724	that the smooth-representation category of $\GL(n, \AAA_\Q)$
   725	plausibly requires $\aleph_\omega$, in which case
   726	$\kappa^\star \ge \aleph_\omega$.
   727	
   728	\subsection{What this changes about OQ5}
   729	
   730	Volume~III's OQ5 paper made a loose claim that
   731	``$\Topos_{\mathrm{cond}}$ is elementary'' without specifying the
   732	universe parameter. Volume~IV's Part~III sharpens this:
   733	
   734	\begin{itemize}
   735	\item The local axiom check (E1)--(E5) succeeds in the
   736	\emph{universe-stratified} sense.
   737	
   738	\item The \emph{universe-coherence} question --- whether all
   739	relevant objects fit at a single cardinal level --- is the actual
   740	open question.
   741	
   742	\item Liquid/solid generalisation: \cite{Long2026OQ5}
   743	Theorem~7.1 (\verb|obstruction_generalises|) shows that the
   744	no-go observation in Volume~III about HoTT-internalisation of
   745	liquid/solid axioms generalises to all monoidal
   746	$\infty$-localisations, not just the specific liquid and solid
   747	axioms. The cohesive supplement
   748	(\cite{Long2026OQ5} Section~5) provides a partial workaround at
   749	the level of modalities.
   750	
   751	\item HoTT-internal automorphic representations: \cite{Long2026OQ5}
   752	Definition~6.3 gives an internal definition of $\GL(n,
   753	\AAA_\Q)$-automorphic representations that is well-formed
   754	\emph{conditional on UCQ}. Without UCQ, the definition stratifies
   755	across multiple universes and downstream theorems become
   756	universe-parameterised.
   757	\end{itemize}
   758	
   759	\subsection{Composition with Part~II}
   760	
   761	The original Volume~III plan was to use directed univalence on
   762	Segal types (OQ3) to classify smooth representations of $\GL(n,
   763	\AAA_\Q)$ as $\Hom$-types in a Rezk-complete synthetic category.
   764	Part~II's no-go theorem closes this direct route. Part~III therefore
   765	redirects via Part~II's half-reduction:
   766	
   767	\begin{theorem}[Conditional OQ3+OQ5 composition,
   768	\cite{Long2026OQ5} Theorem~8.1]\label{thm:oq3-oq5-comp}
   769	Conditional on (i) UCQ at $\kappa^\star$ and (ii) the cosmos-internal
   770	Yoneda conjecture (the reverse direction of
   771	\cref{thm:half-reduction-fwd}), $\Topos_{\mathrm{cond}}$ admits an
   772	internal classification of smooth representations of
   773	$\GL(n, \AAA_\Q)$ as $\Hom$-types in the Rezk-complete fragment of
   774	its STT model.
   775	\end{theorem}
   776	
   777	\section{Part IV: infra-mathlib-cache}\label{sec:part-iv}
   778	
   779	\subsection{Headline contribution}
   780	
   781	Part~IV~\cite{Long2026MathlibCache} delivers the toolchain
   782	infrastructure that unblocks the four Lean-based topics. The
   783	empirical headline:
   784	
   785	\begin{itemize}
   786	\item Mathlib pinned to a specific commit hash; \filepath{lake-manifest.json}
   787	checked in.
   788	
   789	\item \texttt{lake build} succeeds in 4.8 seconds with 8020 cached
   790	\filepath{.olean} files (vs. Volume~III's failure on
   791	\texttt{lake build}).
   792	
   793	\item GitHub Actions CI workflow \filepath{.github/workflows/lean-cache.yml}
   794	provided; \filepath{scripts/lean-build-all.sh} for local builds.
   795	
   796	\item Empirical validation file
   797	\filepath{lean/InfraMathlibCache.lean}: a \verb|cache_works| theorem
   798	that compiles, plus a smoke-test that asserts a known-correct
   799	Mathlib lemma (\verb|riemannZeta_ne_zero_of_one_le_re|) is
   800	importable.
   801	\end{itemize}
   802	
   803	\subsection{What this changes about Volume~III's lean-blocked topics}
   804	
   805	Of the 29 Volume~III incompletes, codex's per-topic
   806	verdicts~\cite{OQ1Verdict, OQ5Verdict} attribute approximately seven
   807	specifically to \texttt{lake build} failure: the OQ1 nine-item file
   808	that could not type-check imports of \filepath{Mathlib.NumberTheory},
   809	the OQ5 four-item file that could not import
   810	\filepath{Mathlib.NumberTheory.Padics.PadicNumbers}, and a smaller
   811	number across OQ2, OQ3, and OQ6. Part~IV unblocks all of these.
   812	
   813	The OQ6 two-line repair --- using
   814	\verb|riemannZeta_ne_zero_of_one_le_re| as identified by codex in
   815	Volume~III --- is now compilable in seconds. (Volume~IV does not
   816	itself execute the repair, since OQ6 is not a Volume~IV target;
   817	but the repair is now mechanical for any future worker.)
   818	
   819	\subsection{Why the engineering matters}
   820	
   821	The toolchain-pinning lesson, which we will lift to a cross-cutting
   822	theme in \cref{sec:themes}, is that infrastructure failure can
   823	masquerade as mathematical insufficiency. Volume~III's verdict
   824	matrix shows seven \emph{incomplete} items that were not
   825	mathematically incomplete; they were build-broken. A naive reading
   826	of Volume~III would conclude that the seven items required
   827	mathematical work; in fact they required a Mathlib pin and a
   828	cache-transfer script. The lesson generalises: any verdict matrix
   829	that conflates \emph{statement-level incompleteness} with
   830	\emph{toolchain-level brokenness} is misleading. Future volumes
   831	should publish the two metrics separately.
   832	
   833	\section{Part V: infra-cauchy-reals}\label{sec:part-v}
   834	
   835	\subsection{Headline contribution}
   836	
   837	Part~V~\cite{Long2026CauchyReals} closes nine concrete gaps in
   838	Booij and M\"ortberg's unmerged \filepath{Cubical.HITs.CauchyReals}:
   839	
   840	\begin{itemize}
   841	\item Seven gaps closed by direct constructive proof:
   842	$h$-set status of $\Rc$, the closeness algebra, the universal
   843	property of \verb|lim| over rational Cauchy sequences, the
   844	Archimedean lower bound, the canonical $\Q \hookrightarrow \Rc$
   845	embedding's faithfulness, the $\sqrt{2}$ worked example, and the
   846	\verb|eq| path collapse for ultimately-equal sequences.
   847	
   848	\item Two harder gaps reduced to conditional statements:
   849	multiplicative inverse on the apartness-positive locus
   850	(conditional on a Markov-style decidability assumption), and the
   851	L\"ob-style universal property under propositional truncation
   852	(conditional on a closeness-witness propositional-equality
   853	hypothesis).
   854	
   855	\item A worked example computing $\sqrt{2}$ as an explicit element
   856	of $\Rc$ via a digit-stream Cauchy sequence, with all closeness
   857	witnesses constructed.
   858	
   859	\item A Lean shadow (\filepath{InfraCauchyReals.lean}) proving three
   860	theorems: $h$-set status, embedding faithfulness, and
   861	ultimately-equal path collapse. One \verb|sorry| remains, which
   862	references the corresponding Cubical Agda lemma.
   863	\end{itemize}
   864	
   865	\subsection{Dependency chain to Part~I}
   866	
   867	The single most important content arrow in the entire volume is
   868	$V \to I$: completing CauchyReals turns OQ1's full Cubical Agda
   869	formalisation from a conjecture into a finite engineering effort.
   870	Part~I's Cubical Agda starter contains four boundary postulates
   871	\verb|B1|--\verb|B4| that exactly match four of Part~V's nine
   872	constructor obligations. Once Part~V is merged into
   873	\filepath{agda/cubical}, the postulates can be discharged mechanically.
   874	
   875	The chain has a third link: from Part~V to Volume~III's OQ2
   876	(analytic continuation), which is gated entirely on CauchyReals.
   877	OQ2 is not a Volume~IV research target, but Part~V's completion
   878	unblocks any Volume~V worker who chooses to pick it up.
   879	
   880	\subsection{Upstreaming plan}
   881	
   882	Part~V documents an explicit plan to submit a PR to
   883	\filepath{agda/cubical}. The PR depends on the seven directly-proved
   884	gaps; the two conditional gaps are flagged for the maintainers'
   885	discretion. If the PR is rejected (e.g., on stylistic grounds),
   886	the module is maintained as a standalone library importable from
   887	the OQ1 namespace. Either route lets Volume~V proceed.
   888	
   889	\section{Part VI: infra-comparison-lemmas}\label{sec:part-vi}
   890	
   891	\subsection{Headline contribution}
   892	
   893	Part~VI~\cite{Long2026Comparison} delivers \filepath{InfraComparisonLemmas.lean},
   894	a Lean~4 library exposing nine sorry-free theorems behind a stable
   895	API. The headline content:
   896	
   897	\begin{itemize}
   898	\item \verb|TheoremA_forward|: ZFC-provable $\zeta$-free
   899	field-language sentences transfer to HoTT under the comparison
   900	interpretation.
   901	
   902	\item \verb|TheoremA_reverse|: the converse, available because the
   903	type-class field $\eta_{\mathrm{f.o.}}$ is defined as an iff
   904	(its \verb|.mpr| direction discharges the reverse).
   905	
   906	\item \verb|TheoremB_forward|: $\zeta$-aware transfer modulo HIIT
   907	$\zeta$ definition matching.
   908	
   909	\item Six corollaries, each exposed as a named theorem:
   910	\begin{itemize}
   911	  \item \verb|polynomial_identities_transfer|
   912	  \item \verb|field_axioms_transfer|
   913	  \item \verb|zeta_free_RH_substatements|
   914	  \item \verb|injective_morphism_transfer|
   915	  \item \verb|finite_extension_transfer|
   916	  \item \verb|prime_count_transfer|
   917	\end{itemize}
   918	
   919	\item \verb|ConjectureC_reverse|: explicit \verb|axiom| declaration
   920	with statement of what constructive infrastructure

exec
/usr/local/bin/zsh -lc "rg -n -F '\\label{' papers/latex/synthesis.tex && rg -n -F '\\ref{' papers/latex/synthesis.tex && rg -n -F '\\cite{' papers/latex/synthesis.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
192:\section{Introduction}\label{sec:intro}
293:\section{Volume~III postmortem and Volume~IV remit}\label{sec:postmortem}
331:\label{tab:vol3-verdict}
396:\section{The compositional dependency diagram}\label{sec:dependency}
457:\label{fig:dep}
490:\begin{principle}[Stratified composition]\label{prin:stratified}
515:\section{Part I: oq1-cubical-zeta}\label{sec:part-i}
600:\section{Part II: oq3-directed-univalence}\label{sec:part-ii}
609:\label{thm:nogo}
623:\label{thm:half-reduction-fwd}
693:\section{Part III: oq5-langlands-topos}\label{sec:part-iii}
703:elementary, \cite{Long2026OQ5} Theorem~3.6]\label{thm:cond-strat}
714:\cite{Long2026OQ5} Definition~4.1]\label{conj:UCQ}
768:\cite{Long2026OQ5} Theorem~8.1]\label{thm:oq3-oq5-comp}
777:\section{Part IV: infra-mathlib-cache}\label{sec:part-iv}
833:\section{Part V: infra-cauchy-reals}\label{sec:part-v}
889:\section{Part VI: infra-comparison-lemmas}\label{sec:part-vi}
973:\section{Cross-cutting themes}\label{sec:themes}
1068:\label{tab:verdict-arc}
1118:\section{A unified mathematical framework}\label{sec:unified-framework}
1202:\label{fig:sheaf}
1233:\section{Path to Volume~V}\label{sec:volume-v}
1280:\label{tab:vol-v}
1319:\section{Risk assessment}\label{sec:risk}
1417:\section{What this volume changes about the programme}\label{sec:programme-shift}
1474:\section{Comparison with related programmes}\label{sec:related-programmes}
1530:\section{Discussion}\label{sec:discussion}
1585:\section{Conclusion}\label{sec:conclusion}
251:\item \textbf{Composition narrative.} Section~\ref{sec:dependency}
256:\item \textbf{Cross-cutting themes.} Section~\ref{sec:themes}
263:Section~\ref{sec:unified-framework} proposes a unified
268:\item \textbf{Path forward.} Section~\ref{sec:volume-v} lists the
270:have now been reduced to. Section~\ref{sec:risk} gives an honest
291:ordering set out in Section~\ref{sec:dependency}.
513:Sections~\ref{sec:part-i}--\ref{sec:part-vi}.
665:cross-cutting theme in Section~\ref{sec:themes}, is exemplified
206:29~incomplete~\cite{Vol3LeanVerdicts}. The three valid items were
245:six worker papers \cite{Long2026OQ1, Long2026OQ3, Long2026OQ5,
297:Volume~III's lean verdict matrix~\cite{Vol3LeanVerdicts} is reproduced
323:\caption{Volume~III lean verdict matrix~\cite{Vol3LeanVerdicts}.
326:files~\cite{Vol3LeanVerdicts,OQ1Verdict,OQ5Verdict} flagged
519:Part~I~\cite{Long2026OQ1} converts Volume~III's coinductive
586:sense of~\cite{Vol3OQ1}: it captures the propositional content
604:Part~II~\cite{Long2026OQ3} delivers two new results plus a
608:\cite{Long2026OQ3} Theorem~5.1]
613:GWB four-step pattern (\cite{GWB2024}, four steps recapitulated in
622:\begin{theorem}[Half-reduction, \cite{Long2026OQ3} Theorem~6.3]
648:Segal spaces, or an alternative directed framework~\cite{AltenkirchNeumann2024}.
697:Part~III~\cite{Long2026OQ5} delivers the audit of
703:elementary, \cite{Long2026OQ5} Theorem~3.6]\label{thm:cond-strat}
714:\cite{Long2026OQ5} Definition~4.1]\label{conj:UCQ}
722:The conjecture is open. \cite{Long2026OQ5} Proposition~4.4 shows
742:\item Liquid/solid generalisation: \cite{Long2026OQ5}
748:(\cite{Long2026OQ5} Section~5) provides a partial workaround at
751:\item HoTT-internal automorphic representations: \cite{Long2026OQ5}
768:\cite{Long2026OQ5} Theorem~8.1]\label{thm:oq3-oq5-comp}
781:Part~IV~\cite{Long2026MathlibCache} delivers the toolchain
806:verdicts~\cite{OQ1Verdict, OQ5Verdict} attribute approximately seven
837:Part~V~\cite{Long2026CauchyReals} closes nine concrete gaps in
893:Part~VI~\cite{Long2026Comparison} delivers \filepath{InfraComparisonLemmas.lean},
966:The Diaconescu obstruction (\cite{Long2026Comparison} Remark~4.7)
1094:\cite{Long2026OQ3}) about the parallel-pair fibre.
1294:condensed structure~\cite{RasekhZhu2026} is the closest existing
1330:\cite{AltenkirchNeumann2024} --- is not excluded. The no-go is
1491:The Liquid Tensor Experiment~\cite{Castelvecchi2021} formalised
1493:Functors~\cite{Avigad2024Polynomial} formalised a substantial
1518:\cite{RiehlShulman2017,KudasovWeinbergerNeumann2025} implements a

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/synthesis.tex | sed -n '921,1240p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   921	(constructive Henkin model, internal completeness, sheaf-semantic
   922	transfer) is missing. Deferred to Volume~V.
   923	
   924	\item Compilation: \texttt{lake build} succeeds with 3,307 jobs;
   925	sorry-count zero on the nine theorems.
   926	\end{itemize}
   927	
   928	\subsection{The Theorem~A citation API}
   929	
   930	Part~VI's central engineering contribution is the \emph{stable
   931	citation API}. Volume~III's foundational comparison paper proved
   932	Theorem~A at the HoTT-informal level but did not formalise it; the
   933	OQ1 paper cited Theorem~A as background context, the OQ5 paper did
   934	the same, but neither downstream paper depended on a machine-checked
   935	artefact because none existed.
   936	
   937	Part~VI fixes this. After Part~VI, the OQ1 paper writes:
   938	
   939	\begin{quote}\small
   940	The exact-rational $q_k$ values verified by \verb|decide| in
   941	Volume~III's \filepath{Zeta2k.lean} transfer to the cubical setting
   942	by \verb|polynomial_identities_transfer|.
   943	\end{quote}
   944	
   945	and the OQ5 paper writes:
   946	
   947	\begin{quote}\small
   948	Field axioms hold in $\Topos_{\mathrm{cond}}$ by
   949	\verb|field_axioms_transfer|.
   950	\end{quote}
   951	
   952	Both citations resolve to a real \verb|theorem| declaration in
   953	\filepath{InfraComparisonLemmas.lean}. The cross-paper API is
   954	machine-stable: changing the underlying interpretation functor
   955	breaks the build, not the prose.
   956	
   957	\subsection{What Part~VI does not prove}
   958	
   959	Conjecture~C (the reverse direction of the ZFC$\leftrightarrow$HoTT
   960	transfer) is exposed as an \verb|axiom| with explicit precondition
   961	list. Part~VI does \emph{not} prove Conjecture~C; it stabilises the
   962	forward direction so that downstream papers can avoid re-proving it,
   963	and it documents what Volume~V would need to deliver to remove the
   964	axiom.
   965	
   966	The Diaconescu obstruction (\cite{Long2026Comparison} Remark~4.7)
   967	is a boundary case: decidable equality transfers in the proxy
   968	interpretation but not in the cubical interpretation. The
   969	interface contract records this explicitly so that downstream
   970	citations cannot accidentally invoke LEM through a Theorem~A
   971	citation.
   972	
   973	\section{Cross-cutting themes}\label{sec:themes}
   974	
   975	The six worker papers expose five themes that no single one of them
   976	states. We articulate them here.
   977	
   978	\subsection{Theme 1: Toolchain pinning is mathematics}
   979	
   980	The first theme is the \emph{toolchain-pinning lesson}: an
   981	infrastructure failure (Mathlib master moved during the build
   982	window) can mimic mathematical incompleteness in a verdict matrix.
   983	Volume~III's verdict count of 3/0/29 obscures the fact that
   984	roughly seven of the 29 incompletes were toolchain failures, not
   985	mathematical failures. Part~IV makes this measurable: with
   986	Mathlib pinned and the cache pre-warmed, the seven items become
   987	type-correct and (where the proofs are present) \verb|valid|.
   988	
   989	The lesson generalises beyond Volume~IV. Any formal-verification
   990	project that depends on a moving-target dependency (Mathlib,
   991	\filepath{agda/cubical}, the \rzk{} binary) is exposed to this confusion.
   992	The remedy is operational discipline:
   993	
   994	\begin{enumerate}
   995	\item Pin every dependency to a commit hash.
   996	\item Cache the build artefacts.
   997	\item Treat infrastructure failure as a separate verdict category
   998	from mathematical incompleteness.
   999	\end{enumerate}
  1000	
  1001	We propose that future volumes report a \emph{four-axis verdict
  1002	matrix}: \emph{valid}, \emph{invalid}, \emph{statement-incomplete}
  1003	(intentional scaffold), \emph{toolchain-incomplete} (build-broken).
  1004	The Volume~IV target matrix in our terms is approximately
  1005	12--16~valid / 0--2~invalid / 15~statement-incomplete /
  1006	$\le 2$~toolchain-incomplete (down from $\sim 7$ in Volume~III).
  1007	
  1008	\subsection{Theme 2: The CauchyReals dependency chain}
  1009	
  1010	The second theme is the \emph{CauchyReals dependency chain}. A
  1011	single piece of upstream infrastructure (Booij--M\"ortberg's
  1012	unfinished module) gates two Volume~III research targets (OQ1, OQ2),
  1013	plus the Volume~II Part~II commitment. Volume~IV's Part~V
  1014	addresses the chain head-on: complete the module, upstream the PR,
  1015	and unblock the downstream work in one move.
  1016	
  1017	The pattern is a generic feature of formal-mathematics ecosystems:
  1018	foundation libraries are load-bearing in a way that papers are not,
  1019	and a foundation library left at 95\% complete is functionally as
  1020	broken as one that is 0\% complete. Volume~IV's recognition of this
  1021	pattern --- and its decision to allocate a full worker paper to it
  1022	(Part~V) rather than treating it as background --- is the
  1023	operational lesson.
  1024	
  1025	\subsection{Theme 3: The Theorem~A citation API}
  1026	
  1027	The third theme is the \emph{citation API} as deliverable. Theorem~A
  1028	of Volume~III's foundational comparison paper is conceptually
  1029	simple (forward transfer of $\zeta$-free statements) but
  1030	operationally invisible until it has a name a Lean file can resolve.
  1031	Part~VI is, fundamentally, an exercise in API design: it picks the
  1032	right theorem name for downstream consumers, exposes a small set of
  1033	named corollaries, and fixes the type-class structure
  1034	(\verb|InterpretationFunctor|) that makes the corollaries
  1035	parametric in the underlying interpretation.
  1036	
  1037	The result is that OQ1 and OQ5 stop re-proving Theorem~A. They cite
  1038	it. The cross-paper coupling is reduced from prose-level to
  1039	type-level: a change in the comparison interpretation breaks the
  1040	Lean build, not just the prose.
  1041	
  1042	\subsection{Theme 4: The verdict-matrix arc}
  1043	
  1044	The fourth theme is the \emph{verdict-matrix arc} from Volume~III
  1045	to Volume~IV. \cref{tab:verdict-arc} summarises.
  1046	
  1047	\begin{table}[!htbp]
  1048	\centering
  1049	\begin{tabular}{lcc}
  1050	\toprule
  1051	Verdict bucket & Volume III & Volume IV (projected) \\
  1052	\midrule
  1053	Valid & 3 & 12--16 \\
  1054	Invalid & 0 & 0--2 \\
  1055	Statement-incomplete (scaffold) & $\sim 22$ & $\sim 15$ \\
  1056	Toolchain-incomplete (build-broken) & $\sim 7$ & 0--2 \\
  1057	\midrule
  1058	Total declared statements & 32 & 29--35 \\
  1059	\bottomrule
  1060	\end{tabular}
  1061	\caption{Verdict-matrix arc from Volume~III to Volume~IV. The
  1062	volumes are not strictly comparable because Volume~IV declares
  1063	statements at different granularity, but the qualitative shift is
  1064	clear: valid count rises from 3 to 12--16 with the new \emph{valid}
  1065	items being machine-checked HoTT-native theorems (not just
  1066	finite-shadow definitional identities), and the toolchain-incomplete
  1067	count drops from $\sim 7$ to 0--2.}
  1068	\label{tab:verdict-arc}
  1069	\end{table}
  1070	
  1071	The qualitative shift is what matters. Volume~III's three valid
  1072	items were finite-shadow definitional identities discharged by
  1073	\verb|rfl|; Volume~IV's projected 12--16 valid items include
  1074	genuine theorems (\verb|cache_works|, \verb|polynomial_identities_transfer|,
  1075	\verb|field_axioms_transfer|, \verb|TheoremA_forward|,
  1076	\verb|TheoremB_forward|, six Part~VI corollaries, three Part~V
  1077	constructive lemmas, the Part~I $k = 1$ contractibility shadow,
  1078	\ldots). The arc is the volume's mechanically defensible claim to
  1079	progress.
  1080	
  1081	\subsection{Theme 5: No-go is a contribution}
  1082	
  1083	The fifth theme is the \emph{no-go-as-contribution} principle.
  1084	Part~II's \cref{thm:nogo} is not a failure to prove
  1085	\textbf{DU-Seg}; it is a positive theorem that a specific class of
  1086	proof strategies cannot work, with a precisely identified structural
  1087	obstruction. The principle is broader than Part~II:
  1088	
  1089	\begin{itemize}
  1090	\item Volume~III's OQ4 paper called its no-go observation a
  1091	``no-go'' but did not prove a theorem; it gave an
  1092	\emph{observation}. Part~II upgrades the observation to a
  1093	theorem with a structural lemma (Lemma~5.2 of
  1094	\cite{Long2026OQ3}) about the parallel-pair fibre.
  1095	
  1096	\item Part~III's UCQ analysis is a no-go-of-sorts for the loose
  1097	``E\_cond is elementary'' phrasing: it shows that the local
  1098	axiom check succeeds, but that the universe-coherence question
  1099	is the actual hard problem. This is not labelled a no-go in
  1100	Part~III, but it has the same logical shape: it converts a
  1101	formulated claim into a precisely identified residual conjecture.
  1102	
  1103	\item Part~VI's Conjecture~C \verb|axiom| declaration is a no-go
  1104	adjacent: it does not prove Conjecture~C false, it documents
  1105	what Volume~V would need to deliver and exposes the gap as an
  1106	explicit \verb|axiom| in the Lean library.
  1107	\end{itemize}
  1108	
  1109	The principle generalises: in a formal-verification programme,
  1110	articulating a precise residual gap is itself a contribution. The
  1111	opposite --- carrying an unanalysed gap forward as ``conjecture'' or
  1112	``open question'' --- defers analysis indefinitely. Volume~IV's
  1113	shift from Volume~III's open questions to Volume~IV's precisely
  1114	named conjectures (cosmos-internal Yoneda; UCQ; ConjectureC\_reverse;
  1115	the merged Cubical Agda library) is the operational application of
  1116	the principle.
  1117	
  1118	\section{A unified mathematical framework}\label{sec:unified-framework}
  1119	
  1120	We propose a unified mathematical framework spanning all six topics:
  1121	the \emph{stratified-internal-language} view. The framework is
  1122	prescriptive rather than descriptive --- it does not formalise any
  1123	new mathematics, but it organises the existing content of the volume
  1124	into a single hierarchy.
  1125	
  1126	\subsection{The stratification}
  1127	
  1128	The framework has six levels, each strictly above the previous one:
  1129	
  1130	\begin{enumerate}
  1131	\item[(L0)] \textbf{Toolchain.} Pinned compilers (Lean 4.13.0,
  1132	Cubical Agda 2.6+, \rzk{} 0.7.0), pinned dependencies (Mathlib at
  1133	a specific commit), pre-warmed caches, CI workflows.
  1134	
  1135	\item[(L1)] \textbf{Foundation.} Constructive infrastructure: the
  1136	HIIT $\Rc$ (Part~V), the comparison library (Part~VI), the
  1137	finite-Segal toy (\cite[Section~4]{Long2026OQ3}). These are the
  1138	``standard library'' for the rest of the volume.
  1139	
  1140	\item[(L2)] \textbf{Statements.} Precisely formulated theorems and
  1141	conjectures, type-checked at the Lean / Cubical Agda / \rzk{}
  1142	level. Examples: $\Pzeta$ (Part~I), \textbf{DU-Seg} (Part~II),
  1143	$\Topos_{\mathrm{cond}}$ universe-stratified elementary
  1144	(Part~III).
  1145	
  1146	\item[(L3)] \textbf{Proofs.} Machine-checked discharges of
  1147	statements at L2. Examples: the $k = 1$ contractibility shadow
  1148	(Part~I), the no-go theorem (Part~II), the (E1)--(E4) verdicts
  1149	on $\Topos_{\mathrm{cond}}$ (Part~III), Theorem~A forward
  1150	direction (Part~VI), the seven CauchyReals gaps (Part~V).
  1151	
  1152	\item[(L4)] \textbf{Composition.} Cross-paper APIs that allow
  1153	downstream consumers to cite L3 results by name. Examples:
  1154	\verb|polynomial_identities_transfer| (Part~VI, used by Part~I),
  1155	\verb|field_axioms_transfer| (Part~VI, used by Part~III), the
  1156	boundary postulates \verb|B1|--\verb|B4| (Part~I, instantiated
  1157	by Part~V), \cref{thm:half-reduction-fwd} (Part~II, used by
  1158	Part~III).
  1159	
  1160	\item[(L5)] \textbf{Open conjectures and the Volume~V interface.}
  1161	Named gaps with precise statements. Examples: cosmos-internal
  1162	Yoneda (Part~II), UCQ at $\aleph_\omega$ (Part~III),
  1163	\verb|ConjectureC_reverse| (Part~VI), the merged
  1164	\filepath{Cubical.HITs.CauchyReals} PR
  1165	(Part~V), the full Cubical Agda formalisation of OQ1 (Part~I).
  1166	\end{enumerate}
  1167	
  1168	\subsection{The framework as a sheaf}
  1169	
  1170	The stratification is naturally a sheaf, in the following informal
  1171	sense: each level $\mathrm{L}_n$ assigns to each part of the volume
  1172	a set of artefacts, with restriction maps $\rho_n : \mathrm{L}_n \to
  1173	\mathrm{L}_{n-1}$ given by ``forget the $n$th-level structure.''
  1174	\cref{fig:sheaf} schematises.
  1175	
  1176	\begin{figure}[!htbp]
  1177	\centering
  1178	\begin{tikzpicture}[
  1179	    node distance=8mm and 12mm,
  1180	    level/.style={rectangle, draw, rounded corners, minimum width=78mm,
  1181	                  minimum height=8mm, font=\small\sffamily, fill=gray!8},
  1182	    arrow/.style={-{Stealth[length=2.5mm]}, thick},
  1183	]
  1184	\node[level] (l0) {L0 Toolchain (Part IV: lean-cache.yml; Lean 4.13.0; Mathlib pin)};
  1185	\node[level, above=of l0] (l1) {L1 Foundation ($\mathbb{R}_c$; comparison library; finite Segal)};
  1186	\node[level, above=of l1] (l2) {L2 Statements ($P_{\zeta(2k)}$; DU-Seg; UCQ)};
  1187	\node[level, above=of l2] (l3) {L3 Proofs (contr. shadow; no-go; (E1)--(E4); Thm~A; 7 gaps)};
  1188	\node[level, above=of l3] (l4) {L4 Composition (polynomial transfer; B1--B4; half-reduction)};
  1189	\node[level, above=of l4] (l5) {L5 Volume V interface (Yoneda conj.; UCQ; ConjectureC; merged PR)};
  1190	
  1191	\draw[arrow] (l0) -- (l1) node[midway, right, font=\footnotesize] {};
  1192	\draw[arrow] (l1) -- (l2);
  1193	\draw[arrow] (l2) -- (l3);
  1194	\draw[arrow] (l3) -- (l4);
  1195	\draw[arrow] (l4) -- (l5);
  1196	\end{tikzpicture}
  1197	\caption{The stratification of Volume~IV's content. Each level
  1198	adds structure that the level below does not see. Restriction maps
  1199	go downward (forgetting the $n$th level structure to expose the
  1200	$(n-1)$th); construction goes upward (each level builds on the
  1201	previous).}
  1202	\label{fig:sheaf}
  1203	\end{figure}
  1204	
  1205	\subsection{The framework's role in this synthesis}
  1206	
  1207	The framework's purpose is not to formalise new mathematics but to
  1208	provide a vocabulary in which the cross-cutting themes of
  1209	\cref{sec:themes} become structural rather than rhetorical:
  1210	
  1211	\begin{itemize}
  1212	\item Theme~1 (toolchain pinning is mathematics) is the observation
  1213	that L0 is non-trivial.
  1214	
  1215	\item Theme~2 (the CauchyReals chain) is the observation that L1
  1216	load-bears on L3 across multiple parts.
  1217	
  1218	\item Theme~3 (the Theorem~A citation API) is the observation that
  1219	L4 is a \emph{deliverable}, not just a side-effect of L3.
  1220	
  1221	\item Theme~4 (the verdict-matrix arc) is a quantitative summary
  1222	of progress at L3.
  1223	
  1224	\item Theme~5 (no-go is a contribution) is the observation that L5
  1225	\emph{precision} is itself a unit of value.
  1226	\end{itemize}
  1227	
  1228	The framework also makes Volume~IV's claim to progress legible at a
  1229	glance: Volume~III delivered partial L2 and minimal L3 across most
  1230	topics; Volume~IV delivered solid L0--L1 across all topics, partial
  1231	L3 on the OQs, and full L4 on the infrastructure parts.
  1232	
  1233	\section{Path to Volume~V}\label{sec:volume-v}
  1234	
  1235	Volume~IV reduces Volume~III's six open questions to a smaller set
  1236	of named conjectures. Volume~V's principal targets are listed in
  1237	\cref{tab:vol-v}.
  1238	
  1239	\begin{table}[!htbp]
  1240	\centering

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/synthesis.tex | sed -n '1241,1690p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
  1241	\small
  1242	\begin{tabular}{p{40mm}p{52mm}p{55mm}}
  1243	\toprule
  1244	Volume~V target & Source in Volume~IV & What success looks like \\
  1245	\midrule
  1246	Cosmos-internal Yoneda conjecture
  1247	& Part~II, reverse direction of \cref{thm:half-reduction-fwd}
  1248	& A theorem in the Riehl--Verity cosmos $\mathcal{K}_{\CSS}$ demonstrating that closure under lax pullback implies \textbf{DU-Seg}.
  1249	\\[2pt]
  1250	UCQ at $\aleph_\omega$
  1251	& Part~III, \cref{conj:UCQ}
  1252	& Either an explicit $\kappa^\star$ at which all relevant analytic-Langlands objects fit, or a counterexample showing they cannot fit at any single cardinal.
  1253	\\[2pt]
  1254	\texttt{ConjectureC\_rev}
  1255	& Part~VI, deferred axiom
  1256	& A constructive Henkin model, an internal completeness theorem, and a sheaf-semantic transfer principle, sufficient to discharge the reverse direction of the ZFC$\leftrightarrow$HoTT comparison.
  1257	\\[2pt]
  1258	Merged CauchyReals module
  1259	& Part~V, upstream PR plan
  1260	& A merged PR in the \texttt{agda/cubical} repository containing the seven directly-proved gaps and (where possible) the two conditional gaps, with the cubical maintainers' approval.
  1261	\\[2pt]
  1262	Full Cubical Agda OQ1
  1263	& Part~I, boundary postulates B1--B4
  1264	& Discharge of B1--B4 against the merged CauchyReals, producing a fully Cubical-Agda contractibility proof for $k = 1, 2, 3$ with sorry-count zero.
  1265	\\[2pt]
  1266	\rzk{} machine-check of Part~II
  1267	& Part~II, literate \rzk{} files
  1268	& Installation of the \rzk{} binary in the Volume~V build environment and machine-checking of the literate files.
  1269	\\[2pt]
  1270	OQ2 and OQ6 cleanup
  1271	& Volume~III leftovers
  1272	& OQ2 picked up via Part~V's CauchyReals; OQ6 closed via Part~IV's two-line repair.
  1273	\\
  1274	\bottomrule
  1275	\end{tabular}
  1276	\caption{Volume~V principal targets. Each is a named conjecture or
  1277	deliverable derived from a Volume~IV worker paper. The targets are
  1278	\emph{tractable} in the sense that each has a precise statement and
  1279	a concrete success criterion.}
  1280	\label{tab:vol-v}
  1281	\end{table}
  1282	
  1283	\subsection{Sequencing}
  1284	
  1285	We propose the following Volume~V execution sequence:
  1286	
  1287	\begin{enumerate}
  1288	\item \textbf{First sprint.} Merge \filepath{Cubical.HITs.CauchyReals};
  1289	discharge B1--B4 in Part~I; promote OQ1's $k = 1, 2, 3$
  1290	contractibility shadows to full Cubical Agda proofs; install the
  1291	\rzk{} binary and machine-check Part~II's literate files.
  1292	
  1293	\item \textbf{Second sprint.} Tackle UCQ. The Rasekh--Zhu fractured
  1294	condensed structure~\cite{RasekhZhu2026} is the closest existing
  1295	result; the Volume~V worker should examine whether the
  1296	fractured structure provides a single cardinal level at which the
  1297	relevant analytic-Langlands objects fit.
  1298	
  1299	\item \textbf{Third sprint.} The cosmos-internal Yoneda conjecture
  1300	(reverse direction of \cref{thm:half-reduction-fwd}). This is
  1301	the hardest of the four conjectures and may itself require a
  1302	Volume~VI.
  1303	
  1304	\item \textbf{Fourth sprint.} \verb|ConjectureC_reverse|. This
  1305	requires constructive model theory infrastructure that is not in
  1306	Mathlib; a separate Volume~V foundation effort may be needed.
  1307	\end{enumerate}
  1308	
  1309	\subsection{What is unchanged}
  1310	
  1311	Volume~IV does not remove any Volume~III commitment. The HoTT-RH
  1312	proposition $\mathsf{RH} := \prod_{s : \C_c} \zeta(s) = 0 \to
  1313	\mathsf{IsNonTrivial}(s) \to \mathrm{Re}(s) =_{\Rc} 1/2$ remains the
  1314	ultimate target. The six-gate roadmap of Volume~II
  1315	Part~VI remains structurally intact. Volume~IV closes Gates~1--3
  1316	modulo CauchyReals and Theorem~A; Volume~V's first two sprints
  1317	finish those closures.
  1318	
  1319	\section{Risk assessment}\label{sec:risk}
  1320	
  1321	We are explicit about Volume~IV's failure modes.
  1322	
  1323	\subsection{Technical risks}
  1324	
  1325	\begin{itemize}
  1326	\item \textbf{Part~II's no-go theorem may admit a more permissive
  1327	formulation.} \cref{thm:nogo} excludes proofs of \textbf{DU-Seg}
  1328	that follow the GWB four-step pattern. A future proof using a
  1329	different pattern --- e.g., the directed-J-rule of
  1330	\cite{AltenkirchNeumann2024} --- is not excluded. The no-go is
  1331	therefore relative to a strategy class, not absolute.
  1332	
  1333	\item \textbf{Part~III's UCQ conjecture may turn out to be
  1334	unfounded.} If $\Sm(\GL(n, \AAA_\Q))$ in fact fits at $\aleph_1$
  1335	(contra Proposition~4.4), then Volume~III's loose claim was
  1336	correct and Volume~IV's UCQ analysis is overcautious. The Volume~V
  1337	target remains the same (verify the cardinal level), but the
  1338	narrative shifts: Volume~IV's contribution becomes a careful
  1339	audit rather than a substantive correction.
  1340	
  1341	\item \textbf{Part~V's two conditional gaps may resist closure.} The
  1342	multiplicative-inverse gap requires a Markov-style decidability
  1343	assumption; if Markov's principle is rejected (as it is in some
  1344	constructive schools), the gap remains conditional in
  1345	\filepath{agda/cubical} master, and the merged PR may have to ship
  1346	with the conditional gaps marked. This does not block Part~I,
  1347	because Part~I's contractibility shadow does not require the
  1348	inverse, but it does limit the scope of the merged module.
  1349	
  1350	\item \textbf{Part~I's $k \ge 2$ shadows may require deeper Bernoulli
  1351	arithmetic than Part~V supplies.} Volume~III's \verb|decide|d
  1352	proofs of $q_1, q_2, q_3$ relied on the rationals' computational
  1353	fragment; the cubical setting may force a slightly different
  1354	Bernoulli encoding that does not reduce by \verb|decide|. If so,
  1355	the Volume~V cubical proofs of contractibility for $k = 2, 3$
  1356	require a re-derivation, not just a port.
  1357	
  1358	\item \textbf{Part~VI's Conjecture~C reverse may be unprovable.} The
  1359	required infrastructure (constructive Henkin model, internal
  1360	completeness, sheaf-semantic transfer) has been outstanding for
  1361	over a decade. If the Volume~V worker concludes that no such
  1362	infrastructure exists in current HoTT, then the Theorem~A
  1363	\emph{forward} direction is the strongest possible result, and
  1364	Conjecture~C is reformulated as a \emph{permanent} no-go rather
  1365	than an open conjecture.
  1366	\end{itemize}
  1367	
  1368	\subsection{Methodological risks}
  1369	
  1370	\begin{itemize}
  1371	\item \textbf{The verdict-matrix arc may not survive peer review.}
  1372	Our projected 12--16~valid count is conservative but not
  1373	external-reviewed. A stricter reviewer might count
  1374	\verb|cache_works| as a smoke-test rather than a theorem, or the
  1375	Part~VI corollaries as immediate consequences of the parent
  1376	theorem rather than independent verdicts. We anticipate a
  1377	post-review verdict of $\sim 10$~valid as a defensible floor.
  1378	
  1379	\item \textbf{The unified framework of
  1380	\cref{sec:unified-framework} is descriptive, not formal.} The
  1381	six-level stratification organises the volume's content but does
  1382	not formalise any new mathematics. A reviewer may ask whether the
  1383	framework adds anything beyond restating the dependency diagram;
  1384	our defence is that it makes the cross-cutting themes of
  1385	\cref{sec:themes} legible as structural facts rather than
  1386	rhetorical observations.
  1387	
  1388	\item \textbf{Cross-paper API stability is asserted, not enforced.}
  1389	Part~VI's interface contract is a Lean type-class structure, so
  1390	type-level changes break the build. But the prose-level
  1391	narrative (e.g., ``Theorem~A licences transferring the $q_k$
  1392	identities'') is not type-checked; a future change in the
  1393	narrative could decouple from the Lean library without breaking
  1394	anything mechanical. We rely on operational discipline (the
  1395	authors are also the API consumers) for this stability.
  1396	\end{itemize}
  1397	
  1398	\subsection{Strategic risks}
  1399	
  1400	\begin{itemize}
  1401	\item \textbf{The volume is a half-step.} Volume~IV does not prove
  1402	RH, does not even close the analytic Langlands gap, does not
  1403	resolve directed univalence for general Segal types. A reader
  1404	expecting a full step is going to be disappointed. Our defence is
  1405	that Volume~IV converts six fuzzy open questions into four
  1406	sharp Volume~V conjectures plus three load-bearing infrastructure
  1407	items, and that this conversion is itself non-trivial work.
  1408	
  1409	\item \textbf{Volume~V may itself be a half-step.} Even if
  1410	Volume~V hits all four named conjectures, RH remains gated on
  1411	the analytic Langlands correspondence, the geometric Langlands
  1412	$\to$ arithmetic Langlands transport, and the actual
  1413	non-triviality of RH itself. A multi-volume programme is the
  1414	honest expectation.
  1415	\end{itemize}
  1416	
  1417	\section{What this volume changes about the programme}\label{sec:programme-shift}
  1418	
  1419	Beyond the per-paper contributions, Volume~IV makes three structural
  1420	changes to the HoTT--Riemann Hypothesis programme as a whole.
  1421	
  1422	\subsection{From open questions to named conjectures}
  1423	
  1424	Volume~III's six OQs were, at their introduction, deliberately fuzzy:
  1425	each was phrased to leave room for the right formalisation to be
  1426	discovered. Volume~IV converts the OQs into named conjectures:
  1427	
  1428	\begin{itemize}
  1429	\item OQ1 $\to$ \emph{The merged-CauchyReals contractibility
  1430	shadow upgrades to a Cubical Agda proof.}
  1431	\item OQ3 $\to$ \emph{The cosmos-internal Yoneda conjecture is
  1432	true.}
  1433	\item OQ5 $\to$ \emph{UCQ at $\aleph_\omega$ admits a positive
  1434	answer.}
  1435	\item Theorem~A reverse $\to$ \emph{Conjecture~C admits the three
  1436	named pieces of constructive infrastructure.}
  1437	\item OQ2, OQ6 $\to$ closed via Volume~IV's infrastructure.
  1438	\end{itemize}
  1439	
  1440	The shift is from ``what is the right formalisation?'' to ``does
  1441	this specific named statement hold?'' This is a strict refinement.
  1442	
  1443	\subsection{From single-paper deliverables to API stacks}
  1444	
  1445	Volume~III published seven papers each with its own Lean stub and
  1446	its own self-contained statements; cross-paper sharing happened in
  1447	prose, not in code. Volume~IV introduces a deliberate stack: Part~IV
  1448	is the toolchain; Parts~V--VI are the foundation libraries; Parts~I,
  1449	III consume those libraries by name. The stack is enforceable at
  1450	build-time: a downstream change that breaks the API breaks the
  1451	build.
  1452	
  1453	This pattern is standard in software engineering but uncommon in
  1454	mathematics. The argument for adopting it is the same as in
  1455	software: shared dependencies amortise, and an explicit interface is
  1456	machine-checkable in a way that prose is not.
  1457	
  1458	\subsection{From verdict counts to verdict structure}
  1459	
  1460	Volume~III's verdict matrix was a flat 3/0/29. Volume~IV introduces
  1461	the four-axis matrix proposed in \cref{sec:themes} (valid /
  1462	invalid / statement-incomplete / toolchain-incomplete) and the
  1463	six-level stratification of \cref{sec:unified-framework} as an
  1464	auxiliary view. Both add structure to what was a flat count.
  1465	
  1466	The shift matters because flat counts conflate qualitatively
  1467	different kinds of progress. A future reader of Volume~III's 3/0/29
  1468	might conclude that 90\% of the matrix was open mathematical
  1469	problems; a four-axis reading reveals that perhaps 60\% was
  1470	intentional scaffolding and 25\% was build-broken, leaving only
  1471	about 15\% as genuine open mathematics. Volume~IV's matrix should
  1472	be read with the same care.
  1473	
  1474	\section{Comparison with related programmes}\label{sec:related-programmes}
  1475	
  1476	Volume~IV's approach --- combining HoTT-native formulation with Lean
  1477	shadowing, infrastructure investment, and explicit no-go theorems
  1478	--- has parallels in several ongoing formal-mathematics programmes.
  1479	
  1480	\subsection{Mathlib and the broader Lean ecosystem}
  1481	
  1482	Mathlib's growth strategy has been to maintain a fast-moving master
  1483	branch and ask downstream consumers to track or pin. Volume~IV's
  1484	Part~IV adopts the pinning posture explicitly. The trade-off ---
  1485	pinning loses access to upstream improvements, but gains
  1486	reproducibility --- is the right one for a multi-volume programme
  1487	in which each volume must be re-runnable years after publication.
  1488	
  1489	\subsection{The Liquid Tensor Experiment and Polynomial Functors}
  1490	
  1491	The Liquid Tensor Experiment~\cite{Castelvecchi2021} formalised
  1492	Scholze's main theorem of liquid vector spaces in Lean; Polynomial
  1493	Functors~\cite{Avigad2024Polynomial} formalised a substantial
  1494	$\infty$-categorical fragment. Both demonstrate that a sufficiently
  1495	disciplined Lean project can formalise content beyond Mathlib's
  1496	current scope. Volume~IV's Part~III takes a more cautious posture:
  1497	the $(\infty,1)$-topos $\Topos_{\mathrm{cond}}$ is not formalised in Lean;
  1498	only the theorem statements are, with proofs marked \verb|sorry|.
  1499	The reason is that condensed mathematics in Lean is itself a
  1500	substantial effort (Topiary, etc.) that is out of Volume~IV's scope.
  1501	Volume~V may revisit this.
  1502	
  1503	\subsection{The agda/cubical project}
  1504	
  1505	The \filepath{agda/cubical} repository has a high merge bar; Booij and
  1506	M\"ortberg's CauchyReals module sat unmerged for an extended period
  1507	because the full module exceeds the maintainers' sustainable review
  1508	load. Volume~IV's Part~V re-engages the merge effort, with the
  1509	expectation that the seven directly-proved gaps form a defensible
  1510	sub-PR even if the two conditional gaps are deferred. The
  1511	operational lesson is that upstream infrastructure investment
  1512	requires explicit allocation of worker time, not just citation in a
  1513	``future work'' section.
  1514	
  1515	\subsection{The Riehl--Verity cosmos and \rzk}
  1516	
  1517	The \rzk{} proof assistant
  1518	\cite{RiehlShulman2017,KudasovWeinbergerNeumann2025} implements a
  1519	variant of STT/TTT and has been used for the sHoTT and Yoneda
  1520	formalisations. Volume~IV's Part~II writes its formalisation in
  1521	\rzk{} syntax but does not machine-check it (the binary was not
  1522	installed in the Volume~IV build environment). Volume~V should
  1523	remediate. The broader observation is that the
  1524	synthetic-$\infty$-category formalism has matured to the point where
  1525	non-trivial directed-univalence content can be expressed in a real
  1526	proof assistant; Part~II's no-go theorem benefits from this maturity
  1527	in that the proof structure is recognisable to anyone familiar with
  1528	sHoTT.
  1529	
  1530	\section{Discussion}\label{sec:discussion}
  1531	
  1532	\subsection{What Volume~IV is}
  1533	
  1534	Volume~IV is a half-step. It converts Volume~III's collection of
  1535	formulated open questions into a smaller collection of tractable
  1536	named conjectures, plus standing infrastructure for the rest of the
  1537	programme. The conversion is non-trivial but not heroic; the
  1538	Volume~V deliverables remain hard.
  1539	
  1540	The volume's principal honest finding is that
  1541	$\Topos_{\mathrm{cond}}$ \emph{is} elementary in the
  1542	universe-stratified sense, with UCQ at $\aleph_\omega$ as the tight
  1543	remaining gap. This sharpening is the volume's most consequential
  1544	mathematical contribution: it identifies the cardinal coherence,
  1545	not the local axiom check, as the actual obstruction to a
  1546	HoTT-internal analytic Langlands theory.
  1547	
  1548	The volume's second principal contribution is operational: the
  1549	toolchain-pinning pattern, the citation-API pattern, and the
  1550	four-axis verdict matrix are deliverables that any subsequent
  1551	volume of any HoTT-formalisation programme can adopt directly.
  1552	These are infrastructure, in the broadest sense.
  1553	
  1554	\subsection{What Volume~IV is not}
  1555	
  1556	Volume~IV is not a proof of RH. It is not a proof of directed
  1557	univalence for general Segal types; in fact \cref{thm:nogo} shows
  1558	that one specific class of strategies cannot work, and the
  1559	Riehl--Verity reduction is open in the reverse direction. It is not
  1560	a complete elementary $(\infty,1)$-topos certificate for
  1561	$\Topos_{\mathrm{cond}}$; it is an audit that succeeds at five
  1562	axioms in the stratified sense but defers the cardinal coherence to
  1563	Volume~V. It is not a constructive Henkin model for
  1564	ConjectureC\_reverse; it documents what such a model would have to
  1565	look like and exposes the gap as an axiom.
  1566	
  1567	The volume is honest about all of this. The Risk Assessment of
  1568	\cref{sec:risk} flags six technical risks and three methodological
  1569	risks. The unified framework of \cref{sec:unified-framework}
  1570	explicitly distinguishes proofs (L3) from compositions (L4) from
  1571	named conjectures (L5).
  1572	
  1573	\subsection{The synthesis as a deliverable}
  1574	
  1575	The present synthesis paper is itself the L4-deliverable for the
  1576	volume as a whole. Each Volume~IV worker paper is a contribution at
  1577	some level (Part~IV $\to$ L0; Parts~V, VI $\to$ L1; Parts~I, II,
  1578	III $\to$ L2--L3); the synthesis is the L4 layer that makes the
  1579	parts compose. The Volume~IV abstract reads as ``six topics that
  1580	collectively advance the programme''; the synthesis reads as ``the
  1581	six topics fit together in this way and reduce the programme to
  1582	these four named conjectures.'' Without the synthesis, the volume
  1583	is six papers; with it, the volume is a stage.
  1584	
  1585	\section{Conclusion}\label{sec:conclusion}
  1586	
  1587	Volume~IV of the HoTT--Riemann Hypothesis programme delivers six
  1588	worker papers that, in combination, advance the programme from
  1589	Volume~III's collection of formulated open questions to a smaller
  1590	collection of named conjectures plus standing infrastructure for
  1591	the rest of the programme.
  1592	
  1593	The principal Volume~IV contributions:
  1594	
  1595	\begin{enumerate}
  1596	\item \textbf{Part~IV (infra-mathlib-cache):} Mathlib pin,
  1597	pre-warmed cache, CI workflow. \texttt{lake build} succeeds in
  1598	4.8~seconds with 8020 cached oleans. Unblocks all four
  1599	Lean-based topics.
  1600	
  1601	\item \textbf{Part~V (infra-cauchy-reals):} Seven gaps closed by
  1602	direct proof, two reduced to conditional statements. Worked
  1603	$\sqrt{2}$ example. Lean shadow with three sorry-free theorems.
  1604	Upstream PR plan to \filepath{agda/cubical}.
  1605	
  1606	\item \textbf{Part~VI (infra-comparison-lemmas):} Theorem~A
  1607	forward and reverse, Theorem~B forward, six corollaries, all
  1608	sorry-free; \verb|ConjectureC_reverse| as explicit deferred
  1609	axiom. \texttt{lake build} succeeds with 3,307 jobs.
  1610	
  1611	\item \textbf{Part~I (oq1-cubical-zeta):} Cubical Agda starter
  1612	with B1--B4 boundary postulates gated on CauchyReals. Lean
  1613	shadow contractibility for $k = 1$, sorry-count zero.
  1614	Constructive Bernoulli library.
  1615	
  1616	\item \textbf{Part~II (oq3-directed-univalence):} No-go theorem
  1617	(\cref{thm:nogo}); half-reduction theorem
  1618	(\cref{thm:half-reduction-fwd}); rep-theoretic corollary; reverse
  1619	direction identified with cosmos-internal Yoneda conjecture.
  1620	
  1621	\item \textbf{Part~III (oq5-langlands-topos):} Verdict
  1622	\emph{universe-stratified elementary} for $\Topos_{\mathrm{cond}}$;
  1623	UCQ at $\aleph_\omega$ as the tight remaining gap; HoTT-internal
  1624	automorphic representations conditional on UCQ; liquid/solid
  1625	obstruction generalisation; conditional OQ3+OQ5 composition.
  1626	\end{enumerate}
  1627	
  1628	The five cross-cutting themes (toolchain pinning, the CauchyReals
  1629	chain, the Theorem~A citation API, the verdict-matrix arc, no-go as
  1630	contribution) and the unified six-level framework
  1631	(toolchain $\to$ foundation $\to$ statements $\to$ proofs $\to$
  1632	composition $\to$ Volume~V interface) organise the per-paper
  1633	contributions into a single coherent deliverable.
  1634	
  1635	The path to Volume~V is explicit. The seven named targets are: the
  1636	cosmos-internal Yoneda conjecture; UCQ at $\aleph_\omega$;
  1637	\texttt{ConjectureC\_rev}; the merged
  1638	CauchyReals module; the full Cubical Agda formalisation of OQ1; the
  1639	\rzk{} machine-check of Part~II; and the OQ2/OQ6 cleanup. Each is a
  1640	named deliverable with a precise success criterion.
  1641	
  1642	The honest summary of the volume is the one given in the abstract:
  1643	the volume is a half-step, deliberately so, that converts six fuzzy
  1644	open questions into four sharp conjectures plus three load-bearing
  1645	infrastructure items. The programme remains gated on the analytic
  1646	Langlands correspondence and on RH itself. But the gates are
  1647	sharper, the infrastructure stands, and the next volume's targets
  1648	are tractable in a way that the previous volume's targets were not.
  1649	
  1650	\section*{Acknowledgements}
  1651	
  1652	The author thanks the YonedaAI Research Collective for sustained
  1653	support of the HoTT--Riemann Hypothesis programme. Phase~3 review of
  1654	the six worker papers was conducted by Gemini~3.1 Pro; LaTeX
  1655	formatting was reviewed by Codex (OpenAI). All errors are the
  1656	author's.
  1657	
  1658	\begin{thebibliography}{99}
  1659	
  1660	\bibitem{Long2026OQ1}
  1661	M.~Long, \emph{OQ1 --- Full Cubical Agda Formalisation of Coinductive
  1662	$\zeta(2k)$: From Formulation to Formal Proof}, Volume~IV Part~I,
  1663	\textit{The YonedaAI Collaboration}, 2026.
  1664	
  1665	\bibitem{Long2026OQ3}
  1666	M.~Long, \emph{OQ3 --- Directed Univalence for Non-Discrete Types: A
  1667	No-Go Theorem and a Half-Reduction}, Volume~IV Part~II,
  1668	\textit{The YonedaAI Collaboration}, 2026.
  1669	
  1670	\bibitem{Long2026OQ5}
  1671	M.~Long, \emph{Identifying the $(\infty,1)$-Topos for Analytic
  1672	Langlands: A Rasekh-Axiom Audit of $\mathcal{E}_{\mathrm{cond}}$ with
  1673	Cardinal-Stratification Caveats}, Volume~IV Part~III,
  1674	\textit{The YonedaAI Collaboration}, 2026.
  1675	
  1676	\bibitem{Long2026MathlibCache}
  1677	M.~Long, \emph{Cross-Cutting Infrastructure I: A Pre-Warmed Mathlib
  1678	Build Cache for Volume~IV of the HoTT--Riemann Programme},
  1679	Volume~IV Part~IV,
  1680	\textit{The YonedaAI Collaboration}, 2026.
  1681	
  1682	\bibitem{Long2026CauchyReals}
  1683	M.~Long, \emph{Cross-Cutting Infrastructure II: Completing
  1684	\filepath{Cubical.HITs.CauchyReals}}, Volume~IV Part~V,
  1685	\textit{The YonedaAI Collaboration}, 2026.
  1686	
  1687	\bibitem{Long2026Comparison}
  1688	M.~Long, \emph{Cross-Cutting Infrastructure III: The Comparison
  1689	Lemma Library: From Theorem~A to a Stable Citation API},
  1690	Volume~IV Part~VI,

exec
/usr/local/bin/zsh -lc 'rg -n "(LaTeX Warning|Package .*Warning|Undefined|undefined|Citation|Reference|Overfull|Underfull|Emergency stop|Fatal error|Error:)" papers/latex/synthesis.log' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
1072:Underfull \hbox (badness 1005) in paragraph at lines 1071--1080
1079:Underfull \hbox (badness 1137) in paragraph at lines 1256--1257
1084:Underfull \hbox (badness 10000) in paragraph at lines 1258--1259
1089:Underfull \hbox (badness 10000) in paragraph at lines 1260--1261
1094:Underfull \hbox (badness 3930) in paragraph at lines 1260--1261
1099:Underfull \hbox (badness 4660) in paragraph at lines 1266--1267
1104:Underfull \hbox (badness 1062) in paragraph at lines 1272--1274
1109:Underfull \hbox (badness 1838) in paragraph at lines 1722--1724

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/synthesis.tex | sed -n '1690,1765p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
  1690	Volume~IV Part~VI,
  1691	\textit{The YonedaAI Collaboration}, 2026.
  1692	
  1693	\bibitem{Vol3LeanVerdicts}
  1694	\emph{Volume~III Lean Verdict Matrix},
  1695	\filepath{reviews/lean-verdicts.md},
  1696	\textit{hott-riemann-hypothesis} repository, 2026.
  1697	
  1698	\bibitem{OQ1Verdict}
  1699	\emph{OQ1 Lean Verdict},
  1700	\filepath{reviews/oq1-coalgebraic-zeta-2k-lean-verdict.md},
  1701	\textit{hott-riemann-hypothesis} repository, 2026.
  1702	
  1703	\bibitem{OQ5Verdict}
  1704	\emph{OQ5 Lean Verdict},
  1705	\filepath{reviews/oq5-infinity-topos-analytic-langlands-lean-verdict.md},
  1706	\textit{hott-riemann-hypothesis} repository, 2026.
  1707	
  1708	\bibitem{Vol3OQ1}
  1709	M.~Long, \emph{Coinductive Witnesses for $\zeta(2k)$: A Streaming
  1710	Presentation of the Euler--Bernoulli Identity in HoTT}, Volume~III
  1711	OQ1, \textit{The YonedaAI Collaboration}, 2026.
  1712	
  1713	\bibitem{GWB2024}
  1714	D.~Gratzer, J.~Weinberger, U.~Buchholtz, \emph{Directed Univalence in
  1715	Simplicial Homotopy Type Theory}, arXiv:2407.09146, 2024.
  1716	
  1717	\bibitem{BuchholtzGratzer2025}
  1718	U.~Buchholtz, D.~Gratzer, \emph{Cocompleteness in Simplicial Homotopy
  1719	Type Theory}, TYPES 2025.
  1720	
  1721	\bibitem{AltenkirchNeumann2024}
  1722	T.~Altenkirch, J.~Neumann, \emph{Synthetic 1-Categories in Directed
  1723	Type Theory}, arXiv:2410.19520, 2024.
  1724	
  1725	\bibitem{RiehlVerity}
  1726	E.~Riehl, D.~Verity, \emph{Elements of $\infty$-Category Theory},
  1727	Cambridge University Press, 2022.
  1728	
  1729	\bibitem{RiehlShulman2017}
  1730	E.~Riehl, M.~Shulman, \emph{A Type Theory for Synthetic
  1731	$\infty$-Categories}, arXiv:1705.07442, 2017.
  1732	
  1733	\bibitem{KudasovWeinbergerNeumann2025}
  1734	N.~Kudasov, J.~Weinberger, J.~Neumann, \emph{rzk: a proof assistant
  1735	for synthetic $\infty$-categories}, project documentation,
  1736	\filepath{rzk-lang.github.io}, 2025.
  1737	
  1738	\bibitem{Rasekh2018}
  1739	N.~Rasekh, \emph{A Theory of Elementary Higher Toposes},
  1740	arXiv:1805.03805, 2018.
  1741	
  1742	\bibitem{RasekhZhu2026}
  1743	N.~Rasekh, B.~Zhu, \emph{Fractured Structures in Condensed
  1744	Mathematics}, arXiv:2603.09618, 2026.
  1745	
  1746	\bibitem{ClausenScholze2019}
  1747	D.~Clausen, P.~Scholze, \emph{Lectures on Condensed Mathematics},
  1748	Bonn lecture notes, 2019.
  1749	
  1750	\bibitem{ClausenScholzeAnalyticStacks2024}
  1751	D.~Clausen, P.~Scholze, \emph{Lectures on Analytic Stacks},
  1752	ongoing, 2024.
  1753	
  1754	\bibitem{GaitsgoryRaskin2024}
  1755	D.~Gaitsgory, S.~Raskin, et al., \emph{Proof of the Geometric
  1756	Langlands Conjecture, I--V}, arXiv:2405.03599 and four follow-ons,
  1757	2024--2025.
  1758	
  1759	\bibitem{Booij2020}
  1760	A.~Booij, \emph{Analysis in Univalent Type Theory}, PhD thesis,
  1761	University of Birmingham, 2020.
  1762	
  1763	\bibitem{MortbergVezzosi2019}
  1764	A.~M\"ortberg, A.~Vezzosi, \emph{Cubical Agda: A Dependently Typed
  1765	Programming Language with Univalence and Higher Inductive Types},

exec
/usr/local/bin/zsh -lc 'tail -n 140 papers/latex/synthesis.log' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
LaTeX Font Info:    Trying to load font information for T1+lmss on input line 1
86.

(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/t1lmss.fd
File: t1lmss.fd 2015/05/01 v1.6.1 Font defs for Latin Modern
)
Package microtype Info: Loading generic protrusion settings for font family
(microtype)             `lmss' (encoding: T1).
(microtype)             For optimal results, create family-specific settings.
(microtype)             See the microtype manual for details.
 [1{/usr/local/texlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}{/usr/
local/texlive/2026/texmf-dist/fonts/enc/dvips/lm/lm-ec.enc}

{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/lm/lm-mathsy.enc}{/usr/loca
l/texlive/2026/texmf-dist/fonts/enc/dvips/lm/lm-mathit.enc}{/usr/local/texlive/
2026/texmf-dist/fonts/enc/dvips/lm/lm-rm.enc}] (./synthesis.toc
LaTeX Font Info:    External font `lmex10' loaded for size
(Font)              <12> on input line 2.
 [2])
\tf@toc=\write5
\openout5 = `synthesis.toc'.

 [3]
LaTeX Font Info:    Trying to load font information for TS1+lmr on input line 2
18.

(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/ts1lmr.fd
File: ts1lmr.fd 2015/05/01 v1.6.1 Font defs for Latin Modern
) [4{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/lm/lm-ts1.enc}]
LaTeX Font Info:    Trying to load font information for OT1+lmss on input line 
287.

(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/ot1lmss.fd
File: ot1lmss.fd 2015/05/01 v1.6.1 Font defs for Latin Modern
)
Package microtype Info: Loading generic protrusion settings for font family
(microtype)             `lmss' (encoding: OT1).
(microtype)             For optimal results, create family-specific settings.
(microtype)             See the microtype manual for details.
 [5] [6] [7]
[8] [9{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/lm/lm-mathex.enc}]
[10]
LaTeX Font Info:    Trying to load font information for U+euf on input line 723
.
 (/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/ueuf.fd
File: ueuf.fd 2013/01/14 v3.01 Euler Fraktur
)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-euf.cfg
File: mt-euf.cfg 2006/07/03 v1.1 microtype config. file: AMS Euler Fraktur (RS)

) [11]
[12] [13] [14] [15]
Underfull \hbox (badness 1005) in paragraph at lines 1071--1080
\T1/lmr/m/n/12 (+20) the-o-rems ([][]\T1/lmtt/m/n/12 cache_works[]\T1/lmr/m/n/1
2 (+20) , [][]\T1/lmtt/m/n/12 polynomial_identities_transfer[]\T1/lmr/m/n/12 (+
20) , [][]\T1/lmtt/m/n/12 field_axioms_transfer[]\T1/lmr/m/n/12 (+20) ,
 []

[16] [17] [18]
Underfull \hbox (badness 1137) in paragraph at lines 1256--1257
[]|\T1/lmr/m/n/10.95 (+20) A con-struc-tive Henkin model,
 []


Underfull \hbox (badness 10000) in paragraph at lines 1258--1259
[]|\T1/lmr/m/n/10.95 (+20) Merged CauchyRe-als
 []


Underfull \hbox (badness 10000) in paragraph at lines 1260--1261
[]|\T1/lmr/m/n/10.95 (+20) A merged PR in the
 []


Underfull \hbox (badness 3930) in paragraph at lines 1260--1261
\T1/lmtt/m/n/10.95 agda/cubical \T1/lmr/m/n/10.95 (+20) repos-i-tory con-
 []


Underfull \hbox (badness 4660) in paragraph at lines 1266--1267
[]|\T1/lmss/m/n/10.95 (+20) rzk \T1/lmr/m/n/10.95 (+20) machine-check of
 []


Underfull \hbox (badness 1062) in paragraph at lines 1272--1274
[]|\T1/lmr/m/n/10.95 (+20) OQ2 picked up via Part V's
 []

[19] [20] [21] [22] [23] [24] [25] [26] [27]
Underfull \hbox (badness 1838) in paragraph at lines 1722--1724
[]\T1/lmr/m/n/12 (+20) T. Al-tenkirch, J. Neu-mann, \T1/lmr/m/it/12 (+20) Syn-t
hetic 1-Categories in Di-rected Type The-ory\T1/lmr/m/n/12 (+20) ,
 []

[28] (./synthesis.aux)
 ***********
LaTeX2e <2025-11-01>
L3 programming layer <2026-01-19>
 ***********
Package rerunfilecheck Info: File `synthesis.out' has not changed.
(rerunfilecheck)             Checksum: D1A50CCDCCA23F2C08D7D012829923B1;13232.
 ) 
Here is how much of TeX's memory you used:
 29901 strings out of 467525
 563735 string characters out of 5418982
 1000856 words of memory out of 5000000
 57758 multiletter control sequences out of 15000+600000
 762579 words of font info for 307 fonts, out of 8000000 for 9000
 1141 hyphenation exceptions out of 8191
 116i,13n,121p,1006b,870s stack positions out of 10000i,1000n,20000p,200000b,200000s
</usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/euler/eufm10.
pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/lm/lmbx10.pfb></usr/
local/texlive/2026/texmf-dist/fonts/type1/public/lm/lmbx12.pfb></usr/local/texl
ive/2026/texmf-dist/fonts/type1/public/lm/lmbx8.pfb></usr/local/texlive/2026/te
xmf-dist/fonts/type1/public/lm/lmbxi10.pfb></usr/local/texlive/2026/texmf-dist/
fonts/type1/public/lm/lmex10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type
1/public/lm/lmmi10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/l
m/lmmi12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/lm/lmmi6.pf
b></usr/local/texlive/2026/texmf-dist/fonts/type1/public/lm/lmmi8.pfb></usr/loc
al/texlive/2026/texmf-dist/fonts/type1/public/lm/lmr10.pfb></usr/local/texlive/
2026/texmf-dist/fonts/type1/public/lm/lmr12.pfb></usr/local/texlive/2026/texmf-
dist/fonts/type1/public/lm/lmr17.pfb></usr/local/texlive/2026/texmf-dist/fonts/
type1/public/lm/lmr8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public
/lm/lmri10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/lm/lmri12
.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/lm/lmss10.pfb></usr
/local/texlive/2026/texmf-dist/fonts/type1/public/lm/lmss12.pfb></usr/local/tex
live/2026/texmf-dist/fonts/type1/public/lm/lmss8.pfb></usr/local/texlive/2026/t
exmf-dist/fonts/type1/public/lm/lmssbx10.pfb></usr/local/texlive/2026/texmf-dis
t/fonts/type1/public/lm/lmsy10.pfb></usr/local/texlive/2026/texmf-dist/fonts/ty
pe1/public/lm/lmsy8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/
lm/lmtt10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/lm/lmtt12.
pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/lm/lmtti10.pfb></usr
/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/symbols/msbm10.pfb>
Output written on synthesis.pdf (28 pages, 552526 bytes).
PDF statistics:
 809 PDF objects out of 1000 (max. 8388607)
 710 compressed objects within 8 object streams
 172 named destinations out of 1000 (max. 500000)
 74261 words of extra memory for PDF output out of 74296 (max. 10000000)


exec
/usr/local/bin/zsh -lc 'which latexmk || true; which pdflatex || true; which chktex || true; which lacheck || true' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
/Library/TeX/texbin/latexmk
/Library/TeX/texbin/pdflatex
/Library/TeX/texbin/chktex
/Library/TeX/texbin/lacheck

codex
The existing log shows no fatal errors or undefined references, but it does show several underfull boxes. I’m going to rebuild into a temporary output directory and run `chktex`/`lacheck` so I can separate real LaTeX issues from stale artifacts and style noise.
exec
/usr/local/bin/zsh -lc 'lacheck papers/latex/synthesis.tex || true' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
"papers/latex/synthesis.tex", line 52: possible unwanted space at "{"
"papers/latex/synthesis.tex", line 464: missing `\@' before `.' in "III."
"papers/latex/synthesis.tex", line 543: punctuation mark "!" should be placed after end of math mode
"papers/latex/synthesis.tex", line 638: missing `\@' before `.' in "II."
"papers/latex/synthesis.tex", line 895: missing `\@' before `.' in "API."
"papers/latex/synthesis.tex", line 989: missing `\@' before `.' in "IV."
"papers/latex/synthesis.tex", line 1061: missing `\@' before `.' in "IV."
"papers/latex/synthesis.tex", line 1187: missing `\ ' after "contr."
"papers/latex/synthesis.tex", line 1293: missing `\@' before `.' in "UCQ."
"papers/latex/synthesis.tex", line 1556: missing `\@' before `.' in "RH."

exec
/usr/local/bin/zsh -lc 'rm -rf /tmp/synthesis-tex-review && mkdir -p /tmp/synthesis-tex-review && latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=/tmp/synthesis-tex-review synthesis.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex
exec
/usr/local/bin/zsh -lc 'chktex -q -n 1 -n 3 -n 8 -n 13 -n 24 -n 36 papers/latex/synthesis.tex || true' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
Warning 2 in papers/latex/synthesis.tex line 245: Non-breaking space (`~') should have been used.
six worker papers \cite{Long2026OQ1, Long2026OQ3, Long2026OQ5,  
                 ^
Warning 38 in papers/latex/synthesis.tex line 278: You should not use punctuation in front of quotes.
loose phrasing of ``$\Topos_{\mathrm{cond}}$ is elementary.'' The  
                                                          ^
Warning 38 in papers/latex/synthesis.tex line 280: You should not use punctuation in front of quotes.
elementary,'' and the residual hard problem is the cardinal  
          ^
Warning 12 in papers/latex/synthesis.tex line 403: Interword spacing (`\ ') should perhaps be used.
infrastructure papers come first. \cref{fig:dep} exhibits the  
                                 ^
Warning 40 in papers/latex/synthesis.tex line 543: You should put punctuation outside inner math mode.
$z/(e^z - 1) = \sum_{n \ge 0} B_n z^n / n!$, no LEM, no choice;  
                                         ^
Warning 2 in papers/latex/synthesis.tex line 608: Non-breaking space (`~') should have been used.
\cite{Long2026OQ3} Theorem~5.1]  
^
Warning 2 in papers/latex/synthesis.tex line 614: Non-breaking space (`~') should have been used.
\cite[Section~2]{Long2026OQ3}) implies that the universal coCartesian  
^
Warning 2 in papers/latex/synthesis.tex line 622: Non-breaking space (`~') should have been used.
\begin{theorem}[Half-reduction, \cite{Long2026OQ3} Theorem~6.3]  
                               ^
Warning 2 in papers/latex/synthesis.tex line 703: Non-breaking space (`~') should have been used.
elementary, \cite{Long2026OQ5} Theorem~3.6]\label{thm:cond-strat}  
           ^
Warning 2 in papers/latex/synthesis.tex line 714: Non-breaking space (`~') should have been used.
\cite{Long2026OQ5} Definition~4.1]\label{conj:UCQ}  
^
Warning 12 in papers/latex/synthesis.tex line 722: Interword spacing (`\ ') should perhaps be used.
The conjecture is open. \cite{Long2026OQ5} Proposition~4.4 shows  
                       ^
Warning 2 in papers/latex/synthesis.tex line 722: Non-breaking space (`~') should have been used.
The conjecture is open. \cite{Long2026OQ5} Proposition~4.4 shows  
                       ^
Warning 2 in papers/latex/synthesis.tex line 742: Non-breaking space (`~') should have been used.
\item Liquid/solid generalisation: \cite{Long2026OQ5}  
                                  ^
Warning 2 in papers/latex/synthesis.tex line 751: Non-breaking space (`~') should have been used.
\item HoTT-internal automorphic representations: \cite{Long2026OQ5}  
                                                ^
Warning 2 in papers/latex/synthesis.tex line 768: Non-breaking space (`~') should have been used.
\cite{Long2026OQ5} Theorem~8.1]\label{thm:oq3-oq5-comp}  
^
Warning 2 in papers/latex/synthesis.tex line 1094: Non-breaking space (`~') should have been used.
\cite{Long2026OQ3}) about the parallel-pair fibre.  
^
Warning 38 in papers/latex/synthesis.tex line 1173: You should not use punctuation in front of quotes.
\mathrm{L}_{n-1}$ given by ``forget the $n$th-level structure.''  
                                                             ^
Warning 2 in papers/latex/synthesis.tex line 1330: Non-breaking space (`~') should have been used.
\cite{AltenkirchNeumann2024} --- is not excluded. The no-go is  
^
Warning 38 in papers/latex/synthesis.tex line 1440: You should not use punctuation in front of quotes.
The shift is from ``what is the right formalisation?'' to ``does  
                                                   ^
Warning 38 in papers/latex/synthesis.tex line 1441: You should not use punctuation in front of quotes.
this specific named statement hold?'' This is a strict refinement.  
                                  ^
Warning 2 in papers/latex/synthesis.tex line 1518: Non-breaking space (`~') should have been used.
\cite{RiehlShulman2017,KudasovWeinbergerNeumann2025} implements a  
^
Warning 38 in papers/latex/synthesis.tex line 1582: You should not use punctuation in front of quotes.
these four named conjectures.'' Without the synthesis, the volume  
                            ^

 succeeded in 2215ms:
This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
(./synthesis.tex
LaTeX2e <2025-11-01>
L3 programming layer <2026-01-19>
(/usr/local/texlive/2026/texmf-dist/tex/latex/base/article.cls
Document Class: article 2025/01/22 v1.4n Standard LaTeX document class
(/usr/local/texlive/2026/texmf-dist/tex/latex/base/size12.clo))
(/usr/local/texlive/2026/texmf-dist/tex/latex/base/fontenc.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/lmodern.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsmath.sty
For additional information on amsmath, use the `?' option.
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amstext.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsgen.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsbsy.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsopn.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/amssymb.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/amsfonts.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/amscls/amsthm.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/mathtools/mathtools.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/keyval.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/tools/calc.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/mathtools/mhsetup.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/tikz-cd/tikz-cd.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/frontendlayer/tikz.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/basiclayer/pgf.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/utilities/pgfrcs.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfutil-common.te
x)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfutil-latex.def
) (/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfrcs.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/pgf.revision.tex)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/basiclayer/pgfcore.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/graphicx.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/graphics.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/trig.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-cfg/graphics.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-def/pdftex.def)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/systemlayer/pgfsys.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsys.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfkeys.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfkeyslibraryfil
tered.code.tex))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgf.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsys-pdftex.d
ef
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsys-common-p
df.def)))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsyssoftpath.
code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsysprotocol.
code.tex)) (/usr/local/texlive/2026/texmf-dist/tex/latex/xcolor/xcolor.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-cfg/color.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/mathcolor.ltx))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcore.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmath.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathutil.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathparser.code.tex
)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.code.
tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.basic
.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.trigo
nometric.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.rando
m.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.compa
rison.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.base.
code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.round
.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.misc.
code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.integ
erarithmetics.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathcalc.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfloat.code.tex)
) (/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfint.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorepoints.co
de.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorepathconst
ruct.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorepathusage
.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorescopes.co
de.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoregraphicst
ate.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoretransform
ations.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorequick.cod
e.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoreobjects.c
ode.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorepathproce
ssing.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorearrows.co
de.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoreshade.cod
e.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoreimage.cod
e.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoreexternal.
code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorelayers.co
de.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoretranspare
ncy.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorepatterns.
code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorerdf.code.
tex)))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/modules/pgfmoduleshapes.cod
e.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/modules/pgfmoduleplot.code.
tex)
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/compatibility/pgfcomp-version
-0-65.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/compatibility/pgfcomp-version
-1-18.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/utilities/pgffor.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/utilities/pgfkeys.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfkeys.code.tex)
) (/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/math/pgfmath.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmath.code.tex))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgffor.code.tex))

(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/tikz.cod
e.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/libraries/pgflibraryplothan
dlers.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/modules/pgfmodulematrix.cod
e.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibrarytopaths.code.tex)))
(/usr/local/texlive/2026/texmf-dist/tex/generic/tikz-cd/tikzlibrarycd.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibrarymatrix.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibraryquotes.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/libraries/pgflibraryarrows.
meta.code.tex)))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibrarypositioning.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibraryshapes.geometric.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/libraries/shapes/pgflibrary
shapes.geometric.code.tex))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibraryfit.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibrarybackgrounds.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibrarycalc.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/latex/booktabs/booktabs.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/tools/array.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/tools/longtable.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/listings/listings.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/listings/lstpatch.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/listings/lstmisc.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/listings/listings.cfg))
==> First Aid for listings.sty no longer applied!
    Expected:
        2024/09/23 1.10c (Carsten Heinz)
    but found:
        2025/11/14 1.11b (Carsten Heinz)
    so I'm assuming it got fixed.
(/usr/local/texlive/2026/texmf-dist/tex/latex/geometry/geometry.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/iftex/ifvtex.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/iftex/iftex.sty)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/microtype.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/etoolbox/etoolbox.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/microtype-pdftex.def)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/microtype.cfg))
(/usr/local/texlive/2026/texmf-dist/tex/latex/xurl/xurl.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/url/url.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/hyperref.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/kvsetkeys/kvsetkeys.sty)
(/usr/local/texlive/2026/texmf-dist/tex/generic/kvdefinekeys/kvdefinekeys.sty)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pdfescape/pdfescape.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/ltxcmds/ltxcmds.sty)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pdftexcmds/pdftexcmds.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/infwarerr/infwarerr.sty)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/hycolor/hycolor.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/nameref.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/refcount/refcount.sty)
(/usr/local/texlive/2026/texmf-dist/tex/generic/gettitlestring/gettitlestring.s
ty (/usr/local/texlive/2026/texmf-dist/tex/latex/kvoptions/kvoptions.sty)))
(/usr/local/texlive/2026/texmf-dist/tex/generic/stringenc/stringenc.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/pd1enc.def)
(/usr/local/texlive/2026/texmf-dist/tex/generic/intcalc/intcalc.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/puenc.def)
(/usr/local/texlive/2026/texmf-dist/tex/generic/bitset/bitset.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/bigintcalc/bigintcalc.sty)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/hpdftex.def
(/usr/local/texlive/2026/texmf-dist/tex/latex/rerunfilecheck/rerunfilecheck.sty

(/usr/local/texlive/2026/texmf-dist/tex/generic/uniquecounter/uniquecounter.sty
))) (/usr/local/texlive/2026/texmf-dist/tex/latex/cleveref/cleveref.sty)
==> First Aid for cleveref.sty applied!
(/usr/local/texlive/2026/texmf-dist/tex/latex/enumitem/enumitem.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/t1lmr.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/l3backend/l3backend-pdftex.def)
(/private/tmp/synthesis-tex-review/synthesis.aux)
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-cmr.cfg)
(./synthesis.out) (./synthesis.out)
(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/ot1lmr.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/omllmm.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/omslmsy.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/omxlmex.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-msa.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-msb.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/t1lmtt.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/t1lmss.fd) [1{/usr/local/texli
ve/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}{/usr/local/texlive/2026/t
exmf-dist/fonts/enc/dvips/lm/lm-ec.enc}{/usr/local/texlive/2026/texmf-dist/font
s/enc/dvips/lm/lm-mathsy.enc}{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvip
s/lm/lm-mathit.enc}{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/lm/lm-rm
.enc}] (./synthesis.toc [2]) [3]

LaTeX Warning: Citation `Vol3LeanVerdicts' on page 4 undefined on input line 20
6.

(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/ts1lmr.fd)

LaTeX Warning: Citation `Long2026OQ1' on page 4 undefined on input line 246.


LaTeX Warning: Citation `Long2026OQ3' on page 4 undefined on input line 246.


LaTeX Warning: Citation `Long2026OQ5' on page 4 undefined on input line 246.


LaTeX Warning: Citation `Long2026MathlibCache' on page 4 undefined on input lin
e 246.


LaTeX Warning: Citation `Long2026CauchyReals' on page 4 undefined on input line
 246.


LaTeX Warning: Citation `Long2026Comparison' on page 4 undefined on input line 
246.


LaTeX Warning: Reference `sec:dependency' on page 4 undefined on input line 251
.


LaTeX Warning: Reference `sec:themes' on page 4 undefined on input line 256.

[4{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/lm/lm-ts1.enc}]

LaTeX Warning: Reference `sec:unified-framework' on page 5 undefined on input l
ine 263.


LaTeX Warning: Reference `sec:volume-v' on page 5 undefined on input line 268.


LaTeX Warning: Reference `sec:risk' on page 5 undefined on input line 270.

(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/ot1lmss.fd)

LaTeX Warning: Reference `sec:dependency' on page 5 undefined on input line 291
.


LaTeX Warning: Citation `Vol3LeanVerdicts' on page 5 undefined on input line 29
7.


LaTeX Warning: Reference `tab:vol3-verdict' on page 1 undefined on input line 2
98.


LaTeX Warning: Citation `Vol3LeanVerdicts' on page 5 undefined on input line 33
0.


LaTeX Warning: Citation `Vol3LeanVerdicts' on page 5 undefined on input line 33
0.


LaTeX Warning: Citation `OQ1Verdict' on page 5 undefined on input line 330.


LaTeX Warning: Citation `OQ5Verdict' on page 5 undefined on input line 330.


LaTeX Warning: Citation `Vol3LeanVerdicts' on page 5 undefined on input line 33
0.


LaTeX Warning: Citation `Vol3LeanVerdicts' on page 5 undefined on input line 33
0.


LaTeX Warning: Citation `OQ1Verdict' on page 5 undefined on input line 330.


LaTeX Warning: Citation `OQ5Verdict' on page 5 undefined on input line 330.

[5]

LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 383.

[6]

LaTeX Warning: Reference `fig:dep' on page 1 undefined on input line 403.


LaTeX Warning: Reference `thm:half-reduction-fwd' on page 1 undefined on input 
line 479.

[7]

LaTeX Warning: Reference `sec:part-i' on page 8 undefined on input line 513.


LaTeX Warning: Reference `sec:part-vi' on page 8 undefined on input line 513.


LaTeX Warning: Citation `Long2026OQ1' on page 8 undefined on input line 519.

[8]

LaTeX Warning: Citation `Vol3OQ1' on page 9 undefined on input line 586.


LaTeX Warning: Citation `Long2026OQ3' on page 9 undefined on input line 604.


LaTeX Warning: Citation `Long2026OQ3' on page 9 undefined on input line 608.


LaTeX Warning: Citation `GWB2024' on page 9 undefined on input line 613.


LaTeX Warning: Citation `Long2026OQ3' on page 9 undefined on input line 614.

[9{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/lm/lm-mathex.enc}]

LaTeX Warning: Citation `Long2026OQ3' on page 10 undefined on input line 622.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 638.


LaTeX Warning: Citation `AltenkirchNeumann2024' on page 10 undefined on input l
ine 648.


LaTeX Warning: Reference `thm:half-reduction-fwd' on page 1 undefined on input 
line 658.


LaTeX Warning: Reference `sec:themes' on page 10 undefined on input line 665.

[10]

LaTeX Warning: Citation `Long2026OQ5' on page 11 undefined on input line 697.


LaTeX Warning: Citation `Long2026OQ5' on page 11 undefined on input line 703.


LaTeX Warning: Citation `Long2026OQ5' on page 11 undefined on input line 714.


LaTeX Warning: Reference `thm:cond-strat' on page 1 undefined on input line 719
.


LaTeX Warning: Citation `Long2026OQ5' on page 11 undefined on input line 722.

(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/ueuf.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-euf.cfg)

LaTeX Warning: Citation `Long2026OQ5' on page 11 undefined on input line 742.


LaTeX Warning: Citation `Long2026OQ5' on page 11 undefined on input line 748.

[11]

LaTeX Warning: Citation `Long2026OQ5' on page 12 undefined on input line 751.


LaTeX Warning: Citation `Long2026OQ5' on page 12 undefined on input line 768.


LaTeX Warning: Reference `thm:half-reduction-fwd' on page 1 undefined on input 
line 771.


LaTeX Warning: Citation `Long2026MathlibCache' on page 12 undefined on input li
ne 781.


LaTeX Warning: Citation `OQ1Verdict' on page 12 undefined on input line 806.


LaTeX Warning: Citation `OQ5Verdict' on page 12 undefined on input line 806.

[12]

LaTeX Warning: Reference `sec:themes' on page 1 undefined on input line 822.


LaTeX Warning: Citation `Long2026CauchyReals' on page 13 undefined on input lin
e 837.

[13]

LaTeX Warning: Citation `Long2026Comparison' on page 14 undefined on input line
 893.

[14]

LaTeX Warning: Citation `Long2026Comparison' on page 15 undefined on input line
 966.

[15]

LaTeX Warning: Reference `tab:verdict-arc' on page 1 undefined on input line 10
45.


Underfull \hbox (badness 1005) in paragraph at lines 1071--1080
\T1/lmr/m/n/12 (+20) the-o-rems ([][]\T1/lmtt/m/n/12 cache_works[]\T1/lmr/m/n/1
2 (+20) , [][]\T1/lmtt/m/n/12 polynomial_identities_transfer[]\T1/lmr/m/n/12 (+
20) , [][]\T1/lmtt/m/n/12 field_axioms_transfer[]\T1/lmr/m/n/12 (+20) ,
[16]

LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 1084.


LaTeX Warning: Citation `Long2026OQ3' on page 17 undefined on input line 1094.

[17]

LaTeX Warning: Citation `Long2026OQ3' on page 18 undefined on input line 1137.


LaTeX Warning: Reference `thm:half-reduction-fwd' on page 1 undefined on input 
line 1157.


LaTeX Warning: Reference `fig:sheaf' on page 1 undefined on input line 1174.


LaTeX Warning: Reference `sec:themes' on page 1 undefined on input line 1209.

[18]

LaTeX Warning: Reference `tab:vol-v' on page 1 undefined on input line 1237.


LaTeX Warning: Reference `thm:half-reduction-fwd' on page 1 undefined on input 
line 1247.


LaTeX Warning: Reference `conj:UCQ' on page 1 undefined on input line 1251.


Underfull \hbox (badness 1137) in paragraph at lines 1256--1257
[]|\T1/lmr/m/n/10.95 (+20) A con-struc-tive Henkin model,

Underfull \hbox (badness 10000) in paragraph at lines 1258--1259
[]|\T1/lmr/m/n/10.95 (+20) Merged CauchyRe-als

Underfull \hbox (badness 10000) in paragraph at lines 1260--1261
[]|\T1/lmr/m/n/10.95 (+20) A merged PR in the

Underfull \hbox (badness 3930) in paragraph at lines 1260--1261
\T1/lmtt/m/n/10.95 agda/cubical \T1/lmr/m/n/10.95 (+20) repos-i-tory con-

Underfull \hbox (badness 4660) in paragraph at lines 1266--1267
[]|\T1/lmss/m/n/10.95 (+20) rzk \T1/lmr/m/n/10.95 (+20) machine-check of

Underfull \hbox (badness 1062) in paragraph at lines 1272--1274
[]|\T1/lmr/m/n/10.95 (+20) OQ2 picked up via Part V's
[19] [20]

LaTeX Warning: Citation `RasekhZhu2026' on page 21 undefined on input line 1294
.


LaTeX Warning: Reference `thm:half-reduction-fwd' on page 1 undefined on input 
line 1300.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 1327.


LaTeX Warning: Citation `AltenkirchNeumann2024' on page 21 undefined on input l
ine 1330.

[21]

LaTeX Warning: Reference `sec:unified-framework' on page 1 undefined on input l
ine 1380.


LaTeX Warning: Reference `sec:themes' on page 1 undefined on input line 1385.

[22]

LaTeX Warning: Reference `sec:themes' on page 1 undefined on input line 1461.


LaTeX Warning: Reference `sec:unified-framework' on page 1 undefined on input l
ine 1463.

[23]

LaTeX Warning: Citation `Castelvecchi2021' on page 24 undefined on input line 1
491.


LaTeX Warning: Citation `Avigad2024Polynomial' on page 24 undefined on input li
ne 1493.


LaTeX Warning: Citation `RiehlShulman2017' on page 24 undefined on input line 1
518.


LaTeX Warning: Citation `KudasovWeinbergerNeumann2025' on page 24 undefined on 
input line 1518.

[24]

LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 1557.


LaTeX Warning: Reference `sec:risk' on page 1 undefined on input line 1568.


LaTeX Warning: Reference `sec:unified-framework' on page 1 undefined on input l
ine 1569.

[25]

LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 1617.


LaTeX Warning: Reference `thm:half-reduction-fwd' on page 1 undefined on input 
line 1618.

[26] [27]
Underfull \hbox (badness 1838) in paragraph at lines 1722--1724
[]\T1/lmr/m/n/12 (+20) T. Al-tenkirch, J. Neu-mann, \T1/lmr/m/it/12 (+20) Syn-t
hetic 1-Categories in Di-rected Type The-ory\T1/lmr/m/n/12 (+20) ,
[28] (/private/tmp/synthesis-tex-review/synthesis.aux)

LaTeX Warning: There were undefined references.


LaTeX Warning: Label(s) may have changed. Rerun to get cross-references right.

 )
(see the transcript file for additional information)</usr/local/texlive/2026/te
xmf-dist/fonts/type1/public/amsfonts/euler/eufm10.pfb></usr/local/texlive/2026/
texmf-dist/fonts/type1/public/lm/lmbx10.pfb></usr/local/texlive/2026/texmf-dist
/fonts/type1/public/lm/lmbx12.pfb></usr/local/texlive/2026/texmf-dist/fonts/typ
e1/public/lm/lmbx8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/l
m/lmbxi10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/lm/lmex10.
pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/lm/lmmi10.pfb></usr/
local/texlive/2026/texmf-dist/fonts/type1/public/lm/lmmi12.pfb></usr/local/texl
ive/2026/texmf-dist/fonts/type1/public/lm/lmmi6.pfb></usr/local/texlive/2026/te
xmf-dist/fonts/type1/public/lm/lmmi8.pfb></usr/local/texlive/2026/texmf-dist/fo
nts/type1/public/lm/lmr10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/p
ublic/lm/lmr12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/lm/lm
r17.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/lm/lmr8.pfb></us
r/local/texlive/2026/texmf-dist/fonts/type1/public/lm/lmri10.pfb></usr/local/te
xlive/2026/texmf-dist/fonts/type1/public/lm/lmri12.pfb></usr/local/texlive/2026
/texmf-dist/fonts/type1/public/lm/lmss10.pfb></usr/local/texlive/2026/texmf-dis
t/fonts/type1/public/lm/lmss12.pfb></usr/local/texlive/2026/texmf-dist/fonts/ty
pe1/public/lm/lmss8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/
lm/lmssbx10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/lm/lmsy1
0.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/lm/lmsy8.pfb></usr
/local/texlive/2026/texmf-dist/fonts/type1/public/lm/lmtt10.pfb></usr/local/tex
live/2026/texmf-dist/fonts/type1/public/lm/lmtt12.pfb></usr/local/texlive/2026/
texmf-dist/fonts/type1/public/lm/lmtti10.pfb></usr/local/texlive/2026/texmf-dis
t/fonts/type1/public/amsfonts/symbols/msbm10.pfb>
Output written on /private/tmp/synthesis-tex-review/synthesis.pdf (28 pages, 55
0134 bytes).
Transcript written on /private/tmp/synthesis-tex-review/synthesis.log.
Latexmk: Getting log file '/private/tmp/synthesis-tex-review/synthesis.log'
Latexmk: Examining '/private/tmp/synthesis-tex-review/synthesis.fls'
Latexmk: Examining '/private/tmp/synthesis-tex-review/synthesis.log'
Latexmk: References changed.
Latexmk: Log file says output to '/private/tmp/synthesis-tex-review/synthesis.pdf'
Latexmk: Log file says output to '/private/tmp/synthesis-tex-review/synthesis.pdf'
Latexmk: applying rule 'pdflatex'...
Rule 'pdflatex':  Reasons for rerun
Changed files or newly in use/created:
  /private/tmp/synthesis-tex-review/synthesis.aux
  /private/tmp/synthesis-tex-review/synthesis.out

------------
Run number 2 of rule 'pdflatex'
------------
------------
Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/synthesis-tex-review"  "synthesis.tex"'
------------
This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
(./synthesis.tex
LaTeX2e <2025-11-01>
L3 programming layer <2026-01-19>
(/usr/local/texlive/2026/texmf-dist/tex/latex/base/article.cls
Document Class: article 2025/01/22 v1.4n Standard LaTeX document class
(/usr/local/texlive/2026/texmf-dist/tex/latex/base/size12.clo))
(/usr/local/texlive/2026/texmf-dist/tex/latex/base/fontenc.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/lmodern.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsmath.sty
For additional information on amsmath, use the `?' option.
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amstext.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsgen.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsbsy.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsopn.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/amssymb.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/amsfonts.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/amscls/amsthm.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/mathtools/mathtools.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/keyval.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/tools/calc.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/mathtools/mhsetup.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/tikz-cd/tikz-cd.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/frontendlayer/tikz.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/basiclayer/pgf.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/utilities/pgfrcs.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfutil-common.te
x)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfutil-latex.def
) (/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfrcs.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/pgf.revision.tex)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/basiclayer/pgfcore.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/graphicx.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/graphics.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/trig.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-cfg/graphics.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-def/pdftex.def)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/systemlayer/pgfsys.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsys.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfkeys.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfkeyslibraryfil
tered.code.tex))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgf.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsys-pdftex.d
ef
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsys-common-p
df.def)))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsyssoftpath.
code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsysprotocol.
code.tex)) (/usr/local/texlive/2026/texmf-dist/tex/latex/xcolor/xcolor.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-cfg/color.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/mathcolor.ltx))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcore.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmath.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathutil.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathparser.code.tex
)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.code.
tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.basic
.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.trigo
nometric.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.rando
m.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.compa
rison.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.base.
code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.round
.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.misc.
code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.integ
erarithmetics.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathcalc.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfloat.code.tex)
) (/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfint.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorepoints.co
de.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorepathconst
ruct.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorepathusage
.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorescopes.co
de.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoregraphicst
ate.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoretransform
ations.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorequick.cod
e.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoreobjects.c
ode.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorepathproce
ssing.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorearrows.co
de.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoreshade.cod
e.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoreimage.cod
e.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoreexternal.
code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorelayers.co
de.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoretranspare
ncy.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorepatterns.
code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorerdf.code.
tex)))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/modules/pgfmoduleshapes.cod
e.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/modules/pgfmoduleplot.code.
tex)
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/compatibility/pgfcomp-version
-0-65.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/compatibility/pgfcomp-version
-1-18.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/utilities/pgffor.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/utilities/pgfkeys.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfkeys.code.tex)
) (/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/math/pgfmath.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmath.code.tex))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgffor.code.tex))

(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/tikz.cod
e.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/libraries/pgflibraryplothan
dlers.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/modules/pgfmodulematrix.cod
e.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibrarytopaths.code.tex)))
(/usr/local/texlive/2026/texmf-dist/tex/generic/tikz-cd/tikzlibrarycd.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibrarymatrix.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibraryquotes.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/libraries/pgflibraryarrows.
meta.code.tex)))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibrarypositioning.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibraryshapes.geometric.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/libraries/shapes/pgflibrary
shapes.geometric.code.tex))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibraryfit.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibrarybackgrounds.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibrarycalc.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/latex/booktabs/booktabs.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/tools/array.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/tools/longtable.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/listings/listings.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/listings/lstpatch.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/listings/lstmisc.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/listings/listings.cfg))
==> First Aid for listings.sty no longer applied!
    Expected:
        2024/09/23 1.10c (Carsten Heinz)
    but found:
        2025/11/14 1.11b (Carsten Heinz)
    so I'm assuming it got fixed.
(/usr/local/texlive/2026/texmf-dist/tex/latex/geometry/geometry.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/iftex/ifvtex.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/iftex/iftex.sty)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/microtype.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/etoolbox/etoolbox.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/microtype-pdftex.def)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/microtype.cfg))
(/usr/local/texlive/2026/texmf-dist/tex/latex/xurl/xurl.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/url/url.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/hyperref.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/kvsetkeys/kvsetkeys.sty)
(/usr/local/texlive/2026/texmf-dist/tex/generic/kvdefinekeys/kvdefinekeys.sty)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pdfescape/pdfescape.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/ltxcmds/ltxcmds.sty)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pdftexcmds/pdftexcmds.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/infwarerr/infwarerr.sty)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/hycolor/hycolor.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/nameref.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/refcount/refcount.sty)
(/usr/local/texlive/2026/texmf-dist/tex/generic/gettitlestring/gettitlestring.s
ty (/usr/local/texlive/2026/texmf-dist/tex/latex/kvoptions/kvoptions.sty)))
(/usr/local/texlive/2026/texmf-dist/tex/generic/stringenc/stringenc.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/pd1enc.def)
(/usr/local/texlive/2026/texmf-dist/tex/generic/intcalc/intcalc.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/puenc.def)
(/usr/local/texlive/2026/texmf-dist/tex/generic/bitset/bitset.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/bigintcalc/bigintcalc.sty)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/hpdftex.def
(/usr/local/texlive/2026/texmf-dist/tex/latex/rerunfilecheck/rerunfilecheck.sty

(/usr/local/texlive/2026/texmf-dist/tex/generic/uniquecounter/uniquecounter.sty
))) (/usr/local/texlive/2026/texmf-dist/tex/latex/cleveref/cleveref.sty)
==> First Aid for cleveref.sty applied!
(/usr/local/texlive/2026/texmf-dist/tex/latex/enumitem/enumitem.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/t1lmr.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/l3backend/l3backend-pdftex.def)
(/private/tmp/synthesis-tex-review/synthesis.aux)
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-cmr.cfg)
(/private/tmp/synthesis-tex-review/synthesis.out)
(/private/tmp/synthesis-tex-review/synthesis.out)
(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/ot1lmr.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/omllmm.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/omslmsy.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/omxlmex.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-msa.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-msb.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/t1lmtt.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/t1lmss.fd) [1{/usr/local/texli
ve/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}{/usr/local/texlive/2026/t
exmf-dist/fonts/enc/dvips/lm/lm-ec.enc}{/usr/local/texlive/2026/texmf-dist/font
s/enc/dvips/lm/lm-mathsy.enc}{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvip
s/lm/lm-mathit.enc}{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/lm/lm-rm
.enc}] (/private/tmp/synthesis-tex-review/synthesis.toc [2]) [3]
(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/ts1lmr.fd) [4{/usr/local/texli
ve/2026/texmf-dist/fonts/enc/dvips/lm/lm-ts1.enc}]
(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/ot1lmss.fd) [5] [6] [7]
[8] [9{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/lm/lm-mathex.enc}]
[10] (/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/ueuf.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-euf.cfg) [11]
[12] [13] [14] [15]
Underfull \hbox (badness 1005) in paragraph at lines 1071--1080
\T1/lmr/m/n/12 (+20) the-o-rems ([][]\T1/lmtt/m/n/12 cache_works[]\T1/lmr/m/n/1
2 (+20) , [][]\T1/lmtt/m/n/12 polynomial_identities_transfer[]\T1/lmr/m/n/12 (+
20) , [][]\T1/lmtt/m/n/12 field_axioms_transfer[]\T1/lmr/m/n/12 (+20) ,
[16] [17] [18]
Underfull \hbox (badness 1137) in paragraph at lines 1256--1257
[]|\T1/lmr/m/n/10.95 (+20) A con-struc-tive Henkin model,

Underfull \hbox (badness 10000) in paragraph at lines 1258--1259
[]|\T1/lmr/m/n/10.95 (+20) Merged CauchyRe-als

Underfull \hbox (badness 10000) in paragraph at lines 1260--1261
[]|\T1/lmr/m/n/10.95 (+20) A merged PR in the

Underfull \hbox (badness 3930) in paragraph at lines 1260--1261
\T1/lmtt/m/n/10.95 agda/cubical \T1/lmr/m/n/10.95 (+20) repos-i-tory con-

Underfull \hbox (badness 4660) in paragraph at lines 1266--1267
[]|\T1/lmss/m/n/10.95 (+20) rzk \T1/lmr/m/n/10.95 (+20) machine-check of

Underfull \hbox (badness 1062) in paragraph at lines 1272--1274
[]|\T1/lmr/m/n/10.95 (+20) OQ2 picked up via Part V's
[19] [20] [21] [22] [23] [24] [25] [26] [27]
Underfull \hbox (badness 1838) in paragraph at lines 1722--1724
[]\T1/lmr/m/n/12 (+20) T. Al-tenkirch, J. Neu-mann, \T1/lmr/m/it/12 (+20) Syn-t
hetic 1-Categories in Di-rected Type The-ory\T1/lmr/m/n/12 (+20) ,
[28] (/private/tmp/synthesis-tex-review/synthesis.aux) )
(see the transcript file for additional information)</usr/local/texlive/2026/te
xmf-dist/fonts/type1/public/amsfonts/euler/eufm10.pfb></usr/local/texlive/2026/
texmf-dist/fonts/type1/public/lm/lmbx10.pfb></usr/local/texlive/2026/texmf-dist
/fonts/type1/public/lm/lmbx12.pfb></usr/local/texlive/2026/texmf-dist/fonts/typ
e1/public/lm/lmbx8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/l
m/lmbxi10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/lm/lmex10.
pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/lm/lmmi10.pfb></usr/
local/texlive/2026/texmf-dist/fonts/type1/public/lm/lmmi12.pfb></usr/local/texl
ive/2026/texmf-dist/fonts/type1/public/lm/lmmi6.pfb></usr/local/texlive/2026/te
xmf-dist/fonts/type1/public/lm/lmmi8.pfb></usr/local/texlive/2026/texmf-dist/fo
nts/type1/public/lm/lmr10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/p
ublic/lm/lmr12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/lm/lm
r17.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/lm/lmr8.pfb></us
r/local/texlive/2026/texmf-dist/fonts/type1/public/lm/lmri10.pfb></usr/local/te
xlive/2026/texmf-dist/fonts/type1/public/lm/lmri12.pfb></usr/local/texlive/2026
/texmf-dist/fonts/type1/public/lm/lmss10.pfb></usr/local/texlive/2026/texmf-dis
t/fonts/type1/public/lm/lmss12.pfb></usr/local/texlive/2026/texmf-dist/fonts/ty
pe1/public/lm/lmss8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/
lm/lmssbx10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/lm/lmsy1
0.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/lm/lmsy8.pfb></usr
/local/texlive/2026/texmf-dist/fonts/type1/public/lm/lmtt10.pfb></usr/local/tex
live/2026/texmf-dist/fonts/type1/public/lm/lmtt12.pfb></usr/local/texlive/2026/
texmf-dist/fonts/type1/public/lm/lmtti10.pfb></usr/local/texlive/2026/texmf-dis
t/fonts/type1/public/amsfonts/symbols/msbm10.pfb>
Output written on /private/tmp/synthesis-tex-review/synthesis.pdf (28 pages, 55
2526 bytes).
Transcript written on /private/tmp/synthesis-tex-review/synthesis.log.
Latexmk: Getting log file '/private/tmp/synthesis-tex-review/synthesis.log'
Latexmk: Examining '/private/tmp/synthesis-tex-review/synthesis.fls'
Latexmk: Examining '/private/tmp/synthesis-tex-review/synthesis.log'
Latexmk: Log file says output to '/private/tmp/synthesis-tex-review/synthesis.pdf'
Latexmk: Log file says output to '/private/tmp/synthesis-tex-review/synthesis.pdf'
Latexmk: applying rule 'pdflatex'...
Rule 'pdflatex':  Reasons for rerun
Changed files or newly in use/created:
  /private/tmp/synthesis-tex-review/synthesis.toc

------------
Run number 3 of rule 'pdflatex'
------------
------------
Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/synthesis-tex-review"  "synthesis.tex"'
------------
This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
(./synthesis.tex
LaTeX2e <2025-11-01>
L3 programming layer <2026-01-19>
(/usr/local/texlive/2026/texmf-dist/tex/latex/base/article.cls
Document Class: article 2025/01/22 v1.4n Standard LaTeX document class
(/usr/local/texlive/2026/texmf-dist/tex/latex/base/size12.clo))
(/usr/local/texlive/2026/texmf-dist/tex/latex/base/fontenc.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/lmodern.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsmath.sty
For additional information on amsmath, use the `?' option.
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amstext.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsgen.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsbsy.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsopn.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/amssymb.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/amsfonts.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/amscls/amsthm.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/mathtools/mathtools.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/keyval.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/tools/calc.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/mathtools/mhsetup.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/tikz-cd/tikz-cd.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/frontendlayer/tikz.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/basiclayer/pgf.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/utilities/pgfrcs.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfutil-common.te
x)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfutil-latex.def
) (/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfrcs.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/pgf.revision.tex)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/basiclayer/pgfcore.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/graphicx.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/graphics.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/trig.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-cfg/graphics.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-def/pdftex.def)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/systemlayer/pgfsys.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsys.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfkeys.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfkeyslibraryfil
tered.code.tex))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgf.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsys-pdftex.d
ef
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsys-common-p
df.def)))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsyssoftpath.
code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsysprotocol.
code.tex)) (/usr/local/texlive/2026/texmf-dist/tex/latex/xcolor/xcolor.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-cfg/color.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/mathcolor.ltx))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcore.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmath.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathutil.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathparser.code.tex
)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.code.
tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.basic
.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.trigo
nometric.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.rando
m.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.compa
rison.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.base.
code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.round
.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.misc.
code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.integ
erarithmetics.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathcalc.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfloat.code.tex)
) (/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfint.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorepoints.co
de.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorepathconst
ruct.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorepathusage
.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorescopes.co
de.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoregraphicst
ate.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoretransform
ations.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorequick.cod
e.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoreobjects.c
ode.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorepathproce
ssing.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorearrows.co
de.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoreshade.cod
e.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoreimage.cod
e.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoreexternal.
code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorelayers.co
de.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoretranspare
ncy.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorepatterns.
code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorerdf.code.
tex)))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/modules/pgfmoduleshapes.cod
e.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/modules/pgfmoduleplot.code.
tex)
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/compatibility/pgfcomp-version
-0-65.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/compatibility/pgfcomp-version
-1-18.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/utilities/pgffor.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/utilities/pgfkeys.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfkeys.code.tex)
) (/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/math/pgfmath.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmath.code.tex))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgffor.code.tex))

(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/tikz.cod
e.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/libraries/pgflibraryplothan
dlers.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/modules/pgfmodulematrix.cod
e.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibrarytopaths.code.tex)))
(/usr/local/texlive/2026/texmf-dist/tex/generic/tikz-cd/tikzlibrarycd.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibrarymatrix.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibraryquotes.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/libraries/pgflibraryarrows.
meta.code.tex)))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibrarypositioning.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibraryshapes.geometric.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/libraries/shapes/pgflibrary
shapes.geometric.code.tex))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibraryfit.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibrarybackgrounds.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibrarycalc.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/latex/booktabs/booktabs.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/tools/array.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/tools/longtable.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/listings/listings.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/listings/lstpatch.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/listings/lstmisc.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/listings/listings.cfg))
==> First Aid for listings.sty no longer applied!
    Expected:
        2024/09/23 1.10c (Carsten Heinz)
    but found:
        2025/11/14 1.11b (Carsten Heinz)
    so I'm assuming it got fixed.
(/usr/local/texlive/2026/texmf-dist/tex/latex/geometry/geometry.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/iftex/ifvtex.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/iftex/iftex.sty)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/microtype.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/etoolbox/etoolbox.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/microtype-pdftex.def)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/microtype.cfg))
(/usr/local/texlive/2026/texmf-dist/tex/latex/xurl/xurl.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/url/url.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/hyperref.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/kvsetkeys/kvsetkeys.sty)
(/usr/local/texlive/2026/texmf-dist/tex/generic/kvdefinekeys/kvdefinekeys.sty)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pdfescape/pdfescape.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/ltxcmds/ltxcmds.sty)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pdftexcmds/pdftexcmds.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/infwarerr/infwarerr.sty)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/hycolor/hycolor.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/nameref.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/refcount/refcount.sty)
(/usr/local/texlive/2026/texmf-dist/tex/generic/gettitlestring/gettitlestring.s
ty (/usr/local/texlive/2026/texmf-dist/tex/latex/kvoptions/kvoptions.sty)))
(/usr/local/texlive/2026/texmf-dist/tex/generic/stringenc/stringenc.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/pd1enc.def)
(/usr/local/texlive/2026/texmf-dist/tex/generic/intcalc/intcalc.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/puenc.def)
(/usr/local/texlive/2026/texmf-dist/tex/generic/bitset/bitset.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/bigintcalc/bigintcalc.sty)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/hpdftex.def
(/usr/local/texlive/2026/texmf-dist/tex/latex/rerunfilecheck/rerunfilecheck.sty

(/usr/local/texlive/2026/texmf-dist/tex/generic/uniquecounter/uniquecounter.sty
))) (/usr/local/texlive/2026/texmf-dist/tex/latex/cleveref/cleveref.sty)
==> First Aid for cleveref.sty applied!
(/usr/local/texlive/2026/texmf-dist/tex/latex/enumitem/enumitem.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/t1lmr.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/l3backend/l3backend-pdftex.def)
(/private/tmp/synthesis-tex-review/synthesis.aux)
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-cmr.cfg)
(/private/tmp/synthesis-tex-review/synthesis.out)
(/private/tmp/synthesis-tex-review/synthesis.out)
(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/ot1lmr.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/omllmm.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/omslmsy.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/omxlmex.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-msa.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-msb.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/t1lmtt.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/t1lmss.fd) [1{/usr/local/texli
ve/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}{/usr/local/texlive/2026/t
exmf-dist/fonts/enc/dvips/lm/lm-ec.enc}{/usr/local/texlive/2026/texmf-dist/font
s/enc/dvips/lm/lm-mathsy.enc}{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvip
s/lm/lm-mathit.enc}{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/lm/lm-rm
.enc}] (/private/tmp/synthesis-tex-review/synthesis.toc [2]) [3]
(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/ts1lmr.fd) [4{/usr/local/texli
ve/2026/texmf-dist/fonts/enc/dvips/lm/lm-ts1.enc}]
(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/ot1lmss.fd) [5] [6] [7]
[8] [9{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/lm/lm-mathex.enc}]
[10] (/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/ueuf.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-euf.cfg) [11]
[12] [13] [14] [15]
Underfull \hbox (badness 1005) in paragraph at lines 1071--1080
\T1/lmr/m/n/12 (+20) the-o-rems ([][]\T1/lmtt/m/n/12 cache_works[]\T1/lmr/m/n/1
2 (+20) , [][]\T1/lmtt/m/n/12 polynomial_identities_transfer[]\T1/lmr/m/n/12 (+
20) , [][]\T1/lmtt/m/n/12 field_axioms_transfer[]\T1/lmr/m/n/12 (+20) ,
[16] [17] [18]
Underfull \hbox (badness 1137) in paragraph at lines 1256--1257
[]|\T1/lmr/m/n/10.95 (+20) A con-struc-tive Henkin model,

Underfull \hbox (badness 10000) in paragraph at lines 1258--1259
[]|\T1/lmr/m/n/10.95 (+20) Merged CauchyRe-als

Underfull \hbox (badness 10000) in paragraph at lines 1260--1261
[]|\T1/lmr/m/n/10.95 (+20) A merged PR in the

Underfull \hbox (badness 3930) in paragraph at lines 1260--1261
\T1/lmtt/m/n/10.95 agda/cubical \T1/lmr/m/n/10.95 (+20) repos-i-tory con-

Underfull \hbox (badness 4660) in paragraph at lines 1266--1267
[]|\T1/lmss/m/n/10.95 (+20) rzk \T1/lmr/m/n/10.95 (+20) machine-check of

Underfull \hbox (badness 1062) in paragraph at lines 1272--1274
[]|\T1/lmr/m/n/10.95 (+20) OQ2 picked up via Part V's
[19] [20] [21] [22] [23] [24] [25] [26] [27]
Underfull \hbox (badness 1838) in paragraph at lines 1722--1724
[]\T1/lmr/m/n/12 (+20) T. Al-tenkirch, J. Neu-mann, \T1/lmr/m/it/12 (+20) Syn-t
hetic 1-Categories in Di-rected Type The-ory\T1/lmr/m/n/12 (+20) ,
[28] (/private/tmp/synthesis-tex-review/synthesis.aux) )
(see the transcript file for additional information)</usr/local/texlive/2026/te
xmf-dist/fonts/type1/public/amsfonts/euler/eufm10.pfb></usr/local/texlive/2026/
texmf-dist/fonts/type1/public/lm/lmbx10.pfb></usr/local/texlive/2026/texmf-dist
/fonts/type1/public/lm/lmbx12.pfb></usr/local/texlive/2026/texmf-dist/fonts/typ
e1/public/lm/lmbx8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/l
m/lmbxi10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/lm/lmex10.
pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/lm/lmmi10.pfb></usr/
local/texlive/2026/texmf-dist/fonts/type1/public/lm/lmmi12.pfb></usr/local/texl
ive/2026/texmf-dist/fonts/type1/public/lm/lmmi6.pfb></usr/local/texlive/2026/te
xmf-dist/fonts/type1/public/lm/lmmi8.pfb></usr/local/texlive/2026/texmf-dist/fo
nts/type1/public/lm/lmr10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/p
ublic/lm/lmr12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/lm/lm
r17.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/lm/lmr8.pfb></us
r/local/texlive/2026/texmf-dist/fonts/type1/public/lm/lmri10.pfb></usr/local/te
xlive/2026/texmf-dist/fonts/type1/public/lm/lmri12.pfb></usr/local/texlive/2026
/texmf-dist/fonts/type1/public/lm/lmss10.pfb></usr/local/texlive/2026/texmf-dis
t/fonts/type1/public/lm/lmss12.pfb></usr/local/texlive/2026/texmf-dist/fonts/ty
pe1/public/lm/lmss8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/
lm/lmssbx10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/lm/lmsy1
0.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/lm/lmsy8.pfb></usr
/local/texlive/2026/texmf-dist/fonts/type1/public/lm/lmtt10.pfb></usr/local/tex
live/2026/texmf-dist/fonts/type1/public/lm/lmtt12.pfb></usr/local/texlive/2026/
texmf-dist/fonts/type1/public/lm/lmtti10.pfb></usr/local/texlive/2026/texmf-dis
t/fonts/type1/public/amsfonts/symbols/msbm10.pfb>
Output written on /private/tmp/synthesis-tex-review/synthesis.pdf (28 pages, 55
2526 bytes).
Transcript written on /private/tmp/synthesis-tex-review/synthesis.log.
Latexmk: Getting log file '/private/tmp/synthesis-tex-review/synthesis.log'
Latexmk: Examining '/private/tmp/synthesis-tex-review/synthesis.fls'
Latexmk: Examining '/private/tmp/synthesis-tex-review/synthesis.log'
Latexmk: Log file says output to '/private/tmp/synthesis-tex-review/synthesis.pdf'
Latexmk: Log file says output to '/private/tmp/synthesis-tex-review/synthesis.pdf'
Latexmk: All targets (/private/tmp/synthesis-tex-review/synthesis.pdf) are up-to-date


exec
/usr/local/bin/zsh -lc 'rg -n "(LaTeX Warning|Package .*Warning|Undefined|undefined|Citation|Reference|Overfull|Underfull|Emergency stop|Fatal error|Error:)" /tmp/synthesis-tex-review/synthesis.log' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
1075:Underfull \hbox (badness 1005) in paragraph at lines 1071--1080
1082:Underfull \hbox (badness 1137) in paragraph at lines 1256--1257
1087:Underfull \hbox (badness 10000) in paragraph at lines 1258--1259
1092:Underfull \hbox (badness 10000) in paragraph at lines 1260--1261
1097:Underfull \hbox (badness 3930) in paragraph at lines 1260--1261
1102:Underfull \hbox (badness 4660) in paragraph at lines 1266--1267
1107:Underfull \hbox (badness 1062) in paragraph at lines 1272--1274
1112:Underfull \hbox (badness 1838) in paragraph at lines 1722--1724

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/synthesis.tex | sed -n '452,470p;630,642p;888,900p;984,994p;1058,1064p;1184,1190p;1288,1296p;1552,1559p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   452	(Parts~I--III). Within the research tier, Part~II's no-go theorem
   453	redirects Part~III's representation-theoretic side, since
   454	Part~III's plan to classify automorphic representations via
   455	directed univalence on Segal types must instead route through
   456	Part~II's half-reduction conjecture.}
   457	\label{fig:dep}
   458	\end{figure}
   459	
   460	The diagram has three interesting features:
   461	
   462	\begin{enumerate}
   463	\item \textbf{Cache as universal substrate.} Part~IV underpins
   464	Parts~V, VI, II, and (via the Lean shadows) Parts~I and III. This
   465	is the toolchain-pinning lesson made concrete: a single
   466	infrastructure deliverable serves as substrate for five out of six
   467	worker papers.
   468	
   469	\item \textbf{CauchyReals chain.} The arrow from Part~V to Part~I is
   470	the most important content arrow in the volume. Without
   630	The reverse direction (closure under lax pullback implies
   631	\textbf{DU-Seg}) is stated as a conjecture in Part~II and identified
   632	with a cosmos-internal Yoneda lemma. This conjecture is
   633	\emph{open}, and its resolution is the Volume~V deliverable for
   634	OQ3.
   635	
   636	\subsection{No-go as contribution}
   637	
   638	\Cref{thm:nogo} is the chief output of Part~II. It is a
   639	\emph{no-go} theorem in the precise sense of mathematical physics:
   640	it does not prove \textbf{DU-Seg} false; it proves that the
   641	\emph{specific proof strategy} (GWB's four steps) cannot be made to
   642	work at the Segal level. The result has three immediate consequences:
   888	
   889	\section{Part VI: infra-comparison-lemmas}\label{sec:part-vi}
   890	
   891	\subsection{Headline contribution}
   892	
   893	Part~VI~\cite{Long2026Comparison} delivers \filepath{InfraComparisonLemmas.lean},
   894	a Lean~4 library exposing nine sorry-free theorems behind a stable
   895	API. The headline content:
   896	
   897	\begin{itemize}
   898	\item \verb|TheoremA_forward|: ZFC-provable $\zeta$-free
   899	field-language sentences transfer to HoTT under the comparison
   900	interpretation.
   984	roughly seven of the 29 incompletes were toolchain failures, not
   985	mathematical failures. Part~IV makes this measurable: with
   986	Mathlib pinned and the cache pre-warmed, the seven items become
   987	type-correct and (where the proofs are present) \verb|valid|.
   988	
   989	The lesson generalises beyond Volume~IV. Any formal-verification
   990	project that depends on a moving-target dependency (Mathlib,
   991	\filepath{agda/cubical}, the \rzk{} binary) is exposed to this confusion.
   992	The remedy is operational discipline:
   993	
   994	\begin{enumerate}
  1058	Total declared statements & 32 & 29--35 \\
  1059	\bottomrule
  1060	\end{tabular}
  1061	\caption{Verdict-matrix arc from Volume~III to Volume~IV. The
  1062	volumes are not strictly comparable because Volume~IV declares
  1063	statements at different granularity, but the qualitative shift is
  1064	clear: valid count rises from 3 to 12--16 with the new \emph{valid}
  1184	\node[level] (l0) {L0 Toolchain (Part IV: lean-cache.yml; Lean 4.13.0; Mathlib pin)};
  1185	\node[level, above=of l0] (l1) {L1 Foundation ($\mathbb{R}_c$; comparison library; finite Segal)};
  1186	\node[level, above=of l1] (l2) {L2 Statements ($P_{\zeta(2k)}$; DU-Seg; UCQ)};
  1187	\node[level, above=of l2] (l3) {L3 Proofs (contr. shadow; no-go; (E1)--(E4); Thm~A; 7 gaps)};
  1188	\node[level, above=of l3] (l4) {L4 Composition (polynomial transfer; B1--B4; half-reduction)};
  1189	\node[level, above=of l4] (l5) {L5 Volume V interface (Yoneda conj.; UCQ; ConjectureC; merged PR)};
  1190	
  1288	\item \textbf{First sprint.} Merge \filepath{Cubical.HITs.CauchyReals};
  1289	discharge B1--B4 in Part~I; promote OQ1's $k = 1, 2, 3$
  1290	contractibility shadows to full Cubical Agda proofs; install the
  1291	\rzk{} binary and machine-check Part~II's literate files.
  1292	
  1293	\item \textbf{Second sprint.} Tackle UCQ. The Rasekh--Zhu fractured
  1294	condensed structure~\cite{RasekhZhu2026} is the closest existing
  1295	result; the Volume~V worker should examine whether the
  1296	fractured structure provides a single cardinal level at which the
  1552	These are infrastructure, in the broadest sense.
  1553	
  1554	\subsection{What Volume~IV is not}
  1555	
  1556	Volume~IV is not a proof of RH. It is not a proof of directed
  1557	univalence for general Segal types; in fact \cref{thm:nogo} shows
  1558	that one specific class of strategies cannot work, and the
  1559	Riehl--Verity reduction is open in the reverse direction. It is not

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/synthesis.tex | sed -n '238,250p;600,616p;700,724p;738,754p;764,772p;1088,1096p;1326,1332p;1514,1520p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   238	no-go to redirect its representation-theoretic side, and relies on
   239	Part~IV for its Lean stub.
   240	
   241	\subsection{What this synthesis paper does}
   242	
   243	This paper synthesises the six Volume~IV deliverables into a single
   244	narrative. It is not a re-derivation of any individual paper; the
   245	six worker papers \cite{Long2026OQ1, Long2026OQ3, Long2026OQ5,
   246	Long2026MathlibCache, Long2026CauchyReals, Long2026Comparison} stand
   247	on their own. Instead, the present paper does four things that no
   248	individual worker paper could do:
   249	
   250	\begin{enumerate}
   600	\section{Part II: oq3-directed-univalence}\label{sec:part-ii}
   601	
   602	\subsection{Headline contribution}
   603	
   604	Part~II~\cite{Long2026OQ3} delivers two new results plus a
   605	representation-theoretic corollary:
   606	
   607	\begin{theorem}[No-go for Segal directed univalence,
   608	\cite{Long2026OQ3} Theorem~5.1]
   609	\label{thm:nogo}
   610	Let \textbf{DU-Seg} denote the proposition
   611	$\Hom_{\Seg}(A, B) \simeq \mathsf{Functor}(A, B)$ for all
   612	$A, B : \Seg$. Any proof of \textbf{DU-Seg} obtained by the
   613	GWB four-step pattern (\cite{GWB2024}, four steps recapitulated in
   614	\cite[Section~2]{Long2026OQ3}) implies that the universal coCartesian
   615	fibration's fibre at the walking arrow $\mathbf{2}$ is discrete,
   616	contradicting the structural lemma that $\widetilde{\Seg}_\mathbf{2}$
   700	\emph{universe-stratified elementary}:
   701	
   702	\begin{theorem}[$\Topos_{\mathrm{cond}}$ is universe-stratified
   703	elementary, \cite{Long2026OQ5} Theorem~3.6]\label{thm:cond-strat}
   704	$\Topos_{\mathrm{cond}}$ satisfies Rasekh's axioms (E1) locally
   705	cartesian closed, (E2) subobject classifier, (E3) descent, (E4)
   706	local classification of monomorphisms, and (E5) NNO at every
   707	regular cardinal $\kappa \ge \aleph_1$ (via Shulman's
   708	universe-stratified subobject classifier). Hence
   709	$\Topos_{\mathrm{cond}}$ is elementary in the
   710	\emph{universe-stratified} sense.
   711	\end{theorem}
   712	
   713	\begin{conjecture}[Universe-coherence question (UCQ),
   714	\cite{Long2026OQ5} Definition~4.1]\label{conj:UCQ}
   715	There exists a single regular cardinal $\kappa^\star$ such that all
   716	of the analytic-Langlands objects relevant to Volume~IV
   717	($\Sm(\GL(n, \AAA_\Q))$ for $n = 1, 2, 3$ and the principal-series
   718	parameters) fit at the $\kappa^\star$-stratification of
   719	$\Topos_{\mathrm{cond}}$ from \cref{thm:cond-strat}.
   720	\end{conjecture}
   721	
   722	The conjecture is open. \cite{Long2026OQ5} Proposition~4.4 shows
   723	that the adelic cardinal of $\AAA_\Q$ is $\mathfrak{c}^+$-small but
   724	that the smooth-representation category of $\GL(n, \AAA_\Q)$
   738	\item The \emph{universe-coherence} question --- whether all
   739	relevant objects fit at a single cardinal level --- is the actual
   740	open question.
   741	
   742	\item Liquid/solid generalisation: \cite{Long2026OQ5}
   743	Theorem~7.1 (\verb|obstruction_generalises|) shows that the
   744	no-go observation in Volume~III about HoTT-internalisation of
   745	liquid/solid axioms generalises to all monoidal
   746	$\infty$-localisations, not just the specific liquid and solid
   747	axioms. The cohesive supplement
   748	(\cite{Long2026OQ5} Section~5) provides a partial workaround at
   749	the level of modalities.
   750	
   751	\item HoTT-internal automorphic representations: \cite{Long2026OQ5}
   752	Definition~6.3 gives an internal definition of $\GL(n,
   753	\AAA_\Q)$-automorphic representations that is well-formed
   754	\emph{conditional on UCQ}. Without UCQ, the definition stratifies
   764	Part~II's no-go theorem closes this direct route. Part~III therefore
   765	redirects via Part~II's half-reduction:
   766	
   767	\begin{theorem}[Conditional OQ3+OQ5 composition,
   768	\cite{Long2026OQ5} Theorem~8.1]\label{thm:oq3-oq5-comp}
   769	Conditional on (i) UCQ at $\kappa^\star$ and (ii) the cosmos-internal
   770	Yoneda conjecture (the reverse direction of
   771	\cref{thm:half-reduction-fwd}), $\Topos_{\mathrm{cond}}$ admits an
   772	internal classification of smooth representations of
  1088	
  1089	\begin{itemize}
  1090	\item Volume~III's OQ4 paper called its no-go observation a
  1091	``no-go'' but did not prove a theorem; it gave an
  1092	\emph{observation}. Part~II upgrades the observation to a
  1093	theorem with a structural lemma (Lemma~5.2 of
  1094	\cite{Long2026OQ3}) about the parallel-pair fibre.
  1095	
  1096	\item Part~III's UCQ analysis is a no-go-of-sorts for the loose
  1326	\item \textbf{Part~II's no-go theorem may admit a more permissive
  1327	formulation.} \cref{thm:nogo} excludes proofs of \textbf{DU-Seg}
  1328	that follow the GWB four-step pattern. A future proof using a
  1329	different pattern --- e.g., the directed-J-rule of
  1330	\cite{AltenkirchNeumann2024} --- is not excluded. The no-go is
  1331	therefore relative to a strategy class, not absolute.
  1332	
  1514	
  1515	\subsection{The Riehl--Verity cosmos and \rzk}
  1516	
  1517	The \rzk{} proof assistant
  1518	\cite{RiehlShulman2017,KudasovWeinbergerNeumann2025} implements a
  1519	variant of STT/TTT and has been used for the sHoTT and Yoneda
  1520	formalisations. Volume~IV's Part~II writes its formalisation in

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/synthesis.tex | sed -n '1070,1081p;1240,1275p;1718,1725p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
  1070	
  1071	The qualitative shift is what matters. Volume~III's three valid
  1072	items were finite-shadow definitional identities discharged by
  1073	\verb|rfl|; Volume~IV's projected 12--16 valid items include
  1074	genuine theorems (\verb|cache_works|, \verb|polynomial_identities_transfer|,
  1075	\verb|field_axioms_transfer|, \verb|TheoremA_forward|,
  1076	\verb|TheoremB_forward|, six Part~VI corollaries, three Part~V
  1077	constructive lemmas, the Part~I $k = 1$ contractibility shadow,
  1078	\ldots). The arc is the volume's mechanically defensible claim to
  1079	progress.
  1080	
  1081	\subsection{Theme 5: No-go is a contribution}
  1240	\centering
  1241	\small
  1242	\begin{tabular}{p{40mm}p{52mm}p{55mm}}
  1243	\toprule
  1244	Volume~V target & Source in Volume~IV & What success looks like \\
  1245	\midrule
  1246	Cosmos-internal Yoneda conjecture
  1247	& Part~II, reverse direction of \cref{thm:half-reduction-fwd}
  1248	& A theorem in the Riehl--Verity cosmos $\mathcal{K}_{\CSS}$ demonstrating that closure under lax pullback implies \textbf{DU-Seg}.
  1249	\\[2pt]
  1250	UCQ at $\aleph_\omega$
  1251	& Part~III, \cref{conj:UCQ}
  1252	& Either an explicit $\kappa^\star$ at which all relevant analytic-Langlands objects fit, or a counterexample showing they cannot fit at any single cardinal.
  1253	\\[2pt]
  1254	\texttt{ConjectureC\_rev}
  1255	& Part~VI, deferred axiom
  1256	& A constructive Henkin model, an internal completeness theorem, and a sheaf-semantic transfer principle, sufficient to discharge the reverse direction of the ZFC$\leftrightarrow$HoTT comparison.
  1257	\\[2pt]
  1258	Merged CauchyReals module
  1259	& Part~V, upstream PR plan
  1260	& A merged PR in the \texttt{agda/cubical} repository containing the seven directly-proved gaps and (where possible) the two conditional gaps, with the cubical maintainers' approval.
  1261	\\[2pt]
  1262	Full Cubical Agda OQ1
  1263	& Part~I, boundary postulates B1--B4
  1264	& Discharge of B1--B4 against the merged CauchyReals, producing a fully Cubical-Agda contractibility proof for $k = 1, 2, 3$ with sorry-count zero.
  1265	\\[2pt]
  1266	\rzk{} machine-check of Part~II
  1267	& Part~II, literate \rzk{} files
  1268	& Installation of the \rzk{} binary in the Volume~V build environment and machine-checking of the literate files.
  1269	\\[2pt]
  1270	OQ2 and OQ6 cleanup
  1271	& Volume~III leftovers
  1272	& OQ2 picked up via Part~V's CauchyReals; OQ6 closed via Part~IV's two-line repair.
  1273	\\
  1274	\bottomrule
  1275	\end{tabular}
  1718	U.~Buchholtz, D.~Gratzer, \emph{Cocompleteness in Simplicial Homotopy
  1719	Type Theory}, TYPES 2025.
  1720	
  1721	\bibitem{AltenkirchNeumann2024}
  1722	T.~Altenkirch, J.~Neumann, \emph{Synthetic 1-Categories in Directed
  1723	Type Theory}, arXiv:2410.19520, 2024.
  1724	
  1725	\bibitem{RiehlVerity}

exec
/usr/local/bin/zsh -lc "rg -o \"\\\\cite(\\[["'^]]*'"\\])?\\{["'^}]+'"\\}\" papers/latex/synthesis.tex | sed -E 's/.*\\{//; s/}//' | tr ',' '\\n' | sed 's/"'^ *//; s/ *$//'"' | sort -u" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
rg: regex parse error:
    (?:\cite(\[[^]]*\])?\{[^}]+\})
       ^^
error: unrecognized escape sequence

exec
/usr/local/bin/zsh -lc "rg -o \"\\\\bibitem\\{["'^}]+'"\\}\" papers/latex/synthesis.tex | sed -E 's/.*\\{//; s/}//' | sort -u" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/synthesis.tex | sed -n '1763,1835p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
  1763	\bibitem{MortbergVezzosi2019}
  1764	A.~M\"ortberg, A.~Vezzosi, \emph{Cubical Agda: A Dependently Typed
  1765	Programming Language with Univalence and Higher Inductive Types},
  1766	JFP 31, 2019.
  1767	
  1768	\bibitem{DoreCavalloMortberg2024}
  1769	S.~Dor\'e, E.~Cavallo, A.~M\"ortberg, \emph{Automating Boundary
  1770	Filling in Cubical Agda}, FSCD 2024.
  1771	
  1772	\bibitem{Castelvecchi2021}
  1773	D.~Castelvecchi, \emph{Mathematicians welcome computer-assisted
  1774	proof in `grand unification' theory}, Nature 595, 18--19, 2021.
  1775	
  1776	\bibitem{Avigad2024Polynomial}
  1777	J.~Avigad et al., \emph{Polynomial Functors: A Mathematical Theory of
  1778	Interaction}, ongoing Lean formalisation, 2024.
  1779	
  1780	\bibitem{Serre1977}
  1781	J.-P.~Serre, \emph{Linear Representations of Finite Groups},
  1782	Springer GTM 42, 1977.
  1783	
  1784	\bibitem{diaconescu1975axiom}
  1785	R.~Diaconescu, \emph{Axiom of choice and complementation}, Proc. AMS
  1786	51, 175--178, 1975.
  1787	
  1788	\end{thebibliography}
  1789	
  1790	\end{document}

exec
/usr/local/bin/zsh -lc "perl -ne 'print \""'$1'"\\n\" if /\\\\bibitem\\{(["'^}]+)'"\\}/' papers/latex/synthesis.tex | sort -u" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
AltenkirchNeumann2024
Avigad2024Polynomial
Booij2020
BuchholtzGratzer2025
Castelvecchi2021
ClausenScholze2019
ClausenScholzeAnalyticStacks2024
DoreCavalloMortberg2024
GWB2024
GaitsgoryRaskin2024
KudasovWeinbergerNeumann2025
Long2026CauchyReals
Long2026Comparison
Long2026MathlibCache
Long2026OQ1
Long2026OQ3
Long2026OQ5
MortbergVezzosi2019
OQ1Verdict
OQ5Verdict
Rasekh2018
RasekhZhu2026
RiehlShulman2017
RiehlVerity
Serre1977
Vol3LeanVerdicts
Vol3OQ1
diaconescu1975axiom

exec
/usr/local/bin/zsh -lc "perl -ne 'while(/\\\\cite(?:\\[["'^'"\\]]*\\])?\\{(["'^}]+)'"\\}/g){print join(\"\\n\", split(/,/, "'$1)),"'"\\n\"}' papers/latex/synthesis.tex | sed 's/"'^ *//;s/ *$//'"' | sort -u" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
AltenkirchNeumann2024
Avigad2024Polynomial
Castelvecchi2021
GWB2024
KudasovWeinbergerNeumann2025
Long2026CauchyReals
Long2026Comparison
Long2026MathlibCache
Long2026OQ1
Long2026OQ3
Long2026OQ5
OQ1Verdict
OQ5Verdict
RasekhZhu2026
RiehlShulman2017
Vol3LeanVerdicts
Vol3OQ1

codex
`latexmk` builds `papers/latex/synthesis.tex` successfully after reruns. I found no compilation errors, missing packages, undefined citations/references, or overfull boxes in the final log.

Issues found:

1. [papers/latex/synthesis.tex:1071](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:1071) underfull `\hbox` from long unbreakable `\verb` identifiers in the paragraph at lines 1071-1080.
Concrete fix: move the theorem names into an itemized/displayed list, or replace inline `\verb|...|` identifiers with a breakable macro such as `\nolinkurl{...}`.

2. [papers/latex/synthesis.tex:1242](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:1242) table columns cause multiple underfull `\hbox` warnings in rows at lines 1256-1274.
Concrete fix: make the `p{...}` columns ragged-right, e.g. `>{\raggedright\arraybackslash}p{40mm}`, or switch the table to `tabularx` with a flexible final column.

3. [papers/latex/synthesis.tex:1722](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:1722) bibliography entry produces an underfull `\hbox`.
Concrete fix: make the bibliography ragged-right, or locally rewrite/split the `AltenkirchNeumann2024` entry so the title and arXiv reference break more naturally.

4. Nonbreaking-space citation style is inconsistent at lines [245](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:245), [608](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:608), [614](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:614), [622](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:622), [703](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:703), [714](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:714), [722](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:722), [742](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:742), [751](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:751), [768](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:768), [1094](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:1094), [1330](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:1330), [1518](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:1518).
Concrete fix: use `~\cite{...}` before citations and `\cite{...}~Theorem~...` when citation and theorem number should stay together.

5. TeX sentence-spacing after uppercase abbreviations is wrong at lines [464](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:464), [638](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:638), [895](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:895), [989](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:989), [1061](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:1061), [1293](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:1293), [1556](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:1556).
Concrete fix: use `III\@.`, `II\@.`, `API\@.`, `IV\@.`, `UCQ\@.`, `RH\@.` at sentence ends.

6. [papers/latex/synthesis.tex:1187](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:1187) `contr. shadow` gets sentence spacing after the abbreviation.
Concrete fix: write `contr.\ shadow` or spell it out as `contractibility shadow`.

VERDICT: NEEDS_FIX
2026-05-06T03:51:45.330130Z ERROR codex_core::session: failed to record rollout items: thread 019dfb67-712f-7ba3-adc9-f682e06e930f not found
tokens used
96,195
`latexmk` builds `papers/latex/synthesis.tex` successfully after reruns. I found no compilation errors, missing packages, undefined citations/references, or overfull boxes in the final log.

Issues found:

1. [papers/latex/synthesis.tex:1071](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:1071) underfull `\hbox` from long unbreakable `\verb` identifiers in the paragraph at lines 1071-1080.
Concrete fix: move the theorem names into an itemized/displayed list, or replace inline `\verb|...|` identifiers with a breakable macro such as `\nolinkurl{...}`.

2. [papers/latex/synthesis.tex:1242](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:1242) table columns cause multiple underfull `\hbox` warnings in rows at lines 1256-1274.
Concrete fix: make the `p{...}` columns ragged-right, e.g. `>{\raggedright\arraybackslash}p{40mm}`, or switch the table to `tabularx` with a flexible final column.

3. [papers/latex/synthesis.tex:1722](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:1722) bibliography entry produces an underfull `\hbox`.
Concrete fix: make the bibliography ragged-right, or locally rewrite/split the `AltenkirchNeumann2024` entry so the title and arXiv reference break more naturally.

4. Nonbreaking-space citation style is inconsistent at lines [245](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:245), [608](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:608), [614](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:614), [622](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:622), [703](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:703), [714](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:714), [722](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:722), [742](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:742), [751](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:751), [768](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:768), [1094](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:1094), [1330](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:1330), [1518](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:1518).
Concrete fix: use `~\cite{...}` before citations and `\cite{...}~Theorem~...` when citation and theorem number should stay together.

5. TeX sentence-spacing after uppercase abbreviations is wrong at lines [464](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:464), [638](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:638), [895](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:895), [989](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:989), [1061](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:1061), [1293](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:1293), [1556](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:1556).
Concrete fix: use `III\@.`, `II\@.`, `API\@.`, `IV\@.`, `UCQ\@.`, `RH\@.` at sentence ends.

6. [papers/latex/synthesis.tex:1187](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/synthesis.tex:1187) `contr. shadow` gets sentence spacing after the abbreviation.
Concrete fix: write `contr.\ shadow` or spell it out as `contractibility shadow`.

VERDICT: NEEDS_FIX
