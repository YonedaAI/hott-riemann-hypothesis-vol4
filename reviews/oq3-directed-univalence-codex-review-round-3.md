---
reviewer: codex (OpenAI)
type: formatting
paper: oq3-directed-univalence
round: 3
date: 2026-05-06T03:15:34Z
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
session id: 019dfb48-a2e2-7282-9d8f-6e6fe1aebefa
--------
user
Review papers/latex/oq3-directed-univalence.tex (located at /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/oq3-directed-univalence.tex) for LaTeX formatting issues: compilation errors, missing packages, broken references, inconsistent styling, overfull/underfull boxes, spacing problems. List all issues with line numbers and concrete fixes. End your response with a VERDICT line --- exactly one of: VERDICT: PASS (no issues remain) or VERDICT: NEEDS_FIX (issues listed above must be fixed).
codex
I’ll do this as a read-only LaTeX review: first check repo build context and references, then compile or run the closest available LaTeX build to catch log-level issues.
exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/oq3-directed-univalence.tex | sed -n '1,260p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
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
   241	relevant lax pullback). The proof uses Buchholtz--Gratzer
   242	cocompleteness~\cite{BuchholtzGratzer2025} which was not available to
   243	Volume~III\@. The reverse
   244	direction (closure $\Rightarrow$ \textbf{DU-Seg}) remains open; we describe in
   245	\cref{sec:reverse-direction} the precise infrastructure that would settle it,
   246	namely a synthetic Yoneda lemma that decodes lax fibres in $\mathcal{K}_{\CSS}$
   247	as Segal-type Hom-spaces, building on the Yoneda embedding work of Gratzer
   248	\emph{et al.}~\cite{Gratzer2025Yoneda}.
   249	
   250	\paragraph{Synthetic representation-theoretic corollary (\cref{cor:rep-theory}).}
   251	We deduce that under \textbf{DU-Seg}, the synthetic universe of smooth
   252	representations of a directed group object satisfies a \emph{directed}
   253	structure-identity principle: equivalence of representations is a directed
   254	path in the universe. The no-go theorem implies this corollary cannot be derived
   255	from GWB alone: it requires either Buchholtz--Gratzer cocompleteness or a
   256	2-discreteness modality not currently known to be definable.
   257	
   258	\paragraph{Formalisation status.}
   259	We provide an \rzk{} formalisation under
   260	\texttt{rzk/oq3-\allowbreak directed-\allowbreak univalence/}

