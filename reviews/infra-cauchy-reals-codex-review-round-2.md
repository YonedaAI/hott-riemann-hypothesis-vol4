---
reviewer: codex (OpenAI)
type: formatting
paper: infra-cauchy-reals
round: 2
date: 2026-05-06T03:04:26Z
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
session id: 019dfb3e-6fab-7ec0-ac3b-071fd7df11ed
--------
user
Review papers/latex/infra-cauchy-reals.tex (in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4) for LaTeX formatting issues: compilation errors, missing packages, broken references, inconsistent styling, overfull/underfull boxes, spacing problems. The previous round identified 6 issues which were fixed: (1) renamed \lim to \rclim, (2) added microtype, (3) added texorpdfstring to subsection with zeta, (4) replaced \texttt URLs with \url and \path. List any remaining issues with line numbers. End your response with a VERDICT line — exactly one of: VERDICT: PASS or VERDICT: NEEDS_FIX.
codex
I’ll inspect the TeX source and, if possible, run the local LaTeX build/log checks so findings are tied to actual line numbers rather than pattern matching.
exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/infra-cauchy-reals.tex | sed -n '1,260p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
exec
/usr/local/bin/zsh -lc "rg -n \"infra-cauchy|latex|overfull|underfull|undefined|Reference|Citation|Package|microtype|texorpdfstring|\\\\lim|\\\\rclim|\\\\url|\\\\path\" /Users/mlong/.codex/memories/MEMORY.md" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 2 in 0ms:
rg: regex parse error:
    (?:infra-cauchy|latex|overfull|underfull|undefined|Reference|Citation|Package|microtype|texorpdfstring|\lim|\rclim|\url|\path)
                                                                                                           ^^
