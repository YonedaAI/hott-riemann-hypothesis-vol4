---
reviewer: codex (OpenAI)
type: formatting
paper: oq3-directed-univalence
round: 2
date: 2026-05-06T03:12:55Z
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
session id: 019dfb46-3502-7281-8fba-8f0b242aa220
--------
user
Review papers/latex/oq3-directed-univalence.tex (located at /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/oq3-directed-univalence.tex) for LaTeX formatting issues: compilation errors, missing packages, broken references, inconsistent styling, overfull/underfull boxes, spacing problems. List all issues with line numbers and concrete fixes. End your response with a VERDICT line --- exactly one of: VERDICT: PASS (no issues remain) or VERDICT: NEEDS_FIX (issues listed above must be fixed).
codex
I’ll inspect the LaTeX source and the local build setup, then run the narrowest available compile/check so the findings are grounded in actual errors rather than just visual scanning.
exec
/usr/local/bin/zsh -lc "find . -maxdepth 3 -iname 'latexmkrc' -o -iname 'Makefile' -o -iname '*.cls' -o -iname '*.sty' -o -iname 'preamble*.tex'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/oq3-directed-univalence.tex | sed -n '1,260p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
 succeeded in 0ms:
     1	\documentclass[12pt]{article}
     2	
     3	% Core math
     4	\usepackage{amsmath, amssymb, amsthm}
     5	
     6	% Page layout
     7	\usepackage[margin=1in]{geometry}
     8	
     9	% Graphics, colour
    10	\usepackage{graphicx}
    11	\usepackage{xcolor}
    12	
    13	% Diagrams
    14	\usepackage{tikz-cd}
    15	\usepackage{tikz}
    16	\usetikzlibrary{decorations.markings, arrows.meta, positioning}
    17	
    18	% Tables
    19	\usepackage{booktabs}
    20	
    21	% Listings
    22	\usepackage{listings}
    23	
    24	% Microtype
    25	\usepackage[final]{microtype}
    26	
    27	% xspace for text/math-safe macros
    28	\usepackage{xspace}
    29	
    30	% References (load near the end)
    31	\usepackage{hyperref}
    32	\usepackage{cleveref}
    33	
    34	\emergencystretch=2em
    35	
    36	\lstset{
    37	  basicstyle=\ttfamily\footnotesize,
    38	  columns=fullflexible,
    39	  breaklines=true,
    40	  showstringspaces=false,
    41	  frame=single,
    42	  framerule=0.4pt,
    43	  rulecolor=\color{black!40},
    44	  xleftmargin=0pt,
    45	  xrightmargin=0pt
    46	}
    47	
    48	% Theorem environments
    49	\newtheorem{theorem}{Theorem}[section]
    50	\newtheorem{proposition}[theorem]{Proposition}
    51	\newtheorem{lemma}[theorem]{Lemma}
    52	\newtheorem{corollary}[theorem]{Corollary}
    53	\theoremstyle{definition}
    54	\newtheorem{definition}[theorem]{Definition}
    55	\newtheorem{example}[theorem]{Example}
    56	\newtheorem{construction}[theorem]{Construction}
    57	\theoremstyle{remark}
    58	\newtheorem{remark}[theorem]{Remark}
    59	\newtheorem{conjecture}[theorem]{Conjecture}
    60	\newtheorem{question}[theorem]{Question}
    61	\newtheorem{problem}[theorem]{Problem}
    62	\newtheorem{nogo}[theorem]{No-Go Theorem}
    63	
    64	% Macros
    65	\newcommand{\Type}{\mathsf{Type}}
    66	\newcommand{\U}{\mathcal{U}}
    67	\newcommand{\N}{\mathbb{N}}
    68	\newcommand{\Z}{\mathbb{Z}}
    69	\newcommand{\Q}{\mathbb{Q}}
    70	\newcommand{\R}{\mathbb{R}}
    71	\newcommand{\Cat}{\mathsf{Cat}}
    72	\newcommand{\Set}{\mathsf{Set}}
    73	\newcommand{\Spc}{\mathsf{Spc}}
    74	\newcommand{\Grpd}{\mathsf{Grpd}}
    75	\newcommand{\Hom}{\mathsf{Hom}}
    76	\newcommand{\Fun}{\mathsf{Fun}}
    77	\newcommand{\Functor}{\mathsf{Functor}}
    78	\newcommand{\Id}{\mathsf{Id}}
    79	\newcommand{\id}{\mathsf{id}}
    80	\newcommand{\refl}{\mathsf{refl}}
    81	\newcommand{\ua}{\mathsf{ua}}
    82	\newcommand{\dua}{\mathsf{dua}}
    83	\newcommand{\idtoeqv}{\mathsf{idtoeqv}}
    84	\newcommand{\funtohom}{\mathsf{funtohom}}
    85	\newcommand{\homtofun}{\mathsf{homtofun}}
    86	\newcommand{\eqv}{\simeq}
    87	\newcommand{\op}{\mathrm{op}}
    88	\newcommand{\isContr}{\mathsf{isContr}}
    89	\newcommand{\isProp}{\mathsf{isProp}}
    90	\newcommand{\isSet}{\mathsf{isSet}}
    91	\newcommand{\isSegal}{\mathsf{isSegal}}
    92	\newcommand{\isRezk}{\mathsf{isRezk}}
    93	\newcommand{\isDisc}{\mathsf{isDiscrete}}
    94	\newcommand{\disc}{\mathsf{disc}}
    95	\newcommand{\Disc}{\mathsf{Disc}}
    96	\newcommand{\Triv}{\mathsf{Triv}}
    97	\newcommand{\STT}{\ensuremath{\mathbf{STT}}\xspace}
    98	\newcommand{\TTT}{\ensuremath{\mathbf{TTT}}\xspace}
    99	\newcommand{\HoTT}{\ensuremath{\mathbf{HoTT}}\xspace}
   100	\newcommand{\rzk}{\ensuremath{\mathsf{rzk}}\xspace}
   101	\newcommand{\twoI}{\mathbf{2}}
   102	\newcommand{\inv}{^{-1}}
   103	\newcommand{\into}{\hookrightarrow}
   104	\newcommand{\seg}{\Lambda}
   105	\newcommand{\Seg}{\mathsf{Seg}}
   106	\newcommand{\Rezk}{\mathsf{Rezk}}
   107	\newcommand{\Cov}{\mathsf{Cov}}
   108	\newcommand{\CSS}{\mathsf{CSS}}
   109	
   110	% GrokRxiv sidebar
   111	\definecolor{grokgray}{RGB}{110,110,110}
   112	\AddToHook{shipout/background}{%
   113	  \ifnum\value{page}=1
   114	    \begin{tikzpicture}[remember picture, overlay]
   115	      \node[
   116	        rotate=90,
   117	        anchor=south,
   118	        font=\Large\sffamily\bfseries\color{grokgray},
   119	        inner sep=0pt
   120	      ] at ([xshift=38pt, yshift=0.52\paperheight]current page.south west)
   121	      {GrokRxiv:2026.05.oq3-directed-univalence\quad
   122	       [\,math.CT\,/\,math.LO\,]\quad
   123	       05 May 2026};
   124	    \end{tikzpicture}
   125	  \fi
   126	}
   127	
   128	\title{Directed Univalence for Non-Discrete Types: \\
   129	A No-Go Theorem and a Half-Reduction \\
   130	\large Volume IV, Open Question OQ3}
   131	\author{The YonedaAI Collaboration \\
   132	\textit{Magneton Foundational Studies, Volume IV} \\
   133	\textit{(manuscript slug: \texttt{oq3-directed-univalence})}}
   134	\date{5 May 2026}
   135	
   136	\begin{document}
   137	\maketitle
   138	
   139	\begin{abstract}
   140	The directed univalence theorem of Gratzer, Weinberger and Buchholtz~\cite{GWB2024}
   141	(GWB 2024, revised January 2026) shows that in the universe $\Spc$ of \emph{discrete}
   142	types of triangulated type theory (\TTT), the comparison map
   143	\(
   144	\funtohom_{\Spc} : \Hom_{\Spc}(A,B) \xrightarrow{\eqv} (A \to B)
   145	\)
   146	is an equivalence. Volume~III of the present programme proved directed univalence
   147	for \emph{finite} Segal types and recorded a no-go observation: the
   148	discrete-fibre completeness step (GWB Lemma~5.7) does not extend to a general
   149	Segal universe. Volume~III left two questions open: (1) does the lax-pullback
   150	reduction conjecture admit a proof in at least one direction, and (2) does the
   151	GWB technique fail in a precise enough sense to count as a no-go theorem rather
   152	than an observation?
   153	
   154	This paper resolves both. We prove a \emph{no-go theorem} (\cref{thm:nogo})
   155	showing that any extension of the GWB four-step argument to the Segal universe
   156	must invoke a fibrewise principle strictly stronger than discreteness. The proof
   157	is structural, not merely an artefact of a specific counterexample: we
   158	identify the precise type-theoretic hypothesis used by GWB
   159	Lemma~5.7 (closure of the universal coCartesian fibration's fibre under finite
   160	limits in the discrete sub-universe) and show it cannot be replaced by the
   161	Segal predicate alone. We further prove the \emph{forward direction} of the
   162	lax-pullback reduction conjecture as a theorem (\cref{thm:half-reduction}); we
   163	call this a \emph{half-reduction} because the original conjecture was a
   164	biconditional and we establish exactly one of the two implications:
   165	$\textbf{DU-Seg}$ implies that the universe of complete Segal spaces is closed
   166	under the relevant lax pullback in the Riehl--Verity $(\infty,1)$-cosmos. The
   167	reverse direction remains open and we give a precise account of the
   168	infrastructure that would be required to settle it.
   169	
   170	We also obtain a corollary in the direction of synthetic representation theory:
   171	under \textbf{DU-Seg}, the universe of smooth representations of a directed
   172	group object admits a directed structure-identity principle; the no-go theorem
   173	implies that this corollary cannot be derived inside \TTT alone but requires
   174	either Buchholtz--Gratzer cocompleteness (TYPES 2025) or an extension by a
   175	2-discreteness modality.
   176	
   177	We provide an \rzk{} formalisation of the finite-Segal partial result and the
   178	precise statement of the no-go theorem, a Lean~4 shadow with the half-reduction
   179	theorem and the conjectural reduction theorem as a stated target, and a
   180	Haskell simulator that mechanically witnesses the no-go on the parallel-pair
   181	fibre. The paper does \emph{not} resolve the principal problem (\textbf{DU-Seg});
   182	it sharpens what was a mere observation into a structural impossibility result
   183	and produces the first proven half of the lax-pullback reduction.
   184	\end{abstract}
   185	
   186	\tableofcontents
   187	
   188	\section{Introduction}\label{sec:intro}
   189	
   190	\subsection{The directed univalence problem and its status in 2026}
   191	
   192	Voevodsky's univalence axiom~\cite{HoTTBook} is symmetric: for any types $A, B :\U$
   193	in a univalent universe, $(A =_{\U} B) \eqv (A \eqv B)$, with both sides
   194	admitting inversion. Mathematics with intrinsically directed objects --- functors,
   195	intertwining operators, restriction maps in representation theory ---
   196	sits awkwardly inside symmetric \HoTT.
   197	
   198	Riehl--Shulman simplicial type theory (\STT)~\cite{RiehlShulman} introduces a
   199	directed identity type $\Hom_A(a,b)$ for elements within a Segal type. The
   200	\emph{directed univalence} question asks whether the analogous statement holds for
   201	the universe itself. Gratzer, Weinberger and Buchholtz~\cite{GWB2024} (henceforth
   202	GWB; the paper was posted in July 2024 with a substantial revision in January
   203	2026) settled the case where $A,B$ are restricted to the universe $\Spc$ of
   204	discrete types in their extension \TTT of \STT by modalities $(\flat, \sharp,
   205	\Disc, \op)$:
   206	\[
   207	\funtohom_{\Spc}\colon \Hom_{\Spc}(A,B) \xrightarrow{\eqv} (A \to B).
   208	\]
   209	Their construction in the same paper produced the first concrete examples of a
   210	directed structure-identity principle.
   211	
   212	The Volume~III paper~\cite{VolIII-OQ3} formulated the natural extension to
   213	Segal types (Problem~\ref{prob:seg-univ} below), proved it for finite Segal
   214	types, and recorded a \emph{no-go observation} pointing at GWB Lemma~5.7. That
   215	paper used the word `observation' deliberately: it exhibited a single
   216	counterexample type whose fibre over the universal coCartesian fibration
   217	visibly fails to be Segal, but the argument did not isolate a structural
   218	impossibility. The lax-pullback reduction conjecture was left as a hypothesis
   219	without a proof of either direction.
   220	
   221	\subsection{What this paper achieves}
   222	
   223	The contribution of this paper is twofold and is the actual response to
   224	Volume~IV's mandate to upgrade Volume~III's open questions into theorems.
   225	
   226	\paragraph{No-go theorem (\cref{thm:nogo}).}
   227	We prove that the GWB four-step argument cannot be lifted to the Segal universe
   228	without a strictly stronger hypothesis. Specifically: we prove that any candidate
   229	$\homtofun_{\Seg}$ inverse, constructed by the GWB pattern (local construction in
   230	the universal coCartesian fibration's fibres, then globalisation by glueing under
   231	the four \TTT modalities), forces the fibre to be discrete. The Volume~III
   232	counterexample is then witnessed as a \emph{type-theoretic} obstruction:
   233	discreteness of the fibre is incompatible with the Segal predicate in the
   234	fibre-rank one case. We make this precise as a structural no-go: \emph{any}
   235	proof of \textbf{DU-Seg} that uses the GWB four-step pattern derives False from
   236	the existence of the walking-arrow type as an inhabitant of $\Seg$.
   237	
   238	\paragraph{Half-reduction theorem (\cref{thm:half-reduction}).}
   239	We prove the forward direction of the lax-pullback reduction conjecture
   240	(\textbf{DU-Seg} $\Rightarrow$ closure of $\mathcal{K}_{\CSS}$ under the
   241	relevant lax pullback). The proof uses Buchholtz--Gratzer cocompleteness
   242	\cite{BuchholtzGratzer2025} which was not available to Volume~III\@. The reverse
   243	direction (closure $\Rightarrow$ \textbf{DU-Seg}) remains open; we describe in
   244	\cref{sec:reverse-direction} the precise infrastructure that would settle it,
   245	namely a synthetic Yoneda lemma that decodes lax fibres in $\mathcal{K}_{\CSS}$
   246	as Segal-type Hom-spaces, building on the Yoneda embedding work of Gratzer
   247	\emph{et al.}~\cite{Gratzer2025Yoneda}.
   248	
   249	\paragraph{Synthetic representation-theoretic corollary (\cref{cor:rep-theory}).}
   250	We deduce that under \textbf{DU-Seg}, the synthetic universe of smooth
   251	representations of a directed group object satisfies a \emph{directed}
   252	structure-identity principle: equivalence of representations is a directed
   253	path in the universe. The no-go theorem implies this corollary cannot be derived
   254	from GWB alone: it requires either Buchholtz--Gratzer cocompleteness or a
   255	2-discreteness modality not currently known to be definable.
   256	
   257	\paragraph{Formalisation status.}
   258	We provide an \rzk{} formalisation under
   259	\texttt{rzk/oq3-\allowbreak directed-\allowbreak univalence/}
   260	of the finite-Segal directed univalence and the precise statement of the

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
reviews/oq3-directed-univalence-review.md
reviews/oq3-directed-univalence-codex-review-round-2.md
reviews/infra-cauchy-reals-review.md
reviews/oq1-cubical-zeta-review.md
reviews/infra-mathlib-cache-codex-review-round-1.md
reviews/oq5-langlands-topos-review-round-1.md
reviews/infra-comparison-lemmas-review-round-1.md
reviews/infra-mathlib-cache-review-round-1.md
reviews/oq3-directed-univalence-review-round-2.md
reviews/infra-cauchy-reals-codex-review-round-3.md
reviews/oq1-cubical-zeta-review-round-1.md
reviews/oq1-cubical-zeta-codex-review-round-1.md
reviews/oq3-directed-univalence-review-round-3.md
reviews/infra-comparison-lemmas-review.md
reviews/infra-cauchy-reals-codex-review-round-2.md
reviews/infra-mathlib-cache-review.md
reviews/infra-comparison-lemmas-codex-review-round-1.md
reviews/infra-cauchy-reals-codex-review-round-1.md
reviews/oq1-cubical-zeta-review-round-3.md
reviews/infra-comparison-lemmas-review-round-2.md
reviews/infra-mathlib-cache-review-round-2.md
reviews/oq3-directed-univalence-review-round-1.md
reviews/infra-cauchy-reals-codex-review.md
reviews/infra-cauchy-reals-review-round-1.md
reviews/oq1-cubical-zeta-review-round-2.md
reviews/oq5-langlands-topos-review-round-2.md
reviews/oq3-directed-univalence-codex-review-round-1.md
agda/infra-cauchy-reals/Completion.agda
agda/infra-cauchy-reals/Properties.agda
agda/infra-cauchy-reals/CauchyReals.agda
agda/oq1-cubical-zeta/Bernoulli.agda
agda/oq1-cubical-zeta/Zeta2k.agda
agda/oq1-cubical-zeta/Properties.agda
images/infra-cauchy-reals.png
papers/pdf/infra-cauchy-reals.pdf
papers/latex/oq5-langlands-topos.pdf
papers/latex/oq1-cubical-zeta.pdf
papers/latex/oq1-cubical-zeta.tex
papers/latex/oq5-langlands-topos.tex
papers/latex/infra-cauchy-reals.tex
papers/latex/infra-comparison-lemmas.pdf
papers/latex/infra-mathlib-cache.tex
papers/latex/infra-comparison-lemmas.tex
papers/latex/oq3-directed-univalence.tex
lean/lakefile.lean
lean/lake-manifest.json
lean/Oq1CubicalZeta.lean
lean/InfraCauchyReals.lean
lean/lean-toolchain
lean/Vol4.lean
lean/InfraMathlibCache.lean

codex
The source is a standalone article with its own preamble, so I’m checking both the full body and whether this repo has a local TeX build convention to reuse.
exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/oq3-directed-univalence.tex | sed -n '261,520p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   261	no-go theorem; a Lean~4 shadow at
   262	\texttt{lean/\allowbreak Oq3\allowbreak Directed\allowbreak Univalence.lean}
   263	containing the half-reduction theorem (with explicit modal-categorical
   264	\texttt{axiom} placeholders for the $(\infty,1)$-cosmos infrastructure that
   265	Mathlib does not yet host) and a target statement of the open reverse
   266	direction; and a Haskell simulator under
   267	\texttt{src/oq3-\allowbreak directed-\allowbreak univalence/}
   268	that mechanises the
   269	walking-arrow no-go witness for finite cardinalities up to $4$.
   270	
   271	\subsection{Why this matters for the RH programme}\footnote{Volume~III
   272	labelled this open question \texttt{oq4-directed-univalence-non-discrete}
   273	(filing-system slug) but referred to it as \emph{OQ3} in the body of its
   274	Volume~II/III mission text. Volume~IV uses \texttt{oq3-directed-univalence}
   275	(slug) and OQ3 throughout, consistently with Volume~III's body usage. The
   276	two slugs identify the same mathematical problem; the renumbering is
   277	purely administrative.}
   278	
   279	Open questions OQ5 (the $(\infty,1)$-topos for analytic Langlands) and OQ1
   280	(the cubical $\zeta$ programme) consume directed-univalence content as a
   281	prerequisite. OQ5 in particular needs a directed structure-identity principle
   282	for automorphic representations to internalise the Langlands programme inside
   283	\HoTT~\cite{VolIII-OQ5}. The no-go theorem of \cref{thm:nogo} therefore has
   284	direct programmatic consequences: a positive proof of \textbf{DU-Seg} must
   285	either pre-suppose Buchholtz--Gratzer cocompleteness and the half-reduction
   286	\cref{thm:half-reduction}, or it must extend \TTT by a new modality. Either
   287	route is strictly stronger than the original GWB framework.
   288	
   289	\subsection{Outline}
   290	
   291	\Cref{sec:framework} fixes the type-theoretic setting, recapping \STT,
   292	\TTT, the Segal predicate, and the GWB theorem with the limitations we will
   293	need; reading it is recommended even for readers familiar with the field.
   294	\Cref{sec:formulations} states the four candidate directed-univalence
   295	principles and proves the necessary-agreement proposition. \Cref{sec:finite}
   296	proves directed univalence for finite Segal types; we reproduce the
   297	Volume~III argument with two corrections (a sharper transition-point bound and
   298	a corrected functoriality clause in case~5 of the cylinder Lemma). \Cref{sec:nogo}
   299	contains the no-go theorem (\cref{thm:nogo}) and a discussion of which
   300	auxiliary hypotheses do and do not bypass it.
   301	\Cref{sec:half-reduction} contains the half-reduction theorem
   302	(\cref{thm:half-reduction}) using Buchholtz--Gratzer cocompleteness.
   303	\Cref{sec:rep-theory} states the representation-theoretic corollary.
   304	\Cref{sec:reverse-direction} discusses the open reverse direction.
   305	\Cref{sec:implementation} describes the \rzk{}, Lean~4, and Haskell artefacts.
   306	\Cref{sec:discussion} contains discussion. \Cref{sec:conclusion} concludes.
   307	
   308	\subsection{Stratification policy}
   309	
   310	Following Volume~III's honest framing policy, every result is tagged
   311	\textbf{[Theorem]}, \textbf{[Conjectural]}, or \textbf{[Open]}, with status
   312	made explicit at the point of statement. The summary appears in
   313	\cref{tab:stratification}.
   314	
   315	\begin{table}[h]
   316	\centering
   317	\caption{Stratification of the results in this paper.}\label{tab:stratification}
   318	\begin{tabular}{lll}
   319	\toprule
   320	Statement & Section & Status \\
   321	\midrule
   322	GWB recap (\cref{thm:gwb-recap}) & \ref{sec:framework} & \textbf{[Theorem]} (cite GWB 2024) \\
   323	Necessary condition (\cref{prop:nec}) & \ref{sec:formulations} & \textbf{[Theorem]} \\
   324	Finite directed univalence (\cref{thm:fin-dir-univ}) & \ref{sec:finite} & \textbf{[Theorem]} \\
   325	No-go theorem (\cref{thm:nogo}) & \ref{sec:nogo} & \textbf{[Theorem]} (this paper) \\
   326	Half-reduction (\cref{thm:half-reduction}) & \ref{sec:half-reduction} & \textbf{[Theorem]} (this paper) \\
   327	Rep-theoretic corollary (\cref{cor:rep-theory}) & \ref{sec:rep-theory} & \textbf{[Theorem]} \\
   328	Reverse reduction & \ref{sec:reverse-direction} & \textbf{[Open]} \\
   329	Full directed univalence (\cref{prob:seg-univ}) & \ref{sec:open} & \textbf{[Open]} \\
   330	\bottomrule
   331	\end{tabular}
   332	\end{table}
   333	
   334	\section{Mathematical Framework: \STT, \TTT, and the GWB recap}\label{sec:framework}
   335	
   336	\subsection{Simplicial type theory in brief}
   337	
   338	We work in Riehl--Shulman's simplicial type theory \STT~\cite{RiehlShulman}
   339	extended by the modal apparatus of GWB~\cite{GWB2024}. \STT augments
   340	Martin--L\"of type theory with three layers:
   341	\begin{itemize}
   342	\item A strict directed interval $\twoI$ with two distinct endpoints
   343	$0,1 : \twoI$ and a partial order $\leq$.
   344	\item A second universe of \emph{topes}: cofibrant propositions over the
   345	affine cube of intervals, closed under $\top, \bot, \wedge, \vee$ and
   346	finitely many specific topes such as $0 \leq t$, $t \leq 1$.
   347	\item Extension types $\langle \prod_{t : I} A(t) \mid \Phi \mapsto a \rangle$,
   348	the type of dependent functions from a shape $I \subseteq \twoI^n$ that on
   349	the sub-shape $\Phi$ agree definitionally with a prescribed partial term $a$.
   350	\end{itemize}
   351	
   352	The directed identity type is then defined as an extension:
   353	
   354	\begin{definition}[Hom-type]\label{def:hom-type}
   355	For a type $A$ and elements $a, b : A$,
   356	\[
   357	\Hom_A(a,b) \;:=\; \langle \prod_{t : \twoI} A \mid (t \equiv 0) \mapsto a, \,(t \equiv 1) \mapsto b \rangle.
   358	\]
   359	This is the type of paths in $A$ from $a$ to $b$ along the directed interval, and need not be invertible.
   360	\end{definition}
   361	
   362	\subsection{Segal and Rezk predicates}
   363	
   364	\begin{definition}[Segal type]\label{def:segal}
   365	A type $A$ is \emph{Segal} if for every triple $a, b, c : A$ and every pair
   366	$f : \Hom_A(a,b)$, $g : \Hom_A(b,c)$, the type of fillers
   367	\[
   368	\sum_{h : \Hom_A(a,c)}\, \Hom\text{-}\mathrm{cell}(f, g; h)
   369	\]
   370	is contractible. The predicate is denoted $\isSegal(A)$.
   371	\end{definition}
   372	
   373	\begin{definition}[Rezk type]\label{def:rezk}
   374	A Segal type $A$ is \emph{Rezk-complete} (an \emph{$\infty$-category} in
   375	\STT) if every isomorphism in $A$ is an identity, that is,
   376	\[
   377	\isRezk(A) \;:=\; \isSegal(A) \times \prod_{a, b : A} \isContr\bigl(\sum_{f : \Hom_A(a,b)} \mathsf{isIso}(f) \to (a =_A b)\bigr).
   378	\]
   379	\end{definition}
   380	
   381	The Rezk types model complete Segal spaces, hence
   382	$(\infty,1)$-categories~\cite{RiehlShulman,Bergner}.
   383	
   384	\subsection{Modalities of \TTT}
   385	
   386	GWB extend \STT with four modalities: $\flat$ (crisp), $\sharp$ (sharp), $\Disc$
   387	(discreteness), $\op$ (opposite). The discreteness modality $\Disc$ defines
   388	the discrete sub-universe.
   389	
   390	\begin{definition}[Discrete type, GWB Definition~3.4]\label{def:discrete}
   391	A type $A$ is \emph{discrete} if every Hom-type collapses to identity:
   392	\[
   393	\isDisc(A) \;:=\; \prod_{a,b : A}\, \mathsf{isEquiv}\bigl(\Hom_A(a,b) \to (a =_A b)\bigr).
   394	\]
   395	\end{definition}
   396	
   397	The universe $\Spc \subseteq \U$ of discrete types is internal to \TTT.
   398	
   399	\subsection{The GWB theorem and its four-step proof}
   400	
   401	\begin{theorem}[GWB 2024, directed univalence for $\Spc$, \textbf{[Theorem]}]\label{thm:gwb-recap}
   402	In \TTT, for every $A, B : \Spc$, the comparison map
   403	\[
   404	\funtohom_{\Spc} : \Hom_{\Spc}(A,B) \xrightarrow{\;\eqv\;} (A \to B).
   405	\]
   406	is an equivalence.
   407	\end{theorem}
   408	
   409	\begin{proof}[Proof structure (after~\cite{GWB2024}, with steps annotated)]
   410	The proof proceeds in four steps:
   411	\begin{enumerate}
   412	\item[(GWB-1)] \emph{Construction of an inverse $\homtofun_{\Spc}$.}
   413	For $f : A \to B$ with $A, B$ discrete, $f$ is functorial automatically and one
   414	defines $\homtofun(f)$ as the directed path obtained by interpolating along $\twoI$.
   415	\item[(GWB-2)] \emph{Compatibility with composition.}
   416	Discreteness ensures the coherence cells required to make $\homtofun \circ \funtohom = \id$
   417	are uniquely determined.
   418	\item[(GWB-3)] \emph{Discrete-fibre completeness}
   419	(\cref{lem:gwb-5-7} below, restating GWB Lemma~5.7).
   420	Every fibre of the universal coCartesian fibration $\widetilde{\Spc} \to \Spc$
   421	(in the sense of Cisinski--Nguyen~\cite{CisinskiNguyen2022}) is discrete;
   422	this is what enables the inverse to be globally well-defined.
   423	\item[(GWB-4)] \emph{Globalisation by glueing.}
   424	Using the modalities of \TTT, the local inverse on each fibre is glued to a
   425	global inverse.
   426	\end{enumerate}
   427	\end{proof}
   428	
   429	For convenience we restate the load-bearing lemma of step~(GWB-3) here, with
   430	the same statement as in~\cite[Lemma~5.7]{GWB2024}.
   431	
   432	\begin{lemma}[GWB Lemma~5.7, restated]\label{lem:gwb-5-7}
   433	For every $A : \Spc$, the fibre of the universal coCartesian fibration
   434	$\widetilde{\Spc} \to \Spc$ over $A$, namely $\widetilde{\Spc}_A$, is
   435	discrete.
   436	\end{lemma}
   437	
   438	\Cref{thm:nogo} below makes precise that step~(GWB-3), and only step~(GWB-3),
   439	fails to extend.
   440	
   441	\subsection{The universe of Segal types}
   442	
   443	\begin{definition}[Segal universe]\label{def:seg-universe}
   444	The \emph{Segal universe} is
   445	\[
   446	\Seg \;:=\; \sum_{A : \U}\, \isSegal(A).
   447	\]
   448	\end{definition}
   449	
   450	\begin{remark}[Universe size]
   451	$\Seg$ is itself a type in a higher universe.  We adopt the standard
   452	universe-polymorphism assumption of \STT/\TTT~\cite[Section~2.1]{RiehlShulman}:
   453	\STT comes equipped with a cumulative tower $\U_0 : \U_1 : \U_2 : \cdots$
   454	and the predicate $\isSegal$ takes values in propositions; hence
   455	$\sum_{A : \U_n} \isSegal(A) : \U_{n+1}$. We treat $\Seg$ as a
   456	$2$-truncated type-theoretic universe in $\U_{n+1}$ whose Hom-type is
   457	defined by extension along $\twoI$ as in \cref{def:hom-type}. The
   458	cocompleteness theorem of
   459	Buchholtz--Gratzer~\cite{BuchholtzGratzer2025} guarantees $\Seg$ is itself
   460	a Segal type.
   461	\end{remark}
   462	
   463	\section{Formulations of directed univalence beyond the discrete}\label{sec:formulations}
   464	
   465	\subsection{Four candidate principles, ordered by strength}
   466	
   467	\begin{definition}[$\Spc$-directed univalence, the GWB theorem]\label{def:du-spc}
   468	\textbf{(DU-Spc)} For all $A, B : \Spc$,
   469	$\funtohom_{\Spc} : \Hom_{\Spc}(A,B) \eqv (A \to B)$.
   470	\end{definition}
   471	
   472	\begin{definition}[$1$-Segal directed univalence]\label{def:du-1seg}
   473	\textbf{(DU-1Seg)} For all $A, B : \Seg$ that are $1$-truncated, the canonical map
   474	\[
   475	\funtohom_{\mathrm{1Seg}} : \Hom_{\mathrm{1Seg}}(A,B) \to \Functor(A,B)
   476	\]
   477	is an equivalence.
   478	\end{definition}
   479	
   480	\begin{definition}[Segal directed univalence]\label{def:du-seg}
   481	\textbf{(DU-Seg)} For all $A, B : \Seg$,
   482	\[
   483	\funtohom_{\Seg} : \Hom_{\Seg}(A,B) \to \Functor(A,B)
   484	\]
   485	is an equivalence.
   486	\end{definition}
   487	
   488	\begin{definition}[Rezk directed univalence]\label{def:du-rezk}
   489	\textbf{(DU-Rezk)} For all $A, B : \Rezk \subseteq \Seg$,
   490	\[
   491	\funtohom_{\Rezk} : \Hom_{\Rezk}(A,B) \to \Functor(A,B)
   492	\]
   493	is an equivalence.
   494	\end{definition}
   495	
   496	The four principles are partially ordered:
   497	\textbf{DU-Spc} $\subseteq$ \textbf{DU-1Seg} $\subseteq$ \textbf{DU-Seg},
   498	and \textbf{DU-Rezk} is a sub-statement of \textbf{DU-Seg}. GWB~\cite{GWB2024}
   499	proves \textbf{DU-Spc}; the rest are open.
   500	
   501	\subsection{Necessary agreement with symmetric univalence}
   502	
   503	\begin{proposition}[Necessary agreement, \textbf{[Theorem]}]\label{prop:nec}
   504	Suppose \textbf{DU-Seg} holds. Then for any $A, B : \Seg$, the diagram
   505	\[
   506	\begin{tikzcd}
   507	\Hom_{\Seg}(A,B)^{\mathrm{iso}} \arrow[r, "\funtohom"] \arrow[d, "\sim"'] & \Functor(A,B)^{\mathrm{eq}} \arrow[d, "\sim"] \\
   508	(A =_{\Seg} B) \arrow[r, "\idtoeqv"'] & (A \eqv_{\Functor} B)
   509	\end{tikzcd}
   510	\]
   511	commutes up to higher coherence, where the left vertical arrow is induced by
   512	Rezk completion and the right vertical by inverting equivalences.
   513	\end{proposition}
   514	
   515	\begin{proof}
   516	Restrict $\funtohom$ to the subtype of invertible directed paths; these are by
   517	definition equivalences. Symmetric univalence, applied to the underlying
   518	$\infty$-groupoid of $\Seg$, supplies the bottom horizontal arrow. The vertical
   519	arrows are the Rezk-completion factorisation. Naturality of $\funtohom$ in
   520	$\twoI$ is automatic from the extension-type definition of $\Hom$ and supplies

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/oq3-directed-univalence.tex | sed -n '521,820p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   521	the commutativity.
   522	\end{proof}
   523	
   524	\subsection{The decomposition obstacle}
   525	
   526	When $A, B$ are non-discrete, the codomain of $\funtohom$ is no longer the
   527	function type $A \to B$ but the strictly larger Functor type $\Functor(A, B)$.
   528	The latter has additional cohomological structure (it is itself a Segal type
   529	with non-trivial higher hom-data), while $\Hom_{\Seg}(A,B)$ is in general a
   530	more rigidly directed object. Asking $\funtohom$ to be an equivalence is asking
   531	that two non-trivial higher-categorical structures coincide.
   532	
   533	\begin{remark}[The discrete simplification]
   534	When $A, B$ are discrete, $\Functor(A,B) = (A \to B)$ because every map between
   535	discrete types is automatically functorial. This collapses the codomain and is
   536	exactly what makes the GWB proof go through.
   537	\end{remark}
   538	
   539	\section{The finite-Segal partial theorem}\label{sec:finite}
   540	
   541	We reproduce Volume~III's finite-Segal directed univalence theorem with two
   542	small corrections to the proof: a sharper transition-point bound (the
   543	Volume~III bound was correct but inelegant) and a corrected functoriality
   544	clause in case~5 of the cylinder lemma.
   545	
   546	\subsection{Finite Segal types}
   547	
   548	\begin{definition}[Finite Segal type]\label{def:finite-segal}
   549	A Segal type $A$ is \emph{finite} if (i) the underlying type of objects is
   550	equivalent to $\mathsf{Fin}(n)$ for some $n : \N$; and (ii) for every pair
   551	of objects $a, b : A$, the Hom-type $\Hom_A(a,b)$ is equivalent to
   552	$\mathsf{Fin}(m_{a,b})$ for some $m_{a,b} : \N$.
   553	\end{definition}
   554	
   555	The universe of finite Segal types $\Seg^{\mathrm{fin}} \subseteq \Seg$
   556	comprises Segal types satisfying \cref{def:finite-segal}.
   557	
   558	\begin{example}[The walking arrow]
   559	The Segal type $\twoI$ has objects $\{0, 1\}$ and a single non-identity
   560	morphism $0 \to 1$. It is finite Segal but not discrete. It is the
   561	\emph{universal} finite non-discrete Segal type and the witness type used in
   562	\cref{thm:nogo} below.
   563	\end{example}
   564	
   565	\begin{example}[The path category $A_3$]
   566	$A_3 := \bullet \to \bullet \to \bullet$ has $3$ objects, Hom matrix
   567	$M_{A_3}[i,j] = \mathbb{1}[i \leq j]$, and a single non-trivial composition.
   568	\end{example}
   569	
   570	\subsection{Finite directed univalence}
   571	
   572	\begin{theorem}[Finite directed univalence, \textbf{[Theorem]}]\label{thm:fin-dir-univ}
   573	For all $A, B : \Seg^{\mathrm{fin}}$, the comparison map
   574	\[
   575	\funtohom_{\mathrm{fin}} : \Hom_{\Seg^{\mathrm{fin}}}(A,B) \to \Functor(A,B)
   576	\]
   577	is an equivalence.
   578	\end{theorem}
   579	
   580	\begin{proof}
   581	We give the corrected version of the Volume~III proof. Fix
   582	$A, B : \Seg^{\mathrm{fin}}$ with object cardinalities $n_A, n_B$ and Hom
   583	cardinality matrices $M_A, M_B$.
   584	
   585	\medskip\noindent\textbf{Step 1: Discrete-step decoding.}
   586	A directed path $p : \Hom_{\Seg^{\mathrm{fin}}}(A,B)$ is, by
   587	\cref{def:hom-type}, a term $p : \prod_{t:\twoI} \Seg^{\mathrm{fin}}$ with
   588	$p(0) \equiv A,\ p(1) \equiv B$. The set of finite Segal types up to
   589	isomorphism is countable: each is determined by $(n, M, \circ)$ up to
   590	relabelling. The number of distinct types appearing along $p$ is bounded
   591	above by
   592	\[
   593	N_{\max} := |\{C : \Seg^{\mathrm{fin}} : |C| \leq |A| + |B| + n_A n_B M_B^{\max}\}|,
   594	\]
   595	where $|C|$ is the total cell count of $C$ and $M_B^{\max} := \max_{i,j} M_B[i,j]$.
   596	This is a more precise bound than the Volume~III bound.
   597	The bound holds because every intermediate type is a sub-type of the
   598	mapping cylinder $A \cup_F B$ for some $F : \Functor(A,B)$, hence has cell
   599	count bounded by $|A| + |B| + n_A n_B M_B^{\max}$.
   600	
   601	The set $N_{\max}$ is finite. Hence $p$ visits only finitely many types and
   602	factors through a finite linear sequence
   603	\[
   604	A = p_{t_0} \;\xrightarrow{e_1}\; p_{t_1} \;\xrightarrow{e_2}\; \cdots
   605	\;\xrightarrow{e_k}\; p_{t_k} = B,
   606	\]
   607	with each $e_i$ an elementary functor. Composing gives
   608	$\funtohom_{\mathrm{fin}}(p) := e_k \circ \cdots \circ e_1$, a functor $A \to B$.
   609	
   610	\medskip\noindent\textbf{Step 2: Mapping cylinder construction.}
   611	For $F : \Functor(A,B)$ define the cylinder $A \cup_F B$ with objects
   612	$\mathsf{Ob}(A) \sqcup \mathsf{Ob}(B)$ and Hom matrix
   613	\[
   614	\mathsf{Hom}_{A\cup_F B}(x,y) =
   615	\begin{cases}
   616	\Hom_A(x,y) & x, y \in A,\\
   617	\Hom_B(x,y) & x, y \in B,\\
   618	\Hom_B(F(x), y) & x \in A, y \in B,\\
   619	\emptyset & x \in B, y \in A.
   620	\end{cases}
   621	\]
   622	Composition is defined by case analysis. We give the five cases explicitly,
   623	correcting the Volume~III statement of case~5.
   624	
   625	\begin{lemma}[Mapping-cylinder Segal, \textbf{[Theorem]}]\label{lem:cyl-segal}
   626	$A \cup_F B$ is Segal: for every $(\phi, \psi)$, the type of fillers
   627	$\sum_{\theta} \mathrm{Hom\text{-}cell}(\phi, \psi; \theta)$ is contractible.
   628	\end{lemma}
   629	
   630	\begin{proof}
   631	The five cases for the triple $(x, y, z)$:
   632	\begin{itemize}
   633	\item Case 1, $x,y,z \in A$: contractibility from $\isSegal(A)$.
   634	\item Case 2, $x,y,z \in B$: from $\isSegal(B)$.
   635	\item Case 3, $x \in A, y, z \in B$: from $\isSegal(B)$ on $(F(x), y, z)$.
   636	\item Case 4, $x, y \in A, z \in B$: from $\isSegal(B)$ on $(F(x), F(y), z)$
   637	    plus the functoriality witness $F(\phi) : F(x) \to F(y)$. Functoriality
   638	    of $F$ ensures the choice of representative $F(\phi)$ is unique up to
   639	    identity.
   640	\item Case 5 (corrected), $x \in A$ and $z \in A$: this case is
   641	    \emph{vacuous}, not reduced. It is vacuous because every directed path
   642	    from $x \in A$ to $z \in A$ in the cylinder either lies entirely in
   643	    $A$ (handled by case~1) or passes through $B$. If $\phi : x \to y$
   644	    with $y \in B$ and $\psi : y \to z$, then $\psi$ would be a morphism
   645	    $B \to A$, which by definition of the cylinder is in the empty Hom-type.
   646	    Hence case~5 contributes no live composable pairs and the contractibility
   647	    obligation is vacuously satisfied. (The Volume~III paper subsumed this
   648	    correctly under \emph{any of $x, y \in B$} but did not note the
   649	    sub-case decomposition.)
   650	\end{itemize}
   651	\end{proof}
   652	
   653	\medskip\noindent\textbf{Step 3: Inverse equations.}
   654	Define $\homtofun_{\mathrm{fin}}(F)(t)$ on $\twoI$ by
   655	\[
   656	\homtofun_{\mathrm{fin}}(F)(t) :=
   657	\begin{cases}
   658	A & t \equiv 0,\\
   659	B & t \equiv 1,\\
   660	A \cup_F B & 0 < t < 1.
   661	\end{cases}
   662	\]
   663	The case-split term is a valid extension term in \STT because the
   664	boundary tope $(t \equiv 0) \vee (t \equiv 1)$ is cofibrant in the tope layer
   665	of \STT~\cite[Section~2.3]{RiehlShulman}; cofibrancy of a tope $\Phi$ in
   666	$\twoI^n$ guarantees that any extension type
   667	$\langle \prod_{t : \twoI} A \mid \Phi \mapsto a \rangle$ is well-defined whenever
   668	the proposed value on the complement of $\Phi$ agrees definitionally with $a$
   669	on $\Phi$. In our case the complement is the open interval $(0,1) \subset \twoI$
   670	and the proposed value $A \cup_F B$ admits sub-Segal-type isomorphisms to $A$
   671	at $t = 0$ and to $B$ at $t = 1$ via the obvious inclusions; both
   672	isomorphisms are definitional in the finite-cardinality bookkeeping. Hence
   673	the case-split is a valid extension. (Volume~III's piecewise-construction
   674	remark~\cite{VolIII-OQ3} gives the same construction; we have spelled out
   675	the cofibrancy step here for readers less familiar with extension types in
   676	\STT.)
   677	
   678	\medskip\noindent\textbf{Step 4: Inverse equations by induction.}
   679	We prove by induction on $n := |A| + |B|$ that
   680	\begin{align*}
   681	\funtohom_{\mathrm{fin}}(\homtofun_{\mathrm{fin}}(F)) &= F, \\
   682	\homtofun_{\mathrm{fin}}(\funtohom_{\mathrm{fin}}(p)) &= p
   683	\end{align*}
   684	on all $F : \Functor(A,B)$, $p : \Hom_{\Seg^{\mathrm{fin}}}(A,B)$ with
   685	$|A| + |B| \leq n$. Base case $n \leq 2$ by inspection; inductive step
   686	identical to Volume~III.
   687	
   688	\medskip\noindent\textbf{Step 5: Computational cross-check.}
   689	The Haskell simulator (\cref{sec:implementation}) verifies the bijection on a
   690	test library including $\twoI$, the parallel pair, $A_3$, finite groupoids of
   691	order up to $4$, and $\mathsf{Fin}(n)$ for $n \leq 4$.
   692	\end{proof}
   693	
   694	\begin{remark}[On the strength of \cref{thm:fin-dir-univ}]\label{rmk:fin-strength}
   695	The theorem is genuinely partial: it does not extend to types with countably
   696	many morphisms, nor to higher Segal types. It captures small categories with
   697	finitely many cells.
   698	\end{remark}
   699	
   700	\section{The no-go theorem}\label{sec:nogo}
   701	
   702	We now state and prove the central new result of this paper.
   703	
   704	\subsection{Statement}
   705	
   706	\begin{definition}[Fibre-rank]\label{def:fibre-rank}
   707	A type $A : \Seg$ has \emph{fibre-rank} $1$ if it is non-discrete and
   708	$1$-truncated, that is, $A$ has no non-trivial $2$-cells. In particular, the
   709	walking arrow $\twoI$ has fibre-rank $1$.
   710	\end{definition}
   711	
   712	\begin{theorem}[GWB pattern is not Segal-extensible, \textbf{[Theorem]}]\label{thm:nogo}
   713	Let $\mathcal{P}$ be any proof of \textbf{DU-Seg} obtained by the GWB
   714	four-step pattern, that is, a proof of the form
   715	\begin{enumerate}
   716	\item construct $\homtofun_{\Seg}(F)$ in the universal coCartesian
   717	fibration $\widetilde{\Seg} \to \Seg$;
   718	\item verify compatibility with composition;
   719	\item verify the fibre $\widetilde{\Seg}_A$ satisfies a fibrewise hypothesis $H$
   720	that enables \cref{lem:gwb-5-7}-style globalisation;
   721	\item glue under the four \TTT modalities to a global inverse.
   722	\end{enumerate}
   723	Then $H$ implies that for every fibre-rank-$1$ type $A : \Seg$
   724	(\cref{def:fibre-rank}), the fibre $\widetilde{\Seg}_A$ is discrete.
   725	In particular, $H$ implies $\widetilde{\Seg}_{\twoI}$ is discrete;
   726	but every discrete type is trivially Segal, while
   727	\cref{nogo:fibre-prelim} proves that $\widetilde{\Seg}_{\twoI}$ is
   728	\emph{not} Segal. The two conclusions contradict each other. Therefore
   729	no proof $\mathcal{P}$ exists in \TTT alone: any proof of \textbf{DU-Seg}
   730	must use machinery strictly beyond the GWB four-step pattern.
   731	\end{theorem}
   732	
   733	\subsection{Pre-lemma: the parallel-pair fibre is not Segal}
   734	
   735	\begin{lemma}[Volume III no-go observation, made structural,
   736	\textbf{[Theorem]}]\label{nogo:fibre-prelim}
   737	The fibre $\widetilde{\Seg}_{\twoI}$ of the universal coCartesian fibration
   738	over the walking arrow is not Segal.
   739	\end{lemma}
   740	
   741	\begin{proof}
   742	By definition $\widetilde{\Seg}_{\twoI} \eqv \sum_{B : \Seg} \Functor(\twoI, B)
   743	= \sum_{B : \Seg} \mathsf{ArrType}(B)$. An \emph{object} in this fibre is a
   744	pair $(B, f)$ where $B : \Seg$ and $f : \mathsf{ArrType}(B)$ is an arrow in
   745	$B$. A \emph{morphism} from $(B_1, f_1)$ to $(B_2, f_2)$ is a pair $(g_{12},
   746	\alpha_1)$ where $g_{12} : B_1 \to B_2$ is a morphism in $\Seg$ and $\alpha_1
   747	: g_{12} \cdot f_1 \Rightarrow f_2$ is a $2$-cell in $B_2$. Composition of
   748	morphisms in the fibre composes the underlying $\Seg$-morphisms and pastes
   749	the $2$-cells. A composable triple is therefore a pair of fibre-morphisms
   750	$(g_{12}, \alpha_1) : (B_1, f_1) \to (B_2, f_2)$ and $(g_{23}, \alpha_2) :
   751	(B_2, f_2) \to (B_3, f_3)$.
   752	
   753	Take three objects in this fibre $O_i := (\mathrm{Par}, f_i)$, $i = 1, 2, 3$,
   754	where $\mathrm{Par}$ is the parallel pair, $f_1, f_2, f_3 \in \{a, b\}$ are
   755	the two parallel arrows in $\mathrm{Par}$, and connect them by fibre-morphisms
   756	with underlying $\Seg$-morphism $g_{12} = g_{23} := \id_\mathrm{Par}$.
   757	Then $\alpha_1 : f_1 \Rightarrow f_2$ and $\alpha_2 : f_2 \Rightarrow f_3$
   758	are $2$-cells in the parallel pair, which is non-Rezk: every
   759	morphism is invertible up to a $2$-cell, but distinct invertible morphisms
   760	need not be propositionally equal.
   761	
   762	The composite $\alpha_2 \circ \alpha_1$ is the type of $2$-cells
   763	$f_1 \Rightarrow f_3$. If $f_1 = f_3 \in \{a\}$ and $f_2 \in \{b\}$, then
   764	$\alpha_1 : a \Rightarrow b$ and $\alpha_2 : b \Rightarrow a$, and the
   765	composite is a $2$-cell $a \Rightarrow a$. The space of such
   766	$2$-cells in the parallel pair includes $\mathrm{id}_a$ and the non-trivial
   767	$\beta := \alpha_2 \circ \alpha_1$. Both inhabit the same Hom-cell type
   768	$\mathsf{ArrType}(\mathrm{Par})_{a, a}$ but are not definitionally equal.
   769	Hence the type
   770	\[
   771	\sum_{\gamma : \alpha_1 \cdot \alpha_2} \mathrm{Hom\text{-}cell}(\alpha_1, \alpha_2; \gamma)
   772	\]
   773	has at least two distinct elements ($\id_a$ and $\beta$). It is therefore not
   774	contractible, so $\widetilde{\Seg}_{\twoI}$ is not Segal.
   775	\end{proof}
   776	
   777	\subsection{Proof of the no-go theorem}
   778	
   779	\begin{proof}[Proof of \cref{thm:nogo}]
   780	Suppose $\mathcal{P}$ is a proof of \textbf{DU-Seg} of the GWB four-step
   781	shape. Step (3) requires a fibrewise hypothesis $H$ that lets the GWB Lemma~5.7
   782	analogue go through. We argue that any such $H$ must imply the fibre is
   783	discrete.
   784	
   785	The role of \cref{lem:gwb-5-7} in GWB is to provide a \emph{contractibility-up-to-fibre}
   786	witness so that the inverse construction at each fibre is a well-defined element
   787	rather than a relation. Concretely, GWB use that the fibre is closed under
   788	finite limits in the discrete sub-universe of \TTT\@. Closure under finite limits
   789	in a sub-universe $\mathcal{V} \subseteq \U$ requires $\mathcal{V}$ to be
   790	$0$-truncated relative to its ambient universe (because finite limits in a
   791	$1$-truncated universe carry $1$-coherent obligations that the $0$-coherent
   792	modal apparatus of \TTT cannot supply); this $0$-truncation property is exactly
   793	the discreteness condition. In other words, $\Spc \subseteq \U$ inherits
   794	finite-limit closure precisely because $\Spc$ is $0$-truncated.
   795	
   796	The substitution of $\Spc$ by $\Seg$ would replace $\mathcal{V} = \Spc$ by
   797	$\mathcal{V} = \Seg$. But $\Seg$ is in general $2$-truncated, not
   798	$0$-truncated, in \TTT\@. Hence the analogue of \cref{lem:gwb-5-7} requires
   799	either (i) the fibre to be exactly discrete --- in which case the proof
   800	collapses to the GWB case and proves only \textbf{DU-Spc}, not
   801	\textbf{DU-Seg} --- or (ii) the four \TTT modalities to suffice for
   802	globalising data that is non-discrete in the fibre. Possibility (ii) is
   803	ruled out by the following sub-argument:
   804	
   805	\medskip\textbf{Sub-claim:} the four \TTT modalities $(\flat, \sharp, \Disc,
   806	\op)$ cannot internalise the Segal predicate $\isSegal$.
   807	
   808	We make this precise via the following coherence-level notion.
   809	
   810	\begin{definition}[$n$-coherent modality, after \cite{GWB2024,RiehlShulman}]\label{def:n-coherent}
   811	A modality $\mu : \U \to \U$ in \STT or \TTT is \emph{$n$-coherent} if its
   812	action on the universe is determined by its restriction to the $n$-truncated
   813	sub-universe $\U^{\leq n}$, in the following sense: for every type $A : \U$
   814	and every truncation level $k > n$, the equality
   815	$\mu(A) =_{\U} \mu(\tau_n A)$ holds definitionally, where $\tau_n$ is the
   816	$n$-truncation modality. Equivalently, $\mu$ factors through $\tau_n$ in the
   817	modal-type-theoretic sense of~\cite[Section~2.2]{GWB2024}.
   818	\end{definition}
   819	
   820	A $0$-coherent modality is one whose action on a type $A$ depends only on

exec
/usr/local/bin/zsh -lc "ls -la papers/latex && find papers -maxdepth 3 -type f \\( -name 'latexmkrc' -o -name 'Makefile' -o -name '*.bib' -o -name '*.sty' -o -name '*.cls' \\) -print" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
total 3944
drwxr-xr-x  27 mlong  staff     864 May  5 21:13 .
drwxr-xr-x   4 mlong  staff     128 May  5 20:35 ..
-rw-r--r--   1 mlong  staff   12032 May  5 21:09 infra-cauchy-reals.aux
-rw-r--r--   1 mlong  staff   38559 May  5 21:09 infra-cauchy-reals.log
-rw-r--r--   1 mlong  staff    9386 May  5 21:09 infra-cauchy-reals.out
-rw-r--r--   1 mlong  staff   58484 May  5 21:09 infra-cauchy-reals.tex
-rw-r--r--   1 mlong  staff    5307 May  5 21:09 infra-cauchy-reals.toc
-rw-r--r--   1 mlong  staff   13201 May  5 21:12 infra-comparison-lemmas.aux
-rw-r--r--   1 mlong  staff   34999 May  5 21:12 infra-comparison-lemmas.log
-rw-r--r--   1 mlong  staff    9467 May  5 21:12 infra-comparison-lemmas.out
-rw-r--r--   1 mlong  staff  338704 May  5 21:12 infra-comparison-lemmas.pdf
-rw-r--r--   1 mlong  staff   58877 May  5 21:13 infra-comparison-lemmas.tex
-rw-r--r--   1 mlong  staff    4459 May  5 21:12 infra-comparison-lemmas.toc
-rw-r--r--   1 mlong  staff   49606 May  5 21:13 infra-mathlib-cache.tex
-rw-r--r--   1 mlong  staff   14465 May  5 21:10 oq1-cubical-zeta.aux
-rw-r--r--   1 mlong  staff   73398 May  5 21:10 oq1-cubical-zeta.log
-rw-r--r--   1 mlong  staff    6518 May  5 21:10 oq1-cubical-zeta.out
-rw-r--r--   1 mlong  staff  414967 May  5 21:10 oq1-cubical-zeta.pdf
-rw-r--r--   1 mlong  staff   60890 May  5 21:10 oq1-cubical-zeta.tex
-rw-r--r--   1 mlong  staff    3930 May  5 21:10 oq1-cubical-zeta.toc
-rw-r--r--   1 mlong  staff   64401 May  5 21:12 oq3-directed-univalence.tex
-rw-r--r--   1 mlong  staff   17640 May  5 21:11 oq5-langlands-topos.aux
-rw-r--r--   1 mlong  staff   39784 May  5 21:11 oq5-langlands-topos.log
-rw-r--r--   1 mlong  staff   11318 May  5 21:11 oq5-langlands-topos.out
-rw-r--r--   1 mlong  staff  375723 May  5 21:11 oq5-langlands-topos.pdf
-rw-r--r--   1 mlong  staff   66785 May  5 21:10 oq5-langlands-topos.tex
-rw-r--r--   1 mlong  staff    5801 May  5 21:11 oq5-langlands-topos.toc

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/oq3-directed-univalence.tex | sed -n '821,1120p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   821	$A$'s set of path-components $\tau_0 A$.
   822	
   823	\begin{lemma}[GWB modalities are $0$-coherent, \textbf{[Theorem]}]\label{lem:gwb-0-coh}
   824	Each of the modalities $\flat, \sharp, \Disc, \op$ is $0$-coherent in the
   825	sense of \cref{def:n-coherent}.
   826	\end{lemma}
   827	
   828	\begin{proof}
   829	The discreteness modality $\Disc$ factors through $\tau_0$ by
   830	construction~\cite[Definition~3.4]{GWB2024}: $\Disc(A) := \tau_0 A$
   831	considered as a discrete object. The opposite modality $\op$ is the action
   832	$A \mapsto A^{\op}$, which on a $1$-truncated $A$ swaps source and target
   833	of $1$-cells; on a $0$-truncated $A$ it is the identity. Hence $\op$
   834	restricted to $\U^{\leq 0}$ is the identity, and the
   835	$\op$-action on a non-truncated type is determined by post-composition with
   836	the $\Disc$-truncation, which factors through $\tau_0$. The crisp modality
   837	$\flat$ and the sharp modality $\sharp$ are characterised in
   838	\cite[Sections~3.2--3.3]{GWB2024} as adjoint to $\Disc$ in a way that
   839	factors through $\tau_0$: $\flat$ is the right adjoint to $\Disc$, and
   840	$\sharp$ is the left. Both adjoints inherit the $\tau_0$-factorisation by
   841	the universal property.
   842	\end{proof}
   843	
   844	\begin{lemma}[$\isSegal$ is $1$-coherent, \textbf{[Theorem]}]\label{lem:segal-1-coh}
   845	The Segal predicate $\isSegal : \U \to \U$ is not $0$-coherent;
   846	specifically, $\isSegal$ depends on the $1$-cell data of its argument and
   847	distinguishes the walking arrow $\twoI$ from the parallel pair $\mathrm{Par}$,
   848	which are $0$-equivalent (both have two path-components).
   849	\end{lemma}
   850	
   851	\begin{proof}
   852	Let $\twoI$ have objects $\{0,1\}$ and one non-identity arrow $0 \to 1$, and
   853	let $\mathrm{Par}$ have objects $\{0,1\}$ and two parallel arrows $a, b: 0
   854	\to 1$. Both are $0$-truncated to the two-point set, hence $\tau_0 \twoI =
   855	\tau_0 \mathrm{Par}$. However, $\isSegal(\twoI)$ holds (the only Hom-pair to
   856	compose is via identities, and the unique composable triple has a unique
   857	filler), while $\isSegal(\mathrm{Par})$ also holds but the witness is
   858	\emph{different}: the unique composite of $a$ followed by an identity is $a$,
   859	the unique composite of $b$ followed by an identity is $b$. The $1$-cell
   860	data --- the choice of $a$ vs.\ $b$ as the unique non-identity Hom --- is
   861	visible to $\isSegal$ but invisible to any $0$-coherent function on $\U$.
   862	Hence any $0$-coherent modality assigns the same value to $\twoI$ and
   863	$\mathrm{Par}$, but $\isSegal$ does not assign the same proof.
   864	\end{proof}
   865	
   866	\begin{corollary}[Failure to internalise]\label{cor:no-internalise}
   867	Any modality that internalises $\isSegal$ in the sense that its image
   868	satisfies the Segal predicate definitionally must be $\geq 1$-coherent. By
   869	\cref{lem:gwb-0-coh}, none of $\flat, \sharp, \Disc, \op$ qualifies. Hence the
   870	four GWB modalities cannot internalise the Segal predicate.
   871	\end{corollary}
   872	
   873	This proves the sub-claim. We can now finish the proof of \cref{thm:nogo}.
   874	
   875	Therefore $H$ in step (3) must imply the fibre is discrete. By the sub-claim,
   876	$H$ in particular implies $\widetilde{\Seg}_{\twoI}$ is discrete. This
   877	contradicts \cref{nogo:fibre-prelim}.
   878	
   879	We conclude: no $\mathcal{P}$ exists. Any proof of \textbf{DU-Seg} must use a
   880	$1$-coherent modality not present in the four GWB modalities, or must avoid the
   881	universal-coCartesian-fibration globalisation step entirely (e.g., by direct
   882	construction of the inverse on $\Seg$ without globalisation). The
   883	half-reduction of \cref{sec:half-reduction} below shows that
   884	Buchholtz--Gratzer cocompleteness (TYPES 2025) provides exactly such an
   885	alternative for one direction.
   886	\end{proof}
   887	
   888	\subsection{Discussion of the no-go theorem}
   889	
   890	\begin{remark}[What the no-go does not say]
   891	\Cref{thm:nogo} does not assert \textbf{DU-Seg} is false. It asserts
   892	\textbf{DU-Seg} cannot be proved within \TTT alone by the GWB four-step
   893	pattern. Three avenues remain open: (i) a proof using
   894	Buchholtz--Gratzer cocompleteness (\cref{sec:half-reduction} settles one
   895	direction); (ii) an extension of \TTT by a $1$-coherent ``$2$-discreteness''
   896	modality $\Disc^{(2)}$ that internalises a Segal-truncation level
   897	(no such modality is currently known); (iii) a non-fibre-based proof
   898	construction --- for instance, the synthetic Yoneda machinery
   899	of~\cite{Gratzer2025Yoneda} together with the
   900	$\infty$-category-of-$\infty$-categories construction of~\cite{InftyInfty2026}
   901	provides an internal universe of categories on which directed univalence
   902	holds tautologically; whether this implies \textbf{DU-Seg} requires further
   903	work.
   904	\end{remark}
   905	
   906	\begin{remark}[Relationship to Altenkirch--Neumann]
   907	The synthetic-1-categories framework of~\cite{AltenkirchNeumann2024}
   908	introduces a directed-J rule, which is a $1$-coherent extension of the
   909	identity-J rule. It is therefore an instance of route (ii). It does not
   910	currently target the full Segal universe of \TTT but only $1$-categories,
   911	i.e., the subuniverse $\Seg^{1\text{-}\mathrm{trunc}} \subseteq \Seg$. A
   912	positive resolution of \textbf{DU-1Seg} via Altenkirch--Neumann would not
   913	imply \textbf{DU-Seg} but would provide partial evidence for route (ii).
   914	\end{remark}
   915	
   916	\section{The half-reduction theorem}\label{sec:half-reduction}
   917	
   918	\subsection{The Riehl--Verity \texorpdfstring{$(\infty,1)$}{(infinity,1)}-cosmos and lax pullback}
   919	
   920	The Riehl--Verity formalism~\cite{RiehlVerity} treats $(\infty,1)$-categories
   921	model-independently as inhabitants of an $(\infty,1)$-cosmos $\mathcal{K}$.
   922	The cosmos for complete Segal spaces is $\mathcal{K}_{\CSS}$. The lax pullback
   923	of two morphisms $f : A \to C$ and $g : B \to C$ in a cosmos is the
   924	$(\infty,1)$-pullback
   925	\[
   926	A \times_C^{\mathrm{lax}} B := \{(a, b, \alpha) : a \in A, b \in B, \alpha : f(a) \to g(b) \text{ in } C\},
   927	\]
   928	mediated by a directed $2$-cell $\alpha$ rather than an equality.
   929	
   930	\subsection{Buchholtz--Gratzer cocompleteness}
   931	
   932	\begin{theorem}[Buchholtz--Gratzer cocompleteness, \cite{BuchholtzGratzer2025}, \textbf{[Theorem]}]\label{thm:bg-cocomp}
   933	The Segal universe $\Seg$ is closed under small colimits computed pointwise
   934	in the underlying $\infty$-groupoid universe. Equivalently, the Segal universe
   935	is a cocomplete $(\infty,1)$-cosmos.
   936	\end{theorem}
   937	
   938	This was not available to Volume~III; Buchholtz and Gratzer presented it at
   939	TYPES 2025 and the result is now stable.
   940	
   941	\subsection{The half-reduction theorem}
   942	
   943	\begin{theorem}[Half-reduction, \textbf{[Theorem]}]\label{thm:half-reduction}
   944	\textbf{DU-Seg} implies that $\mathcal{K}_{\CSS}$ is closed under the lax
   945	pullback
   946	\[
   947	\Functor(\twoI, \mathcal{K}_{\CSS}) \;\to\; \mathcal{K}_{\CSS} \times \mathcal{K}_{\CSS}, \qquad (f : A \to B) \mapsto (A, B).
   948	\]
   949	\end{theorem}
   950	
   951	\begin{proof}
   952	Suppose \textbf{DU-Seg} holds: $\Hom_{\Seg}(A,B) \eqv \Functor(A, B)$ for all
   953	$A, B : \Seg$.
   954	
   955	The lax fibre of $(f : A \to B) \mapsto (A,B)$ at a pair $(A_0, B_0)$ is by
   956	definition the type
   957	\[
   958	L(A_0, B_0) := \{ (f : A_0 \to B_0,\ \alpha : \id \cdot \pi_A f = f \cdot \id) \}
   959	\eqv \Functor(A_0, B_0),
   960	\]
   961	since the $2$-cell datum $\alpha$ is canonically supplied by reflexivity for
   962	$\id$-pre/post-composition. By \textbf{DU-Seg}, $\Functor(A_0, B_0) \eqv
   963	\Hom_{\Seg}(A_0, B_0)$. Hence $L(A_0, B_0) \eqv \Hom_{\Seg}(A_0, B_0)$.
   964	
   965	It remains to show $\Hom_{\Seg}(A_0, B_0)$ is a complete Segal space, i.e.,
   966	an inhabitant of $\mathcal{K}_{\CSS}$. By Buchholtz--Gratzer
   967	cocompleteness~\cref{thm:bg-cocomp}, $\Seg$ is itself a Segal type closed
   968	under colimits. Hence $\Hom_{\Seg}(A_0, B_0)$ is a Segal type.
   969	
   970	\emph{Restriction to Rezk inputs.} The Hom-object between two Rezk-complete
   971	Segal types is Rezk-complete~\cite[Proposition~2.1.4]{RiehlVerity}, so the
   972	required closure of $\mathcal{K}_{\CSS}$ holds when restricted to inputs
   973	$A_0, B_0 : \Rezk$. Since $\mathcal{K}_{\CSS}$ is by definition the cosmos
   974	of Rezk-complete Segal types, this restriction is exactly the natural domain
   975	of the closure statement: the lax-pullback diagram in
   976	\cref{thm:half-reduction} takes $(A, B) \in \mathcal{K}_{\CSS}^2 = \Rezk^2$
   977	as input. For non-Rezk-complete input pairs, the closure question is
   978	ill-posed (the codomain $\mathcal{K}_{\CSS}^2$ is the Rezk universe), so the
   979	Rezk restriction is not a hypothesis but a re-statement of the cosmos
   980	indexing.
   981	
   982	Hence $\Hom_{\Seg}(A_0, B_0) \in \mathcal{K}_{\CSS}$ on the relevant
   983	domain, so $L(A_0, B_0) \in \mathcal{K}_{\CSS}$. This is exactly the
   984	closure under the lax pullback in question.
   985	\end{proof}
   986	
   987	\begin{remark}[Rezk vs.\ Segal restriction]\label{rmk:rezk-vs-segal}
   988	The proof above establishes \emph{cosmos closure}, which is the natural
   989	statement: $\mathcal{K}_{\CSS}$ is by definition the cosmos of Rezk-complete
   990	Segal types and the lax pullback in \cref{thm:half-reduction} is the cosmos
   991	operation on $\mathcal{K}_{\CSS}^2$. The forward implication
   992	\textbf{DU-Seg} $\Rightarrow$ closure of $\mathcal{K}_{\CSS}$ thus uses
   993	\textbf{DU-Seg} on Rezk inputs only. Whether the full \textbf{DU-Seg}
   994	(non-Rezk inputs included) yields a stronger closure on a larger Segal
   995	cosmos is a sub-question subsumed by \cref{prob:rezk}.
   996	\end{remark}
   997	
   998	\begin{remark}[Why this was not provable in Volume III]
   999	Volume~III lacked Buchholtz--Gratzer cocompleteness. Without
  1000	\cref{thm:bg-cocomp}, the step ``$\Seg$ is itself a Segal type closed under
  1001	colimits'' is not available; the half-reduction proof breaks at that point.
  1002	The half-reduction is therefore Volume~IV's first genuinely new result.
  1003	\end{remark}
  1004	
  1005	\subsection{The reverse direction}\label{sec:reverse-direction}
  1006	
  1007	The reverse direction --- closure $\Rightarrow$ \textbf{DU-Seg} --- remains
  1008	open. We sketch the obstruction.
  1009	
  1010	\begin{problem}[\textbf{[Open]}]\label{prob:reverse-reduction}
  1011	Suppose $\mathcal{K}_{\CSS}$ is closed under the lax pullback of
  1012	\cref{thm:half-reduction}. Does \textbf{DU-Seg} hold?
  1013	\end{problem}
  1014	
  1015	\paragraph{What the reverse direction would need.}
  1016	Closure of $\mathcal{K}_{\CSS}$ under the lax pullback gives that the type
  1017	$L(A,B) \eqv \Functor(A,B)$ is itself a complete Segal space. The
  1018	\emph{principal} obstruction is to identify $L(A,B)$ with $\Hom_{\Seg}(A,B)$:
  1019	the cosmos closure provides a complete Segal space, but the equivalence to
  1020	$\Hom_{\Seg}$ specifically requires a synthetic Yoneda lemma that decodes
  1021	lax fibres in $\mathcal{K}_{\CSS}$ as Hom-spaces in $\Seg$.
  1022	
  1023	\paragraph{The Gratzer--Weinberger--Buchholtz Yoneda lemma.}
  1024	The Yoneda embedding has been formalised in \STT
  1025	in~\cite{Gratzer2025Yoneda}: the universal property of presheaf categories,
  1026	adjunctions, Kan extensions, and Quillen's Theorem A all hold synthetically.
  1027	In particular, this gives a Yoneda principle inside \STT: any complete Segal
  1028	space embedds into its presheaf category fully faithfully. What is missing is
  1029	the analogous statement \emph{across} \STT and the cosmos $\mathcal{K}_{\CSS}$:
  1030	the cosmos lax fibres should agree with the \STT $\Hom$-spaces. This is the
  1031	content of the \emph{cosmos-internal} Yoneda lemma, which is not currently in
  1032	the literature.
  1033	
  1034	\paragraph{Conjectural completion.}
  1035	
  1036	\begin{conjecture}[Cosmos-internal Yoneda, \textbf{[Conjectural]}]\label{conj:cosmos-yoneda}
  1037	For any $A, B \in \mathcal{K}_{\CSS}$, the lax fibre of
  1038	$\Functor(\twoI, \mathcal{K}_{\CSS}) \to \mathcal{K}_{\CSS}^2$ at $(A, B)$ is
  1039	equivalent, as a complete Segal space, to $\Hom_{\Seg}(A, B)$ where the
  1040	right-hand side is the \STT-internal Hom-type.
  1041	\end{conjecture}
  1042	
  1043	\Cref{conj:cosmos-yoneda} would imply, by composition with
  1044	\cref{thm:half-reduction}'s identification, that closure under lax pullback
  1045	implies $\Hom_{\Seg}(A,B) \eqv \Functor(A,B)$, i.e., \textbf{DU-Seg}.
  1046	
  1047	We do not prove \cref{conj:cosmos-yoneda}. Its proof would be the natural
  1048	target of a follow-up paper using the Yoneda machinery
  1049	of~\cite{Gratzer2025Yoneda}; by the no-go theorem, such a proof must use
  1050	$1$-coherent infrastructure that is not the four GWB modalities.
  1051	
  1052	\section{The synthetic representation-theoretic corollary}\label{sec:rep-theory}
  1053	
  1054	We state and prove the corollary advertised in the abstract.
  1055	
  1056	\subsection{Directed group objects and smooth representations}
  1057	
  1058	\begin{definition}[Directed group object]\label{def:dir-group}
  1059	A \emph{directed group object} in \STT is a Rezk type $G$ together with a
  1060	unit $e : G$, a multiplication $m : G \times G \to G$, and inverse data
  1061	$i : G \to G$, satisfying associativity, unit and inverse axioms expressed as
  1062	contractibility of certain filler types.
  1063	\end{definition}
  1064	
  1065	The standard examples are $\mathrm{GL}(n, \Q_p)$, $\mathrm{GL}(n, \mathbb{A}_{\Q})$,
  1066	treated as directed group objects in the Segal universe by means of the HIIT
  1067	constructions of Volume~II Part~VI~\cite{VolII-Langlands}.
  1068	
  1069	\begin{definition}[Smooth representation]\label{def:smooth-rep}
  1070	A \emph{smooth representation} of $G$ is a Rezk-Segal-type $V$ together with
  1071	an action morphism $\rho : G \times V \to V$ in $\Seg$ satisfying the action
  1072	axioms (compatibility with $m$ and $e$ up to coherent $2$-cells).
  1073	The universe of smooth representations of $G$ is
  1074	$\mathsf{Rep}_{\mathrm{sm}}(G) := \sum_{V : \Rezk} (G \times V \to V \text{ satisfying action axioms})$.
  1075	\end{definition}
  1076	
  1077	\subsection{The corollary}
  1078	
  1079	\begin{corollary}[Directed structure-identity for smooth representations,
  1080	\textbf{[Theorem]}]\label{cor:rep-theory}
  1081	Suppose \textbf{DU-Seg} holds. Then $\mathsf{Rep}_{\mathrm{sm}}(G)$ satisfies a
  1082	directed structure-identity principle: for any two smooth representations
  1083	$(V, \rho)$ and $(V', \rho')$,
  1084	\[
  1085	\Hom_{\mathsf{Rep}_{\mathrm{sm}}(G)}((V,\rho), (V',\rho')) \;\eqv\;
  1086	\mathsf{Intertwiner}((V,\rho), (V',\rho')),
  1087	\]
  1088	where the right-hand side is the $\Seg$-type of $G$-equivariant directed maps.
  1089	\end{corollary}
  1090	
  1091	\begin{proof}
  1092	$\mathsf{Rep}_{\mathrm{sm}}(G)$ is a sub-Rezk-type of the slice $\Seg/G$. By
  1093	\textbf{DU-Seg} applied to this sub-universe, the directed Hom-type of the
  1094	sub-universe agrees with the functor type, restricted to the action-preserving
  1095	sub-functors. Action-preserving sub-functors are exactly intertwiners. Hence
  1096	the equivalence.
  1097	\end{proof}
  1098	
  1099	\subsection{The no-go theorem applied to the corollary}
  1100	
  1101	\begin{corollary}[Rep-theoretic corollary requires non-GWB
  1102	machinery, \textbf{[Theorem]}]\label{cor:no-go-rep}
  1103	\Cref{cor:rep-theory} cannot be derived within \TTT alone using the GWB
  1104	four-step pattern.
  1105	\end{corollary}
  1106	
  1107	\begin{proof}
  1108	By \cref{thm:nogo}, no proof of \textbf{DU-Seg} of the GWB shape exists. The
  1109	proof of \cref{cor:rep-theory} uses \textbf{DU-Seg}; hence by contrapositive,
  1110	the corollary requires $1$-coherent modal infrastructure beyond the four GWB
  1111	modalities.
  1112	\end{proof}
  1113	
  1114	\subsection{What the corollary actually says}
  1115	
  1116	In conventional terms, \cref{cor:rep-theory} says: under \textbf{DU-Seg}, the
  1117	synthetic universe of smooth representations of $G$ has a directed
  1118	structure-identity principle whose proof must use either Buchholtz--Gratzer
  1119	cocompleteness or a not-yet-defined modality. Volume~V will examine which
  1120	specific representation-theoretic constructions (cusp forms, Eisenstein series,

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/oq3-directed-univalence.tex | sed -n '1121,1420p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
  1121	local Langlands correspondence) require which infrastructure.
  1122	
  1123	\section{Implementation: \rzk{}, Lean~4, Haskell}\label{sec:implementation}
  1124	
  1125	\subsection{The \rzk{} formalisation}
  1126	
  1127	The directory \texttt{rzk/oq3-directed-univalence/} contains literate \rzk{}
  1128	files implementing:
  1129	\begin{itemize}
  1130	\item \texttt{Segal.rzk.md}: the Segal predicate $\isSegal$ and the Hom-type
  1131	in \STT syntax, following~\cite{Kudasov2024} and the
  1132	\texttt{rzk-lang/sHoTT} library;
  1133	\item \texttt{Main.rzk.md}: the precise statement of \cref{thm:nogo} as a
  1134	typed proposition (proof body left as a TODO awaiting Buchholtz--Gratzer
  1135	cocompleteness in \rzk{}).
  1136	\end{itemize}
  1137	
  1138	The \rzk{} type-checker is at version 0.7.0 as of May 2026; not all of
  1139	Buchholtz--Gratzer cocompleteness is yet formalised in \rzk{}, so we
  1140	deliberately leave the proof body as a TODO and provide only the precise
  1141	type-level statement. The finite-Segal directed-univalence theorem
  1142	(\cref{thm:fin-dir-univ}) admits a complete \rzk{} proof for finite
  1143	cardinalities, given by an explicit case split.
  1144	
  1145	\subsection{The Lean~4 shadow}
  1146	
  1147	The file \texttt{lean/Oq3DirectedUnivalence.lean} contains:
  1148	\begin{itemize}
  1149	\item A finite-Segal toy theorem at the level of Lean 4 (the same
  1150	finite-shadow content as Volume~III, importable from a clean Mathlib build);
  1151	\item The half-reduction theorem (\cref{thm:half-reduction}) stated as a
  1152	target with explicit \texttt{axiom} placeholders for the
  1153	$(\infty,1)$-cosmos infrastructure $\mathcal{K}_{\CSS}$ that Mathlib does
  1154	not yet host;
  1155	\item A \texttt{def} stub for the conjectural reverse-direction reduction
  1156	(\cref{conj:cosmos-yoneda});
  1157	\item A diagnostic record \texttt{noGoFibreCounterexample} encoding
  1158	\cref{nogo:fibre-prelim}.
  1159	\end{itemize}
  1160	
  1161	The file does not constitute a machine-verified proof of
  1162	\cref{thm:half-reduction}, only a structured statement-level Lean target.
  1163	The proof of \cref{thm:half-reduction} is text-level only.
  1164	
  1165	\subsection{The Haskell simulator}
  1166	
  1167	The directory \texttt{src/oq3-directed-univalence/} contains:
  1168	\begin{itemize}
  1169	\item \texttt{Core.hs}: the core finite Segal type API
  1170	(ported and refactored from Volume~III's \texttt{DirectedSegal.hs}).
  1171	The library example \texttt{walkingArrow} corresponds to $\twoI$, used in
  1172	\cref{thm:nogo}; \texttt{parallelPair} encodes the parallel-pair fibre
  1173	input.
  1174	\item \texttt{Properties.hs}: the Segal property check
  1175	(\texttt{isSegal}), functoriality (\texttt{isFunctor}), the cylinder
  1176	construction (\texttt{cylinderSegal}), and the fibre-Segal refinement
  1177	(\texttt{isFibreSegal}) used by the no-go witness.
  1178	\item \texttt{Proofs.hs}: the finite-case directed univalence checker
  1179	\texttt{checkFinite\allowbreak Directed\allowbreak Univalence}
  1180	(witness for \cref{thm:fin-dir-univ}, near the section header
  1181	``Aggregate finite directed univalence witness'') and the no-go witness
  1182	\texttt{noGoWalking\allowbreak Arrow\allowbreak Fibre}
  1183	(witness for \cref{nogo:fibre-prelim}, defined immediately under the
  1184	``The no-go witness'' header).
  1185	\item \texttt{Main.hs}: a runnable demo printing the report of
  1186	\cref{thm:fin-dir-univ} on a $6$-type test library and the no-go
  1187	diagnostic.
  1188	\end{itemize}
  1189	
  1190	The Haskell modules compile under \texttt{ghc -Wall -Wextra -Werror} and
  1191	\texttt{cabal build}.
  1192	
  1193	\section{Discussion}\label{sec:discussion}
  1194	
  1195	\subsection{What Volume IV adds beyond Volume III}
  1196	
  1197	Volume~III (paper slug \texttt{oq4-directed-univalence-non-discrete}) provided:
  1198	the GWB recap; four formulations; finite directed univalence; a no-go
  1199	\emph{observation} on the parallel-pair fibre; and a conjectural lax-pullback
  1200	reduction.
  1201	
  1202	Volume~IV adds:
  1203	\begin{enumerate}
  1204	\item Sharpening the no-go observation into a structural \emph{theorem}
  1205	(\cref{thm:nogo}): no GWB-pattern proof of \textbf{DU-Seg} exists in \TTT.
  1206	\item Proving the forward direction of the lax-pullback reduction
  1207	(\cref{thm:half-reduction}), using Buchholtz--Gratzer cocompleteness which
  1208	was not in Volume~III's literature.
  1209	\item A representation-theoretic corollary whose status (achievable under
  1210	\textbf{DU-Seg} but not within GWB) is determined by the no-go theorem.
  1211	\item A precise statement of the open reverse direction
  1212	(\cref{conj:cosmos-yoneda}).
  1213	\item An \rzk{} formalisation of the finite-Segal partial result.
  1214	\item A Lean~4 shadow whose verification target is
  1215	the half-reduction theorem.
  1216	\end{enumerate}
  1217	
  1218	\subsection{Three plausible scenarios for \textbf{DU-Seg}}
  1219	
  1220	The no-go theorem narrows the search space:
  1221	\begin{enumerate}
  1222	\item \textbf{DU-Seg} holds via \cref{conj:cosmos-yoneda} plus the
  1223	half-reduction; the proof uses Buchholtz--Gratzer cocompleteness in an
  1224	essential way.
  1225	\item \textbf{DU-Seg} holds via an extension of \TTT by a $1$-coherent
  1226	``$2$-discreteness'' modality. No such modality is currently in the
  1227	literature; the synthetic-1-categories framework
  1228	of~\cite{AltenkirchNeumann2024} provides $1$-coherent infrastructure
  1229	for $1$-categories only.
  1230	\item \textbf{DU-Seg} fails. The no-go theorem does not preclude this.
  1231	\end{enumerate}
  1232	
  1233	In any of the three, the GWB four-step pattern is insufficient. The
  1234	half-reduction is consistent with all three.
  1235	
  1236	\subsection{Programmatic consequences}
  1237	
  1238	For OQ5 (analytic Langlands), the corollary
  1239	(\cref{cor:rep-theory},\cref{cor:no-go-rep}) implies that any HoTT-native
  1240	formulation of automorphic representations cannot reside in \TTT alone but
  1241	must include either Buchholtz--Gratzer cocompleteness or a not-yet-defined
  1242	modality. This is a sharper version of Volume~III's
  1243	gap analysis.
  1244	
  1245	For OQ1 (cubical $\zeta$), no direct dependency on directed univalence
  1246	exists; OQ1 is symmetric. The half-reduction is irrelevant.
  1247	
  1248	For OQ6 (RH as HoTT proposition), the proposition $\textsf{RH} := \prod_{s :
  1249	\mathbb{C}_c} \zeta(s) = 0 \to \mathsf{IsNonTrivial}(s) \to \mathrm{Re}(s) =
  1250	1/2$ is symmetric and does not depend on \textbf{DU-Seg}. The connection
  1251	arises only through OQ5.
  1252	
  1253	\section{Open problems}\label{sec:open}
  1254	
  1255	\begin{problem}[\textbf{[Open]} -- Full \textbf{DU-Seg}]\label{prob:seg-univ}
  1256	Prove or disprove $\funtohom_{\Seg} : \Hom_{\Seg}(A,B) \eqv \Functor(A,B)$ for
  1257	all $A, B : \Seg$. By \cref{thm:nogo}, the proof must use either
  1258	\cref{conj:cosmos-yoneda} or a $1$-coherent modal extension of \TTT.
  1259	\end{problem}
  1260	
  1261	\begin{problem}[\textbf{[Open]} -- Reverse reduction]\label{prob:reverse-2}
  1262	Prove \cref{conj:cosmos-yoneda}: cosmos closure plus a synthetic Yoneda
  1263	implies \textbf{DU-Seg}.
  1264	\end{problem}
  1265	
  1266	\begin{problem}[\textbf{[Open]} -- 2-discreteness modality]\label{prob:2-disc}
  1267	Construct a $1$-coherent modality $\Disc^{(2)}$ on \TTT that internalises
  1268	the Segal predicate. By \cref{thm:nogo}, such a modality (if it exists) would
  1269	unblock the GWB four-step pattern.
  1270	\end{problem}
  1271	
  1272	\begin{problem}[\textbf{[Open]} -- \textbf{DU-Rezk}]\label{prob:rezk}
  1273	Is \textbf{DU-Rezk} strictly weaker than \textbf{DU-Seg}? The Rezk-completion
  1274	functor $\Seg \to \Rezk$ is a localisation; \textbf{DU-Rezk} may be more
  1275	tractable.
  1276	\end{problem}
  1277	
  1278	\begin{problem}[\textbf{[Open]} -- $n$-truncated analogue]\label{prob:higher}
  1279	For each $n : \N$, the $n$-truncated analogue of \textbf{DU-Seg} restricts the
  1280	universe to $n$-truncated Segal types. For $n = 0$ it reduces to a univalence
  1281	statement for posets; \cref{thm:fin-dir-univ} settles a finite version.
  1282	For $n = 1$ it is \textbf{DU-1Seg}.
  1283	\end{problem}
  1284	
  1285	\section{Conclusion}\label{sec:conclusion}
  1286	
  1287	This paper makes four key contributions beyond the work in Volume~III\@. First, the
  1288	no-go observation on the parallel-pair fibre is now a structural \emph{theorem}
  1289	(\cref{thm:nogo}): no proof of \textbf{DU-Seg} can use the GWB four-step
  1290	pattern alone. Second, the forward direction of the lax-pullback reduction
  1291	is now a \emph{theorem} (\cref{thm:half-reduction}), enabled by
  1292	Buchholtz--Gratzer cocompleteness which Volume~III did not have. Third, the
  1293	synthetic representation-theoretic corollary
  1294	(\cref{cor:rep-theory},\cref{cor:no-go-rep}) is precise, with its
  1295	infrastructure cost made explicit. Fourth, the open reverse direction is
  1296	sharpened into the cosmos-internal Yoneda conjecture
  1297	(\cref{conj:cosmos-yoneda}), which provides a clean target for Volume~V.
  1298	
  1299	The principal problem (\textbf{DU-Seg}) remains open. The fibre obstacle is no
  1300	longer mysterious; it is structurally identified, with a precise account of what
  1301	machinery would be needed to bypass it. We argue that this is the right
  1302	response to Volume~IV's mandate to ``upgrade observations into theorems'':
  1303	the no-go theorem and the half-reduction are exactly the two upgrades for
  1304	which the literature now suffices.
  1305	
  1306	\begin{thebibliography}{99}
  1307	
  1308	\bibitem{HoTTBook}
  1309	The Univalent Foundations Program,
  1310	\textit{Homotopy Type Theory: Univalent Foundations of Mathematics},
  1311	Institute for Advanced Study, Princeton, 2013.
  1312	\href{https://homotopytypetheory.org/book/}{homotopytypetheory.org/book}.
  1313	
  1314	\bibitem{Voevodsky}
  1315	V.~Voevodsky,
  1316	``Univalent foundations,''
  1317	Lecture at the Institute for Advanced Study, 2014.
  1318	
  1319	\bibitem{RiehlShulman}
  1320	E.~Riehl and M.~Shulman,
  1321	``A type theory for synthetic $\infty$-categories,''
  1322	\textit{Higher Structures} \textbf{1}(1):116--193, 2017. arXiv:1705.07442.
  1323	
  1324	\bibitem{GWB2024}
  1325	D.~Gratzer, J.~Weinberger, and U.~Buchholtz,
  1326	``Directed univalence in simplicial homotopy type theory,''
  1327	arXiv:2407.09146, 2024 (revised 2026).
  1328	
  1329	\bibitem{Gratzer2025Yoneda}
  1330	D.~Gratzer, J.~Weinberger, and U.~Buchholtz,
  1331	``The Yoneda embedding in simplicial type theory,''
  1332	arXiv:2501.13229; LICS 2025, doi:10.1109/LICS65433.2025.00017.
  1333	
  1334	\bibitem{BuchholtzGratzer2025}
  1335	U.~Buchholtz and D.~Gratzer,
  1336	``Cocompleteness in simplicial homotopy type theory,''
  1337	TYPES 2025, abstract and slides at
  1338	\href{https://ulrikbuchholtz.dk/types2025.pdf}{ulrikbuchholtz.dk/types2025.pdf}.
  1339	
  1340	\bibitem{InftyInfty2026}
  1341	D.~Gratzer, J.~Weinberger, and U.~Buchholtz,
  1342	``The $\infty$-category of $\infty$-categories in simplicial type theory,''
  1343	arXiv:2602.02218, 2026.
  1344	
  1345	\bibitem{AltenkirchNeumann2024}
  1346	J.~Neumann and T.~Altenkirch,
  1347	``Synthetic 1-categories in directed type theory,''
  1348	TYPES 2024, LIPIcs.TYPES.2024.7; arXiv:2410.19520.
  1349	
  1350	\bibitem{CisinskiNguyen2022}
  1351	D.-C.~Cisinski and H.~K.~Nguyen,
  1352	``The universal cocartesian fibration,''
  1353	arXiv:2210.08945, 2022.
  1354	
  1355	\bibitem{RiehlVerity}
  1356	E.~Riehl and D.~Verity,
  1357	\textit{Elements of $\infty$-Category Theory},
  1358	Cambridge Studies in Advanced Mathematics 194, Cambridge University Press, 2022.
  1359	
  1360	\bibitem{HTT}
  1361	J.~Lurie,
  1362	\textit{Higher Topos Theory},
  1363	Annals of Mathematics Studies 170, Princeton University Press, 2009.
  1364	
  1365	\bibitem{Bergner}
  1366	J.~E.~Bergner,
  1367	\textit{The Homotopy Theory of $(\infty,1)$-Categories},
  1368	London Mathematical Society Student Texts 90, Cambridge University Press, 2018.
  1369	
  1370	\bibitem{Shulman2019}
  1371	M.~Shulman,
  1372	``All $(\infty,1)$-toposes have strict univalent universes,''
  1373	arXiv:1904.07004, 2019.
  1374	
  1375	\bibitem{Rasekh2018}
  1376	N.~Rasekh,
  1377	``A theory of elementary higher toposes,''
  1378	arXiv:1805.03805, 2018.
  1379	
  1380	\bibitem{Kudasov2024}
  1381	N.~Kudasov, E.~Riehl, and J.~Weinberger,
  1382	``Formalizing the $\infty$-categorical Yoneda lemma,''
  1383	CPP 2024; arXiv:2309.08340.
  1384	
  1385	\bibitem{rzk}
  1386	N.~Kudasov \emph{et al.},
  1387	``rzk: an experimental proof assistant for synthetic $\infty$-categories,''
  1388	software, available at \texttt{https://github.com/rzk-lang/rzk}, version 0.7.0,
  1389	accessed May 2026.
  1390	
  1391	\bibitem{Buchholtz2025Universes}
  1392	U.~Buchholtz and D.~Gratzer,
  1393	``Universes in simplicial type theory,''
  1394	preprint, 2025; available at
  1395	\href{https://ulrikbuchholtz.dk/universes-in-simplicial-type-theory.pdf}%
  1396	{ulrikbuchholtz.dk/universes-in-simplicial-type-theory.pdf}.
  1397	
  1398	\bibitem{VolII-Directed}
  1399	The YonedaAI Collaboration,
  1400	``Directed univalence: from Riehl--Shulman to a complete principle,''
  1401	GrokRxiv:2026.05.directed-univalence (Volume~II Part~V).
  1402	
  1403	\bibitem{VolII-Langlands}
  1404	The YonedaAI Collaboration,
  1405	``Toward HoTT-RH: Langlands and analytic number theory,''
  1406	GrokRxiv:2026.05.langlands-analytic-number-theory (Volume~II Part~VI).
  1407	
  1408	\bibitem{VolIII-OQ3}
  1409	The YonedaAI Collaboration,
  1410	``Toward directed univalence for non-discrete types: a partial programme and
  1411	no-go observations,''
  1412	Volume~III paper for OQ3 (filed under the legacy slug
  1413	\texttt{oq4-directed-univalence-non-discrete} in Volume~III's directory
  1414	layout; renumbered to OQ3 from Volume~IV onward as discussed in
  1415	\cref{sec:intro}).
  1416	GrokRxiv:2026.05.oq4-directed-univalence-non-discrete.
  1417	
  1418	\bibitem{VolIII-OQ5}
  1419	The YonedaAI Collaboration,
  1420	``An $(\infty,1)$-topos for analytic Langlands: automorphic representations and

exec
/usr/local/bin/zsh -lc "rg -n \"\\\\(ref|cref|Cref|label|cite)\\{|TODO|FIXME|undefined|\\\\begin\\{|\\\\end\\{|\\\\usepackage|\\\\bibliography|thebibliography|Overfull|Underfull\" papers/latex/oq3-directed-univalence.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 2 in 0ms:
rg: regex parse error:
    (?:\(ref|cref|Cref|label|cite)\{|TODO|FIXME|undefined|\begin\{|\end\{|\usepackage|\bibliography|thebibliography|Overfull|Underfull)
                                                                   ^^
error: unrecognized escape sequence

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/oq3-directed-univalence.tex | sed -n '1421,1600p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
  1421	condensed mathematics,''
  1422	GrokRxiv:2026.05.oq5-infinity-topos-analytic-langlands (Volume~III).
  1423	
  1424	\bibitem{ClausenScholze2019}
  1425	D.~Clausen and P.~Scholze,
  1426	``Lectures on condensed mathematics,''
  1427	Lecture notes, University of Bonn, 2019.
  1428	
  1429	\bibitem{LightCondensed2025}
  1430	P.~Scholze,
  1431	``Light condensed sets,'' lecture notes, ongoing.
  1432	
  1433	\bibitem{Booij2020}
  1434	A.~B.~Booij,
  1435	\textit{Analysis in Univalent Type Theory},
  1436	PhD thesis, University of Birmingham, 2020.
  1437	
  1438	\bibitem{Mortberg2024}
  1439	J.~Dor\'{e}, E.~Cavallo, and A.~M\"{o}rtberg,
  1440	``Automating boundary filling in cubical Agda,''
  1441	FSCD 2024; arXiv:2402.12169.
  1442	
  1443	\end{thebibliography}
  1444	
  1445	\end{document}

exec
/usr/local/bin/zsh -lc "rg -n -F '\\ref{' papers/latex/oq3-directed-univalence.tex; rg -n -F '\\cref{' papers/latex/oq3-directed-univalence.tex; rg -n -F '\\Cref{' papers/latex/oq3-directed-univalence.tex; rg -n -F '\\label{' papers/latex/oq3-directed-univalence.tex; rg -n -F '\\cite{' papers/latex/oq3-directed-univalence.tex; rg -n -F 'TODO' papers/latex/oq3-directed-univalence.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
213:Segal types (Problem~\ref{prob:seg-univ} below), proved it for finite Segal
322:GWB recap (\cref{thm:gwb-recap}) & \ref{sec:framework} & \textbf{[Theorem]} (cite GWB 2024) \\
323:Necessary condition (\cref{prop:nec}) & \ref{sec:formulations} & \textbf{[Theorem]} \\
324:Finite directed univalence (\cref{thm:fin-dir-univ}) & \ref{sec:finite} & \textbf{[Theorem]} \\
325:No-go theorem (\cref{thm:nogo}) & \ref{sec:nogo} & \textbf{[Theorem]} (this paper) \\
326:Half-reduction (\cref{thm:half-reduction}) & \ref{sec:half-reduction} & \textbf{[Theorem]} (this paper) \\
327:Rep-theoretic corollary (\cref{cor:rep-theory}) & \ref{sec:rep-theory} & \textbf{[Theorem]} \\
328:Reverse reduction & \ref{sec:reverse-direction} & \textbf{[Open]} \\
329:Full directed univalence (\cref{prob:seg-univ}) & \ref{sec:open} & \textbf{[Open]} \\
154:This paper resolves both. We prove a \emph{no-go theorem} (\cref{thm:nogo})
162:lax-pullback reduction conjecture as a theorem (\cref{thm:half-reduction}); we
226:\paragraph{No-go theorem (\cref{thm:nogo}).}
238:\paragraph{Half-reduction theorem (\cref{thm:half-reduction}).}
244:\cref{sec:reverse-direction} the precise infrastructure that would settle it,
249:\paragraph{Synthetic representation-theoretic corollary (\cref{cor:rep-theory}).}
283:\HoTT~\cite{VolIII-OQ5}. The no-go theorem of \cref{thm:nogo} therefore has
286:\cref{thm:half-reduction}, or it must extend \TTT by a new modality. Either
299:contains the no-go theorem (\cref{thm:nogo}) and a discussion of which
302:(\cref{thm:half-reduction}) using Buchholtz--Gratzer cocompleteness.
313:\cref{tab:stratification}.
322:GWB recap (\cref{thm:gwb-recap}) & \ref{sec:framework} & \textbf{[Theorem]} (cite GWB 2024) \\
323:Necessary condition (\cref{prop:nec}) & \ref{sec:formulations} & \textbf{[Theorem]} \\
324:Finite directed univalence (\cref{thm:fin-dir-univ}) & \ref{sec:finite} & \textbf{[Theorem]} \\
325:No-go theorem (\cref{thm:nogo}) & \ref{sec:nogo} & \textbf{[Theorem]} (this paper) \\
326:Half-reduction (\cref{thm:half-reduction}) & \ref{sec:half-reduction} & \textbf{[Theorem]} (this paper) \\
327:Rep-theoretic corollary (\cref{cor:rep-theory}) & \ref{sec:rep-theory} & \textbf{[Theorem]} \\
329:Full directed univalence (\cref{prob:seg-univ}) & \ref{sec:open} & \textbf{[Open]} \\
419:(\cref{lem:gwb-5-7} below, restating GWB Lemma~5.7).
457:defined by extension along $\twoI$ as in \cref{def:hom-type}. The
556:comprises Segal types satisfying \cref{def:finite-segal}.
562:\cref{thm:nogo} below.
587:\cref{def:hom-type}, a term $p : \prod_{t:\twoI} \Seg^{\mathrm{fin}}$ with
689:The Haskell simulator (\cref{sec:implementation}) verifies the bijection on a
694:\begin{remark}[On the strength of \cref{thm:fin-dir-univ}]\label{rmk:fin-strength}
720:that enables \cref{lem:gwb-5-7}-style globalisation;
724:(\cref{def:fibre-rank}), the fibre $\widetilde{\Seg}_A$ is discrete.
727:\cref{nogo:fibre-prelim} proves that $\widetilde{\Seg}_{\twoI}$ is
779:\begin{proof}[Proof of \cref{thm:nogo}]
785:The role of \cref{lem:gwb-5-7} in GWB is to provide a \emph{contractibility-up-to-fibre}
798:$0$-truncated, in \TTT\@. Hence the analogue of \cref{lem:gwb-5-7} requires
825:sense of \cref{def:n-coherent}.
869:\cref{lem:gwb-0-coh}, none of $\flat, \sharp, \Disc, \op$ qualifies. Hence the
873:This proves the sub-claim. We can now finish the proof of \cref{thm:nogo}.
877:contradicts \cref{nogo:fibre-prelim}.
883:half-reduction of \cref{sec:half-reduction} below shows that
894:Buchholtz--Gratzer cocompleteness (\cref{sec:half-reduction} settles one
967:cocompleteness~\cref{thm:bg-cocomp}, $\Seg$ is itself a Segal type closed
976:\cref{thm:half-reduction} takes $(A, B) \in \mathcal{K}_{\CSS}^2 = \Rezk^2$
990:Segal types and the lax pullback in \cref{thm:half-reduction} is the cosmos
995:cosmos is a sub-question subsumed by \cref{prob:rezk}.
1000:\cref{thm:bg-cocomp}, the step ``$\Seg$ is itself a Segal type closed under
1012:\cref{thm:half-reduction}. Does \textbf{DU-Seg} hold?
1044:\cref{thm:half-reduction}'s identification, that closure under lax pullback
1047:We do not prove \cref{conj:cosmos-yoneda}. Its proof would be the natural
1108:By \cref{thm:nogo}, no proof of \textbf{DU-Seg} of the GWB shape exists. The
1109:proof of \cref{cor:rep-theory} uses \textbf{DU-Seg}; hence by contrapositive,
1116:In conventional terms, \cref{cor:rep-theory} says: under \textbf{DU-Seg}, the
1133:\item \texttt{Main.rzk.md}: the precise statement of \cref{thm:nogo} as a
1142:(\cref{thm:fin-dir-univ}) admits a complete \rzk{} proof for finite
1151:\item The half-reduction theorem (\cref{thm:half-reduction}) stated as a
1156:(\cref{conj:cosmos-yoneda});
1158:\cref{nogo:fibre-prelim}.
1162:\cref{thm:half-reduction}, only a structured statement-level Lean target.
1163:The proof of \cref{thm:half-reduction} is text-level only.
1172:\cref{thm:nogo}; \texttt{parallelPair} encodes the parallel-pair fibre
1180:(witness for \cref{thm:fin-dir-univ}, near the section header
1183:(witness for \cref{nogo:fibre-prelim}, defined immediately under the
1186:\cref{thm:fin-dir-univ} on a $6$-type test library and the no-go
1205:(\cref{thm:nogo}): no GWB-pattern proof of \textbf{DU-Seg} exists in \TTT.
1207:(\cref{thm:half-reduction}), using Buchholtz--Gratzer cocompleteness which
1212:(\cref{conj:cosmos-yoneda}).
1222:\item \textbf{DU-Seg} holds via \cref{conj:cosmos-yoneda} plus the
1239:(\cref{cor:rep-theory},\cref{cor:no-go-rep}) implies that any HoTT-native
1257:all $A, B : \Seg$. By \cref{thm:nogo}, the proof must use either
1258:\cref{conj:cosmos-yoneda} or a $1$-coherent modal extension of \TTT.
1262:Prove \cref{conj:cosmos-yoneda}: cosmos closure plus a synthetic Yoneda
1268:the Segal predicate. By \cref{thm:nogo}, such a modality (if it exists) would
1281:statement for posets; \cref{thm:fin-dir-univ} settles a finite version.
1289:(\cref{thm:nogo}): no proof of \textbf{DU-Seg} can use the GWB four-step
1291:is now a \emph{theorem} (\cref{thm:half-reduction}), enabled by
1294:(\cref{cor:rep-theory},\cref{cor:no-go-rep}) is precise, with its
1297:(\cref{conj:cosmos-yoneda}), which provides a clean target for Volume~V.
1415:\cref{sec:intro}).
291:\Cref{sec:framework} fixes the type-theoretic setting, recapping \STT,
294:\Cref{sec:formulations} states the four candidate directed-univalence
295:principles and proves the necessary-agreement proposition. \Cref{sec:finite}
298:a corrected functoriality clause in case~5 of the cylinder Lemma). \Cref{sec:nogo}
301:\Cref{sec:half-reduction} contains the half-reduction theorem
303:\Cref{sec:rep-theory} states the representation-theoretic corollary.
304:\Cref{sec:reverse-direction} discusses the open reverse direction.
305:\Cref{sec:implementation} describes the \rzk{}, Lean~4, and Haskell artefacts.
306:\Cref{sec:discussion} contains discussion. \Cref{sec:conclusion} concludes.
438:\Cref{thm:nogo} below makes precise that step~(GWB-3), and only step~(GWB-3),
891:\Cref{thm:nogo} does not assert \textbf{DU-Seg} is false. It asserts
1043:\Cref{conj:cosmos-yoneda} would imply, by composition with
1103:\Cref{cor:rep-theory} cannot be derived within \TTT alone using the GWB
188:\section{Introduction}\label{sec:intro}
317:\caption{Stratification of the results in this paper.}\label{tab:stratification}
334:\section{Mathematical Framework: \STT, \TTT, and the GWB recap}\label{sec:framework}
354:\begin{definition}[Hom-type]\label{def:hom-type}
364:\begin{definition}[Segal type]\label{def:segal}
373:\begin{definition}[Rezk type]\label{def:rezk}
390:\begin{definition}[Discrete type, GWB Definition~3.4]\label{def:discrete}
401:\begin{theorem}[GWB 2024, directed univalence for $\Spc$, \textbf{[Theorem]}]\label{thm:gwb-recap}
432:\begin{lemma}[GWB Lemma~5.7, restated]\label{lem:gwb-5-7}
443:\begin{definition}[Segal universe]\label{def:seg-universe}
463:\section{Formulations of directed univalence beyond the discrete}\label{sec:formulations}
467:\begin{definition}[$\Spc$-directed univalence, the GWB theorem]\label{def:du-spc}
472:\begin{definition}[$1$-Segal directed univalence]\label{def:du-1seg}
480:\begin{definition}[Segal directed univalence]\label{def:du-seg}
488:\begin{definition}[Rezk directed univalence]\label{def:du-rezk}
503:\begin{proposition}[Necessary agreement, \textbf{[Theorem]}]\label{prop:nec}
539:\section{The finite-Segal partial theorem}\label{sec:finite}
548:\begin{definition}[Finite Segal type]\label{def:finite-segal}
572:\begin{theorem}[Finite directed univalence, \textbf{[Theorem]}]\label{thm:fin-dir-univ}
625:\begin{lemma}[Mapping-cylinder Segal, \textbf{[Theorem]}]\label{lem:cyl-segal}
694:\begin{remark}[On the strength of \cref{thm:fin-dir-univ}]\label{rmk:fin-strength}
700:\section{The no-go theorem}\label{sec:nogo}
706:\begin{definition}[Fibre-rank]\label{def:fibre-rank}
712:\begin{theorem}[GWB pattern is not Segal-extensible, \textbf{[Theorem]}]\label{thm:nogo}
736:\textbf{[Theorem]}]\label{nogo:fibre-prelim}
810:\begin{definition}[$n$-coherent modality, after \cite{GWB2024,RiehlShulman}]\label{def:n-coherent}
823:\begin{lemma}[GWB modalities are $0$-coherent, \textbf{[Theorem]}]\label{lem:gwb-0-coh}
844:\begin{lemma}[$\isSegal$ is $1$-coherent, \textbf{[Theorem]}]\label{lem:segal-1-coh}
866:\begin{corollary}[Failure to internalise]\label{cor:no-internalise}
916:\section{The half-reduction theorem}\label{sec:half-reduction}
932:\begin{theorem}[Buchholtz--Gratzer cocompleteness, \cite{BuchholtzGratzer2025}, \textbf{[Theorem]}]\label{thm:bg-cocomp}
943:\begin{theorem}[Half-reduction, \textbf{[Theorem]}]\label{thm:half-reduction}
987:\begin{remark}[Rezk vs.\ Segal restriction]\label{rmk:rezk-vs-segal}
1005:\subsection{The reverse direction}\label{sec:reverse-direction}
1010:\begin{problem}[\textbf{[Open]}]\label{prob:reverse-reduction}
1036:\begin{conjecture}[Cosmos-internal Yoneda, \textbf{[Conjectural]}]\label{conj:cosmos-yoneda}
1052:\section{The synthetic representation-theoretic corollary}\label{sec:rep-theory}
1058:\begin{definition}[Directed group object]\label{def:dir-group}
1069:\begin{definition}[Smooth representation]\label{def:smooth-rep}
1080:\textbf{[Theorem]}]\label{cor:rep-theory}
1102:machinery, \textbf{[Theorem]}]\label{cor:no-go-rep}
1123:\section{Implementation: \rzk{}, Lean~4, Haskell}\label{sec:implementation}
1193:\section{Discussion}\label{sec:discussion}
1253:\section{Open problems}\label{sec:open}
1255:\begin{problem}[\textbf{[Open]} -- Full \textbf{DU-Seg}]\label{prob:seg-univ}
1261:\begin{problem}[\textbf{[Open]} -- Reverse reduction]\label{prob:reverse-2}
1266:\begin{problem}[\textbf{[Open]} -- 2-discreteness modality]\label{prob:2-disc}
1272:\begin{problem}[\textbf{[Open]} -- \textbf{DU-Rezk}]\label{prob:rezk}
1278:\begin{problem}[\textbf{[Open]} -- $n$-truncated analogue]\label{prob:higher}
1285:\section{Conclusion}\label{sec:conclusion}
140:The directed univalence theorem of Gratzer, Weinberger and Buchholtz~\cite{GWB2024}
192:Voevodsky's univalence axiom~\cite{HoTTBook} is symmetric: for any types $A, B :\U$
198:Riehl--Shulman simplicial type theory (\STT)~\cite{RiehlShulman} introduces a
201:the universe itself. Gratzer, Weinberger and Buchholtz~\cite{GWB2024} (henceforth
212:The Volume~III paper~\cite{VolIII-OQ3} formulated the natural extension to
242:\cite{BuchholtzGratzer2025} which was not available to Volume~III\@. The reverse
247:\emph{et al.}~\cite{Gratzer2025Yoneda}.
283:\HoTT~\cite{VolIII-OQ5}. The no-go theorem of \cref{thm:nogo} therefore has
338:We work in Riehl--Shulman's simplicial type theory \STT~\cite{RiehlShulman}
339:extended by the modal apparatus of GWB~\cite{GWB2024}. \STT augments
382:$(\infty,1)$-categories~\cite{RiehlShulman,Bergner}.
409:\begin{proof}[Proof structure (after~\cite{GWB2024}, with steps annotated)]
421:(in the sense of Cisinski--Nguyen~\cite{CisinskiNguyen2022}) is discrete;
459:Buchholtz--Gratzer~\cite{BuchholtzGratzer2025} guarantees $\Seg$ is itself
498:and \textbf{DU-Rezk} is a sub-statement of \textbf{DU-Seg}. GWB~\cite{GWB2024}
674:remark~\cite{VolIII-OQ3} gives the same construction; we have spelled out
810:\begin{definition}[$n$-coherent modality, after \cite{GWB2024,RiehlShulman}]\label{def:n-coherent}
899:of~\cite{Gratzer2025Yoneda} together with the
900:$\infty$-category-of-$\infty$-categories construction of~\cite{InftyInfty2026}
907:The synthetic-1-categories framework of~\cite{AltenkirchNeumann2024}
920:The Riehl--Verity formalism~\cite{RiehlVerity} treats $(\infty,1)$-categories
932:\begin{theorem}[Buchholtz--Gratzer cocompleteness, \cite{BuchholtzGratzer2025}, \textbf{[Theorem]}]\label{thm:bg-cocomp}
1025:in~\cite{Gratzer2025Yoneda}: the universal property of presheaf categories,
1049:of~\cite{Gratzer2025Yoneda}; by the no-go theorem, such a proof must use
1067:constructions of Volume~II Part~VI~\cite{VolII-Langlands}.
1131:in \STT syntax, following~\cite{Kudasov2024} and the
1228:of~\cite{AltenkirchNeumann2024} provides $1$-coherent infrastructure
1134:typed proposition (proof body left as a TODO awaiting Buchholtz--Gratzer
1140:deliberately leave the proof body as a TODO and provide only the precise

exec
/usr/local/bin/zsh -lc 'command -v latexmk; command -v pdflatex; kpsewhich tikz-cd.sty; kpsewhich cleveref.sty; kpsewhich microtype.sty' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 140ms:
/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/microtype.sty

codex
All labels/citations are inline in this file, and the required packages are installed locally. I’m compiling into a temporary output directory now so the review can include real LaTeX diagnostics without touching the source.
exec
/usr/local/bin/zsh -lc 'tmpdir=$(mktemp -d /tmp/oq3-latex-review.XXXXXX) && latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir="$tmpdir" papers/latex/oq3-directed-univalence.tex; status=$?; echo "LATEX_STATUS=$status"; echo "LATEX_OUTDIR=$tmpdir"; if [ -f "$tmpdir/oq3-directed-univalence.log" ]; then rg -n "(''^!|LaTeX Warning|Package .* Warning|Overfull|Underfull|Undefined|Reference .* undefined|Citation .* undefined|Rerun|Missing|Emergency stop)" "$tmpdir/oq3-directed-univalence.log" || true; fi; exit 0' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 1 in 1902ms:
This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
(./papers/latex/oq3-directed-univalence.tex
LaTeX2e <2025-11-01>
L3 programming layer <2026-01-19>
(/usr/local/texlive/2026/texmf-dist/tex/latex/base/article.cls
Document Class: article 2025/01/22 v1.4n Standard LaTeX document class
(/usr/local/texlive/2026/texmf-dist/tex/latex/base/size12.clo))
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsmath.sty
For additional information on amsmath, use the `?' option.
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amstext.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsgen.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsbsy.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsopn.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/amssymb.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/amsfonts.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/amscls/amsthm.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/geometry/geometry.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/keyval.sty)
(/usr/local/texlive/2026/texmf-dist/tex/generic/iftex/ifvtex.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/iftex/iftex.sty)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/graphicx.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/graphics.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/trig.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-cfg/graphics.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-def/pdftex.def)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/xcolor/xcolor.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-cfg/color.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/mathcolor.ltx))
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
code.tex))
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
s/tikzlibrarydecorations.markings.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibrarydecorations.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/modules/pgfmoduledecoration
s.code.tex))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/libraries/decorations/pgfli
brarydecorations.markings.code.tex))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibrarypositioning.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/latex/booktabs/booktabs.sty)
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/microtype.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/etoolbox/etoolbox.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/microtype-pdftex.def)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/microtype.cfg))
(/usr/local/texlive/2026/texmf-dist/tex/latex/tools/xspace.sty)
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/url/url.sty)
(/usr/local/texlive/2026/texmf-dist/tex/generic/bitset/bitset.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/bigintcalc/bigintcalc.sty)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/hpdftex.def
(/usr/local/texlive/2026/texmf-dist/tex/latex/rerunfilecheck/rerunfilecheck.sty

(/usr/local/texlive/2026/texmf-dist/tex/generic/uniquecounter/uniquecounter.sty
))) (/usr/local/texlive/2026/texmf-dist/tex/latex/cleveref/cleveref.sty)
==> First Aid for cleveref.sty applied!
(/usr/local/texlive/2026/texmf-dist/tex/latex/l3backend/l3backend-pdftex.def)
(/private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.aux)
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-cmr.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-msa.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-msb.cfg)