exec
/usr/local/bin/zsh -lc 'rg -n "hott-riemann|oq3-directed-univalence|directed-univalence|overfull|underfull" /Users/mlong/.codex/memories/MEMORY.md' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 1 in 0ms:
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
reviews/oq3-directed-univalence-codex-review-round-3.md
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
reviews/infra-comparison-lemmas-codex-review-round-2.md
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
reviews/infra-mathlib-cache-codex-review-round-2.md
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
papers/latex/infra-mathlib-cache.pdf
papers/latex/infra-comparison-lemmas.tex
papers/latex/oq3-directed-univalence.tex
lean/lakefile.lean
lean/lake-manifest.json
lean/Oq1CubicalZeta.lean
lean/InfraCauchyReals.lean
lean/lean-toolchain
lean/Oq5LanglandsTopos.lean
lean/Vol4.lean
lean/InfraMathlibCache.lean

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/oq3-directed-univalence.tex | sed -n '261,560p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   261	of the finite-Segal directed univalence and the precise statement of the
   262	no-go theorem; a Lean~4 shadow at
   263	\texttt{lean/\allowbreak Oq3\allowbreak Directed\allowbreak Univalence.lean}
   264	containing the half-reduction theorem (with explicit modal-categorical
   265	\texttt{axiom} placeholders for the $(\infty,1)$-cosmos infrastructure that
   266	Mathlib does not yet host) and a target statement of the open reverse
   267	direction; and a Haskell simulator under
   268	\texttt{src/oq3-\allowbreak directed-\allowbreak univalence/}
   269	that mechanises the
   270	walking-arrow no-go witness for finite cardinalities up to $4$.
   271	
   272	\subsection{Why this matters for the RH programme}\footnote{Volume~III
   273	labelled this open question \texttt{oq4-directed-univalence-non-discrete}
   274	(filing-system slug) but referred to it as \emph{OQ3} in the body of its
   275	Volume~II/III mission text. Volume~IV uses \texttt{oq3-directed-univalence}
   276	(slug) and OQ3 throughout, consistently with Volume~III's body usage. The
   277	two slugs identify the same mathematical problem; the renumbering is
   278	purely administrative.}
   279	
   280	Open questions OQ5 (the $(\infty,1)$-topos for analytic Langlands) and OQ1
   281	(the cubical $\zeta$ programme) consume directed-univalence content as a
   282	prerequisite. OQ5 in particular needs a directed structure-identity principle
   283	for automorphic representations to internalise the Langlands programme inside
   284	\HoTT~\cite{VolIII-OQ5}. The no-go theorem of \cref{thm:nogo} therefore has
   285	direct programmatic consequences: a positive proof of \textbf{DU-Seg} must
   286	either pre-suppose Buchholtz--Gratzer cocompleteness and the half-reduction
   287	\cref{thm:half-reduction}, or it must extend \TTT by a new modality. Either
   288	route is strictly stronger than the original GWB framework.
   289	
   290	\subsection{Outline}
   291	
   292	\Cref{sec:framework} fixes the type-theoretic setting, recapping \STT,
   293	\TTT, the Segal predicate, and the GWB theorem with the limitations we will
   294	need; reading it is recommended even for readers familiar with the field.
   295	\Cref{sec:formulations} states the four candidate directed-univalence
   296	principles and proves the necessary-agreement proposition. \Cref{sec:finite}
   297	proves directed univalence for finite Segal types; we reproduce the
   298	Volume~III argument with two corrections (a sharper transition-point bound and
   299	a corrected functoriality clause in case~5 of the cylinder Lemma). \Cref{sec:nogo}
   300	contains the no-go theorem (\cref{thm:nogo}) and a discussion of which
   301	auxiliary hypotheses do and do not bypass it.
   302	\Cref{sec:half-reduction} contains the half-reduction theorem
   303	(\cref{thm:half-reduction}) using Buchholtz--Gratzer cocompleteness.
   304	\Cref{sec:rep-theory} states the representation-theoretic corollary.
   305	\Cref{sec:reverse-direction} discusses the open reverse direction.
   306	\Cref{sec:implementation} describes the \rzk{}, Lean~4, and Haskell artefacts.
   307	\Cref{sec:discussion} contains discussion. \Cref{sec:conclusion} concludes.
   308	
   309	\subsection{Stratification policy}
   310	
   311	Following Volume~III's honest framing policy, every result is tagged
   312	\textbf{[Theorem]}, \textbf{[Conjectural]}, or \textbf{[Open]}, with status
   313	made explicit at the point of statement. The summary appears in
   314	\cref{tab:stratification}.
   315	
   316	\begin{table}[h]
   317	\centering
   318	\caption{Stratification of the results in this paper.}\label{tab:stratification}
   319	\begin{tabular}{lll}
   320	\toprule
   321	Statement & Section & Status \\
   322	\midrule
   323	GWB recap (\cref{thm:gwb-recap}) & \ref{sec:framework} & \textbf{[Theorem]} (cite GWB 2024) \\
   324	Necessary condition (\cref{prop:nec}) & \ref{sec:formulations} & \textbf{[Theorem]} \\
   325	Finite directed univalence (\cref{thm:fin-dir-univ}) & \ref{sec:finite} & \textbf{[Theorem]} \\
   326	No-go theorem (\cref{thm:nogo}) & \ref{sec:nogo} & \textbf{[Theorem]} (this paper) \\
   327	Half-reduction (\cref{thm:half-reduction}) & \ref{sec:half-reduction} & \textbf{[Theorem]} (this paper) \\
   328	Rep-theoretic corollary (\cref{cor:rep-theory}) & \ref{sec:rep-theory} & \textbf{[Theorem]} \\
   329	Reverse reduction & \ref{sec:reverse-direction} & \textbf{[Open]} \\
   330	Full directed univalence (\cref{prob:seg-univ}) & \ref{sec:open} & \textbf{[Open]} \\
   331	\bottomrule
   332	\end{tabular}
   333	\end{table}
   334	
   335	\section{Mathematical Framework: \STT, \TTT, and the GWB recap}\label{sec:framework}
   336	
   337	\subsection{Simplicial type theory in brief}
   338	
   339	We work in Riehl--Shulman's simplicial type theory \STT~\cite{RiehlShulman}
   340	extended by the modal apparatus of GWB~\cite{GWB2024}. \STT augments
   341	Martin--L\"of type theory with three layers:
   342	\begin{itemize}
   343	\item A strict directed interval $\twoI$ with two distinct endpoints
   344	$0,1 : \twoI$ and a partial order $\leq$.
   345	\item A second universe of \emph{topes}: cofibrant propositions over the
   346	affine cube of intervals, closed under $\top, \bot, \wedge, \vee$ and
   347	finitely many specific topes such as $0 \leq t$, $t \leq 1$.
   348	\item Extension types $\langle \prod_{t : I} A(t) \mid \Phi \mapsto a \rangle$,
   349	the type of dependent functions from a shape $I \subseteq \twoI^n$ that on
   350	the sub-shape $\Phi$ agree definitionally with a prescribed partial term $a$.
   351	\end{itemize}
   352	
   353	The directed identity type is then defined as an extension:
   354	
   355	\begin{definition}[Hom-type]\label{def:hom-type}
   356	For a type $A$ and elements $a, b : A$,
   357	\[
   358	\Hom_A(a,b) \;:=\; \langle \prod_{t : \twoI} A \mid (t \equiv 0) \mapsto a, \,(t \equiv 1) \mapsto b \rangle.
   359	\]
   360	This is the type of paths in $A$ from $a$ to $b$ along the directed interval, and need not be invertible.
   361	\end{definition}
   362	
   363	\subsection{Segal and Rezk predicates}
   364	
   365	\begin{definition}[Segal type]\label{def:segal}
   366	A type $A$ is \emph{Segal} if for every triple $a, b, c : A$ and every pair
   367	$f : \Hom_A(a,b)$, $g : \Hom_A(b,c)$, the type of fillers
   368	\[
   369	\sum_{h : \Hom_A(a,c)}\, \Hom\text{-}\mathrm{cell}(f, g; h)
   370	\]
   371	is contractible. The predicate is denoted $\isSegal(A)$.
   372	\end{definition}
   373	
   374	\begin{definition}[Rezk type]\label{def:rezk}
   375	A Segal type $A$ is \emph{Rezk-complete} (an \emph{$\infty$-category} in
   376	\STT) if every isomorphism in $A$ is an identity, that is,
   377	\[
   378	\isRezk(A) \;:=\; \isSegal(A) \times \prod_{a, b : A} \isContr\bigl(\sum_{f : \Hom_A(a,b)} \mathsf{isIso}(f) \to (a =_A b)\bigr).
   379	\]
   380	\end{definition}
   381	
   382	The Rezk types model complete Segal spaces, hence
   383	$(\infty,1)$-categories~\cite{RiehlShulman,Bergner}.
   384	
   385	\subsection{Modalities of \TTT}
   386	
   387	GWB extend \STT with four modalities: $\flat$ (crisp), $\sharp$ (sharp), $\Disc$
   388	(discreteness), $\op$ (opposite). The discreteness modality $\Disc$ defines
   389	the discrete sub-universe.
   390	
   391	\begin{definition}[Discrete type, GWB Definition~3.4]\label{def:discrete}
   392	A type $A$ is \emph{discrete} if every Hom-type collapses to identity:
   393	\[
   394	\isDisc(A) \;:=\; \prod_{a,b : A}\, \mathsf{isEquiv}\bigl(\Hom_A(a,b) \to (a =_A b)\bigr).
   395	\]
   396	\end{definition}
   397	
   398	The universe $\Spc \subseteq \U$ of discrete types is internal to \TTT.
   399	
   400	\subsection{The GWB theorem and its four-step proof}
   401	
   402	\begin{theorem}[GWB 2024, directed univalence for $\Spc$, \textbf{[Theorem]}]\label{thm:gwb-recap}
   403	In \TTT, for every $A, B : \Spc$, the comparison map
   404	\[
   405	\funtohom_{\Spc} : \Hom_{\Spc}(A,B) \xrightarrow{\;\eqv\;} (A \to B).
   406	\]
   407	is an equivalence.
   408	\end{theorem}
   409	
   410	\begin{proof}[Proof structure (after~\cite{GWB2024}, with steps annotated)]
   411	The proof proceeds in four steps:
   412	\begin{enumerate}
   413	\item[(GWB-1)] \emph{Construction of an inverse $\homtofun_{\Spc}$.}
   414	For $f : A \to B$ with $A, B$ discrete, $f$ is functorial automatically and one
   415	defines $\homtofun(f)$ as the directed path obtained by interpolating along $\twoI$.
   416	\item[(GWB-2)] \emph{Compatibility with composition.}
   417	Discreteness ensures the coherence cells required to make $\homtofun \circ \funtohom = \id$
   418	are uniquely determined.
   419	\item[(GWB-3)] \emph{Discrete-fibre completeness}
   420	(\cref{lem:gwb-5-7} below, restating GWB Lemma~5.7).
   421	Every fibre of the universal coCartesian fibration $\widetilde{\Spc} \to \Spc$
   422	(in the sense of Cisinski--Nguyen~\cite{CisinskiNguyen2022}) is discrete;
   423	this is what enables the inverse to be globally well-defined.
   424	\item[(GWB-4)] \emph{Globalisation by glueing.}
   425	Using the modalities of \TTT, the local inverse on each fibre is glued to a
   426	global inverse.
   427	\end{enumerate}
   428	\end{proof}
   429	
   430	For convenience we restate the load-bearing lemma of step~(GWB-3) here, with
   431	the same statement as in~\cite[Lemma~5.7]{GWB2024}.
   432	
   433	\begin{lemma}[GWB Lemma~5.7, restated]\label{lem:gwb-5-7}
   434	For every $A : \Spc$, the fibre of the universal coCartesian fibration
   435	$\widetilde{\Spc} \to \Spc$ over $A$, namely $\widetilde{\Spc}_A$, is
   436	discrete.
   437	\end{lemma}
   438	
   439	\Cref{thm:nogo} below makes precise that step~(GWB-3), and only step~(GWB-3),
   440	fails to extend.
   441	
   442	\subsection{The universe of Segal types}
   443	
   444	\begin{definition}[Segal universe]\label{def:seg-universe}
   445	The \emph{Segal universe} is
   446	\[
   447	\Seg \;:=\; \sum_{A : \U}\, \isSegal(A).
   448	\]
   449	\end{definition}
   450	
   451	\begin{remark}[Universe size]
   452	$\Seg$ is itself a type in a higher universe.  We adopt the standard
   453	universe-polymorphism assumption of \STT/\TTT~\cite[Section~2.1]{RiehlShulman}:
   454	\STT comes equipped with a cumulative tower $\U_0 : \U_1 : \U_2 : \cdots$
   455	and the predicate $\isSegal$ takes values in propositions; hence
   456	$\sum_{A : \U_n} \isSegal(A) : \U_{n+1}$. We treat $\Seg$ as a
   457	$2$-truncated type-theoretic universe in $\U_{n+1}$ whose Hom-type is
   458	defined by extension along $\twoI$ as in \cref{def:hom-type}. The
   459	cocompleteness theorem of
   460	Buchholtz--Gratzer~\cite{BuchholtzGratzer2025} guarantees $\Seg$ is itself
   461	a Segal type.
   462	\end{remark}
   463	
   464	\section{Formulations of directed univalence beyond the discrete}\label{sec:formulations}
   465	
   466	\subsection{Four candidate principles, ordered by strength}
   467	
   468	\begin{definition}[$\Spc$-directed univalence, the GWB theorem]\label{def:du-spc}
   469	\textbf{(DU-Spc)} For all $A, B : \Spc$,
   470	$\funtohom_{\Spc} : \Hom_{\Spc}(A,B) \eqv (A \to B)$.
   471	\end{definition}
   472	
   473	\begin{definition}[$1$-Segal directed univalence]\label{def:du-1seg}
   474	\textbf{(DU-1Seg)} For all $A, B : \Seg$ that are $1$-truncated, the canonical map
   475	\[
   476	\funtohom_{\mathrm{1Seg}} : \Hom_{\mathrm{1Seg}}(A,B) \to \Functor(A,B)
   477	\]
   478	is an equivalence.
   479	\end{definition}
   480	
   481	\begin{definition}[Segal directed univalence]\label{def:du-seg}
   482	\textbf{(DU-Seg)} For all $A, B : \Seg$,
   483	\[
   484	\funtohom_{\Seg} : \Hom_{\Seg}(A,B) \to \Functor(A,B)
   485	\]
   486	is an equivalence.
   487	\end{definition}
   488	
   489	\begin{definition}[Rezk directed univalence]\label{def:du-rezk}
   490	\textbf{(DU-Rezk)} For all $A, B : \Rezk \subseteq \Seg$,
   491	\[
   492	\funtohom_{\Rezk} : \Hom_{\Rezk}(A,B) \to \Functor(A,B)
   493	\]
   494	is an equivalence.
   495	\end{definition}
   496	
   497	The four principles are partially ordered:
   498	\textbf{DU-Spc} $\subseteq$ \textbf{DU-1Seg} $\subseteq$ \textbf{DU-Seg},
   499	and \textbf{DU-Rezk} is a sub-statement of \textbf{DU-Seg}. GWB~\cite{GWB2024}
   500	proves \textbf{DU-Spc}; the rest are open.
   501	
   502	\subsection{Necessary agreement with symmetric univalence}
   503	
   504	\begin{proposition}[Necessary agreement, \textbf{[Theorem]}]\label{prop:nec}
   505	Suppose \textbf{DU-Seg} holds. Then for any $A, B : \Seg$, the diagram
   506	\[
   507	\begin{tikzcd}
   508	\Hom_{\Seg}(A,B)^{\mathrm{iso}} \arrow[r, "\funtohom"] \arrow[d, "\sim"'] & \Functor(A,B)^{\mathrm{eq}} \arrow[d, "\sim"] \\
   509	(A =_{\Seg} B) \arrow[r, "\idtoeqv"'] & (A \eqv_{\Functor} B)
   510	\end{tikzcd}
   511	\]
   512	commutes up to higher coherence, where the left vertical arrow is induced by
   513	Rezk completion and the right vertical by inverting equivalences.
   514	\end{proposition}
   515	
   516	\begin{proof}
   517	Restrict $\funtohom$ to the subtype of invertible directed paths; these are by
   518	definition equivalences. Symmetric univalence, applied to the underlying
   519	$\infty$-groupoid of $\Seg$, supplies the bottom horizontal arrow. The vertical
   520	arrows are the Rezk-completion factorisation. Naturality of $\funtohom$ in
   521	$\twoI$ is automatic from the extension-type definition of $\Hom$ and supplies
   522	the commutativity.
   523	\end{proof}
   524	
   525	\subsection{The decomposition obstacle}
   526	
   527	When $A, B$ are non-discrete, the codomain of $\funtohom$ is no longer the
   528	function type $A \to B$ but the strictly larger Functor type $\Functor(A, B)$.
   529	The latter has additional cohomological structure (it is itself a Segal type
   530	with non-trivial higher hom-data), while $\Hom_{\Seg}(A,B)$ is in general a
   531	more rigidly directed object. Asking $\funtohom$ to be an equivalence is asking
   532	that two non-trivial higher-categorical structures coincide.
   533	
   534	\begin{remark}[The discrete simplification]
   535	When $A, B$ are discrete, $\Functor(A,B) = (A \to B)$ because every map between
   536	discrete types is automatically functorial. This collapses the codomain and is
   537	exactly what makes the GWB proof go through.
   538	\end{remark}
   539	
   540	\section{The finite-Segal partial theorem}\label{sec:finite}
   541	
   542	We reproduce Volume~III's finite-Segal directed univalence theorem with two
   543	small corrections to the proof: a sharper transition-point bound (the
   544	Volume~III bound was correct but inelegant) and a corrected functoriality
   545	clause in case~5 of the cylinder lemma.
   546	
   547	\subsection{Finite Segal types}
   548	
   549	\begin{definition}[Finite Segal type]\label{def:finite-segal}
   550	A Segal type $A$ is \emph{finite} if (i) the underlying type of objects is
   551	equivalent to $\mathsf{Fin}(n)$ for some $n : \N$; and (ii) for every pair
   552	of objects $a, b : A$, the Hom-type $\Hom_A(a,b)$ is equivalent to
   553	$\mathsf{Fin}(m_{a,b})$ for some $m_{a,b} : \N$.
   554	\end{definition}
   555	
   556	The universe of finite Segal types $\Seg^{\mathrm{fin}} \subseteq \Seg$
   557	comprises Segal types satisfying \cref{def:finite-segal}.
   558	
   559	\begin{example}[The walking arrow]
   560	The Segal type $\twoI$ has objects $\{0, 1\}$ and a single non-identity

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/oq3-directed-univalence.tex | sed -n '561,920p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   561	morphism $0 \to 1$. It is finite Segal but not discrete. It is the
   562	\emph{universal} finite non-discrete Segal type and the witness type used in
   563	\cref{thm:nogo} below.
   564	\end{example}
   565	
   566	\begin{example}[The path category $A_3$]
   567	$A_3 := \bullet \to \bullet \to \bullet$ has $3$ objects, Hom matrix
   568	$M_{A_3}[i,j] = \mathbb{1}[i \leq j]$, and a single non-trivial composition.
   569	\end{example}
   570	
   571	\subsection{Finite directed univalence}
   572	
   573	\begin{theorem}[Finite directed univalence, \textbf{[Theorem]}]\label{thm:fin-dir-univ}
   574	For all $A, B : \Seg^{\mathrm{fin}}$, the comparison map
   575	\[
   576	\funtohom_{\mathrm{fin}} : \Hom_{\Seg^{\mathrm{fin}}}(A,B) \to \Functor(A,B)
   577	\]
   578	is an equivalence.
   579	\end{theorem}
   580	
   581	\begin{proof}
   582	We give the corrected version of the Volume~III proof. Fix
   583	$A, B : \Seg^{\mathrm{fin}}$ with object cardinalities $n_A, n_B$ and Hom
   584	cardinality matrices $M_A, M_B$.
   585	
   586	\medskip\noindent\textbf{Step 1: Discrete-step decoding.}
   587	A directed path $p : \Hom_{\Seg^{\mathrm{fin}}}(A,B)$ is, by
   588	\cref{def:hom-type}, a term $p : \prod_{t:\twoI} \Seg^{\mathrm{fin}}$ with
   589	$p(0) \equiv A,\ p(1) \equiv B$. The set of finite Segal types up to
   590	isomorphism is countable: each is determined by $(n, M, \circ)$ up to
   591	relabelling. The number of distinct types appearing along $p$ is bounded
   592	above by
   593	\[
   594	N_{\max} := |\{C : \Seg^{\mathrm{fin}} : |C| \leq |A| + |B| + n_A n_B M_B^{\max}\}|,
   595	\]
   596	where $|C|$ is the total cell count of $C$ and $M_B^{\max} := \max_{i,j} M_B[i,j]$.
   597	This is a more precise bound than the Volume~III bound.
   598	The bound holds because every intermediate type is a sub-type of the
   599	mapping cylinder $A \cup_F B$ for some $F : \Functor(A,B)$, hence has cell
   600	count bounded by $|A| + |B| + n_A n_B M_B^{\max}$.
   601	
   602	The set $N_{\max}$ is finite. Hence $p$ visits only finitely many types and
   603	factors through a finite linear sequence
   604	\[
   605	A = p_{t_0} \;\xrightarrow{e_1}\; p_{t_1} \;\xrightarrow{e_2}\; \cdots
   606	\;\xrightarrow{e_k}\; p_{t_k} = B,
   607	\]
   608	with each $e_i$ an elementary functor. Composing gives
   609	$\funtohom_{\mathrm{fin}}(p) := e_k \circ \cdots \circ e_1$, a functor $A \to B$.
   610	
   611	\medskip\noindent\textbf{Step 2: Mapping cylinder construction.}
   612	For $F : \Functor(A,B)$ define the cylinder $A \cup_F B$ with objects
   613	$\mathsf{Ob}(A) \sqcup \mathsf{Ob}(B)$ and Hom matrix
   614	\[
   615	\mathsf{Hom}_{A\cup_F B}(x,y) =
   616	\begin{cases}
   617	\Hom_A(x,y) & x, y \in A,\\
   618	\Hom_B(x,y) & x, y \in B,\\
   619	\Hom_B(F(x), y) & x \in A, y \in B,\\
   620	\emptyset & x \in B, y \in A.
   621	\end{cases}
   622	\]
   623	Composition is defined by case analysis. We give the five cases explicitly,
   624	correcting the Volume~III statement of case~5.
   625	
   626	\begin{lemma}[Mapping-cylinder Segal, \textbf{[Theorem]}]\label{lem:cyl-segal}
   627	$A \cup_F B$ is Segal: for every $(\phi, \psi)$, the type of fillers
   628	$\sum_{\theta} \mathrm{Hom\text{-}cell}(\phi, \psi; \theta)$ is contractible.
   629	\end{lemma}
   630	
   631	\begin{proof}
   632	The five cases for the triple $(x, y, z)$:
   633	\begin{itemize}
   634	\item Case 1, $x,y,z \in A$: contractibility from $\isSegal(A)$.
   635	\item Case 2, $x,y,z \in B$: from $\isSegal(B)$.
   636	\item Case 3, $x \in A, y, z \in B$: from $\isSegal(B)$ on $(F(x), y, z)$.
   637	\item Case 4, $x, y \in A, z \in B$: from $\isSegal(B)$ on $(F(x), F(y), z)$
   638	    plus the functoriality witness $F(\phi) : F(x) \to F(y)$. Functoriality
   639	    of $F$ ensures the choice of representative $F(\phi)$ is unique up to
   640	    identity.
   641	\item Case 5 (corrected), $x \in A$ and $z \in A$: this case is
   642	    \emph{vacuous}, not reduced. It is vacuous because every directed path
   643	    from $x \in A$ to $z \in A$ in the cylinder either lies entirely in
   644	    $A$ (handled by case~1) or passes through $B$. If $\phi : x \to y$
   645	    with $y \in B$ and $\psi : y \to z$, then $\psi$ would be a morphism
   646	    $B \to A$, which by definition of the cylinder is in the empty Hom-type.
   647	    Hence case~5 contributes no live composable pairs and the contractibility
   648	    obligation is vacuously satisfied. (The Volume~III paper subsumed this
   649	    correctly under \emph{any of $x, y \in B$} but did not note the
   650	    sub-case decomposition.)
   651	\end{itemize}
   652	\end{proof}
   653	
   654	\medskip\noindent\textbf{Step 3: Inverse equations.}
   655	Define $\homtofun_{\mathrm{fin}}(F)(t)$ on $\twoI$ by
   656	\[
   657	\homtofun_{\mathrm{fin}}(F)(t) :=
   658	\begin{cases}
   659	A & t \equiv 0,\\
   660	B & t \equiv 1,\\
   661	A \cup_F B & 0 < t < 1.
   662	\end{cases}
   663	\]
   664	The case-split term is a valid extension term in \STT because the
   665	boundary tope $(t \equiv 0) \vee (t \equiv 1)$ is cofibrant in the tope layer
   666	of \STT~\cite[Section~2.3]{RiehlShulman}; cofibrancy of a tope $\Phi$ in
   667	$\twoI^n$ guarantees that any extension type
   668	$\langle \prod_{t : \twoI} A \mid \Phi \mapsto a \rangle$ is well-defined whenever
   669	the proposed value on the complement of $\Phi$ agrees definitionally with $a$
   670	on $\Phi$. In our case the complement is the open interval $(0,1) \subset \twoI$
   671	and the proposed value $A \cup_F B$ admits sub-Segal-type isomorphisms to $A$
   672	at $t = 0$ and to $B$ at $t = 1$ via the obvious inclusions; both
   673	isomorphisms are definitional in the finite-cardinality bookkeeping. Hence
   674	the case-split is a valid extension. (Volume~III's piecewise-construction
   675	remark~\cite{VolIII-OQ3} gives the same construction; we have spelled out
   676	the cofibrancy step here for readers less familiar with extension types in
   677	\STT.)
   678	
   679	\medskip\noindent\textbf{Step 4: Inverse equations by induction.}
   680	We prove by induction on $n := |A| + |B|$ that
   681	\begin{align*}
   682	\funtohom_{\mathrm{fin}}(\homtofun_{\mathrm{fin}}(F)) &= F, \\
   683	\homtofun_{\mathrm{fin}}(\funtohom_{\mathrm{fin}}(p)) &= p
   684	\end{align*}
   685	on all $F : \Functor(A,B)$, $p : \Hom_{\Seg^{\mathrm{fin}}}(A,B)$ with
   686	$|A| + |B| \leq n$. Base case $n \leq 2$ by inspection; inductive step
   687	identical to Volume~III.
   688	
   689	\medskip\noindent\textbf{Step 5: Computational cross-check.}
   690	The Haskell simulator (\cref{sec:implementation}) verifies the bijection on a
   691	test library including $\twoI$, the parallel pair, $A_3$, finite groupoids of
   692	order up to $4$, and $\mathsf{Fin}(n)$ for $n \leq 4$.
   693	\end{proof}
   694	
   695	\begin{remark}[On the strength of \cref{thm:fin-dir-univ}]\label{rmk:fin-strength}
   696	The theorem is genuinely partial: it does not extend to types with countably
   697	many morphisms, nor to higher Segal types. It captures small categories with
   698	finitely many cells.
   699	\end{remark}
   700	
   701	\section{The no-go theorem}\label{sec:nogo}
   702	
   703	We now state and prove the central new result of this paper.
   704	
   705	\subsection{Statement}
   706	
   707	\begin{definition}[Fibre-rank]\label{def:fibre-rank}
   708	A type $A : \Seg$ has \emph{fibre-rank} $1$ if it is non-discrete and
   709	$1$-truncated, that is, $A$ has no non-trivial $2$-cells. In particular, the
   710	walking arrow $\twoI$ has fibre-rank $1$.
   711	\end{definition}
   712	
   713	\begin{theorem}[GWB pattern is not Segal-extensible, \textbf{[Theorem]}]\label{thm:nogo}
   714	Let $\mathcal{P}$ be any proof of \textbf{DU-Seg} obtained by the GWB
   715	four-step pattern, that is, a proof of the form
   716	\begin{enumerate}
   717	\item construct $\homtofun_{\Seg}(F)$ in the universal coCartesian
   718	fibration $\widetilde{\Seg} \to \Seg$;
   719	\item verify compatibility with composition;
   720	\item verify the fibre $\widetilde{\Seg}_A$ satisfies a fibrewise hypothesis $H$
   721	that enables \cref{lem:gwb-5-7}-style globalisation;
   722	\item glue under the four \TTT modalities to a global inverse.
   723	\end{enumerate}
   724	Then $H$ implies that for every fibre-rank-$1$ type $A : \Seg$
   725	(\cref{def:fibre-rank}), the fibre $\widetilde{\Seg}_A$ is discrete.
   726	In particular, $H$ implies $\widetilde{\Seg}_{\twoI}$ is discrete;
   727	but every discrete type is trivially Segal, while
   728	\cref{nogo:fibre-prelim} proves that $\widetilde{\Seg}_{\twoI}$ is
   729	\emph{not} Segal. The two conclusions contradict each other. Therefore
   730	no proof $\mathcal{P}$ exists in \TTT alone: any proof of \textbf{DU-Seg}
   731	must use machinery strictly beyond the GWB four-step pattern.
   732	\end{theorem}
   733	
   734	\subsection{Pre-lemma: the parallel-pair fibre is not Segal}
   735	
   736	\begin{lemma}[Volume III no-go observation, made structural,
   737	\textbf{[Theorem]}]\label{nogo:fibre-prelim}
   738	The fibre $\widetilde{\Seg}_{\twoI}$ of the universal coCartesian fibration
   739	over the walking arrow is not Segal.
   740	\end{lemma}
   741	
   742	\begin{proof}
   743	By definition $\widetilde{\Seg}_{\twoI} \eqv \sum_{B : \Seg} \Functor(\twoI, B)
   744	= \sum_{B : \Seg} \mathsf{ArrType}(B)$. An \emph{object} in this fibre is a
   745	pair $(B, f)$ where $B : \Seg$ and $f : \mathsf{ArrType}(B)$ is an arrow in
   746	$B$. A \emph{morphism} from $(B_1, f_1)$ to $(B_2, f_2)$ is a pair $(g_{12},
   747	\alpha_1)$ where $g_{12} : B_1 \to B_2$ is a morphism in $\Seg$ and $\alpha_1
   748	: g_{12} \cdot f_1 \Rightarrow f_2$ is a $2$-cell in $B_2$. Composition of
   749	morphisms in the fibre composes the underlying $\Seg$-morphisms and pastes
   750	the $2$-cells. A composable triple is therefore a pair of fibre-morphisms
   751	$(g_{12}, \alpha_1) : (B_1, f_1) \to (B_2, f_2)$ and $(g_{23}, \alpha_2) :
   752	(B_2, f_2) \to (B_3, f_3)$.
   753	
   754	Take three objects in this fibre $O_i := (\mathrm{Par}, f_i)$, $i = 1, 2, 3$,
   755	where $\mathrm{Par}$ is the parallel pair, $f_1, f_2, f_3 \in \{a, b\}$ are
   756	the two parallel arrows in $\mathrm{Par}$, and connect them by fibre-morphisms
   757	with underlying $\Seg$-morphism $g_{12} = g_{23} := \id_\mathrm{Par}$.
   758	Then $\alpha_1 : f_1 \Rightarrow f_2$ and $\alpha_2 : f_2 \Rightarrow f_3$
   759	are $2$-cells in the parallel pair, which is non-Rezk: every
   760	morphism is invertible up to a $2$-cell, but distinct invertible morphisms
   761	need not be propositionally equal.
   762	
   763	The composite $\alpha_2 \circ \alpha_1$ is the type of $2$-cells
   764	$f_1 \Rightarrow f_3$. If $f_1 = f_3 \in \{a\}$ and $f_2 \in \{b\}$, then
   765	$\alpha_1 : a \Rightarrow b$ and $\alpha_2 : b \Rightarrow a$, and the
   766	composite is a $2$-cell $a \Rightarrow a$. The space of such
   767	$2$-cells in the parallel pair includes $\mathrm{id}_a$ and the non-trivial
   768	$\beta := \alpha_2 \circ \alpha_1$. Both inhabit the same Hom-cell type
   769	$\mathsf{ArrType}(\mathrm{Par})_{a, a}$ but are not definitionally equal.
   770	Hence the type
   771	\[
   772	\sum_{\gamma : \alpha_1 \cdot \alpha_2} \mathrm{Hom\text{-}cell}(\alpha_1, \alpha_2; \gamma)
   773	\]
   774	has at least two distinct elements ($\id_a$ and $\beta$). It is therefore not
   775	contractible, so $\widetilde{\Seg}_{\twoI}$ is not Segal.
   776	\end{proof}
   777	
   778	\subsection{Proof of the no-go theorem}
   779	
   780	\begin{proof}[Proof of \cref{thm:nogo}]
   781	Suppose $\mathcal{P}$ is a proof of \textbf{DU-Seg} of the GWB four-step
   782	shape. Step (3) requires a fibrewise hypothesis $H$ that lets the GWB Lemma~5.7
   783	analogue go through. We argue that any such $H$ must imply the fibre is
   784	discrete.
   785	
   786	The role of \cref{lem:gwb-5-7} in GWB is to provide a \emph{contractibility-up-to-fibre}
   787	witness so that the inverse construction at each fibre is a well-defined element
   788	rather than a relation. Concretely, GWB use that the fibre is closed under
   789	finite limits in the discrete sub-universe of \TTT\@. Closure under finite limits
   790	in a sub-universe $\mathcal{V} \subseteq \U$ requires $\mathcal{V}$ to be
   791	$0$-truncated relative to its ambient universe (because finite limits in a
   792	$1$-truncated universe carry $1$-coherent obligations that the $0$-coherent
   793	modal apparatus of \TTT cannot supply); this $0$-truncation property is exactly
   794	the discreteness condition. In other words, $\Spc \subseteq \U$ inherits
   795	finite-limit closure precisely because $\Spc$ is $0$-truncated.
   796	
   797	The substitution of $\Spc$ by $\Seg$ would replace $\mathcal{V} = \Spc$ by
   798	$\mathcal{V} = \Seg$. But $\Seg$ is in general $2$-truncated, not
   799	$0$-truncated, in \TTT\@. Hence the analogue of \cref{lem:gwb-5-7} requires
   800	either (i) the fibre to be exactly discrete --- in which case the proof
   801	collapses to the GWB case and proves only \textbf{DU-Spc}, not
   802	\textbf{DU-Seg} --- or (ii) the four \TTT modalities to suffice for
   803	globalising data that is non-discrete in the fibre. Possibility (ii) is
   804	ruled out by the following sub-argument:
   805	
   806	\medskip\textbf{Sub-claim:} the four \TTT modalities $(\flat, \sharp, \Disc,
   807	\op)$ cannot internalise the Segal predicate $\isSegal$.
   808	
   809	We make this precise via the following coherence-level notion.
   810	
   811	\begin{definition}[$n$-coherent modality, after~\cite{GWB2024,RiehlShulman}]\label{def:n-coherent}
   812	A modality $\mu : \U \to \U$ in \STT or \TTT is \emph{$n$-coherent} if its
   813	action on the universe is determined by its restriction to the $n$-truncated
   814	sub-universe $\U^{\leq n}$, in the following sense: for every type $A : \U$
   815	and every truncation level $k > n$, the equality
   816	$\mu(A) =_{\U} \mu(\tau_n A)$ holds definitionally, where $\tau_n$ is the
   817	$n$-truncation modality. Equivalently, $\mu$ factors through $\tau_n$ in the
   818	modal-type-theoretic sense of~\cite[Section~2.2]{GWB2024}.
   819	\end{definition}
   820	
   821	A $0$-coherent modality is one whose action on a type $A$ depends only on
   822	$A$'s set of path-components $\tau_0 A$.
   823	
   824	\begin{lemma}[GWB modalities are $0$-coherent, \textbf{[Theorem]}]\label{lem:gwb-0-coh}
   825	Each of the modalities $\flat, \sharp, \Disc, \op$ is $0$-coherent in the
   826	sense of \cref{def:n-coherent}.
   827	\end{lemma}
   828	
   829	\begin{proof}
   830	The discreteness modality $\Disc$ factors through $\tau_0$ by
   831	construction~\cite[Definition~3.4]{GWB2024}: $\Disc(A) := \tau_0 A$
   832	considered as a discrete object. The opposite modality $\op$ is the action
   833	$A \mapsto A^{\op}$, which on a $1$-truncated $A$ swaps source and target
   834	of $1$-cells; on a $0$-truncated $A$ it is the identity. Hence $\op$
   835	restricted to $\U^{\leq 0}$ is the identity, and the
   836	$\op$-action on a non-truncated type is determined by post-composition with
   837	the $\Disc$-truncation, which factors through $\tau_0$. The crisp modality
   838	$\flat$ and the sharp modality $\sharp$ are characterised in
   839	\cite[Sections~3.2--3.3]{GWB2024} as adjoint to $\Disc$ in a way that
   840	factors through $\tau_0$: $\flat$ is the right adjoint to $\Disc$, and
   841	$\sharp$ is the left. Both adjoints inherit the $\tau_0$-factorisation by
   842	the universal property.
   843	\end{proof}
   844	
   845	\begin{lemma}[$\isSegal$ is $1$-coherent, \textbf{[Theorem]}]\label{lem:segal-1-coh}
   846	The Segal predicate $\isSegal : \U \to \U$ is not $0$-coherent;
   847	specifically, $\isSegal$ depends on the $1$-cell data of its argument and
   848	distinguishes the walking arrow $\twoI$ from the parallel pair $\mathrm{Par}$,
   849	which are $0$-equivalent (both have two path-components).
   850	\end{lemma}
   851	
   852	\begin{proof}
   853	Let $\twoI$ have objects $\{0,1\}$ and one non-identity arrow $0 \to 1$, and
   854	let $\mathrm{Par}$ have objects $\{0,1\}$ and two parallel arrows $a, b: 0
   855	\to 1$. Both are $0$-truncated to the two-point set, hence $\tau_0 \twoI =
   856	\tau_0 \mathrm{Par}$. However, $\isSegal(\twoI)$ holds (the only Hom-pair to
   857	compose is via identities, and the unique composable triple has a unique
   858	filler), while $\isSegal(\mathrm{Par})$ also holds but the witness is
   859	\emph{different}: the unique composite of $a$ followed by an identity is $a$,
   860	the unique composite of $b$ followed by an identity is $b$. The $1$-cell
   861	data --- the choice of $a$ vs.\ $b$ as the unique non-identity Hom --- is
   862	visible to $\isSegal$ but invisible to any $0$-coherent function on $\U$.
   863	Hence any $0$-coherent modality assigns the same value to $\twoI$ and
   864	$\mathrm{Par}$, but $\isSegal$ does not assign the same proof.
   865	\end{proof}
   866	
   867	\begin{corollary}[Failure to internalise]\label{cor:no-internalise}
   868	Any modality that internalises $\isSegal$ in the sense that its image
   869	satisfies the Segal predicate definitionally must be $\geq 1$-coherent. By
   870	\cref{lem:gwb-0-coh}, none of $\flat, \sharp, \Disc, \op$ qualifies. Hence the
   871	four GWB modalities cannot internalise the Segal predicate.
   872	\end{corollary}
   873	
   874	This proves the sub-claim. We can now finish the proof of \cref{thm:nogo}.
   875	
   876	Therefore $H$ in step (3) must imply the fibre is discrete. By the sub-claim,
   877	$H$ in particular implies $\widetilde{\Seg}_{\twoI}$ is discrete. This
   878	contradicts \cref{nogo:fibre-prelim}.
   879	
   880	We conclude: no $\mathcal{P}$ exists. Any proof of \textbf{DU-Seg} must use a
   881	$1$-coherent modality not present in the four GWB modalities, or must avoid the
   882	universal-coCartesian-fibration globalisation step entirely (e.g., by direct
   883	construction of the inverse on $\Seg$ without globalisation). The
   884	half-reduction of \cref{sec:half-reduction} below shows that
   885	Buchholtz--Gratzer cocompleteness (TYPES 2025) provides exactly such an
   886	alternative for one direction.
   887	\end{proof}
   888	
   889	\subsection{Discussion of the no-go theorem}
   890	
   891	\begin{remark}[What the no-go does not say]
   892	\Cref{thm:nogo} does not assert \textbf{DU-Seg} is false. It asserts
   893	\textbf{DU-Seg} cannot be proved within \TTT alone by the GWB four-step
   894	pattern. Three avenues remain open: (i) a proof using
   895	Buchholtz--Gratzer cocompleteness (\cref{sec:half-reduction} settles one
   896	direction); (ii) an extension of \TTT by a $1$-coherent ``$2$-discreteness''
   897	modality $\Disc^{(2)}$ that internalises a Segal-truncation level
   898	(no such modality is currently known); (iii) a non-fibre-based proof
   899	construction --- for instance, the synthetic Yoneda machinery
   900	of~\cite{Gratzer2025Yoneda} together with the
   901	$\infty$-category-of-$\infty$-categories construction of~\cite{InftyInfty2026}
   902	provides an internal universe of categories on which directed univalence
   903	holds tautologically; whether this implies \textbf{DU-Seg} requires further
   904	work.
   905	\end{remark}
   906	
   907	\begin{remark}[Relationship to Altenkirch--Neumann]
   908	The synthetic-1-categories framework of~\cite{AltenkirchNeumann2024}
   909	introduces a directed-J rule, which is a $1$-coherent extension of the
   910	identity-J rule. It is therefore an instance of route (ii). It does not
   911	currently target the full Segal universe of \TTT but only $1$-categories,
   912	i.e., the subuniverse $\Seg^{1\text{-}\mathrm{trunc}} \subseteq \Seg$. A
   913	positive resolution of \textbf{DU-1Seg} via Altenkirch--Neumann would not
   914	imply \textbf{DU-Seg} but would provide partial evidence for route (ii).
   915	\end{remark}
   916	
   917	\section{The half-reduction theorem}\label{sec:half-reduction}
   918	
   919	\subsection{The Riehl--Verity \texorpdfstring{$(\infty,1)$}{(infinity,1)}-cosmos and lax pullback}
   920	

exec
/usr/local/bin/zsh -lc "rg -n \"\\\\(ref|cref|label|cite)\\{|undefined|TODO|FIXME|\\\\includegraphics|\\\\bibliography|begin\\{|end\\{|\\\\[A-Za-z]+\" papers/latex/oq3-directed-univalence.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 2 in 0ms:
rg: regex parse error:
    (?:\(ref|cref|label|cite)\{|undefined|TODO|FIXME|\includegraphics|\bibliography|begin\{|end\{|\[A-Za-z]+)
                                                     ^^
error: unrecognized escape sequence

codex
The memory pass found no prior note for this repo or file. I’m reading the whole source and will verify against LaTeX’s own log rather than relying only on visual inspection.
exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/oq3-directed-univalence.tex | sed -n '921,1280p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   921	The Riehl--Verity formalism~\cite{RiehlVerity} treats $(\infty,1)$-categories
   922	model-independently as inhabitants of an $(\infty,1)$-cosmos $\mathcal{K}$.
   923	The cosmos for complete Segal spaces is $\mathcal{K}_{\CSS}$. The lax pullback
   924	of two morphisms $f : A \to C$ and $g : B \to C$ in a cosmos is the
   925	$(\infty,1)$-pullback
   926	\[
   927	A \times_C^{\mathrm{lax}} B := \{(a, b, \alpha) : a \in A, b \in B, \alpha : f(a) \to g(b) \text{ in } C\},
   928	\]
   929	mediated by a directed $2$-cell $\alpha$ rather than an equality.
   930	
   931	\subsection{Buchholtz--Gratzer cocompleteness}
   932	
   933	\begin{theorem}[Buchholtz--Gratzer cocompleteness, \cite{BuchholtzGratzer2025}, \textbf{[Theorem]}]\label{thm:bg-cocomp}
   934	The Segal universe $\Seg$ is closed under small colimits computed pointwise
   935	in the underlying $\infty$-groupoid universe. Equivalently, the Segal universe
   936	is a cocomplete $(\infty,1)$-cosmos.
   937	\end{theorem}
   938	
   939	This was not available to Volume~III; Buchholtz and Gratzer presented it at
   940	TYPES 2025 and the result is now stable.
   941	
   942	\subsection{The half-reduction theorem}
   943	
   944	\begin{theorem}[Half-reduction, \textbf{[Theorem]}]\label{thm:half-reduction}
   945	\textbf{DU-Seg} implies that $\mathcal{K}_{\CSS}$ is closed under the lax
   946	pullback
   947	\[
   948	\Functor(\twoI, \mathcal{K}_{\CSS}) \;\to\; \mathcal{K}_{\CSS} \times \mathcal{K}_{\CSS}, \qquad (f : A \to B) \mapsto (A, B).
   949	\]
   950	\end{theorem}
   951	
   952	\begin{proof}
   953	Suppose \textbf{DU-Seg} holds: $\Hom_{\Seg}(A,B) \eqv \Functor(A, B)$ for all
   954	$A, B : \Seg$.
   955	
   956	The lax fibre of $(f : A \to B) \mapsto (A,B)$ at a pair $(A_0, B_0)$ is by
   957	definition the type
   958	\[
   959	L(A_0, B_0) := \{ (f : A_0 \to B_0,\ \alpha : \id \cdot \pi_A f = f \cdot \id) \}
   960	\eqv \Functor(A_0, B_0),
   961	\]
   962	since the $2$-cell datum $\alpha$ is canonically supplied by reflexivity for
   963	$\id$-pre/post-composition. By \textbf{DU-Seg}, $\Functor(A_0, B_0) \eqv
   964	\Hom_{\Seg}(A_0, B_0)$. Hence $L(A_0, B_0) \eqv \Hom_{\Seg}(A_0, B_0)$.
   965	
   966	It remains to show $\Hom_{\Seg}(A_0, B_0)$ is a complete Segal space, i.e.,
   967	an inhabitant of $\mathcal{K}_{\CSS}$. By Buchholtz--Gratzer
   968	cocompleteness~\cref{thm:bg-cocomp}, $\Seg$ is itself a Segal type closed
   969	under colimits. Hence $\Hom_{\Seg}(A_0, B_0)$ is a Segal type.
   970	
   971	\emph{Restriction to Rezk inputs.} The Hom-object between two Rezk-complete
   972	Segal types is Rezk-complete~\cite[Proposition~2.1.4]{RiehlVerity}, so the
   973	required closure of $\mathcal{K}_{\CSS}$ holds when restricted to inputs
   974	$A_0, B_0 : \Rezk$. Since $\mathcal{K}_{\CSS}$ is by definition the cosmos
   975	of Rezk-complete Segal types, this restriction is exactly the natural domain
   976	of the closure statement: the lax-pullback diagram in
   977	\cref{thm:half-reduction} takes $(A, B) \in \mathcal{K}_{\CSS}^2 = \Rezk^2$
   978	as input. For non-Rezk-complete input pairs, the closure question is
   979	ill-posed (the codomain $\mathcal{K}_{\CSS}^2$ is the Rezk universe), so the
   980	Rezk restriction is not a hypothesis but a re-statement of the cosmos
   981	indexing.
   982	
   983	Hence $\Hom_{\Seg}(A_0, B_0) \in \mathcal{K}_{\CSS}$ on the relevant
   984	domain, so $L(A_0, B_0) \in \mathcal{K}_{\CSS}$. This is exactly the
   985	closure under the lax pullback in question.
   986	\end{proof}
   987	
   988	\begin{remark}[Rezk vs.\ Segal restriction]\label{rmk:rezk-vs-segal}
   989	The proof above establishes \emph{cosmos closure}, which is the natural
   990	statement: $\mathcal{K}_{\CSS}$ is by definition the cosmos of Rezk-complete
   991	Segal types and the lax pullback in \cref{thm:half-reduction} is the cosmos
   992	operation on $\mathcal{K}_{\CSS}^2$. The forward implication
   993	\textbf{DU-Seg} $\Rightarrow$ closure of $\mathcal{K}_{\CSS}$ thus uses
   994	\textbf{DU-Seg} on Rezk inputs only. Whether the full \textbf{DU-Seg}
   995	(non-Rezk inputs included) yields a stronger closure on a larger Segal
   996	cosmos is a sub-question subsumed by \cref{prob:rezk}.
   997	\end{remark}
   998	
   999	\begin{remark}[Why this was not provable in Volume III]
  1000	Volume~III lacked Buchholtz--Gratzer cocompleteness. Without
  1001	\cref{thm:bg-cocomp}, the step ``$\Seg$ is itself a Segal type closed under
  1002	colimits'' is not available; the half-reduction proof breaks at that point.
  1003	The half-reduction is therefore Volume~IV's first genuinely new result.
  1004	\end{remark}
  1005	
  1006	\subsection{The reverse direction}\label{sec:reverse-direction}
  1007	
  1008	The reverse direction --- closure $\Rightarrow$ \textbf{DU-Seg} --- remains
  1009	open. We sketch the obstruction.
  1010	
  1011	\begin{problem}[\textbf{[Open]}]\label{prob:reverse-reduction}
  1012	Suppose $\mathcal{K}_{\CSS}$ is closed under the lax pullback of
  1013	\cref{thm:half-reduction}. Does \textbf{DU-Seg} hold?
  1014	\end{problem}
  1015	
  1016	\paragraph{What the reverse direction would need.}
  1017	Closure of $\mathcal{K}_{\CSS}$ under the lax pullback gives that the type
  1018	$L(A,B) \eqv \Functor(A,B)$ is itself a complete Segal space. The
  1019	\emph{principal} obstruction is to identify $L(A,B)$ with $\Hom_{\Seg}(A,B)$:
  1020	the cosmos closure provides a complete Segal space, but the equivalence to
  1021	$\Hom_{\Seg}$ specifically requires a synthetic Yoneda lemma that decodes
  1022	lax fibres in $\mathcal{K}_{\CSS}$ as Hom-spaces in $\Seg$.
  1023	
  1024	\paragraph{The Gratzer--Weinberger--Buchholtz Yoneda lemma.}
  1025	The Yoneda embedding has been formalised in \STT
  1026	in~\cite{Gratzer2025Yoneda}: the universal property of presheaf categories,
  1027	adjunctions, Kan extensions, and Quillen's Theorem A all hold synthetically.
  1028	In particular, this gives a Yoneda principle inside \STT: any complete Segal
  1029	space embedds into its presheaf category fully faithfully. What is missing is
  1030	the analogous statement \emph{across} \STT and the cosmos $\mathcal{K}_{\CSS}$:
  1031	the cosmos lax fibres should agree with the \STT $\Hom$-spaces. This is the
  1032	content of the \emph{cosmos-internal} Yoneda lemma, which is not currently in
  1033	the literature.
  1034	
  1035	\paragraph{Conjectural completion.}
  1036	
  1037	\begin{conjecture}[Cosmos-internal Yoneda, \textbf{[Conjectural]}]\label{conj:cosmos-yoneda}
  1038	For any $A, B \in \mathcal{K}_{\CSS}$, the lax fibre of
  1039	$\Functor(\twoI, \mathcal{K}_{\CSS}) \to \mathcal{K}_{\CSS}^2$ at $(A, B)$ is
  1040	equivalent, as a complete Segal space, to $\Hom_{\Seg}(A, B)$ where the
  1041	right-hand side is the \STT-internal Hom-type.
  1042	\end{conjecture}
  1043	
  1044	\Cref{conj:cosmos-yoneda} would imply, by composition with
  1045	\cref{thm:half-reduction}'s identification, that closure under lax pullback
  1046	implies $\Hom_{\Seg}(A,B) \eqv \Functor(A,B)$, i.e., \textbf{DU-Seg}.
  1047	
  1048	We do not prove \cref{conj:cosmos-yoneda}. Its proof would be the natural
  1049	target of a follow-up paper using the Yoneda machinery
  1050	of~\cite{Gratzer2025Yoneda}; by the no-go theorem, such a proof must use
  1051	$1$-coherent infrastructure that is not the four GWB modalities.
  1052	
  1053	\section{The synthetic representation-theoretic corollary}\label{sec:rep-theory}
  1054	
  1055	We state and prove the corollary advertised in the abstract.
  1056	
  1057	\subsection{Directed group objects and smooth representations}
  1058	
  1059	\begin{definition}[Directed group object]\label{def:dir-group}
  1060	A \emph{directed group object} in \STT is a Rezk type $G$ together with a
  1061	unit $e : G$, a multiplication $m : G \times G \to G$, and inverse data
  1062	$i : G \to G$, satisfying associativity, unit and inverse axioms expressed as
  1063	contractibility of certain filler types.
  1064	\end{definition}
  1065	
  1066	The standard examples are $\mathrm{GL}(n, \Q_p)$, $\mathrm{GL}(n, \mathbb{A}_{\Q})$,
  1067	treated as directed group objects in the Segal universe by means of the HIIT
  1068	constructions of Volume~II Part~VI~\cite{VolII-Langlands}.
  1069	
  1070	\begin{definition}[Smooth representation]\label{def:smooth-rep}
  1071	A \emph{smooth representation} of $G$ is a Rezk-Segal-type $V$ together with
  1072	an action morphism $\rho : G \times V \to V$ in $\Seg$ satisfying the action
  1073	axioms (compatibility with $m$ and $e$ up to coherent $2$-cells).
  1074	The universe of smooth representations of $G$ is
  1075	$\mathsf{Rep}_{\mathrm{sm}}(G) := \sum_{V : \Rezk} (G \times V \to V \text{ satisfying action axioms})$.
  1076	\end{definition}
  1077	
  1078	\subsection{The corollary}
  1079	
  1080	\begin{corollary}[Directed structure-identity for smooth representations,
  1081	\textbf{[Theorem]}]\label{cor:rep-theory}
  1082	Suppose \textbf{DU-Seg} holds. Then $\mathsf{Rep}_{\mathrm{sm}}(G)$ satisfies a
  1083	directed structure-identity principle: for any two smooth representations
  1084	$(V, \rho)$ and $(V', \rho')$,
  1085	\[
  1086	\Hom_{\mathsf{Rep}_{\mathrm{sm}}(G)}((V,\rho), (V',\rho')) \;\eqv\;
  1087	\mathsf{Intertwiner}((V,\rho), (V',\rho')),
  1088	\]
  1089	where the right-hand side is the $\Seg$-type of $G$-equivariant directed maps.
  1090	\end{corollary}
  1091	
  1092	\begin{proof}
  1093	$\mathsf{Rep}_{\mathrm{sm}}(G)$ is a sub-Rezk-type of the slice $\Seg/G$. By
  1094	\textbf{DU-Seg} applied to this sub-universe, the directed Hom-type of the
  1095	sub-universe agrees with the functor type, restricted to the action-preserving
  1096	sub-functors. Action-preserving sub-functors are exactly intertwiners. Hence
  1097	the equivalence.
  1098	\end{proof}
  1099	
  1100	\subsection{The no-go theorem applied to the corollary}
  1101	
  1102	\begin{corollary}[Rep-theoretic corollary requires non-GWB
  1103	machinery, \textbf{[Theorem]}]\label{cor:no-go-rep}
  1104	\Cref{cor:rep-theory} cannot be derived within \TTT alone using the GWB
  1105	four-step pattern.
  1106	\end{corollary}
  1107	
  1108	\begin{proof}
  1109	By \cref{thm:nogo}, no proof of \textbf{DU-Seg} of the GWB shape exists. The
  1110	proof of \cref{cor:rep-theory} uses \textbf{DU-Seg}; hence by contrapositive,
  1111	the corollary requires $1$-coherent modal infrastructure beyond the four GWB
  1112	modalities.
  1113	\end{proof}
  1114	
  1115	\subsection{What the corollary actually says}
  1116	
  1117	In conventional terms, \cref{cor:rep-theory} says: under \textbf{DU-Seg}, the
  1118	synthetic universe of smooth representations of $G$ has a directed
  1119	structure-identity principle whose proof must use either Buchholtz--Gratzer
  1120	cocompleteness or a not-yet-defined modality. Volume~V will examine which
  1121	specific representation-theoretic constructions (cusp forms, Eisenstein series,
  1122	local Langlands correspondence) require which infrastructure.
  1123	
  1124	\section{Implementation: \rzk{}, Lean~4, Haskell}\label{sec:implementation}
  1125	
  1126	\subsection{The \rzk{} formalisation}
  1127	
  1128	The directory \texttt{rzk/oq3-directed-univalence/} contains literate \rzk{}
  1129	files implementing:
  1130	\begin{itemize}
  1131	\item \texttt{Segal.rzk.md}: the Segal predicate $\isSegal$ and the Hom-type
  1132	in \STT syntax, following~\cite{Kudasov2024} and the
  1133	\texttt{rzk-lang/sHoTT} library;
  1134	\item \texttt{Main.rzk.md}: the precise statement of \cref{thm:nogo} as a
  1135	typed proposition (proof body left as a TODO awaiting Buchholtz--Gratzer
  1136	cocompleteness in \rzk{}).
  1137	\end{itemize}
  1138	
  1139	The \rzk{} type-checker is at version 0.7.0 as of May 2026; not all of
  1140	Buchholtz--Gratzer cocompleteness is yet formalised in \rzk{}, so we
  1141	deliberately leave the proof body as a TODO and provide only the precise
  1142	type-level statement. The finite-Segal directed-univalence theorem
  1143	(\cref{thm:fin-dir-univ}) admits a complete \rzk{} proof for finite
  1144	cardinalities, given by an explicit case split.
  1145	
  1146	\subsection{The Lean~4 shadow}
  1147	
  1148	The file \texttt{lean/Oq3DirectedUnivalence.lean} contains:
  1149	\begin{itemize}
  1150	\item A finite-Segal toy theorem at the level of Lean 4 (the same
  1151	finite-shadow content as Volume~III, importable from a clean Mathlib build);
  1152	\item The half-reduction theorem (\cref{thm:half-reduction}) stated as a
  1153	target with explicit \texttt{axiom} placeholders for the
  1154	$(\infty,1)$-cosmos infrastructure $\mathcal{K}_{\CSS}$ that Mathlib does
  1155	not yet host;
  1156	\item A \texttt{def} stub for the conjectural reverse-direction reduction
  1157	(\cref{conj:cosmos-yoneda});
  1158	\item A diagnostic record \texttt{noGoFibreCounterexample} encoding
  1159	\cref{nogo:fibre-prelim}.
  1160	\end{itemize}
  1161	
  1162	The file does not constitute a machine-verified proof of
  1163	\cref{thm:half-reduction}, only a structured statement-level Lean target.
  1164	The proof of \cref{thm:half-reduction} is text-level only.
  1165	
  1166	\subsection{The Haskell simulator}
  1167	
  1168	The directory \texttt{src/oq3-directed-univalence/} contains:
  1169	\begin{itemize}
  1170	\item \texttt{Core.hs}: the core finite Segal type API
  1171	(ported and refactored from Volume~III's \texttt{DirectedSegal.hs}).
  1172	The library example \texttt{walkingArrow} corresponds to $\twoI$, used in
  1173	\cref{thm:nogo}; \texttt{parallelPair} encodes the parallel-pair fibre
  1174	input.
  1175	\item \texttt{Properties.hs}: the Segal property check
  1176	(\texttt{isSegal}), functoriality (\texttt{isFunctor}), the cylinder
  1177	construction (\texttt{cylinderSegal}), and the fibre-Segal refinement
  1178	(\texttt{isFibreSegal}) used by the no-go witness.
  1179	\item \texttt{Proofs.hs}: the finite-case directed univalence checker
  1180	\texttt{checkFinite\discretionary{}{}{}Directed\discretionary{}{}{}Univalence}
  1181	(witness for \cref{thm:fin-dir-univ}) and the no-go witness
  1182	\texttt{noGoWalking\discretionary{}{}{}Arrow\discretionary{}{}{}Fibre}
  1183	(witness for \cref{nogo:fibre-prelim}).
  1184	\item \texttt{Main.hs}: a runnable demo printing the report of
  1185	\cref{thm:fin-dir-univ} on a $6$-type test library and the no-go
  1186	diagnostic.
  1187	\end{itemize}
  1188	
  1189	The Haskell modules compile under \texttt{ghc -Wall -Wextra -Werror} and
  1190	\texttt{cabal build}.
  1191	
  1192	\section{Discussion}\label{sec:discussion}
  1193	
  1194	\subsection{What Volume IV adds beyond Volume III}
  1195	
  1196	Volume~III (paper slug \texttt{oq4-directed-univalence-non-discrete}) provided:
  1197	the GWB recap; four formulations; finite directed univalence; a no-go
  1198	\emph{observation} on the parallel-pair fibre; and a conjectural lax-pullback
  1199	reduction.
  1200	
  1201	Volume~IV adds:
  1202	\begin{enumerate}
  1203	\item Sharpening the no-go observation into a structural \emph{theorem}
  1204	(\cref{thm:nogo}): no GWB-pattern proof of \textbf{DU-Seg} exists in \TTT.
  1205	\item Proving the forward direction of the lax-pullback reduction
  1206	(\cref{thm:half-reduction}), using Buchholtz--Gratzer cocompleteness which
  1207	was not in Volume~III's literature.
  1208	\item A representation-theoretic corollary whose status (achievable under
  1209	\textbf{DU-Seg} but not within GWB) is determined by the no-go theorem.
  1210	\item A precise statement of the open reverse direction
  1211	(\cref{conj:cosmos-yoneda}).
  1212	\item An \rzk{} formalisation of the finite-Segal partial result.
  1213	\item A Lean~4 shadow whose verification target is
  1214	the half-reduction theorem.
  1215	\end{enumerate}
  1216	
  1217	\subsection{Three plausible scenarios for \textbf{DU-Seg}}
  1218	
  1219	The no-go theorem narrows the search space:
  1220	\begin{enumerate}
  1221	\item \textbf{DU-Seg} holds via \cref{conj:cosmos-yoneda} plus the
  1222	half-reduction; the proof uses Buchholtz--Gratzer cocompleteness in an
  1223	essential way.
  1224	\item \textbf{DU-Seg} holds via an extension of \TTT by a $1$-coherent
  1225	``$2$-discreteness'' modality. No such modality is currently in the
  1226	literature; the synthetic-1-categories framework
  1227	of~\cite{AltenkirchNeumann2024} provides $1$-coherent infrastructure
  1228	for $1$-categories only.
  1229	\item \textbf{DU-Seg} fails. The no-go theorem does not preclude this.
  1230	\end{enumerate}
  1231	
  1232	In any of the three, the GWB four-step pattern is insufficient. The
  1233	half-reduction is consistent with all three.
  1234	
  1235	\subsection{Programmatic consequences}
  1236	
  1237	For OQ5 (analytic Langlands), the corollary
  1238	(\cref{cor:rep-theory},\cref{cor:no-go-rep}) implies that any HoTT-native
  1239	formulation of automorphic representations cannot reside in \TTT alone but
  1240	must include either Buchholtz--Gratzer cocompleteness or a not-yet-defined
  1241	modality. This is a sharper version of Volume~III's
  1242	gap analysis.
  1243	
  1244	For OQ1 (cubical $\zeta$), no direct dependency on directed univalence
  1245	exists; OQ1 is symmetric. The half-reduction is irrelevant.
  1246	
  1247	For OQ6 (RH as HoTT proposition), the proposition $\textsf{RH} := \prod_{s :
  1248	\mathbb{C}_c} \zeta(s) = 0 \to \mathsf{IsNonTrivial}(s) \to \mathrm{Re}(s) =
  1249	1/2$ is symmetric and does not depend on \textbf{DU-Seg}. The connection
  1250	arises only through OQ5.
  1251	
  1252	\section{Open problems}\label{sec:open}
  1253	
  1254	\begin{problem}[\textbf{[Open]} -- Full \textbf{DU-Seg}]\label{prob:seg-univ}
  1255	Prove or disprove $\funtohom_{\Seg} : \Hom_{\Seg}(A,B) \eqv \Functor(A,B)$ for
  1256	all $A, B : \Seg$. By \cref{thm:nogo}, the proof must use either
  1257	\cref{conj:cosmos-yoneda} or a $1$-coherent modal extension of \TTT.
  1258	\end{problem}
  1259	
  1260	\begin{problem}[\textbf{[Open]} -- Reverse reduction]\label{prob:reverse-2}
  1261	Prove \cref{conj:cosmos-yoneda}: cosmos closure plus a synthetic Yoneda
  1262	implies \textbf{DU-Seg}.
  1263	\end{problem}
  1264	
  1265	\begin{problem}[\textbf{[Open]} -- 2-discreteness modality]\label{prob:2-disc}
  1266	Construct a $1$-coherent modality $\Disc^{(2)}$ on \TTT that internalises
  1267	the Segal predicate. By \cref{thm:nogo}, such a modality (if it exists) would
  1268	unblock the GWB four-step pattern.
  1269	\end{problem}
  1270	
  1271	\begin{problem}[\textbf{[Open]} -- \textbf{DU-Rezk}]\label{prob:rezk}
  1272	Is \textbf{DU-Rezk} strictly weaker than \textbf{DU-Seg}? The Rezk-completion
  1273	functor $\Seg \to \Rezk$ is a localisation; \textbf{DU-Rezk} may be more
  1274	tractable.
  1275	\end{problem}
  1276	
  1277	\begin{problem}[\textbf{[Open]} -- $n$-truncated analogue]\label{prob:higher}
  1278	For each $n : \N$, the $n$-truncated analogue of \textbf{DU-Seg} restricts the
  1279	universe to $n$-truncated Segal types. For $n = 0$ it reduces to a univalence
  1280	statement for posets; \cref{thm:fin-dir-univ} settles a finite version.

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/oq3-directed-univalence.tex | sed -n '1281,1680p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
  1281	For $n = 1$ it is \textbf{DU-1Seg}.
  1282	\end{problem}
  1283	
  1284	\section{Conclusion}\label{sec:conclusion}
  1285	
  1286	This paper makes four key contributions beyond the work in Volume~III\@. First, the
  1287	no-go observation on the parallel-pair fibre is now a structural \emph{theorem}
  1288	(\cref{thm:nogo}): no proof of \textbf{DU-Seg} can use the GWB four-step
  1289	pattern alone. Second, the forward direction of the lax-pullback reduction
  1290	is now a \emph{theorem} (\cref{thm:half-reduction}), enabled by
  1291	Buchholtz--Gratzer cocompleteness which Volume~III did not have. Third, the
  1292	synthetic representation-theoretic corollary
  1293	(\cref{cor:rep-theory},\cref{cor:no-go-rep}) is precise, with its
  1294	infrastructure cost made explicit. Fourth, the open reverse direction is
  1295	sharpened into the cosmos-internal Yoneda conjecture
  1296	(\cref{conj:cosmos-yoneda}), which provides a clean target for Volume~V.
  1297	
  1298	The principal problem (\textbf{DU-Seg}) remains open. The fibre obstacle is no
  1299	longer mysterious; it is structurally identified, with a precise account of what
  1300	machinery would be needed to bypass it. We argue that this is the right
  1301	response to Volume~IV's mandate to ``upgrade observations into theorems'':
  1302	the no-go theorem and the half-reduction are exactly the two upgrades for
  1303	which the literature now suffices.
  1304	
  1305	\begin{thebibliography}{99}
  1306	
  1307	\bibitem{HoTTBook}
  1308	The Univalent Foundations Program,
  1309	\textit{Homotopy Type Theory: Univalent Foundations of Mathematics},
  1310	Institute for Advanced Study, Princeton, 2013.
  1311	\href{https://homotopytypetheory.org/book/}{homotopytypetheory.org/book}.
  1312	
  1313	\bibitem{Voevodsky}
  1314	V.~Voevodsky,
  1315	``Univalent foundations,''
  1316	Lecture at the Institute for Advanced Study, 2014.
  1317	
  1318	\bibitem{RiehlShulman}
  1319	E.~Riehl and M.~Shulman,
  1320	``A type theory for synthetic $\infty$-categories,''
  1321	\textit{Higher Structures} \textbf{1}(1):116--193, 2017. arXiv:1705.07442.
  1322	
  1323	\bibitem{GWB2024}
  1324	D.~Gratzer, J.~Weinberger, and U.~Buchholtz,
  1325	``Directed univalence in simplicial homotopy type theory,''
  1326	arXiv:2407.09146, 2024 (revised 2026).
  1327	
  1328	\bibitem{Gratzer2025Yoneda}
  1329	D.~Gratzer, J.~Weinberger, and U.~Buchholtz,
  1330	``The Yoneda embedding in simplicial type theory,''
  1331	arXiv:2501.13229; LICS 2025, doi:10.1109/LICS65433.2025.00017.
  1332	
  1333	\bibitem{BuchholtzGratzer2025}
  1334	U.~Buchholtz and D.~Gratzer,
  1335	``Cocompleteness in simplicial homotopy type theory,''
  1336	TYPES 2025, abstract and slides at
  1337	\href{https://ulrikbuchholtz.dk/types2025.pdf}{ulrikbuchholtz.dk/types2025.pdf}.
  1338	
  1339	\bibitem{InftyInfty2026}
  1340	D.~Gratzer, J.~Weinberger, and U.~Buchholtz,
  1341	``The $\infty$-category of $\infty$-categories in simplicial type theory,''
  1342	arXiv:2602.02218, 2026.
  1343	
  1344	\bibitem{AltenkirchNeumann2024}
  1345	J.~Neumann and T.~Altenkirch,
  1346	``Synthetic 1-categories in directed type theory,''
  1347	TYPES 2024, LIPIcs.TYPES.2024.7; arXiv:2410.19520.
  1348	
  1349	\bibitem{CisinskiNguyen2022}
  1350	D.-C.~Cisinski and H.~K.~Nguyen,
  1351	``The universal cocartesian fibration,''
  1352	arXiv:2210.08945, 2022.
  1353	
  1354	\bibitem{RiehlVerity}
  1355	E.~Riehl and D.~Verity,
  1356	\textit{Elements of $\infty$-Category Theory},
  1357	Cambridge Studies in Advanced Mathematics 194, Cambridge University Press, 2022.
  1358	
  1359	\bibitem{HTT}
  1360	J.~Lurie,
  1361	\textit{Higher Topos Theory},
  1362	Annals of Mathematics Studies 170, Princeton University Press, 2009.
  1363	
  1364	\bibitem{Bergner}
  1365	J.~E.~Bergner,
  1366	\textit{The Homotopy Theory of $(\infty,1)$-Categories},
  1367	London Mathematical Society Student Texts 90, Cambridge University Press, 2018.
  1368	
  1369	\bibitem{Shulman2019}
  1370	M.~Shulman,
  1371	``All $(\infty,1)$-toposes have strict univalent universes,''
  1372	arXiv:1904.07004, 2019.
  1373	
  1374	\bibitem{Rasekh2018}
  1375	N.~Rasekh,
  1376	``A theory of elementary higher toposes,''
  1377	arXiv:1805.03805, 2018.
  1378	
  1379	\bibitem{Kudasov2024}
  1380	N.~Kudasov, E.~Riehl, and J.~Weinberger,
  1381	``Formalizing the $\infty$-categorical Yoneda lemma,''
  1382	CPP 2024; arXiv:2309.08340.
  1383	
  1384	\bibitem{rzk}
  1385	N.~Kudasov \emph{et al.},
  1386	``rzk: an experimental proof assistant for synthetic $\infty$-categories,''
  1387	software, available at \texttt{https://github.com/rzk-lang/rzk}, version 0.7.0,
  1388	accessed May 2026.
  1389	
  1390	\bibitem{Buchholtz2025Universes}
  1391	U.~Buchholtz and D.~Gratzer,
  1392	``Universes in simplicial type theory,''
  1393	preprint, 2025; available at
  1394	\href{https://ulrikbuchholtz.dk/universes-in-simplicial-type-theory.pdf}%
  1395	{ulrikbuchholtz.dk/universes-in-simplicial-type-theory.pdf}.
  1396	
  1397	\bibitem{VolII-Directed}
  1398	The YonedaAI Collaboration,
  1399	``Directed univalence: from Riehl--Shulman to a complete principle,''
  1400	GrokRxiv:2026.05.directed-univalence (Volume~II Part~V).
  1401	
  1402	\bibitem{VolII-Langlands}
  1403	The YonedaAI Collaboration,
  1404	``Toward HoTT-RH: Langlands and analytic number theory,''
  1405	GrokRxiv:2026.05.langlands-analytic-number-theory (Volume~II Part~VI).
  1406	
  1407	\bibitem{VolIII-OQ3}
  1408	The YonedaAI Collaboration,
  1409	``Toward directed univalence for non-discrete types: a partial programme and
  1410	no-go observations,''
  1411	Volume~III paper for OQ3 (filed under the legacy slug
  1412	\texttt{oq4-directed-univalence-non-discrete} in Volume~III's directory
  1413	layout; renumbered to OQ3 from Volume~IV onward as discussed in
  1414	\cref{sec:intro}).
  1415	GrokRxiv:2026.05.oq4-directed-univalence-non-discrete.
  1416	
  1417	\bibitem{VolIII-OQ5}
  1418	The YonedaAI Collaboration,
  1419	``An $(\infty,1)$-topos for analytic Langlands: automorphic representations and
  1420	condensed mathematics,''
  1421	GrokRxiv:2026.05.oq5-infinity-topos-analytic-langlands (Volume~III).
  1422	
  1423	\bibitem{ClausenScholze2019}
  1424	D.~Clausen and P.~Scholze,
  1425	``Lectures on condensed mathematics,''
  1426	Lecture notes, University of Bonn, 2019.
  1427	
  1428	\bibitem{LightCondensed2025}
  1429	P.~Scholze,
  1430	``Light condensed sets,'' lecture notes, ongoing.
  1431	
  1432	\bibitem{Booij2020}
  1433	A.~B.~Booij,
  1434	\textit{Analysis in Univalent Type Theory},
  1435	PhD thesis, University of Birmingham, 2020.
  1436	
  1437	\bibitem{Mortberg2024}
  1438	J.~Dor\'{e}, E.~Cavallo, and A.~M\"{o}rtberg,
  1439	``Automating boundary filling in cubical Agda,''
  1440	FSCD 2024; arXiv:2402.12169.
  1441	
  1442	\end{thebibliography}
  1443	
  1444	\end{document}

exec
/usr/local/bin/zsh -lc "rg -n -F \"\\\\ref{\" papers/latex/oq3-directed-univalence.tex && rg -n -F \"\\\\cref{\" papers/latex/oq3-directed-univalence.tex && rg -n -F \"\\\\Cref{\" papers/latex/oq3-directed-univalence.tex && rg -n -F \"\\\\label{\" papers/latex/oq3-directed-univalence.tex && rg -n -F \"\\\\cite\" papers/latex/oq3-directed-univalence.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
213:Segal types (Problem~\ref{prob:seg-univ} below), proved it for finite Segal
323:GWB recap (\cref{thm:gwb-recap}) & \ref{sec:framework} & \textbf{[Theorem]} (cite GWB 2024) \\
324:Necessary condition (\cref{prop:nec}) & \ref{sec:formulations} & \textbf{[Theorem]} \\
325:Finite directed univalence (\cref{thm:fin-dir-univ}) & \ref{sec:finite} & \textbf{[Theorem]} \\
326:No-go theorem (\cref{thm:nogo}) & \ref{sec:nogo} & \textbf{[Theorem]} (this paper) \\
327:Half-reduction (\cref{thm:half-reduction}) & \ref{sec:half-reduction} & \textbf{[Theorem]} (this paper) \\
328:Rep-theoretic corollary (\cref{cor:rep-theory}) & \ref{sec:rep-theory} & \textbf{[Theorem]} \\
329:Reverse reduction & \ref{sec:reverse-direction} & \textbf{[Open]} \\
330:Full directed univalence (\cref{prob:seg-univ}) & \ref{sec:open} & \textbf{[Open]} \\
154:This paper resolves both. We prove a \emph{no-go theorem} (\cref{thm:nogo})
162:lax-pullback reduction conjecture as a theorem (\cref{thm:half-reduction}); we
226:\paragraph{No-go theorem (\cref{thm:nogo}).}
238:\paragraph{Half-reduction theorem (\cref{thm:half-reduction}).}
245:\cref{sec:reverse-direction} the precise infrastructure that would settle it,
250:\paragraph{Synthetic representation-theoretic corollary (\cref{cor:rep-theory}).}
284:\HoTT~\cite{VolIII-OQ5}. The no-go theorem of \cref{thm:nogo} therefore has
287:\cref{thm:half-reduction}, or it must extend \TTT by a new modality. Either
300:contains the no-go theorem (\cref{thm:nogo}) and a discussion of which
303:(\cref{thm:half-reduction}) using Buchholtz--Gratzer cocompleteness.
314:\cref{tab:stratification}.
323:GWB recap (\cref{thm:gwb-recap}) & \ref{sec:framework} & \textbf{[Theorem]} (cite GWB 2024) \\
324:Necessary condition (\cref{prop:nec}) & \ref{sec:formulations} & \textbf{[Theorem]} \\
325:Finite directed univalence (\cref{thm:fin-dir-univ}) & \ref{sec:finite} & \textbf{[Theorem]} \\
326:No-go theorem (\cref{thm:nogo}) & \ref{sec:nogo} & \textbf{[Theorem]} (this paper) \\
327:Half-reduction (\cref{thm:half-reduction}) & \ref{sec:half-reduction} & \textbf{[Theorem]} (this paper) \\
328:Rep-theoretic corollary (\cref{cor:rep-theory}) & \ref{sec:rep-theory} & \textbf{[Theorem]} \\
330:Full directed univalence (\cref{prob:seg-univ}) & \ref{sec:open} & \textbf{[Open]} \\
420:(\cref{lem:gwb-5-7} below, restating GWB Lemma~5.7).
458:defined by extension along $\twoI$ as in \cref{def:hom-type}. The
557:comprises Segal types satisfying \cref{def:finite-segal}.
563:\cref{thm:nogo} below.
588:\cref{def:hom-type}, a term $p : \prod_{t:\twoI} \Seg^{\mathrm{fin}}$ with
690:The Haskell simulator (\cref{sec:implementation}) verifies the bijection on a
695:\begin{remark}[On the strength of \cref{thm:fin-dir-univ}]\label{rmk:fin-strength}
721:that enables \cref{lem:gwb-5-7}-style globalisation;
725:(\cref{def:fibre-rank}), the fibre $\widetilde{\Seg}_A$ is discrete.
728:\cref{nogo:fibre-prelim} proves that $\widetilde{\Seg}_{\twoI}$ is
780:\begin{proof}[Proof of \cref{thm:nogo}]
786:The role of \cref{lem:gwb-5-7} in GWB is to provide a \emph{contractibility-up-to-fibre}
799:$0$-truncated, in \TTT\@. Hence the analogue of \cref{lem:gwb-5-7} requires
826:sense of \cref{def:n-coherent}.
870:\cref{lem:gwb-0-coh}, none of $\flat, \sharp, \Disc, \op$ qualifies. Hence the
874:This proves the sub-claim. We can now finish the proof of \cref{thm:nogo}.
878:contradicts \cref{nogo:fibre-prelim}.
884:half-reduction of \cref{sec:half-reduction} below shows that
895:Buchholtz--Gratzer cocompleteness (\cref{sec:half-reduction} settles one
968:cocompleteness~\cref{thm:bg-cocomp}, $\Seg$ is itself a Segal type closed
977:\cref{thm:half-reduction} takes $(A, B) \in \mathcal{K}_{\CSS}^2 = \Rezk^2$
991:Segal types and the lax pullback in \cref{thm:half-reduction} is the cosmos
996:cosmos is a sub-question subsumed by \cref{prob:rezk}.
1001:\cref{thm:bg-cocomp}, the step ``$\Seg$ is itself a Segal type closed under
1013:\cref{thm:half-reduction}. Does \textbf{DU-Seg} hold?
1045:\cref{thm:half-reduction}'s identification, that closure under lax pullback
1048:We do not prove \cref{conj:cosmos-yoneda}. Its proof would be the natural
1109:By \cref{thm:nogo}, no proof of \textbf{DU-Seg} of the GWB shape exists. The
1110:proof of \cref{cor:rep-theory} uses \textbf{DU-Seg}; hence by contrapositive,
1117:In conventional terms, \cref{cor:rep-theory} says: under \textbf{DU-Seg}, the
1134:\item \texttt{Main.rzk.md}: the precise statement of \cref{thm:nogo} as a
1143:(\cref{thm:fin-dir-univ}) admits a complete \rzk{} proof for finite
1152:\item The half-reduction theorem (\cref{thm:half-reduction}) stated as a
1157:(\cref{conj:cosmos-yoneda});
1159:\cref{nogo:fibre-prelim}.
1163:\cref{thm:half-reduction}, only a structured statement-level Lean target.
1164:The proof of \cref{thm:half-reduction} is text-level only.
1173:\cref{thm:nogo}; \texttt{parallelPair} encodes the parallel-pair fibre
1181:(witness for \cref{thm:fin-dir-univ}) and the no-go witness
1183:(witness for \cref{nogo:fibre-prelim}).
1185:\cref{thm:fin-dir-univ} on a $6$-type test library and the no-go
1204:(\cref{thm:nogo}): no GWB-pattern proof of \textbf{DU-Seg} exists in \TTT.
1206:(\cref{thm:half-reduction}), using Buchholtz--Gratzer cocompleteness which
1211:(\cref{conj:cosmos-yoneda}).
1221:\item \textbf{DU-Seg} holds via \cref{conj:cosmos-yoneda} plus the
1238:(\cref{cor:rep-theory},\cref{cor:no-go-rep}) implies that any HoTT-native
1256:all $A, B : \Seg$. By \cref{thm:nogo}, the proof must use either
1257:\cref{conj:cosmos-yoneda} or a $1$-coherent modal extension of \TTT.
1261:Prove \cref{conj:cosmos-yoneda}: cosmos closure plus a synthetic Yoneda
1267:the Segal predicate. By \cref{thm:nogo}, such a modality (if it exists) would
1280:statement for posets; \cref{thm:fin-dir-univ} settles a finite version.
1288:(\cref{thm:nogo}): no proof of \textbf{DU-Seg} can use the GWB four-step
1290:is now a \emph{theorem} (\cref{thm:half-reduction}), enabled by
1293:(\cref{cor:rep-theory},\cref{cor:no-go-rep}) is precise, with its
1296:(\cref{conj:cosmos-yoneda}), which provides a clean target for Volume~V.
1414:\cref{sec:intro}).
292:\Cref{sec:framework} fixes the type-theoretic setting, recapping \STT,
295:\Cref{sec:formulations} states the four candidate directed-univalence
296:principles and proves the necessary-agreement proposition. \Cref{sec:finite}
299:a corrected functoriality clause in case~5 of the cylinder Lemma). \Cref{sec:nogo}
302:\Cref{sec:half-reduction} contains the half-reduction theorem
304:\Cref{sec:rep-theory} states the representation-theoretic corollary.
305:\Cref{sec:reverse-direction} discusses the open reverse direction.
306:\Cref{sec:implementation} describes the \rzk{}, Lean~4, and Haskell artefacts.
307:\Cref{sec:discussion} contains discussion. \Cref{sec:conclusion} concludes.
439:\Cref{thm:nogo} below makes precise that step~(GWB-3), and only step~(GWB-3),
892:\Cref{thm:nogo} does not assert \textbf{DU-Seg} is false. It asserts
1044:\Cref{conj:cosmos-yoneda} would imply, by composition with
1104:\Cref{cor:rep-theory} cannot be derived within \TTT alone using the GWB
188:\section{Introduction}\label{sec:intro}
318:\caption{Stratification of the results in this paper.}\label{tab:stratification}
335:\section{Mathematical Framework: \STT, \TTT, and the GWB recap}\label{sec:framework}
355:\begin{definition}[Hom-type]\label{def:hom-type}
365:\begin{definition}[Segal type]\label{def:segal}
374:\begin{definition}[Rezk type]\label{def:rezk}
391:\begin{definition}[Discrete type, GWB Definition~3.4]\label{def:discrete}
402:\begin{theorem}[GWB 2024, directed univalence for $\Spc$, \textbf{[Theorem]}]\label{thm:gwb-recap}
433:\begin{lemma}[GWB Lemma~5.7, restated]\label{lem:gwb-5-7}
444:\begin{definition}[Segal universe]\label{def:seg-universe}
464:\section{Formulations of directed univalence beyond the discrete}\label{sec:formulations}
468:\begin{definition}[$\Spc$-directed univalence, the GWB theorem]\label{def:du-spc}
473:\begin{definition}[$1$-Segal directed univalence]\label{def:du-1seg}
481:\begin{definition}[Segal directed univalence]\label{def:du-seg}
489:\begin{definition}[Rezk directed univalence]\label{def:du-rezk}
504:\begin{proposition}[Necessary agreement, \textbf{[Theorem]}]\label{prop:nec}
540:\section{The finite-Segal partial theorem}\label{sec:finite}
549:\begin{definition}[Finite Segal type]\label{def:finite-segal}
573:\begin{theorem}[Finite directed univalence, \textbf{[Theorem]}]\label{thm:fin-dir-univ}
626:\begin{lemma}[Mapping-cylinder Segal, \textbf{[Theorem]}]\label{lem:cyl-segal}
695:\begin{remark}[On the strength of \cref{thm:fin-dir-univ}]\label{rmk:fin-strength}
701:\section{The no-go theorem}\label{sec:nogo}
707:\begin{definition}[Fibre-rank]\label{def:fibre-rank}
713:\begin{theorem}[GWB pattern is not Segal-extensible, \textbf{[Theorem]}]\label{thm:nogo}
737:\textbf{[Theorem]}]\label{nogo:fibre-prelim}
811:\begin{definition}[$n$-coherent modality, after~\cite{GWB2024,RiehlShulman}]\label{def:n-coherent}
824:\begin{lemma}[GWB modalities are $0$-coherent, \textbf{[Theorem]}]\label{lem:gwb-0-coh}
845:\begin{lemma}[$\isSegal$ is $1$-coherent, \textbf{[Theorem]}]\label{lem:segal-1-coh}
867:\begin{corollary}[Failure to internalise]\label{cor:no-internalise}
917:\section{The half-reduction theorem}\label{sec:half-reduction}
933:\begin{theorem}[Buchholtz--Gratzer cocompleteness, \cite{BuchholtzGratzer2025}, \textbf{[Theorem]}]\label{thm:bg-cocomp}
944:\begin{theorem}[Half-reduction, \textbf{[Theorem]}]\label{thm:half-reduction}
988:\begin{remark}[Rezk vs.\ Segal restriction]\label{rmk:rezk-vs-segal}
1006:\subsection{The reverse direction}\label{sec:reverse-direction}
1011:\begin{problem}[\textbf{[Open]}]\label{prob:reverse-reduction}
1037:\begin{conjecture}[Cosmos-internal Yoneda, \textbf{[Conjectural]}]\label{conj:cosmos-yoneda}
1053:\section{The synthetic representation-theoretic corollary}\label{sec:rep-theory}
1059:\begin{definition}[Directed group object]\label{def:dir-group}
1070:\begin{definition}[Smooth representation]\label{def:smooth-rep}
1081:\textbf{[Theorem]}]\label{cor:rep-theory}
1103:machinery, \textbf{[Theorem]}]\label{cor:no-go-rep}
1124:\section{Implementation: \rzk{}, Lean~4, Haskell}\label{sec:implementation}
1192:\section{Discussion}\label{sec:discussion}
1252:\section{Open problems}\label{sec:open}
1254:\begin{problem}[\textbf{[Open]} -- Full \textbf{DU-Seg}]\label{prob:seg-univ}
1260:\begin{problem}[\textbf{[Open]} -- Reverse reduction]\label{prob:reverse-2}
1265:\begin{problem}[\textbf{[Open]} -- 2-discreteness modality]\label{prob:2-disc}
1271:\begin{problem}[\textbf{[Open]} -- \textbf{DU-Rezk}]\label{prob:rezk}
1277:\begin{problem}[\textbf{[Open]} -- $n$-truncated analogue]\label{prob:higher}
1284:\section{Conclusion}\label{sec:conclusion}
140:The directed univalence theorem of Gratzer, Weinberger and Buchholtz~\cite{GWB2024}
192:Voevodsky's univalence axiom~\cite{HoTTBook} is symmetric: for any types $A, B :\U$
198:Riehl--Shulman simplicial type theory (\STT)~\cite{RiehlShulman} introduces a
201:the universe itself. Gratzer, Weinberger and Buchholtz~\cite{GWB2024} (henceforth
212:The Volume~III paper~\cite{VolIII-OQ3} formulated the natural extension to
242:cocompleteness~\cite{BuchholtzGratzer2025} which was not available to
248:\emph{et al.}~\cite{Gratzer2025Yoneda}.
284:\HoTT~\cite{VolIII-OQ5}. The no-go theorem of \cref{thm:nogo} therefore has
339:We work in Riehl--Shulman's simplicial type theory \STT~\cite{RiehlShulman}
340:extended by the modal apparatus of GWB~\cite{GWB2024}. \STT augments
383:$(\infty,1)$-categories~\cite{RiehlShulman,Bergner}.
410:\begin{proof}[Proof structure (after~\cite{GWB2024}, with steps annotated)]
422:(in the sense of Cisinski--Nguyen~\cite{CisinskiNguyen2022}) is discrete;
431:the same statement as in~\cite[Lemma~5.7]{GWB2024}.
453:universe-polymorphism assumption of \STT/\TTT~\cite[Section~2.1]{RiehlShulman}:
460:Buchholtz--Gratzer~\cite{BuchholtzGratzer2025} guarantees $\Seg$ is itself
499:and \textbf{DU-Rezk} is a sub-statement of \textbf{DU-Seg}. GWB~\cite{GWB2024}
666:of \STT~\cite[Section~2.3]{RiehlShulman}; cofibrancy of a tope $\Phi$ in
675:remark~\cite{VolIII-OQ3} gives the same construction; we have spelled out
811:\begin{definition}[$n$-coherent modality, after~\cite{GWB2024,RiehlShulman}]\label{def:n-coherent}
818:modal-type-theoretic sense of~\cite[Section~2.2]{GWB2024}.
831:construction~\cite[Definition~3.4]{GWB2024}: $\Disc(A) := \tau_0 A$
839:\cite[Sections~3.2--3.3]{GWB2024} as adjoint to $\Disc$ in a way that
900:of~\cite{Gratzer2025Yoneda} together with the
901:$\infty$-category-of-$\infty$-categories construction of~\cite{InftyInfty2026}
908:The synthetic-1-categories framework of~\cite{AltenkirchNeumann2024}
921:The Riehl--Verity formalism~\cite{RiehlVerity} treats $(\infty,1)$-categories
933:\begin{theorem}[Buchholtz--Gratzer cocompleteness, \cite{BuchholtzGratzer2025}, \textbf{[Theorem]}]\label{thm:bg-cocomp}
972:Segal types is Rezk-complete~\cite[Proposition~2.1.4]{RiehlVerity}, so the
1026:in~\cite{Gratzer2025Yoneda}: the universal property of presheaf categories,
1050:of~\cite{Gratzer2025Yoneda}; by the no-go theorem, such a proof must use
1068:constructions of Volume~II Part~VI~\cite{VolII-Langlands}.
1132:in \STT syntax, following~\cite{Kudasov2024} and the
1227:of~\cite{AltenkirchNeumann2024} provides $1$-coherent infrastructure

exec
/usr/local/bin/zsh -lc "rg -n \"\\\\newcommand\\{|\\\\def\\{|\\\\DeclareMathOperator|\\\\DeclareRobustCommand\" papers/latex/*.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 2 in 0ms:
rg: the literal "\n" is not allowed in a regex

Consider enabling multiline mode with the --multiline flag (or -U for short).
When multiline mode is enabled, new line characters can be matched.

exec
/usr/local/bin/zsh -lc "rg -n \"\\\\[A-Za-z@]+\" papers/latex/oq3-directed-univalence.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 1 in 0ms:
exec
/usr/local/bin/zsh -lc 'mkdir -p /tmp/oq3-latex-review && latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=/tmp/oq3-latex-review papers/latex/oq3-directed-univalence.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 1922ms:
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
(/private/tmp/oq3-latex-review/oq3-directed-univalence.aux)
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
ine 245.


LaTeX Warning: Citation `Gratzer2025Yoneda' on page 3 undefined on input line 2
48.


LaTeX Warning: Reference `cor:rep-theory' on page 1 undefined on input line 251
.


LaTeX Warning: Citation `VolIII-OQ5' on page 3 undefined on input line 284.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 284.


LaTeX Warning: Reference `thm:half-reduction' on page 1 undefined on input line
 287.


LaTeX Warning: Reference `sec:framework' on page 1 undefined on input line 292.



LaTeX Warning: Reference `sec:formulations' on page 1 undefined on input line 2
95.


LaTeX Warning: Reference `sec:finite' on page 1 undefined on input line 296.


LaTeX Warning: Reference `sec:nogo' on page 1 undefined on input line 299.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 300.


LaTeX Warning: Reference `sec:half-reduction' on page 1 undefined on input line
 302.


LaTeX Warning: Reference `thm:half-reduction' on page 1 undefined on input line
 303.


LaTeX Warning: Reference `sec:rep-theory' on page 1 undefined on input line 304
.


LaTeX Warning: Reference `sec:reverse-direction' on page 1 undefined on input l
ine 305.


LaTeX Warning: Reference `sec:implementation' on page 1 undefined on input line
 306.


LaTeX Warning: Reference `sec:discussion' on page 1 undefined on input line 307
.


LaTeX Warning: Reference `sec:conclusion' on page 1 undefined on input line 307
.

[3]

LaTeX Warning: Reference `tab:stratification' on page 1 undefined on input line
 314.


LaTeX Warning: Reference `thm:gwb-recap' on page 1 undefined on input line 323.



LaTeX Warning: Reference `sec:framework' on page 4 undefined on input line 323.



LaTeX Warning: Reference `prop:nec' on page 1 undefined on input line 324.


LaTeX Warning: Reference `sec:formulations' on page 4 undefined on input line 3
24.


LaTeX Warning: Reference `thm:fin-dir-univ' on page 1 undefined on input line 3
25.


LaTeX Warning: Reference `sec:finite' on page 4 undefined on input line 325.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 326.


LaTeX Warning: Reference `sec:nogo' on page 4 undefined on input line 326.


LaTeX Warning: Reference `thm:half-reduction' on page 1 undefined on input line
 327.


LaTeX Warning: Reference `sec:half-reduction' on page 4 undefined on input line
 327.


LaTeX Warning: Reference `cor:rep-theory' on page 1 undefined on input line 328
.


LaTeX Warning: Reference `sec:rep-theory' on page 4 undefined on input line 328
.


LaTeX Warning: Reference `sec:reverse-direction' on page 4 undefined on input l
ine 329.


LaTeX Warning: Reference `prob:seg-univ' on page 1 undefined on input line 330.



LaTeX Warning: Reference `sec:open' on page 4 undefined on input line 330.


LaTeX Warning: Citation `RiehlShulman' on page 4 undefined on input line 339.


LaTeX Warning: Citation `GWB2024' on page 4 undefined on input line 340.

[4{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-ts1.enc
}]

LaTeX Warning: Citation `RiehlShulman' on page 5 undefined on input line 383.


LaTeX Warning: Citation `Bergner' on page 5 undefined on input line 383.


LaTeX Warning: Citation `GWB2024' on page 5 undefined on input line 410.

[5]

LaTeX Warning: Reference `lem:gwb-5-7' on page 1 undefined on input line 420.


LaTeX Warning: Citation `CisinskiNguyen2022' on page 6 undefined on input line 
422.


LaTeX Warning: Citation `GWB2024' on page 6 undefined on input line 431.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 439.


LaTeX Warning: Citation `RiehlShulman' on page 6 undefined on input line 453.


LaTeX Warning: Reference `def:hom-type' on page 1 undefined on input line 458.


LaTeX Warning: Citation `BuchholtzGratzer2025' on page 6 undefined on input lin
e 460.

[6]

LaTeX Warning: Citation `GWB2024' on page 7 undefined on input line 499.

[7]

LaTeX Warning: Reference `def:finite-segal' on page 1 undefined on input line 5
57.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 563.


LaTeX Warning: Reference `def:hom-type' on page 1 undefined on input line 588.

[8]

LaTeX Warning: Citation `RiehlShulman' on page 9 undefined on input line 666.


LaTeX Warning: Citation `VolIII-OQ3' on page 9 undefined on input line 675.

[9]

LaTeX Warning: Reference `sec:implementation' on page 1 undefined on input line
 690.


LaTeX Warning: Reference `thm:fin-dir-univ' on page 1 undefined on input line 6
95.


LaTeX Warning: Reference `lem:gwb-5-7' on page 1 undefined on input line 721.


LaTeX Warning: Reference `def:fibre-rank' on page 1 undefined on input line 725
.


LaTeX Warning: Reference `nogo:fibre-prelim' on page 1 undefined on input line 
728.

[10]

LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 780.


LaTeX Warning: Reference `lem:gwb-5-7' on page 1 undefined on input line 786.


LaTeX Warning: Reference `lem:gwb-5-7' on page 1 undefined on input line 799.

[11]

LaTeX Warning: Citation `GWB2024' on page 12 undefined on input line 811.


LaTeX Warning: Citation `RiehlShulman' on page 12 undefined on input line 811.


LaTeX Warning: Citation `GWB2024' on page 12 undefined on input line 818.


LaTeX Warning: Reference `def:n-coherent' on page 1 undefined on input line 826
.


LaTeX Warning: Citation `GWB2024' on page 12 undefined on input line 831.


LaTeX Warning: Citation `GWB2024' on page 12 undefined on input line 839.


LaTeX Warning: Reference `lem:gwb-0-coh' on page 1 undefined on input line 870.



LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 874.


LaTeX Warning: Reference `nogo:fibre-prelim' on page 1 undefined on input line 
878.


LaTeX Warning: Reference `sec:half-reduction' on page 1 undefined on input line
 884.

[12]

LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 892.


LaTeX Warning: Reference `sec:half-reduction' on page 1 undefined on input line
 895.


LaTeX Warning: Citation `Gratzer2025Yoneda' on page 13 undefined on input line 
900.


LaTeX Warning: Citation `InftyInfty2026' on page 13 undefined on input line 901
.


LaTeX Warning: Citation `AltenkirchNeumann2024' on page 13 undefined on input l
ine 908.


LaTeX Warning: Citation `RiehlVerity' on page 13 undefined on input line 921.


LaTeX Warning: Citation `BuchholtzGratzer2025' on page 13 undefined on input li
ne 933.

[13]

LaTeX Warning: Reference `thm:bg-cocomp' on page 1 undefined on input line 968.



LaTeX Warning: Citation `RiehlVerity' on page 14 undefined on input line 972.


LaTeX Warning: Reference `thm:half-reduction' on page 1 undefined on input line
 977.


LaTeX Warning: Reference `thm:half-reduction' on page 1 undefined on input line
 991.


LaTeX Warning: Reference `prob:rezk' on page 1 undefined on input line 996.


LaTeX Warning: Reference `thm:bg-cocomp' on page 1 undefined on input line 1001
.


LaTeX Warning: Reference `thm:half-reduction' on page 1 undefined on input line
 1013.

[14]

LaTeX Warning: Citation `Gratzer2025Yoneda' on page 15 undefined on input line 
1026.


LaTeX Warning: Reference `conj:cosmos-yoneda' on page 1 undefined on input line
 1044.


LaTeX Warning: Reference `thm:half-reduction' on page 1 undefined on input line
 1045.


LaTeX Warning: Reference `conj:cosmos-yoneda' on page 1 undefined on input line
 1048.


LaTeX Warning: Citation `Gratzer2025Yoneda' on page 15 undefined on input line 
1050.


LaTeX Warning: Citation `VolII-Langlands' on page 15 undefined on input line 10
68.

[15]

LaTeX Warning: Reference `cor:rep-theory' on page 1 undefined on input line 110
4.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 1109.


LaTeX Warning: Reference `cor:rep-theory' on page 1 undefined on input line 111
0.


LaTeX Warning: Reference `cor:rep-theory' on page 1 undefined on input line 111
7.


LaTeX Warning: Citation `Kudasov2024' on page 16 undefined on input line 1132.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 1134.


LaTeX Warning: Reference `thm:fin-dir-univ' on page 1 undefined on input line 1
143.

[16]

LaTeX Warning: Reference `thm:half-reduction' on page 1 undefined on input line
 1152.


LaTeX Warning: Reference `conj:cosmos-yoneda' on page 1 undefined on input line
 1157.


LaTeX Warning: Reference `nogo:fibre-prelim' on page 1 undefined on input line 
1159.


LaTeX Warning: Reference `thm:half-reduction' on page 1 undefined on input line
 1163.


LaTeX Warning: Reference `thm:half-reduction' on page 1 undefined on input line
 1164.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 1173.


LaTeX Warning: Reference `thm:fin-dir-univ' on page 1 undefined on input line 1
181.


LaTeX Warning: Reference `nogo:fibre-prelim' on page 1 undefined on input line 
1183.


Underfull \hbox (badness 1881) in paragraph at lines 1179--1184
[]\OT1/cmtt/m/n/12 Proofs.hs\OT1/cmr/m/n/12 (+20) : the finite-case di-rected u
ni-va-lence checker \OT1/cmtt/m/n/12 checkFiniteDirected

LaTeX Warning: Reference `thm:fin-dir-univ' on page 1 undefined on input line 1
185.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 1204.


LaTeX Warning: Reference `thm:half-reduction' on page 1 undefined on input line
 1206.

[17]

LaTeX Warning: Reference `conj:cosmos-yoneda' on page 1 undefined on input line
 1211.


LaTeX Warning: Reference `conj:cosmos-yoneda' on page 1 undefined on input line
 1221.


LaTeX Warning: Citation `AltenkirchNeumann2024' on page 18 undefined on input l
ine 1227.


LaTeX Warning: Reference `cor:rep-theory' on page 1 undefined on input line 123
8.


LaTeX Warning: Reference `cor:no-go-rep' on page 1 undefined on input line 1238
.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 1256.


LaTeX Warning: Reference `conj:cosmos-yoneda' on page 1 undefined on input line
 1257.


LaTeX Warning: Reference `conj:cosmos-yoneda' on page 1 undefined on input line
 1261.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 1267.

[18]

LaTeX Warning: Reference `thm:fin-dir-univ' on page 1 undefined on input line 1
280.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 1288.


LaTeX Warning: Reference `thm:half-reduction' on page 1 undefined on input line
 1290.


LaTeX Warning: Reference `cor:rep-theory' on page 1 undefined on input line 129
3.


LaTeX Warning: Reference `cor:no-go-rep' on page 1 undefined on input line 1293
.


LaTeX Warning: Reference `conj:cosmos-yoneda' on page 1 undefined on input line
 1296.

[19]

LaTeX Warning: Reference `sec:intro' on page 1 undefined on input line 1414.

[20] [21] (/private/tmp/oq3-latex-review/oq3-directed-univalence.aux)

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
Output written on /private/tmp/oq3-latex-review/oq3-directed-univalence.pdf (21
 pages, 423328 bytes).
Transcript written on /private/tmp/oq3-latex-review/oq3-directed-univalence.log
.
Latexmk: Getting log file '/private/tmp/oq3-latex-review/oq3-directed-univalence.log'
Latexmk: Examining '/private/tmp/oq3-latex-review/oq3-directed-univalence.fls'
Latexmk: Examining '/private/tmp/oq3-latex-review/oq3-directed-univalence.log'
Latexmk: Missing input file 'oq3-directed-univalence.toc' message in .log file:
  No file oq3-directed-univalence.toc.
Latexmk: References changed.
Latexmk: References changed.
Latexmk: Log file says output to '/private/tmp/oq3-latex-review/oq3-directed-univalence.pdf'
Latexmk: applying rule 'pdflatex'...
Rule 'pdflatex':  Reasons for rerun
Changed files or newly in use/created:
  /private/tmp/oq3-latex-review/oq3-directed-univalence.aux
  /private/tmp/oq3-latex-review/oq3-directed-univalence.out
  /private/tmp/oq3-latex-review/oq3-directed-univalence.toc

------------
Run number 2 of rule 'pdflatex'
------------
------------
Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/oq3-latex-review"  "papers/latex/oq3-directed-univalence.tex"'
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
(/private/tmp/oq3-latex-review/oq3-directed-univalence.aux)
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-cmr.cfg)
(/private/tmp/oq3-latex-review/oq3-directed-univalence.out)
(/private/tmp/oq3-latex-review/oq3-directed-univalence.out)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-msa.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-msb.cfg) [1{/usr/loc
al/texlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}]
(/private/tmp/oq3-latex-review/oq3-directed-univalence.toc [2]) [3] [4]
[5] [6{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-ts1
.enc}] [7] [8] [9] [10] [11] [12] [13] [14] [15] [16] [17] [18]
Underfull \hbox (badness 1881) in paragraph at lines 1179--1184
[]\OT1/cmtt/m/n/12 Proofs.hs\OT1/cmr/m/n/12 (+20) : the finite-case di-rected u
ni-va-lence checker \OT1/cmtt/m/n/12 checkFiniteDirected
[19] [20] [21] [22] (/private/tmp/oq3-latex-review/oq3-directed-univalence.aux)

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
Output written on /private/tmp/oq3-latex-review/oq3-directed-univalence.pdf (22
 pages, 435031 bytes).
Transcript written on /private/tmp/oq3-latex-review/oq3-directed-univalence.log
.
Latexmk: Getting log file '/private/tmp/oq3-latex-review/oq3-directed-univalence.log'
Latexmk: Examining '/private/tmp/oq3-latex-review/oq3-directed-univalence.fls'
Latexmk: Examining '/private/tmp/oq3-latex-review/oq3-directed-univalence.log'
Latexmk: References changed.
Latexmk: Log file says output to '/private/tmp/oq3-latex-review/oq3-directed-univalence.pdf'
Latexmk: applying rule 'pdflatex'...
Rule 'pdflatex':  Reasons for rerun
Changed files or newly in use/created:
  /private/tmp/oq3-latex-review/oq3-directed-univalence.aux
  /private/tmp/oq3-latex-review/oq3-directed-univalence.toc

------------
Run number 3 of rule 'pdflatex'
------------
------------
Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/oq3-latex-review"  "papers/latex/oq3-directed-univalence.tex"'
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
(/private/tmp/oq3-latex-review/oq3-directed-univalence.aux)
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-cmr.cfg)
(/private/tmp/oq3-latex-review/oq3-directed-univalence.out)
(/private/tmp/oq3-latex-review/oq3-directed-univalence.out)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-msa.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-msb.cfg) [1{/usr/loc
al/texlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}]
(/private/tmp/oq3-latex-review/oq3-directed-univalence.toc [2]) [3] [4]
[5] [6{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-ts1
.enc}] [7] [8] [9] [10] [11] [12] [13] [14] [15] [16] [17] [18]
Underfull \hbox (badness 1881) in paragraph at lines 1179--1184
[]\OT1/cmtt/m/n/12 Proofs.hs\OT1/cmr/m/n/12 (+20) : the finite-case di-rected u
ni-va-lence checker \OT1/cmtt/m/n/12 checkFiniteDirected
[19] [20] [21] [22] (/private/tmp/oq3-latex-review/oq3-directed-univalence.aux)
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
Output written on /private/tmp/oq3-latex-review/oq3-directed-univalence.pdf (22
 pages, 435036 bytes).
Transcript written on /private/tmp/oq3-latex-review/oq3-directed-univalence.log
.
Latexmk: Getting log file '/private/tmp/oq3-latex-review/oq3-directed-univalence.log'
Latexmk: Examining '/private/tmp/oq3-latex-review/oq3-directed-univalence.fls'
Latexmk: Examining '/private/tmp/oq3-latex-review/oq3-directed-univalence.log'
Latexmk: Log file says output to '/private/tmp/oq3-latex-review/oq3-directed-univalence.pdf'
Latexmk: All targets (/private/tmp/oq3-latex-review/oq3-directed-univalence.pdf) are up-to-date


codex
The compile is running under `/tmp/oq3-latex-review` so the source tree stays untouched. The first pass showed ordinary first-run undefined refs plus one line-specific box warning; I’m waiting for the final `latexmk` pass and then I’ll inspect the completed log.
exec
/usr/local/bin/zsh -lc 'rg -n "(LaTeX Warning|Package .* Warning|Overfull|Underfull|Undefined|undefined|Error|Missing|multiply defined|Rerun|Citation|Reference)" /tmp/oq3-latex-review/oq3-directed-univalence.log' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
705:Package: rerunfilecheck 2025-06-21 v1.11 Rerun checks for auxiliary files (HO)
876:Underfull \hbox (badness 1881) in paragraph at lines 1179--1184

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/oq3-directed-univalence.tex | sed -n '1168,1188p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
  1168	The directory \texttt{src/oq3-directed-univalence/} contains:
  1169	\begin{itemize}
  1170	\item \texttt{Core.hs}: the core finite Segal type API
  1171	(ported and refactored from Volume~III's \texttt{DirectedSegal.hs}).
  1172	The library example \texttt{walkingArrow} corresponds to $\twoI$, used in
  1173	\cref{thm:nogo}; \texttt{parallelPair} encodes the parallel-pair fibre
  1174	input.
  1175	\item \texttt{Properties.hs}: the Segal property check
  1176	(\texttt{isSegal}), functoriality (\texttt{isFunctor}), the cylinder
  1177	construction (\texttt{cylinderSegal}), and the fibre-Segal refinement
  1178	(\texttt{isFibreSegal}) used by the no-go witness.
  1179	\item \texttt{Proofs.hs}: the finite-case directed univalence checker
  1180	\texttt{checkFinite\discretionary{}{}{}Directed\discretionary{}{}{}Univalence}
  1181	(witness for \cref{thm:fin-dir-univ}) and the no-go witness
  1182	\texttt{noGoWalking\discretionary{}{}{}Arrow\discretionary{}{}{}Fibre}
  1183	(witness for \cref{nogo:fibre-prelim}).
  1184	\item \texttt{Main.hs}: a runnable demo printing the report of
  1185	\cref{thm:fin-dir-univ} on a $6$-type test library and the no-go
  1186	diagnostic.
  1187	\end{itemize}
  1188	

exec
/usr/local/bin/zsh -lc "rg -n \"TODO|FIXME|\\\\texorpdfstring|\\\\href|\\\\url|\\\\texttt\\{|\\\\emph\\{|\\\\paragraph|\\\\medskip|\\\\noindent|\\\\\\\\\" papers/latex/oq3-directed-univalence.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 2 in 0ms:
rg: regex parse error:
    (?:TODO|FIXME|\texorpdfstring|\href|\url|\texttt\{|\emph\{|\paragraph|\medskip|\noindent|\\)
                                  ^^
error: unrecognized escape sequence

codex
The final LaTeX run completed without compilation errors, missing-package failures, undefined citations, or unresolved refs. I’m doing one pass now for source-level formatting hazards that LaTeX won’t necessarily flag as hard errors.
exec
/usr/local/bin/zsh -lc "perl -ne 'while(/\\\\(ref|cref|Cref)\\{(["'^}]+)'"\\}/g){print \""'$.:$1:$2'"\\n\"}' papers/latex/oq3-directed-univalence.tex | sort -t: -k3,3" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
1044:Cref:conj:cosmos-yoneda
1048:cref:conj:cosmos-yoneda
1157:cref:conj:cosmos-yoneda
1211:cref:conj:cosmos-yoneda
1221:cref:conj:cosmos-yoneda
1257:cref:conj:cosmos-yoneda
1261:cref:conj:cosmos-yoneda
1296:cref:conj:cosmos-yoneda
1104:Cref:cor:rep-theory
1110:cref:cor:rep-theory
1117:cref:cor:rep-theory
1238:cref:cor:no-go-rep
1238:cref:cor:rep-theory
1293:cref:cor:no-go-rep
1293:cref:cor:rep-theory
250:cref:cor:rep-theory
328:cref:cor:rep-theory
458:cref:def:hom-type
557:cref:def:finite-segal
588:cref:def:hom-type
725:cref:def:fibre-rank
826:cref:def:n-coherent
420:cref:lem:gwb-5-7
721:cref:lem:gwb-5-7
786:cref:lem:gwb-5-7
799:cref:lem:gwb-5-7
870:cref:lem:gwb-0-coh
1159:cref:nogo:fibre-prelim
1183:cref:nogo:fibre-prelim
728:cref:nogo:fibre-prelim
878:cref:nogo:fibre-prelim
213:ref:prob:seg-univ
330:cref:prob:seg-univ
996:cref:prob:rezk
324:cref:prop:nec
1414:cref:sec:intro
245:cref:sec:reverse-direction
292:Cref:sec:framework
295:Cref:sec:formulations
296:Cref:sec:finite
299:Cref:sec:nogo
302:Cref:sec:half-reduction
304:Cref:sec:rep-theory
305:Cref:sec:reverse-direction
306:Cref:sec:implementation
307:Cref:sec:conclusion
307:Cref:sec:discussion
323:ref:sec:framework
324:ref:sec:formulations
325:ref:sec:finite
326:ref:sec:nogo
327:ref:sec:half-reduction
328:ref:sec:rep-theory
329:ref:sec:reverse-direction
330:ref:sec:open
690:cref:sec:implementation
884:cref:sec:half-reduction
895:cref:sec:half-reduction
314:cref:tab:stratification
1001:cref:thm:bg-cocomp
1013:cref:thm:half-reduction
1045:cref:thm:half-reduction
1109:cref:thm:nogo
1134:cref:thm:nogo
1143:cref:thm:fin-dir-univ
1152:cref:thm:half-reduction
1163:cref:thm:half-reduction
1164:cref:thm:half-reduction
1173:cref:thm:nogo
1181:cref:thm:fin-dir-univ
1185:cref:thm:fin-dir-univ
1204:cref:thm:nogo
1206:cref:thm:half-reduction
1256:cref:thm:nogo
1267:cref:thm:nogo
1280:cref:thm:fin-dir-univ
1288:cref:thm:nogo
1290:cref:thm:half-reduction
154:cref:thm:nogo
162:cref:thm:half-reduction
226:cref:thm:nogo
238:cref:thm:half-reduction
284:cref:thm:nogo
287:cref:thm:half-reduction
300:cref:thm:nogo
303:cref:thm:half-reduction
323:cref:thm:gwb-recap
325:cref:thm:fin-dir-univ
326:cref:thm:nogo
327:cref:thm:half-reduction
439:Cref:thm:nogo
563:cref:thm:nogo
695:cref:thm:fin-dir-univ
780:cref:thm:nogo
874:cref:thm:nogo
892:Cref:thm:nogo
968:cref:thm:bg-cocomp
977:cref:thm:half-reduction
991:cref:thm:half-reduction

exec
/usr/local/bin/zsh -lc 'rg -n -F "TODO" papers/latex/oq3-directed-univalence.tex; rg -n -F "FIXME" papers/latex/oq3-directed-univalence.tex; rg -n -F "?" papers/latex/oq3-directed-univalence.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
1135:typed proposition (proof body left as a TODO awaiting Buchholtz--Gratzer
1141:deliberately leave the proof body as a TODO and provide only the precise
152:than an observation?
1013:\cref{thm:half-reduction}. Does \textbf{DU-Seg} hold?
1272:Is \textbf{DU-Rezk} strictly weaker than \textbf{DU-Seg}? The Rezk-completion

exec
/usr/local/bin/zsh -lc "if command -v chktex >/dev/null; then chktex -q -n8 -n46 papers/latex/oq3-directed-univalence.tex; else echo 'chktex not installed'; fi" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 2 in 0ms:
Warning 1 in papers/latex/oq3-directed-univalence.tex line 173: Command terminated with space.
implies that this corollary cannot be derived inside \TTT alone but requires  
                                                         ^
Warning 13 in papers/latex/oq3-directed-univalence.tex line 202: Intersentence spacing (`\@') should perhaps be used.
GWB; the paper was posted in July 2024 with a substantial revision in January  
   ^
Warning 1 in papers/latex/oq3-directed-univalence.tex line 204: Command terminated with space.
discrete types in their extension \TTT of \STT by modalities $(\flat, \sharp,  
                                      ^
Warning 1 in papers/latex/oq3-directed-univalence.tex line 204: Command terminated with space.
discrete types in their extension \TTT of \STT by modalities $(\flat, \sharp,  
                                              ^
Warning 1 in papers/latex/oq3-directed-univalence.tex line 231: Command terminated with space.
the four \TTT modalities), forces the fibre to be discrete. The Volume~III  
             ^
Warning 1 in papers/latex/oq3-directed-univalence.tex line 260: Command terminated with space.
\texttt{rzk/oq3-\allowbreak directed-\allowbreak univalence/}  
                           ^
Warning 1 in papers/latex/oq3-directed-univalence.tex line 260: Command terminated with space.
\texttt{rzk/oq3-\allowbreak directed-\allowbreak univalence/}  
                                                ^
Warning 1 in papers/latex/oq3-directed-univalence.tex line 263: Command terminated with space.
\texttt{lean/\allowbreak Oq3\allowbreak Directed\allowbreak Univalence.lean}  
                        ^
Warning 1 in papers/latex/oq3-directed-univalence.tex line 263: Command terminated with space.
\texttt{lean/\allowbreak Oq3\allowbreak Directed\allowbreak Univalence.lean}  
                                       ^
Warning 1 in papers/latex/oq3-directed-univalence.tex line 263: Command terminated with space.
\texttt{lean/\allowbreak Oq3\allowbreak Directed\allowbreak Univalence.lean}  
                                                           ^
Warning 1 in papers/latex/oq3-directed-univalence.tex line 268: Command terminated with space.
\texttt{src/oq3-\allowbreak directed-\allowbreak univalence/}  
                           ^
Warning 1 in papers/latex/oq3-directed-univalence.tex line 268: Command terminated with space.
\texttt{src/oq3-\allowbreak directed-\allowbreak univalence/}  
                                                ^
Warning 1 in papers/latex/oq3-directed-univalence.tex line 287: Command terminated with space.
\cref{thm:half-reduction}, or it must extend \TTT by a new modality. Either  
                                                 ^
Warning 2 in papers/latex/oq3-directed-univalence.tex line 323: Non-breaking space (`~') should have been used.
GWB recap (\cref{thm:gwb-recap}) & \ref{sec:framework} & \textbf{[Theorem]} (cite GWB 2024) \\  
                                  ^
Warning 2 in papers/latex/oq3-directed-univalence.tex line 324: Non-breaking space (`~') should have been used.
Necessary condition (\cref{prop:nec}) & \ref{sec:formulations} & \textbf{[Theorem]} \\  
                                       ^
Warning 2 in papers/latex/oq3-directed-univalence.tex line 325: Non-breaking space (`~') should have been used.
Finite directed univalence (\cref{thm:fin-dir-univ}) & \ref{sec:finite} & \textbf{[Theorem]} \\  
                                                      ^
Warning 2 in papers/latex/oq3-directed-univalence.tex line 326: Non-breaking space (`~') should have been used.
No-go theorem (\cref{thm:nogo}) & \ref{sec:nogo} & \textbf{[Theorem]} (this paper) \\  
                                 ^
Warning 2 in papers/latex/oq3-directed-univalence.tex line 327: Non-breaking space (`~') should have been used.
Half-reduction (\cref{thm:half-reduction}) & \ref{sec:half-reduction} & \textbf{[Theorem]} (this paper) \\  
                                            ^
Warning 2 in papers/latex/oq3-directed-univalence.tex line 328: Non-breaking space (`~') should have been used.
Rep-theoretic corollary (\cref{cor:rep-theory}) & \ref{sec:rep-theory} & \textbf{[Theorem]} \\  
                                                 ^
Warning 2 in papers/latex/oq3-directed-univalence.tex line 329: Non-breaking space (`~') should have been used.
Reverse reduction & \ref{sec:reverse-direction} & \textbf{[Open]} \\  
                   ^
Warning 2 in papers/latex/oq3-directed-univalence.tex line 330: Non-breaking space (`~') should have been used.
Full directed univalence (\cref{prob:seg-univ}) & \ref{sec:open} & \textbf{[Open]} \\  
                                                 ^
Warning 1 in papers/latex/oq3-directed-univalence.tex line 340: Command terminated with space.
extended by the modal apparatus of GWB~\cite{GWB2024}. \STT augments  
                                                           ^
Warning 1 in papers/latex/oq3-directed-univalence.tex line 387: Command terminated with space.
GWB extend \STT with four modalities: $\flat$ (crisp), $\sharp$ (sharp), $\Disc$  
               ^
Warning 1 in papers/latex/oq3-directed-univalence.tex line 454: Command terminated with space.
\STT comes equipped with a cumulative tower $\U_0 : \U_1 : \U_2 : \cdots$  
    ^
Warning 3 in papers/latex/oq3-directed-univalence.tex line 508: You should enclose the previous parenthesis with `{}'.
\Hom_{\Seg}(A,B)^{\mathrm{iso}} \arrow[r, "\funtohom"] \arrow[d, "\sim"'] & \Functor(A,B)^{\mathrm{eq}} \arrow[d, "\sim"] \\  
               ^
Warning 18 in papers/latex/oq3-directed-univalence.tex line 508: Use either `` or '' as an alternative to `"'.
\Hom_{\Seg}(A,B)^{\mathrm{iso}} \arrow[r, "\funtohom"] \arrow[d, "\sim"'] & \Functor(A,B)^{\mathrm{eq}} \arrow[d, "\sim"] \\  
                                          ^
Warning 18 in papers/latex/oq3-directed-univalence.tex line 508: Use either `` or '' as an alternative to `"'.
\Hom_{\Seg}(A,B)^{\mathrm{iso}} \arrow[r, "\funtohom"] \arrow[d, "\sim"'] & \Functor(A,B)^{\mathrm{eq}} \arrow[d, "\sim"] \\  
                                                    ^
Warning 18 in papers/latex/oq3-directed-univalence.tex line 508: Use either `` or '' as an alternative to `"'.
\Hom_{\Seg}(A,B)^{\mathrm{iso}} \arrow[r, "\funtohom"] \arrow[d, "\sim"'] & \Functor(A,B)^{\mathrm{eq}} \arrow[d, "\sim"] \\  
                                                                 ^
Warning 18 in papers/latex/oq3-directed-univalence.tex line 508: Use either `` or '' as an alternative to `"'.
\Hom_{\Seg}(A,B)^{\mathrm{iso}} \arrow[r, "\funtohom"] \arrow[d, "\sim"'] & \Functor(A,B)^{\mathrm{eq}} \arrow[d, "\sim"] \\  
                                                                      ^
Warning 3 in papers/latex/oq3-directed-univalence.tex line 508: You should enclose the previous parenthesis with `{}'.
\Hom_{\Seg}(A,B)^{\mathrm{iso}} \arrow[r, "\funtohom"] \arrow[d, "\sim"'] & \Functor(A,B)^{\mathrm{eq}} \arrow[d, "\sim"] \\  
                                                                                        ^
Warning 18 in papers/latex/oq3-directed-univalence.tex line 508: Use either `` or '' as an alternative to `"'.
\Hom_{\Seg}(A,B)^{\mathrm{iso}} \arrow[r, "\funtohom"] \arrow[d, "\sim"'] & \Functor(A,B)^{\mathrm{eq}} \arrow[d, "\sim"] \\  
                                                                                                                  ^
Warning 18 in papers/latex/oq3-directed-univalence.tex line 508: Use either `` or '' as an alternative to `"'.
\Hom_{\Seg}(A,B)^{\mathrm{iso}} \arrow[r, "\funtohom"] \arrow[d, "\sim"'] & \Functor(A,B)^{\mathrm{eq}} \arrow[d, "\sim"] \\  
                                                                                                                       ^
Warning 18 in papers/latex/oq3-directed-univalence.tex line 509: Use either `` or '' as an alternative to `"'.
(A =_{\Seg} B) \arrow[r, "\idtoeqv"'] & (A \eqv_{\Functor} B)  
                         ^
Warning 18 in papers/latex/oq3-directed-univalence.tex line 509: Use either `` or '' as an alternative to `"'.
(A =_{\Seg} B) \arrow[r, "\idtoeqv"'] & (A \eqv_{\Functor} B)  
                                  ^
Warning 1 in papers/latex/oq3-directed-univalence.tex line 664: Command terminated with space.
The case-split term is a valid extension term in \STT because the  
                                                     ^
Warning 13 in papers/latex/oq3-directed-univalence.tex line 687: Intersentence spacing (`\@') should perhaps be used.
identical to Volume~III.  
                       ^
Warning 1 in papers/latex/oq3-directed-univalence.tex line 722: Command terminated with space.
\item glue under the four \TTT modalities to a global inverse.  
                              ^
Warning 1 in papers/latex/oq3-directed-univalence.tex line 730: Command terminated with space.
no proof $\mathcal{P}$ exists in \TTT alone: any proof of \textbf{DU-Seg}  
                                     ^
Warning 3 in papers/latex/oq3-directed-univalence.tex line 769: You should enclose the previous parenthesis with `{}'.
$\mathsf{ArrType}(\mathrm{Par})_{a, a}$ but are not definitionally equal.  
                              ^
Warning 1 in papers/latex/oq3-directed-univalence.tex line 793: Command terminated with space.
modal apparatus of \TTT cannot supply); this $0$-truncation property is exactly  
                       ^
Warning 1 in papers/latex/oq3-directed-univalence.tex line 802: Command terminated with space.
\textbf{DU-Seg} --- or (ii) the four \TTT modalities to suffice for  
                                         ^
Warning 1 in papers/latex/oq3-directed-univalence.tex line 806: Command terminated with space.
\medskip\textbf{Sub-claim:} the four \TTT modalities $(\flat, \sharp, \Disc,  
                                         ^
Warning 1 in papers/latex/oq3-directed-univalence.tex line 812: Command terminated with space.
A modality $\mu : \U \to \U$ in \STT or \TTT is \emph{$n$-coherent} if its  
                                    ^
Warning 1 in papers/latex/oq3-directed-univalence.tex line 812: Command terminated with space.
A modality $\mu : \U \to \U$ in \STT or \TTT is \emph{$n$-coherent} if its  
                                            ^
Warning 2 in papers/latex/oq3-directed-univalence.tex line 839: Non-breaking space (`~') should have been used.
\cite[Sections~3.2--3.3]{GWB2024} as adjoint to $\Disc$ in a way that  
^
Warning 1 in papers/latex/oq3-directed-univalence.tex line 893: Command terminated with space.
\textbf{DU-Seg} cannot be proved within \TTT alone by the GWB four-step  
                                            ^
Warning 1 in papers/latex/oq3-directed-univalence.tex line 896: Command terminated with space.
direction); (ii) an extension of \TTT by a $1$-coherent ``$2$-discreteness''  
                                     ^
Warning 1 in papers/latex/oq3-directed-univalence.tex line 911: Command terminated with space.
currently target the full Segal universe of \TTT but only $1$-categories,  
                                                ^
Warning 2 in papers/latex/oq3-directed-univalence.tex line 933: Non-breaking space (`~') should have been used.
\begin{theorem}[Buchholtz--Gratzer cocompleteness, \cite{BuchholtzGratzer2025}, \textbf{[Theorem]}]\label{thm:bg-cocomp}  
                                                  ^
Warning 13 in papers/latex/oq3-directed-univalence.tex line 939: Intersentence spacing (`\@') should perhaps be used.
This was not available to Volume~III; Buchholtz and Gratzer presented it at  
                                    ^
Warning 1 in papers/latex/oq3-directed-univalence.tex line 1025: Command terminated with space.
The Yoneda embedding has been formalised in \STT  
                                                ^
Warning 1 in papers/latex/oq3-directed-univalence.tex line 1030: Command terminated with space.
the analogous statement \emph{across} \STT and the cosmos $\mathcal{K}_{\CSS}$:  
                                          ^
Warning 1 in papers/latex/oq3-directed-univalence.tex line 1031: Command terminated with space.
the cosmos lax fibres should agree with the \STT $\Hom$-spaces. This is the  
                                                ^
Warning 1 in papers/latex/oq3-directed-univalence.tex line 1060: Command terminated with space.
A \emph{directed group object} in \STT is a Rezk type $G$ together with a  
                                      ^
Warning 1 in papers/latex/oq3-directed-univalence.tex line 1104: Command terminated with space.
\Cref{cor:rep-theory} cannot be derived within \TTT alone using the GWB  
                                                   ^
Warning 1 in papers/latex/oq3-directed-univalence.tex line 1132: Command terminated with space.
in \STT syntax, following~\cite{Kudasov2024} and the  
       ^
Warning 1 in papers/latex/oq3-directed-univalence.tex line 1224: Command terminated with space.
\item \textbf{DU-Seg} holds via an extension of \TTT by a $1$-coherent  
                                                    ^
Warning 1 in papers/latex/oq3-directed-univalence.tex line 1239: Command terminated with space.
formulation of automorphic representations cannot reside in \TTT alone but  
                                                                ^
Warning 1 in papers/latex/oq3-directed-univalence.tex line 1266: Command terminated with space.
Construct a $1$-coherent modality $\Disc^{(2)}$ on \TTT that internalises  
                                                       ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1315: You should not use punctuation in front of quotes.
``Univalent foundations,''  
                       ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1320: You should not use punctuation in front of quotes.
``A type theory for synthetic $\infty$-categories,''  
                                                 ^
Warning 36 in papers/latex/oq3-directed-univalence.tex line 1321: You should put a space in front of parenthesis.
\textit{Higher Structures} \textbf{1}(1):116--193, 2017. arXiv:1705.07442.  
                                     ^
Warning 12 in papers/latex/oq3-directed-univalence.tex line 1321: Interword spacing (`\ ') should perhaps be used.
\textit{Higher Structures} \textbf{1}(1):116--193, 2017. arXiv:1705.07442.  
                                                        ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1325: You should not use punctuation in front of quotes.
``Directed univalence in simplicial homotopy type theory,''  
                                                        ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1330: You should not use punctuation in front of quotes.
``The Yoneda embedding in simplicial type theory,''  
                                                ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1335: You should not use punctuation in front of quotes.
``Cocompleteness in simplicial homotopy type theory,''  
                                                   ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1341: You should not use punctuation in front of quotes.
``The $\infty$-category of $\infty$-categories in simplicial type theory,''  
                                                                        ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1346: You should not use punctuation in front of quotes.
``Synthetic 1-categories in directed type theory,''  
                                                ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1351: You should not use punctuation in front of quotes.
``The universal cocartesian fibration,''  
                                     ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1371: You should not use punctuation in front of quotes.
``All $(\infty,1)$-toposes have strict univalent universes,''  
                                                          ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1376: You should not use punctuation in front of quotes.
``A theory of elementary higher toposes,''  
                                       ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1381: You should not use punctuation in front of quotes.
``Formalizing the $\infty$-categorical Yoneda lemma,''  
                                                   ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1386: You should not use punctuation in front of quotes.
``rzk: an experimental proof assistant for synthetic $\infty$-categories,''  
                                                                        ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1392: You should not use punctuation in front of quotes.
``Universes in simplicial type theory,''  
                                     ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1399: You should not use punctuation in front of quotes.
``Directed univalence: from Riehl--Shulman to a complete principle,''  
                                                                  ^
Warning 13 in papers/latex/oq3-directed-univalence.tex line 1404: Intersentence spacing (`\@') should perhaps be used.
``Toward HoTT-RH: Langlands and analytic number theory,''  
                ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1404: You should not use punctuation in front of quotes.
``Toward HoTT-RH: Langlands and analytic number theory,''  
                                                      ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1410: You should not use punctuation in front of quotes.
no-go observations,''  
                  ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1420: You should not use punctuation in front of quotes.
condensed mathematics,''  
                     ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1425: You should not use punctuation in front of quotes.
``Lectures on condensed mathematics,''  
                                   ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1430: You should not use punctuation in front of quotes.
``Light condensed sets,'' lecture notes, ongoing.  
                      ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1439: You should not use punctuation in front of quotes.
``Automating boundary filling in cubical Agda,''  
                                             ^

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/oq3-directed-univalence.tex | sed -n '396,410p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   396	\end{definition}
   397	
   398	The universe $\Spc \subseteq \U$ of discrete types is internal to \TTT.
   399	
   400	\subsection{The GWB theorem and its four-step proof}
   401	
   402	\begin{theorem}[GWB 2024, directed univalence for $\Spc$, \textbf{[Theorem]}]\label{thm:gwb-recap}
   403	In \TTT, for every $A, B : \Spc$, the comparison map
   404	\[
   405	\funtohom_{\Spc} : \Hom_{\Spc}(A,B) \xrightarrow{\;\eqv\;} (A \to B).
   406	\]
   407	is an equivalence.
   408	\end{theorem}
   409	
   410	\begin{proof}[Proof structure (after~\cite{GWB2024}, with steps annotated)]

exec
/usr/local/bin/zsh -lc "rg -n \"\\]\\s*"'$|is an equivalence'"\\.|is an equivalence\" papers/latex/oq3-directed-univalence.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
49:\newtheorem{theorem}{Theorem}[section]
114:    \begin{tikzpicture}[remember picture, overlay]
146:is an equivalence. Volume~III of the present programme proved directed univalence
208:\]
316:\begin{table}[h]
359:\]
370:\]
379:\]
395:\]
406:\]
407:is an equivalence.
410:\begin{proof}[Proof structure (after~\cite{GWB2024}, with steps annotated)]
448:\]
451:\begin{remark}[Universe size]
477:\]
478:is an equivalence.
485:\]
486:is an equivalence.
493:\]
494:is an equivalence.
511:\]
534:\begin{remark}[The discrete simplification]
559:\begin{example}[The walking arrow]
566:\begin{example}[The path category $A_3$]
577:\]
578:is an equivalence.
595:\]
607:\]
622:\]
663:\]
773:\]
780:\begin{proof}[Proof of \cref{thm:nogo}]
891:\begin{remark}[What the no-go does not say]
907:\begin{remark}[Relationship to Altenkirch--Neumann]
928:\]
949:\]
961:\]
999:\begin{remark}[Why this was not provable in Volume III]
1088:\]

