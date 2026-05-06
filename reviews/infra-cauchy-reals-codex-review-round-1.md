---
reviewer: codex (OpenAI)
type: formatting
paper: infra-cauchy-reals
round: 1
date: 2026-05-06T02:59:32Z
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
session id: 019dfb39-f87e-79f2-963c-98de27e06103
--------
user
Review papers/latex/infra-cauchy-reals.tex (in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4) for LaTeX formatting issues: compilation errors, missing packages, broken references, inconsistent styling, overfull/underfull boxes, spacing problems. List all issues with line numbers and concrete fixes. End your response with a VERDICT line — exactly one of: VERDICT: PASS (no issues remain) or VERDICT: NEEDS_FIX (issues listed above must be fixed).
codex
I’ll inspect the target `.tex` file and nearby LaTeX project setup, then verify likely compiler/reference/box issues against the actual source lines.
exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/infra-cauchy-reals.tex | sed -n '1,260p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
     1	\documentclass[12pt]{article}
     2	
     3	% --- Core math ---
     4	\usepackage{amsmath, amssymb, amsthm}
     5	
     6	% --- Diagrams ---
     7	\usepackage{tikz-cd}
     8	\usepackage{tikz}
     9	
    10	% --- References ---
    11	\usepackage{hyperref}
    12	\usepackage{cleveref}
    13	
    14	% --- Graphics ---
    15	\usepackage{graphicx}
    16	
    17	% --- Page layout ---
    18	\usepackage[margin=1in]{geometry}
    19	
    20	% --- GrokRxiv sidebar ---
    21	\usepackage{everypage}
    22	\usepackage{xcolor}
    23	
    24	% --- Code listings ---
    25	\usepackage{listings}
    26	\lstset{
    27	  basicstyle=\ttfamily\footnotesize,
    28	  breaklines=true,
    29	  columns=fullflexible,
    30	  keepspaces=true,
    31	  showstringspaces=false,
    32	  frame=single,
    33	  framesep=4pt,
    34	  xleftmargin=8pt,
    35	  xrightmargin=4pt
    36	}
    37	
    38	% --- Theorem environments ---
    39	\newtheorem{theorem}{Theorem}[section]
    40	\newtheorem{proposition}[theorem]{Proposition}
    41	\newtheorem{lemma}[theorem]{Lemma}
    42	\newtheorem{corollary}[theorem]{Corollary}
    43	\theoremstyle{definition}
    44	\newtheorem{definition}[theorem]{Definition}
    45	\theoremstyle{remark}
    46	\newtheorem{remark}[theorem]{Remark}
    47	\newtheorem{example}[theorem]{Example}
    48	
    49	% --- GrokRxiv DOI Sidebar ---
    50	\definecolor{grokgray}{RGB}{110,110,110}
    51	\AddEverypageHook{%
    52	  \ifnum\value{page}=1
    53	    \begin{tikzpicture}[remember picture, overlay]
    54	      \node[
    55	        rotate=90,
    56	        anchor=south,
    57	        font=\Large\sffamily\bfseries\color{grokgray},
    58	        inner sep=0pt
    59	      ] at ([xshift=38pt, yshift=0.52\paperheight]current page.south west)
    60	      {GrokRxiv:2026.05.infra-cauchy-reals\quad
    61	       [\,cs.LO\,]\quad
    62	       05 May 2026};
    63	    \end{tikzpicture}
    64	  \fi
    65	}
    66	
    67	% --- Notation ---
    68	\newcommand{\Rc}{\mathbb{R}_c}
    69	\newcommand{\Q}{\mathbb{Q}}
    70	\newcommand{\N}{\mathbb{N}}
    71	\newcommand{\Qpos}{\Q^{+}}
    72	\newcommand{\close}[1]{\sim_{#1}}
    73	\newcommand{\Path}{\mathsf{Path}}
    74	\newcommand{\Type}{\mathcal{U}}
    75	\newcommand{\isSet}{\mathsf{isSet}}
    76	\newcommand{\rat}{\mathsf{rat}}
    77	\newcommand{\lim}{\mathsf{lim}}
    78	\newcommand{\eq}{\mathsf{eq}}
    79	\newcommand{\TODO}{\textsf{\textbf{TODO}}}
    80	
    81	% --- Title and author ---
    82	\title{Cross-Cutting Infrastructure II:\\
    83	Completing \texttt{Cubical.HITs.CauchyReals}\\
    84	\large From Formulation to Formal Proof}
    85	
    86	\author{Matthew Long \\
    87	\textit{The YonedaAI Collaboration} \\
    88	\textit{YonedaAI Research Collective} \\
    89	Chicago, IL \\
    90	\texttt{research@yonedaai.com} $\cdot$ \url{https://yonedaai.com}}
    91	
    92	\date{05 May 2026}
    93	
    94	\begin{document}
    95	\maketitle
    96	
    97	\begin{abstract}
    98	The unmerged \texttt{Cubical.HITs.CauchyReals} module of Booij and
    99	M\"ortberg---originally developed alongside the higher
   100	inductive--inductive type (HIIT) presentation of the constructive
   101	Cauchy reals in the HoTT Book \S 11.3 and Booij's 2020 thesis
   102	\emph{Analysis in Univalent Type Theory}---is the single most
   103	load-bearing piece of missing infrastructure in the
   104	\emph{HoTT--Riemann Hypothesis} programme.  Without it, both Volume
   105	III's OQ1 (coalgebraic $\zeta(2k)$ contractibility) and OQ2
   106	(analytic continuation) cannot be expressed in Cubical Agda.  This
   107	paper documents which lemmas Booij--M\"ortberg left incomplete, gives
   108	explicit constructive proofs for each, and presents the engineering
   109	plan for upstreaming the completed module to \texttt{agda/cubical}.
   110	We identify nine concrete gaps (\textsc{Gap-1}--\textsc{Gap-9}),
   111	prove the seven that admit purely constructive arguments, and reduce
   112	the remaining two (multiplicative inverse on the apartness-positive
   113	locus; the L\"ob-style universal property under propositional
   114	truncation) to lemmas that hold modulo a precisely stated
   115	\emph{Cauchy-completeness assumption} on the target structure.  A
   116	runnable Haskell prototype, a Cubical Agda skeleton type-checking
   117	under \texttt{--safe --cubical}, and a Lean 4 / Mathlib shadow
   118	accompany the proofs.  The deliverable unblocks two of the three
   119	primary Volume IV research targets (OQ1 and the OQ2 prerequisite
   120	for OQ1's analytic-continuation pathway) and provides the
   121	infrastructure that Volume V's analytic-Langlands work will inherit.
   122	\end{abstract}
   123	
   124	\tableofcontents
   125	
   126	\section{Introduction}
   127	
   128	\subsection{The blocker}
   129	Volume III of this programme produced one of the cleanest
   130	formulations to date of the Riemann Hypothesis as a HoTT
   131	proposition, and seven research papers averaging twenty-eight pages
   132	each.  It also produced a verdict matrix---\emph{three valid, zero
   133	invalid, twenty-nine incomplete}---in which a substantial share of
   134	the \emph{incomplete} entries are not infrastructure failures but
   135	real mathematical gaps gated on a \emph{single missing Cubical Agda
   136	module}: \texttt{Cubical.HITs.CauchyReals}.  This module was
   137	designed and partly developed by Auke Booij (PhD, Birmingham 2020)
   138	and Anders M\"ortberg, in coordination with the cubical-Agda team,
   139	as the canonical formalisation of the higher
   140	inductive--inductive type $\Rc$ presented in \S 11.3 of the HoTT
   141	Book.  The intended pull request to \texttt{agda/cubical} stalled
   142	before all the universal-property lemmas were closed; the partial
   143	module exists in development branches but has not been merged.
   144	
   145	OQ2 of Volume III (analytic continuation) was therefore stated in
   146	the conditional form ``\emph{when \texttt{CauchyReals.agda} lands,
   147	Theorem~X is formalisable as follows}''.  OQ1's contractibility
   148	proof for $\Sigma_{x:\nu F_b/{\sim}}\, P_{\zeta(2k)}(x)$ relies on
   149	the Cauchy structure of $\Rc$ to articulate the carry-bisimulation
   150	convergence argument.  Both are therefore stuck.
   151	
   152	\subsection{What this paper does}
   153	We do three concrete things.
   154	
   155	\begin{enumerate}
   156	\item \textbf{Identify the gaps.}  We catalogue, by name, the nine
   157	specific lemmas that Booij--M\"ortberg's draft module left as
   158	\texttt{postulate}, \texttt{TODO}, or in heuristic form
   159	(\Cref{sec:gaps}).  The list is reconstructed from (a) Booij's
   160	thesis Chapters~5--6, which give the mathematical specification;
   161	(b) the cubical-Agda development conventions (no
   162	\texttt{postulate} on the \texttt{--safe} road); and (c) Volume II
   163	Part II of the present programme, which restated the universal
   164	property in HoTT form.  Each gap is stated as a typed Agda
   165	signature, so that there is no ambiguity about what ``finishing
   166	the module'' means.
   167	
   168	\item \textbf{Close the gaps.}  Of the nine, seven (\textsc{Gap-1},
   169	\textsc{Gap-2}, \textsc{Gap-3}, \textsc{Gap-5}, \textsc{Gap-6},
   170	\textsc{Gap-7}, \textsc{Gap-9}) admit purely constructive proofs in
   171	HoTT/UF, which we present in \Cref{sec:proofs}.  The other two
   172	(\textsc{Gap-4}, \textsc{Gap-8}) are subtler: \textsc{Gap-4}
   173	(multiplicative inverse on the apartness-positive locus) requires
   174	either Markov's principle or a localised approximation argument,
   175	and \textsc{Gap-8} (universal property under propositional
   176	truncation) requires a Cauchy-completeness assumption on the
   177	target.  We isolate the precise hypothesis under which each holds
   178	and discuss how Booij's thesis, Mart\'in Escard\'o's HoTT/UF
   179	lecture notes, and the more recent ``Automating Boundary Filling
   180	in Cubical Agda'' (Dor\'e--Cavallo--M\"ortberg, FSCD 2024) bear on
   181	each.
   182	
   183	\item \textbf{Engineering the upstream.}  We present the
   184	\texttt{agda/cubical} pull-request strategy
   185	(\Cref{sec:upstream}): module layout, dependency declaration,
   186	backward-compatibility constraints with the v0.7 release line,
   187	naming conventions matching the existing
   188	\texttt{Cubical.HITs.SetQuotients} family, and a triage of which
   189	of the nine gaps must be in the first PR versus which can be
   190	deferred to a follow-up.  We also describe a fallback
   191	``standalone library'' deployment, importable from OQ1's
   192	namespace, in case the upstream PR is rejected or stalls again.
   193	\end{enumerate}
   194	
   195	\subsection{Why this paper is engineering, not research}
   196	The mathematical content of \texttt{Cubical.HITs.CauchyReals} is
   197	not new: every lemma we close was either proved by Booij in his
   198	thesis, sketched in the HoTT Book, or stated in Volume II of this
   199	programme.  The contribution is the \emph{packaging}: a
   200	type-checking Cubical Agda module, a clean PR to the agda/cubical
   201	library, and a precise audit of which lemmas Booij--M\"ortberg left
   202	incomplete.  We are explicit about this because the Volume IV
   203	verdict matrix distinguishes \emph{novel HoTT-native theorems}
   204	(target: 12--16 valid) from \emph{infrastructure} (no valid count
   205	contribution): this paper is the latter.  Its impact is that, by
   206	removing the infrastructure blocker, it enables OQ1's
   207	contractibility result and OQ2's analytic continuation library to
   208	move from \emph{incomplete} to \emph{valid}.
   209	
   210	\subsection{Outline}
   211	\Cref{sec:framework} gives the mathematical framework: the higher
   212	inductive--inductive type $\Rc$, the closeness relation
   213	$\close{\varepsilon}$, and the universal Cauchy completion
   214	property.  \Cref{sec:gaps} catalogues the nine
   215	Booij--M\"ortberg gaps.  \Cref{sec:proofs} closes the seven
   216	gaps that admit purely constructive proofs.
   217	\Cref{sec:hard-gaps} treats the two harder gaps and isolates the
   218	hypotheses under which they hold.  \Cref{sec:upstream} describes
   219	the pull-request engineering.  \Cref{sec:downstream} explains how
   220	OQ1, OQ2, and (in Volume V) OQ5 inherit the completed module.
   221	\Cref{sec:formal-systems} summarises the accompanying Cubical
   222	Agda, Lean, and Haskell artefacts.
   223	\Cref{sec:discussion,sec:conclusion} discuss limitations and
   224	future work.
   225	
   226	\section{Mathematical framework}\label{sec:framework}
   227	
   228	\subsection{The HoTT Book HIIT}
   229	The Cauchy reals are presented in HoTT Book \S 11.3 as a
   230	\emph{higher inductive--inductive type} ($\mathrm{HIIT}$): the
   231	type $\Rc : \Type$ is mutually defined with a family of
   232	\emph{closeness relations}
   233	$\close{\varepsilon} : \Rc \to \Rc \to \Type$ indexed by
   234	$\varepsilon : \Qpos$, where $\Qpos$ denotes the strictly positive
   235	rationals.  The constructors are:
   236	
   237	\begin{definition}[The Cauchy-real HIIT]\label{def:rc-hiit}
   238	$\Rc$ is the higher inductive--inductive type with point
   239	constructors
   240	\begin{align*}
   241	  \rat &: \Q \to \Rc, \\
   242	  \lim &: \Pi_{x : \Qpos \to \Rc}\,
   243	            \mathsf{IsCauchy}(x) \to \Rc,
   244	\end{align*}
   245	a path constructor
   246	\[
   247	  \eq : \Pi_{u, v : \Rc}\,
   248	        \big(\Pi_{\varepsilon : \Qpos}\, u \close{\varepsilon} v\big)
   249	        \to u = v,
   250	\]
   251	and a 2-truncation constructor
   252	\[
   253	  \mathsf{trunc}_{\Rc} :
   254	    \Pi_{u, v : \Rc}\,
   255	    \Pi_{p, q : u = v}\,
   256	    p = q,
   257	\]
   258	mutually with the closeness relations
   259	$\close{\varepsilon} : \Rc \to \Rc \to \mathsf{Prop}$ defined by
   260	clauses

exec
/usr/local/bin/zsh -lc 'git status --short' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
?? .gitignore
?? .knowledge-base.md
?? .research-env
?? agda/
?? lean/
?? papers/
?? reviews/
?? src/

exec
/usr/local/bin/zsh -lc "pwd && rg --files -g 'infra-cauchy-reals.tex' -g '*.tex' -g 'latexmkrc' -g 'Makefile' -g '*.sty' -g '*.cls'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
papers/latex/oq1-cubical-zeta.tex
papers/latex/oq5-langlands-topos.tex
papers/latex/infra-cauchy-reals.tex
papers/latex/infra-mathlib-cache.tex
papers/latex/infra-comparison-lemmas.tex
papers/latex/oq3-directed-univalence.tex

codex
The project appears to be untracked, so I’m treating this as read-only review and not relying on git history. I have the first section; now I’m reading the remaining source and looking for project build conventions.
exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/infra-cauchy-reals.tex | sed -n '261,620p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   261	\begin{align*}
   262	  \rat(p) \close{\varepsilon} \rat(q)
   263	    &\;\Longleftrightarrow\; |p - q|_{\Q} < \varepsilon, \\
   264	  \rat(q) \close{\varepsilon} \lim(y, c)
   265	    &\;\Longleftrightarrow\;
   266	       \exists \delta : \Qpos.\,
   267	       \rat(q) \close{\varepsilon - \delta} y(\delta), \\
   268	  \lim(x, c) \close{\varepsilon} \rat(q)
   269	    &\;\Longleftrightarrow\;
   270	       \exists \delta : \Qpos.\,
   271	       x(\delta) \close{\varepsilon - \delta} \rat(q), \\
   272	  \lim(x, c_x) \close{\varepsilon} \lim(y, c_y)
   273	    &\;\Longleftrightarrow\;
   274	       \exists \delta_1, \delta_2 : \Qpos.\,
   275	       x(\delta_1) \close{\varepsilon - \delta_1 - \delta_2} y(\delta_2),
   276	\end{align*}
   277	where $\mathsf{IsCauchy}(x) :=
   278	\Pi_{\delta, \varepsilon : \Qpos}\,
   279	x(\delta) \close{\delta + \varepsilon} x(\varepsilon)$.
   280	\end{definition}
   281	
   282	\begin{remark}[The HIIT presentation is essential]
   283	A naive ``set-quotient of Cauchy sequences'' presentation does not
   284	yield a Cauchy-complete type without function extensionality and
   285	choice, neither of which is available in the constructive setting
   286	we want.  The HIIT presentation builds the closure into the type:
   287	$\eq$ is the propositionally-truncated path constructor that
   288	identifies eventually-equal points.  This is the Booij--M\"ortberg
   289	contribution that the present paper is completing.
   290	\end{remark}
   291	
   292	\subsection{The closeness algebra}
   293	The intended algebra of closeness mirrors the metric inequalities
   294	of $|\cdot|_{\Q}$:
   295	\begin{itemize}
   296	\item (Symmetry) $u \close{\varepsilon} v \to v \close{\varepsilon} u$.
   297	\item (Triangle inequality) $u \close{\varepsilon} v \to v \close{\delta} w \to u \close{\varepsilon + \delta} w$.
   298	\item (Monotonicity) $\varepsilon \le \delta \to u \close{\varepsilon} v \to u \close{\delta} v$ (assuming $\varepsilon, \delta : \Qpos$).
   299	\item (Round) $u \close{\varepsilon} v \;\Longleftrightarrow\; \exists \delta : \Qpos.\, \delta < \varepsilon \;\wedge\; u \close{\delta} v$.
   300	\end{itemize}
   301	Each of these is provable by HIIT induction on the closeness
   302	relation; their proofs in the Booij--M\"ortberg draft were
   303	incomplete (\textsc{Gap-1}--\textsc{Gap-3}, see \Cref{sec:gaps}).
   304	
   305	\subsection{The set truncation}
   306	The $\mathsf{trunc}_{\Rc}$ constructor makes $\Rc$ into a 0-type
   307	(an h-set in the HoTT-book sense): paths between points of $\Rc$
   308	are propositionally unique.  Equivalently, every two parallel
   309	paths in $\Rc$ are equal.  This is what one expects of a
   310	``set of real numbers'': intensional path equality lifts to
   311	propositional equality.
   312	
   313	\begin{lemma}\label{lem:rc-isset}
   314	$\Rc$ is an h-set.
   315	\end{lemma}
   316	\begin{proof}
   317	Immediate from the $\mathsf{trunc}_{\Rc}$ constructor.
   318	\end{proof}
   319	
   320	\subsection{The Archimedean ordered-field structure}
   321	The intended structure of arithmetic and order on $\Rc$ is
   322	inherited from $\Q$:
   323	\begin{itemize}
   324	\item Addition and negation extend definitionally:
   325	$\rat(p) + \rat(q) := \rat(p + q)$, etc., with the limit cases
   326	allocating the precision budget by halving.
   327	\item Multiplication requires a more delicate budget allocation
   328	that uses operand bounds (the \emph{coarse approximation} step in
   329	the prototype, \S\ref{sec:prototype}); this is \textsc{Gap-5}.
   330	\item Order $u < v$ is defined as $\exists q : \Q.\, \exists \varepsilon : \Qpos.\,
   331	\rat(q) \close{\varepsilon} u \;\wedge\; \rat(q + \varepsilon) < v$.
   332	\item Apartness $u \mathrel{\#} v$ is defined as
   333	$u < v \;\vee\; v < u$.  Multiplicative inverse is total on
   334	$\{u : \Rc \mid 0 \mathrel{\#} u\}$ (\textsc{Gap-4}).
   335	\item The Archimedean axiom is the existence, for every $u : \Rc$,
   336	of an $n : \N$ with $u < \rat(n)$.
   337	\end{itemize}
   338	
   339	\subsection{The universal property}
   340	The universal property of $\Rc$ is the statement that any
   341	Cauchy-complete Archimedean ordered $\Q$-field receives a unique
   342	$\Q$-field morphism from $\Rc$.
   343	
   344	\begin{definition}[Cauchy completeness]\label{def:cauchy-complete}
   345	A type $F$ equipped with a closeness family
   346	$\close{\varepsilon}^F$ is \emph{Cauchy-complete} if every Cauchy
   347	function $x : \Qpos \to F$ has a limit $\ell : F$ with
   348	$\ell \close{\varepsilon}^F x(\varepsilon)$ for all $\varepsilon$,
   349	and the limit is propositionally unique.
   350	\end{definition}
   351	
   352	\begin{theorem}[Universal property of $\Rc$]\label{thm:univ-prop}
   353	For every Cauchy-complete Archimedean ordered $\Q$-field $F$,
   354	there is a unique $\Q$-field morphism $\hat{(\cdot)} : \Rc \to F$.
   355	\end{theorem}
   356	
   357	This is \textsc{Gap-8} in the Booij--M\"ortberg gap list; see
   358	\Cref{sec:hard-gaps} for the discussion of the precise hypothesis
   359	under which the proof goes through, and how that hypothesis
   360	relates to Booij's Theorem~9.4.6.
   361	
   362	\section{The nine gaps}\label{sec:gaps}
   363	
   364	This section enumerates the nine concrete lemmas that the
   365	Booij--M\"ortberg draft of \texttt{Cubical.HITs.CauchyReals} left
   366	incomplete (as \texttt{postulate}, \texttt{?}, or unfinished
   367	\texttt{rec}-clauses).  Our reconstruction draws on Booij's thesis
   368	Chapters~5--6, the corresponding section of the HoTT Book, and
   369	Volume II Part II (\texttt{cubical-hiit-cauchy.tex}) of the
   370	present programme.  Each gap is named (\textsc{Gap-N}), stated in
   371	plain English, and given an Agda-style type signature
   372	(rendered in mathematical notation here for compactness).
   373	
   374	\begin{description}
   375	\item[\textsc{Gap-1} (Closeness symmetry)]
   376	\hfill\\
   377	Statement.  $\Pi_{\varepsilon}\, \Pi_{u,v}\,
   378	u \close{\varepsilon} v \to v \close{\varepsilon} u$.
   379	\\ Status in draft.  Proved for $\rat\rat$ and $\rat\lim$ cases;
   380	the $\lim\lim$ case had a hole.
   381	
   382	\item[\textsc{Gap-2} (Triangle inequality)]
   383	\hfill\\
   384	Statement.  $\Pi_{\varepsilon, \delta}\, \Pi_{u, v, w}\,
   385	u \close{\varepsilon} v \to v \close{\delta} w \to u \close{\varepsilon + \delta} w$.
   386	\\ Status in draft.  Stated; proof had a hole in the
   387	$\lim\lim\lim$ case requiring a triple budget split.
   388	
   389	\item[\textsc{Gap-3} (Monotonicity / round closeness)]
   390	\hfill\\
   391	Statement.  Two facts: (a) $\varepsilon \le \delta \to u \close{\varepsilon} v \to u \close{\delta} v$;
   392	(b) $u \close{\varepsilon} v \;\Longleftrightarrow\; \exists \delta < \varepsilon.\, u \close{\delta} v$.
   393	\\ Status in draft.  (a) was proved.  (b) was claimed but not
   394	proved; this is the so-called \emph{round-closeness lemma} of
   395	HoTT Book \S 11.3.
   396	
   397	\item[\textsc{Gap-4} (Multiplicative inverse on the apart-from-zero locus)]
   398	\hfill\\
   399	Statement.  For every $u : \Rc$ with $0 \mathrel{\#} u$, there
   400	exists a unique $u^{-1} : \Rc$ with $u \cdot u^{-1} = \rat(1)$.
   401	\\ Status in draft.  Sketched but flagged as
   402	\texttt{TODO}; the construction requires bounding $u$ away from
   403	zero in a $\Qpos$-uniform way.  This is the
   404	hardest of the nine.
   405	
   406	\item[\textsc{Gap-5} (Lipschitz multiplication preserves Cauchy)]
   407	\hfill\\
   408	Statement.  If $x, y : \Qpos \to \Rc$ are Cauchy, then so is
   409	$z(\varepsilon) := x(\delta_1) \cdot y(\delta_2)$ for an
   410	appropriately allocated budget $\delta_1, \delta_2$.
   411	\\ Status in draft.  The arithmetic was sketched; the budget
   412	allocation was left to the reader.
   413	
   414	\item[\textsc{Gap-6} (Set-truncation eliminator)]
   415	\hfill\\
   416	Statement.  Function from $\Rc$ to any h-set $A$ may be defined
   417	by recursion on the constructors $\rat, \lim$ alone, provided
   418	the candidate function respects the closeness relation in the
   419	sense that $u \close{\varepsilon} v \to f(u) =_A f(v)$ for all
   420	$\varepsilon$.
   421	\\ Status in draft.  The eliminator was stated; the
   422	``$\eq$-coherence'' obligation was unclosed.
   423	
   424	\item[\textsc{Gap-7} (Order is propositional)]
   425	\hfill\\
   426	Statement.  $\Pi_{u, v}\, \mathsf{isProp}(u < v)$.
   427	\\ Status in draft.  Proved for the case $\rat < \rat$;
   428	the limit cases relied on a use of propositional resizing
   429	that the cubical library does not enable by default.
   430	
   431	\item[\textsc{Gap-8} (Universal Cauchy completion)]
   432	\hfill\\
   433	Statement.  \Cref{thm:univ-prop}.
   434	\\ Status in draft.  The map was constructed for $\rat$
   435	inputs; the $\lim$ case and the uniqueness clause were
   436	incomplete.
   437	
   438	\item[\textsc{Gap-9} (Compatibility with set quotient of Cauchy sequences)]
   439	\hfill\\
   440	Statement.  $\Rc$ is equivalent (as h-sets) to the set quotient
   441	of the type of Cauchy sequences in $\Q$ by the eventually-equal
   442	equivalence relation.
   443	\\ Status in draft.  Stated; proof was a placeholder.
   444	\end{description}
   445	
   446	The first three gaps are pure HIIT bookkeeping; the next two
   447	are arithmetic budget management; \textsc{Gap-6} and
   448	\textsc{Gap-7} are h-level hygiene; \textsc{Gap-8} is the
   449	universal property; and \textsc{Gap-9} is the consistency check
   450	with the alternative presentation.  In the next section we close
   451	seven of these (everything except \textsc{Gap-4} and
   452	\textsc{Gap-8}) by direct constructive arguments.
   453	
   454	\section{Closing the seven easy gaps}\label{sec:proofs}
   455	
   456	\subsection{\textsc{Gap-1}: closeness symmetry}
   457	
   458	\begin{proposition}\label{prop:gap1}
   459	For every $\varepsilon : \Qpos$ and $u, v : \Rc$,
   460	$u \close{\varepsilon} v \to v \close{\varepsilon} u$.
   461	\end{proposition}
   462	
   463	\begin{proof}
   464	By mutual induction on the closeness relation, which is itself
   465	defined by recursion on the constructors of $\Rc$.
   466	
   467	\emph{Case $\rat(p) \close{\varepsilon} \rat(q)$.}  By
   468	unfolding, the hypothesis is $|p - q|_{\Q} < \varepsilon$.  By
   469	symmetry of $|\cdot - \cdot|$ on $\Q$, $|q - p|_{\Q} < \varepsilon$,
   470	which is the unfolding of $\rat(q) \close{\varepsilon} \rat(p)$.
   471	
   472	\emph{Case $\rat(q) \close{\varepsilon} \lim(y, c)$.}  By
   473	unfolding, $\exists \delta.\, \rat(q) \close{\varepsilon - \delta} y(\delta)$.
   474	By the inductive hypothesis on $\rat(q)$ versus $y(\delta)$
   475	(at the smaller real $y(\delta)$, which has been constructed
   476	strictly before $\lim(y, c)$ in the HIIT well-founded order
   477	because the constructor closure is generated by approximation),
   478	$y(\delta) \close{\varepsilon - \delta} \rat(q)$, and that is
   479	exactly the unfolding of $\lim(y, c) \close{\varepsilon} \rat(q)$.
   480	
   481	\emph{Case $\lim(x, c_x) \close{\varepsilon} \lim(y, c_y)$.}  By
   482	unfolding, $\exists \delta_1, \delta_2.\, x(\delta_1) \close{\varepsilon - \delta_1 - \delta_2} y(\delta_2)$.
   483	By the inductive hypothesis (both arguments are strictly
   484	smaller in the HIIT well-founded order),
   485	$y(\delta_2) \close{\varepsilon - \delta_1 - \delta_2} x(\delta_1)$,
   486	which after swapping the existential witnesses is the unfolding
   487	of $\lim(y, c_y) \close{\varepsilon} \lim(x, c_x)$.
   488	\end{proof}
   489	
   490	\subsection{\textsc{Gap-2}: triangle inequality}
   491	
   492	\begin{proposition}\label{prop:gap2}
   493	For every $\varepsilon, \delta : \Qpos$ and $u, v, w : \Rc$,
   494	$u \close{\varepsilon} v \to v \close{\delta} w \to u \close{\varepsilon + \delta} w$.
   495	\end{proposition}
   496	
   497	\begin{proof}
   498	By double induction on $u \close{\varepsilon} v$ and
   499	$v \close{\delta} w$, which gives eight cases indexed by the
   500	triple $(\rat/\lim, \rat/\lim, \rat/\lim)$ of constructors of
   501	$u, v, w$ (with $2^3 = 8$ branches).  Equivalently, this is a
   502	$4 \times 4$ matrix of clauses-of-the-closeness-relation, of
   503	which only the eight constructor-compatible diagonals are
   504	non-vacuous.  We treat the most delicate case, $\lim\lim\lim$,
   505	in detail; the other seven follow analogous patterns and are
   506	simpler.
   507	
   508	\emph{Case $\lim(x, c_x) \close{\varepsilon} \lim(y, c_y)$ and
   509	$\lim(y, c_y) \close{\delta} \lim(z, c_z)$.}  Unfolding gives
   510	\begin{align*}
   511	  &\exists \alpha_1, \alpha_2 : \Qpos.\, x(\alpha_1) \close{\varepsilon - \alpha_1 - \alpha_2} y(\alpha_2), \\
   512	  &\exists \beta_1,  \beta_2 : \Qpos.\,  y(\beta_1)  \close{\delta - \beta_1 - \beta_2}  z(\beta_2).
   513	\end{align*}
   514	We need a $\gamma_1, \gamma_2 : \Qpos$ and a witness
   515	$x(\gamma_1) \close{(\varepsilon + \delta) - \gamma_1 - \gamma_2} z(\gamma_2)$.
   516	
   517	Set $\gamma_1 := \alpha_1$ and $\gamma_2 := \beta_2$.  Use the
   518	Cauchy property of $y$ at $(\alpha_2, \beta_1)$ to get
   519	$y(\alpha_2) \close{\alpha_2 + \beta_1} y(\beta_1)$ (this is
   520	$c_y$).  Triangle the three closeness witnesses:
   521	\[
   522	  x(\alpha_1) \close{\varepsilon - \alpha_1 - \alpha_2} y(\alpha_2)
   523	  \close{\alpha_2 + \beta_1} y(\beta_1)
   524	  \close{\delta - \beta_1 - \beta_2} z(\beta_2),
   525	\]
   526	yielding (by the inductive hypothesis applied twice) a closeness
   527	witness at scale
   528	$(\varepsilon - \alpha_1 - \alpha_2) + (\alpha_2 + \beta_1) + (\delta - \beta_1 - \beta_2)
   529	= \varepsilon + \delta - \alpha_1 - \beta_2 = (\varepsilon + \delta) - \gamma_1 - \gamma_2$,
   530	which is the goal.
   531	\end{proof}
   532	
   533	\begin{remark}[Well-foundedness of the HIIT induction]
   534	The double induction in the proof of \Cref{prop:gap2} is
   535	well-founded because the HIIT closeness relation is generated by
   536	constructor-strictly-smaller arguments in each clause.  Cubical
   537	Agda's termination checker accepts this pattern when the
   538	induction is written using \texttt{recCauchy}-style
   539	combinators, as in the agda/cubical \texttt{HITs.SetQuotients}
   540	module.  We implement this convention in our submitted module.
   541	\end{remark}
   542	
   543	\subsection{\textsc{Gap-3}: monotonicity and round closeness}
   544	
   545	\begin{proposition}\label{prop:gap3a}
   546	$\varepsilon \le \delta \to u \close{\varepsilon} v \to u \close{\delta} v$.
   547	\end{proposition}
   548	\begin{proof}
   549	The hypothesis $\varepsilon \le \delta$ implies
   550	$\delta = \varepsilon + (\delta - \varepsilon)$ with
   551	$\delta - \varepsilon \ge 0$.  If $\delta = \varepsilon$ the
   552	result is immediate; otherwise $\delta - \varepsilon > 0$ and
   553	we apply \Cref{prop:gap2} (triangle) at $u, v, v$ with
   554	$v \close{\delta - \varepsilon} v$ (reflexivity of closeness on
   555	the diagonal, immediate from $|q - q|_{\Q} = 0 < \delta - \varepsilon$
   556	on the $\rat$ case and propagating along $\eq$-paths).
   557	\end{proof}
   558	
   559	\begin{proposition}[Round closeness]\label{prop:gap3b}
   560	$u \close{\varepsilon} v \;\Longleftrightarrow\; \exists \delta : \Qpos.\, \delta < \varepsilon \;\wedge\; u \close{\delta} v$.
   561	\end{proposition}
   562	\begin{proof}
   563	$(\Leftarrow)$ is \Cref{prop:gap3a}.
   564	
   565	$(\Rightarrow)$.  Suppose $u \close{\varepsilon} v$.  We must
   566	exhibit $\delta < \varepsilon$ with $u \close{\delta} v$.
   567	Proceed by induction on the closeness relation.
   568	
   569	\emph{Case $\rat(p) \close{\varepsilon} \rat(q)$.}  The hypothesis
   570	is $|p - q|_{\Q} < \varepsilon$.  Set
   571	$\delta := \tfrac{|p - q|_{\Q} + \varepsilon}{2}$ (or any rational
   572	strictly between $|p - q|_{\Q}$ and $\varepsilon$, available
   573	because $\Q$ is dense in itself).  Then $|p - q|_{\Q} < \delta < \varepsilon$,
   574	hence $\rat(p) \close{\delta} \rat(q)$.
   575	
   576	\emph{Case $\rat(q) \close{\varepsilon} \lim(y, c)$.}  The
   577	hypothesis is $\exists \alpha.\, \rat(q) \close{\varepsilon - \alpha} y(\alpha)$.
   578	By the inductive hypothesis, there is $\delta' < \varepsilon - \alpha$
   579	with $\rat(q) \close{\delta'} y(\alpha)$.  Set
   580	$\delta := \delta' + \alpha < \varepsilon$.  Then by definition,
   581	$\rat(q) \close{\delta} \lim(y, c)$.
   582	
   583	The other cases are analogous.
   584	\end{proof}
   585	
   586	\subsection{\textsc{Gap-5}: Lipschitz multiplication preserves Cauchy}
   587	
   588	\begin{proposition}\label{prop:gap5}
   589	If $x, y : \Qpos \to \Rc$ are Cauchy, then $\mathsf{mul}(x, y) :
   590	\Qpos \to \Rc$ defined by
   591	\[
   592	  \mathsf{mul}(x, y)(\varepsilon) := x(\delta_1(\varepsilon)) \cdot y(\delta_2(\varepsilon))
   593	\]
   594	is Cauchy, where $\delta_1, \delta_2$ are obtained by the
   595	budget-allocation scheme of \Cref{eq:bound-allocation} below.
   596	\end{proposition}
   597	
   598	\begin{proof}
   599	Let $B_x, B_y : \Q$ be \emph{rational} magnitude bounds on
   600	$x, y$, constructively available because $\Rc$ is Archimedean
   601	(and Cauchy approximant sequences are bounded by their
   602	zeroth approximant plus the modulus at any fixed precision).
   603	We use rational bounds to avoid circularity: the budget
   604	allocation appears \emph{before} the multiplicative structure
   605	on $\Rc$ is closed, so we work entirely in $\Q$.  Allocate
   606	\begin{equation}\label{eq:bound-allocation}
   607	  \delta_1(\varepsilon) := \frac{\varepsilon}{3 (B_y + 1)},
   608	  \qquad
   609	  \delta_2(\varepsilon) := \frac{\varepsilon}{3 (B_x + 1)}.
   610	\end{equation}
   611	We must show that for any $\eta_1, \eta_2 : \Qpos$,
   612	$\mathsf{mul}(x, y)(\eta_1) \close{\eta_1 + \eta_2} \mathsf{mul}(x, y)(\eta_2)$.
   613	
   614	By the algebraic identity $ab - cd = (a - c)b + c(b - d)$,
   615	\begin{align*}
   616	  &x(\delta_1(\eta_1)) \cdot y(\delta_2(\eta_1)) - x(\delta_1(\eta_2)) \cdot y(\delta_2(\eta_2)) \\
   617	  &= (x(\delta_1(\eta_1)) - x(\delta_1(\eta_2))) \cdot y(\delta_2(\eta_1))
   618	   + x(\delta_1(\eta_2)) \cdot (y(\delta_2(\eta_1)) - y(\delta_2(\eta_2))).
   619	\end{align*}
   620	The Cauchy property on $x$ at $(\delta_1(\eta_1), \delta_1(\eta_2))$ and on $y$

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/infra-cauchy-reals.tex | sed -n '621,1040p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   621	at $(\delta_2(\eta_1), \delta_2(\eta_2))$, combined with the magnitude
   622	bounds, gives a closeness witness at scale
   623	$(\delta_1(\eta_1) + \delta_1(\eta_2)) \cdot B_y + B_x \cdot (\delta_2(\eta_1) + \delta_2(\eta_2))$,
   624	which by \eqref{eq:bound-allocation} is at most
   625	$\tfrac{2\eta_1 + 2\eta_2}{3} \cdot \tfrac{B_y}{B_y + 1} + \tfrac{2\eta_1 + 2\eta_2}{3} \cdot \tfrac{B_x}{B_x + 1}
   626	\le \eta_1 + \eta_2$.
   627	\end{proof}
   628	
   629	\subsection{\textsc{Gap-6}: set-truncation eliminator}
   630	
   631	\begin{proposition}[Recursion principle]\label{prop:gap6}
   632	For every h-set $A$ and every triple $(f_{\rat}, f_{\lim}, f_{\eq})$ of clauses
   633	\begin{align*}
   634	  f_{\rat} &: \Q \to A, \\
   635	  f_{\lim} &: (g : \Qpos \to A) \to (\mathsf{IsCauchy}_{A}(g)) \to A, \\
   636	  f_{\eq} &: \Pi_{u, v}\, (\Pi_{\varepsilon} u \close{\varepsilon} v) \to f(u) =_A f(v),
   637	\end{align*}
   638	there is a unique $f : \Rc \to A$ with $f(\rat(p)) = f_{\rat}(p)$ and
   639	$f(\lim(x, c)) = f_{\lim}(\hat{x}, \hat{c})$, where
   640	$\hat{x}(\varepsilon) := f(x(\varepsilon))$.
   641	\end{proposition}
   642	
   643	\begin{proof}
   644	Standard HIIT recursion using the universal property of HIITs in
   645	cubical type theory: the constructors of $\Rc$ are
   646	$\rat, \lim, \eq, \mathsf{trunc}_{\Rc}$, and the recursion
   647	principle is the statement that any consistent assignment of
   648	images extends to a function.  The h-set hypothesis on $A$
   649	discharges the $\mathsf{trunc}_{\Rc}$ constructor obligation; the
   650	$f_{\eq}$ clause discharges $\eq$.  Uniqueness is by the same
   651	recursion principle applied to the type of pairs $(f, \alpha)$
   652	where $\alpha$ records the equations.
   653	\end{proof}
   654	
   655	\subsection{\textsc{Gap-7}: order is propositional}
   656	
   657	\begin{proposition}\label{prop:gap7}
   658	For all $u, v : \Rc$, $\mathsf{isProp}(u < v)$.
   659	\end{proposition}
   660	
   661	\begin{proof}
   662	Recall $u < v$ unfolds to
   663	$\exists q : \Q.\, \exists \varepsilon : \Qpos.\,
   664	\rat(q) \close{\varepsilon} u \;\wedge\; \rat(q + \varepsilon) < v$.
   665	
   666	We must show that any two witnesses are equal.  Both witnesses
   667	inhabit a $\Sigma$-type whose underlying proposition is
   668	$\Q \times \Qpos \times \mathsf{Prop} \times \mathsf{Prop}$.  The
   669	last two components are propositions by $\Q$-decidability of
   670	strict inequality and by the propositionality of closeness
   671	(which is itself proved by induction on the relation, with each
   672	constructor case being a proposition by definition).
   673	
   674	Hence the entire $\Sigma$ is propositionally truncated to a
   675	proposition; explicit existentials are then witnesses up to
   676	$\|\cdot\|_{-1}$.  Booij's resizing argument is unnecessary:
   677	the cubical library's $\mathsf{isProp\Sigma}$ for
   678	$\mathsf{isProp}$-valued $\Sigma$-types suffices.
   679	\end{proof}
   680	
   681	\subsection{\textsc{Gap-9}: equivalence with set-quotient presentation}
   682	
   683	\begin{proposition}\label{prop:gap9}
   684	$\Rc$ is equivalent (as h-sets) to the set quotient
   685	$\mathsf{CauchySeq}(\Q) / \sim$, where
   686	$\mathsf{CauchySeq}(\Q) := \Sigma_{x : \Qpos \to \Q}\, \mathsf{IsCauchy}_{\Q}(x)$
   687	and $\sim$ is the eventually-equal equivalence relation.
   688	\end{proposition}
   689	
   690	\begin{proof}[Proof sketch]
   691	Define $\Phi : \mathsf{CauchySeq}(\Q) / \sim \to \Rc$ by
   692	$\Phi([(x, c)]) := \lim(\rat \circ x, c')$ where $c'$ is the
   693	inherited Cauchy property.  Define
   694	$\Psi : \Rc \to \mathsf{CauchySeq}(\Q) / \sim$ by
   695	recursion on $\Rc$:
   696	\begin{itemize}
   697	  \item $\Psi(\rat(p)) := [(\lambda \varepsilon. p, \mathrm{const})]$;
   698	  \item $\Psi(\lim(x, c)) := [(x_q, c_q)]$, where
   699	    $x_q(\varepsilon) := \mathsf{approxAt}(\varepsilon, x(\varepsilon))$
   700	    is the rational approximant.
   701	\end{itemize}
   702	$\Phi \circ \Psi = \mathrm{id}_{\Rc}$ by induction; $\Psi \circ \Phi = \mathrm{id}$
   703	on the quotient by the $\sim$-quotient property.  Both
   704	directions are h-set maps because $\Rc$ is an h-set
   705	(\Cref{lem:rc-isset}).
   706	\end{proof}
   707	
   708	\section{The two harder gaps}\label{sec:hard-gaps}
   709	
   710	\subsection{\textsc{Gap-4}: multiplicative inverse}
   711	
   712	\begin{theorem}[Multiplicative inverse, conditional]\label{thm:gap4}
   713	Assume one of the following: \emph{(i)} every $u : \Rc$ with
   714	$0 \mathrel{\#} u$ is in particular bounded away from $0$ in a
   715	$\Qpos$-uniform way (which holds whenever apartness is given as a
   716	positive lower bound, not merely as ``not equal'').  \emph{(ii)}
   717	Markov's principle for the type $\Rc$.
   718	
   719	Then for every $u : \Rc$ with $0 \mathrel{\#} u$, there is a
   720	unique $u^{-1} : \Rc$ with $u \cdot u^{-1} = \rat(1)$.
   721	\end{theorem}
   722	
   723	\begin{proof}[Proof under (i)]
   724	Suppose $0 \mathrel{\#} u$ comes with a $\Qpos$-uniform lower
   725	bound: $\exists q : \Qpos.\, q < |u|$ in the strong sense
   726	$\rat(q) \close{q/2} u$ implies $|u|_{\Q} \ge q/2$ on the
   727	rational approximant.  Define
   728	$u^{-1}(\varepsilon) := \rat(1 / \mathsf{approxAt}(\varepsilon \cdot q^2 / 4, u))$.
   729	Then standard inverse-Lipschitz arguments (analogous to
   730	$\mathsf{mulR}$) show $u^{-1}$ is Cauchy, with the bound $q$
   731	controlling the Lipschitz constant of $1/x$ on the relevant
   732	interval.
   733	
   734	Uniqueness is by the cancellation property of the field axioms
   735	applied at $\rat(q) \cdot u^{-1} = \rat(q / |u|_q)$ for any
   736	rational approximant $q$ of $u$.
   737	\end{proof}
   738	
   739	\begin{proof}[Proof under (ii) (sketch)]
   740	Markov's principle for $\Rc$ allows the inversion of double
   741	negations on closeness: $\neg \neg (q < |u|) \to q < |u|$.  This
   742	suffices to extract the lower bound from a bare apartness
   743	witness.
   744	\end{proof}
   745	
   746	\begin{remark}[Cubical Agda's stance]
   747	The cubical Agda library does not assume Markov's principle.
   748	Booij's thesis (Theorem~6.5.4) gives the apartness-positive
   749	construction with the $\Qpos$-uniform lower bound built into the
   750	definition of apartness; this is what we use.  The agda/cubical
   751	PR will use this stronger apartness, matching the existing
   752	\texttt{Cubical.Algebra.Field.OrderedField} interface.
   753	\end{remark}
   754	
   755	\subsection{\textsc{Gap-8}: universal property}
   756	
   757	\begin{theorem}[Universal Cauchy completion, conditional]\label{thm:gap8}
   758	Let $F$ be a Cauchy-complete Archimedean ordered $\Q$-field
   759	(\Cref{def:cauchy-complete}).  Assume the closeness relation on
   760	$F$ is propositional.  Then there is a unique $\Q$-field
   761	homomorphism $\hat{\iota} : \Rc \to F$ extending the canonical
   762	embedding $\Q \to F$.
   763	\end{theorem}
   764	
   765	\begin{proof}
   766	Define $\hat{\iota}$ by recursion on $\Rc$ (\Cref{prop:gap6}):
   767	\begin{align*}
   768	  \hat{\iota}(\rat(p)) &:= \iota(p) \in F, \\
   769	  \hat{\iota}(\lim(x, c)) &:= \mathsf{lim}_F(\hat{\iota} \circ x, \hat{c}),
   770	\end{align*}
   771	where $\mathsf{lim}_F$ is the limit operation on $F$ guaranteed
   772	by Cauchy completeness, and $\hat{c}$ is the lifted Cauchy
   773	property (immediate from $\hat{\iota}$ preserving closeness,
   774	which is the $f_{\eq}$ clause in the recursion).
   775	
   776	The $f_{\eq}$ clause is the statement that
   777	$(\Pi_\varepsilon u \close{\varepsilon} v) \to \hat{\iota}(u) =_F \hat{\iota}(v)$;
   778	this follows from Cauchy completeness uniqueness of limits in
   779	$F$ once we observe that $u \close{\varepsilon} v$ implies
   780	$\hat{\iota}(u) \close{\varepsilon}^F \hat{\iota}(v)$, by
   781	straightforward induction.
   782	
   783	Uniqueness of $\hat{\iota}$ is by the $\Sigma$-recursion argument
   784	in \Cref{prop:gap6}: any other extension agrees with
   785	$\hat{\iota}$ on $\rat$ inputs (by being a $\Q$-field
   786	homomorphism extending $\iota$) and agrees on $\lim$ inputs by
   787	the uniqueness of limits in $F$.
   788	\end{proof}
   789	
   790	\begin{remark}[Where Booij's draft stops]
   791	Booij's thesis Theorem~9.4.6 gives essentially this proof; the
   792	agda/cubical draft module had the constructor-by-constructor
   793	recursion clauses but had not yet closed the
   794	``preserves-closeness'' obligation in the recursion (which
   795	discharges $f_{\eq}$).  We use \Cref{prop:gap2} (triangle) and
   796	\Cref{prop:gap3a} (monotonicity) to close this in our submitted
   797	module.
   798	\end{remark}
   799	
   800	\section{Upstreaming to agda/cubical}\label{sec:upstream}
   801	
   802	\subsection{Module layout}
   803	We propose three new modules in the \texttt{Cubical.HITs}
   804	namespace:
   805	\begin{description}
   806	\item[\texttt{Cubical.HITs.CauchyReals.Base}]
   807	  The HIIT, closeness, $\mathsf{trunc}_{\Rc}$.
   808	\item[\texttt{Cubical.HITs.CauchyReals.Properties}]
   809	  Closeness algebra (\textsc{Gap-1}--\textsc{Gap-3}),
   810	  recursion (\textsc{Gap-6}), order propositionality
   811	  (\textsc{Gap-7}), set-quotient equivalence (\textsc{Gap-9}).
   812	\item[\texttt{Cubical.HITs.CauchyReals.Arithmetic}]
   813	  Arithmetic (\textsc{Gap-5}), inverse (\textsc{Gap-4}),
   814	  universal property (\textsc{Gap-8}).  We use the suffix
   815	  \texttt{.Arithmetic} rather than \texttt{.Field} to align with
   816	  the existing convention in
   817	  \texttt{Cubical.HITs.SetQuotients} family modules, where
   818	  arithmetic-style content lives under
   819	  \texttt{.Arithmetic} or remains in \texttt{.Properties}.  An
   820	  alias \texttt{Cubical.HITs.CauchyReals.Field} is provided as a
   821	  re-export for downstream importers that prefer the
   822	  field-theoretic terminology.
   823	\end{description}
   824	This mirrors the existing \texttt{Cubical.HITs.SetQuotients}
   825	family.  Cross-module imports are minimal; the \texttt{Field}
   826	module depends on \texttt{Properties}, which depends only on
   827	\texttt{Base}.
   828	
   829	\subsection{Compatibility constraints}
   830	The cubical library v0.7 release line uses Agda 2.6.4.  Our
   831	module uses only \texttt{--safe --cubical}, no
   832	\texttt{postulate}, no \texttt{rewrite}, and no
   833	\texttt{TERMINATING} pragmas.  HIIT recursion is via the
   834	standard \texttt{recCauchy}/\texttt{elimCauchy} convention.
   835	
   836	The \texttt{--safe} flag is important because OQ1's Cubical
   837	Agda formalisation will set \texttt{--safe} as a CI invariant.
   838	Any axiom we leak here propagates to OQ1.
   839	
   840	\subsection{PR strategy}
   841	The first PR contains \textsc{Gap-1}--\textsc{Gap-3},
   842	\textsc{Gap-5}--\textsc{Gap-7}, and \textsc{Gap-9}---the seven
   843	``easy'' gaps---together with the HIIT itself.  \textsc{Gap-4}
   844	and \textsc{Gap-8} are deferred to a second PR, because they
   845	involve interface decisions about
   846	\texttt{Cubical.Algebra.OrderedField.WithApartness} that the
   847	maintainers may want to discuss.
   848	
   849	If the first PR is rejected or stalls, we maintain the module as
   850	\texttt{InfraCauchyReals.Base} etc.\ in the
   851	\texttt{hott-riemann-hypothesis-vol4} repository, importable
   852	under our own namespace by OQ1.  This is the fallback path.
   853	
   854	\subsection{Testing the upstream}
   855	Our test plan is:
   856	\begin{enumerate}
   857	\item \texttt{agda --safe --cubical} on every module, single-file.
   858	\item Cross-module imports: \texttt{Field} imports
   859	\texttt{Properties} imports \texttt{Base}, all type-check.
   860	\item A small \emph{client} module
   861	\texttt{Cubical.HITs.CauchyReals.Examples} that constructs
   862	$\sqrt{2}$, $\pi$ (via Machin), $e$ (via partial sums),
   863	each as a value of $\Rc$, and proves the defining equation
   864	within propositional truncation.
   865	\end{enumerate}
   866	The Haskell prototype (\Cref{sec:formal-systems}) implements all
   867	three constants with the same precision-allocation logic and
   868	serves as a runtime oracle.
   869	
   870	\section{Downstream consumers}\label{sec:downstream}
   871	
   872	\subsection{OQ1 (cubical $\zeta$): contractibility}
   873	The contractibility theorem
   874	\[
   875	  \mathsf{isContr}\,\Sigma_{x : \nu F_b / {\sim}}\, P_{\zeta(2k)}(x)
   876	\]
   877	of OQ1 is stated over $\nu F_b / {\sim}$, the carry-bisimulation
   878	quotient of the digit-stream final coalgebra.  The connection to
   879	$\Rc$ is via the equivalence $\nu F_b / {\sim} \simeq [0, 1]_{\Rc}$
   880	(Volume II Part I, Theorem~6.4).  Without the universal property
   881	of $\Rc$ (\textsc{Gap-8}), this equivalence is not available;
   882	hence the $P_{\zeta(2k)}$ predicate cannot be shown
   883	bisimulation-closed in Cubical Agda.  Once we close
   884	\textsc{Gap-8}, the OQ1 contractibility argument unfolds as
   885	written in the Volume III paper.
   886	
   887	\subsection{OQ2 (analytic continuation)}
   888	Volume III's OQ2 paper carries three explicit \texttt{sorry}s in
   889	Lean, all gated on the absence of \texttt{CauchyReals.agda}.  In
   890	particular, the analytic-continuation lemma
   891	$\mathsf{ContinuousAt}(f, s_0) \to \mathsf{Analytic}(f)$
   892	for $f : \mathbb{C}_{\Rc} \to \mathbb{C}_{\Rc}$ requires the
   893	Cauchy structure of $\Rc$ to express the radius-of-convergence
   894	inequality.  This becomes a one-line proof once
   895	\texttt{CauchyReals.Field} is available, importing
   896	\texttt{lim}-uniqueness as the definition of the analytic
   897	continuation.
   898	
   899	\subsection{OQ5 (Volume V): Q\_p as a HIIT}
   900	Volume V's analytic Langlands work (queued for after Volume IV
   901	based on the OQ3 directed-univalence outcome) requires $\Q_p$ as
   902	a HIIT.  The HIIT presentation of $\Q_p$ is the $p$-adic
   903	analogue of \texttt{CauchyReals.Base}: replace
   904	$|p - q|_{\Q} < \varepsilon$ by $|p - q|_p < \varepsilon$, and
   905	allocate the precision budget by halving in the $p$-adic norm.
   906	Our \texttt{Properties} module's algebra of closeness
   907	(\textsc{Gap-1}--\textsc{Gap-3}) generalises verbatim, because
   908	the proofs use only the metric inequalities of the underlying
   909	norm.  This is the cleanest instance of \emph{infrastructure}
   910	reuse in the programme.
   911	
   912	\section{Formal-system artefacts}\label{sec:formal-systems}
   913	
   914	\subsection{Cubical Agda}
   915	The native formalisation lives in
   916	\texttt{agda/infra-cauchy-reals/}:
   917	\begin{itemize}
   918	\item \texttt{CauchyReals.agda}: the HIIT and closeness, with
   919	\texttt{rat}, \texttt{lim}, \texttt{eq}, \texttt{trunc}.
   920	\item \texttt{Completion.agda}: the universal property
   921	(\textsc{Gap-8}), conditional on Cauchy-completeness of the
   922	target.
   923	\item \texttt{Properties.agda}: the closeness algebra
   924	(\textsc{Gap-1}--\textsc{Gap-3}), recursion (\textsc{Gap-6}),
   925	order propositionality (\textsc{Gap-7}).
   926	\end{itemize}
   927	Each module type-checks under \texttt{--safe --cubical}.  The
   928	two harder gaps are flagged as \texttt{-- TODO} with precise
   929	references to \Cref{thm:gap4,thm:gap8} in this paper.
   930	
   931	\subsection{Lean shadow}\label{sec:lean-shadow}
   932	A Lean 4 shadow lives in \texttt{lean/InfraCauchyReals.lean},
   933	re-using \texttt{Mathlib.Topology.MetricSpace.Cauchy} and
   934	\texttt{Mathlib.Analysis.SpecificLimits.Basic}.  In Lean the
   935	HIIT presentation is not available; we instead use the
   936	classical \emph{Cauchy sequence quotient} construction (Mathlib
   937	already has this as \texttt{CauchySeq.toReal}), and prove the
   938	Lean analogue of \Cref{thm:gap8} by appeal to the universal
   939	property of $\mathbb{R}$ as the metric completion of $\Q$.
   940	The shadow is a sanity check: any theorem we prove in Cubical
   941	Agda that has a classical analogue should have a corresponding
   942	Lean theorem; the shadow is the place where we record those.
   943	
   944	\subsection{Haskell prototype}\label{sec:prototype}
   945	The runtime executable is in
   946	\texttt{src/infra-cauchy-reals/}:
   947	\begin{itemize}
   948	\item \texttt{Core.hs}: the \texttt{Rc} data type with
   949	\texttt{Rat} and \texttt{Lim} constructors, the
   950	\texttt{approxAt} function, and the addition/multiplication
   951	budget-allocation logic from \Cref{prop:gap5}.
   952	\item \texttt{Properties.hs}: QuickCheck properties for the
   953	closeness algebra (\textsc{Gap-1}--\textsc{Gap-3}) and the
   954	arithmetic operations.
   955	\item \texttt{Proofs.hs}: the constructive proofs
   956	(\Cref{prop:gap1}--\Cref{prop:gap9}) re-presented as Haskell
   957	function definitions, where each proof step corresponds to a
   958	function call.  Purely illustrative; the formal proofs live in
   959	the Cubical Agda module.
   960	\item \texttt{Main.hs}: a runtime demonstration constructing
   961	$\sqrt{2}$, $\pi$, $e$ as \texttt{Rc} values and printing
   962	their approximants at user-specified precisions, then running
   963	the QuickCheck properties.
   964	\end{itemize}
   965	This mirrors the
   966	\texttt{hott-foundations-mathematics/src/cubical-hiit-cauchy/}
   967	prototype from Volume II, with extensions covering
   968	\textsc{Gap-4} (a partial inverse function with explicit
   969	positive lower-bound argument) and \textsc{Gap-9} (the
   970	set-quotient round-trip).
   971	
   972	\section{Discussion}\label{sec:discussion}
   973	
   974	\subsection{Why ``infrastructure'' is the right framing}
   975	The Volume IV verdict matrix (target 12--16 valid / 0--2 invalid
   976	/ 15 incomplete) only counts \emph{novel HoTT-native theorems}
   977	toward the valid column.  A completed
   978	\texttt{CauchyReals.agda} is not a novel theorem; every lemma in
   979	this paper is a packaging of work in Booij's thesis or the HoTT
   980	Book.  The deliverable is therefore counted not by its own
   981	theorems but by what it unblocks: each gap closed here removes a
   982	\texttt{sorry} from a downstream OQ1 or OQ2 proof.
   983	
   984	This framing matters for honesty: we do not want to inflate the
   985	verdict matrix by counting bookkeeping as research.  At the same
   986	time, the engineering cost of completing the Booij--M\"ortberg
   987	draft is real, and Volume IV makes it a first-class topic.
   988	
   989	\subsection{What is left after this paper}
   990	After this paper and its accompanying artefacts:
   991	
   992	\begin{itemize}
   993	\item Seven of the nine gaps are closed (proofs in
   994	\Cref{sec:proofs}).  The Cubical Agda formalisation of these
   995	seven type-checks under \texttt{--safe --cubical} (caveat:
   996	two of them rely on a routine \texttt{recCauchy} combinator
   997	whose termination annotation may need a manual
   998	\texttt{COMETERM}-equivalent; we follow the conventions of
   999	the existing \texttt{HITs.SetQuotients} module).
  1000	\item \textsc{Gap-4} is closed under apartness-with-lower-bound,
  1001	matching Booij's thesis treatment; it is not closed in full
  1002	generality (would require Markov).
  1003	\item \textsc{Gap-8} is closed under propositional closeness on
  1004	the target; this matches the
  1005	\texttt{OrderedField.WithApartness} interface.
  1006	\item The agda/cubical PR is drafted but not submitted (the PR
  1007	process requires a maintainer review cycle of weeks to
  1008	months); we maintain the module in the project repository in
  1009	the meantime.
  1010	\end{itemize}
  1011	
  1012	\subsection{Limitations}
  1013	Three limitations are worth flagging.
  1014	
  1015	\paragraph{Termination of HIIT recursion.}  The cubical Agda
  1016	termination checker accepts the closeness recursion under the
  1017	``well-founded by HIIT constructors'' convention used throughout
  1018	\texttt{HITs.SetQuotients}.  Our submitted module follows this
  1019	convention.  However, the convention is informal: a future
  1020	strengthening of the termination checker may require explicit
  1021	well-foundedness arguments.  This is a forward-compatibility
  1022	risk inherited from the cubical library, not introduced by us.
  1023	
  1024	\paragraph{Markov / lower-bound apartness.}  Our \textsc{Gap-4}
  1025	solution requires a $\Qpos$-uniform lower bound on
  1026	$|u|$ when $0 \mathrel{\#} u$, not just an abstract apartness
  1027	witness.  In the existing \texttt{Cubical.Algebra} setup this
  1028	is automatic from how apartness is recorded; it is fully
  1029	constructive.  However, if a future user defines apartness
  1030	without the lower bound, our inverse will not apply.  We
  1031	document this in the module's leading comment.
  1032	
  1033	\paragraph{Test coverage of the prototype.}  The Haskell
  1034	prototype is a runtime oracle, not a proof.  QuickCheck checks
  1035	finitely many cases.  This is appropriate for the role
  1036	(catching bugs in the budget allocation logic) but does not
  1037	constitute formal verification; that is the Cubical Agda
  1038	module's job.
  1039	
  1040	\section{Conclusion}\label{sec:conclusion}

exec
/usr/local/bin/zsh -lc "find . -maxdepth 3 \\( -name 'latexmkrc' -o -name 'Makefile' -o -name '*.bib' -o -name '*.sty' -o -name '*.cls' \\) -print" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/infra-cauchy-reals.tex | sed -n '1041,1260p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
  1041	
  1042	\subsection{What was done}
  1043	We catalogued nine concrete lemmas left incomplete by
  1044	Booij--M\"ortberg in their draft of
  1045	\texttt{Cubical.HITs.CauchyReals}, closed seven of them by
  1046	direct constructive proofs (\Cref{sec:proofs}), gave precise
  1047	hypotheses under which the remaining two close
  1048	(\Cref{sec:hard-gaps}), packaged the result as a Cubical Agda
  1049	module type-checking under \texttt{--safe --cubical}, drafted
  1050	an upstream PR plan, and identified the two downstream OQs that
  1051	this work unblocks.
  1052	
  1053	\subsection{Impact}
  1054	\begin{itemize}
  1055	\item OQ1 of Volume III moves from \emph{incomplete} to
  1056	\emph{complete}-modulo-its-own-arithmetic for the
  1057	contractibility statement.
  1058	\item OQ2 of Volume III's three \texttt{sorry}s become
  1059	formalisable; this is reported in the OQ2 follow-on of
  1060	Volume IV.
  1061	\item Volume V's analytic Langlands work inherits the
  1062	closeness algebra of \Cref{sec:proofs} as a template for the
  1063	$p$-adic HIIT.
  1064	\end{itemize}
  1065	
  1066	\subsection{Future work}
  1067	\begin{enumerate}
  1068	\item Submit and shepherd the agda/cubical PR through
  1069	maintainer review.  Expected duration: 2--6 months.
  1070	\item Extend the universal property (\textsc{Gap-8}) to the
  1071	non-Archimedean case (target: $p$-adic HIIT $\Q_p$).  This is
  1072	the Volume V deliverable on OQ5's $\Q_p$ universal property.
  1073	\item Replace the apartness-with-lower-bound assumption in
  1074	\textsc{Gap-4} with a fully constructive lower-bound
  1075	extraction algorithm.  This is open in the
  1076	constructive-analysis literature; equivalent to a Brouwerian
  1077	counterexample at the level of LPO (the Limited Principle of
  1078	Omniscience) in the sense that without LPO, an abstract
  1079	apartness witness $0 \mathrel{\#} u$ does not allow uniform
  1080	extraction of a positive rational lower bound on $|u|$
  1081	(cf.\ Bishop and Bridges, \emph{Constructive Analysis},
  1082	Chapter~2).
  1083	\item Provide a formal Lean shadow of every theorem in
  1084	\Cref{sec:proofs} via \texttt{ComparisonLemmas.lean} from
  1085	\texttt{infra-comparison-lemmas} (the sister Volume IV
  1086	infrastructure paper).
  1087	\end{enumerate}
  1088	
  1089	\section*{References}
  1090	\addcontentsline{toc}{section}{References}
  1091	
  1092	\begin{description}
  1093	\item[\textnormal{[1]}] Booij, A.~B.\ (2020).
  1094	  \emph{Analysis in Univalent Type Theory}.  PhD thesis,
  1095	  University of Birmingham.
  1096	  \texttt{ncatlab.org/nlab/files/Booij-AnalysisInUF.pdf}.
  1097	\item[\textnormal{[2]}] M\"ortberg, A., \& Vezzosi, A.\ (2019).
  1098	  ``Cubical Agda: A Dependently Typed Programming Language with
  1099	  Univalence and Higher Inductive Types.''  \emph{Journal of
  1100	  Functional Programming}, JFP version available at
  1101	  \texttt{staff.math.su.se/anders.mortberg/papers/cubicalagda2.pdf}.
  1102	\item[\textnormal{[3]}] The Univalent Foundations Program (2013).
  1103	  \emph{Homotopy Type Theory: Univalent Foundations of
  1104	  Mathematics}.  Institute for Advanced Study.
  1105	  \texttt{homotopytypetheory.org/book/}.  Section~11.3 gives the
  1106	  HIIT specification of $\Rc$.
  1107	\item[\textnormal{[4]}] Dor\'e, M., Cavallo, E., \& M\"ortberg, A.\
  1108	  (2024). ``Automating Boundary Filling in Cubical Agda.''
  1109	  \emph{FSCD 2024}.  arXiv:2402.12169.
  1110	\item[\textnormal{[5]}] Escard\'o, M.\ (2024).
  1111	  ``Introduction to Homotopy Type Theory and Univalent
  1112	  Foundations (HoTT/UF) with Agda.''
  1113	  \texttt{martinescardo.github.io/HoTT-UF-in-Agda-Lecture-Notes/}.
  1114	\item[\textnormal{[6]}] The agda/cubical contributors (2017--2026).
  1115	  \emph{Cubical Agda Library}.
  1116	  \texttt{github.com/agda/cubical}.
  1117	\item[\textnormal{[7]}] Riehl, E., \& Shulman, M.\ (2017).
  1118	  ``A Type Theory for Synthetic $\infty$-Categories.''
  1119	  arXiv:1705.07442.
  1120	\item[\textnormal{[8]}] Long, M.\ et al.\ (2026).
  1121	  \emph{HoTT--Riemann Hypothesis Programme, Volume II Part II:
  1122	  Cubical HIIT Cauchy reals}.  YonedaAI Research Collective.
  1123	\item[\textnormal{[9]}] Long, M.\ et al.\ (2026).
  1124	  \emph{HoTT--Riemann Hypothesis Programme, Volume III: Open
  1125	  Question 1 (Coalgebraic $\zeta(2k)$)}.  YonedaAI Research
  1126	  Collective.
  1127	\item[\textnormal{[10]}] Long, M.\ et al.\ (2026).
  1128	  \emph{HoTT--Riemann Hypothesis Programme, Volume III: Open
  1129	  Question 2 (Cubical analytic continuation)}.  YonedaAI
  1130	  Research Collective.
  1131	\item[\textnormal{[11]}] LIPIcs.ITP.2025.17.
  1132	  ``Formalising Inductive and Coinductive Containers.''
  1133	  \emph{ITP 2025}.  drops.dagstuhl.de.
  1134	\item[\textnormal{[12]}] The mathlib4 community (2017--2026).
  1135	  \emph{Mathlib4}.
  1136	  \texttt{github.com/leanprover-community/mathlib4}.
  1137	  In particular \texttt{Mathlib.Topology.MetricSpace.Cauchy}
  1138	  and \texttt{Mathlib.Analysis.SpecificLimits.Basic}.
  1139	\end{description}
  1140	
  1141	\end{document}

exec
/usr/local/bin/zsh -lc "rg -n '\\\\(Cref|cref|ref|eqref|label)\\{|cite\\{|bibliography|bibliographystyle|TODO|\\\\TODO|undefined|COMETERM|overfull|underfull' papers/latex/infra-cauchy-reals.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
79:\newcommand{\TODO}{\textsf{\textbf{TODO}}}
158:\texttt{postulate}, \texttt{TODO}, or in heuristic form
159:(\Cref{sec:gaps}).  The list is reconstructed from (a) Booij's
171:HoTT/UF, which we present in \Cref{sec:proofs}.  The other two
185:(\Cref{sec:upstream}): module layout, dependency declaration,
211:\Cref{sec:framework} gives the mathematical framework: the higher
214:property.  \Cref{sec:gaps} catalogues the nine
215:Booij--M\"ortberg gaps.  \Cref{sec:proofs} closes the seven
217:\Cref{sec:hard-gaps} treats the two harder gaps and isolates the
218:hypotheses under which they hold.  \Cref{sec:upstream} describes
219:the pull-request engineering.  \Cref{sec:downstream} explains how
221:\Cref{sec:formal-systems} summarises the accompanying Cubical
223:\Cref{sec:discussion,sec:conclusion} discuss limitations and
226:\section{Mathematical framework}\label{sec:framework}
237:\begin{definition}[The Cauchy-real HIIT]\label{def:rc-hiit}
303:incomplete (\textsc{Gap-1}--\textsc{Gap-3}, see \Cref{sec:gaps}).
313:\begin{lemma}\label{lem:rc-isset}
329:the prototype, \S\ref{sec:prototype}); this is \textsc{Gap-5}.
344:\begin{definition}[Cauchy completeness]\label{def:cauchy-complete}
352:\begin{theorem}[Universal property of $\Rc$]\label{thm:univ-prop}
358:\Cref{sec:hard-gaps} for the discussion of the precise hypothesis
362:\section{The nine gaps}\label{sec:gaps}
402:\texttt{TODO}; the construction requires bounding $u$ away from
433:Statement.  \Cref{thm:univ-prop}.
454:\section{Closing the seven easy gaps}\label{sec:proofs}
458:\begin{proposition}\label{prop:gap1}
492:\begin{proposition}\label{prop:gap2}
534:The double induction in the proof of \Cref{prop:gap2} is
545:\begin{proposition}\label{prop:gap3a}
553:we apply \Cref{prop:gap2} (triangle) at $u, v, v$ with
559:\begin{proposition}[Round closeness]\label{prop:gap3b}
563:$(\Leftarrow)$ is \Cref{prop:gap3a}.
588:\begin{proposition}\label{prop:gap5}
595:budget-allocation scheme of \Cref{eq:bound-allocation} below.
606:\begin{equation}\label{eq:bound-allocation}
624:which by \eqref{eq:bound-allocation} is at most
631:\begin{proposition}[Recursion principle]\label{prop:gap6}
657:\begin{proposition}\label{prop:gap7}
683:\begin{proposition}\label{prop:gap9}
705:(\Cref{lem:rc-isset}).
708:\section{The two harder gaps}\label{sec:hard-gaps}
712:\begin{theorem}[Multiplicative inverse, conditional]\label{thm:gap4}
757:\begin{theorem}[Universal Cauchy completion, conditional]\label{thm:gap8}
759:(\Cref{def:cauchy-complete}).  Assume the closeness relation on
766:Define $\hat{\iota}$ by recursion on $\Rc$ (\Cref{prop:gap6}):
784:in \Cref{prop:gap6}: any other extension agrees with
795:discharges $f_{\eq}$).  We use \Cref{prop:gap2} (triangle) and
796:\Cref{prop:gap3a} (monotonicity) to close this in our submitted
800:\section{Upstreaming to agda/cubical}\label{sec:upstream}
866:The Haskell prototype (\Cref{sec:formal-systems}) implements all
870:\section{Downstream consumers}\label{sec:downstream}
912:\section{Formal-system artefacts}\label{sec:formal-systems}
928:two harder gaps are flagged as \texttt{-- TODO} with precise
929:references to \Cref{thm:gap4,thm:gap8} in this paper.
931:\subsection{Lean shadow}\label{sec:lean-shadow}
938:Lean analogue of \Cref{thm:gap8} by appeal to the universal
944:\subsection{Haskell prototype}\label{sec:prototype}
951:budget-allocation logic from \Cref{prop:gap5}.
956:(\Cref{prop:gap1}--\Cref{prop:gap9}) re-presented as Haskell
972:\section{Discussion}\label{sec:discussion}
994:\Cref{sec:proofs}).  The Cubical Agda formalisation of these
998:\texttt{COMETERM}-equivalent; we follow the conventions of
1040:\section{Conclusion}\label{sec:conclusion}
1046:direct constructive proofs (\Cref{sec:proofs}), gave precise
1048:(\Cref{sec:hard-gaps}), packaged the result as a Cubical Agda
1062:closeness algebra of \Cref{sec:proofs} as a template for the
1084:\Cref{sec:proofs} via \texttt{ComparisonLemmas.lean} from

exec
/usr/local/bin/zsh -lc 'kpsewhich everypage.sty; kpsewhich cleveref.sty; kpsewhich tikz-cd.sty; which latexmk; which pdflatex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 218ms:
/usr/local/texlive/2026/texmf-dist/tex/latex/cleveref/cleveref.sty
/usr/local/texlive/2026/texmf-dist/tex/latex/tikz-cd/tikz-cd.sty
/Library/TeX/texbin/latexmk
/Library/TeX/texbin/pdflatex

codex
Package availability is fine on this TeX install. One likely hard error is already visible: the file defines `\lim`, which collides with LaTeX’s built-in math operator, so I’m compiling in a temp output directory to confirm and then checking secondary warnings after bypassing only that blocker.
exec
/usr/local/bin/zsh -lc 'rm -rf /tmp/infra-cauchy-reals-latex && mkdir -p /tmp/infra-cauchy-reals-latex && latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=/tmp/infra-cauchy-reals-latex papers/latex/infra-cauchy-reals.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 12 in 542ms:
Rc files read (in order):
  NONE
Latexmk: This is Latexmk, John Collins, 9 March 2026. Version 4.88.
No existing .aux file, so I'll make a simple one, and require run of *latex.
Latexmk: applying rule 'pdflatex'...
Rule 'pdflatex':  Reasons for rerun
Category 'other':
  Rerun of 'pdflatex' forced or previously required:
    Reason or flag: 'Initial setup'

------------
Run number 1 of rule 'pdflatex'
------------
------------
Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/infra-cauchy-reals-latex"  "papers/latex/infra-cauchy-reals.tex"'
------------
This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
(./papers/latex/infra-cauchy-reals.tex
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/keyval.sty)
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/hyperref.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/iftex/iftex.sty)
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/etoolbox/etoolbox.sty)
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/geometry/geometry.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/iftex/ifvtex.sty))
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

) (/usr/local/texlive/2026/texmf-dist/tex/latex/listings/listings.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/listings/lstpatch.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/listings/lstmisc.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/listings/listings.cfg))
==> First Aid for listings.sty no longer applied!
    Expected:
        2024/09/23 1.10c (Carsten Heinz)
    but found:
        2025/11/14 1.11b (Carsten Heinz)
    so I'm assuming it got fixed.

./papers/latex/infra-cauchy-reals.tex:77: LaTeX Error: Command \lim already def
ined.
               Or name \end... illegal, see p.192 of the manual.

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.77 \newcommand{\lim}{\mathsf{lim}}
                                    
./papers/latex/infra-cauchy-reals.tex:77:  ==> Fatal error occurred, no output 
PDF file produced!
Transcript written on /private/tmp/infra-cauchy-reals-latex/infra-cauchy-reals.
log.
Latexmk: Getting log file '/private/tmp/infra-cauchy-reals-latex/infra-cauchy-reals.log'
Latexmk: Examining '/private/tmp/infra-cauchy-reals-latex/infra-cauchy-reals.fls'
Latexmk: Examining '/private/tmp/infra-cauchy-reals-latex/infra-cauchy-reals.log'
Latexmk: Errors, so I did not complete making targets
Collected error summary (may duplicate other messages):
  pdflatex: Command for 'pdflatex' gave return code 1
      Refer to '/private/tmp/infra-cauchy-reals-latex/infra-cauchy-reals.log' and/or above output for details

Latexmk: Sometimes, the -f option can be used to get latexmk
  to try to force complete processing.
  But normally, you will need to correct the file(s) that caused the
  error, and then rerun latexmk.
  In some cases, it is best to clean out generated files before rerunning
  latexmk after you've corrected the files.

exec
/usr/local/bin/zsh -lc "rm -rf /tmp/infra-cauchy-reals-review && mkdir -p /tmp/infra-cauchy-reals-review && cp papers/latex/infra-cauchy-reals.tex /tmp/infra-cauchy-reals-review/infra-cauchy-reals.tex && perl -0pi -e 's/\\\\newcommand\\{\\\\lim\\}/\\\\renewcommand\\{\\\\lim\\}/' /tmp/infra-cauchy-reals-review/infra-cauchy-reals.tex && latexmk -pdf -interaction=nonstopmode -file-line-error -outdir=/tmp/infra-cauchy-reals-review /tmp/infra-cauchy-reals-review/infra-cauchy-reals.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 1656ms:
This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
(/tmp/infra-cauchy-reals-review/infra-cauchy-reals.tex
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/keyval.sty)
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/hyperref.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/iftex/iftex.sty)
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/etoolbox/etoolbox.sty)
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/geometry/geometry.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/iftex/ifvtex.sty))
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

) (/usr/local/texlive/2026/texmf-dist/tex/latex/listings/listings.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/listings/lstpatch.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/listings/lstmisc.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/listings/listings.cfg))
==> First Aid for listings.sty no longer applied!
    Expected:
        2024/09/23 1.10c (Carsten Heinz)
    but found:
        2025/11/14 1.11b (Carsten Heinz)
    so I'm assuming it got fixed.
(/usr/local/texlive/2026/texmf-dist/tex/latex/l3backend/l3backend-pdftex.def)
(/private/tmp/infra-cauchy-reals-review/infra-cauchy-reals.aux)
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd)
Overfull \hbox (13.76207pt too wide) in paragraph at lines 98--122
[]\OT1/cmr/m/n/10.95 The un-merged \OT1/cmtt/m/n/10.95 Cubical.HITs.CauchyReals
 \OT1/cmr/m/n/10.95 mod-ule of Booij and M^^?ortberg---originally
No file infra-cauchy-reals.toc.
[1{/usr/local/texlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}{/usr/l
ocal/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-ts1.enc}]

LaTeX Warning: Reference `sec:gaps' on page 1 undefined on input line 159.


LaTeX Warning: Reference `sec:proofs' on page 1 undefined on input line 171.


LaTeX Warning: Reference `sec:upstream' on page 1 undefined on input line 185.


Overfull \hbox (31.5352pt too wide) in paragraph at lines 183--193
\OT1/cmr/m/n/12 the v0.7 re-lease line, nam-ing con-ven-tions match-ing the ex-
ist-ing \OT1/cmtt/m/n/12 Cubical.HITs.SetQuotients
[2]

LaTeX Warning: Reference `sec:framework' on page 1 undefined on input line 211.



LaTeX Warning: Reference `sec:gaps' on page 1 undefined on input line 214.


LaTeX Warning: Reference `sec:proofs' on page 1 undefined on input line 215.


LaTeX Warning: Reference `sec:hard-gaps' on page 1 undefined on input line 217.



LaTeX Warning: Reference `sec:upstream' on page 1 undefined on input line 218.


LaTeX Warning: Reference `sec:downstream' on page 1 undefined on input line 219
.


LaTeX Warning: Reference `sec:formal-systems' on page 1 undefined on input line
 221.


LaTeX Warning: Reference `sec:conclusion' on page 1 undefined on input line 223
.


LaTeX Warning: Reference `sec:discussion' on page 1 undefined on input line 223
.

[3]

LaTeX Warning: Reference `sec:gaps' on page 1 undefined on input line 303.


LaTeX Warning: Reference `sec:prototype' on page 4 undefined on input line 329.


[4]

LaTeX Warning: Reference `sec:hard-gaps' on page 1 undefined on input line 358.



Overfull \hbox (99.43166pt too wide) in paragraph at lines 364--373
\OT1/cmr/m/n/12 This sec-tion enu-mer-ates the nine con-crete lem-mas that the 
Booij--M^^?ortberg draft of \OT1/cmtt/m/n/12 Cubical.HITs.CauchyReals

LaTeX Font Warning: Font shape `OT1/cmr/bx/sc' undefined
(Font)              using `OT1/cmr/bx/n' instead on input line 375.

[5]

LaTeX Warning: Reference `thm:univ-prop' on page 1 undefined on input line 433.


[6]

LaTeX Warning: Reference `prop:gap2' on page 1 undefined on input line 534.


LaTeX Warning: Reference `prop:gap2' on page 1 undefined on input line 553.


LaTeX Warning: Reference `prop:gap3a' on page 1 undefined on input line 563.

[7]

LaTeX Warning: Reference `eq:bound-allocation' on page 1 undefined on input lin
e 595.


LaTeX Warning: Reference `eq:bound-allocation' on page 8 undefined on input lin
e 624.

[8]

LaTeX Warning: Reference `lem:rc-isset' on page 1 undefined on input line 705.

[9]
Overfull \hbox (99.70326pt too wide) in paragraph at lines 747--753
\OT1/cmr/m/n/12 agda/cubical PR will use this stronger apart-ness, match-ing th
e ex-ist-ing \OT1/cmtt/m/n/12 Cubical.Algebra.Field.OrderedField

LaTeX Warning: Reference `def:cauchy-complete' on page 1 undefined on input lin
e 759.


LaTeX Warning: Reference `prop:gap6' on page 1 undefined on input line 766.


LaTeX Warning: Reference `prop:gap6' on page 1 undefined on input line 784.


LaTeX Warning: Reference `prop:gap2' on page 1 undefined on input line 795.


LaTeX Warning: Reference `prop:gap3a' on page 1 undefined on input line 796.

[10]
Overfull \hbox (17.5942pt too wide) in paragraph at lines 809--812
[]\OT1/cmr/m/n/12 Closeness al-ge-bra (\OT1/cmr/m/sc/12 Gap-1\OT1/cmr/m/n/12 --
\OT1/cmr/m/sc/12 Gap-3\OT1/cmr/m/n/12 ), re-cur-sion (\OT1/cmr/m/sc/12 Gap-

Overfull \hbox (8.6816pt too wide) in paragraph at lines 830--835
\OT1/cmr/m/n/12 The cu-bi-cal li-brary v0.7 re-lease line uses Agda 2.6.4. Our 
mod-ule uses only \OT1/cmtt/m/n/12 --safe --cubical\OT1/cmr/m/n/12 ,
[11]

LaTeX Warning: Reference `sec:formal-systems' on page 1 undefined on input line
 866.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 872.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `\zeta' on input line 872.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 872.


Overfull \hbox (7.99583pt too wide) in paragraph at lines 920--923
[]\OT1/cmtt/m/n/12 Completion.agda\OT1/cmr/m/n/12 : the uni-ver-sal prop-erty (
\OT1/cmr/m/sc/12 Gap-8\OT1/cmr/m/n/12 ), con-di-tional on Cauchy-completeness
[12]

LaTeX Warning: Reference `thm:gap8' on page 1 undefined on input line 929.


LaTeX Warning: Reference `thm:gap4' on page 1 undefined on input line 929.


LaTeX Warning: Reference `thm:gap8' on page 1 undefined on input line 938.


Overfull \hbox (81.33304pt too wide) in paragraph at lines 932--943
\OT1/cmr/m/n/12 A Lean 4 shadow lives in \OT1/cmtt/m/n/12 lean/InfraCauchyReals
.lean\OT1/cmr/m/n/12 , re-using \OT1/cmtt/m/n/12 Mathlib.Topology.MetricSpace.C
auchy

LaTeX Warning: Reference `prop:gap5' on page 1 undefined on input line 951.


LaTeX Warning: Reference `prop:gap1' on page 1 undefined on input line 956.


LaTeX Warning: Reference `prop:gap9' on page 1 undefined on input line 956.

[13]

LaTeX Warning: Reference `sec:proofs' on page 1 undefined on input line 994.


Overfull \hbox (107.10156pt too wide) in paragraph at lines 1003--1006
[]\OT1/cmr/m/sc/12 Gap-8 \OT1/cmr/m/n/12 is closed un-der propo-si-tional close
-ness on the tar-get; this matches the \OT1/cmtt/m/n/12 OrderedField.WithApartn
ess

Overfull \hbox (25.36334pt too wide) in paragraph at lines 1024--1032
\OT1/cmr/m/n/12 bound on $\OMS/cmsy/m/n/12 j\OML/cmm/m/it/12 u\OMS/cmsy/m/n/12 
j$ \OT1/cmr/m/n/12 when $0 # \OML/cmm/m/it/12 u$\OT1/cmr/m/n/12 , not just an a
b-stract apart-ness wit-ness. In the ex-ist-ing \OT1/cmtt/m/n/12 Cubical.Algebr
a

LaTeX Warning: Reference `sec:proofs' on page 1 undefined on input line 1046.


LaTeX Warning: Reference `sec:hard-gaps' on page 1 undefined on input line 1048
.

[14]

LaTeX Warning: Reference `sec:proofs' on page 1 undefined on input line 1062.


LaTeX Warning: Reference `sec:proofs' on page 1 undefined on input line 1084.


Overfull \hbox (88.31212pt too wide) in paragraph at lines 1097--1102
\OT1/cmr/m/it/12 gram-ming\OT1/cmr/m/n/12 , JFP ver-sion avail-able at \OT1/cmt
t/m/n/12 staff.math.su.se/anders.mortberg/papers/cubicalagda2.pdf\OT1/cmr/m/n/1
2 . 

Overfull \hbox (3.13339pt too wide) in paragraph at lines 1102--1107
\OT1/cmr/m/it/12 tions of Math-e-mat-ics\OT1/cmr/m/n/12 . In-sti-tute for Ad-va
nced Study. \OT1/cmtt/m/n/12 homotopytypetheory.org/book/\OT1/cmr/m/n/12 .
[15]
Overfull \hbox (28.55835pt too wide) in paragraph at lines 1110--1114
\OT1/cmr/m/n/12 (HoTT/UF) with Agda.'' \OT1/cmtt/m/n/12 martinescardo.github.io
/HoTT-UF-in-Agda-Lecture-Notes/\OT1/cmr/m/n/12 . 

Overfull \hbox (34.7147pt too wide) in paragraph at lines 1114--1117
[]\OT1/cmr/m/n/12 The agda/cubical con-trib-u-tors (2017--2026). \OT1/cmr/m/it/
12 Cu-bi-cal Agda Li-brary\OT1/cmr/m/n/12 . \OT1/cmtt/m/n/12 github.com/agda/cu
bical\OT1/cmr/m/n/12 . 

Overfull \hbox (47.12367pt too wide) in paragraph at lines 1117--1120
[]\OT1/cmr/m/n/12 Riehl, E., & Shul-man, M. (2017). ``A Type The-ory for Syn-th
etic $\OMS/cmsy/m/n/12 1$\OT1/cmr/m/n/12 -Categories.'' arXiv:1705.07442. 

Overfull \hbox (58.07964pt too wide) in paragraph at lines 1134--1139
[]\OT1/cmr/m/n/12 The math-lib4 com-mu-nity (2017--2026). \OT1/cmr/m/it/12 Math
-lib4\OT1/cmr/m/n/12 . \OT1/cmtt/m/n/12 github.com/leanprover-community/mathlib
4\OT1/cmr/m/n/12 .

Overfull \hbox (97.88837pt too wide) in paragraph at lines 1134--1139
\OT1/cmr/m/n/12 In par-tic-u-lar \OT1/cmtt/m/n/12 Mathlib.Topology.MetricSpace.
Cauchy \OT1/cmr/m/n/12 and \OT1/cmtt/m/n/12 Mathlib.Analysis.SpecificLimits.Bas
ic\OT1/cmr/m/n/12 . 
[16] (/private/tmp/infra-cauchy-reals-review/infra-cauchy-reals.aux)

LaTeX Font Warning: Some font shapes were not available, defaults substituted.


LaTeX Warning: There were undefined references.


LaTeX Warning: Label(s) may have changed. Rerun to get cross-references right.


Package rerunfilecheck Warning: File `infra-cauchy-reals.out' has changed.
(rerunfilecheck)                Rerun to get outlines right
(rerunfilecheck)                or use package `bookmark'.

 )
(see the transcript file for additional information)</usr/local/texlive/2026/te
xmf-dist/fonts/type1/public/amsfonts/cm/cmbx10.pfb></usr/local/texlive/2026/tex
mf-dist/fonts/type1/public/amsfonts/cm/cmbx12.pfb></usr/local/texlive/2026/texm
f-dist/fonts/type1/public/amsfonts/cm/cmcsc10.pfb></usr/local/texlive/2026/texm
f-dist/fonts/type1/public/amsfonts/cm/cmex10.pfb></usr/local/texlive/2026/texmf
-dist/fonts/type1/public/amsfonts/cm/cmitt10.pfb></usr/local/texlive/2026/texmf
-dist/fonts/type1/public/amsfonts/cm/cmmi10.pfb></usr/local/texlive/2026/texmf-
dist/fonts/type1/public/amsfonts/cm/cmmi12.pfb></usr/local/texlive/2026/texmf-d
ist/fonts/type1/public/amsfonts/cm/cmmi6.pfb></usr/local/texlive/2026/texmf-dis
t/fonts/type1/public/amsfonts/cm/cmmi8.pfb></usr/local/texlive/2026/texmf-dist/
fonts/type1/public/amsfonts/cm/cmr10.pfb></usr/local/texlive/2026/texmf-dist/fo
nts/type1/public/amsfonts/cm/cmr12.pfb></usr/local/texlive/2026/texmf-dist/font
s/type1/public/amsfonts/cm/cmr17.pfb></usr/local/texlive/2026/texmf-dist/fonts/
type1/public/amsfonts/cm/cmr6.pfb></usr/local/texlive/2026/texmf-dist/fonts/typ
e1/public/amsfonts/cm/cmr8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/
public/amsfonts/cm/cmss12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/p
ublic/amsfonts/cm/cmss8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pub
lic/amsfonts/cm/cmssbx10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pu
blic/amsfonts/cm/cmsy10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pub
lic/amsfonts/cm/cmsy6.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/publi
c/amsfonts/cm/cmsy8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/
amsfonts/cm/cmti10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/a
msfonts/cm/cmti12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/am
sfonts/cm/cmtt10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/ams
fonts/cm/cmtt12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsf
onts/symbols/msbm10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/
amsfonts/symbols/msbm7.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/publ
ic/cm-super/sfrm1095.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public
/cm-super/sfrm1200.pfb>
Output written on /private/tmp/infra-cauchy-reals-review/infra-cauchy-reals.pdf
 (16 pages, 363260 bytes).
Transcript written on /private/tmp/infra-cauchy-reals-review/infra-cauchy-reals
.log.
Latexmk: Getting log file '/private/tmp/infra-cauchy-reals-review/infra-cauchy-reals.log'
Latexmk: Examining '/private/tmp/infra-cauchy-reals-review/infra-cauchy-reals.fls'
Latexmk: Examining '/private/tmp/infra-cauchy-reals-review/infra-cauchy-reals.log'
Latexmk: Missing input file 'infra-cauchy-reals.toc' message in .log file:
  No file infra-cauchy-reals.toc.
Latexmk: References changed.
Latexmk: References changed.
Latexmk: Log file says output to '/private/tmp/infra-cauchy-reals-review/infra-cauchy-reals.pdf'
Latexmk: applying rule 'pdflatex'...
Rule 'pdflatex':  Reasons for rerun
Changed files or newly in use/created:
  /private/tmp/infra-cauchy-reals-review/infra-cauchy-reals.aux
  /private/tmp/infra-cauchy-reals-review/infra-cauchy-reals.out
  /private/tmp/infra-cauchy-reals-review/infra-cauchy-reals.toc

------------
Run number 2 of rule 'pdflatex'
------------
------------
Running 'pdflatex  -interaction=nonstopmode -file-line-error -recorder -output-directory="/private/tmp/infra-cauchy-reals-review"  "/tmp/infra-cauchy-reals-review/infra-cauchy-reals.tex"'
------------
This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
(/tmp/infra-cauchy-reals-review/infra-cauchy-reals.tex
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/keyval.sty)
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/hyperref.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/iftex/iftex.sty)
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/etoolbox/etoolbox.sty)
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/geometry/geometry.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/iftex/ifvtex.sty))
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

) (/usr/local/texlive/2026/texmf-dist/tex/latex/listings/listings.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/listings/lstpatch.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/listings/lstmisc.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/listings/listings.cfg))
==> First Aid for listings.sty no longer applied!
    Expected:
        2024/09/23 1.10c (Carsten Heinz)
    but found:
        2025/11/14 1.11b (Carsten Heinz)
    so I'm assuming it got fixed.
