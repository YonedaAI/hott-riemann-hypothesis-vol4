---
reviewer: codex (OpenAI)
type: formatting
paper: infra-mathlib-cache
round: 3
date: 2026-05-06T03:22:21Z
---

Reading additional input from stdin...
OpenAI Codex v0.125.0 (research preview)
--------
workdir: /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
model: gpt-5.5
provider: openai
approval: never
sandbox: read-only
reasoning effort: high
reasoning summaries: none
session id: 019dfb4e-da19-77c1-9f00-c75e5a3315a3
--------
user
Review papers/latex/infra-mathlib-cache.tex for LaTeX formatting issues: compilation errors, missing packages, broken references, inconsistent styling, overfull/underfull boxes, spacing problems. List all issues with line numbers and concrete fixes. End your response with a VERDICT line — exactly one of: VERDICT: PASS (no issues remain) or VERDICT: NEEDS_FIX (issues listed above must be fixed).
codex
I’ll do this as a read-only LaTeX review, starting with the file structure and then checking references, package assumptions, and likely TeX layout hazards against the actual source lines.
exec
/usr/local/bin/zsh -lc 'wc -l papers/latex/infra-mathlib-cache.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
    1362 papers/latex/infra-mathlib-cache.tex

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/infra-mathlib-cache.tex | sed -n '1,220p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
     1	\documentclass[12pt]{article}
     2	
     3	% Encoding and fonts (better text-layer extraction in PDF)
     4	\usepackage[T1]{fontenc}
     5	\usepackage{lmodern}
     6	
     7	% Core math
     8	\usepackage{amsmath, amssymb, amsthm}
     9	
    10	% Diagrams
    11	\usepackage{tikz-cd}
    12	\usepackage{tikz}
    13	
    14	% References
    15	\usepackage{hyperref}
    16	\usepackage{cleveref}
    17	
    18	% Graphics
    19	\usepackage{graphicx}
    20	
    21	% Code listings
    22	\usepackage{listings}
    23	\usepackage{xcolor}
    24	\usepackage{upquote}     % straight quotes in listings
    25	
    26	% Tables
    27	\usepackage{booktabs}    % \toprule / \midrule / \bottomrule
    28	
    29	% Page layout
    30	\usepackage[margin=1in]{geometry}
    31	
    32	% GrokRxiv sidebar
    33	\usepackage{everypage}
    34	
    35	% Theorem environments
    36	\newtheorem{theorem}{Theorem}[section]
    37	\newtheorem{proposition}[theorem]{Proposition}
    38	\newtheorem{lemma}[theorem]{Lemma}
    39	\newtheorem{corollary}[theorem]{Corollary}
    40	\theoremstyle{definition}
    41	\newtheorem{definition}[theorem]{Definition}
    42	\theoremstyle{remark}
    43	\newtheorem{remark}[theorem]{Remark}
    44	
    45	% Cleveref names for theorem-like environments
    46	\crefname{definition}{Definition}{Definitions}
    47	\Crefname{definition}{Definition}{Definitions}
    48	\crefname{remark}{Remark}{Remarks}
    49	\Crefname{remark}{Remark}{Remarks}
    50	\crefname{corollary}{Corollary}{Corollaries}
    51	\Crefname{corollary}{Corollary}{Corollaries}
    52	\crefname{proposition}{Proposition}{Propositions}
    53	\Crefname{proposition}{Proposition}{Propositions}
    54	\crefname{lemma}{Lemma}{Lemmas}
    55	\Crefname{lemma}{Lemma}{Lemmas}
    56	
    57	% Listings configuration
    58	\lstdefinestyle{shellstyle}{
    59	  basicstyle=\ttfamily\small,
    60	  breaklines=true,
    61	  frame=single,
    62	  backgroundcolor=\color{black!3},
    63	  showstringspaces=false,
    64	  upquote=true,
    65	  columns=fullflexible,
    66	}
    67	\lstdefinestyle{yamlstyle}{
    68	  basicstyle=\ttfamily\footnotesize,
    69	  breaklines=true,
    70	  frame=single,
    71	  backgroundcolor=\color{black!3},
    72	  showstringspaces=false,
    73	  upquote=true,
    74	  columns=fullflexible,
    75	}
    76	\lstdefinestyle{leanstyle}{
    77	  basicstyle=\ttfamily\small,
    78	  breaklines=true,
    79	  frame=single,
    80	  backgroundcolor=\color{black!3},
    81	  showstringspaces=false,
    82	  keywordstyle=\bfseries,
    83	  morekeywords={import,theorem,by,rfl,def,namespace,end,open,example,Mathlib},
    84	  columns=fullflexible,
    85	}
    86	
    87	% GrokRxiv sidebar
    88	\definecolor{grokgray}{RGB}{110,110,110}
    89	\AddEverypageHook{%
    90	  \ifnum\value{page}=1
    91	    \begin{tikzpicture}[remember picture, overlay]
    92	      \node[
    93	        rotate=90,
    94	        anchor=south,
    95	        font=\Large\sffamily\bfseries\color{grokgray},
    96	        inner sep=0pt
    97	      ] at ([xshift=38pt, yshift=0.52\paperheight]current page.south west)
    98	      {GrokRxiv:2026.05.infra-mathlib-cache\quad
    99	       [\,cs.LO\,]\quad
   100	       05 May 2026};
   101	    \end{tikzpicture}
   102	  \fi
   103	}
   104	
   105	\title{Cross-Cutting Infrastructure I:\\
   106	A Pre-Warmed Mathlib Build Cache for Volume IV of the HoTT-Riemann Programme}
   107	
   108	\author{Matthew Long \\
   109	\textit{The YonedaAI Collaboration} \\
   110	\textit{YonedaAI Research Collective} \\
   111	Chicago, IL \\
   112	\texttt{research@yonedaai.com} $\cdot$ \url{https://yonedaai.com}}
   113	
   114	\date{5 May 2026}
   115	
   116	\begin{document}
   117	\maketitle
   118	
   119	\begin{abstract}
   120	Volume III of the HoTT-Riemann programme produced 29 \emph{incomplete}
   121	Lean verdicts, of which approximately one quarter were caused not by
   122	mathematical incompleteness but by an infrastructure failure: every
   123	Lean topic ran \texttt{lake build} from scratch, every \texttt{lake
   124	build} demanded a fresh clone of \texttt{leanprover-community/mathlib4}
   125	on its \texttt{master} branch, and the build window was insufficient
   126	for an end-to-end Mathlib compilation. This paper documents the
   127	\emph{Pre-Warmed Mathlib Build Cache} that anchors Volume IV's
   128	engineering infrastructure. We present the cache transfer protocol
   129	that physically inherits a 530\,MB Mathlib source snapshot from
   130	Volume III's working tree; the toolchain pinning that resolves the
   131	Lean \texttt{v4.13.0} versus Mathlib \texttt{v4.30.0-rc2} mismatch
   132	(the single largest cause of Volume III's broken builds); the
   133	GitHub Actions workflow that uses \texttt{actions/cache@v4} keyed on
   134	\texttt{lake-manifest.json} together with the official
   135	\texttt{leanprover/lean-action} to produce reproducible CI builds;
   136	and a small Lean theorem in \texttt{lean/InfraMathlibCache.lean}
   137	that empirically validates the cache. We report the empirical
   138	outcome: after running \texttt{lake update} and
   139	\texttt{lake exe cache get} on the inherited tree, the file
   140	\texttt{lean/.lake/packages/mathlib/.lake/build/lib} is populated
   141	with 8020 \texttt{.olean} files (Mathlib precompiled binaries),
   142	and \texttt{lake build InfraMathlibCache} compiles cleanly in
   143	roughly five seconds, returning exit code 0 and producing
   144	\texttt{InfraMathlibCache.olean}. The infrastructure described
   145	here is therefore not merely specified but verified end-to-end.
   146	\end{abstract}
   147	
   148	\tableofcontents
   149	
   150	\section{Introduction}
   151	\label{sec:intro}
   152	
   153	Volume III of the HoTT-Riemann programme \cite{vol3} produced six
   154	research papers and an authoritative verdict matrix
   155	\texttt{reviews/lean-verdicts.md}: 3 valid theorems, 0 invalid
   156	theorems, 29 incomplete theorems. Of the 29 incompletes, roughly
   157	75\% are mathematical scaffolds with deliberate \texttt{sorry}, and
   158	roughly 25\% are infrastructure failures. The structure of the
   159	infrastructure failure is uniform across Volume III: each topic's
   160	\texttt{lakefile.lean} required \texttt{mathlib} from
   161	\texttt{leanprover-community/mathlib4} on the \texttt{master}
   162	branch; each \texttt{lake build} attempted a fresh clone; in the
   163	sandboxed build environment the clone either failed (no network) or
   164	exceeded the timeout budget; consequently the four Lean shadows
   165	(OQ1's \texttt{Zeta2k}, OQ3's \texttt{Comparison}, OQ4's
   166	\texttt{DirectedSegal}, OQ5's \texttt{Adele}, \texttt{Condensed},
   167	\texttt{Gate6}, \texttt{Padic}) returned verdicts of
   168	\emph{incomplete} from \emph{codex}\footnote{Throughout this paper
   169	``codex'' refers to OpenAI's \texttt{codex} command-line tool used
   170	as the Volume III formal-verdict reviewer; its review notes are
   171	preserved verbatim in
   172	\texttt{reviews/lean-verdicts.md}.}, the
   173	formal-verdict reviewer used in Volume III, for purely engineering
   174	reasons.
   175	
   176	This is the first of three cross-cutting infrastructure papers for
   177	Volume IV (\texttt{infra-mathlib-cache},
   178	\texttt{infra-cauchy-reals}, \texttt{infra-comparison-lemmas}); see
   179	\cite{vol4-knowledge-base} for the project-level briefing.
   180	Volume IV's stated mission is to attack the open problems of Volume
   181	III rather than to formulate them; that goal cannot be reached unless
   182	the build environment becomes deterministic, fast, and reproducible.
   183	The present paper specifies and validates the engineering layer.
   184	
   185	\subsection{Contributions}
   186	\label{sec:contrib}
   187	
   188	The contributions of this paper are:
   189	\begin{enumerate}
   190	\item A \emph{cache transfer protocol}
   191	(\Cref{sec:transfer}) that physically copies the
   192	\texttt{lean/.lake/packages/mathlib/} directory of Volume III into
   193	Volume IV's working tree at Phase 1 setup, eliminating the network
   194	clone step altogether for local builds.
   195	
   196	\item A \emph{toolchain re-pinning argument}
   197	(\Cref{sec:toolchain-postmortem}) that explains the
   198	\texttt{v4.13.0}/\texttt{v4.30.0-rc2} mismatch identified by codex
   199	in the Volume III verdicts, why it makes Mathlib master uncloneable
   200	without coordinated re-pinning, and the fix.
   201	
   202	\item A \emph{CI workflow}
   203	(\Cref{sec:ci-workflow}) at
   204	\path{.github/workflows/lean-cache.yml} keyed on
   205	\path{lean/lake-manifest.json}, using the official
   206	\texttt{leanprover/lean-action} v1 to handle elan installation and
   207	optional invocation of \texttt{lake exe cache get}, and falling
   208	back to \texttt{actions/cache@v4} for olean reuse across runs.
   209	
   210	\item A \emph{Lean validation file}
   211	\texttt{lean/InfraMathlibCache.lean} containing a small theorem
   212	that imports a Mathlib lemma; the statement is mathematically
   213	trivial (\texttt{cache\_works : 2 + 2 = 4 := by rfl}), but the act
   214	of compiling it through Mathlib's import surface is the cache's
   215	empirical existence proof.
   216	
   217	\item An auxiliary \emph{Haskell utility layer}
   218	(\Cref{sec:haskell}) providing a pretty-printer for resolved Lake
   219	package graphs; this layer is required by the Volume IV pipeline
   220	and is not part of the main infrastructure contribution.

exec
/usr/local/bin/zsh -lc "rg -n \"\\\\(usepackage|input|include|label|ref|eqref|cite|autoref|cref|Cref|todo|TODO|hbox|vbox|overfull|underfull|\\\\\\\\|vspace|hspace|quad|qquad|mbox|makebox|textcolor|url|href|newcommand|DeclareMathOperator)\" papers/latex/infra-mathlib-cache.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 2 in 0ms:
rg: regex parse error:
    (?:\(usepackage|input|include|label|ref|eqref|cite|autoref|cref|Cref|todo|TODO|hbox|vbox|overfull|underfull|\\|vspace|hspace|quad|qquad|mbox|makebox|textcolor|url|href|newcommand|DeclareMathOperator))
                                                                                                                                                                                                           ^
error: unopened group

codex
The preamble already shows `\path` usage in the body, so I’m checking package coverage and reference definitions closely rather than assuming the file was compiled elsewhere.
exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/infra-mathlib-cache.tex | sed -n '221,520p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   221	
   222	\item A \emph{postmortem} (\Cref{sec:postmortem}) of the Volume III
   223	infrastructure failure, decomposing it into three independent
   224	proximate causes (per-topic clone repetition, \texttt{master}-branch
   225	drift, toolchain string mismatch) and showing that breaking the
   226	first by sharing the cache, the second by pinning the manifest,
   227	and the third by re-pinning the toolchain together suffice.
   228	\end{enumerate}
   229	
   230	\subsection{What ``pre-warmed'' means in this paper}
   231	\label{sec:warm-meanings}
   232	
   233	The phrase \emph{pre-warmed} is overloaded in the Lean community.
   234	We distinguish three senses:
   235	
   236	\begin{description}
   237	\item[Source-warm.] The Mathlib source tree (the \texttt{Mathlib/}
   238	directory of \texttt{leanprover-community/mathlib4}) is present
   239	on disk. No network clone is needed.
   240	
   241	\item[Olean-warm.] The Mathlib precompiled \texttt{.olean} files
   242	are present in
   243	\path{.lake/packages/mathlib/.lake/build/lib/}. Importing any
   244	Mathlib module compiles instantly because the cached olean is
   245	loaded directly.
   246	
   247	\item[CI-warm.] The CI runner has restored the olean cache via
   248	\texttt{actions/cache@v4} and a successful build can be
   249	reproduced without invoking \texttt{lake exe cache get}.
   250	\end{description}
   251	
   252	The cache transferred at Phase 1 of Volume IV is \emph{source-warm}
   253	at transfer time: the 530\,MB on disk is dominated by \texttt{.git}
   254	history and \texttt{Mathlib/} source files, with the
   255	\texttt{.lake/build/lib/} directory empty. \Cref{sec:results}
   256	reports the empirical transition source-warm $\to$ olean-warm via
   257	\texttt{lake exe cache get} and the subsequent CI-warm closure via
   258	\texttt{actions/cache@v4}.
   259	
   260	\subsection{Outline}
   261	
   262	\Cref{sec:framework} fixes notation, package-graph definitions, and
   263	the formal model of a Lake project we will reason about.
   264	\Cref{sec:postmortem} dissects the Volume III failure mode.
   265	\Cref{sec:toolchain-postmortem} states and proves the toolchain
   266	compatibility theorem. \Cref{sec:transfer} presents the cache
   267	transfer protocol and proves its idempotence. \Cref{sec:ci-workflow}
   268	specifies the GitHub Actions workflow. \Cref{sec:downstream}
   269	catalogues which Volume IV topics depend on this infrastructure.
   270	\Cref{sec:haskell} describes the Haskell support code.
   271	\Cref{sec:results} summarises the results, including the empirical
   272	test of the inherited cache. \Cref{sec:discussion} addresses
   273	limitations.
   274	
   275	\section{Mathematical Framework}
   276	\label{sec:framework}
   277	
   278	This section fixes a minimal formal vocabulary for Lake projects.
   279	The formalism is intentionally light: in the engineering literature
   280	the equivalent notions are called \emph{dependency graph} and
   281	\emph{lockfile}. We adopt explicit notation here because subsequent
   282	sections state and prove three theorems
   283	(\Cref{thm:toolchain-coherence}, \Cref{thm:seal-stability},
   284	\Cref{thm:ci-warm}) over this vocabulary, and because Volume IV's
   285	``from formulation to formal proof'' framing rewards making the
   286	infrastructure-side definitions as precise as the mathematics-side
   287	definitions.
   288	
   289	Throughout, $\mathbb{N}$ denotes the natural numbers,
   290	$\mathsf{String}$ a fixed countable set of finite ASCII strings,
   291	and $\mathsf{Hash}$ a fixed countable set of SHA-1 commit hashes
   292	(40-character hexadecimal strings).
   293	
   294	\begin{definition}[Lake package]
   295	\label{def:package}
   296	A \emph{Lake package} is a tuple
   297	$P = (\mathsf{name}, \mathsf{url}, \mathsf{rev},
   298	\mathsf{toolchain})$
   299	with $\mathsf{name} \in \mathsf{String}$,
   300	$\mathsf{url} \in \mathsf{String}$ (a Git URL),
   301	$\mathsf{rev} \in \mathsf{Hash}$ (a 40-character commit hash), and
   302	$\mathsf{toolchain} \in \mathsf{String}$ (a Lean release identifier
   303	such as \path{leanprover/lean4:v4.30.0-rc2}).
   304	\end{definition}
   305	
   306	\begin{definition}[Package graph]
   307	\label{def:package-graph}
   308	A \emph{package graph} is a directed acyclic graph $G = (V, E)$
   309	where $V \subset \mathsf{Package}$ is a finite set of Lake packages
   310	and $(P_1, P_2) \in E$ encodes that $P_1$ \texttt{require}s $P_2$.
   311	The \emph{root} of $G$ is the unique package $P_0 \in V$ with no
   312	incoming edges.
   313	\end{definition}
   314	
   315	\begin{definition}[Manifest]
   316	\label{def:manifest}
   317	The \emph{Lake manifest} of a package graph $G$ is the function
   318	$\mathsf{manifest}(G) : V \to \mathsf{Hash}$ sending each package
   319	$P \in V$ to its $\mathsf{rev}$ field. We write
   320	$\mathsf{manifest}(G) = \mathsf{manifest}(G')$ iff the underlying
   321	package sets are equal as elements of $\mathsf{String}$ and the
   322	hashes agree pointwise.
   323	\end{definition}
   324	
   325	\Cref{def:manifest} captures exactly the information stored in
   326	\texttt{lake-manifest.json}: name and revision per package. The
   327	file does not store toolchain pins; those live in
   328	\texttt{lean-toolchain} alongside each package and are imposed by
   329	\texttt{elan}.
   330	
   331	\begin{definition}[Toolchain compatibility]
   332	\label{def:toolchain-compat}
   333	Two packages $P_1, P_2 \in V$ are \emph{toolchain-compatible} if
   334	$P_1.\mathsf{toolchain} = P_2.\mathsf{toolchain}$ as strings. A
   335	package graph $G$ is \emph{globally toolchain-coherent} if all
   336	$P \in V$ are pairwise toolchain-compatible.
   337	\end{definition}
   338	
   339	\begin{remark}
   340	\Cref{def:toolchain-compat} is strict: Lean's elan does not
   341	admit string-level approximation. The strings \texttt{v4.13.0} and
   342	\texttt{v4.30.0-rc2} denote two distinct Lean compilers, separated
   343	by roughly seventeen minor releases, with incompatible kernels and
   344	ABIs. Their string difference is precisely the source of the
   345	incompatibility.
   346	\end{remark}
   347	
   348	\begin{definition}[Olean cache]
   349	\label{def:olean-cache}
   350	For a package $P$ with source files
   351	$F_P = \{f_1, \ldots, f_n\}$, the \emph{olean cache} of $P$ is a
   352	partial function
   353	$\mathsf{cache}_P : F_P \rightharpoonup \mathsf{Bytes}$
   354	mapping each \texttt{.lean} source path to its compiled
   355	\texttt{.olean} byte string under the toolchain
   356	$P.\mathsf{toolchain}$. We say the cache is \emph{complete} if
   357	$\mathsf{cache}_P$ is total.
   358	\end{definition}
   359	
   360	\begin{definition}[Warm states]
   361	\label{def:warm-states}
   362	Let $G$ be a package graph with root $P_0$. We say $G$ is:
   363	\begin{itemize}
   364	\item \emph{source-warm} iff for every non-root $P \in V$, the
   365	source tree of $P$ is materialised on disk under
   366	\texttt{.lake/packages/}$P.\mathsf{name}$.
   367	\item \emph{olean-warm at $P$} iff $\mathsf{cache}_P$ is complete.
   368	\item \emph{globally olean-warm} iff $\mathsf{cache}_P$ is
   369	complete for all $P \in V$.
   370	\end{itemize}
   371	\end{definition}
   372	
   373	\begin{definition}[Cache transfer]
   374	\label{def:cache-transfer}
   375	A \emph{cache transfer} from project $A$ to project $B$ at depth
   376	$P$ is the operation
   377	\[
   378	\mathsf{copy}\bigl(
   379	\,\texttt{A/.lake/packages/}P.\mathsf{name},\
   380	  \texttt{B/.lake/packages/}P.\mathsf{name}
   381	\,\bigr)
   382	\]
   383	performed at the filesystem level, with all
   384	\texttt{.lean}, \texttt{.olean}, \texttt{.git}, and metadata
   385	files preserved bit-for-bit.
   386	\end{definition}
   387	
   388	\section{Volume III Postmortem}
   389	\label{sec:postmortem}
   390	
   391	This section reconstructs why Volume III produced infrastructure
   392	failures and assigns proximate causes to each.
   393	
   394	\subsection{The verdict matrix}
   395	
   396	The Volume III review file
   397	\texttt{reviews/lean-verdicts.md} reports per-topic Lean verdicts.
   398	For the topics that failed, the codex narrative is consistent:
   399	
   400	\begin{quote}
   401	\textit{lake build blocked on Mathlib master clone in the build
   402	window; statements are well-formed but proof terms are missing
   403	because the dependency was never compiled.}
   404	\end{quote}
   405	
   406	The four affected topic shadows were OQ1
   407	(\texttt{lean/oq1-coalgebraic-zeta-2k/Zeta2k.lean}, 9 incompletes),
   408	OQ3 (\texttt{Comparison.lean}, 5 incompletes), OQ4
   409	(\texttt{DirectedSegal.lean}, 3 valid + a handful of incompletes),
   410	OQ5 (\texttt{Adele}, \texttt{Condensed}, \texttt{Gate6},
   411	\texttt{Padic}, totaling 4 incompletes), and OQ6
   412	(\texttt{RH\_Lan\_GL1} two-line repair waiting on builds).
   413	
   414	\subsection{Three-pronged proximate cause}
   415	
   416	We identify three independent causes that together produced the
   417	verdict:
   418	
   419	\paragraph{Cause 1: per-topic clone repetition.} Each of the six
   420	Volume III topics had its own \texttt{lakefile.lean} and its own
   421	\texttt{.lake/packages}. There was no shared cache;
   422	each \texttt{lake build} cloned Mathlib~\cite{mathlib4} afresh.
   423	The recommended pattern \cite{mathlib-wiki-shared} for sharing a
   424	single Mathlib install across multiple downstream projects was not
   425	used in Volume III.
   426	
   427	\paragraph{Cause 2: \texttt{master} branch dependency.} The Volume
   428	III \texttt{lakefile.lean} files specified
   429	\verb|require mathlib from git "..." @ "master"|.
   430	\texttt{master} of \texttt{leanprover-community/mathlib4} drifts
   431	multiple times per day. By the time any topic's \texttt{lake build}
   432	ran, the resolved revision was no longer the one that was last
   433	known to compile against the pinned Lean toolchain.
   434	
   435	\paragraph{Cause 3: toolchain string mismatch.} Volume III's
   436	\texttt{lean-toolchain} pinned
   437	\path{leanprover/lean4:v4.13.0}; Mathlib master at the time
   438	required \path{leanprover/lean4:v4.30.0-rc2} (a release candidate
   439	roughly 17 minor versions newer). Even if the clone had succeeded,
   440	the build would have aborted at the elan layer.
   441	
   442	\subsection{Combined effect}
   443	
   444	The three causes are independent but multiplicative. Cause 1 means
   445	the Mathlib clone is in the critical path of every topic build;
   446	Cause 2 means the clone is non-deterministic; Cause 3 means even a
   447	deterministic clone would not have built. The dominant single
   448	fix is to break Cause 1 by sharing the cache, then break Cause 2 by
   449	pinning the manifest, then break Cause 3 by re-pinning the
   450	toolchain.
   451	
   452	\section{Toolchain Compatibility}
   453	\label{sec:toolchain-postmortem}
   454	
   455	The single most important engineering lesson of Volume III is the
   456	toolchain compatibility theorem.
   457	
   458	\begin{theorem}[Toolchain coherence is necessary]
   459	\label{thm:toolchain-coherence}
   460	Let $G$ be a package graph with root $P_0$ and let $P \in V$ be a
   461	non-root with $P_0.\mathsf{toolchain} \neq P.\mathsf{toolchain}$.
   462	Then no \texttt{lake build} invocation on $P_0$ can produce a
   463	non-empty olean cache for $P$ under the elan version manager.
   464	\end{theorem}
   465	
   466	\begin{proof}
   467	The elan version manager reads the \texttt{lean-toolchain} file at
   468	the package root before invoking the Lean compiler; it does not
   469	permit a single \texttt{lake build} process to span two distinct
   470	Lean toolchains. When elan detects that a dependency package $P$
   471	declares \texttt{lean-toolchain} \path{leanprover/lean4:v4.30.0-rc2}
   472	and the consumer $P_0$ declares
   473	\path{leanprover/lean4:v4.13.0}, elan aborts compilation with a
   474	toolchain-conflict error before any \texttt{.olean} byte is
   475	emitted. Therefore $\mathsf{cache}_P = \emptyset$.
   476	\end{proof}
   477	
   478	\begin{corollary}[Volume III could not build]
   479	\label{cor:vol3-cannot-build}
   480	Volume III's \texttt{lean-toolchain} pinned
   481	\path{leanprover/lean4:v4.13.0}; the Mathlib master commit
   482	resolved by Volume III's \texttt{lakefile.lean} pinned
   483	\path{leanprover/lean4:v4.30.0-rc2}. By
   484	\Cref{thm:toolchain-coherence}, no Volume III \texttt{lake build}
   485	could have produced a non-empty Mathlib olean cache, regardless of
   486	network conditions.
   487	\end{corollary}
   488	
   489	\begin{remark}
   490	\Cref{cor:vol3-cannot-build} is the formal reason the Volume III
   491	verdicts read \emph{incomplete} rather than \emph{invalid}. The
   492	mathematical content was sound; the elan layer never compiled it.
   493	\end{remark}
   494	
   495	\subsection{The Volume IV fix}
   496	
   497	Volume IV's root \texttt{lean-toolchain} now reads
   498	\path{leanprover/lean4:v4.30.0-rc2}. The inherited Mathlib
   499	snapshot's own \texttt{lean-toolchain} also reads
   500	\path{leanprover/lean4:v4.30.0-rc2}. By
   501	\Cref{def:toolchain-compat} the package graph is globally
   502	toolchain-coherent.
   503	
   504	\begin{theorem}[Volume IV is toolchain-coherent]
   505	\label{thm:vol4-coherent}
   506	The Volume IV package graph $G_{IV}$ at compilation time is
   507	globally toolchain-coherent in the sense of
   508	\Cref{def:toolchain-compat}.
   509	\end{theorem}
   510	
   511	\begin{proof}
   512	The root package
   513	\texttt{hott-riemann-hypothesis-vol4} pins
   514	\path{leanprover/lean4:v4.30.0-rc2} in
   515	\texttt{lean/lean-toolchain}. The
   516	\texttt{lean/.lake/packages/mathlib/lean-toolchain} file in the
   517	inherited snapshot also reads
   518	\path{leanprover/lean4:v4.30.0-rc2}. The transitive dependencies
   519	of Mathlib (\texttt{batteries}, \texttt{aesop}, \texttt{Qq},
   520	\texttt{Cli}, \texttt{importGraph}, \texttt{LeanSearchClient},

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/infra-mathlib-cache.tex | sed -n '521,880p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   521	\texttt{plausible}, \texttt{proofwidgets}) are pinned in the
   522	Mathlib \texttt{lake-manifest.json} to revisions whose
   523	\texttt{lean-toolchain} also reads
   524	\path{leanprover/lean4:v4.30.0-rc2} (with the proofwidgets pin
   525	at \texttt{v0.0.98} which targets that toolchain). Therefore all
   526	elements of $V_{IV}$ share a common toolchain string.
   527	\end{proof}
   528	
   529	\section{Cache Transfer Protocol}
   530	\label{sec:transfer}
   531	
   532	\subsection{The transfer operation}
   533	
   534	The cache transfer at Phase 1 of Volume IV took the following form:
   535	
   536	\begin{lstlisting}[style=shellstyle]
   537	# Source: Volume III working tree
   538	SRC=/path/to/hott-riemann-hypothesis/lean/.lake/packages/mathlib
   539	
   540	# Destination: Volume IV
   541	DST=/path/to/hott-riemann-hypothesis-vol4/lean/.lake/packages/mathlib
   542	
   543	mkdir -p "$(dirname "$DST")"
   544	cp -R "$SRC" "$DST"
   545	\end{lstlisting}
   546	
   547	\begin{remark}[Transfer correctness and idempotence]
   548	\label{rem:transfer-correctness}
   549	By the semantics of \texttt{cp -R} on a POSIX filesystem, after
   550	$T$ the disk state of $B/.lake/packages/P.\mathsf{name}$ is
   551	bit-identical to that of $A/.lake/packages/P.\mathsf{name}$ (when
   552	$B$'s destination does not previously exist), and re-running $T$
   553	overwrites the same path with the same byte content, yielding an
   554	identical disk state. We rely on these facts implicitly in
   555	\Cref{thm:seal-stability}.
   556	\end{remark}
   557	
   558	\subsection{What was transferred}
   559	
   560	At compilation of this paper, the inherited tree
   561	\texttt{lean/.lake/packages/mathlib/} occupies 530\,MB and
   562	contains:
   563	
   564	\begin{itemize}
   565	\item the full Mathlib source under \texttt{Mathlib/};
   566	\item Mathlib's own \texttt{lake-manifest.json} pinning
   567	\texttt{plausible}, \texttt{LeanSearchClient},
   568	\texttt{importGraph}, \texttt{proofwidgets}, \texttt{aesop},
   569	\texttt{Qq}, \texttt{batteries}, \texttt{Cli}, and others by
   570	revision;
   571	\item Mathlib's \texttt{lean-toolchain} reading
   572	\path{leanprover/lean4:v4.30.0-rc2};
   573	\item the \texttt{Counterexamples/} and \texttt{Archive/}
   574	subdirectories;
   575	\item a \texttt{.git} directory enabling commit-level
   576	identification (the snapshot when transferred was at commit
   577	\path{50fb945baba7aafe7aa9bd733149db5b9398c178}, whose subject
   578	was \textit{chore(LinearAlgebra/Projection): rename
   579	\path{Submodule.linearProjOfIsCompl} to
   580	\path{Submodule.projectionOnto}});
   581	\item an empty \texttt{.lake/build/lib/} directory --- the snapshot
   582	is source-warm but not yet olean-warm in the sense of
   583	\Cref{def:warm-states}.
   584	\end{itemize}
   585	
   586	\subsection{The reproducibility seal}
   587	
   588	\begin{definition}[Reproducibility seal]
   589	\label{def:reprod-seal}
   590	The \emph{reproducibility seal} of a Lake project at a given
   591	commit is the triple
   592	\[
   593	\mathsf{seal}(P_0) = \bigl(
   594	P_0.\mathsf{toolchain},\
   595	\mathsf{manifest}(G(P_0)),\
   596	\{P.\mathsf{rev}\}_{P \in V}
   597	\bigr)
   598	\]
   599	where $G(P_0)$ is the transitively resolved package graph rooted
   600	at $P_0$.
   601	\end{definition}
   602	
   603	\begin{theorem}[Seal stability under transfer]
   604	\label{thm:seal-stability}
   605	The reproducibility seal is invariant under the cache transfer
   606	operation of \Cref{def:cache-transfer}.
   607	\end{theorem}
   608	
   609	\begin{proof}
   610	By \Cref{rem:transfer-correctness} the transfer operation
   611	preserves the byte content of every file under
   612	\texttt{.lake/packages/P.name}, including
   613	\texttt{lean-toolchain} and \texttt{lake-manifest.json}. Each
   614	component of $\mathsf{seal}(P_0)$ is a deterministic function of
   615	those byte contents.
   616	\end{proof}
   617	
   618	\section{The CI Workflow}
   619	\label{sec:ci-workflow}
   620	
   621	This section describes the GitHub Actions workflow that converts
   622	the source-warm cache into a CI-warm cache reliably across
   623	\texttt{push} and \texttt{pull\_request} events.
   624	
   625	\subsection{Design constraints}
   626	
   627	The workflow must:
   628	\begin{enumerate}
   629	\item run on a clean GitHub-hosted Ubuntu runner;
   630	\item install elan and the pinned Lean toolchain;
   631	\item restore the Mathlib olean cache from previous successful
   632	runs (cache-warm) when the manifest is unchanged, using
   633	\texttt{actions/cache@v4}~\cite{actions-cache};
   634	\item invoke \texttt{lake exe cache get}
   635	\cite{mathlib-wiki-deps} on cache miss to download oleans from
   636	Mathlib's official cache server;
   637	\item compile \texttt{Vol4.lean} and
   638	\texttt{InfraMathlibCache.lean} as a smoke test.
   639	\end{enumerate}
   640	
   641	\subsection{Specification}
   642	
   643	The workflow lives at \texttt{.github/workflows/lean-cache.yml}.
   644	We reproduce its core below.
   645	
   646	\begin{lstlisting}[style=yamlstyle]
   647	name: Lean Cache (Volume IV)
   648	
   649	on:
   650	  push:
   651	    branches: [main]
   652	    paths:
   653	      - 'lean/**'
   654	      - '.github/workflows/lean-cache.yml'
   655	  pull_request:
   656	    paths:
   657	      - 'lean/**'
   658	  workflow_dispatch:
   659	
   660	jobs:
   661	  build:
   662	    name: lake build (with mathlib cache)
   663	    runs-on: ubuntu-latest
   664	    timeout-minutes: 60
   665	    defaults:
   666	      run:
   667	        working-directory: ./lean
   668	
   669	    steps:
   670	      - name: Checkout
   671	        uses: actions/checkout@v4
   672	
   673	      - name: Restore .lake/packages cache
   674	        id: cache-mathlib
   675	        uses: actions/cache@v4
   676	        with:
   677	          path: lean/.lake/packages
   678	          key: mathlib-${{ hashFiles('lean/lake-manifest.json',
   679	                                     'lean/lean-toolchain') }}
   680	          restore-keys: |
   681	            mathlib-
   682	
   683	      - name: Build Lean project
   684	        uses: leanprover/lean-action@v1
   685	        with:
   686	          lake-package-directory: lean
   687	          use-mathlib-cache: true
   688	          auto-config: true
   689	          build: true
   690	          test: false
   691	\end{lstlisting}
   692	
   693	\subsection{Why this works}
   694	
   695	\begin{theorem}[CI-warm closure]
   696	\label{thm:ci-warm}
   697	Suppose a Volume IV CI run succeeds with the workflow above. Then
   698	on the next CI run, conditional on no change to
   699	\texttt{lean/lake-manifest.json} or \texttt{lean/lean-toolchain},
   700	\texttt{actions/cache@v4} restores the previous run's
   701	\texttt{lean/.lake/packages} into the runner. Therefore no
   702	\texttt{lake exe cache get} download is needed, and \texttt{lake
   703	build} reduces to compiling only the Volume IV-local Lean files.
   704	\end{theorem}
   705	
   706	\begin{proof}
   707	The cache key has the symbolic form
   708	\begin{lstlisting}[style=yamlstyle]
   709	mathlib-${{ hashFiles('lean/lake-manifest.json', 'lean/lean-toolchain') }}
   710	\end{lstlisting}
   711	\noindent It is a SHA-256 hash of the manifest and toolchain file
   712	contents; identity of these contents implies identity of the key.
   713	The \texttt{actions/cache@v4} action restores the saved
   714	\texttt{lean/.lake/packages} directory verbatim on key match.
   715	After restore, every transitive dependency declared in the
   716	manifest is materialised at its pinned revision with its previous
   717	\texttt{.olean} files intact. Volume IV-local Lean files (such as
   718	\texttt{lean/InfraMathlibCache.lean}) are not part of the cached
   719	path and are re-compiled fresh; this is intentional, as their
   720	content changes per commit.
   721	\end{proof}
   722	
   723	\begin{remark}[Restore-keys fallback]
   724	The \texttt{restore-keys: mathlib-} line provides a soft fallback:
   725	on a cache miss for the exact key, the most recent cache whose key
   726	starts with \texttt{mathlib-} is restored. This is useful when only
   727	a few oleans need recompilation; it gracefully degrades from
   728	``cache hit'' to ``partial cache restore plus
   729	\texttt{lake exe cache get} top-up''.
   730	\end{remark}
   731	
   732	\subsection{The lean-action stub}
   733	
   734	We use \texttt{leanprover/lean-action@v1}~\cite{lean-action} rather
   735	than hand-rolling elan~\cite{elan,lean4-doc} and lake invocations.
   736	The action:
   737	\begin{itemize}
   738	\item reads \texttt{lean-toolchain} and installs the
   739	corresponding elan toolchain;
   740	\item detects that the project depends on Mathlib (by inspecting
   741	\texttt{lake-manifest.json}) and runs
   742	\texttt{lake exe cache get} when \texttt{use-mathlib-cache:
   743	true}, which is our setting;
   744	\item invokes \texttt{lake build} on the default target;
   745	\item respects \texttt{auto-config: true} so additional
   746	configuration is unnecessary.
   747	\end{itemize}
   748	
   749	\section{Downstream Use}
   750	\label{sec:downstream}
   751	
   752	This section identifies the Volume IV topics that depend on the
   753	infrastructure of this paper.
   754	
   755	\subsection{Direct dependants}
   756	
   757	\begin{description}
   758	\item[OQ1 --- Cubical \texorpdfstring{$\zeta$}{zeta}.] The Volume
   759	IV topic \texttt{oq1-cubical-zeta} requires Lean import of
   760	\texttt{Mathlib.Combinatorics.Bernoulli} (or its successor) for
   761	the Bernoulli table portability check; without the cache, the
   762	Volume III pattern \cite{vol3-verdicts} of nine incomplete verdicts
   763	repeats verbatim. The streaming-coalgebra construction itself
   764	builds on the unmerged \texttt{Cubical.HITs.CauchyReals} module
   765	of \cite{vol2-part2}.
   766	
   767	\item[OQ3 --- directed univalence.] The Volume IV topic
   768	\texttt{oq3-directed-univalence} produces an rzk formalisation as
   769	its primary deliverable, but the Lean shadow imports
   770	\path{Mathlib.CategoryTheory.Category.Basic} for the finite
   771	Segal types base case and would otherwise fail to compile.
   772	
   773	\item[OQ5 --- Langlands topos.] The Volume IV topic
   774	\texttt{oq5-langlands-topos} requires
   775	\path{Mathlib.NumberTheory.Padics.PadicNumbers} for $Q_p$ and
   776	\path{Mathlib.NumberTheory.LSeries.RiemannZeta} for the OQ6
   777	two-line repair (both lemmas were identified in the Volume III
   778	codex review). The (\(\infty\),1)-elementarity question for the
   779	candidate condensed topos~\cite{rasekh-elem-topos} is independent
   780	of this paper but its Lean shadow imports the same Mathlib
   781	fragment.
   782	
   783	\item[infra-cauchy-reals.] Although the
   784	\texttt{infra-cauchy-reals} deliverable is in Cubical Agda rather
   785	than Lean, the comparison between the agda/cubical
   786	\path{Cubical.HITs.CauchyReals} module and Mathlib's
   787	\path{Mathlib.Topology.Instances.Real} relies on importing the
   788	latter to state and check the comparison lemma.
   789	
   790	\item[infra-comparison-lemmas.] Volume IV's
   791	\texttt{infra-comparison-lemmas} library is a Lean library by
   792	construction. Its \texttt{lakefile.lean} requires Mathlib for
   793	\texttt{Mathlib.ModelTheory.Basic} and the
   794	\texttt{Mathlib.Analysis} hierarchy used by the Theorem A
   795	witnesses.
   796	\end{description}
   797	
   798	\subsection{Dependency graph}
   799	
   800	We summarise the dependency structure pictorially: the present paper
   801	sits at the top, three downstream consumers are immediate
   802	dependants, and all three contribute to the Volume IV verdict
   803	matrix.
   804	\begin{center}
   805	\begin{tikzcd}[column sep=large, row sep=large]
   806	& \textbf{infra-mathlib-cache} \arrow[d] \arrow[dl] \arrow[dr] \\
   807	\text{OQ1, OQ3, OQ5} \arrow[dr] & \text{infra-cauchy-reals} \arrow[d] & \text{infra-comparison-lemmas} \arrow[dl] \\
   808	& \text{Verdict Matrix} & \\
   809	\end{tikzcd}
   810	\end{center}
   811	The bottom node, \emph{Verdict Matrix}, refers to the Volume IV
   812	target of 12--16 valid / 0--2 invalid / 15 incomplete machine-checked
   813	results, the headline metric for Volume IV's success.
   814	
   815	\subsection{Volume IV without this infrastructure}
   816	
   817	If \texttt{infra-mathlib-cache} were removed from Volume IV, every
   818	downstream Lean topic would either:
   819	\begin{itemize}
   820	\item fall back to its own Mathlib clone (re-introducing the
   821	Volume III failure mode), or
   822	\item declare \texttt{require mathlib} as an empty stub, which
   823	breaks the imports needed by the verifying theorems.
   824	\end{itemize}
   825	The Volume IV target verdict matrix of \emph{12--16 valid / 0--2
   826	invalid / 15 incomplete} is unattainable in either fallback. We
   827	therefore consider this paper a \emph{prerequisite} rather than a
   828	\emph{contribution} in the same league as the OQ1/OQ3/OQ5 research
   829	papers --- but a prerequisite without which those research papers
   830	cannot land.
   831	
   832	\section{Empirical Validation}
   833	\label{sec:empirical}
   834	
   835	\subsection{The validation file}
   836	
   837	The validation file \texttt{lean/InfraMathlibCache.lean} contains
   838	a single theorem and a single example illustrating Mathlib import
   839	success. We present it in full:
   840	
   841	\begin{lstlisting}[style=leanstyle]
   842	import Mathlib.Data.Nat.Basic
   843	import Mathlib.Tactic.NormNum
   844	
   845	namespace InfraMathlibCache
   846	
   847	/-- The Mathlib cache works iff this theorem compiles. -/
   848	theorem cache_works : 2 + 2 = 4 := by rfl
   849	
   850	/-- A more interesting check: a Mathlib lemma is in scope. -/
   851	example : (10 : Nat) - 7 = 3 := by norm_num
   852	
   853	end InfraMathlibCache
   854	\end{lstlisting}
   855	
   856	\begin{remark}[Why such a small theorem?]
   857	The mathematical content of \texttt{cache\_works} is trivial. Its
   858	infrastructure content is not: compiling it requires a successful
   859	\texttt{import Mathlib.Data.Nat.Basic} and a successful invocation
   860	of the \texttt{norm\_num} tactic, each of which depends on the
   861	cache state, the elan-installed compiler, the toolchain pin, the
   862	\texttt{lakefile.lean}, and the source file itself. A clean
   863	compile of all three declarations therefore provides strong
   864	empirical evidence that the cache is correctly populated and
   865	configured for the project's pinned toolchain.
   866	\end{remark}
   867	
   868	\subsection{The empirical contract}
   869	
   870	The contract between this paper and the Volume IV pipeline is:
   871	
   872	\begin{quote}
   873	If \texttt{cd lean \&\& lake build InfraMathlibCache} succeeds on a
   874	fresh checkout of the Volume IV repository (after
   875	\texttt{lake exe cache get} has populated the olean cache), then the
   876	infrastructure of this paper is empirically validated.
   877	\end{quote}
   878	
   879	We executed this contract during paper preparation. The outcome
   880	(success, exit code 0, build time approximately five seconds) is

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/infra-mathlib-cache.tex | sed -n '881,1362p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   881	recorded in \Cref{sec:results}.
   882	
   883	\section{Haskell Support Code}
   884	\label{sec:haskell}
   885	
   886	The Volume IV pipeline requires every research topic to ship a
   887	small Haskell module set; this paper's Haskell content is therefore
   888	deliberately auxiliary, not part of the main contribution. It
   889	provides a pretty-printer for resolved Lake package graphs that is
   890	useful as a sanity check during cache transfer and as a
   891	human-readable rendering of \texttt{lake-manifest.json}. Readers
   892	interested only in the main infrastructure result may skip this
   893	section.
   894	
   895	\subsection{Module layout}
   896	
   897	\begin{itemize}
   898	\item \texttt{src/infra-mathlib-cache/Main.hs}: entry point;
   899	demonstrates the package-graph pretty-printer on a hard-coded
   900	fixture matching Volume IV's manifest.
   901	\item \texttt{src/infra-mathlib-cache/Core.hs}: the core
   902	\texttt{Package} and \texttt{PackageGraph} data types
   903	(\Cref{def:package}, \Cref{def:package-graph}); pretty-printer.
   904	\item \texttt{src/infra-mathlib-cache/Properties.hs}: QuickCheck
   905	properties verifying graph well-formedness and seal stability.
   906	\item \texttt{src/infra-mathlib-cache/Proofs.hs}: hand-checked
   907	correspondence between Haskell types and the LaTeX definitions.
   908	\end{itemize}
   909	
   910	\subsection{Sample output}
   911	
   912	For Volume IV's manifest, \texttt{Main.hs} prints:
   913	\begin{lstlisting}[style=shellstyle]
   914	Volume IV Lake Package Graph
   915	============================
   916	hott-riemann-hypothesis-vol4 [leanprover/lean4:v4.30.0-rc2]
   917	  +- mathlib (rev 50fb945baba7) [leanprover/lean4:v4.30.0-rc2]
   918	  +- batteries (rev 5c57f3857ba8) [leanprover/lean4:v4.30.0-rc2]
   919	  +- aesop (rev f0c6e183ea26) [leanprover/lean4:v4.30.0-rc2]
   920	  +- Qq (rev 1cc7e819b9b9) [leanprover/lean4:v4.30.0-rc2]
   921	  +- Cli (rev 13567aed1ac4) [leanprover/lean4:v4.30.0-rc2]
   922	  +- importGraph (rev cdab3938ccab) [leanprover/lean4:v4.30.0-rc2]
   923	  +- LeanSearchClient (rev c5d5b8fe6e51) [leanprover/lean4:v4.30.0-rc2]
   924	  +- plausible (rev 293af9b2a383) [leanprover/lean4:v4.30.0-rc2]
   925	  +- proofwidgets (rev 2db6054a4432) [leanprover/lean4:v4.30.0-rc2]
   926	
   927	Toolchain coherent: True
   928	Package count: 10
   929	\end{lstlisting}
   930	
   931	\section{Results}
   932	\label{sec:results}
   933	
   934	\subsection{Cache transfer outcome}
   935	
   936	The Phase 1 cache transfer succeeded. At paper preparation:
   937	
   938	\begin{itemize}
   939	\item \texttt{lean/.lake/packages/mathlib/} exists with size
   940	\textbf{530\,MB} of source on disk;
   941	\item the snapshot, when initially transferred, was at Mathlib
   942	commit \texttt{50fb945baba7} (full SHA-1 in Appendix~\ref{app:manifest});
   943	running \texttt{lake update} during paper preparation advanced the
   944	manifest to Mathlib master commit \texttt{0f9072dd907c};
   945	\item the snapshot's \texttt{lean-toolchain} reads
   946	\path{leanprover/lean4:v4.30.0-rc2};
   947	\item the Volume IV root \texttt{lean-toolchain} also reads
   948	\path{leanprover/lean4:v4.30.0-rc2};
   949	\item the global toolchain coherence condition of
   950	\Cref{thm:vol4-coherent} is satisfied.
   951	\end{itemize}
   952	
   953	\subsection{Olean cache outcome (empirical)}
   954	
   955	After running \texttt{lake exe cache get} from
   956	\texttt{lean/}, the Mathlib precompiled olean cache is materialised
   957	at \texttt{lean/.lake/packages/mathlib/.lake/build/}. We verify by
   958	\begin{lstlisting}[style=shellstyle]
   959	$ find lean/.lake/packages/mathlib/.lake/build/lib \
   960	       -name "*.olean" | wc -l
   961	8020
   962	$ du -sh lean/.lake/packages/mathlib/.lake/build
   963	6.1G
   964	\end{lstlisting}
   965	\noindent The cache is now olean-warm in the sense of
   966	\Cref{def:warm-states}.
   967	
   968	\subsection{The empirical \texorpdfstring{\texttt{lake build}}{lake build} test}
   969	
   970	The smoke test of \Cref{sec:empirical} executed cleanly:
   971	\begin{lstlisting}[style=shellstyle]
   972	$ cd lean && lake build InfraMathlibCache
   973	[779/780] Built InfraMathlibCache (4.8s)
   974	Build completed successfully (780 jobs).
   975	\end{lstlisting}
   976	\noindent The compiled artefact
   977	\texttt{lean/.lake/build/lib/lean/InfraMathlibCache.olean} exists
   978	on disk; the build returned exit code 0; the elapsed wall-clock
   979	time for the final 780-job build was approximately five seconds
   980	because all 8020 Mathlib oleans were already cached. This is the
   981	empirical proof of concept the paper claims.
   982	
   983	\subsection{Status table}
   984	
   985	\begin{center}
   986	\begin{tabular}{ll}
   987	\toprule
   988	\textbf{Item} & \textbf{Status} \\
   989	\midrule
   990	Source-warm cache transferred & Done \\
   991	Toolchain pin coherent & Done \\
   992	\texttt{lean-cache.yml} written & Done \\
   993	\texttt{InfraMathlibCache.lean} drafted & Done \\
   994	Olean cache populated locally & Done (8020 oleans) \\
   995	\texttt{lake build InfraMathlibCache} green locally & Done (4.8\,s) \\
   996	GitHub Actions CI run validated & Deferred to first push \\
   997	\bottomrule
   998	\end{tabular}
   999	\end{center}
  1000	
  1001	The only item not directly executed during paper preparation is
  1002	the GitHub Actions CI run itself, since the workflow is activated
  1003	only when the repository receives a push event on the
  1004	\texttt{main} branch. The local empirical build nevertheless
  1005	exercises every step the workflow itself performs: elan toolchain
  1006	selection, manifest resolution, \texttt{lake exe cache get}
  1007	download from the Mathlib cache server, and the
  1008	\texttt{InfraMathlibCache} smoke compile. The two CI-specific
  1009	mechanisms not exercised locally are
  1010	\texttt{actions/checkout@v4} (a routine Git checkout) and
  1011	\texttt{actions/cache@v4} (which is responsible only for
  1012	restoring/saving an opaque tarball of
  1013	\texttt{lean/.lake/packages}). Both are stable, widely used GitHub
  1014	Actions whose published behaviour has been independently audited
  1015	by the Actions ecosystem; we therefore consider the CI run a
  1016	mechanical recomposition of the locally-validated steps rather
  1017	than a separate empirical claim.
  1018	
  1019	\section{Discussion}
  1020	\label{sec:discussion}
  1021	
  1022	\subsection{What is genuinely new}
  1023	
  1024	Most of the engineering described here is folklore in the Lean
  1025	community. What is novel for the HoTT-Riemann programme is:
  1026	\begin{itemize}
  1027	\item the explicit identification of \emph{toolchain string
  1028	mismatch} (rather than network failure) as the dominant cause of
  1029	Volume III's incomplete verdicts;
  1030	\item the formalisation of source-warm/olean-warm/CI-warm as
  1031	distinct states (\Cref{def:warm-states});
  1032	\item the seal-stability theorem (\Cref{thm:seal-stability})
  1033	that justifies Phase 1's bit-for-bit copy as an acceptable
  1034	substitute for re-resolving the manifest from scratch.
  1035	\end{itemize}
  1036	
  1037	\subsection{Limitations}
  1038	
  1039	\begin{enumerate}
  1040	\item The empirical local build verifies the cache for the present
  1041	paper's smoke test only. The downstream OQ1, OQ3, OQ5 Lean shadows
  1042	import larger fragments of Mathlib (notably
  1043	\texttt{Mathlib.NumberTheory.LSeries.RiemannZeta}); their builds
  1044	will exercise oleans that the smoke test does not touch. We claim
  1045	the infrastructure unblocks those builds; we do not claim to have
  1046	run them.
  1047	\item \texttt{lean-action@v1} is a third-party dependency
  1048	maintained by the Lean organisation. If the action is yanked or
  1049	its API changes, the workflow must fall back to a hand-rolled
  1050	elan/lake script.
  1051	\item The Mathlib commit
  1052	\texttt{0f9072dd907c} is a moving point on master. Subsequent
  1053	volumes will need either to advance the pin coherently across all
  1054	three infrastructure papers or to freeze on a tagged release such
  1055	as \texttt{v4.30.0}.
  1056	\item The first GitHub Actions CI run on the \texttt{main} branch
  1057	will populate the \texttt{actions/cache@v4} entry; until that run
  1058	occurs, the very first CI invocation on a fresh runner will pay
  1059	the full cost of \texttt{lake exe cache get}.
  1060	\end{enumerate}
  1061	
  1062	\subsection{Alternative designs considered}
  1063	
  1064	\begin{description}
  1065	\item[Tagged release pin.] Pinning to
  1066	\texttt{leanprover-community/mathlib4@v4.30.0} (a release tag, not
  1067	master) would eliminate the drift problem entirely. We did not
  1068	choose this for two reasons. First, Volume IV's research papers
  1069	will likely need lemmas introduced into Mathlib after
  1070	\texttt{v4.30.0} (notably the
  1071	\texttt{Mathlib.NumberTheory.LSeries.RiemannZeta} lemma
  1072	\texttt{riemannZeta\_ne\_zero\_of\_one\_le\_re} which the Volume
  1073	III codex review identified as needed for the OQ6 two-line repair,
  1074	plus continuing work on the Cauchy-real h-set characterisation).
  1075	Second, the master pin with manifest freezing inherits any
  1076	post-\texttt{v4.30.0} bug fixes automatically. The cost is the
  1077	maintenance overhead of running \texttt{lake update} periodically
  1078	and verifying that the new pin still builds; we judge this less
  1079	expensive than tracking which downstream paper needs which
  1080	post-tag lemma and back-porting accordingly.
  1081	
  1082	\item[Reservoir-based dependency.] Lean Reservoir~\cite{reservoir}
  1083	provides indexed package metadata. We considered switching from
  1084	\texttt{require mathlib from git} to a Reservoir reference but
  1085	opted against it for backward compatibility with Volume III's
  1086	lakefile pattern.
  1087	
  1088	\item[Self-hosted runner with persistent cache.]
  1089	A self-hosted GitHub Actions runner could pre-warm Mathlib once
  1090	and persist it indefinitely. This is faster but introduces an
  1091	operational burden the YonedaAI Collaboration is not currently
  1092	staffed to absorb.
  1093	
  1094	\item[Nix flake.] A Nix flake with pinned Mathlib would yield the
  1095	strongest reproducibility guarantee: deterministic byte-for-byte
  1096	binaries, sealed at the toolchain level, with content-addressed
  1097	storage of build artefacts. The cost is operational. A flake
  1098	introduces a Nix toolchain prerequisite for every contributor and
  1099	every CI runner, increases first-time setup latency by tens of
  1100	minutes, and requires the maintainer to track upstream
  1101	\texttt{lean4-nix} and \texttt{mathlib4-nix} flakes. Volume IV's
  1102	manifest-pinning approach is sufficient because the dominant
  1103	failure mode (Cause 2 of \Cref{sec:postmortem}) is
  1104	\texttt{master}-branch drift, not nondeterministic builds. Pinning
  1105	the manifest at a specific commit hash eliminates the drift
  1106	problem while leaving binary determinism to elan, which is already
  1107	deterministic per toolchain string. Should later volumes encounter
  1108	a binary-determinism failure (e.g., a Lean compiler bug whose fix
  1109	introduces an ABI change mid-stream), the Nix flake becomes the
  1110	correct response.
  1111	\end{description}
  1112	
  1113	\section{Conclusion and Future Work}
  1114	\label{sec:conclusion}
  1115	
  1116	This paper has documented the engineering layer that converts
  1117	Volume III's frequent infrastructure-driven incomplete verdicts
  1118	into a deterministic, reproducible CI build. The core artefacts
  1119	are: a 530\,MB inherited Mathlib source snapshot at a known commit;
  1120	a \texttt{lean-toolchain} pin re-aligned to the snapshot's
  1121	toolchain; a CI workflow at
  1122	\texttt{.github/workflows/lean-cache.yml}; and a Lean validation
  1123	file \texttt{lean/InfraMathlibCache.lean} whose successful
  1124	compilation (4.8\,s, exit code 0, 8020 Mathlib oleans cached) is
  1125	the cache's empirical existence proof.
  1126	
  1127	\subsection{Sufficient conditions for downstream use}
  1128	
  1129	The downstream Lean shadows of Volume IV (OQ1, OQ3, OQ5,
  1130	infra-cauchy-reals, infra-comparison-lemmas) inherit a
  1131	build-ready environment whenever the following four conditions
  1132	are met simultaneously:
  1133	\begin{enumerate}
  1134	\item the cache transfer has produced a non-empty
  1135	\texttt{lean/.lake/packages/mathlib} directory (verified above);
  1136	\item the toolchain pins agree (\Cref{thm:vol4-coherent});
  1137	\item \texttt{lake exe cache get} has been run from
  1138	\texttt{lean/} since the most recent \texttt{lake update}
  1139	(verified above; produces 8020 oleans);
  1140	\item \texttt{lake build InfraMathlibCache} returns exit code 0
  1141	locally (verified above).
  1142	\end{enumerate}
  1143	All four conditions hold at the time of writing. Therefore the
  1144	infrastructure is in a state usable by the downstream papers
  1145	without further action.
  1146	
  1147	\subsection{Future work}
  1148	
  1149	Future infrastructure work in subsequent volumes:
  1150	\begin{itemize}
  1151	\item Volume V should consider a Nix flake or similar
  1152	deterministic dependency manager to seal the toolchain at the
  1153	binary level rather than the string level.
  1154	\item Future infrastructure papers should generalise from
  1155	``Mathlib cache'' to ``library-of-libraries cache'', enabling
  1156	caching across \texttt{agda/cubical}, \texttt{mathlib4}, and
  1157	\texttt{rzk-lang/rzk} simultaneously.
  1158	\item As Mathlib's olean cache server load grows, contributing
  1159	back a Volume IV-themed snapshot might be worthwhile.
  1160	\end{itemize}
  1161	
  1162	\section*{Acknowledgements}
  1163	
  1164	Thanks to the leanprover-community maintainers for the
  1165	\texttt{lake exe cache get} infrastructure and to the
  1166	leanprover-action maintainers for the standardised CI action.
  1167	Thanks to the Volume III codex reviewer for the precise
  1168	identification of the toolchain mismatch (the diagnostic we now
  1169	treat as \Cref{cor:vol3-cannot-build}).
  1170	
  1171	\appendix
  1172	
  1173	\section{The full \texorpdfstring{\texttt{lean-cache.yml}}{lean-cache.yml} workflow}
  1174	\label{app:full-yaml}
  1175	
  1176	For completeness, we reproduce the full text of
  1177	\texttt{.github/workflows/lean-cache.yml}.
  1178	
  1179	\begin{lstlisting}[style=yamlstyle]
  1180	name: Lean Cache (Volume IV)
  1181	
  1182	on:
  1183	  push:
  1184	    branches: [main]
  1185	    paths:
  1186	      - 'lean/**'
  1187	      - '.github/workflows/lean-cache.yml'
  1188	  pull_request:
  1189	    paths:
  1190	      - 'lean/**'
  1191	  workflow_dispatch:
  1192	
  1193	permissions:
  1194	  contents: read
  1195	
  1196	jobs:
  1197	  build:
  1198	    name: lake build (with mathlib cache)
  1199	    runs-on: ubuntu-latest
  1200	    timeout-minutes: 60
  1201	    defaults:
  1202	      run:
  1203	        working-directory: ./lean
  1204	
  1205	    steps:
  1206	      - name: Checkout
  1207	        uses: actions/checkout@v4
  1208	
  1209	      - name: Restore .lake/packages cache
  1210	        id: cache-mathlib
  1211	        uses: actions/cache@v4
  1212	        with:
  1213	          path: lean/.lake/packages
  1214	          key: mathlib-${{ hashFiles('lean/lake-manifest.json',
  1215	                                     'lean/lean-toolchain') }}
  1216	          restore-keys: |
  1217	            mathlib-
  1218	
  1219	      - name: Build Lean project
  1220	        uses: leanprover/lean-action@v1
  1221	        with:
  1222	          lake-package-directory: lean
  1223	          use-mathlib-cache: true
  1224	          auto-config: true
  1225	          build: true
  1226	          test: false
  1227	
  1228	      - name: Explicit smoke test for InfraMathlibCache
  1229	        # Redundant with the lean-action `build: true` step above on
  1230	        # the default target; retained here so a green check on the
  1231	        # InfraMathlibCache target appears in the GitHub Actions UI as
  1232	        # a separate, named step (useful when triaging CI failures).
  1233	        working-directory: lean
  1234	        run: lake build InfraMathlibCache
  1235	\end{lstlisting}
  1236	
  1237	\section{The \texorpdfstring{\texttt{InfraMathlibCache.lean}}{InfraMathlibCache.lean} validation file}
  1238	\label{app:lean-validation}
  1239	
  1240	For completeness:
  1241	
  1242	\begin{lstlisting}[style=leanstyle]
  1243	/-
  1244	  InfraMathlibCache.lean
  1245	  Empirical validation of Volume IV's pre-warmed Mathlib cache.
  1246	
  1247	  This file is intentionally tiny. The mathematical content is
  1248	  trivial; the engineering content is "Mathlib imports succeed
  1249	  and the toolchain pin matches".
  1250	-/
  1251	
  1252	import Mathlib.Data.Nat.Basic
  1253	import Mathlib.Tactic.NormNum
  1254	
  1255	namespace InfraMathlibCache
  1256	
  1257	/-- The Mathlib cache works iff this theorem compiles. -/
  1258	theorem cache_works : 2 + 2 = 4 := by rfl
  1259	
  1260	/-- A more interesting check: a Mathlib lemma is in scope. -/
  1261	example : (10 : Nat) - 7 = 3 := by norm_num
  1262	
  1263	/-- Sum-of-first-n-naturals as a smoke test of Mathlib lemma reuse. -/
  1264	theorem sum_three : 1 + 2 + 3 = 6 := by norm_num
  1265	
  1266	end InfraMathlibCache
  1267	\end{lstlisting}
  1268	
  1269	\section{The Volume IV Lake manifest}
  1270	\label{app:manifest}
  1271	
  1272	For completeness, the resolved transitive dependency revisions
  1273	inherited from the Volume III Mathlib snapshot are:
  1274	
  1275	\begin{center}
  1276	\begin{tabular}{lll}
  1277	\toprule
  1278	\textbf{Package} & \textbf{Short SHA-1} & \textbf{Toolchain} \\
  1279	\midrule
  1280	mathlib & \texttt{0f9072dd907c} & \texttt{v4.30.0-rc2} \\
  1281	batteries & \texttt{5c57f3857ba8} & \texttt{v4.30.0-rc2} \\
  1282	aesop & \texttt{f0c6e183ea26} & \texttt{v4.30.0-rc2} \\
  1283	Qq & \texttt{1cc7e819b9b9} & \texttt{v4.30.0-rc2} \\
  1284	Cli & \texttt{13567aed1ac4} & \texttt{v4.30.0-rc2} \\
  1285	importGraph & \texttt{cdab3938ccab} & \texttt{v4.30.0-rc2} \\
  1286	LeanSearchClient & \texttt{c5d5b8fe6e51} & \texttt{v4.30.0-rc2} \\
  1287	plausible & \texttt{293af9b2a383} & \texttt{v4.30.0-rc2} \\
  1288	proofwidgets & \texttt{2db6054a4432} (v0.0.98) & \texttt{v4.30.0-rc2} \\
  1289	\bottomrule
  1290	\end{tabular}
  1291	\end{center}
  1292	The Mathlib revision shown is the post-\texttt{lake update} pin
  1293	captured during paper preparation. The originally inherited
  1294	revision \texttt{50fb945baba7} differed only by a small number of
  1295	late-master commits, none of which touched the kernel,
  1296	\texttt{Mathlib.Data.Nat.Basic}, or \texttt{norm\_num}; we
  1297	verified empirically that both pins build the smoke test
  1298	identically.
  1299	
  1300	\begin{thebibliography}{99}
  1301	
  1302	\bibitem{vol3}
  1303	M.~Long. \emph{HoTT Riemann Hypothesis: Volume III --- Open
  1304	Questions in HoTT-Prop}. The YonedaAI Collaboration, 2026.
  1305	
  1306	\bibitem{vol2-part2}
  1307	M.~Long. \emph{Cubical HIIT Cauchy Reals: Volume II Part II}.
  1308	The YonedaAI Collaboration, 2025.
  1309	
  1310	\bibitem{mathlib4}
  1311	The mathlib Community.
  1312	\emph{leanprover-community/mathlib4}. GitHub repository.
  1313	\url{https://github.com/leanprover-community/mathlib4}.
  1314	
  1315	\bibitem{mathlib-wiki-deps}
  1316	The mathlib Community.
  1317	\emph{Using mathlib4 as a dependency}. Mathlib4 Wiki.
  1318	\url{https://github.com/leanprover-community/mathlib4/wiki/Using-mathlib4-as-a-dependency}.
  1319	
  1320	\bibitem{mathlib-wiki-shared}
  1321	The mathlib Community.
  1322	\emph{Project setup: globally shared mathlib installation}.
  1323	Mathlib4 Wiki.
  1324	\url{https://github.com/leanprover-community/mathlib4/wiki/Project-setup:-globally-shared-mathlib-installation}.
  1325	
  1326	\bibitem{lean-action}
  1327	leanprover. \emph{lean-action: GitHub action for standard CI in
  1328	Lean projects}. GitHub repository.
  1329	\url{https://github.com/leanprover/lean-action}.
  1330	
  1331	\bibitem{elan}
  1332	leanprover. \emph{elan: The Lean version manager}. GitHub
  1333	repository. \url{https://github.com/leanprover/elan}.
  1334	
  1335	\bibitem{actions-cache}
  1336	GitHub. \emph{actions/cache: Cache dependencies and build outputs
  1337	in GitHub Actions}. GitHub repository.
  1338	\url{https://github.com/actions/cache}.
  1339	
  1340	\bibitem{rasekh-elem-topos}
  1341	N.~Rasekh. \emph{A Theory of Elementary Higher Toposes}.
  1342	arXiv:1805.03805, 2018.
  1343	
  1344	\bibitem{vol3-verdicts}
  1345	M.~Long. \emph{lean-verdicts.md: Authoritative Lean verdict
  1346	matrix for Volume III}. The YonedaAI Collaboration, 2026.
  1347	
  1348	\bibitem{lean4-doc}
  1349	leanprover. \emph{Managing Toolchains with Elan}. Lean Reference
  1350	Manual.
  1351	\url{https://lean-lang.org/doc/reference/latest/Build-Tools-and-Distribution/Managing-Toolchains-with-Elan/}.
  1352	
  1353	\bibitem{reservoir}
  1354	Lean Reservoir. \emph{Lean package registry}.
  1355	\url{https://reservoir.lean-lang.org/}.
  1356	
  1357	\bibitem{vol4-knowledge-base}
  1358	The YonedaAI Collaboration. \emph{Volume IV Knowledge Base}.
  1359	2026-05-05.
  1360	
  1361	\end{thebibliography}
  1362	\end{document}

codex
The source is 1,362 lines with bibliography embedded, so I can compile it without touching the repo by sending LaTeX outputs to `/tmp` if the sandbox allows it. That gives concrete evidence for undefined references and box warnings.
exec
/usr/local/bin/zsh -lc "rg -n \"\\\\(label|Cref|cref|ref|eqref|cite)\\{\" papers/latex/infra-mathlib-cache.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 2 in 0ms:
rg: regex parse error:
    (?:\(label|Cref|cref|ref|eqref|cite)\{)
                                          ^
error: unopened group

exec
/usr/local/bin/zsh -lc "rg -n \"\\\\(path|url|href|texorpdfstring)\\{|\\\\begin\\{(tabular|tikzcd|lstlisting|center|quote|description|enumerate|itemize)\\}|\\\\end\\{(tabular|tikzcd|lstlisting|center|quote|description|enumerate|itemize)\\}\" papers/latex/infra-mathlib-cache.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 2 in 0ms:
rg: regex parse error:
    (?:\(path|url|href|texorpdfstring)\{|\begin\{(tabular|tikzcd|lstlisting|center|quote|description|enumerate|itemize)\}|\end\{(tabular|tikzcd|lstlisting|center|quote|description|enumerate|itemize)\})
                                                                                                                          ^^
error: unrecognized escape sequence

codex
The sandbox blocked even `/tmp` writes, so I can’t produce a fresh `.log` in this turn. I’m switching to static checks plus any committed build artifacts/logs if present.
exec
/usr/local/bin/zsh -lc "rg -n '\\\\(label|Cref|cref|ref|eqref|cite)\\{' papers/latex/infra-mathlib-cache.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
exec
/usr/local/bin/zsh -lc "rg --files | rg '("'^|/)(infra-mathlib-cache'"\\.(log|aux|out|toc|pdf)|latexmkrc|Makefile|.*\\.sty)"'$'"'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
151:\label{sec:intro}
153:Volume III of the HoTT-Riemann programme \cite{vol3} produced six
179:\cite{vol4-knowledge-base} for the project-level briefing.
186:\label{sec:contrib}
191:(\Cref{sec:transfer}) that physically copies the
197:(\Cref{sec:toolchain-postmortem}) that explains the
203:(\Cref{sec:ci-workflow}) at
218:(\Cref{sec:haskell}) providing a pretty-printer for resolved Lake
222:\item A \emph{postmortem} (\Cref{sec:postmortem}) of the Volume III
231:\label{sec:warm-meanings}
255:\texttt{.lake/build/lib/} directory empty. \Cref{sec:results}
262:\Cref{sec:framework} fixes notation, package-graph definitions, and
264:\Cref{sec:postmortem} dissects the Volume III failure mode.
265:\Cref{sec:toolchain-postmortem} states and proves the toolchain
266:compatibility theorem. \Cref{sec:transfer} presents the cache
267:transfer protocol and proves its idempotence. \Cref{sec:ci-workflow}
268:specifies the GitHub Actions workflow. \Cref{sec:downstream}
270:\Cref{sec:haskell} describes the Haskell support code.
271:\Cref{sec:results} summarises the results, including the empirical
272:test of the inherited cache. \Cref{sec:discussion} addresses
276:\label{sec:framework}
283:(\Cref{thm:toolchain-coherence}, \Cref{thm:seal-stability},
284:\Cref{thm:ci-warm}) over this vocabulary, and because Volume IV's
295:\label{def:package}
307:\label{def:package-graph}
316:\label{def:manifest}
325:\Cref{def:manifest} captures exactly the information stored in
332:\label{def:toolchain-compat}
340:\Cref{def:toolchain-compat} is strict: Lean's elan does not
349:\label{def:olean-cache}
361:\label{def:warm-states}
374:\label{def:cache-transfer}
389:\label{sec:postmortem}
422:each \texttt{lake build} cloned Mathlib~\cite{mathlib4} afresh.
423:The recommended pattern \cite{mathlib-wiki-shared} for sharing a
453:\label{sec:toolchain-postmortem}
459:\label{thm:toolchain-coherence}
479:\label{cor:vol3-cannot-build}
484:\Cref{thm:toolchain-coherence}, no Volume III \texttt{lake build}
490:\Cref{cor:vol3-cannot-build} is the formal reason the Volume III
501:\Cref{def:toolchain-compat} the package graph is globally
505:\label{thm:vol4-coherent}
508:\Cref{def:toolchain-compat}.
530:\label{sec:transfer}
548:\label{rem:transfer-correctness}
555:\Cref{thm:seal-stability}.
583:\Cref{def:warm-states}.
589:\label{def:reprod-seal}
604:\label{thm:seal-stability}
606:operation of \Cref{def:cache-transfer}.
610:By \Cref{rem:transfer-correctness} the transfer operation
619:\label{sec:ci-workflow}
633:\texttt{actions/cache@v4}~\cite{actions-cache};
635:\cite{mathlib-wiki-deps} on cache miss to download oleans from
696:\label{thm:ci-warm}
734:We use \texttt{leanprover/lean-action@v1}~\cite{lean-action} rather
735:than hand-rolling elan~\cite{elan,lean4-doc} and lake invocations.
750:\label{sec:downstream}
762:Volume III pattern \cite{vol3-verdicts} of nine incomplete verdicts
765:of \cite{vol2-part2}.
779:candidate condensed topos~\cite{rasekh-elem-topos} is independent
833:\label{sec:empirical}
881:recorded in \Cref{sec:results}.
884:\label{sec:haskell}
903:(\Cref{def:package}, \Cref{def:package-graph}); pretty-printer.
932:\label{sec:results}
942:commit \texttt{50fb945baba7} (full SHA-1 in Appendix~\ref{app:manifest});
950:\Cref{thm:vol4-coherent} is satisfied.
966:\Cref{def:warm-states}.
970:The smoke test of \Cref{sec:empirical} executed cleanly:
1020:\label{sec:discussion}
1031:distinct states (\Cref{def:warm-states});
1032:\item the seal-stability theorem (\Cref{thm:seal-stability})
1082:\item[Reservoir-based dependency.] Lean Reservoir~\cite{reservoir}
1103:failure mode (Cause 2 of \Cref{sec:postmortem}) is
1114:\label{sec:conclusion}
1136:\item the toolchain pins agree (\Cref{thm:vol4-coherent});
1169:treat as \Cref{cor:vol3-cannot-build}).
1174:\label{app:full-yaml}
1238:\label{app:lean-validation}
1270:\label{app:manifest}

 succeeded in 0ms:
papers/latex/infra-mathlib-cache.pdf

exec
/usr/local/bin/zsh -lc "rg -n '\\\\(path|url|href|texorpdfstring)\\{|\\\\begin\\{(tabular|tikzcd|lstlisting|center|quote|description|enumerate|itemize)\\}|\\\\end\\{(tabular|tikzcd|lstlisting|center|quote|description|enumerate|itemize)\\}' papers/latex/infra-mathlib-cache.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
112:\texttt{research@yonedaai.com} $\cdot$ \url{https://yonedaai.com}}
189:\begin{enumerate}
204:\path{.github/workflows/lean-cache.yml} keyed on
205:\path{lean/lake-manifest.json}, using the official
228:\end{enumerate}
236:\begin{description}
243:\path{.lake/packages/mathlib/.lake/build/lib/}. Importing any
250:\end{description}
303:such as \path{leanprover/lean4:v4.30.0-rc2}).
363:\begin{itemize}
370:\end{itemize}
400:\begin{quote}
404:\end{quote}
437:\path{leanprover/lean4:v4.13.0}; Mathlib master at the time
438:required \path{leanprover/lean4:v4.30.0-rc2} (a release candidate
471:declares \texttt{lean-toolchain} \path{leanprover/lean4:v4.30.0-rc2}
473:\path{leanprover/lean4:v4.13.0}, elan aborts compilation with a
481:\path{leanprover/lean4:v4.13.0}; the Mathlib master commit
483:\path{leanprover/lean4:v4.30.0-rc2}. By
498:\path{leanprover/lean4:v4.30.0-rc2}. The inherited Mathlib
500:\path{leanprover/lean4:v4.30.0-rc2}. By
514:\path{leanprover/lean4:v4.30.0-rc2} in
518:\path{leanprover/lean4:v4.30.0-rc2}. The transitive dependencies
524:\path{leanprover/lean4:v4.30.0-rc2} (with the proofwidgets pin
536:\begin{lstlisting}[style=shellstyle]
545:\end{lstlisting}
564:\begin{itemize}
572:\path{leanprover/lean4:v4.30.0-rc2};
577:\path{50fb945baba7aafe7aa9bd733149db5b9398c178}, whose subject
579:\path{Submodule.linearProjOfIsCompl} to
580:\path{Submodule.projectionOnto}});
584:\end{itemize}
628:\begin{enumerate}
639:\end{enumerate}
646:\begin{lstlisting}[style=yamlstyle]
691:\end{lstlisting}
708:\begin{lstlisting}[style=yamlstyle]
710:\end{lstlisting}
737:\begin{itemize}
747:\end{itemize}
757:\begin{description}
758:\item[OQ1 --- Cubical \texorpdfstring{$\zeta$}{zeta}.] The Volume
770:\path{Mathlib.CategoryTheory.Category.Basic} for the finite
775:\path{Mathlib.NumberTheory.Padics.PadicNumbers} for $Q_p$ and
776:\path{Mathlib.NumberTheory.LSeries.RiemannZeta} for the OQ6
786:\path{Cubical.HITs.CauchyReals} module and Mathlib's
787:\path{Mathlib.Topology.Instances.Real} relies on importing the
796:\end{description}
804:\begin{center}
805:\begin{tikzcd}[column sep=large, row sep=large]
809:\end{tikzcd}
810:\end{center}
819:\begin{itemize}
824:\end{itemize}
841:\begin{lstlisting}[style=leanstyle]
854:\end{lstlisting}
872:\begin{quote}
877:\end{quote}
897:\begin{itemize}
908:\end{itemize}
913:\begin{lstlisting}[style=shellstyle]
929:\end{lstlisting}
938:\begin{itemize}
946:\path{leanprover/lean4:v4.30.0-rc2};
948:\path{leanprover/lean4:v4.30.0-rc2};
951:\end{itemize}
958:\begin{lstlisting}[style=shellstyle]
964:\end{lstlisting}
968:\subsection{The empirical \texorpdfstring{\texttt{lake build}}{lake build} test}
971:\begin{lstlisting}[style=shellstyle]
975:\end{lstlisting}
985:\begin{center}
986:\begin{tabular}{ll}
998:\end{tabular}
999:\end{center}
1026:\begin{itemize}
1035:\end{itemize}
1039:\begin{enumerate}
1060:\end{enumerate}
1064:\begin{description}
1111:\end{description}
1133:\begin{enumerate}
1142:\end{enumerate}
1150:\begin{itemize}
1160:\end{itemize}
1173:\section{The full \texorpdfstring{\texttt{lean-cache.yml}}{lean-cache.yml} workflow}
1179:\begin{lstlisting}[style=yamlstyle]
1235:\end{lstlisting}
1237:\section{The \texorpdfstring{\texttt{InfraMathlibCache.lean}}{InfraMathlibCache.lean} validation file}
1242:\begin{lstlisting}[style=leanstyle]
1267:\end{lstlisting}
1275:\begin{center}
1276:\begin{tabular}{lll}
1290:\end{tabular}
1291:\end{center}
1313:\url{https://github.com/leanprover-community/mathlib4}.
1318:\url{https://github.com/leanprover-community/mathlib4/wiki/Using-mathlib4-as-a-dependency}.
1324:\url{https://github.com/leanprover-community/mathlib4/wiki/Project-setup:-globally-shared-mathlib-installation}.
1329:\url{https://github.com/leanprover/lean-action}.
1333:repository. \url{https://github.com/leanprover/elan}.
1338:\url{https://github.com/actions/cache}.
1351:\url{https://lean-lang.org/doc/reference/latest/Build-Tools-and-Distribution/Managing-Toolchains-with-Elan/}.
1355:\url{https://reservoir.lean-lang.org/}.

exec
/usr/local/bin/zsh -lc "stat -f '%Sm %N' papers/latex/infra-mathlib-cache.tex papers/latex/infra-mathlib-cache.pdf" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
May  5 21:22:01 2026 papers/latex/infra-mathlib-cache.tex
May  5 21:22:07 2026 papers/latex/infra-mathlib-cache.pdf

exec
/usr/local/bin/zsh -lc 'command -v chktex || true' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
/Library/TeX/texbin/chktex

exec
/usr/local/bin/zsh -lc "perl -ne 'while(/\\\\label\\{(["'^}]+)'"\\}/g){"'$l{$1}=$.} while(/'"\\\\(?:Cref|cref|ref|eqref)\\{(["'^}]+)'"\\}/g){for "'$r (split /'"\\s*,\\s*/,"'$1){push @{$r{$r}},$.}} END{for $k (sort keys %r){print "UNDEF_REF $k at lines @{$r{$k}}'"\\n\" unless exists "'$l{$k}}}'"' papers/latex/infra-mathlib-cache.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
exec
/usr/local/bin/zsh -lc "perl -ne 'while(/\\\\bibitem\\{(["'^}]+)'"\\}/g){"'$b{$1}=$.} while(/'"\\\\cite\\{(["'^}]+)'"\\}/g){for "'$c (split /'"\\s*,\\s*/,"'$1){push @{$c{$c}},$.}} END{for $k (sort keys %c){print "UNDEF_CITE $k at lines @{$c{$k}}'"\\n\" unless exists "'$b{$k}} for $k (sort keys %b){print "UNUSED_BIB $k at line $b{$k}'"\\n\" unless exists "'$c{$k}}}'"' papers/latex/infra-mathlib-cache.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
 succeeded in 0ms:
codex
There are no undefined labels or citations by static comparison, and the PDF is newer than the `.tex` by six seconds, which is useful evidence that this exact source was built recently. I’m running `chktex` now for LaTeX-level formatting warnings and then I’ll inspect the high-risk long tables/diagrams/listings manually.
exec
/usr/local/bin/zsh -lc "rg -n '---|--|"'``|'"''|\\.\\.\\.|\\\\vspace|\\\\hspace|\\\\quad|\\\\qquad|\\\\\\\\\\s*"'$|~'"\\\\cite|Appendix~\\\\ref|[A-Za-z]~\\\\ref|[A-Za-z]~\\\\cite|\\\\texttt\\{["'^}]*_[''^}]*'"\\}|\\\\path\\{["'^}]*'"\\"'$|'"\\\\url\\{["'^}]*'"\\"'$'"' papers/latex/infra-mathlib-cache.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 2 in 0ms:
rg: unrecognized flag ---|--|``||\.\.\.|\\vspace|\\hspace|\\quad|\\qquad|\\\\\s*$|~\\cite|Appendix~\\ref|[A-Za-z]~\\ref|[A-Za-z]~\\cite|\\texttt\{[^}]*_[^}]*\}|\\path\{[^}]*\$|\\url\{[^}]*\$

exec
/usr/local/bin/zsh -lc 'chktex -q -n 8 -n 24 -n 36 papers/latex/infra-mathlib-cache.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 2 in 0ms:
Warning 2 in papers/latex/infra-mathlib-cache.tex line 153: Non-breaking space (`~') should have been used.
Volume III of the HoTT-Riemann programme \cite{vol3} produced six  
                                        ^
Warning 13 in papers/latex/infra-mathlib-cache.tex line 159: Intersentence spacing (`\@') should perhaps be used.
infrastructure failure is uniform across Volume III: each topic's  
                                                   ^
Warning 2 in papers/latex/infra-mathlib-cache.tex line 179: Non-breaking space (`~') should have been used.
\cite{vol4-knowledge-base} for the project-level briefing.  
^
Warning 26 in papers/latex/infra-mathlib-cache.tex line 213: You ought to remove spaces in front of punctuation.
trivial (\texttt{cache\_works : 2 + 2 = 4 := by rfl}), but the act  
                             ^
Warning 26 in papers/latex/infra-mathlib-cache.tex line 213: You ought to remove spaces in front of punctuation.
trivial (\texttt{cache\_works : 2 + 2 = 4 := by rfl}), but the act  
                                         ^
Warning 2 in papers/latex/infra-mathlib-cache.tex line 423: Non-breaking space (`~') should have been used.
The recommended pattern \cite{mathlib-wiki-shared} for sharing a  
                       ^
Warning 13 in papers/latex/infra-mathlib-cache.tex line 425: Intersentence spacing (`\@') should perhaps be used.
used in Volume III.  
                  ^
Warning 3 in papers/latex/infra-mathlib-cache.tex line 596: You should enclose the previous parenthesis with `{}'.
\{P.\mathsf{rev}\}_{P \in V}  
                ^^
Warning 2 in papers/latex/infra-mathlib-cache.tex line 635: Non-breaking space (`~') should have been used.
\cite{mathlib-wiki-deps} on cache miss to download oleans from  
^
Warning 2 in papers/latex/infra-mathlib-cache.tex line 762: Non-breaking space (`~') should have been used.
Volume III pattern \cite{vol3-verdicts} of nine incomplete verdicts  
                  ^
Warning 2 in papers/latex/infra-mathlib-cache.tex line 765: Non-breaking space (`~') should have been used.
of \cite{vol2-part2}.  
  ^
Warning 12 in papers/latex/infra-mathlib-cache.tex line 1303: Interword spacing (`\ ') should perhaps be used.
M.~Long. \emph{HoTT Riemann Hypothesis: Volume III --- Open  
        ^
Warning 12 in papers/latex/infra-mathlib-cache.tex line 1307: Interword spacing (`\ ') should perhaps be used.
M.~Long. \emph{Cubical HIIT Cauchy Reals: Volume II Part II}.  
        ^
Warning 12 in papers/latex/infra-mathlib-cache.tex line 1327: Interword spacing (`\ ') should perhaps be used.
leanprover. \emph{lean-action: GitHub action for standard CI in  
           ^
Warning 12 in papers/latex/infra-mathlib-cache.tex line 1332: Interword spacing (`\ ') should perhaps be used.
leanprover. \emph{elan: The Lean version manager}. GitHub  
           ^
Warning 12 in papers/latex/infra-mathlib-cache.tex line 1333: Interword spacing (`\ ') should perhaps be used.
repository. \url{https://github.com/leanprover/elan}.  
           ^
Warning 12 in papers/latex/infra-mathlib-cache.tex line 1336: Interword spacing (`\ ') should perhaps be used.
GitHub. \emph{actions/cache: Cache dependencies and build outputs  
       ^
Warning 12 in papers/latex/infra-mathlib-cache.tex line 1341: Interword spacing (`\ ') should perhaps be used.
N.~Rasekh. \emph{A Theory of Elementary Higher Toposes}.  
          ^
Warning 12 in papers/latex/infra-mathlib-cache.tex line 1345: Interword spacing (`\ ') should perhaps be used.
M.~Long. \emph{lean-verdicts.md: Authoritative Lean verdict  
        ^
Warning 12 in papers/latex/infra-mathlib-cache.tex line 1349: Interword spacing (`\ ') should perhaps be used.
leanprover. \emph{Managing Toolchains with Elan}. Lean Reference  
           ^
Warning 12 in papers/latex/infra-mathlib-cache.tex line 1354: Interword spacing (`\ ') should perhaps be used.
Lean Reservoir. \emph{Lean package registry}.  
               ^
Warning 12 in papers/latex/infra-mathlib-cache.tex line 1358: Interword spacing (`\ ') should perhaps be used.
The YonedaAI Collaboration. \emph{Volume IV Knowledge Base}.  
                           ^

exec
/usr/local/bin/zsh -lc "pdfinfo papers/latex/infra-mathlib-cache.pdf 2>/dev/null | sed -n '1,80p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
Title:           
Subject:         
Keywords:        
Author:          
Creator:         LaTeX with hyperref
Producer:        pdfTeX-1.40.29
CreationDate:    Tue May  5 21:22:06 2026 CST
ModDate:         Tue May  5 21:22:06 2026 CST
Custom Metadata: yes
Metadata Stream: no
Tagged:          no
UserProperties:  no
Suspects:        no
Form:            none
JavaScript:      no
Pages:           21
Encrypted:       no
Page size:       612 x 792 pts (letter)
Page rot:        0
File size:       491028 bytes
Optimized:       no
PDF version:     1.7

exec
/usr/local/bin/zsh -lc "rg -n -- '---|--|"'``|'"''''|\\.\\.\\.|\\\\vspace|\\\\hspace|\\\\qquad|\\\\\\\\\\s*"'$|~'"\\\\cite|Appendix~\\\\ref|[A-Za-z]~\\\\ref|[A-Za-z]~\\\\cite|\\\\texttt\\{["'^}]*_[''^}]*'"\\}|\\\\path\\{["'^}]*'"\\"'$|'"\\\\url\\{["'^}]*'"\\"'$'"' papers/latex/infra-mathlib-cache.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
1:\documentclass[12pt]{article}
2:
3:% Encoding and fonts (better text-layer extraction in PDF)
4:\usepackage[T1]{fontenc}
5:\usepackage{lmodern}
6:
7:% Core math
8:\usepackage{amsmath, amssymb, amsthm}
9:
10:% Diagrams
11:\usepackage{tikz-cd}
12:\usepackage{tikz}
13:
14:% References
15:\usepackage{hyperref}
16:\usepackage{cleveref}
17:
18:% Graphics
19:\usepackage{graphicx}
20:
21:% Code listings
22:\usepackage{listings}
23:\usepackage{xcolor}
24:\usepackage{upquote}     % straight quotes in listings
25:
26:% Tables
27:\usepackage{booktabs}    % \toprule / \midrule / \bottomrule
28:
29:% Page layout
30:\usepackage[margin=1in]{geometry}
31:
32:% GrokRxiv sidebar
33:\usepackage{everypage}
34:
35:% Theorem environments
36:\newtheorem{theorem}{Theorem}[section]
37:\newtheorem{proposition}[theorem]{Proposition}
38:\newtheorem{lemma}[theorem]{Lemma}
39:\newtheorem{corollary}[theorem]{Corollary}
40:\theoremstyle{definition}
41:\newtheorem{definition}[theorem]{Definition}
42:\theoremstyle{remark}
43:\newtheorem{remark}[theorem]{Remark}
44:
45:% Cleveref names for theorem-like environments
46:\crefname{definition}{Definition}{Definitions}
47:\Crefname{definition}{Definition}{Definitions}
48:\crefname{remark}{Remark}{Remarks}
49:\Crefname{remark}{Remark}{Remarks}
50:\crefname{corollary}{Corollary}{Corollaries}
51:\Crefname{corollary}{Corollary}{Corollaries}
52:\crefname{proposition}{Proposition}{Propositions}
53:\Crefname{proposition}{Proposition}{Propositions}
54:\crefname{lemma}{Lemma}{Lemmas}
55:\Crefname{lemma}{Lemma}{Lemmas}
56:
57:% Listings configuration
58:\lstdefinestyle{shellstyle}{
59:  basicstyle=\ttfamily\small,
60:  breaklines=true,
61:  frame=single,
62:  backgroundcolor=\color{black!3},
63:  showstringspaces=false,
64:  upquote=true,
65:  columns=fullflexible,
66:}
67:\lstdefinestyle{yamlstyle}{
68:  basicstyle=\ttfamily\footnotesize,
69:  breaklines=true,
70:  frame=single,
71:  backgroundcolor=\color{black!3},
72:  showstringspaces=false,
73:  upquote=true,
74:  columns=fullflexible,
75:}
76:\lstdefinestyle{leanstyle}{
77:  basicstyle=\ttfamily\small,
78:  breaklines=true,
79:  frame=single,
80:  backgroundcolor=\color{black!3},
81:  showstringspaces=false,
82:  keywordstyle=\bfseries,
83:  morekeywords={import,theorem,by,rfl,def,namespace,end,open,example,Mathlib},
84:  columns=fullflexible,
85:}
86:
87:% GrokRxiv sidebar
88:\definecolor{grokgray}{RGB}{110,110,110}
89:\AddEverypageHook{%
90:  \ifnum\value{page}=1
91:    \begin{tikzpicture}[remember picture, overlay]
92:      \node[
93:        rotate=90,
94:        anchor=south,
95:        font=\Large\sffamily\bfseries\color{grokgray},
96:        inner sep=0pt
97:      ] at ([xshift=38pt, yshift=0.52\paperheight]current page.south west)
98:      {GrokRxiv:2026.05.infra-mathlib-cache\quad
99:       [\,cs.LO\,]\quad
100:       05 May 2026};
101:    \end{tikzpicture}
102:  \fi
103:}
104:
105:\title{Cross-Cutting Infrastructure I:\\
106:A Pre-Warmed Mathlib Build Cache for Volume IV of the HoTT-Riemann Programme}
107:
108:\author{Matthew Long \\
109:\textit{The YonedaAI Collaboration} \\
110:\textit{YonedaAI Research Collective} \\
111:Chicago, IL \\
112:\texttt{research@yonedaai.com} $\cdot$ \url{https://yonedaai.com}}
113:
114:\date{5 May 2026}
115:
116:\begin{document}
117:\maketitle
118:
119:\begin{abstract}
120:Volume III of the HoTT-Riemann programme produced 29 \emph{incomplete}
121:Lean verdicts, of which approximately one quarter were caused not by
122:mathematical incompleteness but by an infrastructure failure: every
123:Lean topic ran \texttt{lake build} from scratch, every \texttt{lake
124:build} demanded a fresh clone of \texttt{leanprover-community/mathlib4}
125:on its \texttt{master} branch, and the build window was insufficient
126:for an end-to-end Mathlib compilation. This paper documents the
127:\emph{Pre-Warmed Mathlib Build Cache} that anchors Volume IV's
128:engineering infrastructure. We present the cache transfer protocol
129:that physically inherits a 530\,MB Mathlib source snapshot from
130:Volume III's working tree; the toolchain pinning that resolves the
131:Lean \texttt{v4.13.0} versus Mathlib \texttt{v4.30.0-rc2} mismatch
132:(the single largest cause of Volume III's broken builds); the
133:GitHub Actions workflow that uses \texttt{actions/cache@v4} keyed on
134:\texttt{lake-manifest.json} together with the official
135:\texttt{leanprover/lean-action} to produce reproducible CI builds;
136:and a small Lean theorem in \texttt{lean/InfraMathlibCache.lean}
137:that empirically validates the cache. We report the empirical
138:outcome: after running \texttt{lake update} and
139:\texttt{lake exe cache get} on the inherited tree, the file
140:\texttt{lean/.lake/packages/mathlib/.lake/build/lib} is populated
141:with 8020 \texttt{.olean} files (Mathlib precompiled binaries),
142:and \texttt{lake build InfraMathlibCache} compiles cleanly in
143:roughly five seconds, returning exit code 0 and producing
144:\texttt{InfraMathlibCache.olean}. The infrastructure described
145:here is therefore not merely specified but verified end-to-end.
146:\end{abstract}
147:
148:\tableofcontents
149:
150:\section{Introduction}
151:\label{sec:intro}
152:
153:Volume III of the HoTT-Riemann programme \cite{vol3} produced six
154:research papers and an authoritative verdict matrix
155:\texttt{reviews/lean-verdicts.md}: 3 valid theorems, 0 invalid
156:theorems, 29 incomplete theorems. Of the 29 incompletes, roughly
157:75\% are mathematical scaffolds with deliberate \texttt{sorry}, and
158:roughly 25\% are infrastructure failures. The structure of the
159:infrastructure failure is uniform across Volume III: each topic's
160:\texttt{lakefile.lean} required \texttt{mathlib} from
161:\texttt{leanprover-community/mathlib4} on the \texttt{master}
162:branch; each \texttt{lake build} attempted a fresh clone; in the
163:sandboxed build environment the clone either failed (no network) or
164:exceeded the timeout budget; consequently the four Lean shadows
165:(OQ1's \texttt{Zeta2k}, OQ3's \texttt{Comparison}, OQ4's
166:\texttt{DirectedSegal}, OQ5's \texttt{Adele}, \texttt{Condensed},
167:\texttt{Gate6}, \texttt{Padic}) returned verdicts of
168:\emph{incomplete} from \emph{codex}\footnote{Throughout this paper
169:``codex'' refers to OpenAI's \texttt{codex} command-line tool used
170:as the Volume III formal-verdict reviewer; its review notes are
171:preserved verbatim in
172:\texttt{reviews/lean-verdicts.md}.}, the
173:formal-verdict reviewer used in Volume III, for purely engineering
174:reasons.
175:
176:This is the first of three cross-cutting infrastructure papers for
177:Volume IV (\texttt{infra-mathlib-cache},
178:\texttt{infra-cauchy-reals}, \texttt{infra-comparison-lemmas}); see
179:\cite{vol4-knowledge-base} for the project-level briefing.
180:Volume IV's stated mission is to attack the open problems of Volume
181:III rather than to formulate them; that goal cannot be reached unless
182:the build environment becomes deterministic, fast, and reproducible.
183:The present paper specifies and validates the engineering layer.
184:
185:\subsection{Contributions}
186:\label{sec:contrib}
187:
188:The contributions of this paper are:
189:\begin{enumerate}
190:\item A \emph{cache transfer protocol}
191:(\Cref{sec:transfer}) that physically copies the
192:\texttt{lean/.lake/packages/mathlib/} directory of Volume III into
193:Volume IV's working tree at Phase 1 setup, eliminating the network
194:clone step altogether for local builds.
195:
196:\item A \emph{toolchain re-pinning argument}
197:(\Cref{sec:toolchain-postmortem}) that explains the
198:\texttt{v4.13.0}/\texttt{v4.30.0-rc2} mismatch identified by codex
199:in the Volume III verdicts, why it makes Mathlib master uncloneable
200:without coordinated re-pinning, and the fix.
201:
202:\item A \emph{CI workflow}
203:(\Cref{sec:ci-workflow}) at
204:\path{.github/workflows/lean-cache.yml} keyed on
205:\path{lean/lake-manifest.json}, using the official
206:\texttt{leanprover/lean-action} v1 to handle elan installation and
207:optional invocation of \texttt{lake exe cache get}, and falling
208:back to \texttt{actions/cache@v4} for olean reuse across runs.
209:
210:\item A \emph{Lean validation file}
211:\texttt{lean/InfraMathlibCache.lean} containing a small theorem
212:that imports a Mathlib lemma; the statement is mathematically
213:trivial (\texttt{cache\_works : 2 + 2 = 4 := by rfl}), but the act
214:of compiling it through Mathlib's import surface is the cache's
215:empirical existence proof.
216:
217:\item An auxiliary \emph{Haskell utility layer}
218:(\Cref{sec:haskell}) providing a pretty-printer for resolved Lake
219:package graphs; this layer is required by the Volume IV pipeline
220:and is not part of the main infrastructure contribution.
221:
222:\item A \emph{postmortem} (\Cref{sec:postmortem}) of the Volume III
223:infrastructure failure, decomposing it into three independent
224:proximate causes (per-topic clone repetition, \texttt{master}-branch
225:drift, toolchain string mismatch) and showing that breaking the
226:first by sharing the cache, the second by pinning the manifest,
227:and the third by re-pinning the toolchain together suffice.
228:\end{enumerate}
229:
230:\subsection{What ``pre-warmed'' means in this paper}
231:\label{sec:warm-meanings}
232:
233:The phrase \emph{pre-warmed} is overloaded in the Lean community.
234:We distinguish three senses:
235:
236:\begin{description}
237:\item[Source-warm.] The Mathlib source tree (the \texttt{Mathlib/}
238:directory of \texttt{leanprover-community/mathlib4}) is present
239:on disk. No network clone is needed.
240:
241:\item[Olean-warm.] The Mathlib precompiled \texttt{.olean} files
242:are present in
243:\path{.lake/packages/mathlib/.lake/build/lib/}. Importing any
244:Mathlib module compiles instantly because the cached olean is
245:loaded directly.
246:
247:\item[CI-warm.] The CI runner has restored the olean cache via
248:\texttt{actions/cache@v4} and a successful build can be
249:reproduced without invoking \texttt{lake exe cache get}.
250:\end{description}
251:
252:The cache transferred at Phase 1 of Volume IV is \emph{source-warm}
253:at transfer time: the 530\,MB on disk is dominated by \texttt{.git}
254:history and \texttt{Mathlib/} source files, with the
255:\texttt{.lake/build/lib/} directory empty. \Cref{sec:results}
256:reports the empirical transition source-warm $\to$ olean-warm via
257:\texttt{lake exe cache get} and the subsequent CI-warm closure via
258:\texttt{actions/cache@v4}.
259:
260:\subsection{Outline}
261:
262:\Cref{sec:framework} fixes notation, package-graph definitions, and
263:the formal model of a Lake project we will reason about.
264:\Cref{sec:postmortem} dissects the Volume III failure mode.
265:\Cref{sec:toolchain-postmortem} states and proves the toolchain
266:compatibility theorem. \Cref{sec:transfer} presents the cache
267:transfer protocol and proves its idempotence. \Cref{sec:ci-workflow}
268:specifies the GitHub Actions workflow. \Cref{sec:downstream}
269:catalogues which Volume IV topics depend on this infrastructure.
270:\Cref{sec:haskell} describes the Haskell support code.
271:\Cref{sec:results} summarises the results, including the empirical
272:test of the inherited cache. \Cref{sec:discussion} addresses
273:limitations.
274:
275:\section{Mathematical Framework}
276:\label{sec:framework}
277:
278:This section fixes a minimal formal vocabulary for Lake projects.
279:The formalism is intentionally light: in the engineering literature
280:the equivalent notions are called \emph{dependency graph} and
281:\emph{lockfile}. We adopt explicit notation here because subsequent
282:sections state and prove three theorems
283:(\Cref{thm:toolchain-coherence}, \Cref{thm:seal-stability},
284:\Cref{thm:ci-warm}) over this vocabulary, and because Volume IV's
285:``from formulation to formal proof'' framing rewards making the
286:infrastructure-side definitions as precise as the mathematics-side
287:definitions.
288:
289:Throughout, $\mathbb{N}$ denotes the natural numbers,
290:$\mathsf{String}$ a fixed countable set of finite ASCII strings,
291:and $\mathsf{Hash}$ a fixed countable set of SHA-1 commit hashes
292:(40-character hexadecimal strings).
293:
294:\begin{definition}[Lake package]
295:\label{def:package}
296:A \emph{Lake package} is a tuple
297:$P = (\mathsf{name}, \mathsf{url}, \mathsf{rev},
298:\mathsf{toolchain})$
299:with $\mathsf{name} \in \mathsf{String}$,
300:$\mathsf{url} \in \mathsf{String}$ (a Git URL),
301:$\mathsf{rev} \in \mathsf{Hash}$ (a 40-character commit hash), and
302:$\mathsf{toolchain} \in \mathsf{String}$ (a Lean release identifier
303:such as \path{leanprover/lean4:v4.30.0-rc2}).
304:\end{definition}
305:
306:\begin{definition}[Package graph]
307:\label{def:package-graph}
308:A \emph{package graph} is a directed acyclic graph $G = (V, E)$
309:where $V \subset \mathsf{Package}$ is a finite set of Lake packages
310:and $(P_1, P_2) \in E$ encodes that $P_1$ \texttt{require}s $P_2$.
311:The \emph{root} of $G$ is the unique package $P_0 \in V$ with no
312:incoming edges.
313:\end{definition}
314:
315:\begin{definition}[Manifest]
316:\label{def:manifest}
317:The \emph{Lake manifest} of a package graph $G$ is the function
318:$\mathsf{manifest}(G) : V \to \mathsf{Hash}$ sending each package
319:$P \in V$ to its $\mathsf{rev}$ field. We write
320:$\mathsf{manifest}(G) = \mathsf{manifest}(G')$ iff the underlying
321:package sets are equal as elements of $\mathsf{String}$ and the
322:hashes agree pointwise.
323:\end{definition}
324:
325:\Cref{def:manifest} captures exactly the information stored in
326:\texttt{lake-manifest.json}: name and revision per package. The
327:file does not store toolchain pins; those live in
328:\texttt{lean-toolchain} alongside each package and are imposed by
329:\texttt{elan}.
330:
331:\begin{definition}[Toolchain compatibility]
332:\label{def:toolchain-compat}
333:Two packages $P_1, P_2 \in V$ are \emph{toolchain-compatible} if
334:$P_1.\mathsf{toolchain} = P_2.\mathsf{toolchain}$ as strings. A
335:package graph $G$ is \emph{globally toolchain-coherent} if all
336:$P \in V$ are pairwise toolchain-compatible.
337:\end{definition}
338:
339:\begin{remark}
340:\Cref{def:toolchain-compat} is strict: Lean's elan does not
341:admit string-level approximation. The strings \texttt{v4.13.0} and
342:\texttt{v4.30.0-rc2} denote two distinct Lean compilers, separated
343:by roughly seventeen minor releases, with incompatible kernels and
344:ABIs. Their string difference is precisely the source of the
345:incompatibility.
346:\end{remark}
347:
348:\begin{definition}[Olean cache]
349:\label{def:olean-cache}
350:For a package $P$ with source files
351:$F_P = \{f_1, \ldots, f_n\}$, the \emph{olean cache} of $P$ is a
352:partial function
353:$\mathsf{cache}_P : F_P \rightharpoonup \mathsf{Bytes}$
354:mapping each \texttt{.lean} source path to its compiled
355:\texttt{.olean} byte string under the toolchain
356:$P.\mathsf{toolchain}$. We say the cache is \emph{complete} if
357:$\mathsf{cache}_P$ is total.
358:\end{definition}
359:
360:\begin{definition}[Warm states]
361:\label{def:warm-states}
362:Let $G$ be a package graph with root $P_0$. We say $G$ is:
363:\begin{itemize}
364:\item \emph{source-warm} iff for every non-root $P \in V$, the
365:source tree of $P$ is materialised on disk under
366:\texttt{.lake/packages/}$P.\mathsf{name}$.
367:\item \emph{olean-warm at $P$} iff $\mathsf{cache}_P$ is complete.
368:\item \emph{globally olean-warm} iff $\mathsf{cache}_P$ is
369:complete for all $P \in V$.
370:\end{itemize}
371:\end{definition}
372:
373:\begin{definition}[Cache transfer]
374:\label{def:cache-transfer}
375:A \emph{cache transfer} from project $A$ to project $B$ at depth
376:$P$ is the operation
377:\[
378:\mathsf{copy}\bigl(
379:\,\texttt{A/.lake/packages/}P.\mathsf{name},\
380:  \texttt{B/.lake/packages/}P.\mathsf{name}
381:\,\bigr)
382:\]
383:performed at the filesystem level, with all
384:\texttt{.lean}, \texttt{.olean}, \texttt{.git}, and metadata
385:files preserved bit-for-bit.
386:\end{definition}
387:
388:\section{Volume III Postmortem}
389:\label{sec:postmortem}
390:
391:This section reconstructs why Volume III produced infrastructure
392:failures and assigns proximate causes to each.
393:
394:\subsection{The verdict matrix}
395:
396:The Volume III review file
397:\texttt{reviews/lean-verdicts.md} reports per-topic Lean verdicts.
398:For the topics that failed, the codex narrative is consistent:
399:
400:\begin{quote}
401:\textit{lake build blocked on Mathlib master clone in the build
402:window; statements are well-formed but proof terms are missing
403:because the dependency was never compiled.}
404:\end{quote}
405:
406:The four affected topic shadows were OQ1
407:(\texttt{lean/oq1-coalgebraic-zeta-2k/Zeta2k.lean}, 9 incompletes),
408:OQ3 (\texttt{Comparison.lean}, 5 incompletes), OQ4
409:(\texttt{DirectedSegal.lean}, 3 valid + a handful of incompletes),
410:OQ5 (\texttt{Adele}, \texttt{Condensed}, \texttt{Gate6},
411:\texttt{Padic}, totaling 4 incompletes), and OQ6
412:(\texttt{RH\_Lan\_GL1} two-line repair waiting on builds).
413:
414:\subsection{Three-pronged proximate cause}
415:
416:We identify three independent causes that together produced the
417:verdict:
418:
419:\paragraph{Cause 1: per-topic clone repetition.} Each of the six
420:Volume III topics had its own \texttt{lakefile.lean} and its own
421:\texttt{.lake/packages}. There was no shared cache;
422:each \texttt{lake build} cloned Mathlib~\cite{mathlib4} afresh.
423:The recommended pattern \cite{mathlib-wiki-shared} for sharing a
424:single Mathlib install across multiple downstream projects was not
425:used in Volume III.
426:
427:\paragraph{Cause 2: \texttt{master} branch dependency.} The Volume
428:III \texttt{lakefile.lean} files specified
429:\verb|require mathlib from git "..." @ "master"|.
430:\texttt{master} of \texttt{leanprover-community/mathlib4} drifts
431:multiple times per day. By the time any topic's \texttt{lake build}
432:ran, the resolved revision was no longer the one that was last
433:known to compile against the pinned Lean toolchain.
434:
435:\paragraph{Cause 3: toolchain string mismatch.} Volume III's
436:\texttt{lean-toolchain} pinned
437:\path{leanprover/lean4:v4.13.0}; Mathlib master at the time
438:required \path{leanprover/lean4:v4.30.0-rc2} (a release candidate
439:roughly 17 minor versions newer). Even if the clone had succeeded,
440:the build would have aborted at the elan layer.
441:
442:\subsection{Combined effect}
443:
444:The three causes are independent but multiplicative. Cause 1 means
445:the Mathlib clone is in the critical path of every topic build;
446:Cause 2 means the clone is non-deterministic; Cause 3 means even a
447:deterministic clone would not have built. The dominant single
448:fix is to break Cause 1 by sharing the cache, then break Cause 2 by
449:pinning the manifest, then break Cause 3 by re-pinning the
450:toolchain.
451:
452:\section{Toolchain Compatibility}
453:\label{sec:toolchain-postmortem}
454:
455:The single most important engineering lesson of Volume III is the
456:toolchain compatibility theorem.
457:
458:\begin{theorem}[Toolchain coherence is necessary]
459:\label{thm:toolchain-coherence}
460:Let $G$ be a package graph with root $P_0$ and let $P \in V$ be a
461:non-root with $P_0.\mathsf{toolchain} \neq P.\mathsf{toolchain}$.
462:Then no \texttt{lake build} invocation on $P_0$ can produce a
463:non-empty olean cache for $P$ under the elan version manager.
464:\end{theorem}
465:
466:\begin{proof}
467:The elan version manager reads the \texttt{lean-toolchain} file at
468:the package root before invoking the Lean compiler; it does not
469:permit a single \texttt{lake build} process to span two distinct
470:Lean toolchains. When elan detects that a dependency package $P$
471:declares \texttt{lean-toolchain} \path{leanprover/lean4:v4.30.0-rc2}
472:and the consumer $P_0$ declares
473:\path{leanprover/lean4:v4.13.0}, elan aborts compilation with a
474:toolchain-conflict error before any \texttt{.olean} byte is
475:emitted. Therefore $\mathsf{cache}_P = \emptyset$.
476:\end{proof}
477:
478:\begin{corollary}[Volume III could not build]
479:\label{cor:vol3-cannot-build}
480:Volume III's \texttt{lean-toolchain} pinned
481:\path{leanprover/lean4:v4.13.0}; the Mathlib master commit
482:resolved by Volume III's \texttt{lakefile.lean} pinned
483:\path{leanprover/lean4:v4.30.0-rc2}. By
484:\Cref{thm:toolchain-coherence}, no Volume III \texttt{lake build}
485:could have produced a non-empty Mathlib olean cache, regardless of
486:network conditions.
487:\end{corollary}
488:
489:\begin{remark}
490:\Cref{cor:vol3-cannot-build} is the formal reason the Volume III
491:verdicts read \emph{incomplete} rather than \emph{invalid}. The
492:mathematical content was sound; the elan layer never compiled it.
493:\end{remark}
494:
495:\subsection{The Volume IV fix}
496:
497:Volume IV's root \texttt{lean-toolchain} now reads
498:\path{leanprover/lean4:v4.30.0-rc2}. The inherited Mathlib
499:snapshot's own \texttt{lean-toolchain} also reads
500:\path{leanprover/lean4:v4.30.0-rc2}. By
501:\Cref{def:toolchain-compat} the package graph is globally
502:toolchain-coherent.
503:
504:\begin{theorem}[Volume IV is toolchain-coherent]
505:\label{thm:vol4-coherent}
506:The Volume IV package graph $G_{IV}$ at compilation time is
507:globally toolchain-coherent in the sense of
508:\Cref{def:toolchain-compat}.
509:\end{theorem}
510:
511:\begin{proof}
512:The root package
513:\texttt{hott-riemann-hypothesis-vol4} pins
514:\path{leanprover/lean4:v4.30.0-rc2} in
515:\texttt{lean/lean-toolchain}. The
516:\texttt{lean/.lake/packages/mathlib/lean-toolchain} file in the
517:inherited snapshot also reads
518:\path{leanprover/lean4:v4.30.0-rc2}. The transitive dependencies
519:of Mathlib (\texttt{batteries}, \texttt{aesop}, \texttt{Qq},
520:\texttt{Cli}, \texttt{importGraph}, \texttt{LeanSearchClient},
521:\texttt{plausible}, \texttt{proofwidgets}) are pinned in the
522:Mathlib \texttt{lake-manifest.json} to revisions whose
523:\texttt{lean-toolchain} also reads
524:\path{leanprover/lean4:v4.30.0-rc2} (with the proofwidgets pin
525:at \texttt{v0.0.98} which targets that toolchain). Therefore all
526:elements of $V_{IV}$ share a common toolchain string.
527:\end{proof}
528:
529:\section{Cache Transfer Protocol}
530:\label{sec:transfer}
531:
532:\subsection{The transfer operation}
533:
534:The cache transfer at Phase 1 of Volume IV took the following form:
535:
536:\begin{lstlisting}[style=shellstyle]
537:# Source: Volume III working tree
538:SRC=/path/to/hott-riemann-hypothesis/lean/.lake/packages/mathlib
539:
540:# Destination: Volume IV
541:DST=/path/to/hott-riemann-hypothesis-vol4/lean/.lake/packages/mathlib
542:
543:mkdir -p "$(dirname "$DST")"
544:cp -R "$SRC" "$DST"
545:\end{lstlisting}
546:
547:\begin{remark}[Transfer correctness and idempotence]
548:\label{rem:transfer-correctness}
549:By the semantics of \texttt{cp -R} on a POSIX filesystem, after
550:$T$ the disk state of $B/.lake/packages/P.\mathsf{name}$ is
551:bit-identical to that of $A/.lake/packages/P.\mathsf{name}$ (when
552:$B$'s destination does not previously exist), and re-running $T$
553:overwrites the same path with the same byte content, yielding an
554:identical disk state. We rely on these facts implicitly in
555:\Cref{thm:seal-stability}.
556:\end{remark}
557:
558:\subsection{What was transferred}
559:
560:At compilation of this paper, the inherited tree
561:\texttt{lean/.lake/packages/mathlib/} occupies 530\,MB and
562:contains:
563:
564:\begin{itemize}
565:\item the full Mathlib source under \texttt{Mathlib/};
566:\item Mathlib's own \texttt{lake-manifest.json} pinning
567:\texttt{plausible}, \texttt{LeanSearchClient},
568:\texttt{importGraph}, \texttt{proofwidgets}, \texttt{aesop},
569:\texttt{Qq}, \texttt{batteries}, \texttt{Cli}, and others by
570:revision;
571:\item Mathlib's \texttt{lean-toolchain} reading
572:\path{leanprover/lean4:v4.30.0-rc2};
573:\item the \texttt{Counterexamples/} and \texttt{Archive/}
574:subdirectories;
575:\item a \texttt{.git} directory enabling commit-level
576:identification (the snapshot when transferred was at commit
577:\path{50fb945baba7aafe7aa9bd733149db5b9398c178}, whose subject
578:was \textit{chore(LinearAlgebra/Projection): rename
579:\path{Submodule.linearProjOfIsCompl} to
580:\path{Submodule.projectionOnto}});
581:\item an empty \texttt{.lake/build/lib/} directory --- the snapshot
582:is source-warm but not yet olean-warm in the sense of
583:\Cref{def:warm-states}.
584:\end{itemize}
585:
586:\subsection{The reproducibility seal}
587:
588:\begin{definition}[Reproducibility seal]
589:\label{def:reprod-seal}
590:The \emph{reproducibility seal} of a Lake project at a given
591:commit is the triple
592:\[
593:\mathsf{seal}(P_0) = \bigl(
594:P_0.\mathsf{toolchain},\
595:\mathsf{manifest}(G(P_0)),\
596:\{P.\mathsf{rev}\}_{P \in V}
597:\bigr)
598:\]
599:where $G(P_0)$ is the transitively resolved package graph rooted
600:at $P_0$.
601:\end{definition}
602:
603:\begin{theorem}[Seal stability under transfer]
604:\label{thm:seal-stability}
605:The reproducibility seal is invariant under the cache transfer
606:operation of \Cref{def:cache-transfer}.
607:\end{theorem}
608:
609:\begin{proof}
610:By \Cref{rem:transfer-correctness} the transfer operation
611:preserves the byte content of every file under
612:\texttt{.lake/packages/P.name}, including
613:\texttt{lean-toolchain} and \texttt{lake-manifest.json}. Each
614:component of $\mathsf{seal}(P_0)$ is a deterministic function of
615:those byte contents.
616:\end{proof}
617:
618:\section{The CI Workflow}
619:\label{sec:ci-workflow}
620:
621:This section describes the GitHub Actions workflow that converts
622:the source-warm cache into a CI-warm cache reliably across
623:\texttt{push} and \texttt{pull\_request} events.
624:
625:\subsection{Design constraints}
626:
627:The workflow must:
628:\begin{enumerate}
629:\item run on a clean GitHub-hosted Ubuntu runner;
630:\item install elan and the pinned Lean toolchain;
631:\item restore the Mathlib olean cache from previous successful
632:runs (cache-warm) when the manifest is unchanged, using
633:\texttt{actions/cache@v4}~\cite{actions-cache};
634:\item invoke \texttt{lake exe cache get}
635:\cite{mathlib-wiki-deps} on cache miss to download oleans from
636:Mathlib's official cache server;
637:\item compile \texttt{Vol4.lean} and
638:\texttt{InfraMathlibCache.lean} as a smoke test.
639:\end{enumerate}
640:
641:\subsection{Specification}
642:
643:The workflow lives at \texttt{.github/workflows/lean-cache.yml}.
644:We reproduce its core below.
645:
646:\begin{lstlisting}[style=yamlstyle]
647:name: Lean Cache (Volume IV)
648:
649:on:
650:  push:
651:    branches: [main]
652:    paths:
653:      - 'lean/**'
654:      - '.github/workflows/lean-cache.yml'
655:  pull_request:
656:    paths:
657:      - 'lean/**'
658:  workflow_dispatch:
659:
660:jobs:
661:  build:
662:    name: lake build (with mathlib cache)
663:    runs-on: ubuntu-latest
664:    timeout-minutes: 60
665:    defaults:
666:      run:
667:        working-directory: ./lean
668:
669:    steps:
670:      - name: Checkout
671:        uses: actions/checkout@v4
672:
673:      - name: Restore .lake/packages cache
674:        id: cache-mathlib
675:        uses: actions/cache@v4
676:        with:
677:          path: lean/.lake/packages
678:          key: mathlib-${{ hashFiles('lean/lake-manifest.json',
679:                                     'lean/lean-toolchain') }}
680:          restore-keys: |
681:            mathlib-
682:
683:      - name: Build Lean project
684:        uses: leanprover/lean-action@v1
685:        with:
686:          lake-package-directory: lean
687:          use-mathlib-cache: true
688:          auto-config: true
689:          build: true
690:          test: false
691:\end{lstlisting}
692:
693:\subsection{Why this works}
694:
695:\begin{theorem}[CI-warm closure]
696:\label{thm:ci-warm}
697:Suppose a Volume IV CI run succeeds with the workflow above. Then
698:on the next CI run, conditional on no change to
699:\texttt{lean/lake-manifest.json} or \texttt{lean/lean-toolchain},
700:\texttt{actions/cache@v4} restores the previous run's
701:\texttt{lean/.lake/packages} into the runner. Therefore no
702:\texttt{lake exe cache get} download is needed, and \texttt{lake
703:build} reduces to compiling only the Volume IV-local Lean files.
704:\end{theorem}
705:
706:\begin{proof}
707:The cache key has the symbolic form
708:\begin{lstlisting}[style=yamlstyle]
709:mathlib-${{ hashFiles('lean/lake-manifest.json', 'lean/lean-toolchain') }}
710:\end{lstlisting}
711:\noindent It is a SHA-256 hash of the manifest and toolchain file
712:contents; identity of these contents implies identity of the key.
713:The \texttt{actions/cache@v4} action restores the saved
714:\texttt{lean/.lake/packages} directory verbatim on key match.
715:After restore, every transitive dependency declared in the
716:manifest is materialised at its pinned revision with its previous
717:\texttt{.olean} files intact. Volume IV-local Lean files (such as
718:\texttt{lean/InfraMathlibCache.lean}) are not part of the cached
719:path and are re-compiled fresh; this is intentional, as their
720:content changes per commit.
721:\end{proof}
722:
723:\begin{remark}[Restore-keys fallback]
724:The \texttt{restore-keys: mathlib-} line provides a soft fallback:
725:on a cache miss for the exact key, the most recent cache whose key
726:starts with \texttt{mathlib-} is restored. This is useful when only
727:a few oleans need recompilation; it gracefully degrades from
728:``cache hit'' to ``partial cache restore plus
729:\texttt{lake exe cache get} top-up''.
730:\end{remark}
731:
732:\subsection{The lean-action stub}
733:
734:We use \texttt{leanprover/lean-action@v1}~\cite{lean-action} rather
735:than hand-rolling elan~\cite{elan,lean4-doc} and lake invocations.
736:The action:
737:\begin{itemize}
738:\item reads \texttt{lean-toolchain} and installs the
739:corresponding elan toolchain;
740:\item detects that the project depends on Mathlib (by inspecting
741:\texttt{lake-manifest.json}) and runs
742:\texttt{lake exe cache get} when \texttt{use-mathlib-cache:
743:true}, which is our setting;
744:\item invokes \texttt{lake build} on the default target;
745:\item respects \texttt{auto-config: true} so additional
746:configuration is unnecessary.
747:\end{itemize}
748:
749:\section{Downstream Use}
750:\label{sec:downstream}
751:
752:This section identifies the Volume IV topics that depend on the
753:infrastructure of this paper.
754:
755:\subsection{Direct dependants}
756:
757:\begin{description}
758:\item[OQ1 --- Cubical \texorpdfstring{$\zeta$}{zeta}.] The Volume
759:IV topic \texttt{oq1-cubical-zeta} requires Lean import of
760:\texttt{Mathlib.Combinatorics.Bernoulli} (or its successor) for
761:the Bernoulli table portability check; without the cache, the
762:Volume III pattern \cite{vol3-verdicts} of nine incomplete verdicts
763:repeats verbatim. The streaming-coalgebra construction itself
764:builds on the unmerged \texttt{Cubical.HITs.CauchyReals} module
765:of \cite{vol2-part2}.
766:
767:\item[OQ3 --- directed univalence.] The Volume IV topic
768:\texttt{oq3-directed-univalence} produces an rzk formalisation as
769:its primary deliverable, but the Lean shadow imports
770:\path{Mathlib.CategoryTheory.Category.Basic} for the finite
771:Segal types base case and would otherwise fail to compile.
772:
773:\item[OQ5 --- Langlands topos.] The Volume IV topic
774:\texttt{oq5-langlands-topos} requires
775:\path{Mathlib.NumberTheory.Padics.PadicNumbers} for $Q_p$ and
776:\path{Mathlib.NumberTheory.LSeries.RiemannZeta} for the OQ6
777:two-line repair (both lemmas were identified in the Volume III
778:codex review). The (\(\infty\),1)-elementarity question for the
779:candidate condensed topos~\cite{rasekh-elem-topos} is independent
780:of this paper but its Lean shadow imports the same Mathlib
781:fragment.
782:
783:\item[infra-cauchy-reals.] Although the
784:\texttt{infra-cauchy-reals} deliverable is in Cubical Agda rather
785:than Lean, the comparison between the agda/cubical
786:\path{Cubical.HITs.CauchyReals} module and Mathlib's
787:\path{Mathlib.Topology.Instances.Real} relies on importing the
788:latter to state and check the comparison lemma.
789:
790:\item[infra-comparison-lemmas.] Volume IV's
791:\texttt{infra-comparison-lemmas} library is a Lean library by
792:construction. Its \texttt{lakefile.lean} requires Mathlib for
793:\texttt{Mathlib.ModelTheory.Basic} and the
794:\texttt{Mathlib.Analysis} hierarchy used by the Theorem A
795:witnesses.
796:\end{description}
797:
798:\subsection{Dependency graph}
799:
800:We summarise the dependency structure pictorially: the present paper
801:sits at the top, three downstream consumers are immediate
802:dependants, and all three contribute to the Volume IV verdict
803:matrix.
804:\begin{center}
805:\begin{tikzcd}[column sep=large, row sep=large]
806:& \textbf{infra-mathlib-cache} \arrow[d] \arrow[dl] \arrow[dr] \\
807:\text{OQ1, OQ3, OQ5} \arrow[dr] & \text{infra-cauchy-reals} \arrow[d] & \text{infra-comparison-lemmas} \arrow[dl] \\
808:& \text{Verdict Matrix} & \\
809:\end{tikzcd}
810:\end{center}
811:The bottom node, \emph{Verdict Matrix}, refers to the Volume IV
812:target of 12--16 valid / 0--2 invalid / 15 incomplete machine-checked
813:results, the headline metric for Volume IV's success.
814:
815:\subsection{Volume IV without this infrastructure}
816:
817:If \texttt{infra-mathlib-cache} were removed from Volume IV, every
818:downstream Lean topic would either:
819:\begin{itemize}
820:\item fall back to its own Mathlib clone (re-introducing the
821:Volume III failure mode), or
822:\item declare \texttt{require mathlib} as an empty stub, which
823:breaks the imports needed by the verifying theorems.
824:\end{itemize}
825:The Volume IV target verdict matrix of \emph{12--16 valid / 0--2
826:invalid / 15 incomplete} is unattainable in either fallback. We
827:therefore consider this paper a \emph{prerequisite} rather than a
828:\emph{contribution} in the same league as the OQ1/OQ3/OQ5 research
829:papers --- but a prerequisite without which those research papers
830:cannot land.
831:
832:\section{Empirical Validation}
833:\label{sec:empirical}
834:
835:\subsection{The validation file}
836:
837:The validation file \texttt{lean/InfraMathlibCache.lean} contains
838:a single theorem and a single example illustrating Mathlib import
839:success. We present it in full:
840:
841:\begin{lstlisting}[style=leanstyle]
842:import Mathlib.Data.Nat.Basic
843:import Mathlib.Tactic.NormNum
844:
845:namespace InfraMathlibCache
846:
847:/-- The Mathlib cache works iff this theorem compiles. -/
848:theorem cache_works : 2 + 2 = 4 := by rfl
849:
850:/-- A more interesting check: a Mathlib lemma is in scope. -/
851:example : (10 : Nat) - 7 = 3 := by norm_num
852:
853:end InfraMathlibCache
854:\end{lstlisting}
855:
856:\begin{remark}[Why such a small theorem?]
857:The mathematical content of \texttt{cache\_works} is trivial. Its
858:infrastructure content is not: compiling it requires a successful
859:\texttt{import Mathlib.Data.Nat.Basic} and a successful invocation
860:of the \texttt{norm\_num} tactic, each of which depends on the
861:cache state, the elan-installed compiler, the toolchain pin, the
862:\texttt{lakefile.lean}, and the source file itself. A clean
863:compile of all three declarations therefore provides strong
864:empirical evidence that the cache is correctly populated and
865:configured for the project's pinned toolchain.
866:\end{remark}
867:
868:\subsection{The empirical contract}
869:
870:The contract between this paper and the Volume IV pipeline is:
871:
872:\begin{quote}
873:If \texttt{cd lean \&\& lake build InfraMathlibCache} succeeds on a
874:fresh checkout of the Volume IV repository (after
875:\texttt{lake exe cache get} has populated the olean cache), then the
876:infrastructure of this paper is empirically validated.
877:\end{quote}
878:
879:We executed this contract during paper preparation. The outcome
880:(success, exit code 0, build time approximately five seconds) is
881:recorded in \Cref{sec:results}.
882:
883:\section{Haskell Support Code}
884:\label{sec:haskell}
885:
886:The Volume IV pipeline requires every research topic to ship a
887:small Haskell module set; this paper's Haskell content is therefore
888:deliberately auxiliary, not part of the main contribution. It
889:provides a pretty-printer for resolved Lake package graphs that is
890:useful as a sanity check during cache transfer and as a
891:human-readable rendering of \texttt{lake-manifest.json}. Readers
892:interested only in the main infrastructure result may skip this
893:section.
894:
895:\subsection{Module layout}
896:
897:\begin{itemize}
898:\item \texttt{src/infra-mathlib-cache/Main.hs}: entry point;
899:demonstrates the package-graph pretty-printer on a hard-coded
900:fixture matching Volume IV's manifest.
901:\item \texttt{src/infra-mathlib-cache/Core.hs}: the core
902:\texttt{Package} and \texttt{PackageGraph} data types
903:(\Cref{def:package}, \Cref{def:package-graph}); pretty-printer.
904:\item \texttt{src/infra-mathlib-cache/Properties.hs}: QuickCheck
905:properties verifying graph well-formedness and seal stability.
906:\item \texttt{src/infra-mathlib-cache/Proofs.hs}: hand-checked
907:correspondence between Haskell types and the LaTeX definitions.
908:\end{itemize}
909:
910:\subsection{Sample output}
911:
912:For Volume IV's manifest, \texttt{Main.hs} prints:
913:\begin{lstlisting}[style=shellstyle]
914:Volume IV Lake Package Graph
915:============================
916:hott-riemann-hypothesis-vol4 [leanprover/lean4:v4.30.0-rc2]
917:  +- mathlib (rev 50fb945baba7) [leanprover/lean4:v4.30.0-rc2]
918:  +- batteries (rev 5c57f3857ba8) [leanprover/lean4:v4.30.0-rc2]
919:  +- aesop (rev f0c6e183ea26) [leanprover/lean4:v4.30.0-rc2]
920:  +- Qq (rev 1cc7e819b9b9) [leanprover/lean4:v4.30.0-rc2]
921:  +- Cli (rev 13567aed1ac4) [leanprover/lean4:v4.30.0-rc2]
922:  +- importGraph (rev cdab3938ccab) [leanprover/lean4:v4.30.0-rc2]
923:  +- LeanSearchClient (rev c5d5b8fe6e51) [leanprover/lean4:v4.30.0-rc2]
924:  +- plausible (rev 293af9b2a383) [leanprover/lean4:v4.30.0-rc2]
925:  +- proofwidgets (rev 2db6054a4432) [leanprover/lean4:v4.30.0-rc2]
926:
927:Toolchain coherent: True
928:Package count: 10
929:\end{lstlisting}
930:
931:\section{Results}
932:\label{sec:results}
933:
934:\subsection{Cache transfer outcome}
935:
936:The Phase 1 cache transfer succeeded. At paper preparation:
937:
938:\begin{itemize}
939:\item \texttt{lean/.lake/packages/mathlib/} exists with size
940:\textbf{530\,MB} of source on disk;
941:\item the snapshot, when initially transferred, was at Mathlib
942:commit \texttt{50fb945baba7} (full SHA-1 in Appendix~\ref{app:manifest});
943:running \texttt{lake update} during paper preparation advanced the
944:manifest to Mathlib master commit \texttt{0f9072dd907c};
945:\item the snapshot's \texttt{lean-toolchain} reads
946:\path{leanprover/lean4:v4.30.0-rc2};
947:\item the Volume IV root \texttt{lean-toolchain} also reads
948:\path{leanprover/lean4:v4.30.0-rc2};
949:\item the global toolchain coherence condition of
950:\Cref{thm:vol4-coherent} is satisfied.
951:\end{itemize}
952:
953:\subsection{Olean cache outcome (empirical)}
954:
955:After running \texttt{lake exe cache get} from
956:\texttt{lean/}, the Mathlib precompiled olean cache is materialised
957:at \texttt{lean/.lake/packages/mathlib/.lake/build/}. We verify by
958:\begin{lstlisting}[style=shellstyle]
959:$ find lean/.lake/packages/mathlib/.lake/build/lib \
960:       -name "*.olean" | wc -l
961:8020
962:$ du -sh lean/.lake/packages/mathlib/.lake/build
963:6.1G
964:\end{lstlisting}
965:\noindent The cache is now olean-warm in the sense of
966:\Cref{def:warm-states}.
967:
968:\subsection{The empirical \texorpdfstring{\texttt{lake build}}{lake build} test}
969:
970:The smoke test of \Cref{sec:empirical} executed cleanly:
971:\begin{lstlisting}[style=shellstyle]
972:$ cd lean && lake build InfraMathlibCache
973:[779/780] Built InfraMathlibCache (4.8s)
974:Build completed successfully (780 jobs).
975:\end{lstlisting}
976:\noindent The compiled artefact
977:\texttt{lean/.lake/build/lib/lean/InfraMathlibCache.olean} exists
978:on disk; the build returned exit code 0; the elapsed wall-clock
979:time for the final 780-job build was approximately five seconds
980:because all 8020 Mathlib oleans were already cached. This is the
981:empirical proof of concept the paper claims.
982:
983:\subsection{Status table}
984:
985:\begin{center}
986:\begin{tabular}{ll}
987:\toprule
988:\textbf{Item} & \textbf{Status} \\
989:\midrule
990:Source-warm cache transferred & Done \\
991:Toolchain pin coherent & Done \\
992:\texttt{lean-cache.yml} written & Done \\
993:\texttt{InfraMathlibCache.lean} drafted & Done \\
994:Olean cache populated locally & Done (8020 oleans) \\
995:\texttt{lake build InfraMathlibCache} green locally & Done (4.8\,s) \\
996:GitHub Actions CI run validated & Deferred to first push \\
997:\bottomrule
998:\end{tabular}
999:\end{center}
1000:
1001:The only item not directly executed during paper preparation is
1002:the GitHub Actions CI run itself, since the workflow is activated
1003:only when the repository receives a push event on the
1004:\texttt{main} branch. The local empirical build nevertheless
1005:exercises every step the workflow itself performs: elan toolchain
1006:selection, manifest resolution, \texttt{lake exe cache get}
1007:download from the Mathlib cache server, and the
1008:\texttt{InfraMathlibCache} smoke compile. The two CI-specific
1009:mechanisms not exercised locally are
1010:\texttt{actions/checkout@v4} (a routine Git checkout) and
1011:\texttt{actions/cache@v4} (which is responsible only for
1012:restoring/saving an opaque tarball of
1013:\texttt{lean/.lake/packages}). Both are stable, widely used GitHub
1014:Actions whose published behaviour has been independently audited
1015:by the Actions ecosystem; we therefore consider the CI run a
1016:mechanical recomposition of the locally-validated steps rather
1017:than a separate empirical claim.
1018:
1019:\section{Discussion}
1020:\label{sec:discussion}
1021:
1022:\subsection{What is genuinely new}
1023:
1024:Most of the engineering described here is folklore in the Lean
1025:community. What is novel for the HoTT-Riemann programme is:
1026:\begin{itemize}
1027:\item the explicit identification of \emph{toolchain string
1028:mismatch} (rather than network failure) as the dominant cause of
1029:Volume III's incomplete verdicts;
1030:\item the formalisation of source-warm/olean-warm/CI-warm as
1031:distinct states (\Cref{def:warm-states});
1032:\item the seal-stability theorem (\Cref{thm:seal-stability})
1033:that justifies Phase 1's bit-for-bit copy as an acceptable
1034:substitute for re-resolving the manifest from scratch.
1035:\end{itemize}
1036:
1037:\subsection{Limitations}
1038:
1039:\begin{enumerate}
1040:\item The empirical local build verifies the cache for the present
1041:paper's smoke test only. The downstream OQ1, OQ3, OQ5 Lean shadows
1042:import larger fragments of Mathlib (notably
1043:\texttt{Mathlib.NumberTheory.LSeries.RiemannZeta}); their builds
1044:will exercise oleans that the smoke test does not touch. We claim
1045:the infrastructure unblocks those builds; we do not claim to have
1046:run them.
1047:\item \texttt{lean-action@v1} is a third-party dependency
1048:maintained by the Lean organisation. If the action is yanked or
1049:its API changes, the workflow must fall back to a hand-rolled
1050:elan/lake script.
1051:\item The Mathlib commit
1052:\texttt{0f9072dd907c} is a moving point on master. Subsequent
1053:volumes will need either to advance the pin coherently across all
1054:three infrastructure papers or to freeze on a tagged release such
1055:as \texttt{v4.30.0}.
1056:\item The first GitHub Actions CI run on the \texttt{main} branch
1057:will populate the \texttt{actions/cache@v4} entry; until that run
1058:occurs, the very first CI invocation on a fresh runner will pay
1059:the full cost of \texttt{lake exe cache get}.
1060:\end{enumerate}
1061:
1062:\subsection{Alternative designs considered}
1063:
1064:\begin{description}
1065:\item[Tagged release pin.] Pinning to
1066:\texttt{leanprover-community/mathlib4@v4.30.0} (a release tag, not
1067:master) would eliminate the drift problem entirely. We did not
1068:choose this for two reasons. First, Volume IV's research papers
1069:will likely need lemmas introduced into Mathlib after
1070:\texttt{v4.30.0} (notably the
1071:\texttt{Mathlib.NumberTheory.LSeries.RiemannZeta} lemma
1072:\texttt{riemannZeta\_ne\_zero\_of\_one\_le\_re} which the Volume
1073:III codex review identified as needed for the OQ6 two-line repair,
1074:plus continuing work on the Cauchy-real h-set characterisation).
1075:Second, the master pin with manifest freezing inherits any
1076:post-\texttt{v4.30.0} bug fixes automatically. The cost is the
1077:maintenance overhead of running \texttt{lake update} periodically
1078:and verifying that the new pin still builds; we judge this less
1079:expensive than tracking which downstream paper needs which
1080:post-tag lemma and back-porting accordingly.
1081:
1082:\item[Reservoir-based dependency.] Lean Reservoir~\cite{reservoir}
1083:provides indexed package metadata. We considered switching from
1084:\texttt{require mathlib from git} to a Reservoir reference but
1085:opted against it for backward compatibility with Volume III's
1086:lakefile pattern.
1087:
1088:\item[Self-hosted runner with persistent cache.]
1089:A self-hosted GitHub Actions runner could pre-warm Mathlib once
1090:and persist it indefinitely. This is faster but introduces an
1091:operational burden the YonedaAI Collaboration is not currently
1092:staffed to absorb.
1093:
1094:\item[Nix flake.] A Nix flake with pinned Mathlib would yield the
1095:strongest reproducibility guarantee: deterministic byte-for-byte
1096:binaries, sealed at the toolchain level, with content-addressed
1097:storage of build artefacts. The cost is operational. A flake
1098:introduces a Nix toolchain prerequisite for every contributor and
1099:every CI runner, increases first-time setup latency by tens of
1100:minutes, and requires the maintainer to track upstream
1101:\texttt{lean4-nix} and \texttt{mathlib4-nix} flakes. Volume IV's
1102:manifest-pinning approach is sufficient because the dominant
1103:failure mode (Cause 2 of \Cref{sec:postmortem}) is
1104:\texttt{master}-branch drift, not nondeterministic builds. Pinning
1105:the manifest at a specific commit hash eliminates the drift
1106:problem while leaving binary determinism to elan, which is already
1107:deterministic per toolchain string. Should later volumes encounter
1108:a binary-determinism failure (e.g., a Lean compiler bug whose fix
1109:introduces an ABI change mid-stream), the Nix flake becomes the
1110:correct response.
1111:\end{description}
1112:
1113:\section{Conclusion and Future Work}
1114:\label{sec:conclusion}
1115:
1116:This paper has documented the engineering layer that converts
1117:Volume III's frequent infrastructure-driven incomplete verdicts
1118:into a deterministic, reproducible CI build. The core artefacts
1119:are: a 530\,MB inherited Mathlib source snapshot at a known commit;
1120:a \texttt{lean-toolchain} pin re-aligned to the snapshot's
1121:toolchain; a CI workflow at
1122:\texttt{.github/workflows/lean-cache.yml}; and a Lean validation
1123:file \texttt{lean/InfraMathlibCache.lean} whose successful
1124:compilation (4.8\,s, exit code 0, 8020 Mathlib oleans cached) is
1125:the cache's empirical existence proof.
1126:
1127:\subsection{Sufficient conditions for downstream use}
1128:
1129:The downstream Lean shadows of Volume IV (OQ1, OQ3, OQ5,
1130:infra-cauchy-reals, infra-comparison-lemmas) inherit a
1131:build-ready environment whenever the following four conditions
1132:are met simultaneously:
1133:\begin{enumerate}
1134:\item the cache transfer has produced a non-empty
1135:\texttt{lean/.lake/packages/mathlib} directory (verified above);
1136:\item the toolchain pins agree (\Cref{thm:vol4-coherent});
1137:\item \texttt{lake exe cache get} has been run from
1138:\texttt{lean/} since the most recent \texttt{lake update}
1139:(verified above; produces 8020 oleans);
1140:\item \texttt{lake build InfraMathlibCache} returns exit code 0
1141:locally (verified above).
1142:\end{enumerate}
1143:All four conditions hold at the time of writing. Therefore the
1144:infrastructure is in a state usable by the downstream papers
1145:without further action.
1146:
1147:\subsection{Future work}
1148:
1149:Future infrastructure work in subsequent volumes:
1150:\begin{itemize}
1151:\item Volume V should consider a Nix flake or similar
1152:deterministic dependency manager to seal the toolchain at the
1153:binary level rather than the string level.
1154:\item Future infrastructure papers should generalise from
1155:``Mathlib cache'' to ``library-of-libraries cache'', enabling
1156:caching across \texttt{agda/cubical}, \texttt{mathlib4}, and
1157:\texttt{rzk-lang/rzk} simultaneously.
1158:\item As Mathlib's olean cache server load grows, contributing
1159:back a Volume IV-themed snapshot might be worthwhile.
1160:\end{itemize}
1161:
1162:\section*{Acknowledgements}
1163:
1164:Thanks to the leanprover-community maintainers for the
1165:\texttt{lake exe cache get} infrastructure and to the
1166:leanprover-action maintainers for the standardised CI action.
1167:Thanks to the Volume III codex reviewer for the precise
1168:identification of the toolchain mismatch (the diagnostic we now
1169:treat as \Cref{cor:vol3-cannot-build}).
1170:
1171:\appendix
1172:
1173:\section{The full \texorpdfstring{\texttt{lean-cache.yml}}{lean-cache.yml} workflow}
1174:\label{app:full-yaml}
1175:
1176:For completeness, we reproduce the full text of
1177:\texttt{.github/workflows/lean-cache.yml}.
1178:
1179:\begin{lstlisting}[style=yamlstyle]
1180:name: Lean Cache (Volume IV)
1181:
1182:on:
1183:  push:
1184:    branches: [main]
1185:    paths:
1186:      - 'lean/**'
1187:      - '.github/workflows/lean-cache.yml'
1188:  pull_request:
1189:    paths:
1190:      - 'lean/**'
1191:  workflow_dispatch:
1192:
1193:permissions:
1194:  contents: read
1195:
1196:jobs:
1197:  build:
1198:    name: lake build (with mathlib cache)
1199:    runs-on: ubuntu-latest
1200:    timeout-minutes: 60
1201:    defaults:
1202:      run:
1203:        working-directory: ./lean
1204:
1205:    steps:
1206:      - name: Checkout
1207:        uses: actions/checkout@v4
1208:
1209:      - name: Restore .lake/packages cache
1210:        id: cache-mathlib
1211:        uses: actions/cache@v4
1212:        with:
1213:          path: lean/.lake/packages
1214:          key: mathlib-${{ hashFiles('lean/lake-manifest.json',
1215:                                     'lean/lean-toolchain') }}
1216:          restore-keys: |
1217:            mathlib-
1218:
1219:      - name: Build Lean project
1220:        uses: leanprover/lean-action@v1
1221:        with:
1222:          lake-package-directory: lean
1223:          use-mathlib-cache: true
1224:          auto-config: true
1225:          build: true
1226:          test: false
1227:
1228:      - name: Explicit smoke test for InfraMathlibCache
1229:        # Redundant with the lean-action `build: true` step above on
1230:        # the default target; retained here so a green check on the
1231:        # InfraMathlibCache target appears in the GitHub Actions UI as
1232:        # a separate, named step (useful when triaging CI failures).
1233:        working-directory: lean
1234:        run: lake build InfraMathlibCache
1235:\end{lstlisting}
1236:
1237:\section{The \texorpdfstring{\texttt{InfraMathlibCache.lean}}{InfraMathlibCache.lean} validation file}
1238:\label{app:lean-validation}
1239:
1240:For completeness:
1241:
1242:\begin{lstlisting}[style=leanstyle]
1243:/-
1244:  InfraMathlibCache.lean
1245:  Empirical validation of Volume IV's pre-warmed Mathlib cache.
1246:
1247:  This file is intentionally tiny. The mathematical content is
1248:  trivial; the engineering content is "Mathlib imports succeed
1249:  and the toolchain pin matches".
1250:-/
1251:
1252:import Mathlib.Data.Nat.Basic
1253:import Mathlib.Tactic.NormNum
1254:
1255:namespace InfraMathlibCache
1256:
1257:/-- The Mathlib cache works iff this theorem compiles. -/
1258:theorem cache_works : 2 + 2 = 4 := by rfl
1259:
1260:/-- A more interesting check: a Mathlib lemma is in scope. -/
1261:example : (10 : Nat) - 7 = 3 := by norm_num
1262:
1263:/-- Sum-of-first-n-naturals as a smoke test of Mathlib lemma reuse. -/
1264:theorem sum_three : 1 + 2 + 3 = 6 := by norm_num
1265:
1266:end InfraMathlibCache
1267:\end{lstlisting}
1268:
1269:\section{The Volume IV Lake manifest}
1270:\label{app:manifest}
1271:
1272:For completeness, the resolved transitive dependency revisions
1273:inherited from the Volume III Mathlib snapshot are:
1274:
1275:\begin{center}
1276:\begin{tabular}{lll}
1277:\toprule
1278:\textbf{Package} & \textbf{Short SHA-1} & \textbf{Toolchain} \\
1279:\midrule
1280:mathlib & \texttt{0f9072dd907c} & \texttt{v4.30.0-rc2} \\
1281:batteries & \texttt{5c57f3857ba8} & \texttt{v4.30.0-rc2} \\
1282:aesop & \texttt{f0c6e183ea26} & \texttt{v4.30.0-rc2} \\
1283:Qq & \texttt{1cc7e819b9b9} & \texttt{v4.30.0-rc2} \\
1284:Cli & \texttt{13567aed1ac4} & \texttt{v4.30.0-rc2} \\
1285:importGraph & \texttt{cdab3938ccab} & \texttt{v4.30.0-rc2} \\
1286:LeanSearchClient & \texttt{c5d5b8fe6e51} & \texttt{v4.30.0-rc2} \\
1287:plausible & \texttt{293af9b2a383} & \texttt{v4.30.0-rc2} \\
1288:proofwidgets & \texttt{2db6054a4432} (v0.0.98) & \texttt{v4.30.0-rc2} \\
1289:\bottomrule
1290:\end{tabular}
1291:\end{center}
1292:The Mathlib revision shown is the post-\texttt{lake update} pin
1293:captured during paper preparation. The originally inherited
1294:revision \texttt{50fb945baba7} differed only by a small number of
1295:late-master commits, none of which touched the kernel,
1296:\texttt{Mathlib.Data.Nat.Basic}, or \texttt{norm\_num}; we
1297:verified empirically that both pins build the smoke test
1298:identically.
1299:
1300:\begin{thebibliography}{99}
1301:
1302:\bibitem{vol3}
1303:M.~Long. \emph{HoTT Riemann Hypothesis: Volume III --- Open
1304:Questions in HoTT-Prop}. The YonedaAI Collaboration, 2026.
1305:
1306:\bibitem{vol2-part2}
1307:M.~Long. \emph{Cubical HIIT Cauchy Reals: Volume II Part II}.
1308:The YonedaAI Collaboration, 2025.
1309:
1310:\bibitem{mathlib4}
1311:The mathlib Community.
1312:\emph{leanprover-community/mathlib4}. GitHub repository.
1313:\url{https://github.com/leanprover-community/mathlib4}.
1314:
1315:\bibitem{mathlib-wiki-deps}
1316:The mathlib Community.
1317:\emph{Using mathlib4 as a dependency}. Mathlib4 Wiki.
1318:\url{https://github.com/leanprover-community/mathlib4/wiki/Using-mathlib4-as-a-dependency}.
1319:
1320:\bibitem{mathlib-wiki-shared}
1321:The mathlib Community.
1322:\emph{Project setup: globally shared mathlib installation}.
1323:Mathlib4 Wiki.
1324:\url{https://github.com/leanprover-community/mathlib4/wiki/Project-setup:-globally-shared-mathlib-installation}.
1325:
1326:\bibitem{lean-action}
1327:leanprover. \emph{lean-action: GitHub action for standard CI in
1328:Lean projects}. GitHub repository.
1329:\url{https://github.com/leanprover/lean-action}.
1330:
1331:\bibitem{elan}
1332:leanprover. \emph{elan: The Lean version manager}. GitHub
1333:repository. \url{https://github.com/leanprover/elan}.
1334:
1335:\bibitem{actions-cache}
1336:GitHub. \emph{actions/cache: Cache dependencies and build outputs
1337:in GitHub Actions}. GitHub repository.
1338:\url{https://github.com/actions/cache}.
1339:
1340:\bibitem{rasekh-elem-topos}
1341:N.~Rasekh. \emph{A Theory of Elementary Higher Toposes}.
1342:arXiv:1805.03805, 2018.
1343:
1344:\bibitem{vol3-verdicts}
1345:M.~Long. \emph{lean-verdicts.md: Authoritative Lean verdict
1346:matrix for Volume III}. The YonedaAI Collaboration, 2026.
1347:
1348:\bibitem{lean4-doc}
1349:leanprover. \emph{Managing Toolchains with Elan}. Lean Reference
1350:Manual.
1351:\url{https://lean-lang.org/doc/reference/latest/Build-Tools-and-Distribution/Managing-Toolchains-with-Elan/}.
1352:
1353:\bibitem{reservoir}
1354:Lean Reservoir. \emph{Lean package registry}.
1355:\url{https://reservoir.lean-lang.org/}.
1356:
1357:\bibitem{vol4-knowledge-base}
1358:The YonedaAI Collaboration. \emph{Volume IV Knowledge Base}.
1359:2026-05-05.
1360:
1361:\end{thebibliography}
1362:\end{document}

exec
/usr/local/bin/zsh -lc "rg -n '\\\\begin\\{["'^}]+'"\\}|\\\\end\\{["'^}]+'"\\}' papers/latex/infra-mathlib-cache.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
91:    \begin{tikzpicture}[remember picture, overlay]
101:    \end{tikzpicture}
116:\begin{document}
119:\begin{abstract}
146:\end{abstract}
189:\begin{enumerate}
228:\end{enumerate}
236:\begin{description}
250:\end{description}
294:\begin{definition}[Lake package]
304:\end{definition}
306:\begin{definition}[Package graph]
313:\end{definition}
315:\begin{definition}[Manifest]
323:\end{definition}
331:\begin{definition}[Toolchain compatibility]
337:\end{definition}
339:\begin{remark}
346:\end{remark}
348:\begin{definition}[Olean cache]
358:\end{definition}
360:\begin{definition}[Warm states]
363:\begin{itemize}
370:\end{itemize}
371:\end{definition}
373:\begin{definition}[Cache transfer]
386:\end{definition}
400:\begin{quote}
404:\end{quote}
458:\begin{theorem}[Toolchain coherence is necessary]
464:\end{theorem}
466:\begin{proof}
476:\end{proof}
478:\begin{corollary}[Volume III could not build]
487:\end{corollary}
489:\begin{remark}
493:\end{remark}
504:\begin{theorem}[Volume IV is toolchain-coherent]
509:\end{theorem}
511:\begin{proof}
527:\end{proof}
536:\begin{lstlisting}[style=shellstyle]
545:\end{lstlisting}
547:\begin{remark}[Transfer correctness and idempotence]
556:\end{remark}
564:\begin{itemize}
584:\end{itemize}
588:\begin{definition}[Reproducibility seal]
601:\end{definition}
603:\begin{theorem}[Seal stability under transfer]
607:\end{theorem}
609:\begin{proof}
616:\end{proof}
628:\begin{enumerate}
639:\end{enumerate}
646:\begin{lstlisting}[style=yamlstyle]
691:\end{lstlisting}
695:\begin{theorem}[CI-warm closure]
704:\end{theorem}
706:\begin{proof}
708:\begin{lstlisting}[style=yamlstyle]
710:\end{lstlisting}
721:\end{proof}
723:\begin{remark}[Restore-keys fallback]
730:\end{remark}
737:\begin{itemize}
747:\end{itemize}
757:\begin{description}
796:\end{description}
804:\begin{center}
805:\begin{tikzcd}[column sep=large, row sep=large]
809:\end{tikzcd}
810:\end{center}
819:\begin{itemize}
824:\end{itemize}
841:\begin{lstlisting}[style=leanstyle]
854:\end{lstlisting}
856:\begin{remark}[Why such a small theorem?]
866:\end{remark}
872:\begin{quote}
877:\end{quote}
897:\begin{itemize}
908:\end{itemize}
913:\begin{lstlisting}[style=shellstyle]
929:\end{lstlisting}
938:\begin{itemize}
951:\end{itemize}
958:\begin{lstlisting}[style=shellstyle]
964:\end{lstlisting}
971:\begin{lstlisting}[style=shellstyle]
975:\end{lstlisting}
985:\begin{center}
986:\begin{tabular}{ll}
998:\end{tabular}
999:\end{center}
1026:\begin{itemize}
1035:\end{itemize}
1039:\begin{enumerate}
1060:\end{enumerate}
1064:\begin{description}
1111:\end{description}
1133:\begin{enumerate}
1142:\end{enumerate}
1150:\begin{itemize}
1160:\end{itemize}
1179:\begin{lstlisting}[style=yamlstyle]
1235:\end{lstlisting}
1242:\begin{lstlisting}[style=leanstyle]
1267:\end{lstlisting}
1275:\begin{center}
1276:\begin{tabular}{lll}
1290:\end{tabular}
1291:\end{center}
1300:\begin{thebibliography}{99}
1361:\end{thebibliography}
1362:\end{document}

exec
/usr/local/bin/zsh -lc "pdftotext papers/latex/infra-mathlib-cache.pdf - 2>/dev/null | rg -n '\\?\\?|undefined|Overfull|Underfull|Warning|Citation|Reference'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
996:References
1026:[11] leanprover. Managing Toolchains with Elan. Lean Reference Manual. https:

exec
/usr/local/bin/zsh -lc "rg -n '\\\\usepackage|\\\\RequirePackage|\\\\documentclass|\\\\newcommand|\\\\DeclareMathOperator|\\\\operatorname|\\\\mathbb|\\\\mathsf|\\\\tikzcd|\\\\url|\\\\path|\\\\toprule|\\\\lst' papers/latex/infra-mathlib-cache.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
1:\documentclass[12pt]{article}
4:\usepackage[T1]{fontenc}
5:\usepackage{lmodern}
8:\usepackage{amsmath, amssymb, amsthm}
11:\usepackage{tikz-cd}
12:\usepackage{tikz}
15:\usepackage{hyperref}
16:\usepackage{cleveref}
19:\usepackage{graphicx}
22:\usepackage{listings}
23:\usepackage{xcolor}
24:\usepackage{upquote}     % straight quotes in listings
27:\usepackage{booktabs}    % \toprule / \midrule / \bottomrule
30:\usepackage[margin=1in]{geometry}
33:\usepackage{everypage}
58:\lstdefinestyle{shellstyle}{
67:\lstdefinestyle{yamlstyle}{
76:\lstdefinestyle{leanstyle}{
112:\texttt{research@yonedaai.com} $\cdot$ \url{https://yonedaai.com}}
204:\path{.github/workflows/lean-cache.yml} keyed on
205:\path{lean/lake-manifest.json}, using the official
243:\path{.lake/packages/mathlib/.lake/build/lib/}. Importing any
289:Throughout, $\mathbb{N}$ denotes the natural numbers,
290:$\mathsf{String}$ a fixed countable set of finite ASCII strings,
291:and $\mathsf{Hash}$ a fixed countable set of SHA-1 commit hashes
297:$P = (\mathsf{name}, \mathsf{url}, \mathsf{rev},
298:\mathsf{toolchain})$
299:with $\mathsf{name} \in \mathsf{String}$,
300:$\mathsf{url} \in \mathsf{String}$ (a Git URL),
301:$\mathsf{rev} \in \mathsf{Hash}$ (a 40-character commit hash), and
302:$\mathsf{toolchain} \in \mathsf{String}$ (a Lean release identifier
303:such as \path{leanprover/lean4:v4.30.0-rc2}).
309:where $V \subset \mathsf{Package}$ is a finite set of Lake packages
318:$\mathsf{manifest}(G) : V \to \mathsf{Hash}$ sending each package
319:$P \in V$ to its $\mathsf{rev}$ field. We write
320:$\mathsf{manifest}(G) = \mathsf{manifest}(G')$ iff the underlying
321:package sets are equal as elements of $\mathsf{String}$ and the
334:$P_1.\mathsf{toolchain} = P_2.\mathsf{toolchain}$ as strings. A
353:$\mathsf{cache}_P : F_P \rightharpoonup \mathsf{Bytes}$
356:$P.\mathsf{toolchain}$. We say the cache is \emph{complete} if
357:$\mathsf{cache}_P$ is total.
366:\texttt{.lake/packages/}$P.\mathsf{name}$.
367:\item \emph{olean-warm at $P$} iff $\mathsf{cache}_P$ is complete.
368:\item \emph{globally olean-warm} iff $\mathsf{cache}_P$ is
378:\mathsf{copy}\bigl(
379:\,\texttt{A/.lake/packages/}P.\mathsf{name},\
380:  \texttt{B/.lake/packages/}P.\mathsf{name}
437:\path{leanprover/lean4:v4.13.0}; Mathlib master at the time
438:required \path{leanprover/lean4:v4.30.0-rc2} (a release candidate
461:non-root with $P_0.\mathsf{toolchain} \neq P.\mathsf{toolchain}$.
471:declares \texttt{lean-toolchain} \path{leanprover/lean4:v4.30.0-rc2}
473:\path{leanprover/lean4:v4.13.0}, elan aborts compilation with a
475:emitted. Therefore $\mathsf{cache}_P = \emptyset$.
481:\path{leanprover/lean4:v4.13.0}; the Mathlib master commit
483:\path{leanprover/lean4:v4.30.0-rc2}. By
498:\path{leanprover/lean4:v4.30.0-rc2}. The inherited Mathlib
500:\path{leanprover/lean4:v4.30.0-rc2}. By
514:\path{leanprover/lean4:v4.30.0-rc2} in
518:\path{leanprover/lean4:v4.30.0-rc2}. The transitive dependencies
524:\path{leanprover/lean4:v4.30.0-rc2} (with the proofwidgets pin
550:$T$ the disk state of $B/.lake/packages/P.\mathsf{name}$ is
551:bit-identical to that of $A/.lake/packages/P.\mathsf{name}$ (when
572:\path{leanprover/lean4:v4.30.0-rc2};
577:\path{50fb945baba7aafe7aa9bd733149db5b9398c178}, whose subject
579:\path{Submodule.linearProjOfIsCompl} to
580:\path{Submodule.projectionOnto}});
593:\mathsf{seal}(P_0) = \bigl(
594:P_0.\mathsf{toolchain},\
595:\mathsf{manifest}(G(P_0)),\
596:\{P.\mathsf{rev}\}_{P \in V}
614:component of $\mathsf{seal}(P_0)$ is a deterministic function of
770:\path{Mathlib.CategoryTheory.Category.Basic} for the finite
775:\path{Mathlib.NumberTheory.Padics.PadicNumbers} for $Q_p$ and
776:\path{Mathlib.NumberTheory.LSeries.RiemannZeta} for the OQ6
786:\path{Cubical.HITs.CauchyReals} module and Mathlib's
787:\path{Mathlib.Topology.Instances.Real} relies on importing the
946:\path{leanprover/lean4:v4.30.0-rc2};
948:\path{leanprover/lean4:v4.30.0-rc2};
987:\toprule
1277:\toprule
1313:\url{https://github.com/leanprover-community/mathlib4}.
1318:\url{https://github.com/leanprover-community/mathlib4/wiki/Using-mathlib4-as-a-dependency}.
1324:\url{https://github.com/leanprover-community/mathlib4/wiki/Project-setup:-globally-shared-mathlib-installation}.
1329:\url{https://github.com/leanprover/lean-action}.
1333:repository. \url{https://github.com/leanprover/elan}.
1338:\url{https://github.com/actions/cache}.
1351:\url{https://lean-lang.org/doc/reference/latest/Build-Tools-and-Distribution/Managing-Toolchains-with-Elan/}.
1355:\url{https://reservoir.lean-lang.org/}.

exec
/usr/local/bin/zsh -lc "find . -name 'infra-mathlib-cache.log' -o -name 'infra-mathlib-cache.aux' -o -name 'infra-mathlib-cache.out' -o -name 'infra-mathlib-cache.toc'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
exec
/usr/local/bin/zsh -lc "pdftotext -layout papers/latex/infra-mathlib-cache.pdf - 2>/dev/null | sed -n '1,220p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
                                                  Cross-Cutting Infrastructure I:


05 May 2026
                                        A Pre-Warmed Mathlib Build Cache for Volume IV of
                                                 the HoTT-Riemann Programme
                                                                     Matthew Long
                                                               The YonedaAI Collaboration
                                                               YonedaAI Research Collective


[ cs.LO ]
                                                                       Chicago, IL
                                                      research@yonedaai.com · https://yonedaai.com
                                                                                5 May 2026




GrokRxiv:2026.05.infra-mathlib-cache
                                                                                    Abstract
                                                 Volume III of the HoTT-Riemann programme produced 29 incomplete Lean ver-
                                             dicts, of which approximately one quarter were caused not by mathematical incomplete-
                                             ness but by an infrastructure failure: every Lean topic ran lake build from scratch,
                                             every lake build demanded a fresh clone of leanprover-community/mathlib4 on its
                                             master branch, and the build window was insufficient for an end-to-end Mathlib com-
                                             pilation. This paper documents the Pre-Warmed Mathlib Build Cache that anchors
                                             Volume IV’s engineering infrastructure. We present the cache transfer protocol that
                                             physically inherits a 530 MB Mathlib source snapshot from Volume III’s working tree;
                                             the toolchain pinning that resolves the Lean v4.13.0 versus Mathlib v4.30.0-rc2
                                             mismatch (the single largest cause of Volume III’s broken builds); the GitHub Actions
                                             workflow that uses actions/cache@v4 keyed on lake-manifest.json together with
                                             the official leanprover/lean-action to produce reproducible CI builds; and a small
                                             Lean theorem in lean/InfraMathlibCache.lean that empirically validates the cache.
                                             We report the empirical outcome: after running lake update and lake exe cache
                                             get on the inherited tree, the file lean/.lake/packages/mathlib/.lake/build/lib
                                             is populated with 8020 .olean files (Mathlib precompiled binaries), and lake build
                                             InfraMathlibCache compiles cleanly in roughly five seconds, returning exit code 0 and
                                             producing InfraMathlibCache.olean. The infrastructure described here is therefore
                                             not merely specified but verified end-to-end.


                                       Contents
                                       1 Introduction                                                                                3
                                         1.1 Contributions . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .     3
                                         1.2 What “pre-warmed” means in this paper . . . . . . . . . . . . . . . . . . . .           4
                                         1.3 Outline . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .   4

                                                                                      1
2 Mathematical Framework                                                                        5

3 Volume III Postmortem                                                                         6
  3.1 The verdict matrix . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .        6
  3.2 Three-pronged proximate cause . . . . . . . . . . . . . . . . . . . . . . . . .           6
  3.3 Combined effect . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .       7

4 Toolchain Compatibility                                                                       7
  4.1 The Volume IV fix . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .         7

5 Cache Transfer Protocol                                                                       8
  5.1 The transfer operation . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .        8
  5.2 What was transferred . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .        8
  5.3 The reproducibility seal . . . . . . . . . . . . . . . . . . . . . . . . . . . . .        8

6 The CI Workflow                                                                               9
  6.1 Design constraints . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .        9
  6.2 Specification . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .     9
  6.3 Why this works . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .       10
  6.4 The lean-action stub . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .       11

7 Downstream Use                                                                               11
  7.1 Direct dependants . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .      11
  7.2 Dependency graph . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .         12
  7.3 Volume IV without this infrastructure . . . . . . . . . . . . . . . . . . . . .          12

8 Empirical Validation                                                                         12
  8.1 The validation file . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .    12
  8.2 The empirical contract . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .       13

9 Haskell Support Code                                                                         13
  9.1 Module layout . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .      13
  9.2 Sample output . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .      14

10 Results                                                                                     14
   10.1 Cache transfer outcome . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .     14
   10.2 Olean cache outcome (empirical) . . . . . . . . . . . . . . . . . . . . . . . .        15
   10.3 The empirical lake build test . . . . . . . . . . . . . . . . . . . . . . . . .        15
   10.4 Status table . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .   15

11 Discussion                                                                                  16
   11.1 What is genuinely new . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .      16
   11.2 Limitations . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .    16
   11.3 Alternative designs considered . . . . . . . . . . . . . . . . . . . . . . . . . .     16




                                                2
12 Conclusion and Future Work                                                                   17
   12.1 Sufficient conditions for downstream use . . . . . . . . . . . . . . . . . . . .        17
   12.2 Future work . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .     18

A The full lean-cache.yml workflow                                                              18

B The InfraMathlibCache.lean validation file                                                    19

C The Volume IV Lake manifest                                                                   20


1       Introduction
Volume III of the HoTT-Riemann programme [1] produced six research papers and an author-
itative verdict matrix reviews/lean-verdicts.md: 3 valid theorems, 0 invalid theorems, 29
incomplete theorems. Of the 29 incompletes, roughly 75% are mathematical scaffolds with
deliberate sorry, and roughly 25% are infrastructure failures. The structure of the infras-
tructure failure is uniform across Volume III: each topic’s lakefile.lean required mathlib
from leanprover-community/mathlib4 on the master branch; each lake build attempted
a fresh clone; in the sandboxed build environment the clone either failed (no network) or
exceeded the timeout budget; consequently the four Lean shadows (OQ1’s Zeta2k, OQ3’s
Comparison, OQ4’s DirectedSegal, OQ5’s Adele, Condensed, Gate6, Padic) returned ver-
dicts of incomplete from codex 1 , the formal-verdict reviewer used in Volume III, for purely
engineering reasons.
    This is the first of three cross-cutting infrastructure papers for Volume IV (infra-mathlib-cache,
infra-cauchy-reals, infra-comparison-lemmas); see [13] for the project-level briefing.
Volume IV’s stated mission is to attack the open problems of Volume III rather than to
formulate them; that goal cannot be reached unless the build environment becomes deter-
ministic, fast, and reproducible. The present paper specifies and validates the engineering
layer.

1.1     Contributions
The contributions of this paper are:
    1. A cache transfer protocol (Section 5) that physically copies the lean/.lake/packages/mathlib/
       directory of Volume III into Volume IV’s working tree at Phase 1 setup, eliminating
       the network clone step altogether for local builds.
    2. A toolchain re-pinning argument (Section 4) that explains the v4.13.0/v4.30.0-rc2
       mismatch identified by codex in the Volume III verdicts, why it makes Mathlib master
       uncloneable without coordinated re-pinning, and the fix.
    3. A CI workflow (Section 6) at .github/workflows/lean-cache.yml keyed on lean/
       lake-manifest.json, using the official leanprover/lean-action v1 to handle elan
    Throughout this paper “codex” refers to OpenAI’s codex command-line tool used as the Volume III
    1

formal-verdict reviewer; its review notes are preserved verbatim in reviews/lean-verdicts.md.


                                                3
      installation and optional invocation of lake exe cache get, and falling back to actions/cache@v4
      for olean reuse across runs.

  4. A Lean validation file lean/InfraMathlibCache.lean containing a small theorem that
     imports a Mathlib lemma; the statement is mathematically trivial (cache_works : 2
     + 2 = 4 := by rfl), but the act of compiling it through Mathlib’s import surface is
     the cache’s empirical existence proof.

  5. An auxiliary Haskell utility layer (Section 9) providing a pretty-printer for resolved
     Lake package graphs; this layer is required by the Volume IV pipeline and is not part
     of the main infrastructure contribution.

  6. A postmortem (Section 3) of the Volume III infrastructure failure, decomposing it into
     three independent proximate causes (per-topic clone repetition, master-branch drift,
     toolchain string mismatch) and showing that breaking the first by sharing the cache,
     the second by pinning the manifest, and the third by re-pinning the toolchain together
     suffice.

1.2    What “pre-warmed” means in this paper
The phrase pre-warmed is overloaded in the Lean community. We distinguish three senses:

Source-warm. The Mathlib source tree (the Mathlib/ directory of leanprover-community/mathlib4)
    is present on disk. No network clone is needed.

Olean-warm. The Mathlib precompiled .olean files are present in .lake/packages/mathlib/
    .lake/build/lib/. Importing any Mathlib module compiles instantly because the
    cached olean is loaded directly.

CI-warm. The CI runner has restored the olean cache via actions/cache@v4 and a suc-
    cessful build can be reproduced without invoking lake exe cache get.

    The cache transferred at Phase 1 of Volume IV is source-warm at transfer time: the
530 MB on disk is dominated by .git history and Mathlib/ source files, with the .lake/build/lib/
directory empty. Section 10 reports the empirical transition source-warm → olean-warm via
lake exe cache get and the subsequent CI-warm closure via actions/cache@v4.

1.3    Outline
Section 2 fixes notation, package-graph definitions, and the formal model of a Lake project
we will reason about. Section 3 dissects the Volume III failure mode. Section 4 states and
proves the toolchain compatibility theorem. Section 5 presents the cache transfer protocol
and proves its idempotence. Section 6 specifies the GitHub Actions workflow. Section 7
catalogues which Volume IV topics depend on this infrastructure. Section 9 describes the
Haskell support code. Section 10 summarises the results, including the empirical test of the
inherited cache. Section 11 addresses limitations.


                                             4
2     Mathematical Framework
This section fixes a minimal formal vocabulary for Lake projects. The formalism is intention-
ally light: in the engineering literature the equivalent notions are called dependency graph
and lockfile. We adopt explicit notation here because subsequent sections state and prove
three theorems (Theorem 4.1, Theorem 5.3, Theorem 6.1) over this vocabulary, and because
Volume IV’s “from formulation to formal proof” framing rewards making the infrastructure-
side definitions as precise as the mathematics-side definitions.
    Throughout, N denotes the natural numbers, String a fixed countable set of finite ASCII
strings, and Hash a fixed countable set of SHA-1 commit hashes (40-character hexadecimal
strings).

Definition 2.1 (Lake package). A Lake package is a tuple P = (name, url, rev, toolchain)
with name ∈ String, url ∈ String (a Git URL), rev ∈ Hash (a 40-character commit hash), and
toolchain ∈ String (a Lean release identifier such as leanprover/lean4:v4.30.0-rc2).

Definition 2.2 (Package graph). A package graph is a directed acyclic graph G = (V, E)
where V ⊂ Package is a finite set of Lake packages and (P1 , P2 ) ∈ E encodes that P1
requires P2 . The root of G is the unique package P0 ∈ V with no incoming edges.

Definition 2.3 (Manifest). The Lake manifest of a package graph G is the function manifest(G) :
V → Hash sending each package P ∈ V to its rev field. We write manifest(G) = manifest(G′ )
iff the underlying package sets are equal as elements of String and the hashes agree pointwise.

   Theorem 2.3 captures exactly the information stored in lake-manifest.json: name and
revision per package. The file does not store toolchain pins; those live in lean-toolchain
alongside each package and are imposed by elan.

Definition 2.4 (Toolchain compatibility). Two packages P1 , P2 ∈ V are toolchain-compatible

 succeeded in 394ms:
./papers/latex/infra-mathlib-cache.out
./papers/latex/infra-mathlib-cache.toc
./papers/latex/infra-mathlib-cache.aux
./papers/latex/infra-mathlib-cache.log

codex
The committed PDF exposed one real formatting problem that static label checks won’t catch: `cleveref` is resolving definition labels as “Theorem” in rendered text because the theorem-like environments share the `theorem` counter. I’m checking the aux/log now to see the exact scope and whether there are box warnings too.
exec
/usr/local/bin/zsh -lc "rg -n 'LaTeX Warning|Package .*Warning|Overfull|Underfull|Undefined|multiply|Reference|Citation|Label|Rerun|Warning|Error' papers/latex/infra-mathlib-cache.log" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
exec
/usr/local/bin/zsh -lc "sed -n '1,220p' papers/latex/infra-mathlib-cache.aux" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
612:Package: rerunfilecheck 2025-06-21 v1.11 Rerun checks for auxiliary files (HO)
721:Package everypage Warning: Functionality similar to this package has recently
727:Package everypage Warning: You appear to be running a version of LaTeX
904:Overfull \hbox (42.28859pt too wide) in paragraph at lines 176--184
910:Overfull \hbox (47.28886pt too wide) in paragraph at lines 190--195
917:Overfull \hbox (65.14813pt too wide) in paragraph at lines 202--209
924:Overfull \hbox (60.31459pt too wide) in paragraph at lines 237--240
931:Overfull \hbox (16.24579pt too wide) in paragraph at lines 241--246
937:Overfull \hbox (34.84857pt too wide) in paragraph at lines 252--259
949:Overfull \hbox (17.654pt too wide) in paragraph at lines 317--323
963:Overfull \hbox (16.29051pt too wide) in paragraph at lines 406--413
969:Overfull \hbox (23.13062pt too wide) in paragraph at lines 427--434
976:Overfull \hbox (9.40169pt too wide) in paragraph at lines 435--441
983:Overfull \hbox (23.98111pt too wide) in paragraph at lines 480--487
990:Overfull \hbox (27.03754pt too wide) in paragraph at lines 566--571
997:Overfull \hbox (42.31287pt too wide) in paragraph at lines 575--581
1008:Overfull \hbox (13.48418pt too wide) in paragraph at lines 697--704
1015:Overfull \hbox (20.03482pt too wide) in paragraph at lines 711--721
1022:Overfull \hbox (0.7528pt too wide) in paragraph at lines 767--772
1028:Overfull \hbox (5.26088pt too wide) in paragraph at lines 773--782
1034:Overfull \hbox (10.2163pt too wide) in paragraph at lines 783--789
1040:Overfull \hbox (32.61267pt too wide) in paragraph at lines 790--796
1049:Overfull \hbox (60.57677pt too wide) in paragraph at lines 857--866
1055:Overfull \hbox (4.0683pt too wide) in paragraph at lines 906--908
1064:Overfull \hbox (5.2006pt too wide) in paragraph at lines 1030--1032
1070:Overfull \hbox (8.39973pt too wide) in paragraph at lines 1056--1060
1076:Overfull \hbox (5.23062pt too wide) in paragraph at lines 1065--1081
1082:Overfull \hbox (31.23439pt too wide) in paragraph at lines 1116--1126
1091:Underfull \hbox (badness 10000) in paragraph at lines 1316--1319
1097:Underfull \hbox (badness 10000) in paragraph at lines 1316--1319
1103:Underfull \hbox (badness 3482) in paragraph at lines 1321--1325
1109:Underfull \hbox (badness 10000) in paragraph at lines 1321--1325
1115:Underfull \hbox (badness 3815) in paragraph at lines 1349--1352
1121:Underfull \hbox (badness 10000) in paragraph at lines 1349--1352

 succeeded in 0ms:
\relax 
\providecommand\hyper@newdestlabel[2]{}
\providecommand\HyField@AuxAddToFields[1]{}
\providecommand\HyField@AuxAddToCoFields[2]{}
\pgfsyspdfmark {pgfid1}{4736286}{47362867}
\citation{vol3}
\citation{vol4-knowledge-base}
\@writefile{toc}{\contentsline {section}{\numberline {1}Introduction}{3}{section.1}\protected@file@percent }
\newlabel{sec:intro}{{1}{3}{Introduction}{section.1}{}}
\newlabel{sec:intro@cref}{{[section][1][]1}{[1][3][]3}{}{}{}}
\@writefile{toc}{\contentsline {subsection}{\numberline {1.1}Contributions}{3}{subsection.1.1}\protected@file@percent }
\newlabel{sec:contrib}{{1.1}{3}{Contributions}{subsection.1.1}{}}
\newlabel{sec:contrib@cref}{{[subsection][1][1]1.1}{[1][3][]3}{}{}{}}
\@writefile{toc}{\contentsline {subsection}{\numberline {1.2}What ``pre-warmed'' means in this paper}{4}{subsection.1.2}\protected@file@percent }
\newlabel{sec:warm-meanings}{{1.2}{4}{What ``pre-warmed'' means in this paper}{subsection.1.2}{}}
\newlabel{sec:warm-meanings@cref}{{[subsection][2][1]1.2}{[1][4][]4}{}{}{}}
\@writefile{toc}{\contentsline {subsection}{\numberline {1.3}Outline}{4}{subsection.1.3}\protected@file@percent }
\@writefile{toc}{\contentsline {section}{\numberline {2}Mathematical Framework}{5}{section.2}\protected@file@percent }
\newlabel{sec:framework}{{2}{5}{Mathematical Framework}{section.2}{}}
\newlabel{sec:framework@cref}{{[section][2][]2}{[1][4][]5}{}{}{}}
\newlabel{def:package}{{2.1}{5}{Lake package}{theorem.2.1}{}}
\newlabel{def:package@cref}{{[theorem][1][2]2.1}{[1][5][]5}{}{}{}}
\newlabel{def:package-graph}{{2.2}{5}{Package graph}{theorem.2.2}{}}
\newlabel{def:package-graph@cref}{{[theorem][2][2]2.2}{[1][5][]5}{}{}{}}
\newlabel{def:manifest}{{2.3}{5}{Manifest}{theorem.2.3}{}}
\newlabel{def:manifest@cref}{{[theorem][3][2]2.3}{[1][5][]5}{}{}{}}
\newlabel{def:toolchain-compat}{{2.4}{5}{Toolchain compatibility}{theorem.2.4}{}}
\newlabel{def:toolchain-compat@cref}{{[theorem][4][2]2.4}{[1][5][]5}{}{}{}}
\newlabel{def:olean-cache}{{2.6}{5}{Olean cache}{theorem.2.6}{}}
\newlabel{def:olean-cache@cref}{{[theorem][6][2]2.6}{[1][5][]5}{}{}{}}
\newlabel{def:warm-states}{{2.7}{5}{Warm states}{theorem.2.7}{}}
\newlabel{def:warm-states@cref}{{[theorem][7][2]2.7}{[1][5][]5}{}{}{}}
\citation{mathlib4}
\citation{mathlib-wiki-shared}
\newlabel{def:cache-transfer}{{2.8}{6}{Cache transfer}{theorem.2.8}{}}
\newlabel{def:cache-transfer@cref}{{[theorem][8][2]2.8}{[1][5][]6}{}{}{}}
\@writefile{toc}{\contentsline {section}{\numberline {3}Volume III Postmortem}{6}{section.3}\protected@file@percent }
\newlabel{sec:postmortem}{{3}{6}{Volume III Postmortem}{section.3}{}}
\newlabel{sec:postmortem@cref}{{[section][3][]3}{[1][6][]6}{}{}{}}
\@writefile{toc}{\contentsline {subsection}{\numberline {3.1}The verdict matrix}{6}{subsection.3.1}\protected@file@percent }
\@writefile{toc}{\contentsline {subsection}{\numberline {3.2}Three-pronged proximate cause}{6}{subsection.3.2}\protected@file@percent }
\@writefile{toc}{\contentsline {paragraph}{Cause 1: per-topic clone repetition.}{6}{section*.2}\protected@file@percent }
\@writefile{toc}{\contentsline {paragraph}{Cause 2: \texttt  {master} branch dependency.}{6}{section*.3}\protected@file@percent }
\@writefile{toc}{\contentsline {paragraph}{Cause 3: toolchain string mismatch.}{6}{section*.4}\protected@file@percent }
\@writefile{toc}{\contentsline {subsection}{\numberline {3.3}Combined effect}{7}{subsection.3.3}\protected@file@percent }
\@writefile{toc}{\contentsline {section}{\numberline {4}Toolchain Compatibility}{7}{section.4}\protected@file@percent }
\newlabel{sec:toolchain-postmortem}{{4}{7}{Toolchain Compatibility}{section.4}{}}
\newlabel{sec:toolchain-postmortem@cref}{{[section][4][]4}{[1][7][]7}{}{}{}}
\newlabel{thm:toolchain-coherence}{{4.1}{7}{Toolchain coherence is necessary}{theorem.4.1}{}}
\newlabel{thm:toolchain-coherence@cref}{{[theorem][1][4]4.1}{[1][7][]7}{}{}{}}
\newlabel{cor:vol3-cannot-build}{{4.2}{7}{Volume III could not build}{theorem.4.2}{}}
\newlabel{cor:vol3-cannot-build@cref}{{[theorem][2][4]4.2}{[1][7][]7}{}{}{}}
\@writefile{toc}{\contentsline {subsection}{\numberline {4.1}The Volume IV fix}{7}{subsection.4.1}\protected@file@percent }
\newlabel{thm:vol4-coherent}{{4.4}{7}{Volume IV is toolchain-coherent}{theorem.4.4}{}}
\newlabel{thm:vol4-coherent@cref}{{[theorem][4][4]4.4}{[1][7][]7}{}{}{}}
\@writefile{toc}{\contentsline {section}{\numberline {5}Cache Transfer Protocol}{8}{section.5}\protected@file@percent }
\newlabel{sec:transfer}{{5}{8}{Cache Transfer Protocol}{section.5}{}}
\newlabel{sec:transfer@cref}{{[section][5][]5}{[1][7][]8}{}{}{}}
\@writefile{toc}{\contentsline {subsection}{\numberline {5.1}The transfer operation}{8}{subsection.5.1}\protected@file@percent }
\newlabel{rem:transfer-correctness}{{5.1}{8}{Transfer correctness and idempotence}{theorem.5.1}{}}
\newlabel{rem:transfer-correctness@cref}{{[theorem][1][5]5.1}{[1][8][]8}{}{}{}}
\@writefile{toc}{\contentsline {subsection}{\numberline {5.2}What was transferred}{8}{subsection.5.2}\protected@file@percent }
\@writefile{toc}{\contentsline {subsection}{\numberline {5.3}The reproducibility seal}{8}{subsection.5.3}\protected@file@percent }
\newlabel{def:reprod-seal}{{5.2}{8}{Reproducibility seal}{theorem.5.2}{}}
\newlabel{def:reprod-seal@cref}{{[theorem][2][5]5.2}{[1][8][]8}{}{}{}}
\citation{actions-cache}
\citation{mathlib-wiki-deps}
\newlabel{thm:seal-stability}{{5.3}{9}{Seal stability under transfer}{theorem.5.3}{}}
\newlabel{thm:seal-stability@cref}{{[theorem][3][5]5.3}{[1][8][]9}{}{}{}}
\@writefile{toc}{\contentsline {section}{\numberline {6}The CI Workflow}{9}{section.6}\protected@file@percent }
\newlabel{sec:ci-workflow}{{6}{9}{The CI Workflow}{section.6}{}}
\newlabel{sec:ci-workflow@cref}{{[section][6][]6}{[1][9][]9}{}{}{}}
\@writefile{toc}{\contentsline {subsection}{\numberline {6.1}Design constraints}{9}{subsection.6.1}\protected@file@percent }
\@writefile{toc}{\contentsline {subsection}{\numberline {6.2}Specification}{9}{subsection.6.2}\protected@file@percent }
\@writefile{toc}{\contentsline {subsection}{\numberline {6.3}Why this works}{10}{subsection.6.3}\protected@file@percent }
\newlabel{thm:ci-warm}{{6.1}{10}{CI-warm closure}{theorem.6.1}{}}
\newlabel{thm:ci-warm@cref}{{[theorem][1][6]6.1}{[1][10][]10}{}{}{}}
\citation{lean-action}
\citation{elan}
\citation{lean4-doc}
\citation{vol3-verdicts}
\citation{vol2-part2}
\citation{rasekh-elem-topos}
\@writefile{toc}{\contentsline {subsection}{\numberline {6.4}The lean-action stub}{11}{subsection.6.4}\protected@file@percent }
\@writefile{toc}{\contentsline {section}{\numberline {7}Downstream Use}{11}{section.7}\protected@file@percent }
\newlabel{sec:downstream}{{7}{11}{Downstream Use}{section.7}{}}
\newlabel{sec:downstream@cref}{{[section][7][]7}{[1][11][]11}{}{}{}}
\@writefile{toc}{\contentsline {subsection}{\numberline {7.1}Direct dependants}{11}{subsection.7.1}\protected@file@percent }
\@writefile{toc}{\contentsline {subsection}{\numberline {7.2}Dependency graph}{12}{subsection.7.2}\protected@file@percent }
\@writefile{toc}{\contentsline {subsection}{\numberline {7.3}Volume IV without this infrastructure}{12}{subsection.7.3}\protected@file@percent }
\@writefile{toc}{\contentsline {section}{\numberline {8}Empirical Validation}{12}{section.8}\protected@file@percent }
\newlabel{sec:empirical}{{8}{12}{Empirical Validation}{section.8}{}}
\newlabel{sec:empirical@cref}{{[section][8][]8}{[1][12][]12}{}{}{}}
\@writefile{toc}{\contentsline {subsection}{\numberline {8.1}The validation file}{12}{subsection.8.1}\protected@file@percent }
\@writefile{toc}{\contentsline {subsection}{\numberline {8.2}The empirical contract}{13}{subsection.8.2}\protected@file@percent }
\@writefile{toc}{\contentsline {section}{\numberline {9}Haskell Support Code}{13}{section.9}\protected@file@percent }
\newlabel{sec:haskell}{{9}{13}{Haskell Support Code}{section.9}{}}
\newlabel{sec:haskell@cref}{{[section][9][]9}{[1][13][]13}{}{}{}}
\@writefile{toc}{\contentsline {subsection}{\numberline {9.1}Module layout}{13}{subsection.9.1}\protected@file@percent }
\@writefile{toc}{\contentsline {subsection}{\numberline {9.2}Sample output}{14}{subsection.9.2}\protected@file@percent }
\@writefile{toc}{\contentsline {section}{\numberline {10}Results}{14}{section.10}\protected@file@percent }
\newlabel{sec:results}{{10}{14}{Results}{section.10}{}}
\newlabel{sec:results@cref}{{[section][10][]10}{[1][14][]14}{}{}{}}
\@writefile{toc}{\contentsline {subsection}{\numberline {10.1}Cache transfer outcome}{14}{subsection.10.1}\protected@file@percent }
\@writefile{toc}{\contentsline {subsection}{\numberline {10.2}Olean cache outcome (empirical)}{15}{subsection.10.2}\protected@file@percent }
\@writefile{toc}{\contentsline {subsection}{\numberline {10.3}The empirical \texttt  {lake build} test}{15}{subsection.10.3}\protected@file@percent }
\@writefile{toc}{\contentsline {subsection}{\numberline {10.4}Status table}{15}{subsection.10.4}\protected@file@percent }
\citation{reservoir}
\@writefile{toc}{\contentsline {section}{\numberline {11}Discussion}{16}{section.11}\protected@file@percent }
\newlabel{sec:discussion}{{11}{16}{Discussion}{section.11}{}}
\newlabel{sec:discussion@cref}{{[section][11][]11}{[1][15][]16}{}{}{}}
\@writefile{toc}{\contentsline {subsection}{\numberline {11.1}What is genuinely new}{16}{subsection.11.1}\protected@file@percent }
\@writefile{toc}{\contentsline {subsection}{\numberline {11.2}Limitations}{16}{subsection.11.2}\protected@file@percent }
\@writefile{toc}{\contentsline {subsection}{\numberline {11.3}Alternative designs considered}{16}{subsection.11.3}\protected@file@percent }
\@writefile{toc}{\contentsline {section}{\numberline {12}Conclusion and Future Work}{17}{section.12}\protected@file@percent }
\newlabel{sec:conclusion}{{12}{17}{Conclusion and Future Work}{section.12}{}}
\newlabel{sec:conclusion@cref}{{[section][12][]12}{[1][17][]17}{}{}{}}
\@writefile{toc}{\contentsline {subsection}{\numberline {12.1}Sufficient conditions for downstream use}{17}{subsection.12.1}\protected@file@percent }
\@writefile{toc}{\contentsline {subsection}{\numberline {12.2}Future work}{18}{subsection.12.2}\protected@file@percent }
\@writefile{toc}{\contentsline {section}{\numberline {A}The full \texttt  {lean-cache.yml} workflow}{18}{appendix.A}\protected@file@percent }
\newlabel{app:full-yaml}{{A}{18}{The full \texorpdfstring {\texttt {lean-cache.yml}}{lean-cache.yml} workflow}{appendix.A}{}}
\newlabel{app:full-yaml@cref}{{[section][1][]A}{[1][18][]18}{}{}{}}
\@writefile{toc}{\contentsline {section}{\numberline {B}The \texttt  {InfraMathlibCache.lean} validation file}{19}{appendix.B}\protected@file@percent }
\newlabel{app:lean-validation}{{B}{19}{The \texorpdfstring {\texttt {InfraMathlibCache.lean}}{InfraMathlibCache.lean} validation file}{appendix.B}{}}
\newlabel{app:lean-validation@cref}{{[section][2][]B}{[1][19][]19}{}{}{}}
\bibcite{vol3}{1}
\bibcite{vol2-part2}{2}
\bibcite{mathlib4}{3}
\bibcite{mathlib-wiki-deps}{4}
\bibcite{mathlib-wiki-shared}{5}
\@writefile{toc}{\contentsline {section}{\numberline {C}The Volume IV Lake manifest}{20}{appendix.C}\protected@file@percent }
\newlabel{app:manifest}{{C}{20}{The Volume IV Lake manifest}{appendix.C}{}}
\newlabel{app:manifest@cref}{{[section][3][]C}{[1][20][]20}{}{}{}}
\bibcite{lean-action}{6}
\bibcite{elan}{7}
\bibcite{actions-cache}{8}
\bibcite{rasekh-elem-topos}{9}
\bibcite{vol3-verdicts}{10}
\bibcite{lean4-doc}{11}
\bibcite{reservoir}{12}
\bibcite{vol4-knowledge-base}{13}
\gdef \@abspage@last{21}

exec
/usr/local/bin/zsh -lc "pdftotext -layout papers/latex/infra-mathlib-cache.pdf - 2>/dev/null | rg -n 'Theorem [0-9]+\\.[0-9]+ captures|Theorem [0-9]+\\.[0-9]+ is strict|Theorem [0-9]+\\.[0-9]+ the package graph|Theorem [0-9]+\\.[0-9]+\\)|Definition [0-9]+\\.[0-9]+'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
197:three theorems (Theorem 4.1, Theorem 5.3, Theorem 6.1) over this vocabulary, and because
204:Definition 2.1 (Lake package). A Lake package is a tuple P = (name, url, rev, toolchain)
208:Definition 2.2 (Package graph). A package graph is a directed acyclic graph G = (V, E)
212:Definition 2.3 (Manifest). The Lake manifest of a package graph G is the function manifest(G) :
216:   Theorem 2.3 captures exactly the information stored in lake-manifest.json: name and
220:Definition 2.4 (Toolchain compatibility). Two packages P1 , P2 ∈ V are toolchain-compatible
224:Remark 2.5. Theorem 2.4 is strict: Lean’s elan does not admit string-level approximation.
229:Definition 2.6 (Olean cache). For a package P with source files FP = {f1 , . . . , fn }, the
234:Definition 2.7 (Warm states). Let G be a package graph with root P0 . We say G is:
243:Definition 2.8 (Cache transfer). A cache transfer from project A to project B at depth P
315:By Theorem 2.4 the package graph is globally toolchain-coherent.
368:Definition 5.2 (Reproducibility seal). The reproducibility seal of a Lake project at a given
609:      (Theorem 2.1, Theorem 2.2); pretty-printer.
709:  • the formalisation of source-warm/olean-warm/CI-warm as distinct states (Theorem 2.7);
710:  • the seal-stability theorem (Theorem 5.3) that justifies Phase 1’s bit-for-bit copy as an
777:  2. the toolchain pins agree (Theorem 4.4);
803:diagnostic we now treat as Theorem 4.2).

exec
/usr/local/bin/zsh -lc "rg -n '\\\\Cref\\{(def:|rem:|cor:)|\\\\ref\\{(def:|rem:|cor:)' papers/latex/infra-mathlib-cache.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
exec
/usr/local/bin/zsh -lc "sed -n '700,1135p' papers/latex/infra-mathlib-cache.log" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
325:\Cref{def:manifest} captures exactly the information stored in
340:\Cref{def:toolchain-compat} is strict: Lean's elan does not
490:\Cref{cor:vol3-cannot-build} is the formal reason the Volume III
501:\Cref{def:toolchain-compat} the package graph is globally
508:\Cref{def:toolchain-compat}.
583:\Cref{def:warm-states}.
606:operation of \Cref{def:cache-transfer}.
610:By \Cref{rem:transfer-correctness} the transfer operation
903:(\Cref{def:package}, \Cref{def:package-graph}); pretty-printer.
966:\Cref{def:warm-states}.
1031:distinct states (\Cref{def:warm-states});
1169:treat as \Cref{cor:vol3-cannot-build}).

 succeeded in 0ms:

(/usr/local/texlive/2026/texmf-dist/tex/generic/iftex/ifvtex.sty
Package: ifvtex 2019/10/25 v1.7 ifvtex legacy package. Use iftex instead.
)
\Gm@cnth=\count340
\Gm@cntv=\count341
\c@Gm@tempcnt=\count342
\Gm@bindingoffset=\dimen291
\Gm@wd@mp=\dimen292
\Gm@odd@mp=\dimen293
\Gm@even@mp=\dimen294
\Gm@layoutwidth=\dimen295
\Gm@layoutheight=\dimen296
\Gm@layouthoffset=\dimen297
\Gm@layoutvoffset=\dimen298
\Gm@dimlist=\toks42
)
(/usr/local/texlive/2026/texmf-dist/tex/latex/everypage/everypage.sty
Package: everypage 2020/10/17 R2.0b Hooks to run on every page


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

)
\c@theorem=\count343
LaTeX Font Info:    Trying to load font information for T1+lmr on input line 11
6.
 (/usr/local/texlive/2026/texmf-dist/tex/latex/lm/t1lmr.fd
File: t1lmr.fd 2015/05/01 v1.6.1 Font defs for Latin Modern
)
(/usr/local/texlive/2026/texmf-dist/tex/latex/l3backend/l3backend-pdftex.def
File: l3backend-pdftex.def 2025-10-09 L3 backend support: PDF output (pdfTeX)
\l__color_backend_stack_int=\count344
)
(./infra-mathlib-cache.aux)
\openout1 = `infra-mathlib-cache.aux'.

LaTeX Font Info:    Checking defaults for OML/cmm/m/it on input line 116.
LaTeX Font Info:    ... okay on input line 116.
LaTeX Font Info:    Checking defaults for OMS/cmsy/m/n on input line 116.
LaTeX Font Info:    ... okay on input line 116.
LaTeX Font Info:    Checking defaults for OT1/cmr/m/n on input line 116.
LaTeX Font Info:    ... okay on input line 116.
LaTeX Font Info:    Checking defaults for T1/cmr/m/n on input line 116.
LaTeX Font Info:    ... okay on input line 116.
LaTeX Font Info:    Checking defaults for TS1/cmr/m/n on input line 116.
LaTeX Font Info:    ... okay on input line 116.
LaTeX Font Info:    Checking defaults for OMX/cmex/m/n on input line 116.
LaTeX Font Info:    ... okay on input line 116.
LaTeX Font Info:    Checking defaults for U/cmr/m/n on input line 116.
LaTeX Font Info:    ... okay on input line 116.
LaTeX Font Info:    Checking defaults for PD1/pdf/m/n on input line 116.
LaTeX Font Info:    ... okay on input line 116.
LaTeX Font Info:    Checking defaults for PU/pdf/m/n on input line 116.
LaTeX Font Info:    ... okay on input line 116.

(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
\scratchcounter=\count345
\scratchdimen=\dimen299
\scratchbox=\box68
\nofMPsegments=\count346
\nofMParguments=\count347
\everyMPshowfont=\toks43
\MPscratchCnt=\count348
\MPscratchDim=\dimen300
\MPnumerator=\count349
\makeMPintoPDFobject=\count350
\everyMPtoPDFconversion=\toks44
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
Package: epstopdf-base 2020-01-24 v2.11 Base part for package epstopdf
Package epstopdf-base Info: Redefining graphics rule for `.eps' on input line 4
85.

(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg
File: epstopdf-sys.cfg 2010/07/13 v1.3 Configuration of (r)epstopdf for TeX Liv
e
))
Package hyperref Info: Link coloring OFF on input line 116.

(./infra-mathlib-cache.out) (./infra-mathlib-cache.out)
\@outlinefile=\write4
\openout4 = `infra-mathlib-cache.out'.

\c@lstlisting=\count351

*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
*geometry* verbose mode - [ preamble ] result:
* driver: pdftex
* paper: <default>
* layout: <same size as paper>
* layoutoffset:(h,v)=(0.0pt,0.0pt)
* modes: 
* h-part:(L,W,R)=(72.26999pt, 469.75502pt, 72.26999pt)
* v-part:(T,H,B)=(72.26999pt, 650.43001pt, 72.26999pt)
* \paperwidth=614.295pt
* \paperheight=794.96999pt
* \textwidth=469.75502pt
* \textheight=650.43001pt
* \oddsidemargin=0.0pt
* \evensidemargin=0.0pt
* \topmargin=-37.0pt
* \headheight=12.0pt
* \headsep=25.0pt
* \topskip=12.0pt
* \footskip=30.0pt
* \marginparwidth=44.0pt
* \marginparsep=10.0pt
* \columnsep=10.0pt
* \skip\footins=10.8pt plus 4.0pt minus 2.0pt
* \hoffset=0.0pt
* \voffset=0.0pt
* \mag=1000
* \@twocolumnfalse
* \@twosidefalse
* \@mparswitchfalse
* \@reversemarginfalse
* (1in=72.27pt=25.4mm, 1cm=28.453pt)

LaTeX Font Info:    Trying to load font information for OT1+lmr on input line 1
18.
(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/ot1lmr.fd
File: ot1lmr.fd 2015/05/01 v1.6.1 Font defs for Latin Modern
)
LaTeX Font Info:    Trying to load font information for OML+lmm on input line 1
18.

(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/omllmm.fd
File: omllmm.fd 2015/05/01 v1.6.1 Font defs for Latin Modern
)
LaTeX Font Info:    Trying to load font information for OMS+lmsy on input line 
118.

(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/omslmsy.fd
File: omslmsy.fd 2015/05/01 v1.6.1 Font defs for Latin Modern
)
LaTeX Font Info:    Trying to load font information for OMX+lmex on input line 
118.

(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/omxlmex.fd
File: omxlmex.fd 2015/05/01 v1.6.1 Font defs for Latin Modern
)
LaTeX Font Info:    External font `lmex10' loaded for size
(Font)              <14.4> on input line 118.
LaTeX Font Info:    External font `lmex10' loaded for size
(Font)              <10> on input line 118.
LaTeX Font Info:    External font `lmex10' loaded for size
(Font)              <7> on input line 118.
LaTeX Font Info:    Trying to load font information for U+msa on input line 118
.

(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd
File: umsa.fd 2013/01/14 v3.01 AMS symbols A
)
LaTeX Font Info:    Trying to load font information for U+msb on input line 118
.

(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd
File: umsb.fd 2013/01/14 v3.01 AMS symbols B
)
LaTeX Font Info:    Trying to load font information for T1+lmtt on input line 1
18.

(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/t1lmtt.fd
File: t1lmtt.fd 2015/05/01 v1.6.1 Font defs for Latin Modern
)
(./infra-mathlib-cache.toc
LaTeX Font Info:    External font `lmex10' loaded for size
(Font)              <12> on input line 2.
LaTeX Font Info:    External font `lmex10' loaded for size
(Font)              <8> on input line 2.
LaTeX Font Info:    External font `lmex10' loaded for size
(Font)              <6> on input line 2.
LaTeX Font Info:    Trying to load font information for T1+lmss on input line 6
.

(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/t1lmss.fd
File: t1lmss.fd 2015/05/01 v1.6.1 Font defs for Latin Modern
) [1{/usr/local/texlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}{/usr
/local/texlive/2026/texmf-dist/fonts/enc/dvips/lm/lm-ec.enc}

{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/lm/lm-mathsy.enc}] [2]
LaTeX Font Info:    Font shape `T1/lmtt/bx/n' in size <12> not available
(Font)              Font shape `T1/lmtt/b/n' tried instead on input line 46.
)
\tf@toc=\write5
\openout5 = `infra-mathlib-cache.toc'.

LaTeX Font Info:    External font `lmex10' loaded for size
(Font)              <5> on input line 172.

Overfull \hbox (42.28859pt too wide) in paragraph at lines 176--184
[]\T1/lmr/m/n/12 This is the first of three cross-cutting in-fras-truc-ture pa-
pers for Vol-ume IV (\T1/lmtt/m/n/12 infra-mathlib-cache\T1/lmr/m/n/12 ,
 []


Overfull \hbox (47.28886pt too wide) in paragraph at lines 190--195
[]\T1/lmr/m/n/12 A \T1/lmr/m/it/12 cache trans-fer pro-to-col \T1/lmr/m/n/12 (S
ec-tion []5[]) that phys-i-cally copies the \T1/lmtt/m/n/12 lean/.lake/packages
/mathlib/
 []


Overfull \hbox (65.14813pt too wide) in paragraph at lines 202--209
\T1/lmr/m/n/12 in-stal-la-tion and op-tional in-vo-ca-tion of \T1/lmtt/m/n/12 l
ake exe cache get\T1/lmr/m/n/12 , and falling back to \T1/lmtt/m/n/12 actions/c
ache@v4
 []

[3]
Overfull \hbox (60.31459pt too wide) in paragraph at lines 237--240
[]\T1/lmr/m/n/12 The Math-lib source tree (the \T1/lmtt/m/n/12 Mathlib/ \T1/lmr
/m/n/12 di-rec-tory of \T1/lmtt/m/n/12 leanprover-community/mathlib4\T1/lmr/m/n
/12 )
 []


Overfull \hbox (16.24579pt too wide) in paragraph at lines 241--246
[]\T1/lmr/m/n/12 The Math-lib pre-com-piled \T1/lmtt/m/n/12 .olean \T1/lmr/m/n/
12 files are present in $\T1/lmtt/m/n/12 .lake / packages / mathlib /
 []


Overfull \hbox (34.84857pt too wide) in paragraph at lines 252--259
\T1/lmr/m/n/12 530MB on disk is dom-i-nated by \T1/lmtt/m/n/12 .git \T1/lmr/m/n
/12 his-tory and \T1/lmtt/m/n/12 Mathlib/ \T1/lmr/m/n/12 source files, with the
 \T1/lmtt/m/n/12 .lake/build/lib/
 []

[4]
LaTeX Font Info:    Trying to load font information for OT1+lmss on input line 
290.
 (/usr/local/texlive/2026/texmf-dist/tex/latex/lm/ot1lmss.fd
File: ot1lmss.fd 2015/05/01 v1.6.1 Font defs for Latin Modern
)
Overfull \hbox (17.654pt too wide) in paragraph at lines 317--323
[]\T1/lmr/bx/n/12 Definition 2.3 \T1/lmr/m/n/12 (Man-i-fest)\T1/lmr/bx/n/12 . [
]\T1/lmr/m/n/12 The \T1/lmr/m/it/12 Lake man-i-fest \T1/lmr/m/n/12 of a pack-ag
e graph $\OML/lmm/m/it/12 G$ \T1/lmr/m/n/12 is the func-tion $[]\OT1/lmr/m/n/12
 (\OML/lmm/m/it/12 G\OT1/lmr/m/n/12 ) :
 []

LaTeX Font Info:    Trying to load font information for TS1+lmr on input line 3
64.
(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/ts1lmr.fd
File: ts1lmr.fd 2015/05/01 v1.6.1 Font defs for Latin Modern
) [5{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/lm/lm-rm.enc}{/usr/loca
l/texlive/2026/texmf-dist/fonts/enc/dvips/lm/lm-mathit.enc}{/usr/local/texlive/
2026/texmf-dist/fonts/enc/dvips/lm/lm-ts1.enc}]
Overfull \hbox (16.29051pt too wide) in paragraph at lines 406--413
[]\T1/lmr/m/n/12 The four af-fected topic shad-ows were OQ1 (\T1/lmtt/m/n/12 le
an/oq1-coalgebraic-zeta-2k/Zeta2k.lean\T1/lmr/m/n/12 ,
 []


Overfull \hbox (23.13062pt too wide) in paragraph at lines 427--434
[][]\T1/lmtt/m/n/12 require mathlib from git "..." @ "master"[]\T1/lmr/m/n/12 .
 \T1/lmtt/m/n/12 master \T1/lmr/m/n/12 of \T1/lmtt/m/n/12 leanprover-community/
mathlib4
 []


Overfull \hbox (9.40169pt too wide) in paragraph at lines 435--441
 []\T1/lmr/bx/n/12 Cause 3: toolchain string mis-match.[] \T1/lmr/m/n/12 Vol-um
e III's \T1/lmtt/m/n/12 lean-toolchain \T1/lmr/m/n/12 pinned $\T1/lmtt/m/n/12 l
eanprover /
 []

[6{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/lm/lm-mathex.enc}]
Overfull \hbox (23.98111pt too wide) in paragraph at lines 480--487
[]\T1/lmr/bx/n/12 Corollary 4.2 \T1/lmr/m/n/12 (Vol-ume III could not build)\T1
/lmr/bx/n/12 . []\T1/lmr/m/it/12 Vol-ume III's \T1/lmtt/m/it/12 lean-toolchain 
\T1/lmr/m/it/12 pinned $\T1/lmtt/m/it/12 leanprover /
 []

[7]
Overfull \hbox (27.03754pt too wide) in paragraph at lines 566--571
[]\T1/lmr/m/n/12 Mathlib's own \T1/lmtt/m/n/12 lake-manifest.json \T1/lmr/m/n/1
2 pin-ning \T1/lmtt/m/n/12 plausible\T1/lmr/m/n/12 , \T1/lmtt/m/n/12 LeanSearch
Client\T1/lmr/m/n/12 , \T1/lmtt/m/n/12 importGraph\T1/lmr/m/n/12 ,
 []


Overfull \hbox (42.31287pt too wide) in paragraph at lines 575--581
\T1/lmr/m/it/12 chore(LinearAlgebra/Projection): re-name $\T1/lmtt/m/it/12 Subm
odule . linearProjOfIsCompl$ \T1/lmr/m/it/12 to $\T1/lmtt/m/it/12 Submodule .
 []

[8]
LaTeX Font Info:    Trying to load font information for TS1+lmtt on input line 
653.
 (/usr/local/texlive/2026/texmf-dist/tex/latex/lm/ts1lmtt.fd
File: ts1lmtt.fd 2015/05/01 v1.6.1 Font defs for Latin Modern
) [9]
Overfull \hbox (13.48418pt too wide) in paragraph at lines 697--704
\T1/lmtt/m/it/12 lean/lean-toolchain\T1/lmr/m/it/12 , \T1/lmtt/m/it/12 actions/
cache@v4 \T1/lmr/m/it/12 re-stores the pre-vi-ous run's \T1/lmtt/m/it/12 lean/.
lake/packages
 []


Overfull \hbox (20.03482pt too wide) in paragraph at lines 711--721
\T1/lmr/m/n/12 plies iden-tity of the key. The \T1/lmtt/m/n/12 actions/cache@v4
 \T1/lmr/m/n/12 ac-tion re-stores the saved \T1/lmtt/m/n/12 lean/.lake/packages

 []

[10]
Overfull \hbox (0.7528pt too wide) in paragraph at lines 767--772
[]\T1/lmr/m/n/12 The Vol-ume IV topic \T1/lmtt/m/n/12 oq3-directed-univalence \
T1/lmr/m/n/12 pro-duces
 []


Overfull \hbox (5.26088pt too wide) in paragraph at lines 773--782
[]\T1/lmr/m/n/12 The Vol-ume IV topic \T1/lmtt/m/n/12 oq5-langlands-topos \T1/l
mr/m/n/12 re-quires $\T1/lmtt/m/n/12 Mathlib .
 []


Overfull \hbox (10.2163pt too wide) in paragraph at lines 783--789
\T1/lmr/m/n/12 rather than Lean, the com-par-i-son be-tween the agda/cubical $\
T1/lmtt/m/n/12 Cubical . HITs . CauchyReals$
 []


Overfull \hbox (32.61267pt too wide) in paragraph at lines 790--796
\T1/lmr/m/n/12 brary by con-struc-tion. Its \T1/lmtt/m/n/12 lakefile.lean \T1/l
mr/m/n/12 re-quires Math-lib for \T1/lmtt/m/n/12 Mathlib.ModelTheory.Basic
 []

[11]
LaTeX Font Info:    Font shape `T1/lmtt/bx/n' in size <10.95> not available
(Font)              Font shape `T1/lmtt/b/n' tried instead on input line 842.
 [12]
Overfull \hbox (60.57677pt too wide) in paragraph at lines 857--866
\T1/lmr/m/n/12 ial. Its in-fras-truc-ture con-tent is not: com-pil-ing it re-qu
ires a suc-cess-ful \T1/lmtt/m/n/12 import Mathlib.Data.Nat.Basic
 []

[13]
Overfull \hbox (4.0683pt too wide) in paragraph at lines 906--908
[]\T1/lmtt/m/n/12 src/infra-mathlib-cache/Proofs.hs\T1/lmr/m/n/12 : hand-checke
d cor-re-spon-dence be-tween Haskell
 []

[14]
LaTeX Font Info:    Font shape `T1/lmtt/bx/n' in size <14.4> not available
(Font)              Font shape `T1/lmtt/b/n' tried instead on input line 968.
 [15]
Overfull \hbox (5.2006pt too wide) in paragraph at lines 1030--1032
[]\T1/lmr/m/n/12 the for-mal-i-sa-tion of source-warm/olean-warm/CI-warm as dis
-tinct states (The-o-rem []2.7[]); 
 []


Overfull \hbox (8.39973pt too wide) in paragraph at lines 1056--1060
[]\T1/lmr/m/n/12 The first GitHub Ac-tions CI run on the \T1/lmtt/m/n/12 main \
T1/lmr/m/n/12 branch will pop-u-late the \T1/lmtt/m/n/12 actions/cache@v4
 []


Overfull \hbox (5.23062pt too wide) in paragraph at lines 1065--1081
[]\T1/lmr/m/n/12 Pinning to \T1/lmtt/m/n/12 leanprover-community/mathlib4@v4.30
.0 \T1/lmr/m/n/12 (a re-lease tag,
 []

[16]
Overfull \hbox (31.23439pt too wide) in paragraph at lines 1116--1126
\T1/lmr/m/n/12 This pa-per has doc-u-mented the en-gi-neer-ing layer that con-v
erts Vol-ume III's fre-quent infrastructure-
 []

[17]
LaTeX Font Info:    Font shape `T1/lmtt/bx/n' in size <17.28> not available
(Font)              Font shape `T1/lmtt/b/n' tried instead on input line 1173.
 [18] [19]
Underfull \hbox (badness 10000) in paragraph at lines 1316--1319
[]\T1/lmr/m/n/12 The math-lib Com-mu-nity. \T1/lmr/m/it/12 Us-ing math-lib4 as 
a de-pen-dency\T1/lmr/m/n/12 . Math-
 []


Underfull \hbox (badness 10000) in paragraph at lines 1316--1319
\T1/lmr/m/n/12 lib4 Wiki. []$\T1/lmtt/m/n/12 https : / / github . com / leanpro
ver-[]community / mathlib4 / wiki /
 []


Underfull \hbox (badness 3482) in paragraph at lines 1321--1325
[]\T1/lmr/m/n/12 The math-lib Com-mu-nity. \T1/lmr/m/it/12 Project setup: glob-
ally shared math-lib in-stal-la-tion\T1/lmr/m/n/12 .
 []


Underfull \hbox (badness 10000) in paragraph at lines 1321--1325
\T1/lmr/m/n/12 Math-lib4 Wiki. []$\T1/lmtt/m/n/12 https : / / github . com / le
anprover-[]community / mathlib4 / wiki /
 []

[20]
Underfull \hbox (badness 3815) in paragraph at lines 1349--1352
[]\T1/lmr/m/n/12 leanprover. \T1/lmr/m/it/12 Man-ag-ing Toolchains with Elan\T1
/lmr/m/n/12 . Lean Ref-er-ence Man-ual. []$\T1/lmtt/m/n/12 https :
 []


Underfull \hbox (badness 10000) in paragraph at lines 1349--1352
\T1/lmtt/m/n/12 / / lean-[]lang . org / doc / reference / latest / Build-[]Tool
s-[]and-[]Distribution /
 []

[21] (./infra-mathlib-cache.aux)
 ***********
LaTeX2e <2025-11-01>
L3 programming layer <2026-01-19>
 ***********
Package rerunfilecheck Info: File `infra-mathlib-cache.out' has not changed.
(rerunfilecheck)             Checksum: 33F7D91693D0F79C3862C2E4A2AE305B;7299.
 ) 
Here is how much of TeX's memory you used:
 26244 strings out of 467525

exec
/usr/local/bin/zsh -lc "sed -n '175,260p;315,345p;480,515p;580,616p;895,910p;1026,1035p;1130,1170p' papers/latex/infra-mathlib-cache.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:

This is the first of three cross-cutting infrastructure papers for
Volume IV (\texttt{infra-mathlib-cache},
\texttt{infra-cauchy-reals}, \texttt{infra-comparison-lemmas}); see
\cite{vol4-knowledge-base} for the project-level briefing.
Volume IV's stated mission is to attack the open problems of Volume
III rather than to formulate them; that goal cannot be reached unless
the build environment becomes deterministic, fast, and reproducible.
The present paper specifies and validates the engineering layer.

\subsection{Contributions}
\label{sec:contrib}

The contributions of this paper are:
\begin{enumerate}
\item A \emph{cache transfer protocol}
(\Cref{sec:transfer}) that physically copies the
\texttt{lean/.lake/packages/mathlib/} directory of Volume III into
Volume IV's working tree at Phase 1 setup, eliminating the network
clone step altogether for local builds.

\item A \emph{toolchain re-pinning argument}
(\Cref{sec:toolchain-postmortem}) that explains the
\texttt{v4.13.0}/\texttt{v4.30.0-rc2} mismatch identified by codex
in the Volume III verdicts, why it makes Mathlib master uncloneable
without coordinated re-pinning, and the fix.

\item A \emph{CI workflow}
(\Cref{sec:ci-workflow}) at
\path{.github/workflows/lean-cache.yml} keyed on
\path{lean/lake-manifest.json}, using the official
\texttt{leanprover/lean-action} v1 to handle elan installation and
optional invocation of \texttt{lake exe cache get}, and falling
back to \texttt{actions/cache@v4} for olean reuse across runs.

\item A \emph{Lean validation file}
\texttt{lean/InfraMathlibCache.lean} containing a small theorem
that imports a Mathlib lemma; the statement is mathematically
trivial (\texttt{cache\_works : 2 + 2 = 4 := by rfl}), but the act
of compiling it through Mathlib's import surface is the cache's
empirical existence proof.

\item An auxiliary \emph{Haskell utility layer}
(\Cref{sec:haskell}) providing a pretty-printer for resolved Lake
package graphs; this layer is required by the Volume IV pipeline
and is not part of the main infrastructure contribution.

\item A \emph{postmortem} (\Cref{sec:postmortem}) of the Volume III
infrastructure failure, decomposing it into three independent
proximate causes (per-topic clone repetition, \texttt{master}-branch
drift, toolchain string mismatch) and showing that breaking the
first by sharing the cache, the second by pinning the manifest,
and the third by re-pinning the toolchain together suffice.
\end{enumerate}

\subsection{What ``pre-warmed'' means in this paper}
\label{sec:warm-meanings}

The phrase \emph{pre-warmed} is overloaded in the Lean community.
We distinguish three senses:

\begin{description}
\item[Source-warm.] The Mathlib source tree (the \texttt{Mathlib/}
directory of \texttt{leanprover-community/mathlib4}) is present
on disk. No network clone is needed.

\item[Olean-warm.] The Mathlib precompiled \texttt{.olean} files
are present in
\path{.lake/packages/mathlib/.lake/build/lib/}. Importing any
Mathlib module compiles instantly because the cached olean is
loaded directly.

\item[CI-warm.] The CI runner has restored the olean cache via
\texttt{actions/cache@v4} and a successful build can be
reproduced without invoking \texttt{lake exe cache get}.
\end{description}

The cache transferred at Phase 1 of Volume IV is \emph{source-warm}
at transfer time: the 530\,MB on disk is dominated by \texttt{.git}
history and \texttt{Mathlib/} source files, with the
\texttt{.lake/build/lib/} directory empty. \Cref{sec:results}
reports the empirical transition source-warm $\to$ olean-warm via
\texttt{lake exe cache get} and the subsequent CI-warm closure via
\texttt{actions/cache@v4}.

\subsection{Outline}
\begin{definition}[Manifest]
\label{def:manifest}
The \emph{Lake manifest} of a package graph $G$ is the function
$\mathsf{manifest}(G) : V \to \mathsf{Hash}$ sending each package
$P \in V$ to its $\mathsf{rev}$ field. We write
$\mathsf{manifest}(G) = \mathsf{manifest}(G')$ iff the underlying
package sets are equal as elements of $\mathsf{String}$ and the
hashes agree pointwise.
\end{definition}

\Cref{def:manifest} captures exactly the information stored in
\texttt{lake-manifest.json}: name and revision per package. The
file does not store toolchain pins; those live in
\texttt{lean-toolchain} alongside each package and are imposed by
\texttt{elan}.

\begin{definition}[Toolchain compatibility]
\label{def:toolchain-compat}
Two packages $P_1, P_2 \in V$ are \emph{toolchain-compatible} if
$P_1.\mathsf{toolchain} = P_2.\mathsf{toolchain}$ as strings. A
package graph $G$ is \emph{globally toolchain-coherent} if all
$P \in V$ are pairwise toolchain-compatible.
\end{definition}

\begin{remark}
\Cref{def:toolchain-compat} is strict: Lean's elan does not
admit string-level approximation. The strings \texttt{v4.13.0} and
\texttt{v4.30.0-rc2} denote two distinct Lean compilers, separated
by roughly seventeen minor releases, with incompatible kernels and
ABIs. Their string difference is precisely the source of the
incompatibility.
Volume III's \texttt{lean-toolchain} pinned
\path{leanprover/lean4:v4.13.0}; the Mathlib master commit
resolved by Volume III's \texttt{lakefile.lean} pinned
\path{leanprover/lean4:v4.30.0-rc2}. By
\Cref{thm:toolchain-coherence}, no Volume III \texttt{lake build}
could have produced a non-empty Mathlib olean cache, regardless of
network conditions.
\end{corollary}

\begin{remark}
\Cref{cor:vol3-cannot-build} is the formal reason the Volume III
verdicts read \emph{incomplete} rather than \emph{invalid}. The
mathematical content was sound; the elan layer never compiled it.
\end{remark}

\subsection{The Volume IV fix}

Volume IV's root \texttt{lean-toolchain} now reads
\path{leanprover/lean4:v4.30.0-rc2}. The inherited Mathlib
snapshot's own \texttt{lean-toolchain} also reads
\path{leanprover/lean4:v4.30.0-rc2}. By
\Cref{def:toolchain-compat} the package graph is globally
toolchain-coherent.

\begin{theorem}[Volume IV is toolchain-coherent]
\label{thm:vol4-coherent}
The Volume IV package graph $G_{IV}$ at compilation time is
globally toolchain-coherent in the sense of
\Cref{def:toolchain-compat}.
\end{theorem}

\begin{proof}
The root package
\texttt{hott-riemann-hypothesis-vol4} pins
\path{leanprover/lean4:v4.30.0-rc2} in
\texttt{lean/lean-toolchain}. The
\path{Submodule.projectionOnto}});
\item an empty \texttt{.lake/build/lib/} directory --- the snapshot
is source-warm but not yet olean-warm in the sense of
\Cref{def:warm-states}.
\end{itemize}

\subsection{The reproducibility seal}

\begin{definition}[Reproducibility seal]
\label{def:reprod-seal}
The \emph{reproducibility seal} of a Lake project at a given
commit is the triple
\[
\mathsf{seal}(P_0) = \bigl(
P_0.\mathsf{toolchain},\
\mathsf{manifest}(G(P_0)),\
\{P.\mathsf{rev}\}_{P \in V}
\bigr)
\]
where $G(P_0)$ is the transitively resolved package graph rooted
at $P_0$.
\end{definition}

\begin{theorem}[Seal stability under transfer]
\label{thm:seal-stability}
The reproducibility seal is invariant under the cache transfer
operation of \Cref{def:cache-transfer}.
\end{theorem}

\begin{proof}
By \Cref{rem:transfer-correctness} the transfer operation
preserves the byte content of every file under
\texttt{.lake/packages/P.name}, including
\texttt{lean-toolchain} and \texttt{lake-manifest.json}. Each
component of $\mathsf{seal}(P_0)$ is a deterministic function of
those byte contents.
\end{proof}
\subsection{Module layout}

\begin{itemize}
\item \texttt{src/infra-mathlib-cache/Main.hs}: entry point;
demonstrates the package-graph pretty-printer on a hard-coded
fixture matching Volume IV's manifest.
\item \texttt{src/infra-mathlib-cache/Core.hs}: the core
\texttt{Package} and \texttt{PackageGraph} data types
(\Cref{def:package}, \Cref{def:package-graph}); pretty-printer.
\item \texttt{src/infra-mathlib-cache/Properties.hs}: QuickCheck
properties verifying graph well-formedness and seal stability.
\item \texttt{src/infra-mathlib-cache/Proofs.hs}: hand-checked
correspondence between Haskell types and the LaTeX definitions.
\end{itemize}

\subsection{Sample output}
\begin{itemize}
\item the explicit identification of \emph{toolchain string
mismatch} (rather than network failure) as the dominant cause of
Volume III's incomplete verdicts;
\item the formalisation of source-warm/olean-warm/CI-warm as
distinct states (\Cref{def:warm-states});
\item the seal-stability theorem (\Cref{thm:seal-stability})
that justifies Phase 1's bit-for-bit copy as an acceptable
substitute for re-resolving the manifest from scratch.
\end{itemize}
infra-cauchy-reals, infra-comparison-lemmas) inherit a
build-ready environment whenever the following four conditions
are met simultaneously:
\begin{enumerate}
\item the cache transfer has produced a non-empty
\texttt{lean/.lake/packages/mathlib} directory (verified above);
\item the toolchain pins agree (\Cref{thm:vol4-coherent});
\item \texttt{lake exe cache get} has been run from
\texttt{lean/} since the most recent \texttt{lake update}
(verified above; produces 8020 oleans);
\item \texttt{lake build InfraMathlibCache} returns exit code 0
locally (verified above).
\end{enumerate}
All four conditions hold at the time of writing. Therefore the
infrastructure is in a state usable by the downstream papers
without further action.

\subsection{Future work}

Future infrastructure work in subsequent volumes:
\begin{itemize}
\item Volume V should consider a Nix flake or similar
deterministic dependency manager to seal the toolchain at the
binary level rather than the string level.
\item Future infrastructure papers should generalise from
``Mathlib cache'' to ``library-of-libraries cache'', enabling
caching across \texttt{agda/cubical}, \texttt{mathlib4}, and
\texttt{rzk-lang/rzk} simultaneously.
\item As Mathlib's olean cache server load grows, contributing
back a Volume IV-themed snapshot might be worthwhile.
\end{itemize}

\section*{Acknowledgements}

Thanks to the leanprover-community maintainers for the
\texttt{lake exe cache get} infrastructure and to the
leanprover-action maintainers for the standardised CI action.
Thanks to the Volume III codex reviewer for the precise
identification of the toolchain mismatch (the diagnostic we now
treat as \Cref{cor:vol3-cannot-build}).


codex
I reviewed the source plus the existing build artifacts. I could not run a fresh compile because the sandbox blocks writes, but the committed PDF/log are newer than the `.tex` file and show this source did build.

Issues found:

| Lines | Issue | Concrete fix |
|---|---|---|
| 33 | `everypage` emits legacy-package warnings and says breakage may occur on current LaTeX. | Remove `\usepackage{everypage}` and replace `\AddEverypageHook{...}` with the LaTeX kernel hook, e.g. `\AddToHook{shipout/foreground}{...}`. |
| 36-43, affects refs at 325, 340, 501, 508, 583, 606, 610, 903, 966, 1031, 1169 | `cleveref` renders definition/corollary/remark labels as “Theorem” because those environments share the `theorem` counter. The PDF shows e.g. line 325 as “Theorem 2.3 captures...” instead of “Definition 2.3...”. | Use `aliascnt` for theorem-like environments sharing the theorem counter, or give each environment a distinct counter. Example: `\usepackage{aliascnt}` then define `definition`, `corollary`, `remark`, etc. with alias counters before `\crefname`. |
| 176-184, 190-195, 202-209, 237-246, 252-259, 317-323, 406-413, 427-441, 480-487, 566-581, 697-721, 767-796, 857-866, 906-908, 1030-1032, 1056-1081, 1116-1126 | Build log reports many overfull `\hbox` warnings, up to 65pt. Root cause is long `\texttt{...}` identifiers/paths inside paragraphs, list items, and description lists. | Replace path-like `\texttt{...}` with `\path{...}` or `\nolinkurl{...}`, split long dependency/path lists into display lists, and use `description` with next-line labels via `enumitem` where labels are long. |
| 1316-1319, 1321-1325, 1349-1352 | Bibliography URLs produce underfull `\hbox` warnings, including badness 10000. | Add `\usepackage{xurl}` before `hyperref`, or set a local `\Urlmuskip=0mu plus 1mu` / `\sloppy` around the bibliography. |
| 153, 179, 423, 635, 762, 765 | Citations are preceded by normal spaces, flagged as spacing issues. | Use non-breaking spaces: `programme~\cite{vol3}`, `see~\cite{vol4-knowledge-base}`, etc. |
| 213 | `chktex` flags spaces before punctuation inside `\texttt{cache\_works : 2 + 2 = 4 := by rfl}`. | If this is meant to be Lean code, prefer a `lstlisting`/`\verb` snippet or keep it as code and suppress the lint locally; otherwise remove spaces before `:` and `:=`. |

No missing packages, undefined references, undefined citations, or hard compilation errors appear in the existing `.log`.

VERDICT: NEEDS_FIX
2026-05-06T03:25:33.183881Z ERROR codex_core::session: failed to record rollout items: thread 019dfb4e-da19-77c1-9f00-c75e5a3315a3 not found
tokens used
90,503
I reviewed the source plus the existing build artifacts. I could not run a fresh compile because the sandbox blocks writes, but the committed PDF/log are newer than the `.tex` file and show this source did build.

Issues found:

| Lines | Issue | Concrete fix |
|---|---|---|
| 33 | `everypage` emits legacy-package warnings and says breakage may occur on current LaTeX. | Remove `\usepackage{everypage}` and replace `\AddEverypageHook{...}` with the LaTeX kernel hook, e.g. `\AddToHook{shipout/foreground}{...}`. |
| 36-43, affects refs at 325, 340, 501, 508, 583, 606, 610, 903, 966, 1031, 1169 | `cleveref` renders definition/corollary/remark labels as “Theorem” because those environments share the `theorem` counter. The PDF shows e.g. line 325 as “Theorem 2.3 captures...” instead of “Definition 2.3...”. | Use `aliascnt` for theorem-like environments sharing the theorem counter, or give each environment a distinct counter. Example: `\usepackage{aliascnt}` then define `definition`, `corollary`, `remark`, etc. with alias counters before `\crefname`. |
| 176-184, 190-195, 202-209, 237-246, 252-259, 317-323, 406-413, 427-441, 480-487, 566-581, 697-721, 767-796, 857-866, 906-908, 1030-1032, 1056-1081, 1116-1126 | Build log reports many overfull `\hbox` warnings, up to 65pt. Root cause is long `\texttt{...}` identifiers/paths inside paragraphs, list items, and description lists. | Replace path-like `\texttt{...}` with `\path{...}` or `\nolinkurl{...}`, split long dependency/path lists into display lists, and use `description` with next-line labels via `enumitem` where labels are long. |
| 1316-1319, 1321-1325, 1349-1352 | Bibliography URLs produce underfull `\hbox` warnings, including badness 10000. | Add `\usepackage{xurl}` before `hyperref`, or set a local `\Urlmuskip=0mu plus 1mu` / `\sloppy` around the bibliography. |
| 153, 179, 423, 635, 762, 765 | Citations are preceded by normal spaces, flagged as spacing issues. | Use non-breaking spaces: `programme~\cite{vol3}`, `see~\cite{vol4-knowledge-base}`, etc. |
| 213 | `chktex` flags spaces before punctuation inside `\texttt{cache\_works : 2 + 2 = 4 := by rfl}`. | If this is meant to be Lean code, prefer a `lstlisting`/`\verb` snippet or keep it as code and suppress the lint locally; otherwise remove spaces before `:` and `:=`. |

No missing packages, undefined references, undefined citations, or hard compilation errors appear in the existing `.log`.

VERDICT: NEEDS_FIX