exec
/usr/local/bin/zsh -lc 'rg -n "''^'"\\s*\\\\\\]\" papers/latex/oq3-directed-univalence.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
208:\]
359:\]
370:\]
379:\]
395:\]
406:\]
448:\]
477:\]
485:\]
493:\]
511:\]
577:\]
595:\]
607:\]
622:\]
663:\]
773:\]
928:\]
949:\]
961:\]
1088:\]

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/oq3-directed-univalence.tex | sed -n '198,214p;468,488p;570,580p;940,952p;1080,1092p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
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
   468	\begin{definition}[$\Spc$-directed univalence, the GWB theorem]\label{def:du-spc}
   469	\textbf{(DU-Spc)} For all $A, B : \Spc$,
   470	$\funtohom_{\Spc} : \Hom_{\Spc}(A,B) \eqv (A \to B)$.
   471	\end{definition}
   472	
   473	\begin{definition}[$1$-Segal directed univalence]\label{def:du-1seg}
   474	\textbf{(DU-1Seg)} For all $A, B : \Seg$ that are $1$-truncated, the canonical map
   475	\[
   476	\funtohom_{\mathrm{1Seg}} : \Hom_{\mathrm{1Seg}}(A,B) \to \Functor(A,B)
   477	\]
   478	is an equivalence.
   479	\end{definition}
   480	
   481	\begin{definition}[Segal directed univalence]\label{def:du-seg}
   482	\textbf{(DU-Seg)} For all $A, B : \Seg$,
   483	\[
   484	\funtohom_{\Seg} : \Hom_{\Seg}(A,B) \to \Functor(A,B)
   485	\]
   486	is an equivalence.
   487	\end{definition}
   488	
   570	
   571	\subsection{Finite directed univalence}
   572	
   573	\begin{theorem}[Finite directed univalence, \textbf{[Theorem]}]\label{thm:fin-dir-univ}
   574	For all $A, B : \Seg^{\mathrm{fin}}$, the comparison map
   575	\[
   576	\funtohom_{\mathrm{fin}} : \Hom_{\Seg^{\mathrm{fin}}}(A,B) \to \Functor(A,B)
   577	\]
   578	is an equivalence.
   579	\end{theorem}
   580	
   940	TYPES 2025 and the result is now stable.
   941	
   942	\subsection{The half-reduction theorem}
   943	
   944	\begin{theorem}[Half-reduction, \textbf{[Theorem]}]\label{thm:half-reduction}
   945	\textbf{DU-Seg} implies that $\mathcal{K}_{\CSS}$ is closed under the lax
   946	pullback
   947	\[
   948	\Functor(\twoI, \mathcal{K}_{\CSS}) \;\to\; \mathcal{K}_{\CSS} \times \mathcal{K}_{\CSS}, \qquad (f : A \to B) \mapsto (A, B).
   949	\]
   950	\end{theorem}
   951	
   952	\begin{proof}
  1080	\begin{corollary}[Directed structure-identity for smooth representations,
  1081	\textbf{[Theorem]}]\label{cor:rep-theory}
  1082	Suppose \textbf{DU-Seg} holds. Then $\mathsf{Rep}_{\mathrm{sm}}(G)$ satisfies a
  1083	directed structure-identity principle: for any two smooth representations
  1084	$(V, \rho)$ and $(V', \rho')$,
  1085	\[
  1086	\Hom_{\mathsf{Rep}_{\mathrm{sm}}(G)}((V,\rho), (V',\rho')) \;\eqv\;
  1087	\mathsf{Intertwiner}((V,\rho), (V',\rho')),
  1088	\]
  1089	where the right-hand side is the $\Seg$-type of $G$-equivariant directed maps.
  1090	\end{corollary}
  1091	
  1092	\begin{proof}