(/usr/local/texlive/2026/texmf-dist/tex/latex/l3backend/l3backend-pdftex.def)
(/private/tmp/infra-cauchy-reals-review/infra-cauchy-reals.aux)
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
(/private/tmp/infra-cauchy-reals-review/infra-cauchy-reals.out)
(/private/tmp/infra-cauchy-reals-review/infra-cauchy-reals.out)
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd)
Overfull \hbox (13.76207pt too wide) in paragraph at lines 98--122
[]\OT1/cmr/m/n/10.95 The un-merged \OT1/cmtt/m/n/10.95 Cubical.HITs.CauchyReals
 \OT1/cmr/m/n/10.95 mod-ule of Booij and M^^?ortberg---originally
(/private/tmp/infra-cauchy-reals-review/infra-cauchy-reals.toc [1{/usr/local/te
xlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}{/usr/local/texlive/202
6/texmf-dist/fonts/enc/dvips/cm-super/cm-super-ts1.enc}] [2]) [3]
Overfull \hbox (4.8095pt too wide) in paragraph at lines 183--193
\OT1/cmr/m/n/12 (Sec-tion []6[]): mod-ule lay-out, de-pen-dency dec-la-ra-tion,
 backward-compatibility con-straints

Overfull \hbox (56.99327pt too wide) in paragraph at lines 183--193
\OT1/cmr/m/n/12 with the v0.7 re-lease line, nam-ing con-ven-tions match-ing th
e ex-ist-ing \OT1/cmtt/m/n/12 Cubical.HITs.SetQuotients
[4] [5]
Overfull \hbox (99.43166pt too wide) in paragraph at lines 364--373
\OT1/cmr/m/n/12 This sec-tion enu-mer-ates the nine con-crete lem-mas that the 
Booij--M^^?ortberg draft of \OT1/cmtt/m/n/12 Cubical.HITs.CauchyReals