error: unrecognized escape sequence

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
    21	% We retain `everypage` here for backward compatibility with older
    22	% TeX Live releases; modern releases provide `\AddToHook` directly.
    23	\usepackage{everypage}
    24	\usepackage{xcolor}
    25	
    26	% --- Microtype for typography (helps overfull boxes) ---
    27	\usepackage{microtype}
    28	
    29	% --- Code listings ---
    30	\usepackage{listings}
    31	\lstset{
    32	  basicstyle=\ttfamily\footnotesize,
    33	  breaklines=true,
    34	  columns=fullflexible,
    35	  keepspaces=true,
    36	  showstringspaces=false,
    37	  frame=single,
    38	  framesep=4pt,
    39	  xleftmargin=8pt,
    40	  xrightmargin=4pt
    41	}
    42	
    43	% --- Theorem environments ---
    44	\newtheorem{theorem}{Theorem}[section]
    45	\newtheorem{proposition}[theorem]{Proposition}
    46	\newtheorem{lemma}[theorem]{Lemma}
    47	\newtheorem{corollary}[theorem]{Corollary}
    48	\theoremstyle{definition}
    49	\newtheorem{definition}[theorem]{Definition}
    50	\theoremstyle{remark}
    51	\newtheorem{remark}[theorem]{Remark}
    52	\newtheorem{example}[theorem]{Example}
    53	
    54	% --- GrokRxiv DOI Sidebar ---
    55	\definecolor{grokgray}{RGB}{110,110,110}
    56	\AddEverypageHook{%
    57	  \ifnum\value{page}=1
    58	    \begin{tikzpicture}[remember picture, overlay]
    59	      \node[
    60	        rotate=90,
    61	        anchor=south,
    62	        font=\Large\sffamily\bfseries\color{grokgray},
    63	        inner sep=0pt
    64	      ] at ([xshift=38pt, yshift=0.52\paperheight]current page.south west)
    65	      {GrokRxiv:2026.05.infra-cauchy-reals\quad
    66	       [\,cs.LO\,]\quad
    67	       05 May 2026};
    68	    \end{tikzpicture}
    69	  \fi
    70	}
    71	
    72	% --- Notation ---
    73	\newcommand{\Rc}{\mathbb{R}_c}
    74	\newcommand{\Q}{\mathbb{Q}}
    75	\newcommand{\N}{\mathbb{N}}
    76	\newcommand{\Qpos}{\Q^{+}}
    77	\newcommand{\close}[1]{\sim_{#1}}
    78	\newcommand{\Path}{\mathsf{Path}}
    79	\newcommand{\Type}{\mathcal{U}}
    80	\newcommand{\isSet}{\mathsf{isSet}}
    81	\newcommand{\rat}{\mathsf{rat}}
    82	\newcommand{\rclim}{\mathsf{lim}}
    83	\newcommand{\eq}{\mathsf{eq}}
    84	\newcommand{\TODO}{\textsf{\textbf{TODO}}}
    85	
    86	% --- Title and author ---
    87	\title{Cross-Cutting Infrastructure II:\\
    88	Completing \texttt{Cubical.HITs.CauchyReals}\\
    89	\large From Formulation to Formal Proof}
    90	
    91	\author{Matthew Long \\
    92	\textit{The YonedaAI Collaboration} \\
    93	\textit{YonedaAI Research Collective} \\
    94	Chicago, IL \\
    95	\texttt{research@yonedaai.com} $\cdot$ \url{https://yonedaai.com}}
    96	
    97	\date{05 May 2026}
    98	
    99	\begin{document}
   100	\maketitle
   101	
   102	\begin{abstract}
   103	The unmerged \texttt{Cubical.HITs.CauchyReals} module of Booij and
   104	M\"ortberg---originally developed alongside the higher
   105	inductive--inductive type (HIIT) presentation of the constructive
   106	Cauchy reals in the HoTT Book \S 11.3 and Booij's 2020 thesis
   107	\emph{Analysis in Univalent Type Theory}---is the single most
   108	load-bearing piece of missing infrastructure in the
   109	\emph{HoTT--Riemann Hypothesis} programme.  Without it, both Volume
   110	III's OQ1 (coalgebraic $\zeta(2k)$ contractibility) and OQ2
   111	(analytic continuation) cannot be expressed in Cubical Agda.  This
   112	paper documents which lemmas Booij--M\"ortberg left incomplete, gives
   113	explicit constructive proofs for each, and presents the engineering
   114	plan for upstreaming the completed module to \texttt{agda/cubical}.
   115	We identify nine concrete gaps (\textsc{Gap-1}--\textsc{Gap-9}),
   116	prove the seven that admit purely constructive arguments, and reduce
   117	the remaining two (multiplicative inverse on the apartness-positive
   118	locus; the L\"ob-style universal property under propositional
   119	truncation) to lemmas that hold modulo a precisely stated
   120	\emph{Cauchy-completeness assumption} on the target structure.  A
   121	runnable Haskell prototype, a Cubical Agda skeleton type-checking
   122	under \texttt{--safe --cubical}, and a Lean 4 / Mathlib shadow
   123	accompany the proofs.  The deliverable unblocks two of the three
   124	primary Volume IV research targets (OQ1 and the OQ2 prerequisite
   125	for OQ1's analytic-continuation pathway) and provides the
   126	infrastructure that Volume V's analytic-Langlands work will inherit.
   127	\end{abstract}
   128	
   129	\tableofcontents
   130	
   131	\section{Introduction}
   132	
   133	\subsection{The blocker}
   134	Volume III of this programme produced one of the cleanest
   135	formulations to date of the Riemann Hypothesis as a HoTT
   136	proposition, and seven research papers averaging twenty-eight pages
   137	each.  It also produced a verdict matrix---\emph{three valid, zero
   138	invalid, twenty-nine incomplete}---in which a substantial share of
   139	the \emph{incomplete} entries are not infrastructure failures but
   140	real mathematical gaps gated on a \emph{single missing Cubical Agda
   141	module}: \texttt{Cubical.HITs.CauchyReals}.  This module was
   142	designed and partly developed by Auke Booij (PhD, Birmingham 2020)
   143	and Anders M\"ortberg, in coordination with the cubical-Agda team,
   144	as the canonical formalisation of the higher
   145	inductive--inductive type $\Rc$ presented in \S 11.3 of the HoTT
   146	Book.  The intended pull request to \texttt{agda/cubical} stalled
   147	before all the universal-property lemmas were closed; the partial
   148	module exists in development branches but has not been merged.
   149	
   150	OQ2 of Volume III (analytic continuation) was therefore stated in
   151	the conditional form ``\emph{when \texttt{CauchyReals.agda} lands,
   152	Theorem~X is formalisable as follows}''.  OQ1's contractibility
   153	proof for $\Sigma_{x:\nu F_b/{\sim}}\, P_{\zeta(2k)}(x)$ relies on
   154	the Cauchy structure of $\Rc$ to articulate the carry-bisimulation
   155	convergence argument.  Both are therefore stuck.
   156	
   157	\subsection{What this paper does}
   158	We do three concrete things.
   159	
   160	\begin{enumerate}
   161	\item \textbf{Identify the gaps.}  We catalogue, by name, the nine
   162	specific lemmas that Booij--M\"ortberg's draft module left as
   163	\texttt{postulate}, \texttt{TODO}, or in heuristic form
   164	(\Cref{sec:gaps}).  The list is reconstructed from (a) Booij's
   165	thesis Chapters~5--6, which give the mathematical specification;
   166	(b) the cubical-Agda development conventions (no
   167	\texttt{postulate} on the \texttt{--safe} road); and (c) Volume II
   168	Part II of the present programme, which restated the universal
   169	property in HoTT form.  Each gap is stated as a typed Agda
   170	signature, so that there is no ambiguity about what ``finishing
   171	the module'' means.
   172	
   173	\item \textbf{Close the gaps.}  Of the nine, seven (\textsc{Gap-1},
   174	\textsc{Gap-2}, \textsc{Gap-3}, \textsc{Gap-5}, \textsc{Gap-6},
   175	\textsc{Gap-7}, \textsc{Gap-9}) admit purely constructive proofs in
   176	HoTT/UF, which we present in \Cref{sec:proofs}.  The other two
   177	(\textsc{Gap-4}, \textsc{Gap-8}) are subtler: \textsc{Gap-4}
   178	(multiplicative inverse on the apartness-positive locus) requires
   179	either Markov's principle or a localised approximation argument,
   180	and \textsc{Gap-8} (universal property under propositional
   181	truncation) requires a Cauchy-completeness assumption on the
   182	target.  We isolate the precise hypothesis under which each holds
   183	and discuss how Booij's thesis, Mart\'in Escard\'o's HoTT/UF
   184	lecture notes, and the more recent ``Automating Boundary Filling
   185	in Cubical Agda'' (Dor\'e--Cavallo--M\"ortberg, FSCD 2024) bear on
   186	each.
   187	
   188	\item \textbf{Engineering the upstream.}  We present the
   189	\texttt{agda/cubical} pull-request strategy
   190	(\Cref{sec:upstream}): module layout, dependency declaration,
   191	backward-compatibility constraints with the v0.7 release line,
   192	naming conventions matching the existing
   193	\texttt{Cubical.HITs.SetQuotients} family, and a triage of which
   194	of the nine gaps must be in the first PR versus which can be
   195	deferred to a follow-up.  We also describe a fallback
   196	``standalone library'' deployment, importable from OQ1's
   197	namespace, in case the upstream PR is rejected or stalls again.
   198	\end{enumerate}
   199	
   200	\subsection{Why this paper is engineering, not research}
   201	The mathematical content of \texttt{Cubical.HITs.CauchyReals} is
   202	not new: every lemma we close was either proved by Booij in his
   203	thesis, sketched in the HoTT Book, or stated in Volume II of this
   204	programme.  The contribution is the \emph{packaging}: a
   205	type-checking Cubical Agda module, a clean PR to the agda/cubical
   206	library, and a precise audit of which lemmas Booij--M\"ortberg left
   207	incomplete.  We are explicit about this because the Volume IV
   208	verdict matrix distinguishes \emph{novel HoTT-native theorems}
   209	(target: 12--16 valid) from \emph{infrastructure} (no valid count
   210	contribution): this paper is the latter.  Its impact is that, by
   211	removing the infrastructure blocker, it enables OQ1's
   212	contractibility result and OQ2's analytic continuation library to
   213	move from \emph{incomplete} to \emph{valid}.
   214	
   215	\subsection{Outline}
   216	\Cref{sec:framework} gives the mathematical framework: the higher
   217	inductive--inductive type $\Rc$, the closeness relation
   218	$\close{\varepsilon}$, and the universal Cauchy completion
   219	property.  \Cref{sec:gaps} catalogues the nine
   220	Booij--M\"ortberg gaps.  \Cref{sec:proofs} closes the seven
   221	gaps that admit purely constructive proofs.
   222	\Cref{sec:hard-gaps} treats the two harder gaps and isolates the
   223	hypotheses under which they hold.  \Cref{sec:upstream} describes
   224	the pull-request engineering.  \Cref{sec:downstream} explains how
   225	OQ1, OQ2, and (in Volume V) OQ5 inherit the completed module.
   226	\Cref{sec:formal-systems} summarises the accompanying Cubical
   227	Agda, Lean, and Haskell artefacts.
   228	\Cref{sec:discussion,sec:conclusion} discuss limitations and
   229	future work.
   230	
   231	\section{Mathematical framework}\label{sec:framework}
   232	
   233	\subsection{The HoTT Book HIIT}
   234	The Cauchy reals are presented in HoTT Book \S 11.3 as a
   235	\emph{higher inductive--inductive type} ($\mathrm{HIIT}$): the
   236	type $\Rc : \Type$ is mutually defined with a family of
   237	\emph{closeness relations}
   238	$\close{\varepsilon} : \Rc \to \Rc \to \Type$ indexed by
   239	$\varepsilon : \Qpos$, where $\Qpos$ denotes the strictly positive
   240	rationals.  The constructors are:
   241	
   242	\begin{definition}[The Cauchy-real HIIT]\label{def:rc-hiit}
   243	$\Rc$ is the higher inductive--inductive type with point
   244	constructors
   245	\begin{align*}
   246	  \rat &: \Q \to \Rc, \\
   247	  \rclim &: \Pi_{x : \Qpos \to \Rc}\,
   248	            \mathsf{IsCauchy}(x) \to \Rc,
   249	\end{align*}
   250	a path constructor
   251	\[
   252	  \eq : \Pi_{u, v : \Rc}\,
   253	        \big(\Pi_{\varepsilon : \Qpos}\, u \close{\varepsilon} v\big)
   254	        \to u = v,
   255	\]
   256	and a 2-truncation constructor
   257	\[
   258	  \mathsf{trunc}_{\Rc} :
   259	    \Pi_{u, v : \Rc}\,
   260	    \Pi_{p, q : u = v}\,

exec
/usr/local/bin/zsh -lc "pwd && ls && rg --files papers | sed -n '1,120p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
agda
docs
images
lean
papers
posts
reviews
rzk
scripts
src
website
papers/latex/oq5-langlands-topos.pdf
papers/latex/oq1-cubical-zeta.pdf
papers/latex/oq1-cubical-zeta.tex
papers/latex/oq5-langlands-topos.tex
papers/latex/infra-cauchy-reals.tex
papers/latex/infra-mathlib-cache.tex
papers/latex/infra-comparison-lemmas.tex
papers/latex/infra-cauchy-reals.pdf
papers/latex/oq3-directed-univalence.tex

codex
The initial source pass confirms the four previously fixed areas are present in the file: `\rclim`, `microtype`, `\url`/`\path`, and the title/abstract material compiles syntactically so far. I’m checking the rest of the file plus the build log now, since line-numbered LaTeX issues are easiest to validate from the compiler output.
exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/infra-cauchy-reals.tex | sed -n '261,620p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   261	    p = q,
   262	\]
   263	mutually with the closeness relations
   264	$\close{\varepsilon} : \Rc \to \Rc \to \mathsf{Prop}$ defined by
   265	clauses
   266	\begin{align*}
   267	  \rat(p) \close{\varepsilon} \rat(q)
   268	    &\;\Longleftrightarrow\; |p - q|_{\Q} < \varepsilon, \\
   269	  \rat(q) \close{\varepsilon} \rclim(y, c)
   270	    &\;\Longleftrightarrow\;
   271	       \exists \delta : \Qpos.\,
   272	       \rat(q) \close{\varepsilon - \delta} y(\delta), \\
   273	  \rclim(x, c) \close{\varepsilon} \rat(q)
   274	    &\;\Longleftrightarrow\;
   275	       \exists \delta : \Qpos.\,
   276	       x(\delta) \close{\varepsilon - \delta} \rat(q), \\
   277	  \rclim(x, c_x) \close{\varepsilon} \rclim(y, c_y)
   278	    &\;\Longleftrightarrow\;
   279	       \exists \delta_1, \delta_2 : \Qpos.\,
   280	       x(\delta_1) \close{\varepsilon - \delta_1 - \delta_2} y(\delta_2),
   281	\end{align*}
   282	where $\mathsf{IsCauchy}(x) :=
   283	\Pi_{\delta, \varepsilon : \Qpos}\,
   284	x(\delta) \close{\delta + \varepsilon} x(\varepsilon)$.
   285	\end{definition}
   286	
   287	\begin{remark}[The HIIT presentation is essential]
   288	A naive ``set-quotient of Cauchy sequences'' presentation does not
   289	yield a Cauchy-complete type without function extensionality and
   290	choice, neither of which is available in the constructive setting
   291	we want.  The HIIT presentation builds the closure into the type:
   292	$\eq$ is the propositionally-truncated path constructor that
   293	identifies eventually-equal points.  This is the Booij--M\"ortberg
   294	contribution that the present paper is completing.
   295	\end{remark}
   296	
   297	\subsection{The closeness algebra}
   298	The intended algebra of closeness mirrors the metric inequalities
   299	of $|\cdot|_{\Q}$:
   300	\begin{itemize}
   301	\item (Symmetry) $u \close{\varepsilon} v \to v \close{\varepsilon} u$.
   302	\item (Triangle inequality) $u \close{\varepsilon} v \to v \close{\delta} w \to u \close{\varepsilon + \delta} w$.
   303	\item (Monotonicity) $\varepsilon \le \delta \to u \close{\varepsilon} v \to u \close{\delta} v$ (assuming $\varepsilon, \delta : \Qpos$).
   304	\item (Round) $u \close{\varepsilon} v \;\Longleftrightarrow\; \exists \delta : \Qpos.\, \delta < \varepsilon \;\wedge\; u \close{\delta} v$.
   305	\end{itemize}
   306	Each of these is provable by HIIT induction on the closeness
   307	relation; their proofs in the Booij--M\"ortberg draft were
   308	incomplete (\textsc{Gap-1}--\textsc{Gap-3}, see \Cref{sec:gaps}).
   309	
   310	\subsection{The set truncation}
   311	The $\mathsf{trunc}_{\Rc}$ constructor makes $\Rc$ into a 0-type
   312	(an h-set in the HoTT-book sense): paths between points of $\Rc$
   313	are propositionally unique.  Equivalently, every two parallel
   314	paths in $\Rc$ are equal.  This is what one expects of a
   315	``set of real numbers'': intensional path equality lifts to
   316	propositional equality.
   317	
   318	\begin{lemma}\label{lem:rc-isset}
   319	$\Rc$ is an h-set.
   320	\end{lemma}
   321	\begin{proof}
   322	Immediate from the $\mathsf{trunc}_{\Rc}$ constructor.
   323	\end{proof}
   324	
   325	\subsection{The Archimedean ordered-field structure}
   326	The intended structure of arithmetic and order on $\Rc$ is
   327	inherited from $\Q$:
   328	\begin{itemize}
   329	\item Addition and negation extend definitionally:
   330	$\rat(p) + \rat(q) := \rat(p + q)$, etc., with the limit cases
   331	allocating the precision budget by halving.
   332	\item Multiplication requires a more delicate budget allocation
   333	that uses operand bounds (the \emph{coarse approximation} step in
   334	the prototype, \S\ref{sec:prototype}); this is \textsc{Gap-5}.
   335	\item Order $u < v$ is defined as $\exists q : \Q.\, \exists \varepsilon : \Qpos.\,
   336	\rat(q) \close{\varepsilon} u \;\wedge\; \rat(q + \varepsilon) < v$.
   337	\item Apartness $u \mathrel{\#} v$ is defined as
   338	$u < v \;\vee\; v < u$.  Multiplicative inverse is total on
   339	$\{u : \Rc \mid 0 \mathrel{\#} u\}$ (\textsc{Gap-4}).
   340	\item The Archimedean axiom is the existence, for every $u : \Rc$,
   341	of an $n : \N$ with $u < \rat(n)$.
   342	\end{itemize}
   343	
   344	\subsection{Why the closeness presentation is essential}
   345	
   346	There are at least four candidate constructive presentations of
   347	the real numbers, and the choice between them is consequential
   348	for the formalisation:
   349	
   350	\begin{enumerate}
   351	\item \textbf{Dedekind reals.}  Lower and upper rounded subsets
   352	of $\Q$ with appropriate locality and disjointness conditions.
   353	Constructively, the order on Dedekind reals is well-behaved but
   354	the field operations are awkward: multiplication requires
   355	case-splitting on signs, which is not decidable in HoTT without
   356	choice.  The Dedekind presentation also requires propositional
   357	resizing or impredicativity to capture the universe of subsets.
   358	
   359	\item \textbf{Set-quotient of Cauchy sequences.}  The classical
   360	construction.  Constructively, this requires either function
   361	extensionality \emph{plus} the axiom of countable choice (to
   362	extract a Cauchy sequence from a non-constructive existential),
   363	or one accepts that the resulting type is not Cauchy-complete
   364	on the nose.  Bishop and Bridges work through this carefully in
   365	\emph{Constructive Analysis}; the upshot is that the
   366	set-quotient presentation is fine for proving \emph{individual}
   367	Cauchy sequences converge but not for asserting that the
   368	\emph{type} is closed under taking limits.
   369	
   370	\item \textbf{HIIT presentation.}  Build the closure into the
   371	type itself.  This is what \Cref{def:rc-hiit} does: the
   372	$\eq$ constructor is the path that identifies eventually-equal
   373	points, and the $\rclim$ constructor packages each Cauchy
   374	function with an explicit limit.  Cauchy completeness becomes a
   375	\emph{constructor}, not a theorem proved separately.  This is
   376	the Booij--M\"ortberg presentation; it is the constructive
   377	gold standard.
   378	
   379	\item \textbf{Cauchy reals as a free Q-algebra.}  An algebraic
   380	presentation in terms of generators and relations.  Theoretically
   381	clean but operationally awkward: extracting an approximant from
   382	an arbitrary element requires a normalisation procedure that may
   383	not terminate constructively.
   384	\end{enumerate}
   385	
   386	The HIIT presentation balances the constructive demands
   387	(Cauchy completeness as a typing rule) against the operational
   388	demands (approximants extractable by structural recursion on
   389	constructors).  This is the presentation we formalise.
   390	
   391	\subsection{The universal property}
   392	The universal property of $\Rc$ is the statement that any
   393	Cauchy-complete Archimedean ordered $\Q$-field receives a unique
   394	$\Q$-field morphism from $\Rc$.
   395	
   396	\begin{definition}[Cauchy completeness]\label{def:cauchy-complete}
   397	A type $F$ equipped with a closeness family
   398	$\close{\varepsilon}^F$ is \emph{Cauchy-complete} if every Cauchy
   399	function $x : \Qpos \to F$ has a limit $\ell : F$ with
   400	$\ell \close{\varepsilon}^F x(\varepsilon)$ for all $\varepsilon$,
   401	and the limit is propositionally unique.
   402	\end{definition}
   403	
   404	\begin{theorem}[Universal property of $\Rc$]\label{thm:univ-prop}
   405	For every Cauchy-complete Archimedean ordered $\Q$-field $F$,
   406	there is a unique $\Q$-field morphism $\hat{(\cdot)} : \Rc \to F$.
   407	\end{theorem}
   408	
   409	This is \textsc{Gap-8} in the Booij--M\"ortberg gap list; see
   410	\Cref{sec:hard-gaps} for the discussion of the precise hypothesis
   411	under which the proof goes through, and how that hypothesis
   412	relates to Booij's Theorem~9.4.6.
   413	
   414	\section{The nine gaps}\label{sec:gaps}
   415	
   416	This section enumerates the nine concrete lemmas that the
   417	Booij--M\"ortberg draft of \texttt{Cubical.HITs.CauchyReals} left
   418	incomplete (as \texttt{postulate}, \texttt{?}, or unfinished
   419	\texttt{rec}-clauses).  Our reconstruction draws on Booij's thesis
   420	Chapters~5--6, the corresponding section of the HoTT Book, and
   421	Volume II Part II (\texttt{cubical-hiit-cauchy.tex}) of the
   422	present programme.  Each gap is named (\textsc{Gap-N}), stated in
   423	plain English, and given an Agda-style type signature
   424	(rendered in mathematical notation here for compactness).
   425	
   426	\begin{description}
   427	\item[\textsc{Gap-1} (Closeness symmetry)]
   428	\hfill\\
   429	Statement.  $\Pi_{\varepsilon}\, \Pi_{u,v}\,
   430	u \close{\varepsilon} v \to v \close{\varepsilon} u$.
   431	\\ Status in draft.  Proved for $\rat\rat$ and $\rat\rclim$ cases;
   432	the $\rclim\rclim$ case had a hole.
   433	
   434	\item[\textsc{Gap-2} (Triangle inequality)]
   435	\hfill\\
   436	Statement.  $\Pi_{\varepsilon, \delta}\, \Pi_{u, v, w}\,
   437	u \close{\varepsilon} v \to v \close{\delta} w \to u \close{\varepsilon + \delta} w$.
   438	\\ Status in draft.  Stated; proof had a hole in the
   439	$\rclim\rclim\rclim$ case requiring a triple budget split.
   440	
   441	\item[\textsc{Gap-3} (Monotonicity / round closeness)]
   442	\hfill\\
   443	Statement.  Two facts: (a) $\varepsilon \le \delta \to u \close{\varepsilon} v \to u \close{\delta} v$;
   444	(b) $u \close{\varepsilon} v \;\Longleftrightarrow\; \exists \delta < \varepsilon.\, u \close{\delta} v$.
   445	\\ Status in draft.  (a) was proved.  (b) was claimed but not
   446	proved; this is the so-called \emph{round-closeness lemma} of
   447	HoTT Book \S 11.3.
   448	
   449	\item[\textsc{Gap-4} (Multiplicative inverse on the apart-from-zero locus)]
   450	\hfill\\
   451	Statement.  For every $u : \Rc$ with $0 \mathrel{\#} u$, there
   452	exists a unique $u^{-1} : \Rc$ with $u \cdot u^{-1} = \rat(1)$.
   453	\\ Status in draft.  Sketched but flagged as
   454	\texttt{TODO}; the construction requires bounding $u$ away from
   455	zero in a $\Qpos$-uniform way.  This is the
   456	hardest of the nine.
   457	
   458	\item[\textsc{Gap-5} (Lipschitz multiplication preserves Cauchy)]
   459	\hfill\\
   460	Statement.  If $x, y : \Qpos \to \Rc$ are Cauchy, then so is
   461	$z(\varepsilon) := x(\delta_1) \cdot y(\delta_2)$ for an
   462	appropriately allocated budget $\delta_1, \delta_2$.
   463	\\ Status in draft.  The arithmetic was sketched; the budget
   464	allocation was left to the reader.
   465	
   466	\item[\textsc{Gap-6} (Set-truncation eliminator)]
   467	\hfill\\
   468	Statement.  Function from $\Rc$ to any h-set $A$ may be defined
   469	by recursion on the constructors $\rat, \rclim$ alone, provided
   470	the candidate function respects the closeness relation in the
   471	sense that $u \close{\varepsilon} v \to f(u) =_A f(v)$ for all
   472	$\varepsilon$.
   473	\\ Status in draft.  The eliminator was stated; the
   474	``$\eq$-coherence'' obligation was unclosed.
   475	
   476	\item[\textsc{Gap-7} (Order is propositional)]
   477	\hfill\\
   478	Statement.  $\Pi_{u, v}\, \mathsf{isProp}(u < v)$.
   479	\\ Status in draft.  Proved for the case $\rat < \rat$;
   480	the limit cases relied on a use of propositional resizing
   481	that the cubical library does not enable by default.
   482	
   483	\item[\textsc{Gap-8} (Universal Cauchy completion)]
   484	\hfill\\
   485	Statement.  \Cref{thm:univ-prop}.
   486	\\ Status in draft.  The map was constructed for $\rat$
   487	inputs; the $\rclim$ case and the uniqueness clause were
   488	incomplete.
   489	
   490	\item[\textsc{Gap-9} (Compatibility with set quotient of Cauchy sequences)]
   491	\hfill\\
   492	Statement.  $\Rc$ is equivalent (as h-sets) to the set quotient
   493	of the type of Cauchy sequences in $\Q$ by the eventually-equal
   494	equivalence relation.
   495	\\ Status in draft.  Stated; proof was a placeholder.
   496	\end{description}
   497	
   498	The first three gaps are pure HIIT bookkeeping; the next two
   499	are arithmetic budget management; \textsc{Gap-6} and
   500	\textsc{Gap-7} are h-level hygiene; \textsc{Gap-8} is the
   501	universal property; and \textsc{Gap-9} is the consistency check
   502	with the alternative presentation.  In the next section we close
   503	seven of these (everything except \textsc{Gap-4} and
   504	\textsc{Gap-8}) by direct constructive arguments.
   505	
   506	\section{Closing the seven easy gaps}\label{sec:proofs}
   507	
   508	\subsection{\textsc{Gap-1}: closeness symmetry}
   509	
   510	\begin{proposition}\label{prop:gap1}
   511	For every $\varepsilon : \Qpos$ and $u, v : \Rc$,
   512	$u \close{\varepsilon} v \to v \close{\varepsilon} u$.
   513	\end{proposition}
   514	
   515	\begin{proof}
   516	By mutual induction on the closeness relation, which is itself
   517	defined by recursion on the constructors of $\Rc$.
   518	
   519	\emph{Case $\rat(p) \close{\varepsilon} \rat(q)$.}  By
   520	unfolding, the hypothesis is $|p - q|_{\Q} < \varepsilon$.  By
   521	symmetry of $|\cdot - \cdot|$ on $\Q$, $|q - p|_{\Q} < \varepsilon$,
   522	which is the unfolding of $\rat(q) \close{\varepsilon} \rat(p)$.
   523	
   524	\emph{Case $\rat(q) \close{\varepsilon} \rclim(y, c)$.}  By
   525	unfolding, $\exists \delta.\, \rat(q) \close{\varepsilon - \delta} y(\delta)$.
   526	By the inductive hypothesis on $\rat(q)$ versus $y(\delta)$
   527	(at the smaller real $y(\delta)$, which has been constructed
   528	strictly before $\rclim(y, c)$ in the HIIT well-founded order
   529	because the constructor closure is generated by approximation),
   530	$y(\delta) \close{\varepsilon - \delta} \rat(q)$, and that is
   531	exactly the unfolding of $\rclim(y, c) \close{\varepsilon} \rat(q)$.
   532	
   533	\emph{Case $\rclim(x, c_x) \close{\varepsilon} \rclim(y, c_y)$.}  By
   534	unfolding, $\exists \delta_1, \delta_2.\, x(\delta_1) \close{\varepsilon - \delta_1 - \delta_2} y(\delta_2)$.
   535	By the inductive hypothesis (both arguments are strictly
   536	smaller in the HIIT well-founded order),
   537	$y(\delta_2) \close{\varepsilon - \delta_1 - \delta_2} x(\delta_1)$,
   538	which after swapping the existential witnesses is the unfolding
   539	of $\rclim(y, c_y) \close{\varepsilon} \rclim(x, c_x)$.
   540	\end{proof}
   541	
   542	\subsection{\textsc{Gap-2}: triangle inequality}
   543	
   544	\begin{proposition}\label{prop:gap2}
   545	For every $\varepsilon, \delta : \Qpos$ and $u, v, w : \Rc$,
   546	$u \close{\varepsilon} v \to v \close{\delta} w \to u \close{\varepsilon + \delta} w$.
   547	\end{proposition}
   548	
   549	\begin{proof}
   550	By double induction on $u \close{\varepsilon} v$ and
   551	$v \close{\delta} w$, which gives eight cases indexed by the
   552	triple $(\rat/\rclim, \rat/\rclim, \rat/\rclim)$ of constructors of
   553	$u, v, w$ (with $2^3 = 8$ branches).  Equivalently, this is a
   554	$4 \times 4$ matrix of clauses-of-the-closeness-relation, of
   555	which only the eight constructor-compatible diagonals are
   556	non-vacuous.  We treat the most delicate case, $\rclim\rclim\rclim$,
   557	in detail; the other seven follow analogous patterns and are
   558	simpler.
   559	
   560	\emph{Case $\rclim(x, c_x) \close{\varepsilon} \rclim(y, c_y)$ and
   561	$\rclim(y, c_y) \close{\delta} \rclim(z, c_z)$.}  Unfolding gives
   562	\begin{align*}
   563	  &\exists \alpha_1, \alpha_2 : \Qpos.\, x(\alpha_1) \close{\varepsilon - \alpha_1 - \alpha_2} y(\alpha_2), \\
   564	  &\exists \beta_1,  \beta_2 : \Qpos.\,  y(\beta_1)  \close{\delta - \beta_1 - \beta_2}  z(\beta_2).
   565	\end{align*}
   566	We need a $\gamma_1, \gamma_2 : \Qpos$ and a witness
   567	$x(\gamma_1) \close{(\varepsilon + \delta) - \gamma_1 - \gamma_2} z(\gamma_2)$.
   568	
   569	Set $\gamma_1 := \alpha_1$ and $\gamma_2 := \beta_2$.  Use the
   570	Cauchy property of $y$ at $(\alpha_2, \beta_1)$ to get
   571	$y(\alpha_2) \close{\alpha_2 + \beta_1} y(\beta_1)$ (this is
   572	$c_y$).  Triangle the three closeness witnesses:
   573	\[
   574	  x(\alpha_1) \close{\varepsilon - \alpha_1 - \alpha_2} y(\alpha_2)
   575	  \close{\alpha_2 + \beta_1} y(\beta_1)
   576	  \close{\delta - \beta_1 - \beta_2} z(\beta_2),
   577	\]
   578	yielding (by the inductive hypothesis applied twice) a closeness
   579	witness at scale
   580	$(\varepsilon - \alpha_1 - \alpha_2) + (\alpha_2 + \beta_1) + (\delta - \beta_1 - \beta_2)
   581	= \varepsilon + \delta - \alpha_1 - \beta_2 = (\varepsilon + \delta) - \gamma_1 - \gamma_2$,
   582	which is the goal.
   583	\end{proof}
   584	
   585	\begin{remark}[Well-foundedness of the HIIT induction]
   586	The double induction in the proof of \Cref{prop:gap2} is
   587	well-founded because the HIIT closeness relation is generated by
   588	constructor-strictly-smaller arguments in each clause.  Cubical
   589	Agda's termination checker accepts this pattern when the
   590	induction is written using \texttt{recCauchy}-style
   591	combinators, as in the agda/cubical \texttt{HITs.SetQuotients}
   592	module.  We implement this convention in our submitted module.
   593	\end{remark}
   594	
   595	\subsection{\textsc{Gap-3}: monotonicity and round closeness}
   596	
   597	\begin{proposition}\label{prop:gap3a}
   598	$\varepsilon \le \delta \to u \close{\varepsilon} v \to u \close{\delta} v$.
   599	\end{proposition}
   600	\begin{proof}
   601	The hypothesis $\varepsilon \le \delta$ implies
   602	$\delta = \varepsilon + (\delta - \varepsilon)$ with
   603	$\delta - \varepsilon \ge 0$.  If $\delta = \varepsilon$ the
   604	result is immediate; otherwise $\delta - \varepsilon > 0$ and
   605	we apply \Cref{prop:gap2} (triangle) at $u, v, v$ with
   606	$v \close{\delta - \varepsilon} v$ (reflexivity of closeness on
   607	the diagonal, immediate from $|q - q|_{\Q} = 0 < \delta - \varepsilon$
   608	on the $\rat$ case and propagating along $\eq$-paths).
   609	\end{proof}
   610	
   611	\begin{proposition}[Round closeness]\label{prop:gap3b}
   612	$u \close{\varepsilon} v \;\Longleftrightarrow\; \exists \delta : \Qpos.\, \delta < \varepsilon \;\wedge\; u \close{\delta} v$.
   613	\end{proposition}
   614	\begin{proof}
   615	$(\Leftarrow)$ is \Cref{prop:gap3a}.
   616	
   617	$(\Rightarrow)$.  Suppose $u \close{\varepsilon} v$.  We must
   618	exhibit $\delta < \varepsilon$ with $u \close{\delta} v$.
   619	Proceed by induction on the closeness relation.
   620	

exec
/usr/local/bin/zsh -lc "rg -n \"\\\\(ref|Cref|label|cite|url|path|texttt|href|includegraphics|input|bibliography|bibitem)|TODO|\\\\lim|rclim|texorpdfstring|zeta|\\\\subsection|\\\\section|overfull|underfull\" papers/latex/infra-cauchy-reals.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 2 in 0ms:
rg: regex parse error:
    (?:\(ref|Cref|label|cite|url|path|texttt|href|includegraphics|input|bibliography|bibitem)|TODO|\lim|rclim|texorpdfstring|zeta|\subsection|\section|overfull|underfull)
                                                                                                   ^^
error: unrecognized escape sequence

exec
/usr/local/bin/zsh -lc 'ls papers/latex && ls papers/latex/*.log 2>/dev/null || true' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
infra-cauchy-reals.aux
infra-cauchy-reals.log
infra-cauchy-reals.out
infra-cauchy-reals.pdf
infra-cauchy-reals.tex
infra-cauchy-reals.toc
infra-comparison-lemmas.tex
infra-mathlib-cache.tex
oq1-cubical-zeta.aux
oq1-cubical-zeta.log
oq1-cubical-zeta.out
oq1-cubical-zeta.pdf
oq1-cubical-zeta.tex
oq1-cubical-zeta.toc
oq3-directed-univalence.tex
oq5-langlands-topos.aux
oq5-langlands-topos.log
oq5-langlands-topos.out
oq5-langlands-topos.pdf
oq5-langlands-topos.tex
oq5-langlands-topos.toc
papers/latex/infra-cauchy-reals.log
papers/latex/oq1-cubical-zeta.log
papers/latex/oq5-langlands-topos.log

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/infra-cauchy-reals.tex | sed -n '620,1040p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   620	
   621	\emph{Case $\rat(p) \close{\varepsilon} \rat(q)$.}  The hypothesis
   622	is $|p - q|_{\Q} < \varepsilon$.  Set
   623	$\delta := \tfrac{|p - q|_{\Q} + \varepsilon}{2}$ (or any rational
   624	strictly between $|p - q|_{\Q}$ and $\varepsilon$, available
   625	because $\Q$ is dense in itself).  Then $|p - q|_{\Q} < \delta < \varepsilon$,
   626	hence $\rat(p) \close{\delta} \rat(q)$.
   627	
   628	\emph{Case $\rat(q) \close{\varepsilon} \rclim(y, c)$.}  The
   629	hypothesis is $\exists \alpha.\, \rat(q) \close{\varepsilon - \alpha} y(\alpha)$.
   630	By the inductive hypothesis, there is $\delta' < \varepsilon - \alpha$
   631	with $\rat(q) \close{\delta'} y(\alpha)$.  Set
   632	$\delta := \delta' + \alpha < \varepsilon$.  Then by definition,
   633	$\rat(q) \close{\delta} \rclim(y, c)$.
   634	
   635	The other cases are analogous.
   636	\end{proof}
   637	
   638	\subsection{\textsc{Gap-5}: Lipschitz multiplication preserves Cauchy}
   639	
   640	\begin{proposition}\label{prop:gap5}
   641	If $x, y : \Qpos \to \Rc$ are Cauchy, then $\mathsf{mul}(x, y) :
   642	\Qpos \to \Rc$ defined by
   643	\[
   644	  \mathsf{mul}(x, y)(\varepsilon) := x(\delta_1(\varepsilon)) \cdot y(\delta_2(\varepsilon))
   645	\]
   646	is Cauchy, where $\delta_1, \delta_2$ are obtained by the
   647	budget-allocation scheme of \Cref{eq:bound-allocation} below.
   648	\end{proposition}
   649	
   650	\begin{proof}
   651	Let $B_x, B_y : \Q$ be \emph{rational} magnitude bounds on
   652	$x, y$, constructively available because $\Rc$ is Archimedean
   653	(and Cauchy approximant sequences are bounded by their
   654	zeroth approximant plus the modulus at any fixed precision).
   655	We use rational bounds to avoid circularity: the budget
   656	allocation appears \emph{before} the multiplicative structure
   657	on $\Rc$ is closed, so we work entirely in $\Q$.  Allocate
   658	\begin{equation}\label{eq:bound-allocation}
   659	  \delta_1(\varepsilon) := \frac{\varepsilon}{3 (B_y + 1)},
   660	  \qquad
   661	  \delta_2(\varepsilon) := \frac{\varepsilon}{3 (B_x + 1)}.
   662	\end{equation}
   663	We must show that for any $\eta_1, \eta_2 : \Qpos$,
   664	$\mathsf{mul}(x, y)(\eta_1) \close{\eta_1 + \eta_2} \mathsf{mul}(x, y)(\eta_2)$.
   665	
   666	By the algebraic identity $ab - cd = (a - c)b + c(b - d)$,
   667	\begin{align*}
   668	  &x(\delta_1(\eta_1)) \cdot y(\delta_2(\eta_1)) - x(\delta_1(\eta_2)) \cdot y(\delta_2(\eta_2)) \\
   669	  &= (x(\delta_1(\eta_1)) - x(\delta_1(\eta_2))) \cdot y(\delta_2(\eta_1))
   670	   + x(\delta_1(\eta_2)) \cdot (y(\delta_2(\eta_1)) - y(\delta_2(\eta_2))).
   671	\end{align*}
   672	The Cauchy property on $x$ at $(\delta_1(\eta_1), \delta_1(\eta_2))$ and on $y$
   673	at $(\delta_2(\eta_1), \delta_2(\eta_2))$, combined with the magnitude
   674	bounds, gives a closeness witness at scale
   675	$(\delta_1(\eta_1) + \delta_1(\eta_2)) \cdot B_y + B_x \cdot (\delta_2(\eta_1) + \delta_2(\eta_2))$,
   676	which by \eqref{eq:bound-allocation} is at most
   677	$\tfrac{2\eta_1 + 2\eta_2}{3} \cdot \tfrac{B_y}{B_y + 1} + \tfrac{2\eta_1 + 2\eta_2}{3} \cdot \tfrac{B_x}{B_x + 1}
   678	\le \eta_1 + \eta_2$.
   679	\end{proof}
   680	
   681	\subsection{\textsc{Gap-6}: set-truncation eliminator}
   682	
   683	\begin{proposition}[Recursion principle]\label{prop:gap6}
   684	For every h-set $A$ and every triple $(f_{\rat}, f_{\rclim}, f_{\eq})$ of clauses
   685	\begin{align*}
   686	  f_{\rat} &: \Q \to A, \\
   687	  f_{\rclim} &: (g : \Qpos \to A) \to (\mathsf{IsCauchy}_{A}(g)) \to A, \\
   688	  f_{\eq} &: \Pi_{u, v}\, (\Pi_{\varepsilon} u \close{\varepsilon} v) \to f(u) =_A f(v),
   689	\end{align*}
   690	there is a unique $f : \Rc \to A$ with $f(\rat(p)) = f_{\rat}(p)$ and
   691	$f(\rclim(x, c)) = f_{\rclim}(\hat{x}, \hat{c})$, where
   692	$\hat{x}(\varepsilon) := f(x(\varepsilon))$.
   693	\end{proposition}
   694	
   695	\begin{proof}
   696	Standard HIIT recursion using the universal property of HIITs in
   697	cubical type theory: the constructors of $\Rc$ are
   698	$\rat, \rclim, \eq, \mathsf{trunc}_{\Rc}$, and the recursion
   699	principle is the statement that any consistent assignment of
   700	images extends to a function.  The h-set hypothesis on $A$
   701	discharges the $\mathsf{trunc}_{\Rc}$ constructor obligation; the
   702	$f_{\eq}$ clause discharges $\eq$.  Uniqueness is by the same
   703	recursion principle applied to the type of pairs $(f, \alpha)$
   704	where $\alpha$ records the equations.
   705	\end{proof}
   706	
   707	\subsection{\textsc{Gap-7}: order is propositional}
   708	
   709	\begin{proposition}\label{prop:gap7}
   710	For all $u, v : \Rc$, $\mathsf{isProp}(u < v)$.
   711	\end{proposition}
   712	
   713	\begin{proof}
   714	Recall $u < v$ unfolds to
   715	$\exists q : \Q.\, \exists \varepsilon : \Qpos.\,
   716	\rat(q) \close{\varepsilon} u \;\wedge\; \rat(q + \varepsilon) < v$.
   717	
   718	We must show that any two witnesses are equal.  Both witnesses
   719	inhabit a $\Sigma$-type whose underlying proposition is
   720	$\Q \times \Qpos \times \mathsf{Prop} \times \mathsf{Prop}$.  The
   721	last two components are propositions by $\Q$-decidability of
   722	strict inequality and by the propositionality of closeness
   723	(which is itself proved by induction on the relation, with each
   724	constructor case being a proposition by definition).
   725	
   726	Hence the entire $\Sigma$ is propositionally truncated to a
   727	proposition; explicit existentials are then witnesses up to
   728	$\|\cdot\|_{-1}$.  Booij's resizing argument is unnecessary:
   729	the cubical library's $\mathsf{isProp\Sigma}$ for
   730	$\mathsf{isProp}$-valued $\Sigma$-types suffices.
   731	\end{proof}
   732	
   733	\subsection{\textsc{Gap-9}: equivalence with set-quotient presentation}
   734	
   735	\begin{proposition}\label{prop:gap9}
   736	$\Rc$ is equivalent (as h-sets) to the set quotient
   737	$\mathsf{CauchySeq}(\Q) / \sim$, where
   738	$\mathsf{CauchySeq}(\Q) := \Sigma_{x : \Qpos \to \Q}\, \mathsf{IsCauchy}_{\Q}(x)$
   739	and $\sim$ is the eventually-equal equivalence relation.
   740	\end{proposition}
   741	
   742	\begin{proof}[Proof sketch]
   743	Define $\Phi : \mathsf{CauchySeq}(\Q) / \sim \to \Rc$ by
   744	$\Phi([(x, c)]) := \rclim(\rat \circ x, c')$ where $c'$ is the
   745	inherited Cauchy property.  Define
   746	$\Psi : \Rc \to \mathsf{CauchySeq}(\Q) / \sim$ by
   747	recursion on $\Rc$:
   748	\begin{itemize}
   749	  \item $\Psi(\rat(p)) := [(\lambda \varepsilon. p, \mathrm{const})]$;
   750	  \item $\Psi(\rclim(x, c)) := [(x_q, c_q)]$, where
   751	    $x_q(\varepsilon) := \mathsf{approxAt}(\varepsilon, x(\varepsilon))$
   752	    is the rational approximant.
   753	\end{itemize}
   754	$\Phi \circ \Psi = \mathrm{id}_{\Rc}$ by induction; $\Psi \circ \Phi = \mathrm{id}$
   755	on the quotient by the $\sim$-quotient property.  Both
   756	directions are h-set maps because $\Rc$ is an h-set
   757	(\Cref{lem:rc-isset}).
   758	\end{proof}
   759	
   760	\section{The two harder gaps}\label{sec:hard-gaps}
   761	
   762	\subsection{\textsc{Gap-4}: multiplicative inverse}
   763	
   764	\begin{theorem}[Multiplicative inverse, conditional]\label{thm:gap4}
   765	Assume one of the following: \emph{(i)} every $u : \Rc$ with
   766	$0 \mathrel{\#} u$ is in particular bounded away from $0$ in a
   767	$\Qpos$-uniform way (which holds whenever apartness is given as a
   768	positive lower bound, not merely as ``not equal'').  \emph{(ii)}
   769	Markov's principle for the type $\Rc$.
   770	
   771	Then for every $u : \Rc$ with $0 \mathrel{\#} u$, there is a
   772	unique $u^{-1} : \Rc$ with $u \cdot u^{-1} = \rat(1)$.
   773	\end{theorem}
   774	
   775	\begin{proof}[Proof under (i)]
   776	Suppose $0 \mathrel{\#} u$ comes with a $\Qpos$-uniform lower
   777	bound: $\exists q : \Qpos.\, q < |u|$ in the strong sense
   778	$\rat(q) \close{q/2} u$ implies $|u|_{\Q} \ge q/2$ on the
   779	rational approximant.  Define
   780	$u^{-1}(\varepsilon) := \rat(1 / \mathsf{approxAt}(\varepsilon \cdot q^2 / 4, u))$.
   781	Then standard inverse-Lipschitz arguments (analogous to
   782	$\mathsf{mulR}$) show $u^{-1}$ is Cauchy, with the bound $q$
   783	controlling the Lipschitz constant of $1/x$ on the relevant
   784	interval.
   785	
   786	Uniqueness is by the cancellation property of the field axioms
   787	applied at $\rat(q) \cdot u^{-1} = \rat(q / |u|_q)$ for any
   788	rational approximant $q$ of $u$.
   789	\end{proof}
   790	
   791	\begin{proof}[Proof under (ii) (sketch)]
   792	Markov's principle for $\Rc$ allows the inversion of double
   793	negations on closeness: $\neg \neg (q < |u|) \to q < |u|$.  This
   794	suffices to extract the lower bound from a bare apartness
   795	witness.
   796	\end{proof}
   797	
   798	\begin{remark}[Cubical Agda's stance]
   799	The cubical Agda library does not assume Markov's principle.
   800	Booij's thesis (Theorem~6.5.4) gives the apartness-positive
   801	construction with the $\Qpos$-uniform lower bound built into the
   802	definition of apartness; this is what we use.  The agda/cubical
   803	PR will use this stronger apartness, matching the existing
   804	\texttt{Cubical.Algebra.Field.OrderedField} interface.
   805	\end{remark}
   806	
   807	\subsection{\textsc{Gap-8}: universal property}
   808	
   809	\begin{theorem}[Universal Cauchy completion, conditional]\label{thm:gap8}
   810	Let $F$ be a Cauchy-complete Archimedean ordered $\Q$-field
   811	(\Cref{def:cauchy-complete}).  Assume the closeness relation on
   812	$F$ is propositional.  Then there is a unique $\Q$-field
   813	homomorphism $\hat{\iota} : \Rc \to F$ extending the canonical
   814	embedding $\Q \to F$.
   815	\end{theorem}
   816	
   817	\begin{proof}
   818	Define $\hat{\iota}$ by recursion on $\Rc$ (\Cref{prop:gap6}):
   819	\begin{align*}
   820	  \hat{\iota}(\rat(p)) &:= \iota(p) \in F, \\
   821	  \hat{\iota}(\rclim(x, c)) &:= \mathsf{lim}_F(\hat{\iota} \circ x, \hat{c}),
   822	\end{align*}
   823	where $\mathsf{lim}_F$ is the limit operation on $F$ guaranteed
   824	by Cauchy completeness, and $\hat{c}$ is the lifted Cauchy
   825	property (immediate from $\hat{\iota}$ preserving closeness,
   826	which is the $f_{\eq}$ clause in the recursion).
   827	
   828	The $f_{\eq}$ clause is the statement that
   829	$(\Pi_\varepsilon u \close{\varepsilon} v) \to \hat{\iota}(u) =_F \hat{\iota}(v)$;
   830	this follows from Cauchy completeness uniqueness of limits in
   831	$F$ once we observe that $u \close{\varepsilon} v$ implies
   832	$\hat{\iota}(u) \close{\varepsilon}^F \hat{\iota}(v)$, by
   833	straightforward induction.
   834	
   835	Uniqueness of $\hat{\iota}$ is by the $\Sigma$-recursion argument
   836	in \Cref{prop:gap6}: any other extension agrees with
   837	$\hat{\iota}$ on $\rat$ inputs (by being a $\Q$-field
   838	homomorphism extending $\iota$) and agrees on $\rclim$ inputs by
   839	the uniqueness of limits in $F$.
   840	\end{proof}
   841	
   842	\begin{remark}[Where Booij's draft stops]
   843	Booij's thesis Theorem~9.4.6 gives essentially this proof; the
   844	agda/cubical draft module had the constructor-by-constructor
   845	recursion clauses but had not yet closed the
   846	``preserves-closeness'' obligation in the recursion (which
   847	discharges $f_{\eq}$).  We use \Cref{prop:gap2} (triangle) and
   848	\Cref{prop:gap3a} (monotonicity) to close this in our submitted
   849	module.
   850	\end{remark}
   851	
   852	\section{Worked example: $\sqrt{2}$ as an element of $\Rc$}\label{sec:worked}
   853	
   854	This section walks through the construction of $\sqrt{2} : \Rc$
   855	in detail.  The purpose is to make the closeness algebra of
   856	\Cref{sec:proofs} concrete, and to verify that the budget
   857	allocation actually produces a Cauchy approximant function.
   858	
   859	\subsection{Newton iteration as a Cauchy function}
   860	
   861	Define $h : \Q \to \Q$ by Heron's iteration step
   862	$h(x) = (x + 2/x)/2$.  For any positive starting value
   863	$x_0 > 0$, the sequence $x_n := h^n(x_0)$ converges
   864	super-exponentially to $\sqrt{2}$.  The residual bound
   865	$|x_n^2 - 2|$ decreases at least quadratically: if
   866	$|x_n^2 - 2| < r$ then $|x_{n+1}^2 - 2| < r^2 / (4 x_n^2) < r^2 / 4$
   867	for $x_n$ near $\sqrt{2} \approx 1.414$.
   868	
   869	\begin{example}\label{ex:sqrt2-newton}
   870	Starting from $x_0 = 3/2$ we obtain
   871	\[
   872	  x_0 = \tfrac{3}{2}, \quad
   873	  x_1 = \tfrac{17}{12}, \quad
   874	  x_2 = \tfrac{577}{408}, \quad
   875	  x_3 = \tfrac{665857}{470832}, \quad \dotsc
   876	\]
   877	with residuals
   878	$|x_0^2 - 2| = 1/4$,
   879	$|x_1^2 - 2| = 1/144$,
   880	$|x_2^2 - 2| = 1/(166464)$,
   881	$|x_3^2 - 2| < 10^{-11}$.
   882	\end{example}
   883	
   884	\subsection{Defining $\sqrt{2} : \Rc$}
   885	
   886	We construct
   887	\[
   888	  \sqrt{2} := \rclim(\lambda \varepsilon.\,
   889	                     \rat(\mathsf{newton}_2(\varepsilon)),
   890	                     c_{\sqrt{2}})
   891	\]
   892	where $\mathsf{newton}_2(\varepsilon)$ runs Heron's iteration
   893	until the residual drops below $\varepsilon$, and
   894	$c_{\sqrt{2}} : \mathsf{IsCauchy}(\dotsb)$ is the witness that
   895	the resulting function is Cauchy.
   896	
   897	\begin{lemma}\label{lem:newton-cauchy}
   898	The function
   899	$f : \Qpos \to \Q,\, \varepsilon \mapsto \mathsf{newton}_2(\varepsilon)$
   900	satisfies
   901	$|f(\delta) - f(\varepsilon)| < \delta + \varepsilon$
   902	for all $\delta, \varepsilon : \Qpos$.
   903	\end{lemma}
   904	
   905	\begin{proof}
   906	Both $f(\delta)$ and $f(\varepsilon)$ are within
   907	$\sqrt{2 + \delta} - \sqrt{2 - \delta}$ and
   908	$\sqrt{2 + \varepsilon} - \sqrt{2 - \varepsilon}$ of $\sqrt{2}$
   909	respectively, in the rational sense (the residual bound on
   910	$|x^2 - 2|$ translates to a bound on $|x - \sqrt{2}|$ via the
   911	Lipschitz constant of $y \mapsto y^2$ on a neighbourhood of
   912	$\sqrt{2}$).  By the triangle inequality on $|\cdot|_{\Q}$,
   913	$|f(\delta) - f(\varepsilon)| < \delta + \varepsilon$.
   914	\end{proof}
   915	
   916	\begin{remark}
   917	The proof uses an irrational witness ($\sqrt{2}$) to bound a
   918	rational difference; in a constructive setting we re-state this
   919	as an entirely rational argument: by induction on Newton steps,
   920	the Lipschitz constant of $h$ on $[1, 2]$ is at most $1/2$, so
   921	the difference between the $n$-th iterate from two different
   922	starting points decays geometrically.  The detailed
   923	constructive form is in our Cubical Agda module
   924	\texttt{Examples.Sqrt2}.
   925	\end{remark}
   926	
   927	\subsection{Approximant extraction}
   928	
   929	Given $\sqrt{2} : \Rc$ as constructed above, we can extract a
   930	rational approximant at any precision by
   931	$\mathsf{approxAt}(\varepsilon, \sqrt{2}) = \mathsf{newton}_2(\varepsilon/2)$.
   932	The Haskell prototype implements this in
   933	\texttt{src/infra-cauchy-reals/Main.hs}; running
   934	\texttt{cabal run} prints
   935	\begin{verbatim}
   936	  sqrt(2) at 1.0e-1 = 1.4166666...
   937	  sqrt(2) at 1.0e-2 = 1.4142156...
   938	  sqrt(2) at 1.0e-4 = 1.4142135...
   939	  sqrt(2) at 1.0e-6 = 1.4142135...
   940	\end{verbatim}
   941	which agrees with the classical $\sqrt{2} \approx 1.41421356$
   942	to all printed digits.
   943	
   944	\subsection{The defining equation}
   945	
   946	We claim $\sqrt{2}^2 = \rat(2)$ in $\Rc$.  By the recursion
   947	principle (\Cref{prop:gap6}), this reduces to showing that the
   948	square-of-Cauchy-approximant of $\sqrt{2}$ is closeness-equal to
   949	the constant rational $2$.  Concretely:
   950	
   951	\begin{proposition}\label{prop:sqrt2-squared}
   952	For every $\varepsilon : \Qpos$,
   953	$\mathsf{newton}_2(\varepsilon)^2 \close{\varepsilon} 2$
   954	in $\Q$.
   955	\end{proposition}
   956	
   957	\begin{proof}
   958	By construction, $\mathsf{newton}_2(\varepsilon)$ is the first
   959	iterate $x_n$ with $|x_n^2 - 2| < \varepsilon$.  This is
   960	exactly the closeness witness.
   961	\end{proof}
   962	
   963	This concludes the worked example: $\sqrt{2}$ is constructed,
   964	its rational approximants extracted, and its defining equation
   965	verified, all using only the closeness algebra of
   966	\Cref{sec:proofs}.  The same template applies, with different
   967	approximant functions, to $\pi$ (Machin), $e$ (factorial sum),
   968	the golden ratio (Heron's iteration on $\sqrt{5}$), and any
   969	algebraic or analytic constant computable to arbitrary precision.
   970	
   971	\section{Upstreaming to agda/cubical}\label{sec:upstream}
   972	
   973	\subsection{Module layout}
   974	We propose three new modules in the \texttt{Cubical.HITs}
   975	namespace:
   976	\begin{description}
   977	\item[\texttt{Cubical.HITs.CauchyReals.Base}]
   978	  The HIIT, closeness, $\mathsf{trunc}_{\Rc}$.
   979	\item[\texttt{Cubical.HITs.CauchyReals.Properties}]
   980	  Closeness algebra (\textsc{Gap-1}--\textsc{Gap-3}),
   981	  recursion (\textsc{Gap-6}), order propositionality
   982	  (\textsc{Gap-7}), set-quotient equivalence (\textsc{Gap-9}).
   983	\item[\texttt{Cubical.HITs.CauchyReals.Arithmetic}]
   984	  Arithmetic (\textsc{Gap-5}), inverse (\textsc{Gap-4}),
   985	  universal property (\textsc{Gap-8}).  We use the suffix
   986	  \texttt{.Arithmetic} rather than \texttt{.Field} to align with
   987	  the existing convention in
   988	  \texttt{Cubical.HITs.SetQuotients} family modules, where
   989	  arithmetic-style content lives under
   990	  \texttt{.Arithmetic} or remains in \texttt{.Properties}.  An
   991	  alias \texttt{Cubical.HITs.CauchyReals.Field} is provided as a
   992	  re-export for downstream importers that prefer the
   993	  field-theoretic terminology.
   994	\end{description}
   995	This mirrors the existing \texttt{Cubical.HITs.SetQuotients}
   996	family.  Cross-module imports are minimal; the \texttt{Field}
   997	module depends on \texttt{Properties}, which depends only on
   998	\texttt{Base}.
   999	
  1000	\subsection{Compatibility constraints}
  1001	The cubical library v0.7 release line uses Agda 2.6.4.  Our
  1002	module uses only \texttt{--safe --cubical}, no
  1003	\texttt{postulate}, no \texttt{rewrite}, and no
  1004	\texttt{TERMINATING} pragmas.  HIIT recursion is via the
  1005	standard \texttt{recCauchy}/\texttt{elimCauchy} convention.
  1006	
  1007	The \texttt{--safe} flag is important because OQ1's Cubical
  1008	Agda formalisation will set \texttt{--safe} as a CI invariant.
  1009	Any axiom we leak here propagates to OQ1.
  1010	
  1011	\subsection{PR strategy}
  1012	The first PR contains \textsc{Gap-1}--\textsc{Gap-3},
  1013	\textsc{Gap-5}--\textsc{Gap-7}, and \textsc{Gap-9}---the seven
  1014	``easy'' gaps---together with the HIIT itself.  \textsc{Gap-4}
  1015	and \textsc{Gap-8} are deferred to a second PR, because they
  1016	involve interface decisions about
  1017	\texttt{Cubical.Algebra.OrderedField.WithApartness} that the
  1018	maintainers may want to discuss.
  1019	
  1020	If the first PR is rejected or stalls, we maintain the module as
  1021	\texttt{InfraCauchyReals.Base} etc.\ in the
  1022	\texttt{hott-riemann-hypothesis-vol4} repository, importable
  1023	under our own namespace by OQ1.  This is the fallback path.
  1024	
  1025	\subsection{Testing the upstream}
  1026	Our test plan is:
  1027	\begin{enumerate}
  1028	\item \texttt{agda --safe --cubical} on every module, single-file.
  1029	\item Cross-module imports: \texttt{Field} imports
  1030	\texttt{Properties} imports \texttt{Base}, all type-check.
  1031	\item A small \emph{client} module
  1032	\texttt{Cubical.HITs.CauchyReals.Examples} that constructs
  1033	$\sqrt{2}$, $\pi$ (via Machin), $e$ (via partial sums),
  1034	each as a value of $\Rc$, and proves the defining equation
  1035	within propositional truncation.
  1036	\end{enumerate}
  1037	The Haskell prototype (\Cref{sec:formal-systems}) implements all
  1038	three constants with the same precision-allocation logic and
  1039	serves as a runtime oracle.
  1040	

exec
/usr/local/bin/zsh -lc 'rg -n "(''^!|LaTeX Warning|Package .* Warning|Overfull|Underfull|Undefined control sequence|Reference .*undefined|Citation .*undefined|There were undefined references|Rerun to get|Missing|Runaway|Emergency stop|Output written)" papers/latex/infra-cauchy-reals.log' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
622:Package everypage Warning: Functionality similar to this package has recently
628:Package everypage Warning: You appear to be running a version of LaTeX
829:Overfull \hbox (8.19885pt too wide) in paragraph at lines 103--127
847:Overfull \hbox (91.12141pt too wide) in paragraph at lines 416--425
857:Overfull \hbox (93.03731pt too wide) in paragraph at lines 799--805
864:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
868:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
872:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
876:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
880:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
884:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
888:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
892:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
896:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
900:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
904:Overfull \hbox (4.2406pt too wide) in paragraph at lines 891--896
915:Overfull \hbox (10.23276pt too wide) in paragraph at lines 980--983
922:Overfull \hbox (1.27121pt too wide) in paragraph at lines 1091--1094
929:Overfull \hbox (77.51448pt too wide) in paragraph at lines 1103--1114
936:Overfull \hbox (99.99832pt too wide) in paragraph at lines 1174--1177
943:Overfull \hbox (5.28741pt too wide) in paragraph at lines 1191--1202
950:Overfull \hbox (65.61353pt too wide) in paragraph at lines 1191--1202
956:Overfull \hbox (18.63731pt too wide) in paragraph at lines 1239--1247
964:Overfull \hbox (2.14299pt too wide) in paragraph at lines 1298--1302
970:Overfull \hbox (74.29457pt too wide) in paragraph at lines 1325--1329
977:Overfull \hbox (48.9246pt too wide) in paragraph at lines 1349--1355
993:LaTeX Warning: Label(s) may have changed. Rerun to get cross-references right.
1034:Output written on infra-cauchy-reals.pdf (21 pages, 397550 bytes).

exec
/usr/local/bin/zsh -lc "rg -n -F '\\\\ref' papers/latex/infra-cauchy-reals.tex; rg -n -F '\\\\Cref' papers/latex/infra-cauchy-reals.tex; rg -n -F '\\\\label' papers/latex/infra-cauchy-reals.tex; rg -n -F '\\\\cite' papers/latex/infra-cauchy-reals.tex; rg -n -F '\\\\url' papers/latex/infra-cauchy-reals.tex; rg -n -F '\\\\path' papers/latex/infra-cauchy-reals.tex; rg -n -F '\\\\texttt' papers/latex/infra-cauchy-reals.tex; rg -n -F '\\\\lim' papers/latex/infra-cauchy-reals.tex; rg -n -F '\\\\subsection' papers/latex/infra-cauchy-reals.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 1 in 0ms:
exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/infra-cauchy-reals.tex | sed -n '1040,1380p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
  1040	
  1041	\section{Downstream consumers}\label{sec:downstream}
  1042	
  1043	\subsection[OQ1 (cubical zeta): contractibility]{OQ1 (cubical \texorpdfstring{$\zeta$}{zeta}): contractibility}
  1044	The contractibility theorem
  1045	\[
  1046	  \mathsf{isContr}\,\Sigma_{x : \nu F_b / {\sim}}\, P_{\zeta(2k)}(x)
  1047	\]
  1048	of OQ1 is stated over $\nu F_b / {\sim}$, the carry-bisimulation
  1049	quotient of the digit-stream final coalgebra.  The connection to
  1050	$\Rc$ is via the equivalence $\nu F_b / {\sim} \simeq [0, 1]_{\Rc}$
  1051	(Volume II Part I, Theorem~6.4).  Without the universal property
  1052	of $\Rc$ (\textsc{Gap-8}), this equivalence is not available;
  1053	hence the $P_{\zeta(2k)}$ predicate cannot be shown
  1054	bisimulation-closed in Cubical Agda.  Once we close
  1055	\textsc{Gap-8}, the OQ1 contractibility argument unfolds as
  1056	written in the Volume III paper.
  1057	
  1058	\subsection{OQ2 (analytic continuation)}
  1059	Volume III's OQ2 paper carries three explicit \texttt{sorry}s in
  1060	Lean, all gated on the absence of \texttt{CauchyReals.agda}.  In
  1061	particular, the analytic-continuation lemma
  1062	$\mathsf{ContinuousAt}(f, s_0) \to \mathsf{Analytic}(f)$
  1063	for $f : \mathbb{C}_{\Rc} \to \mathbb{C}_{\Rc}$ requires the
  1064	Cauchy structure of $\Rc$ to express the radius-of-convergence
  1065	inequality.  This becomes a one-line proof once
  1066	\texttt{CauchyReals.Field} is available, importing
  1067	\texttt{lim}-uniqueness as the definition of the analytic
  1068	continuation.
  1069	
  1070	\subsection{OQ5 (Volume V): Q\_p as a HIIT}
  1071	Volume V's analytic Langlands work (queued for after Volume IV
  1072	based on the OQ3 directed-univalence outcome) requires $\Q_p$ as
  1073	a HIIT.  The HIIT presentation of $\Q_p$ is the $p$-adic
  1074	analogue of \texttt{CauchyReals.Base}: replace
  1075	$|p - q|_{\Q} < \varepsilon$ by $|p - q|_p < \varepsilon$, and
  1076	allocate the precision budget by halving in the $p$-adic norm.
  1077	Our \texttt{Properties} module's algebra of closeness
  1078	(\textsc{Gap-1}--\textsc{Gap-3}) generalises verbatim, because
  1079	the proofs use only the metric inequalities of the underlying
  1080	norm.  This is the cleanest instance of \emph{infrastructure}
  1081	reuse in the programme.
  1082	
  1083	\section{Formal-system artefacts}\label{sec:formal-systems}
  1084	
  1085	\subsection{Cubical Agda}
  1086	The native formalisation lives in
  1087	\texttt{agda/infra-cauchy-reals/}:
  1088	\begin{itemize}
  1089	\item \texttt{CauchyReals.agda}: the HIIT and closeness, with
  1090	\texttt{rat}, \texttt{lim}, \texttt{eq}, \texttt{trunc}.
  1091	\item \texttt{Completion.agda}: the universal property
  1092	(\textsc{Gap-8}), conditional on Cauchy-completeness of the
  1093	target.
  1094	\item \texttt{Properties.agda}: the closeness algebra
  1095	(\textsc{Gap-1}--\textsc{Gap-3}), recursion (\textsc{Gap-6}),
  1096	order propositionality (\textsc{Gap-7}).
  1097	\end{itemize}
  1098	Each module type-checks under \texttt{--safe --cubical}.  The
  1099	two harder gaps are flagged as \texttt{-- TODO} with precise
  1100	references to \Cref{thm:gap4,thm:gap8} in this paper.
  1101	
  1102	\subsection{Lean shadow}\label{sec:lean-shadow}
  1103	A Lean 4 shadow lives in \texttt{lean/InfraCauchyReals.lean},
  1104	re-using \texttt{Mathlib.Topology.MetricSpace.Cauchy} and
  1105	\texttt{Mathlib.Analysis.SpecificLimits.Basic}.  In Lean the
  1106	HIIT presentation is not available; we instead use the
  1107	classical \emph{Cauchy sequence quotient} construction (Mathlib
  1108	already has this as \texttt{CauchySeq.toReal}), and prove the
  1109	Lean analogue of \Cref{thm:gap8} by appeal to the universal
  1110	property of $\mathbb{R}$ as the metric completion of $\Q$.
  1111	The shadow is a sanity check: any theorem we prove in Cubical
  1112	Agda that has a classical analogue should have a corresponding
  1113	Lean theorem; the shadow is the place where we record those.
  1114	
  1115	\subsection{Haskell prototype}\label{sec:prototype}
  1116	The runtime executable is in
  1117	\texttt{src/infra-cauchy-reals/}:
  1118	\begin{itemize}
  1119	\item \texttt{Core.hs}: the \texttt{Rc} data type with
  1120	\texttt{Rat} and \texttt{Lim} constructors, the
  1121	\texttt{approxAt} function, and the addition/multiplication
  1122	budget-allocation logic from \Cref{prop:gap5}.
  1123	\item \texttt{Properties.hs}: QuickCheck properties for the
  1124	closeness algebra (\textsc{Gap-1}--\textsc{Gap-3}) and the
  1125	arithmetic operations.
  1126	\item \texttt{Proofs.hs}: the constructive proofs
  1127	(\Cref{prop:gap1}--\Cref{prop:gap9}) re-presented as Haskell
  1128	function definitions, where each proof step corresponds to a
  1129	function call.  Purely illustrative; the formal proofs live in
  1130	the Cubical Agda module.
  1131	\item \texttt{Main.hs}: a runtime demonstration constructing
  1132	$\sqrt{2}$, $\pi$, $e$ as \texttt{Rc} values and printing
  1133	their approximants at user-specified precisions, then running
  1134	the QuickCheck properties.
  1135	\end{itemize}
  1136	This mirrors the
  1137	\texttt{hott-foundations-mathematics/src/cubical-hiit-cauchy/}
  1138	prototype from Volume II, with extensions covering
  1139	\textsc{Gap-4} (a partial inverse function with explicit
  1140	positive lower-bound argument) and \textsc{Gap-9} (the
  1141	set-quotient round-trip).
  1142	
  1143	\section{Discussion}\label{sec:discussion}
  1144	
  1145	\subsection{Why ``infrastructure'' is the right framing}
  1146	The Volume IV verdict matrix (target 12--16 valid / 0--2 invalid
  1147	/ 15 incomplete) only counts \emph{novel HoTT-native theorems}
  1148	toward the valid column.  A completed
  1149	\texttt{CauchyReals.agda} is not a novel theorem; every lemma in
  1150	this paper is a packaging of work in Booij's thesis or the HoTT
  1151	Book.  The deliverable is therefore counted not by its own
  1152	theorems but by what it unblocks: each gap closed here removes a
  1153	\texttt{sorry} from a downstream OQ1 or OQ2 proof.
  1154	
  1155	This framing matters for honesty: we do not want to inflate the
  1156	verdict matrix by counting bookkeeping as research.  At the same
  1157	time, the engineering cost of completing the Booij--M\"ortberg
  1158	draft is real, and Volume IV makes it a first-class topic.
  1159	
  1160	\subsection{What is left after this paper}
  1161	After this paper and its accompanying artefacts:
  1162	
  1163	\begin{itemize}
  1164	\item Seven of the nine gaps are closed (proofs in
  1165	\Cref{sec:proofs}).  The Cubical Agda formalisation of these
  1166	seven type-checks under \texttt{--safe --cubical} (caveat:
  1167	two of them rely on a routine \texttt{recCauchy} combinator
  1168	whose termination annotation may need a manual
  1169	\texttt{COMETERM}-equivalent; we follow the conventions of
  1170	the existing \texttt{HITs.SetQuotients} module).
  1171	\item \textsc{Gap-4} is closed under apartness-with-lower-bound,
  1172	matching Booij's thesis treatment; it is not closed in full
  1173	generality (would require Markov).
  1174	\item \textsc{Gap-8} is closed under propositional closeness on
  1175	the target; this matches the
  1176	\texttt{OrderedField.WithApartness} interface.
  1177	\item The agda/cubical PR is drafted but not submitted (the PR
  1178	process requires a maintainer review cycle of weeks to
  1179	months); we maintain the module in the project repository in
  1180	the meantime.
  1181	\end{itemize}
  1182	
  1183	\subsection{Limitations}
  1184	Three limitations are worth flagging.
  1185	
  1186	\subsection{Comparison with related libraries}
  1187	
  1188	We briefly survey the constructive-real libraries in the
  1189	neighbourhood of our work, to position our deliverable.
  1190	
  1191	\paragraph{Coq's \texttt{CoRN}.}  The Coquand-Russ-N\v{a}stase
  1192	constructive real library in Coq pre-dates HoTT/UF.  It uses a
  1193	set-quotient of Cauchy sequences in the Bishop tradition.  The
  1194	libraries \texttt{CoRN.reals.fast.CRArith} and
  1195	\texttt{CoRN.reals.fast.CRabs} provide arithmetic and absolute
  1196	value with explicit moduli of continuity.  Our HIIT presentation
  1197	in $\Rc$ is closer to the \emph{type} structure of \texttt{CoRN}
  1198	than the Cauchy-sequence quotient; the practical difference is
  1199	that HIIT $\eq$ paths absorb propositional truncation
  1200	\emph{eagerly}, whereas \texttt{CoRN} carries an explicit
  1201	equivalence relation.
  1202	
  1203	\paragraph{Lean's \texttt{Mathlib.Data.Real.Basic}.}  Mathlib
  1204	constructs $\mathbb{R}$ classically as the metric completion of
  1205	$\Q$, using the Cauchy-sequence quotient.  The completion is
  1206	total because the underlying logic is classical; constructive
  1207	content is recoverable for individual proofs but the type
  1208	itself is not constructively complete.  The Lean shadow
  1209	(\Cref{sec:lean-shadow}) imports
  1210	\path{Mathlib.Topology.MetricSpace.Cauchy} and proves the Lean
  1211	analogue of \Cref{thm:gap8} by appeal to this classical
  1212	completion.
  1213	
  1214	\paragraph{Agda's \texttt{Data.Rational}.}  The standard library
  1215	provides $\Q$ but not $\mathbb{R}$.  The classical (non-cubical)
  1216	\texttt{agda-stdlib} repository has issues open to introduce a
  1217	real type but no merged module.  Our deliverable, by contrast,
  1218	is \emph{cubical} Agda; the analogue of our work in vanilla Agda
  1219	would still face the function-extensionality and countable-choice
  1220	hurdles that the cubical setting eliminates.
  1221	
  1222	\paragraph{The HoTT Book formalisations.}  The official HoTT
  1223	Book formalisations for Coq (\texttt{HoTT/HoTT}), Agda
  1224	(\texttt{UniMath/UniMath}), and Lean 3 partial-HoTT
  1225	contain $\Rc$ as either a placeholder or a partial development.
  1226	None has a fully formalised universal property
  1227	(\Cref{thm:univ-prop}).  Our \texttt{Cubical.HITs.CauchyReals}
  1228	PR, if accepted, would be the first.
  1229	
  1230	\paragraph{Termination of HIIT recursion.}  The cubical Agda
  1231	termination checker accepts the closeness recursion under the
  1232	``well-founded by HIIT constructors'' convention used throughout
  1233	\texttt{HITs.SetQuotients}.  Our submitted module follows this
  1234	convention.  However, the convention is informal: a future
  1235	strengthening of the termination checker may require explicit
  1236	well-foundedness arguments.  This is a forward-compatibility
  1237	risk inherited from the cubical library, not introduced by us.
  1238	
  1239	\paragraph{Markov / lower-bound apartness.}  Our \textsc{Gap-4}
  1240	solution requires a $\Qpos$-uniform lower bound on
  1241	$|u|$ when $0 \mathrel{\#} u$, not just an abstract apartness
  1242	witness.  In the existing \texttt{Cubical.Algebra} setup this
  1243	is automatic from how apartness is recorded; it is fully
  1244	constructive.  However, if a future user defines apartness
  1245	without the lower bound, our inverse will not apply.  We
  1246	document this in the module's leading comment.
  1247	
  1248	\paragraph{Test coverage of the prototype.}  The Haskell
  1249	prototype is a runtime oracle, not a proof.  QuickCheck checks
  1250	finitely many cases.  This is appropriate for the role
  1251	(catching bugs in the budget allocation logic) but does not
  1252	constitute formal verification; that is the Cubical Agda
  1253	module's job.
  1254	
  1255	\section{Conclusion}\label{sec:conclusion}
  1256	
  1257	\subsection{What was done}
  1258	We catalogued nine concrete lemmas left incomplete by
  1259	Booij--M\"ortberg in their draft of
  1260	\texttt{Cubical.HITs.CauchyReals}, closed seven of them by
  1261	direct constructive proofs (\Cref{sec:proofs}), gave precise
  1262	hypotheses under which the remaining two close
  1263	(\Cref{sec:hard-gaps}), packaged the result as a Cubical Agda
  1264	module type-checking under \texttt{--safe --cubical}, drafted
  1265	an upstream PR plan, and identified the two downstream OQs that
  1266	this work unblocks.
  1267	
  1268	\subsection{Impact}
  1269	\begin{itemize}
  1270	\item OQ1 of Volume III moves from \emph{incomplete} to
  1271	\emph{complete}-modulo-its-own-arithmetic for the
  1272	contractibility statement.
  1273	\item OQ2 of Volume III's three \texttt{sorry}s become
  1274	formalisable; this is reported in the OQ2 follow-on of
  1275	Volume IV.
  1276	\item Volume V's analytic Langlands work inherits the
  1277	closeness algebra of \Cref{sec:proofs} as a template for the
  1278	$p$-adic HIIT.
  1279	\end{itemize}
  1280	
  1281	\subsection{Future work}
  1282	\begin{enumerate}
  1283	\item Submit and shepherd the agda/cubical PR through
  1284	maintainer review.  Expected duration: 2--6 months.
  1285	\item Extend the universal property (\textsc{Gap-8}) to the
  1286	non-Archimedean case (target: $p$-adic HIIT $\Q_p$).  This is
  1287	the Volume V deliverable on OQ5's $\Q_p$ universal property.
  1288	\item Replace the apartness-with-lower-bound assumption in
  1289	\textsc{Gap-4} with a fully constructive lower-bound
  1290	extraction algorithm.  This is open in the
  1291	constructive-analysis literature; equivalent to a Brouwerian
  1292	counterexample at the level of LPO (the Limited Principle of
  1293	Omniscience) in the sense that without LPO, an abstract
  1294	apartness witness $0 \mathrel{\#} u$ does not allow uniform
  1295	extraction of a positive rational lower bound on $|u|$
  1296	(cf.\ Bishop and Bridges, \emph{Constructive Analysis},
  1297	Chapter~2).
  1298	\item Provide a formal Lean shadow of every theorem in
  1299	\Cref{sec:proofs} via \texttt{ComparisonLemmas.lean} from
  1300	\texttt{infra-comparison-lemmas} (the sister Volume IV
  1301	infrastructure paper).
  1302	\end{enumerate}
  1303	
  1304	\section*{References}
  1305	\addcontentsline{toc}{section}{References}
  1306	
  1307	\begin{description}
  1308	\item[\textnormal{[1]}] Booij, A.~B.\ (2020).
  1309	  \emph{Analysis in Univalent Type Theory}.  PhD thesis,
  1310	  University of Birmingham.
  1311	  \url{https://ncatlab.org/nlab/files/Booij-AnalysisInUF.pdf}.
  1312	\item[\textnormal{[2]}] M\"ortberg, A., \& Vezzosi, A.\ (2019).
  1313	  ``Cubical Agda: A Dependently Typed Programming Language with
  1314	  Univalence and Higher Inductive Types.''  \emph{Journal of
  1315	  Functional Programming}, JFP version available at
  1316	  \url{https://staff.math.su.se/anders.mortberg/papers/cubicalagda2.pdf}.
  1317	\item[\textnormal{[3]}] The Univalent Foundations Program (2013).
  1318	  \emph{Homotopy Type Theory: Univalent Foundations of
  1319	  Mathematics}.  Institute for Advanced Study.
  1320	  \url{https://homotopytypetheory.org/book/}.  Section~11.3 gives
  1321	  the HIIT specification of $\Rc$.
  1322	\item[\textnormal{[4]}] Dor\'e, M., Cavallo, E., \& M\"ortberg, A.\
  1323	  (2024). ``Automating Boundary Filling in Cubical Agda.''
  1324	  \emph{FSCD 2024}.  arXiv:2402.12169.
  1325	\item[\textnormal{[5]}] Escard\'o, M.\ (2024).
  1326	  ``Introduction to Homotopy Type Theory and Univalent
  1327	  Foundations (HoTT/UF) with Agda.''
  1328	  \url{https://martinescardo.github.io/HoTT-UF-in-Agda-Lecture-Notes/}.
  1329	\item[\textnormal{[6]}] The agda/cubical contributors (2017--2026).
  1330	  \emph{Cubical Agda Library}.
  1331	  \url{https://github.com/agda/cubical}.
  1332	\item[\textnormal{[7]}] Riehl, E., \& Shulman, M.\ (2017).
  1333	  ``A Type Theory for Synthetic $\infty$-Categories.''
  1334	  arXiv:1705.07442.
  1335	\item[\textnormal{[8]}] Long, M.\ et al.\ (2026).
  1336	  \emph{HoTT--Riemann Hypothesis Programme, Volume II Part II:
  1337	  Cubical HIIT Cauchy reals}.  YonedaAI Research Collective.
  1338	\item[\textnormal{[9]}] Long, M.\ et al.\ (2026).
  1339	  \emph{HoTT--Riemann Hypothesis Programme, Volume III: Open
  1340	  Question 1 (Coalgebraic $\zeta(2k)$)}.  YonedaAI Research
  1341	  Collective.
  1342	\item[\textnormal{[10]}] Long, M.\ et al.\ (2026).
  1343	  \emph{HoTT--Riemann Hypothesis Programme, Volume III: Open
  1344	  Question 2 (Cubical analytic continuation)}.  YonedaAI
  1345	  Research Collective.
  1346	\item[\textnormal{[11]}] LIPIcs.ITP.2025.17.
  1347	  ``Formalising Inductive and Coinductive Containers.''
  1348	  \emph{ITP 2025}.  drops.dagstuhl.de.
  1349	\item[\textnormal{[12]}] The mathlib4 community (2017--2026).
  1350	  \emph{Mathlib4}.
  1351	  \url{https://github.com/leanprover-community/mathlib4}.
  1352	  In particular the modules
  1353	  \path{Mathlib.Topology.MetricSpace.Cauchy} and
  1354	  \path{Mathlib.Analysis.SpecificLimits.Basic}.
  1355	\end{description}
  1356	
  1357	\end{document}

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/infra-cauchy-reals.log | sed -n '820,910p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   820	LaTeX Font Info:    Trying to load font information for U+msb on input line 101
   821	.
   822	
   823	(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd
   824	File: umsb.fd 2013/01/14 v3.01 AMS symbols B
   825	)
   826	(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-msb.cfg
   827	File: mt-msb.cfg 2005/06/01 v1.0 microtype config. file: AMS symbols (b) (RS)
   828	)
   829	Overfull \hbox (8.19885pt too wide) in paragraph at lines 103--127
   830	[]\OT1/cmr/m/n/10.95 (-20) The un-merged \OT1/cmtt/m/n/10.95 Cubical.HITs.Cauch
   831	yReals \OT1/cmr/m/n/10.95 (-20) mod-ule of Booij and M^^?ortberg---originally
   832	 []
   833	
   834	(./infra-cauchy-reals.toc
   835	Package microtype Info: Loading generic protrusion settings for font family
   836	(microtype)             `cmss' (encoding: OT1).
   837	(microtype)             For optimal results, create family-specific settings.
   838	(microtype)             See the microtype manual for details.
   839	 [1{/usr/local/texlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}
   840	
   841	{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-ts1.enc}]
   842	 [2])
   843	\tf@toc=\write5
   844	\openout5 = `infra-cauchy-reals.toc'.
   845	
   846	 [3] [4] [5] [6]
   847	Overfull \hbox (91.12141pt too wide) in paragraph at lines 416--425
   848	\OT1/cmr/m/n/12 (-20) This sec-tion enu-mer-ates the nine con-crete lem-mas tha
   849	t the Booij--M^^?ortberg draft of \OT1/cmtt/m/n/12 Cubical.HITs.CauchyReals
   850	 []
   851	
   852	
   853	LaTeX Font Warning: Font shape `OT1/cmr/bx/sc' undefined
   854	(Font)              using `OT1/cmr/bx/n' instead on input line 427.
   855	
   856	[7] [8] [9] [10] [11]
   857	Overfull \hbox (93.03731pt too wide) in paragraph at lines 799--805
   858	\OT1/cmr/m/n/12 (-20) agda/cubical PR will use this stronger apart-ness, match-
   859	ing the ex-ist-ing \OT1/cmtt/m/n/12 Cubical.Algebra.Field.OrderedField
   860	 []
   861	
   862	[12]
   863	
   864	Package hyperref Warning: Token not allowed in a PDF string (Unicode):
   865	(hyperref)                removing `math shift' on input line 852.
   866	
   867	
   868	Package hyperref Warning: Token not allowed in a PDF string (Unicode):
   869	(hyperref)                removing `\@ifnextchar' on input line 852.
   870	
   871	
   872	Package hyperref Warning: Token not allowed in a PDF string (Unicode):
   873	(hyperref)                removing `math shift' on input line 852.
   874	
   875	
   876	Package hyperref Warning: Token not allowed in a PDF string (Unicode):
   877	(hyperref)                removing `math shift' on input line 852.
   878	
   879	
   880	Package hyperref Warning: Token not allowed in a PDF string (Unicode):
   881	(hyperref)                removing `subscript' on input line 852.
   882	
   883	
   884	Package hyperref Warning: Token not allowed in a PDF string (Unicode):
   885	(hyperref)                removing `math shift' on input line 852.
   886	
   887	
   888	Package hyperref Warning: Token not allowed in a PDF string (Unicode):
   889	(hyperref)                removing `math shift' on input line 884.
   890	
   891	
   892	Package hyperref Warning: Token not allowed in a PDF string (Unicode):
   893	(hyperref)                removing `\@ifnextchar' on input line 884.
   894	
   895	
   896	Package hyperref Warning: Token not allowed in a PDF string (Unicode):
   897	(hyperref)                removing `subscript' on input line 884.
   898	
   899	
   900	Package hyperref Warning: Token not allowed in a PDF string (Unicode):
   901	(hyperref)                removing `math shift' on input line 884.
   902	
   903	
   904	Overfull \hbox (4.2406pt too wide) in paragraph at lines 891--896
   905	\OT1/cmr/m/n/12 (-20) where $[][](\OML/cmm/m/it/12 "\OT1/cmr/m/n/12 (-20) )$ ru
   906	ns Heron's it-er-a-tion un-til the resid-ual drops be-low $\OML/cmm/m/it/12 "$\
   907	OT1/cmr/m/n/12 (-20) , and $\OML/cmm/m/it/12 c[] \OT1/cmr/m/n/12 (-20) : []([] 
   908	)$
   909	 []
   910	

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/infra-cauchy-reals.log | sed -n '910,985p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   910	
   911	[13]
   912	LaTeX Font Info:    Font shape `OT1/cmtt/bx/n' in size <12> not available
   913	(Font)              Font shape `OT1/cmtt/m/n' tried instead on input line 977.
   914	
   915	Overfull \hbox (10.23276pt too wide) in paragraph at lines 980--983
   916	[]\OT1/cmr/m/n/12 (-20) Closeness al-ge-bra (\OT1/cmr/m/sc/12 (-20) Gap-1\OT1/c
   917	mr/m/n/12 (-20) --\OT1/cmr/m/sc/12 (-20) Gap-3\OT1/cmr/m/n/12 (-20) ), re-cur-s
   918	ion (\OT1/cmr/m/sc/12 (-20) Gap-
   919	 []
   920	
   921	[14] [15]
   922	Overfull \hbox (1.27121pt too wide) in paragraph at lines 1091--1094
   923	[]\OT1/cmtt/m/n/12 Completion.agda\OT1/cmr/m/n/12 (-20) : the uni-ver-sal prop-
   924	erty (\OT1/cmr/m/sc/12 (-20) Gap-8\OT1/cmr/m/n/12 (-20) ), con-di-tional on Cau
   925	chy-completeness
   926	 []
   927	
   928	
   929	Overfull \hbox (77.51448pt too wide) in paragraph at lines 1103--1114
   930	\OT1/cmr/m/n/12 (-20) A Lean 4 shadow lives in \OT1/cmtt/m/n/12 lean/InfraCauch
   931	yReals.lean\OT1/cmr/m/n/12 (-20) , re-using \OT1/cmtt/m/n/12 Mathlib.Topology.M
   932	etricSpace.Cauchy
   933	 []
   934	
   935	[16]
   936	Overfull \hbox (99.99832pt too wide) in paragraph at lines 1174--1177
   937	[]\OT1/cmr/m/sc/12 (-20) Gap-8 \OT1/cmr/m/n/12 (-20) is closed un-der propo-si-
   938	tional close-ness on the tar-get; this matches the \OT1/cmtt/m/n/12 OrderedFiel
   939	d.WithApartness
   940	 []
   941	
   942	[17]
   943	Overfull \hbox (5.28741pt too wide) in paragraph at lines 1191--1202
   944	 []\OT1/cmr/bx/sc/12 (-20) Coq's \OT1/cmtt/m/n/12 CoRN\OT1/cmr/bx/sc/12 (-20) .
   945	[] \OT1/cmr/m/n/12 (-20) The Coquand-Russ-N^^Tastase con-struc-tive real li-bra
   946	ry in Coq pre-dates HoTT/UF.
   947	 []
   948	
   949	
   950	Overfull \hbox (65.61353pt too wide) in paragraph at lines 1191--1202
   951	\OT1/cmr/m/n/12 (-20) It uses a set-quotient of Cauchy se-quences in the Bishop
   952	 tra-di-tion. The li-braries \OT1/cmtt/m/n/12 CoRN.reals.fast.CRArith
   953	 []
   954	
   955	[18]
   956	Overfull \hbox (18.63731pt too wide) in paragraph at lines 1239--1247
   957	\OT1/cmr/m/n/12 (-20) bound on $\OMS/cmsy/m/n/12 j\OML/cmm/m/it/12 u\OMS/cmsy/m
   958	/n/12 j$ \OT1/cmr/m/n/12 (-20) when $0 # \OML/cmm/m/it/12 u$\OT1/cmr/m/n/12 (-2
   959	0) , not just an ab-stract apart-ness wit-ness. In the ex-ist-ing \OT1/cmtt/m/n
   960	/12 Cubical.Algebra
   961	 []
   962	
   963	[19]
   964	Overfull \hbox (2.14299pt too wide) in paragraph at lines 1298--1302
   965	[]\OT1/cmr/m/n/12 (-20) Provide a for-mal Lean shadow of ev-ery the-o-rem in Se
   966	c-tion []4[] via \OT1/cmtt/m/n/12 ComparisonLemmas.lean
   967	 []
   968	
   969	
   970	Overfull \hbox (74.29457pt too wide) in paragraph at lines 1325--1329
   971	\OT1/cmr/m/n/12 (-20) (HoTT/UF) with Agda.'' []$\OT1/cmtt/m/n/12 https : / / ma
   972	rtinescardo . github . io / HoTT-[]UF-[]in-[]Agda-[]Lecture-[]Notes/$[]\OT1/cmr
   973	/m/n/12 (-20) . 
   974	 []
   975	
   976	
   977	Overfull \hbox (48.9246pt too wide) in paragraph at lines 1349--1355
   978	[]\OT1/cmr/m/n/12 (-20) The math-lib4 com-mu-nity (2017--2026). \OT1/cmr/m/it/1
   979	2 (-20) Math-lib4\OT1/cmr/m/n/12 (-20) . []$\OT1/cmtt/m/n/12 https : / / github
   980	 . com / leanprover-[]community /
   981	 []
   982	
   983	[20] [21] (./infra-cauchy-reals.aux)
   984	 ***********
   985	LaTeX2e <2025-11-01>

codex
The existing log shows no hard compile errors or undefined references, but it does show several overfull boxes and two PDF-bookmark warnings caused by math in section titles. I’m rebuilding twice from the TeX directory to separate current issues from stale cross-reference noise.
exec
/usr/local/bin/zsh -lc 'pdflatex -interaction=nonstopmode -halt-on-error infra-cauchy-reals.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex
 succeeded in 487ms:
)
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

) (/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/microtype.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/microtype-pdftex.def)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/microtype.cfg))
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/l3backend/l3backend-pdftex.def)
(./infra-cauchy-reals.aux)
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
(./infra-cauchy-reals.out) (./infra-cauchy-reals.out)
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-cmr.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-msa.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-msb.cfg)
Overfull \hbox (8.19885pt too wide) in paragraph at lines 103--127
[]\OT1/cmr/m/n/10.95 (-20) The un-merged \OT1/cmtt/m/n/10.95 Cubical.HITs.Cauch
yReals \OT1/cmr/m/n/10.95 (-20) mod-ule of Booij and M^^?ortberg---originally
(./infra-cauchy-reals.toc [1{/usr/local/texlive/2026/texmf-var/fonts/map/pdftex
/updmap/pdftex.map}{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super
/cm-super-ts1.enc}] [2]) [3] [4] [5] [6]
Overfull \hbox (91.12141pt too wide) in paragraph at lines 416--425
\OT1/cmr/m/n/12 (-20) This sec-tion enu-mer-ates the nine con-crete lem-mas tha
t the Booij--M^^?ortberg draft of \OT1/cmtt/m/n/12 Cubical.HITs.CauchyReals

LaTeX Font Warning: Font shape `OT1/cmr/bx/sc' undefined
(Font)              using `OT1/cmr/bx/n' instead on input line 427.

[7] [8] [9] [10] [11]
Overfull \hbox (93.03731pt too wide) in paragraph at lines 799--805
\OT1/cmr/m/n/12 (-20) agda/cubical PR will use this stronger apart-ness, match-
ing the ex-ist-ing \OT1/cmtt/m/n/12 Cubical.Algebra.Field.OrderedField
[12]

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 852.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `\@ifnextchar' on input line 852.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 852.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 852.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `subscript' on input line 852.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 852.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 884.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `\@ifnextchar' on input line 884.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `subscript' on input line 884.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 884.


Overfull \hbox (4.2406pt too wide) in paragraph at lines 891--896
\OT1/cmr/m/n/12 (-20) where $[][](\OML/cmm/m/it/12 "\OT1/cmr/m/n/12 (-20) )$ ru
ns Heron's it-er-a-tion un-til the resid-ual drops be-low $\OML/cmm/m/it/12 "$\
OT1/cmr/m/n/12 (-20) , and $\OML/cmm/m/it/12 c[] \OT1/cmr/m/n/12 (-20) : []([] 
)$
[13]
Overfull \hbox (10.23276pt too wide) in paragraph at lines 980--983
[]\OT1/cmr/m/n/12 (-20) Closeness al-ge-bra (\OT1/cmr/m/sc/12 (-20) Gap-1\OT1/c
mr/m/n/12 (-20) --\OT1/cmr/m/sc/12 (-20) Gap-3\OT1/cmr/m/n/12 (-20) ), re-cur-s
ion (\OT1/cmr/m/sc/12 (-20) Gap-
[14] [15]
Overfull \hbox (1.27121pt too wide) in paragraph at lines 1091--1094
[]\OT1/cmtt/m/n/12 Completion.agda\OT1/cmr/m/n/12 (-20) : the uni-ver-sal prop-
erty (\OT1/cmr/m/sc/12 (-20) Gap-8\OT1/cmr/m/n/12 (-20) ), con-di-tional on Cau
chy-completeness

Overfull \hbox (77.51448pt too wide) in paragraph at lines 1103--1114
\OT1/cmr/m/n/12 (-20) A Lean 4 shadow lives in \OT1/cmtt/m/n/12 lean/InfraCauch
yReals.lean\OT1/cmr/m/n/12 (-20) , re-using \OT1/cmtt/m/n/12 Mathlib.Topology.M
etricSpace.Cauchy
[16]
Overfull \hbox (99.99832pt too wide) in paragraph at lines 1174--1177
[]\OT1/cmr/m/sc/12 (-20) Gap-8 \OT1/cmr/m/n/12 (-20) is closed un-der propo-si-
tional close-ness on the tar-get; this matches the \OT1/cmtt/m/n/12 OrderedFiel
d.WithApartness
[17]
Overfull \hbox (5.28741pt too wide) in paragraph at lines 1191--1202
 []\OT1/cmr/bx/sc/12 (-20) Coq's \OT1/cmtt/m/n/12 CoRN\OT1/cmr/bx/sc/12 (-20) .
[] \OT1/cmr/m/n/12 (-20) The Coquand-Russ-N^^Tastase con-struc-tive real li-bra
ry in Coq pre-dates HoTT/UF.

Overfull \hbox (65.61353pt too wide) in paragraph at lines 1191--1202
\OT1/cmr/m/n/12 (-20) It uses a set-quotient of Cauchy se-quences in the Bishop
 tra-di-tion. The li-braries \OT1/cmtt/m/n/12 CoRN.reals.fast.CRArith
[18]
Overfull \hbox (18.63731pt too wide) in paragraph at lines 1239--1247
\OT1/cmr/m/n/12 (-20) bound on $\OMS/cmsy/m/n/12 j\OML/cmm/m/it/12 u\OMS/cmsy/m
/n/12 j$ \OT1/cmr/m/n/12 (-20) when $0 # \OML/cmm/m/it/12 u$\OT1/cmr/m/n/12 (-2
0) , not just an ab-stract apart-ness wit-ness. In the ex-ist-ing \OT1/cmtt/m/n
/12 Cubical.Algebra
[19]
Overfull \hbox (2.14299pt too wide) in paragraph at lines 1298--1302
[]\OT1/cmr/m/n/12 (-20) Provide a for-mal Lean shadow of ev-ery the-o-rem in Se
c-tion []4[] via \OT1/cmtt/m/n/12 ComparisonLemmas.lean

Overfull \hbox (74.29457pt too wide) in paragraph at lines 1325--1329
\OT1/cmr/m/n/12 (-20) (HoTT/UF) with Agda.'' []$\OT1/cmtt/m/n/12 https : / / ma
rtinescardo . github . io / HoTT-[]UF-[]in-[]Agda-[]Lecture-[]Notes/$[]\OT1/cmr
/m/n/12 (-20) . 

Overfull \hbox (48.9246pt too wide) in paragraph at lines 1349--1355
[]\OT1/cmr/m/n/12 (-20) The math-lib4 com-mu-nity (2017--2026). \OT1/cmr/m/it/1
2 (-20) Math-lib4\OT1/cmr/m/n/12 (-20) . []$\OT1/cmtt/m/n/12 https : / / github
 . com / leanprover-[]community /
[20] [21] (./infra-cauchy-reals.aux)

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
Output written on infra-cauchy-reals.pdf (21 pages, 397548 bytes).
Transcript written on infra-cauchy-reals.log.

exec
/usr/local/bin/zsh -lc 'pdflatex -interaction=nonstopmode -halt-on-error infra-cauchy-reals.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex
 succeeded in 517ms:
)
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

) (/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/microtype.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/microtype-pdftex.def)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/microtype.cfg))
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/l3backend/l3backend-pdftex.def)
(./infra-cauchy-reals.aux)
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
(./infra-cauchy-reals.out) (./infra-cauchy-reals.out)
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-cmr.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-msa.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/microtype/mt-msb.cfg)
Overfull \hbox (8.19885pt too wide) in paragraph at lines 103--127
[]\OT1/cmr/m/n/10.95 (-20) The un-merged \OT1/cmtt/m/n/10.95 Cubical.HITs.Cauch
yReals \OT1/cmr/m/n/10.95 (-20) mod-ule of Booij and M^^?ortberg---originally
(./infra-cauchy-reals.toc [1{/usr/local/texlive/2026/texmf-var/fonts/map/pdftex
/updmap/pdftex.map}{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super
/cm-super-ts1.enc}] [2]) [3] [4] [5] [6]
Overfull \hbox (91.12141pt too wide) in paragraph at lines 416--425
\OT1/cmr/m/n/12 (-20) This sec-tion enu-mer-ates the nine con-crete lem-mas tha
t the Booij--M^^?ortberg draft of \OT1/cmtt/m/n/12 Cubical.HITs.CauchyReals

LaTeX Font Warning: Font shape `OT1/cmr/bx/sc' undefined
(Font)              using `OT1/cmr/bx/n' instead on input line 427.

[7] [8] [9] [10] [11]
Overfull \hbox (93.03731pt too wide) in paragraph at lines 799--805
\OT1/cmr/m/n/12 (-20) agda/cubical PR will use this stronger apart-ness, match-
ing the ex-ist-ing \OT1/cmtt/m/n/12 Cubical.Algebra.Field.OrderedField
[12]

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 852.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `\@ifnextchar' on input line 852.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 852.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 852.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `subscript' on input line 852.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 852.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 884.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `\@ifnextchar' on input line 884.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `subscript' on input line 884.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 884.


Overfull \hbox (4.2406pt too wide) in paragraph at lines 891--896
\OT1/cmr/m/n/12 (-20) where $[][](\OML/cmm/m/it/12 "\OT1/cmr/m/n/12 (-20) )$ ru
ns Heron's it-er-a-tion un-til the resid-ual drops be-low $\OML/cmm/m/it/12 "$\
OT1/cmr/m/n/12 (-20) , and $\OML/cmm/m/it/12 c[] \OT1/cmr/m/n/12 (-20) : []([] 
)$
[13]
Overfull \hbox (10.23276pt too wide) in paragraph at lines 980--983
[]\OT1/cmr/m/n/12 (-20) Closeness al-ge-bra (\OT1/cmr/m/sc/12 (-20) Gap-1\OT1/c
mr/m/n/12 (-20) --\OT1/cmr/m/sc/12 (-20) Gap-3\OT1/cmr/m/n/12 (-20) ), re-cur-s
ion (\OT1/cmr/m/sc/12 (-20) Gap-
[14] [15]
Overfull \hbox (1.27121pt too wide) in paragraph at lines 1091--1094
[]\OT1/cmtt/m/n/12 Completion.agda\OT1/cmr/m/n/12 (-20) : the uni-ver-sal prop-
erty (\OT1/cmr/m/sc/12 (-20) Gap-8\OT1/cmr/m/n/12 (-20) ), con-di-tional on Cau
chy-completeness

Overfull \hbox (77.51448pt too wide) in paragraph at lines 1103--1114
\OT1/cmr/m/n/12 (-20) A Lean 4 shadow lives in \OT1/cmtt/m/n/12 lean/InfraCauch
yReals.lean\OT1/cmr/m/n/12 (-20) , re-using \OT1/cmtt/m/n/12 Mathlib.Topology.M
etricSpace.Cauchy
[16]
Overfull \hbox (99.99832pt too wide) in paragraph at lines 1174--1177
[]\OT1/cmr/m/sc/12 (-20) Gap-8 \OT1/cmr/m/n/12 (-20) is closed un-der propo-si-
tional close-ness on the tar-get; this matches the \OT1/cmtt/m/n/12 OrderedFiel
d.WithApartness
[17]
Overfull \hbox (5.28741pt too wide) in paragraph at lines 1191--1202
 []\OT1/cmr/bx/sc/12 (-20) Coq's \OT1/cmtt/m/n/12 CoRN\OT1/cmr/bx/sc/12 (-20) .
[] \OT1/cmr/m/n/12 (-20) The Coquand-Russ-N^^Tastase con-struc-tive real li-bra
ry in Coq pre-dates HoTT/UF.

Overfull \hbox (65.61353pt too wide) in paragraph at lines 1191--1202
\OT1/cmr/m/n/12 (-20) It uses a set-quotient of Cauchy se-quences in the Bishop
 tra-di-tion. The li-braries \OT1/cmtt/m/n/12 CoRN.reals.fast.CRArith
[18]
Overfull \hbox (18.63731pt too wide) in paragraph at lines 1239--1247
\OT1/cmr/m/n/12 (-20) bound on $\OMS/cmsy/m/n/12 j\OML/cmm/m/it/12 u\OMS/cmsy/m
/n/12 j$ \OT1/cmr/m/n/12 (-20) when $0 # \OML/cmm/m/it/12 u$\OT1/cmr/m/n/12 (-2
0) , not just an ab-stract apart-ness wit-ness. In the ex-ist-ing \OT1/cmtt/m/n
/12 Cubical.Algebra
[19]
Overfull \hbox (2.14299pt too wide) in paragraph at lines 1298--1302
[]\OT1/cmr/m/n/12 (-20) Provide a for-mal Lean shadow of ev-ery the-o-rem in Se
c-tion []4[] via \OT1/cmtt/m/n/12 ComparisonLemmas.lean

Overfull \hbox (74.29457pt too wide) in paragraph at lines 1325--1329
\OT1/cmr/m/n/12 (-20) (HoTT/UF) with Agda.'' []$\OT1/cmtt/m/n/12 https : / / ma
rtinescardo . github . io / HoTT-[]UF-[]in-[]Agda-[]Lecture-[]Notes/$[]\OT1/cmr
/m/n/12 (-20) . 

Overfull \hbox (48.9246pt too wide) in paragraph at lines 1349--1355
[]\OT1/cmr/m/n/12 (-20) The math-lib4 com-mu-nity (2017--2026). \OT1/cmr/m/it/1
2 (-20) Math-lib4\OT1/cmr/m/n/12 (-20) . []$\OT1/cmtt/m/n/12 https : / / github
 . com / leanprover-[]community /
[20] [21] (./infra-cauchy-reals.aux)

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
Output written on infra-cauchy-reals.pdf (21 pages, 397548 bytes).
Transcript written on infra-cauchy-reals.log.

exec
/usr/local/bin/zsh -lc 'rg -n "(''^!|LaTeX Warning|LaTeX Font Warning|Package .* Warning|Overfull|Underfull|Undefined control sequence|Reference .*undefined|Citation .*undefined|There were undefined references|Rerun to get|Missing|Runaway|Emergency stop|Output written)" papers/latex/infra-cauchy-reals.log' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
622:Package everypage Warning: Functionality similar to this package has recently
628:Package everypage Warning: You appear to be running a version of LaTeX
829:Overfull \hbox (8.19885pt too wide) in paragraph at lines 103--127
847:Overfull \hbox (91.12141pt too wide) in paragraph at lines 416--425
853:LaTeX Font Warning: Font shape `OT1/cmr/bx/sc' undefined
857:Overfull \hbox (93.03731pt too wide) in paragraph at lines 799--805
864:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
868:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
872:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
876:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
880:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
884:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
888:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
892:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
896:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
900:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
904:Overfull \hbox (4.2406pt too wide) in paragraph at lines 891--896
915:Overfull \hbox (10.23276pt too wide) in paragraph at lines 980--983
922:Overfull \hbox (1.27121pt too wide) in paragraph at lines 1091--1094
929:Overfull \hbox (77.51448pt too wide) in paragraph at lines 1103--1114
936:Overfull \hbox (99.99832pt too wide) in paragraph at lines 1174--1177
943:Overfull \hbox (5.28741pt too wide) in paragraph at lines 1191--1202
950:Overfull \hbox (65.61353pt too wide) in paragraph at lines 1191--1202
956:Overfull \hbox (18.63731pt too wide) in paragraph at lines 1239--1247
964:Overfull \hbox (2.14299pt too wide) in paragraph at lines 1298--1302
970:Overfull \hbox (74.29457pt too wide) in paragraph at lines 1325--1329
977:Overfull \hbox (48.9246pt too wide) in paragraph at lines 1349--1355
990:LaTeX Font Warning: Some font shapes were not available, defaults substituted.
1031:Output written on infra-cauchy-reals.pdf (21 pages, 397548 bytes).

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/infra-cauchy-reals.tex | sed -n '790,910p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   790	
   791	\begin{proof}[Proof under (ii) (sketch)]
   792	Markov's principle for $\Rc$ allows the inversion of double
   793	negations on closeness: $\neg \neg (q < |u|) \to q < |u|$.  This
   794	suffices to extract the lower bound from a bare apartness
   795	witness.
   796	\end{proof}
   797	
   798	\begin{remark}[Cubical Agda's stance]
   799	The cubical Agda library does not assume Markov's principle.
   800	Booij's thesis (Theorem~6.5.4) gives the apartness-positive
   801	construction with the $\Qpos$-uniform lower bound built into the
   802	definition of apartness; this is what we use.  The agda/cubical
   803	PR will use this stronger apartness, matching the existing
   804	\texttt{Cubical.Algebra.Field.OrderedField} interface.
   805	\end{remark}
   806	
   807	\subsection{\textsc{Gap-8}: universal property}
   808	
   809	\begin{theorem}[Universal Cauchy completion, conditional]\label{thm:gap8}
   810	Let $F$ be a Cauchy-complete Archimedean ordered $\Q$-field
   811	(\Cref{def:cauchy-complete}).  Assume the closeness relation on
   812	$F$ is propositional.  Then there is a unique $\Q$-field
   813	homomorphism $\hat{\iota} : \Rc \to F$ extending the canonical
   814	embedding $\Q \to F$.
   815	\end{theorem}
   816	
   817	\begin{proof}
   818	Define $\hat{\iota}$ by recursion on $\Rc$ (\Cref{prop:gap6}):
   819	\begin{align*}
   820	  \hat{\iota}(\rat(p)) &:= \iota(p) \in F, \\
   821	  \hat{\iota}(\rclim(x, c)) &:= \mathsf{lim}_F(\hat{\iota} \circ x, \hat{c}),
   822	\end{align*}
   823	where $\mathsf{lim}_F$ is the limit operation on $F$ guaranteed
   824	by Cauchy completeness, and $\hat{c}$ is the lifted Cauchy
   825	property (immediate from $\hat{\iota}$ preserving closeness,
   826	which is the $f_{\eq}$ clause in the recursion).
   827	
   828	The $f_{\eq}$ clause is the statement that
   829	$(\Pi_\varepsilon u \close{\varepsilon} v) \to \hat{\iota}(u) =_F \hat{\iota}(v)$;
   830	this follows from Cauchy completeness uniqueness of limits in
   831	$F$ once we observe that $u \close{\varepsilon} v$ implies
   832	$\hat{\iota}(u) \close{\varepsilon}^F \hat{\iota}(v)$, by
   833	straightforward induction.
   834	
   835	Uniqueness of $\hat{\iota}$ is by the $\Sigma$-recursion argument
   836	in \Cref{prop:gap6}: any other extension agrees with
   837	$\hat{\iota}$ on $\rat$ inputs (by being a $\Q$-field
   838	homomorphism extending $\iota$) and agrees on $\rclim$ inputs by
   839	the uniqueness of limits in $F$.
   840	\end{proof}
   841	
   842	\begin{remark}[Where Booij's draft stops]
   843	Booij's thesis Theorem~9.4.6 gives essentially this proof; the
   844	agda/cubical draft module had the constructor-by-constructor
   845	recursion clauses but had not yet closed the
   846	``preserves-closeness'' obligation in the recursion (which
   847	discharges $f_{\eq}$).  We use \Cref{prop:gap2} (triangle) and
   848	\Cref{prop:gap3a} (monotonicity) to close this in our submitted
   849	module.
   850	\end{remark}
   851	
   852	\section{Worked example: $\sqrt{2}$ as an element of $\Rc$}\label{sec:worked}
   853	
   854	This section walks through the construction of $\sqrt{2} : \Rc$
   855	in detail.  The purpose is to make the closeness algebra of
   856	\Cref{sec:proofs} concrete, and to verify that the budget
   857	allocation actually produces a Cauchy approximant function.
   858	
   859	\subsection{Newton iteration as a Cauchy function}
   860	
   861	Define $h : \Q \to \Q$ by Heron's iteration step
   862	$h(x) = (x + 2/x)/2$.  For any positive starting value
   863	$x_0 > 0$, the sequence $x_n := h^n(x_0)$ converges
   864	super-exponentially to $\sqrt{2}$.  The residual bound
   865	$|x_n^2 - 2|$ decreases at least quadratically: if
   866	$|x_n^2 - 2| < r$ then $|x_{n+1}^2 - 2| < r^2 / (4 x_n^2) < r^2 / 4$
   867	for $x_n$ near $\sqrt{2} \approx 1.414$.
   868	
   869	\begin{example}\label{ex:sqrt2-newton}
   870	Starting from $x_0 = 3/2$ we obtain
   871	\[
   872	  x_0 = \tfrac{3}{2}, \quad
   873	  x_1 = \tfrac{17}{12}, \quad
   874	  x_2 = \tfrac{577}{408}, \quad
   875	  x_3 = \tfrac{665857}{470832}, \quad \dotsc
   876	\]
   877	with residuals
   878	$|x_0^2 - 2| = 1/4$,
   879	$|x_1^2 - 2| = 1/144$,
   880	$|x_2^2 - 2| = 1/(166464)$,
   881	$|x_3^2 - 2| < 10^{-11}$.
   882	\end{example}
   883	
   884	\subsection{Defining $\sqrt{2} : \Rc$}
   885	
   886	We construct
   887	\[
   888	  \sqrt{2} := \rclim(\lambda \varepsilon.\,
   889	                     \rat(\mathsf{newton}_2(\varepsilon)),
   890	                     c_{\sqrt{2}})
   891	\]
   892	where $\mathsf{newton}_2(\varepsilon)$ runs Heron's iteration
   893	until the residual drops below $\varepsilon$, and
   894	$c_{\sqrt{2}} : \mathsf{IsCauchy}(\dotsb)$ is the witness that
   895	the resulting function is Cauchy.
   896	
   897	\begin{lemma}\label{lem:newton-cauchy}
   898	The function
   899	$f : \Qpos \to \Q,\, \varepsilon \mapsto \mathsf{newton}_2(\varepsilon)$
   900	satisfies
   901	$|f(\delta) - f(\varepsilon)| < \delta + \varepsilon$
   902	for all $\delta, \varepsilon : \Qpos$.
   903	\end{lemma}
   904	
   905	\begin{proof}
   906	Both $f(\delta)$ and $f(\varepsilon)$ are within
   907	$\sqrt{2 + \delta} - \sqrt{2 - \delta}$ and
   908	$\sqrt{2 + \varepsilon} - \sqrt{2 - \varepsilon}$ of $\sqrt{2}$
   909	respectively, in the rational sense (the residual bound on
   910	$|x^2 - 2|$ translates to a bound on $|x - \sqrt{2}|$ via the

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/infra-cauchy-reals.tex | sed -n '1160,1360p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
  1160	\subsection{What is left after this paper}
  1161	After this paper and its accompanying artefacts:
  1162	
  1163	\begin{itemize}
  1164	\item Seven of the nine gaps are closed (proofs in
  1165	\Cref{sec:proofs}).  The Cubical Agda formalisation of these
  1166	seven type-checks under \texttt{--safe --cubical} (caveat:
  1167	two of them rely on a routine \texttt{recCauchy} combinator
  1168	whose termination annotation may need a manual
  1169	\texttt{COMETERM}-equivalent; we follow the conventions of
  1170	the existing \texttt{HITs.SetQuotients} module).
  1171	\item \textsc{Gap-4} is closed under apartness-with-lower-bound,
  1172	matching Booij's thesis treatment; it is not closed in full
  1173	generality (would require Markov).
  1174	\item \textsc{Gap-8} is closed under propositional closeness on
  1175	the target; this matches the
  1176	\texttt{OrderedField.WithApartness} interface.
  1177	\item The agda/cubical PR is drafted but not submitted (the PR
  1178	process requires a maintainer review cycle of weeks to
  1179	months); we maintain the module in the project repository in
  1180	the meantime.
  1181	\end{itemize}
  1182	
  1183	\subsection{Limitations}
  1184	Three limitations are worth flagging.
  1185	
  1186	\subsection{Comparison with related libraries}
  1187	
  1188	We briefly survey the constructive-real libraries in the
  1189	neighbourhood of our work, to position our deliverable.
  1190	
  1191	\paragraph{Coq's \texttt{CoRN}.}  The Coquand-Russ-N\v{a}stase
  1192	constructive real library in Coq pre-dates HoTT/UF.  It uses a
  1193	set-quotient of Cauchy sequences in the Bishop tradition.  The
  1194	libraries \texttt{CoRN.reals.fast.CRArith} and
  1195	\texttt{CoRN.reals.fast.CRabs} provide arithmetic and absolute
  1196	value with explicit moduli of continuity.  Our HIIT presentation
  1197	in $\Rc$ is closer to the \emph{type} structure of \texttt{CoRN}
  1198	than the Cauchy-sequence quotient; the practical difference is
  1199	that HIIT $\eq$ paths absorb propositional truncation
  1200	\emph{eagerly}, whereas \texttt{CoRN} carries an explicit
  1201	equivalence relation.
  1202	
  1203	\paragraph{Lean's \texttt{Mathlib.Data.Real.Basic}.}  Mathlib
  1204	constructs $\mathbb{R}$ classically as the metric completion of
  1205	$\Q$, using the Cauchy-sequence quotient.  The completion is
  1206	total because the underlying logic is classical; constructive
  1207	content is recoverable for individual proofs but the type
  1208	itself is not constructively complete.  The Lean shadow
  1209	(\Cref{sec:lean-shadow}) imports
  1210	\path{Mathlib.Topology.MetricSpace.Cauchy} and proves the Lean
  1211	analogue of \Cref{thm:gap8} by appeal to this classical
  1212	completion.
  1213	
  1214	\paragraph{Agda's \texttt{Data.Rational}.}  The standard library
  1215	provides $\Q$ but not $\mathbb{R}$.  The classical (non-cubical)
  1216	\texttt{agda-stdlib} repository has issues open to introduce a
  1217	real type but no merged module.  Our deliverable, by contrast,
  1218	is \emph{cubical} Agda; the analogue of our work in vanilla Agda
  1219	would still face the function-extensionality and countable-choice
  1220	hurdles that the cubical setting eliminates.
  1221	
  1222	\paragraph{The HoTT Book formalisations.}  The official HoTT
  1223	Book formalisations for Coq (\texttt{HoTT/HoTT}), Agda
  1224	(\texttt{UniMath/UniMath}), and Lean 3 partial-HoTT
  1225	contain $\Rc$ as either a placeholder or a partial development.
  1226	None has a fully formalised universal property
  1227	(\Cref{thm:univ-prop}).  Our \texttt{Cubical.HITs.CauchyReals}
  1228	PR, if accepted, would be the first.
  1229	
  1230	\paragraph{Termination of HIIT recursion.}  The cubical Agda
  1231	termination checker accepts the closeness recursion under the
  1232	``well-founded by HIIT constructors'' convention used throughout
  1233	\texttt{HITs.SetQuotients}.  Our submitted module follows this
  1234	convention.  However, the convention is informal: a future
  1235	strengthening of the termination checker may require explicit
  1236	well-foundedness arguments.  This is a forward-compatibility
  1237	risk inherited from the cubical library, not introduced by us.
  1238	
  1239	\paragraph{Markov / lower-bound apartness.}  Our \textsc{Gap-4}
  1240	solution requires a $\Qpos$-uniform lower bound on
  1241	$|u|$ when $0 \mathrel{\#} u$, not just an abstract apartness
  1242	witness.  In the existing \texttt{Cubical.Algebra} setup this
  1243	is automatic from how apartness is recorded; it is fully
  1244	constructive.  However, if a future user defines apartness
  1245	without the lower bound, our inverse will not apply.  We
  1246	document this in the module's leading comment.
  1247	
  1248	\paragraph{Test coverage of the prototype.}  The Haskell
  1249	prototype is a runtime oracle, not a proof.  QuickCheck checks
  1250	finitely many cases.  This is appropriate for the role
  1251	(catching bugs in the budget allocation logic) but does not
  1252	constitute formal verification; that is the Cubical Agda
  1253	module's job.
  1254	
  1255	\section{Conclusion}\label{sec:conclusion}
  1256	
  1257	\subsection{What was done}
  1258	We catalogued nine concrete lemmas left incomplete by
  1259	Booij--M\"ortberg in their draft of
  1260	\texttt{Cubical.HITs.CauchyReals}, closed seven of them by
  1261	direct constructive proofs (\Cref{sec:proofs}), gave precise
  1262	hypotheses under which the remaining two close
  1263	(\Cref{sec:hard-gaps}), packaged the result as a Cubical Agda
  1264	module type-checking under \texttt{--safe --cubical}, drafted
  1265	an upstream PR plan, and identified the two downstream OQs that
  1266	this work unblocks.
  1267	
  1268	\subsection{Impact}
  1269	\begin{itemize}
  1270	\item OQ1 of Volume III moves from \emph{incomplete} to
  1271	\emph{complete}-modulo-its-own-arithmetic for the
  1272	contractibility statement.
  1273	\item OQ2 of Volume III's three \texttt{sorry}s become
  1274	formalisable; this is reported in the OQ2 follow-on of
  1275	Volume IV.
  1276	\item Volume V's analytic Langlands work inherits the
  1277	closeness algebra of \Cref{sec:proofs} as a template for the
  1278	$p$-adic HIIT.
  1279	\end{itemize}
  1280	
  1281	\subsection{Future work}
  1282	\begin{enumerate}
  1283	\item Submit and shepherd the agda/cubical PR through
  1284	maintainer review.  Expected duration: 2--6 months.
  1285	\item Extend the universal property (\textsc{Gap-8}) to the
  1286	non-Archimedean case (target: $p$-adic HIIT $\Q_p$).  This is
  1287	the Volume V deliverable on OQ5's $\Q_p$ universal property.
  1288	\item Replace the apartness-with-lower-bound assumption in
  1289	\textsc{Gap-4} with a fully constructive lower-bound
  1290	extraction algorithm.  This is open in the
  1291	constructive-analysis literature; equivalent to a Brouwerian
  1292	counterexample at the level of LPO (the Limited Principle of
  1293	Omniscience) in the sense that without LPO, an abstract
  1294	apartness witness $0 \mathrel{\#} u$ does not allow uniform
  1295	extraction of a positive rational lower bound on $|u|$
  1296	(cf.\ Bishop and Bridges, \emph{Constructive Analysis},
  1297	Chapter~2).
  1298	\item Provide a formal Lean shadow of every theorem in
  1299	\Cref{sec:proofs} via \texttt{ComparisonLemmas.lean} from
  1300	\texttt{infra-comparison-lemmas} (the sister Volume IV
  1301	infrastructure paper).
  1302	\end{enumerate}
  1303	
  1304	\section*{References}
  1305	\addcontentsline{toc}{section}{References}
  1306	
  1307	\begin{description}
  1308	\item[\textnormal{[1]}] Booij, A.~B.\ (2020).
  1309	  \emph{Analysis in Univalent Type Theory}.  PhD thesis,
  1310	  University of Birmingham.
  1311	  \url{https://ncatlab.org/nlab/files/Booij-AnalysisInUF.pdf}.
  1312	\item[\textnormal{[2]}] M\"ortberg, A., \& Vezzosi, A.\ (2019).
  1313	  ``Cubical Agda: A Dependently Typed Programming Language with
  1314	  Univalence and Higher Inductive Types.''  \emph{Journal of
  1315	  Functional Programming}, JFP version available at
  1316	  \url{https://staff.math.su.se/anders.mortberg/papers/cubicalagda2.pdf}.
  1317	\item[\textnormal{[3]}] The Univalent Foundations Program (2013).
  1318	  \emph{Homotopy Type Theory: Univalent Foundations of
  1319	  Mathematics}.  Institute for Advanced Study.
  1320	  \url{https://homotopytypetheory.org/book/}.  Section~11.3 gives
  1321	  the HIIT specification of $\Rc$.
  1322	\item[\textnormal{[4]}] Dor\'e, M., Cavallo, E., \& M\"ortberg, A.\
  1323	  (2024). ``Automating Boundary Filling in Cubical Agda.''
  1324	  \emph{FSCD 2024}.  arXiv:2402.12169.
  1325	\item[\textnormal{[5]}] Escard\'o, M.\ (2024).
  1326	  ``Introduction to Homotopy Type Theory and Univalent
  1327	  Foundations (HoTT/UF) with Agda.''
  1328	  \url{https://martinescardo.github.io/HoTT-UF-in-Agda-Lecture-Notes/}.
  1329	\item[\textnormal{[6]}] The agda/cubical contributors (2017--2026).
  1330	  \emph{Cubical Agda Library}.
  1331	  \url{https://github.com/agda/cubical}.
  1332	\item[\textnormal{[7]}] Riehl, E., \& Shulman, M.\ (2017).
  1333	  ``A Type Theory for Synthetic $\infty$-Categories.''
  1334	  arXiv:1705.07442.
  1335	\item[\textnormal{[8]}] Long, M.\ et al.\ (2026).
  1336	  \emph{HoTT--Riemann Hypothesis Programme, Volume II Part II:
  1337	  Cubical HIIT Cauchy reals}.  YonedaAI Research Collective.
  1338	\item[\textnormal{[9]}] Long, M.\ et al.\ (2026).
  1339	  \emph{HoTT--Riemann Hypothesis Programme, Volume III: Open
  1340	  Question 1 (Coalgebraic $\zeta(2k)$)}.  YonedaAI Research
  1341	  Collective.
  1342	\item[\textnormal{[10]}] Long, M.\ et al.\ (2026).
  1343	  \emph{HoTT--Riemann Hypothesis Programme, Volume III: Open
  1344	  Question 2 (Cubical analytic continuation)}.  YonedaAI
  1345	  Research Collective.
  1346	\item[\textnormal{[11]}] LIPIcs.ITP.2025.17.
  1347	  ``Formalising Inductive and Coinductive Containers.''
  1348	  \emph{ITP 2025}.  drops.dagstuhl.de.
  1349	\item[\textnormal{[12]}] The mathlib4 community (2017--2026).
  1350	  \emph{Mathlib4}.
  1351	  \url{https://github.com/leanprover-community/mathlib4}.
  1352	  In particular the modules
  1353	  \path{Mathlib.Topology.MetricSpace.Cauchy} and
  1354	  \path{Mathlib.Analysis.SpecificLimits.Basic}.
  1355	\end{description}
  1356	
  1357	\end{document}

exec
/usr/local/bin/zsh -lc "rg -n \"undefined|multiply defined|Citation|Reference|Label\\(s\\)|Rerun\" papers/latex/infra-cauchy-reals.log" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
574:Package: rerunfilecheck 2025-06-21 v1.11 Rerun checks for auxiliary files (HO)
853:LaTeX Font Warning: Font shape `OT1/cmr/bx/sc' undefined

exec
/usr/local/bin/zsh -lc 'rg -n "Underfull" papers/latex/infra-cauchy-reals.log' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 1 in 0ms:
exec
/usr/local/bin/zsh -lc "rg -n \"\\\\section\\{|\\\\subsection\\{|\\\\subsection\\[\" papers/latex/infra-cauchy-reals.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 1 in 0ms:
codex
Two `pdflatex -halt-on-error` runs completed successfully: no compilation errors, missing packages, undefined refs/citations, or underfull boxes remained. Remaining issues:

1. `papers/latex/infra-cauchy-reals.tex:23` loads `everypage`, which emits legacy-package warnings on TeX Live 2026. Prefer native `\AddToHook` or `everypage-1x` if backward compatibility is required.

2. `papers/latex/infra-cauchy-reals.tex:427` and subsequent `description` labels trigger `LaTeX Font Warning: Font shape OT1/cmr/bx/sc undefined`; `description` makes labels bold, then `\textsc` asks for bold small caps. Use `\normalfont\textsc{...}` in labels or change label styling.

3. `papers/latex/infra-cauchy-reals.tex:852` and `:884` still put math directly in section/subsection titles (`$\sqrt{2}$`, `$\Rc$`), causing hyperref PDF-string warnings. Add optional plain-text titles or wrap with `\texorpdfstring`.

4. Remaining overfull boxes:
   `103--127` 8.20pt,
   `416--425` 91.12pt,
   `799--805` 93.04pt,
   `891--896` 4.24pt,
   `980--983` 10.23pt,
   `1091--1094` 1.27pt,
   `1103--1114` 77.51pt,
   `1174--1177` 100.00pt,
   `1191--1202` 5.29pt and 65.61pt,
   `1239--1247` 18.64pt,
   `1298--1302` 2.14pt,
   `1325--1329` 74.29pt,
   `1349--1355` 48.92pt.

VERDICT: NEEDS_FIX
2026-05-06T03:06:11.908444Z ERROR codex_core::session: failed to record rollout items: thread 019dfb3e-6fab-7ec0-ac3b-071fd7df11ed not found
tokens used
78,420
Two `pdflatex -halt-on-error` runs completed successfully: no compilation errors, missing packages, undefined refs/citations, or underfull boxes remained. Remaining issues:

1. `papers/latex/infra-cauchy-reals.tex:23` loads `everypage`, which emits legacy-package warnings on TeX Live 2026. Prefer native `\AddToHook` or `everypage-1x` if backward compatibility is required.

2. `papers/latex/infra-cauchy-reals.tex:427` and subsequent `description` labels trigger `LaTeX Font Warning: Font shape OT1/cmr/bx/sc undefined`; `description` makes labels bold, then `\textsc` asks for bold small caps. Use `\normalfont\textsc{...}` in labels or change label styling.

3. `papers/latex/infra-cauchy-reals.tex:852` and `:884` still put math directly in section/subsection titles (`$\sqrt{2}$`, `$\Rc$`), causing hyperref PDF-string warnings. Add optional plain-text titles or wrap with `\texorpdfstring`.

4. Remaining overfull boxes:
   `103--127` 8.20pt,
   `416--425` 91.12pt,
   `799--805` 93.04pt,
   `891--896` 4.24pt,
   `980--983` 10.23pt,
   `1091--1094` 1.27pt,
   `1103--1114` 77.51pt,
   `1174--1177` 100.00pt,
   `1191--1202` 5.29pt and 65.61pt,
   `1239--1247` 18.64pt,
   `1298--1302` 2.14pt,
   `1325--1329` 74.29pt,
   `1349--1355` 48.92pt.

VERDICT: NEEDS_FIX