exec
/usr/local/bin/zsh -lc "perl -ne 'if(/\\\\\\[/){"'$in=1;$start=$.;$last=""; next} if($in){ if(/'"\\\\\\]/){print \""'$start-$.:$last"; $in=0; next} $last=$_ if /'"\\S/; }' papers/latex/oq3-directed-univalence.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
206-208:\funtohom_{\Spc}\colon \Hom_{\Spc}(A,B) \xrightarrow{\eqv} (A \to B).
357-359:\Hom_A(a,b) \;:=\; \langle \prod_{t : \twoI} A \mid (t \equiv 0) \mapsto a, \,(t \equiv 1) \mapsto b \rangle.
368-370:\sum_{h : \Hom_A(a,c)}\, \Hom\text{-}\mathrm{cell}(f, g; h)
377-379:\isRezk(A) \;:=\; \isSegal(A) \times \prod_{a, b : A} \isContr\bigl(\sum_{f : \Hom_A(a,b)} \mathsf{isIso}(f) \to (a =_A b)\bigr).
393-395:\isDisc(A) \;:=\; \prod_{a,b : A}\, \mathsf{isEquiv}\bigl(\Hom_A(a,b) \to (a =_A b)\bigr).
404-406:\funtohom_{\Spc} : \Hom_{\Spc}(A,B) \xrightarrow{\;\eqv\;} (A \to B).
446-448:\Seg \;:=\; \sum_{A : \U}\, \isSegal(A).
475-477:\funtohom_{\mathrm{1Seg}} : \Hom_{\mathrm{1Seg}}(A,B) \to \Functor(A,B)
483-485:\funtohom_{\Seg} : \Hom_{\Seg}(A,B) \to \Functor(A,B)
491-493:\funtohom_{\Rezk} : \Hom_{\Rezk}(A,B) \to \Functor(A,B)
506-511:\end{tikzcd}
575-577:\funtohom_{\mathrm{fin}} : \Hom_{\Seg^{\mathrm{fin}}}(A,B) \to \Functor(A,B)
593-595:N_{\max} := |\{C : \Seg^{\mathrm{fin}} : |C| \leq |A| + |B| + n_A n_B M_B^{\max}\}|,
604-607:\;\xrightarrow{e_k}\; p_{t_k} = B,
614-622:\end{cases}
656-663:\end{cases}
771-773:\sum_{\gamma : \alpha_1 \cdot \alpha_2} \mathrm{Hom\text{-}cell}(\alpha_1, \alpha_2; \gamma)
926-928:A \times_C^{\mathrm{lax}} B := \{(a, b, \alpha) : a \in A, b \in B, \alpha : f(a) \to g(b) \text{ in } C\},
947-949:\Functor(\twoI, \mathcal{K}_{\CSS}) \;\to\; \mathcal{K}_{\CSS} \times \mathcal{K}_{\CSS}, \qquad (f : A \to B) \mapsto (A, B).
958-961:\eqv \Functor(A_0, B_0),
1085-1088:\mathsf{Intertwiner}((V,\rho), (V',\rho')),