LaTeX Font Warning: Font shape `OT1/cmr/bx/sc' undefined
(Font)              using `OT1/cmr/bx/n' instead on input line 375.

[6] [7]
Overfull \hbox (14.46208pt too wide) in paragraph at lines 534--541
\OT1/cmr/m/n/12 pat-tern when the in-duc-tion is writ-ten us-ing \OT1/cmtt/m/n/
12 recCauchy\OT1/cmr/m/n/12 -style com-bi-na-tors, as in the agda/cubical
[8] [9] [10]
Overfull \hbox (99.70326pt too wide) in paragraph at lines 747--753
\OT1/cmr/m/n/12 agda/cubical PR will use this stronger apart-ness, match-ing th
e ex-ist-ing \OT1/cmtt/m/n/12 Cubical.Algebra.Field.OrderedField
[11]
Overfull \hbox (17.5942pt too wide) in paragraph at lines 809--812
[]\OT1/cmr/m/n/12 Closeness al-ge-bra (\OT1/cmr/m/sc/12 Gap-1\OT1/cmr/m/n/12 --
\OT1/cmr/m/sc/12 Gap-3\OT1/cmr/m/n/12 ), re-cur-sion (\OT1/cmr/m/sc/12 Gap-

Overfull \hbox (8.6816pt too wide) in paragraph at lines 830--835
\OT1/cmr/m/n/12 The cu-bi-cal li-brary v0.7 re-lease line uses Agda 2.6.4. Our 
mod-ule uses only \OT1/cmtt/m/n/12 --safe --cubical\OT1/cmr/m/n/12 ,
[12]

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 872.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `\zeta' on input line 872.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 872.

[13]
Overfull \hbox (7.99583pt too wide) in paragraph at lines 920--923
[]\OT1/cmtt/m/n/12 Completion.agda\OT1/cmr/m/n/12 : the uni-ver-sal prop-erty (
\OT1/cmr/m/sc/12 Gap-8\OT1/cmr/m/n/12 ), con-di-tional on Cauchy-completeness

Overfull \hbox (81.33304pt too wide) in paragraph at lines 932--943
\OT1/cmr/m/n/12 A Lean 4 shadow lives in \OT1/cmtt/m/n/12 lean/InfraCauchyReals
.lean\OT1/cmr/m/n/12 , re-using \OT1/cmtt/m/n/12 Mathlib.Topology.MetricSpace.C
auchy
[14]
Overfull \hbox (107.10156pt too wide) in paragraph at lines 1003--1006
[]\OT1/cmr/m/sc/12 Gap-8 \OT1/cmr/m/n/12 is closed un-der propo-si-tional close
-ness on the tar-get; this matches the \OT1/cmtt/m/n/12 OrderedField.WithApartn
ess
[15]
Overfull \hbox (25.36334pt too wide) in paragraph at lines 1024--1032
\OT1/cmr/m/n/12 bound on $\OMS/cmsy/m/n/12 j\OML/cmm/m/it/12 u\OMS/cmsy/m/n/12 
j$ \OT1/cmr/m/n/12 when $0 # \OML/cmm/m/it/12 u$\OT1/cmr/m/n/12 , not just an a
b-stract apart-ness wit-ness. In the ex-ist-ing \OT1/cmtt/m/n/12 Cubical.Algebr
a
[16]
Overfull \hbox (7.90811pt too wide) in paragraph at lines 1083--1087
[]\OT1/cmr/m/n/12 Provide a for-mal Lean shadow of ev-ery the-o-rem in Sec-tion
 []4[] via \OT1/cmtt/m/n/12 ComparisonLemmas.lean

Overfull \hbox (88.31212pt too wide) in paragraph at lines 1097--1102
\OT1/cmr/m/it/12 gram-ming\OT1/cmr/m/n/12 , JFP ver-sion avail-able at \OT1/cmt
t/m/n/12 staff.math.su.se/anders.mortberg/papers/cubicalagda2.pdf\OT1/cmr/m/n/1
2 . 

Overfull \hbox (3.13339pt too wide) in paragraph at lines 1102--1107
\OT1/cmr/m/it/12 tions of Math-e-mat-ics\OT1/cmr/m/n/12 . In-sti-tute for Ad-va
nced Study. \OT1/cmtt/m/n/12 homotopytypetheory.org/book/\OT1/cmr/m/n/12 .

Overfull \hbox (28.55835pt too wide) in paragraph at lines 1110--1114
\OT1/cmr/m/n/12 (HoTT/UF) with Agda.'' \OT1/cmtt/m/n/12 martinescardo.github.io
/HoTT-UF-in-Agda-Lecture-Notes/\OT1/cmr/m/n/12 . 

Overfull \hbox (34.7147pt too wide) in paragraph at lines 1114--1117
[]\OT1/cmr/m/n/12 The agda/cubical con-trib-u-tors (2017--2026). \OT1/cmr/m/it/
12 Cu-bi-cal Agda Li-brary\OT1/cmr/m/n/12 . \OT1/cmtt/m/n/12 github.com/agda/cu
bical\OT1/cmr/m/n/12 . 

Overfull \hbox (47.12367pt too wide) in paragraph at lines 1117--1120
[]\OT1/cmr/m/n/12 Riehl, E., & Shul-man, M. (2017). ``A Type The-ory for Syn-th
etic $\OMS/cmsy/m/n/12 1$\OT1/cmr/m/n/12 -Categories.'' arXiv:1705.07442. 

Overfull \hbox (58.07964pt too wide) in paragraph at lines 1134--1139
[]\OT1/cmr/m/n/12 The math-lib4 com-mu-nity (2017--2026). \OT1/cmr/m/it/12 Math
-lib4\OT1/cmr/m/n/12 . \OT1/cmtt/m/n/12 github.com/leanprover-community/mathlib
4\OT1/cmr/m/n/12 .

Overfull \hbox (97.88837pt too wide) in paragraph at lines 1134--1139
\OT1/cmr/m/n/12 In par-tic-u-lar \OT1/cmtt/m/n/12 Mathlib.Topology.MetricSpace.
Cauchy \OT1/cmr/m/n/12 and \OT1/cmtt/m/n/12 Mathlib.Analysis.SpecificLimits.Bas
ic\OT1/cmr/m/n/12 . 
[17] (/private/tmp/infra-cauchy-reals-review/infra-cauchy-reals.aux)

LaTeX Font Warning: Some font shapes were not available, defaults substituted.


LaTeX Warning: Label(s) may have changed. Rerun to get cross-references right.

 )
(see the transcript file for additional information)</usr/local/texlive/2026/te
xmf-dist/fonts/type1/public/amsfonts/cm/cmbx10.pfb></usr/local/texlive/2026/tex
mf-dist/fonts/type1/public/amsfonts/cm/cmbx12.pfb></usr/local/texlive/2026/texm
f-dist/fonts/type1/public/amsfonts/cm/cmcsc10.pfb></usr/local/texlive/2026/texm
f-dist/fonts/type1/public/amsfonts/cm/cmex10.pfb></usr/local/texlive/2026/texmf
-dist/fonts/type1/public/amsfonts/cm/cmitt10.pfb></usr/local/texlive/2026/texmf
-dist/fonts/type1/public/amsfonts/cm/cmmi10.pfb></usr/local/texlive/2026/texmf-
dist/fonts/type1/public/amsfonts/cm/cmmi12.pfb></usr/local/texlive/2026/texmf-d
ist/fonts/type1/public/amsfonts/cm/cmmi6.pfb></usr/local/texlive/2026/texmf-dis
t/fonts/type1/public/amsfonts/cm/cmmi8.pfb></usr/local/texlive/2026/texmf-dist/
fonts/type1/public/amsfonts/cm/cmr10.pfb></usr/local/texlive/2026/texmf-dist/fo
nts/type1/public/amsfonts/cm/cmr12.pfb></usr/local/texlive/2026/texmf-dist/font
s/type1/public/amsfonts/cm/cmr17.pfb></usr/local/texlive/2026/texmf-dist/fonts/
type1/public/amsfonts/cm/cmr6.pfb></usr/local/texlive/2026/texmf-dist/fonts/typ
e1/public/amsfonts/cm/cmr8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/
public/amsfonts/cm/cmss12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/p
ublic/amsfonts/cm/cmss8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pub
lic/amsfonts/cm/cmssbx10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pu
blic/amsfonts/cm/cmsy10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pub
lic/amsfonts/cm/cmsy6.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/publi
c/amsfonts/cm/cmsy8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/
amsfonts/cm/cmti10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/a
msfonts/cm/cmti12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/am
sfonts/cm/cmtt10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/ams
fonts/cm/cmtt12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsf
onts/symbols/msbm10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/
amsfonts/symbols/msbm7.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/publ
ic/cm-super/sfrm1095.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public
/cm-super/sfrm1200.pfb>
Output written on /private/tmp/infra-cauchy-reals-review/infra-cauchy-reals.pdf
 (17 pages, 371097 bytes).
Transcript written on /private/tmp/infra-cauchy-reals-review/infra-cauchy-reals
.log.
Latexmk: Getting log file '/private/tmp/infra-cauchy-reals-review/infra-cauchy-reals.log'
Latexmk: Examining '/private/tmp/infra-cauchy-reals-review/infra-cauchy-reals.fls'
Latexmk: Examining '/private/tmp/infra-cauchy-reals-review/infra-cauchy-reals.log'
Latexmk: References changed.
Latexmk: Log file says output to '/private/tmp/infra-cauchy-reals-review/infra-cauchy-reals.pdf'
Latexmk: applying rule 'pdflatex'...
Rule 'pdflatex':  Reasons for rerun
Changed files or newly in use/created:
  /private/tmp/infra-cauchy-reals-review/infra-cauchy-reals.aux
  /private/tmp/infra-cauchy-reals-review/infra-cauchy-reals.toc

------------
Run number 3 of rule 'pdflatex'
------------
------------
Running 'pdflatex  -interaction=nonstopmode -file-line-error -recorder -output-directory="/private/tmp/infra-cauchy-reals-review"  "/tmp/infra-cauchy-reals-review/infra-cauchy-reals.tex"'
------------
This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
(/tmp/infra-cauchy-reals-review/infra-cauchy-reals.tex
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/keyval.sty)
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/hyperref.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/iftex/iftex.sty)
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/etoolbox/etoolbox.sty)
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/geometry/geometry.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/iftex/ifvtex.sty))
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

) (/usr/local/texlive/2026/texmf-dist/tex/latex/listings/listings.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/listings/lstpatch.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/listings/lstmisc.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/listings/listings.cfg))
==> First Aid for listings.sty no longer applied!
    Expected:
        2024/09/23 1.10c (Carsten Heinz)
    but found:
        2025/11/14 1.11b (Carsten Heinz)
    so I'm assuming it got fixed.
(/usr/local/texlive/2026/texmf-dist/tex/latex/l3backend/l3backend-pdftex.def)
(/private/tmp/infra-cauchy-reals-review/infra-cauchy-reals.aux)
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
(/private/tmp/infra-cauchy-reals-review/infra-cauchy-reals.out)
(/private/tmp/infra-cauchy-reals-review/infra-cauchy-reals.out)
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd)
Overfull \hbox (13.76207pt too wide) in paragraph at lines 98--122
[]\OT1/cmr/m/n/10.95 The un-merged \OT1/cmtt/m/n/10.95 Cubical.HITs.CauchyReals
 \OT1/cmr/m/n/10.95 mod-ule of Booij and M^^?ortberg---originally
(/private/tmp/infra-cauchy-reals-review/infra-cauchy-reals.toc [1{/usr/local/te
xlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}{/usr/local/texlive/202
6/texmf-dist/fonts/enc/dvips/cm-super/cm-super-ts1.enc}] [2]) [3]
Overfull \hbox (4.8095pt too wide) in paragraph at lines 183--193
\OT1/cmr/m/n/12 (Sec-tion []6[]): mod-ule lay-out, de-pen-dency dec-la-ra-tion,
 backward-compatibility con-straints

Overfull \hbox (56.99327pt too wide) in paragraph at lines 183--193
\OT1/cmr/m/n/12 with the v0.7 re-lease line, nam-ing con-ven-tions match-ing th
e ex-ist-ing \OT1/cmtt/m/n/12 Cubical.HITs.SetQuotients
[4] [5]
Overfull \hbox (99.43166pt too wide) in paragraph at lines 364--373
\OT1/cmr/m/n/12 This sec-tion enu-mer-ates the nine con-crete lem-mas that the 
Booij--M^^?ortberg draft of \OT1/cmtt/m/n/12 Cubical.HITs.CauchyReals

LaTeX Font Warning: Font shape `OT1/cmr/bx/sc' undefined
(Font)              using `OT1/cmr/bx/n' instead on input line 375.

[6] [7]
Overfull \hbox (14.46208pt too wide) in paragraph at lines 534--541
\OT1/cmr/m/n/12 pat-tern when the in-duc-tion is writ-ten us-ing \OT1/cmtt/m/n/
12 recCauchy\OT1/cmr/m/n/12 -style com-bi-na-tors, as in the agda/cubical
[8] [9] [10]
Overfull \hbox (99.70326pt too wide) in paragraph at lines 747--753
\OT1/cmr/m/n/12 agda/cubical PR will use this stronger apart-ness, match-ing th
e ex-ist-ing \OT1/cmtt/m/n/12 Cubical.Algebra.Field.OrderedField
[11]
Overfull \hbox (17.5942pt too wide) in paragraph at lines 809--812
[]\OT1/cmr/m/n/12 Closeness al-ge-bra (\OT1/cmr/m/sc/12 Gap-1\OT1/cmr/m/n/12 --
\OT1/cmr/m/sc/12 Gap-3\OT1/cmr/m/n/12 ), re-cur-sion (\OT1/cmr/m/sc/12 Gap-

Overfull \hbox (8.6816pt too wide) in paragraph at lines 830--835
\OT1/cmr/m/n/12 The cu-bi-cal li-brary v0.7 re-lease line uses Agda 2.6.4. Our 
mod-ule uses only \OT1/cmtt/m/n/12 --safe --cubical\OT1/cmr/m/n/12 ,
[12]

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 872.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `\zeta' on input line 872.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 872.

[13]
Overfull \hbox (7.99583pt too wide) in paragraph at lines 920--923
[]\OT1/cmtt/m/n/12 Completion.agda\OT1/cmr/m/n/12 : the uni-ver-sal prop-erty (
\OT1/cmr/m/sc/12 Gap-8\OT1/cmr/m/n/12 ), con-di-tional on Cauchy-completeness

Overfull \hbox (81.33304pt too wide) in paragraph at lines 932--943
\OT1/cmr/m/n/12 A Lean 4 shadow lives in \OT1/cmtt/m/n/12 lean/InfraCauchyReals
.lean\OT1/cmr/m/n/12 , re-using \OT1/cmtt/m/n/12 Mathlib.Topology.MetricSpace.C
auchy
[14]
Overfull \hbox (107.10156pt too wide) in paragraph at lines 1003--1006
[]\OT1/cmr/m/sc/12 Gap-8 \OT1/cmr/m/n/12 is closed un-der propo-si-tional close
-ness on the tar-get; this matches the \OT1/cmtt/m/n/12 OrderedField.WithApartn
ess
[15]
Overfull \hbox (25.36334pt too wide) in paragraph at lines 1024--1032
\OT1/cmr/m/n/12 bound on $\OMS/cmsy/m/n/12 j\OML/cmm/m/it/12 u\OMS/cmsy/m/n/12 
j$ \OT1/cmr/m/n/12 when $0 # \OML/cmm/m/it/12 u$\OT1/cmr/m/n/12 , not just an a
b-stract apart-ness wit-ness. In the ex-ist-ing \OT1/cmtt/m/n/12 Cubical.Algebr
a
[16]
Overfull \hbox (7.90811pt too wide) in paragraph at lines 1083--1087
[]\OT1/cmr/m/n/12 Provide a for-mal Lean shadow of ev-ery the-o-rem in Sec-tion
 []4[] via \OT1/cmtt/m/n/12 ComparisonLemmas.lean

Overfull \hbox (88.31212pt too wide) in paragraph at lines 1097--1102
\OT1/cmr/m/it/12 gram-ming\OT1/cmr/m/n/12 , JFP ver-sion avail-able at \OT1/cmt
t/m/n/12 staff.math.su.se/anders.mortberg/papers/cubicalagda2.pdf\OT1/cmr/m/n/1
2 . 

Overfull \hbox (3.13339pt too wide) in paragraph at lines 1102--1107
\OT1/cmr/m/it/12 tions of Math-e-mat-ics\OT1/cmr/m/n/12 . In-sti-tute for Ad-va
nced Study. \OT1/cmtt/m/n/12 homotopytypetheory.org/book/\OT1/cmr/m/n/12 .

Overfull \hbox (28.55835pt too wide) in paragraph at lines 1110--1114
\OT1/cmr/m/n/12 (HoTT/UF) with Agda.'' \OT1/cmtt/m/n/12 martinescardo.github.io
/HoTT-UF-in-Agda-Lecture-Notes/\OT1/cmr/m/n/12 . 

Overfull \hbox (34.7147pt too wide) in paragraph at lines 1114--1117
[]\OT1/cmr/m/n/12 The agda/cubical con-trib-u-tors (2017--2026). \OT1/cmr/m/it/
12 Cu-bi-cal Agda Li-brary\OT1/cmr/m/n/12 . \OT1/cmtt/m/n/12 github.com/agda/cu
bical\OT1/cmr/m/n/12 . 

Overfull \hbox (47.12367pt too wide) in paragraph at lines 1117--1120
[]\OT1/cmr/m/n/12 Riehl, E., & Shul-man, M. (2017). ``A Type The-ory for Syn-th
etic $\OMS/cmsy/m/n/12 1$\OT1/cmr/m/n/12 -Categories.'' arXiv:1705.07442. 

Overfull \hbox (58.07964pt too wide) in paragraph at lines 1134--1139
[]\OT1/cmr/m/n/12 The math-lib4 com-mu-nity (2017--2026). \OT1/cmr/m/it/12 Math
-lib4\OT1/cmr/m/n/12 . \OT1/cmtt/m/n/12 github.com/leanprover-community/mathlib
4\OT1/cmr/m/n/12 .

Overfull \hbox (97.88837pt too wide) in paragraph at lines 1134--1139
\OT1/cmr/m/n/12 In par-tic-u-lar \OT1/cmtt/m/n/12 Mathlib.Topology.MetricSpace.
Cauchy \OT1/cmr/m/n/12 and \OT1/cmtt/m/n/12 Mathlib.Analysis.SpecificLimits.Bas
ic\OT1/cmr/m/n/12 . 
[17] (/private/tmp/infra-cauchy-reals-review/infra-cauchy-reals.aux)

LaTeX Font Warning: Some font shapes were not available, defaults substituted.

 )