LaTeX Warning: Citation `GWB2024' on page 1 undefined on input line 140.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 154.


LaTeX Warning: Reference `thm:half-reduction' on page 1 undefined on input line
 162.

[1{/usr/local/texlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}]
No file oq3-directed-univalence.toc.

LaTeX Warning: Citation `HoTTBook' on page 2 undefined on input line 192.


LaTeX Warning: Citation `RiehlShulman' on page 2 undefined on input line 198.


LaTeX Warning: Citation `GWB2024' on page 2 undefined on input line 201.


LaTeX Warning: Citation `VolIII-OQ3' on page 2 undefined on input line 212.


LaTeX Warning: Reference `prob:seg-univ' on page 2 undefined on input line 213.



LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 227.

[2]

LaTeX Warning: Reference `thm:half-reduction' on page 1 undefined on input line
 239.


LaTeX Warning: Citation `BuchholtzGratzer2025' on page 3 undefined on input lin
e 242.


LaTeX Warning: Reference `sec:reverse-direction' on page 1 undefined on input l
ine 244.


LaTeX Warning: Citation `Gratzer2025Yoneda' on page 3 undefined on input line 2
47.


LaTeX Warning: Reference `cor:rep-theory' on page 1 undefined on input line 250
.


LaTeX Warning: Citation `VolIII-OQ5' on page 3 undefined on input line 283.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 283.


LaTeX Warning: Reference `thm:half-reduction' on page 1 undefined on input line
 286.