exec
/usr/local/bin/zsh -lc "rg -n \"\\\\begin\\{(align|align\\*|equation|equation\\*|tikzcd|cases)\\}|\\\\end\\{(align|align\\*|equation|equation\\*|tikzcd|cases)\\}\" papers/latex/oq3-directed-univalence.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 2 in 0ms:
rg: regex parse error:
    (?:\begin\{(align|align\*|equation|equation\*|tikzcd|cases)\}|\end\{(align|align\*|equation|equation\*|tikzcd|cases)\})
                                                                  ^^
error: unrecognized escape sequence

codex
Reviewed `papers/latex/oq3-directed-univalence.tex` with `latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=/tmp/oq3-latex-review ...`.

Issues found:

1. Line 405: Stray period inside the displayed theorem map breaks the sentence.
   Current display ends `(A \to B).`, then line 407 says `is an equivalence.`
   Fix: remove the period from line 405:
   ```tex
   \funtohom_{\Spc} : \Hom_{\Spc}(A,B) \xrightarrow{\;\eqv\;} (A \to B)
   ```

2. Lines 1179-1184: Final LaTeX log reports:
   `Underfull \hbox (badness 1881) in paragraph at lines 1179--1184`.
   The long `\texttt{checkFinite...}` and `\texttt{noGoWalking...}` names inside an itemize paragraph are causing poor line breaking.
   Fix: put each long identifier on its own line or use `\path{...}` from `url`/`hyperref`, e.g.
   ```tex
   \item \texttt{Proofs.hs}: the finite-case directed univalence checker
   \path{checkFiniteDirectedUnivalence}
   ...
   \path{noGoWalkingArrowFibre}
   ```