(see the transcript file for additional information)</usr/local/texlive/2026/te
xmf-dist/fonts/type1/public/amsfonts/cm/cmbx10.pfb></usr/local/texlive/2026/tex
mf-dist/fonts/type1/public/amsfonts/cm/cmbx12.pfb></usr/local/texlive/2026/texm
f-dist/fonts/type1/public/amsfonts/cm/cmcsc10.pfb></usr/local/texlive/2026/texm
f-dist/fonts/type1/public/amsfonts/cm/cmex10.pfb></usr/local/texlive/2026/texmf
-dist/fonts/type1/public/amsfonts/cm/cmitt10.pfb></usr/local/texlive/2026/texmf
-dist/fonts/type1/public/amsfonts/cm/cmmi10.pfb></usr/local/texlive/2026/texmf-
dist/fonts/type1/public/amsfonts/cm/cmmi12.pfb></usr/local/texlive/2026/texmf-d
ist/fonts/type1/public/amsfonts/cm/cmmi6.pfb></usr/local/texlive/2026/texmf-dis
t/fonts/type1/public/amsfonts/cm/cmmi8.pfb></usr/local/texlive/2026/texmf-dist/
fonts/type1/public/amsfonts/cm/cmr10.pfb></usr/local/texlive/2026/texmf-dist/fo
nts/type1/public/amsfonts/cm/cmr12.pfb></usr/local/texlive/2026/texmf-dist/font
s/type1/public/amsfonts/cm/cmr17.pfb></usr/local/texlive/2026/texmf-dist/fonts/
type1/public/amsfonts/cm/cmr6.pfb></usr/local/texlive/2026/texmf-dist/fonts/typ
e1/public/amsfonts/cm/cmr8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/
public/amsfonts/cm/cmss12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/p
ublic/amsfonts/cm/cmss8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pub
lic/amsfonts/cm/cmssbx10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pu
blic/amsfonts/cm/cmsy10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pub
lic/amsfonts/cm/cmsy6.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/publi
c/amsfonts/cm/cmsy8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/
amsfonts/cm/cmti10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/a
msfonts/cm/cmti12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/am
sfonts/cm/cmtt10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/ams
fonts/cm/cmtt12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsf
onts/symbols/msbm10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/
amsfonts/symbols/msbm7.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/publ
ic/cm-super/sfrm1095.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public
/cm-super/sfrm1200.pfb>
Output written on /private/tmp/infra-cauchy-reals-review/infra-cauchy-reals.pdf
 (17 pages, 371098 bytes).