LaTeX Warning: Reference `sec:framework' on page 1 undefined on input line 291.



LaTeX Warning: Reference `sec:formulations' on page 1 undefined on input line 2
94.


LaTeX Warning: Reference `sec:finite' on page 1 undefined on input line 295.


LaTeX Warning: Reference `sec:nogo' on page 1 undefined on input line 298.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 299.


LaTeX Warning: Reference `sec:half-reduction' on page 1 undefined on input line
 301.


LaTeX Warning: Reference `thm:half-reduction' on page 1 undefined on input line
 302.


LaTeX Warning: Reference `sec:rep-theory' on page 1 undefined on input line 303
.


LaTeX Warning: Reference `sec:reverse-direction' on page 1 undefined on input l
ine 304.


LaTeX Warning: Reference `sec:implementation' on page 1 undefined on input line
 305.


LaTeX Warning: Reference `sec:discussion' on page 1 undefined on input line 306
.


LaTeX Warning: Reference `sec:conclusion' on page 1 undefined on input line 306
.

[3]

LaTeX Warning: Reference `tab:stratification' on page 1 undefined on input line
 313.


LaTeX Warning: Reference `thm:gwb-recap' on page 1 undefined on input line 322.



LaTeX Warning: Reference `sec:framework' on page 4 undefined on input line 322.