No compilation errors, missing package failures, undefined citations, unresolved references, or overfull boxes remained after the final `latexmk` pass.

VERDICT: NEEDS_FIX
2026-05-06T03:18:01.350010Z ERROR codex_core::session: failed to record rollout items: thread 019dfb48-a2e2-7282-9d8f-6e6fe1aebefa not found
tokens used
218,044
Reviewed `papers/latex/oq3-directed-univalence.tex` with `latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=/tmp/oq3-latex-review ...`.

Issues found:

1. Line 405: Stray period inside the displayed theorem map breaks the sentence.
   Current display ends `(A \to B).`, then line 407 says `is an equivalence.`
   Fix: remove the period from line 405:
   ```tex
   \funtohom_{\Spc} : \Hom_{\Spc}(A,B) \xrightarrow{\;\eqv\;} (A \to B)
   ```

2. Lines 1179-1184: Final LaTeX log reports:
   `Underfull \hbox (badness 1881) in paragraph at lines 1179--1184`.
   The long `\texttt{checkFinite...}` and `\texttt{noGoWalking...}` names inside an itemize paragraph are causing poor line breaking.
   Fix: put each long identifier on its own line or use `\path{...}` from `url`/`hyperref`, e.g.
   ```tex
   \item \texttt{Proofs.hs}: the finite-case directed univalence checker
   \path{checkFiniteDirectedUnivalence}
   ...
   \path{noGoWalkingArrowFibre}
   ```

No compilation errors, missing package failures, undefined citations, unresolved references, or overfull boxes remained after the final `latexmk` pass.

VERDICT: NEEDS_FIX