Transcript written on /private/tmp/infra-cauchy-reals-review/infra-cauchy-reals
.log.
Latexmk: Getting log file '/private/tmp/infra-cauchy-reals-review/infra-cauchy-reals.log'
Latexmk: Examining '/private/tmp/infra-cauchy-reals-review/infra-cauchy-reals.fls'
Latexmk: Examining '/private/tmp/infra-cauchy-reals-review/infra-cauchy-reals.log'
Latexmk: Log file says output to '/private/tmp/infra-cauchy-reals-review/infra-cauchy-reals.pdf'
Latexmk: All targets (/private/tmp/infra-cauchy-reals-review/infra-cauchy-reals.pdf) are up-to-date


codex
After bypassing the `\lim` collision in a temp copy, the document reaches PDF generation. The remaining problems are mostly overfull lines, one PDF bookmark warning, a font substitution caused by bold small caps, and legacy `everypage` usage.
exec
/usr/local/bin/zsh -lc 'rg -n "(Overfull|Underfull|Warning|undefined|LaTeX Error|Token not allowed|Font shape)" /tmp/infra-cauchy-reals-review/infra-cauchy-reals.log' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
623:Package everypage Warning: Functionality similar to this package has recently
629:Package everypage Warning: You appear to be running a version of LaTeX
774:Overfull \hbox (13.76207pt too wide) in paragraph at lines 98--122
788:Overfull \hbox (4.8095pt too wide) in paragraph at lines 183--193
794:Overfull \hbox (56.99327pt too wide) in paragraph at lines 183--193
800:Overfull \hbox (99.43166pt too wide) in paragraph at lines 364--373
806:LaTeX Font Warning: Font shape `OT1/cmr/bx/sc' undefined
810:Overfull \hbox (14.46208pt too wide) in paragraph at lines 534--541
816:Overfull \hbox (99.70326pt too wide) in paragraph at lines 747--753
822:LaTeX Font Info:    Font shape `OT1/cmtt/bx/n' in size <12> not available
823:(Font)              Font shape `OT1/cmtt/m/n' tried instead on input line 806.
825:Overfull \hbox (17.5942pt too wide) in paragraph at lines 809--812
831:Overfull \hbox (8.6816pt too wide) in paragraph at lines 830--835
838:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
842:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
846:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
850:Overfull \hbox (7.99583pt too wide) in paragraph at lines 920--923
856:Overfull \hbox (81.33304pt too wide) in paragraph at lines 932--943
863:Overfull \hbox (107.10156pt too wide) in paragraph at lines 1003--1006
870:Overfull \hbox (25.36334pt too wide) in paragraph at lines 1024--1032
878:Overfull \hbox (7.90811pt too wide) in paragraph at lines 1083--1087
884:Overfull \hbox (88.31212pt too wide) in paragraph at lines 1097--1102
891:Overfull \hbox (3.13339pt too wide) in paragraph at lines 1102--1107
897:Overfull \hbox (28.55835pt too wide) in paragraph at lines 1110--1114
903:Overfull \hbox (34.7147pt too wide) in paragraph at lines 1114--1117
910:Overfull \hbox (47.12367pt too wide) in paragraph at lines 1117--1120
916:Overfull \hbox (58.07964pt too wide) in paragraph at lines 1134--1139
923:Overfull \hbox (97.88837pt too wide) in paragraph at lines 1134--1139
936:LaTeX Font Warning: Some font shapes were not available, defaults substituted.

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/infra-cauchy-reals.tex | sed -n '68,84p;90,124p;178,193p;360,380p;528,542p;744,754p;804,836p;868,876p;916,943p;1000,1008p;1024,1032p;1080,1139p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
    68	\newcommand{\Rc}{\mathbb{R}_c}
    69	\newcommand{\Q}{\mathbb{Q}}
    70	\newcommand{\N}{\mathbb{N}}
    71	\newcommand{\Qpos}{\Q^{+}}
    72	\newcommand{\close}[1]{\sim_{#1}}
    73	\newcommand{\Path}{\mathsf{Path}}
    74	\newcommand{\Type}{\mathcal{U}}
    75	\newcommand{\isSet}{\mathsf{isSet}}
    76	\newcommand{\rat}{\mathsf{rat}}
    77	\newcommand{\lim}{\mathsf{lim}}
    78	\newcommand{\eq}{\mathsf{eq}}
    79	\newcommand{\TODO}{\textsf{\textbf{TODO}}}
    80	
    81	% --- Title and author ---
    82	\title{Cross-Cutting Infrastructure II:\\
    83	Completing \texttt{Cubical.HITs.CauchyReals}\\
    84	\large From Formulation to Formal Proof}
    90	\texttt{research@yonedaai.com} $\cdot$ \url{https://yonedaai.com}}
    91	
    92	\date{05 May 2026}
    93	
    94	\begin{document}
    95	\maketitle
    96	
    97	\begin{abstract}
    98	The unmerged \texttt{Cubical.HITs.CauchyReals} module of Booij and
    99	M\"ortberg---originally developed alongside the higher
   100	inductive--inductive type (HIIT) presentation of the constructive
   101	Cauchy reals in the HoTT Book \S 11.3 and Booij's 2020 thesis
   102	\emph{Analysis in Univalent Type Theory}---is the single most
   103	load-bearing piece of missing infrastructure in the
   104	\emph{HoTT--Riemann Hypothesis} programme.  Without it, both Volume
   105	III's OQ1 (coalgebraic $\zeta(2k)$ contractibility) and OQ2
   106	(analytic continuation) cannot be expressed in Cubical Agda.  This
   107	paper documents which lemmas Booij--M\"ortberg left incomplete, gives
   108	explicit constructive proofs for each, and presents the engineering
   109	plan for upstreaming the completed module to \texttt{agda/cubical}.
   110	We identify nine concrete gaps (\textsc{Gap-1}--\textsc{Gap-9}),
   111	prove the seven that admit purely constructive arguments, and reduce
   112	the remaining two (multiplicative inverse on the apartness-positive
   113	locus; the L\"ob-style universal property under propositional
   114	truncation) to lemmas that hold modulo a precisely stated
   115	\emph{Cauchy-completeness assumption} on the target structure.  A
   116	runnable Haskell prototype, a Cubical Agda skeleton type-checking
   117	under \texttt{--safe --cubical}, and a Lean 4 / Mathlib shadow
   118	accompany the proofs.  The deliverable unblocks two of the three
   119	primary Volume IV research targets (OQ1 and the OQ2 prerequisite
   120	for OQ1's analytic-continuation pathway) and provides the
   121	infrastructure that Volume V's analytic-Langlands work will inherit.
   122	\end{abstract}
   123	
   124	\tableofcontents
   178	and discuss how Booij's thesis, Mart\'in Escard\'o's HoTT/UF
   179	lecture notes, and the more recent ``Automating Boundary Filling
   180	in Cubical Agda'' (Dor\'e--Cavallo--M\"ortberg, FSCD 2024) bear on
   181	each.
   182	
   183	\item \textbf{Engineering the upstream.}  We present the
   184	\texttt{agda/cubical} pull-request strategy
   185	(\Cref{sec:upstream}): module layout, dependency declaration,
   186	backward-compatibility constraints with the v0.7 release line,
   187	naming conventions matching the existing
   188	\texttt{Cubical.HITs.SetQuotients} family, and a triage of which
   189	of the nine gaps must be in the first PR versus which can be
   190	deferred to a follow-up.  We also describe a fallback
   191	``standalone library'' deployment, importable from OQ1's
   192	namespace, in case the upstream PR is rejected or stalls again.
   193	\end{enumerate}
   360	relates to Booij's Theorem~9.4.6.
   361	
   362	\section{The nine gaps}\label{sec:gaps}
   363	
   364	This section enumerates the nine concrete lemmas that the
   365	Booij--M\"ortberg draft of \texttt{Cubical.HITs.CauchyReals} left
   366	incomplete (as \texttt{postulate}, \texttt{?}, or unfinished
   367	\texttt{rec}-clauses).  Our reconstruction draws on Booij's thesis
   368	Chapters~5--6, the corresponding section of the HoTT Book, and
   369	Volume II Part II (\texttt{cubical-hiit-cauchy.tex}) of the
   370	present programme.  Each gap is named (\textsc{Gap-N}), stated in
   371	plain English, and given an Agda-style type signature
   372	(rendered in mathematical notation here for compactness).
   373	
   374	\begin{description}
   375	\item[\textsc{Gap-1} (Closeness symmetry)]
   376	\hfill\\
   377	Statement.  $\Pi_{\varepsilon}\, \Pi_{u,v}\,
   378	u \close{\varepsilon} v \to v \close{\varepsilon} u$.
   379	\\ Status in draft.  Proved for $\rat\rat$ and $\rat\lim$ cases;
   380	the $\lim\lim$ case had a hole.
   528	$(\varepsilon - \alpha_1 - \alpha_2) + (\alpha_2 + \beta_1) + (\delta - \beta_1 - \beta_2)
   529	= \varepsilon + \delta - \alpha_1 - \beta_2 = (\varepsilon + \delta) - \gamma_1 - \gamma_2$,
   530	which is the goal.
   531	\end{proof}
   532	
   533	\begin{remark}[Well-foundedness of the HIIT induction]
   534	The double induction in the proof of \Cref{prop:gap2} is
   535	well-founded because the HIIT closeness relation is generated by
   536	constructor-strictly-smaller arguments in each clause.  Cubical
   537	Agda's termination checker accepts this pattern when the
   538	induction is written using \texttt{recCauchy}-style
   539	combinators, as in the agda/cubical \texttt{HITs.SetQuotients}
   540	module.  We implement this convention in our submitted module.
   541	\end{remark}
   542	
   744	\end{proof}
   745	
   746	\begin{remark}[Cubical Agda's stance]
   747	The cubical Agda library does not assume Markov's principle.
   748	Booij's thesis (Theorem~6.5.4) gives the apartness-positive
   749	construction with the $\Qpos$-uniform lower bound built into the
   750	definition of apartness; this is what we use.  The agda/cubical
   751	PR will use this stronger apartness, matching the existing
   752	\texttt{Cubical.Algebra.Field.OrderedField} interface.
   753	\end{remark}
   754	
   804	namespace:
   805	\begin{description}
   806	\item[\texttt{Cubical.HITs.CauchyReals.Base}]
   807	  The HIIT, closeness, $\mathsf{trunc}_{\Rc}$.
   808	\item[\texttt{Cubical.HITs.CauchyReals.Properties}]
   809	  Closeness algebra (\textsc{Gap-1}--\textsc{Gap-3}),
   810	  recursion (\textsc{Gap-6}), order propositionality
   811	  (\textsc{Gap-7}), set-quotient equivalence (\textsc{Gap-9}).
   812	\item[\texttt{Cubical.HITs.CauchyReals.Arithmetic}]
   813	  Arithmetic (\textsc{Gap-5}), inverse (\textsc{Gap-4}),
   814	  universal property (\textsc{Gap-8}).  We use the suffix
   815	  \texttt{.Arithmetic} rather than \texttt{.Field} to align with
   816	  the existing convention in
   817	  \texttt{Cubical.HITs.SetQuotients} family modules, where
   818	  arithmetic-style content lives under
   819	  \texttt{.Arithmetic} or remains in \texttt{.Properties}.  An
   820	  alias \texttt{Cubical.HITs.CauchyReals.Field} is provided as a
   821	  re-export for downstream importers that prefer the
   822	  field-theoretic terminology.
   823	\end{description}
   824	This mirrors the existing \texttt{Cubical.HITs.SetQuotients}
   825	family.  Cross-module imports are minimal; the \texttt{Field}
   826	module depends on \texttt{Properties}, which depends only on
   827	\texttt{Base}.
   828	
   829	\subsection{Compatibility constraints}
   830	The cubical library v0.7 release line uses Agda 2.6.4.  Our
   831	module uses only \texttt{--safe --cubical}, no
   832	\texttt{postulate}, no \texttt{rewrite}, and no
   833	\texttt{TERMINATING} pragmas.  HIIT recursion is via the
   834	standard \texttt{recCauchy}/\texttt{elimCauchy} convention.
   835	
   836	The \texttt{--safe} flag is important because OQ1's Cubical
   868	serves as a runtime oracle.
   869	
   870	\section{Downstream consumers}\label{sec:downstream}
   871	
   872	\subsection{OQ1 (cubical $\zeta$): contractibility}
   873	The contractibility theorem
   874	\[
   875	  \mathsf{isContr}\,\Sigma_{x : \nu F_b / {\sim}}\, P_{\zeta(2k)}(x)
   876	\]
   916	\texttt{agda/infra-cauchy-reals/}:
   917	\begin{itemize}
   918	\item \texttt{CauchyReals.agda}: the HIIT and closeness, with
   919	\texttt{rat}, \texttt{lim}, \texttt{eq}, \texttt{trunc}.
   920	\item \texttt{Completion.agda}: the universal property
   921	(\textsc{Gap-8}), conditional on Cauchy-completeness of the
   922	target.
   923	\item \texttt{Properties.agda}: the closeness algebra
   924	(\textsc{Gap-1}--\textsc{Gap-3}), recursion (\textsc{Gap-6}),
   925	order propositionality (\textsc{Gap-7}).
   926	\end{itemize}
   927	Each module type-checks under \texttt{--safe --cubical}.  The
   928	two harder gaps are flagged as \texttt{-- TODO} with precise
   929	references to \Cref{thm:gap4,thm:gap8} in this paper.
   930	
   931	\subsection{Lean shadow}\label{sec:lean-shadow}
   932	A Lean 4 shadow lives in \texttt{lean/InfraCauchyReals.lean},
   933	re-using \texttt{Mathlib.Topology.MetricSpace.Cauchy} and
   934	\texttt{Mathlib.Analysis.SpecificLimits.Basic}.  In Lean the
   935	HIIT presentation is not available; we instead use the
   936	classical \emph{Cauchy sequence quotient} construction (Mathlib
   937	already has this as \texttt{CauchySeq.toReal}), and prove the
   938	Lean analogue of \Cref{thm:gap8} by appeal to the universal
   939	property of $\mathbb{R}$ as the metric completion of $\Q$.
   940	The shadow is a sanity check: any theorem we prove in Cubical
   941	Agda that has a classical analogue should have a corresponding
   942	Lean theorem; the shadow is the place where we record those.
   943	
  1000	\item \textsc{Gap-4} is closed under apartness-with-lower-bound,
  1001	matching Booij's thesis treatment; it is not closed in full
  1002	generality (would require Markov).
  1003	\item \textsc{Gap-8} is closed under propositional closeness on
  1004	the target; this matches the
  1005	\texttt{OrderedField.WithApartness} interface.
  1006	\item The agda/cubical PR is drafted but not submitted (the PR
  1007	process requires a maintainer review cycle of weeks to
  1008	months); we maintain the module in the project repository in
  1024	\paragraph{Markov / lower-bound apartness.}  Our \textsc{Gap-4}
  1025	solution requires a $\Qpos$-uniform lower bound on
  1026	$|u|$ when $0 \mathrel{\#} u$, not just an abstract apartness
  1027	witness.  In the existing \texttt{Cubical.Algebra} setup this
  1028	is automatic from how apartness is recorded; it is fully
  1029	constructive.  However, if a future user defines apartness
  1030	without the lower bound, our inverse will not apply.  We
  1031	document this in the module's leading comment.
  1032	
  1080	extraction of a positive rational lower bound on $|u|$
  1081	(cf.\ Bishop and Bridges, \emph{Constructive Analysis},
  1082	Chapter~2).
  1083	\item Provide a formal Lean shadow of every theorem in
  1084	\Cref{sec:proofs} via \texttt{ComparisonLemmas.lean} from
  1085	\texttt{infra-comparison-lemmas} (the sister Volume IV
  1086	infrastructure paper).
  1087	\end{enumerate}
  1088	
  1089	\section*{References}
  1090	\addcontentsline{toc}{section}{References}
  1091	
  1092	\begin{description}
  1093	\item[\textnormal{[1]}] Booij, A.~B.\ (2020).
  1094	  \emph{Analysis in Univalent Type Theory}.  PhD thesis,
  1095	  University of Birmingham.
  1096	  \texttt{ncatlab.org/nlab/files/Booij-AnalysisInUF.pdf}.
  1097	\item[\textnormal{[2]}] M\"ortberg, A., \& Vezzosi, A.\ (2019).
  1098	  ``Cubical Agda: A Dependently Typed Programming Language with
  1099	  Univalence and Higher Inductive Types.''  \emph{Journal of
  1100	  Functional Programming}, JFP version available at
  1101	  \texttt{staff.math.su.se/anders.mortberg/papers/cubicalagda2.pdf}.
  1102	\item[\textnormal{[3]}] The Univalent Foundations Program (2013).
  1103	  \emph{Homotopy Type Theory: Univalent Foundations of
  1104	  Mathematics}.  Institute for Advanced Study.
  1105	  \texttt{homotopytypetheory.org/book/}.  Section~11.3 gives the
  1106	  HIIT specification of $\Rc$.
  1107	\item[\textnormal{[4]}] Dor\'e, M., Cavallo, E., \& M\"ortberg, A.\
  1108	  (2024). ``Automating Boundary Filling in Cubical Agda.''
  1109	  \emph{FSCD 2024}.  arXiv:2402.12169.
  1110	\item[\textnormal{[5]}] Escard\'o, M.\ (2024).
  1111	  ``Introduction to Homotopy Type Theory and Univalent
  1112	  Foundations (HoTT/UF) with Agda.''
  1113	  \texttt{martinescardo.github.io/HoTT-UF-in-Agda-Lecture-Notes/}.
  1114	\item[\textnormal{[6]}] The agda/cubical contributors (2017--2026).
  1115	  \emph{Cubical Agda Library}.
  1116	  \texttt{github.com/agda/cubical}.
  1117	\item[\textnormal{[7]}] Riehl, E., \& Shulman, M.\ (2017).
  1118	  ``A Type Theory for Synthetic $\infty$-Categories.''
  1119	  arXiv:1705.07442.
  1120	\item[\textnormal{[8]}] Long, M.\ et al.\ (2026).
  1121	  \emph{HoTT--Riemann Hypothesis Programme, Volume II Part II:
  1122	  Cubical HIIT Cauchy reals}.  YonedaAI Research Collective.
  1123	\item[\textnormal{[9]}] Long, M.\ et al.\ (2026).
  1124	  \emph{HoTT--Riemann Hypothesis Programme, Volume III: Open
  1125	  Question 1 (Coalgebraic $\zeta(2k)$)}.  YonedaAI Research
  1126	  Collective.
  1127	\item[\textnormal{[10]}] Long, M.\ et al.\ (2026).
  1128	  \emph{HoTT--Riemann Hypothesis Programme, Volume III: Open
  1129	  Question 2 (Cubical analytic continuation)}.  YonedaAI
  1130	  Research Collective.
  1131	\item[\textnormal{[11]}] LIPIcs.ITP.2025.17.
  1132	  ``Formalising Inductive and Coinductive Containers.''
  1133	  \emph{ITP 2025}.  drops.dagstuhl.de.
  1134	\item[\textnormal{[12]}] The mathlib4 community (2017--2026).
  1135	  \emph{Mathlib4}.
  1136	  \texttt{github.com/leanprover-community/mathlib4}.
  1137	  In particular \texttt{Mathlib.Topology.MetricSpace.Cauchy}
  1138	  and \texttt{Mathlib.Analysis.SpecificLimits.Basic}.
  1139	\end{description}

exec
/usr/local/bin/zsh -lc "rg -n '\\\\textsc\\{Gap-|\\\\subsection\\{.*\\"'$|'"\\\\paragraph\\{.*\\"'$|texttt'"\\{[A-Za-z0-9_.-]{24,}\\}|https?://|[A-Za-z0-9_.-]{32,}' papers/latex/infra-cauchy-reals.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
83:Completing \texttt{Cubical.HITs.CauchyReals}\\
90:\texttt{research@yonedaai.com} $\cdot$ \url{https://yonedaai.com}}
98:The unmerged \texttt{Cubical.HITs.CauchyReals} module of Booij and
110:We identify nine concrete gaps (\textsc{Gap-1}--\textsc{Gap-9}),
136:module}: \texttt{Cubical.HITs.CauchyReals}.  This module was
168:\item \textbf{Close the gaps.}  Of the nine, seven (\textsc{Gap-1},
169:\textsc{Gap-2}, \textsc{Gap-3}, \textsc{Gap-5}, \textsc{Gap-6},
170:\textsc{Gap-7}, \textsc{Gap-9}) admit purely constructive proofs in
172:(\textsc{Gap-4}, \textsc{Gap-8}) are subtler: \textsc{Gap-4}
175:and \textsc{Gap-8} (universal property under propositional
188:\texttt{Cubical.HITs.SetQuotients} family, and a triage of which
196:The mathematical content of \texttt{Cubical.HITs.CauchyReals} is
303:incomplete (\textsc{Gap-1}--\textsc{Gap-3}, see \Cref{sec:gaps}).
329:the prototype, \S\ref{sec:prototype}); this is \textsc{Gap-5}.
334:$\{u : \Rc \mid 0 \mathrel{\#} u\}$ (\textsc{Gap-4}).
357:This is \textsc{Gap-8} in the Booij--M\"ortberg gap list; see
365:Booij--M\"ortberg draft of \texttt{Cubical.HITs.CauchyReals} left
370:present programme.  Each gap is named (\textsc{Gap-N}), stated in
375:\item[\textsc{Gap-1} (Closeness symmetry)]
382:\item[\textsc{Gap-2} (Triangle inequality)]
389:\item[\textsc{Gap-3} (Monotonicity / round closeness)]
397:\item[\textsc{Gap-4} (Multiplicative inverse on the apart-from-zero locus)]
406:\item[\textsc{Gap-5} (Lipschitz multiplication preserves Cauchy)]
414:\item[\textsc{Gap-6} (Set-truncation eliminator)]
424:\item[\textsc{Gap-7} (Order is propositional)]
431:\item[\textsc{Gap-8} (Universal Cauchy completion)]
438:\item[\textsc{Gap-9} (Compatibility with set quotient of Cauchy sequences)]
447:are arithmetic budget management; \textsc{Gap-6} and
448:\textsc{Gap-7} are h-level hygiene; \textsc{Gap-8} is the
449:universal property; and \textsc{Gap-9} is the consistency check
451:seven of these (everything except \textsc{Gap-4} and
452:\textsc{Gap-8}) by direct constructive arguments.
456:\subsection{\textsc{Gap-1}: closeness symmetry}
490:\subsection{\textsc{Gap-2}: triangle inequality}
502:$4 \times 4$ matrix of clauses-of-the-closeness-relation, of
543:\subsection{\textsc{Gap-3}: monotonicity and round closeness}
586:\subsection{\textsc{Gap-5}: Lipschitz multiplication preserves Cauchy}
629:\subsection{\textsc{Gap-6}: set-truncation eliminator}
655:\subsection{\textsc{Gap-7}: order is propositional}
681:\subsection{\textsc{Gap-9}: equivalence with set-quotient presentation}
710:\subsection{\textsc{Gap-4}: multiplicative inverse}
752:\texttt{Cubical.Algebra.Field.OrderedField} interface.
755:\subsection{\textsc{Gap-8}: universal property}
806:\item[\texttt{Cubical.HITs.CauchyReals.Base}]
808:\item[\texttt{Cubical.HITs.CauchyReals.Properties}]
809:  Closeness algebra (\textsc{Gap-1}--\textsc{Gap-3}),
810:  recursion (\textsc{Gap-6}), order propositionality
811:  (\textsc{Gap-7}), set-quotient equivalence (\textsc{Gap-9}).
812:\item[\texttt{Cubical.HITs.CauchyReals.Arithmetic}]
813:  Arithmetic (\textsc{Gap-5}), inverse (\textsc{Gap-4}),
814:  universal property (\textsc{Gap-8}).  We use the suffix
817:  \texttt{Cubical.HITs.SetQuotients} family modules, where
820:  alias \texttt{Cubical.HITs.CauchyReals.Field} is provided as a
824:This mirrors the existing \texttt{Cubical.HITs.SetQuotients}
841:The first PR contains \textsc{Gap-1}--\textsc{Gap-3},
842:\textsc{Gap-5}--\textsc{Gap-7}, and \textsc{Gap-9}---the seven
843:``easy'' gaps---together with the HIIT itself.  \textsc{Gap-4}
844:and \textsc{Gap-8} are deferred to a second PR, because they
846:\texttt{Cubical.Algebra.OrderedField.WithApartness} that the
851:\texttt{hott-riemann-hypothesis-vol4} repository, importable
861:\texttt{Cubical.HITs.CauchyReals.Examples} that constructs
872:\subsection{OQ1 (cubical $\zeta$): contractibility}
881:of $\Rc$ (\textsc{Gap-8}), this equivalence is not available;
884:\textsc{Gap-8}, the OQ1 contractibility argument unfolds as
907:(\textsc{Gap-1}--\textsc{Gap-3}) generalises verbatim, because
921:(\textsc{Gap-8}), conditional on Cauchy-completeness of the
924:(\textsc{Gap-1}--\textsc{Gap-3}), recursion (\textsc{Gap-6}),
925:order propositionality (\textsc{Gap-7}).
933:re-using \texttt{Mathlib.Topology.MetricSpace.Cauchy} and
934:\texttt{Mathlib.Analysis.SpecificLimits.Basic}.  In Lean the
953:closeness algebra (\textsc{Gap-1}--\textsc{Gap-3}) and the
968:\textsc{Gap-4} (a partial inverse function with explicit
969:positive lower-bound argument) and \textsc{Gap-9} (the
1000:\item \textsc{Gap-4} is closed under apartness-with-lower-bound,
1003:\item \textsc{Gap-8} is closed under propositional closeness on
1005:\texttt{OrderedField.WithApartness} interface.
1024:\paragraph{Markov / lower-bound apartness.}  Our \textsc{Gap-4}
1045:\texttt{Cubical.HITs.CauchyReals}, closed seven of them by
1070:\item Extend the universal property (\textsc{Gap-8}) to the
1074:\textsc{Gap-4} with a fully constructive lower-bound
1137:  In particular \texttt{Mathlib.Topology.MetricSpace.Cauchy}
1138:  and \texttt{Mathlib.Analysis.SpecificLimits.Basic}.

exec
/usr/local/bin/zsh -lc "rg -n '\\\\lim\\b' papers/latex/infra-cauchy-reals.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
77:\newcommand{\lim}{\mathsf{lim}}
242:  \lim &: \Pi_{x : \Qpos \to \Rc}\,
264:  \rat(q) \close{\varepsilon} \lim(y, c)
268:  \lim(x, c) \close{\varepsilon} \rat(q)
272:  \lim(x, c_x) \close{\varepsilon} \lim(y, c_y)
379:\\ Status in draft.  Proved for $\rat\rat$ and $\rat\lim$ cases;
380:the $\lim\lim$ case had a hole.
387:$\lim\lim\lim$ case requiring a triple budget split.
417:by recursion on the constructors $\rat, \lim$ alone, provided
435:inputs; the $\lim$ case and the uniqueness clause were
472:\emph{Case $\rat(q) \close{\varepsilon} \lim(y, c)$.}  By
476:strictly before $\lim(y, c)$ in the HIIT well-founded order
479:exactly the unfolding of $\lim(y, c) \close{\varepsilon} \rat(q)$.
481:\emph{Case $\lim(x, c_x) \close{\varepsilon} \lim(y, c_y)$.}  By
487:of $\lim(y, c_y) \close{\varepsilon} \lim(x, c_x)$.
500:triple $(\rat/\lim, \rat/\lim, \rat/\lim)$ of constructors of
504:non-vacuous.  We treat the most delicate case, $\lim\lim\lim$,
508:\emph{Case $\lim(x, c_x) \close{\varepsilon} \lim(y, c_y)$ and
509:$\lim(y, c_y) \close{\delta} \lim(z, c_z)$.}  Unfolding gives
576:\emph{Case $\rat(q) \close{\varepsilon} \lim(y, c)$.}  The
581:$\rat(q) \close{\delta} \lim(y, c)$.
632:For every h-set $A$ and every triple $(f_{\rat}, f_{\lim}, f_{\eq})$ of clauses
635:  f_{\lim} &: (g : \Qpos \to A) \to (\mathsf{IsCauchy}_{A}(g)) \to A, \\
639:$f(\lim(x, c)) = f_{\lim}(\hat{x}, \hat{c})$, where
646:$\rat, \lim, \eq, \mathsf{trunc}_{\Rc}$, and the recursion
692:$\Phi([(x, c)]) := \lim(\rat \circ x, c')$ where $c'$ is the
698:  \item $\Psi(\lim(x, c)) := [(x_q, c_q)]$, where
769:  \hat{\iota}(\lim(x, c)) &:= \mathsf{lim}_F(\hat{\iota} \circ x, \hat{c}),
786:homomorphism extending $\iota$) and agrees on $\lim$ inputs by

codex
Reviewed with `latexmk`. The source currently fails before producing a PDF.

**Issues**

1. `papers/latex/infra-cauchy-reals.tex:77` defines `\lim` with `\newcommand`, but `\lim` is already a LaTeX math operator. This is a fatal compile error.
   Fix: rename the constructor macro, e.g. `\newcommand{\rclim}{\mathsf{lim}}`, then replace constructor uses of `\lim` at lines 242, 264, 268, 272, 379, 380, 387, 417, 435, 472, 476, 479, 481, 487, 500, 504, 508, 509, 576, 581, 639, 646, 692, 698, 786. Keep real limit notation free to use LaTeX’s built-in `\lim`.

2. `papers/latex/infra-cauchy-reals.tex:21` / `:51` uses legacy `everypage`; TeX Live 2026 warns that breakage may occur.
   Fix: remove `\usepackage{everypage}` and replace `\AddEverypageHook{...}` with the LaTeX kernel hook, e.g. `\AddToHook{shipout/foreground}{...}` with the same page-1 guard.

3. `papers/latex/infra-cauchy-reals.tex:375` triggers a font substitution warning: `\textsc` is being requested inside bold `description` labels, producing unavailable bold small caps.
   Fix: make description labels normal weight, e.g. `\item[\normalfont\textsc{Gap-1} ...]`, or use `enumitem` with `\begin{description}[font=\normalfont]`.

4. `papers/latex/infra-cauchy-reals.tex:872` has math in a section heading, causing hyperref PDF bookmark warnings for `$...$` and `\zeta`.
   Fix: use an optional PDF-safe title or `\texorpdfstring`, e.g. `\subsection[OQ1 cubical zeta: contractibility]{OQ1 (cubical \texorpdfstring{$\zeta$}{zeta}): contractibility}`.

5. Overfull boxes remain after bypassing the compile blocker. Fix long code/module/URL runs with `\path{...}` or `\url{...}`, and consider `\usepackage{microtype}` plus targeted rewrites. Affected ranges:
   `98--122`, `183--193`, `364--373`, `534--541`, `747--753`, `809--812`, `830--835`, `920--923`, `932--943`, `1003--1006`, `1024--1032`, `1083--1087`, `1097--1102`, `1102--1107`, `1110--1114`, `1114--1117`, `1117--1120`, `1134--1139`.

6. `papers/latex/infra-cauchy-reals.tex:1096`, `1101`, `1105`, `1113`, `1116`, `1136--1138` typeset URLs and long library paths with `\texttt`, which contributes to the reference-section overfull boxes.
   Fix: use `\url{...}` for URLs and `\path{Mathlib.Topology.MetricSpace.Cauchy}` / `\path{Mathlib.Analysis.SpecificLimits.Basic}` for long code paths.

No missing package errors found on this TeX Live 2026 install. No unresolved cross-references remained after the `\lim` blocker was bypassed and LaTeX was rerun.

VERDICT: NEEDS_FIX
2026-05-06T03:01:41.342675Z ERROR codex_core::session: failed to record rollout items: thread 019dfb39-f87e-79f2-963c-98de27e06103 not found
tokens used
89,533
Reviewed with `latexmk`. The source currently fails before producing a PDF.

**Issues**

1. `papers/latex/infra-cauchy-reals.tex:77` defines `\lim` with `\newcommand`, but `\lim` is already a LaTeX math operator. This is a fatal compile error.
   Fix: rename the constructor macro, e.g. `\newcommand{\rclim}{\mathsf{lim}}`, then replace constructor uses of `\lim` at lines 242, 264, 268, 272, 379, 380, 387, 417, 435, 472, 476, 479, 481, 487, 500, 504, 508, 509, 576, 581, 639, 646, 692, 698, 786. Keep real limit notation free to use LaTeX’s built-in `\lim`.

2. `papers/latex/infra-cauchy-reals.tex:21` / `:51` uses legacy `everypage`; TeX Live 2026 warns that breakage may occur.
   Fix: remove `\usepackage{everypage}` and replace `\AddEverypageHook{...}` with the LaTeX kernel hook, e.g. `\AddToHook{shipout/foreground}{...}` with the same page-1 guard.

3. `papers/latex/infra-cauchy-reals.tex:375` triggers a font substitution warning: `\textsc` is being requested inside bold `description` labels, producing unavailable bold small caps.
   Fix: make description labels normal weight, e.g. `\item[\normalfont\textsc{Gap-1} ...]`, or use `enumitem` with `\begin{description}[font=\normalfont]`.

4. `papers/latex/infra-cauchy-reals.tex:872` has math in a section heading, causing hyperref PDF bookmark warnings for `$...$` and `\zeta`.
   Fix: use an optional PDF-safe title or `\texorpdfstring`, e.g. `\subsection[OQ1 cubical zeta: contractibility]{OQ1 (cubical \texorpdfstring{$\zeta$}{zeta}): contractibility}`.

5. Overfull boxes remain after bypassing the compile blocker. Fix long code/module/URL runs with `\path{...}` or `\url{...}`, and consider `\usepackage{microtype}` plus targeted rewrites. Affected ranges:
   `98--122`, `183--193`, `364--373`, `534--541`, `747--753`, `809--812`, `830--835`, `920--923`, `932--943`, `1003--1006`, `1024--1032`, `1083--1087`, `1097--1102`, `1102--1107`, `1110--1114`, `1114--1117`, `1117--1120`, `1134--1139`.

6. `papers/latex/infra-cauchy-reals.tex:1096`, `1101`, `1105`, `1113`, `1116`, `1136--1138` typeset URLs and long library paths with `\texttt`, which contributes to the reference-section overfull boxes.
   Fix: use `\url{...}` for URLs and `\path{Mathlib.Topology.MetricSpace.Cauchy}` / `\path{Mathlib.Analysis.SpecificLimits.Basic}` for long code paths.

No missing package errors found on this TeX Live 2026 install. No unresolved cross-references remained after the `\lim` blocker was bypassed and LaTeX was rerun.

VERDICT: NEEDS_FIX