LaTeX Warning: Reference `prop:nec' on page 1 undefined on input line 323.


LaTeX Warning: Reference `sec:formulations' on page 4 undefined on input line 3
23.


LaTeX Warning: Reference `thm:fin-dir-univ' on page 1 undefined on input line 3
24.


LaTeX Warning: Reference `sec:finite' on page 4 undefined on input line 324.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 325.


LaTeX Warning: Reference `sec:nogo' on page 4 undefined on input line 325.


LaTeX Warning: Reference `thm:half-reduction' on page 1 undefined on input line
 326.


LaTeX Warning: Reference `sec:half-reduction' on page 4 undefined on input line
 326.


LaTeX Warning: Reference `cor:rep-theory' on page 1 undefined on input line 327
.


LaTeX Warning: Reference `sec:rep-theory' on page 4 undefined on input line 327
.


LaTeX Warning: Reference `sec:reverse-direction' on page 4 undefined on input l
ine 328.


LaTeX Warning: Reference `prob:seg-univ' on page 1 undefined on input line 329.



LaTeX Warning: Reference `sec:open' on page 4 undefined on input line 329.


LaTeX Warning: Citation `RiehlShulman' on page 4 undefined on input line 338.


LaTeX Warning: Citation `GWB2024' on page 4 undefined on input line 339.

