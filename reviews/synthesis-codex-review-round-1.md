---
reviewer: codex (OpenAI)
type: formatting
paper: synthesis
round: 1
date: 2026-05-06T03:46:35Z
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
session id: 019dfb62-87ea-7c20-8897-b5fba51f0774
--------
user
Review papers/latex/synthesis.tex for LaTeX formatting issues: compilation errors, missing packages, broken references, inconsistent styling, overfull/underfull boxes. List all issues with line numbers and concrete fixes. End your response with a VERDICT line — exactly one of: VERDICT: PASS or VERDICT: NEEDS_FIX.
codex
I’ll inspect the LaTeX source and nearby build context, then run the narrowest available compile/check if the repo provides one so the line-numbered findings are grounded.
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
   101	\newcommand{\rzk}{\textsf{rzk}}
   102	% `\path` is already defined by hyperref; we provide our own only if not present.
   103	\providecommand{\path}[1]{\texttt{#1}}
   104	\renewcommand{\path}[1]{\texttt{#1}}
   105	
   106	% --- GrokRxiv sidebar ---
   107	\definecolor{grokgray}{RGB}{110,110,110}
   108	\AddToHook{shipout/background}{%
   109	  \ifnum\value{page}=1
   110	    \begin{tikzpicture}[remember picture, overlay]
   111	      \node[
   112	        rotate=90,
   113	        anchor=south,
   114	        font=\Large\sffamily\bfseries\color{grokgray},
   115	        inner sep=0pt
   116	      ] at ([xshift=38pt, yshift=0.52\paperheight]current page.south west)
   117	      {GrokRxiv:2026.05.synthesis\quad
   118	       [\,math.GM\,]\quad
   119	       05 May 2026};
   120	    \end{tikzpicture}
   121	  \fi
   122	}
   123	
   124	% --- Title and author ---
   125	\title{From Formulation to Formal Proof:\\
   126	A Synthesis of Volume IV of the HoTT--Riemann Hypothesis Programme}
   127	
   128	\author{Matthew Long \\
   129	\textit{The YonedaAI Collaboration} \\
   130	\textit{YonedaAI Research Collective} \\
   131	Chicago, IL \\
   132	\texttt{research@yonedaai.com} $\cdot$ \url{https://yonedaai.com}}
   133	
   134	\date{05 May 2026}
   135	
   136	\begin{document}
   137	\maketitle
   138	
   139	\begin{abstract}
   140	Volume~III of the HoTT--Riemann Hypothesis programme \emph{formulated}
   141	six open questions and produced one engineered new result (the
   142	coinductive $\zeta(2k)$ certificate). Its Lean verdict matrix was
   143	3~valid / 0~invalid / 29~incomplete; the three valid items were
   144	definitional identities and 25\% of the incompletes were caused by an
   145	infrastructure failure (\path{lake build} blocked on Mathlib~master in a
   146	sandboxed environment). Volume~IV's remit was the opposite of
   147	formulation: \emph{prove the open theorems where possible, precisely
   148	no-go them where not, and erect standing infrastructure for the rest.}
   149	
   150	This synthesis paper unifies the six Volume~IV deliverables into a
   151	single narrative. We treat the deliverables as Parts~I--VI:
   152	(I)~oq1-cubical-zeta, (II)~oq3-directed-univalence,
   153	(III)~oq5-langlands-topos, (IV)~infra-mathlib-cache,
   154	(V)~infra-cauchy-reals, (VI)~infra-comparison-lemmas. We exhibit a
   155	compositional dependency diagram in which the three infrastructure
   156	parts (IV--VI) underpin the three research parts (I--III). We
   157	identify five cross-cutting themes: the \emph{toolchain-pinning
   158	lesson} (Part~IV fixes the dominant blocker from Volume~III); the
   159	\emph{CauchyReals dependency chain} (Part~V unblocks Part~I); the
   160	\emph{Theorem~A citation API} (Part~VI exports a stable interface
   161	that Parts~I and~III consume by name); the \emph{verdict-matrix arc}
   162	(from 3/0/29 to a projected 12--16/0--2/15); and the
   163	\emph{no-go-as-contribution} principle (Part~II's no-go theorem is a
   164	real result, not a failure). We document a unified mathematical
   165	framework that spans all six topics: a \emph{stratified-internal-language}
   166	view in which each level (cache, reals, comparison, contractibility,
   167	no-go, topos audit) is a sheaf of refinements of the level beneath
   168	it. We close with a path to Volume~V, an explicit risk assessment of
   169	where Volume~IV's claims may not survive peer review, and a
   170	conservative projection for the next verdict matrix.
   171	
   172	The volume is, deliberately, a half-step rather than a full step
   173	toward the Riemann Hypothesis. It does not prove RH; it does not
   174	even close the analytic Langlands gap. What it does is convert
   175	Volume~III's collection of formulated questions into a smaller
   176	collection of \emph{tractable} questions, each gated on a single
   177	Volume~V deliverable: cosmos-internal Yoneda (from Part~II), UCQ
   178	resolution (from Part~III), \verb|ConjectureC_reverse| (from
   179	Part~VI), and the merged Cubical Agda library (from Parts~I and~V).
   180	The principal honest finding of the volume is that Volume~III's
   181	``E\_cond is elementary'' claim was correct in the
   182	\emph{universe-stratified} sense, and that the universe-coherence
   183	question (UCQ) at $\aleph_\omega$, not the local axiom check, is the
   184	remaining hard open question.
   185	\end{abstract}
   186	
   187	\tableofcontents
   188	
   189	\newpage
   190	
   191	\section{Introduction}\label{sec:intro}
   192	
   193	\subsection{The volume's place in the programme}
   194	
   195	The HoTT--Riemann Hypothesis programme is a multi-volume effort to
   196	formulate, then prove, the Riemann Hypothesis as a proposition in
   197	homotopy type theory. Volumes~I and~II established foundations:
   198	six perspectives on mathematical content (naive, ZFC, categorical,
   199	Yoneda, HoTT, structural) and a six-gate roadmap toward RH using the
   200	constructive Cauchy reals~$\Rc$ and a coinductive $\zeta$ candidate.
   201	Volume~III formulated six open questions (OQ1--OQ6), drafted papers
   202	averaging 28~pages each, and shipped one cleanly engineered new
   203	result: the coinductive $\zeta(2k)$ certificate verified through
   204	$k = 6$. Its Lean verdict matrix was 3~valid / 0~invalid /
   205	29~incomplete~\cite{Vol3LeanVerdicts}. The three valid items were
   206	definitional finite-shadow identities in the OQ4 toy model;
   207	approximately 75\% of the 29 incompletes were intentional formulation
   208	scaffolds with explicit \verb|sorry|, and the remaining 25\% were
   209	infrastructure failures (\path{lake build} blocked).
   210	
   211	Volume~IV's job, per the project mission brief, was to attack the
   212	open problems. Three primary research targets were chosen ---
   213	\textbf{OQ1}, \textbf{OQ3}, \textbf{OQ5} --- each gated on a
   214	specific piece of infrastructure that had to be built first:
   215	
   216	\begin{itemize}
   217	\item \textbf{infra-mathlib-cache}: pin Mathlib, pre-warm the build
   218	cache, write a CI workflow that survives sandboxed builds. This
   219	unblocks all four Lean topics.
   220	\item \textbf{infra-cauchy-reals}: complete the unfinished portions
   221	of Booij--M\"ortberg's \path{Cubical.HITs.CauchyReals}, the
   222	single most load-bearing piece of missing infrastructure. This
   223	unblocks the OQ1 contractibility proof in Cubical Agda.
   224	\item \textbf{infra-comparison-lemmas}: extract Theorem~A of
   225	Volume~III's foundational comparison paper into a Lean library
   226	(\path{InfraComparisonLemmas.lean}) that downstream papers can
   227	cite by name. This stabilises the cross-paper API.
   228	\end{itemize}
   229	
   230	The three research targets feed off the three infrastructure
   231	deliverables: OQ1 cites Part~VI for polynomial-identity transfer of
   232	its $q_k$ Bernoulli coefficients, awaits Part~V's CauchyReals merge
   233	for its full Cubical Agda formalisation, and uses Part~IV's pinned
   234	toolchain to compile its Lean shadow; OQ3 builds a fresh
   235	\rzk{}-formalisation of the partial result; OQ5 cites Part~VI for
   236	field-axiom transfer in $\Topos_{\mathrm{cond}}$, depends on Part~II's
   237	no-go to redirect its representation-theoretic side, and relies on
   238	Part~IV for its Lean stub.
   239	
   240	\subsection{What this synthesis paper does}
   241	
   242	This paper synthesises the six Volume~IV deliverables into a single
   243	narrative. It is not a re-derivation of any individual paper; the
   244	six worker papers \cite{Long2026OQ1, Long2026OQ3, Long2026OQ5,
   245	Long2026MathlibCache, Long2026CauchyReals, Long2026Comparison} stand
   246	on their own. Instead, the present paper does four things that no
   247	individual worker paper could do:
   248	
   249	\begin{enumerate}
   250	\item \textbf{Composition narrative.} Section~\ref{sec:dependency}
   251	exhibits a compositional dependency diagram showing how the six
   252	parts build on each other. The infrastructure layer (Parts~IV--VI)
   253	is shown to underpin the research layer (Parts~I--III).
   254	
   255	\item \textbf{Cross-cutting themes.} Section~\ref{sec:themes}
   256	identifies five themes that appear across multiple worker papers
   257	but no single one of them: toolchain pinning, the CauchyReals
   258	chain, the Theorem~A citation API, the verdict-matrix arc, and
   259	the no-go-as-contribution principle.
   260	

exec
/usr/local/bin/zsh -lc "pwd && rg --files -g 'synthesis.tex' -g 'latexmkrc' -g 'Makefile' -g '*.sty' -g '*.bib' -g 'README*' -g '*.cls'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
papers/latex/synthesis.tex

codex
The top matter already shows one hard red flag: `\path` is redefined after `hyperref`, which can break links/URLs. I’m continuing through the full file and then I’ll compile to catch diagnostics that static reading misses.
exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/synthesis.tex | sed -n '261,620p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   261	\item \textbf{Unified framework.}
   262	Section~\ref{sec:unified-framework} proposes a unified
   263	mathematical framework spanning the six topics: a
   264	\emph{stratified-internal-language} view in which each level
   265	specialises to the level beneath it via a refinement morphism.
   266	
   267	\item \textbf{Path forward.} Section~\ref{sec:volume-v} lists the
   268	explicit Volume~V deliverables that the volume's open questions
   269	have now been reduced to. Section~\ref{sec:risk} gives an honest
   270	risk assessment.
   271	\end{enumerate}
   272	
   273	The synthesis is opinionated. Volume~IV is a half-step; the volume's
   274	own claims are deliberately conservative; and the principal honest
   275	finding is that the universe-coherence question at $\aleph_\omega$
   276	(\textbf{UCQ}) was the gap of substance hidden behind Volume~III's
   277	loose phrasing of ``$\Topos_{\mathrm{cond}}$ is elementary.'' The
   278	volume sharpens that claim into ``\emph{universe-stratified}
   279	elementary,'' and the residual hard problem is the cardinal
   280	coherence, not the axioms.
   281	
   282	\subsection{Notation and conventions}
   283	
   284	We adopt the conventions of the worker papers: $\Type$ is a HoTT
   285	universe; $\Rc$ is the constructive Cauchy reals (Booij's HIIT);
   286	$\nuF$ is the digit-stream final coalgebra in base $b$; $\Spc$, $\Seg$,
   287	$\Rezk$ are the discrete, Segal, Rezk-complete subuniverses of \TTT;
   288	$\Topos_{\mathrm{cond}}$ is the (light) condensed topos. References to
   289	\emph{Part~$n$} mean the $n$-th Volume~IV worker paper, in the
   290	ordering set out in Section~\ref{sec:dependency}.
   291	
   292	\section{Volume~III postmortem and Volume~IV remit}\label{sec:postmortem}
   293	
   294	\subsection{Volume~III's verdict matrix and what it meant}
   295	
   296	Volume~III's lean verdict matrix~\cite{Vol3LeanVerdicts} is reproduced
   297	in \cref{tab:vol3-verdict}. Three results were marked
   298	\textbf{valid}: each was a finite-shadow definitional identity in
   299	\path{lean/oq4-directed-univalence-non-discrete/DirectedSegal.lean},
   300	discharged by \verb|rfl|. They are honestly characterised as
   301	\emph{toy} verdicts: they confirm that the finite-Segal portion of
   302	GWB extends to its trivial limits, but they do not establish the
   303	paper's full directed-univalence claim.
   304	
   305	\begin{table}[h]
   306	\centering
   307	\begin{tabular}{lccc}
   308	\toprule
   309	Topic & Valid & Invalid & Incomplete \\
   310	\midrule
   311	OQ1 (coalgebraic $\zeta(2k)$) & 0 & 0 & 9 \\
   312	OQ2 (analytic continuation) & 0 & 0 & 3 \\
   313	OQ3 (foundational comparison) & 0 & 0 & 4 \\
   314	OQ4 (directed univalence) & 3 & 0 & 5 \\
   315	OQ5 ($\infty$-topos for Langlands) & 0 & 0 & 4 \\
   316	OQ6 (RH as HoTT proposition) & 0 & 0 & 4 \\
   317	\midrule
   318	\textbf{Total} & \textbf{3} & \textbf{0} & \textbf{29} \\
   319	\bottomrule
   320	\end{tabular}
   321	\caption{Volume~III lean verdict matrix~\cite{Vol3LeanVerdicts}.
   322	Three valid items were finite-shadow definitional identities in the
   323	OQ4 toy. Of the 29 incompletes, codex's per-topic verdict
   324	files~\cite{Vol3LeanVerdicts,OQ1Verdict,OQ5Verdict} flagged
   325	approximately 75\% as intentional formulation scaffolds with explicit
   326	\texttt{sorry} and 25\% as infrastructure failure
   327	(\texttt{lake build} blocked on Mathlib master in the sandboxed build
   328	window).}
   329	\label{tab:vol3-verdict}
   330	\end{table}
   331	
   332	The 29 incompletes split into two qualitatively different
   333	populations. The first --- intentional scaffolds --- are statements
   334	that the Volume~III papers proved at the HoTT-informal level and left
   335	as Lean stubs with explicit \verb|sorry| markers, by design. The
   336	second --- infrastructure failures --- are statements where
   337	\path{lake build} could not even type-check the file because Mathlib
   338	was unavailable. The two populations require different remedies:
   339	
   340	\begin{itemize}
   341	\item Intentional scaffolds are unblocked by \emph{mathematical} work
   342	(write the proof) or \emph{formalisation} work (transcribe the
   343	HoTT-informal proof into Lean).
   344	
   345	\item Infrastructure failures are unblocked by \emph{engineering}
   346	work alone: pin Mathlib, pre-warm the cache, write the CI workflow.
   347	\end{itemize}
   348	
   349	Volume~IV's first decision was to attack the infrastructure failures
   350	\emph{first}, before tackling any mathematics. This produced
   351	Parts~IV--VI in the present synthesis.
   352	
   353	\subsection{The Volume~IV mission brief}
   354	
   355	The Volume~IV mission brief targeted three open questions and three
   356	infrastructure items. The target verdict matrix was 12--16~valid /
   357	0--2~invalid / 15~incomplete, where \emph{valid} means a real
   358	machine-checked HoTT-native theorem, not a definitional tautology.
   359	
   360	The volume's interpretation of this brief was as follows:
   361	
   362	\begin{enumerate}
   363	\item Build the cache (Part~IV) so that \path{lake build} succeeds in
   364	seconds rather than failing on Mathlib master.
   365	
   366	\item Complete the constructive Cauchy reals (Part~V) so that the
   367	Cubical Agda formalisation of OQ1 is no longer a conjecture.
   368	
   369	\item Extract the comparison lemmas (Part~VI) into a stable Lean
   370	library that exposes Theorem~A by name, so OQ1 and OQ5 can cite
   371	without re-proving.
   372	
   373	\item Attack OQ1 (Part~I) at the level Volume~III left as conjecture:
   374	formulate the contractibility predicate $\Pzeta$ rigorously,
   375	prove the $k = 1$ contractibility shadow in Lean, and write the
   376	Cubical Agda starter that the merged CauchyReals will turn into a
   377	full proof.
   378	
   379	\item Attack OQ3 (Part~II): either prove directed univalence for
   380	Segal types or definitively no-go it. The volume produced a no-go
   381	theorem (\cref{thm:nogo} below) plus a half-reduction to a
   382	cosmos-internal Yoneda conjecture.
   383	
   384	\item Attack OQ5 (Part~III): audit $\Topos_{\mathrm{cond}}$ against
   385	Rasekh's elementary $(\infty,1)$-topos axioms. The volume
   386	produced a verdict of \emph{universe-stratified elementary} with
   387	the universe-coherence question (UCQ) at $\aleph_\omega$ as the
   388	tight remaining gap.
   389	\end{enumerate}
   390	
   391	The remainder of this paper documents the result of executing this
   392	plan and the cross-cutting structure that emerged.
   393	
   394	\section{The compositional dependency diagram}\label{sec:dependency}
   395	
   396	\subsection{The six parts and their order of dependency}
   397	
   398	The six Volume~IV worker papers are ordered for reading by
   399	mathematical content (the three OQs first, the three infrastructure
   400	papers as appendices), but for \emph{logical dependency} the
   401	infrastructure papers come first. \cref{fig:dep} exhibits the
   402	dependency diagram.
   403	
   404	\begin{figure}[h]
   405	\centering
   406	\begin{tikzpicture}[
   407	    node distance=12mm and 18mm,
   408	    box/.style={rectangle, draw, rounded corners, minimum width=42mm,
   409	                minimum height=10mm, align=center, font=\small},
   410	    infra/.style={box, fill=blue!10},
   411	    research/.style={box, fill=green!12},
   412	    arrow/.style={-{Stealth[length=2.5mm]}, thick, draw=black!70},
   413	]
   414	
   415	% Infrastructure tier (bottom)
   416	\node[infra] (cache)   at (0, 0)   {\textbf{Part IV}\\infra-mathlib-cache};
   417	\node[infra] (cauchy)  at (-5.2, 2.6) {\textbf{Part V}\\infra-cauchy-reals};
   418	\node[infra] (compare) at (5.2, 2.6) {\textbf{Part VI}\\infra-comparison-lemmas};
   419	
   420	% Research tier (top)
   421	\node[research] (oq1) at (-5.2, 5.6) {\textbf{Part I}\\oq1-cubical-zeta};
   422	\node[research] (oq3) at (0, 5.6)    {\textbf{Part II}\\oq3-directed-univalence};
   423	\node[research] (oq5) at (5.2, 5.6)  {\textbf{Part III}\\oq5-langlands-topos};
   424	
   425	% Cache underpins everything
   426	\draw[arrow] (cache) -- (cauchy);
   427	\draw[arrow] (cache) -- (compare);
   428	\draw[arrow] (cache.north) -- (oq3.south);
   429	
   430	% CauchyReals to OQ1
   431	\draw[arrow] (cauchy) -- (oq1);
   432	
   433	% Comparison lemmas to OQ1 and OQ5
   434	\draw[arrow] (compare.west) to[bend left=15] (oq1.east);
   435	\draw[arrow] (compare) -- (oq5);
   436	
   437	% OQ3 redirects OQ5
   438	\draw[arrow] (oq3) -- node[above, font=\footnotesize]{redirects} (oq5);
   439	
   440	% Cache also to OQ1, OQ5 directly via Lean shadows
   441	\draw[arrow, dashed] (cache.north west) to[bend left=20] (oq1.south west);
   442	\draw[arrow, dashed] (cache.north east) to[bend right=20] (oq5.south east);
   443	
   444	\end{tikzpicture}
   445	\caption{The Volume~IV compositional dependency diagram. Solid
   446	arrows are direct content dependencies (a theorem in the upper node
   447	cites or instantiates a result in the lower node); dashed arrows
   448	are toolchain dependencies (compilation requires the lower node).
   449	The infrastructure tier (Parts~IV--VI) underpins the research tier
   450	(Parts~I--III). Within the research tier, Part~II's no-go theorem
   451	redirects Part~III's representation-theoretic side, since
   452	Part~III's plan to classify automorphic representations via
   453	directed univalence on Segal types must instead route through
   454	Part~II's half-reduction conjecture.}
   455	\label{fig:dep}
   456	\end{figure}
   457	
   458	The diagram has three interesting features:
   459	
   460	\begin{enumerate}
   461	\item \textbf{Cache as universal substrate.} Part~IV underpins
   462	Parts~V, VI, II, and (via the Lean shadows) Parts~I and III. This
   463	is the toolchain-pinning lesson made concrete: a single
   464	infrastructure deliverable serves as substrate for five out of six
   465	worker papers.
   466	
   467	\item \textbf{CauchyReals chain.} The arrow from Part~V to Part~I is
   468	the most important content arrow in the volume. Without
   469	CauchyReals, OQ1 cannot express its contractibility predicate
   470	$\Pzeta$ in Cubical Agda, and the Volume~III conjectural status is
   471	preserved. With CauchyReals, the Volume~IV starter compiles and
   472	the conjectural status becomes a finite engineering effort.
   473	
   474	\item \textbf{OQ3 redirects OQ5.} Part~II's no-go theorem closes the
   475	direct route from directed univalence on Segal types to OQ5's
   476	representation-theoretic content. Part~III then redirects through
   477	Part~II's half-reduction theorem (\cref{thm:half-reduction-fwd}),
   478	with the consequence that the OQ3+OQ5 composition is
   479	\emph{conditional} on a Volume~V cosmos-internal Yoneda
   480	conjecture.
   481	\end{enumerate}
   482	
   483	\subsection{The compositional principle}
   484	
   485	We can extract a single compositional principle that recurs across
   486	the six parts:
   487	
   488	\begin{principle}[Stratified composition]\label{prin:stratified}
   489	Each Volume~IV deliverable refines a Volume~III formulation by
   490	\emph{adding a layer of formal infrastructure} that is not visible
   491	in the underlying mathematics but is essential for downstream
   492	composition. The four layers are:
   493	\begin{enumerate}[label=(L\arabic*)]
   494	\item \textbf{Toolchain.} Pinned dependencies, cache transfer, CI.
   495	\item \textbf{Foundation.} Constructive reals, comparison lemmas.
   496	\item \textbf{Statement.} Theorems formulated rigorously enough
   497	to be machine-checked.
   498	\item \textbf{Composition.} APIs that allow downstream consumers
   499	to cite the statement by name.
   500	\end{enumerate}
   501	\end{principle}
   502	
   503	Each Volume~IV part addresses one or more of these layers; the six
   504	parts collectively cover all four. The principle is a counterweight
   505	to the temptation to read Volume~III's incompleteness as
   506	\emph{mathematical} insufficiency: in fact, much of the
   507	incompleteness was layer-(L1)/(L4) failure (no cache, no API), not
   508	(L2)/(L3) (no foundation, no statement). Volume~IV's claim to
   509	progress is most defensible at layers (L1) and (L4); the (L2)/(L3)
   510	content varies by part and is documented honestly part-by-part in
   511	Sections~\ref{sec:part-i}--\ref{sec:part-vi}.
   512	
   513	\section{Part I: oq1-cubical-zeta}\label{sec:part-i}
   514	
   515	\subsection{Headline contribution}
   516	
   517	Part~I~\cite{Long2026OQ1} converts Volume~III's coinductive
   518	$\zeta(2k)$ certificate from a HoTT-informal sketch with conjectural
   519	Cubical Agda formalisation into a precisely formulated and
   520	machine-shadowed result. The headline new content is:
   521	
   522	\begin{itemize}
   523	\item A rigorous formulation of the bisimulation-closed predicate
   524	$\Pzeta : \nuF / {\sim} \to \mathsf{Prop}$ that picks out the
   525	canonical class of $\zeta(2k)/2$.
   526	
   527	\item A Lean-shadow contractibility proof for $k = 1$ (the case
   528	$\zeta(2) = \pi^2/6$), with sorry-count zero, demonstrating the
   529	theorem schema is compilable.
   530	
   531	\item A Cubical Agda starter file with explicit \emph{boundary
   532	postulates} (\verb|B1|--\verb|B4|) marking the four constructor
   533	obligations that the unmerged CauchyReals module must discharge.
   534	This file compiles \verb|--safe --cubical| against the current
   535	\path{agda/cubical} master, treating CauchyReals as an axiom; the
   536	Volume~V merge replaces the four postulates with the actual
   537	constructors.
   538	
   539	\item A constructive Bernoulli library: $B_{2k}$ via the
   540	generating-function recurrence
   541	$z/(e^z - 1) = \sum_{n \ge 0} B_n z^n / n!$, no LEM, no choice;
   542	$q_k = (-1)^{k+1} 2^{2k} B_{2k} / (2(2k)!)$ as a primitive
   543	recursive function $\N \to \Q$.
   544	
   545	\item Citation of Part~VI's \verb|polynomial_identities_transfer|
   546	corollary to license transferring the exact-rational $q_1, q_2,
   547	q_3$ values from Volume~III's machine-\verb|decide|d Lean
   548	computation into the cubical setting.
   549	\end{itemize}
   550	
   551	\subsection{What this changes about OQ1}
   552	
   553	Volume~III's OQ1 paper proved five theorems at the HoTT-informal
   554	level and stated two conjectures (Cauchy-stream correspondence;
   555	Cubical Agda formalisation). Volume~IV's Part~I:
   556	
   557	\begin{enumerate}
   558	\item \textbf{Promotes Theorem 5.1 (partial-sum bisimulation) to
   559	Lean-shadowed.} The \verb|partial_sum_bisim_k1| lemma in the
   560	Lean shadow is sorry-free for $k = 1$.
   561	
   562	\item \textbf{Promotes Theorem 6.1 (contractibility) to
   563	Lean-shadowed for $k = 1$.} The \verb|contractibility_k1| theorem
   564	discharges the contractibility shadow at $k = 1$. For $k \ge 2$,
   565	the schema is exhibited but the Cubical Agda formalisation is
   566	gated on Part~V.
   567	
   568	\item \textbf{Reduces the conjectural Cubical Agda formalisation to
   569	the merged CauchyReals.} Part~I's Cubical Agda starter compiles
   570	modulo four boundary postulates that exactly match the four
   571	CauchyReals constructor obligations Part~V resolves. Once Part~V
   572	is merged into \path{agda/cubical}, the postulates can be
   573	discharged mechanically and the OQ1 conjecture becomes a theorem.
   574	\end{enumerate}
   575	
   576	\subsection{What Part~I does not prove}
   577	
   578	We are explicit about Part~I's limits:
   579	
   580	\begin{itemize}
   581	\item The Lean-shadow contractibility for $k = 1$ uses Lean's
   582	proof-irrelevant \verb|Prop| as a stand-in for the cubical
   583	\verb|isContr| predicate. This is a \emph{shadow} in the technical
   584	sense of~\cite{Vol3OQ1}: it captures the propositional content
   585	but not the higher-coherence content. The full Cubical Agda
   586	proof is the deliverable that establishes higher-coherence.
   587	
   588	\item No BBP-style digit-extraction formula for $\zeta(2k)$ is
   589	produced. (This is a known open problem in computational number
   590	theory; not Part~I's burden.)
   591	
   592	\item For $k \ge 2$, only the \emph{schema} is exhibited. The
   593	Bernoulli stream is computable for any $k$, but the
   594	contractibility shadow proof in Lean is currently checked only
   595	for $k = 1$ (and conjecturally extends).
   596	\end{itemize}
   597	
   598	\section{Part II: oq3-directed-univalence}\label{sec:part-ii}
   599	
   600	\subsection{Headline contribution}
   601	
   602	Part~II~\cite{Long2026OQ3} delivers two new results plus a
   603	representation-theoretic corollary:
   604	
   605	\begin{theorem}[No-go for Segal directed univalence,
   606	\cite{Long2026OQ3} Theorem~5.1]
   607	\label{thm:nogo}
   608	Let \textbf{DU-Seg} denote the proposition
   609	$\Hom_{\Seg}(A, B) \simeq \mathsf{Functor}(A, B)$ for all
   610	$A, B : \Seg$. Any proof of \textbf{DU-Seg} obtained by the
   611	GWB four-step pattern (\cite{GWB2024}, four steps recapitulated in
   612	\cref{sec:framework-recap}) implies that the universal coCartesian
   613	fibration's fibre at the walking arrow $\mathbf{2}$ is discrete,
   614	contradicting the structural lemma that $\widetilde{\Seg}_\mathbf{2}$
   615	is not Segal. Hence no GWB-pattern proof of \textbf{DU-Seg}
   616	exists in \TTT alone; any proof must use machinery strictly beyond
   617	the four-step pattern.
   618	\end{theorem}
   619	
   620	\begin{theorem}[Half-reduction, \cite{Long2026OQ3} Theorem~6.3]

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/synthesis.tex | sed -n '621,980p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   621	\label{thm:half-reduction-fwd}
   622	\textbf{DU-Seg} implies that the cosmos $\mathcal{K}_{\CSS}$ of
   623	complete Segal spaces is closed under lax pullback of the
   624	$\mathsf{Functor}(\mathbf{2}, \mathcal{K}_{\CSS}) \to
   625	\mathcal{K}_{\CSS} \times \mathcal{K}_{\CSS}$ projection.
   626	\end{theorem}
   627	
   628	The reverse direction (closure under lax pullback implies
   629	\textbf{DU-Seg}) is stated as a conjecture in Part~II and identified
   630	with a cosmos-internal Yoneda lemma. This conjecture is
   631	\emph{open}, and its resolution is the Volume~V deliverable for
   632	OQ3.
   633	
   634	\subsection{No-go as contribution}
   635	
   636	\Cref{thm:nogo} is the chief output of Part~II. It is a
   637	\emph{no-go} theorem in the precise sense of mathematical physics:
   638	it does not prove \textbf{DU-Seg} false; it proves that the
   639	\emph{specific proof strategy} (GWB's four steps) cannot be made to
   640	work at the Segal level. The result has three immediate consequences:
   641	
   642	\begin{enumerate}
   643	\item \textbf{It rules out a class of attacks.} Any future proof
   644	attempt that uses the four-step pattern of GWB must add machinery
   645	beyond \TTT alone --- e.g., a cosmos-internal universe of complete
   646	Segal spaces, or an alternative directed framework~\cite{AltenkirchNeumann2024}.
   647	
   648	\item \textbf{It identifies the precise structural obstruction.}
   649	The fibre $\widetilde{\Seg}_\mathbf{2}$ is non-discrete because
   650	the parallel pair has non-trivial 2-cells; every GWB-style
   651	fibrewise hypothesis~$H$ must imply discreteness in
   652	fibre-rank-1 cases.
   653	
   654	\item \textbf{It refines the Volume~III conjecture into a
   655	half-reduction.} The lax-pullback reduction conjecture stated in
   656	Volume~III is upgraded in \cref{thm:half-reduction-fwd} to the
   657	forward direction (\textbf{DU-Seg} $\Rightarrow$ closure under lax
   658	pullback), with the reverse direction reduced to a single
   659	cosmos-internal Yoneda statement.
   660	\end{enumerate}
   661	
   662	The no-go-as-contribution principle, which we will discuss as a
   663	cross-cutting theme in Section~\ref{sec:themes}, is exemplified
   664	here. Volume~III's OQ3 paper offered a partial result (finite-Segal
   665	directed univalence) and a conjecture (lax-pullback reduction).
   666	Volume~IV's Part~II offers a no-go theorem (the negative half of
   667	the conjecture) and a half-reduction theorem (one direction of the
   668	positive half), reducing the original open question to a single
   669	named conjecture about the Riehl--Verity cosmos.
   670	
   671	\subsection{Lean and \rzk{} formalisation status}
   672	
   673	Part~II's \rzk{} formalisation is written in valid \rzk{} syntax;
   674	the binary is not currently installed in the Volume~IV build
   675	environment, so the formalisation is exhibited as literate code
   676	rather than machine-checked. The Lean shadow contains the
   677	finite-Segal toy proof from Volume~III plus the half-reduction
   678	statement as an axiom (the half-reduction proof is in HoTT-informal
   679	form in the paper text and not yet transcribed to Lean). The
   680	contribution to the verdict matrix is therefore:
   681	
   682	\begin{itemize}
   683	\item Finite-Segal toy: \textbf{valid} (3 statements, sorry-free,
   684	inherited from Volume~III's OQ4 verdicts).
   685	\item No-go theorem: \textbf{incomplete} as a Lean theorem,
   686	\textbf{informally proved} in the paper.
   687	\item Half-reduction: \textbf{incomplete} as a Lean theorem,
   688	\textbf{informally proved} in the paper.
   689	\end{itemize}
   690	
   691	\section{Part III: oq5-langlands-topos}\label{sec:part-iii}
   692	
   693	\subsection{Headline contribution}
   694	
   695	Part~III~\cite{Long2026OQ5} delivers the audit of
   696	$\Topos_{\mathrm{cond}}$ against Rasekh's five elementary
   697	$(\infty,1)$-topos axioms, with the verdict
   698	\emph{universe-stratified elementary}:
   699	
   700	\begin{theorem}[$\Topos_{\mathrm{cond}}$ is universe-stratified
   701	elementary, \cite{Long2026OQ5} Theorem~3.6]\label{thm:cond-strat}
   702	$\Topos_{\mathrm{cond}}$ satisfies Rasekh's axioms (E1) locally
   703	cartesian closed, (E2) subobject classifier, (E3) descent, (E4)
   704	local classification of monomorphisms, and (E5) NNO at every
   705	regular cardinal $\kappa \ge \aleph_1$ (via Shulman's
   706	universe-stratified subobject classifier). Hence
   707	$\Topos_{\mathrm{cond}}$ is elementary in the
   708	\emph{universe-stratified} sense.
   709	\end{theorem}
   710	
   711	\begin{conjecture}[Universe-coherence question (UCQ),
   712	\cite{Long2026OQ5} Definition~4.1]\label{conj:UCQ}
   713	There exists a single regular cardinal $\kappa^\star$ such that all
   714	of the analytic-Langlands objects relevant to Volume~IV
   715	($\Sm(\GL(n, \AAA_\Q))$ for $n = 1, 2, 3$ and the principal-series
   716	parameters) fit at the $\kappa^\star$-stratification of
   717	$\Topos_{\mathrm{cond}}$ from \cref{thm:cond-strat}.
   718	\end{conjecture}
   719	
   720	The conjecture is open. \cite{Long2026OQ5} Proposition~4.4 shows
   721	that the adelic cardinal of $\AAA_\Q$ is $\mathfrak{c}^+$-small but
   722	that the smooth-representation category of $\GL(n, \AAA_\Q)$
   723	plausibly requires $\aleph_\omega$, in which case
   724	$\kappa^\star \ge \aleph_\omega$.
   725	
   726	\subsection{What this changes about OQ5}
   727	
   728	Volume~III's OQ5 paper made a loose claim that
   729	``$\Topos_{\mathrm{cond}}$ is elementary'' without specifying the
   730	universe parameter. Volume~IV's Part~III sharpens this:
   731	
   732	\begin{itemize}
   733	\item The local axiom check (E1)--(E5) succeeds in the
   734	\emph{universe-stratified} sense.
   735	
   736	\item The \emph{universe-coherence} question --- whether all
   737	relevant objects fit at a single cardinal level --- is the actual
   738	open question.
   739	
   740	\item Liquid/solid generalisation: \cite{Long2026OQ5}
   741	Theorem~7.1 (\verb|obstruction_generalises|) shows that the
   742	no-go observation in Volume~III about HoTT-internalisation of
   743	liquid/solid axioms generalises to all monoidal
   744	$\infty$-localisations, not just the specific liquid and solid
   745	axioms. The cohesive supplement
   746	(\cite{Long2026OQ5} Section~5) provides a partial workaround at
   747	the level of modalities.
   748	
   749	\item HoTT-internal automorphic representations: \cite{Long2026OQ5}
   750	Definition~6.3 gives an internal definition of $\GL(n,
   751	\AAA_\Q)$-automorphic representations that is well-formed
   752	\emph{conditional on UCQ}. Without UCQ, the definition stratifies
   753	across multiple universes and downstream theorems become
   754	universe-parameterised.
   755	\end{itemize}
   756	
   757	\subsection{Composition with Part~II}
   758	
   759	The original Volume~III plan was to use directed univalence on
   760	Segal types (OQ3) to classify smooth representations of $\GL(n,
   761	\AAA_\Q)$ as $\Hom$-types in a Rezk-complete synthetic category.
   762	Part~II's no-go theorem closes this direct route. Part~III therefore
   763	redirects via Part~II's half-reduction:
   764	
   765	\begin{theorem}[Conditional OQ3+OQ5 composition,
   766	\cite{Long2026OQ5} Theorem~8.1]\label{thm:oq3-oq5-comp}
   767	Conditional on (i) UCQ at $\kappa^\star$ and (ii) the cosmos-internal
   768	Yoneda conjecture (the reverse direction of
   769	\cref{thm:half-reduction-fwd}), $\Topos_{\mathrm{cond}}$ admits an
   770	internal classification of smooth representations of
   771	$\GL(n, \AAA_\Q)$ as $\Hom$-types in the Rezk-complete fragment of
   772	its STT model.
   773	\end{theorem}
   774	
   775	\section{Part IV: infra-mathlib-cache}\label{sec:part-iv}
   776	
   777	\subsection{Headline contribution}
   778	
   779	Part~IV~\cite{Long2026MathlibCache} delivers the toolchain
   780	infrastructure that unblocks the four Lean-based topics. The
   781	empirical headline:
   782	
   783	\begin{itemize}
   784	\item Mathlib pinned to a specific commit hash; \path{lake-manifest.json}
   785	checked in.
   786	
   787	\item \path{lake build} succeeds in 4.8 seconds with 8020 cached
   788	\path{.olean} files (vs. Volume~III's failure on
   789	\path{lake build}).
   790	
   791	\item GitHub Actions CI workflow \path{.github/workflows/lean-cache.yml}
   792	provided; \path{scripts/lean-build-all.sh} for local builds.
   793	
   794	\item Empirical validation file
   795	\path{lean/InfraMathlibCache.lean}: a \verb|cache_works| theorem
   796	that compiles, plus a smoke-test that asserts a known-correct
   797	Mathlib lemma (\verb|riemannZeta_ne_zero_of_one_le_re|) is
   798	importable.
   799	\end{itemize}
   800	
   801	\subsection{What this changes about Volume~III's lean-blocked topics}
   802	
   803	Of the 29 Volume~III incompletes, codex's per-topic
   804	verdicts~\cite{OQ1Verdict, OQ5Verdict} attribute approximately seven
   805	specifically to \path{lake build} failure: the OQ1 nine-item file
   806	that could not type-check imports of \path{Mathlib.NumberTheory},
   807	the OQ5 four-item file that could not import
   808	\path{Mathlib.NumberTheory.Padics.PadicNumbers}, and a smaller
   809	number across OQ2, OQ3, and OQ6. Part~IV unblocks all of these.
   810	
   811	The OQ6 two-line repair --- using
   812	\verb|riemannZeta_ne_zero_of_one_le_re| as identified by codex in
   813	Volume~III --- is now compilable in seconds. (Volume~IV does not
   814	itself execute the repair, since OQ6 is not a Volume~IV target;
   815	but the repair is now mechanical for any future worker.)
   816	
   817	\subsection{Why the engineering matters}
   818	
   819	The toolchain-pinning lesson, which we will lift to a cross-cutting
   820	theme in \cref{sec:themes}, is that infrastructure failure can
   821	masquerade as mathematical insufficiency. Volume~III's verdict
   822	matrix shows seven \emph{incomplete} items that were not
   823	mathematically incomplete; they were build-broken. A naive reading
   824	of Volume~III would conclude that the seven items required
   825	mathematical work; in fact they required a Mathlib pin and a
   826	cache-transfer script. The lesson generalises: any verdict matrix
   827	that conflates \emph{statement-level incompleteness} with
   828	\emph{toolchain-level brokenness} is misleading. Future volumes
   829	should publish the two metrics separately.
   830	
   831	\section{Part V: infra-cauchy-reals}\label{sec:part-v}
   832	
   833	\subsection{Headline contribution}
   834	
   835	Part~V~\cite{Long2026CauchyReals} closes nine concrete gaps in
   836	Booij and M\"ortberg's unmerged \path{Cubical.HITs.CauchyReals}:
   837	
   838	\begin{itemize}
   839	\item Seven gaps closed by direct constructive proof:
   840	$h$-set status of $\Rc$, the closeness algebra, the universal
   841	property of \verb|lim| over rational Cauchy sequences, the
   842	Archimedean lower bound, the canonical $\Q \hookrightarrow \Rc$
   843	embedding's faithfulness, the $\sqrt{2}$ worked example, and the
   844	\verb|eq| path collapse for ultimately-equal sequences.
   845	
   846	\item Two harder gaps reduced to conditional statements:
   847	multiplicative inverse on the apartness-positive locus
   848	(conditional on a Markov-style decidability assumption), and the
   849	L\"ob-style universal property under propositional truncation
   850	(conditional on a closeness-witness propositional-equality
   851	hypothesis).
   852	
   853	\item A worked example computing $\sqrt{2}$ as an explicit element
   854	of $\Rc$ via a digit-stream Cauchy sequence, with all closeness
   855	witnesses constructed.
   856	
   857	\item A Lean shadow (\path{InfraCauchyReals.lean}) proving three
   858	theorems: $h$-set status, embedding faithfulness, and
   859	ultimately-equal path collapse. One \verb|sorry| remains, which
   860	references the corresponding Cubical Agda lemma.
   861	\end{itemize}
   862	
   863	\subsection{Dependency chain to Part~I}
   864	
   865	The single most important content arrow in the entire volume is
   866	$V \to I$: completing CauchyReals turns OQ1's full Cubical Agda
   867	formalisation from a conjecture into a finite engineering effort.
   868	Part~I's Cubical Agda starter contains four boundary postulates
   869	\verb|B1|--\verb|B4| that exactly match four of Part~V's nine
   870	constructor obligations. Once Part~V is merged into
   871	\path{agda/cubical}, the postulates can be discharged mechanically.
   872	
   873	The chain has a third link: from Part~V to Volume~III's OQ2
   874	(analytic continuation), which is gated entirely on CauchyReals.
   875	OQ2 is not a Volume~IV research target, but Part~V's completion
   876	unblocks any Volume~V worker who chooses to pick it up.
   877	
   878	\subsection{Upstreaming plan}
   879	
   880	Part~V documents an explicit plan to submit a PR to
   881	\path{agda/cubical}. The PR depends on the seven directly-proved
   882	gaps; the two conditional gaps are flagged for the maintainers'
   883	discretion. If the PR is rejected (e.g., on stylistic grounds),
   884	the module is maintained as a standalone library importable from
   885	the OQ1 namespace. Either route lets Volume~V proceed.
   886	
   887	\section{Part VI: infra-comparison-lemmas}\label{sec:part-vi}
   888	
   889	\subsection{Headline contribution}
   890	
   891	Part~VI~\cite{Long2026Comparison} delivers \path{InfraComparisonLemmas.lean},
   892	a Lean~4 library exposing nine sorry-free theorems behind a stable
   893	API. The headline content:
   894	
   895	\begin{itemize}
   896	\item \verb|TheoremA_forward|: ZFC-provable $\zeta$-free
   897	field-language sentences transfer to HoTT under the comparison
   898	interpretation.
   899	
   900	\item \verb|TheoremA_reverse|: the converse, available because the
   901	type-class field $\eta_{\mathrm{f.o.}}$ is defined as an iff
   902	(its \verb|.mpr| direction discharges the reverse).
   903	
   904	\item \verb|TheoremB_forward|: $\zeta$-aware transfer modulo HIIT
   905	$\zeta$ definition matching.
   906	
   907	\item Six corollaries: \verb|polynomial_identities_transfer|,
   908	\verb|field_axioms_transfer|, \verb|zeta_free_RH_substatements|,
   909	\verb|injective_morphism_transfer|, \verb|finite_extension_transfer|,
   910	\verb|prime_count_transfer|.
   911	
   912	\item \verb|ConjectureC_reverse|: explicit \verb|axiom| declaration
   913	with statement of what constructive infrastructure
   914	(constructive Henkin model, internal completeness, sheaf-semantic
   915	transfer) is missing. Deferred to Volume~V.
   916	
   917	\item Compilation: \path{lake build} succeeds with 3,307 jobs;
   918	sorry-count zero on the nine theorems.
   919	\end{itemize}
   920	
   921	\subsection{The Theorem~A citation API}
   922	
   923	Part~VI's central engineering contribution is the \emph{stable
   924	citation API}. Volume~III's foundational comparison paper proved
   925	Theorem~A at the HoTT-informal level but did not formalise it; the
   926	OQ1 paper cited Theorem~A as background context, the OQ5 paper did
   927	the same, but neither downstream paper depended on a machine-checked
   928	artefact because none existed.
   929	
   930	Part~VI fixes this. After Part~VI, the OQ1 paper writes:
   931	
   932	\begin{quote}\small
   933	The exact-rational $q_k$ values verified by \verb|decide| in
   934	Volume~III's \path{Zeta2k.lean} transfer to the cubical setting
   935	by \verb|polynomial_identities_transfer|.
   936	\end{quote}
   937	
   938	and the OQ5 paper writes:
   939	
   940	\begin{quote}\small
   941	Field axioms hold in $\Topos_{\mathrm{cond}}$ by
   942	\verb|field_axioms_transfer|.
   943	\end{quote}
   944	
   945	Both citations resolve to a real \verb|theorem| declaration in
   946	\path{InfraComparisonLemmas.lean}. The cross-paper API is
   947	machine-stable: changing the underlying interpretation functor
   948	breaks the build, not the prose.
   949	
   950	\subsection{What Part~VI does not prove}
   951	
   952	Conjecture~C (the reverse direction of the ZFC$\leftrightarrow$HoTT
   953	transfer) is exposed as an \verb|axiom| with explicit precondition
   954	list. Part~VI does \emph{not} prove Conjecture~C; it stabilises the
   955	forward direction so that downstream papers can avoid re-proving it,
   956	and it documents what Volume~V would need to deliver to remove the
   957	axiom.
   958	
   959	The Diaconescu obstruction (\cite{Long2026Comparison} Remark~4.7)
   960	is a boundary case: decidable equality transfers in the proxy
   961	interpretation but not in the cubical interpretation. The
   962	interface contract records this explicitly so that downstream
   963	citations cannot accidentally invoke LEM through a Theorem~A
   964	citation.
   965	
   966	\section{Cross-cutting themes}\label{sec:themes}
   967	
   968	The six worker papers expose five themes that no single one of them
   969	states. We articulate them here.
   970	
   971	\subsection{Theme 1: Toolchain pinning is mathematics}
   972	
   973	The first theme is the \emph{toolchain-pinning lesson}: an
   974	infrastructure failure (Mathlib master moved during the build
   975	window) can mimic mathematical incompleteness in a verdict matrix.
   976	Volume~III's verdict count of 3/0/29 obscures the fact that
   977	roughly seven of the 29 incompletes were toolchain failures, not
   978	mathematical failures. Part~IV makes this measurable: with
   979	Mathlib pinned and the cache pre-warmed, the seven items become
   980	type-correct and (where the proofs are present) \verb|valid|.

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/synthesis.tex | sed -n '1341,1700p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
  1341	narrative shifts: Volume~IV's contribution becomes a careful
  1342	audit rather than a substantive correction.
  1343	
  1344	\item \textbf{Part~V's two conditional gaps may resist closure.} The
  1345	multiplicative-inverse gap requires a Markov-style decidability
  1346	assumption; if Markov's principle is rejected (as it is in some
  1347	constructive schools), the gap remains conditional in
  1348	\path{agda/cubical} master, and the merged PR may have to ship
  1349	with the conditional gaps marked. This does not block Part~I,
  1350	because Part~I's contractibility shadow does not require the
  1351	inverse, but it does limit the scope of the merged module.
  1352	
  1353	\item \textbf{Part~I's $k \ge 2$ shadows may require deeper Bernoulli
  1354	arithmetic than Part~V supplies.} Volume~III's \verb|decide|d
  1355	proofs of $q_1, q_2, q_3$ relied on the rationals' computational
  1356	fragment; the cubical setting may force a slightly different
  1357	Bernoulli encoding that does not reduce by \verb|decide|. If so,
  1358	the Volume~V cubical proofs of contractibility for $k = 2, 3$
  1359	require a re-derivation, not just a port.
  1360	
  1361	\item \textbf{Part~VI's Conjecture~C reverse may be unprovable.} The
  1362	required infrastructure (constructive Henkin model, internal
  1363	completeness, sheaf-semantic transfer) has been outstanding for
  1364	over a decade. If the Volume~V worker concludes that no such
  1365	infrastructure exists in current HoTT, then the Theorem~A
  1366	\emph{forward} direction is the strongest possible result, and
  1367	Conjecture~C is reformulated as a \emph{permanent} no-go rather
  1368	than an open conjecture.
  1369	\end{itemize}
  1370	
  1371	\subsection{Methodological risks}
  1372	
  1373	\begin{itemize}
  1374	\item \textbf{The verdict-matrix arc may not survive peer review.}
  1375	Our projected 12--16~valid count is conservative but not
  1376	external-reviewed. A stricter reviewer might count
  1377	\verb|cache_works| as a smoke-test rather than a theorem, or the
  1378	Part~VI corollaries as immediate consequences of the parent
  1379	theorem rather than independent verdicts. We anticipate a
  1380	post-review verdict of $\sim 10$~valid as a defensible floor.
  1381	
  1382	\item \textbf{The unified framework of
  1383	\cref{sec:unified-framework} is descriptive, not formal.} The
  1384	six-level stratification organises the volume's content but does
  1385	not formalise any new mathematics. A reviewer may ask whether the
  1386	framework adds anything beyond restating the dependency diagram;
  1387	our defence is that it makes the cross-cutting themes of
  1388	\cref{sec:themes} legible as structural facts rather than
  1389	rhetorical observations.
  1390	
  1391	\item \textbf{Cross-paper API stability is asserted, not enforced.}
  1392	Part~VI's interface contract is a Lean type-class structure, so
  1393	type-level changes break the build. But the prose-level
  1394	narrative (e.g., ``Theorem~A licences transferring the $q_k$
  1395	identities'') is not type-checked; a future change in the
  1396	narrative could decouple from the Lean library without breaking
  1397	anything mechanical. We rely on operational discipline (the
  1398	authors are also the API consumers) for this stability.
  1399	\end{itemize}
  1400	
  1401	\subsection{Strategic risks}
  1402	
  1403	\begin{itemize}
  1404	\item \textbf{The volume is a half-step.} Volume~IV does not prove
  1405	RH, does not even close the analytic Langlands gap, does not
  1406	resolve directed univalence for general Segal types. A reader
  1407	expecting a full step is going to be disappointed. Our defence is
  1408	that Volume~IV converts six fuzzy open questions into four
  1409	sharp Volume~V conjectures plus three load-bearing infrastructure
  1410	items, and that this conversion is itself non-trivial work.
  1411	
  1412	\item \textbf{Volume~V may itself be a half-step.} Even if
  1413	Volume~V hits all four named conjectures, RH remains gated on
  1414	the analytic Langlands correspondence, the geometric Langlands
  1415	$\to$ arithmetic Langlands transport, and the actual
  1416	non-triviality of RH itself. A multi-volume programme is the
  1417	honest expectation.
  1418	\end{itemize}
  1419	
  1420	\section{What this volume changes about the programme}\label{sec:programme-shift}
  1421	
  1422	Beyond the per-paper contributions, Volume~IV makes three structural
  1423	changes to the HoTT--Riemann Hypothesis programme as a whole.
  1424	
  1425	\subsection{From open questions to named conjectures}
  1426	
  1427	Volume~III's six OQs were, at their introduction, deliberately fuzzy:
  1428	each was phrased to leave room for the right formalisation to be
  1429	discovered. Volume~IV converts the OQs into named conjectures:
  1430	
  1431	\begin{itemize}
  1432	\item OQ1 $\to$ \emph{The merged-CauchyReals contractibility
  1433	shadow upgrades to a Cubical Agda proof.}
  1434	\item OQ3 $\to$ \emph{The cosmos-internal Yoneda conjecture is
  1435	true.}
  1436	\item OQ5 $\to$ \emph{UCQ at $\aleph_\omega$ admits a positive
  1437	answer.}
  1438	\item Theorem~A reverse $\to$ \emph{Conjecture~C admits the three
  1439	named pieces of constructive infrastructure.}
  1440	\item OQ2, OQ6 $\to$ closed via Volume~IV's infrastructure.
  1441	\end{itemize}
  1442	
  1443	The shift is from ``what is the right formalisation?'' to ``does
  1444	this specific named statement hold?'' This is a strict refinement.
  1445	
  1446	\subsection{From single-paper deliverables to API stacks}
  1447	
  1448	Volume~III published seven papers each with its own Lean stub and
  1449	its own self-contained statements; cross-paper sharing happened in
  1450	prose, not in code. Volume~IV introduces a deliberate stack: Part~IV
  1451	is the toolchain; Parts~V--VI are the foundation libraries; Parts~I,
  1452	III consume those libraries by name. The stack is enforceable at
  1453	build-time: a downstream change that breaks the API breaks the
  1454	build.
  1455	
  1456	This pattern is standard in software engineering but uncommon in
  1457	mathematics. The argument for adopting it is the same as in
  1458	software: shared dependencies amortise, and an explicit interface is
  1459	machine-checkable in a way that prose is not.
  1460	
  1461	\subsection{From verdict counts to verdict structure}
  1462	
  1463	Volume~III's verdict matrix was a flat 3/0/29. Volume~IV introduces
  1464	the four-axis matrix proposed in \cref{sec:themes} (valid /
  1465	invalid / statement-incomplete / toolchain-incomplete) and the
  1466	six-level stratification of \cref{sec:unified-framework} as an
  1467	auxiliary view. Both add structure to what was a flat count.
  1468	
  1469	The shift matters because flat counts conflate qualitatively
  1470	different kinds of progress. A future reader of Volume~III's 3/0/29
  1471	might conclude that 90\% of the matrix was open mathematical
  1472	problems; a four-axis reading reveals that perhaps 60\% was
  1473	intentional scaffolding and 25\% was build-broken, leaving only
  1474	about 15\% as genuine open mathematics. Volume~IV's matrix should
  1475	be read with the same care.
  1476	
  1477	\section{Comparison with related programmes}\label{sec:related-programmes}
  1478	
  1479	Volume~IV's approach --- combining HoTT-native formulation with Lean
  1480	shadowing, infrastructure investment, and explicit no-go theorems
  1481	--- has parallels in several ongoing formal-mathematics programmes.
  1482	
  1483	\subsection{Mathlib and the broader Lean ecosystem}
  1484	
  1485	Mathlib's growth strategy has been to maintain a fast-moving master
  1486	branch and ask downstream consumers to track or pin. Volume~IV's
  1487	Part~IV adopts the pinning posture explicitly. The trade-off ---
  1488	pinning loses access to upstream improvements, but gains
  1489	reproducibility --- is the right one for a multi-volume programme
  1490	in which each volume must be re-runnable years after publication.
  1491	
  1492	\subsection{The Liquid Tensor Experiment and Polynomial Functors}
  1493	
  1494	The Liquid Tensor Experiment~\cite{Castelvecchi2021} formalised
  1495	Scholze's main theorem of liquid vector spaces in Lean; Polynomial
  1496	Functors~\cite{Avigad2024Polynomial} formalised a substantial
  1497	$\infty$-categorical fragment. Both demonstrate that a sufficiently
  1498	disciplined Lean project can formalise content beyond Mathlib's
  1499	current scope. Volume~IV's Part~III takes a more cautious posture:
  1500	the (∞,1)-topos $\Topos_{\mathrm{cond}}$ is not formalised in Lean;
  1501	only the theorem statements are, with proofs marked \verb|sorry|.
  1502	The reason is that condensed mathematics in Lean is itself a
  1503	substantial effort (Topiary, etc.) that is out of Volume~IV's scope.
  1504	Volume~V may revisit this.
  1505	
  1506	\subsection{The agda/cubical project}
  1507	
  1508	The \path{agda/cubical} repository has a high merge bar; Booij and
  1509	M\"ortberg's CauchyReals module sat unmerged for an extended period
  1510	because the full module exceeds the maintainers' sustainable review
  1511	load. Volume~IV's Part~V re-engages the merge effort, with the
  1512	expectation that the seven directly-proved gaps form a defensible
  1513	sub-PR even if the two conditional gaps are deferred. The
  1514	operational lesson is that upstream infrastructure investment
  1515	requires explicit allocation of worker time, not just citation in a
  1516	``future work'' section.
  1517	
  1518	\subsection{The Riehl--Verity cosmos and \rzk}
  1519	
  1520	The \rzk{} proof assistant
  1521	\cite{RiehlShulman2017,KudasovWeinbergerNeumann2025} implements a
  1522	variant of STT/TTT and has been used for the sHoTT and Yoneda
  1523	formalisations. Volume~IV's Part~II writes its formalisation in
  1524	\rzk{} syntax but does not machine-check it (the binary was not
  1525	installed in the Volume~IV build environment). Volume~V should
  1526	remediate. The broader observation is that the
  1527	synthetic-$\infty$-category formalism has matured to the point where
  1528	non-trivial directed-univalence content can be expressed in a real
  1529	proof assistant; Part~II's no-go theorem benefits from this maturity
  1530	in that the proof structure is recognisable to anyone familiar with
  1531	sHoTT.
  1532	
  1533	\section{Discussion}\label{sec:discussion}
  1534	
  1535	\subsection{What Volume~IV is}
  1536	
  1537	Volume~IV is a half-step. It converts Volume~III's collection of
  1538	formulated open questions into a smaller collection of tractable
  1539	named conjectures, plus standing infrastructure for the rest of the
  1540	programme. The conversion is non-trivial but not heroic; the
  1541	Volume~V deliverables remain hard.
  1542	
  1543	The volume's principal honest finding is that
  1544	$\Topos_{\mathrm{cond}}$ \emph{is} elementary in the
  1545	universe-stratified sense, with UCQ at $\aleph_\omega$ as the tight
  1546	remaining gap. This sharpening is the volume's most consequential
  1547	mathematical contribution: it identifies the cardinal coherence,
  1548	not the local axiom check, as the actual obstruction to a
  1549	HoTT-internal analytic Langlands theory.
  1550	
  1551	The volume's second principal contribution is operational: the
  1552	toolchain-pinning pattern, the citation-API pattern, and the
  1553	four-axis verdict matrix are deliverables that any subsequent
  1554	volume of any HoTT-formalisation programme can adopt directly.
  1555	These are infrastructure, in the broadest sense.
  1556	
  1557	\subsection{What Volume~IV is not}
  1558	
  1559	Volume~IV is not a proof of RH. It is not a proof of directed
  1560	univalence for general Segal types; in fact \cref{thm:nogo} shows
  1561	that one specific class of strategies cannot work, and the
  1562	Riehl--Verity reduction is open in the reverse direction. It is not
  1563	a complete elementary $(\infty,1)$-topos certificate for
  1564	$\Topos_{\mathrm{cond}}$; it is an audit that succeeds at five
  1565	axioms in the stratified sense but defers the cardinal coherence to
  1566	Volume~V. It is not a constructive Henkin model for
  1567	ConjectureC\_reverse; it documents what such a model would have to
  1568	look like and exposes the gap as an axiom.
  1569	
  1570	The volume is honest about all of this. The Risk Assessment of
  1571	\cref{sec:risk} flags six technical risks and three methodological
  1572	risks. The unified framework of \cref{sec:unified-framework}
  1573	explicitly distinguishes proofs (L3) from compositions (L4) from
  1574	named conjectures (L5).
  1575	
  1576	\subsection{The synthesis as a deliverable}
  1577	
  1578	The present synthesis paper is itself the L4-deliverable for the
  1579	volume as a whole. Each Volume~IV worker paper is a contribution at
  1580	some level (Part~IV $\to$ L0; Parts~V, VI $\to$ L1; Parts~I, II,
  1581	III $\to$ L2--L3); the synthesis is the L4 layer that makes the
  1582	parts compose. The Volume~IV abstract reads as ``six topics that
  1583	collectively advance the programme''; the synthesis reads as ``the
  1584	six topics fit together in this way and reduce the programme to
  1585	these four named conjectures.'' Without the synthesis, the volume
  1586	is six papers; with it, the volume is a stage.
  1587	
  1588	\section{Conclusion}\label{sec:conclusion}
  1589	
  1590	Volume~IV of the HoTT--Riemann Hypothesis programme delivers six
  1591	worker papers that, in combination, advance the programme from
  1592	Volume~III's collection of formulated open questions to a smaller
  1593	collection of named conjectures plus standing infrastructure for
  1594	the rest of the programme.
  1595	
  1596	The principal Volume~IV contributions:
  1597	
  1598	\begin{enumerate}
  1599	\item \textbf{Part~IV (infra-mathlib-cache):} Mathlib pin,
  1600	pre-warmed cache, CI workflow. \path{lake build} succeeds in
  1601	4.8~seconds with 8020 cached oleans. Unblocks all four
  1602	Lean-based topics.
  1603	
  1604	\item \textbf{Part~V (infra-cauchy-reals):} Seven gaps closed by
  1605	direct proof, two reduced to conditional statements. Worked
  1606	$\sqrt{2}$ example. Lean shadow with three sorry-free theorems.
  1607	Upstream PR plan to \path{agda/cubical}.
  1608	
  1609	\item \textbf{Part~VI (infra-comparison-lemmas):} Theorem~A
  1610	forward and reverse, Theorem~B forward, six corollaries, all
  1611	sorry-free; \verb|ConjectureC_reverse| as explicit deferred
  1612	axiom. \path{lake build} succeeds with 3,307 jobs.
  1613	
  1614	\item \textbf{Part~I (oq1-cubical-zeta):} Cubical Agda starter
  1615	with B1--B4 boundary postulates gated on CauchyReals. Lean
  1616	shadow contractibility for $k = 1$, sorry-count zero.
  1617	Constructive Bernoulli library.
  1618	
  1619	\item \textbf{Part~II (oq3-directed-univalence):} No-go theorem
  1620	(\cref{thm:nogo}); half-reduction theorem
  1621	(\cref{thm:half-reduction-fwd}); rep-theoretic corollary; reverse
  1622	direction identified with cosmos-internal Yoneda conjecture.
  1623	
  1624	\item \textbf{Part~III (oq5-langlands-topos):} Verdict
  1625	\emph{universe-stratified elementary} for $\Topos_{\mathrm{cond}}$;
  1626	UCQ at $\aleph_\omega$ as the tight remaining gap; HoTT-internal
  1627	automorphic representations conditional on UCQ; liquid/solid
  1628	obstruction generalisation; conditional OQ3+OQ5 composition.
  1629	\end{enumerate}
  1630	
  1631	The five cross-cutting themes (toolchain pinning, the CauchyReals
  1632	chain, the Theorem~A citation API, the verdict-matrix arc, no-go as
  1633	contribution) and the unified six-level framework
  1634	(toolchain $\to$ foundation $\to$ statements $\to$ proofs $\to$
  1635	composition $\to$ Volume~V interface) organise the per-paper
  1636	contributions into a single coherent deliverable.
  1637	
  1638	The path to Volume~V is explicit: cosmos-internal Yoneda; UCQ at
  1639	$\aleph_\omega$; \verb|ConjectureC_reverse|; the merged
  1640	\path{Cubical.HITs.CauchyReals}; full Cubical Agda OQ1; \rzk{}
  1641	machine-check of Part~II; OQ2 and OQ6 cleanup. Each is a named
  1642	deliverable with a precise success criterion.
  1643	
  1644	The honest summary of the volume is the one given in the abstract:
  1645	the volume is a half-step, deliberately so, that converts six fuzzy
  1646	open questions into four sharp conjectures plus three load-bearing
  1647	infrastructure items. The programme remains gated on the analytic
  1648	Langlands correspondence and on RH itself. But the gates are
  1649	sharper, the infrastructure stands, and the next volume's targets
  1650	are tractable in a way that the previous volume's targets were not.
  1651	
  1652	\section*{Acknowledgements}
  1653	
  1654	The author thanks the YonedaAI Research Collective for sustained
  1655	support of the HoTT--Riemann Hypothesis programme. Phase~3 review of
  1656	the six worker papers was conducted by Gemini~3.1 Pro; LaTeX
  1657	formatting was reviewed by Codex (OpenAI). All errors are the
  1658	author's.
  1659	
  1660	\begin{thebibliography}{99}
  1661	
  1662	\bibitem{Long2026OQ1}
  1663	M.~Long, \emph{OQ1 --- Full Cubical Agda Formalisation of Coinductive
  1664	$\zeta(2k)$: From Formulation to Formal Proof}, Volume~IV Part~I,
  1665	\textit{The YonedaAI Collaboration}, 2026.
  1666	
  1667	\bibitem{Long2026OQ3}
  1668	M.~Long, \emph{OQ3 --- Directed Univalence for Non-Discrete Types: A
  1669	No-Go Theorem and a Half-Reduction}, Volume~IV Part~II,
  1670	\textit{The YonedaAI Collaboration}, 2026.
  1671	
  1672	\bibitem{Long2026OQ5}
  1673	M.~Long, \emph{Identifying the $(\infty,1)$-Topos for Analytic
  1674	Langlands: A Rasekh-Axiom Audit of $\mathcal{E}_{\mathrm{cond}}$ with
  1675	Cardinal-Stratification Caveats}, Volume~IV Part~III,
  1676	\textit{The YonedaAI Collaboration}, 2026.
  1677	
  1678	\bibitem{Long2026MathlibCache}
  1679	M.~Long, \emph{Cross-Cutting Infrastructure I: A Pre-Warmed Mathlib
  1680	Build Cache for Volume~IV of the HoTT--Riemann Programme},
  1681	Volume~IV Part~IV,
  1682	\textit{The YonedaAI Collaboration}, 2026.
  1683	
  1684	\bibitem{Long2026CauchyReals}
  1685	M.~Long, \emph{Cross-Cutting Infrastructure II: Completing
  1686	\path{Cubical.HITs.CauchyReals}}, Volume~IV Part~V,
  1687	\textit{The YonedaAI Collaboration}, 2026.
  1688	
  1689	\bibitem{Long2026Comparison}
  1690	M.~Long, \emph{Cross-Cutting Infrastructure III: The Comparison
  1691	Lemma Library: From Theorem~A to a Stable Citation API},
  1692	Volume~IV Part~VI,
  1693	\textit{The YonedaAI Collaboration}, 2026.
  1694	
  1695	\bibitem{Vol3LeanVerdicts}
  1696	\emph{Volume~III Lean Verdict Matrix},
  1697	\path{reviews/lean-verdicts.md},
  1698	\textit{hott-riemann-hypothesis} repository, 2026.
  1699	
  1700	\bibitem{OQ1Verdict}

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/synthesis.tex | sed -n '981,1340p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   981	
   982	The lesson generalises beyond Volume~IV. Any formal-verification
   983	project that depends on a moving-target dependency (Mathlib,
   984	\path{agda/cubical}, the \rzk{} binary) is exposed to this confusion.
   985	The remedy is operational discipline:
   986	
   987	\begin{enumerate}
   988	\item Pin every dependency to a commit hash.
   989	\item Cache the build artefacts.
   990	\item Treat infrastructure failure as a separate verdict category
   991	from mathematical incompleteness.
   992	\end{enumerate}
   993	
   994	We propose that future volumes report a \emph{four-axis verdict
   995	matrix}: \emph{valid}, \emph{invalid}, \emph{statement-incomplete}
   996	(intentional scaffold), \emph{toolchain-incomplete} (build-broken).
   997	The Volume~IV target matrix in our terms is approximately
   998	12--16~valid / 0--2~invalid / 15~statement-incomplete /
   999	$\le 2$~toolchain-incomplete (down from $\sim 7$ in Volume~III).
  1000	
  1001	\subsection{Theme 2: The CauchyReals dependency chain}
  1002	
  1003	The second theme is the \emph{CauchyReals dependency chain}. A
  1004	single piece of upstream infrastructure (Booij--M\"ortberg's
  1005	unfinished module) gates two Volume~III research targets (OQ1, OQ2),
  1006	plus the Volume~II Part~II commitment. Volume~IV's Part~V
  1007	addresses the chain head-on: complete the module, upstream the PR,
  1008	and unblock the downstream work in one move.
  1009	
  1010	The pattern is a generic feature of formal-mathematics ecosystems:
  1011	foundation libraries are load-bearing in a way that papers are not,
  1012	and a foundation library left at 95\% complete is functionally as
  1013	broken as one that is 0\% complete. Volume~IV's recognition of this
  1014	pattern --- and its decision to allocate a full worker paper to it
  1015	(Part~V) rather than treating it as background --- is the
  1016	operational lesson.
  1017	
  1018	\subsection{Theme 3: The Theorem~A citation API}
  1019	
  1020	The third theme is the \emph{citation API} as deliverable. Theorem~A
  1021	of Volume~III's foundational comparison paper is conceptually
  1022	simple (forward transfer of $\zeta$-free statements) but
  1023	operationally invisible until it has a name a Lean file can resolve.
  1024	Part~VI is, fundamentally, an exercise in API design: it picks the
  1025	right theorem name for downstream consumers, exposes a small set of
  1026	named corollaries, and fixes the type-class structure
  1027	(\verb|InterpretationFunctor|) that makes the corollaries
  1028	parametric in the underlying interpretation.
  1029	
  1030	The result is that OQ1 and OQ5 stop re-proving Theorem~A. They cite
  1031	it. The cross-paper coupling is reduced from prose-level to
  1032	type-level: a change in the comparison interpretation breaks the
  1033	Lean build, not just the prose.
  1034	
  1035	\subsection{Theme 4: The verdict-matrix arc}
  1036	
  1037	The fourth theme is the \emph{verdict-matrix arc} from Volume~III
  1038	to Volume~IV. \cref{tab:verdict-arc} summarises.
  1039	
  1040	\begin{table}[h]
  1041	\centering
  1042	\begin{tabular}{lcc}
  1043	\toprule
  1044	Verdict bucket & Volume III & Volume IV (projected) \\
  1045	\midrule
  1046	Valid & 3 & 12--16 \\
  1047	Invalid & 0 & 0--2 \\
  1048	Statement-incomplete (scaffold) & $\sim 22$ & $\sim 15$ \\
  1049	Toolchain-incomplete (build-broken) & $\sim 7$ & 0--2 \\
  1050	\midrule
  1051	Total declared statements & 32 & 29--35 \\
  1052	\bottomrule
  1053	\end{tabular}
  1054	\caption{Verdict-matrix arc from Volume~III to Volume~IV. The
  1055	volumes are not strictly comparable because Volume~IV declares
  1056	statements at different granularity, but the qualitative shift is
  1057	clear: valid count rises from 3 to 12--16 with the new \emph{valid}
  1058	items being machine-checked HoTT-native theorems (not just
  1059	finite-shadow definitional identities), and the toolchain-incomplete
  1060	count drops from $\sim 7$ to 0--2.}
  1061	\label{tab:verdict-arc}
  1062	\end{table}
  1063	
  1064	The qualitative shift is what matters. Volume~III's three valid
  1065	items were finite-shadow definitional identities discharged by
  1066	\verb|rfl|; Volume~IV's projected 12--16 valid items include
  1067	genuine theorems (\verb|cache_works|, \verb|polynomial_identities_transfer|,
  1068	\verb|field_axioms_transfer|, \verb|TheoremA_forward|,
  1069	\verb|TheoremB_forward|, six Part~VI corollaries, three Part~V
  1070	constructive lemmas, the Part~I $k = 1$ contractibility shadow,
  1071	\ldots). The arc is the volume's mechanically defensible claim to
  1072	progress.
  1073	
  1074	\subsection{Theme 5: No-go is a contribution}
  1075	
  1076	The fifth theme is the \emph{no-go-as-contribution} principle.
  1077	Part~II's \cref{thm:nogo} is not a failure to prove
  1078	\textbf{DU-Seg}; it is a positive theorem that a specific class of
  1079	proof strategies cannot work, with a precisely identified structural
  1080	obstruction. The principle is broader than Part~II:
  1081	
  1082	\begin{itemize}
  1083	\item Volume~III's OQ4 paper called its no-go observation a
  1084	``no-go'' but did not prove a theorem; it gave an
  1085	\emph{observation}. Part~II upgrades the observation to a
  1086	theorem with a structural lemma (\cref{nogo:fibre-prelim} in
  1087	Part~II) about the parallel-pair fibre.
  1088	
  1089	\item Part~III's UCQ analysis is a no-go-of-sorts for the loose
  1090	``E\_cond is elementary'' phrasing: it shows that the local
  1091	axiom check succeeds, but that the universe-coherence question
  1092	is the actual hard problem. This is not labelled a no-go in
  1093	Part~III, but it has the same logical shape: it converts a
  1094	formulated claim into a precisely identified residual conjecture.
  1095	
  1096	\item Part~VI's Conjecture~C \verb|axiom| declaration is a no-go
  1097	adjacent: it does not prove Conjecture~C false, it documents
  1098	what Volume~V would need to deliver and exposes the gap as an
  1099	explicit \verb|axiom| in the Lean library.
  1100	\end{itemize}
  1101	
  1102	The principle generalises: in a formal-verification programme,
  1103	articulating a precise residual gap is itself a contribution. The
  1104	opposite --- carrying an unanalysed gap forward as ``conjecture'' or
  1105	``open question'' --- defers analysis indefinitely. Volume~IV's
  1106	shift from Volume~III's open questions to Volume~IV's precisely
  1107	named conjectures (cosmos-internal Yoneda; UCQ; ConjectureC\_reverse;
  1108	the merged Cubical Agda library) is the operational application of
  1109	the principle.
  1110	
  1111	\section{A unified mathematical framework}\label{sec:unified-framework}
  1112	
  1113	We propose a unified mathematical framework spanning all six topics:
  1114	the \emph{stratified-internal-language} view. The framework is
  1115	prescriptive rather than descriptive --- it does not formalise any
  1116	new mathematics, but it organises the existing content of the volume
  1117	into a single hierarchy.
  1118	
  1119	\subsection{The stratification}
  1120	
  1121	The framework has six levels, each strictly above the previous one:
  1122	
  1123	\begin{enumerate}
  1124	\item[(L0)] \textbf{Toolchain.} Pinned compilers (Lean 4.13.0,
  1125	Cubical Agda 2.6+, \rzk{} 0.7.0), pinned dependencies (Mathlib at
  1126	a specific commit), pre-warmed caches, CI workflows.
  1127	
  1128	\item[(L1)] \textbf{Foundation.} Constructive infrastructure: the
  1129	HIIT $\Rc$ (Part~V), the comparison library (Part~VI), the
  1130	finite-Segal toy (Part~II's \cref{sec:finite}). These are the
  1131	``standard library'' for the rest of the volume.
  1132	
  1133	\item[(L2)] \textbf{Statements.} Precisely formulated theorems and
  1134	conjectures, type-checked at the Lean / Cubical Agda / \rzk{}
  1135	level. Examples: $\Pzeta$ (Part~I), \textbf{DU-Seg} (Part~II),
  1136	$\Topos_{\mathrm{cond}}$ universe-stratified elementary
  1137	(Part~III).
  1138	
  1139	\item[(L3)] \textbf{Proofs.} Machine-checked discharges of
  1140	statements at L2. Examples: the $k = 1$ contractibility shadow
  1141	(Part~I), the no-go theorem (Part~II), the (E1)--(E4) verdicts
  1142	on $\Topos_{\mathrm{cond}}$ (Part~III), Theorem~A forward
  1143	direction (Part~VI), the seven CauchyReals gaps (Part~V).
  1144	
  1145	\item[(L4)] \textbf{Composition.} Cross-paper APIs that allow
  1146	downstream consumers to cite L3 results by name. Examples:
  1147	\verb|polynomial_identities_transfer| (Part~VI, used by Part~I),
  1148	\verb|field_axioms_transfer| (Part~VI, used by Part~III), the
  1149	boundary postulates \verb|B1|--\verb|B4| (Part~I, instantiated
  1150	by Part~V), \cref{thm:half-reduction-fwd} (Part~II, used by
  1151	Part~III).
  1152	
  1153	\item[(L5)] \textbf{Open conjectures and the Volume~V interface.}
  1154	Named gaps with precise statements. Examples: cosmos-internal
  1155	Yoneda (Part~II), UCQ at $\aleph_\omega$ (Part~III),
  1156	\verb|ConjectureC_reverse| (Part~VI), the merged
  1157	\path{Cubical.HITs.CauchyReals} PR
  1158	(Part~V), the full Cubical Agda formalisation of OQ1 (Part~I).
  1159	\end{enumerate}
  1160	
  1161	\subsection{The framework as a sheaf}
  1162	
  1163	The stratification is naturally a sheaf, in the following informal
  1164	sense: each level $\mathrm{L}_n$ assigns to each part of the volume
  1165	a set of artefacts, with restriction maps $\rho_n : \mathrm{L}_n \to
  1166	\mathrm{L}_{n-1}$ given by ``forget the $n$th-level structure.''
  1167	\cref{fig:sheaf} schematises.
  1168	
  1169	\begin{figure}[h]
  1170	\centering
  1171	\begin{tikzpicture}[
  1172	    node distance=8mm and 12mm,
  1173	    level/.style={rectangle, draw, rounded corners, minimum width=78mm,
  1174	                  minimum height=8mm, font=\small\sffamily, fill=gray!8},
  1175	    arrow/.style={-{Stealth[length=2.5mm]}, thick},
  1176	]
  1177	\node[level] (l0) {L0 Toolchain (Part IV: lean-cache.yml; Lean 4.13.0; Mathlib pin)};
  1178	\node[level, above=of l0] (l1) {L1 Foundation ($\mathbb{R}_c$; comparison library; finite Segal)};
  1179	\node[level, above=of l1] (l2) {L2 Statements ($P_{\zeta(2k)}$; DU-Seg; UCQ)};
  1180	\node[level, above=of l2] (l3) {L3 Proofs (contr. shadow; no-go; (E1)--(E4); Thm~A; 7 gaps)};
  1181	\node[level, above=of l3] (l4) {L4 Composition (polynomial transfer; B1--B4; half-reduction)};
  1182	\node[level, above=of l4] (l5) {L5 Volume V interface (Yoneda conj.; UCQ; ConjectureC; merged PR)};
  1183	
  1184	\draw[arrow] (l0) -- (l1) node[midway, right, font=\footnotesize] {};
  1185	\draw[arrow] (l1) -- (l2);
  1186	\draw[arrow] (l2) -- (l3);
  1187	\draw[arrow] (l3) -- (l4);
  1188	\draw[arrow] (l4) -- (l5);
  1189	\end{tikzpicture}
  1190	\caption{The stratification of Volume~IV's content. Each level
  1191	adds structure that the level below does not see. Restriction maps
  1192	go downward (forgetting the $n$th level structure to expose the
  1193	$(n-1)$th); construction goes upward (each level builds on the
  1194	previous).}
  1195	\label{fig:sheaf}
  1196	\end{figure}
  1197	
  1198	\subsection{The framework's role in this synthesis}
  1199	
  1200	The framework's purpose is not to formalise new mathematics but to
  1201	provide a vocabulary in which the cross-cutting themes of
  1202	\cref{sec:themes} become structural rather than rhetorical:
  1203	
  1204	\begin{itemize}
  1205	\item Theme~1 (toolchain pinning is mathematics) is the observation
  1206	that L0 is non-trivial.
  1207	
  1208	\item Theme~2 (the CauchyReals chain) is the observation that L1
  1209	load-bears on L3 across multiple parts.
  1210	
  1211	\item Theme~3 (the Theorem~A citation API) is the observation that
  1212	L4 is a \emph{deliverable}, not just a side-effect of L3.
  1213	
  1214	\item Theme~4 (the verdict-matrix arc) is a quantitative summary
  1215	of progress at L3.
  1216	
  1217	\item Theme~5 (no-go is a contribution) is the observation that L5
  1218	\emph{precision} is itself a unit of value.
  1219	\end{itemize}
  1220	
  1221	The framework also makes Volume~IV's claim to progress legible at a
  1222	glance: Volume~III delivered partial L2 and minimal L3 across most
  1223	topics; Volume~IV delivered solid L0--L1 across all topics, partial
  1224	L3 on the OQs, and full L4 on the infrastructure parts.
  1225	
  1226	\section{Path to Volume~V}\label{sec:volume-v}
  1227	
  1228	Volume~IV reduces Volume~III's six open questions to a smaller set
  1229	of named conjectures. Volume~V's principal targets are listed in
  1230	\cref{tab:vol-v}.
  1231	
  1232	\begin{table}[h]
  1233	\centering
  1234	\begin{tabular}{p{43mm}p{52mm}p{50mm}}
  1235	\toprule
  1236	Volume~V target & Source in Volume~IV & What success looks like \\
  1237	\midrule
  1238	Cosmos-internal Yoneda conjecture
  1239	& Part~II, \cref{thm:half-reduction-fwd} reverse direction
  1240	& A theorem in the Riehl--Verity cosmos $\mathcal{K}_{\CSS}$
  1241	demonstrating closure under lax pullback implies \textbf{DU-Seg}.
  1242	\\[2pt]
  1243	UCQ at $\aleph_\omega$
  1244	& Part~III, \cref{conj:UCQ}
  1245	& Either an explicit $\kappa^\star$ at which all relevant
  1246	analytic-Langlands objects fit, or a counterexample showing they
  1247	cannot fit at any single cardinal.
  1248	\\[2pt]
  1249	\verb|ConjectureC_reverse|
  1250	& Part~VI, deferred axiom
  1251	& A constructive Henkin model + internal completeness theorem +
  1252	sheaf-semantic transfer principle, sufficient to discharge the
  1253	reverse direction of the ZFC$\leftrightarrow$HoTT comparison.
  1254	\\[2pt]
  1255	Merged \path{Cubical.HITs.CauchyReals}
  1256	& Part~V, upstream PR plan
  1257	& A merged PR in \path{agda/cubical} containing the seven
  1258	directly-proved gaps and (where possible) the two conditional gaps,
  1259	with the cubical maintainers' approval.
  1260	\\[2pt]
  1261	Full Cubical Agda OQ1
  1262	& Part~I, boundary postulates B1--B4
  1263	& Discharge of B1--B4 against the merged CauchyReals,
  1264	producing a fully Cubical-Agda contractibility proof for $k = 1, 2, 3$
  1265	with sorry-count zero.
  1266	\\[2pt]
  1267	\rzk{} machine-check of Part~II
  1268	& Part~II, literate \rzk{} files
  1269	& Installation of the \rzk{} binary in the Volume~V build
  1270	environment and machine-checking of the literate files.
  1271	\\[2pt]
  1272	OQ2 + OQ6 cleanup
  1273	& Volume~III leftovers
  1274	& OQ2 picked up via Part~V's CauchyReals; OQ6 closed via Part~IV's
  1275	two-line repair.
  1276	\\
  1277	\bottomrule
  1278	\end{tabular}
  1279	\caption{Volume~V principal targets. Each is a named conjecture or
  1280	deliverable derived from a Volume~IV worker paper. The targets are
  1281	\emph{tractable} in the sense that each has a precise statement and
  1282	a concrete success criterion.}
  1283	\label{tab:vol-v}
  1284	\end{table}
  1285	
  1286	\subsection{Sequencing}
  1287	
  1288	We propose the following Volume~V execution sequence:
  1289	
  1290	\begin{enumerate}
  1291	\item \textbf{First sprint.} Merge \path{Cubical.HITs.CauchyReals};
  1292	discharge B1--B4 in Part~I; promote OQ1's $k = 1, 2, 3$
  1293	contractibility shadows to full Cubical Agda proofs; install the
  1294	\rzk{} binary and machine-check Part~II's literate files.
  1295	
  1296	\item \textbf{Second sprint.} Tackle UCQ. The Rasekh--Zhu fractured
  1297	condensed structure~\cite{RasekhZhu2026} is the closest existing
  1298	result; the Volume~V worker should examine whether the
  1299	fractured structure provides a single cardinal level at which the
  1300	relevant analytic-Langlands objects fit.
  1301	
  1302	\item \textbf{Third sprint.} The cosmos-internal Yoneda conjecture
  1303	(reverse direction of \cref{thm:half-reduction-fwd}). This is
  1304	the hardest of the four conjectures and may itself require a
  1305	Volume~VI.
  1306	
  1307	\item \textbf{Fourth sprint.} \verb|ConjectureC_reverse|. This
  1308	requires constructive model theory infrastructure that is not in
  1309	Mathlib; a separate Volume~V foundation effort may be needed.
  1310	\end{enumerate}
  1311	
  1312	\subsection{What is unchanged}
  1313	
  1314	Volume~IV does not remove any Volume~III commitment. The HoTT-RH
  1315	proposition $\mathsf{RH} := \prod_{s : \C_c} \zeta(s) = 0 \to
  1316	\mathsf{IsNonTrivial}(s) \to \mathrm{Re}(s) =_{\Rc} 1/2$ remains the
  1317	ultimate target. The six-gate roadmap of Volume~II
  1318	Part~VI remains structurally intact. Volume~IV closes Gates~1--3
  1319	modulo CauchyReals and Theorem~A; Volume~V's first two sprints
  1320	finish those closures.
  1321	
  1322	\section{Risk assessment}\label{sec:risk}
  1323	
  1324	We are explicit about Volume~IV's failure modes.
  1325	
  1326	\subsection{Technical risks}
  1327	
  1328	\begin{itemize}
  1329	\item \textbf{Part~II's no-go theorem may admit a more permissive
  1330	formulation.} \cref{thm:nogo} excludes proofs of \textbf{DU-Seg}
  1331	that follow the GWB four-step pattern. A future proof using a
  1332	different pattern --- e.g., the directed-J-rule of
  1333	\cite{AltenkirchNeumann2024} --- is not excluded. The no-go is
  1334	therefore relative to a strategy class, not absolute.
  1335	
  1336	\item \textbf{Part~III's UCQ conjecture may turn out to be
  1337	unfounded.} If $\Sm(\GL(n, \AAA_\Q))$ in fact fits at $\aleph_1$
  1338	(contra Proposition~4.4), then Volume~III's loose claim was
  1339	correct and Volume~IV's UCQ analysis is overcautious. The Volume~V
  1340	target remains the same (verify the cardinal level), but the

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/synthesis.tex | sed -n '1701,1880p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
  1701	\emph{OQ1 Lean Verdict},
  1702	\path{reviews/oq1-coalgebraic-zeta-2k-lean-verdict.md},
  1703	\textit{hott-riemann-hypothesis} repository, 2026.
  1704	
  1705	\bibitem{OQ5Verdict}
  1706	\emph{OQ5 Lean Verdict},
  1707	\path{reviews/oq5-infinity-topos-analytic-langlands-lean-verdict.md},
  1708	\textit{hott-riemann-hypothesis} repository, 2026.
  1709	
  1710	\bibitem{Vol3OQ1}
  1711	M.~Long, \emph{Coinductive Witnesses for $\zeta(2k)$: A Streaming
  1712	Presentation of the Euler--Bernoulli Identity in HoTT}, Volume~III
  1713	OQ1, \textit{The YonedaAI Collaboration}, 2026.
  1714	
  1715	\bibitem{GWB2024}
  1716	D.~Gratzer, J.~Weinberger, U.~Buchholtz, \emph{Directed Univalence in
  1717	Simplicial Homotopy Type Theory}, arXiv:2407.09146, 2024.
  1718	
  1719	\bibitem{BuchholtzGratzer2025}
  1720	U.~Buchholtz, D.~Gratzer, \emph{Cocompleteness in Simplicial Homotopy
  1721	Type Theory}, TYPES 2025.
  1722	
  1723	\bibitem{AltenkirchNeumann2024}
  1724	T.~Altenkirch, J.~Neumann, \emph{Synthetic 1-Categories in Directed
  1725	Type Theory}, arXiv:2410.19520, 2024.
  1726	
  1727	\bibitem{RiehlVerity}
  1728	E.~Riehl, D.~Verity, \emph{Elements of $\infty$-Category Theory},
  1729	Cambridge University Press, 2022.
  1730	
  1731	\bibitem{RiehlShulman2017}
  1732	E.~Riehl, M.~Shulman, \emph{A Type Theory for Synthetic
  1733	$\infty$-Categories}, arXiv:1705.07442, 2017.
  1734	
  1735	\bibitem{KudasovWeinbergerNeumann2025}
  1736	N.~Kudasov, J.~Weinberger, J.~Neumann, \emph{rzk: a proof assistant
  1737	for synthetic $\infty$-categories}, project documentation,
  1738	\path{rzk-lang.github.io}, 2025.
  1739	
  1740	\bibitem{Rasekh2018}
  1741	N.~Rasekh, \emph{A Theory of Elementary Higher Toposes},
  1742	arXiv:1805.03805, 2018.
  1743	
  1744	\bibitem{RasekhZhu2026}
  1745	N.~Rasekh, B.~Zhu, \emph{Fractured Structures in Condensed
  1746	Mathematics}, arXiv:2603.09618, 2026.
  1747	
  1748	\bibitem{ClausenScholze2019}
  1749	D.~Clausen, P.~Scholze, \emph{Lectures on Condensed Mathematics},
  1750	Bonn lecture notes, 2019.
  1751	
  1752	\bibitem{ClausenScholzeAnalyticStacks2024}
  1753	D.~Clausen, P.~Scholze, \emph{Lectures on Analytic Stacks},
  1754	ongoing, 2024.
  1755	
  1756	\bibitem{GaitsgoryRaskin2024}
  1757	D.~Gaitsgory, S.~Raskin, et al., \emph{Proof of the Geometric
  1758	Langlands Conjecture, I--V}, arXiv:2405.03599 and four follow-ons,
  1759	2024--2025.
  1760	
  1761	\bibitem{Booij2020}
  1762	A.~Booij, \emph{Analysis in Univalent Type Theory}, PhD thesis,
  1763	University of Birmingham, 2020.
  1764	
  1765	\bibitem{MortbergVezzosi2019}
  1766	A.~M\"ortberg, A.~Vezzosi, \emph{Cubical Agda: A Dependently Typed
  1767	Programming Language with Univalence and Higher Inductive Types},
  1768	JFP 31, 2019.
  1769	
  1770	\bibitem{DoreCavalloMortberg2024}
  1771	S.~Dor\'e, E.~Cavallo, A.~M\"ortberg, \emph{Automating Boundary
  1772	Filling in Cubical Agda}, FSCD 2024.
  1773	
  1774	\bibitem{Castelvecchi2021}
  1775	D.~Castelvecchi, \emph{Mathematicians welcome computer-assisted
  1776	proof in `grand unification' theory}, Nature 595, 18--19, 2021.
  1777	
  1778	\bibitem{Avigad2024Polynomial}
  1779	J.~Avigad et al., \emph{Polynomial Functors: A Mathematical Theory of
  1780	Interaction}, ongoing Lean formalisation, 2024.
  1781	
  1782	\bibitem{Serre1977}
  1783	J.-P.~Serre, \emph{Linear Representations of Finite Groups},
  1784	Springer GTM 42, 1977.
  1785	
  1786	\bibitem{diaconescu1975axiom}
  1787	R.~Diaconescu, \emph{Axiom of choice and complementation}, Proc. AMS
  1788	51, 175--178, 1975.
  1789	
  1790	\end{thebibliography}
  1791	
  1792	\end{document}

exec
/usr/local/bin/zsh -lc "rg -n \"(Cref|cref|ref|cite|label|path|url|includegraphics|begin\\{(figure|table|longtable|tabular|tikzpicture|lstlisting|quote)\\}|TODO|FIXME|undefined|overfull|underfull)\" papers/latex/synthesis.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
41:% --- xurl for URL line breaking ---
42:\usepackage{xurl}
45:\usepackage{hyperref}
46:\usepackage{cleveref}
102:% `\path` is already defined by hyperref; we provide our own only if not present.
103:\providecommand{\path}[1]{\texttt{#1}}
104:\renewcommand{\path}[1]{\texttt{#1}}
110:    \begin{tikzpicture}[remember picture, overlay]
132:\texttt{research@yonedaai.com} $\cdot$ \url{https://yonedaai.com}}
145:infrastructure failure (\path{lake build} blocked on Mathlib~master in a
167:no-go, topos audit) is a sheaf of refinements of the level beneath
168:it. We close with a path to Volume~V, an explicit risk assessment of
191:\section{Introduction}\label{sec:intro}
205:29~incomplete~\cite{Vol3LeanVerdicts}. The three valid items were
209:infrastructure failures (\path{lake build} blocked).
221:of Booij--M\"ortberg's \path{Cubical.HITs.CauchyReals}, the
226:(\path{InfraComparisonLemmas.lean}) that downstream papers can
227:cite by name. This stabilises the cross-paper API.
231:deliverables: OQ1 cites Part~VI for polynomial-identity transfer of
235:\rzk{}-formalisation of the partial result; OQ5 cites Part~VI for
244:six worker papers \cite{Long2026OQ1, Long2026OQ3, Long2026OQ5,
250:\item \textbf{Composition narrative.} Section~\ref{sec:dependency}
255:\item \textbf{Cross-cutting themes.} Section~\ref{sec:themes}
262:Section~\ref{sec:unified-framework} proposes a unified
265:specialises to the level beneath it via a refinement morphism.
267:\item \textbf{Path forward.} Section~\ref{sec:volume-v} lists the
269:have now been reduced to. Section~\ref{sec:risk} gives an honest
290:ordering set out in Section~\ref{sec:dependency}.
292:\section{Volume~III postmortem and Volume~IV remit}\label{sec:postmortem}
296:Volume~III's lean verdict matrix~\cite{Vol3LeanVerdicts} is reproduced
297:in \cref{tab:vol3-verdict}. Three results were marked
299:\path{lean/oq4-directed-univalence-non-discrete/DirectedSegal.lean},
305:\begin{table}[h]
307:\begin{tabular}{lccc}
321:\caption{Volume~III lean verdict matrix~\cite{Vol3LeanVerdicts}.
324:files~\cite{Vol3LeanVerdicts,OQ1Verdict,OQ5Verdict} flagged
329:\label{tab:vol3-verdict}
337:\path{lake build} could not even type-check the file because Mathlib
363:\item Build the cache (Part~IV) so that \path{lake build} succeeds in
370:library that exposes Theorem~A by name, so OQ1 and OQ5 can cite
381:theorem (\cref{thm:nogo} below) plus a half-reduction to a
394:\section{The compositional dependency diagram}\label{sec:dependency}
401:infrastructure papers come first. \cref{fig:dep} exhibits the
404:\begin{figure}[h]
406:\begin{tikzpicture}[
447:cites or instantiates a result in the lower node); dashed arrows
455:\label{fig:dep}
477:Part~II's half-reduction theorem (\cref{thm:half-reduction-fwd}),
488:\begin{principle}[Stratified composition]\label{prin:stratified}
489:Each Volume~IV deliverable refines a Volume~III formulation by
493:\begin{enumerate}[label=(L\arabic*)]
499:to cite the statement by name.
511:Sections~\ref{sec:part-i}--\ref{sec:part-vi}.
513:\section{Part I: oq1-cubical-zeta}\label{sec:part-i}
517:Part~I~\cite{Long2026OQ1} converts Volume~III's coinductive
535:\path{agda/cubical} master, treating CauchyReals as an axiom; the
572:is merged into \path{agda/cubical}, the postulates can be
584:sense of~\cite{Vol3OQ1}: it captures the propositional content
598:\section{Part II: oq3-directed-univalence}\label{sec:part-ii}
602:Part~II~\cite{Long2026OQ3} delivers two new results plus a
606:\cite{Long2026OQ3} Theorem~5.1]
607:\label{thm:nogo}
611:GWB four-step pattern (\cite{GWB2024}, four steps recapitulated in
612:\cref{sec:framework-recap}) implies that the universal coCartesian
620:\begin{theorem}[Half-reduction, \cite{Long2026OQ3} Theorem~6.3]
621:\label{thm:half-reduction-fwd}
636:\Cref{thm:nogo} is the chief output of Part~II. It is a
646:Segal spaces, or an alternative directed framework~\cite{AltenkirchNeumann2024}.
654:\item \textbf{It refines the Volume~III conjecture into a
656:Volume~III is upgraded in \cref{thm:half-reduction-fwd} to the
663:cross-cutting theme in Section~\ref{sec:themes}, is exemplified
680:contribution to the verdict matrix is therefore:
691:\section{Part III: oq5-langlands-topos}\label{sec:part-iii}
695:Part~III~\cite{Long2026OQ5} delivers the audit of
701:elementary, \cite{Long2026OQ5} Theorem~3.6]\label{thm:cond-strat}
712:\cite{Long2026OQ5} Definition~4.1]\label{conj:UCQ}
717:$\Topos_{\mathrm{cond}}$ from \cref{thm:cond-strat}.
720:The conjecture is open. \cite{Long2026OQ5} Proposition~4.4 shows
740:\item Liquid/solid generalisation: \cite{Long2026OQ5}
746:(\cite{Long2026OQ5} Section~5) provides a partial workaround at
749:\item HoTT-internal automorphic representations: \cite{Long2026OQ5}
762:Part~II's no-go theorem closes this direct route. Part~III therefore
766:\cite{Long2026OQ5} Theorem~8.1]\label{thm:oq3-oq5-comp}
769:\cref{thm:half-reduction-fwd}), $\Topos_{\mathrm{cond}}$ admits an
775:\section{Part IV: infra-mathlib-cache}\label{sec:part-iv}
779:Part~IV~\cite{Long2026MathlibCache} delivers the toolchain
784:\item Mathlib pinned to a specific commit hash; \path{lake-manifest.json}
787:\item \path{lake build} succeeds in 4.8 seconds with 8020 cached
788:\path{.olean} files (vs. Volume~III's failure on
789:\path{lake build}).
791:\item GitHub Actions CI workflow \path{.github/workflows/lean-cache.yml}
792:provided; \path{scripts/lean-build-all.sh} for local builds.
795:\path{lean/InfraMathlibCache.lean}: a \verb|cache_works| theorem
804:verdicts~\cite{OQ1Verdict, OQ5Verdict} attribute approximately seven
805:specifically to \path{lake build} failure: the OQ1 nine-item file
806:that could not type-check imports of \path{Mathlib.NumberTheory},
808:\path{Mathlib.NumberTheory.Padics.PadicNumbers}, and a smaller
820:theme in \cref{sec:themes}, is that infrastructure failure can
831:\section{Part V: infra-cauchy-reals}\label{sec:part-v}
835:Part~V~\cite{Long2026CauchyReals} closes nine concrete gaps in
836:Booij and M\"ortberg's unmerged \path{Cubical.HITs.CauchyReals}:
844:\verb|eq| path collapse for ultimately-equal sequences.
857:\item A Lean shadow (\path{InfraCauchyReals.lean}) proving three
859:ultimately-equal path collapse. One \verb|sorry| remains, which
860:references the corresponding Cubical Agda lemma.
871:\path{agda/cubical}, the postulates can be discharged mechanically.
881:\path{agda/cubical}. The PR depends on the seven directly-proved
887:\section{Part VI: infra-comparison-lemmas}\label{sec:part-vi}
891:Part~VI~\cite{Long2026Comparison} delivers \path{InfraComparisonLemmas.lean},
917:\item Compilation: \path{lake build} succeeds with 3,307 jobs;
926:OQ1 paper cited Theorem~A as background context, the OQ5 paper did
932:\begin{quote}\small
934:Volume~III's \path{Zeta2k.lean} transfer to the cubical setting
940:\begin{quote}\small
946:\path{InfraComparisonLemmas.lean}. The cross-paper API is
959:The Diaconescu obstruction (\cite{Long2026Comparison} Remark~4.7)
966:\section{Cross-cutting themes}\label{sec:themes}
984:\path{agda/cubical}, the \rzk{} binary) is exposed to this confusion.
1030:The result is that OQ1 and OQ5 stop re-proving Theorem~A. They cite
1038:to Volume~IV. \cref{tab:verdict-arc} summarises.
1040:\begin{table}[h]
1042:\begin{tabular}{lcc}
1061:\label{tab:verdict-arc}
1077:Part~II's \cref{thm:nogo} is not a failure to prove
1086:theorem with a structural lemma (\cref{nogo:fibre-prelim} in
1092:is the actual hard problem. This is not labelled a no-go in
1111:\section{A unified mathematical framework}\label{sec:unified-framework}
1130:finite-Segal toy (Part~II's \cref{sec:finite}). These are the
1146:downstream consumers to cite L3 results by name. Examples:
1150:by Part~V), \cref{thm:half-reduction-fwd} (Part~II, used by
1157:\path{Cubical.HITs.CauchyReals} PR
1167:\cref{fig:sheaf} schematises.
1169:\begin{figure}[h]
1171:\begin{tikzpicture}[
1195:\label{fig:sheaf}
1202:\cref{sec:themes} become structural rather than rhetorical:
1226:\section{Path to Volume~V}\label{sec:volume-v}
1230:\cref{tab:vol-v}.
1232:\begin{table}[h]
1234:\begin{tabular}{p{43mm}p{52mm}p{50mm}}
1239:& Part~II, \cref{thm:half-reduction-fwd} reverse direction
1244:& Part~III, \cref{conj:UCQ}
1255:Merged \path{Cubical.HITs.CauchyReals}
1257:& A merged PR in \path{agda/cubical} containing the seven
1283:\label{tab:vol-v}
1291:\item \textbf{First sprint.} Merge \path{Cubical.HITs.CauchyReals};
1297:condensed structure~\cite{RasekhZhu2026} is the closest existing
1303:(reverse direction of \cref{thm:half-reduction-fwd}). This is
1322:\section{Risk assessment}\label{sec:risk}
1330:formulation.} \cref{thm:nogo} excludes proofs of \textbf{DU-Seg}
1333:\cite{AltenkirchNeumann2024} --- is not excluded. The no-go is
1334:therefore relative to a strategy class, not absolute.
1341:narrative shifts: Volume~IV's contribution becomes a careful
1348:\path{agda/cubical} master, and the merged PR may have to ship
1367:Conjecture~C is reformulated as a \emph{permanent} no-go rather
1383:\cref{sec:unified-framework} is descriptive, not formal.} The
1388:\cref{sec:themes} legible as structural facts rather than
1420:\section{What this volume changes about the programme}\label{sec:programme-shift}
1444:this specific named statement hold?'' This is a strict refinement.
1464:the four-axis matrix proposed in \cref{sec:themes} (valid /
1466:six-level stratification of \cref{sec:unified-framework} as an
1477:\section{Comparison with related programmes}\label{sec:related-programmes}
1494:The Liquid Tensor Experiment~\cite{Castelvecchi2021} formalised
1496:Functors~\cite{Avigad2024Polynomial} formalised a substantial
1508:The \path{agda/cubical} repository has a high merge bar; Booij and
1521:\cite{RiehlShulman2017,KudasovWeinbergerNeumann2025} implements a
1533:\section{Discussion}\label{sec:discussion}
1560:univalence for general Segal types; in fact \cref{thm:nogo} shows
1571:\cref{sec:risk} flags six technical risks and three methodological
1572:risks. The unified framework of \cref{sec:unified-framework}
1588:\section{Conclusion}\label{sec:conclusion}
1600:pre-warmed cache, CI workflow. \path{lake build} succeeds in
1607:Upstream PR plan to \path{agda/cubical}.
1612:axiom. \path{lake build} succeeds with 3,307 jobs.
1620:(\cref{thm:nogo}); half-reduction theorem
1621:(\cref{thm:half-reduction-fwd}); rep-theoretic corollary; reverse
1638:The path to Volume~V is explicit: cosmos-internal Yoneda; UCQ at
1640:\path{Cubical.HITs.CauchyReals}; full Cubical Agda OQ1; \rzk{}
1686:\path{Cubical.HITs.CauchyReals}}, Volume~IV Part~V,
1697:\path{reviews/lean-verdicts.md},
1702:\path{reviews/oq1-coalgebraic-zeta-2k-lean-verdict.md},
1707:\path{reviews/oq5-infinity-topos-analytic-langlands-lean-verdict.md},
1738:\path{rzk-lang.github.io}, 2025.

codex
The internal reference scan found several likely unresolved `\cref` targets (`sec:framework-recap`, `nogo:fibre-prelim`, `sec:finite`) that are cited as if they exist in this file. I’m compiling now to confirm which are warnings versus hard failures and to get box diagnostics.
exec
/usr/local/bin/zsh -lc 'command -v latexmk' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
exec
/usr/local/bin/zsh -lc 'command -v pdflatex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
/Library/TeX/texbin/pdflatex

 succeeded in 0ms:
/Library/TeX/texbin/latexmk

exec
/usr/local/bin/zsh -lc 'command -v lualatex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
/Library/TeX/texbin/lualatex

exec
/usr/local/bin/zsh -lc 'mkdir -p /tmp/synthesis-latex-review && latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=/tmp/synthesis-latex-review papers/latex/synthesis.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 12 in 683ms:
Rc files read (in order):
  NONE
Latexmk: This is Latexmk, John Collins, 9 March 2026. Version 4.88.
Latexmk: applying rule 'pdflatex'...
Rule 'pdflatex':  Reasons for rerun
Changed files or newly in use/created:
  papers/latex/synthesis.tex
Category 'changed_user':
  papers/latex/synthesis.tex

------------
Run number 1 of rule 'pdflatex'
------------
------------
Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/synthesis-latex-review"  "papers/latex/synthesis.tex"'
------------
This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
(./papers/latex/synthesis.tex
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
(/private/tmp/synthesis-latex-review/synthesis.aux)
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-cmr.cfg)
(/private/tmp/synthesis-latex-review/synthesis.out)
(/private/tmp/synthesis-latex-review/synthesis.out)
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
.enc}] (/private/tmp/synthesis-latex-review/synthesis.toc [2] [3]) [4]

LaTeX Warning: Citation `Vol3LeanVerdicts' on page 5 undefined on input line 20
5.

(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/ts1lmr.fd)
Underfull \hbox (badness 3792) in paragraph at lines 220--224
[]\T1/lmr/bx/n/12 (+20) infra-cauchy-reals\T1/lmr/m/n/12 (+20) : com-plete the 
un-fin-ished por-tions of Booij--M�rtberg's

LaTeX Warning: Citation `Long2026OQ1' on page 5 undefined on input line 245.


LaTeX Warning: Citation `Long2026OQ3' on page 5 undefined on input line 245.


LaTeX Warning: Citation `Long2026OQ5' on page 5 undefined on input line 245.


LaTeX Warning: Citation `Long2026MathlibCache' on page 5 undefined on input lin
e 245.


LaTeX Warning: Citation `Long2026CauchyReals' on page 5 undefined on input line
 245.


LaTeX Warning: Citation `Long2026Comparison' on page 5 undefined on input line 
245.


LaTeX Warning: Reference `sec:dependency' on page 5 undefined on input line 250
.

[5{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/lm/lm-ts1.enc}]

LaTeX Warning: Reference `sec:unified-framework' on page 6 undefined on input l
ine 262.


LaTeX Warning: Reference `sec:volume-v' on page 6 undefined on input line 267.


LaTeX Warning: Reference `sec:risk' on page 6 undefined on input line 269.

(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/ot1lmss.fd)

LaTeX Warning: Reference `sec:dependency' on page 6 undefined on input line 290
.


LaTeX Warning: Citation `Vol3LeanVerdicts' on page 6 undefined on input line 29
6.


LaTeX Warning: Reference `tab:vol3-verdict' on page 1 undefined on input line 2
97.


Overfull \hbox (112.51018pt too wide) in paragraph at lines 296--304
\T1/lmr/m/n/12 (-20) was a finite-shadow def-i-ni-tional iden-tity in \T1/lmtt/
m/n/12 lean/oq4-directed-univalence-non-discrete/DirectedSegal.lean\T1/lmr/m/n/
12 (-20) ,

LaTeX Warning: Citation `Vol3LeanVerdicts' on page 6 undefined on input line 32
8.


LaTeX Warning: Citation `Vol3LeanVerdicts' on page 6 undefined on input line 32
8.


LaTeX Warning: Citation `OQ1Verdict' on page 6 undefined on input line 328.


LaTeX Warning: Citation `OQ5Verdict' on page 6 undefined on input line 328.


LaTeX Warning: Citation `Vol3LeanVerdicts' on page 6 undefined on input line 32
8.


LaTeX Warning: Citation `Vol3LeanVerdicts' on page 6 undefined on input line 32
8.


LaTeX Warning: Citation `OQ1Verdict' on page 6 undefined on input line 328.


LaTeX Warning: Citation `OQ5Verdict' on page 6 undefined on input line 328.


LaTeX Warning: `h' float specifier changed to `ht'.

[6]

LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 381.

[7]

LaTeX Warning: Reference `fig:dep' on page 1 undefined on input line 401.


LaTeX Warning: Reference `thm:half-reduction-fwd' on page 1 undefined on input 
line 477.

[8]

LaTeX Warning: Reference `sec:part-i' on page 9 undefined on input line 511.


LaTeX Warning: Reference `sec:part-vi' on page 9 undefined on input line 511.


LaTeX Warning: Citation `Long2026OQ1' on page 9 undefined on input line 517.

[9]

LaTeX Warning: Citation `Vol3OQ1' on page 10 undefined on input line 584.


LaTeX Warning: Citation `Long2026OQ3' on page 10 undefined on input line 602.


LaTeX Warning: Citation `Long2026OQ3' on page 10 undefined on input line 606.


LaTeX Warning: Reference `sec:framework-recap' on page 1 undefined on input lin
e 612.

[10{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/lm/lm-mathex.enc}]

LaTeX Warning: Citation `Long2026OQ3' on page 11 undefined on input line 620.

./papers/latex/synthesis.tex:622: Undefined control sequence.
l.622 ...mplies that the cosmos $\mathcal{K}_{\CSS
                                                  }$ of
./papers/latex/synthesis.tex:622:  ==> Fatal error occurred, no output PDF file
 produced!
Transcript written on /private/tmp/synthesis-latex-review/synthesis.log.
Latexmk: Getting log file '/private/tmp/synthesis-latex-review/synthesis.log'
Latexmk: Examining '/private/tmp/synthesis-latex-review/synthesis.fls'
Latexmk: Examining '/private/tmp/synthesis-latex-review/synthesis.log'
Latexmk: ====Problematic refs and citations with line #s in .tex file:
  Citation `Vol3LeanVerdicts' on page 5 undefined on input line 205
  Citation `Long2026OQ1' on page 5 undefined on input line 245
  Citation `Long2026OQ3' on page 5 undefined on input line 245
  Citation `Long2026OQ5' on page 5 undefined on input line 245
  Citation `Long2026MathlibCache' on page 5 undefined on input line 245
  Citation `Long2026CauchyReals' on page 5 undefined on input line 245
  Citation `Long2026Comparison' on page 5 undefined on input line 245
 And 26 more --- see log file '/private/tmp/synthesis-latex-review/synthesis.log'
Latexmk: Summary of warnings from last run of *latex:
  Latex failed to resolve 12 reference(s)
  Latex failed to resolve 21 citation(s)
Latexmk: Errors, so I did not complete making targets
Collected error summary (may duplicate other messages):
  pdflatex: Command for 'pdflatex' gave return code 1
      Refer to '/private/tmp/synthesis-latex-review/synthesis.log' and/or above output for details

Latexmk: Sometimes, the -f option can be used to get latexmk
  to try to force complete processing.
  But normally, you will need to correct the file(s) that caused the
  error, and then rerun latexmk.
  In some cases, it is best to clean out generated files before rerunning
  latexmk after you've corrected the files.

codex
The first compile fails before later checks can run: `\CSS` is undefined at line 622. I’m doing a non-halting pass next so I can enumerate downstream formatting/ref problems instead of stopping at the first error.
exec
/usr/local/bin/zsh -lc 'mkdir -p /tmp/synthesis-latex-review-force && latexmk -pdf -interaction=nonstopmode -file-line-error -outdir=/tmp/synthesis-latex-review-force papers/latex/synthesis.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 12 in 766ms:
entering extended mode
(./papers/latex/synthesis.tex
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
(/private/tmp/synthesis-latex-review-force/synthesis.aux)
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-cmr.cfg)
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
.enc}]
No file synthesis.toc.
[2]

LaTeX Warning: Citation `Vol3LeanVerdicts' on page 3 undefined on input line 20
5.

(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/ts1lmr.fd)
Underfull \hbox (badness 3792) in paragraph at lines 220--224
[]\T1/lmr/bx/n/12 (+20) infra-cauchy-reals\T1/lmr/m/n/12 (+20) : com-plete the 
un-fin-ished por-tions of Booij--M�rtberg's

LaTeX Warning: Citation `Long2026OQ1' on page 3 undefined on input line 245.


LaTeX Warning: Citation `Long2026OQ3' on page 3 undefined on input line 245.


LaTeX Warning: Citation `Long2026OQ5' on page 3 undefined on input line 245.


LaTeX Warning: Citation `Long2026MathlibCache' on page 3 undefined on input lin
e 245.


LaTeX Warning: Citation `Long2026CauchyReals' on page 3 undefined on input line
 245.


LaTeX Warning: Citation `Long2026Comparison' on page 3 undefined on input line 
245.


LaTeX Warning: Reference `sec:dependency' on page 3 undefined on input line 250
.


LaTeX Warning: Reference `sec:themes' on page 3 undefined on input line 255.

[3{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/lm/lm-ts1.enc}]

LaTeX Warning: Reference `sec:unified-framework' on page 4 undefined on input l
ine 262.


LaTeX Warning: Reference `sec:volume-v' on page 4 undefined on input line 267.


LaTeX Warning: Reference `sec:risk' on page 4 undefined on input line 269.

(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/ot1lmss.fd)

LaTeX Warning: Reference `sec:dependency' on page 4 undefined on input line 290
.


LaTeX Warning: Citation `Vol3LeanVerdicts' on page 4 undefined on input line 29
6.


LaTeX Warning: Reference `tab:vol3-verdict' on page 1 undefined on input line 2
97.


Overfull \hbox (112.51018pt too wide) in paragraph at lines 296--304
\T1/lmr/m/n/12 (-20) was a finite-shadow def-i-ni-tional iden-tity in \T1/lmtt/
m/n/12 lean/oq4-directed-univalence-non-discrete/DirectedSegal.lean\T1/lmr/m/n/
12 (-20) ,

LaTeX Warning: Citation `Vol3LeanVerdicts' on page 4 undefined on input line 32
8.


LaTeX Warning: Citation `Vol3LeanVerdicts' on page 4 undefined on input line 32
8.


LaTeX Warning: Citation `OQ1Verdict' on page 4 undefined on input line 328.


LaTeX Warning: Citation `OQ5Verdict' on page 4 undefined on input line 328.


LaTeX Warning: Citation `Vol3LeanVerdicts' on page 4 undefined on input line 32
8.


LaTeX Warning: Citation `Vol3LeanVerdicts' on page 4 undefined on input line 32
8.


LaTeX Warning: Citation `OQ1Verdict' on page 4 undefined on input line 328.


LaTeX Warning: Citation `OQ5Verdict' on page 4 undefined on input line 328.


LaTeX Warning: `h' float specifier changed to `ht'.

[4]

LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 381.

[5]

LaTeX Warning: Reference `fig:dep' on page 1 undefined on input line 401.


LaTeX Warning: Reference `thm:half-reduction-fwd' on page 1 undefined on input 
line 477.

[6]

LaTeX Warning: Reference `sec:part-i' on page 7 undefined on input line 511.


LaTeX Warning: Reference `sec:part-vi' on page 7 undefined on input line 511.


LaTeX Warning: Citation `Long2026OQ1' on page 7 undefined on input line 517.

[7]

LaTeX Warning: Citation `Vol3OQ1' on page 8 undefined on input line 584.


LaTeX Warning: Citation `Long2026OQ3' on page 8 undefined on input line 602.


LaTeX Warning: Citation `Long2026OQ3' on page 8 undefined on input line 606.


LaTeX Warning: Citation `GWB2024' on page 8 undefined on input line 611.


LaTeX Warning: Reference `sec:framework-recap' on page 1 undefined on input lin
e 612.

[8{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/lm/lm-mathex.enc}]

LaTeX Warning: Citation `Long2026OQ3' on page 9 undefined on input line 620.

./papers/latex/synthesis.tex:622: Undefined control sequence.
l.622 ...mplies that the cosmos $\mathcal{K}_{\CSS
                                                  }$ of
./papers/latex/synthesis.tex:624: Undefined control sequence.
l.624 ...sf{Functor}(\mathbf{2}, \mathcal{K}_{\CSS
                                                  }) \to
./papers/latex/synthesis.tex:625: Undefined control sequence.
l.625 \mathcal{K}_{\CSS
                       } \times \mathcal{K}_{\CSS}$ projection.
./papers/latex/synthesis.tex:625: Undefined control sequence.
l.625 \mathcal{K}_{\CSS} \times \mathcal{K}_{\CSS
                                                 }$ projection.

LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 636.


LaTeX Warning: Citation `AltenkirchNeumann2024' on page 9 undefined on input li
ne 646.


LaTeX Warning: Reference `thm:half-reduction-fwd' on page 1 undefined on input 
line 656.


LaTeX Warning: Reference `sec:themes' on page 9 undefined on input line 663.

[9]

LaTeX Warning: Citation `Long2026OQ5' on page 10 undefined on input line 695.


LaTeX Warning: Citation `Long2026OQ5' on page 10 undefined on input line 701.


LaTeX Warning: Citation `Long2026OQ5' on page 10 undefined on input line 712.


LaTeX Warning: Reference `thm:cond-strat' on page 1 undefined on input line 717
.


LaTeX Warning: Citation `Long2026OQ5' on page 10 undefined on input line 720.

(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/ueuf.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-euf.cfg)

LaTeX Warning: Citation `Long2026OQ5' on page 10 undefined on input line 740.


LaTeX Warning: Citation `Long2026OQ5' on page 10 undefined on input line 746.

[10]

LaTeX Warning: Citation `Long2026OQ5' on page 11 undefined on input line 749.


LaTeX Warning: Citation `Long2026OQ5' on page 11 undefined on input line 766.


LaTeX Warning: Reference `thm:half-reduction-fwd' on page 1 undefined on input 
line 769.


LaTeX Warning: Citation `Long2026MathlibCache' on page 11 undefined on input li
ne 779.


Underfull \hbox (badness 5787) in paragraph at lines 791--793
[]\T1/lmr/m/n/12 (+20) GitHub Ac-tions CI work-flow \T1/lmtt/m/n/12 .github/wor
kflows/lean-cache.yml \T1/lmr/m/n/12 (+20) pro-vided;

LaTeX Warning: Citation `OQ1Verdict' on page 11 undefined on input line 804.


LaTeX Warning: Citation `OQ5Verdict' on page 11 undefined on input line 804.

[11]

LaTeX Warning: Reference `sec:themes' on page 1 undefined on input line 820.


LaTeX Warning: Citation `Long2026CauchyReals' on page 12 undefined on input lin
e 835.


Overfull \hbox (27.59407pt too wide) in paragraph at lines 835--837
\T1/lmr/m/n/12 (-20) Part V [[]] closes nine con-crete gaps in Booij and M�rt-b
erg's un-merged \T1/lmtt/m/n/12 Cubical.HITs.CauchyReals\T1/lmr/m/n/12 (-20) : 

[12]

LaTeX Warning: Citation `Long2026Comparison' on page 13 undefined on input line
 891.


Underfull \hbox (badness 7468) in paragraph at lines 907--911
[]\T1/lmr/m/n/12 (+20) Six corol-lar-ies: [][]\T1/lmtt/m/n/12 polynomial_identi
ties_transfer[]\T1/lmr/m/n/12 (+20) , [][]\T1/lmtt/m/n/12 field_axioms_transfer
[]\T1/lmr/m/n/12 (+20) ,

Overfull \hbox (54.97719pt too wide) in paragraph at lines 907--911
[][]\T1/lmtt/m/n/12 zeta_free_RH_substatements[]\T1/lmr/m/n/12 (-20) , [][]\T1/
lmtt/m/n/12 injective_morphism_transfer[]\T1/lmr/m/n/12 (-20) , [][]\T1/lmtt/m/
n/12 finite_extension_transfer[]\T1/lmr/m/n/12 (-20) ,
[13]

LaTeX Warning: Citation `Long2026Comparison' on page 14 undefined on input line
 959.

[14]

LaTeX Warning: Reference `tab:verdict-arc' on page 1 undefined on input line 10
38.


LaTeX Warning: `h' float specifier changed to `ht'.


Underfull \hbox (badness 1005) in paragraph at lines 1064--1073
\T1/lmr/m/n/12 (+20) the-o-rems ([][]\T1/lmtt/m/n/12 cache_works[]\T1/lmr/m/n/1
2 (+20) , [][]\T1/lmtt/m/n/12 polynomial_identities_transfer[]\T1/lmr/m/n/12 (+
20) , [][]\T1/lmtt/m/n/12 field_axioms_transfer[]\T1/lmr/m/n/12 (+20) ,

LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 1077.


LaTeX Warning: Reference `nogo:fibre-prelim' on page 1 undefined on input line 
1086.

[15] [16]

LaTeX Warning: Reference `sec:finite' on page 1 undefined on input line 1130.


LaTeX Warning: Reference `thm:half-reduction-fwd' on page 1 undefined on input 
line 1150.


Underfull \hbox (badness 1776) in paragraph at lines 1153--1159
[][]\T1/lmtt/m/n/12 ConjectureC_reverse []\T1/lmr/m/n/12 (+20) (Part VI), the m
erged \T1/lmtt/m/n/12 Cubical.HITs.CauchyReals \T1/lmr/m/n/12 (+20) PR

LaTeX Warning: Reference `fig:sheaf' on page 1 undefined on input line 1167.


LaTeX Warning: `h' float specifier changed to `ht'.


LaTeX Warning: Reference `sec:themes' on page 1 undefined on input line 1202.

[17]

LaTeX Warning: Reference `tab:vol-v' on page 1 undefined on input line 1230.


LaTeX Warning: Reference `thm:half-reduction-fwd' on page 1 undefined on input 
line 1239.

./papers/latex/synthesis.tex:1240: Undefined control sequence.
l.1240 ... Riehl--Verity cosmos $\mathcal{K}_{\CSS
                                                  }$

LaTeX Warning: Reference `conj:UCQ' on page 1 undefined on input line 1244.


Underfull \hbox (badness 1931) in paragraph at lines 1245--1248
[]|\T1/lmr/m/n/12 (+20) Either an ex-plicit $\OML/lmm/m/it/12 ^^T[]$ \T1/lmr/m/
n/12 (+20) at

Underfull \hbox (badness 1371) in paragraph at lines 1245--1248
\T1/lmr/m/n/12 (+20) Langlands ob-jects fit, or

Underfull \hbox (badness 10000) in paragraph at lines 1251--1254
[]|\T1/lmr/m/n/12 (+20) A con-struc-tive Henkin

Underfull \hbox (badness 10000) in paragraph at lines 1251--1254
\T1/lmr/m/n/12 (+20) model + in-ter-nal com-

Underfull \hbox (badness 10000) in paragraph at lines 1251--1254
\T1/lmr/m/n/12 (+20) plete-ness the-o-rem +

Underfull \hbox (badness 10000) in paragraph at lines 1255--1256
[]|\T1/lmr/m/n/12 (+20) Merged

Overfull \hbox (25.85323pt too wide) in paragraph at lines 1255--1256
\T1/lmtt/m/n/12 Cubical.HITs.CauchyReals| 

Underfull \hbox (badness 10000) in paragraph at lines 1257--1260
[]|\T1/lmr/m/n/12 (+20) A merged PR in

Underfull \hbox (badness 10000) in paragraph at lines 1257--1260
\T1/lmtt/m/n/12 agda/cubical \T1/lmr/m/n/12 (+20) con-tain-ing

Underfull \hbox (badness 2310) in paragraph at lines 1257--1260
\T1/lmr/m/n/12 (+20) the seven directly-proved

Underfull \hbox (badness 2197) in paragraph at lines 1263--1266
\T1/lmr/m/n/12 (+20) the merged CauchyRe-als,

Underfull \hbox (badness 4940) in paragraph at lines 1267--1268
[]|\T1/lmss/m/n/12 (+20) rzk \T1/lmr/m/n/12 (+20) machine-check of

LaTeX Warning: `h' float specifier changed to `ht'.


LaTeX Warning: Citation `RasekhZhu2026' on page 18 undefined on input line 1297
.

[18]

LaTeX Warning: Reference `thm:half-reduction-fwd' on page 1 undefined on input 
line 1303.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 1330.


LaTeX Warning: Citation `AltenkirchNeumann2024' on page 19 undefined on input l
ine 1333.

[19]

LaTeX Warning: Reference `sec:unified-framework' on page 1 undefined on input l
ine 1383.


LaTeX Warning: Reference `sec:themes' on page 1 undefined on input line 1388.

[20]

LaTeX Warning: Reference `sec:themes' on page 1 undefined on input line 1464.


LaTeX Warning: Reference `sec:unified-framework' on page 1 undefined on input l
ine 1466.

[21]

LaTeX Warning: Citation `Castelvecchi2021' on page 22 undefined on input line 1
494.


LaTeX Warning: Citation `Avigad2024Polynomial' on page 22 undefined on input li
ne 1496.


./papers/latex/synthesis.tex:1500: LaTeX Error: Unicode character ∞ (U+221E)
               not set up for use with LaTeX.

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.1500 the (∞
               ,1)-topos $\Topos_{\mathrm{cond}}$ is not formalised in Lean;

LaTeX Warning: Citation `RiehlShulman2017' on page 22 undefined on input line 1
521.


LaTeX Warning: Citation `KudasovWeinbergerNeumann2025' on page 22 undefined on 
input line 1521.

[22]

LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 1560.


LaTeX Warning: Reference `sec:risk' on page 1 undefined on input line 1571.


LaTeX Warning: Reference `sec:unified-framework' on page 1 undefined on input l
ine 1572.

[23]

LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 1620.


LaTeX Warning: Reference `thm:half-reduction-fwd' on page 1 undefined on input 
line 1621.


Overfull \hbox (18.96225pt too wide) in paragraph at lines 1638--1643
[]\T1/lmr/m/n/12 (-20) The path to Vol-ume V is ex-plicit: cosmos-internal Yone
da; UCQ at $\OMS/lmsy/m/n/12 @[]$\T1/lmr/m/n/12 (-20) ; [][]\T1/lmtt/m/n/12 Con
jectureC_reverse[]\T1/lmr/m/n/12 (-20) ;
[24]
Underfull \hbox (badness 1953) in paragraph at lines 1701--1704
[]\T1/lmr/m/it/12 (+20) OQ1 Lean Ver-dict\T1/lmr/m/n/12 (+20) , \T1/lmtt/m/n/12
 reviews/oq1-coalgebraic-zeta-2k-lean-verdict.md\T1/lmr/m/n/12 (+20) , \T1/lmr/
m/it/12 (+20) hott-

Overfull \hbox (27.59569pt too wide) in paragraph at lines 1706--1709
[]\T1/lmr/m/it/12 (-20) OQ5 Lean Ver-dict\T1/lmr/m/n/12 (-20) , \T1/lmtt/m/n/12
 reviews/oq5-infinity-topos-analytic-langlands-lean-verdict.md\T1/lmr/m/n/12 (-
20) ,

Underfull \hbox (badness 1838) in paragraph at lines 1724--1726
[]\T1/lmr/m/n/12 (+20) T. Al-tenkirch, J. Neu-mann, \T1/lmr/m/it/12 (+20) Syn-t
hetic 1-Categories in Di-rected Type The-ory\T1/lmr/m/n/12 (+20) ,
[25] [26] [27] (/private/tmp/synthesis-latex-review-force/synthesis.aux)

LaTeX Warning: There were undefined references.


LaTeX Warning: Label(s) may have changed. Rerun to get cross-references right.


Package rerunfilecheck Warning: File `synthesis.out' has changed.
(rerunfilecheck)                Rerun to get outlines right
(rerunfilecheck)                or use package `bookmark'.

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
Output written on /private/tmp/synthesis-latex-review-force/synthesis.pdf (27 p
ages, 535882 bytes).
Transcript written on /private/tmp/synthesis-latex-review-force/synthesis.log.
Latexmk: Getting log file '/private/tmp/synthesis-latex-review-force/synthesis.log'
Latexmk: Examining '/private/tmp/synthesis-latex-review-force/synthesis.fls'
Latexmk: Examining '/private/tmp/synthesis-latex-review-force/synthesis.log'
Latexmk: Missing input file 'synthesis.toc' message in .log file:
  No file synthesis.toc.
Latexmk: References changed.
Latexmk: References changed.
Latexmk: Log file says output to '/private/tmp/synthesis-latex-review-force/synthesis.pdf'
Latexmk: ====Problematic refs and citations with line #s in .tex file:
  Citation `Vol3LeanVerdicts' on page 3 undefined on input line 205
  Citation `Long2026OQ1' on page 3 undefined on input line 245
  Citation `Long2026OQ3' on page 3 undefined on input line 245
  Citation `Long2026OQ5' on page 3 undefined on input line 245
  Citation `Long2026MathlibCache' on page 3 undefined on input line 245
Latexmk: Summary of warnings from last run of *latex:
  Latex failed to resolve 40 reference(s)
  Latex failed to resolve 43 citation(s)
  Citation `Long2026CauchyReals' on page 3 undefined on input line 245
  Citation `Long2026Comparison' on page 3 undefined on input line 245
 And 76 more --- see log file '/private/tmp/synthesis-latex-review-force/synthesis.log'
Latexmk: Errors, so I did not complete making targets
Collected error summary (may duplicate other messages):
  pdflatex: Command for 'pdflatex' gave return code 1
      Refer to '/private/tmp/synthesis-latex-review-force/synthesis.log' and/or above output for details

Latexmk: Sometimes, the -f option can be used to get latexmk
  to try to force complete processing.
  But normally, you will need to correct the file(s) that caused the
  error, and then rerun latexmk.
  In some cases, it is best to clean out generated files before rerunning
  latexmk after you've corrected the files.

codex
Most citation warnings are a side effect of the failed first pass; the bibliography is embedded, so those should resolve once hard errors are fixed and LaTeX can rerun. I’m separating true missing labels from first-pass noise now.
exec
/usr/local/bin/zsh -lc "rg -n \"\\\\(C|c)?ref\\{["'^}]+'"\\}\" papers/latex/synthesis.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 2 in 0ms:
rg: regex parse error:
    (?:\(C|c)?ref\{[^}]+\})
                          ^
error: unopened group

exec
/usr/local/bin/zsh -lc "rg -n \"\\\\label\\{["'^}]+'"\\}|\\\\bibitem\\{["'^}]+'"\\}|\\\\cite\\{["'^}]+'"\\}\" papers/latex/synthesis.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 2 in 0ms:
rg: regex parse error:
    (?:\label\{[^}]+\}|\bibitem\{[^}]+\}|\cite\{[^}]+\})
       ^^
error: unrecognized escape sequence

exec
/usr/local/bin/zsh -lc "rg -n \"∞|CSS|path\\{|\\\\url|\\\\begin\\{tabular\\}|\\\\begin\\{table\\}|\\\\begin\\{figure\\}|\\\\verb|\\\\texttt\" papers/latex/synthesis.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 2 in 0ms:
rg: regex parse error:
    (?:∞|CSS|path\{|\url|\begin\{tabular\}|\begin\{table\}|\begin\{figure\}|\verb|\texttt)
                      ^
error: invalid hexadecimal digit

exec
/usr/local/bin/zsh -lc "rg -n -e '\\\\[Cc]?ref\\{["'^}]+'"\\}' papers/latex/synthesis.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
250:\item \textbf{Composition narrative.} Section~\ref{sec:dependency}
255:\item \textbf{Cross-cutting themes.} Section~\ref{sec:themes}
262:Section~\ref{sec:unified-framework} proposes a unified
267:\item \textbf{Path forward.} Section~\ref{sec:volume-v} lists the
269:have now been reduced to. Section~\ref{sec:risk} gives an honest
290:ordering set out in Section~\ref{sec:dependency}.
297:in \cref{tab:vol3-verdict}. Three results were marked
381:theorem (\cref{thm:nogo} below) plus a half-reduction to a
401:infrastructure papers come first. \cref{fig:dep} exhibits the
477:Part~II's half-reduction theorem (\cref{thm:half-reduction-fwd}),
511:Sections~\ref{sec:part-i}--\ref{sec:part-vi}.
612:\cref{sec:framework-recap}) implies that the universal coCartesian
636:\Cref{thm:nogo} is the chief output of Part~II. It is a
656:Volume~III is upgraded in \cref{thm:half-reduction-fwd} to the
663:cross-cutting theme in Section~\ref{sec:themes}, is exemplified
717:$\Topos_{\mathrm{cond}}$ from \cref{thm:cond-strat}.
769:\cref{thm:half-reduction-fwd}), $\Topos_{\mathrm{cond}}$ admits an
820:theme in \cref{sec:themes}, is that infrastructure failure can
1038:to Volume~IV. \cref{tab:verdict-arc} summarises.
1077:Part~II's \cref{thm:nogo} is not a failure to prove
1086:theorem with a structural lemma (\cref{nogo:fibre-prelim} in
1130:finite-Segal toy (Part~II's \cref{sec:finite}). These are the
1150:by Part~V), \cref{thm:half-reduction-fwd} (Part~II, used by
1167:\cref{fig:sheaf} schematises.
1202:\cref{sec:themes} become structural rather than rhetorical:
1230:\cref{tab:vol-v}.
1239:& Part~II, \cref{thm:half-reduction-fwd} reverse direction
1244:& Part~III, \cref{conj:UCQ}
1303:(reverse direction of \cref{thm:half-reduction-fwd}). This is
1330:formulation.} \cref{thm:nogo} excludes proofs of \textbf{DU-Seg}
1383:\cref{sec:unified-framework} is descriptive, not formal.} The
1388:\cref{sec:themes} legible as structural facts rather than
1464:the four-axis matrix proposed in \cref{sec:themes} (valid /
1466:six-level stratification of \cref{sec:unified-framework} as an
1560:univalence for general Segal types; in fact \cref{thm:nogo} shows
1571:\cref{sec:risk} flags six technical risks and three methodological
1572:risks. The unified framework of \cref{sec:unified-framework}
1620:(\cref{thm:nogo}); half-reduction theorem
1621:(\cref{thm:half-reduction-fwd}); rep-theoretic corollary; reverse

exec
/usr/local/bin/zsh -lc "rg -n -e '\\\\label\\{["'^}]+'"\\}' -e '\\\\bibitem\\{["'^}]+'"\\}' -e '\\\\cite\\{["'^}]+'"\\}' papers/latex/synthesis.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
191:\section{Introduction}\label{sec:intro}
205:29~incomplete~\cite{Vol3LeanVerdicts}. The three valid items were
292:\section{Volume~III postmortem and Volume~IV remit}\label{sec:postmortem}
296:Volume~III's lean verdict matrix~\cite{Vol3LeanVerdicts} is reproduced
321:\caption{Volume~III lean verdict matrix~\cite{Vol3LeanVerdicts}.
324:files~\cite{Vol3LeanVerdicts,OQ1Verdict,OQ5Verdict} flagged
329:\label{tab:vol3-verdict}
394:\section{The compositional dependency diagram}\label{sec:dependency}
455:\label{fig:dep}
488:\begin{principle}[Stratified composition]\label{prin:stratified}
513:\section{Part I: oq1-cubical-zeta}\label{sec:part-i}
517:Part~I~\cite{Long2026OQ1} converts Volume~III's coinductive
584:sense of~\cite{Vol3OQ1}: it captures the propositional content
598:\section{Part II: oq3-directed-univalence}\label{sec:part-ii}
602:Part~II~\cite{Long2026OQ3} delivers two new results plus a
606:\cite{Long2026OQ3} Theorem~5.1]
607:\label{thm:nogo}
611:GWB four-step pattern (\cite{GWB2024}, four steps recapitulated in
620:\begin{theorem}[Half-reduction, \cite{Long2026OQ3} Theorem~6.3]
621:\label{thm:half-reduction-fwd}
646:Segal spaces, or an alternative directed framework~\cite{AltenkirchNeumann2024}.
691:\section{Part III: oq5-langlands-topos}\label{sec:part-iii}
695:Part~III~\cite{Long2026OQ5} delivers the audit of
701:elementary, \cite{Long2026OQ5} Theorem~3.6]\label{thm:cond-strat}
712:\cite{Long2026OQ5} Definition~4.1]\label{conj:UCQ}
720:The conjecture is open. \cite{Long2026OQ5} Proposition~4.4 shows
740:\item Liquid/solid generalisation: \cite{Long2026OQ5}
746:(\cite{Long2026OQ5} Section~5) provides a partial workaround at
749:\item HoTT-internal automorphic representations: \cite{Long2026OQ5}
766:\cite{Long2026OQ5} Theorem~8.1]\label{thm:oq3-oq5-comp}
775:\section{Part IV: infra-mathlib-cache}\label{sec:part-iv}
779:Part~IV~\cite{Long2026MathlibCache} delivers the toolchain
804:verdicts~\cite{OQ1Verdict, OQ5Verdict} attribute approximately seven
831:\section{Part V: infra-cauchy-reals}\label{sec:part-v}
835:Part~V~\cite{Long2026CauchyReals} closes nine concrete gaps in
887:\section{Part VI: infra-comparison-lemmas}\label{sec:part-vi}
891:Part~VI~\cite{Long2026Comparison} delivers \path{InfraComparisonLemmas.lean},
959:The Diaconescu obstruction (\cite{Long2026Comparison} Remark~4.7)
966:\section{Cross-cutting themes}\label{sec:themes}
1061:\label{tab:verdict-arc}
1111:\section{A unified mathematical framework}\label{sec:unified-framework}
1195:\label{fig:sheaf}
1226:\section{Path to Volume~V}\label{sec:volume-v}
1283:\label{tab:vol-v}
1297:condensed structure~\cite{RasekhZhu2026} is the closest existing
1322:\section{Risk assessment}\label{sec:risk}
1333:\cite{AltenkirchNeumann2024} --- is not excluded. The no-go is
1420:\section{What this volume changes about the programme}\label{sec:programme-shift}
1477:\section{Comparison with related programmes}\label{sec:related-programmes}
1494:The Liquid Tensor Experiment~\cite{Castelvecchi2021} formalised
1496:Functors~\cite{Avigad2024Polynomial} formalised a substantial
1521:\cite{RiehlShulman2017,KudasovWeinbergerNeumann2025} implements a
1533:\section{Discussion}\label{sec:discussion}
1588:\section{Conclusion}\label{sec:conclusion}
1662:\bibitem{Long2026OQ1}
1667:\bibitem{Long2026OQ3}
1672:\bibitem{Long2026OQ5}
1678:\bibitem{Long2026MathlibCache}
1684:\bibitem{Long2026CauchyReals}
1689:\bibitem{Long2026Comparison}
1695:\bibitem{Vol3LeanVerdicts}
1700:\bibitem{OQ1Verdict}
1705:\bibitem{OQ5Verdict}
1710:\bibitem{Vol3OQ1}
1715:\bibitem{GWB2024}
1719:\bibitem{BuchholtzGratzer2025}
1723:\bibitem{AltenkirchNeumann2024}
1727:\bibitem{RiehlVerity}
1731:\bibitem{RiehlShulman2017}
1735:\bibitem{KudasovWeinbergerNeumann2025}
1740:\bibitem{Rasekh2018}
1744:\bibitem{RasekhZhu2026}
1748:\bibitem{ClausenScholze2019}
1752:\bibitem{ClausenScholzeAnalyticStacks2024}
1756:\bibitem{GaitsgoryRaskin2024}
1761:\bibitem{Booij2020}
1765:\bibitem{MortbergVezzosi2019}
1770:\bibitem{DoreCavalloMortberg2024}
1774:\bibitem{Castelvecchi2021}
1778:\bibitem{Avigad2024Polynomial}
1782:\bibitem{Serre1977}
1786:\bibitem{diaconescu1975axiom}

exec
/usr/local/bin/zsh -lc "rg -n -e '∞' -e '\\\\CSS' -e '\\\\path\\{' -e '\\\\url' -e '\\\\begin\\{tabular\\}' -e '\\\\begin\\{table\\}' -e '\\\\begin\\{figure\\}' -e '\\\\verb' -e '\\\\texttt' papers/latex/synthesis.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
103:\providecommand{\path}[1]{\texttt{#1}}
104:\renewcommand{\path}[1]{\texttt{#1}}
132:\texttt{research@yonedaai.com} $\cdot$ \url{https://yonedaai.com}}
145:infrastructure failure (\path{lake build} blocked on Mathlib~master in a
178:resolution (from Part~III), \verb|ConjectureC_reverse| (from
208:scaffolds with explicit \verb|sorry|, and the remaining 25\% were
209:infrastructure failures (\path{lake build} blocked).
221:of Booij--M\"ortberg's \path{Cubical.HITs.CauchyReals}, the
226:(\path{InfraComparisonLemmas.lean}) that downstream papers can
299:\path{lean/oq4-directed-univalence-non-discrete/DirectedSegal.lean},
300:discharged by \verb|rfl|. They are honestly characterised as
305:\begin{table}[h]
307:\begin{tabular}{lccc}
326:\texttt{sorry} and 25\% as infrastructure failure
327:(\texttt{lake build} blocked on Mathlib master in the sandboxed build
335:as Lean stubs with explicit \verb|sorry| markers, by design. The
337:\path{lake build} could not even type-check the file because Mathlib
363:\item Build the cache (Part~IV) so that \path{lake build} succeeds in
404:\begin{figure}[h]
532:postulates} (\verb|B1|--\verb|B4|) marking the four constructor
534:This file compiles \verb|--safe --cubical| against the current
535:\path{agda/cubical} master, treating CauchyReals as an axiom; the
545:\item Citation of Part~VI's \verb|polynomial_identities_transfer|
547:q_3$ values from Volume~III's machine-\verb|decide|d Lean
559:Lean-shadowed.} The \verb|partial_sum_bisim_k1| lemma in the
563:Lean-shadowed for $k = 1$.} The \verb|contractibility_k1| theorem
572:is merged into \path{agda/cubical}, the postulates can be
582:proof-irrelevant \verb|Prop| as a stand-in for the cubical
583:\verb|isContr| predicate. This is a \emph{shadow} in the technical
622:\textbf{DU-Seg} implies that the cosmos $\mathcal{K}_{\CSS}$ of
624:$\mathsf{Functor}(\mathbf{2}, \mathcal{K}_{\CSS}) \to
625:\mathcal{K}_{\CSS} \times \mathcal{K}_{\CSS}$ projection.
741:Theorem~7.1 (\verb|obstruction_generalises|) shows that the
784:\item Mathlib pinned to a specific commit hash; \path{lake-manifest.json}
787:\item \path{lake build} succeeds in 4.8 seconds with 8020 cached
788:\path{.olean} files (vs. Volume~III's failure on
789:\path{lake build}).
791:\item GitHub Actions CI workflow \path{.github/workflows/lean-cache.yml}
792:provided; \path{scripts/lean-build-all.sh} for local builds.
795:\path{lean/InfraMathlibCache.lean}: a \verb|cache_works| theorem
797:Mathlib lemma (\verb|riemannZeta_ne_zero_of_one_le_re|) is
805:specifically to \path{lake build} failure: the OQ1 nine-item file
806:that could not type-check imports of \path{Mathlib.NumberTheory},
808:\path{Mathlib.NumberTheory.Padics.PadicNumbers}, and a smaller
812:\verb|riemannZeta_ne_zero_of_one_le_re| as identified by codex in
836:Booij and M\"ortberg's unmerged \path{Cubical.HITs.CauchyReals}:
841:property of \verb|lim| over rational Cauchy sequences, the
844:\verb|eq| path collapse for ultimately-equal sequences.
857:\item A Lean shadow (\path{InfraCauchyReals.lean}) proving three
859:ultimately-equal path collapse. One \verb|sorry| remains, which
869:\verb|B1|--\verb|B4| that exactly match four of Part~V's nine
871:\path{agda/cubical}, the postulates can be discharged mechanically.
881:\path{agda/cubical}. The PR depends on the seven directly-proved
891:Part~VI~\cite{Long2026Comparison} delivers \path{InfraComparisonLemmas.lean},
896:\item \verb|TheoremA_forward|: ZFC-provable $\zeta$-free
900:\item \verb|TheoremA_reverse|: the converse, available because the
902:(its \verb|.mpr| direction discharges the reverse).
904:\item \verb|TheoremB_forward|: $\zeta$-aware transfer modulo HIIT
907:\item Six corollaries: \verb|polynomial_identities_transfer|,
908:\verb|field_axioms_transfer|, \verb|zeta_free_RH_substatements|,
909:\verb|injective_morphism_transfer|, \verb|finite_extension_transfer|,
910:\verb|prime_count_transfer|.
912:\item \verb|ConjectureC_reverse|: explicit \verb|axiom| declaration
917:\item Compilation: \path{lake build} succeeds with 3,307 jobs;
933:The exact-rational $q_k$ values verified by \verb|decide| in
934:Volume~III's \path{Zeta2k.lean} transfer to the cubical setting
935:by \verb|polynomial_identities_transfer|.
942:\verb|field_axioms_transfer|.
945:Both citations resolve to a real \verb|theorem| declaration in
946:\path{InfraComparisonLemmas.lean}. The cross-paper API is
953:transfer) is exposed as an \verb|axiom| with explicit precondition
980:type-correct and (where the proofs are present) \verb|valid|.
984:\path{agda/cubical}, the \rzk{} binary) is exposed to this confusion.
1027:(\verb|InterpretationFunctor|) that makes the corollaries
1040:\begin{table}[h]
1042:\begin{tabular}{lcc}
1066:\verb|rfl|; Volume~IV's projected 12--16 valid items include
1067:genuine theorems (\verb|cache_works|, \verb|polynomial_identities_transfer|,
1068:\verb|field_axioms_transfer|, \verb|TheoremA_forward|,
1069:\verb|TheoremB_forward|, six Part~VI corollaries, three Part~V
1096:\item Part~VI's Conjecture~C \verb|axiom| declaration is a no-go
1099:explicit \verb|axiom| in the Lean library.
1147:\verb|polynomial_identities_transfer| (Part~VI, used by Part~I),
1148:\verb|field_axioms_transfer| (Part~VI, used by Part~III), the
1149:boundary postulates \verb|B1|--\verb|B4| (Part~I, instantiated
1156:\verb|ConjectureC_reverse| (Part~VI), the merged
1157:\path{Cubical.HITs.CauchyReals} PR
1169:\begin{figure}[h]
1232:\begin{table}[h]
1234:\begin{tabular}{p{43mm}p{52mm}p{50mm}}
1240:& A theorem in the Riehl--Verity cosmos $\mathcal{K}_{\CSS}$
1249:\verb|ConjectureC_reverse|
1255:Merged \path{Cubical.HITs.CauchyReals}
1257:& A merged PR in \path{agda/cubical} containing the seven
1291:\item \textbf{First sprint.} Merge \path{Cubical.HITs.CauchyReals};
1307:\item \textbf{Fourth sprint.} \verb|ConjectureC_reverse|. This
1348:\path{agda/cubical} master, and the merged PR may have to ship
1354:arithmetic than Part~V supplies.} Volume~III's \verb|decide|d
1357:Bernoulli encoding that does not reduce by \verb|decide|. If so,
1377:\verb|cache_works| as a smoke-test rather than a theorem, or the
1500:the (∞,1)-topos $\Topos_{\mathrm{cond}}$ is not formalised in Lean;
1501:only the theorem statements are, with proofs marked \verb|sorry|.
1508:The \path{agda/cubical} repository has a high merge bar; Booij and
1600:pre-warmed cache, CI workflow. \path{lake build} succeeds in
1607:Upstream PR plan to \path{agda/cubical}.
1611:sorry-free; \verb|ConjectureC_reverse| as explicit deferred
1612:axiom. \path{lake build} succeeds with 3,307 jobs.
1639:$\aleph_\omega$; \verb|ConjectureC_reverse|; the merged
1640:\path{Cubical.HITs.CauchyReals}; full Cubical Agda OQ1; \rzk{}
1686:\path{Cubical.HITs.CauchyReals}}, Volume~IV Part~V,
1697:\path{reviews/lean-verdicts.md},
1702:\path{reviews/oq1-coalgebraic-zeta-2k-lean-verdict.md},
1707:\path{reviews/oq5-infinity-topos-analytic-langlands-lean-verdict.md},
1738:\path{rzk-lang.github.io}, 2025.

exec
/usr/local/bin/zsh -lc "perl -ne 'while(/\\\\(?:Cref|cref|ref)\\{(["'^}]+)'"\\}/g){ for "'$x (split /,/, $1){$refs{$x}.="$. ";}} while(/'"\\\\label\\{(["'^}]+)'"\\}/g){"'$labels{$1}=$.;} while(/'"\\\\cite\\{(["'^}]+)'"\\}/g){ for "'$x (split /,/, $1){$cites{$x}.="$. ";}} while(/'"\\\\bibitem\\{(["'^}]+)'"\\}/g){"'$bib{$1}=$.;} END { print "Missing refs:'"\\n\"; for "'$k (sort keys %refs){ print "$k: lines $refs{$k}'"\\n\" unless exists "'$labels{$k}; } print "Missing bibitems:'"\\n\"; for "'$k (sort keys %cites){ print "$k: lines $cites{$k}'"\\n\" unless exists "'$bib{$k}; }}'"' papers/latex/synthesis.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
Missing refs:
nogo:fibre-prelim: lines 1086 
sec:finite: lines 1130 
sec:framework-recap: lines 612 
Missing bibitems:
 OQ5Verdict: lines 804 

codex
The label/citation comparison confirms the citation keys are present; the true broken cross-references are the three missing labels just found. I’m compiling a temporary patched copy with the hard macro/Unicode errors neutralized so the box warnings are not masked by the failed source build.
exec
/usr/local/bin/zsh -lc "rm -rf /tmp/synthesis-latex-review-patched && mkdir -p /tmp/synthesis-latex-review-patched/papers/latex && cp papers/latex/synthesis.tex /tmp/synthesis-latex-review-patched/papers/latex/synthesis.tex && perl -0pi -e 's/\\\\newcommand\\{\\\\rzk\\}\\{\\\\textsf\\{rzk\\}\\}/\\\\newcommand{\\\\rzk}{\\\\textsf{rzk}}\\n\\\\newcommand{\\\\CSS}{\\\\mathsf{CSS}}/' /tmp/synthesis-latex-review-patched/papers/latex/synthesis.tex && perl -0pi -e 's/the \\(∞,1\\)-topos/the "'$('"\\\\infty,1)"'$-topos/g'"' /tmp/synthesis-latex-review-patched/papers/latex/synthesis.tex && latexmk -pdf -interaction=nonstopmode -file-line-error -outdir=/tmp/synthesis-latex-review-patched/out /tmp/synthesis-latex-review-patched/papers/latex/synthesis.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 12 in 794ms:
This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
(/tmp/synthesis-latex-review-patched/papers/latex/synthesis.tex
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
(/private/tmp/synthesis-latex-review-patched/out/synthesis.aux)
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-cmr.cfg)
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
.enc}]
No file synthesis.toc.
[2]

LaTeX Warning: Citation `Vol3LeanVerdicts' on page 3 undefined on input line 20
6.

(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/ts1lmr.fd)
Underfull \hbox (badness 3792) in paragraph at lines 221--225
[]\T1/lmr/bx/n/12 (+20) infra-cauchy-reals\T1/lmr/m/n/12 (+20) : com-plete the 
un-fin-ished por-tions of Booij--M�rtberg's

LaTeX Warning: Citation `Long2026OQ1' on page 3 undefined on input line 246.


LaTeX Warning: Citation `Long2026OQ3' on page 3 undefined on input line 246.


LaTeX Warning: Citation `Long2026OQ5' on page 3 undefined on input line 246.


LaTeX Warning: Citation `Long2026MathlibCache' on page 3 undefined on input lin
e 246.


LaTeX Warning: Citation `Long2026CauchyReals' on page 3 undefined on input line
 246.


LaTeX Warning: Citation `Long2026Comparison' on page 3 undefined on input line 
246.


LaTeX Warning: Reference `sec:dependency' on page 3 undefined on input line 251
.


LaTeX Warning: Reference `sec:themes' on page 3 undefined on input line 256.

[3{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/lm/lm-ts1.enc}]

LaTeX Warning: Reference `sec:unified-framework' on page 4 undefined on input l
ine 263.


LaTeX Warning: Reference `sec:volume-v' on page 4 undefined on input line 268.


LaTeX Warning: Reference `sec:risk' on page 4 undefined on input line 270.

(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/ot1lmss.fd)

LaTeX Warning: Reference `sec:dependency' on page 4 undefined on input line 291
.


LaTeX Warning: Citation `Vol3LeanVerdicts' on page 4 undefined on input line 29
7.


LaTeX Warning: Reference `tab:vol3-verdict' on page 1 undefined on input line 2
98.


Overfull \hbox (112.51018pt too wide) in paragraph at lines 297--305
\T1/lmr/m/n/12 (-20) was a finite-shadow def-i-ni-tional iden-tity in \T1/lmtt/
m/n/12 lean/oq4-directed-univalence-non-discrete/DirectedSegal.lean\T1/lmr/m/n/
12 (-20) ,

LaTeX Warning: Citation `Vol3LeanVerdicts' on page 4 undefined on input line 32
9.


LaTeX Warning: Citation `Vol3LeanVerdicts' on page 4 undefined on input line 32
9.


LaTeX Warning: Citation `OQ1Verdict' on page 4 undefined on input line 329.


LaTeX Warning: Citation `OQ5Verdict' on page 4 undefined on input line 329.


LaTeX Warning: Citation `Vol3LeanVerdicts' on page 4 undefined on input line 32
9.


LaTeX Warning: Citation `Vol3LeanVerdicts' on page 4 undefined on input line 32
9.


LaTeX Warning: Citation `OQ1Verdict' on page 4 undefined on input line 329.


LaTeX Warning: Citation `OQ5Verdict' on page 4 undefined on input line 329.


LaTeX Warning: `h' float specifier changed to `ht'.

[4]

LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 382.

[5]

LaTeX Warning: Reference `fig:dep' on page 1 undefined on input line 402.


LaTeX Warning: Reference `thm:half-reduction-fwd' on page 1 undefined on input 
line 478.

[6]

LaTeX Warning: Reference `sec:part-i' on page 7 undefined on input line 512.


LaTeX Warning: Reference `sec:part-vi' on page 7 undefined on input line 512.


LaTeX Warning: Citation `Long2026OQ1' on page 7 undefined on input line 518.

[7]

LaTeX Warning: Citation `Vol3OQ1' on page 8 undefined on input line 585.


LaTeX Warning: Citation `Long2026OQ3' on page 8 undefined on input line 603.


LaTeX Warning: Citation `Long2026OQ3' on page 8 undefined on input line 607.


LaTeX Warning: Citation `GWB2024' on page 8 undefined on input line 612.


LaTeX Warning: Reference `sec:framework-recap' on page 1 undefined on input lin
e 613.

[8{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/lm/lm-mathex.enc}]

LaTeX Warning: Citation `Long2026OQ3' on page 9 undefined on input line 621.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 637.


LaTeX Warning: Citation `AltenkirchNeumann2024' on page 9 undefined on input li
ne 647.


LaTeX Warning: Reference `thm:half-reduction-fwd' on page 1 undefined on input 
line 657.


LaTeX Warning: Reference `sec:themes' on page 9 undefined on input line 664.

[9]

LaTeX Warning: Citation `Long2026OQ5' on page 10 undefined on input line 696.


LaTeX Warning: Citation `Long2026OQ5' on page 10 undefined on input line 702.


LaTeX Warning: Citation `Long2026OQ5' on page 10 undefined on input line 713.


LaTeX Warning: Reference `thm:cond-strat' on page 1 undefined on input line 718
.


LaTeX Warning: Citation `Long2026OQ5' on page 10 undefined on input line 721.

(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/ueuf.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-euf.cfg)

LaTeX Warning: Citation `Long2026OQ5' on page 10 undefined on input line 741.


LaTeX Warning: Citation `Long2026OQ5' on page 10 undefined on input line 747.

[10]

LaTeX Warning: Citation `Long2026OQ5' on page 11 undefined on input line 750.


LaTeX Warning: Citation `Long2026OQ5' on page 11 undefined on input line 767.


LaTeX Warning: Reference `thm:half-reduction-fwd' on page 1 undefined on input 
line 770.


LaTeX Warning: Citation `Long2026MathlibCache' on page 11 undefined on input li
ne 780.


Underfull \hbox (badness 5787) in paragraph at lines 792--794
[]\T1/lmr/m/n/12 (+20) GitHub Ac-tions CI work-flow \T1/lmtt/m/n/12 .github/wor
kflows/lean-cache.yml \T1/lmr/m/n/12 (+20) pro-vided;

LaTeX Warning: Citation `OQ1Verdict' on page 11 undefined on input line 805.


LaTeX Warning: Citation `OQ5Verdict' on page 11 undefined on input line 805.

[11]

LaTeX Warning: Reference `sec:themes' on page 1 undefined on input line 821.


LaTeX Warning: Citation `Long2026CauchyReals' on page 12 undefined on input lin
e 836.


Overfull \hbox (27.59407pt too wide) in paragraph at lines 836--838
\T1/lmr/m/n/12 (-20) Part V [[]] closes nine con-crete gaps in Booij and M�rt-b
erg's un-merged \T1/lmtt/m/n/12 Cubical.HITs.CauchyReals\T1/lmr/m/n/12 (-20) : 

[12]

LaTeX Warning: Citation `Long2026Comparison' on page 13 undefined on input line
 892.


Underfull \hbox (badness 7468) in paragraph at lines 908--912
[]\T1/lmr/m/n/12 (+20) Six corol-lar-ies: [][]\T1/lmtt/m/n/12 polynomial_identi
ties_transfer[]\T1/lmr/m/n/12 (+20) , [][]\T1/lmtt/m/n/12 field_axioms_transfer
[]\T1/lmr/m/n/12 (+20) ,

Overfull \hbox (54.97719pt too wide) in paragraph at lines 908--912
[][]\T1/lmtt/m/n/12 zeta_free_RH_substatements[]\T1/lmr/m/n/12 (-20) , [][]\T1/
lmtt/m/n/12 injective_morphism_transfer[]\T1/lmr/m/n/12 (-20) , [][]\T1/lmtt/m/
n/12 finite_extension_transfer[]\T1/lmr/m/n/12 (-20) ,
[13]

LaTeX Warning: Citation `Long2026Comparison' on page 14 undefined on input line
 960.

[14]

LaTeX Warning: Reference `tab:verdict-arc' on page 1 undefined on input line 10
39.


LaTeX Warning: `h' float specifier changed to `ht'.


Underfull \hbox (badness 1005) in paragraph at lines 1065--1074
\T1/lmr/m/n/12 (+20) the-o-rems ([][]\T1/lmtt/m/n/12 cache_works[]\T1/lmr/m/n/1
2 (+20) , [][]\T1/lmtt/m/n/12 polynomial_identities_transfer[]\T1/lmr/m/n/12 (+
20) , [][]\T1/lmtt/m/n/12 field_axioms_transfer[]\T1/lmr/m/n/12 (+20) ,

LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 1078.


LaTeX Warning: Reference `nogo:fibre-prelim' on page 1 undefined on input line 
1087.

[15] [16]

LaTeX Warning: Reference `sec:finite' on page 1 undefined on input line 1131.


LaTeX Warning: Reference `thm:half-reduction-fwd' on page 1 undefined on input 
line 1151.


Underfull \hbox (badness 1776) in paragraph at lines 1154--1160
[][]\T1/lmtt/m/n/12 ConjectureC_reverse []\T1/lmr/m/n/12 (+20) (Part VI), the m
erged \T1/lmtt/m/n/12 Cubical.HITs.CauchyReals \T1/lmr/m/n/12 (+20) PR

LaTeX Warning: Reference `fig:sheaf' on page 1 undefined on input line 1168.


LaTeX Warning: `h' float specifier changed to `ht'.


LaTeX Warning: Reference `sec:themes' on page 1 undefined on input line 1203.

[17]

LaTeX Warning: Reference `tab:vol-v' on page 1 undefined on input line 1231.


LaTeX Warning: Reference `thm:half-reduction-fwd' on page 1 undefined on input 
line 1240.


LaTeX Warning: Reference `conj:UCQ' on page 1 undefined on input line 1245.


Underfull \hbox (badness 1931) in paragraph at lines 1246--1249
[]|\T1/lmr/m/n/12 (+20) Either an ex-plicit $\OML/lmm/m/it/12 ^^T[]$ \T1/lmr/m/
n/12 (+20) at

Underfull \hbox (badness 1371) in paragraph at lines 1246--1249
\T1/lmr/m/n/12 (+20) Langlands ob-jects fit, or

Underfull \hbox (badness 10000) in paragraph at lines 1252--1255
[]|\T1/lmr/m/n/12 (+20) A con-struc-tive Henkin

Underfull \hbox (badness 10000) in paragraph at lines 1252--1255
\T1/lmr/m/n/12 (+20) model + in-ter-nal com-

Underfull \hbox (badness 10000) in paragraph at lines 1252--1255
\T1/lmr/m/n/12 (+20) plete-ness the-o-rem +

Underfull \hbox (badness 10000) in paragraph at lines 1256--1257
[]|\T1/lmr/m/n/12 (+20) Merged

Overfull \hbox (25.85323pt too wide) in paragraph at lines 1256--1257
\T1/lmtt/m/n/12 Cubical.HITs.CauchyReals| 

Underfull \hbox (badness 10000) in paragraph at lines 1258--1261
[]|\T1/lmr/m/n/12 (+20) A merged PR in

Underfull \hbox (badness 10000) in paragraph at lines 1258--1261
\T1/lmtt/m/n/12 agda/cubical \T1/lmr/m/n/12 (+20) con-tain-ing

Underfull \hbox (badness 2310) in paragraph at lines 1258--1261
\T1/lmr/m/n/12 (+20) the seven directly-proved

Underfull \hbox (badness 2197) in paragraph at lines 1264--1267
\T1/lmr/m/n/12 (+20) the merged CauchyRe-als,

Underfull \hbox (badness 4940) in paragraph at lines 1268--1269
[]|\T1/lmss/m/n/12 (+20) rzk \T1/lmr/m/n/12 (+20) machine-check of

LaTeX Warning: `h' float specifier changed to `ht'.


LaTeX Warning: Citation `RasekhZhu2026' on page 18 undefined on input line 1298
.

[18]

LaTeX Warning: Reference `thm:half-reduction-fwd' on page 1 undefined on input 
line 1304.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 1331.


LaTeX Warning: Citation `AltenkirchNeumann2024' on page 19 undefined on input l
ine 1334.

[19]

LaTeX Warning: Reference `sec:unified-framework' on page 1 undefined on input l
ine 1384.


LaTeX Warning: Reference `sec:themes' on page 1 undefined on input line 1389.

[20]

LaTeX Warning: Reference `sec:themes' on page 1 undefined on input line 1465.


LaTeX Warning: Reference `sec:unified-framework' on page 1 undefined on input l
ine 1467.

[21]

LaTeX Warning: Citation `Castelvecchi2021' on page 22 undefined on input line 1
495.


LaTeX Warning: Citation `Avigad2024Polynomial' on page 22 undefined on input li
ne 1497.

/tmp/synthesis-latex-review-patched/papers/latex/synthesis.tex:1501: Missing $ 
inserted.
<inserted text> 
                $
l.1501 ...79 80 81 98 204 398 450 33 100 250\infty
                                                  ,1)0topos $\Topos_{\mathrm...


/tmp/synthesis-latex-review-patched/papers/latex/synthesis.tex:1501: LaTeX Erro
r: \mathcal allowed only in math mode.

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.1501 ...98 450 33 100 250\infty,1)0topos $\Topos
                                                  _{\mathrm{cond}}$ is not f...

/tmp/synthesis-latex-review-patched/papers/latex/synthesis.tex:1501: Missing $ 
inserted.
<inserted text> 
                $
l.1501 ...8 450 33 100 250\infty,1)0topos $\Topos_
                                                  {\mathrm{cond}}$ is not fo...


LaTeX Warning: Citation `RiehlShulman2017' on page 22 undefined on input line 1
522.


LaTeX Warning: Citation `KudasovWeinbergerNeumann2025' on page 22 undefined on 
input line 1522.

[22]

LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 1561.


LaTeX Warning: Reference `sec:risk' on page 1 undefined on input line 1572.


LaTeX Warning: Reference `sec:unified-framework' on page 1 undefined on input l
ine 1573.

[23]

LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 1621.


LaTeX Warning: Reference `thm:half-reduction-fwd' on page 1 undefined on input 
line 1622.


Overfull \hbox (18.96225pt too wide) in paragraph at lines 1639--1644
[]\T1/lmr/m/n/12 (-20) The path to Vol-ume V is ex-plicit: cosmos-internal Yone
da; UCQ at $\OMS/lmsy/m/n/12 @[]$\T1/lmr/m/n/12 (-20) ; [][]\T1/lmtt/m/n/12 Con
jectureC_reverse[]\T1/lmr/m/n/12 (-20) ;
[24]
Underfull \hbox (badness 1953) in paragraph at lines 1702--1705
[]\T1/lmr/m/it/12 (+20) OQ1 Lean Ver-dict\T1/lmr/m/n/12 (+20) , \T1/lmtt/m/n/12
 reviews/oq1-coalgebraic-zeta-2k-lean-verdict.md\T1/lmr/m/n/12 (+20) , \T1/lmr/
m/it/12 (+20) hott-

Overfull \hbox (27.59569pt too wide) in paragraph at lines 1707--1710
[]\T1/lmr/m/it/12 (-20) OQ5 Lean Ver-dict\T1/lmr/m/n/12 (-20) , \T1/lmtt/m/n/12
 reviews/oq5-infinity-topos-analytic-langlands-lean-verdict.md\T1/lmr/m/n/12 (-
20) ,

Underfull \hbox (badness 1838) in paragraph at lines 1725--1727
[]\T1/lmr/m/n/12 (+20) T. Al-tenkirch, J. Neu-mann, \T1/lmr/m/it/12 (+20) Syn-t
hetic 1-Categories in Di-rected Type The-ory\T1/lmr/m/n/12 (+20) ,
[25] [26] [27] (/private/tmp/synthesis-latex-review-patched/out/synthesis.aux)

LaTeX Warning: There were undefined references.


LaTeX Warning: Label(s) may have changed. Rerun to get cross-references right.


Package rerunfilecheck Warning: File `synthesis.out' has changed.
(rerunfilecheck)                Rerun to get outlines right
(rerunfilecheck)                or use package `bookmark'.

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
Output written on /private/tmp/synthesis-latex-review-patched/out/synthesis.pdf
 (27 pages, 536847 bytes).
Transcript written on /private/tmp/synthesis-latex-review-patched/out/synthesis
.log.
Latexmk: Getting log file '/private/tmp/synthesis-latex-review-patched/out/synthesis.log'
Latexmk: Examining '/private/tmp/synthesis-latex-review-patched/out/synthesis.fls'
Latexmk: Examining '/private/tmp/synthesis-latex-review-patched/out/synthesis.log'
Latexmk: Missing input file 'synthesis.toc' message in .log file:
  No file synthesis.toc.
Latexmk: References changed.
Latexmk: References changed.
Latexmk: Log file says output to '/private/tmp/synthesis-latex-review-patched/out/synthesis.pdf'
Latexmk: Summary of warnings from last run of *latex:
  Latex failed to resolve 40 reference(s)
  Latex failed to resolve 43 citation(s)
Latexmk: Errors, so I did not complete making targets
Latexmk: ====Problematic refs and citations with line #s in .tex file:
  Citation `Vol3LeanVerdicts' on page 3 undefined on input line 206
  Citation `Long2026OQ1' on page 3 undefined on input line 246
  Citation `Long2026OQ3' on page 3 undefined on input line 246
  Citation `Long2026OQ5' on page 3 undefined on input line 246
  Citation `Long2026MathlibCache' on page 3 undefined on input line 246
  Citation `Long2026CauchyReals' on page 3 undefined on input line 246
  Citation `Long2026Comparison' on page 3 undefined on input line 246
 And 76 more --- see log file '/private/tmp/synthesis-latex-review-patched/out/synthesis.log'
Collected error summary (may duplicate other messages):
  pdflatex: Command for 'pdflatex' gave return code 1
      Refer to '/private/tmp/synthesis-latex-review-patched/out/synthesis.log' and/or above output for details

Latexmk: Sometimes, the -f option can be used to get latexmk
  to try to force complete processing.
  But normally, you will need to correct the file(s) that caused the
  error, and then rerun latexmk.
  In some cases, it is best to clean out generated files before rerunning
  latexmk after you've corrected the files.

exec
/usr/local/bin/zsh -lc "rm -rf /tmp/synthesis-latex-review-patched2 && mkdir -p /tmp/synthesis-latex-review-patched2/papers/latex && cp papers/latex/synthesis.tex /tmp/synthesis-latex-review-patched2/papers/latex/synthesis.tex && perl -0pi -e 's/\\\\newcommand\\{\\\\rzk\\}\\{\\\\textsf\\{rzk\\}\\}/\\\\newcommand{\\\\rzk}{\\\\textsf{rzk}}\\n\\\\newcommand{\\\\CSS}{\\\\mathsf{CSS}}/' /tmp/synthesis-latex-review-patched2/papers/latex/synthesis.tex && perl -0pi -e 's/the \\(∞,1\\)-topos/the \\"'$'"\\(\\\\infty,1\\)\\"'$-topos/g'"' /tmp/synthesis-latex-review-patched2/papers/latex/synthesis.tex && latexmk -pdf -interaction=nonstopmode -file-line-error -outdir=/tmp/synthesis-latex-review-patched2/out /tmp/synthesis-latex-review-patched2/papers/latex/synthesis.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 2198ms:
This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
(/tmp/synthesis-latex-review-patched2/papers/latex/synthesis.tex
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
(/private/tmp/synthesis-latex-review-patched2/out/synthesis.aux)
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-cmr.cfg)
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
.enc}]
No file synthesis.toc.
[2]

LaTeX Warning: Citation `Vol3LeanVerdicts' on page 3 undefined on input line 20
6.

(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/ts1lmr.fd)
Underfull \hbox (badness 3792) in paragraph at lines 221--225
[]\T1/lmr/bx/n/12 (+20) infra-cauchy-reals\T1/lmr/m/n/12 (+20) : com-plete the 
un-fin-ished por-tions of Booij--M�rtberg's

LaTeX Warning: Citation `Long2026OQ1' on page 3 undefined on input line 246.


LaTeX Warning: Citation `Long2026OQ3' on page 3 undefined on input line 246.


LaTeX Warning: Citation `Long2026OQ5' on page 3 undefined on input line 246.


LaTeX Warning: Citation `Long2026MathlibCache' on page 3 undefined on input lin
e 246.


LaTeX Warning: Citation `Long2026CauchyReals' on page 3 undefined on input line
 246.


LaTeX Warning: Citation `Long2026Comparison' on page 3 undefined on input line 
246.


LaTeX Warning: Reference `sec:dependency' on page 3 undefined on input line 251
.


LaTeX Warning: Reference `sec:themes' on page 3 undefined on input line 256.

[3{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/lm/lm-ts1.enc}]

LaTeX Warning: Reference `sec:unified-framework' on page 4 undefined on input l
ine 263.


LaTeX Warning: Reference `sec:volume-v' on page 4 undefined on input line 268.


LaTeX Warning: Reference `sec:risk' on page 4 undefined on input line 270.

(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/ot1lmss.fd)

LaTeX Warning: Reference `sec:dependency' on page 4 undefined on input line 291
.


LaTeX Warning: Citation `Vol3LeanVerdicts' on page 4 undefined on input line 29
7.


LaTeX Warning: Reference `tab:vol3-verdict' on page 1 undefined on input line 2
98.


Overfull \hbox (112.51018pt too wide) in paragraph at lines 297--305
\T1/lmr/m/n/12 (-20) was a finite-shadow def-i-ni-tional iden-tity in \T1/lmtt/
m/n/12 lean/oq4-directed-univalence-non-discrete/DirectedSegal.lean\T1/lmr/m/n/
12 (-20) ,

LaTeX Warning: Citation `Vol3LeanVerdicts' on page 4 undefined on input line 32
9.


LaTeX Warning: Citation `Vol3LeanVerdicts' on page 4 undefined on input line 32
9.


LaTeX Warning: Citation `OQ1Verdict' on page 4 undefined on input line 329.


LaTeX Warning: Citation `OQ5Verdict' on page 4 undefined on input line 329.


LaTeX Warning: Citation `Vol3LeanVerdicts' on page 4 undefined on input line 32
9.


LaTeX Warning: Citation `Vol3LeanVerdicts' on page 4 undefined on input line 32
9.


LaTeX Warning: Citation `OQ1Verdict' on page 4 undefined on input line 329.


LaTeX Warning: Citation `OQ5Verdict' on page 4 undefined on input line 329.


LaTeX Warning: `h' float specifier changed to `ht'.

[4]

LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 382.

[5]

LaTeX Warning: Reference `fig:dep' on page 1 undefined on input line 402.


LaTeX Warning: Reference `thm:half-reduction-fwd' on page 1 undefined on input 
line 478.

[6]

LaTeX Warning: Reference `sec:part-i' on page 7 undefined on input line 512.


LaTeX Warning: Reference `sec:part-vi' on page 7 undefined on input line 512.


LaTeX Warning: Citation `Long2026OQ1' on page 7 undefined on input line 518.

[7]

LaTeX Warning: Citation `Vol3OQ1' on page 8 undefined on input line 585.


LaTeX Warning: Citation `Long2026OQ3' on page 8 undefined on input line 603.


LaTeX Warning: Citation `Long2026OQ3' on page 8 undefined on input line 607.


LaTeX Warning: Citation `GWB2024' on page 8 undefined on input line 612.


LaTeX Warning: Reference `sec:framework-recap' on page 1 undefined on input lin
e 613.

[8{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/lm/lm-mathex.enc}]

LaTeX Warning: Citation `Long2026OQ3' on page 9 undefined on input line 621.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 637.


LaTeX Warning: Citation `AltenkirchNeumann2024' on page 9 undefined on input li
ne 647.


LaTeX Warning: Reference `thm:half-reduction-fwd' on page 1 undefined on input 
line 657.


LaTeX Warning: Reference `sec:themes' on page 9 undefined on input line 664.

[9]

LaTeX Warning: Citation `Long2026OQ5' on page 10 undefined on input line 696.


LaTeX Warning: Citation `Long2026OQ5' on page 10 undefined on input line 702.


LaTeX Warning: Citation `Long2026OQ5' on page 10 undefined on input line 713.


LaTeX Warning: Reference `thm:cond-strat' on page 1 undefined on input line 718
.


LaTeX Warning: Citation `Long2026OQ5' on page 10 undefined on input line 721.

(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/ueuf.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-euf.cfg)

LaTeX Warning: Citation `Long2026OQ5' on page 10 undefined on input line 741.


LaTeX Warning: Citation `Long2026OQ5' on page 10 undefined on input line 747.

[10]

LaTeX Warning: Citation `Long2026OQ5' on page 11 undefined on input line 750.


LaTeX Warning: Citation `Long2026OQ5' on page 11 undefined on input line 767.


LaTeX Warning: Reference `thm:half-reduction-fwd' on page 1 undefined on input 
line 770.


LaTeX Warning: Citation `Long2026MathlibCache' on page 11 undefined on input li
ne 780.


Underfull \hbox (badness 5787) in paragraph at lines 792--794
[]\T1/lmr/m/n/12 (+20) GitHub Ac-tions CI work-flow \T1/lmtt/m/n/12 .github/wor
kflows/lean-cache.yml \T1/lmr/m/n/12 (+20) pro-vided;

LaTeX Warning: Citation `OQ1Verdict' on page 11 undefined on input line 805.


LaTeX Warning: Citation `OQ5Verdict' on page 11 undefined on input line 805.

[11]

LaTeX Warning: Reference `sec:themes' on page 1 undefined on input line 821.


LaTeX Warning: Citation `Long2026CauchyReals' on page 12 undefined on input lin
e 836.


Overfull \hbox (27.59407pt too wide) in paragraph at lines 836--838
\T1/lmr/m/n/12 (-20) Part V [[]] closes nine con-crete gaps in Booij and M�rt-b
erg's un-merged \T1/lmtt/m/n/12 Cubical.HITs.CauchyReals\T1/lmr/m/n/12 (-20) : 

[12]

LaTeX Warning: Citation `Long2026Comparison' on page 13 undefined on input line
 892.


Underfull \hbox (badness 7468) in paragraph at lines 908--912
[]\T1/lmr/m/n/12 (+20) Six corol-lar-ies: [][]\T1/lmtt/m/n/12 polynomial_identi
ties_transfer[]\T1/lmr/m/n/12 (+20) , [][]\T1/lmtt/m/n/12 field_axioms_transfer
[]\T1/lmr/m/n/12 (+20) ,

Overfull \hbox (54.97719pt too wide) in paragraph at lines 908--912
[][]\T1/lmtt/m/n/12 zeta_free_RH_substatements[]\T1/lmr/m/n/12 (-20) , [][]\T1/
lmtt/m/n/12 injective_morphism_transfer[]\T1/lmr/m/n/12 (-20) , [][]\T1/lmtt/m/
n/12 finite_extension_transfer[]\T1/lmr/m/n/12 (-20) ,
[13]

LaTeX Warning: Citation `Long2026Comparison' on page 14 undefined on input line
 960.

[14]

LaTeX Warning: Reference `tab:verdict-arc' on page 1 undefined on input line 10
39.


LaTeX Warning: `h' float specifier changed to `ht'.


Underfull \hbox (badness 1005) in paragraph at lines 1065--1074
\T1/lmr/m/n/12 (+20) the-o-rems ([][]\T1/lmtt/m/n/12 cache_works[]\T1/lmr/m/n/1
2 (+20) , [][]\T1/lmtt/m/n/12 polynomial_identities_transfer[]\T1/lmr/m/n/12 (+
20) , [][]\T1/lmtt/m/n/12 field_axioms_transfer[]\T1/lmr/m/n/12 (+20) ,

LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 1078.


LaTeX Warning: Reference `nogo:fibre-prelim' on page 1 undefined on input line 
1087.

[15] [16]

LaTeX Warning: Reference `sec:finite' on page 1 undefined on input line 1131.


LaTeX Warning: Reference `thm:half-reduction-fwd' on page 1 undefined on input 
line 1151.


Underfull \hbox (badness 1776) in paragraph at lines 1154--1160
[][]\T1/lmtt/m/n/12 ConjectureC_reverse []\T1/lmr/m/n/12 (+20) (Part VI), the m
erged \T1/lmtt/m/n/12 Cubical.HITs.CauchyReals \T1/lmr/m/n/12 (+20) PR

LaTeX Warning: Reference `fig:sheaf' on page 1 undefined on input line 1168.


LaTeX Warning: `h' float specifier changed to `ht'.


LaTeX Warning: Reference `sec:themes' on page 1 undefined on input line 1203.

[17]

LaTeX Warning: Reference `tab:vol-v' on page 1 undefined on input line 1231.


LaTeX Warning: Reference `thm:half-reduction-fwd' on page 1 undefined on input 
line 1240.


LaTeX Warning: Reference `conj:UCQ' on page 1 undefined on input line 1245.


Underfull \hbox (badness 1931) in paragraph at lines 1246--1249
[]|\T1/lmr/m/n/12 (+20) Either an ex-plicit $\OML/lmm/m/it/12 ^^T[]$ \T1/lmr/m/
n/12 (+20) at

Underfull \hbox (badness 1371) in paragraph at lines 1246--1249
\T1/lmr/m/n/12 (+20) Langlands ob-jects fit, or

Underfull \hbox (badness 10000) in paragraph at lines 1252--1255
[]|\T1/lmr/m/n/12 (+20) A con-struc-tive Henkin

Underfull \hbox (badness 10000) in paragraph at lines 1252--1255
\T1/lmr/m/n/12 (+20) model + in-ter-nal com-

Underfull \hbox (badness 10000) in paragraph at lines 1252--1255
\T1/lmr/m/n/12 (+20) plete-ness the-o-rem +

Underfull \hbox (badness 10000) in paragraph at lines 1256--1257
[]|\T1/lmr/m/n/12 (+20) Merged

Overfull \hbox (25.85323pt too wide) in paragraph at lines 1256--1257
\T1/lmtt/m/n/12 Cubical.HITs.CauchyReals| 

Underfull \hbox (badness 10000) in paragraph at lines 1258--1261
[]|\T1/lmr/m/n/12 (+20) A merged PR in

Underfull \hbox (badness 10000) in paragraph at lines 1258--1261
\T1/lmtt/m/n/12 agda/cubical \T1/lmr/m/n/12 (+20) con-tain-ing

Underfull \hbox (badness 2310) in paragraph at lines 1258--1261
\T1/lmr/m/n/12 (+20) the seven directly-proved

Underfull \hbox (badness 2197) in paragraph at lines 1264--1267
\T1/lmr/m/n/12 (+20) the merged CauchyRe-als,

Underfull \hbox (badness 4940) in paragraph at lines 1268--1269
[]|\T1/lmss/m/n/12 (+20) rzk \T1/lmr/m/n/12 (+20) machine-check of

LaTeX Warning: `h' float specifier changed to `ht'.


LaTeX Warning: Citation `RasekhZhu2026' on page 18 undefined on input line 1298
.

[18]

LaTeX Warning: Reference `thm:half-reduction-fwd' on page 1 undefined on input 
line 1304.


LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 1331.


LaTeX Warning: Citation `AltenkirchNeumann2024' on page 19 undefined on input l
ine 1334.

[19]

LaTeX Warning: Reference `sec:unified-framework' on page 1 undefined on input l
ine 1384.


LaTeX Warning: Reference `sec:themes' on page 1 undefined on input line 1389.

[20]

LaTeX Warning: Reference `sec:themes' on page 1 undefined on input line 1465.


LaTeX Warning: Reference `sec:unified-framework' on page 1 undefined on input l
ine 1467.

[21]

LaTeX Warning: Citation `Castelvecchi2021' on page 22 undefined on input line 1
495.


LaTeX Warning: Citation `Avigad2024Polynomial' on page 22 undefined on input li
ne 1497.


LaTeX Warning: Citation `RiehlShulman2017' on page 22 undefined on input line 1
522.


LaTeX Warning: Citation `KudasovWeinbergerNeumann2025' on page 22 undefined on 
input line 1522.

[22]

LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 1561.


LaTeX Warning: Reference `sec:risk' on page 1 undefined on input line 1572.


LaTeX Warning: Reference `sec:unified-framework' on page 1 undefined on input l
ine 1573.

[23]

LaTeX Warning: Reference `thm:nogo' on page 1 undefined on input line 1621.


LaTeX Warning: Reference `thm:half-reduction-fwd' on page 1 undefined on input 
line 1622.


Overfull \hbox (18.96225pt too wide) in paragraph at lines 1639--1644
[]\T1/lmr/m/n/12 (-20) The path to Vol-ume V is ex-plicit: cosmos-internal Yone
da; UCQ at $\OMS/lmsy/m/n/12 @[]$\T1/lmr/m/n/12 (-20) ; [][]\T1/lmtt/m/n/12 Con
jectureC_reverse[]\T1/lmr/m/n/12 (-20) ;
[24]
Underfull \hbox (badness 1953) in paragraph at lines 1702--1705
[]\T1/lmr/m/it/12 (+20) OQ1 Lean Ver-dict\T1/lmr/m/n/12 (+20) , \T1/lmtt/m/n/12
 reviews/oq1-coalgebraic-zeta-2k-lean-verdict.md\T1/lmr/m/n/12 (+20) , \T1/lmr/
m/it/12 (+20) hott-

Overfull \hbox (27.59569pt too wide) in paragraph at lines 1707--1710
[]\T1/lmr/m/it/12 (-20) OQ5 Lean Ver-dict\T1/lmr/m/n/12 (-20) , \T1/lmtt/m/n/12
 reviews/oq5-infinity-topos-analytic-langlands-lean-verdict.md\T1/lmr/m/n/12 (-
20) ,

Underfull \hbox (badness 1838) in paragraph at lines 1725--1727
[]\T1/lmr/m/n/12 (+20) T. Al-tenkirch, J. Neu-mann, \T1/lmr/m/it/12 (+20) Syn-t
hetic 1-Categories in Di-rected Type The-ory\T1/lmr/m/n/12 (+20) ,
[25] [26] [27] (/private/tmp/synthesis-latex-review-patched2/out/synthesis.aux)

LaTeX Warning: There were undefined references.


LaTeX Warning: Label(s) may have changed. Rerun to get cross-references right.


Package rerunfilecheck Warning: File `synthesis.out' has changed.
(rerunfilecheck)                Rerun to get outlines right
(rerunfilecheck)                or use package `bookmark'.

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
Output written on /private/tmp/synthesis-latex-review-patched2/out/synthesis.pd
f (27 pages, 536215 bytes).
Transcript written on /private/tmp/synthesis-latex-review-patched2/out/synthesi
s.log.
Latexmk: Getting log file '/private/tmp/synthesis-latex-review-patched2/out/synthesis.log'
Latexmk: Examining '/private/tmp/synthesis-latex-review-patched2/out/synthesis.fls'
Latexmk: Examining '/private/tmp/synthesis-latex-review-patched2/out/synthesis.log'
Latexmk: Missing input file 'synthesis.toc' message in .log file:
  No file synthesis.toc.
Latexmk: References changed.
Latexmk: References changed.
Latexmk: Log file says output to '/private/tmp/synthesis-latex-review-patched2/out/synthesis.pdf'
Latexmk: applying rule 'pdflatex'...
Rule 'pdflatex':  Reasons for rerun
Changed files or newly in use/created:
  /private/tmp/synthesis-latex-review-patched2/out/synthesis.aux
  /private/tmp/synthesis-latex-review-patched2/out/synthesis.out
  /private/tmp/synthesis-latex-review-patched2/out/synthesis.toc

------------
Run number 2 of rule 'pdflatex'
------------
------------
Running 'pdflatex  -interaction=nonstopmode -file-line-error -recorder -output-directory="/private/tmp/synthesis-latex-review-patched2/out"  "/tmp/synthesis-latex-review-patched2/papers/latex/synthesis.tex"'
------------
This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
(/tmp/synthesis-latex-review-patched2/papers/latex/synthesis.tex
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
(/private/tmp/synthesis-latex-review-patched2/out/synthesis.aux)
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-cmr.cfg)
(/private/tmp/synthesis-latex-review-patched2/out/synthesis.out)
(/private/tmp/synthesis-latex-review-patched2/out/synthesis.out)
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
.enc}] (/private/tmp/synthesis-latex-review-patched2/out/synthesis.toc [2])
[3] (/usr/local/texlive/2026/texmf-dist/tex/latex/lm/ts1lmr.fd)
Underfull \hbox (badness 3792) in paragraph at lines 221--225
[]\T1/lmr/bx/n/12 (+20) infra-cauchy-reals\T1/lmr/m/n/12 (+20) : com-plete the 
un-fin-ished por-tions of Booij--M�rtberg's
[4{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/lm/lm-ts1.enc}]
(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/ot1lmss.fd)
Overfull \hbox (137.60783pt too wide) in paragraph at lines 297--305
\T1/lmr/m/n/12 (-20) each was a finite-shadow def-i-ni-tional iden-tity in \T1/
lmtt/m/n/12 lean/oq4-directed-univalence-non-discrete/DirectedSegal.lean\T1/lmr
/m/n/12 (-20) ,

LaTeX Warning: `h' float specifier changed to `ht'.

[5] [6] [7] [8]

LaTeX Warning: Reference `sec:framework-recap' on page 1 undefined on input lin
e 613.

[9{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/lm/lm-mathex.enc}]
[10] (/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/ueuf.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-euf.cfg) [11]
Underfull \hbox (badness 5787) in paragraph at lines 792--794
[]\T1/lmr/m/n/12 (+20) GitHub Ac-tions CI work-flow \T1/lmtt/m/n/12 .github/wor
kflows/lean-cache.yml \T1/lmr/m/n/12 (+20) pro-vided;
[12]
Overfull \hbox (27.09406pt too wide) in paragraph at lines 836--838
\T1/lmr/m/n/12 (-20) Part V [[]] closes nine con-crete gaps in Booij and M�rt-b
erg's un-merged \T1/lmtt/m/n/12 Cubical.HITs.CauchyReals\T1/lmr/m/n/12 (-20) : 

[13]
Underfull \hbox (badness 7468) in paragraph at lines 908--912
[]\T1/lmr/m/n/12 (+20) Six corol-lar-ies: [][]\T1/lmtt/m/n/12 polynomial_identi
ties_transfer[]\T1/lmr/m/n/12 (+20) , [][]\T1/lmtt/m/n/12 field_axioms_transfer
[]\T1/lmr/m/n/12 (+20) ,

Overfull \hbox (54.97719pt too wide) in paragraph at lines 908--912
[][]\T1/lmtt/m/n/12 zeta_free_RH_substatements[]\T1/lmr/m/n/12 (-20) , [][]\T1/
lmtt/m/n/12 injective_morphism_transfer[]\T1/lmr/m/n/12 (-20) , [][]\T1/lmtt/m/
n/12 finite_extension_transfer[]\T1/lmr/m/n/12 (-20) ,
[14] [15]

LaTeX Warning: `h' float specifier changed to `ht'.


Underfull \hbox (badness 1005) in paragraph at lines 1065--1074
\T1/lmr/m/n/12 (+20) the-o-rems ([][]\T1/lmtt/m/n/12 cache_works[]\T1/lmr/m/n/1
2 (+20) , [][]\T1/lmtt/m/n/12 polynomial_identities_transfer[]\T1/lmr/m/n/12 (+
20) , [][]\T1/lmtt/m/n/12 field_axioms_transfer[]\T1/lmr/m/n/12 (+20) ,

LaTeX Warning: Reference `nogo:fibre-prelim' on page 1 undefined on input line 
1087.

[16] [17]

LaTeX Warning: Reference `sec:finite' on page 1 undefined on input line 1131.


Underfull \hbox (badness 1776) in paragraph at lines 1154--1160
[][]\T1/lmtt/m/n/12 ConjectureC_reverse []\T1/lmr/m/n/12 (+20) (Part VI), the m
erged \T1/lmtt/m/n/12 Cubical.HITs.CauchyReals \T1/lmr/m/n/12 (+20) PR

LaTeX Warning: `h' float specifier changed to `ht'.

[18]
Underfull \hbox (badness 1931) in paragraph at lines 1246--1249
[]|\T1/lmr/m/n/12 (+20) Either an ex-plicit $\OML/lmm/m/it/12 ^^T[]$ \T1/lmr/m/
n/12 (+20) at

Underfull \hbox (badness 1371) in paragraph at lines 1246--1249
\T1/lmr/m/n/12 (+20) Langlands ob-jects fit, or

Underfull \hbox (badness 10000) in paragraph at lines 1252--1255
[]|\T1/lmr/m/n/12 (+20) A con-struc-tive Henkin

Underfull \hbox (badness 10000) in paragraph at lines 1252--1255
\T1/lmr/m/n/12 (+20) model + in-ter-nal com-

Underfull \hbox (badness 10000) in paragraph at lines 1252--1255
\T1/lmr/m/n/12 (+20) plete-ness the-o-rem +

Underfull \hbox (badness 10000) in paragraph at lines 1256--1257
[]|\T1/lmr/m/n/12 (+20) Merged

Overfull \hbox (25.85323pt too wide) in paragraph at lines 1256--1257
\T1/lmtt/m/n/12 Cubical.HITs.CauchyReals| 

Underfull \hbox (badness 10000) in paragraph at lines 1258--1261
[]|\T1/lmr/m/n/12 (+20) A merged PR in

Underfull \hbox (badness 10000) in paragraph at lines 1258--1261
\T1/lmtt/m/n/12 agda/cubical \T1/lmr/m/n/12 (+20) con-tain-ing

Underfull \hbox (badness 2310) in paragraph at lines 1258--1261
\T1/lmr/m/n/12 (+20) the seven directly-proved

Underfull \hbox (badness 2197) in paragraph at lines 1264--1267
\T1/lmr/m/n/12 (+20) the merged CauchyRe-als,

Underfull \hbox (badness 4940) in paragraph at lines 1268--1269
[]|\T1/lmss/m/n/12 (+20) rzk \T1/lmr/m/n/12 (+20) machine-check of

LaTeX Warning: `h' float specifier changed to `ht'.

[19] [20] [21] [22] [23] [24]
Overfull \hbox (18.96225pt too wide) in paragraph at lines 1639--1644
[]\T1/lmr/m/n/12 (-20) The path to Vol-ume V is ex-plicit: cosmos-internal Yone
da; UCQ at $\OMS/lmsy/m/n/12 @[]$\T1/lmr/m/n/12 (-20) ; [][]\T1/lmtt/m/n/12 Con
jectureC_reverse[]\T1/lmr/m/n/12 (-20) ;
[25]
Underfull \hbox (badness 1953) in paragraph at lines 1702--1705
[]\T1/lmr/m/it/12 (+20) OQ1 Lean Ver-dict\T1/lmr/m/n/12 (+20) , \T1/lmtt/m/n/12
 reviews/oq1-coalgebraic-zeta-2k-lean-verdict.md\T1/lmr/m/n/12 (+20) , \T1/lmr/
m/it/12 (+20) hott-

Overfull \hbox (27.59569pt too wide) in paragraph at lines 1707--1710
[]\T1/lmr/m/it/12 (-20) OQ5 Lean Ver-dict\T1/lmr/m/n/12 (-20) , \T1/lmtt/m/n/12
 reviews/oq5-infinity-topos-analytic-langlands-lean-verdict.md\T1/lmr/m/n/12 (-
20) ,

Underfull \hbox (badness 1838) in paragraph at lines 1725--1727
[]\T1/lmr/m/n/12 (+20) T. Al-tenkirch, J. Neu-mann, \T1/lmr/m/it/12 (+20) Syn-t
hetic 1-Categories in Di-rected Type The-ory\T1/lmr/m/n/12 (+20) ,
[26] [27] [28] (/private/tmp/synthesis-latex-review-patched2/out/synthesis.aux)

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
Output written on /private/tmp/synthesis-latex-review-patched2/out/synthesis.pd
f (28 pages, 548303 bytes).
Transcript written on /private/tmp/synthesis-latex-review-patched2/out/synthesi
s.log.
Latexmk: Getting log file '/private/tmp/synthesis-latex-review-patched2/out/synthesis.log'
Latexmk: Examining '/private/tmp/synthesis-latex-review-patched2/out/synthesis.fls'
Latexmk: Examining '/private/tmp/synthesis-latex-review-patched2/out/synthesis.log'
Latexmk: References changed.
Latexmk: Log file says output to '/private/tmp/synthesis-latex-review-patched2/out/synthesis.pdf'
Latexmk: applying rule 'pdflatex'...
Rule 'pdflatex':  Reasons for rerun
Changed files or newly in use/created:
  /private/tmp/synthesis-latex-review-patched2/out/synthesis.aux
  /private/tmp/synthesis-latex-review-patched2/out/synthesis.toc

------------
Run number 3 of rule 'pdflatex'
------------
------------
Running 'pdflatex  -interaction=nonstopmode -file-line-error -recorder -output-directory="/private/tmp/synthesis-latex-review-patched2/out"  "/tmp/synthesis-latex-review-patched2/papers/latex/synthesis.tex"'
------------
This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
(/tmp/synthesis-latex-review-patched2/papers/latex/synthesis.tex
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
(/private/tmp/synthesis-latex-review-patched2/out/synthesis.aux)
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-cmr.cfg)
(/private/tmp/synthesis-latex-review-patched2/out/synthesis.out)
(/private/tmp/synthesis-latex-review-patched2/out/synthesis.out)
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
.enc}] (/private/tmp/synthesis-latex-review-patched2/out/synthesis.toc [2])
[3] (/usr/local/texlive/2026/texmf-dist/tex/latex/lm/ts1lmr.fd)
Underfull \hbox (badness 3792) in paragraph at lines 221--225
[]\T1/lmr/bx/n/12 (+20) infra-cauchy-reals\T1/lmr/m/n/12 (+20) : com-plete the 
un-fin-ished por-tions of Booij--M�rtberg's
[4{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/lm/lm-ts1.enc}]
(/usr/local/texlive/2026/texmf-dist/tex/latex/lm/ot1lmss.fd)
Overfull \hbox (137.60783pt too wide) in paragraph at lines 297--305
\T1/lmr/m/n/12 (-20) each was a finite-shadow def-i-ni-tional iden-tity in \T1/
lmtt/m/n/12 lean/oq4-directed-univalence-non-discrete/DirectedSegal.lean\T1/lmr
/m/n/12 (-20) ,

LaTeX Warning: `h' float specifier changed to `ht'.

[5] [6] [7] [8]

LaTeX Warning: Reference `sec:framework-recap' on page 1 undefined on input lin
e 613.

[9{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/lm/lm-mathex.enc}]
[10] (/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/ueuf.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-euf.cfg) [11]
Underfull \hbox (badness 5787) in paragraph at lines 792--794
[]\T1/lmr/m/n/12 (+20) GitHub Ac-tions CI work-flow \T1/lmtt/m/n/12 .github/wor
kflows/lean-cache.yml \T1/lmr/m/n/12 (+20) pro-vided;
[12]
Overfull \hbox (27.09406pt too wide) in paragraph at lines 836--838
\T1/lmr/m/n/12 (-20) Part V [[]] closes nine con-crete gaps in Booij and M�rt-b
erg's un-merged \T1/lmtt/m/n/12 Cubical.HITs.CauchyReals\T1/lmr/m/n/12 (-20) : 

[13]
Underfull \hbox (badness 7468) in paragraph at lines 908--912
[]\T1/lmr/m/n/12 (+20) Six corol-lar-ies: [][]\T1/lmtt/m/n/12 polynomial_identi
ties_transfer[]\T1/lmr/m/n/12 (+20) , [][]\T1/lmtt/m/n/12 field_axioms_transfer
[]\T1/lmr/m/n/12 (+20) ,

Overfull \hbox (54.97719pt too wide) in paragraph at lines 908--912
[][]\T1/lmtt/m/n/12 zeta_free_RH_substatements[]\T1/lmr/m/n/12 (-20) , [][]\T1/
lmtt/m/n/12 injective_morphism_transfer[]\T1/lmr/m/n/12 (-20) , [][]\T1/lmtt/m/
n/12 finite_extension_transfer[]\T1/lmr/m/n/12 (-20) ,
[14] [15]

LaTeX Warning: `h' float specifier changed to `ht'.


Underfull \hbox (badness 1005) in paragraph at lines 1065--1074
\T1/lmr/m/n/12 (+20) the-o-rems ([][]\T1/lmtt/m/n/12 cache_works[]\T1/lmr/m/n/1
2 (+20) , [][]\T1/lmtt/m/n/12 polynomial_identities_transfer[]\T1/lmr/m/n/12 (+
20) , [][]\T1/lmtt/m/n/12 field_axioms_transfer[]\T1/lmr/m/n/12 (+20) ,

LaTeX Warning: Reference `nogo:fibre-prelim' on page 1 undefined on input line 
1087.

[16] [17]

LaTeX Warning: Reference `sec:finite' on page 1 undefined on input line 1131.


Underfull \hbox (badness 1776) in paragraph at lines 1154--1160
[][]\T1/lmtt/m/n/12 ConjectureC_reverse []\T1/lmr/m/n/12 (+20) (Part VI), the m
erged \T1/lmtt/m/n/12 Cubical.HITs.CauchyReals \T1/lmr/m/n/12 (+20) PR

LaTeX Warning: `h' float specifier changed to `ht'.

[18]
Underfull \hbox (badness 1931) in paragraph at lines 1246--1249
[]|\T1/lmr/m/n/12 (+20) Either an ex-plicit $\OML/lmm/m/it/12 ^^T[]$ \T1/lmr/m/
n/12 (+20) at

Underfull \hbox (badness 1371) in paragraph at lines 1246--1249
\T1/lmr/m/n/12 (+20) Langlands ob-jects fit, or

Underfull \hbox (badness 10000) in paragraph at lines 1252--1255
[]|\T1/lmr/m/n/12 (+20) A con-struc-tive Henkin

Underfull \hbox (badness 10000) in paragraph at lines 1252--1255
\T1/lmr/m/n/12 (+20) model + in-ter-nal com-

Underfull \hbox (badness 10000) in paragraph at lines 1252--1255
\T1/lmr/m/n/12 (+20) plete-ness the-o-rem +

Underfull \hbox (badness 10000) in paragraph at lines 1256--1257
[]|\T1/lmr/m/n/12 (+20) Merged

Overfull \hbox (25.85323pt too wide) in paragraph at lines 1256--1257
\T1/lmtt/m/n/12 Cubical.HITs.CauchyReals| 

Underfull \hbox (badness 10000) in paragraph at lines 1258--1261
[]|\T1/lmr/m/n/12 (+20) A merged PR in

Underfull \hbox (badness 10000) in paragraph at lines 1258--1261
\T1/lmtt/m/n/12 agda/cubical \T1/lmr/m/n/12 (+20) con-tain-ing

Underfull \hbox (badness 2310) in paragraph at lines 1258--1261
\T1/lmr/m/n/12 (+20) the seven directly-proved

Underfull \hbox (badness 2197) in paragraph at lines 1264--1267
\T1/lmr/m/n/12 (+20) the merged CauchyRe-als,

Underfull \hbox (badness 4940) in paragraph at lines 1268--1269
[]|\T1/lmss/m/n/12 (+20) rzk \T1/lmr/m/n/12 (+20) machine-check of

LaTeX Warning: `h' float specifier changed to `ht'.

[19] [20] [21] [22] [23] [24]
Overfull \hbox (18.96225pt too wide) in paragraph at lines 1639--1644
[]\T1/lmr/m/n/12 (-20) The path to Vol-ume V is ex-plicit: cosmos-internal Yone
da; UCQ at $\OMS/lmsy/m/n/12 @[]$\T1/lmr/m/n/12 (-20) ; [][]\T1/lmtt/m/n/12 Con
jectureC_reverse[]\T1/lmr/m/n/12 (-20) ;
[25]
Underfull \hbox (badness 1953) in paragraph at lines 1702--1705
[]\T1/lmr/m/it/12 (+20) OQ1 Lean Ver-dict\T1/lmr/m/n/12 (+20) , \T1/lmtt/m/n/12
 reviews/oq1-coalgebraic-zeta-2k-lean-verdict.md\T1/lmr/m/n/12 (+20) , \T1/lmr/
m/it/12 (+20) hott-

Overfull \hbox (27.59569pt too wide) in paragraph at lines 1707--1710
[]\T1/lmr/m/it/12 (-20) OQ5 Lean Ver-dict\T1/lmr/m/n/12 (-20) , \T1/lmtt/m/n/12
 reviews/oq5-infinity-topos-analytic-langlands-lean-verdict.md\T1/lmr/m/n/12 (-
20) ,

Underfull \hbox (badness 1838) in paragraph at lines 1725--1727
[]\T1/lmr/m/n/12 (+20) T. Al-tenkirch, J. Neu-mann, \T1/lmr/m/it/12 (+20) Syn-t
hetic 1-Categories in Di-rected Type The-ory\T1/lmr/m/n/12 (+20) ,
[26] [27] [28] (/private/tmp/synthesis-latex-review-patched2/out/synthesis.aux)

LaTeX Warning: There were undefined references.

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
Output written on /private/tmp/synthesis-latex-review-patched2/out/synthesis.pd
f (28 pages, 548305 bytes).
Transcript written on /private/tmp/synthesis-latex-review-patched2/out/synthesi
s.log.
Latexmk: Getting log file '/private/tmp/synthesis-latex-review-patched2/out/synthesis.log'
Latexmk: Examining '/private/tmp/synthesis-latex-review-patched2/out/synthesis.fls'
Latexmk: Examining '/private/tmp/synthesis-latex-review-patched2/out/synthesis.log'
Latexmk: Log file says output to '/private/tmp/synthesis-latex-review-patched2/out/synthesis.pdf'
Latexmk: ====Problematic refs and citations with line #s in .tex file:
  Reference `sec:framework-recap' on page 1 undefined on input line 613
  Reference `nogo:fibre-prelim' on page 1 undefined on input line 1087
  Reference `sec:finite' on page 1 undefined on input line 1131
Latexmk: Summary of warnings from last run of *latex:
  Latex failed to resolve 3 reference(s)
Latexmk: All targets (/private/tmp/synthesis-latex-review-patched2/out/synthesis.pdf) are up-to-date


codex
Ran `latexmk -pdf` against `papers/latex/synthesis.tex`; the source currently does not compile cleanly.

**Issues**

1. Line 104: `\renewcommand{\path}[1]{\texttt{#1}}` overwrites `hyperref`/`url`’s `\path`, defeating URL/path line breaking and link-aware formatting.
   Fix: remove lines 103-104 and use the package-provided `\path{...}`; if non-link monospace is intended, define a separate `\filepath` macro using `\nolinkurl`.

2. Lines 622, 624-625, 1240: `\CSS` is undefined, causing a hard compile error.
   Fix: add `\newcommand{\CSS}{\mathsf{CSS}}` in the macro block, or inline `\mathsf{CSS}`.

3. Line 1500: raw Unicode `∞` fails under `pdflatex`.
   Fix: write `$(\infty,1)$-topos`, or declare `\DeclareUnicodeCharacter{221E}{\ensuremath{\infty}}`.

4. Line 612: `\cref{sec:framework-recap}` has no matching `\label`.
   Fix: add the missing section/label, or change this to a citation into Part II, e.g. `\cite{Long2026OQ3}, Section~...`.

5. Line 1086: `\cref{nogo:fibre-prelim}` has no matching `\label`.
   Fix: if external, replace with `\cite{Long2026OQ3}` plus theorem/lemma number; if internal, add the labeled theorem/lemma.

6. Line 1130: `\cref{sec:finite}` has no matching `\label`.
   Fix: add `\label{sec:finite}` to the intended subsection, or remove the cross-reference.

7. Lines 305, 404, 1040, 1169, 1232: `[h]` float specifiers are changed by LaTeX to `[ht]`.
   Fix: use `[htbp]` or `[!htbp]` consistently.

8. Overfull boxes:
   - Lines 296-304: long path `lean/oq4-directed-univalence-non-discrete/DirectedSegal.lean`.
   - Lines 835-837: `Cubical.HITs.CauchyReals`.
   - Lines 907-911: long Lean theorem names.
   - Lines 1255-1256: `Cubical.HITs.CauchyReals` in narrow table column.
   - Lines 1638-1643: long inline list with `ConjectureC_reverse`.
   - Lines 1706-1709: long review path.
   Fix: restore `\path`, use `\nolinkurl`, split long theorem lists into display/list form, and widen or reflow the table columns.

9. Underfull boxes:
   - Lines 220-224, 791-793, 907-911, 1064-1073, 1153-1159, 1245-1268, 1701-1704, 1724-1726.
   Fix: rephrase long monospace-heavy prose, avoid narrow `p{...}` columns for long path/code tokens, and use `tabularx`/`ltablex` or a smaller table font for `tab:vol-v`.

10. No missing package files were observed; package loading succeeds. The failures are from undefined macros, raw Unicode, broken refs, and layout.

VERDICT: NEEDS_FIX
2026-05-06T03:46:30.159802Z ERROR codex_core::session: failed to record rollout items: thread 019dfb62-87ea-7c20-8897-b5fba51f0774 not found
tokens used
129,853
Ran `latexmk -pdf` against `papers/latex/synthesis.tex`; the source currently does not compile cleanly.

**Issues**

1. Line 104: `\renewcommand{\path}[1]{\texttt{#1}}` overwrites `hyperref`/`url`’s `\path`, defeating URL/path line breaking and link-aware formatting.
   Fix: remove lines 103-104 and use the package-provided `\path{...}`; if non-link monospace is intended, define a separate `\filepath` macro using `\nolinkurl`.

2. Lines 622, 624-625, 1240: `\CSS` is undefined, causing a hard compile error.
   Fix: add `\newcommand{\CSS}{\mathsf{CSS}}` in the macro block, or inline `\mathsf{CSS}`.

3. Line 1500: raw Unicode `∞` fails under `pdflatex`.
   Fix: write `$(\infty,1)$-topos`, or declare `\DeclareUnicodeCharacter{221E}{\ensuremath{\infty}}`.

4. Line 612: `\cref{sec:framework-recap}` has no matching `\label`.
   Fix: add the missing section/label, or change this to a citation into Part II, e.g. `\cite{Long2026OQ3}, Section~...`.

5. Line 1086: `\cref{nogo:fibre-prelim}` has no matching `\label`.
   Fix: if external, replace with `\cite{Long2026OQ3}` plus theorem/lemma number; if internal, add the labeled theorem/lemma.

6. Line 1130: `\cref{sec:finite}` has no matching `\label`.
   Fix: add `\label{sec:finite}` to the intended subsection, or remove the cross-reference.

7. Lines 305, 404, 1040, 1169, 1232: `[h]` float specifiers are changed by LaTeX to `[ht]`.
   Fix: use `[htbp]` or `[!htbp]` consistently.

8. Overfull boxes:
   - Lines 296-304: long path `lean/oq4-directed-univalence-non-discrete/DirectedSegal.lean`.
   - Lines 835-837: `Cubical.HITs.CauchyReals`.
   - Lines 907-911: long Lean theorem names.
   - Lines 1255-1256: `Cubical.HITs.CauchyReals` in narrow table column.
   - Lines 1638-1643: long inline list with `ConjectureC_reverse`.
   - Lines 1706-1709: long review path.
   Fix: restore `\path`, use `\nolinkurl`, split long theorem lists into display/list form, and widen or reflow the table columns.

9. Underfull boxes:
   - Lines 220-224, 791-793, 907-911, 1064-1073, 1153-1159, 1245-1268, 1701-1704, 1724-1726.
   Fix: rephrase long monospace-heavy prose, avoid narrow `p{...}` columns for long path/code tokens, and use `tabularx`/`ltablex` or a smaller table font for `tab:vol-v`.

10. No missing package files were observed; package loading succeeds. The failures are from undefined macros, raw Unicode, broken refs, and layout.

VERDICT: NEEDS_FIX
