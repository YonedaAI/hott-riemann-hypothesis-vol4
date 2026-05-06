---
reviewer: codex (OpenAI)
type: formatting
paper: oq3-directed-univalence
round: 1
date: 2026-05-06T03:08:32Z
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
session id: 019dfb42-33e8-7793-9306-d4e3e7f54439
--------
user
Review papers/latex/oq3-directed-univalence.tex (located at /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/oq3-directed-univalence.tex) for LaTeX formatting issues: compilation errors, missing packages, broken references, inconsistent styling, overfull/underfull boxes, spacing problems. List all issues with line numbers and concrete fixes. End your response with a VERDICT line --- exactly one of: VERDICT: PASS (no issues remain) or VERDICT: NEEDS_FIX (issues listed above must be fixed).
codex
I’ll review the target TeX source read-only, then check the surrounding build context so package/reference findings are grounded in how this repo compiles it.
exec
/usr/local/bin/zsh -lc 'rg -n "oq3-directed-univalence|directed-univalence|hott-riemann|latex" /Users/mlong/.codex/memories/MEMORY.md' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
exec
/usr/local/bin/zsh -lc "pwd && rg -n \"oq3-directed-univalence|directed-univalence|latexmk|pdflatex|xelatex|lualatex|\\\\documentclass|\\\\usepackage|\\\\input|\\\\include|\\\\bibliography|\\\\addbibresource\" /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4 -g '"'!**/.git/**'"'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 1 in 0ms:
 exited 2 in 0ms:
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
rg: regex parse error:
    (?:oq3-directed-univalence|directed-univalence|latexmk|pdflatex|xelatex|lualatex|\documentclass|\usepackage|\input|\include|\bibliography|\addbibresource)
                                                                                                      ^
error: invalid hexadecimal digit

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
    30	% Every-page hooks
    31	\usepackage{everypage}
    32	
    33	% References (load near the end)
    34	\usepackage{hyperref}
    35	\usepackage{cleveref}
    36	
    37	\emergencystretch=2em
    38	
    39	\lstset{
    40	  basicstyle=\ttfamily\footnotesize,
    41	  columns=fullflexible,
    42	  breaklines=true,
    43	  showstringspaces=false,
    44	  frame=single,
    45	  framerule=0.4pt,
    46	  rulecolor=\color{black!40},
    47	  xleftmargin=0pt,
    48	  xrightmargin=0pt
    49	}
    50	
    51	% Theorem environments
    52	\newtheorem{theorem}{Theorem}[section]
    53	\newtheorem{proposition}[theorem]{Proposition}
    54	\newtheorem{lemma}[theorem]{Lemma}
    55	\newtheorem{corollary}[theorem]{Corollary}
    56	\theoremstyle{definition}
    57	\newtheorem{definition}[theorem]{Definition}
    58	\newtheorem{example}[theorem]{Example}
    59	\newtheorem{construction}[theorem]{Construction}
    60	\theoremstyle{remark}
    61	\newtheorem{remark}[theorem]{Remark}
    62	\newtheorem{conjecture}[theorem]{Conjecture}
    63	\newtheorem{question}[theorem]{Question}
    64	\newtheorem{problem}[theorem]{Problem}
    65	\newtheorem{nogo}[theorem]{No-Go Theorem}
    66	
    67	% Macros
    68	\newcommand{\Type}{\mathsf{Type}}
    69	\newcommand{\U}{\mathcal{U}}
    70	\newcommand{\N}{\mathbb{N}}
    71	\newcommand{\Z}{\mathbb{Z}}
    72	\newcommand{\Q}{\mathbb{Q}}
    73	\newcommand{\R}{\mathbb{R}}
    74	\newcommand{\Cat}{\mathsf{Cat}}
    75	\newcommand{\Set}{\mathsf{Set}}
    76	\newcommand{\Spc}{\mathsf{Spc}}
    77	\newcommand{\Grpd}{\mathsf{Grpd}}
    78	\newcommand{\Hom}{\mathsf{Hom}}
    79	\newcommand{\Fun}{\mathsf{Fun}}
    80	\newcommand{\Functor}{\mathsf{Functor}}
    81	\newcommand{\Id}{\mathsf{Id}}
    82	\newcommand{\id}{\mathsf{id}}
    83	\newcommand{\refl}{\mathsf{refl}}
    84	\newcommand{\ua}{\mathsf{ua}}
    85	\newcommand{\dua}{\mathsf{dua}}
    86	\newcommand{\idtoeqv}{\mathsf{idtoeqv}}
    87	\newcommand{\funtohom}{\mathsf{funtohom}}
    88	\newcommand{\homtofun}{\mathsf{homtofun}}
    89	\newcommand{\eqv}{\simeq}
    90	\newcommand{\op}{\mathrm{op}}
    91	\newcommand{\isContr}{\mathsf{isContr}}
    92	\newcommand{\isProp}{\mathsf{isProp}}
    93	\newcommand{\isSet}{\mathsf{isSet}}
    94	\newcommand{\isSegal}{\mathsf{isSegal}}
    95	\newcommand{\isRezk}{\mathsf{isRezk}}
    96	\newcommand{\isDisc}{\mathsf{isDiscrete}}
    97	\newcommand{\disc}{\mathsf{disc}}
    98	\newcommand{\Disc}{\mathsf{Disc}}
    99	\newcommand{\Triv}{\mathsf{Triv}}
   100	\newcommand{\STT}{\ensuremath{\mathbf{STT}}\xspace}
   101	\newcommand{\TTT}{\ensuremath{\mathbf{TTT}}\xspace}
   102	\newcommand{\HoTT}{\ensuremath{\mathbf{HoTT}}\xspace}
   103	\newcommand{\rzk}{\ensuremath{\mathsf{rzk}}\xspace}
   104	\newcommand{\twoI}{\mathbf{2}}
   105	\newcommand{\inv}{^{-1}}
   106	\newcommand{\into}{\hookrightarrow}
   107	\newcommand{\seg}{\Lambda}
   108	\newcommand{\Seg}{\mathsf{Seg}}
   109	\newcommand{\Rezk}{\mathsf{Rezk}}
   110	\newcommand{\Cov}{\mathsf{Cov}}
   111	\newcommand{\CSS}{\mathsf{CSS}}
   112	
   113	% GrokRxiv sidebar
   114	\definecolor{grokgray}{RGB}{110,110,110}
   115	\AddEverypageHook{%
   116	  \ifnum\value{page}=1
   117	    \begin{tikzpicture}[remember picture, overlay]
   118	      \node[
   119	        rotate=90,
   120	        anchor=south,
   121	        font=\Large\sffamily\bfseries\color{grokgray},
   122	        inner sep=0pt
   123	      ] at ([xshift=38pt, yshift=0.52\paperheight]current page.south west)
   124	      {GrokRxiv:2026.05.oq3-directed-univalence\quad
   125	       [\,math.CT\,/\,math.LO\,]\quad
   126	       05 May 2026};
   127	    \end{tikzpicture}
   128	  \fi
   129	}
   130	
   131	\title{Directed Univalence for Non-Discrete Types: \\
   132	A No-Go Theorem and a Half-Reduction \\
   133	\large Volume IV, Open Question OQ3}
   134	\author{The YonedaAI Collaboration \\
   135	\textit{Magneton Foundational Studies, Volume IV} \\
   136	\textit{(manuscript slug: \texttt{oq3-directed-univalence})}}
   137	\date{5 May 2026}
   138	
   139	\begin{document}
   140	\maketitle
   141	
   142	\begin{abstract}
   143	The directed univalence theorem of Gratzer, Weinberger and Buchholtz~\cite{GWB2024}
   144	(GWB 2024, revised January 2026) shows that in the universe $\Spc$ of \emph{discrete}
   145	types of triangulated type theory (\TTT), the comparison map
   146	\(
   147	\funtohom_{\Spc} : \Hom_{\Spc}(A,B) \xrightarrow{\eqv} (A \to B)
   148	\)
   149	is an equivalence. Volume~III of the present programme proved directed univalence
   150	for \emph{finite} Segal types and recorded a no-go observation: the
   151	discrete-fibre completeness step (GWB Lemma~5.7) does not extend to a general
   152	Segal universe. Volume~III left two questions open: (1) does the lax-pullback
   153	reduction conjecture admit a proof in at least one direction, and (2) does the
   154	GWB technique fail in a precise enough sense to count as a no-go theorem rather
   155	than an observation?
   156	
   157	This paper resolves both. We prove a \emph{no-go theorem} (\cref{thm:nogo})
   158	showing that any extension of the GWB four-step argument to the Segal universe
   159	must invoke a fibrewise principle strictly stronger than discreteness. The proof
   160	is structural, not merely an artefact of a specific counterexample: we
   161	identify the precise type-theoretic hypothesis used by GWB
   162	Lemma~5.7 (closure of the universal coCartesian fibration's fibre under finite
   163	limits in the discrete sub-universe) and show it cannot be replaced by the
   164	Segal predicate alone. We further prove the \emph{forward direction} of the
   165	lax-pullback reduction conjecture as a theorem (\cref{thm:half-reduction}); we
   166	call this a \emph{half-reduction} because the original conjecture was a
   167	biconditional and we establish exactly one of the two implications:
   168	$\textbf{DU-Seg}$ implies that the universe of complete Segal spaces is closed
   169	under the relevant lax pullback in the Riehl--Verity $(\infty,1)$-cosmos. The
   170	reverse direction remains open and we give a precise account of the
   171	infrastructure that would be required to settle it.
   172	
   173	We also obtain a corollary in the direction of synthetic representation theory:
   174	under \textbf{DU-Seg}, the universe of smooth representations of a directed
   175	group object admits a directed structure-identity principle; the no-go theorem
   176	implies that this corollary cannot be derived inside \TTT alone but requires
   177	either Buchholtz--Gratzer cocompleteness (TYPES 2025) or an extension by a
   178	2-discreteness modality.
   179	
   180	We provide an \rzk{} formalisation of the finite-Segal partial result and the
   181	precise statement of the no-go theorem, a Lean~4 shadow with the half-reduction
   182	theorem and the conjectural reduction theorem as a stated target, and a
   183	Haskell simulator that mechanically witnesses the no-go on the parallel-pair
   184	fibre. The paper does \emph{not} resolve the principal problem (\textbf{DU-Seg});
   185	it sharpens what was a mere observation into a structural impossibility result
   186	and produces the first proven half of the lax-pullback reduction.
   187	\end{abstract}
   188	
   189	\tableofcontents
   190	
   191	\section{Introduction}\label{sec:intro}
   192	
   193	\subsection{The directed univalence problem and its status in 2026}
   194	
   195	Voevodsky's univalence axiom~\cite{HoTTBook} is symmetric: for any types $A, B :\U$
   196	in a univalent universe, $(A =_{\U} B) \eqv (A \eqv B)$, with both sides
   197	admitting inversion. Mathematics with intrinsically directed objects --- functors,
   198	intertwining operators, restriction maps in representation theory ---
   199	sits awkwardly inside symmetric \HoTT.
   200	
   201	Riehl--Shulman simplicial type theory (\STT)~\cite{RiehlShulman} introduces a
   202	directed identity type $\Hom_A(a,b)$ for elements within a Segal type. The
   203	\emph{directed univalence} question asks whether the analogous statement holds for
   204	the universe itself. Gratzer, Weinberger and Buchholtz~\cite{GWB2024} (henceforth
   205	GWB; the paper was posted in July 2024 with a substantial revision in January
   206	2026) settled the case where $A,B$ are restricted to the universe $\Spc$ of
   207	discrete types in their extension \TTT of \STT by modalities $(\flat, \sharp,
   208	\Disc, \op)$:
   209	\[
   210	\funtohom_{\Spc}\colon \Hom_{\Spc}(A,B) \xrightarrow{\eqv} (A \to B).
   211	\]
   212	Their construction in the same paper produced the first concrete examples of a
   213	directed structure-identity principle.
   214	
   215	The Volume~III paper~\cite{VolIII-OQ3} formulated the natural extension to
   216	Segal types (Problem~\ref{prob:seg-univ} below), proved it for finite Segal
   217	types, and recorded a \emph{no-go observation} pointing at GWB Lemma~5.7. That
   218	paper used the word `observation' deliberately: it exhibited a single
   219	counterexample type whose fibre over the universal coCartesian fibration
   220	visibly fails to be Segal, but the argument did not isolate a structural
   221	impossibility. The lax-pullback reduction conjecture was left as a hypothesis
   222	without a proof of either direction.
   223	
   224	\subsection{What this paper achieves}
   225	
   226	The contribution of this paper is twofold and is the actual response to
   227	Volume~IV's mandate to upgrade Volume~III's open questions into theorems.
   228	
   229	\paragraph{No-go theorem (\cref{thm:nogo}).}
   230	We prove that the GWB four-step argument cannot be lifted to the Segal universe
   231	without a strictly stronger hypothesis. Specifically: we prove that any candidate
   232	$\homtofun_{\Seg}$ inverse, constructed by the GWB pattern (local construction in
   233	the universal coCartesian fibration's fibres, then globalisation by glueing under
   234	the four \TTT modalities), forces the fibre to be discrete. The Volume~III
   235	counterexample is then witnessed as a \emph{type-theoretic} obstruction:
   236	discreteness of the fibre is incompatible with the Segal predicate in the
   237	fibre-rank one case. We make this precise as a structural no-go: \emph{any}
   238	proof of \textbf{DU-Seg} that uses the GWB four-step pattern derives False from
   239	the existence of the walking-arrow type as an inhabitant of $\Seg$.
   240	
   241	\paragraph{Half-reduction theorem (\cref{thm:half-reduction}).}
   242	We prove the forward direction of the lax-pullback reduction conjecture
   243	(\textbf{DU-Seg} $\Rightarrow$ closure of $\mathcal{K}_{\CSS}$ under the
   244	relevant lax pullback). The proof uses Buchholtz--Gratzer cocompleteness
   245	\cite{BuchholtzGratzer2025} which was not available to Volume~III. The reverse
   246	direction (closure $\Rightarrow$ \textbf{DU-Seg}) remains open; we describe in
   247	\cref{sec:reverse-direction} the precise infrastructure that would settle it,
   248	namely a synthetic Yoneda lemma that decodes lax fibres in $\mathcal{K}_{\CSS}$
   249	as Segal-type Hom-spaces, building on the Yoneda embedding work of Gratzer
   250	\emph{et al.}~\cite{Gratzer2025Yoneda}.
   251	
   252	\paragraph{Synthetic representation-theoretic corollary (\cref{cor:rep-theory}).}
   253	We deduce that under \textbf{DU-Seg}, the synthetic universe of smooth
   254	representations of a directed group object satisfies a \emph{directed}
   255	structure-identity principle: equivalence of representations is a directed
   256	path in the universe. The no-go theorem implies this corollary cannot be derived
   257	from GWB alone: it requires either Buchholtz--Gratzer cocompleteness or a
   258	2-discreteness modality not currently known to be definable.
   259	
   260	\paragraph{Formalisation status.}

exec
/usr/local/bin/zsh -lc "find papers -maxdepth 3 -type f \\( -name '*.tex' -o -name '*.sty' -o -name '*.bib' -o -name 'Makefile' -o -name 'latexmkrc' \\) | sort" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
papers/latex/infra-cauchy-reals.tex
papers/latex/infra-comparison-lemmas.tex
papers/latex/infra-mathlib-cache.tex
papers/latex/oq1-cubical-zeta.tex
papers/latex/oq3-directed-univalence.tex
papers/latex/oq5-langlands-topos.tex

codex
The first repo-wide search pattern had a bad TeX escape in the shell regex, so I’m rerunning that narrower. I have the first chunk of the paper and am continuing through the rest before calling anything an issue.
exec
/usr/local/bin/zsh -lc "rg -n -e 'oq3-directed-univalence' -e 'directed-univalence' -e 'latexmk' -e 'pdflatex' -e 'xelatex' -e 'lualatex' -e '\\\\documentclass' -e '\\\\usepackage' -e '\\\\input' -e '\\\\include' -e '\\\\bibliography' -e '\\\\addbibresource' . -g '"'!**/.git/**'"'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
./src/oq3-directed-univalence/Core.hs:11:-- the OQ3 directed-univalence paper.  The @Core@ module exposes:
./src/oq3-directed-univalence/Main.hs:7:-- Run as @cabal run oq3-directed-univalence@ or @runhaskell Main.hs@ from
./src/oq3-directed-univalence/oq3-directed-univalence.cabal:2:name:               oq3-directed-univalence
./src/oq3-directed-univalence/oq3-directed-univalence.cabal:10:executable oq3-directed-univalence
./reviews/oq3-directed-univalence-review.md:3:paper: oq3-directed-univalence
./reviews/infra-cauchy-reals-codex-review-round-2.md:36:     1	\documentclass[12pt]{article}
./reviews/infra-cauchy-reals-codex-review-round-2.md:39:     4	\usepackage{amsmath, amssymb, amsthm}
./reviews/infra-cauchy-reals-codex-review-round-2.md:42:     7	\usepackage{tikz-cd}
./reviews/infra-cauchy-reals-codex-review-round-2.md:43:     8	\usepackage{tikz}
./reviews/infra-cauchy-reals-codex-review-round-2.md:46:    11	\usepackage{hyperref}
./reviews/infra-cauchy-reals-codex-review-round-2.md:47:    12	\usepackage{cleveref}
./reviews/infra-cauchy-reals-codex-review-round-2.md:50:    15	\usepackage{graphicx}
./reviews/infra-cauchy-reals-codex-review-round-2.md:53:    18	\usepackage[margin=1in]{geometry}
./reviews/infra-cauchy-reals-codex-review-round-2.md:58:    23	\usepackage{everypage}
./reviews/infra-cauchy-reals-codex-review-round-2.md:59:    24	\usepackage{xcolor}
./reviews/infra-cauchy-reals-codex-review-round-2.md:62:    27	\usepackage{microtype}
./reviews/infra-cauchy-reals-codex-review-round-2.md:65:    30	\usepackage{listings}
./reviews/infra-cauchy-reals-codex-review-round-2.md:320:papers/latex/oq3-directed-univalence.tex
./reviews/infra-cauchy-reals-codex-review-round-2.md:713:oq3-directed-univalence.tex
./reviews/infra-cauchy-reals-codex-review-round-2.md:1219:  1072	based on the OQ3 directed-univalence outcome) requires $\Q_p$ as
./reviews/infra-cauchy-reals-codex-review-round-2.md:1684:/usr/local/bin/zsh -lc 'pdflatex -interaction=nonstopmode -halt-on-error infra-cauchy-reals.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex
./reviews/infra-cauchy-reals-codex-review-round-2.md:1991:/usr/local/bin/zsh -lc 'pdflatex -interaction=nonstopmode -halt-on-error infra-cauchy-reals.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex
./reviews/infra-cauchy-reals-codex-review-round-2.md:2664:Two `pdflatex -halt-on-error` runs completed successfully: no compilation errors, missing packages, undefined refs/citations, or underfull boxes remained. Remaining issues:
./reviews/infra-cauchy-reals-codex-review-round-2.md:2691:Two `pdflatex -halt-on-error` runs completed successfully: no compilation errors, missing packages, undefined refs/citations, or underfull boxes remained. Remaining issues:
./reviews/oq3-directed-univalence-review-round-1.md:3:paper: oq3-directed-univalence
./reviews/infra-cauchy-reals-codex-review-round-1.md:28:     1	\documentclass[12pt]{article}
./reviews/infra-cauchy-reals-codex-review-round-1.md:31:     4	\usepackage{amsmath, amssymb, amsthm}
./reviews/infra-cauchy-reals-codex-review-round-1.md:34:     7	\usepackage{tikz-cd}
./reviews/infra-cauchy-reals-codex-review-round-1.md:35:     8	\usepackage{tikz}
./reviews/infra-cauchy-reals-codex-review-round-1.md:38:    11	\usepackage{hyperref}
./reviews/infra-cauchy-reals-codex-review-round-1.md:39:    12	\usepackage{cleveref}
./reviews/infra-cauchy-reals-codex-review-round-1.md:42:    15	\usepackage{graphicx}
./reviews/infra-cauchy-reals-codex-review-round-1.md:45:    18	\usepackage[margin=1in]{geometry}
./reviews/infra-cauchy-reals-codex-review-round-1.md:48:    21	\usepackage{everypage}
./reviews/infra-cauchy-reals-codex-review-round-1.md:49:    22	\usepackage{xcolor}
./reviews/infra-cauchy-reals-codex-review-round-1.md:52:    25	\usepackage{listings}
./reviews/infra-cauchy-reals-codex-review-round-1.md:302:/usr/local/bin/zsh -lc "pwd && rg --files -g 'infra-cauchy-reals.tex' -g '*.tex' -g 'latexmkrc' -g 'Makefile' -g '*.sty' -g '*.cls'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
./reviews/infra-cauchy-reals-codex-review-round-1.md:310:papers/latex/oq3-directed-univalence.tex
./reviews/infra-cauchy-reals-codex-review-round-1.md:961:   901	based on the OQ3 directed-univalence outcome) requires $\Q_p$ as
./reviews/infra-cauchy-reals-codex-review-round-1.md:1103:/usr/local/bin/zsh -lc "find . -maxdepth 3 \\( -name 'latexmkrc' -o -name 'Makefile' -o -name '*.bib' -o -name '*.sty' -o -name '*.cls' \\) -print" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
./reviews/infra-cauchy-reals-codex-review-round-1.md:1282:/usr/local/bin/zsh -lc 'kpsewhich everypage.sty; kpsewhich cleveref.sty; kpsewhich tikz-cd.sty; which latexmk; which pdflatex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
./reviews/infra-cauchy-reals-codex-review-round-1.md:1286:/Library/TeX/texbin/latexmk
./reviews/infra-cauchy-reals-codex-review-round-1.md:1287:/Library/TeX/texbin/pdflatex
./reviews/infra-cauchy-reals-codex-review-round-1.md:1292:/usr/local/bin/zsh -lc 'rm -rf /tmp/infra-cauchy-reals-latex && mkdir -p /tmp/infra-cauchy-reals-latex && latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=/tmp/infra-cauchy-reals-latex papers/latex/infra-cauchy-reals.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
./reviews/infra-cauchy-reals-codex-review-round-1.md:1298:Latexmk: applying rule 'pdflatex'...
./reviews/infra-cauchy-reals-codex-review-round-1.md:1299:Rule 'pdflatex':  Reasons for rerun
./reviews/infra-cauchy-reals-codex-review-round-1.md:1301:  Rerun of 'pdflatex' forced or previously required:
./reviews/infra-cauchy-reals-codex-review-round-1.md:1305:Run number 1 of rule 'pdflatex'
./reviews/infra-cauchy-reals-codex-review-round-1.md:1308:Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/infra-cauchy-reals-latex"  "papers/latex/infra-cauchy-reals.tex"'
./reviews/infra-cauchy-reals-codex-review-round-1.md:1310:This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
./reviews/infra-cauchy-reals-codex-review-round-1.md:1525:  pdflatex: Command for 'pdflatex' gave return code 1
./reviews/infra-cauchy-reals-codex-review-round-1.md:1528:Latexmk: Sometimes, the -f option can be used to get latexmk
./reviews/infra-cauchy-reals-codex-review-round-1.md:1531:  error, and then rerun latexmk.
./reviews/infra-cauchy-reals-codex-review-round-1.md:1533:  latexmk after you've corrected the files.
./reviews/infra-cauchy-reals-codex-review-round-1.md:1536:/usr/local/bin/zsh -lc "rm -rf /tmp/infra-cauchy-reals-review && mkdir -p /tmp/infra-cauchy-reals-review && cp papers/latex/infra-cauchy-reals.tex /tmp/infra-cauchy-reals-review/infra-cauchy-reals.tex && perl -0pi -e 's/\\\\newcommand\\{\\\\lim\\}/\\\\renewcommand\\{\\\\lim\\}/' /tmp/infra-cauchy-reals-review/infra-cauchy-reals.tex && latexmk -pdf -interaction=nonstopmode -file-line-error -outdir=/tmp/infra-cauchy-reals-review /tmp/infra-cauchy-reals-review/infra-cauchy-reals.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
./reviews/infra-cauchy-reals-codex-review-round-1.md:1538:This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
./reviews/infra-cauchy-reals-codex-review-round-1.md:2036:Latexmk: applying rule 'pdflatex'...
./reviews/infra-cauchy-reals-codex-review-round-1.md:2037:Rule 'pdflatex':  Reasons for rerun
./reviews/infra-cauchy-reals-codex-review-round-1.md:2044:Run number 2 of rule 'pdflatex'
./reviews/infra-cauchy-reals-codex-review-round-1.md:2047:Running 'pdflatex  -interaction=nonstopmode -file-line-error -recorder -output-directory="/private/tmp/infra-cauchy-reals-review"  "/tmp/infra-cauchy-reals-review/infra-cauchy-reals.tex"'
./reviews/infra-cauchy-reals-codex-review-round-1.md:2049:This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
./reviews/infra-cauchy-reals-codex-review-round-1.md:2408:Latexmk: applying rule 'pdflatex'...
./reviews/infra-cauchy-reals-codex-review-round-1.md:2409:Rule 'pdflatex':  Reasons for rerun
./reviews/infra-cauchy-reals-codex-review-round-1.md:2415:Run number 3 of rule 'pdflatex'
./reviews/infra-cauchy-reals-codex-review-round-1.md:2418:Running 'pdflatex  -interaction=nonstopmode -file-line-error -recorder -output-directory="/private/tmp/infra-cauchy-reals-review"  "/tmp/infra-cauchy-reals-review/infra-cauchy-reals.tex"'
./reviews/infra-cauchy-reals-codex-review-round-1.md:2420:This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
./reviews/infra-cauchy-reals-codex-review-round-1.md:3200:Reviewed with `latexmk`. The source currently fails before producing a PDF.
./reviews/infra-cauchy-reals-codex-review-round-1.md:3208:   Fix: remove `\usepackage{everypage}` and replace `\AddEverypageHook{...}` with the LaTeX kernel hook, e.g. `\AddToHook{shipout/foreground}{...}` with the same page-1 guard.
./reviews/infra-cauchy-reals-codex-review-round-1.md:3216:5. Overfull boxes remain after bypassing the compile blocker. Fix long code/module/URL runs with `\path{...}` or `\url{...}`, and consider `\usepackage{microtype}` plus targeted rewrites. Affected ranges:
./reviews/infra-cauchy-reals-codex-review-round-1.md:3228:Reviewed with `latexmk`. The source currently fails before producing a PDF.
./reviews/infra-cauchy-reals-codex-review-round-1.md:3236:   Fix: remove `\usepackage{everypage}` and replace `\AddEverypageHook{...}` with the LaTeX kernel hook, e.g. `\AddToHook{shipout/foreground}{...}` with the same page-1 guard.
./reviews/infra-cauchy-reals-codex-review-round-1.md:3244:5. Overfull boxes remain after bypassing the compile blocker. Fix long code/module/URL runs with `\path{...}` or `\url{...}`, and consider `\usepackage{microtype}` plus targeted rewrites. Affected ranges:
./papers/latex/infra-mathlib-cache.tex:1:\documentclass[12pt]{article}
./papers/latex/infra-mathlib-cache.tex:4:\usepackage{amsmath, amssymb, amsthm}
./papers/latex/infra-mathlib-cache.tex:7:\usepackage{tikz-cd}
./papers/latex/infra-mathlib-cache.tex:8:\usepackage{tikz}
./papers/latex/infra-mathlib-cache.tex:11:\usepackage{hyperref}
./papers/latex/infra-mathlib-cache.tex:12:\usepackage{cleveref}
./papers/latex/infra-mathlib-cache.tex:15:\usepackage{graphicx}
./papers/latex/infra-mathlib-cache.tex:18:\usepackage{listings}
./papers/latex/infra-mathlib-cache.tex:19:\usepackage{xcolor}
./papers/latex/infra-mathlib-cache.tex:22:\usepackage[margin=1in]{geometry}
./papers/latex/infra-mathlib-cache.tex:25:\usepackage{everypage}
./papers/latex/infra-mathlib-cache.tex:733:\texttt{oq3-directed-univalence} produces an rzk formalisation as
./reviews/oq3-directed-univalence-review-round-2.md:3:paper: oq3-directed-univalence
./reviews/oq3-directed-univalence-review-round-2.md:271:2.  **Bibliographic Inconsistency (Sec 1.3 & Bibliography):** The introduction (Sec 1.3) explains that a previous open question was renumbered from `oq4...` to `OQ3`. However, the bibliography entry `\bibitem{VolIII-OQ3}` still uses the old slug `oq4-directed-univalence-non-discrete` in its GrokRxiv identifier.
./reviews/oq3-directed-univalence-codex-review-round-1.md:4:paper: oq3-directed-univalence
./reviews/oq3-directed-univalence-codex-review-round-1.md:22:Review papers/latex/oq3-directed-univalence.tex (located at /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/oq3-directed-univalence.tex) for LaTeX formatting issues: compilation errors, missing packages, broken references, inconsistent styling, overfull/underfull boxes, spacing problems. List all issues with line numbers and concrete fixes. End your response with a VERDICT line --- exactly one of: VERDICT: PASS (no issues remain) or VERDICT: NEEDS_FIX (issues listed above must be fixed).
./reviews/oq3-directed-univalence-codex-review-round-1.md:26:/usr/local/bin/zsh -lc 'rg -n "oq3-directed-univalence|directed-univalence|hott-riemann|latex" /Users/mlong/.codex/memories/MEMORY.md' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
./reviews/oq3-directed-univalence-codex-review-round-1.md:28:/usr/local/bin/zsh -lc "pwd && rg -n \"oq3-directed-univalence|directed-univalence|latexmk|pdflatex|xelatex|lualatex|\\\\documentclass|\\\\usepackage|\\\\input|\\\\include|\\\\bibliography|\\\\addbibresource\" /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4 -g '"'!**/.git/**'"'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
./reviews/oq3-directed-univalence-codex-review-round-1.md:33:    (?:oq3-directed-univalence|directed-univalence|latexmk|pdflatex|xelatex|lualatex|\documentclass|\usepackage|\input|\include|\bibliography|\addbibresource)
./reviews/oq3-directed-univalence-codex-review-round-1.md:38:/usr/local/bin/zsh -lc "nl -ba papers/latex/oq3-directed-univalence.tex | sed -n '1,260p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
./reviews/oq3-directed-univalence-codex-review-round-1.md:40:     1	\documentclass[12pt]{article}
./reviews/oq3-directed-univalence-codex-review-round-1.md:43:     4	\usepackage{amsmath, amssymb, amsthm}
./reviews/oq3-directed-univalence-codex-review-round-1.md:46:     7	\usepackage[margin=1in]{geometry}
./reviews/oq3-directed-univalence-codex-review-round-1.md:49:    10	\usepackage{graphicx}
./reviews/oq3-directed-univalence-codex-review-round-1.md:50:    11	\usepackage{xcolor}
./reviews/oq3-directed-univalence-codex-review-round-1.md:53:    14	\usepackage{tikz-cd}
./reviews/oq3-directed-univalence-codex-review-round-1.md:54:    15	\usepackage{tikz}
./reviews/oq3-directed-univalence-codex-review-round-1.md:58:    19	\usepackage{booktabs}
./reviews/oq3-directed-univalence-codex-review-round-1.md:61:    22	\usepackage{listings}
./reviews/oq3-directed-univalence-codex-review-round-1.md:64:    25	\usepackage[final]{microtype}
./reviews/oq3-directed-univalence-codex-review-round-1.md:67:    28	\usepackage{xspace}
./reviews/oq3-directed-univalence-codex-review-round-1.md:70:    31	\usepackage{everypage}
./reviews/oq3-directed-univalence-codex-review-round-1.md:73:    34	\usepackage{hyperref}
./reviews/oq3-directed-univalence-codex-review-round-1.md:74:    35	\usepackage{cleveref}
./reviews/oq3-directed-univalence-codex-review-round-1.md:163:   124	      {GrokRxiv:2026.05.oq3-directed-univalence\quad
./reviews/oq3-directed-univalence-codex-review-round-1.md:175:   136	\textit{(manuscript slug: \texttt{oq3-directed-univalence})}}
./reviews/oq3-directed-univalence-codex-review-round-1.md:302:/usr/local/bin/zsh -lc "find papers -maxdepth 3 -type f \\( -name '*.tex' -o -name '*.sty' -o -name '*.bib' -o -name 'Makefile' -o -name 'latexmkrc' \\) | sort" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
./reviews/oq3-directed-univalence-codex-review-round-1.md:308:papers/latex/oq3-directed-univalence.tex
./papers/latex/infra-comparison-lemmas.tex:1:\documentclass[12pt]{article}
./papers/latex/infra-comparison-lemmas.tex:4:\usepackage{amsmath, amssymb, amsthm}
./papers/latex/infra-comparison-lemmas.tex:7:\usepackage{tikz-cd}
./papers/latex/infra-comparison-lemmas.tex:8:\usepackage{tikz}
./papers/latex/infra-comparison-lemmas.tex:11:\usepackage{hyperref}
./papers/latex/infra-comparison-lemmas.tex:12:\usepackage{cleveref}
./papers/latex/infra-comparison-lemmas.tex:15:\usepackage{graphicx}
./papers/latex/infra-comparison-lemmas.tex:18:\usepackage[margin=1in]{geometry}
./papers/latex/infra-comparison-lemmas.tex:21:\usepackage{everypage}
./papers/latex/infra-comparison-lemmas.tex:22:\usepackage{xcolor}
./papers/latex/infra-comparison-lemmas.tex:25:\usepackage{enumitem}
./papers/latex/infra-comparison-lemmas.tex:28:\usepackage{listings}
./papers/latex/oq3-directed-univalence.tex:1:\documentclass[12pt]{article}
./papers/latex/oq3-directed-univalence.tex:4:\usepackage{amsmath, amssymb, amsthm}
./papers/latex/oq3-directed-univalence.tex:7:\usepackage[margin=1in]{geometry}
./papers/latex/oq3-directed-univalence.tex:10:\usepackage{graphicx}
./papers/latex/oq3-directed-univalence.tex:11:\usepackage{xcolor}
./papers/latex/oq3-directed-univalence.tex:14:\usepackage{tikz-cd}
./papers/latex/oq3-directed-univalence.tex:15:\usepackage{tikz}
./papers/latex/oq3-directed-univalence.tex:19:\usepackage{booktabs}
./papers/latex/oq3-directed-univalence.tex:22:\usepackage{listings}
./papers/latex/oq3-directed-univalence.tex:25:\usepackage[final]{microtype}
./papers/latex/oq3-directed-univalence.tex:28:\usepackage{xspace}
./papers/latex/oq3-directed-univalence.tex:31:\usepackage{everypage}
./papers/latex/oq3-directed-univalence.tex:34:\usepackage{hyperref}
./papers/latex/oq3-directed-univalence.tex:35:\usepackage{cleveref}
./papers/latex/oq3-directed-univalence.tex:124:      {GrokRxiv:2026.05.oq3-directed-univalence\quad
./papers/latex/oq3-directed-univalence.tex:136:\textit{(manuscript slug: \texttt{oq3-directed-univalence})}}
./papers/latex/oq3-directed-univalence.tex:261:We provide an \rzk{} formalisation in \texttt{rzk/oq3-directed-univalence/}
./papers/latex/oq3-directed-univalence.tex:268:\texttt{src/oq3-directed-univalence/} that mechanises the
./papers/latex/oq3-directed-univalence.tex:272:labelled this open question \texttt{oq4-directed-univalence-non-discrete}
./papers/latex/oq3-directed-univalence.tex:274:Volume~II/III mission text. Volume~IV uses \texttt{oq3-directed-univalence}
./papers/latex/oq3-directed-univalence.tex:280:(the cubical $\zeta$ programme) consume directed-univalence content as a
./papers/latex/oq3-directed-univalence.tex:294:\Cref{sec:formulations} states the four candidate directed-univalence
./papers/latex/oq3-directed-univalence.tex:1116:The directory \texttt{rzk/oq3-directed-univalence/} contains literate \rzk{}
./papers/latex/oq3-directed-univalence.tex:1130:type-level statement. The finite-Segal directed-univalence theorem
./papers/latex/oq3-directed-univalence.tex:1156:The directory \texttt{src/oq3-directed-univalence/} contains:
./papers/latex/oq3-directed-univalence.tex:1186:Volume~III (paper slug \texttt{oq4-directed-univalence-non-discrete}) provided:
./papers/latex/oq3-directed-univalence.tex:1389:GrokRxiv:2026.05.directed-univalence (Volume~II Part~V).
./papers/latex/oq3-directed-univalence.tex:1401:\texttt{oq4-directed-univalence-non-discrete} in Volume~III's directory
./papers/latex/oq3-directed-univalence.tex:1404:GrokRxiv:2026.05.oq4-directed-univalence-non-discrete.
./reviews/infra-mathlib-cache-codex-review-round-1.md:31:     1	\documentclass[12pt]{article}
./reviews/infra-mathlib-cache-codex-review-round-1.md:34:     4	\usepackage{amsmath, amssymb, amsthm}
./reviews/infra-mathlib-cache-codex-review-round-1.md:37:     7	\usepackage{tikz-cd}
./reviews/infra-mathlib-cache-codex-review-round-1.md:38:     8	\usepackage{tikz}
./reviews/infra-mathlib-cache-codex-review-round-1.md:41:    11	\usepackage{hyperref}
./reviews/infra-mathlib-cache-codex-review-round-1.md:42:    12	\usepackage{cleveref}
./reviews/infra-mathlib-cache-codex-review-round-1.md:45:    15	\usepackage{graphicx}
./reviews/infra-mathlib-cache-codex-review-round-1.md:48:    18	\usepackage{listings}
./reviews/infra-mathlib-cache-codex-review-round-1.md:49:    19	\usepackage{xcolor}
./reviews/infra-mathlib-cache-codex-review-round-1.md:52:    22	\usepackage[margin=1in]{geometry}
./reviews/infra-mathlib-cache-codex-review-round-1.md:55:    25	\usepackage{everypage}
./reviews/infra-mathlib-cache-codex-review-round-1.md:312:src/oq3-directed-univalence/Core.hs
./reviews/infra-mathlib-cache-codex-review-round-1.md:313:src/oq3-directed-univalence/Properties.hs
./reviews/infra-mathlib-cache-codex-review-round-1.md:314:src/oq3-directed-univalence/Main.hs
./reviews/infra-mathlib-cache-codex-review-round-1.md:315:src/oq3-directed-univalence/oq3-directed-univalence.cabal
./reviews/infra-mathlib-cache-codex-review-round-1.md:316:src/oq3-directed-univalence/Proofs.hs
./reviews/infra-mathlib-cache-codex-review-round-1.md:322:reviews/oq3-directed-univalence-review.md
./reviews/infra-mathlib-cache-codex-review-round-1.md:328:reviews/oq3-directed-univalence-review-round-2.md
./reviews/infra-mathlib-cache-codex-review-round-1.md:331:reviews/oq3-directed-univalence-review-round-3.md
./reviews/infra-mathlib-cache-codex-review-round-1.md:339:reviews/oq3-directed-univalence-review-round-1.md
./reviews/infra-mathlib-cache-codex-review-round-1.md:342:reviews/oq3-directed-univalence-codex-review-round-1.md
./reviews/infra-mathlib-cache-codex-review-round-1.md:354:papers/latex/oq3-directed-univalence.tex
./reviews/infra-mathlib-cache-codex-review-round-1.md:756:-rw-r--r--   1 mlong  staff   63857 May  5 21:08 oq3-directed-univalence.tex
./reviews/infra-mathlib-cache-codex-review-round-1.md:767:./papers/latex/oq3-directed-univalence.tex:113:% GrokRxiv sidebar
./reviews/infra-mathlib-cache-codex-review-round-1.md:768:./papers/latex/oq3-directed-univalence.tex:114:\definecolor{grokgray}{RGB}{110,110,110}
./reviews/infra-mathlib-cache-codex-review-round-1.md:769:./papers/latex/oq3-directed-univalence.tex:121:        font=\Large\sffamily\bfseries\color{grokgray},
./reviews/infra-mathlib-cache-codex-review-round-1.md:770:./papers/latex/oq3-directed-univalence.tex:124:      {GrokRxiv:2026.05.oq3-directed-univalence\quad
./reviews/infra-mathlib-cache-codex-review-round-1.md:771:./papers/latex/oq3-directed-univalence.tex:1294:\begin{thebibliography}{99}
./reviews/infra-mathlib-cache-codex-review-round-1.md:772:./papers/latex/oq3-directed-univalence.tex:1296:\bibitem{HoTTBook}
./reviews/infra-mathlib-cache-codex-review-round-1.md:773:./papers/latex/oq3-directed-univalence.tex:1302:\bibitem{Voevodsky}
./reviews/infra-mathlib-cache-codex-review-round-1.md:774:./papers/latex/oq3-directed-univalence.tex:1307:\bibitem{RiehlShulman}
./reviews/infra-mathlib-cache-codex-review-round-1.md:775:./papers/latex/oq3-directed-univalence.tex:1312:\bibitem{GWB2024}
./reviews/infra-mathlib-cache-codex-review-round-1.md:776:./papers/latex/oq3-directed-univalence.tex:1317:\bibitem{Gratzer2025Yoneda}
./reviews/infra-mathlib-cache-codex-review-round-1.md:777:./papers/latex/oq3-directed-univalence.tex:1322:\bibitem{BuchholtzGratzer2025}
./reviews/infra-mathlib-cache-codex-review-round-1.md:778:./papers/latex/oq3-directed-univalence.tex:1328:\bibitem{InftyInfty2026}
./reviews/infra-mathlib-cache-codex-review-round-1.md:779:./papers/latex/oq3-directed-univalence.tex:1333:\bibitem{AltenkirchNeumann2024}
./reviews/infra-mathlib-cache-codex-review-round-1.md:780:./papers/latex/oq3-directed-univalence.tex:1338:\bibitem{CisinskiNguyen2022}
./reviews/infra-mathlib-cache-codex-review-round-1.md:781:./papers/latex/oq3-directed-univalence.tex:1343:\bibitem{RiehlVerity}
./reviews/infra-mathlib-cache-codex-review-round-1.md:782:./papers/latex/oq3-directed-univalence.tex:1348:\bibitem{HTT}
./reviews/infra-mathlib-cache-codex-review-round-1.md:783:./papers/latex/oq3-directed-univalence.tex:1353:\bibitem{Bergner}
./reviews/infra-mathlib-cache-codex-review-round-1.md:784:./papers/latex/oq3-directed-univalence.tex:1358:\bibitem{Shulman2019}
./reviews/infra-mathlib-cache-codex-review-round-1.md:785:./papers/latex/oq3-directed-univalence.tex:1363:\bibitem{Rasekh2018}
./reviews/infra-mathlib-cache-codex-review-round-1.md:786:./papers/latex/oq3-directed-univalence.tex:1368:\bibitem{Kudasov2024}
./reviews/infra-mathlib-cache-codex-review-round-1.md:787:./papers/latex/oq3-directed-univalence.tex:1373:\bibitem{rzk}
./reviews/infra-mathlib-cache-codex-review-round-1.md:788:./papers/latex/oq3-directed-univalence.tex:1379:\bibitem{Buchholtz2025Universes}
./reviews/infra-mathlib-cache-codex-review-round-1.md:789:./papers/latex/oq3-directed-univalence.tex:1386:\bibitem{VolII-Directed}
./reviews/infra-mathlib-cache-codex-review-round-1.md:790:./papers/latex/oq3-directed-univalence.tex:1389:GrokRxiv:2026.05.directed-univalence (Volume~II Part~V).
./reviews/infra-mathlib-cache-codex-review-round-1.md:791:./papers/latex/oq3-directed-univalence.tex:1391:\bibitem{VolII-Langlands}
./reviews/infra-mathlib-cache-codex-review-round-1.md:792:./papers/latex/oq3-directed-univalence.tex:1394:GrokRxiv:2026.05.langlands-analytic-number-theory (Volume~II Part~VI).
./reviews/infra-mathlib-cache-codex-review-round-1.md:793:./papers/latex/oq3-directed-univalence.tex:1396:\bibitem{VolIII-OQ3}
./reviews/infra-mathlib-cache-codex-review-round-1.md:794:./papers/latex/oq3-directed-univalence.tex:1404:GrokRxiv:2026.05.oq4-directed-univalence-non-discrete.
./reviews/infra-mathlib-cache-codex-review-round-1.md:795:./papers/latex/oq3-directed-univalence.tex:1406:\bibitem{VolIII-OQ5}
./reviews/infra-mathlib-cache-codex-review-round-1.md:796:./papers/latex/oq3-directed-univalence.tex:1410:GrokRxiv:2026.05.oq5-infinity-topos-analytic-langlands (Volume~III).
./reviews/infra-mathlib-cache-codex-review-round-1.md:797:./papers/latex/oq3-directed-univalence.tex:1412:\bibitem{ClausenScholze2019}
./reviews/infra-mathlib-cache-codex-review-round-1.md:798:./papers/latex/oq3-directed-univalence.tex:1417:\bibitem{LightCondensed2025}
./reviews/infra-mathlib-cache-codex-review-round-1.md:799:./papers/latex/oq3-directed-univalence.tex:1421:\bibitem{Booij2020}
./reviews/infra-mathlib-cache-codex-review-round-1.md:800:./papers/latex/oq3-directed-univalence.tex:1426:\bibitem{Mortberg2024}
./reviews/infra-mathlib-cache-codex-review-round-1.md:801:./papers/latex/oq3-directed-univalence.tex:1431:\end{thebibliography}
./reviews/infra-mathlib-cache-codex-review-round-1.md:837:./reviews/oq3-directed-univalence-review.md:41:*   **Citation (Framework, line 311):** The universal coCartesian fibration `\widetilde{\Seg}` is a central object in the no-go proof. While standard in the field, a direct citation to a canonical source like Cisinski & Nguyen [19] at its first mention would be appropriate, rather than waiting for the bibliography.
./reviews/infra-mathlib-cache-codex-review-round-1.md:838:./reviews/oq3-directed-univalence-review.md:45:*   **LaTeX Quality (line 68, etc.):** The "GrokRxiv" identifier scheme and the author "The YonedaAI Collaboration" are unusual but are used consistently as part of an internal series. This is stylistically acceptable, though unconventional for standard academic journals. No change is required, but it is noted.
./reviews/infra-mathlib-cache-codex-review-round-1.md:958:./reviews/oq3-directed-univalence-review-round-2.md:271:2.  **Bibliographic Inconsistency (Sec 1.3 & Bibliography):** The introduction (Sec 1.3) explains that a previous open question was renumbered from `oq4...` to `OQ3`. However, the bibliography entry `\bibitem{VolIII-OQ3}` still uses the old slug `oq4-directed-univalence-non-discrete` in its GrokRxiv identifier.
./reviews/infra-mathlib-cache-codex-review-round-1.md:959:./reviews/oq3-directed-univalence-review-round-2.md:272:    *   **Recommendation:** For consistency, update the bibliography entry to reflect the renumbering mentioned in the text, or add a note to the entry itself.
./reviews/infra-mathlib-cache-codex-review-round-1.md:960:./reviews/oq3-directed-univalence-review-round-2.md:278:    *   The "GrokRxiv" sidebar, while stylistically interesting, is non-standard for a traditional academic journal. If the paper is intended for such a venue, this should be removed. For an arXiv-style preprint, it is acceptable.
./reviews/infra-mathlib-cache-codex-review-round-1.md:968:./reviews/oq3-directed-univalence-review-round-1.md:292:The paper is exceptionally well-written and structured. The narrative is clear, and the separation of established theorems, new results, and open problems is exemplary. The use of a stratification table (`tab:stratification`) is a welcome aid to the reader. The LaTeX quality is high, with consistent use of macros, `cleveref`, and well-formatted diagrams and tables. The bibliography correctly mixes real and programme-internal citations, which is appropriate for the context. The custom sidebar is a nice stylistic touch. The paper successfully elevates the "no-go observation" and "lax-pullback conjecture" from the previous "Volume III" into a rigorous theorem and a proven half-theorem, respectively, marking a clear and valuable contribution.
./reviews/infra-mathlib-cache-codex-review-round-1.md:969:./reviews/oq3-directed-univalence-review-round-3.md:41:*   **Citation (Framework, line 311):** The universal coCartesian fibration `\widetilde{\Seg}` is a central object in the no-go proof. While standard in the field, a direct citation to a canonical source like Cisinski & Nguyen [19] at its first mention would be appropriate, rather than waiting for the bibliography.
./reviews/infra-mathlib-cache-codex-review-round-1.md:970:./reviews/oq3-directed-univalence-review-round-3.md:45:*   **LaTeX Quality (line 68, etc.):** The "GrokRxiv" identifier scheme and the author "The YonedaAI Collaboration" are unusual but are used consistently as part of an internal series. This is stylistically acceptable, though unconventional for standard academic journals. No change is required, but it is noted.
./reviews/infra-mathlib-cache-codex-review-round-1.md:998:./reviews/oq3-directed-univalence-codex-review-round-1.md:28:/usr/local/bin/zsh -lc "pwd && rg -n \"oq3-directed-univalence|directed-univalence|latexmk|pdflatex|xelatex|lualatex|\\\\documentclass|\\\\usepackage|\\\\input|\\\\include|\\\\bibliography|\\\\addbibresource\" /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4 -g '"'!**/.git/**'"'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
./reviews/infra-mathlib-cache-codex-review-round-1.md:999:./reviews/oq3-directed-univalence-codex-review-round-1.md:33:    (?:oq3-directed-univalence|directed-univalence|latexmk|pdflatex|xelatex|lualatex|\documentclass|\usepackage|\input|\include|\bibliography|\addbibresource)
./reviews/infra-mathlib-cache-codex-review-round-1.md:1000:./reviews/oq3-directed-univalence-codex-review-round-1.md:152:   113	% GrokRxiv sidebar
./reviews/infra-mathlib-cache-codex-review-round-1.md:1001:./reviews/oq3-directed-univalence-codex-review-round-1.md:153:   114	\definecolor{grokgray}{RGB}{110,110,110}
./reviews/infra-mathlib-cache-codex-review-round-1.md:1002:./reviews/oq3-directed-univalence-codex-review-round-1.md:160:   121	        font=\Large\sffamily\bfseries\color{grokgray},
./reviews/infra-mathlib-cache-codex-review-round-1.md:1003:./reviews/oq3-directed-univalence-codex-review-round-1.md:163:   124	      {GrokRxiv:2026.05.oq3-directed-univalence\quad
./reviews/infra-mathlib-cache-codex-review-round-1.md:1004:./reviews/oq3-directed-univalence-codex-review-round-1.md:306:papers/latex/infra-mathlib-cache.tex
./papers/latex/oq1-cubical-zeta.tex:1:\documentclass[12pt]{article}
./papers/latex/oq1-cubical-zeta.tex:9:\usepackage{amsmath,amssymb,amsthm}
./papers/latex/oq1-cubical-zeta.tex:10:\usepackage{tikz-cd}
./papers/latex/oq1-cubical-zeta.tex:11:\usepackage{tikz}
./papers/latex/oq1-cubical-zeta.tex:12:\usepackage{hyperref}
./papers/latex/oq1-cubical-zeta.tex:13:\usepackage{cleveref}
./papers/latex/oq1-cubical-zeta.tex:14:\usepackage{graphicx}
./papers/latex/oq1-cubical-zeta.tex:15:\usepackage[margin=1in]{geometry}
./papers/latex/oq1-cubical-zeta.tex:16:\usepackage{everypage}
./papers/latex/oq1-cubical-zeta.tex:17:\usepackage{xcolor}
./papers/latex/oq1-cubical-zeta.tex:18:\usepackage{enumitem}
./papers/latex/oq1-cubical-zeta.tex:19:\usepackage{listings}
./papers/latex/oq1-cubical-zeta.tex:20:\usepackage{mathtools}
./reviews/infra-comparison-lemmas-codex-review-round-1.md:26:/usr/local/bin/zsh -lc "pwd && rg --files | rg '("'^papers/latex/infra-comparison-lemmas'"\\.tex"'$|(''^|/)Makefile$|latexmkrc|'"\\.sty"'$|'"\\.cls"'$|'"\\.bib"'$|main'"\\.tex|root\\.tex|preamble|macros)'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
./reviews/infra-comparison-lemmas-codex-review-round-1.md:34:     1	\documentclass[12pt]{article}
./reviews/infra-comparison-lemmas-codex-review-round-1.md:37:     4	\usepackage{amsmath, amssymb, amsthm}
./reviews/infra-comparison-lemmas-codex-review-round-1.md:40:     7	\usepackage{tikz-cd}
./reviews/infra-comparison-lemmas-codex-review-round-1.md:41:     8	\usepackage{tikz}
./reviews/infra-comparison-lemmas-codex-review-round-1.md:44:    11	\usepackage{hyperref}
./reviews/infra-comparison-lemmas-codex-review-round-1.md:45:    12	\usepackage{cleveref}
./reviews/infra-comparison-lemmas-codex-review-round-1.md:48:    15	\usepackage{graphicx}
./reviews/infra-comparison-lemmas-codex-review-round-1.md:51:    18	\usepackage[margin=1in]{geometry}
./reviews/infra-comparison-lemmas-codex-review-round-1.md:54:    21	\usepackage{everypage}
./reviews/infra-comparison-lemmas-codex-review-round-1.md:55:    22	\usepackage{xcolor}
./reviews/infra-comparison-lemmas-codex-review-round-1.md:58:    25	\usepackage{enumitem}
./reviews/infra-comparison-lemmas-codex-review-round-1.md:61:    28	\usepackage{listings}
./reviews/infra-comparison-lemmas-codex-review-round-1.md:1566:/usr/local/bin/zsh -lc 'which latexmk || which pdflatex || which xelatex || which lualatex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
./reviews/infra-comparison-lemmas-codex-review-round-1.md:1568:/Library/TeX/texbin/latexmk
./reviews/infra-comparison-lemmas-codex-review-round-1.md:1720:/usr/local/bin/zsh -lc 'mkdir -p /tmp/infra-comparison-lemmas-latex && latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=/tmp/infra-comparison-lemmas-latex papers/latex/infra-comparison-lemmas.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
./reviews/infra-comparison-lemmas-codex-review-round-1.md:1722:This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
./reviews/infra-comparison-lemmas-codex-review-round-1.md:2198:  pdflatex: Command for 'pdflatex' gave return code 1
./reviews/infra-comparison-lemmas-codex-review-round-1.md:2201:Latexmk: Sometimes, the -f option can be used to get latexmk
./reviews/infra-comparison-lemmas-codex-review-round-1.md:2204:  error, and then rerun latexmk.
./reviews/infra-comparison-lemmas-codex-review-round-1.md:2206:  latexmk after you've corrected the files.
./reviews/infra-comparison-lemmas-codex-review-round-1.md:2560:/usr/local/bin/zsh -lc "mkdir -p /tmp/infra-comparison-lemmas-review && perl -CS -pe 's/∞/\\\\infty/g' papers/latex/infra-comparison-lemmas.tex > /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-noinfty.tex && latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=/tmp/infra-comparison-lemmas-review /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-noinfty.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
./reviews/infra-comparison-lemmas-codex-review-round-1.md:2562:This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
./reviews/infra-comparison-lemmas-codex-review-round-1.md:2796:  pdflatex: Command for 'pdflatex' gave return code 1
./reviews/infra-comparison-lemmas-codex-review-round-1.md:2799:Latexmk: Sometimes, the -f option can be used to get latexmk
./reviews/infra-comparison-lemmas-codex-review-round-1.md:2802:  error, and then rerun latexmk.
./reviews/infra-comparison-lemmas-codex-review-round-1.md:2804:  latexmk after you've corrected the files.
./reviews/infra-comparison-lemmas-codex-review-round-1.md:2807:/usr/local/bin/zsh -lc "perl -Mutf8 -CSDA -pe 's/∞/\\\\infty/g' papers/latex/infra-comparison-lemmas.tex > /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-noinfty.tex && rg -n \"["'^'"\\x00-\\x7F]\" /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-noinfty.tex && latexmk -C -outdir=/tmp/infra-comparison-lemmas-review /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-noinfty.tex >/dev/null 2>&1; latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=/tmp/infra-comparison-lemmas-review /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-noinfty.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
./reviews/infra-comparison-lemmas-codex-review-round-1.md:2813:Latexmk: applying rule 'pdflatex'...
./reviews/infra-comparison-lemmas-codex-review-round-1.md:2814:Rule 'pdflatex':  Reasons for rerun
./reviews/infra-comparison-lemmas-codex-review-round-1.md:2816:  Rerun of 'pdflatex' forced or previously required:
./reviews/infra-comparison-lemmas-codex-review-round-1.md:2820:Run number 1 of rule 'pdflatex'
./reviews/infra-comparison-lemmas-codex-review-round-1.md:2823:Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/infra-comparison-lemmas-review"  "/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-noinfty.tex"'
./reviews/infra-comparison-lemmas-codex-review-round-1.md:2825:This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
./reviews/infra-comparison-lemmas-codex-review-round-1.md:3296:  pdflatex: Command for 'pdflatex' gave return code 1
./reviews/infra-comparison-lemmas-codex-review-round-1.md:3299:Latexmk: Sometimes, the -f option can be used to get latexmk
./reviews/infra-comparison-lemmas-codex-review-round-1.md:3302:  error, and then rerun latexmk.
./reviews/infra-comparison-lemmas-codex-review-round-1.md:3304:  latexmk after you've corrected the files.
./reviews/infra-comparison-lemmas-codex-review-round-1.md:3307:/usr/local/bin/zsh -lc "perl -Mutf8 -CSDA -pe 's/\\(∞,1\\)/"'$('"\\\\infty,1)"'$/g'"' papers/latex/infra-comparison-lemmas.tex > /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-fixedinfty.tex && latexmk -C -outdir=/tmp/infra-comparison-lemmas-review /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-fixedinfty.tex >/dev/null 2>&1; latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=/tmp/infra-comparison-lemmas-review /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-fixedinfty.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
./reviews/infra-comparison-lemmas-codex-review-round-1.md:3309:This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
./reviews/infra-comparison-lemmas-codex-review-round-1.md:3327:  pdflatex: Command for 'pdflatex' gave return code 1
./reviews/infra-comparison-lemmas-codex-review-round-1.md:3330:Latexmk: Sometimes, the -f option can be used to get latexmk
./reviews/infra-comparison-lemmas-codex-review-round-1.md:3333:  error, and then rerun latexmk.
./reviews/infra-comparison-lemmas-codex-review-round-1.md:3335:  latexmk after you've corrected the files.
./reviews/infra-comparison-lemmas-codex-review-round-1.md:3338:/usr/local/bin/zsh -lc "perl -Mutf8 -CSDA -pe 's/\\(∞,1\\)/\\"'$('"\\\\infty,1)\\"'$/g'"' papers/latex/infra-comparison-lemmas.tex > /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-fixedinfty.tex && latexmk -C -outdir=/tmp/infra-comparison-lemmas-review /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-fixedinfty.tex >/dev/null 2>&1; latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=/tmp/infra-comparison-lemmas-review /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-fixedinfty.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
./reviews/infra-comparison-lemmas-codex-review-round-1.md:3344:Latexmk: applying rule 'pdflatex'...
./reviews/infra-comparison-lemmas-codex-review-round-1.md:3345:Rule 'pdflatex':  Reasons for rerun
./reviews/infra-comparison-lemmas-codex-review-round-1.md:3347:  Rerun of 'pdflatex' forced or previously required:
./reviews/infra-comparison-lemmas-codex-review-round-1.md:3351:Run number 1 of rule 'pdflatex'
./reviews/infra-comparison-lemmas-codex-review-round-1.md:3354:Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/infra-comparison-lemmas-review"  "/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-fixedinfty.tex"'
./reviews/infra-comparison-lemmas-codex-review-round-1.md:3356:This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
./reviews/infra-comparison-lemmas-codex-review-round-1.md:3861:  pdflatex: Command for 'pdflatex' gave return code 1
./reviews/infra-comparison-lemmas-codex-review-round-1.md:3864:Latexmk: Sometimes, the -f option can be used to get latexmk
./reviews/infra-comparison-lemmas-codex-review-round-1.md:3867:  error, and then rerun latexmk.
./reviews/infra-comparison-lemmas-codex-review-round-1.md:3869:  latexmk after you've corrected the files.
./reviews/infra-comparison-lemmas-codex-review-round-1.md:4495:/usr/local/bin/zsh -lc 'latexmk -C -outdir=/tmp/infra-comparison-lemmas-review /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex >/dev/null 2>&1; latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=/tmp/infra-comparison-lemmas-review /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
./reviews/infra-comparison-lemmas-codex-review-round-1.md:4549:Latexmk: applying rule 'pdflatex'...
./reviews/infra-comparison-lemmas-codex-review-round-1.md:4550:Rule 'pdflatex':  Reasons for rerun
./reviews/infra-comparison-lemmas-codex-review-round-1.md:4552:  Rerun of 'pdflatex' forced or previously required:
./reviews/infra-comparison-lemmas-codex-review-round-1.md:4556:Run number 1 of rule 'pdflatex'
./reviews/infra-comparison-lemmas-codex-review-round-1.md:4559:Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/infra-comparison-lemmas-review"  "/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex"'
./reviews/infra-comparison-lemmas-codex-review-round-1.md:4561:This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
./reviews/infra-comparison-lemmas-codex-review-round-1.md:5187:Latexmk: applying rule 'pdflatex'...
./reviews/infra-comparison-lemmas-codex-review-round-1.md:5188:Rule 'pdflatex':  Reasons for rerun
./reviews/infra-comparison-lemmas-codex-review-round-1.md:5195:Run number 2 of rule 'pdflatex'
./reviews/infra-comparison-lemmas-codex-review-round-1.md:5198:Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/infra-comparison-lemmas-review"  "/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex"'
./reviews/infra-comparison-lemmas-codex-review-round-1.md:5200:This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
./reviews/infra-comparison-lemmas-codex-review-round-1.md:5597:Latexmk: applying rule 'pdflatex'...
./reviews/infra-comparison-lemmas-codex-review-round-1.md:5598:Rule 'pdflatex':  Reasons for rerun
./reviews/infra-comparison-lemmas-codex-review-round-1.md:5604:Run number 3 of rule 'pdflatex'
./reviews/infra-comparison-lemmas-codex-review-round-1.md:5607:Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/infra-comparison-lemmas-review"  "/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex"'
./reviews/infra-comparison-lemmas-codex-review-round-1.md:5609:This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
./reviews/infra-comparison-lemmas-codex-review-round-1.md:6526:/usr/local/bin/zsh -lc "latexmk -C -outdir=/tmp/infra-comparison-lemmas-review /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-testverbline.tex >/dev/null 2>&1; latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=/tmp/infra-comparison-lemmas-review /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-testverbline.tex 2>&1 | rg -n '("'^!|LaTeX Error|testverbline'"\\.tex:|Overfull|Underfull|Warning: "'`h|undefined|Fatal)'"'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
./papers/latex/infra-cauchy-reals.tex:1:\documentclass[12pt]{article}
./papers/latex/infra-cauchy-reals.tex:4:\usepackage{amsmath, amssymb, amsthm}
./papers/latex/infra-cauchy-reals.tex:7:\usepackage{tikz-cd}
./papers/latex/infra-cauchy-reals.tex:8:\usepackage{tikz}
./papers/latex/infra-cauchy-reals.tex:11:\usepackage{hyperref}
./papers/latex/infra-cauchy-reals.tex:12:\usepackage{cleveref}
./papers/latex/infra-cauchy-reals.tex:15:\usepackage{graphicx}
./papers/latex/infra-cauchy-reals.tex:18:\usepackage[margin=1in]{geometry}
./papers/latex/infra-cauchy-reals.tex:23:\usepackage{everypage}
./papers/latex/infra-cauchy-reals.tex:24:\usepackage{xcolor}
./papers/latex/infra-cauchy-reals.tex:27:\usepackage{microtype}
./papers/latex/infra-cauchy-reals.tex:30:\usepackage{listings}
./papers/latex/infra-cauchy-reals.tex:1072:based on the OQ3 directed-univalence outcome) requires $\Q_p$ as
./reviews/oq3-directed-univalence-review-round-3.md:3:paper: oq3-directed-univalence
./papers/latex/oq5-langlands-topos.tex:1:\documentclass[12pt]{article}
./papers/latex/oq5-langlands-topos.tex:4:\usepackage{amsmath, amssymb, amsthm}
./papers/latex/oq5-langlands-topos.tex:5:\usepackage{mathtools}
./papers/latex/oq5-langlands-topos.tex:8:\usepackage{tikz-cd}
./papers/latex/oq5-langlands-topos.tex:9:\usepackage{tikz}
./papers/latex/oq5-langlands-topos.tex:12:\usepackage{hyperref}
./papers/latex/oq5-langlands-topos.tex:13:\usepackage{cleveref}
./papers/latex/oq5-langlands-topos.tex:16:\usepackage{graphicx}
./papers/latex/oq5-langlands-topos.tex:19:\usepackage[margin=1in]{geometry}
./papers/latex/oq5-langlands-topos.tex:22:\usepackage{everypage}
./papers/latex/oq5-langlands-topos.tex:23:\usepackage{xcolor}
./papers/latex/oq5-langlands-topos.tex:113:We revisit the central topos-theoretic question of the HoTT-RH programme, raised as Open Question 5 of Volume III: in which elementary $(\infty,1)$-topos do automorphic representations of $\GL(n, \AA_\Q)$ live natively? Volume III sketched the candidate $\Topos_{\mathrm{cond}}$, the $(\infty,1)$-topos of light condensed anima, and asserted its elementarity by appeal to the Grothendieck-implies-elementary slogan. That slogan is, in the Rasekh sense (arXiv:1805.03805), \emph{not literally true}: a Grothendieck $(\infty,1)$-topos is bounded over an external universe, while Rasekh's elementarity axioms ask for an \emph{internal} object classifier and an internal universe. We sharpen the Volume III claim with a Rasekh-axiom-by-Rasekh-axiom audit of $\Topos_{\mathrm{cond}}$ in the light condensed presentation. Our principal result is a \emph{stratified verdict}: under the universe-bounded reading of Rasekh's axioms (E1)--(E5), $\Topos_{\mathrm{cond}}$ is elementary; under the universe-strict reading---which is the reading required for Shulman's HoTT-internalisation theorem to give automorphic-representation theory inside HoTT---$\Topos_{\mathrm{cond}}$ \emph{fails} the object-classifier axiom (E5$^*$) due to a size-stability defect we make explicit. We then propose and partially verify a cohesive alternative $\Topos_{\mathrm{coh}}$, defined as the $\infty$-localisation of $\Topos_{\mathrm{cond}}$ at the shape modality determined by the discrete-finite topology, in which the universe-strict Rasekh axioms hold modulo a single replacement-style principle. We give a HoTT-internal definition of $\GL(n, \AA_\Q)$-automorphic representations inside $\Topos_{\mathrm{coh}}$, prove that the local liquid/solid obstruction of Volume III generalises strictly, and state precisely how the resulting structure composes with the directed-univalence machinery of OQ3. We provide a Lean 4 / Mathlib formalisation \texttt{Oq5LanglandsTopos.lean} stating the topos-axiom check theorems with placeholder proofs, and a Haskell port of the finite-$N$ Hecke toy that demonstrates the class-sum commutativity at $N \in \{3, 5, 7\}$.
./papers/latex/oq5-langlands-topos.tex:115:The honest contribution of this Volume IV paper is the \emph{verdict}: $\mathcal{E}_{\mathrm{cond}}$ is \textbf{not} an elementary $(\infty,1)$-topos in the universe-strict Rasekh sense (Theorem~\ref{thm:cond-not-strict-elementary}), with an explicit counter-construction; $\Topos_{\mathrm{coh}}$ \textbf{is} a candidate that meets the axioms modulo one replacement principle (Theorem~\ref{thm:coh-elementary-conditional}); the obstruction generalises to all subtoposes of $\Topos_{\mathrm{cond}}$ that fail to be locally presentable at countable cardinality (Theorem~\ref{thm:obstruction-generalises}); and the resulting topos composes with OQ3's directed-univalence work via a directed cohesion modality (Theorem~\ref{thm:oq3-composition}).
./papers/latex/oq5-langlands-topos.tex:136:\paragraph{Composition with OQ3.} \emph{The cohesive topos $\Topos_{\mathrm{coh}}$ admits a directed-univalence-compatible structure} (\Cref{thm:oq3-composition}). We show that the directed-univalence machinery of Gratzer--Weinberger--Buchholtz \cite{GWB2024,GWB2025Yoneda} extends to $\Topos_{\mathrm{coh}}$ in the same way it extends to any cohesive $(\infty,1)$-topos: the shape modality $\Pi_{\mathrm{disc}}$ commutes with the directed-interval-tensoring $(-) \otimes \mathbf{2}$ of simplicial type theory.
./papers/latex/oq5-langlands-topos.tex:547:OQ3 of the Volume III roadmap concerns directed univalence for non-discrete (Segal) types. The Volume III paper \cite{HoTTRHVolIIIOQ4} formulated the question and proved it for finite Segal types; Volume IV's OQ3 worker is currently extending this. Our task here is to verify that the cohesive topos $\Topos_{\mathrm{coh}}$ is compatible with the directed-univalence machinery---so that the two Volume IV results, OQ3 and OQ5, compose.
./papers/latex/oq5-langlands-topos.tex:560:$\Topos_{\mathrm{coh}}$ admits the structure of an STT model: there exists a chosen directed interval $\mathbf{2}^{\mathrm{coh}}$ together with tope-classifiers and extension-type formers compatible with $\Pi_{\mathrm{disc}}$. Consequently, the directed-univalence machinery of \cite{GWB2024,GWB2025Yoneda} extends to $\Topos_{\mathrm{coh}}$ in the same way it extends to any cohesive $(\infty,1)$-topos.
./papers/latex/oq5-langlands-topos.tex:566:Consequently, all the constructions of \cite{GWB2024} (Hom-types, Segal predicate, Rezk predicate, the universal coCartesian fibration) are well-formed inside $\Topos_{\mathrm{coh}}$. The directed-univalence theorem $\mathrm{Hom}_{\Spc}(A, B) \simeq (A \to B)$ for discrete $A, B$ holds in $\Topos_{\mathrm{coh}}$ because the discrete sub-universe of $\Topos_{\mathrm{coh}}$ is the same as the discrete sub-universe of $\Topos_{\mathrm{cond}}$ (which is just $\Anima$). Whether it extends to non-discrete (Segal) types is the open OQ3 question, on which we make no claim.
./papers/latex/oq5-langlands-topos.tex:580:Suppose Volume IV's OQ3 worker establishes directed univalence for some class $\mathcal{C}$ of non-discrete Segal types in STT. Then the directed-univalence theorem extends to $\Topos_{\mathrm{coh}}$-internal Segal types in $\mathcal{C}$, provided (RP) holds. In particular, if $\mathcal{C}$ contains the type of automorphic representations, then the Langlands functoriality maps (which are directed) become first-class HoTT terms inside $\Topos_{\mathrm{coh}}$.
./papers/latex/oq5-langlands-topos.tex:584:\Cref{thm:oq3-composition} establishes that $\Topos_{\mathrm{coh}}$ is an STT model. By the standard transfer theorem of STT \cite{RiehlShulman2017}, any directed-univalence statement provable in syntactic STT holds in any STT model. Restricting to the Segal types in $\mathcal{C}$, the Volume IV OQ3 result transfers. The HoTT-first-class-ness of Langlands functoriality follows from the type-theoretic nature of directed univalence.
./papers/latex/oq5-langlands-topos.tex:647:\item \textbf{We do not prove the OQ3 directed-univalence result for non-discrete types.} \Cref{thm:oq3-oq5-composition} is conditional on a Volume IV OQ3 result that is currently in progress.
./papers/latex/oq5-langlands-topos.tex:679:\item \textbf{Develop a directed cohesion theory.} The combination of $\Topos_{\mathrm{coh}}$ + STT directed-univalence + adjoint modalities gives a candidate framework for Langlands functoriality. Volume V should make this framework precise.
./papers/latex/oq5-langlands-topos.tex:694:We have shown the local liquid/solid obstruction of Volume III generalises to all $\infty$-localisations of $\Topos_{\mathrm{cond}}$ (\Cref{thm:obstruction-generalises}), and that $\Topos_{\mathrm{coh}}$ composes with the directed-univalence machinery of OQ3 (\Cref{thm:oq3-composition}, \Cref{thm:oq3-oq5-composition}).
./papers/latex/oq5-langlands-topos.tex:743:HoTT Foundations of Mathematics Programme, Volume III. \emph{Toward Directed Univalence for Non-Discrete Types: A Partial Programme and No-Go Observations.} OQ4 paper (Volume III's directed-univalence paper, originally numbered OQ4, programmatic OQ3), Magneton Research, 2026.
./reviews/infra-cauchy-reals-codex-review-round-3.md:31:/usr/local/bin/zsh -lc "pwd && rg --files -g 'latexmkrc' -g 'Makefile' -g '*.tex' -g '*.sty' -g '*.cls' | sed -n '1,160p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
./reviews/infra-cauchy-reals-codex-review-round-3.md:39:papers/latex/oq3-directed-univalence.tex
./reviews/infra-cauchy-reals-codex-review-round-3.md:55:/usr/local/bin/zsh -lc "rg -n \"infra-cauchy-reals|includeonly|latexmk|pdflatex|lualatex|xelatex|TEXINPUTS|papers/latex\" . -g 'Makefile' -g '*.sh' -g '*.md' -g 'latexmkrc' -g '*.tex'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
./reviews/infra-cauchy-reals-codex-review-round-3.md:65:./reviews/infra-cauchy-reals-codex-review-round-1.md:302:/usr/local/bin/zsh -lc "pwd && rg --files -g 'infra-cauchy-reals.tex' -g '*.tex' -g 'latexmkrc' -g 'Makefile' -g '*.sty' -g '*.cls'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
./reviews/infra-cauchy-reals-codex-review-round-3.md:71:./reviews/infra-cauchy-reals-codex-review-round-1.md:310:papers/latex/oq3-directed-univalence.tex
./reviews/infra-cauchy-reals-codex-review-round-3.md:76:./reviews/infra-cauchy-reals-codex-review-round-1.md:1103:/usr/local/bin/zsh -lc "find . -maxdepth 3 \\( -name 'latexmkrc' -o -name 'Makefile' -o -name '*.bib' -o -name '*.sty' -o -name '*.cls' \\) -print" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
./reviews/infra-cauchy-reals-codex-review-round-3.md:79:./reviews/infra-cauchy-reals-codex-review-round-1.md:1282:/usr/local/bin/zsh -lc 'kpsewhich everypage.sty; kpsewhich cleveref.sty; kpsewhich tikz-cd.sty; which latexmk; which pdflatex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
./reviews/infra-cauchy-reals-codex-review-round-3.md:80:./reviews/infra-cauchy-reals-codex-review-round-1.md:1286:/Library/TeX/texbin/latexmk
./reviews/infra-cauchy-reals-codex-review-round-3.md:81:./reviews/infra-cauchy-reals-codex-review-round-1.md:1287:/Library/TeX/texbin/pdflatex
./reviews/infra-cauchy-reals-codex-review-round-3.md:82:./reviews/infra-cauchy-reals-codex-review-round-1.md:1292:/usr/local/bin/zsh -lc 'rm -rf /tmp/infra-cauchy-reals-latex && mkdir -p /tmp/infra-cauchy-reals-latex && latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=/tmp/infra-cauchy-reals-latex papers/latex/infra-cauchy-reals.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
./reviews/infra-cauchy-reals-codex-review-round-3.md:83:./reviews/infra-cauchy-reals-codex-review-round-1.md:1298:Latexmk: applying rule 'pdflatex'...
./reviews/infra-cauchy-reals-codex-review-round-3.md:84:./reviews/infra-cauchy-reals-codex-review-round-1.md:1299:Rule 'pdflatex':  Reasons for rerun
./reviews/infra-cauchy-reals-codex-review-round-3.md:85:./reviews/infra-cauchy-reals-codex-review-round-1.md:1301:  Rerun of 'pdflatex' forced or previously required:
./reviews/infra-cauchy-reals-codex-review-round-3.md:86:./reviews/infra-cauchy-reals-codex-review-round-1.md:1305:Run number 1 of rule 'pdflatex'
./reviews/infra-cauchy-reals-codex-review-round-3.md:87:./reviews/infra-cauchy-reals-codex-review-round-1.md:1308:Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/infra-cauchy-reals-latex"  "papers/latex/infra-cauchy-reals.tex"'
./reviews/infra-cauchy-reals-codex-review-round-3.md:88:./reviews/infra-cauchy-reals-codex-review-round-1.md:1310:This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
./reviews/infra-cauchy-reals-codex-review-round-3.md:96:./reviews/infra-cauchy-reals-codex-review-round-1.md:1525:  pdflatex: Command for 'pdflatex' gave return code 1
./reviews/infra-cauchy-reals-codex-review-round-3.md:98:./reviews/infra-cauchy-reals-codex-review-round-1.md:1528:Latexmk: Sometimes, the -f option can be used to get latexmk
./reviews/infra-cauchy-reals-codex-review-round-3.md:99:./reviews/infra-cauchy-reals-codex-review-round-1.md:1531:  error, and then rerun latexmk.
./reviews/infra-cauchy-reals-codex-review-round-3.md:100:./reviews/infra-cauchy-reals-codex-review-round-1.md:1533:  latexmk after you've corrected the files.
./reviews/infra-cauchy-reals-codex-review-round-3.md:101:./reviews/infra-cauchy-reals-codex-review-round-1.md:1536:/usr/local/bin/zsh -lc "rm -rf /tmp/infra-cauchy-reals-review && mkdir -p /tmp/infra-cauchy-reals-review && cp papers/latex/infra-cauchy-reals.tex /tmp/infra-cauchy-reals-review/infra-cauchy-reals.tex && perl -0pi -e 's/\\\\newcommand\\{\\\\lim\\}/\\\\renewcommand\\{\\\\lim\\}/' /tmp/infra-cauchy-reals-review/infra-cauchy-reals.tex && latexmk -pdf -interaction=nonstopmode -file-line-error -outdir=/tmp/infra-cauchy-reals-review /tmp/infra-cauchy-reals-review/infra-cauchy-reals.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
./reviews/infra-cauchy-reals-codex-review-round-3.md:102:./reviews/infra-cauchy-reals-codex-review-round-1.md:1538:This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
./reviews/infra-cauchy-reals-codex-review-round-3.md:116:./reviews/infra-cauchy-reals-codex-review-round-1.md:2036:Latexmk: applying rule 'pdflatex'...
./reviews/infra-cauchy-reals-codex-review-round-3.md:117:./reviews/infra-cauchy-reals-codex-review-round-1.md:2037:Rule 'pdflatex':  Reasons for rerun
./reviews/infra-cauchy-reals-codex-review-round-3.md:121:./reviews/infra-cauchy-reals-codex-review-round-1.md:2044:Run number 2 of rule 'pdflatex'
./reviews/infra-cauchy-reals-codex-review-round-3.md:122:./reviews/infra-cauchy-reals-codex-review-round-1.md:2047:Running 'pdflatex  -interaction=nonstopmode -file-line-error -recorder -output-directory="/private/tmp/infra-cauchy-reals-review"  "/tmp/infra-cauchy-reals-review/infra-cauchy-reals.tex"'
./reviews/infra-cauchy-reals-codex-review-round-3.md:123:./reviews/infra-cauchy-reals-codex-review-round-1.md:2049:This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
./reviews/infra-cauchy-reals-codex-review-round-3.md:136:./reviews/infra-cauchy-reals-codex-review-round-1.md:2408:Latexmk: applying rule 'pdflatex'...
./reviews/infra-cauchy-reals-codex-review-round-3.md:137:./reviews/infra-cauchy-reals-codex-review-round-1.md:2409:Rule 'pdflatex':  Reasons for rerun
./reviews/infra-cauchy-reals-codex-review-round-3.md:140:./reviews/infra-cauchy-reals-codex-review-round-1.md:2415:Run number 3 of rule 'pdflatex'
./reviews/infra-cauchy-reals-codex-review-round-3.md:141:./reviews/infra-cauchy-reals-codex-review-round-1.md:2418:Running 'pdflatex  -interaction=nonstopmode -file-line-error -recorder -output-directory="/private/tmp/infra-cauchy-reals-review"  "/tmp/infra-cauchy-reals-review/infra-cauchy-reals.tex"'
./reviews/infra-cauchy-reals-codex-review-round-3.md:142:./reviews/infra-cauchy-reals-codex-review-round-1.md:2420:This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
./reviews/infra-cauchy-reals-codex-review-round-3.md:161:./reviews/infra-cauchy-reals-codex-review-round-1.md:3200:Reviewed with `latexmk`. The source currently fails before producing a PDF.
./reviews/infra-cauchy-reals-codex-review-round-3.md:167:./reviews/infra-cauchy-reals-codex-review-round-1.md:3228:Reviewed with `latexmk`. The source currently fails before producing a PDF.
./reviews/infra-cauchy-reals-codex-review-round-3.md:186:./reviews/infra-cauchy-reals-codex-review-round-2.md:320:papers/latex/oq3-directed-univalence.tex
./reviews/infra-cauchy-reals-codex-review-round-3.md:212:./reviews/infra-cauchy-reals-codex-review-round-2.md:1684:/usr/local/bin/zsh -lc 'pdflatex -interaction=nonstopmode -halt-on-error infra-cauchy-reals.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex
./reviews/infra-cauchy-reals-codex-review-round-3.md:219:./reviews/infra-cauchy-reals-codex-review-round-2.md:1991:/usr/local/bin/zsh -lc 'pdflatex -interaction=nonstopmode -halt-on-error infra-cauchy-reals.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex
./reviews/infra-cauchy-reals-codex-review-round-3.md:233:./reviews/infra-cauchy-reals-codex-review-round-2.md:2664:Two `pdflatex -halt-on-error` runs completed successfully: no compilation errors, missing packages, undefined refs/citations, or underfull boxes remained. Remaining issues:
./reviews/infra-cauchy-reals-codex-review-round-3.md:237:./reviews/infra-cauchy-reals-codex-review-round-2.md:2691:Two `pdflatex -halt-on-error` runs completed successfully: no compilation errors, missing packages, undefined refs/citations, or underfull boxes remained. Remaining issues:
./reviews/infra-cauchy-reals-codex-review-round-3.md:247:./reviews/infra-comparison-lemmas-codex-review-round-1.md:26:/usr/local/bin/zsh -lc "pwd && rg --files | rg '("'^papers/latex/infra-comparison-lemmas'"\\.tex"'$|(''^|/)Makefile$|latexmkrc|'"\\.sty"'$|'"\\.cls"'$|'"\\.bib"'$|main'"\\.tex|root\\.tex|preamble|macros)'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
./reviews/infra-cauchy-reals-codex-review-round-3.md:264:./reviews/infra-comparison-lemmas-codex-review-round-1.md:1566:/usr/local/bin/zsh -lc 'which latexmk || which pdflatex || which xelatex || which lualatex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
./reviews/infra-cauchy-reals-codex-review-round-3.md:265:./reviews/infra-comparison-lemmas-codex-review-round-1.md:1568:/Library/TeX/texbin/latexmk
./reviews/infra-cauchy-reals-codex-review-round-3.md:268:./reviews/infra-comparison-lemmas-codex-review-round-1.md:1720:/usr/local/bin/zsh -lc 'mkdir -p /tmp/infra-comparison-lemmas-latex && latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=/tmp/infra-comparison-lemmas-latex papers/latex/infra-comparison-lemmas.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
./reviews/infra-cauchy-reals-codex-review-round-3.md:269:./reviews/infra-comparison-lemmas-codex-review-round-1.md:1722:This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
./reviews/infra-cauchy-reals-codex-review-round-3.md:273:./reviews/infra-comparison-lemmas-codex-review-round-1.md:2198:  pdflatex: Command for 'pdflatex' gave return code 1
./reviews/infra-cauchy-reals-codex-review-round-3.md:274:./reviews/infra-comparison-lemmas-codex-review-round-1.md:2201:Latexmk: Sometimes, the -f option can be used to get latexmk
./reviews/infra-cauchy-reals-codex-review-round-3.md:275:./reviews/infra-comparison-lemmas-codex-review-round-1.md:2204:  error, and then rerun latexmk.
./reviews/infra-cauchy-reals-codex-review-round-3.md:276:./reviews/infra-comparison-lemmas-codex-review-round-1.md:2206:  latexmk after you've corrected the files.
./reviews/infra-cauchy-reals-codex-review-round-3.md:289:./reviews/infra-comparison-lemmas-codex-review-round-1.md:2560:/usr/local/bin/zsh -lc "mkdir -p /tmp/infra-comparison-lemmas-review && perl -CS -pe 's/∞/\\\\infty/g' papers/latex/infra-comparison-lemmas.tex > /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-noinfty.tex && latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=/tmp/infra-comparison-lemmas-review /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-noinfty.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
./reviews/infra-cauchy-reals-codex-review-round-3.md:290:./reviews/infra-comparison-lemmas-codex-review-round-1.md:2562:This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
./reviews/infra-cauchy-reals-codex-review-round-3.md:291:./reviews/infra-comparison-lemmas-codex-review-round-1.md:2796:  pdflatex: Command for 'pdflatex' gave return code 1
./reviews/infra-cauchy-reals-codex-review-round-3.md:292:./reviews/infra-comparison-lemmas-codex-review-round-1.md:2799:Latexmk: Sometimes, the -f option can be used to get latexmk
./reviews/infra-cauchy-reals-codex-review-round-3.md:293:./reviews/infra-comparison-lemmas-codex-review-round-1.md:2802:  error, and then rerun latexmk.
./reviews/infra-cauchy-reals-codex-review-round-3.md:294:./reviews/infra-comparison-lemmas-codex-review-round-1.md:2804:  latexmk after you've corrected the files.
./reviews/infra-cauchy-reals-codex-review-round-3.md:295:./reviews/infra-comparison-lemmas-codex-review-round-1.md:2807:/usr/local/bin/zsh -lc "perl -Mutf8 -CSDA -pe 's/∞/\\\\infty/g' papers/latex/infra-comparison-lemmas.tex > /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-noinfty.tex && rg -n \"["'^'"\\x00-\\x7F]\" /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-noinfty.tex && latexmk -C -outdir=/tmp/infra-comparison-lemmas-review /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-noinfty.tex >/dev/null 2>&1; latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=/tmp/infra-comparison-lemmas-review /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-noinfty.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
./reviews/infra-cauchy-reals-codex-review-round-3.md:296:./reviews/infra-comparison-lemmas-codex-review-round-1.md:2813:Latexmk: applying rule 'pdflatex'...
./reviews/infra-cauchy-reals-codex-review-round-3.md:297:./reviews/infra-comparison-lemmas-codex-review-round-1.md:2814:Rule 'pdflatex':  Reasons for rerun
./reviews/infra-cauchy-reals-codex-review-round-3.md:298:./reviews/infra-comparison-lemmas-codex-review-round-1.md:2816:  Rerun of 'pdflatex' forced or previously required:
./reviews/infra-cauchy-reals-codex-review-round-3.md:299:./reviews/infra-comparison-lemmas-codex-review-round-1.md:2820:Run number 1 of rule 'pdflatex'
./reviews/infra-cauchy-reals-codex-review-round-3.md:300:./reviews/infra-comparison-lemmas-codex-review-round-1.md:2823:Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/infra-comparison-lemmas-review"  "/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-noinfty.tex"'
./reviews/infra-cauchy-reals-codex-review-round-3.md:301:./reviews/infra-comparison-lemmas-codex-review-round-1.md:2825:This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
./reviews/infra-cauchy-reals-codex-review-round-3.md:302:./reviews/infra-comparison-lemmas-codex-review-round-1.md:3296:  pdflatex: Command for 'pdflatex' gave return code 1
./reviews/infra-cauchy-reals-codex-review-round-3.md:303:./reviews/infra-comparison-lemmas-codex-review-round-1.md:3299:Latexmk: Sometimes, the -f option can be used to get latexmk
./reviews/infra-cauchy-reals-codex-review-round-3.md:304:./reviews/infra-comparison-lemmas-codex-review-round-1.md:3302:  error, and then rerun latexmk.
./reviews/infra-cauchy-reals-codex-review-round-3.md:305:./reviews/infra-comparison-lemmas-codex-review-round-1.md:3304:  latexmk after you've corrected the files.
./reviews/infra-cauchy-reals-codex-review-round-3.md:306:./reviews/infra-comparison-lemmas-codex-review-round-1.md:3307:/usr/local/bin/zsh -lc "perl -Mutf8 -CSDA -pe 's/\\(∞,1\\)/"'$('"\\\\infty,1)"'$/g'"' papers/latex/infra-comparison-lemmas.tex > /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-fixedinfty.tex && latexmk -C -outdir=/tmp/infra-comparison-lemmas-review /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-fixedinfty.tex >/dev/null 2>&1; latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=/tmp/infra-comparison-lemmas-review /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-fixedinfty.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
./reviews/infra-cauchy-reals-codex-review-round-3.md:307:./reviews/infra-comparison-lemmas-codex-review-round-1.md:3309:This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
./reviews/infra-cauchy-reals-codex-review-round-3.md:308:./reviews/infra-comparison-lemmas-codex-review-round-1.md:3327:  pdflatex: Command for 'pdflatex' gave return code 1
./reviews/infra-cauchy-reals-codex-review-round-3.md:309:./reviews/infra-comparison-lemmas-codex-review-round-1.md:3330:Latexmk: Sometimes, the -f option can be used to get latexmk
./reviews/infra-cauchy-reals-codex-review-round-3.md:310:./reviews/infra-comparison-lemmas-codex-review-round-1.md:3333:  error, and then rerun latexmk.
./reviews/infra-cauchy-reals-codex-review-round-3.md:311:./reviews/infra-comparison-lemmas-codex-review-round-1.md:3335:  latexmk after you've corrected the files.
./reviews/infra-cauchy-reals-codex-review-round-3.md:312:./reviews/infra-comparison-lemmas-codex-review-round-1.md:3338:/usr/local/bin/zsh -lc "perl -Mutf8 -CSDA -pe 's/\\(∞,1\\)/\\"'$('"\\\\infty,1)\\"'$/g'"' papers/latex/infra-comparison-lemmas.tex > /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-fixedinfty.tex && latexmk -C -outdir=/tmp/infra-comparison-lemmas-review /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-fixedinfty.tex >/dev/null 2>&1; latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=/tmp/infra-comparison-lemmas-review /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-fixedinfty.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
./reviews/infra-cauchy-reals-codex-review-round-3.md:313:./reviews/infra-comparison-lemmas-codex-review-round-1.md:3344:Latexmk: applying rule 'pdflatex'...
./reviews/infra-cauchy-reals-codex-review-round-3.md:314:./reviews/infra-comparison-lemmas-codex-review-round-1.md:3345:Rule 'pdflatex':  Reasons for rerun
./reviews/infra-cauchy-reals-codex-review-round-3.md:315:./reviews/infra-comparison-lemmas-codex-review-round-1.md:3347:  Rerun of 'pdflatex' forced or previously required:
./reviews/infra-cauchy-reals-codex-review-round-3.md:316:./reviews/infra-comparison-lemmas-codex-review-round-1.md:3351:Run number 1 of rule 'pdflatex'
./reviews/infra-cauchy-reals-codex-review-round-3.md:317:./reviews/infra-comparison-lemmas-codex-review-round-1.md:3354:Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/infra-comparison-lemmas-review"  "/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-fixedinfty.tex"'
./reviews/infra-cauchy-reals-codex-review-round-3.md:318:./reviews/infra-comparison-lemmas-codex-review-round-1.md:3356:This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
./reviews/infra-cauchy-reals-codex-review-round-3.md:319:./reviews/infra-comparison-lemmas-codex-review-round-1.md:3861:  pdflatex: Command for 'pdflatex' gave return code 1
./reviews/infra-cauchy-reals-codex-review-round-3.md:320:./reviews/infra-comparison-lemmas-codex-review-round-1.md:3864:Latexmk: Sometimes, the -f option can be used to get latexmk
./reviews/infra-cauchy-reals-codex-review-round-3.md:321:./reviews/infra-comparison-lemmas-codex-review-round-1.md:3867:  error, and then rerun latexmk.
./reviews/infra-cauchy-reals-codex-review-round-3.md:322:./reviews/infra-comparison-lemmas-codex-review-round-1.md:3869:  latexmk after you've corrected the files.
./reviews/infra-cauchy-reals-codex-review-round-3.md:329:./reviews/infra-comparison-lemmas-codex-review-round-1.md:4495:/usr/local/bin/zsh -lc 'latexmk -C -outdir=/tmp/infra-comparison-lemmas-review /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex >/dev/null 2>&1; latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=/tmp/infra-comparison-lemmas-review /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
./reviews/infra-cauchy-reals-codex-review-round-3.md:330:./reviews/infra-comparison-lemmas-codex-review-round-1.md:4549:Latexmk: applying rule 'pdflatex'...
./reviews/infra-cauchy-reals-codex-review-round-3.md:331:./reviews/infra-comparison-lemmas-codex-review-round-1.md:4550:Rule 'pdflatex':  Reasons for rerun
./reviews/infra-cauchy-reals-codex-review-round-3.md:332:./reviews/infra-comparison-lemmas-codex-review-round-1.md:4552:  Rerun of 'pdflatex' forced or previously required:
./reviews/infra-cauchy-reals-codex-review-round-3.md:333:./reviews/infra-comparison-lemmas-codex-review-round-1.md:4556:Run number 1 of rule 'pdflatex'
./reviews/infra-cauchy-reals-codex-review-round-3.md:334:./reviews/infra-comparison-lemmas-codex-review-round-1.md:4559:Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/infra-comparison-lemmas-review"  "/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex"'
./reviews/infra-cauchy-reals-codex-review-round-3.md:335:./reviews/infra-comparison-lemmas-codex-review-round-1.md:4561:This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
./reviews/infra-cauchy-reals-codex-review-round-3.md:336:./reviews/infra-comparison-lemmas-codex-review-round-1.md:5187:Latexmk: applying rule 'pdflatex'...
./reviews/infra-cauchy-reals-codex-review-round-3.md:337:./reviews/infra-comparison-lemmas-codex-review-round-1.md:5188:Rule 'pdflatex':  Reasons for rerun
./reviews/infra-cauchy-reals-codex-review-round-3.md:338:./reviews/infra-comparison-lemmas-codex-review-round-1.md:5195:Run number 2 of rule 'pdflatex'
./reviews/infra-cauchy-reals-codex-review-round-3.md:339:./reviews/infra-comparison-lemmas-codex-review-round-1.md:5198:Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/infra-comparison-lemmas-review"  "/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex"'
./reviews/infra-cauchy-reals-codex-review-round-3.md:340:./reviews/infra-comparison-lemmas-codex-review-round-1.md:5200:This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
./reviews/infra-cauchy-reals-codex-review-round-3.md:341:./reviews/infra-comparison-lemmas-codex-review-round-1.md:5597:Latexmk: applying rule 'pdflatex'...
./reviews/infra-cauchy-reals-codex-review-round-3.md:342:./reviews/infra-comparison-lemmas-codex-review-round-1.md:5598:Rule 'pdflatex':  Reasons for rerun
./reviews/infra-cauchy-reals-codex-review-round-3.md:343:./reviews/infra-comparison-lemmas-codex-review-round-1.md:5604:Run number 3 of rule 'pdflatex'
./reviews/infra-cauchy-reals-codex-review-round-3.md:344:./reviews/infra-comparison-lemmas-codex-review-round-1.md:5607:Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/infra-comparison-lemmas-review"  "/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex"'
./reviews/infra-cauchy-reals-codex-review-round-3.md:345:./reviews/infra-comparison-lemmas-codex-review-round-1.md:5609:This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
./reviews/infra-cauchy-reals-codex-review-round-3.md:350:./.knowledge-base.md:56:- `papers/latex/directed-univalence.tex` — **Part V.** GWB 2024 recap; formulates directed-univalence for Segal types as the main open problem; gives the four-step proof sketch for discrete types and marks which step (GWB-3, discrete-fibre completeness) cannot extend. **Direct ancestor of OQ3.**
./reviews/infra-cauchy-reals-codex-review-round-3.md:364:./.knowledge-base.md:398:- `/Users/mlong/Documents/Development/magneton_work/hott-foundations-mathematics/papers/latex/directed-univalence.tex`
./reviews/infra-cauchy-reals-codex-review-round-3.md:389:/usr/local/bin/zsh -lc 'rm -rf /tmp/infra-cauchy-reals-final-review && mkdir -p /tmp/infra-cauchy-reals-final-review && latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=/tmp/infra-cauchy-reals-final-review papers/latex/infra-cauchy-reals.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
./reviews/infra-cauchy-reals-codex-review-round-3.md:391:This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
./reviews/infra-cauchy-reals-codex-review-round-3.md:891:Latexmk: applying rule 'pdflatex'...
./reviews/infra-cauchy-reals-codex-review-round-3.md:892:Rule 'pdflatex':  Reasons for rerun
./reviews/infra-cauchy-reals-codex-review-round-3.md:899:Run number 2 of rule 'pdflatex'
./reviews/infra-cauchy-reals-codex-review-round-3.md:902:Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/infra-cauchy-reals-final-review"  "papers/latex/infra-cauchy-reals.tex"'
./reviews/infra-cauchy-reals-codex-review-round-3.md:904:This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
./reviews/infra-cauchy-reals-codex-review-round-3.md:1229:Latexmk: applying rule 'pdflatex'...
./reviews/infra-cauchy-reals-codex-review-round-3.md:1230:Rule 'pdflatex':  Reasons for rerun
./reviews/infra-cauchy-reals-codex-review-round-3.md:1236:Run number 3 of rule 'pdflatex'
./reviews/infra-cauchy-reals-codex-review-round-3.md:1239:Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/infra-cauchy-reals-final-review"  "papers/latex/infra-cauchy-reals.tex"'
./reviews/infra-cauchy-reals-codex-review-round-3.md:1241:This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
./reviews/infra-cauchy-reals-codex-review-round-3.md:1566:The clean build completed with `latexmk` and produced a 21-page PDF. I’m now reducing the log to warnings that matter: fatal errors/undefined refs/bookmark problems/font substitutions, plus source checks around the remaining warning locations.
./reviews/infra-cauchy-reals-codex-review-round-3.md:1590:     1	\documentclass[12pt]{article}
./reviews/infra-cauchy-reals-codex-review-round-3.md:1593:     4	\usepackage{amsmath, amssymb, amsthm}
./reviews/infra-cauchy-reals-codex-review-round-3.md:1596:     7	\usepackage{tikz-cd}
./reviews/infra-cauchy-reals-codex-review-round-3.md:1597:     8	\usepackage{tikz}
./reviews/infra-cauchy-reals-codex-review-round-3.md:1600:    11	\usepackage{hyperref}
./reviews/infra-cauchy-reals-codex-review-round-3.md:1601:    12	\usepackage{cleveref}
./reviews/infra-cauchy-reals-codex-review-round-3.md:1604:    15	\usepackage{graphicx}
./reviews/infra-cauchy-reals-codex-review-round-3.md:1607:    18	\usepackage[margin=1in]{geometry}
./reviews/infra-cauchy-reals-codex-review-round-3.md:1612:    23	\usepackage{everypage}
./reviews/infra-cauchy-reals-codex-review-round-3.md:1613:    24	\usepackage{xcolor}
./reviews/infra-cauchy-reals-codex-review-round-3.md:1616:    27	\usepackage{microtype}
./reviews/infra-cauchy-reals-codex-review-round-3.md:1619:    30	\usepackage{listings}
./reviews/infra-cauchy-reals-codex-review-round-3.md:1816:23:\usepackage{everypage}
./reviews/infra-cauchy-reals-codex-review-round-3.md:1817:27:\usepackage{microtype}

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/oq3-directed-univalence.tex | sed -n '261,560p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   261	We provide an \rzk{} formalisation in \texttt{rzk/oq3-directed-univalence/}
   262	of the finite-Segal directed univalence and the precise statement of the
   263	no-go theorem; a Lean~4 shadow in \texttt{lean/Oq3DirectedUnivalence.lean}
   264	containing the half-reduction theorem (with explicit modal-categorical
   265	\texttt{axiom} placeholders for the $(\infty,1)$-cosmos infrastructure that
   266	Mathlib does not yet host) and a target statement of the open reverse
   267	direction; and a Haskell simulator
   268	\texttt{src/oq3-directed-univalence/} that mechanises the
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
   418	\item[(GWB-3)] \emph{Discrete-fibre completeness} (GWB Lemma~5.7).
   419	Every fibre of the universal coCartesian fibration $\widetilde{\Spc} \to \Spc$
   420	(in the sense of Cisinski--Nguyen~\cite{CisinskiNguyen2022}) is discrete;
   421	this is what enables the inverse to be globally well-defined.
   422	\item[(GWB-4)] \emph{Globalisation by glueing.}
   423	Using the modalities of \TTT, the local inverse on each fibre is glued to a
   424	global inverse.
   425	\end{enumerate}
   426	\end{proof}
   427	
   428	\Cref{thm:nogo} below makes precise that step~(GWB-3), and only step~(GWB-3),
   429	fails to extend.
   430	
   431	\subsection{The universe of Segal types}
   432	
   433	\begin{definition}[Segal universe]\label{def:seg-universe}
   434	The \emph{Segal universe} is
   435	\[
   436	\Seg \;:=\; \sum_{A : \U}\, \isSegal(A).
   437	\]
   438	\end{definition}
   439	
   440	\begin{remark}[Universe size]
   441	$\Seg$ is itself a type in a higher universe.  We adopt the standard
   442	universe-polymorphism assumption of \STT/\TTT~\cite[Section~2.1]{RiehlShulman}:
   443	\STT comes equipped with a cumulative tower $\U_0 : \U_1 : \U_2 : \cdots$
   444	and the predicate $\isSegal$ takes values in propositions; hence
   445	$\sum_{A : \U_n} \isSegal(A) : \U_{n+1}$. We treat $\Seg$ as a
   446	$2$-truncated type-theoretic universe in $\U_{n+1}$ whose Hom-type is
   447	defined by extension along $\twoI$ as in \cref{def:hom-type}. The
   448	cocompleteness theorem of
   449	Buchholtz--Gratzer~\cite{BuchholtzGratzer2025} guarantees $\Seg$ is itself
   450	a Segal type.
   451	\end{remark}
   452	
   453	\section{Formulations of directed univalence beyond the discrete}\label{sec:formulations}
   454	
   455	\subsection{Four candidate principles, ordered by strength}
   456	
   457	\begin{definition}[$\Spc$-directed univalence, the GWB theorem]\label{def:du-spc}
   458	\textbf{(DU-Spc)} For all $A, B : \Spc$,
   459	$\funtohom_{\Spc} : \Hom_{\Spc}(A,B) \eqv (A \to B)$.
   460	\end{definition}
   461	
   462	\begin{definition}[$1$-Segal directed univalence]\label{def:du-1seg}
   463	\textbf{(DU-1Seg)} For all $A, B : \Seg$ that are $1$-truncated, the canonical map
   464	\[
   465	\funtohom_{\mathrm{1Seg}} : \Hom_{\mathrm{1Seg}}(A,B) \to \Functor(A,B)
   466	\]
   467	is an equivalence.
   468	\end{definition}
   469	
   470	\begin{definition}[Segal directed univalence]\label{def:du-seg}
   471	\textbf{(DU-Seg)} For all $A, B : \Seg$,
   472	\[
   473	\funtohom_{\Seg} : \Hom_{\Seg}(A,B) \to \Functor(A,B)
   474	\]
   475	is an equivalence.
   476	\end{definition}
   477	
   478	\begin{definition}[Rezk directed univalence]\label{def:du-rezk}
   479	\textbf{(DU-Rezk)} For all $A, B : \Rezk \subseteq \Seg$,
   480	\[
   481	\funtohom_{\Rezk} : \Hom_{\Rezk}(A,B) \to \Functor(A,B)
   482	\]
   483	is an equivalence.
   484	\end{definition}
   485	
   486	The four principles are partially ordered:
   487	\textbf{DU-Spc} $\subseteq$ \textbf{DU-1Seg} $\subseteq$ \textbf{DU-Seg},
   488	and \textbf{DU-Rezk} is a sub-statement of \textbf{DU-Seg}. GWB~\cite{GWB2024}
   489	proves \textbf{DU-Spc}; the rest are open.
   490	
   491	\subsection{Necessary agreement with symmetric univalence}
   492	
   493	\begin{proposition}[Necessary agreement, \textbf{[Theorem]}]\label{prop:nec}
   494	Suppose \textbf{DU-Seg} holds. Then for any $A, B : \Seg$, the diagram
   495	\[
   496	\begin{tikzcd}
   497	\Hom_{\Seg}(A,B)^{\mathrm{iso}} \arrow[r, "\funtohom"] \arrow[d, "\sim"'] & \Functor(A,B)^{\mathrm{eq}} \arrow[d, "\sim"] \\
   498	(A =_{\Seg} B) \arrow[r, "\idtoeqv"'] & (A \eqv_{\Functor} B)
   499	\end{tikzcd}
   500	\]
   501	commutes up to higher coherence, where the left vertical arrow is induced by
   502	Rezk completion and the right vertical by inverting equivalences.
   503	\end{proposition}
   504	
   505	\begin{proof}
   506	Restrict $\funtohom$ to the subtype of invertible directed paths; these are by
   507	definition equivalences. Symmetric univalence, applied to the underlying
   508	$\infty$-groupoid of $\Seg$, supplies the bottom horizontal arrow. The vertical
   509	arrows are the Rezk-completion factorisation. Naturality of $\funtohom$ in
   510	$\twoI$ is automatic from the extension-type definition of $\Hom$ and supplies
   511	the commutativity.
   512	\end{proof}
   513	
   514	\subsection{The decomposition obstacle}
   515	
   516	When $A, B$ are non-discrete, the codomain of $\funtohom$ is no longer the
   517	function type $A \to B$ but the strictly larger Functor type $\Functor(A, B)$.
   518	The latter has additional cohomological structure (it is itself a Segal type
   519	with non-trivial higher hom-data), while $\Hom_{\Seg}(A,B)$ is in general a
   520	more rigidly directed object. Asking $\funtohom$ to be an equivalence is asking
   521	that two non-trivial higher-categorical structures coincide.
   522	
   523	\begin{remark}[The discrete simplification]
   524	When $A, B$ are discrete, $\Functor(A,B) = (A \to B)$ because every map between
   525	discrete types is automatically functorial. This collapses the codomain and is
   526	exactly what makes the GWB proof go through.
   527	\end{remark}
   528	
   529	\section{The finite-Segal partial theorem}\label{sec:finite}
   530	
   531	We reproduce Volume~III's finite-Segal directed univalence theorem with two
   532	small corrections to the proof: a sharper transition-point bound (the
   533	Volume~III bound was correct but inelegant) and a corrected functoriality
   534	clause in case~5 of the cylinder lemma.
   535	
   536	\subsection{Finite Segal types}
   537	
   538	\begin{definition}[Finite Segal type]\label{def:finite-segal}
   539	A Segal type $A$ is \emph{finite} if (i) the underlying type of objects is
   540	equivalent to $\mathsf{Fin}(n)$ for some $n : \N$; and (ii) for every pair
   541	of objects $a, b : A$, the Hom-type $\Hom_A(a,b)$ is equivalent to
   542	$\mathsf{Fin}(m_{a,b})$ for some $m_{a,b} : \N$.
   543	\end{definition}
   544	
   545	The universe of finite Segal types $\Seg^{\mathrm{fin}} \subseteq \Seg$
   546	comprises Segal types satisfying \cref{def:finite-segal}.
   547	
   548	\begin{example}[The walking arrow]
   549	The Segal type $\twoI$ has objects $\{0, 1\}$ and a single non-identity
   550	morphism $0 \to 1$. It is finite Segal but not discrete. It is the
   551	\emph{universal} finite non-discrete Segal type and the witness type used in
   552	\cref{thm:nogo} below.
   553	\end{example}
   554	
   555	\begin{example}[The path category $A_3$]
   556	$A_3 := \bullet \to \bullet \to \bullet$ has $3$ objects, Hom matrix
   557	$M_{A_3}[i,j] = \mathbb{1}[i \leq j]$, and a single non-trivial composition.
   558	\end{example}
   559	
   560	\subsection{Finite directed univalence}

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/oq3-directed-univalence.tex | sed -n '561,920p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   561	
   562	\begin{theorem}[Finite directed univalence, \textbf{[Theorem]}]\label{thm:fin-dir-univ}
   563	For all $A, B : \Seg^{\mathrm{fin}}$, the comparison map
   564	\[
   565	\funtohom_{\mathrm{fin}} : \Hom_{\Seg^{\mathrm{fin}}}(A,B) \to \Functor(A,B)
   566	\]
   567	is an equivalence.
   568	\end{theorem}
   569	
   570	\begin{proof}
   571	We give the corrected version of the Volume~III proof. Fix
   572	$A, B : \Seg^{\mathrm{fin}}$ with object cardinalities $n_A, n_B$ and Hom
   573	cardinality matrices $M_A, M_B$.
   574	
   575	\medskip\noindent\textbf{Step 1: Discrete-step decoding.}
   576	A directed path $p : \Hom_{\Seg^{\mathrm{fin}}}(A,B)$ is, by
   577	\cref{def:hom-type}, a term $p : \prod_{t:\twoI} \Seg^{\mathrm{fin}}$ with
   578	$p(0) \equiv A,\ p(1) \equiv B$. The set of finite Segal types up to
   579	isomorphism is countable: each is determined by $(n, M, \circ)$ up to
   580	relabelling. The number of distinct types appearing along $p$ is bounded
   581	above by
   582	\[
   583	N_{\max} := |\{C : \Seg^{\mathrm{fin}} : |C| \leq |A| + |B| + n_A n_B M_B^{\max}\}|,
   584	\]
   585	where $|C|$ is the total cell count of $C$ and $M_B^{\max} := \max_{i,j} M_B[i,j]$.
   586	This is a more precise bound than the Volume~III bound.
   587	The bound holds because every intermediate type is a sub-type of the
   588	mapping cylinder $A \cup_F B$ for some $F : \Functor(A,B)$, hence has cell
   589	count bounded by $|A| + |B| + n_A n_B M_B^{\max}$.
   590	
   591	The set $N_{\max}$ is finite. Hence $p$ visits only finitely many types and
   592	factors through a finite linear sequence
   593	\[
   594	A = p_{t_0} \;\xrightarrow{e_1}\; p_{t_1} \;\xrightarrow{e_2}\; \cdots
   595	\;\xrightarrow{e_k}\; p_{t_k} = B,
   596	\]
   597	with each $e_i$ an elementary functor. Composing gives
   598	$\funtohom_{\mathrm{fin}}(p) := e_k \circ \cdots \circ e_1$, a functor $A \to B$.
   599	
   600	\medskip\noindent\textbf{Step 2: Mapping cylinder construction.}
   601	For $F : \Functor(A,B)$ define the cylinder $A \cup_F B$ with objects
   602	$\mathsf{Ob}(A) \sqcup \mathsf{Ob}(B)$ and Hom matrix
   603	\[
   604	\mathsf{Hom}_{A\cup_F B}(x,y) =
   605	\begin{cases}
   606	\Hom_A(x,y) & x, y \in A,\\
   607	\Hom_B(x,y) & x, y \in B,\\
   608	\Hom_B(F(x), y) & x \in A, y \in B,\\
   609	\emptyset & x \in B, y \in A.
   610	\end{cases}
   611	\]
   612	Composition is defined by case analysis. We give the five cases explicitly,
   613	correcting the Volume~III statement of case~5.
   614	
   615	\begin{lemma}[Mapping-cylinder Segal, \textbf{[Theorem]}]\label{lem:cyl-segal}
   616	$A \cup_F B$ is Segal: for every $(\phi, \psi)$, the type of fillers
   617	$\sum_{\theta} \mathrm{Hom\text{-}cell}(\phi, \psi; \theta)$ is contractible.
   618	\end{lemma}
   619	
   620	\begin{proof}
   621	The five cases for the triple $(x, y, z)$:
   622	\begin{itemize}
   623	\item Case 1, $x,y,z \in A$: contractibility from $\isSegal(A)$.
   624	\item Case 2, $x,y,z \in B$: from $\isSegal(B)$.
   625	\item Case 3, $x \in A, y, z \in B$: from $\isSegal(B)$ on $(F(x), y, z)$.
   626	\item Case 4, $x, y \in A, z \in B$: from $\isSegal(B)$ on $(F(x), F(y), z)$
   627	    plus the functoriality witness $F(\phi) : F(x) \to F(y)$. Functoriality
   628	    of $F$ ensures the choice of representative $F(\phi)$ is unique up to
   629	    identity.
   630	\item Case 5 (corrected), $x \in A$ and $z \in A$: this case is
   631	    \emph{vacuous}, not reduced. It is vacuous because every directed path
   632	    from $x \in A$ to $z \in A$ in the cylinder either lies entirely in
   633	    $A$ (handled by case~1) or passes through $B$. If $\phi : x \to y$
   634	    with $y \in B$ and $\psi : y \to z$, then $\psi$ would be a morphism
   635	    $B \to A$, which by definition of the cylinder is in the empty Hom-type.
   636	    Hence case~5 contributes no live composable pairs and the contractibility
   637	    obligation is vacuously satisfied. (The Volume~III paper subsumed this
   638	    correctly under \emph{any of $x, y \in B$} but did not note the
   639	    sub-case decomposition.)
   640	\end{itemize}
   641	\end{proof}
   642	
   643	\medskip\noindent\textbf{Step 3: Inverse equations.}
   644	Define $\homtofun_{\mathrm{fin}}(F)(t)$ on $\twoI$ by
   645	\[
   646	\homtofun_{\mathrm{fin}}(F)(t) :=
   647	\begin{cases}
   648	A & t \equiv 0,\\
   649	B & t \equiv 1,\\
   650	A \cup_F B & 0 < t < 1.
   651	\end{cases}
   652	\]
   653	The case-split term is a valid extension term in \STT because the
   654	boundary tope $(t \equiv 0) \vee (t \equiv 1)$ is cofibrant in the tope layer
   655	of \STT~\cite[Section~2.3]{RiehlShulman}; cofibrancy of a tope $\Phi$ in
   656	$\twoI^n$ guarantees that any extension type
   657	$\langle \prod_{t : \twoI} A \mid \Phi \mapsto a \rangle$ is well-defined whenever
   658	the proposed value on the complement of $\Phi$ agrees definitionally with $a$
   659	on $\Phi$. In our case the complement is the open interval $(0,1) \subset \twoI$
   660	and the proposed value $A \cup_F B$ admits sub-Segal-type isomorphisms to $A$
   661	at $t = 0$ and to $B$ at $t = 1$ via the obvious inclusions; both
   662	isomorphisms are definitional in the finite-cardinality bookkeeping. Hence
   663	the case-split is a valid extension. (\Cref{rmk:piecewise} of Volume~III
   664	gives the same construction; we have spelled out the cofibrancy step here for
   665	readers less familiar with extension types in \STT.)
   666	
   667	\medskip\noindent\textbf{Step 4: Inverse equations by induction.}
   668	We prove by induction on $n := |A| + |B|$ that
   669	\begin{align*}
   670	\funtohom_{\mathrm{fin}}(\homtofun_{\mathrm{fin}}(F)) &= F, \\
   671	\homtofun_{\mathrm{fin}}(\funtohom_{\mathrm{fin}}(p)) &= p
   672	\end{align*}
   673	on all $F : \Functor(A,B)$, $p : \Hom_{\Seg^{\mathrm{fin}}}(A,B)$ with
   674	$|A| + |B| \leq n$. Base case $n \leq 2$ by inspection; inductive step
   675	identical to Volume~III.
   676	
   677	\medskip\noindent\textbf{Step 5: Computational cross-check.}
   678	The Haskell simulator (\cref{sec:implementation}) verifies the bijection on a
   679	test library including $\twoI$, the parallel pair, $A_3$, finite groupoids of
   680	order up to $4$, and $\mathsf{Fin}(n)$ for $n \leq 4$.
   681	\end{proof}
   682	
   683	\begin{remark}[On the strength of \cref{thm:fin-dir-univ}]\label{rmk:fin-strength}
   684	The theorem is genuinely partial: it does not extend to types with countably
   685	many morphisms, nor to higher Segal types. It captures small categories with
   686	finitely many cells.
   687	\end{remark}
   688	
   689	\section{The no-go theorem}\label{sec:nogo}
   690	
   691	We now state and prove the central new result of this paper.
   692	
   693	\subsection{Statement}
   694	
   695	\begin{definition}[Fibre-rank]\label{def:fibre-rank}
   696	A type $A : \Seg$ has \emph{fibre-rank} $1$ if it is non-discrete and
   697	$1$-truncated, that is, $A$ has no non-trivial $2$-cells. In particular, the
   698	walking arrow $\twoI$ has fibre-rank $1$.
   699	\end{definition}
   700	
   701	\begin{theorem}[GWB pattern is not Segal-extensible, \textbf{[Theorem]}]\label{thm:nogo}
   702	Let $\mathcal{P}$ be any proof of \textbf{DU-Seg} obtained by the GWB
   703	four-step pattern, that is, a proof of the form
   704	\begin{enumerate}
   705	\item construct $\homtofun_{\Seg}(F)$ in the universal coCartesian
   706	fibration $\widetilde{\Seg} \to \Seg$;
   707	\item verify compatibility with composition;
   708	\item verify the fibre $\widetilde{\Seg}_A$ satisfies a fibrewise hypothesis $H$
   709	that enables \cref{lem:gwb-5-7}-style globalisation;
   710	\item glue under the four \TTT modalities to a global inverse.
   711	\end{enumerate}
   712	Then $H$ implies that for every fibre-rank-$1$ type $A : \Seg$
   713	(\cref{def:fibre-rank}), the fibre $\widetilde{\Seg}_A$ is discrete.
   714	In particular, $H$ implies $\widetilde{\Seg}_{\twoI}$ is discrete;
   715	but every discrete type is trivially Segal, while
   716	\cref{nogo:fibre-prelim} proves that $\widetilde{\Seg}_{\twoI}$ is
   717	\emph{not} Segal. The two conclusions contradict each other. Therefore
   718	no proof $\mathcal{P}$ exists in \TTT alone: any proof of \textbf{DU-Seg}
   719	must use machinery strictly beyond the GWB four-step pattern.
   720	\end{theorem}
   721	
   722	\subsection{Pre-lemma: the parallel-pair fibre is not Segal}
   723	
   724	\begin{lemma}[Volume III no-go observation, made structural,
   725	\textbf{[Theorem]}]\label{nogo:fibre-prelim}
   726	The fibre $\widetilde{\Seg}_{\twoI}$ of the universal coCartesian fibration
   727	over the walking arrow is not Segal.
   728	\end{lemma}
   729	
   730	\begin{proof}
   731	By definition $\widetilde{\Seg}_{\twoI} \eqv \sum_{B : \Seg} \Functor(\twoI, B)
   732	= \sum_{B : \Seg} \mathsf{ArrType}(B)$. An \emph{object} in this fibre is a
   733	pair $(B, f)$ where $B : \Seg$ and $f : \mathsf{ArrType}(B)$ is an arrow in
   734	$B$. A \emph{morphism} from $(B_1, f_1)$ to $(B_2, f_2)$ is a pair $(g_{12},
   735	\alpha_1)$ where $g_{12} : B_1 \to B_2$ is a morphism in $\Seg$ and $\alpha_1
   736	: g_{12} \cdot f_1 \Rightarrow f_2$ is a $2$-cell in $B_2$. Composition of
   737	morphisms in the fibre composes the underlying $\Seg$-morphisms and pastes
   738	the $2$-cells. A composable triple is therefore a pair of fibre-morphisms
   739	$(g_{12}, \alpha_1) : (B_1, f_1) \to (B_2, f_2)$ and $(g_{23}, \alpha_2) :
   740	(B_2, f_2) \to (B_3, f_3)$.
   741	
   742	Take three objects in this fibre $O_i := (\mathrm{Par}, f_i)$, $i = 1, 2, 3$,
   743	where $\mathrm{Par}$ is the parallel pair, $f_1, f_2, f_3 \in \{a, b\}$ are
   744	the two parallel arrows in $\mathrm{Par}$, and connect them by fibre-morphisms
   745	with underlying $\Seg$-morphism $g_{12} = g_{23} := \id_\mathrm{Par}$.
   746	Then $\alpha_1 : f_1 \Rightarrow f_2$ and $\alpha_2 : f_2 \Rightarrow f_3$
   747	are $2$-cells in the parallel pair, which is non-Rezk: every
   748	morphism is invertible up to a $2$-cell, but distinct invertible morphisms
   749	need not be propositionally equal.
   750	
   751	The composite $\alpha_2 \circ \alpha_1$ is the type of $2$-cells
   752	$f_1 \Rightarrow f_3$. If $f_1 = f_3 \in \{a\}$ and $f_2 \in \{b\}$, then
   753	$\alpha_1 : a \Rightarrow b$ and $\alpha_2 : b \Rightarrow a$, and the
   754	composite is a $2$-cell $a \Rightarrow a$. The space of such
   755	$2$-cells in the parallel pair includes $\mathrm{id}_a$ and the non-trivial
   756	$\beta := \alpha_2 \circ \alpha_1$. Both inhabit the same Hom-cell type
   757	$\mathsf{ArrType}(\mathrm{Par})_{a, a}$ but are not definitionally equal.
   758	Hence the type
   759	\[
   760	\sum_{\gamma : \alpha_1 \cdot \alpha_2} \mathrm{Hom\text{-}cell}(\alpha_1, \alpha_2; \gamma)
   761	\]
   762	has at least two distinct elements ($\id_a$ and $\beta$). It is therefore not
   763	contractible, so $\widetilde{\Seg}_{\twoI}$ is not Segal.
   764	\end{proof}
   765	
   766	\subsection{Proof of the no-go theorem}
   767	
   768	\begin{proof}[Proof of \cref{thm:nogo}]
   769	Suppose $\mathcal{P}$ is a proof of \textbf{DU-Seg} of the GWB four-step
   770	shape. Step (3) requires a fibrewise hypothesis $H$ that lets the GWB Lemma~5.7
   771	analogue go through. We argue that any such $H$ must imply the fibre is
   772	discrete.
   773	
   774	The role of \cref{lem:gwb-5-7} in GWB is to provide a \emph{contractibility-up-to-fibre}
   775	witness so that the inverse construction at each fibre is a well-defined element
   776	rather than a relation. Concretely, GWB use that the fibre is closed under
   777	finite limits in the discrete sub-universe of \TTT. Closure under finite limits
   778	in a sub-universe $\mathcal{V} \subseteq \U$ requires $\mathcal{V}$ to be
   779	$0$-truncated relative to its ambient universe (because finite limits in a
   780	$1$-truncated universe carry $1$-coherent obligations that the $0$-coherent
   781	modal apparatus of \TTT cannot supply); this $0$-truncation property is exactly
   782	the discreteness condition. In other words, $\Spc \subseteq \U$ inherits
   783	finite-limit closure precisely because $\Spc$ is $0$-truncated.
   784	
   785	The substitution of $\Spc$ by $\Seg$ would replace $\mathcal{V} = \Spc$ by
   786	$\mathcal{V} = \Seg$. But $\Seg$ is in general $2$-truncated, not
   787	$0$-truncated, in \TTT. Hence the analogue of \cref{lem:gwb-5-7} requires
   788	either (i) the fibre to be exactly discrete --- in which case the proof
   789	collapses to the GWB case and proves only \textbf{DU-Spc}, not
   790	\textbf{DU-Seg} --- or (ii) the four \TTT modalities to suffice for
   791	globalising data that is non-discrete in the fibre. Possibility (ii) is
   792	ruled out by the following sub-argument:
   793	
   794	\medskip\textbf{Sub-claim:} the four \TTT modalities $(\flat, \sharp, \Disc,
   795	\op)$ cannot internalise the Segal predicate $\isSegal$.
   796	
   797	We make this precise via the following coherence-level notion.
   798	
   799	\begin{definition}[$n$-coherent modality, after \cite{GWB2024,RiehlShulman}]\label{def:n-coherent}
   800	A modality $\mu : \U \to \U$ in \STT or \TTT is \emph{$n$-coherent} if its
   801	action on the universe is determined by its restriction to the $n$-truncated
   802	sub-universe $\U^{\leq n}$, in the following sense: for every type $A : \U$
   803	and every truncation level $k > n$, the equality
   804	$\mu(A) =_{\U} \mu(\tau_n A)$ holds definitionally, where $\tau_n$ is the
   805	$n$-truncation modality. Equivalently, $\mu$ factors through $\tau_n$ in the
   806	modal-type-theoretic sense of~\cite[Section~2.2]{GWB2024}.
   807	\end{definition}
   808	
   809	A $0$-coherent modality is one whose action on a type $A$ depends only on
   810	$A$'s set of path-components $\tau_0 A$.
   811	
   812	\begin{lemma}[GWB modalities are $0$-coherent, \textbf{[Theorem]}]\label{lem:gwb-0-coh}
   813	Each of the modalities $\flat, \sharp, \Disc, \op$ is $0$-coherent in the
   814	sense of \cref{def:n-coherent}.
   815	\end{lemma}
   816	
   817	\begin{proof}
   818	The discreteness modality $\Disc$ factors through $\tau_0$ by
   819	construction~\cite[Definition~3.4]{GWB2024}: $\Disc(A) := \tau_0 A$
   820	considered as a discrete object. The opposite modality $\op$ is the action
   821	$A \mapsto A^{\op}$, which on a $1$-truncated $A$ swaps source and target
   822	of $1$-cells; on a $0$-truncated $A$ it is the identity. Hence $\op$
   823	restricted to $\U^{\leq 0}$ is the identity, and the
   824	$\op$-action on a non-truncated type is determined by post-composition with
   825	the $\Disc$-truncation, which factors through $\tau_0$. The crisp modality
   826	$\flat$ and the sharp modality $\sharp$ are characterised in
   827	\cite[Sections~3.2--3.3]{GWB2024} as adjoint to $\Disc$ in a way that
   828	factors through $\tau_0$: $\flat$ is the right adjoint to $\Disc$, and
   829	$\sharp$ is the left. Both adjoints inherit the $\tau_0$-factorisation by
   830	the universal property.
   831	\end{proof}
   832	
   833	\begin{lemma}[$\isSegal$ is $1$-coherent, \textbf{[Theorem]}]\label{lem:segal-1-coh}
   834	The Segal predicate $\isSegal : \U \to \U$ is not $0$-coherent;
   835	specifically, $\isSegal$ depends on the $1$-cell data of its argument and
   836	distinguishes the walking arrow $\twoI$ from the parallel pair $\mathrm{Par}$,
   837	which are $0$-equivalent (both have two path-components).
   838	\end{lemma}
   839	
   840	\begin{proof}
   841	Let $\twoI$ have objects $\{0,1\}$ and one non-identity arrow $0 \to 1$, and
   842	let $\mathrm{Par}$ have objects $\{0,1\}$ and two parallel arrows $a, b: 0
   843	\to 1$. Both are $0$-truncated to the two-point set, hence $\tau_0 \twoI =
   844	\tau_0 \mathrm{Par}$. However, $\isSegal(\twoI)$ holds (the only Hom-pair to
   845	compose is via identities, and the unique composable triple has a unique
   846	filler), while $\isSegal(\mathrm{Par})$ also holds but the witness is
   847	\emph{different}: the unique composite of $a$ followed by an identity is $a$,
   848	the unique composite of $b$ followed by an identity is $b$. The $1$-cell
   849	data --- the choice of $a$ vs.\ $b$ as the unique non-identity Hom --- is
   850	visible to $\isSegal$ but invisible to any $0$-coherent function on $\U$.
   851	Hence any $0$-coherent modality assigns the same value to $\twoI$ and
   852	$\mathrm{Par}$, but $\isSegal$ does not assign the same proof.
   853	\end{proof}
   854	
   855	\begin{corollary}[Failure to internalise]\label{cor:no-internalise}
   856	Any modality that internalises $\isSegal$ in the sense that its image
   857	satisfies the Segal predicate definitionally must be $\geq 1$-coherent. By
   858	\cref{lem:gwb-0-coh}, none of $\flat, \sharp, \Disc, \op$ qualifies. Hence the
   859	four GWB modalities cannot internalise the Segal predicate.
   860	\end{corollary}
   861	
   862	This proves the sub-claim. We can now finish the proof of \cref{thm:nogo}.
   863	
   864	Therefore $H$ in step (3) must imply the fibre is discrete. By the sub-claim,
   865	$H$ in particular implies $\widetilde{\Seg}_{\twoI}$ is discrete. This
   866	contradicts \cref{nogo:fibre-prelim}.
   867	
   868	We conclude: no $\mathcal{P}$ exists. Any proof of \textbf{DU-Seg} must use a
   869	$1$-coherent modality not present in the four GWB modalities, or must avoid the
   870	universal-coCartesian-fibration globalisation step entirely (e.g., by direct
   871	construction of the inverse on $\Seg$ without globalisation). The
   872	half-reduction of \cref{sec:half-reduction} below shows that
   873	Buchholtz--Gratzer cocompleteness (TYPES 2025) provides exactly such an
   874	alternative for one direction.
   875	\end{proof}
   876	
   877	\subsection{Discussion of the no-go theorem}
   878	
   879	\begin{remark}[What the no-go does not say]
   880	\Cref{thm:nogo} does not assert \textbf{DU-Seg} is false. It asserts
   881	\textbf{DU-Seg} cannot be proved within \TTT alone by the GWB four-step
   882	pattern. Three avenues remain open: (i) a proof using
   883	Buchholtz--Gratzer cocompleteness (\cref{sec:half-reduction} settles one
   884	direction); (ii) an extension of \TTT by a $1$-coherent ``$2$-discreteness''
   885	modality $\Disc^{(2)}$ that internalises a Segal-truncation level
   886	(no such modality is currently known); (iii) a non-fibre-based proof
   887	construction --- for instance, the synthetic Yoneda machinery
   888	of~\cite{Gratzer2025Yoneda} together with the
   889	$\infty$-category-of-$\infty$-categories construction of~\cite{InftyInfty2026}
   890	provides an internal universe of categories on which directed univalence
   891	holds tautologically; whether this implies \textbf{DU-Seg} requires further
   892	work.
   893	\end{remark}
   894	
   895	\begin{remark}[Relationship to Altenkirch--Neumann]
   896	The synthetic-1-categories framework of~\cite{AltenkirchNeumann2024}
   897	introduces a directed-J rule, which is a $1$-coherent extension of the
   898	identity-J rule. It is therefore an instance of route (ii). It does not
   899	currently target the full Segal universe of \TTT but only $1$-categories,
   900	i.e., the subuniverse $\Seg^{1\text{-}\mathrm{trunc}} \subseteq \Seg$. A
   901	positive resolution of \textbf{DU-1Seg} via Altenkirch--Neumann would not
   902	imply \textbf{DU-Seg} but would provide partial evidence for route (ii).
   903	\end{remark}
   904	
   905	\section{The half-reduction theorem}\label{sec:half-reduction}
   906	
   907	\subsection{The Riehl--Verity \texorpdfstring{$(\infty,1)$}{(infinity,1)}-cosmos and lax pullback}
   908	
   909	The Riehl--Verity formalism~\cite{RiehlVerity} treats $(\infty,1)$-categories
   910	model-independently as inhabitants of an $(\infty,1)$-cosmos $\mathcal{K}$.
   911	The cosmos for complete Segal spaces is $\mathcal{K}_{\CSS}$. The lax pullback
   912	of two morphisms $f : A \to C$ and $g : B \to C$ in a cosmos is the
   913	$(\infty,1)$-pullback
   914	\[
   915	A \times_C^{\mathrm{lax}} B := \{(a, b, \alpha) : a \in A, b \in B, \alpha : f(a) \to g(b) \text{ in } C\},
   916	\]
   917	mediated by a directed $2$-cell $\alpha$ rather than an equality.
   918	
   919	\subsection{Buchholtz--Gratzer cocompleteness}
   920	

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/oq3-directed-univalence.tex | sed -n '921,1280p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   921	\begin{theorem}[Buchholtz--Gratzer cocompleteness, \cite{BuchholtzGratzer2025}, \textbf{[Theorem]}]\label{thm:bg-cocomp}
   922	The Segal universe $\Seg$ is closed under small colimits computed pointwise
   923	in the underlying $\infty$-groupoid universe. Equivalently, the Segal universe
   924	is a cocomplete $(\infty,1)$-cosmos.
   925	\end{theorem}
   926	
   927	This was not available to Volume~III; Buchholtz and Gratzer presented it at
   928	TYPES 2025 and the result is now stable.
   929	
   930	\subsection{The half-reduction theorem}
   931	
   932	\begin{theorem}[Half-reduction, \textbf{[Theorem]}]\label{thm:half-reduction}
   933	\textbf{DU-Seg} implies that $\mathcal{K}_{\CSS}$ is closed under the lax
   934	pullback
   935	\[
   936	\Functor(\twoI, \mathcal{K}_{\CSS}) \;\to\; \mathcal{K}_{\CSS} \times \mathcal{K}_{\CSS}, \qquad (f : A \to B) \mapsto (A, B).
   937	\]
   938	\end{theorem}
   939	
   940	\begin{proof}
   941	Suppose \textbf{DU-Seg} holds: $\Hom_{\Seg}(A,B) \eqv \Functor(A, B)$ for all
   942	$A, B : \Seg$.
   943	
   944	The lax fibre of $(f : A \to B) \mapsto (A,B)$ at a pair $(A_0, B_0)$ is by
   945	definition the type
   946	\[
   947	L(A_0, B_0) := \{ (f : A_0 \to B_0,\ \alpha : \id \cdot \pi_A f = f \cdot \id) \}
   948	\eqv \Functor(A_0, B_0),
   949	\]
   950	since the $2$-cell datum $\alpha$ is canonically supplied by reflexivity for
   951	$\id$-pre/post-composition. By \textbf{DU-Seg}, $\Functor(A_0, B_0) \eqv
   952	\Hom_{\Seg}(A_0, B_0)$. Hence $L(A_0, B_0) \eqv \Hom_{\Seg}(A_0, B_0)$.
   953	
   954	It remains to show $\Hom_{\Seg}(A_0, B_0)$ is a complete Segal space, i.e.,
   955	an inhabitant of $\mathcal{K}_{\CSS}$. By Buchholtz--Gratzer
   956	cocompleteness~\cref{thm:bg-cocomp}, $\Seg$ is itself a Segal type closed
   957	under colimits. Hence $\Hom_{\Seg}(A_0, B_0)$ is a Segal type.
   958	
   959	\emph{Restriction to Rezk inputs.} The Hom-object between two Rezk-complete
   960	Segal types is Rezk-complete~\cite[Proposition~2.1.4]{RiehlVerity}, so the
   961	required closure of $\mathcal{K}_{\CSS}$ holds when restricted to inputs
   962	$A_0, B_0 : \Rezk$. Since $\mathcal{K}_{\CSS}$ is by definition the cosmos
   963	of Rezk-complete Segal types, this restriction is exactly the natural domain
   964	of the closure statement: the lax-pullback diagram in
   965	\cref{thm:half-reduction} takes $(A, B) \in \mathcal{K}_{\CSS}^2 = \Rezk^2$
   966	as input. For non-Rezk-complete input pairs, the closure question is
   967	ill-posed (the codomain $\mathcal{K}_{\CSS}^2$ is the Rezk universe), so the
   968	Rezk restriction is not a hypothesis but a re-statement of the cosmos
   969	indexing.
   970	
   971	Hence $\Hom_{\Seg}(A_0, B_0) \in \mathcal{K}_{\CSS}$ on the relevant
   972	domain, so $L(A_0, B_0) \in \mathcal{K}_{\CSS}$. This is exactly the
   973	closure under the lax pullback in question.
   974	\end{proof}
   975	
   976	\begin{remark}[Rezk vs.\ Segal restriction]\label{rmk:rezk-vs-segal}
   977	The proof above establishes \emph{cosmos closure}, which is the natural
   978	statement: $\mathcal{K}_{\CSS}$ is by definition the cosmos of Rezk-complete
   979	Segal types and the lax pullback in \cref{thm:half-reduction} is the cosmos
   980	operation on $\mathcal{K}_{\CSS}^2$. The forward implication
   981	\textbf{DU-Seg} $\Rightarrow$ closure of $\mathcal{K}_{\CSS}$ thus uses
   982	\textbf{DU-Seg} on Rezk inputs only. Whether the full \textbf{DU-Seg}
   983	(non-Rezk inputs included) yields a stronger closure on a larger Segal
   984	cosmos is a sub-question subsumed by \cref{prob:rezk}.
   985	\end{remark}
   986	
   987	\begin{remark}[Why this was not provable in Volume III]
   988	Volume~III lacked Buchholtz--Gratzer cocompleteness. Without
   989	\cref{thm:bg-cocomp}, the step ``$\Seg$ is itself a Segal type closed under
   990	colimits'' is not available; the half-reduction proof breaks at that point.
   991	The half-reduction is therefore Volume~IV's first genuinely new result.
   992	\end{remark}
   993	
   994	\subsection{The reverse direction}\label{sec:reverse-direction}
   995	
   996	The reverse direction --- closure $\Rightarrow$ \textbf{DU-Seg} --- remains
   997	open. We sketch the obstruction.
   998	
   999	\begin{problem}[\textbf{[Open]}]\label{prob:reverse-reduction}
  1000	Suppose $\mathcal{K}_{\CSS}$ is closed under the lax pullback of
  1001	\cref{thm:half-reduction}. Does \textbf{DU-Seg} hold?
  1002	\end{problem}
  1003	
  1004	\paragraph{What the reverse direction would need.}
  1005	Closure of $\mathcal{K}_{\CSS}$ under the lax pullback gives that the type
  1006	$L(A,B) \eqv \Functor(A,B)$ is itself a complete Segal space. The
  1007	\emph{principal} obstruction is to identify $L(A,B)$ with $\Hom_{\Seg}(A,B)$:
  1008	the cosmos closure provides a complete Segal space, but the equivalence to
  1009	$\Hom_{\Seg}$ specifically requires a synthetic Yoneda lemma that decodes
  1010	lax fibres in $\mathcal{K}_{\CSS}$ as Hom-spaces in $\Seg$.
  1011	
  1012	\paragraph{The Gratzer--Weinberger--Buchholtz Yoneda lemma.}
  1013	The Yoneda embedding has been formalised in \STT
  1014	in~\cite{Gratzer2025Yoneda}: the universal property of presheaf categories,
  1015	adjunctions, Kan extensions, and Quillen's Theorem A all hold synthetically.
  1016	In particular, this gives a Yoneda principle inside \STT: any complete Segal
  1017	space embedds into its presheaf category fully faithfully. What is missing is
  1018	the analogous statement \emph{across} \STT and the cosmos $\mathcal{K}_{\CSS}$:
  1019	the cosmos lax fibres should agree with the \STT $\Hom$-spaces. This is the
  1020	content of the \emph{cosmos-internal} Yoneda lemma, which is not currently in
  1021	the literature.
  1022	
  1023	\paragraph{Conjectural completion.}
  1024	
  1025	\begin{conjecture}[Cosmos-internal Yoneda, \textbf{[Conjectural]}]\label{conj:cosmos-yoneda}
  1026	For any $A, B \in \mathcal{K}_{\CSS}$, the lax fibre of
  1027	$\Functor(\twoI, \mathcal{K}_{\CSS}) \to \mathcal{K}_{\CSS}^2$ at $(A, B)$ is
  1028	equivalent, as a complete Segal space, to $\Hom_{\Seg}(A, B)$ where the
  1029	right-hand side is the \STT-internal Hom-type.
  1030	\end{conjecture}
  1031	
  1032	\Cref{conj:cosmos-yoneda} would imply, by composition with
  1033	\cref{thm:half-reduction}'s identification, that closure under lax pullback
  1034	implies $\Hom_{\Seg}(A,B) \eqv \Functor(A,B)$, i.e., \textbf{DU-Seg}.
  1035	
  1036	We do not prove \cref{conj:cosmos-yoneda}. Its proof would be the natural
  1037	target of a follow-up paper using the Yoneda machinery
  1038	of~\cite{Gratzer2025Yoneda}; by the no-go theorem, such a proof must use
  1039	$1$-coherent infrastructure that is not the four GWB modalities.
  1040	
  1041	\section{The synthetic representation-theoretic corollary}\label{sec:rep-theory}
  1042	
  1043	We state and prove the corollary advertised in the abstract.
  1044	
  1045	\subsection{Directed group objects and smooth representations}
  1046	
  1047	\begin{definition}[Directed group object]\label{def:dir-group}
  1048	A \emph{directed group object} in \STT is a Rezk type $G$ together with a
  1049	unit $e : G$, a multiplication $m : G \times G \to G$, and inverse data
  1050	$i : G \to G$, satisfying associativity, unit and inverse axioms expressed as
  1051	contractibility of certain filler types.
  1052	\end{definition}
  1053	
  1054	The standard examples are $\mathrm{GL}(n, \Q_p)$, $\mathrm{GL}(n, \mathbb{A}_{\Q})$,
  1055	treated as directed group objects in the Segal universe by means of the HIIT
  1056	constructions of Volume~II Part~VI~\cite{VolII-Langlands}.
  1057	
  1058	\begin{definition}[Smooth representation]\label{def:smooth-rep}
  1059	A \emph{smooth representation} of $G$ is a Rezk-Segal-type $V$ together with
  1060	an action morphism $\rho : G \times V \to V$ in $\Seg$ satisfying the action
  1061	axioms (compatibility with $m$ and $e$ up to coherent $2$-cells).
  1062	The universe of smooth representations of $G$ is
  1063	$\mathsf{Rep}_{\mathrm{sm}}(G) := \sum_{V : \Rezk} (G \times V \to V \text{ satisfying action axioms})$.
  1064	\end{definition}
  1065	
  1066	\subsection{The corollary}
  1067	
  1068	\begin{corollary}[Directed structure-identity for smooth representations,
  1069	\textbf{[Theorem]}]\label{cor:rep-theory}
  1070	Suppose \textbf{DU-Seg} holds. Then $\mathsf{Rep}_{\mathrm{sm}}(G)$ satisfies a
  1071	directed structure-identity principle: for any two smooth representations
  1072	$(V, \rho)$ and $(V', \rho')$,
  1073	\[
  1074	\Hom_{\mathsf{Rep}_{\mathrm{sm}}(G)}((V,\rho), (V',\rho')) \;\eqv\;
  1075	\mathsf{Intertwiner}((V,\rho), (V',\rho')),
  1076	\]
  1077	where the right-hand side is the $\Seg$-type of $G$-equivariant directed maps.
  1078	\end{corollary}
  1079	
  1080	\begin{proof}
  1081	$\mathsf{Rep}_{\mathrm{sm}}(G)$ is a sub-Rezk-type of the slice $\Seg/G$. By
  1082	\textbf{DU-Seg} applied to this sub-universe, the directed Hom-type of the
  1083	sub-universe agrees with the functor type, restricted to the action-preserving
  1084	sub-functors. Action-preserving sub-functors are exactly intertwiners. Hence
  1085	the equivalence.
  1086	\end{proof}
  1087	
  1088	\subsection{The no-go theorem applied to the corollary}
  1089	
  1090	\begin{corollary}[Rep-theoretic corollary requires non-GWB
  1091	machinery, \textbf{[Theorem]}]\label{cor:no-go-rep}
  1092	\Cref{cor:rep-theory} cannot be derived within \TTT alone using the GWB
  1093	four-step pattern.
  1094	\end{corollary}
  1095	
  1096	\begin{proof}
  1097	By \cref{thm:nogo}, no proof of \textbf{DU-Seg} of the GWB shape exists. The
  1098	proof of \cref{cor:rep-theory} uses \textbf{DU-Seg}; hence by contrapositive,
  1099	the corollary requires $1$-coherent modal infrastructure beyond the four GWB
  1100	modalities.
  1101	\end{proof}
  1102	
  1103	\subsection{What the corollary actually says}
  1104	
  1105	In conventional terms, \cref{cor:rep-theory} says: under \textbf{DU-Seg}, the
  1106	synthetic universe of smooth representations of $G$ has a directed
  1107	structure-identity principle whose proof must use either Buchholtz--Gratzer
  1108	cocompleteness or a not-yet-defined modality. Volume~V will examine which
  1109	specific representation-theoretic constructions (cusp forms, Eisenstein series,
  1110	local Langlands correspondence) require which infrastructure.
  1111	
  1112	\section{Implementation: \rzk{}, Lean~4, Haskell}\label{sec:implementation}
  1113	
  1114	\subsection{The \rzk{} formalisation}
  1115	
  1116	The directory \texttt{rzk/oq3-directed-univalence/} contains literate \rzk{}
  1117	files implementing:
  1118	\begin{itemize}
  1119	\item \texttt{Segal.rzk.md}: the Segal predicate $\isSegal$ and the Hom-type
  1120	in \STT syntax, following~\cite{Kudasov2024} and the
  1121	\texttt{rzk-lang/sHoTT} library;
  1122	\item \texttt{Main.rzk.md}: the precise statement of \cref{thm:nogo} as a
  1123	typed proposition (proof body left as a TODO awaiting Buchholtz--Gratzer
  1124	cocompleteness in \rzk{}).
  1125	\end{itemize}
  1126	
  1127	The \rzk{} type-checker is at version 0.7.0 as of May 2026; not all of
  1128	Buchholtz--Gratzer cocompleteness is yet formalised in \rzk{}, so we
  1129	deliberately leave the proof body as a TODO and provide only the precise
  1130	type-level statement. The finite-Segal directed-univalence theorem
  1131	(\cref{thm:fin-dir-univ}) admits a complete \rzk{} proof for finite
  1132	cardinalities, given by an explicit case split.
  1133	
  1134	\subsection{The Lean~4 shadow}
  1135	
  1136	The file \texttt{lean/Oq3DirectedUnivalence.lean} contains:
  1137	\begin{itemize}
  1138	\item A finite-Segal toy theorem at the level of Lean 4 (the same
  1139	finite-shadow content as Volume~III, importable from a clean Mathlib build);
  1140	\item The half-reduction theorem (\cref{thm:half-reduction}) stated as a
  1141	target with explicit \texttt{axiom} placeholders for the
  1142	$(\infty,1)$-cosmos infrastructure $\mathcal{K}_{\CSS}$ that Mathlib does
  1143	not yet host;
  1144	\item A \texttt{def} stub for the conjectural reverse-direction reduction
  1145	(\cref{conj:cosmos-yoneda});
  1146	\item A diagnostic record \texttt{noGoFibreCounterexample} encoding
  1147	\cref{nogo:fibre-prelim}.
  1148	\end{itemize}
  1149	
  1150	The file does not constitute a machine-verified proof of
  1151	\cref{thm:half-reduction}, only a structured statement-level Lean target.
  1152	The proof of \cref{thm:half-reduction} is text-level only.
  1153	
  1154	\subsection{The Haskell simulator}
  1155	
  1156	The directory \texttt{src/oq3-directed-univalence/} contains:
  1157	\begin{itemize}
  1158	\item \texttt{Core.hs}: the core finite Segal type API
  1159	(ported and refactored from Volume~III's \texttt{DirectedSegal.hs}).
  1160	The library example \texttt{walkingArrow} corresponds to $\twoI$, used in
  1161	\cref{thm:nogo}; \texttt{parallelPair} encodes the parallel-pair fibre
  1162	input.
  1163	\item \texttt{Properties.hs}: the Segal property check
  1164	(\texttt{isSegal}), functoriality (\texttt{isFunctor}), the cylinder
  1165	construction (\texttt{cylinderSegal}), and the fibre-Segal refinement
  1166	(\texttt{isFibreSegal}) used by the no-go witness.
  1167	\item \texttt{Proofs.hs}: the finite-case directed univalence checker
  1168	\texttt{checkFiniteDirectedUnivalence} (witness for
  1169	\cref{thm:fin-dir-univ}, defined on lines around the
  1170	``\texttt{Aggregate finite directed univalence witness}'' marker) and the
  1171	no-go witness \texttt{noGoWalkingArrowFibre} (witness for
  1172	\cref{nogo:fibre-prelim}, defined immediately under the
  1173	``\texttt{The no-go witness}'' header).
  1174	\item \texttt{Main.hs}: a runnable demo printing the report of
  1175	\cref{thm:fin-dir-univ} on a $6$-type test library and the no-go
  1176	diagnostic.
  1177	\end{itemize}
  1178	
  1179	The Haskell modules compile under \texttt{ghc -Wall -Wextra -Werror} and
  1180	\texttt{cabal build}.
  1181	
  1182	\section{Discussion}\label{sec:discussion}
  1183	
  1184	\subsection{What Volume IV adds beyond Volume III}
  1185	
  1186	Volume~III (paper slug \texttt{oq4-directed-univalence-non-discrete}) provided:
  1187	the GWB recap; four formulations; finite directed univalence; a no-go
  1188	\emph{observation} on the parallel-pair fibre; and a conjectural lax-pullback
  1189	reduction.
  1190	
  1191	Volume~IV adds:
  1192	\begin{enumerate}
  1193	\item Sharpening the no-go observation into a structural \emph{theorem}
  1194	(\cref{thm:nogo}): no GWB-pattern proof of \textbf{DU-Seg} exists in \TTT.
  1195	\item Proving the forward direction of the lax-pullback reduction
  1196	(\cref{thm:half-reduction}), using Buchholtz--Gratzer cocompleteness which
  1197	was not in Volume~III's literature.
  1198	\item A representation-theoretic corollary whose status (achievable under
  1199	\textbf{DU-Seg} but not within GWB) is determined by the no-go theorem.
  1200	\item A precise statement of the open reverse direction
  1201	(\cref{conj:cosmos-yoneda}).
  1202	\item An \rzk{} formalisation of the finite-Segal partial result.
  1203	\item A Lean~4 shadow whose verification target is
  1204	the half-reduction theorem.
  1205	\end{enumerate}
  1206	
  1207	\subsection{Three plausible scenarios for \textbf{DU-Seg}}
  1208	
  1209	The no-go theorem narrows the search space:
  1210	\begin{enumerate}
  1211	\item \textbf{DU-Seg} holds via \cref{conj:cosmos-yoneda} plus the
  1212	half-reduction; the proof uses Buchholtz--Gratzer cocompleteness in an
  1213	essential way.
  1214	\item \textbf{DU-Seg} holds via an extension of \TTT by a $1$-coherent
  1215	``$2$-discreteness'' modality. No such modality is currently in the
  1216	literature; \cite{AltenkirchNeumann2024} provides $1$-coherent infrastructure
  1217	for $1$-categories only.
  1218	\item \textbf{DU-Seg} fails. The no-go theorem does not preclude this.
  1219	\end{enumerate}
  1220	
  1221	In any of the three, the GWB four-step pattern is insufficient. The
  1222	half-reduction is consistent with all three.
  1223	
  1224	\subsection{Programmatic consequences}
  1225	
  1226	For OQ5 (analytic Langlands), the corollary
  1227	(\cref{cor:rep-theory},\cref{cor:no-go-rep}) implies that any HoTT-native
  1228	formulation of automorphic representations cannot reside in \TTT alone but
  1229	must include either Buchholtz--Gratzer cocompleteness or a not-yet-defined
  1230	modality. This is a sharper version of Volume~III's
  1231	gap analysis.
  1232	
  1233	For OQ1 (cubical $\zeta$), no direct dependency on directed univalence
  1234	exists; OQ1 is symmetric. The half-reduction is irrelevant.
  1235	
  1236	For OQ6 (RH as HoTT proposition), the proposition $\textsf{RH} := \prod_{s :
  1237	\mathbb{C}_c} \zeta(s) = 0 \to \mathsf{IsNonTrivial}(s) \to \mathrm{Re}(s) =
  1238	1/2$ is symmetric and does not depend on \textbf{DU-Seg}. The connection
  1239	arises only through OQ5.
  1240	
  1241	\section{Open problems}\label{sec:open}
  1242	
  1243	\begin{problem}[\textbf{[Open]} -- Full \textbf{DU-Seg}]\label{prob:seg-univ}
  1244	Prove or disprove $\funtohom_{\Seg} : \Hom_{\Seg}(A,B) \eqv \Functor(A,B)$ for
  1245	all $A, B : \Seg$. By \cref{thm:nogo}, the proof must use either
  1246	\cref{conj:cosmos-yoneda} or a $1$-coherent modal extension of \TTT.
  1247	\end{problem}
  1248	
  1249	\begin{problem}[\textbf{[Open]} -- Reverse reduction]\label{prob:reverse-2}
  1250	Prove \cref{conj:cosmos-yoneda}: cosmos closure plus a synthetic Yoneda
  1251	implies \textbf{DU-Seg}.
  1252	\end{problem}
  1253	
  1254	\begin{problem}[\textbf{[Open]} -- 2-discreteness modality]\label{prob:2-disc}
  1255	Construct a $1$-coherent modality $\Disc^{(2)}$ on \TTT that internalises
  1256	the Segal predicate. By \cref{thm:nogo}, such a modality (if it exists) would
  1257	unblock the GWB four-step pattern.
  1258	\end{problem}
  1259	
  1260	\begin{problem}[\textbf{[Open]} -- \textbf{DU-Rezk}]\label{prob:rezk}
  1261	Is \textbf{DU-Rezk} strictly weaker than \textbf{DU-Seg}? The Rezk-completion
  1262	functor $\Seg \to \Rezk$ is a localisation; \textbf{DU-Rezk} may be more
  1263	tractable.
  1264	\end{problem}
  1265	
  1266	\begin{problem}[\textbf{[Open]} -- $n$-truncated analogue]\label{prob:higher}
  1267	For each $n : \N$, the $n$-truncated analogue of \textbf{DU-Seg} restricts the
  1268	universe to $n$-truncated Segal types. For $n = 0$ it reduces to a univalence
  1269	statement for posets; \cref{thm:fin-dir-univ} settles a finite version.
  1270	For $n = 1$ it is \textbf{DU-1Seg}.
  1271	\end{problem}
  1272	
  1273	\section{Conclusion}\label{sec:conclusion}
  1274	
  1275	This paper makes four key contributions beyond the work in Volume~III. First, the
  1276	no-go observation on the parallel-pair fibre is now a structural \emph{theorem}
  1277	(\cref{thm:nogo}): no proof of \textbf{DU-Seg} can use the GWB four-step
  1278	pattern alone. Second, the forward direction of the lax-pullback reduction
  1279	is now a \emph{theorem} (\cref{thm:half-reduction}), enabled by
  1280	Buchholtz--Gratzer cocompleteness which Volume~III did not have. Third, the

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/oq3-directed-univalence.tex | sed -n '1281,1455p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
  1281	synthetic representation-theoretic corollary
  1282	(\cref{cor:rep-theory},\cref{cor:no-go-rep}) is precise, with its
  1283	infrastructure cost made explicit. Fourth, the open reverse direction is
  1284	sharpened into the cosmos-internal Yoneda conjecture
  1285	(\cref{conj:cosmos-yoneda}), which provides a clean target for Volume~V.
  1286	
  1287	The principal problem (\textbf{DU-Seg}) remains open. The fibre obstacle is no
  1288	longer mysterious; it is structurally identified, with a precise account of what
  1289	machinery would be needed to bypass it. We argue that this is the right
  1290	response to Volume~IV's mandate to ``upgrade observations into theorems'':
  1291	the no-go theorem and the half-reduction are exactly the two upgrades for
  1292	which the literature now suffices.
  1293	
  1294	\begin{thebibliography}{99}
  1295	
  1296	\bibitem{HoTTBook}
  1297	The Univalent Foundations Program,
  1298	\textit{Homotopy Type Theory: Univalent Foundations of Mathematics},
  1299	Institute for Advanced Study, Princeton, 2013.
  1300	\href{https://homotopytypetheory.org/book/}{homotopytypetheory.org/book}.
  1301	
  1302	\bibitem{Voevodsky}
  1303	V.~Voevodsky,
  1304	``Univalent foundations,''
  1305	Lecture at the Institute for Advanced Study, 2014.
  1306	
  1307	\bibitem{RiehlShulman}
  1308	E.~Riehl and M.~Shulman,
  1309	``A type theory for synthetic $\infty$-categories,''
  1310	\textit{Higher Structures} \textbf{1}(1):116--193, 2017. arXiv:1705.07442.
  1311	
  1312	\bibitem{GWB2024}
  1313	D.~Gratzer, J.~Weinberger, and U.~Buchholtz,
  1314	``Directed univalence in simplicial homotopy type theory,''
  1315	arXiv:2407.09146, 2024 (revised 2026).
  1316	
  1317	\bibitem{Gratzer2025Yoneda}
  1318	D.~Gratzer, J.~Weinberger, and U.~Buchholtz,
  1319	``The Yoneda embedding in simplicial type theory,''
  1320	arXiv:2501.13229; LICS 2025, doi:10.1109/LICS65433.2025.00017.
  1321	
  1322	\bibitem{BuchholtzGratzer2025}
  1323	U.~Buchholtz and D.~Gratzer,
  1324	``Cocompleteness in simplicial homotopy type theory,''
  1325	TYPES 2025, abstract and slides at
  1326	\href{https://ulrikbuchholtz.dk/types2025.pdf}{ulrikbuchholtz.dk/types2025.pdf}.
  1327	
  1328	\bibitem{InftyInfty2026}
  1329	D.~Gratzer, J.~Weinberger, and U.~Buchholtz,
  1330	``The $\infty$-category of $\infty$-categories in simplicial type theory,''
  1331	arXiv:2602.02218, 2026.
  1332	
  1333	\bibitem{AltenkirchNeumann2024}
  1334	J.~Neumann and T.~Altenkirch,
  1335	``Synthetic 1-categories in directed type theory,''
  1336	TYPES 2024, LIPIcs.TYPES.2024.7; arXiv:2410.19520.
  1337	
  1338	\bibitem{CisinskiNguyen2022}
  1339	D.-C.~Cisinski and H.~K.~Nguyen,
  1340	``The universal cocartesian fibration,''
  1341	arXiv:2210.08945, 2022.
  1342	
  1343	\bibitem{RiehlVerity}
  1344	E.~Riehl and D.~Verity,
  1345	\textit{Elements of $\infty$-Category Theory},
  1346	Cambridge Studies in Advanced Mathematics 194, Cambridge University Press, 2022.
  1347	
  1348	\bibitem{HTT}
  1349	J.~Lurie,
  1350	\textit{Higher Topos Theory},
  1351	Annals of Mathematics Studies 170, Princeton University Press, 2009.
  1352	
  1353	\bibitem{Bergner}
  1354	J.~E.~Bergner,
  1355	\textit{The Homotopy Theory of $(\infty,1)$-Categories},
  1356	London Mathematical Society Student Texts 90, Cambridge University Press, 2018.
  1357	
  1358	\bibitem{Shulman2019}
  1359	M.~Shulman,
  1360	``All $(\infty,1)$-toposes have strict univalent universes,''
  1361	arXiv:1904.07004, 2019.
  1362	
  1363	\bibitem{Rasekh2018}
  1364	N.~Rasekh,
  1365	``A theory of elementary higher toposes,''
  1366	arXiv:1805.03805, 2018.
  1367	
  1368	\bibitem{Kudasov2024}
  1369	N.~Kudasov, E.~Riehl, and J.~Weinberger,
  1370	``Formalizing the $\infty$-categorical Yoneda lemma,''
  1371	CPP 2024; arXiv:2309.08340.
  1372	
  1373	\bibitem{rzk}
  1374	N.~Kudasov \emph{et al.},
  1375	``rzk: an experimental proof assistant for synthetic $\infty$-categories,''
  1376	software, available at \texttt{https://github.com/rzk-lang/rzk}, version 0.7.0,
  1377	accessed May 2026.
  1378	
  1379	\bibitem{Buchholtz2025Universes}
  1380	U.~Buchholtz and D.~Gratzer,
  1381	``Universes in simplicial type theory,''
  1382	preprint, 2025; available at
  1383	\href{https://ulrikbuchholtz.dk/universes-in-simplicial-type-theory.pdf}%
  1384	{ulrikbuchholtz.dk/universes-in-simplicial-type-theory.pdf}.
  1385	
  1386	\bibitem{VolII-Directed}
  1387	The YonedaAI Collaboration,
  1388	``Directed univalence: from Riehl--Shulman to a complete principle,''
  1389	GrokRxiv:2026.05.directed-univalence (Volume~II Part~V).
  1390	
  1391	\bibitem{VolII-Langlands}
  1392	The YonedaAI Collaboration,
  1393	``Toward HoTT-RH: Langlands and analytic number theory,''
  1394	GrokRxiv:2026.05.langlands-analytic-number-theory (Volume~II Part~VI).
  1395	
  1396	\bibitem{VolIII-OQ3}
  1397	The YonedaAI Collaboration,
  1398	``Toward directed univalence for non-discrete types: a partial programme and
  1399	no-go observations,''
  1400	Volume~III paper for OQ3 (filed under the legacy slug
  1401	\texttt{oq4-directed-univalence-non-discrete} in Volume~III's directory
  1402	layout; renumbered to OQ3 from Volume~IV onward as discussed in
  1403	\cref{sec:intro}).
  1404	GrokRxiv:2026.05.oq4-directed-univalence-non-discrete.
  1405	
  1406	\bibitem{VolIII-OQ5}
  1407	The YonedaAI Collaboration,
  1408	``An $(\infty,1)$-topos for analytic Langlands: automorphic representations and
  1409	condensed mathematics,''
  1410	GrokRxiv:2026.05.oq5-infinity-topos-analytic-langlands (Volume~III).
  1411	
  1412	\bibitem{ClausenScholze2019}
  1413	D.~Clausen and P.~Scholze,
  1414	``Lectures on condensed mathematics,''
  1415	Lecture notes, University of Bonn, 2019.
  1416	
  1417	\bibitem{LightCondensed2025}
  1418	P.~Scholze,
  1419	``Light condensed sets,'' lecture notes, ongoing.
  1420	
  1421	\bibitem{Booij2020}
  1422	A.~B.~Booij,
  1423	\textit{Analysis in Univalent Type Theory},
  1424	PhD thesis, University of Birmingham, 2020.
  1425	
  1426	\bibitem{Mortberg2024}
  1427	J.~Dor\'{e}, E.~Cavallo, and A.~M\"{o}rtberg,
  1428	``Automating boundary filling in cubical Agda,''
  1429	FSCD 2024; arXiv:2402.12169.
  1430	
  1431	\end{thebibliography}
  1432	
  1433	\end{document}

exec
/usr/local/bin/zsh -lc "rg -n '\\\\label\\{|\\\\(C|c)ref\\{|\\\\ref\\{|\\\\cite\\{|\\\\bibitem\\{' papers/latex/oq3-directed-univalence.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
143:The directed univalence theorem of Gratzer, Weinberger and Buchholtz~\cite{GWB2024}
157:This paper resolves both. We prove a \emph{no-go theorem} (\cref{thm:nogo})
165:lax-pullback reduction conjecture as a theorem (\cref{thm:half-reduction}); we
191:\section{Introduction}\label{sec:intro}
195:Voevodsky's univalence axiom~\cite{HoTTBook} is symmetric: for any types $A, B :\U$
201:Riehl--Shulman simplicial type theory (\STT)~\cite{RiehlShulman} introduces a
204:the universe itself. Gratzer, Weinberger and Buchholtz~\cite{GWB2024} (henceforth
215:The Volume~III paper~\cite{VolIII-OQ3} formulated the natural extension to
216:Segal types (Problem~\ref{prob:seg-univ} below), proved it for finite Segal
229:\paragraph{No-go theorem (\cref{thm:nogo}).}
241:\paragraph{Half-reduction theorem (\cref{thm:half-reduction}).}
245:\cite{BuchholtzGratzer2025} which was not available to Volume~III. The reverse
247:\cref{sec:reverse-direction} the precise infrastructure that would settle it,
250:\emph{et al.}~\cite{Gratzer2025Yoneda}.
252:\paragraph{Synthetic representation-theoretic corollary (\cref{cor:rep-theory}).}
283:\HoTT~\cite{VolIII-OQ5}. The no-go theorem of \cref{thm:nogo} therefore has
286:\cref{thm:half-reduction}, or it must extend \TTT by a new modality. Either
291:\Cref{sec:framework} fixes the type-theoretic setting, recapping \STT,
294:\Cref{sec:formulations} states the four candidate directed-univalence
295:principles and proves the necessary-agreement proposition. \Cref{sec:finite}
298:a corrected functoriality clause in case~5 of the cylinder Lemma). \Cref{sec:nogo}
299:contains the no-go theorem (\cref{thm:nogo}) and a discussion of which
301:\Cref{sec:half-reduction} contains the half-reduction theorem
302:(\cref{thm:half-reduction}) using Buchholtz--Gratzer cocompleteness.
303:\Cref{sec:rep-theory} states the representation-theoretic corollary.
304:\Cref{sec:reverse-direction} discusses the open reverse direction.
305:\Cref{sec:implementation} describes the \rzk{}, Lean~4, and Haskell artefacts.
306:\Cref{sec:discussion} contains discussion. \Cref{sec:conclusion} concludes.
313:\cref{tab:stratification}.
317:\caption{Stratification of the results in this paper.}\label{tab:stratification}
322:GWB recap (\cref{thm:gwb-recap}) & \ref{sec:framework} & \textbf{[Theorem]} (cite GWB 2024) \\
323:Necessary condition (\cref{prop:nec}) & \ref{sec:formulations} & \textbf{[Theorem]} \\
324:Finite directed univalence (\cref{thm:fin-dir-univ}) & \ref{sec:finite} & \textbf{[Theorem]} \\
325:No-go theorem (\cref{thm:nogo}) & \ref{sec:nogo} & \textbf{[Theorem]} (this paper) \\
326:Half-reduction (\cref{thm:half-reduction}) & \ref{sec:half-reduction} & \textbf{[Theorem]} (this paper) \\
327:Rep-theoretic corollary (\cref{cor:rep-theory}) & \ref{sec:rep-theory} & \textbf{[Theorem]} \\
328:Reverse reduction & \ref{sec:reverse-direction} & \textbf{[Open]} \\
329:Full directed univalence (\cref{prob:seg-univ}) & \ref{sec:open} & \textbf{[Open]} \\
334:\section{Mathematical Framework: \STT, \TTT, and the GWB recap}\label{sec:framework}
338:We work in Riehl--Shulman's simplicial type theory \STT~\cite{RiehlShulman}
339:extended by the modal apparatus of GWB~\cite{GWB2024}. \STT augments
354:\begin{definition}[Hom-type]\label{def:hom-type}
364:\begin{definition}[Segal type]\label{def:segal}
373:\begin{definition}[Rezk type]\label{def:rezk}
382:$(\infty,1)$-categories~\cite{RiehlShulman,Bergner}.
390:\begin{definition}[Discrete type, GWB Definition~3.4]\label{def:discrete}
401:\begin{theorem}[GWB 2024, directed univalence for $\Spc$, \textbf{[Theorem]}]\label{thm:gwb-recap}
409:\begin{proof}[Proof structure (after~\cite{GWB2024}, with steps annotated)]
420:(in the sense of Cisinski--Nguyen~\cite{CisinskiNguyen2022}) is discrete;
428:\Cref{thm:nogo} below makes precise that step~(GWB-3), and only step~(GWB-3),
433:\begin{definition}[Segal universe]\label{def:seg-universe}
447:defined by extension along $\twoI$ as in \cref{def:hom-type}. The
449:Buchholtz--Gratzer~\cite{BuchholtzGratzer2025} guarantees $\Seg$ is itself
453:\section{Formulations of directed univalence beyond the discrete}\label{sec:formulations}
457:\begin{definition}[$\Spc$-directed univalence, the GWB theorem]\label{def:du-spc}
462:\begin{definition}[$1$-Segal directed univalence]\label{def:du-1seg}
470:\begin{definition}[Segal directed univalence]\label{def:du-seg}
478:\begin{definition}[Rezk directed univalence]\label{def:du-rezk}
488:and \textbf{DU-Rezk} is a sub-statement of \textbf{DU-Seg}. GWB~\cite{GWB2024}
493:\begin{proposition}[Necessary agreement, \textbf{[Theorem]}]\label{prop:nec}
529:\section{The finite-Segal partial theorem}\label{sec:finite}
538:\begin{definition}[Finite Segal type]\label{def:finite-segal}
546:comprises Segal types satisfying \cref{def:finite-segal}.
552:\cref{thm:nogo} below.
562:\begin{theorem}[Finite directed univalence, \textbf{[Theorem]}]\label{thm:fin-dir-univ}
577:\cref{def:hom-type}, a term $p : \prod_{t:\twoI} \Seg^{\mathrm{fin}}$ with
615:\begin{lemma}[Mapping-cylinder Segal, \textbf{[Theorem]}]\label{lem:cyl-segal}
663:the case-split is a valid extension. (\Cref{rmk:piecewise} of Volume~III
678:The Haskell simulator (\cref{sec:implementation}) verifies the bijection on a
683:\begin{remark}[On the strength of \cref{thm:fin-dir-univ}]\label{rmk:fin-strength}
689:\section{The no-go theorem}\label{sec:nogo}
695:\begin{definition}[Fibre-rank]\label{def:fibre-rank}
701:\begin{theorem}[GWB pattern is not Segal-extensible, \textbf{[Theorem]}]\label{thm:nogo}
709:that enables \cref{lem:gwb-5-7}-style globalisation;
713:(\cref{def:fibre-rank}), the fibre $\widetilde{\Seg}_A$ is discrete.
716:\cref{nogo:fibre-prelim} proves that $\widetilde{\Seg}_{\twoI}$ is
725:\textbf{[Theorem]}]\label{nogo:fibre-prelim}
768:\begin{proof}[Proof of \cref{thm:nogo}]
774:The role of \cref{lem:gwb-5-7} in GWB is to provide a \emph{contractibility-up-to-fibre}
787:$0$-truncated, in \TTT. Hence the analogue of \cref{lem:gwb-5-7} requires
799:\begin{definition}[$n$-coherent modality, after \cite{GWB2024,RiehlShulman}]\label{def:n-coherent}
812:\begin{lemma}[GWB modalities are $0$-coherent, \textbf{[Theorem]}]\label{lem:gwb-0-coh}
814:sense of \cref{def:n-coherent}.
833:\begin{lemma}[$\isSegal$ is $1$-coherent, \textbf{[Theorem]}]\label{lem:segal-1-coh}
855:\begin{corollary}[Failure to internalise]\label{cor:no-internalise}
858:\cref{lem:gwb-0-coh}, none of $\flat, \sharp, \Disc, \op$ qualifies. Hence the
862:This proves the sub-claim. We can now finish the proof of \cref{thm:nogo}.
866:contradicts \cref{nogo:fibre-prelim}.
872:half-reduction of \cref{sec:half-reduction} below shows that
880:\Cref{thm:nogo} does not assert \textbf{DU-Seg} is false. It asserts
883:Buchholtz--Gratzer cocompleteness (\cref{sec:half-reduction} settles one
888:of~\cite{Gratzer2025Yoneda} together with the
889:$\infty$-category-of-$\infty$-categories construction of~\cite{InftyInfty2026}
896:The synthetic-1-categories framework of~\cite{AltenkirchNeumann2024}
905:\section{The half-reduction theorem}\label{sec:half-reduction}
909:The Riehl--Verity formalism~\cite{RiehlVerity} treats $(\infty,1)$-categories
921:\begin{theorem}[Buchholtz--Gratzer cocompleteness, \cite{BuchholtzGratzer2025}, \textbf{[Theorem]}]\label{thm:bg-cocomp}
932:\begin{theorem}[Half-reduction, \textbf{[Theorem]}]\label{thm:half-reduction}
956:cocompleteness~\cref{thm:bg-cocomp}, $\Seg$ is itself a Segal type closed
965:\cref{thm:half-reduction} takes $(A, B) \in \mathcal{K}_{\CSS}^2 = \Rezk^2$
976:\begin{remark}[Rezk vs.\ Segal restriction]\label{rmk:rezk-vs-segal}
979:Segal types and the lax pullback in \cref{thm:half-reduction} is the cosmos
984:cosmos is a sub-question subsumed by \cref{prob:rezk}.
989:\cref{thm:bg-cocomp}, the step ``$\Seg$ is itself a Segal type closed under
994:\subsection{The reverse direction}\label{sec:reverse-direction}
999:\begin{problem}[\textbf{[Open]}]\label{prob:reverse-reduction}
1001:\cref{thm:half-reduction}. Does \textbf{DU-Seg} hold?
1014:in~\cite{Gratzer2025Yoneda}: the universal property of presheaf categories,
1025:\begin{conjecture}[Cosmos-internal Yoneda, \textbf{[Conjectural]}]\label{conj:cosmos-yoneda}
1032:\Cref{conj:cosmos-yoneda} would imply, by composition with
1033:\cref{thm:half-reduction}'s identification, that closure under lax pullback
1036:We do not prove \cref{conj:cosmos-yoneda}. Its proof would be the natural
1038:of~\cite{Gratzer2025Yoneda}; by the no-go theorem, such a proof must use
1041:\section{The synthetic representation-theoretic corollary}\label{sec:rep-theory}
1047:\begin{definition}[Directed group object]\label{def:dir-group}
1056:constructions of Volume~II Part~VI~\cite{VolII-Langlands}.
1058:\begin{definition}[Smooth representation]\label{def:smooth-rep}
1069:\textbf{[Theorem]}]\label{cor:rep-theory}
1091:machinery, \textbf{[Theorem]}]\label{cor:no-go-rep}
1092:\Cref{cor:rep-theory} cannot be derived within \TTT alone using the GWB
1097:By \cref{thm:nogo}, no proof of \textbf{DU-Seg} of the GWB shape exists. The
1098:proof of \cref{cor:rep-theory} uses \textbf{DU-Seg}; hence by contrapositive,
1105:In conventional terms, \cref{cor:rep-theory} says: under \textbf{DU-Seg}, the
1112:\section{Implementation: \rzk{}, Lean~4, Haskell}\label{sec:implementation}
1120:in \STT syntax, following~\cite{Kudasov2024} and the
1122:\item \texttt{Main.rzk.md}: the precise statement of \cref{thm:nogo} as a
1131:(\cref{thm:fin-dir-univ}) admits a complete \rzk{} proof for finite
1140:\item The half-reduction theorem (\cref{thm:half-reduction}) stated as a
1145:(\cref{conj:cosmos-yoneda});
1147:\cref{nogo:fibre-prelim}.
1151:\cref{thm:half-reduction}, only a structured statement-level Lean target.
1152:The proof of \cref{thm:half-reduction} is text-level only.
1161:\cref{thm:nogo}; \texttt{parallelPair} encodes the parallel-pair fibre
1169:\cref{thm:fin-dir-univ}, defined on lines around the
1172:\cref{nogo:fibre-prelim}, defined immediately under the
1175:\cref{thm:fin-dir-univ} on a $6$-type test library and the no-go
1182:\section{Discussion}\label{sec:discussion}
1194:(\cref{thm:nogo}): no GWB-pattern proof of \textbf{DU-Seg} exists in \TTT.
1196:(\cref{thm:half-reduction}), using Buchholtz--Gratzer cocompleteness which
1201:(\cref{conj:cosmos-yoneda}).
1211:\item \textbf{DU-Seg} holds via \cref{conj:cosmos-yoneda} plus the
1216:literature; \cite{AltenkirchNeumann2024} provides $1$-coherent infrastructure
1227:(\cref{cor:rep-theory},\cref{cor:no-go-rep}) implies that any HoTT-native
1241:\section{Open problems}\label{sec:open}
1243:\begin{problem}[\textbf{[Open]} -- Full \textbf{DU-Seg}]\label{prob:seg-univ}
1245:all $A, B : \Seg$. By \cref{thm:nogo}, the proof must use either
1246:\cref{conj:cosmos-yoneda} or a $1$-coherent modal extension of \TTT.
1249:\begin{problem}[\textbf{[Open]} -- Reverse reduction]\label{prob:reverse-2}
1250:Prove \cref{conj:cosmos-yoneda}: cosmos closure plus a synthetic Yoneda
1254:\begin{problem}[\textbf{[Open]} -- 2-discreteness modality]\label{prob:2-disc}
1256:the Segal predicate. By \cref{thm:nogo}, such a modality (if it exists) would
1260:\begin{problem}[\textbf{[Open]} -- \textbf{DU-Rezk}]\label{prob:rezk}
1266:\begin{problem}[\textbf{[Open]} -- $n$-truncated analogue]\label{prob:higher}
1269:statement for posets; \cref{thm:fin-dir-univ} settles a finite version.
1273:\section{Conclusion}\label{sec:conclusion}
1277:(\cref{thm:nogo}): no proof of \textbf{DU-Seg} can use the GWB four-step
1279:is now a \emph{theorem} (\cref{thm:half-reduction}), enabled by
1282:(\cref{cor:rep-theory},\cref{cor:no-go-rep}) is precise, with its
1285:(\cref{conj:cosmos-yoneda}), which provides a clean target for Volume~V.
1296:\bibitem{HoTTBook}
1302:\bibitem{Voevodsky}
1307:\bibitem{RiehlShulman}
1312:\bibitem{GWB2024}
1317:\bibitem{Gratzer2025Yoneda}
1322:\bibitem{BuchholtzGratzer2025}
1328:\bibitem{InftyInfty2026}
1333:\bibitem{AltenkirchNeumann2024}
1338:\bibitem{CisinskiNguyen2022}
1343:\bibitem{RiehlVerity}
1348:\bibitem{HTT}
1353:\bibitem{Bergner}
1358:\bibitem{Shulman2019}
1363:\bibitem{Rasekh2018}
1368:\bibitem{Kudasov2024}
1373:\bibitem{rzk}
1379:\bibitem{Buchholtz2025Universes}
1386:\bibitem{VolII-Directed}
1391:\bibitem{VolII-Langlands}
1396:\bibitem{VolIII-OQ3}
1403:\cref{sec:intro}).
1406:\bibitem{VolIII-OQ5}
1412:\bibitem{ClausenScholze2019}
1417:\bibitem{LightCondensed2025}
1421:\bibitem{Booij2020}
1426:\bibitem{Mortberg2024}

exec
/usr/local/bin/zsh -lc "rg -n '\\\\begin\\{|\\\\end\\{' papers/latex/oq3-directed-univalence.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
117:    \begin{tikzpicture}[remember picture, overlay]
127:    \end{tikzpicture}
139:\begin{document}
142:\begin{abstract}
187:\end{abstract}
315:\begin{table}[h]
318:\begin{tabular}{lll}
331:\end{tabular}
332:\end{table}
341:\begin{itemize}
350:\end{itemize}
354:\begin{definition}[Hom-type]\label{def:hom-type}
360:\end{definition}
364:\begin{definition}[Segal type]\label{def:segal}
371:\end{definition}
373:\begin{definition}[Rezk type]\label{def:rezk}
379:\end{definition}
390:\begin{definition}[Discrete type, GWB Definition~3.4]\label{def:discrete}
395:\end{definition}
401:\begin{theorem}[GWB 2024, directed univalence for $\Spc$, \textbf{[Theorem]}]\label{thm:gwb-recap}
407:\end{theorem}
409:\begin{proof}[Proof structure (after~\cite{GWB2024}, with steps annotated)]
411:\begin{enumerate}
425:\end{enumerate}
426:\end{proof}
433:\begin{definition}[Segal universe]\label{def:seg-universe}
438:\end{definition}
440:\begin{remark}[Universe size]
451:\end{remark}
457:\begin{definition}[$\Spc$-directed univalence, the GWB theorem]\label{def:du-spc}
460:\end{definition}
462:\begin{definition}[$1$-Segal directed univalence]\label{def:du-1seg}
468:\end{definition}
470:\begin{definition}[Segal directed univalence]\label{def:du-seg}
476:\end{definition}
478:\begin{definition}[Rezk directed univalence]\label{def:du-rezk}
484:\end{definition}
493:\begin{proposition}[Necessary agreement, \textbf{[Theorem]}]\label{prop:nec}
496:\begin{tikzcd}
499:\end{tikzcd}
503:\end{proposition}
505:\begin{proof}
512:\end{proof}
523:\begin{remark}[The discrete simplification]
527:\end{remark}
538:\begin{definition}[Finite Segal type]\label{def:finite-segal}
543:\end{definition}
548:\begin{example}[The walking arrow]
553:\end{example}
555:\begin{example}[The path category $A_3$]
558:\end{example}
562:\begin{theorem}[Finite directed univalence, \textbf{[Theorem]}]\label{thm:fin-dir-univ}
568:\end{theorem}
570:\begin{proof}
605:\begin{cases}
610:\end{cases}
615:\begin{lemma}[Mapping-cylinder Segal, \textbf{[Theorem]}]\label{lem:cyl-segal}
618:\end{lemma}
620:\begin{proof}
622:\begin{itemize}
640:\end{itemize}
641:\end{proof}
647:\begin{cases}
651:\end{cases}
669:\begin{align*}
672:\end{align*}
681:\end{proof}
683:\begin{remark}[On the strength of \cref{thm:fin-dir-univ}]\label{rmk:fin-strength}
687:\end{remark}
695:\begin{definition}[Fibre-rank]\label{def:fibre-rank}
699:\end{definition}
701:\begin{theorem}[GWB pattern is not Segal-extensible, \textbf{[Theorem]}]\label{thm:nogo}
704:\begin{enumerate}
711:\end{enumerate}
720:\end{theorem}
724:\begin{lemma}[Volume III no-go observation, made structural,
728:\end{lemma}
730:\begin{proof}
764:\end{proof}
768:\begin{proof}[Proof of \cref{thm:nogo}]
799:\begin{definition}[$n$-coherent modality, after \cite{GWB2024,RiehlShulman}]\label{def:n-coherent}
807:\end{definition}
812:\begin{lemma}[GWB modalities are $0$-coherent, \textbf{[Theorem]}]\label{lem:gwb-0-coh}
815:\end{lemma}
817:\begin{proof}
831:\end{proof}
833:\begin{lemma}[$\isSegal$ is $1$-coherent, \textbf{[Theorem]}]\label{lem:segal-1-coh}
838:\end{lemma}
840:\begin{proof}
853:\end{proof}
855:\begin{corollary}[Failure to internalise]\label{cor:no-internalise}
860:\end{corollary}
875:\end{proof}
879:\begin{remark}[What the no-go does not say]
893:\end{remark}
895:\begin{remark}[Relationship to Altenkirch--Neumann]
903:\end{remark}
921:\begin{theorem}[Buchholtz--Gratzer cocompleteness, \cite{BuchholtzGratzer2025}, \textbf{[Theorem]}]\label{thm:bg-cocomp}
925:\end{theorem}
932:\begin{theorem}[Half-reduction, \textbf{[Theorem]}]\label{thm:half-reduction}
938:\end{theorem}
940:\begin{proof}
974:\end{proof}
976:\begin{remark}[Rezk vs.\ Segal restriction]\label{rmk:rezk-vs-segal}
985:\end{remark}
987:\begin{remark}[Why this was not provable in Volume III]
992:\end{remark}
999:\begin{problem}[\textbf{[Open]}]\label{prob:reverse-reduction}
1002:\end{problem}
1025:\begin{conjecture}[Cosmos-internal Yoneda, \textbf{[Conjectural]}]\label{conj:cosmos-yoneda}
1030:\end{conjecture}
1047:\begin{definition}[Directed group object]\label{def:dir-group}
1052:\end{definition}
1058:\begin{definition}[Smooth representation]\label{def:smooth-rep}
1064:\end{definition}
1068:\begin{corollary}[Directed structure-identity for smooth representations,
1078:\end{corollary}
1080:\begin{proof}
1086:\end{proof}
1090:\begin{corollary}[Rep-theoretic corollary requires non-GWB
1094:\end{corollary}
1096:\begin{proof}
1101:\end{proof}
1118:\begin{itemize}
1125:\end{itemize}
1137:\begin{itemize}
1148:\end{itemize}
1157:\begin{itemize}
1177:\end{itemize}
1192:\begin{enumerate}
1205:\end{enumerate}
1210:\begin{enumerate}
1219:\end{enumerate}
1243:\begin{problem}[\textbf{[Open]} -- Full \textbf{DU-Seg}]\label{prob:seg-univ}
1247:\end{problem}
1249:\begin{problem}[\textbf{[Open]} -- Reverse reduction]\label{prob:reverse-2}
1252:\end{problem}
1254:\begin{problem}[\textbf{[Open]} -- 2-discreteness modality]\label{prob:2-disc}
1258:\end{problem}
1260:\begin{problem}[\textbf{[Open]} -- \textbf{DU-Rezk}]\label{prob:rezk}
1264:\end{problem}
1266:\begin{problem}[\textbf{[Open]} -- $n$-truncated analogue]\label{prob:higher}
1271:\end{problem}
1294:\begin{thebibliography}{99}
1431:\end{thebibliography}
1433:\end{document}

exec
/usr/local/bin/zsh -lc 'which latexmk || which pdflatex || which xelatex || which lualatex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
/Library/TeX/texbin/latexmk

codex
The source-level pass already found at least two suspect cross-references: `lem:gwb-5-7` and `rmk:piecewise` are referenced but not defined in this file. I’m running a clean `latexmk` build now to separate fatal errors from warnings and box issues.
exec
/usr/local/bin/zsh -lc 'rm -rf /tmp/oq3-directed-univalence-latex-review && mkdir -p /tmp/oq3-directed-univalence-latex-review && latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=/tmp/oq3-directed-univalence-latex-review papers/latex/oq3-directed-univalence.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 1904ms:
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/everypage/everypage.sty

Package everypage Warning: Functionality similar to this package has recently
(everypage)                been implemented in LaTeX. This package is now in
(everypage)                legacy status.
(everypage)                Please, don't use it in new documents and packages.


Package everypage Warning: You appear to be running a version of LaTeX
(everypage)                providing the new functionality.
(everypage)                Doing the best to deliver the original `everypage`
(everypage)                interface on top of it. Strict equivalence is
(everypage)                not possible, breakage may occur.
(everypage)                If truly needed, Use `everypage-1x` to force the
(everypage)                loading of an older code base.

) (/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/hyperref.sty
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
(/private/tmp/oq3-directed-univalence-latex-review/oq3-directed-univalence.aux)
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

LaTeX Warning: Citation `GWB2024' on page 1 undefined on input line 143.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 157.


LaTeX Warning: Reference `thm:half-reduction' on page 1 undefined on input line
 165.

[1{/usr/local/texlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}]
No file oq3-directed-univalence.toc.

LaTeX Warning: Citation `HoTTBook' on page 2 undefined on input line 195.


LaTeX Warning: Citation `RiehlShulman' on page 2 undefined on input line 201.


LaTeX Warning: Citation `GWB2024' on page 2 undefined on input line 204.


LaTeX Warning: Citation `VolIII-OQ3' on page 2 undefined on input line 215.


LaTeX Warning: Reference `prob:seg-univ' on page 2 undefined on input line 216.



LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 230.

[2]

LaTeX Warning: Reference `thm:half-reduction' on page 1 undefined on input line
 242.


LaTeX Warning: Citation `BuchholtzGratzer2025' on page 3 undefined on input lin
e 245.


LaTeX Warning: Reference `sec:reverse-direction' on page 1 undefined on input l
ine 247.


LaTeX Warning: Citation `Gratzer2025Yoneda' on page 3 undefined on input line 2
50.


LaTeX Warning: Reference `cor:rep-theory' on page 1 undefined on input line 253
.


Overfull \hbox (4.20361pt too wide) in paragraph at lines 261--270
 []\OT1/cmr/bx/n/12 (-20) Formalisation sta-tus.[] \OT1/cmr/m/n/12 (-20) We pro
-vide an $[]$ for-mal-i-sa-tion in \OT1/cmtt/m/n/12 rzk/oq3-directed-univalence
/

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

LaTeX Warning: Citation `CisinskiNguyen2022' on page 6 undefined on input line 
420.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 428.


LaTeX Warning: Citation `RiehlShulman' on page 6 undefined on input line 442.


LaTeX Warning: Reference `def:hom-type' on page 1 undefined on input line 447.


LaTeX Warning: Citation `BuchholtzGratzer2025' on page 6 undefined on input lin
e 449.

[6]

LaTeX Warning: Citation `GWB2024' on page 7 undefined on input line 488.

[7]

LaTeX Warning: Reference `def:finite-segal' on page 1 undefined on input line 5
46.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 552.


LaTeX Warning: Reference `def:hom-type' on page 1 undefined on input line 577.

[8]

LaTeX Warning: Citation `RiehlShulman' on page 9 undefined on input line 655.


LaTeX Warning: Reference `rmk:piecewise' on page 1 undefined on input line 663.


[9]

LaTeX Warning: Reference `sec:implementation' on page 1 undefined on input line
 678.


LaTeX Warning: Reference `thm:fin-dir-univ' on page 1 undefined on input line 6
83.


LaTeX Warning: Reference `lem:gwb-5-7' on page 1 undefined on input line 709.


LaTeX Warning: Reference `def:fibre-rank' on page 1 undefined on input line 713
.


LaTeX Warning: Reference `nogo:fibre-prelim' on page 1 undefined on input line 
716.

[10]

LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 768.


LaTeX Warning: Reference `lem:gwb-5-7' on page 1 undefined on input line 774.


LaTeX Warning: Reference `lem:gwb-5-7' on page 1 undefined on input line 787.

[11]

LaTeX Warning: Citation `GWB2024' on page 12 undefined on input line 799.


LaTeX Warning: Citation `RiehlShulman' on page 12 undefined on input line 799.


LaTeX Warning: Citation `GWB2024' on page 12 undefined on input line 806.


LaTeX Warning: Reference `def:n-coherent' on page 1 undefined on input line 814
.


LaTeX Warning: Citation `GWB2024' on page 12 undefined on input line 819.


LaTeX Warning: Citation `GWB2024' on page 12 undefined on input line 827.


LaTeX Warning: Reference `lem:gwb-0-coh' on page 1 undefined on input line 858.



LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 862.


LaTeX Warning: Reference `nogo:fibre-prelim' on page 1 undefined on input line 
866.


LaTeX Warning: Reference `sec:half-reduction' on page 1 undefined on input line
 872.

[12]

LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 880.


LaTeX Warning: Reference `sec:half-reduction' on page 1 undefined on input line
 883.


LaTeX Warning: Citation `Gratzer2025Yoneda' on page 13 undefined on input line 
888.


LaTeX Warning: Citation `InftyInfty2026' on page 13 undefined on input line 889
.


LaTeX Warning: Citation `AltenkirchNeumann2024' on page 13 undefined on input l
ine 896.


LaTeX Warning: Citation `RiehlVerity' on page 13 undefined on input line 909.


LaTeX Warning: Citation `BuchholtzGratzer2025' on page 13 undefined on input li
ne 921.

[13]

LaTeX Warning: Reference `thm:bg-cocomp' on page 1 undefined on input line 956.



LaTeX Warning: Citation `RiehlVerity' on page 14 undefined on input line 960.


LaTeX Warning: Reference `thm:half-reduction' on page 1 undefined on input line
 965.


LaTeX Warning: Reference `thm:half-reduction' on page 1 undefined on input line
 979.


LaTeX Warning: Reference `prob:rezk' on page 1 undefined on input line 984.


LaTeX Warning: Reference `thm:bg-cocomp' on page 1 undefined on input line 989.



LaTeX Warning: Reference `thm:half-reduction' on page 1 undefined on input line
 1001.

[14]

LaTeX Warning: Citation `Gratzer2025Yoneda' on page 15 undefined on input line 
1014.


LaTeX Warning: Reference `conj:cosmos-yoneda' on page 1 undefined on input line
 1032.


LaTeX Warning: Reference `thm:half-reduction' on page 1 undefined on input line
 1033.


LaTeX Warning: Reference `conj:cosmos-yoneda' on page 1 undefined on input line
 1036.


LaTeX Warning: Citation `Gratzer2025Yoneda' on page 15 undefined on input line 
1038.


LaTeX Warning: Citation `VolII-Langlands' on page 15 undefined on input line 10
56.

[15]

LaTeX Warning: Reference `cor:rep-theory' on page 1 undefined on input line 109
2.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 1097.


LaTeX Warning: Reference `cor:rep-theory' on page 1 undefined on input line 109
8.


LaTeX Warning: Reference `cor:rep-theory' on page 1 undefined on input line 110
5.


LaTeX Warning: Citation `Kudasov2024' on page 16 undefined on input line 1120.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 1122.


LaTeX Warning: Reference `thm:fin-dir-univ' on page 1 undefined on input line 1
131.

[16]

LaTeX Warning: Reference `thm:half-reduction' on page 1 undefined on input line
 1140.


LaTeX Warning: Reference `conj:cosmos-yoneda' on page 1 undefined on input line
 1145.


LaTeX Warning: Reference `nogo:fibre-prelim' on page 1 undefined on input line 
1147.


LaTeX Warning: Reference `thm:half-reduction' on page 1 undefined on input line
 1151.


LaTeX Warning: Reference `thm:half-reduction' on page 1 undefined on input line
 1152.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 1161.


LaTeX Warning: Reference `thm:fin-dir-univ' on page 1 undefined on input line 1
169.


LaTeX Warning: Reference `nogo:fibre-prelim' on page 1 undefined on input line 
1172.


Overfull \hbox (9.9179pt too wide) in paragraph at lines 1167--1174
[]\OT1/cmtt/m/n/12 Proofs.hs\OT1/cmr/m/n/12 (-20) : the finite-case di-rected u
ni-va-lence checker \OT1/cmtt/m/n/12 checkFiniteDirectedUnivalence

LaTeX Warning: Reference `thm:fin-dir-univ' on page 1 undefined on input line 1
175.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 1194.


LaTeX Warning: Reference `thm:half-reduction' on page 1 undefined on input line
 1196.

[17]

LaTeX Warning: Reference `conj:cosmos-yoneda' on page 1 undefined on input line
 1201.


LaTeX Warning: Reference `conj:cosmos-yoneda' on page 1 undefined on input line
 1211.


LaTeX Warning: Citation `AltenkirchNeumann2024' on page 18 undefined on input l
ine 1216.


LaTeX Warning: Reference `cor:rep-theory' on page 1 undefined on input line 122
7.


LaTeX Warning: Reference `cor:no-go-rep' on page 1 undefined on input line 1227
.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 1245.


LaTeX Warning: Reference `conj:cosmos-yoneda' on page 1 undefined on input line
 1246.


LaTeX Warning: Reference `conj:cosmos-yoneda' on page 1 undefined on input line
 1250.

[18]

LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 1256.


LaTeX Warning: Reference `thm:fin-dir-univ' on page 1 undefined on input line 1
269.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 1277.


LaTeX Warning: Reference `thm:half-reduction' on page 1 undefined on input line
 1279.


LaTeX Warning: Reference `cor:rep-theory' on page 1 undefined on input line 128
2.


LaTeX Warning: Reference `cor:no-go-rep' on page 1 undefined on input line 1282
.


LaTeX Warning: Reference `conj:cosmos-yoneda' on page 1 undefined on input line
 1285.

[19]

LaTeX Warning: Reference `sec:intro' on page 1 undefined on input line 1403.

[20] [21]
(/private/tmp/oq3-directed-univalence-latex-review/oq3-directed-univalence.aux)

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
Output written on /private/tmp/oq3-directed-univalence-latex-review/oq3-directe
d-univalence.pdf (21 pages, 423012 bytes).
Transcript written on /private/tmp/oq3-directed-univalence-latex-review/oq3-dir
ected-univalence.log.
Latexmk: Getting log file '/private/tmp/oq3-directed-univalence-latex-review/oq3-directed-univalence.log'
Latexmk: Examining '/private/tmp/oq3-directed-univalence-latex-review/oq3-directed-univalence.fls'
Latexmk: Examining '/private/tmp/oq3-directed-univalence-latex-review/oq3-directed-univalence.log'
Latexmk: Missing input file 'oq3-directed-univalence.toc' message in .log file:
  No file oq3-directed-univalence.toc.
Latexmk: References changed.
Latexmk: References changed.
Latexmk: Log file says output to '/private/tmp/oq3-directed-univalence-latex-review/oq3-directed-univalence.pdf'
Latexmk: applying rule 'pdflatex'...
Rule 'pdflatex':  Reasons for rerun
Changed files or newly in use/created:
  /private/tmp/oq3-directed-univalence-latex-review/oq3-directed-univalence.aux
  /private/tmp/oq3-directed-univalence-latex-review/oq3-directed-univalence.out
  /private/tmp/oq3-directed-univalence-latex-review/oq3-directed-univalence.toc

------------
Run number 2 of rule 'pdflatex'
------------
------------
Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/oq3-directed-univalence-latex-review"  "papers/latex/oq3-directed-univalence.tex"'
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/everypage/everypage.sty

Package everypage Warning: Functionality similar to this package has recently
(everypage)                been implemented in LaTeX. This package is now in
(everypage)                legacy status.
(everypage)                Please, don't use it in new documents and packages.


Package everypage Warning: You appear to be running a version of LaTeX
(everypage)                providing the new functionality.
(everypage)                Doing the best to deliver the original `everypage`
(everypage)                interface on top of it. Strict equivalence is
(everypage)                not possible, breakage may occur.
(everypage)                If truly needed, Use `everypage-1x` to force the
(everypage)                loading of an older code base.

) (/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/hyperref.sty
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
(/private/tmp/oq3-directed-univalence-latex-review/oq3-directed-univalence.aux)
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-cmr.cfg)
(/private/tmp/oq3-directed-univalence-latex-review/oq3-directed-univalence.out)
(/private/tmp/oq3-directed-univalence-latex-review/oq3-directed-univalence.out)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-msa.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-msb.cfg) [1{/usr/loc
al/texlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}]
(/private/tmp/oq3-directed-univalence-latex-review/oq3-directed-univalence.toc
[2]) [3]
Overfull \hbox (4.20361pt too wide) in paragraph at lines 261--270
 []\OT1/cmr/bx/n/12 (-20) Formalisation sta-tus.[] \OT1/cmr/m/n/12 (-20) We pro
-vide an $[]$ for-mal-i-sa-tion in \OT1/cmtt/m/n/12 rzk/oq3-directed-univalence
/
[4] [5] [6{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super
-ts1.enc}] [7] [8] [9] [10]

LaTeX Warning: Reference `rmk:piecewise' on page 1 undefined on input line 663.


[11]

LaTeX Warning: Reference `lem:gwb-5-7' on page 1 undefined on input line 709.

[12]

LaTeX Warning: Reference `lem:gwb-5-7' on page 1 undefined on input line 774.


LaTeX Warning: Reference `lem:gwb-5-7' on page 1 undefined on input line 787.

[13] [14] [15] [16] [17] [18]
Overfull \hbox (9.9179pt too wide) in paragraph at lines 1167--1174
[]\OT1/cmtt/m/n/12 Proofs.hs\OT1/cmr/m/n/12 (-20) : the finite-case di-rected u
ni-va-lence checker \OT1/cmtt/m/n/12 checkFiniteDirectedUnivalence

Underfull \hbox (badness 1092) in paragraph at lines 1167--1174
\OT1/cmtt/m/n/12 univalence witness\OT1/cmr/m/n/12 (+20) '' marker) and the no-
go wit-ness \OT1/cmtt/m/n/12 noGoWalkingArrowFibre
[19] [20] [21] [22]
(/private/tmp/oq3-directed-univalence-latex-review/oq3-directed-univalence.aux)

LaTeX Warning: There were undefined references.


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
Output written on /private/tmp/oq3-directed-univalence-latex-review/oq3-directe
d-univalence.pdf (22 pages, 434352 bytes).
Transcript written on /private/tmp/oq3-directed-univalence-latex-review/oq3-dir
ected-univalence.log.
Latexmk: Getting log file '/private/tmp/oq3-directed-univalence-latex-review/oq3-directed-univalence.log'
Latexmk: Examining '/private/tmp/oq3-directed-univalence-latex-review/oq3-directed-univalence.fls'
Latexmk: Examining '/private/tmp/oq3-directed-univalence-latex-review/oq3-directed-univalence.log'
Latexmk: References changed.
Latexmk: Log file says output to '/private/tmp/oq3-directed-univalence-latex-review/oq3-directed-univalence.pdf'
Latexmk: applying rule 'pdflatex'...
Rule 'pdflatex':  Reasons for rerun
Changed files or newly in use/created:
  /private/tmp/oq3-directed-univalence-latex-review/oq3-directed-univalence.aux
  /private/tmp/oq3-directed-univalence-latex-review/oq3-directed-univalence.toc

------------
Run number 3 of rule 'pdflatex'
------------
------------
Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/oq3-directed-univalence-latex-review"  "papers/latex/oq3-directed-univalence.tex"'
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/everypage/everypage.sty

Package everypage Warning: Functionality similar to this package has recently
(everypage)                been implemented in LaTeX. This package is now in
(everypage)                legacy status.
(everypage)                Please, don't use it in new documents and packages.


Package everypage Warning: You appear to be running a version of LaTeX
(everypage)                providing the new functionality.
(everypage)                Doing the best to deliver the original `everypage`
(everypage)                interface on top of it. Strict equivalence is
(everypage)                not possible, breakage may occur.
(everypage)                If truly needed, Use `everypage-1x` to force the
(everypage)                loading of an older code base.

) (/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/hyperref.sty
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
(/private/tmp/oq3-directed-univalence-latex-review/oq3-directed-univalence.aux)
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-cmr.cfg)
(/private/tmp/oq3-directed-univalence-latex-review/oq3-directed-univalence.out)
(/private/tmp/oq3-directed-univalence-latex-review/oq3-directed-univalence.out)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-msa.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-msb.cfg) [1{/usr/loc
al/texlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}]
(/private/tmp/oq3-directed-univalence-latex-review/oq3-directed-univalence.toc
[2]) [3]
Overfull \hbox (4.20361pt too wide) in paragraph at lines 261--270
 []\OT1/cmr/bx/n/12 (-20) Formalisation sta-tus.[] \OT1/cmr/m/n/12 (-20) We pro
-vide an $[]$ for-mal-i-sa-tion in \OT1/cmtt/m/n/12 rzk/oq3-directed-univalence
/
[4] [5] [6{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super
-ts1.enc}] [7] [8] [9] [10]

LaTeX Warning: Reference `rmk:piecewise' on page 1 undefined on input line 663.


[11]

LaTeX Warning: Reference `lem:gwb-5-7' on page 1 undefined on input line 709.

[12]

LaTeX Warning: Reference `lem:gwb-5-7' on page 1 undefined on input line 774.


LaTeX Warning: Reference `lem:gwb-5-7' on page 1 undefined on input line 787.

[13] [14] [15] [16] [17] [18]
Overfull \hbox (9.9179pt too wide) in paragraph at lines 1167--1174
[]\OT1/cmtt/m/n/12 Proofs.hs\OT1/cmr/m/n/12 (-20) : the finite-case di-rected u
ni-va-lence checker \OT1/cmtt/m/n/12 checkFiniteDirectedUnivalence

Underfull \hbox (badness 1092) in paragraph at lines 1167--1174
\OT1/cmtt/m/n/12 univalence witness\OT1/cmr/m/n/12 (+20) '' marker) and the no-
go wit-ness \OT1/cmtt/m/n/12 noGoWalkingArrowFibre
[19] [20] [21] [22]
(/private/tmp/oq3-directed-univalence-latex-review/oq3-directed-univalence.aux)

LaTeX Warning: There were undefined references.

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
Output written on /private/tmp/oq3-directed-univalence-latex-review/oq3-directe
d-univalence.pdf (22 pages, 434356 bytes).
Transcript written on /private/tmp/oq3-directed-univalence-latex-review/oq3-dir
ected-univalence.log.
Latexmk: Getting log file '/private/tmp/oq3-directed-univalence-latex-review/oq3-directed-univalence.log'
Latexmk: Examining '/private/tmp/oq3-directed-univalence-latex-review/oq3-directed-univalence.fls'
Latexmk: Examining '/private/tmp/oq3-directed-univalence-latex-review/oq3-directed-univalence.log'
Latexmk: Log file says output to '/private/tmp/oq3-directed-univalence-latex-review/oq3-directed-univalence.pdf'
Latexmk: ====Problematic refs and citations with line #s in .tex file:
  Reference `rmk:piecewise' on page 1 undefined on input line 663
  Reference `rmk:piecewise' on page 1 undefined on input line 663
  Reference `lem:gwb-5-7' on page 1 undefined on input line 709
  Reference `lem:gwb-5-7' on page 1 undefined on input line 774
  Reference `lem:gwb-5-7' on page 1 undefined on input line 787
Latexmk: Summary of warnings from last run of *latex:
  Latex failed to resolve 5 reference(s)
Latexmk: All targets (/private/tmp/oq3-directed-univalence-latex-review/oq3-directed-univalence.pdf) are up-to-date


codex
The clean build produced a PDF, so there are no fatal compilation errors or missing packages in this TeX Live environment. The remaining evidence is warnings: unresolved cross-references, two overfull boxes, one underfull box, and a legacy-package warning from `everypage`.
exec
/usr/local/bin/zsh -lc "sed -n '250,275p;655,790p;1155,1176p' papers/latex/oq3-directed-univalence.tex | nl -ba -v 250" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   250	\emph{et al.}~\cite{Gratzer2025Yoneda}.
   251	
   252	\paragraph{Synthetic representation-theoretic corollary (\cref{cor:rep-theory}).}
   253	We deduce that under \textbf{DU-Seg}, the synthetic universe of smooth
   254	representations of a directed group object satisfies a \emph{directed}
   255	structure-identity principle: equivalence of representations is a directed
   256	path in the universe. The no-go theorem implies this corollary cannot be derived
   257	from GWB alone: it requires either Buchholtz--Gratzer cocompleteness or a
   258	2-discreteness modality not currently known to be definable.
   259	
   260	\paragraph{Formalisation status.}
   261	We provide an \rzk{} formalisation in \texttt{rzk/oq3-directed-univalence/}
   262	of the finite-Segal directed univalence and the precise statement of the
   263	no-go theorem; a Lean~4 shadow in \texttt{lean/Oq3DirectedUnivalence.lean}
   264	containing the half-reduction theorem (with explicit modal-categorical
   265	\texttt{axiom} placeholders for the $(\infty,1)$-cosmos infrastructure that
   266	Mathlib does not yet host) and a target statement of the open reverse
   267	direction; and a Haskell simulator
   268	\texttt{src/oq3-directed-univalence/} that mechanises the
   269	walking-arrow no-go witness for finite cardinalities up to $4$.
   270	
   271	\subsection{Why this matters for the RH programme}\footnote{Volume~III
   272	labelled this open question \texttt{oq4-directed-univalence-non-discrete}
   273	(filing-system slug) but referred to it as \emph{OQ3} in the body of its
   274	Volume~II/III mission text. Volume~IV uses \texttt{oq3-directed-univalence}
   275	(slug) and OQ3 throughout, consistently with Volume~III's body usage. The
   276	of \STT~\cite[Section~2.3]{RiehlShulman}; cofibrancy of a tope $\Phi$ in
   277	$\twoI^n$ guarantees that any extension type
   278	$\langle \prod_{t : \twoI} A \mid \Phi \mapsto a \rangle$ is well-defined whenever
   279	the proposed value on the complement of $\Phi$ agrees definitionally with $a$
   280	on $\Phi$. In our case the complement is the open interval $(0,1) \subset \twoI$
   281	and the proposed value $A \cup_F B$ admits sub-Segal-type isomorphisms to $A$
   282	at $t = 0$ and to $B$ at $t = 1$ via the obvious inclusions; both
   283	isomorphisms are definitional in the finite-cardinality bookkeeping. Hence
   284	the case-split is a valid extension. (\Cref{rmk:piecewise} of Volume~III
   285	gives the same construction; we have spelled out the cofibrancy step here for
   286	readers less familiar with extension types in \STT.)
   287	
   288	\medskip\noindent\textbf{Step 4: Inverse equations by induction.}
   289	We prove by induction on $n := |A| + |B|$ that
   290	\begin{align*}
   291	\funtohom_{\mathrm{fin}}(\homtofun_{\mathrm{fin}}(F)) &= F, \\
   292	\homtofun_{\mathrm{fin}}(\funtohom_{\mathrm{fin}}(p)) &= p
   293	\end{align*}
   294	on all $F : \Functor(A,B)$, $p : \Hom_{\Seg^{\mathrm{fin}}}(A,B)$ with
   295	$|A| + |B| \leq n$. Base case $n \leq 2$ by inspection; inductive step
   296	identical to Volume~III.
   297	
   298	\medskip\noindent\textbf{Step 5: Computational cross-check.}
   299	The Haskell simulator (\cref{sec:implementation}) verifies the bijection on a
   300	test library including $\twoI$, the parallel pair, $A_3$, finite groupoids of
   301	order up to $4$, and $\mathsf{Fin}(n)$ for $n \leq 4$.
   302	\end{proof}
   303	
   304	\begin{remark}[On the strength of \cref{thm:fin-dir-univ}]\label{rmk:fin-strength}
   305	The theorem is genuinely partial: it does not extend to types with countably
   306	many morphisms, nor to higher Segal types. It captures small categories with
   307	finitely many cells.
   308	\end{remark}
   309	
   310	\section{The no-go theorem}\label{sec:nogo}
   311	
   312	We now state and prove the central new result of this paper.
   313	
   314	\subsection{Statement}
   315	
   316	\begin{definition}[Fibre-rank]\label{def:fibre-rank}
   317	A type $A : \Seg$ has \emph{fibre-rank} $1$ if it is non-discrete and
   318	$1$-truncated, that is, $A$ has no non-trivial $2$-cells. In particular, the
   319	walking arrow $\twoI$ has fibre-rank $1$.
   320	\end{definition}
   321	
   322	\begin{theorem}[GWB pattern is not Segal-extensible, \textbf{[Theorem]}]\label{thm:nogo}
   323	Let $\mathcal{P}$ be any proof of \textbf{DU-Seg} obtained by the GWB
   324	four-step pattern, that is, a proof of the form
   325	\begin{enumerate}
   326	\item construct $\homtofun_{\Seg}(F)$ in the universal coCartesian
   327	fibration $\widetilde{\Seg} \to \Seg$;
   328	\item verify compatibility with composition;
   329	\item verify the fibre $\widetilde{\Seg}_A$ satisfies a fibrewise hypothesis $H$
   330	that enables \cref{lem:gwb-5-7}-style globalisation;
   331	\item glue under the four \TTT modalities to a global inverse.
   332	\end{enumerate}
   333	Then $H$ implies that for every fibre-rank-$1$ type $A : \Seg$
   334	(\cref{def:fibre-rank}), the fibre $\widetilde{\Seg}_A$ is discrete.
   335	In particular, $H$ implies $\widetilde{\Seg}_{\twoI}$ is discrete;
   336	but every discrete type is trivially Segal, while
   337	\cref{nogo:fibre-prelim} proves that $\widetilde{\Seg}_{\twoI}$ is
   338	\emph{not} Segal. The two conclusions contradict each other. Therefore
   339	no proof $\mathcal{P}$ exists in \TTT alone: any proof of \textbf{DU-Seg}
   340	must use machinery strictly beyond the GWB four-step pattern.
   341	\end{theorem}
   342	
   343	\subsection{Pre-lemma: the parallel-pair fibre is not Segal}
   344	
   345	\begin{lemma}[Volume III no-go observation, made structural,
   346	\textbf{[Theorem]}]\label{nogo:fibre-prelim}
   347	The fibre $\widetilde{\Seg}_{\twoI}$ of the universal coCartesian fibration
   348	over the walking arrow is not Segal.
   349	\end{lemma}
   350	
   351	\begin{proof}
   352	By definition $\widetilde{\Seg}_{\twoI} \eqv \sum_{B : \Seg} \Functor(\twoI, B)
   353	= \sum_{B : \Seg} \mathsf{ArrType}(B)$. An \emph{object} in this fibre is a
   354	pair $(B, f)$ where $B : \Seg$ and $f : \mathsf{ArrType}(B)$ is an arrow in
   355	$B$. A \emph{morphism} from $(B_1, f_1)$ to $(B_2, f_2)$ is a pair $(g_{12},
   356	\alpha_1)$ where $g_{12} : B_1 \to B_2$ is a morphism in $\Seg$ and $\alpha_1
   357	: g_{12} \cdot f_1 \Rightarrow f_2$ is a $2$-cell in $B_2$. Composition of
   358	morphisms in the fibre composes the underlying $\Seg$-morphisms and pastes
   359	the $2$-cells. A composable triple is therefore a pair of fibre-morphisms
   360	$(g_{12}, \alpha_1) : (B_1, f_1) \to (B_2, f_2)$ and $(g_{23}, \alpha_2) :
   361	(B_2, f_2) \to (B_3, f_3)$.
   362	
   363	Take three objects in this fibre $O_i := (\mathrm{Par}, f_i)$, $i = 1, 2, 3$,
   364	where $\mathrm{Par}$ is the parallel pair, $f_1, f_2, f_3 \in \{a, b\}$ are
   365	the two parallel arrows in $\mathrm{Par}$, and connect them by fibre-morphisms
   366	with underlying $\Seg$-morphism $g_{12} = g_{23} := \id_\mathrm{Par}$.
   367	Then $\alpha_1 : f_1 \Rightarrow f_2$ and $\alpha_2 : f_2 \Rightarrow f_3$
   368	are $2$-cells in the parallel pair, which is non-Rezk: every
   369	morphism is invertible up to a $2$-cell, but distinct invertible morphisms
   370	need not be propositionally equal.
   371	
   372	The composite $\alpha_2 \circ \alpha_1$ is the type of $2$-cells
   373	$f_1 \Rightarrow f_3$. If $f_1 = f_3 \in \{a\}$ and $f_2 \in \{b\}$, then
   374	$\alpha_1 : a \Rightarrow b$ and $\alpha_2 : b \Rightarrow a$, and the
   375	composite is a $2$-cell $a \Rightarrow a$. The space of such
   376	$2$-cells in the parallel pair includes $\mathrm{id}_a$ and the non-trivial
   377	$\beta := \alpha_2 \circ \alpha_1$. Both inhabit the same Hom-cell type
   378	$\mathsf{ArrType}(\mathrm{Par})_{a, a}$ but are not definitionally equal.
   379	Hence the type
   380	\[
   381	\sum_{\gamma : \alpha_1 \cdot \alpha_2} \mathrm{Hom\text{-}cell}(\alpha_1, \alpha_2; \gamma)
   382	\]
   383	has at least two distinct elements ($\id_a$ and $\beta$). It is therefore not
   384	contractible, so $\widetilde{\Seg}_{\twoI}$ is not Segal.
   385	\end{proof}
   386	
   387	\subsection{Proof of the no-go theorem}
   388	
   389	\begin{proof}[Proof of \cref{thm:nogo}]
   390	Suppose $\mathcal{P}$ is a proof of \textbf{DU-Seg} of the GWB four-step
   391	shape. Step (3) requires a fibrewise hypothesis $H$ that lets the GWB Lemma~5.7
   392	analogue go through. We argue that any such $H$ must imply the fibre is
   393	discrete.
   394	
   395	The role of \cref{lem:gwb-5-7} in GWB is to provide a \emph{contractibility-up-to-fibre}
   396	witness so that the inverse construction at each fibre is a well-defined element
   397	rather than a relation. Concretely, GWB use that the fibre is closed under
   398	finite limits in the discrete sub-universe of \TTT. Closure under finite limits
   399	in a sub-universe $\mathcal{V} \subseteq \U$ requires $\mathcal{V}$ to be
   400	$0$-truncated relative to its ambient universe (because finite limits in a
   401	$1$-truncated universe carry $1$-coherent obligations that the $0$-coherent
   402	modal apparatus of \TTT cannot supply); this $0$-truncation property is exactly
   403	the discreteness condition. In other words, $\Spc \subseteq \U$ inherits
   404	finite-limit closure precisely because $\Spc$ is $0$-truncated.
   405	
   406	The substitution of $\Spc$ by $\Seg$ would replace $\mathcal{V} = \Spc$ by
   407	$\mathcal{V} = \Seg$. But $\Seg$ is in general $2$-truncated, not
   408	$0$-truncated, in \TTT. Hence the analogue of \cref{lem:gwb-5-7} requires
   409	either (i) the fibre to be exactly discrete --- in which case the proof
   410	collapses to the GWB case and proves only \textbf{DU-Spc}, not
   411	\textbf{DU-Seg} --- or (ii) the four \TTT modalities to suffice for
   412	
   413	The directory \texttt{src/oq3-directed-univalence/} contains:
   414	\begin{itemize}
   415	\item \texttt{Core.hs}: the core finite Segal type API
   416	(ported and refactored from Volume~III's \texttt{DirectedSegal.hs}).
   417	The library example \texttt{walkingArrow} corresponds to $\twoI$, used in
   418	\cref{thm:nogo}; \texttt{parallelPair} encodes the parallel-pair fibre
   419	input.
   420	\item \texttt{Properties.hs}: the Segal property check
   421	(\texttt{isSegal}), functoriality (\texttt{isFunctor}), the cylinder
   422	construction (\texttt{cylinderSegal}), and the fibre-Segal refinement
   423	(\texttt{isFibreSegal}) used by the no-go witness.
   424	\item \texttt{Proofs.hs}: the finite-case directed univalence checker
   425	\texttt{checkFiniteDirectedUnivalence} (witness for
   426	\cref{thm:fin-dir-univ}, defined on lines around the
   427	``\texttt{Aggregate finite directed univalence witness}'' marker) and the
   428	no-go witness \texttt{noGoWalkingArrowFibre} (witness for
   429	\cref{nogo:fibre-prelim}, defined immediately under the
   430	``\texttt{The no-go witness}'' header).
   431	\item \texttt{Main.hs}: a runnable demo printing the report of
   432	\cref{thm:fin-dir-univ} on a $6$-type test library and the no-go
   433	diagnostic.

exec
/usr/local/bin/zsh -lc 'rg -n "(''^!|Undefined control sequence|LaTeX Error|Package .* Warning|LaTeX Warning|Overfull|Underfull|Missing character|Citation .* undefined|Reference .* undefined|multiply defined|Rerun|Warning)" /tmp/oq3-directed-univalence-latex-review/oq3-directed-univalence.log' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
598:Package everypage Warning: Functionality similar to this package has recently
604:Package everypage Warning: You appear to be running a version of LaTeX
723:Package: rerunfilecheck 2025-06-21 v1.11 Rerun checks for auxiliary files (HO)
891:Overfull \hbox (4.20361pt too wide) in paragraph at lines 261--270
900:LaTeX Warning: Reference `rmk:piecewise' on page 1 undefined on input line 663.
905:LaTeX Warning: Reference `lem:gwb-5-7' on page 1 undefined on input line 709.
909:LaTeX Warning: Reference `lem:gwb-5-7' on page 1 undefined on input line 774.
912:LaTeX Warning: Reference `lem:gwb-5-7' on page 1 undefined on input line 787.
915:Overfull \hbox (9.9179pt too wide) in paragraph at lines 1167--1174
921:Underfull \hbox (badness 1092) in paragraph at lines 1167--1174
933:LaTeX Warning: There were undefined references.

exec
/usr/local/bin/zsh -lc "rg -n '\\\\label\\{(rmk:piecewise|lem:gwb-5-7)\\}|rmk:piecewise|lem:gwb-5-7|Lemma~5\\.7|piecewise' papers/latex/oq3-directed-univalence.tex reviews/oq3-directed-univalence-*.md .knowledge-base.md" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
reviews/oq3-directed-univalence-review-round-2.md:281:5.  **Clarity of the `homtofun_fin` inverse (Sec 4.2):** The definition of the inverse `homtofun_fin(F)(t)` uses a piecewise construction. The paper notes that this is a valid extension term. A slightly more explicit justification could be helpful, perhaps by expanding on the properties of the `(t \equiv 0) \vee (t \equiv 1)` tope that make this construction work, especially for readers less familiar with the intricacies of STT.
papers/latex/oq3-directed-univalence.tex:151:discrete-fibre completeness step (GWB Lemma~5.7) does not extend to a general
papers/latex/oq3-directed-univalence.tex:162:Lemma~5.7 (closure of the universal coCartesian fibration's fibre under finite
papers/latex/oq3-directed-univalence.tex:217:types, and recorded a \emph{no-go observation} pointing at GWB Lemma~5.7. That
papers/latex/oq3-directed-univalence.tex:418:\item[(GWB-3)] \emph{Discrete-fibre completeness} (GWB Lemma~5.7).
papers/latex/oq3-directed-univalence.tex:663:the case-split is a valid extension. (\Cref{rmk:piecewise} of Volume~III
papers/latex/oq3-directed-univalence.tex:709:that enables \cref{lem:gwb-5-7}-style globalisation;
papers/latex/oq3-directed-univalence.tex:770:shape. Step (3) requires a fibrewise hypothesis $H$ that lets the GWB Lemma~5.7
papers/latex/oq3-directed-univalence.tex:774:The role of \cref{lem:gwb-5-7} in GWB is to provide a \emph{contractibility-up-to-fibre}
papers/latex/oq3-directed-univalence.tex:787:$0$-truncated, in \TTT. Hence the analogue of \cref{lem:gwb-5-7} requires
reviews/oq3-directed-univalence-codex-review-round-1.md:190:   151	discrete-fibre completeness step (GWB Lemma~5.7) does not extend to a general
reviews/oq3-directed-univalence-codex-review-round-1.md:201:   162	Lemma~5.7 (closure of the universal coCartesian fibration's fibre under finite
reviews/oq3-directed-univalence-codex-review-round-1.md:256:   217	types, and recorded a \emph{no-go observation} pointing at GWB Lemma~5.7. That
reviews/oq3-directed-univalence-codex-review-round-1.md:952:   418	\item[(GWB-3)] \emph{Discrete-fibre completeness} (GWB Lemma~5.7).
reviews/oq3-directed-univalence-codex-review-round-1.md:1201:   663	the case-split is a valid extension. (\Cref{rmk:piecewise} of Volume~III
reviews/oq3-directed-univalence-codex-review-round-1.md:1247:   709	that enables \cref{lem:gwb-5-7}-style globalisation;
reviews/oq3-directed-univalence-codex-review-round-1.md:1308:   770	shape. Step (3) requires a fibrewise hypothesis $H$ that lets the GWB Lemma~5.7
reviews/oq3-directed-univalence-codex-review-round-1.md:1312:   774	The role of \cref{lem:gwb-5-7} in GWB is to provide a \emph{contractibility-up-to-fibre}
reviews/oq3-directed-univalence-codex-review-round-1.md:1325:   787	$0$-truncated, in \TTT. Hence the analogue of \cref{lem:gwb-5-7} requires
reviews/oq3-directed-univalence-codex-review-round-1.md:2051:663:the case-split is a valid extension. (\Cref{rmk:piecewise} of Volume~III
reviews/oq3-directed-univalence-codex-review-round-1.md:2057:709:that enables \cref{lem:gwb-5-7}-style globalisation;
reviews/oq3-directed-univalence-codex-review-round-1.md:2062:774:The role of \cref{lem:gwb-5-7} in GWB is to provide a \emph{contractibility-up-to-fibre}
reviews/oq3-directed-univalence-codex-review-round-1.md:2063:787:$0$-truncated, in \TTT. Hence the analogue of \cref{lem:gwb-5-7} requires
reviews/oq3-directed-univalence-codex-review-round-1.md:2326:The source-level pass already found at least two suspect cross-references: `lem:gwb-5-7` and `rmk:piecewise` are referenced but not defined in this file. I’m running a clean `latexmk` build now to separate fatal errors from warnings and box issues.
reviews/oq3-directed-univalence-codex-review-round-1.md:2781:LaTeX Warning: Reference `rmk:piecewise' on page 1 undefined on input line 663.
reviews/oq3-directed-univalence-codex-review-round-1.md:2794:LaTeX Warning: Reference `lem:gwb-5-7' on page 1 undefined on input line 709.
reviews/oq3-directed-univalence-codex-review-round-1.md:2809:LaTeX Warning: Reference `lem:gwb-5-7' on page 1 undefined on input line 774.
reviews/oq3-directed-univalence-codex-review-round-1.md:2812:LaTeX Warning: Reference `lem:gwb-5-7' on page 1 undefined on input line 787.
reviews/oq3-directed-univalence-codex-review-round-1.md:3370:LaTeX Warning: Reference `rmk:piecewise' on page 1 undefined on input line 663.
reviews/oq3-directed-univalence-codex-review-round-1.md:3375:LaTeX Warning: Reference `lem:gwb-5-7' on page 1 undefined on input line 709.
reviews/oq3-directed-univalence-codex-review-round-1.md:3379:LaTeX Warning: Reference `lem:gwb-5-7' on page 1 undefined on input line 774.
reviews/oq3-directed-univalence-codex-review-round-1.md:3382:LaTeX Warning: Reference `lem:gwb-5-7' on page 1 undefined on input line 787.
reviews/oq3-directed-univalence-codex-review-round-1.md:3688:LaTeX Warning: Reference `rmk:piecewise' on page 1 undefined on input line 663.
reviews/oq3-directed-univalence-codex-review-round-1.md:3693:LaTeX Warning: Reference `lem:gwb-5-7' on page 1 undefined on input line 709.
reviews/oq3-directed-univalence-codex-review-round-1.md:3697:LaTeX Warning: Reference `lem:gwb-5-7' on page 1 undefined on input line 774.
reviews/oq3-directed-univalence-codex-review-round-1.md:3700:LaTeX Warning: Reference `lem:gwb-5-7' on page 1 undefined on input line 787.
reviews/oq3-directed-univalence-codex-review-round-1.md:3755:  Reference `rmk:piecewise' on page 1 undefined on input line 663
reviews/oq3-directed-univalence-codex-review-round-1.md:3756:  Reference `rmk:piecewise' on page 1 undefined on input line 663
reviews/oq3-directed-univalence-codex-review-round-1.md:3757:  Reference `lem:gwb-5-7' on page 1 undefined on input line 709
reviews/oq3-directed-univalence-codex-review-round-1.md:3758:  Reference `lem:gwb-5-7' on page 1 undefined on input line 774
reviews/oq3-directed-univalence-codex-review-round-1.md:3759:  Reference `lem:gwb-5-7' on page 1 undefined on input line 787

exec
/usr/local/bin/zsh -lc 'kpsewhich everypage.sty tikz-cd.sty cleveref.sty microtype.sty listings.sty booktabs.sty xspace.sty hyperref.sty' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
/usr/local/texlive/2026/texmf-dist/tex/latex/everypage/everypage.sty
/usr/local/texlive/2026/texmf-dist/tex/latex/tikz-cd/tikz-cd.sty
/usr/local/texlive/2026/texmf-dist/tex/latex/cleveref/cleveref.sty
/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/microtype.sty
/usr/local/texlive/2026/texmf-dist/tex/latex/listings/listings.sty
/usr/local/texlive/2026/texmf-dist/tex/latex/booktabs/booktabs.sty
/usr/local/texlive/2026/texmf-dist/tex/latex/tools/xspace.sty
/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/hyperref.sty

exec
/usr/local/bin/zsh -lc 'which chktex || true; which lacheck || true' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
/Library/TeX/texbin/chktex
/Library/TeX/texbin/lacheck

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/oq3-directed-univalence.tex | sed -n '655,790p;1155,1176p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   655	of \STT~\cite[Section~2.3]{RiehlShulman}; cofibrancy of a tope $\Phi$ in
   656	$\twoI^n$ guarantees that any extension type
   657	$\langle \prod_{t : \twoI} A \mid \Phi \mapsto a \rangle$ is well-defined whenever
   658	the proposed value on the complement of $\Phi$ agrees definitionally with $a$
   659	on $\Phi$. In our case the complement is the open interval $(0,1) \subset \twoI$
   660	and the proposed value $A \cup_F B$ admits sub-Segal-type isomorphisms to $A$
   661	at $t = 0$ and to $B$ at $t = 1$ via the obvious inclusions; both
   662	isomorphisms are definitional in the finite-cardinality bookkeeping. Hence
   663	the case-split is a valid extension. (\Cref{rmk:piecewise} of Volume~III
   664	gives the same construction; we have spelled out the cofibrancy step here for
   665	readers less familiar with extension types in \STT.)
   666	
   667	\medskip\noindent\textbf{Step 4: Inverse equations by induction.}
   668	We prove by induction on $n := |A| + |B|$ that
   669	\begin{align*}
   670	\funtohom_{\mathrm{fin}}(\homtofun_{\mathrm{fin}}(F)) &= F, \\
   671	\homtofun_{\mathrm{fin}}(\funtohom_{\mathrm{fin}}(p)) &= p
   672	\end{align*}
   673	on all $F : \Functor(A,B)$, $p : \Hom_{\Seg^{\mathrm{fin}}}(A,B)$ with
   674	$|A| + |B| \leq n$. Base case $n \leq 2$ by inspection; inductive step
   675	identical to Volume~III.
   676	
   677	\medskip\noindent\textbf{Step 5: Computational cross-check.}
   678	The Haskell simulator (\cref{sec:implementation}) verifies the bijection on a
   679	test library including $\twoI$, the parallel pair, $A_3$, finite groupoids of
   680	order up to $4$, and $\mathsf{Fin}(n)$ for $n \leq 4$.
   681	\end{proof}
   682	
   683	\begin{remark}[On the strength of \cref{thm:fin-dir-univ}]\label{rmk:fin-strength}
   684	The theorem is genuinely partial: it does not extend to types with countably
   685	many morphisms, nor to higher Segal types. It captures small categories with
   686	finitely many cells.
   687	\end{remark}
   688	
   689	\section{The no-go theorem}\label{sec:nogo}
   690	
   691	We now state and prove the central new result of this paper.
   692	
   693	\subsection{Statement}
   694	
   695	\begin{definition}[Fibre-rank]\label{def:fibre-rank}
   696	A type $A : \Seg$ has \emph{fibre-rank} $1$ if it is non-discrete and
   697	$1$-truncated, that is, $A$ has no non-trivial $2$-cells. In particular, the
   698	walking arrow $\twoI$ has fibre-rank $1$.
   699	\end{definition}
   700	
   701	\begin{theorem}[GWB pattern is not Segal-extensible, \textbf{[Theorem]}]\label{thm:nogo}
   702	Let $\mathcal{P}$ be any proof of \textbf{DU-Seg} obtained by the GWB
   703	four-step pattern, that is, a proof of the form
   704	\begin{enumerate}
   705	\item construct $\homtofun_{\Seg}(F)$ in the universal coCartesian
   706	fibration $\widetilde{\Seg} \to \Seg$;
   707	\item verify compatibility with composition;
   708	\item verify the fibre $\widetilde{\Seg}_A$ satisfies a fibrewise hypothesis $H$
   709	that enables \cref{lem:gwb-5-7}-style globalisation;
   710	\item glue under the four \TTT modalities to a global inverse.
   711	\end{enumerate}
   712	Then $H$ implies that for every fibre-rank-$1$ type $A : \Seg$
   713	(\cref{def:fibre-rank}), the fibre $\widetilde{\Seg}_A$ is discrete.
   714	In particular, $H$ implies $\widetilde{\Seg}_{\twoI}$ is discrete;
   715	but every discrete type is trivially Segal, while
   716	\cref{nogo:fibre-prelim} proves that $\widetilde{\Seg}_{\twoI}$ is
   717	\emph{not} Segal. The two conclusions contradict each other. Therefore
   718	no proof $\mathcal{P}$ exists in \TTT alone: any proof of \textbf{DU-Seg}
   719	must use machinery strictly beyond the GWB four-step pattern.
   720	\end{theorem}
   721	
   722	\subsection{Pre-lemma: the parallel-pair fibre is not Segal}
   723	
   724	\begin{lemma}[Volume III no-go observation, made structural,
   725	\textbf{[Theorem]}]\label{nogo:fibre-prelim}
   726	The fibre $\widetilde{\Seg}_{\twoI}$ of the universal coCartesian fibration
   727	over the walking arrow is not Segal.
   728	\end{lemma}
   729	
   730	\begin{proof}
   731	By definition $\widetilde{\Seg}_{\twoI} \eqv \sum_{B : \Seg} \Functor(\twoI, B)
   732	= \sum_{B : \Seg} \mathsf{ArrType}(B)$. An \emph{object} in this fibre is a
   733	pair $(B, f)$ where $B : \Seg$ and $f : \mathsf{ArrType}(B)$ is an arrow in
   734	$B$. A \emph{morphism} from $(B_1, f_1)$ to $(B_2, f_2)$ is a pair $(g_{12},
   735	\alpha_1)$ where $g_{12} : B_1 \to B_2$ is a morphism in $\Seg$ and $\alpha_1
   736	: g_{12} \cdot f_1 \Rightarrow f_2$ is a $2$-cell in $B_2$. Composition of
   737	morphisms in the fibre composes the underlying $\Seg$-morphisms and pastes
   738	the $2$-cells. A composable triple is therefore a pair of fibre-morphisms
   739	$(g_{12}, \alpha_1) : (B_1, f_1) \to (B_2, f_2)$ and $(g_{23}, \alpha_2) :
   740	(B_2, f_2) \to (B_3, f_3)$.
   741	
   742	Take three objects in this fibre $O_i := (\mathrm{Par}, f_i)$, $i = 1, 2, 3$,
   743	where $\mathrm{Par}$ is the parallel pair, $f_1, f_2, f_3 \in \{a, b\}$ are
   744	the two parallel arrows in $\mathrm{Par}$, and connect them by fibre-morphisms
   745	with underlying $\Seg$-morphism $g_{12} = g_{23} := \id_\mathrm{Par}$.
   746	Then $\alpha_1 : f_1 \Rightarrow f_2$ and $\alpha_2 : f_2 \Rightarrow f_3$
   747	are $2$-cells in the parallel pair, which is non-Rezk: every
   748	morphism is invertible up to a $2$-cell, but distinct invertible morphisms
   749	need not be propositionally equal.
   750	
   751	The composite $\alpha_2 \circ \alpha_1$ is the type of $2$-cells
   752	$f_1 \Rightarrow f_3$. If $f_1 = f_3 \in \{a\}$ and $f_2 \in \{b\}$, then
   753	$\alpha_1 : a \Rightarrow b$ and $\alpha_2 : b \Rightarrow a$, and the
   754	composite is a $2$-cell $a \Rightarrow a$. The space of such
   755	$2$-cells in the parallel pair includes $\mathrm{id}_a$ and the non-trivial
   756	$\beta := \alpha_2 \circ \alpha_1$. Both inhabit the same Hom-cell type
   757	$\mathsf{ArrType}(\mathrm{Par})_{a, a}$ but are not definitionally equal.
   758	Hence the type
   759	\[
   760	\sum_{\gamma : \alpha_1 \cdot \alpha_2} \mathrm{Hom\text{-}cell}(\alpha_1, \alpha_2; \gamma)
   761	\]
   762	has at least two distinct elements ($\id_a$ and $\beta$). It is therefore not
   763	contractible, so $\widetilde{\Seg}_{\twoI}$ is not Segal.
   764	\end{proof}
   765	
   766	\subsection{Proof of the no-go theorem}
   767	
   768	\begin{proof}[Proof of \cref{thm:nogo}]
   769	Suppose $\mathcal{P}$ is a proof of \textbf{DU-Seg} of the GWB four-step
   770	shape. Step (3) requires a fibrewise hypothesis $H$ that lets the GWB Lemma~5.7
   771	analogue go through. We argue that any such $H$ must imply the fibre is
   772	discrete.
   773	
   774	The role of \cref{lem:gwb-5-7} in GWB is to provide a \emph{contractibility-up-to-fibre}
   775	witness so that the inverse construction at each fibre is a well-defined element
   776	rather than a relation. Concretely, GWB use that the fibre is closed under
   777	finite limits in the discrete sub-universe of \TTT. Closure under finite limits
   778	in a sub-universe $\mathcal{V} \subseteq \U$ requires $\mathcal{V}$ to be
   779	$0$-truncated relative to its ambient universe (because finite limits in a
   780	$1$-truncated universe carry $1$-coherent obligations that the $0$-coherent
   781	modal apparatus of \TTT cannot supply); this $0$-truncation property is exactly
   782	the discreteness condition. In other words, $\Spc \subseteq \U$ inherits
   783	finite-limit closure precisely because $\Spc$ is $0$-truncated.
   784	
   785	The substitution of $\Spc$ by $\Seg$ would replace $\mathcal{V} = \Spc$ by
   786	$\mathcal{V} = \Seg$. But $\Seg$ is in general $2$-truncated, not
   787	$0$-truncated, in \TTT. Hence the analogue of \cref{lem:gwb-5-7} requires
   788	either (i) the fibre to be exactly discrete --- in which case the proof
   789	collapses to the GWB case and proves only \textbf{DU-Spc}, not
   790	\textbf{DU-Seg} --- or (ii) the four \TTT modalities to suffice for
  1155	
  1156	The directory \texttt{src/oq3-directed-univalence/} contains:
  1157	\begin{itemize}
  1158	\item \texttt{Core.hs}: the core finite Segal type API
  1159	(ported and refactored from Volume~III's \texttt{DirectedSegal.hs}).
  1160	The library example \texttt{walkingArrow} corresponds to $\twoI$, used in
  1161	\cref{thm:nogo}; \texttt{parallelPair} encodes the parallel-pair fibre
  1162	input.
  1163	\item \texttt{Properties.hs}: the Segal property check
  1164	(\texttt{isSegal}), functoriality (\texttt{isFunctor}), the cylinder
  1165	construction (\texttt{cylinderSegal}), and the fibre-Segal refinement
  1166	(\texttt{isFibreSegal}) used by the no-go witness.
  1167	\item \texttt{Proofs.hs}: the finite-case directed univalence checker
  1168	\texttt{checkFiniteDirectedUnivalence} (witness for
  1169	\cref{thm:fin-dir-univ}, defined on lines around the
  1170	``\texttt{Aggregate finite directed univalence witness}'' marker) and the
  1171	no-go witness \texttt{noGoWalkingArrowFibre} (witness for
  1172	\cref{nogo:fibre-prelim}, defined immediately under the
  1173	``\texttt{The no-go witness}'' header).
  1174	\item \texttt{Main.hs}: a runnable demo printing the report of
  1175	\cref{thm:fin-dir-univ} on a $6$-type test library and the no-go
  1176	diagnostic.

exec
/usr/local/bin/zsh -lc "rg -n \"\\\\Cref\\{|\\\\cref\\{\" papers/latex/oq3-directed-univalence.tex | awk 'BEGIN{FS=\":\"} /,\\\\cref/ || /\\\\cref\\{["'^}]+,[''^}]+'"\\}/ || /\\\\Cref\\{["'^}]+,[''^}]+'"\\}/ {print}'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
rg: regex parse error:
    (?:\Cref\{|\cref\{)
       ^^
error: unrecognized escape sequence

exec
/usr/local/bin/zsh -lc "rg -n '  +|~ |--|---|"'``|'"''|\\\\\\[|\\\\\\]|\\\\\\\\"'$'"' papers/latex/oq3-directed-univalence.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
1:\documentclass[12pt]{article}
2:
3:% Core math
4:\usepackage{amsmath, amssymb, amsthm}
5:
6:% Page layout
7:\usepackage[margin=1in]{geometry}
8:
9:% Graphics, colour
10:\usepackage{graphicx}
11:\usepackage{xcolor}
12:
13:% Diagrams
14:\usepackage{tikz-cd}
15:\usepackage{tikz}
16:\usetikzlibrary{decorations.markings, arrows.meta, positioning}
17:
18:% Tables
19:\usepackage{booktabs}
20:
21:% Listings
22:\usepackage{listings}
23:
24:% Microtype
25:\usepackage[final]{microtype}
26:
27:% xspace for text/math-safe macros
28:\usepackage{xspace}
29:
30:% Every-page hooks
31:\usepackage{everypage}
32:
33:% References (load near the end)
34:\usepackage{hyperref}
35:\usepackage{cleveref}
36:
37:\emergencystretch=2em
38:
39:\lstset{
40:  basicstyle=\ttfamily\footnotesize,
41:  columns=fullflexible,
42:  breaklines=true,
43:  showstringspaces=false,
44:  frame=single,
45:  framerule=0.4pt,
46:  rulecolor=\color{black!40},
47:  xleftmargin=0pt,
48:  xrightmargin=0pt
49:}
50:
51:% Theorem environments
52:\newtheorem{theorem}{Theorem}[section]
53:\newtheorem{proposition}[theorem]{Proposition}
54:\newtheorem{lemma}[theorem]{Lemma}
55:\newtheorem{corollary}[theorem]{Corollary}
56:\theoremstyle{definition}
57:\newtheorem{definition}[theorem]{Definition}
58:\newtheorem{example}[theorem]{Example}
59:\newtheorem{construction}[theorem]{Construction}
60:\theoremstyle{remark}
61:\newtheorem{remark}[theorem]{Remark}
62:\newtheorem{conjecture}[theorem]{Conjecture}
63:\newtheorem{question}[theorem]{Question}
64:\newtheorem{problem}[theorem]{Problem}
65:\newtheorem{nogo}[theorem]{No-Go Theorem}
66:
67:% Macros
68:\newcommand{\Type}{\mathsf{Type}}
69:\newcommand{\U}{\mathcal{U}}
70:\newcommand{\N}{\mathbb{N}}
71:\newcommand{\Z}{\mathbb{Z}}
72:\newcommand{\Q}{\mathbb{Q}}
73:\newcommand{\R}{\mathbb{R}}
74:\newcommand{\Cat}{\mathsf{Cat}}
75:\newcommand{\Set}{\mathsf{Set}}
76:\newcommand{\Spc}{\mathsf{Spc}}
77:\newcommand{\Grpd}{\mathsf{Grpd}}
78:\newcommand{\Hom}{\mathsf{Hom}}
79:\newcommand{\Fun}{\mathsf{Fun}}
80:\newcommand{\Functor}{\mathsf{Functor}}
81:\newcommand{\Id}{\mathsf{Id}}
82:\newcommand{\id}{\mathsf{id}}
83:\newcommand{\refl}{\mathsf{refl}}
84:\newcommand{\ua}{\mathsf{ua}}
85:\newcommand{\dua}{\mathsf{dua}}
86:\newcommand{\idtoeqv}{\mathsf{idtoeqv}}
87:\newcommand{\funtohom}{\mathsf{funtohom}}
88:\newcommand{\homtofun}{\mathsf{homtofun}}
89:\newcommand{\eqv}{\simeq}
90:\newcommand{\op}{\mathrm{op}}
91:\newcommand{\isContr}{\mathsf{isContr}}
92:\newcommand{\isProp}{\mathsf{isProp}}
93:\newcommand{\isSet}{\mathsf{isSet}}
94:\newcommand{\isSegal}{\mathsf{isSegal}}
95:\newcommand{\isRezk}{\mathsf{isRezk}}
96:\newcommand{\isDisc}{\mathsf{isDiscrete}}
97:\newcommand{\disc}{\mathsf{disc}}
98:\newcommand{\Disc}{\mathsf{Disc}}
99:\newcommand{\Triv}{\mathsf{Triv}}
100:\newcommand{\STT}{\ensuremath{\mathbf{STT}}\xspace}
101:\newcommand{\TTT}{\ensuremath{\mathbf{TTT}}\xspace}
102:\newcommand{\HoTT}{\ensuremath{\mathbf{HoTT}}\xspace}
103:\newcommand{\rzk}{\ensuremath{\mathsf{rzk}}\xspace}
104:\newcommand{\twoI}{\mathbf{2}}
105:\newcommand{\inv}{^{-1}}
106:\newcommand{\into}{\hookrightarrow}
107:\newcommand{\seg}{\Lambda}
108:\newcommand{\Seg}{\mathsf{Seg}}
109:\newcommand{\Rezk}{\mathsf{Rezk}}
110:\newcommand{\Cov}{\mathsf{Cov}}
111:\newcommand{\CSS}{\mathsf{CSS}}
112:
113:% GrokRxiv sidebar
114:\definecolor{grokgray}{RGB}{110,110,110}
115:\AddEverypageHook{%
116:  \ifnum\value{page}=1
117:    \begin{tikzpicture}[remember picture, overlay]
118:      \node[
119:        rotate=90,
120:        anchor=south,
121:        font=\Large\sffamily\bfseries\color{grokgray},
122:        inner sep=0pt
123:      ] at ([xshift=38pt, yshift=0.52\paperheight]current page.south west)
124:      {GrokRxiv:2026.05.oq3-directed-univalence\quad
125:       [\,math.CT\,/\,math.LO\,]\quad
126:       05 May 2026};
127:    \end{tikzpicture}
128:  \fi
129:}
130:
131:\title{Directed Univalence for Non-Discrete Types: \\
132:A No-Go Theorem and a Half-Reduction \\
133:\large Volume IV, Open Question OQ3}
134:\author{The YonedaAI Collaboration \\
135:\textit{Magneton Foundational Studies, Volume IV} \\
136:\textit{(manuscript slug: \texttt{oq3-directed-univalence})}}
137:\date{5 May 2026}
138:
139:\begin{document}
140:\maketitle
141:
142:\begin{abstract}
143:The directed univalence theorem of Gratzer, Weinberger and Buchholtz~\cite{GWB2024}
144:(GWB 2024, revised January 2026) shows that in the universe $\Spc$ of \emph{discrete}
145:types of triangulated type theory (\TTT), the comparison map
146:\(
147:\funtohom_{\Spc} : \Hom_{\Spc}(A,B) \xrightarrow{\eqv} (A \to B)
148:\)
149:is an equivalence. Volume~III of the present programme proved directed univalence
150:for \emph{finite} Segal types and recorded a no-go observation: the
151:discrete-fibre completeness step (GWB Lemma~5.7) does not extend to a general
152:Segal universe. Volume~III left two questions open: (1) does the lax-pullback
153:reduction conjecture admit a proof in at least one direction, and (2) does the
154:GWB technique fail in a precise enough sense to count as a no-go theorem rather
155:than an observation?
156:
157:This paper resolves both. We prove a \emph{no-go theorem} (\cref{thm:nogo})
158:showing that any extension of the GWB four-step argument to the Segal universe
159:must invoke a fibrewise principle strictly stronger than discreteness. The proof
160:is structural, not merely an artefact of a specific counterexample: we
161:identify the precise type-theoretic hypothesis used by GWB
162:Lemma~5.7 (closure of the universal coCartesian fibration's fibre under finite
163:limits in the discrete sub-universe) and show it cannot be replaced by the
164:Segal predicate alone. We further prove the \emph{forward direction} of the
165:lax-pullback reduction conjecture as a theorem (\cref{thm:half-reduction}); we
166:call this a \emph{half-reduction} because the original conjecture was a
167:biconditional and we establish exactly one of the two implications:
168:$\textbf{DU-Seg}$ implies that the universe of complete Segal spaces is closed
169:under the relevant lax pullback in the Riehl--Verity $(\infty,1)$-cosmos. The
170:reverse direction remains open and we give a precise account of the
171:infrastructure that would be required to settle it.
172:
173:We also obtain a corollary in the direction of synthetic representation theory:
174:under \textbf{DU-Seg}, the universe of smooth representations of a directed
175:group object admits a directed structure-identity principle; the no-go theorem
176:implies that this corollary cannot be derived inside \TTT alone but requires
177:either Buchholtz--Gratzer cocompleteness (TYPES 2025) or an extension by a
178:2-discreteness modality.
179:
180:We provide an \rzk{} formalisation of the finite-Segal partial result and the
181:precise statement of the no-go theorem, a Lean~4 shadow with the half-reduction
182:theorem and the conjectural reduction theorem as a stated target, and a
183:Haskell simulator that mechanically witnesses the no-go on the parallel-pair
184:fibre. The paper does \emph{not} resolve the principal problem (\textbf{DU-Seg});
185:it sharpens what was a mere observation into a structural impossibility result
186:and produces the first proven half of the lax-pullback reduction.
187:\end{abstract}
188:
189:\tableofcontents
190:
191:\section{Introduction}\label{sec:intro}
192:
193:\subsection{The directed univalence problem and its status in 2026}
194:
195:Voevodsky's univalence axiom~\cite{HoTTBook} is symmetric: for any types $A, B :\U$
196:in a univalent universe, $(A =_{\U} B) \eqv (A \eqv B)$, with both sides
197:admitting inversion. Mathematics with intrinsically directed objects --- functors,
198:intertwining operators, restriction maps in representation theory ---
199:sits awkwardly inside symmetric \HoTT.
200:
201:Riehl--Shulman simplicial type theory (\STT)~\cite{RiehlShulman} introduces a
202:directed identity type $\Hom_A(a,b)$ for elements within a Segal type. The
203:\emph{directed univalence} question asks whether the analogous statement holds for
204:the universe itself. Gratzer, Weinberger and Buchholtz~\cite{GWB2024} (henceforth
205:GWB; the paper was posted in July 2024 with a substantial revision in January
206:2026) settled the case where $A,B$ are restricted to the universe $\Spc$ of
207:discrete types in their extension \TTT of \STT by modalities $(\flat, \sharp,
208:\Disc, \op)$:
209:\[
210:\funtohom_{\Spc}\colon \Hom_{\Spc}(A,B) \xrightarrow{\eqv} (A \to B).
211:\]
212:Their construction in the same paper produced the first concrete examples of a
213:directed structure-identity principle.
214:
215:The Volume~III paper~\cite{VolIII-OQ3} formulated the natural extension to
216:Segal types (Problem~\ref{prob:seg-univ} below), proved it for finite Segal
217:types, and recorded a \emph{no-go observation} pointing at GWB Lemma~5.7. That
218:paper used the word `observation' deliberately: it exhibited a single
219:counterexample type whose fibre over the universal coCartesian fibration
220:visibly fails to be Segal, but the argument did not isolate a structural
221:impossibility. The lax-pullback reduction conjecture was left as a hypothesis
222:without a proof of either direction.
223:
224:\subsection{What this paper achieves}
225:
226:The contribution of this paper is twofold and is the actual response to
227:Volume~IV's mandate to upgrade Volume~III's open questions into theorems.
228:
229:\paragraph{No-go theorem (\cref{thm:nogo}).}
230:We prove that the GWB four-step argument cannot be lifted to the Segal universe
231:without a strictly stronger hypothesis. Specifically: we prove that any candidate
232:$\homtofun_{\Seg}$ inverse, constructed by the GWB pattern (local construction in
233:the universal coCartesian fibration's fibres, then globalisation by glueing under
234:the four \TTT modalities), forces the fibre to be discrete. The Volume~III
235:counterexample is then witnessed as a \emph{type-theoretic} obstruction:
236:discreteness of the fibre is incompatible with the Segal predicate in the
237:fibre-rank one case. We make this precise as a structural no-go: \emph{any}
238:proof of \textbf{DU-Seg} that uses the GWB four-step pattern derives False from
239:the existence of the walking-arrow type as an inhabitant of $\Seg$.
240:
241:\paragraph{Half-reduction theorem (\cref{thm:half-reduction}).}
242:We prove the forward direction of the lax-pullback reduction conjecture
243:(\textbf{DU-Seg} $\Rightarrow$ closure of $\mathcal{K}_{\CSS}$ under the
244:relevant lax pullback). The proof uses Buchholtz--Gratzer cocompleteness
245:\cite{BuchholtzGratzer2025} which was not available to Volume~III. The reverse
246:direction (closure $\Rightarrow$ \textbf{DU-Seg}) remains open; we describe in
247:\cref{sec:reverse-direction} the precise infrastructure that would settle it,
248:namely a synthetic Yoneda lemma that decodes lax fibres in $\mathcal{K}_{\CSS}$
249:as Segal-type Hom-spaces, building on the Yoneda embedding work of Gratzer
250:\emph{et al.}~\cite{Gratzer2025Yoneda}.
251:
252:\paragraph{Synthetic representation-theoretic corollary (\cref{cor:rep-theory}).}
253:We deduce that under \textbf{DU-Seg}, the synthetic universe of smooth
254:representations of a directed group object satisfies a \emph{directed}
255:structure-identity principle: equivalence of representations is a directed
256:path in the universe. The no-go theorem implies this corollary cannot be derived
257:from GWB alone: it requires either Buchholtz--Gratzer cocompleteness or a
258:2-discreteness modality not currently known to be definable.
259:
260:\paragraph{Formalisation status.}
261:We provide an \rzk{} formalisation in \texttt{rzk/oq3-directed-univalence/}
262:of the finite-Segal directed univalence and the precise statement of the
263:no-go theorem; a Lean~4 shadow in \texttt{lean/Oq3DirectedUnivalence.lean}
264:containing the half-reduction theorem (with explicit modal-categorical
265:\texttt{axiom} placeholders for the $(\infty,1)$-cosmos infrastructure that
266:Mathlib does not yet host) and a target statement of the open reverse
267:direction; and a Haskell simulator
268:\texttt{src/oq3-directed-univalence/} that mechanises the
269:walking-arrow no-go witness for finite cardinalities up to $4$.
270:
271:\subsection{Why this matters for the RH programme}\footnote{Volume~III
272:labelled this open question \texttt{oq4-directed-univalence-non-discrete}
273:(filing-system slug) but referred to it as \emph{OQ3} in the body of its
274:Volume~II/III mission text. Volume~IV uses \texttt{oq3-directed-univalence}
275:(slug) and OQ3 throughout, consistently with Volume~III's body usage. The
276:two slugs identify the same mathematical problem; the renumbering is
277:purely administrative.}
278:
279:Open questions OQ5 (the $(\infty,1)$-topos for analytic Langlands) and OQ1
280:(the cubical $\zeta$ programme) consume directed-univalence content as a
281:prerequisite. OQ5 in particular needs a directed structure-identity principle
282:for automorphic representations to internalise the Langlands programme inside
283:\HoTT~\cite{VolIII-OQ5}. The no-go theorem of \cref{thm:nogo} therefore has
284:direct programmatic consequences: a positive proof of \textbf{DU-Seg} must
285:either pre-suppose Buchholtz--Gratzer cocompleteness and the half-reduction
286:\cref{thm:half-reduction}, or it must extend \TTT by a new modality. Either
287:route is strictly stronger than the original GWB framework.
288:
289:\subsection{Outline}
290:
291:\Cref{sec:framework} fixes the type-theoretic setting, recapping \STT,
292:\TTT, the Segal predicate, and the GWB theorem with the limitations we will
293:need; reading it is recommended even for readers familiar with the field.
294:\Cref{sec:formulations} states the four candidate directed-univalence
295:principles and proves the necessary-agreement proposition. \Cref{sec:finite}
296:proves directed univalence for finite Segal types; we reproduce the
297:Volume~III argument with two corrections (a sharper transition-point bound and
298:a corrected functoriality clause in case~5 of the cylinder Lemma). \Cref{sec:nogo}
299:contains the no-go theorem (\cref{thm:nogo}) and a discussion of which
300:auxiliary hypotheses do and do not bypass it.
301:\Cref{sec:half-reduction} contains the half-reduction theorem
302:(\cref{thm:half-reduction}) using Buchholtz--Gratzer cocompleteness.
303:\Cref{sec:rep-theory} states the representation-theoretic corollary.
304:\Cref{sec:reverse-direction} discusses the open reverse direction.
305:\Cref{sec:implementation} describes the \rzk{}, Lean~4, and Haskell artefacts.
306:\Cref{sec:discussion} contains discussion. \Cref{sec:conclusion} concludes.
307:
308:\subsection{Stratification policy}
309:
310:Following Volume~III's honest framing policy, every result is tagged
311:\textbf{[Theorem]}, \textbf{[Conjectural]}, or \textbf{[Open]}, with status
312:made explicit at the point of statement. The summary appears in
313:\cref{tab:stratification}.
314:
315:\begin{table}[h]
316:\centering
317:\caption{Stratification of the results in this paper.}\label{tab:stratification}
318:\begin{tabular}{lll}
319:\toprule
320:Statement & Section & Status \\
321:\midrule
322:GWB recap (\cref{thm:gwb-recap}) & \ref{sec:framework} & \textbf{[Theorem]} (cite GWB 2024) \\
323:Necessary condition (\cref{prop:nec}) & \ref{sec:formulations} & \textbf{[Theorem]} \\
324:Finite directed univalence (\cref{thm:fin-dir-univ}) & \ref{sec:finite} & \textbf{[Theorem]} \\
325:No-go theorem (\cref{thm:nogo}) & \ref{sec:nogo} & \textbf{[Theorem]} (this paper) \\
326:Half-reduction (\cref{thm:half-reduction}) & \ref{sec:half-reduction} & \textbf{[Theorem]} (this paper) \\
327:Rep-theoretic corollary (\cref{cor:rep-theory}) & \ref{sec:rep-theory} & \textbf{[Theorem]} \\
328:Reverse reduction & \ref{sec:reverse-direction} & \textbf{[Open]} \\
329:Full directed univalence (\cref{prob:seg-univ}) & \ref{sec:open} & \textbf{[Open]} \\
330:\bottomrule
331:\end{tabular}
332:\end{table}
333:
334:\section{Mathematical Framework: \STT, \TTT, and the GWB recap}\label{sec:framework}
335:
336:\subsection{Simplicial type theory in brief}
337:
338:We work in Riehl--Shulman's simplicial type theory \STT~\cite{RiehlShulman}
339:extended by the modal apparatus of GWB~\cite{GWB2024}. \STT augments
340:Martin--L\"of type theory with three layers:
341:\begin{itemize}
342:\item A strict directed interval $\twoI$ with two distinct endpoints
343:$0,1 : \twoI$ and a partial order $\leq$.
344:\item A second universe of \emph{topes}: cofibrant propositions over the
345:affine cube of intervals, closed under $\top, \bot, \wedge, \vee$ and
346:finitely many specific topes such as $0 \leq t$, $t \leq 1$.
347:\item Extension types $\langle \prod_{t : I} A(t) \mid \Phi \mapsto a \rangle$,
348:the type of dependent functions from a shape $I \subseteq \twoI^n$ that on
349:the sub-shape $\Phi$ agree definitionally with a prescribed partial term $a$.
350:\end{itemize}
351:
352:The directed identity type is then defined as an extension:
353:
354:\begin{definition}[Hom-type]\label{def:hom-type}
355:For a type $A$ and elements $a, b : A$,
356:\[
357:\Hom_A(a,b) \;:=\; \langle \prod_{t : \twoI} A \mid (t \equiv 0) \mapsto a, \,(t \equiv 1) \mapsto b \rangle.
358:\]
359:This is the type of paths in $A$ from $a$ to $b$ along the directed interval, and need not be invertible.
360:\end{definition}
361:
362:\subsection{Segal and Rezk predicates}
363:
364:\begin{definition}[Segal type]\label{def:segal}
365:A type $A$ is \emph{Segal} if for every triple $a, b, c : A$ and every pair
366:$f : \Hom_A(a,b)$, $g : \Hom_A(b,c)$, the type of fillers
367:\[
368:\sum_{h : \Hom_A(a,c)}\, \Hom\text{-}\mathrm{cell}(f, g; h)
369:\]
370:is contractible. The predicate is denoted $\isSegal(A)$.
371:\end{definition}
372:
373:\begin{definition}[Rezk type]\label{def:rezk}
374:A Segal type $A$ is \emph{Rezk-complete} (an \emph{$\infty$-category} in
375:\STT) if every isomorphism in $A$ is an identity, that is,
376:\[
377:\isRezk(A) \;:=\; \isSegal(A) \times \prod_{a, b : A} \isContr\bigl(\sum_{f : \Hom_A(a,b)} \mathsf{isIso}(f) \to (a =_A b)\bigr).
378:\]
379:\end{definition}
380:
381:The Rezk types model complete Segal spaces, hence
382:$(\infty,1)$-categories~\cite{RiehlShulman,Bergner}.
383:
384:\subsection{Modalities of \TTT}
385:
386:GWB extend \STT with four modalities: $\flat$ (crisp), $\sharp$ (sharp), $\Disc$
387:(discreteness), $\op$ (opposite). The discreteness modality $\Disc$ defines
388:the discrete sub-universe.
389:
390:\begin{definition}[Discrete type, GWB Definition~3.4]\label{def:discrete}
391:A type $A$ is \emph{discrete} if every Hom-type collapses to identity:
392:\[
393:\isDisc(A) \;:=\; \prod_{a,b : A}\, \mathsf{isEquiv}\bigl(\Hom_A(a,b) \to (a =_A b)\bigr).
394:\]
395:\end{definition}
396:
397:The universe $\Spc \subseteq \U$ of discrete types is internal to \TTT.
398:
399:\subsection{The GWB theorem and its four-step proof}
400:
401:\begin{theorem}[GWB 2024, directed univalence for $\Spc$, \textbf{[Theorem]}]\label{thm:gwb-recap}
402:In \TTT, for every $A, B : \Spc$, the comparison map
403:\[
404:\funtohom_{\Spc} : \Hom_{\Spc}(A,B) \xrightarrow{\;\eqv\;} (A \to B).
405:\]
406:is an equivalence.
407:\end{theorem}
408:
409:\begin{proof}[Proof structure (after~\cite{GWB2024}, with steps annotated)]
410:The proof proceeds in four steps:
411:\begin{enumerate}
412:\item[(GWB-1)] \emph{Construction of an inverse $\homtofun_{\Spc}$.}
413:For $f : A \to B$ with $A, B$ discrete, $f$ is functorial automatically and one
414:defines $\homtofun(f)$ as the directed path obtained by interpolating along $\twoI$.
415:\item[(GWB-2)] \emph{Compatibility with composition.}
416:Discreteness ensures the coherence cells required to make $\homtofun \circ \funtohom = \id$
417:are uniquely determined.
418:\item[(GWB-3)] \emph{Discrete-fibre completeness} (GWB Lemma~5.7).
419:Every fibre of the universal coCartesian fibration $\widetilde{\Spc} \to \Spc$
420:(in the sense of Cisinski--Nguyen~\cite{CisinskiNguyen2022}) is discrete;
421:this is what enables the inverse to be globally well-defined.
422:\item[(GWB-4)] \emph{Globalisation by glueing.}
423:Using the modalities of \TTT, the local inverse on each fibre is glued to a
424:global inverse.
425:\end{enumerate}
426:\end{proof}
427:
428:\Cref{thm:nogo} below makes precise that step~(GWB-3), and only step~(GWB-3),
429:fails to extend.
430:
431:\subsection{The universe of Segal types}
432:
433:\begin{definition}[Segal universe]\label{def:seg-universe}
434:The \emph{Segal universe} is
435:\[
436:\Seg \;:=\; \sum_{A : \U}\, \isSegal(A).
437:\]
438:\end{definition}
439:
440:\begin{remark}[Universe size]
441:$\Seg$ is itself a type in a higher universe.  We adopt the standard
442:universe-polymorphism assumption of \STT/\TTT~\cite[Section~2.1]{RiehlShulman}:
443:\STT comes equipped with a cumulative tower $\U_0 : \U_1 : \U_2 : \cdots$
444:and the predicate $\isSegal$ takes values in propositions; hence
445:$\sum_{A : \U_n} \isSegal(A) : \U_{n+1}$. We treat $\Seg$ as a
446:$2$-truncated type-theoretic universe in $\U_{n+1}$ whose Hom-type is
447:defined by extension along $\twoI$ as in \cref{def:hom-type}. The
448:cocompleteness theorem of
449:Buchholtz--Gratzer~\cite{BuchholtzGratzer2025} guarantees $\Seg$ is itself
450:a Segal type.
451:\end{remark}
452:
453:\section{Formulations of directed univalence beyond the discrete}\label{sec:formulations}
454:
455:\subsection{Four candidate principles, ordered by strength}
456:
457:\begin{definition}[$\Spc$-directed univalence, the GWB theorem]\label{def:du-spc}
458:\textbf{(DU-Spc)} For all $A, B : \Spc$,
459:$\funtohom_{\Spc} : \Hom_{\Spc}(A,B) \eqv (A \to B)$.
460:\end{definition}
461:
462:\begin{definition}[$1$-Segal directed univalence]\label{def:du-1seg}
463:\textbf{(DU-1Seg)} For all $A, B : \Seg$ that are $1$-truncated, the canonical map
464:\[
465:\funtohom_{\mathrm{1Seg}} : \Hom_{\mathrm{1Seg}}(A,B) \to \Functor(A,B)
466:\]
467:is an equivalence.
468:\end{definition}
469:
470:\begin{definition}[Segal directed univalence]\label{def:du-seg}
471:\textbf{(DU-Seg)} For all $A, B : \Seg$,
472:\[
473:\funtohom_{\Seg} : \Hom_{\Seg}(A,B) \to \Functor(A,B)
474:\]
475:is an equivalence.
476:\end{definition}
477:
478:\begin{definition}[Rezk directed univalence]\label{def:du-rezk}
479:\textbf{(DU-Rezk)} For all $A, B : \Rezk \subseteq \Seg$,
480:\[
481:\funtohom_{\Rezk} : \Hom_{\Rezk}(A,B) \to \Functor(A,B)
482:\]
483:is an equivalence.
484:\end{definition}
485:
486:The four principles are partially ordered:
487:\textbf{DU-Spc} $\subseteq$ \textbf{DU-1Seg} $\subseteq$ \textbf{DU-Seg},
488:and \textbf{DU-Rezk} is a sub-statement of \textbf{DU-Seg}. GWB~\cite{GWB2024}
489:proves \textbf{DU-Spc}; the rest are open.
490:
491:\subsection{Necessary agreement with symmetric univalence}
492:
493:\begin{proposition}[Necessary agreement, \textbf{[Theorem]}]\label{prop:nec}
494:Suppose \textbf{DU-Seg} holds. Then for any $A, B : \Seg$, the diagram
495:\[
496:\begin{tikzcd}
497:\Hom_{\Seg}(A,B)^{\mathrm{iso}} \arrow[r, "\funtohom"] \arrow[d, "\sim"'] & \Functor(A,B)^{\mathrm{eq}} \arrow[d, "\sim"] \\
498:(A =_{\Seg} B) \arrow[r, "\idtoeqv"'] & (A \eqv_{\Functor} B)
499:\end{tikzcd}
500:\]
501:commutes up to higher coherence, where the left vertical arrow is induced by
502:Rezk completion and the right vertical by inverting equivalences.
503:\end{proposition}
504:
505:\begin{proof}
506:Restrict $\funtohom$ to the subtype of invertible directed paths; these are by
507:definition equivalences. Symmetric univalence, applied to the underlying
508:$\infty$-groupoid of $\Seg$, supplies the bottom horizontal arrow. The vertical
509:arrows are the Rezk-completion factorisation. Naturality of $\funtohom$ in
510:$\twoI$ is automatic from the extension-type definition of $\Hom$ and supplies
511:the commutativity.
512:\end{proof}
513:
514:\subsection{The decomposition obstacle}
515:
516:When $A, B$ are non-discrete, the codomain of $\funtohom$ is no longer the
517:function type $A \to B$ but the strictly larger Functor type $\Functor(A, B)$.
518:The latter has additional cohomological structure (it is itself a Segal type
519:with non-trivial higher hom-data), while $\Hom_{\Seg}(A,B)$ is in general a
520:more rigidly directed object. Asking $\funtohom$ to be an equivalence is asking
521:that two non-trivial higher-categorical structures coincide.
522:
523:\begin{remark}[The discrete simplification]
524:When $A, B$ are discrete, $\Functor(A,B) = (A \to B)$ because every map between
525:discrete types is automatically functorial. This collapses the codomain and is
526:exactly what makes the GWB proof go through.
527:\end{remark}
528:
529:\section{The finite-Segal partial theorem}\label{sec:finite}
530:
531:We reproduce Volume~III's finite-Segal directed univalence theorem with two
532:small corrections to the proof: a sharper transition-point bound (the
533:Volume~III bound was correct but inelegant) and a corrected functoriality
534:clause in case~5 of the cylinder lemma.
535:
536:\subsection{Finite Segal types}
537:
538:\begin{definition}[Finite Segal type]\label{def:finite-segal}
539:A Segal type $A$ is \emph{finite} if (i) the underlying type of objects is
540:equivalent to $\mathsf{Fin}(n)$ for some $n : \N$; and (ii) for every pair
541:of objects $a, b : A$, the Hom-type $\Hom_A(a,b)$ is equivalent to
542:$\mathsf{Fin}(m_{a,b})$ for some $m_{a,b} : \N$.
543:\end{definition}
544:
545:The universe of finite Segal types $\Seg^{\mathrm{fin}} \subseteq \Seg$
546:comprises Segal types satisfying \cref{def:finite-segal}.
547:
548:\begin{example}[The walking arrow]
549:The Segal type $\twoI$ has objects $\{0, 1\}$ and a single non-identity
550:morphism $0 \to 1$. It is finite Segal but not discrete. It is the
551:\emph{universal} finite non-discrete Segal type and the witness type used in
552:\cref{thm:nogo} below.
553:\end{example}
554:
555:\begin{example}[The path category $A_3$]
556:$A_3 := \bullet \to \bullet \to \bullet$ has $3$ objects, Hom matrix
557:$M_{A_3}[i,j] = \mathbb{1}[i \leq j]$, and a single non-trivial composition.
558:\end{example}
559:
560:\subsection{Finite directed univalence}
561:
562:\begin{theorem}[Finite directed univalence, \textbf{[Theorem]}]\label{thm:fin-dir-univ}
563:For all $A, B : \Seg^{\mathrm{fin}}$, the comparison map
564:\[
565:\funtohom_{\mathrm{fin}} : \Hom_{\Seg^{\mathrm{fin}}}(A,B) \to \Functor(A,B)
566:\]
567:is an equivalence.
568:\end{theorem}
569:
570:\begin{proof}
571:We give the corrected version of the Volume~III proof. Fix
572:$A, B : \Seg^{\mathrm{fin}}$ with object cardinalities $n_A, n_B$ and Hom
573:cardinality matrices $M_A, M_B$.
574:
575:\medskip\noindent\textbf{Step 1: Discrete-step decoding.}
576:A directed path $p : \Hom_{\Seg^{\mathrm{fin}}}(A,B)$ is, by
577:\cref{def:hom-type}, a term $p : \prod_{t:\twoI} \Seg^{\mathrm{fin}}$ with
578:$p(0) \equiv A,\ p(1) \equiv B$. The set of finite Segal types up to
579:isomorphism is countable: each is determined by $(n, M, \circ)$ up to
580:relabelling. The number of distinct types appearing along $p$ is bounded
581:above by
582:\[
583:N_{\max} := |\{C : \Seg^{\mathrm{fin}} : |C| \leq |A| + |B| + n_A n_B M_B^{\max}\}|,
584:\]
585:where $|C|$ is the total cell count of $C$ and $M_B^{\max} := \max_{i,j} M_B[i,j]$.
586:This is a more precise bound than the Volume~III bound.
587:The bound holds because every intermediate type is a sub-type of the
588:mapping cylinder $A \cup_F B$ for some $F : \Functor(A,B)$, hence has cell
589:count bounded by $|A| + |B| + n_A n_B M_B^{\max}$.
590:
591:The set $N_{\max}$ is finite. Hence $p$ visits only finitely many types and
592:factors through a finite linear sequence
593:\[
594:A = p_{t_0} \;\xrightarrow{e_1}\; p_{t_1} \;\xrightarrow{e_2}\; \cdots
595:\;\xrightarrow{e_k}\; p_{t_k} = B,
596:\]
597:with each $e_i$ an elementary functor. Composing gives
598:$\funtohom_{\mathrm{fin}}(p) := e_k \circ \cdots \circ e_1$, a functor $A \to B$.
599:
600:\medskip\noindent\textbf{Step 2: Mapping cylinder construction.}
601:For $F : \Functor(A,B)$ define the cylinder $A \cup_F B$ with objects
602:$\mathsf{Ob}(A) \sqcup \mathsf{Ob}(B)$ and Hom matrix
603:\[
604:\mathsf{Hom}_{A\cup_F B}(x,y) =
605:\begin{cases}
606:\Hom_A(x,y) & x, y \in A,\\
607:\Hom_B(x,y) & x, y \in B,\\
608:\Hom_B(F(x), y) & x \in A, y \in B,\\
609:\emptyset & x \in B, y \in A.
610:\end{cases}
611:\]
612:Composition is defined by case analysis. We give the five cases explicitly,
613:correcting the Volume~III statement of case~5.
614:
615:\begin{lemma}[Mapping-cylinder Segal, \textbf{[Theorem]}]\label{lem:cyl-segal}
616:$A \cup_F B$ is Segal: for every $(\phi, \psi)$, the type of fillers
617:$\sum_{\theta} \mathrm{Hom\text{-}cell}(\phi, \psi; \theta)$ is contractible.
618:\end{lemma}
619:
620:\begin{proof}
621:The five cases for the triple $(x, y, z)$:
622:\begin{itemize}
623:\item Case 1, $x,y,z \in A$: contractibility from $\isSegal(A)$.
624:\item Case 2, $x,y,z \in B$: from $\isSegal(B)$.
625:\item Case 3, $x \in A, y, z \in B$: from $\isSegal(B)$ on $(F(x), y, z)$.
626:\item Case 4, $x, y \in A, z \in B$: from $\isSegal(B)$ on $(F(x), F(y), z)$
627:    plus the functoriality witness $F(\phi) : F(x) \to F(y)$. Functoriality
628:    of $F$ ensures the choice of representative $F(\phi)$ is unique up to
629:    identity.
630:\item Case 5 (corrected), $x \in A$ and $z \in A$: this case is
631:    \emph{vacuous}, not reduced. It is vacuous because every directed path
632:    from $x \in A$ to $z \in A$ in the cylinder either lies entirely in
633:    $A$ (handled by case~1) or passes through $B$. If $\phi : x \to y$
634:    with $y \in B$ and $\psi : y \to z$, then $\psi$ would be a morphism
635:    $B \to A$, which by definition of the cylinder is in the empty Hom-type.
636:    Hence case~5 contributes no live composable pairs and the contractibility
637:    obligation is vacuously satisfied. (The Volume~III paper subsumed this
638:    correctly under \emph{any of $x, y \in B$} but did not note the
639:    sub-case decomposition.)
640:\end{itemize}
641:\end{proof}
642:
643:\medskip\noindent\textbf{Step 3: Inverse equations.}
644:Define $\homtofun_{\mathrm{fin}}(F)(t)$ on $\twoI$ by
645:\[
646:\homtofun_{\mathrm{fin}}(F)(t) :=
647:\begin{cases}
648:A & t \equiv 0,\\
649:B & t \equiv 1,\\
650:A \cup_F B & 0 < t < 1.
651:\end{cases}
652:\]
653:The case-split term is a valid extension term in \STT because the
654:boundary tope $(t \equiv 0) \vee (t \equiv 1)$ is cofibrant in the tope layer
655:of \STT~\cite[Section~2.3]{RiehlShulman}; cofibrancy of a tope $\Phi$ in
656:$\twoI^n$ guarantees that any extension type
657:$\langle \prod_{t : \twoI} A \mid \Phi \mapsto a \rangle$ is well-defined whenever
658:the proposed value on the complement of $\Phi$ agrees definitionally with $a$
659:on $\Phi$. In our case the complement is the open interval $(0,1) \subset \twoI$
660:and the proposed value $A \cup_F B$ admits sub-Segal-type isomorphisms to $A$
661:at $t = 0$ and to $B$ at $t = 1$ via the obvious inclusions; both
662:isomorphisms are definitional in the finite-cardinality bookkeeping. Hence
663:the case-split is a valid extension. (\Cref{rmk:piecewise} of Volume~III
664:gives the same construction; we have spelled out the cofibrancy step here for
665:readers less familiar with extension types in \STT.)
666:
667:\medskip\noindent\textbf{Step 4: Inverse equations by induction.}
668:We prove by induction on $n := |A| + |B|$ that
669:\begin{align*}
670:\funtohom_{\mathrm{fin}}(\homtofun_{\mathrm{fin}}(F)) &= F, \\
671:\homtofun_{\mathrm{fin}}(\funtohom_{\mathrm{fin}}(p)) &= p
672:\end{align*}
673:on all $F : \Functor(A,B)$, $p : \Hom_{\Seg^{\mathrm{fin}}}(A,B)$ with
674:$|A| + |B| \leq n$. Base case $n \leq 2$ by inspection; inductive step
675:identical to Volume~III.
676:
677:\medskip\noindent\textbf{Step 5: Computational cross-check.}
678:The Haskell simulator (\cref{sec:implementation}) verifies the bijection on a
679:test library including $\twoI$, the parallel pair, $A_3$, finite groupoids of
680:order up to $4$, and $\mathsf{Fin}(n)$ for $n \leq 4$.
681:\end{proof}
682:
683:\begin{remark}[On the strength of \cref{thm:fin-dir-univ}]\label{rmk:fin-strength}
684:The theorem is genuinely partial: it does not extend to types with countably
685:many morphisms, nor to higher Segal types. It captures small categories with
686:finitely many cells.
687:\end{remark}
688:
689:\section{The no-go theorem}\label{sec:nogo}
690:
691:We now state and prove the central new result of this paper.
692:
693:\subsection{Statement}
694:
695:\begin{definition}[Fibre-rank]\label{def:fibre-rank}
696:A type $A : \Seg$ has \emph{fibre-rank} $1$ if it is non-discrete and
697:$1$-truncated, that is, $A$ has no non-trivial $2$-cells. In particular, the
698:walking arrow $\twoI$ has fibre-rank $1$.
699:\end{definition}
700:
701:\begin{theorem}[GWB pattern is not Segal-extensible, \textbf{[Theorem]}]\label{thm:nogo}
702:Let $\mathcal{P}$ be any proof of \textbf{DU-Seg} obtained by the GWB
703:four-step pattern, that is, a proof of the form
704:\begin{enumerate}
705:\item construct $\homtofun_{\Seg}(F)$ in the universal coCartesian
706:fibration $\widetilde{\Seg} \to \Seg$;
707:\item verify compatibility with composition;
708:\item verify the fibre $\widetilde{\Seg}_A$ satisfies a fibrewise hypothesis $H$
709:that enables \cref{lem:gwb-5-7}-style globalisation;
710:\item glue under the four \TTT modalities to a global inverse.
711:\end{enumerate}
712:Then $H$ implies that for every fibre-rank-$1$ type $A : \Seg$
713:(\cref{def:fibre-rank}), the fibre $\widetilde{\Seg}_A$ is discrete.
714:In particular, $H$ implies $\widetilde{\Seg}_{\twoI}$ is discrete;
715:but every discrete type is trivially Segal, while
716:\cref{nogo:fibre-prelim} proves that $\widetilde{\Seg}_{\twoI}$ is
717:\emph{not} Segal. The two conclusions contradict each other. Therefore
718:no proof $\mathcal{P}$ exists in \TTT alone: any proof of \textbf{DU-Seg}
719:must use machinery strictly beyond the GWB four-step pattern.
720:\end{theorem}
721:
722:\subsection{Pre-lemma: the parallel-pair fibre is not Segal}
723:
724:\begin{lemma}[Volume III no-go observation, made structural,
725:\textbf{[Theorem]}]\label{nogo:fibre-prelim}
726:The fibre $\widetilde{\Seg}_{\twoI}$ of the universal coCartesian fibration
727:over the walking arrow is not Segal.
728:\end{lemma}
729:
730:\begin{proof}
731:By definition $\widetilde{\Seg}_{\twoI} \eqv \sum_{B : \Seg} \Functor(\twoI, B)
732:= \sum_{B : \Seg} \mathsf{ArrType}(B)$. An \emph{object} in this fibre is a
733:pair $(B, f)$ where $B : \Seg$ and $f : \mathsf{ArrType}(B)$ is an arrow in
734:$B$. A \emph{morphism} from $(B_1, f_1)$ to $(B_2, f_2)$ is a pair $(g_{12},
735:\alpha_1)$ where $g_{12} : B_1 \to B_2$ is a morphism in $\Seg$ and $\alpha_1
736:: g_{12} \cdot f_1 \Rightarrow f_2$ is a $2$-cell in $B_2$. Composition of
737:morphisms in the fibre composes the underlying $\Seg$-morphisms and pastes
738:the $2$-cells. A composable triple is therefore a pair of fibre-morphisms
739:$(g_{12}, \alpha_1) : (B_1, f_1) \to (B_2, f_2)$ and $(g_{23}, \alpha_2) :
740:(B_2, f_2) \to (B_3, f_3)$.
741:
742:Take three objects in this fibre $O_i := (\mathrm{Par}, f_i)$, $i = 1, 2, 3$,
743:where $\mathrm{Par}$ is the parallel pair, $f_1, f_2, f_3 \in \{a, b\}$ are
744:the two parallel arrows in $\mathrm{Par}$, and connect them by fibre-morphisms
745:with underlying $\Seg$-morphism $g_{12} = g_{23} := \id_\mathrm{Par}$.
746:Then $\alpha_1 : f_1 \Rightarrow f_2$ and $\alpha_2 : f_2 \Rightarrow f_3$
747:are $2$-cells in the parallel pair, which is non-Rezk: every
748:morphism is invertible up to a $2$-cell, but distinct invertible morphisms
749:need not be propositionally equal.
750:
751:The composite $\alpha_2 \circ \alpha_1$ is the type of $2$-cells
752:$f_1 \Rightarrow f_3$. If $f_1 = f_3 \in \{a\}$ and $f_2 \in \{b\}$, then
753:$\alpha_1 : a \Rightarrow b$ and $\alpha_2 : b \Rightarrow a$, and the
754:composite is a $2$-cell $a \Rightarrow a$. The space of such
755:$2$-cells in the parallel pair includes $\mathrm{id}_a$ and the non-trivial
756:$\beta := \alpha_2 \circ \alpha_1$. Both inhabit the same Hom-cell type
757:$\mathsf{ArrType}(\mathrm{Par})_{a, a}$ but are not definitionally equal.
758:Hence the type
759:\[
760:\sum_{\gamma : \alpha_1 \cdot \alpha_2} \mathrm{Hom\text{-}cell}(\alpha_1, \alpha_2; \gamma)
761:\]
762:has at least two distinct elements ($\id_a$ and $\beta$). It is therefore not
763:contractible, so $\widetilde{\Seg}_{\twoI}$ is not Segal.
764:\end{proof}
765:
766:\subsection{Proof of the no-go theorem}
767:
768:\begin{proof}[Proof of \cref{thm:nogo}]
769:Suppose $\mathcal{P}$ is a proof of \textbf{DU-Seg} of the GWB four-step
770:shape. Step (3) requires a fibrewise hypothesis $H$ that lets the GWB Lemma~5.7
771:analogue go through. We argue that any such $H$ must imply the fibre is
772:discrete.
773:
774:The role of \cref{lem:gwb-5-7} in GWB is to provide a \emph{contractibility-up-to-fibre}
775:witness so that the inverse construction at each fibre is a well-defined element
776:rather than a relation. Concretely, GWB use that the fibre is closed under
777:finite limits in the discrete sub-universe of \TTT. Closure under finite limits
778:in a sub-universe $\mathcal{V} \subseteq \U$ requires $\mathcal{V}$ to be
779:$0$-truncated relative to its ambient universe (because finite limits in a
780:$1$-truncated universe carry $1$-coherent obligations that the $0$-coherent
781:modal apparatus of \TTT cannot supply); this $0$-truncation property is exactly
782:the discreteness condition. In other words, $\Spc \subseteq \U$ inherits
783:finite-limit closure precisely because $\Spc$ is $0$-truncated.
784:
785:The substitution of $\Spc$ by $\Seg$ would replace $\mathcal{V} = \Spc$ by
786:$\mathcal{V} = \Seg$. But $\Seg$ is in general $2$-truncated, not
787:$0$-truncated, in \TTT. Hence the analogue of \cref{lem:gwb-5-7} requires
788:either (i) the fibre to be exactly discrete --- in which case the proof
789:collapses to the GWB case and proves only \textbf{DU-Spc}, not
790:\textbf{DU-Seg} --- or (ii) the four \TTT modalities to suffice for
791:globalising data that is non-discrete in the fibre. Possibility (ii) is
792:ruled out by the following sub-argument:
793:
794:\medskip\textbf{Sub-claim:} the four \TTT modalities $(\flat, \sharp, \Disc,
795:\op)$ cannot internalise the Segal predicate $\isSegal$.
796:
797:We make this precise via the following coherence-level notion.
798:
799:\begin{definition}[$n$-coherent modality, after \cite{GWB2024,RiehlShulman}]\label{def:n-coherent}
800:A modality $\mu : \U \to \U$ in \STT or \TTT is \emph{$n$-coherent} if its
801:action on the universe is determined by its restriction to the $n$-truncated
802:sub-universe $\U^{\leq n}$, in the following sense: for every type $A : \U$
803:and every truncation level $k > n$, the equality
804:$\mu(A) =_{\U} \mu(\tau_n A)$ holds definitionally, where $\tau_n$ is the
805:$n$-truncation modality. Equivalently, $\mu$ factors through $\tau_n$ in the
806:modal-type-theoretic sense of~\cite[Section~2.2]{GWB2024}.
807:\end{definition}
808:
809:A $0$-coherent modality is one whose action on a type $A$ depends only on
810:$A$'s set of path-components $\tau_0 A$.
811:
812:\begin{lemma}[GWB modalities are $0$-coherent, \textbf{[Theorem]}]\label{lem:gwb-0-coh}
813:Each of the modalities $\flat, \sharp, \Disc, \op$ is $0$-coherent in the
814:sense of \cref{def:n-coherent}.
815:\end{lemma}
816:
817:\begin{proof}
818:The discreteness modality $\Disc$ factors through $\tau_0$ by
819:construction~\cite[Definition~3.4]{GWB2024}: $\Disc(A) := \tau_0 A$
820:considered as a discrete object. The opposite modality $\op$ is the action
821:$A \mapsto A^{\op}$, which on a $1$-truncated $A$ swaps source and target
822:of $1$-cells; on a $0$-truncated $A$ it is the identity. Hence $\op$
823:restricted to $\U^{\leq 0}$ is the identity, and the
824:$\op$-action on a non-truncated type is determined by post-composition with
825:the $\Disc$-truncation, which factors through $\tau_0$. The crisp modality
826:$\flat$ and the sharp modality $\sharp$ are characterised in
827:\cite[Sections~3.2--3.3]{GWB2024} as adjoint to $\Disc$ in a way that
828:factors through $\tau_0$: $\flat$ is the right adjoint to $\Disc$, and
829:$\sharp$ is the left. Both adjoints inherit the $\tau_0$-factorisation by
830:the universal property.
831:\end{proof}
832:
833:\begin{lemma}[$\isSegal$ is $1$-coherent, \textbf{[Theorem]}]\label{lem:segal-1-coh}
834:The Segal predicate $\isSegal : \U \to \U$ is not $0$-coherent;
835:specifically, $\isSegal$ depends on the $1$-cell data of its argument and
836:distinguishes the walking arrow $\twoI$ from the parallel pair $\mathrm{Par}$,
837:which are $0$-equivalent (both have two path-components).
838:\end{lemma}
839:
840:\begin{proof}
841:Let $\twoI$ have objects $\{0,1\}$ and one non-identity arrow $0 \to 1$, and
842:let $\mathrm{Par}$ have objects $\{0,1\}$ and two parallel arrows $a, b: 0
843:\to 1$. Both are $0$-truncated to the two-point set, hence $\tau_0 \twoI =
844:\tau_0 \mathrm{Par}$. However, $\isSegal(\twoI)$ holds (the only Hom-pair to
845:compose is via identities, and the unique composable triple has a unique
846:filler), while $\isSegal(\mathrm{Par})$ also holds but the witness is
847:\emph{different}: the unique composite of $a$ followed by an identity is $a$,
848:the unique composite of $b$ followed by an identity is $b$. The $1$-cell
849:data --- the choice of $a$ vs.\ $b$ as the unique non-identity Hom --- is
850:visible to $\isSegal$ but invisible to any $0$-coherent function on $\U$.
851:Hence any $0$-coherent modality assigns the same value to $\twoI$ and
852:$\mathrm{Par}$, but $\isSegal$ does not assign the same proof.
853:\end{proof}
854:
855:\begin{corollary}[Failure to internalise]\label{cor:no-internalise}
856:Any modality that internalises $\isSegal$ in the sense that its image
857:satisfies the Segal predicate definitionally must be $\geq 1$-coherent. By
858:\cref{lem:gwb-0-coh}, none of $\flat, \sharp, \Disc, \op$ qualifies. Hence the
859:four GWB modalities cannot internalise the Segal predicate.
860:\end{corollary}
861:
862:This proves the sub-claim. We can now finish the proof of \cref{thm:nogo}.
863:
864:Therefore $H$ in step (3) must imply the fibre is discrete. By the sub-claim,
865:$H$ in particular implies $\widetilde{\Seg}_{\twoI}$ is discrete. This
866:contradicts \cref{nogo:fibre-prelim}.
867:
868:We conclude: no $\mathcal{P}$ exists. Any proof of \textbf{DU-Seg} must use a
869:$1$-coherent modality not present in the four GWB modalities, or must avoid the
870:universal-coCartesian-fibration globalisation step entirely (e.g., by direct
871:construction of the inverse on $\Seg$ without globalisation). The
872:half-reduction of \cref{sec:half-reduction} below shows that
873:Buchholtz--Gratzer cocompleteness (TYPES 2025) provides exactly such an
874:alternative for one direction.
875:\end{proof}
876:
877:\subsection{Discussion of the no-go theorem}
878:
879:\begin{remark}[What the no-go does not say]
880:\Cref{thm:nogo} does not assert \textbf{DU-Seg} is false. It asserts
881:\textbf{DU-Seg} cannot be proved within \TTT alone by the GWB four-step
882:pattern. Three avenues remain open: (i) a proof using
883:Buchholtz--Gratzer cocompleteness (\cref{sec:half-reduction} settles one
884:direction); (ii) an extension of \TTT by a $1$-coherent ``$2$-discreteness''
885:modality $\Disc^{(2)}$ that internalises a Segal-truncation level
886:(no such modality is currently known); (iii) a non-fibre-based proof
887:construction --- for instance, the synthetic Yoneda machinery
888:of~\cite{Gratzer2025Yoneda} together with the
889:$\infty$-category-of-$\infty$-categories construction of~\cite{InftyInfty2026}
890:provides an internal universe of categories on which directed univalence
891:holds tautologically; whether this implies \textbf{DU-Seg} requires further
892:work.
893:\end{remark}
894:
895:\begin{remark}[Relationship to Altenkirch--Neumann]
896:The synthetic-1-categories framework of~\cite{AltenkirchNeumann2024}
897:introduces a directed-J rule, which is a $1$-coherent extension of the
898:identity-J rule. It is therefore an instance of route (ii). It does not
899:currently target the full Segal universe of \TTT but only $1$-categories,
900:i.e., the subuniverse $\Seg^{1\text{-}\mathrm{trunc}} \subseteq \Seg$. A
901:positive resolution of \textbf{DU-1Seg} via Altenkirch--Neumann would not
902:imply \textbf{DU-Seg} but would provide partial evidence for route (ii).
903:\end{remark}
904:
905:\section{The half-reduction theorem}\label{sec:half-reduction}
906:
907:\subsection{The Riehl--Verity \texorpdfstring{$(\infty,1)$}{(infinity,1)}-cosmos and lax pullback}
908:
909:The Riehl--Verity formalism~\cite{RiehlVerity} treats $(\infty,1)$-categories
910:model-independently as inhabitants of an $(\infty,1)$-cosmos $\mathcal{K}$.
911:The cosmos for complete Segal spaces is $\mathcal{K}_{\CSS}$. The lax pullback
912:of two morphisms $f : A \to C$ and $g : B \to C$ in a cosmos is the
913:$(\infty,1)$-pullback
914:\[
915:A \times_C^{\mathrm{lax}} B := \{(a, b, \alpha) : a \in A, b \in B, \alpha : f(a) \to g(b) \text{ in } C\},
916:\]
917:mediated by a directed $2$-cell $\alpha$ rather than an equality.
918:
919:\subsection{Buchholtz--Gratzer cocompleteness}
920:
921:\begin{theorem}[Buchholtz--Gratzer cocompleteness, \cite{BuchholtzGratzer2025}, \textbf{[Theorem]}]\label{thm:bg-cocomp}
922:The Segal universe $\Seg$ is closed under small colimits computed pointwise
923:in the underlying $\infty$-groupoid universe. Equivalently, the Segal universe
924:is a cocomplete $(\infty,1)$-cosmos.
925:\end{theorem}
926:
927:This was not available to Volume~III; Buchholtz and Gratzer presented it at
928:TYPES 2025 and the result is now stable.
929:
930:\subsection{The half-reduction theorem}
931:
932:\begin{theorem}[Half-reduction, \textbf{[Theorem]}]\label{thm:half-reduction}
933:\textbf{DU-Seg} implies that $\mathcal{K}_{\CSS}$ is closed under the lax
934:pullback
935:\[
936:\Functor(\twoI, \mathcal{K}_{\CSS}) \;\to\; \mathcal{K}_{\CSS} \times \mathcal{K}_{\CSS}, \qquad (f : A \to B) \mapsto (A, B).
937:\]
938:\end{theorem}
939:
940:\begin{proof}
941:Suppose \textbf{DU-Seg} holds: $\Hom_{\Seg}(A,B) \eqv \Functor(A, B)$ for all
942:$A, B : \Seg$.
943:
944:The lax fibre of $(f : A \to B) \mapsto (A,B)$ at a pair $(A_0, B_0)$ is by
945:definition the type
946:\[
947:L(A_0, B_0) := \{ (f : A_0 \to B_0,\ \alpha : \id \cdot \pi_A f = f \cdot \id) \}
948:\eqv \Functor(A_0, B_0),
949:\]
950:since the $2$-cell datum $\alpha$ is canonically supplied by reflexivity for
951:$\id$-pre/post-composition. By \textbf{DU-Seg}, $\Functor(A_0, B_0) \eqv
952:\Hom_{\Seg}(A_0, B_0)$. Hence $L(A_0, B_0) \eqv \Hom_{\Seg}(A_0, B_0)$.
953:
954:It remains to show $\Hom_{\Seg}(A_0, B_0)$ is a complete Segal space, i.e.,
955:an inhabitant of $\mathcal{K}_{\CSS}$. By Buchholtz--Gratzer
956:cocompleteness~\cref{thm:bg-cocomp}, $\Seg$ is itself a Segal type closed
957:under colimits. Hence $\Hom_{\Seg}(A_0, B_0)$ is a Segal type.
958:
959:\emph{Restriction to Rezk inputs.} The Hom-object between two Rezk-complete
960:Segal types is Rezk-complete~\cite[Proposition~2.1.4]{RiehlVerity}, so the
961:required closure of $\mathcal{K}_{\CSS}$ holds when restricted to inputs
962:$A_0, B_0 : \Rezk$. Since $\mathcal{K}_{\CSS}$ is by definition the cosmos
963:of Rezk-complete Segal types, this restriction is exactly the natural domain
964:of the closure statement: the lax-pullback diagram in
965:\cref{thm:half-reduction} takes $(A, B) \in \mathcal{K}_{\CSS}^2 = \Rezk^2$
966:as input. For non-Rezk-complete input pairs, the closure question is
967:ill-posed (the codomain $\mathcal{K}_{\CSS}^2$ is the Rezk universe), so the
968:Rezk restriction is not a hypothesis but a re-statement of the cosmos
969:indexing.
970:
971:Hence $\Hom_{\Seg}(A_0, B_0) \in \mathcal{K}_{\CSS}$ on the relevant
972:domain, so $L(A_0, B_0) \in \mathcal{K}_{\CSS}$. This is exactly the
973:closure under the lax pullback in question.
974:\end{proof}
975:
976:\begin{remark}[Rezk vs.\ Segal restriction]\label{rmk:rezk-vs-segal}
977:The proof above establishes \emph{cosmos closure}, which is the natural
978:statement: $\mathcal{K}_{\CSS}$ is by definition the cosmos of Rezk-complete
979:Segal types and the lax pullback in \cref{thm:half-reduction} is the cosmos
980:operation on $\mathcal{K}_{\CSS}^2$. The forward implication
981:\textbf{DU-Seg} $\Rightarrow$ closure of $\mathcal{K}_{\CSS}$ thus uses
982:\textbf{DU-Seg} on Rezk inputs only. Whether the full \textbf{DU-Seg}
983:(non-Rezk inputs included) yields a stronger closure on a larger Segal
984:cosmos is a sub-question subsumed by \cref{prob:rezk}.
985:\end{remark}
986:
987:\begin{remark}[Why this was not provable in Volume III]
988:Volume~III lacked Buchholtz--Gratzer cocompleteness. Without
989:\cref{thm:bg-cocomp}, the step ``$\Seg$ is itself a Segal type closed under
990:colimits'' is not available; the half-reduction proof breaks at that point.
991:The half-reduction is therefore Volume~IV's first genuinely new result.
992:\end{remark}
993:
994:\subsection{The reverse direction}\label{sec:reverse-direction}
995:
996:The reverse direction --- closure $\Rightarrow$ \textbf{DU-Seg} --- remains
997:open. We sketch the obstruction.
998:
999:\begin{problem}[\textbf{[Open]}]\label{prob:reverse-reduction}
1000:Suppose $\mathcal{K}_{\CSS}$ is closed under the lax pullback of
1001:\cref{thm:half-reduction}. Does \textbf{DU-Seg} hold?
1002:\end{problem}
1003:
1004:\paragraph{What the reverse direction would need.}
1005:Closure of $\mathcal{K}_{\CSS}$ under the lax pullback gives that the type
1006:$L(A,B) \eqv \Functor(A,B)$ is itself a complete Segal space. The
1007:\emph{principal} obstruction is to identify $L(A,B)$ with $\Hom_{\Seg}(A,B)$:
1008:the cosmos closure provides a complete Segal space, but the equivalence to
1009:$\Hom_{\Seg}$ specifically requires a synthetic Yoneda lemma that decodes
1010:lax fibres in $\mathcal{K}_{\CSS}$ as Hom-spaces in $\Seg$.
1011:
1012:\paragraph{The Gratzer--Weinberger--Buchholtz Yoneda lemma.}
1013:The Yoneda embedding has been formalised in \STT
1014:in~\cite{Gratzer2025Yoneda}: the universal property of presheaf categories,
1015:adjunctions, Kan extensions, and Quillen's Theorem A all hold synthetically.
1016:In particular, this gives a Yoneda principle inside \STT: any complete Segal
1017:space embedds into its presheaf category fully faithfully. What is missing is
1018:the analogous statement \emph{across} \STT and the cosmos $\mathcal{K}_{\CSS}$:
1019:the cosmos lax fibres should agree with the \STT $\Hom$-spaces. This is the
1020:content of the \emph{cosmos-internal} Yoneda lemma, which is not currently in
1021:the literature.
1022:
1023:\paragraph{Conjectural completion.}
1024:
1025:\begin{conjecture}[Cosmos-internal Yoneda, \textbf{[Conjectural]}]\label{conj:cosmos-yoneda}
1026:For any $A, B \in \mathcal{K}_{\CSS}$, the lax fibre of
1027:$\Functor(\twoI, \mathcal{K}_{\CSS}) \to \mathcal{K}_{\CSS}^2$ at $(A, B)$ is
1028:equivalent, as a complete Segal space, to $\Hom_{\Seg}(A, B)$ where the
1029:right-hand side is the \STT-internal Hom-type.
1030:\end{conjecture}
1031:
1032:\Cref{conj:cosmos-yoneda} would imply, by composition with
1033:\cref{thm:half-reduction}'s identification, that closure under lax pullback
1034:implies $\Hom_{\Seg}(A,B) \eqv \Functor(A,B)$, i.e., \textbf{DU-Seg}.
1035:
1036:We do not prove \cref{conj:cosmos-yoneda}. Its proof would be the natural
1037:target of a follow-up paper using the Yoneda machinery
1038:of~\cite{Gratzer2025Yoneda}; by the no-go theorem, such a proof must use
1039:$1$-coherent infrastructure that is not the four GWB modalities.
1040:
1041:\section{The synthetic representation-theoretic corollary}\label{sec:rep-theory}
1042:
1043:We state and prove the corollary advertised in the abstract.
1044:
1045:\subsection{Directed group objects and smooth representations}
1046:
1047:\begin{definition}[Directed group object]\label{def:dir-group}
1048:A \emph{directed group object} in \STT is a Rezk type $G$ together with a
1049:unit $e : G$, a multiplication $m : G \times G \to G$, and inverse data
1050:$i : G \to G$, satisfying associativity, unit and inverse axioms expressed as
1051:contractibility of certain filler types.
1052:\end{definition}
1053:
1054:The standard examples are $\mathrm{GL}(n, \Q_p)$, $\mathrm{GL}(n, \mathbb{A}_{\Q})$,
1055:treated as directed group objects in the Segal universe by means of the HIIT
1056:constructions of Volume~II Part~VI~\cite{VolII-Langlands}.
1057:
1058:\begin{definition}[Smooth representation]\label{def:smooth-rep}
1059:A \emph{smooth representation} of $G$ is a Rezk-Segal-type $V$ together with
1060:an action morphism $\rho : G \times V \to V$ in $\Seg$ satisfying the action
1061:axioms (compatibility with $m$ and $e$ up to coherent $2$-cells).
1062:The universe of smooth representations of $G$ is
1063:$\mathsf{Rep}_{\mathrm{sm}}(G) := \sum_{V : \Rezk} (G \times V \to V \text{ satisfying action axioms})$.
1064:\end{definition}
1065:
1066:\subsection{The corollary}
1067:
1068:\begin{corollary}[Directed structure-identity for smooth representations,
1069:\textbf{[Theorem]}]\label{cor:rep-theory}
1070:Suppose \textbf{DU-Seg} holds. Then $\mathsf{Rep}_{\mathrm{sm}}(G)$ satisfies a
1071:directed structure-identity principle: for any two smooth representations
1072:$(V, \rho)$ and $(V', \rho')$,
1073:\[
1074:\Hom_{\mathsf{Rep}_{\mathrm{sm}}(G)}((V,\rho), (V',\rho')) \;\eqv\;
1075:\mathsf{Intertwiner}((V,\rho), (V',\rho')),
1076:\]
1077:where the right-hand side is the $\Seg$-type of $G$-equivariant directed maps.
1078:\end{corollary}
1079:
1080:\begin{proof}
1081:$\mathsf{Rep}_{\mathrm{sm}}(G)$ is a sub-Rezk-type of the slice $\Seg/G$. By
1082:\textbf{DU-Seg} applied to this sub-universe, the directed Hom-type of the
1083:sub-universe agrees with the functor type, restricted to the action-preserving
1084:sub-functors. Action-preserving sub-functors are exactly intertwiners. Hence
1085:the equivalence.
1086:\end{proof}
1087:
1088:\subsection{The no-go theorem applied to the corollary}
1089:
1090:\begin{corollary}[Rep-theoretic corollary requires non-GWB
1091:machinery, \textbf{[Theorem]}]\label{cor:no-go-rep}
1092:\Cref{cor:rep-theory} cannot be derived within \TTT alone using the GWB
1093:four-step pattern.
1094:\end{corollary}
1095:
1096:\begin{proof}
1097:By \cref{thm:nogo}, no proof of \textbf{DU-Seg} of the GWB shape exists. The
1098:proof of \cref{cor:rep-theory} uses \textbf{DU-Seg}; hence by contrapositive,
1099:the corollary requires $1$-coherent modal infrastructure beyond the four GWB
1100:modalities.
1101:\end{proof}
1102:
1103:\subsection{What the corollary actually says}
1104:
1105:In conventional terms, \cref{cor:rep-theory} says: under \textbf{DU-Seg}, the
1106:synthetic universe of smooth representations of $G$ has a directed
1107:structure-identity principle whose proof must use either Buchholtz--Gratzer
1108:cocompleteness or a not-yet-defined modality. Volume~V will examine which
1109:specific representation-theoretic constructions (cusp forms, Eisenstein series,
1110:local Langlands correspondence) require which infrastructure.
1111:
1112:\section{Implementation: \rzk{}, Lean~4, Haskell}\label{sec:implementation}
1113:
1114:\subsection{The \rzk{} formalisation}
1115:
1116:The directory \texttt{rzk/oq3-directed-univalence/} contains literate \rzk{}
1117:files implementing:
1118:\begin{itemize}
1119:\item \texttt{Segal.rzk.md}: the Segal predicate $\isSegal$ and the Hom-type
1120:in \STT syntax, following~\cite{Kudasov2024} and the
1121:\texttt{rzk-lang/sHoTT} library;
1122:\item \texttt{Main.rzk.md}: the precise statement of \cref{thm:nogo} as a
1123:typed proposition (proof body left as a TODO awaiting Buchholtz--Gratzer
1124:cocompleteness in \rzk{}).
1125:\end{itemize}
1126:
1127:The \rzk{} type-checker is at version 0.7.0 as of May 2026; not all of
1128:Buchholtz--Gratzer cocompleteness is yet formalised in \rzk{}, so we
1129:deliberately leave the proof body as a TODO and provide only the precise
1130:type-level statement. The finite-Segal directed-univalence theorem
1131:(\cref{thm:fin-dir-univ}) admits a complete \rzk{} proof for finite
1132:cardinalities, given by an explicit case split.
1133:
1134:\subsection{The Lean~4 shadow}
1135:
1136:The file \texttt{lean/Oq3DirectedUnivalence.lean} contains:
1137:\begin{itemize}
1138:\item A finite-Segal toy theorem at the level of Lean 4 (the same
1139:finite-shadow content as Volume~III, importable from a clean Mathlib build);
1140:\item The half-reduction theorem (\cref{thm:half-reduction}) stated as a
1141:target with explicit \texttt{axiom} placeholders for the
1142:$(\infty,1)$-cosmos infrastructure $\mathcal{K}_{\CSS}$ that Mathlib does
1143:not yet host;
1144:\item A \texttt{def} stub for the conjectural reverse-direction reduction
1145:(\cref{conj:cosmos-yoneda});
1146:\item A diagnostic record \texttt{noGoFibreCounterexample} encoding
1147:\cref{nogo:fibre-prelim}.
1148:\end{itemize}
1149:
1150:The file does not constitute a machine-verified proof of
1151:\cref{thm:half-reduction}, only a structured statement-level Lean target.
1152:The proof of \cref{thm:half-reduction} is text-level only.
1153:
1154:\subsection{The Haskell simulator}
1155:
1156:The directory \texttt{src/oq3-directed-univalence/} contains:
1157:\begin{itemize}
1158:\item \texttt{Core.hs}: the core finite Segal type API
1159:(ported and refactored from Volume~III's \texttt{DirectedSegal.hs}).
1160:The library example \texttt{walkingArrow} corresponds to $\twoI$, used in
1161:\cref{thm:nogo}; \texttt{parallelPair} encodes the parallel-pair fibre
1162:input.
1163:\item \texttt{Properties.hs}: the Segal property check
1164:(\texttt{isSegal}), functoriality (\texttt{isFunctor}), the cylinder
1165:construction (\texttt{cylinderSegal}), and the fibre-Segal refinement
1166:(\texttt{isFibreSegal}) used by the no-go witness.
1167:\item \texttt{Proofs.hs}: the finite-case directed univalence checker
1168:\texttt{checkFiniteDirectedUnivalence} (witness for
1169:\cref{thm:fin-dir-univ}, defined on lines around the
1170:``\texttt{Aggregate finite directed univalence witness}'' marker) and the
1171:no-go witness \texttt{noGoWalkingArrowFibre} (witness for
1172:\cref{nogo:fibre-prelim}, defined immediately under the
1173:``\texttt{The no-go witness}'' header).
1174:\item \texttt{Main.hs}: a runnable demo printing the report of
1175:\cref{thm:fin-dir-univ} on a $6$-type test library and the no-go
1176:diagnostic.
1177:\end{itemize}
1178:
1179:The Haskell modules compile under \texttt{ghc -Wall -Wextra -Werror} and
1180:\texttt{cabal build}.
1181:
1182:\section{Discussion}\label{sec:discussion}
1183:
1184:\subsection{What Volume IV adds beyond Volume III}
1185:
1186:Volume~III (paper slug \texttt{oq4-directed-univalence-non-discrete}) provided:
1187:the GWB recap; four formulations; finite directed univalence; a no-go
1188:\emph{observation} on the parallel-pair fibre; and a conjectural lax-pullback
1189:reduction.
1190:
1191:Volume~IV adds:
1192:\begin{enumerate}
1193:\item Sharpening the no-go observation into a structural \emph{theorem}
1194:(\cref{thm:nogo}): no GWB-pattern proof of \textbf{DU-Seg} exists in \TTT.
1195:\item Proving the forward direction of the lax-pullback reduction
1196:(\cref{thm:half-reduction}), using Buchholtz--Gratzer cocompleteness which
1197:was not in Volume~III's literature.
1198:\item A representation-theoretic corollary whose status (achievable under
1199:\textbf{DU-Seg} but not within GWB) is determined by the no-go theorem.
1200:\item A precise statement of the open reverse direction
1201:(\cref{conj:cosmos-yoneda}).
1202:\item An \rzk{} formalisation of the finite-Segal partial result.
1203:\item A Lean~4 shadow whose verification target is
1204:the half-reduction theorem.
1205:\end{enumerate}
1206:
1207:\subsection{Three plausible scenarios for \textbf{DU-Seg}}
1208:
1209:The no-go theorem narrows the search space:
1210:\begin{enumerate}
1211:\item \textbf{DU-Seg} holds via \cref{conj:cosmos-yoneda} plus the
1212:half-reduction; the proof uses Buchholtz--Gratzer cocompleteness in an
1213:essential way.
1214:\item \textbf{DU-Seg} holds via an extension of \TTT by a $1$-coherent
1215:``$2$-discreteness'' modality. No such modality is currently in the
1216:literature; \cite{AltenkirchNeumann2024} provides $1$-coherent infrastructure
1217:for $1$-categories only.
1218:\item \textbf{DU-Seg} fails. The no-go theorem does not preclude this.
1219:\end{enumerate}
1220:
1221:In any of the three, the GWB four-step pattern is insufficient. The
1222:half-reduction is consistent with all three.
1223:
1224:\subsection{Programmatic consequences}
1225:
1226:For OQ5 (analytic Langlands), the corollary
1227:(\cref{cor:rep-theory},\cref{cor:no-go-rep}) implies that any HoTT-native
1228:formulation of automorphic representations cannot reside in \TTT alone but
1229:must include either Buchholtz--Gratzer cocompleteness or a not-yet-defined
1230:modality. This is a sharper version of Volume~III's
1231:gap analysis.
1232:
1233:For OQ1 (cubical $\zeta$), no direct dependency on directed univalence
1234:exists; OQ1 is symmetric. The half-reduction is irrelevant.
1235:
1236:For OQ6 (RH as HoTT proposition), the proposition $\textsf{RH} := \prod_{s :
1237:\mathbb{C}_c} \zeta(s) = 0 \to \mathsf{IsNonTrivial}(s) \to \mathrm{Re}(s) =
1238:1/2$ is symmetric and does not depend on \textbf{DU-Seg}. The connection
1239:arises only through OQ5.
1240:
1241:\section{Open problems}\label{sec:open}
1242:
1243:\begin{problem}[\textbf{[Open]} -- Full \textbf{DU-Seg}]\label{prob:seg-univ}
1244:Prove or disprove $\funtohom_{\Seg} : \Hom_{\Seg}(A,B) \eqv \Functor(A,B)$ for
1245:all $A, B : \Seg$. By \cref{thm:nogo}, the proof must use either
1246:\cref{conj:cosmos-yoneda} or a $1$-coherent modal extension of \TTT.
1247:\end{problem}
1248:
1249:\begin{problem}[\textbf{[Open]} -- Reverse reduction]\label{prob:reverse-2}
1250:Prove \cref{conj:cosmos-yoneda}: cosmos closure plus a synthetic Yoneda
1251:implies \textbf{DU-Seg}.
1252:\end{problem}
1253:
1254:\begin{problem}[\textbf{[Open]} -- 2-discreteness modality]\label{prob:2-disc}
1255:Construct a $1$-coherent modality $\Disc^{(2)}$ on \TTT that internalises
1256:the Segal predicate. By \cref{thm:nogo}, such a modality (if it exists) would
1257:unblock the GWB four-step pattern.
1258:\end{problem}
1259:
1260:\begin{problem}[\textbf{[Open]} -- \textbf{DU-Rezk}]\label{prob:rezk}
1261:Is \textbf{DU-Rezk} strictly weaker than \textbf{DU-Seg}? The Rezk-completion
1262:functor $\Seg \to \Rezk$ is a localisation; \textbf{DU-Rezk} may be more
1263:tractable.
1264:\end{problem}
1265:
1266:\begin{problem}[\textbf{[Open]} -- $n$-truncated analogue]\label{prob:higher}
1267:For each $n : \N$, the $n$-truncated analogue of \textbf{DU-Seg} restricts the
1268:universe to $n$-truncated Segal types. For $n = 0$ it reduces to a univalence
1269:statement for posets; \cref{thm:fin-dir-univ} settles a finite version.
1270:For $n = 1$ it is \textbf{DU-1Seg}.
1271:\end{problem}
1272:
1273:\section{Conclusion}\label{sec:conclusion}
1274:
1275:This paper makes four key contributions beyond the work in Volume~III. First, the
1276:no-go observation on the parallel-pair fibre is now a structural \emph{theorem}
1277:(\cref{thm:nogo}): no proof of \textbf{DU-Seg} can use the GWB four-step
1278:pattern alone. Second, the forward direction of the lax-pullback reduction
1279:is now a \emph{theorem} (\cref{thm:half-reduction}), enabled by
1280:Buchholtz--Gratzer cocompleteness which Volume~III did not have. Third, the
1281:synthetic representation-theoretic corollary
1282:(\cref{cor:rep-theory},\cref{cor:no-go-rep}) is precise, with its
1283:infrastructure cost made explicit. Fourth, the open reverse direction is
1284:sharpened into the cosmos-internal Yoneda conjecture
1285:(\cref{conj:cosmos-yoneda}), which provides a clean target for Volume~V.
1286:
1287:The principal problem (\textbf{DU-Seg}) remains open. The fibre obstacle is no
1288:longer mysterious; it is structurally identified, with a precise account of what
1289:machinery would be needed to bypass it. We argue that this is the right
1290:response to Volume~IV's mandate to ``upgrade observations into theorems'':
1291:the no-go theorem and the half-reduction are exactly the two upgrades for
1292:which the literature now suffices.
1293:
1294:\begin{thebibliography}{99}
1295:
1296:\bibitem{HoTTBook}
1297:The Univalent Foundations Program,
1298:\textit{Homotopy Type Theory: Univalent Foundations of Mathematics},
1299:Institute for Advanced Study, Princeton, 2013.
1300:\href{https://homotopytypetheory.org/book/}{homotopytypetheory.org/book}.
1301:
1302:\bibitem{Voevodsky}
1303:V.~Voevodsky,
1304:``Univalent foundations,''
1305:Lecture at the Institute for Advanced Study, 2014.
1306:
1307:\bibitem{RiehlShulman}
1308:E.~Riehl and M.~Shulman,
1309:``A type theory for synthetic $\infty$-categories,''
1310:\textit{Higher Structures} \textbf{1}(1):116--193, 2017. arXiv:1705.07442.
1311:
1312:\bibitem{GWB2024}
1313:D.~Gratzer, J.~Weinberger, and U.~Buchholtz,
1314:``Directed univalence in simplicial homotopy type theory,''
1315:arXiv:2407.09146, 2024 (revised 2026).
1316:
1317:\bibitem{Gratzer2025Yoneda}
1318:D.~Gratzer, J.~Weinberger, and U.~Buchholtz,
1319:``The Yoneda embedding in simplicial type theory,''
1320:arXiv:2501.13229; LICS 2025, doi:10.1109/LICS65433.2025.00017.
1321:
1322:\bibitem{BuchholtzGratzer2025}
1323:U.~Buchholtz and D.~Gratzer,
1324:``Cocompleteness in simplicial homotopy type theory,''
1325:TYPES 2025, abstract and slides at
1326:\href{https://ulrikbuchholtz.dk/types2025.pdf}{ulrikbuchholtz.dk/types2025.pdf}.
1327:
1328:\bibitem{InftyInfty2026}
1329:D.~Gratzer, J.~Weinberger, and U.~Buchholtz,
1330:``The $\infty$-category of $\infty$-categories in simplicial type theory,''
1331:arXiv:2602.02218, 2026.
1332:
1333:\bibitem{AltenkirchNeumann2024}
1334:J.~Neumann and T.~Altenkirch,
1335:``Synthetic 1-categories in directed type theory,''
1336:TYPES 2024, LIPIcs.TYPES.2024.7; arXiv:2410.19520.
1337:
1338:\bibitem{CisinskiNguyen2022}
1339:D.-C.~Cisinski and H.~K.~Nguyen,
1340:``The universal cocartesian fibration,''
1341:arXiv:2210.08945, 2022.
1342:
1343:\bibitem{RiehlVerity}
1344:E.~Riehl and D.~Verity,
1345:\textit{Elements of $\infty$-Category Theory},
1346:Cambridge Studies in Advanced Mathematics 194, Cambridge University Press, 2022.
1347:
1348:\bibitem{HTT}
1349:J.~Lurie,
1350:\textit{Higher Topos Theory},
1351:Annals of Mathematics Studies 170, Princeton University Press, 2009.
1352:
1353:\bibitem{Bergner}
1354:J.~E.~Bergner,
1355:\textit{The Homotopy Theory of $(\infty,1)$-Categories},
1356:London Mathematical Society Student Texts 90, Cambridge University Press, 2018.
1357:
1358:\bibitem{Shulman2019}
1359:M.~Shulman,
1360:``All $(\infty,1)$-toposes have strict univalent universes,''
1361:arXiv:1904.07004, 2019.
1362:
1363:\bibitem{Rasekh2018}
1364:N.~Rasekh,
1365:``A theory of elementary higher toposes,''
1366:arXiv:1805.03805, 2018.
1367:
1368:\bibitem{Kudasov2024}
1369:N.~Kudasov, E.~Riehl, and J.~Weinberger,
1370:``Formalizing the $\infty$-categorical Yoneda lemma,''
1371:CPP 2024; arXiv:2309.08340.
1372:
1373:\bibitem{rzk}
1374:N.~Kudasov \emph{et al.},
1375:``rzk: an experimental proof assistant for synthetic $\infty$-categories,''
1376:software, available at \texttt{https://github.com/rzk-lang/rzk}, version 0.7.0,
1377:accessed May 2026.
1378:
1379:\bibitem{Buchholtz2025Universes}
1380:U.~Buchholtz and D.~Gratzer,
1381:``Universes in simplicial type theory,''
1382:preprint, 2025; available at
1383:\href{https://ulrikbuchholtz.dk/universes-in-simplicial-type-theory.pdf}%
1384:{ulrikbuchholtz.dk/universes-in-simplicial-type-theory.pdf}.
1385:
1386:\bibitem{VolII-Directed}
1387:The YonedaAI Collaboration,
1388:``Directed univalence: from Riehl--Shulman to a complete principle,''
1389:GrokRxiv:2026.05.directed-univalence (Volume~II Part~V).
1390:
1391:\bibitem{VolII-Langlands}
1392:The YonedaAI Collaboration,
1393:``Toward HoTT-RH: Langlands and analytic number theory,''
1394:GrokRxiv:2026.05.langlands-analytic-number-theory (Volume~II Part~VI).
1395:
1396:\bibitem{VolIII-OQ3}
1397:The YonedaAI Collaboration,
1398:``Toward directed univalence for non-discrete types: a partial programme and
1399:no-go observations,''
1400:Volume~III paper for OQ3 (filed under the legacy slug
1401:\texttt{oq4-directed-univalence-non-discrete} in Volume~III's directory
1402:layout; renumbered to OQ3 from Volume~IV onward as discussed in
1403:\cref{sec:intro}).
1404:GrokRxiv:2026.05.oq4-directed-univalence-non-discrete.
1405:
1406:\bibitem{VolIII-OQ5}
1407:The YonedaAI Collaboration,
1408:``An $(\infty,1)$-topos for analytic Langlands: automorphic representations and
1409:condensed mathematics,''
1410:GrokRxiv:2026.05.oq5-infinity-topos-analytic-langlands (Volume~III).
1411:
1412:\bibitem{ClausenScholze2019}
1413:D.~Clausen and P.~Scholze,
1414:``Lectures on condensed mathematics,''
1415:Lecture notes, University of Bonn, 2019.
1416:
1417:\bibitem{LightCondensed2025}
1418:P.~Scholze,
1419:``Light condensed sets,'' lecture notes, ongoing.
1420:
1421:\bibitem{Booij2020}
1422:A.~B.~Booij,
1423:\textit{Analysis in Univalent Type Theory},
1424:PhD thesis, University of Birmingham, 2020.
1425:
1426:\bibitem{Mortberg2024}
1427:J.~Dor\'{e}, E.~Cavallo, and A.~M\"{o}rtberg,
1428:``Automating boundary filling in cubical Agda,''
1429:FSCD 2024; arXiv:2402.12169.
1430:
1431:\end{thebibliography}
1432:
1433:\end{document}

exec
/usr/local/bin/zsh -lc 'lacheck papers/latex/oq3-directed-univalence.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
"papers/latex/oq3-directed-univalence.tex", line 39: possible unwanted space at "{"
"papers/latex/oq3-directed-univalence.tex", line 245: missing `\@' before `.' in "III."
"papers/latex/oq3-directed-univalence.tex", line 322: perhaps you should insert a `~' before "\ref"
"papers/latex/oq3-directed-univalence.tex", line 323: perhaps you should insert a `~' before "\ref"
"papers/latex/oq3-directed-univalence.tex", line 324: perhaps you should insert a `~' before "\ref"
"papers/latex/oq3-directed-univalence.tex", line 325: perhaps you should insert a `~' before "\ref"
"papers/latex/oq3-directed-univalence.tex", line 326: perhaps you should insert a `~' before "\ref"
"papers/latex/oq3-directed-univalence.tex", line 327: perhaps you should insert a `~' before "\ref"
"papers/latex/oq3-directed-univalence.tex", line 328: perhaps you should insert a `~' before "\ref"
"papers/latex/oq3-directed-univalence.tex", line 329: perhaps you should insert a `~' before "\ref"
"papers/latex/oq3-directed-univalence.tex", line 777: missing `\@' before `.' in "TTT."
"papers/latex/oq3-directed-univalence.tex", line 787: missing `\@' before `.' in "TTT."
"papers/latex/oq3-directed-univalence.tex", line 1275: missing `\@' before `.' in "III."

exec
/usr/local/bin/zsh -lc 'chktex -q -n 1 -n 8 -n 11 -n 13 -n 24 -n 26 -n 30 -n 36 -n 46 papers/latex/oq3-directed-univalence.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 2 in 0ms:
Warning 2 in papers/latex/oq3-directed-univalence.tex line 245: Non-breaking space (`~') should have been used.
\cite{BuchholtzGratzer2025} which was not available to Volume~III. The reverse  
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
Warning 3 in papers/latex/oq3-directed-univalence.tex line 497: You should enclose the previous parenthesis with `{}'.
\Hom_{\Seg}(A,B)^{\mathrm{iso}} \arrow[r, "\funtohom"] \arrow[d, "\sim"'] & \Functor(A,B)^{\mathrm{eq}} \arrow[d, "\sim"] \\  
               ^
Warning 18 in papers/latex/oq3-directed-univalence.tex line 497: Use either `` or '' as an alternative to `"'.
\Hom_{\Seg}(A,B)^{\mathrm{iso}} \arrow[r, "\funtohom"] \arrow[d, "\sim"'] & \Functor(A,B)^{\mathrm{eq}} \arrow[d, "\sim"] \\  
                                          ^
Warning 18 in papers/latex/oq3-directed-univalence.tex line 497: Use either `` or '' as an alternative to `"'.
\Hom_{\Seg}(A,B)^{\mathrm{iso}} \arrow[r, "\funtohom"] \arrow[d, "\sim"'] & \Functor(A,B)^{\mathrm{eq}} \arrow[d, "\sim"] \\  
                                                    ^
Warning 18 in papers/latex/oq3-directed-univalence.tex line 497: Use either `` or '' as an alternative to `"'.
\Hom_{\Seg}(A,B)^{\mathrm{iso}} \arrow[r, "\funtohom"] \arrow[d, "\sim"'] & \Functor(A,B)^{\mathrm{eq}} \arrow[d, "\sim"] \\  
                                                                 ^
Warning 18 in papers/latex/oq3-directed-univalence.tex line 497: Use either `` or '' as an alternative to `"'.
\Hom_{\Seg}(A,B)^{\mathrm{iso}} \arrow[r, "\funtohom"] \arrow[d, "\sim"'] & \Functor(A,B)^{\mathrm{eq}} \arrow[d, "\sim"] \\  
                                                                      ^
Warning 3 in papers/latex/oq3-directed-univalence.tex line 497: You should enclose the previous parenthesis with `{}'.
\Hom_{\Seg}(A,B)^{\mathrm{iso}} \arrow[r, "\funtohom"] \arrow[d, "\sim"'] & \Functor(A,B)^{\mathrm{eq}} \arrow[d, "\sim"] \\  
                                                                                        ^
Warning 18 in papers/latex/oq3-directed-univalence.tex line 497: Use either `` or '' as an alternative to `"'.
\Hom_{\Seg}(A,B)^{\mathrm{iso}} \arrow[r, "\funtohom"] \arrow[d, "\sim"'] & \Functor(A,B)^{\mathrm{eq}} \arrow[d, "\sim"] \\  
                                                                                                                  ^
Warning 18 in papers/latex/oq3-directed-univalence.tex line 497: Use either `` or '' as an alternative to `"'.
\Hom_{\Seg}(A,B)^{\mathrm{iso}} \arrow[r, "\funtohom"] \arrow[d, "\sim"'] & \Functor(A,B)^{\mathrm{eq}} \arrow[d, "\sim"] \\  
                                                                                                                       ^
Warning 18 in papers/latex/oq3-directed-univalence.tex line 498: Use either `` or '' as an alternative to `"'.
(A =_{\Seg} B) \arrow[r, "\idtoeqv"'] & (A \eqv_{\Functor} B)  
                         ^
Warning 18 in papers/latex/oq3-directed-univalence.tex line 498: Use either `` or '' as an alternative to `"'.
(A =_{\Seg} B) \arrow[r, "\idtoeqv"'] & (A \eqv_{\Functor} B)  
                                  ^
Warning 3 in papers/latex/oq3-directed-univalence.tex line 757: You should enclose the previous parenthesis with `{}'.
$\mathsf{ArrType}(\mathrm{Par})_{a, a}$ but are not definitionally equal.  
                              ^
Warning 2 in papers/latex/oq3-directed-univalence.tex line 799: Non-breaking space (`~') should have been used.
\begin{definition}[$n$-coherent modality, after \cite{GWB2024,RiehlShulman}]\label{def:n-coherent}  
                                               ^
Warning 2 in papers/latex/oq3-directed-univalence.tex line 827: Non-breaking space (`~') should have been used.
\cite[Sections~3.2--3.3]{GWB2024} as adjoint to $\Disc$ in a way that  
^
Warning 2 in papers/latex/oq3-directed-univalence.tex line 921: Non-breaking space (`~') should have been used.
\begin{theorem}[Buchholtz--Gratzer cocompleteness, \cite{BuchholtzGratzer2025}, \textbf{[Theorem]}]\label{thm:bg-cocomp}  
                                                  ^
Warning 2 in papers/latex/oq3-directed-univalence.tex line 1216: Non-breaking space (`~') should have been used.
literature; \cite{AltenkirchNeumann2024} provides $1$-coherent infrastructure  
           ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1304: You should not use punctuation in front of quotes.
``Univalent foundations,''  
                       ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1309: You should not use punctuation in front of quotes.
``A type theory for synthetic $\infty$-categories,''  
                                                 ^
Warning 12 in papers/latex/oq3-directed-univalence.tex line 1310: Interword spacing (`\ ') should perhaps be used.
\textit{Higher Structures} \textbf{1}(1):116--193, 2017. arXiv:1705.07442.  
                                                        ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1314: You should not use punctuation in front of quotes.
``Directed univalence in simplicial homotopy type theory,''  
                                                        ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1319: You should not use punctuation in front of quotes.
``The Yoneda embedding in simplicial type theory,''  
                                                ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1324: You should not use punctuation in front of quotes.
``Cocompleteness in simplicial homotopy type theory,''  
                                                   ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1330: You should not use punctuation in front of quotes.
``The $\infty$-category of $\infty$-categories in simplicial type theory,''  
                                                                        ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1335: You should not use punctuation in front of quotes.
``Synthetic 1-categories in directed type theory,''  
                                                ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1340: You should not use punctuation in front of quotes.
``The universal cocartesian fibration,''  
                                     ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1360: You should not use punctuation in front of quotes.
``All $(\infty,1)$-toposes have strict univalent universes,''  
                                                          ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1365: You should not use punctuation in front of quotes.
``A theory of elementary higher toposes,''  
                                       ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1370: You should not use punctuation in front of quotes.
``Formalizing the $\infty$-categorical Yoneda lemma,''  
                                                   ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1375: You should not use punctuation in front of quotes.
``rzk: an experimental proof assistant for synthetic $\infty$-categories,''  
                                                                        ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1381: You should not use punctuation in front of quotes.
``Universes in simplicial type theory,''  
                                     ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1388: You should not use punctuation in front of quotes.
``Directed univalence: from Riehl--Shulman to a complete principle,''  
                                                                  ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1393: You should not use punctuation in front of quotes.
``Toward HoTT-RH: Langlands and analytic number theory,''  
                                                      ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1399: You should not use punctuation in front of quotes.
no-go observations,''  
                  ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1409: You should not use punctuation in front of quotes.
condensed mathematics,''  
                     ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1414: You should not use punctuation in front of quotes.
``Lectures on condensed mathematics,''  
                                   ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1419: You should not use punctuation in front of quotes.
``Light condensed sets,'' lecture notes, ongoing.  
                      ^
Warning 38 in papers/latex/oq3-directed-univalence.tex line 1428: You should not use punctuation in front of quotes.
``Automating boundary filling in cubical Agda,''  
                                             ^

codex
Reviewed read-only with `latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error`, plus log inspection. The file builds a PDF, and required packages are present, but warnings remain.

1. Line 31: `everypage` is legacy and emits package warnings on current LaTeX.
   Fix: remove `\usepackage{everypage}` and replace line 115 `\AddEverypageHook{...}` with the kernel hook, e.g. `\AddToHook{shipout/foreground}{...}` with the same page-1 guard.

2. Line 663: `\Cref{rmk:piecewise}` is undefined.
   Fix: if this is an external Volume III remark, do not use `\Cref`; write `Volume~III's piecewise-construction remark` or cite it explicitly, e.g. `\cite[Remark~...]{VolIII-OQ3}`. If it should be local, add a local `remark` with `\label{rmk:piecewise}`.

3. Lines 709, 774, 787: `\cref{lem:gwb-5-7}` is undefined.
   Fix: replace these with external citation text such as `GWB Lemma~5.7` or `\cite[Lemma~5.7]{GWB2024}`; only use `\cref` if a local `\label{lem:gwb-5-7}` is actually defined.

4. Lines 261-270: overfull hbox, caused by long `\texttt{...}` paths.
   Fix: use breakable paths, e.g. `\path{rzk/oq3-directed-univalence/}`, `\path{lean/Oq3DirectedUnivalence.lean}`, `\path{src/oq3-directed-univalence/}`.

5. Lines 1167-1174: overfull hbox and underfull hbox in the `Proofs.hs` item, caused by long inline identifiers and quoted marker text.
   Fix: add manual breakpoints in long identifiers, e.g. `\texttt{checkFinite\allowbreak Directed\allowbreak Univalence}` and `\texttt{noGoWalking\allowbreak Arrow\allowbreak Fibre}`, or rewrite/split the item.

6. Lines 245, 827, 1216: citation spacing is inconsistent; tools flag plain spaces before `\cite`.
   Fix: use nonbreaking citation ties: `cocompleteness~\cite{BuchholtzGratzer2025}`, `in~\cite[Sections~3.2--3.3]{GWB2024}`, and `literature;~\cite{AltenkirchNeumann2024}` or rewrite the sentence.

7. Lines 777, 787, 1275: sentence-ending spacing after uppercase macro/roman text is ambiguous.
   Fix: use `\@.` where the sentence really ends, e.g. `\TTT\@. Closure`, `\TTT\@. Hence`, `Volume~III\@. First`.

VERDICT: NEEDS_FIX
2026-05-06T03:10:36.134779Z ERROR codex_core::session: failed to record rollout items: thread 019dfb42-33e8-7793-9306-d4e3e7f54439 not found
tokens used
123,178
Reviewed read-only with `latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error`, plus log inspection. The file builds a PDF, and required packages are present, but warnings remain.

1. Line 31: `everypage` is legacy and emits package warnings on current LaTeX.
   Fix: remove `\usepackage{everypage}` and replace line 115 `\AddEverypageHook{...}` with the kernel hook, e.g. `\AddToHook{shipout/foreground}{...}` with the same page-1 guard.

2. Line 663: `\Cref{rmk:piecewise}` is undefined.
   Fix: if this is an external Volume III remark, do not use `\Cref`; write `Volume~III's piecewise-construction remark` or cite it explicitly, e.g. `\cite[Remark~...]{VolIII-OQ3}`. If it should be local, add a local `remark` with `\label{rmk:piecewise}`.

3. Lines 709, 774, 787: `\cref{lem:gwb-5-7}` is undefined.
   Fix: replace these with external citation text such as `GWB Lemma~5.7` or `\cite[Lemma~5.7]{GWB2024}`; only use `\cref` if a local `\label{lem:gwb-5-7}` is actually defined.

4. Lines 261-270: overfull hbox, caused by long `\texttt{...}` paths.
   Fix: use breakable paths, e.g. `\path{rzk/oq3-directed-univalence/}`, `\path{lean/Oq3DirectedUnivalence.lean}`, `\path{src/oq3-directed-univalence/}`.

5. Lines 1167-1174: overfull hbox and underfull hbox in the `Proofs.hs` item, caused by long inline identifiers and quoted marker text.
   Fix: add manual breakpoints in long identifiers, e.g. `\texttt{checkFinite\allowbreak Directed\allowbreak Univalence}` and `\texttt{noGoWalking\allowbreak Arrow\allowbreak Fibre}`, or rewrite/split the item.

6. Lines 245, 827, 1216: citation spacing is inconsistent; tools flag plain spaces before `\cite`.
   Fix: use nonbreaking citation ties: `cocompleteness~\cite{BuchholtzGratzer2025}`, `in~\cite[Sections~3.2--3.3]{GWB2024}`, and `literature;~\cite{AltenkirchNeumann2024}` or rewrite the sentence.

7. Lines 777, 787, 1275: sentence-ending spacing after uppercase macro/roman text is ambiguous.
   Fix: use `\@.` where the sentence really ends, e.g. `\TTT\@. Closure`, `\TTT\@. Hence`, `Volume~III\@. First`.

VERDICT: NEEDS_FIX