[4{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-ts1.enc
}]

LaTeX Warning: Citation `RiehlShulman' on page 5 undefined on input line 382.


LaTeX Warning: Citation `Bergner' on page 5 undefined on input line 382.


LaTeX Warning: Citation `GWB2024' on page 5 undefined on input line 409.

[5]

LaTeX Warning: Reference `lem:gwb-5-7' on page 1 undefined on input line 419.


LaTeX Warning: Citation `CisinskiNguyen2022' on page 6 undefined on input line 
421.


LaTeX Warning: Citation `GWB2024' on page 6 undefined on input line 430.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 438.


LaTeX Warning: Citation `RiehlShulman' on page 6 undefined on input line 452.


LaTeX Warning: Reference `def:hom-type' on page 1 undefined on input line 457.


LaTeX Warning: Citation `BuchholtzGratzer2025' on page 6 undefined on input lin
e 459.

[6]

LaTeX Warning: Citation `GWB2024' on page 7 undefined on input line 498.

[7]

LaTeX Warning: Reference `def:finite-segal' on page 1 undefined on input line 5
56.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 562.


LaTeX Warning: Reference `def:hom-type' on page 1 undefined on input line 587.

[8]

LaTeX Warning: Citation `RiehlShulman' on page 9 undefined on input line 665.


LaTeX Warning: Citation `VolIII-OQ3' on page 9 undefined on input line 674.

[9]

LaTeX Warning: Reference `sec:implementation' on page 1 undefined on input line
 689.


LaTeX Warning: Reference `thm:fin-dir-univ' on page 1 undefined on input line 6
94.


LaTeX Warning: Reference `lem:gwb-5-7' on page 1 undefined on input line 720.


LaTeX Warning: Reference `def:fibre-rank' on page 1 undefined on input line 724
.


LaTeX Warning: Reference `nogo:fibre-prelim' on page 1 undefined on input line 
727.

[10]

LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 779.


LaTeX Warning: Reference `lem:gwb-5-7' on page 1 undefined on input line 785.


LaTeX Warning: Reference `lem:gwb-5-7' on page 1 undefined on input line 798.

[11]

LaTeX Warning: Citation `GWB2024' on page 12 undefined on input line 810.


LaTeX Warning: Citation `RiehlShulman' on page 12 undefined on input line 810.


LaTeX Warning: Citation `GWB2024' on page 12 undefined on input line 817.


LaTeX Warning: Reference `def:n-coherent' on page 1 undefined on input line 825
.


LaTeX Warning: Citation `GWB2024' on page 12 undefined on input line 830.


LaTeX Warning: Citation `GWB2024' on page 12 undefined on input line 838.


LaTeX Warning: Reference `lem:gwb-0-coh' on page 1 undefined on input line 869.



LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 873.


LaTeX Warning: Reference `nogo:fibre-prelim' on page 1 undefined on input line 
877.


LaTeX Warning: Reference `sec:half-reduction' on page 1 undefined on input line
 883.

[12]

LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 891.


LaTeX Warning: Reference `sec:half-reduction' on page 1 undefined on input line
 894.


LaTeX Warning: Citation `Gratzer2025Yoneda' on page 13 undefined on input line 
899.


LaTeX Warning: Citation `InftyInfty2026' on page 13 undefined on input line 900
.


LaTeX Warning: Citation `AltenkirchNeumann2024' on page 13 undefined on input l
ine 907.


LaTeX Warning: Citation `RiehlVerity' on page 13 undefined on input line 920.


LaTeX Warning: Citation `BuchholtzGratzer2025' on page 13 undefined on input li
ne 932.

[13]

LaTeX Warning: Reference `thm:bg-cocomp' on page 1 undefined on input line 967.



LaTeX Warning: Citation `RiehlVerity' on page 14 undefined on input line 971.


LaTeX Warning: Reference `thm:half-reduction' on page 1 undefined on input line
 976.


LaTeX Warning: Reference `thm:half-reduction' on page 1 undefined on input line
 990.


LaTeX Warning: Reference `prob:rezk' on page 1 undefined on input line 995.


LaTeX Warning: Reference `thm:bg-cocomp' on page 1 undefined on input line 1000
.


LaTeX Warning: Reference `thm:half-reduction' on page 1 undefined on input line
 1012.

[14]

LaTeX Warning: Citation `Gratzer2025Yoneda' on page 15 undefined on input line 
1025.


LaTeX Warning: Reference `conj:cosmos-yoneda' on page 1 undefined on input line
 1043.


LaTeX Warning: Reference `thm:half-reduction' on page 1 undefined on input line
 1044.


LaTeX Warning: Reference `conj:cosmos-yoneda' on page 1 undefined on input line
 1047.


LaTeX Warning: Citation `Gratzer2025Yoneda' on page 15 undefined on input line 
1049.


LaTeX Warning: Citation `VolII-Langlands' on page 15 undefined on input line 10
67.

[15]

LaTeX Warning: Reference `cor:rep-theory' on page 1 undefined on input line 110
3.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 1108.


LaTeX Warning: Reference `cor:rep-theory' on page 1 undefined on input line 110
9.


LaTeX Warning: Reference `cor:rep-theory' on page 1 undefined on input line 111
6.


LaTeX Warning: Citation `Kudasov2024' on page 16 undefined on input line 1131.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 1133.


LaTeX Warning: Reference `thm:fin-dir-univ' on page 1 undefined on input line 1
142.

[16]

LaTeX Warning: Reference `thm:half-reduction' on page 1 undefined on input line
 1151.


LaTeX Warning: Reference `conj:cosmos-yoneda' on page 1 undefined on input line
 1156.


LaTeX Warning: Reference `nogo:fibre-prelim' on page 1 undefined on input line 
1158.


LaTeX Warning: Reference `thm:half-reduction' on page 1 undefined on input line
 1162.


LaTeX Warning: Reference `thm:half-reduction' on page 1 undefined on input line
 1163.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 1172.


LaTeX Warning: Reference `thm:fin-dir-univ' on page 1 undefined on input line 1
180.


LaTeX Warning: Reference `nogo:fibre-prelim' on page 1 undefined on input line 
1183.


Underfull \hbox (badness 1881) in paragraph at lines 1178--1185
[]\OT1/cmtt/m/n/12 Proofs.hs\OT1/cmr/m/n/12 (+20) : the finite-case di-rected u
ni-va-lence checker \OT1/cmtt/m/n/12 checkFiniteDirected

LaTeX Warning: Reference `thm:fin-dir-univ' on page 1 undefined on input line 1
186.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 1205.


LaTeX Warning: Reference `thm:half-reduction' on page 1 undefined on input line
 1207.

[17]

LaTeX Warning: Reference `conj:cosmos-yoneda' on page 1 undefined on input line
 1212.


LaTeX Warning: Reference `conj:cosmos-yoneda' on page 1 undefined on input line
 1222.


LaTeX Warning: Citation `AltenkirchNeumann2024' on page 18 undefined on input l
ine 1228.


LaTeX Warning: Reference `cor:rep-theory' on page 1 undefined on input line 123
9.


LaTeX Warning: Reference `cor:no-go-rep' on page 1 undefined on input line 1239
.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 1257.


LaTeX Warning: Reference `conj:cosmos-yoneda' on page 1 undefined on input line
 1258.


LaTeX Warning: Reference `conj:cosmos-yoneda' on page 1 undefined on input line
 1262.

[18]

LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 1268.


LaTeX Warning: Reference `thm:fin-dir-univ' on page 1 undefined on input line 1
281.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 1289.


LaTeX Warning: Reference `thm:half-reduction' on page 1 undefined on input line
 1291.


LaTeX Warning: Reference `cor:rep-theory' on page 1 undefined on input line 129
4.


LaTeX Warning: Reference `cor:no-go-rep' on page 1 undefined on input line 1294
.


LaTeX Warning: Reference `conj:cosmos-yoneda' on page 1 undefined on input line
 1297.

[19]

LaTeX Warning: Reference `sec:intro' on page 1 undefined on input line 1415.

[20] [21] (/private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.aux)

LaTeX Warning: There were undefined references.


LaTeX Warning: Label(s) may have changed. Rerun to get cross-references right.


Package rerunfilecheck Warning: File `oq3-directed-univalence.out' has changed.

(rerunfilecheck)                Rerun to get outlines right
(rerunfilecheck)                or use package `bookmark'.

 )
(see the transcript file for additional information)</usr/local/texlive/2026/te
xmf-dist/fonts/type1/public/amsfonts/cm/cmbx10.pfb></usr/local/texlive/2026/tex
mf-dist/fonts/type1/public/amsfonts/cm/cmbx12.pfb></usr/local/texlive/2026/texm
f-dist/fonts/type1/public/amsfonts/cm/cmbx8.pfb></usr/local/texlive/2026/texmf-
dist/fonts/type1/public/amsfonts/cm/cmbxti10.pfb></usr/local/texlive/2026/texmf
-dist/fonts/type1/public/amsfonts/cm/cmex10.pfb></usr/local/texlive/2026/texmf-
dist/fonts/type1/public/amsfonts/cm/cmitt10.pfb></usr/local/texlive/2026/texmf-
dist/fonts/type1/public/amsfonts/cm/cmmi10.pfb></usr/local/texlive/2026/texmf-d
ist/fonts/type1/public/amsfonts/cm/cmmi12.pfb></usr/local/texlive/2026/texmf-di
st/fonts/type1/public/amsfonts/cm/cmmi6.pfb></usr/local/texlive/2026/texmf-dist
/fonts/type1/public/amsfonts/cm/cmmi8.pfb></usr/local/texlive/2026/texmf-dist/f
onts/type1/public/amsfonts/cm/cmr10.pfb></usr/local/texlive/2026/texmf-dist/fon
ts/type1/public/amsfonts/cm/cmr12.pfb></usr/local/texlive/2026/texmf-dist/fonts
/type1/public/amsfonts/cm/cmr17.pfb></usr/local/texlive/2026/texmf-dist/fonts/t
ype1/public/amsfonts/cm/cmr6.pfb></usr/local/texlive/2026/texmf-dist/fonts/type
1/public/amsfonts/cm/cmr7.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/p
ublic/amsfonts/cm/cmr8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/publ
ic/amsfonts/cm/cmss10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/publi
c/amsfonts/cm/cmss12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public
/amsfonts/cm/cmss17.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/
amsfonts/cm/cmss8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/am
sfonts/cm/cmssbx10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/a
msfonts/cm/cmsy10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/am
sfonts/cm/cmsy8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsf
onts/cm/cmti10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfo
nts/cm/cmti12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfon
ts/cm/cmtt10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfont
s/cm/cmtt12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts
/symbols/msbm10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/cm-s
uper/sfrm1200.pfb>
Output written on /private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.
pdf (21 pages, 423449 bytes).
Transcript written on /private/tmp/oq3-latex-review.is70QS/oq3-directed-univale
nce.log.
Latexmk: Getting log file '/private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.log'
Latexmk: Examining '/private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.fls'
Latexmk: Examining '/private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.log'
Latexmk: Missing input file 'oq3-directed-univalence.toc' message in .log file:
  No file oq3-directed-univalence.toc.
Latexmk: References changed.
Latexmk: References changed.
Latexmk: Log file says output to '/private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.pdf'
Latexmk: applying rule 'pdflatex'...
Rule 'pdflatex':  Reasons for rerun
Changed files or newly in use/created:
  /private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.aux
  /private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.out
  /private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.toc

------------
Run number 2 of rule 'pdflatex'
------------
------------
Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/oq3-latex-review.is70QS"  "papers/latex/oq3-directed-univalence.tex"'
------------
This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
(./papers/latex/oq3-directed-univalence.tex
LaTeX2e <2025-11-01>
L3 programming layer <2026-01-19>
(/usr/local/texlive/2026/texmf-dist/tex/latex/base/article.cls
Document Class: article 2025/01/22 v1.4n Standard LaTeX document class
(/usr/local/texlive/2026/texmf-dist/tex/latex/base/size12.clo))
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsmath.sty
For additional information on amsmath, use the `?' option.
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amstext.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsgen.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsbsy.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsopn.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/amssymb.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/amsfonts.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/amscls/amsthm.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/geometry/geometry.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/keyval.sty)
(/usr/local/texlive/2026/texmf-dist/tex/generic/iftex/ifvtex.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/iftex/iftex.sty)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/graphicx.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/graphics.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/trig.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-cfg/graphics.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-def/pdftex.def)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/xcolor/xcolor.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-cfg/color.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/mathcolor.ltx))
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
code.tex))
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
s/tikzlibrarydecorations.markings.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibrarydecorations.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/modules/pgfmoduledecoration
s.code.tex))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/libraries/decorations/pgfli
brarydecorations.markings.code.tex))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibrarypositioning.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/latex/booktabs/booktabs.sty)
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/microtype.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/etoolbox/etoolbox.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/microtype-pdftex.def)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/microtype.cfg))
(/usr/local/texlive/2026/texmf-dist/tex/latex/tools/xspace.sty)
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/url/url.sty)
(/usr/local/texlive/2026/texmf-dist/tex/generic/bitset/bitset.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/bigintcalc/bigintcalc.sty)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/hpdftex.def
(/usr/local/texlive/2026/texmf-dist/tex/latex/rerunfilecheck/rerunfilecheck.sty

(/usr/local/texlive/2026/texmf-dist/tex/generic/uniquecounter/uniquecounter.sty
))) (/usr/local/texlive/2026/texmf-dist/tex/latex/cleveref/cleveref.sty)
==> First Aid for cleveref.sty applied!
(/usr/local/texlive/2026/texmf-dist/tex/latex/l3backend/l3backend-pdftex.def)
(/private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.aux)
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-cmr.cfg)
(/private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.out)
(/private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.out)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-msa.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-msb.cfg) [1{/usr/loc
al/texlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}]
(/private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.toc [2]) [3]
[4] [5] [6{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super
-ts1.enc}] [7] [8] [9] [10] [11] [12] [13] [14] [15] [16] [17] [18]
Underfull \hbox (badness 1881) in paragraph at lines 1178--1185
[]\OT1/cmtt/m/n/12 Proofs.hs\OT1/cmr/m/n/12 (+20) : the finite-case di-rected u
ni-va-lence checker \OT1/cmtt/m/n/12 checkFiniteDirected
[19] [20] [21] [22]
(/private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.aux)

LaTeX Warning: Label(s) may have changed. Rerun to get cross-references right.

 )
(see the transcript file for additional information)</usr/local/texlive/2026/te
xmf-dist/fonts/type1/public/amsfonts/cm/cmbx10.pfb></usr/local/texlive/2026/tex
mf-dist/fonts/type1/public/amsfonts/cm/cmbx12.pfb></usr/local/texlive/2026/texm
f-dist/fonts/type1/public/amsfonts/cm/cmbx8.pfb></usr/local/texlive/2026/texmf-
dist/fonts/type1/public/amsfonts/cm/cmbxti10.pfb></usr/local/texlive/2026/texmf
-dist/fonts/type1/public/amsfonts/cm/cmex10.pfb></usr/local/texlive/2026/texmf-
dist/fonts/type1/public/amsfonts/cm/cmitt10.pfb></usr/local/texlive/2026/texmf-
dist/fonts/type1/public/amsfonts/cm/cmmi10.pfb></usr/local/texlive/2026/texmf-d
ist/fonts/type1/public/amsfonts/cm/cmmi12.pfb></usr/local/texlive/2026/texmf-di
st/fonts/type1/public/amsfonts/cm/cmmi6.pfb></usr/local/texlive/2026/texmf-dist
/fonts/type1/public/amsfonts/cm/cmmi8.pfb></usr/local/texlive/2026/texmf-dist/f
onts/type1/public/amsfonts/cm/cmr10.pfb></usr/local/texlive/2026/texmf-dist/fon
ts/type1/public/amsfonts/cm/cmr12.pfb></usr/local/texlive/2026/texmf-dist/fonts
/type1/public/amsfonts/cm/cmr17.pfb></usr/local/texlive/2026/texmf-dist/fonts/t
ype1/public/amsfonts/cm/cmr6.pfb></usr/local/texlive/2026/texmf-dist/fonts/type
1/public/amsfonts/cm/cmr7.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/p
ublic/amsfonts/cm/cmr8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/publ
ic/amsfonts/cm/cmss10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/publi
c/amsfonts/cm/cmss12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public
/amsfonts/cm/cmss17.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/
amsfonts/cm/cmss8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/am
sfonts/cm/cmssbx10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/a
msfonts/cm/cmsy10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/am
sfonts/cm/cmsy8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsf
onts/cm/cmti10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfo
nts/cm/cmti12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfon
ts/cm/cmtt10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfont
s/cm/cmtt12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts
/symbols/msbm10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/cm-s
uper/sfrm1200.pfb>
Output written on /private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.
pdf (22 pages, 435154 bytes).
Transcript written on /private/tmp/oq3-latex-review.is70QS/oq3-directed-univale
nce.log.
Latexmk: Getting log file '/private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.log'
Latexmk: Examining '/private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.fls'
Latexmk: Examining '/private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.log'
Latexmk: References changed.
Latexmk: Log file says output to '/private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.pdf'
Latexmk: applying rule 'pdflatex'...
Rule 'pdflatex':  Reasons for rerun
Changed files or newly in use/created:
  /private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.aux
  /private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.toc

------------
Run number 3 of rule 'pdflatex'
------------
------------
Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/oq3-latex-review.is70QS"  "papers/latex/oq3-directed-univalence.tex"'
------------
This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
(./papers/latex/oq3-directed-univalence.tex
LaTeX2e <2025-11-01>
L3 programming layer <2026-01-19>
(/usr/local/texlive/2026/texmf-dist/tex/latex/base/article.cls
Document Class: article 2025/01/22 v1.4n Standard LaTeX document class
(/usr/local/texlive/2026/texmf-dist/tex/latex/base/size12.clo))
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsmath.sty
For additional information on amsmath, use the `?' option.
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amstext.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsgen.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsbsy.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsopn.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/amssymb.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/amsfonts.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/amscls/amsthm.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/geometry/geometry.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/keyval.sty)
(/usr/local/texlive/2026/texmf-dist/tex/generic/iftex/ifvtex.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/iftex/iftex.sty)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/graphicx.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/graphics.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/trig.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-cfg/graphics.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-def/pdftex.def)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/xcolor/xcolor.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-cfg/color.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/mathcolor.ltx))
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
code.tex))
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
s/tikzlibrarydecorations.markings.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibrarydecorations.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/modules/pgfmoduledecoration
s.code.tex))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/libraries/decorations/pgfli
brarydecorations.markings.code.tex))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibrarypositioning.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/latex/booktabs/booktabs.sty)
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/microtype.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/etoolbox/etoolbox.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/microtype-pdftex.def)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/microtype.cfg))
(/usr/local/texlive/2026/texmf-dist/tex/latex/tools/xspace.sty)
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/url/url.sty)
(/usr/local/texlive/2026/texmf-dist/tex/generic/bitset/bitset.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/bigintcalc/bigintcalc.sty)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/hpdftex.def
(/usr/local/texlive/2026/texmf-dist/tex/latex/rerunfilecheck/rerunfilecheck.sty

(/usr/local/texlive/2026/texmf-dist/tex/generic/uniquecounter/uniquecounter.sty
))) (/usr/local/texlive/2026/texmf-dist/tex/latex/cleveref/cleveref.sty)
==> First Aid for cleveref.sty applied!
(/usr/local/texlive/2026/texmf-dist/tex/latex/l3backend/l3backend-pdftex.def)
(/private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.aux)
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-cmr.cfg)
(/private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.out)
(/private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.out)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-msa.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-msb.cfg) [1{/usr/loc
al/texlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}]
(/private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.toc [2]) [3]
[4] [5] [6{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super
-ts1.enc}] [7] [8] [9] [10] [11] [12] [13] [14] [15] [16] [17] [18]
Underfull \hbox (badness 1881) in paragraph at lines 1178--1185
[]\OT1/cmtt/m/n/12 Proofs.hs\OT1/cmr/m/n/12 (+20) : the finite-case di-rected u
ni-va-lence checker \OT1/cmtt/m/n/12 checkFiniteDirected
[19] [20] [21] [22]
(/private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.aux) )
(see the transcript file for additional information)</usr/local/texlive/2026/te
xmf-dist/fonts/type1/public/amsfonts/cm/cmbx10.pfb></usr/local/texlive/2026/tex
mf-dist/fonts/type1/public/amsfonts/cm/cmbx12.pfb></usr/local/texlive/2026/texm
f-dist/fonts/type1/public/amsfonts/cm/cmbx8.pfb></usr/local/texlive/2026/texmf-
dist/fonts/type1/public/amsfonts/cm/cmbxti10.pfb></usr/local/texlive/2026/texmf
-dist/fonts/type1/public/amsfonts/cm/cmex10.pfb></usr/local/texlive/2026/texmf-
dist/fonts/type1/public/amsfonts/cm/cmitt10.pfb></usr/local/texlive/2026/texmf-
dist/fonts/type1/public/amsfonts/cm/cmmi10.pfb></usr/local/texlive/2026/texmf-d
ist/fonts/type1/public/amsfonts/cm/cmmi12.pfb></usr/local/texlive/2026/texmf-di
st/fonts/type1/public/amsfonts/cm/cmmi6.pfb></usr/local/texlive/2026/texmf-dist
/fonts/type1/public/amsfonts/cm/cmmi8.pfb></usr/local/texlive/2026/texmf-dist/f
onts/type1/public/amsfonts/cm/cmr10.pfb></usr/local/texlive/2026/texmf-dist/fon
ts/type1/public/amsfonts/cm/cmr12.pfb></usr/local/texlive/2026/texmf-dist/fonts
/type1/public/amsfonts/cm/cmr17.pfb></usr/local/texlive/2026/texmf-dist/fonts/t
ype1/public/amsfonts/cm/cmr6.pfb></usr/local/texlive/2026/texmf-dist/fonts/type
1/public/amsfonts/cm/cmr7.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/p
ublic/amsfonts/cm/cmr8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/publ
ic/amsfonts/cm/cmss10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/publi
c/amsfonts/cm/cmss12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public
/amsfonts/cm/cmss17.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/
amsfonts/cm/cmss8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/am
sfonts/cm/cmssbx10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/a
msfonts/cm/cmsy10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/am
sfonts/cm/cmsy8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsf
onts/cm/cmti10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfo
nts/cm/cmti12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfon
ts/cm/cmtt10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfont
s/cm/cmtt12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts
/symbols/msbm10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/cm-s
uper/sfrm1200.pfb>
Output written on /private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.
pdf (22 pages, 435154 bytes).
Transcript written on /private/tmp/oq3-latex-review.is70QS/oq3-directed-univale
nce.log.
Latexmk: Getting log file '/private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.log'
Latexmk: Examining '/private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.fls'
Latexmk: Examining '/private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.log'
Latexmk: Log file says output to '/private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.pdf'
Latexmk: All targets (/private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.pdf) are up-to-date

zsh:1: read-only variable: status

codex
The compile reached a PDF, but my shell snippet tripped over zsh’s read-only `status` variable after the build. I’m reading the final log directly now; the PDF generation itself completed.
exec
/usr/local/bin/zsh -lc 'tail -n 80 /private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.log' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd
File: umsb.fd 2013/01/14 v3.01 AMS symbols B
)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-msb.cfg
File: mt-msb.cfg 2005/06/01 v1.0 microtype config. file: AMS symbols (b) (RS)
)
Package microtype Info: Loading generic protrusion settings for font family
(microtype)             `cmss' (encoding: OT1).
(microtype)             For optimal results, create family-specific settings.
(microtype)             See the microtype manual for details.
 [1{/usr/local/texlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}

]
(/private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.toc [2])
\tf@toc=\write5
\openout5 = `oq3-directed-univalence.toc'.

 [3]
[4] [5] [6{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super
-ts1.enc}] [7] [8] [9] [10] [11] [12] [13] [14] [15] [16] [17] [18]
Underfull \hbox (badness 1881) in paragraph at lines 1178--1185
[]\OT1/cmtt/m/n/12 Proofs.hs\OT1/cmr/m/n/12 (+20) : the finite-case di-rected u
ni-va-lence checker \OT1/cmtt/m/n/12 checkFiniteDirected
 []

[19] [20] [21] [22]
(/private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.aux)
 ***********
LaTeX2e <2025-11-01>
L3 programming layer <2026-01-19>
 ***********
Package rerunfilecheck Info: File `oq3-directed-univalence.out' has not changed
.
(rerunfilecheck)             Checksum: 2792607ACF8CB22D90C760BCC85187E0;9272.
 ) 
Here is how much of TeX's memory you used:
 28060 strings out of 467525
 532476 string characters out of 5418982
 967143 words of memory out of 5000000
 56026 multiletter control sequences out of 15000+600000
 660523 words of font info for 296 fonts, out of 8000000 for 9000
 1141 hyphenation exceptions out of 8191
 98i,15n,108p,1033b,1086s stack positions out of 10000i,1000n,20000p,200000b,200000s
</usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmbx10.pfb
></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmbx12.pfb>
</usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmbx8.pfb></
usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmbxti10.pfb><
/usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmex10.pfb></
usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmitt10.pfb></
usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmmi10.pfb></u
sr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmmi12.pfb></us
r/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmmi6.pfb></usr/
local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmmi8.pfb></usr/lo
cal/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr10.pfb></usr/loca
l/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr12.pfb></usr/local/
texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr17.pfb></usr/local/te
xlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr6.pfb></usr/local/texli
ve/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr7.pfb></usr/local/texlive/
2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr8.pfb></usr/local/texlive/202
6/texmf-dist/fonts/type1/public/amsfonts/cm/cmss10.pfb></usr/local/texlive/2026
/texmf-dist/fonts/type1/public/amsfonts/cm/cmss12.pfb></usr/local/texlive/2026/
texmf-dist/fonts/type1/public/amsfonts/cm/cmss17.pfb></usr/local/texlive/2026/t
exmf-dist/fonts/type1/public/amsfonts/cm/cmss8.pfb></usr/local/texlive/2026/tex
mf-dist/fonts/type1/public/amsfonts/cm/cmssbx10.pfb></usr/local/texlive/2026/te
xmf-dist/fonts/type1/public/amsfonts/cm/cmsy10.pfb></usr/local/texlive/2026/tex
mf-dist/fonts/type1/public/amsfonts/cm/cmsy8.pfb></usr/local/texlive/2026/texmf
-dist/fonts/type1/public/amsfonts/cm/cmti10.pfb></usr/local/texlive/2026/texmf-
dist/fonts/type1/public/amsfonts/cm/cmti12.pfb></usr/local/texlive/2026/texmf-d
ist/fonts/type1/public/amsfonts/cm/cmtt10.pfb></usr/local/texlive/2026/texmf-di
st/fonts/type1/public/amsfonts/cm/cmtt12.pfb></usr/local/texlive/2026/texmf-dis
t/fonts/type1/public/amsfonts/symbols/msbm10.pfb></usr/local/texlive/2026/texmf
-dist/fonts/type1/public/cm-super/sfrm1200.pfb>
Output written on /private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.
pdf (22 pages, 435154 bytes).
PDF statistics:
 742 PDF objects out of 1000 (max. 8388607)
 653 compressed objects within 7 object streams
 160 named destinations out of 1000 (max. 500000)
 77677 words of extra memory for PDF output out of 89155 (max. 10000000)


exec
/usr/local/bin/zsh -lc 'rg -n "(''^!|LaTeX Warning|Package .* Warning|Overfull|Underfull|Undefined|Reference .* undefined|Citation .* undefined|Rerun|Missing|Emergency stop|badness)" /private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.log || true' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
705:Package: rerunfilecheck 2025-06-21 v1.11 Rerun checks for auxiliary files (HO)
876:Underfull \hbox (badness 1881) in paragraph at lines 1178--1185

exec
/usr/local/bin/zsh -lc 'pdfinfo /private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.pdf 2>/dev/null || ls -l /private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.pdf' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
Title:           
Subject:         
Keywords:        
Author:          
Creator:         LaTeX with hyperref
Producer:        pdfTeX-1.40.29
CreationDate:    Tue May  5 21:13:43 2026 CST
ModDate:         Tue May  5 21:13:43 2026 CST
Custom Metadata: yes
Metadata Stream: no
Tagged:          no
UserProperties:  no
Suspects:        no
Form:            none
JavaScript:      no
Pages:           22
Encrypted:       no
Page size:       612 x 792 pts (letter)
Page rot:        0
File size:       435154 bytes
Optimized:       no
PDF version:     1.7

codex
The final log is clean for errors, missing packages, broken refs, undefined citations, and overfull boxes. The one real formatting diagnostic is an underfull paragraph around a long monospace Haskell identifier in the implementation section.
exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/oq3-directed-univalence.tex | sed -n '1168,1187p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
  1168	\begin{itemize}
  1169	\item \texttt{Core.hs}: the core finite Segal type API
  1170	(ported and refactored from Volume~III's \texttt{DirectedSegal.hs}).
  1171	The library example \texttt{walkingArrow} corresponds to $\twoI$, used in
  1172	\cref{thm:nogo}; \texttt{parallelPair} encodes the parallel-pair fibre
  1173	input.
  1174	\item \texttt{Properties.hs}: the Segal property check
  1175	(\texttt{isSegal}), functoriality (\texttt{isFunctor}), the cylinder
  1176	construction (\texttt{cylinderSegal}), and the fibre-Segal refinement
  1177	(\texttt{isFibreSegal}) used by the no-go witness.
  1178	\item \texttt{Proofs.hs}: the finite-case directed univalence checker
  1179	\texttt{checkFinite\allowbreak Directed\allowbreak Univalence}
  1180	(witness for \cref{thm:fin-dir-univ}, near the section header
  1181	``Aggregate finite directed univalence witness'') and the no-go witness
  1182	\texttt{noGoWalking\allowbreak Arrow\allowbreak Fibre}
  1183	(witness for \cref{nogo:fibre-prelim}, defined immediately under the
  1184	``The no-go witness'' header).
  1185	\item \texttt{Main.hs}: a runnable demo printing the report of
  1186	\cref{thm:fin-dir-univ} on a $6$-type test library and the no-go
  1187	diagnostic.

exec
/usr/local/bin/zsh -lc "rg -n \"Underfull|Overfull|undefined|Citation|Reference|Label\\(s\\)|LaTeX Warning|Package .* Warning|"'^!" /private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.log || true' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
876:Underfull \hbox (badness 1881) in paragraph at lines 1178--1185

exec
/usr/local/bin/zsh -lc 'latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=/private/tmp/oq3-latex-review.is70QS papers/latex/oq3-directed-univalence.tex >/tmp/oq3-latex-review-rerun.out 2>&1; rc=$?; printf '"'rc=%s\\n' \""'$rc"; tail -n 20 /tmp/oq3-latex-review-rerun.out' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
rc=0
Rc files read (in order):
  NONE
Latexmk: This is Latexmk, John Collins, 9 March 2026. Version 4.88.
Latexmk: Nothing to do for 'papers/latex/oq3-directed-univalence.tex'.
Latexmk: All targets (/private/tmp/oq3-latex-review.is70QS/oq3-directed-univalence.pdf) are up-to-date


exec
/usr/local/bin/zsh -lc 'command -v chktex || true; command -v lacheck || true' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
/Library/TeX/texbin/chktex
/Library/TeX/texbin/lacheck

exec
/usr/local/bin/zsh -lc 'rg -n "[''^'"\\\\]%|~\\\\cite|\\\\cite\\{|\\\\ref\\{|\\\\cref\\{|\\\\Cref\\{|\\\\quad|\\\\qquad|\\\\;|\\\\,|\\\\"'!|'"\\\\\\[|\\\\\\]\" papers/latex/oq3-directed-univalence.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 2 in 0ms:
rg: regex parse error:
    (?:[^\]%|~\cite|\cite\{|\ref\{|\cref\{|\Cref\{|\quad|\qquad|\;|\,|\!|\\[|\\])
              ^^
error: unrecognized escape sequence

codex
I also found local `chktex` and `lacheck`, so I’m doing one static lint pass to catch spacing/style issues that TeX’s final log may not report.
exec
/usr/local/bin/zsh -lc 'lacheck papers/latex/oq3-directed-univalence.tex || true' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
"papers/latex/oq3-directed-univalence.tex", line 36: possible unwanted space at "{"
"papers/latex/oq3-directed-univalence.tex", line 322: perhaps you should insert a `~' before "\ref"
"papers/latex/oq3-directed-univalence.tex", line 323: perhaps you should insert a `~' before "\ref"
"papers/latex/oq3-directed-univalence.tex", line 324: perhaps you should insert a `~' before "\ref"
"papers/latex/oq3-directed-univalence.tex", line 325: perhaps you should insert a `~' before "\ref"
"papers/latex/oq3-directed-univalence.tex", line 326: perhaps you should insert a `~' before "\ref"
"papers/latex/oq3-directed-univalence.tex", line 327: perhaps you should insert a `~' before "\ref"
"papers/latex/oq3-directed-univalence.tex", line 328: perhaps you should insert a `~' before "\ref"
"papers/latex/oq3-directed-univalence.tex", line 329: perhaps you should insert a `~' before "\ref"

exec
/usr/local/bin/zsh -lc 'chktex -q -n 1 -n 8 -n 13 -n 24 -n 36 papers/latex/oq3-directed-univalence.tex || true' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
Warning 2 in papers/latex/oq3-directed-univalence.tex line 242: Non-breaking space (`~') should have been used.
\cite{BuchholtzGratzer2025} which was not available to Volume~III\@. The reverse  
^
Warning 2 in papers/latex/oq3-directed-univalence.tex line 322: Non-breaking space (`~') should have been used.
GWB recap (\cref{thm:gwb-recap}) & \ref{sec:framework} & \textbf{[Theorem]} (cite GWB 2024) \\  
                                  ^
Warning 2 in papers/latex/oq3-directed-univalence.tex line 323: Non-breaking space (`~') should have been used.
Necessary condition (\cref{prop:nec}) & \ref{sec:formulations} & \textbf{[Theorem]} \\  
                                       ^
Warning 2 in papers/latex/oq3-directed-univalence.tex line 324: Non-breaking space (`~') should have been used.
Finite directed univalence (\cref{thm:fin-dir-univ}) & \ref{sec:finite} & \textbf{[Theorem]} \\  
                                                      ^
Warning 2 in papers/latex/oq3-directed-univalence.tex line 325: Non-breaking space (`~') should have been used.
No-go theorem (\cref{thm:nogo}) & \ref{sec:nogo} & \textbf{[Theorem]} (this paper) \\  
                                 ^
Warning 2 in papers/latex/oq3-directed-univalence.tex line 326: Non-breaking space (`~') should have been used.
Half-reduction (\cref{thm:half-reduction}) & \ref{sec:half-reduction} & \textbf{[Theorem]} (this paper) \\  
                                            ^
Warning 2 in papers/latex/oq3-directed-univalence.tex line 327: Non-breaking space (`~') should have been used.
Rep-theoretic corollary (\cref{cor:rep-theory}) & \ref{sec:rep-theory} & \textbf{[Theorem]} \\  
                                                 ^
Warning 2 in papers/latex/oq3-directed-univalence.tex line 328: Non-breaking space (`~') should have been used.
Reverse reduction & \ref{sec:reverse-direction} & \textbf{[Open]} \\  
                   ^
Warning 2 in papers/latex/oq3-directed-univalence.tex line 329: Non-breaking space (`~') should have been used.
Full directed univalence (\cref{prob:seg-univ}) & \ref{sec:open} & \textbf{[Open]} \\  
                                                 ^
Warning 3 in papers/latex/oq3-directed-univalence.tex line 507: You should enclose the previous parenthesis with `{}'.
\Hom_{\Seg}(A,B)^{\mathrm{iso}} \arrow[r, "\funtohom"] \arrow[d, "\sim"'] & \Functor(A,B)^{\mathrm{eq}} \arrow[d, "\sim"] \\  
               ^
Warning 18 in papers/latex/oq3-directed-univalence.tex line 507: Use either `` or '' as an alternative to `"'.
\Hom_{\Seg}(A,B)^{\mathrm{iso}} \arrow[r, "\funtohom"] \arrow[d, "\sim"'] & \Functor(A,B)^{\mathrm{eq}} \arrow[d, "\sim"] \\  
                                          ^
Warning 18 in papers/latex/oq3-directed-univalence.tex line 507: Use either `` or '' as an alternative to `"'.
\Hom_{\Seg}(A,B)^{\mathrm{iso}} \arrow[r, "\funtohom"] \arrow[d, "\sim"'] & \Functor(A,B)^{\mathrm{eq}} \arrow[d, "\sim"] \\  
                                                    ^
Warning 18 in papers/latex/oq3-directed-univalence.tex line 507: Use either `` or '' as an alternative to `"'.
\Hom_{\Seg}(A,B)^{\mathrm{iso}} \arrow[r, "\funtohom"] \arrow[d, "\sim"'] & \Functor(A,B)^{\mathrm{eq}} \arrow[d, "\sim"] \\  
                                                                 ^
Warning 18 in papers/latex/oq3-directed-univalence.tex line 507: Use either `` or '' as an alternative to `"'.
\Hom_{\Seg}(A,B)^{\mathrm{iso}} \arrow[r, "\funtohom"] \arrow[d, "\sim"'] & \Functor(A,B)^{\mathrm{eq}} \arrow[d, "\sim"] \\  
                                                                      ^
Warning 3 in papers/latex/oq3-directed-univalence.tex line 507: You should enclose the previous parenthesis with `{}'.
\Hom_{\Seg}(A,B)^{\mathrm{iso}} \arrow[r, "\funtohom"] \arrow[d, "\sim"'] & \Functor(A,B)^{\mathrm{eq}} \arrow[d, "\sim"] \\  
                                                                                        ^
Warning 18 in papers/latex/oq3-directed-univalence.tex line 507: Use either `` or '' as an alternative to `"'.
\Hom_{\Seg}(A,B)^{\mathrm{iso}} \arrow[r, "\funtohom"] \arrow[d, "\sim"'] & \Functor(A,B)^{\mathrm{eq}} \arrow[d, "\sim"] \\  
                                                                                                                  ^
Warning 18 in papers/latex/oq3-directed-univalence.tex line 507: Use either `` or '' as an alternative to `"'.
\Hom_{\Seg}(A,B)^{\mathrm{iso}} \arrow[r, "\funtohom"] \arrow[d, "\sim"'] & \Functor(A,B)^{\mathrm{eq}} \arrow[d, "\sim"] \\  
                                                                                                                       ^
Warning 18 in papers/latex/oq3-directed-univalence.tex line 508: Use either `` or '' as an alternative to `"'.
(A =_{\Seg} B) \arrow[r, "\idtoeqv"'] & (A \eqv_{\Functor} B)  
                         ^
Warning 18 in papers/latex/oq3-directed-univalence.tex line 508: Use either `` or '' as an alternative to `"'.
(A =_{\Seg} B) \arrow[r, "\idtoeqv"'] & (A \eqv_{\Functor} B)  
                                  ^
Warning 3 in papers/latex/oq3-directed-univalence.tex line 768: You should enclose the previous parenthesis with `{}'.
$\mathsf{ArrType}(\mathrm{Par})_{a, a}$ but are not definitionally equal.  
                              ^
Warning 2 in papers/latex/oq3-directed-univalence.tex line 810: Non-breaking space (`~') should have been used.
\begin{definition}[$n$-coherent modality, after \cite{GWB2024,RiehlShulman}]\label{def:n-coherent}  
                                               ^
Warning 2 in papers/latex/oq3-directed-univalence.tex line 838: Non-breaking space (`~') should have been used.
\cite[Sections~3.2--3.3]{GWB2024} as adjoint to $\Disc$ in a way that  
^
Warning 2 in papers/latex/oq3-directed-univalence.tex line 932: Non-breaking space (`~') should have been used.
\begin{theorem}[Buchholtz--Gratzer cocompleteness, \cite{BuchholtzGratzer2025}, \textbf{[Theorem]}]\label{thm:bg-cocomp}  
                                                  ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1316: You should not use punctuation in front of quotes.
``Univalent foundations,''  
                       ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1321: You should not use punctuation in front of quotes.
``A type theory for synthetic $\infty$-categories,''  
                                                 ^
Warning 12 in papers/latex/oq3-directed-univalence.tex line 1322: Interword spacing (`\ ') should perhaps be used.
\textit{Higher Structures} \textbf{1}(1):116--193, 2017. arXiv:1705.07442.  
                                                        ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1326: You should not use punctuation in front of quotes.
``Directed univalence in simplicial homotopy type theory,''  
                                                        ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1331: You should not use punctuation in front of quotes.
``The Yoneda embedding in simplicial type theory,''  
                                                ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1336: You should not use punctuation in front of quotes.
``Cocompleteness in simplicial homotopy type theory,''  
                                                   ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1342: You should not use punctuation in front of quotes.
``The $\infty$-category of $\infty$-categories in simplicial type theory,''  
                                                                        ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1347: You should not use punctuation in front of quotes.
``Synthetic 1-categories in directed type theory,''  
                                                ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1352: You should not use punctuation in front of quotes.
``The universal cocartesian fibration,''  
                                     ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1372: You should not use punctuation in front of quotes.
``All $(\infty,1)$-toposes have strict univalent universes,''  
                                                          ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1377: You should not use punctuation in front of quotes.
``A theory of elementary higher toposes,''  
                                       ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1382: You should not use punctuation in front of quotes.
``Formalizing the $\infty$-categorical Yoneda lemma,''  
                                                   ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1387: You should not use punctuation in front of quotes.
``rzk: an experimental proof assistant for synthetic $\infty$-categories,''  
                                                                        ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1393: You should not use punctuation in front of quotes.
``Universes in simplicial type theory,''  
                                     ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1400: You should not use punctuation in front of quotes.
``Directed univalence: from Riehl--Shulman to a complete principle,''  
                                                                  ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1405: You should not use punctuation in front of quotes.
``Toward HoTT-RH: Langlands and analytic number theory,''  
                                                      ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1411: You should not use punctuation in front of quotes.
no-go observations,''  
                  ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1421: You should not use punctuation in front of quotes.
condensed mathematics,''  
                     ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1426: You should not use punctuation in front of quotes.
``Lectures on condensed mathematics,''  
                                   ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1431: You should not use punctuation in front of quotes.
``Light condensed sets,'' lecture notes, ongoing.  
                      ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1440: You should not use punctuation in front of quotes.
``Automating boundary filling in cubical Agda,''  
                                             ^

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/oq3-directed-univalence.tex | sed -n '236,246p;315,332p;804,813p;928,935p;1308,1441p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   236	the existence of the walking-arrow type as an inhabitant of $\Seg$.
   237	
   238	\paragraph{Half-reduction theorem (\cref{thm:half-reduction}).}
   239	We prove the forward direction of the lax-pullback reduction conjecture
   240	(\textbf{DU-Seg} $\Rightarrow$ closure of $\mathcal{K}_{\CSS}$ under the
   241	relevant lax pullback). The proof uses Buchholtz--Gratzer cocompleteness
   242	\cite{BuchholtzGratzer2025} which was not available to Volume~III\@. The reverse
   243	direction (closure $\Rightarrow$ \textbf{DU-Seg}) remains open; we describe in
   244	\cref{sec:reverse-direction} the precise infrastructure that would settle it,
   245	namely a synthetic Yoneda lemma that decodes lax fibres in $\mathcal{K}_{\CSS}$
   246	as Segal-type Hom-spaces, building on the Yoneda embedding work of Gratzer
   315	\begin{table}[h]
   316	\centering
   317	\caption{Stratification of the results in this paper.}\label{tab:stratification}
   318	\begin{tabular}{lll}
   319	\toprule
   320	Statement & Section & Status \\
   321	\midrule
   322	GWB recap (\cref{thm:gwb-recap}) & \ref{sec:framework} & \textbf{[Theorem]} (cite GWB 2024) \\
   323	Necessary condition (\cref{prop:nec}) & \ref{sec:formulations} & \textbf{[Theorem]} \\
   324	Finite directed univalence (\cref{thm:fin-dir-univ}) & \ref{sec:finite} & \textbf{[Theorem]} \\
   325	No-go theorem (\cref{thm:nogo}) & \ref{sec:nogo} & \textbf{[Theorem]} (this paper) \\
   326	Half-reduction (\cref{thm:half-reduction}) & \ref{sec:half-reduction} & \textbf{[Theorem]} (this paper) \\
   327	Rep-theoretic corollary (\cref{cor:rep-theory}) & \ref{sec:rep-theory} & \textbf{[Theorem]} \\
   328	Reverse reduction & \ref{sec:reverse-direction} & \textbf{[Open]} \\
   329	Full directed univalence (\cref{prob:seg-univ}) & \ref{sec:open} & \textbf{[Open]} \\
   330	\bottomrule
   331	\end{tabular}
   332	\end{table}
   804	
   805	\medskip\textbf{Sub-claim:} the four \TTT modalities $(\flat, \sharp, \Disc,
   806	\op)$ cannot internalise the Segal predicate $\isSegal$.
   807	
   808	We make this precise via the following coherence-level notion.
   809	
   810	\begin{definition}[$n$-coherent modality, after \cite{GWB2024,RiehlShulman}]\label{def:n-coherent}
   811	A modality $\mu : \U \to \U$ in \STT or \TTT is \emph{$n$-coherent} if its
   812	action on the universe is determined by its restriction to the $n$-truncated
   813	sub-universe $\U^{\leq n}$, in the following sense: for every type $A : \U$
   928	mediated by a directed $2$-cell $\alpha$ rather than an equality.
   929	
   930	\subsection{Buchholtz--Gratzer cocompleteness}
   931	
   932	\begin{theorem}[Buchholtz--Gratzer cocompleteness, \cite{BuchholtzGratzer2025}, \textbf{[Theorem]}]\label{thm:bg-cocomp}
   933	The Segal universe $\Seg$ is closed under small colimits computed pointwise
   934	in the underlying $\infty$-groupoid universe. Equivalently, the Segal universe
   935	is a cocomplete $(\infty,1)$-cosmos.
  1308	\bibitem{HoTTBook}
  1309	The Univalent Foundations Program,
  1310	\textit{Homotopy Type Theory: Univalent Foundations of Mathematics},
  1311	Institute for Advanced Study, Princeton, 2013.
  1312	\href{https://homotopytypetheory.org/book/}{homotopytypetheory.org/book}.
  1313	
  1314	\bibitem{Voevodsky}
  1315	V.~Voevodsky,
  1316	``Univalent foundations,''
  1317	Lecture at the Institute for Advanced Study, 2014.
  1318	
  1319	\bibitem{RiehlShulman}
  1320	E.~Riehl and M.~Shulman,
  1321	``A type theory for synthetic $\infty$-categories,''
  1322	\textit{Higher Structures} \textbf{1}(1):116--193, 2017. arXiv:1705.07442.
  1323	
  1324	\bibitem{GWB2024}
  1325	D.~Gratzer, J.~Weinberger, and U.~Buchholtz,
  1326	``Directed univalence in simplicial homotopy type theory,''
  1327	arXiv:2407.09146, 2024 (revised 2026).
  1328	
  1329	\bibitem{Gratzer2025Yoneda}
  1330	D.~Gratzer, J.~Weinberger, and U.~Buchholtz,
  1331	``The Yoneda embedding in simplicial type theory,''
  1332	arXiv:2501.13229; LICS 2025, doi:10.1109/LICS65433.2025.00017.
  1333	
  1334	\bibitem{BuchholtzGratzer2025}
  1335	U.~Buchholtz and D.~Gratzer,
  1336	``Cocompleteness in simplicial homotopy type theory,''
  1337	TYPES 2025, abstract and slides at
  1338	\href{https://ulrikbuchholtz.dk/types2025.pdf}{ulrikbuchholtz.dk/types2025.pdf}.
  1339	
  1340	\bibitem{InftyInfty2026}
  1341	D.~Gratzer, J.~Weinberger, and U.~Buchholtz,
  1342	``The $\infty$-category of $\infty$-categories in simplicial type theory,''
  1343	arXiv:2602.02218, 2026.
  1344	
  1345	\bibitem{AltenkirchNeumann2024}
  1346	J.~Neumann and T.~Altenkirch,
  1347	``Synthetic 1-categories in directed type theory,''
  1348	TYPES 2024, LIPIcs.TYPES.2024.7; arXiv:2410.19520.
  1349	
  1350	\bibitem{CisinskiNguyen2022}
  1351	D.-C.~Cisinski and H.~K.~Nguyen,
  1352	``The universal cocartesian fibration,''
  1353	arXiv:2210.08945, 2022.
  1354	
  1355	\bibitem{RiehlVerity}
  1356	E.~Riehl and D.~Verity,
  1357	\textit{Elements of $\infty$-Category Theory},
  1358	Cambridge Studies in Advanced Mathematics 194, Cambridge University Press, 2022.
  1359	
  1360	\bibitem{HTT}
  1361	J.~Lurie,
  1362	\textit{Higher Topos Theory},
  1363	Annals of Mathematics Studies 170, Princeton University Press, 2009.
  1364	
  1365	\bibitem{Bergner}
  1366	J.~E.~Bergner,
  1367	\textit{The Homotopy Theory of $(\infty,1)$-Categories},
  1368	London Mathematical Society Student Texts 90, Cambridge University Press, 2018.
  1369	
  1370	\bibitem{Shulman2019}
  1371	M.~Shulman,
  1372	``All $(\infty,1)$-toposes have strict univalent universes,''
  1373	arXiv:1904.07004, 2019.
  1374	
  1375	\bibitem{Rasekh2018}
  1376	N.~Rasekh,
  1377	``A theory of elementary higher toposes,''
  1378	arXiv:1805.03805, 2018.
  1379	
  1380	\bibitem{Kudasov2024}
  1381	N.~Kudasov, E.~Riehl, and J.~Weinberger,
  1382	``Formalizing the $\infty$-categorical Yoneda lemma,''
  1383	CPP 2024; arXiv:2309.08340.
  1384	
  1385	\bibitem{rzk}
  1386	N.~Kudasov \emph{et al.},
  1387	``rzk: an experimental proof assistant for synthetic $\infty$-categories,''
  1388	software, available at \texttt{https://github.com/rzk-lang/rzk}, version 0.7.0,
  1389	accessed May 2026.
  1390	
  1391	\bibitem{Buchholtz2025Universes}
  1392	U.~Buchholtz and D.~Gratzer,
  1393	``Universes in simplicial type theory,''
  1394	preprint, 2025; available at
  1395	\href{https://ulrikbuchholtz.dk/universes-in-simplicial-type-theory.pdf}%
  1396	{ulrikbuchholtz.dk/universes-in-simplicial-type-theory.pdf}.
  1397	
  1398	\bibitem{VolII-Directed}
  1399	The YonedaAI Collaboration,
  1400	``Directed univalence: from Riehl--Shulman to a complete principle,''
  1401	GrokRxiv:2026.05.directed-univalence (Volume~II Part~V).
  1402	
  1403	\bibitem{VolII-Langlands}
  1404	The YonedaAI Collaboration,
  1405	``Toward HoTT-RH: Langlands and analytic number theory,''
  1406	GrokRxiv:2026.05.langlands-analytic-number-theory (Volume~II Part~VI).
  1407	
  1408	\bibitem{VolIII-OQ3}
  1409	The YonedaAI Collaboration,
  1410	``Toward directed univalence for non-discrete types: a partial programme and
  1411	no-go observations,''
  1412	Volume~III paper for OQ3 (filed under the legacy slug
  1413	\texttt{oq4-directed-univalence-non-discrete} in Volume~III's directory
  1414	layout; renumbered to OQ3 from Volume~IV onward as discussed in
  1415	\cref{sec:intro}).
  1416	GrokRxiv:2026.05.oq4-directed-univalence-non-discrete.
  1417	
  1418	\bibitem{VolIII-OQ5}
  1419	The YonedaAI Collaboration,
  1420	``An $(\infty,1)$-topos for analytic Langlands: automorphic representations and
  1421	condensed mathematics,''
  1422	GrokRxiv:2026.05.oq5-infinity-topos-analytic-langlands (Volume~III).
  1423	
  1424	\bibitem{ClausenScholze2019}
  1425	D.~Clausen and P.~Scholze,
  1426	``Lectures on condensed mathematics,''
  1427	Lecture notes, University of Bonn, 2019.
  1428	
  1429	\bibitem{LightCondensed2025}
  1430	P.~Scholze,
  1431	``Light condensed sets,'' lecture notes, ongoing.
  1432	
  1433	\bibitem{Booij2020}
  1434	A.~B.~Booij,
  1435	\textit{Analysis in Univalent Type Theory},
  1436	PhD thesis, University of Birmingham, 2020.
  1437	
  1438	\bibitem{Mortberg2024}
  1439	J.~Dor\'{e}, E.~Cavallo, and A.~M\"{o}rtberg,
  1440	``Automating boundary filling in cubical Agda,''
  1441	FSCD 2024; arXiv:2402.12169.

exec
/usr/local/bin/zsh -lc "rg -n \"& \\\\ref\\{|after \\\\cite|, \\\\cite|\\\\cite\\{\" papers/latex/oq3-directed-univalence.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 2 in 0ms:
rg: regex parse error:
    (?:& \ref\{|after \cite|, \cite|\cite\{)
                      ^^
error: unrecognized escape sequence

codex
Reviewed `papers/latex/oq3-directed-univalence.tex` with `latexmk`/`pdflatex`. It compiles successfully to a 22-page PDF; no compilation errors, missing packages, undefined citations, undefined references, or overfull boxes remain after reruns.

Issues found:

1. Line 242: citation spacing.
   `cocompleteness \cite{BuchholtzGratzer2025}` allows a line break before the citation.
   Fix: `cocompleteness~\cite{BuchholtzGratzer2025}`.

2. Line 810: citation spacing in theorem title.
   `after \cite{GWB2024,RiehlShulman}` allows a line break before the citation.
   Fix: `after~\cite{GWB2024,RiehlShulman}`.

3. Lines 1178-1185: final LaTeX log reports:
   `Underfull \hbox (badness 1881) in paragraph at lines 1178--1185`.
   Cause: long monospace identifiers in the `Proofs.hs` item.
   Fix: make the identifiers more breakable, e.g. replace the inline `\texttt{checkFinite\allowbreak Directed\allowbreak Univalence}` / `\texttt{noGoWalking\allowbreak Arrow\allowbreak Fibre}` with shorter prose plus a displayed `\texttt{...}` line, or use explicit discretionary breakpoints such as `\texttt{checkFinite\discretionary{}{}{}Directed\discretionary{}{}{}Univalence}`.

VERDICT: NEEDS_FIX
2026-05-06T03:14:55.895474Z ERROR codex_core::session: failed to record rollout items: thread 019dfb46-3502-7281-8fba-8f0b242aa220 not found
tokens used
160,169
Reviewed `papers/latex/oq3-directed-univalence.tex` with `latexmk`/`pdflatex`. It compiles successfully to a 22-page PDF; no compilation errors, missing packages, undefined citations, undefined references, or overfull boxes remain after reruns.

Issues found:

1. Line 242: citation spacing.
   `cocompleteness \cite{BuchholtzGratzer2025}` allows a line break before the citation.
   Fix: `cocompleteness~\cite{BuchholtzGratzer2025}`.

2. Line 810: citation spacing in theorem title.
   `after \cite{GWB2024,RiehlShulman}` allows a line break before the citation.
   Fix: `after~\cite{GWB2024,RiehlShulman}`.

3. Lines 1178-1185: final LaTeX log reports:
   `Underfull \hbox (badness 1881) in paragraph at lines 1178--1185`.
   Cause: long monospace identifiers in the `Proofs.hs` item.
   Fix: make the identifiers more breakable, e.g. replace the inline `\texttt{checkFinite\allowbreak Directed\allowbreak Univalence}` / `\texttt{noGoWalking\allowbreak Arrow\allowbreak Fibre}` with shorter prose plus a displayed `\texttt{...}` line, or use explicit discretionary breakpoints such as `\texttt{checkFinite\discretionary{}{}{}Directed\discretionary{}{}{}Univalence}`.

VERDICT: NEEDS_FIX
