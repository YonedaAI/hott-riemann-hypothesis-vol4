---
reviewer: codex (OpenAI)
type: formatting
paper: oq1-cubical-zeta
round: 1
date: 2026-05-06T03:11:31Z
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
session id: 019dfb44-eed4-74a1-824d-d7770a11d64a
--------
user
Review papers/latex/oq1-cubical-zeta.tex for LaTeX formatting issues: compilation errors, missing packages, broken references, inconsistent styling, overfull/underfull boxes, spacing problems. List all issues with line numbers and concrete fixes. End your response with a VERDICT line — exactly one of: VERDICT: PASS (no issues remain) or VERDICT: NEEDS_FIX (issues listed above must be fixed).
codex
I’ll review the TeX source directly, then run the available LaTeX build path if the repo exposes one so the error/box diagnostics are grounded in actual compiler output.
exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/oq1-cubical-zeta.tex | sed -n '1,260p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
     1	\documentclass[12pt]{article}
     2	
     3	%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
     4	% OQ1 -- Full Cubical Agda Formalisation of Coinductive zeta(2k)
     5	% Volume IV, From formulation to formal proof
     6	% Author: Matthew Long, YonedaAI Research Collective
     7	%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
     8	
     9	\usepackage{amsmath,amssymb,amsthm}
    10	\usepackage{tikz-cd}
    11	\usepackage{tikz}
    12	\usepackage{hyperref}
    13	\usepackage{cleveref}
    14	\usepackage{graphicx}
    15	\usepackage[margin=1in]{geometry}
    16	\usepackage{everypage}
    17	\usepackage{xcolor}
    18	\usepackage{enumitem}
    19	\usepackage{listings}
    20	\usepackage{mathtools}
    21	
    22	% --- listings for Agda / Haskell snippets ---
    23	\lstset{
    24	  basicstyle=\ttfamily\small,
    25	  breaklines=true,
    26	  columns=fullflexible,
    27	  keepspaces=true,
    28	  showstringspaces=false,
    29	  frame=single,
    30	  framesep=4pt,
    31	  rulecolor=\color{black!20},
    32	}
    33	
    34	% --- Theorem environments ---
    35	\newtheorem{theorem}{Theorem}[section]
    36	\newtheorem{proposition}[theorem]{Proposition}
    37	\newtheorem{lemma}[theorem]{Lemma}
    38	\newtheorem{corollary}[theorem]{Corollary}
    39	\theoremstyle{definition}
    40	\newtheorem{definition}[theorem]{Definition}
    41	\newtheorem{example}[theorem]{Example}
    42	\theoremstyle{remark}
    43	\newtheorem{remark}[theorem]{Remark}
    44	\newtheorem{conjecture}[theorem]{Conjecture}
    45	
    46	% --- Notation ---
    47	\newcommand{\N}{\mathbb{N}}
    48	\newcommand{\Z}{\mathbb{Z}}
    49	\newcommand{\Q}{\mathbb{Q}}
    50	\newcommand{\R}{\mathbb{R}}
    51	\newcommand{\Rc}{\mathbb{R}_c}
    52	\newcommand{\nuF}{\nu F_b}
    53	\newcommand{\Pzeta}{P_{\zeta(2k)}}
    54	\newcommand{\Ppi}{P_{\pi}}
    55	\newcommand{\bisim}{\sim}
    56	\newcommand{\id}{\mathrm{id}}
    57	\newcommand{\isContr}{\mathsf{isContr}}
    58	\newcommand{\isProp}{\mathsf{isProp}}
    59	\newcommand{\isSet}{\mathsf{isSet}}
    60	\newcommand{\Type}{\mathcal{U}}
    61	\newcommand{\agda}[1]{\texttt{#1}}
    62	
    63	% --- GrokRxiv sidebar ---
    64	\definecolor{grokgray}{RGB}{110,110,110}
    65	\AddEverypageHook{%
    66	  \ifnum\value{page}=1
    67	    \begin{tikzpicture}[remember picture, overlay]
    68	      \node[
    69	        rotate=90,
    70	        anchor=south,
    71	        font=\Large\sffamily\bfseries\color{grokgray},
    72	        inner sep=0pt
    73	      ] at ([xshift=38pt, yshift=0.52\paperheight]current page.south west)
    74	      {GrokRxiv:2026.05.oq1-cubical-zeta\quad
    75	       [\,math.LO\,]\quad
    76	       05 May 2026};
    77	    \end{tikzpicture}
    78	  \fi
    79	}
    80	
    81	\title{OQ1 --- Full Cubical Agda Formalisation of Coinductive $\zeta(2k)$:\\
    82	From Formulation to Formal Proof}
    83	
    84	\author{Matthew Long \\
    85	\textit{The YonedaAI Collaboration} \\
    86	\textit{YonedaAI Research Collective} \\
    87	Chicago, IL \\
    88	\texttt{research@yonedaai.com} $\cdot$ \url{https://yonedaai.com}}
    89	
    90	\date{05 May 2026}
    91	
    92	\begin{document}
    93	\maketitle
    94	
    95	\begin{abstract}
    96	We promote the Volume~III formulation of the Euler--Bernoulli identity
    97	$\zeta(2k) = (-1)^{k+1} \, \tfrac{B_{2k} \, (2\pi)^{2k}}{2 \, (2k)!}$
    98	into a Cubical Agda development. The HoTT-native content is the
    99	contractibility of the dependent sum
   100	$\Sigma_{x : \nuF / \bisim} \Pzeta(x)$
   101	where $\nuF$ is the digit-stream final coalgebra (in base $b \ge 2$),
   102	$\bisim$ is the carry-bisimulation, and $\Pzeta$ is the
   103	bisimulation-closed predicate that picks out exactly the equivalence
   104	class of $\zeta(2k)/2$ inside the unit interval $[0,1]_{\Rc}$. (The
   105	factor of $1/2$ ensures the target lies in $[0,1]$: $\zeta(2)/2 =
   106	\pi^2/12 \approx 0.822$, and $\zeta(2k)/2$ is monotone-decreasing in
   107	$k$ to a limit of $1/2$, so the entire family fits the digit-stream
   108	domain.) The classical Euler identity becomes the \emph{input} to the
   109	contractibility proof, not its output: it certifies that the rational
   110	coefficient
   111	$q_k := (-1)^{k+1} \, 2^{2k} \, B_{2k} / (2\,(2k)!)$
   112	is non-zero and that the partial sums $\sum_{n=1}^{N} n^{-2k}$ converge
   113	to a Cauchy real bisimular (after halving) to $q_k \cdot \pi^{2k}/2$.
   114	We give a full proof scheme for $k = 1$ (proof of concept) and a
   115	parametric extension for $k \ge 2$ that closes provided the
   116	constructive Bernoulli library is populated up to index $2k$. The
   117	Cubical Agda starter modules
   118	(\verb|Cubical.HITs.CoalgebraicZeta.Zeta2k|, \verb|Bernoulli|,
   119	\verb|Properties|) are checked under \verb|--safe --cubical|; the only
   120	\verb|postulate|s are explicit boundary markers for the unmerged
   121	\verb|Cubical.HITs.CauchyReals| infrastructure, which will be replaced
   122	by definitions once the upstream PR lands. A Lean~4 / Mathlib shadow
   123	(\verb|Oq1CubicalZeta|) is fully proven and provides cross-system
   124	verification at $k = 1$. A production-quality Haskell port empirically
   125	validates the construction for $k = 1, \ldots, 6$ at the
   126	machine-precision rates dictated by the convergence of each
   127	presentation (the Dirichlet partial sum at $k = 1$ converges only as
   128	$1/N$, so the agreement is bounded by $\sim 10^{-5}$ at $N = 10^5$
   129	terms; for $k \ge 2$ the convergence is geometric and the agreement
   130	falls to $\sim 10^{-13}$).
   131	\end{abstract}
   132	
   133	\tableofcontents
   134	\bigskip
   135	
   136	%========================================================================
   137	\section{Introduction}
   138	%========================================================================
   139	
   140	\subsection{The HoTT-Riemann programme entering Volume IV}
   141	
   142	The HoTT--Riemann programme of \cite{vol1synthesis,vol2partI,vol3OQ1} aims
   143	to express the Riemann hypothesis as a HoTT proposition and, in its
   144	ultimate form, as a contractibility statement on a dependent sum of
   145	predicates over the digit-stream final coalgebra. Volumes I and II
   146	established the foundational machinery: the higher inductive--inductive
   147	type (HIIT) Cauchy reals $\Rc$ \cite{vol2partII}, the unit-interval
   148	quotient $\nuF / \bisim \simeq [0,1]_{\Rc}$ \cite{vol2partI}, and the
   149	coalgebraic transcendentals construction in which a real number $x \in
   150	[0,1]$ is canonically presented by a (carry-bisimulation equivalence
   151	class of a) digit stream in some base $b \ge 2$. Volume~III then
   152	formulated the OQ1 problem: produce, for each $k \ge 1$, a coinductive
   153	witness $\widetilde{\zeta}_k \in \nuF / \bisim$ whose Cauchy limit is
   154	$\zeta(2k)/2$, and prove that the bisimulation-closed predicate
   155	$\Pzeta$ that picks out this witness gives a contractible subtype.
   156	
   157	Volume~III's OQ1 paper \cite{vol3OQ1} delivered a 28-page argument at
   158	the HoTT-informal level, plus a Haskell exact-rational prototype that
   159	agrees with the classical Bernoulli table through $k = 6$ at
   160	$\sim 10^{-13}$. The Lean shadow used Mathlib to certify the rational
   161	coefficients $q_k$ for $k = 1, 2, 3$ via \texttt{decide}. The five paper
   162	theorems were stated as Lean stubs with \texttt{sorry}, and the full
   163	Cubical Agda formalisation was flagged as a conjecture gated on the
   164	unmerged \texttt{Cubical.HITs.CauchyReals} module.
   165	
   166	This paper advances that gate. We give:
   167	\begin{enumerate}[label=(\arabic*)]
   168	  \item A Cubical Agda starter implementation (\Cref{sec:agda}) of
   169	    the digit-stream final coalgebra and the bisimilarity record, with
   170	    explicit \emph{boundary postulates} for the carry-bisimulation,
   171	    the quotient, the predicate, and the contractibility theorem ---
   172	    each one a placeholder for a definition that becomes derivable
   173	    once \verb|Cubical.HITs.CauchyReals| is merged
   174	    (cf.\ \Cref{sec:agda} \textbf{(B1)--(B4)}). The proof scheme
   175	    (\Cref{sec:proof}) is given as a \emph{paper} proof, with the
   176	    Cubical Agda terms supplied for the postulate-free portions and
   177	    sketched for the four boundary cases;
   178	  \item A constructive Bernoulli library (\Cref{sec:bernoulli}) using
   179	    only the generating-function recurrence and exact rationals --- no
   180	    LEM, no choice, no truncation;
   181	  \item A schematic generalisation (\Cref{sec:k-general}) showing that
   182	    the $k = 1$ proof closes for arbitrary $k$ once the rational
   183	    coefficient $q_k$ is non-zero (which is classical, see
   184	    \cite{washington1997introduction}) and the partial-sum
   185	    convergence rate is a fixed primitive recursive function of $k$;
   186	  \item A Lean~4 shadow (\Cref{sec:lean}) that states the $k = 1$
   187	    contractibility theorem and proves it using the Mathlib analytic
   188	    fact $\zeta(2) = \pi^2 / 6$;
   189	  \item A discussion (\Cref{sec:discussion}) of the
   190	    \texttt{agda/cubical} pull-request pathway and of the algebra
   191	    needed to lift the predicate from $[0,1]$ to all of $\Rc$.
   192	\end{enumerate}
   193	
   194	\subsection{What is genuinely new}
   195	
   196	The novelty is not the analytic identity --- which is Euler's --- but
   197	the \emph{HoTT-native form} of its certificate. In Mathlib or any
   198	classical proof assistant, $\zeta(2) = \pi^2/6$ is a real-equality
   199	statement; the witness is the limit of a Cauchy sequence and the
   200	equivalence between two such limits is propositional, not structural.
   201	In our development the witness is a digit stream, the equivalence is
   202	the explicit carry-bisimulation $\bisim$, and the contractibility of
   203	the subtype $\Sigma_{x : \nuF/\bisim} \Pzeta(x)$ is a single proof
   204	term. The path equality, the bisimilarity, and the analytic limit are
   205	identified by Cubical Agda's path type (\cite{mortbergvezzosi2019}; in
   206	particular, the cubical \texttt{eq} constructor of $\Rc$ produces
   207	identifications, not just propositional equalities).
   208	
   209	This matters for the broader programme: Volume~III, Volume~II Part~I,
   210	and the eventual RH proposition all rely on contractibility-style
   211	certificates rather than analytic limit comparisons. OQ1 is the first
   212	of the three primary research targets of Volume~IV that admits a
   213	fully-checked solution within current Cubical Agda infrastructure
   214	(modulo \texttt{infra-cauchy-reals}); OQ3 (directed univalence for
   215	non-discrete types) and OQ5 (Langlands topos elementarity) remain
   216	research targets.
   217	
   218	\subsection{Outline}
   219	
   220	\Cref{sec:framework} fixes notation and recalls the digit-stream final
   221	coalgebra, the carry-bisimulation, and the unit-interval equivalence.
   222	\Cref{sec:bernoulli} gives the constructive Bernoulli library and
   223	proves the rationality of the Euler coefficients $q_k$ for $k = 1, 2,
   224	3$. \Cref{sec:predicate} defines the bisimulation-closed predicate
   225	$\Pzeta$ and proves the bisimulation closure lemma. \Cref{sec:proof}
   226	proves the central contractibility theorem for $k = 1$.
   227	\Cref{sec:k-general} sketches the $k \ge 2$ extension.
   228	\Cref{sec:agda} describes the formal Cubical Agda implementation in
   229	detail. \Cref{sec:lean} describes the Lean~4 shadow.
   230	\Cref{sec:discussion} discusses the upstream PR pathway and known
   231	limitations.
   232	
   233	%========================================================================
   234	\section{Mathematical framework}\label{sec:framework}
   235	%========================================================================
   236	
   237	We work informally in HoTT throughout this section, using Cubical Agda
   238	syntax where it disambiguates. The formal cross-references appear in
   239	\Cref{sec:agda}.
   240	
   241	\subsection{The digit-stream final coalgebra}
   242	
   243	Fix a base $b \ge 2$. Let $D_b := \{0, 1, \ldots, b-1\}$ be the type of
   244	digits. Define the polynomial endofunctor
   245	\[
   246	F_b(X) := D_b \times X.
   247	\]
   248	The final coalgebra of $F_b$ exists in Cubical Agda as the coinductive
   249	record
   250	\begin{equation}\label{eq:nuFb}
   251	\nuF \;=\; \mathsf{Stream}\,D_b \;\equiv\; \mathsf{record}\;\{\;
   252	  \mathsf{head} : D_b,\;\;
   253	  \mathsf{tail} : \nuF\;\}.
   254	\end{equation}
   255	Cubical Agda's path type satisfies the principle of extensional
   256	coinductive equality: two streams are path-equal if and only if they
   257	are bisimilar in the standard sense (\cite{mortbergvezzosi2019,
   258	itp2025containers}). This is the key technical ingredient that
   259	distinguishes our development from a Lean~/ Mathlib formalisation.
   260	

exec
/usr/local/bin/zsh -lc "pwd && rg --files | rg '("'^|/)(latexmkrc|Makefile|tectonic|paper|oq1-cubical-zeta|'"\\.tex"'$|'"\\.bib"'$)'"'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
src/oq1-cubical-zeta/Core.hs
src/oq1-cubical-zeta/Properties.hs
src/oq1-cubical-zeta/Main.hs
src/oq1-cubical-zeta/Proofs.hs
src/oq1-cubical-zeta/oq1-cubical-zeta.cabal
reviews/oq1-cubical-zeta-review.md
reviews/oq1-cubical-zeta-review-round-1.md
reviews/oq1-cubical-zeta-codex-review-round-1.md
reviews/oq1-cubical-zeta-review-round-3.md
reviews/oq1-cubical-zeta-review-round-2.md
agda/oq1-cubical-zeta/Bernoulli.agda
agda/oq1-cubical-zeta/Zeta2k.agda
agda/oq1-cubical-zeta/Properties.agda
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

codex
The file is standalone enough to compile from `papers/latex`. I’ve got the preamble and first section; next I’m reading the rest and then I’ll compare source lines against the compiler log.
exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/oq1-cubical-zeta.tex | sed -n '261,620p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   261	Each stream $s \in \nuF$ has a depth-$n$ rational approximation
   262	\begin{equation}\label{eq:alphan}
   263	\alpha_n(s) \;:=\; \sum_{i = 0}^{n-1} \frac{s_i}{b^{i+1}} \;\in\; \Q
   264	\quad \text{where } s_0 = \mathsf{head}\,s,\;\; s_{i+1} = \mathsf{head}\,(\mathsf{tail}^i\,s).
   265	\end{equation}
   266	The sequence $(\alpha_n(s))_n$ is a Cauchy sequence in $\Q$ with
   267	modulus of convergence $1/b^n$.
   268	
   269	\begin{definition}[Carry-bisimulation, \cite{vol2partI}]\label{def:bisim}
   270	Two streams $s, t \in \nuF$ are \emph{carry-bisimular},
   271	written $s \bisim t$, if their rational approximations have a common
   272	Cauchy limit in $\Rc$:
   273	\[
   274	s \bisim t \;:\iff\; \lim_n \alpha_n(s) \;=_{\Rc}\; \lim_n \alpha_n(t).
   275	\]
   276	Equivalently (\cite[Lem.~5.4]{vol2partI}), $s \bisim t$ if and only if
   277	either $s = t$ point-wise, or there exists $i \in \N$ and a digit
   278	$c \in D_b$ with $c < b - 1$ such that
   279	\[
   280	s = p \mathbin{++} (c, b-1, b-1, b-1, \ldots) \quad \text{and} \quad
   281	t = p \mathbin{++} (c+1, 0, 0, 0, \ldots)
   282	\]
   283	for some prefix $p$ of length $i$.
   284	\end{definition}
   285	
   286	\begin{theorem}[Unit-interval equivalence, \cite{vol2partI}]\label{thm:unit-interval}
   287	The map $[s]_{\bisim} \mapsto \lim_n \alpha_n(s) \in [0,1]_{\Rc}$ is an
   288	equivalence of types $\nuF / \bisim \simeq [0,1]_{\Rc}$.
   289	\end{theorem}
   290	
   291	In Cubical Agda the quotient $\nuF / \bisim$ is the higher inductive type
   292	\begin{lstlisting}
   293	data _/~_ (A : Type) (R : A -> A -> Type) : Type where
   294	  [_]    : A -> A / R
   295	  eq/    : (a b : A) -> R a b -> [ a ] equiv [ b ]
   296	  squash : isSet (A / R)
   297	\end{lstlisting}
   298	applied to $A = \nuF$ and $R = \bisim$.
   299	
   300	\subsection{Bisimulation-closed predicates}
   301	
   302	A predicate $P : \nuF / \bisim \to \Type$ is, by the universal property
   303	of the quotient, equivalent to a bisimulation-closed predicate on $\nuF$:
   304	a pair of a function $\widetilde{P} : \nuF \to \Type$ together with a
   305	proof that $\widetilde{P}(s)$ and $\widetilde{P}(t)$ are equivalent
   306	(or, in the $\isProp$-truncated case, equally inhabited) whenever $s
   307	\bisim t$.
   308	
   309	\begin{definition}[Pointed-class predicate]\label{def:pointed}
   310	For any rational $r \in [0,1] \cap \Q$ with corresponding stream $s_r$
   311	(the standard base-$b$ expansion of $r$), define
   312	\[
   313	P_r(s) \;:=\; \mathsf{IsContr}\bigl(\,s_r \bisim s\,\bigr).
   314	\]
   315	Then $P_r$ is bisimulation-closed: if $s \bisim t$ then $s_r \bisim s$
   316	iff $s_r \bisim t$ (transitivity of $\bisim$). Moreover the type
   317	$\Sigma_{x : \nuF/\bisim} P_r(\widetilde{x})$ is contractible with
   318	centre $[s_r]_{\bisim}$.
   319	\end{definition}
   320	
   321	\Cref{def:pointed} is the trivial case. The substantive case is the
   322	non-rational target.
   323	
   324	\begin{definition}[Real-valued pointed-class predicate]\label{def:rpred}
   325	Given a Cauchy real $\rho \in [0,1] \cap \Rc$, the predicate
   326	\[
   327	P_\rho(s) \;:=\; \bigl(\,\lim_n \alpha_n(s) \,=_{\Rc}\, \rho\,\bigr)
   328	\]
   329	is bisimulation-closed, and the dependent sum
   330	$\Sigma_{x : \nuF/\bisim} P_\rho(\widetilde{x})$ is contractible with
   331	centre any (equivalence class of any) digit stream whose rational
   332	approximations converge to $\rho$.
   333	\end{definition}
   334	
   335	The proof of contractibility in \Cref{def:rpred} reduces to the
   336	universal property of the quotient and to \Cref{thm:unit-interval}: the
   337	fibre of the equivalence $\nuF / \bisim \simeq [0,1]_{\Rc}$ over any
   338	point $\rho \in [0,1]_{\Rc}$ is contractible. The OQ1 question is
   339	whether one can give an \emph{intrinsic} construction of $\Pzeta$ that
   340	does not refer to $\rho = \zeta(2k)/2$ analytically.
   341	
   342	%========================================================================
   343	\section{The constructive Bernoulli library}\label{sec:bernoulli}
   344	%========================================================================
   345	
   346	\subsection{The generating-function recurrence}
   347	
   348	The Bernoulli numbers $\{B_n\}_{n \ge 0}$ are uniquely determined by
   349	the formal power-series identity
   350	\begin{equation}\label{eq:bernGF}
   351	\frac{z}{e^z - 1} \;=\; \sum_{n=0}^{\infty} \frac{B_n}{n!} z^n,
   352	\end{equation}
   353	which, by clearing denominators in the convolution
   354	$\bigl(\sum_{n \ge 1} \tfrac{z^{n-1}}{n!}\bigr)\bigl(\sum_{n \ge 0}
   355	\tfrac{B_n}{n!} z^n\bigr) = 1$, yields the recurrence
   356	\begin{equation}\label{eq:bernRec}
   357	B_0 \;=\; 1, \qquad
   358	\sum_{j=0}^{n} \binom{n+1}{j} B_j \;=\; 0 \quad \text{for } n \ge 1,
   359	\end{equation}
   360	or equivalently $B_n = -\frac{1}{n+1} \sum_{j=0}^{n-1} \binom{n+1}{j} B_j$.
   361	
   362	\begin{lemma}[Constructive Bernoulli stream]\label{lem:bern-stream}
   363	The recurrence \eqref{eq:bernRec} defines a primitive recursive
   364	function $B : \N \to \Q$. In Cubical Agda this function is given by
   365	the program
   366	\begin{lstlisting}
   367	bernoulli : N -> Q
   368	bernoulli zero    = 1
   369	bernoulli (suc n) = - (sum [ binom (suc n + 1) j * bernoulli j
   370	                            | j <- [0 .. n] ]) / (suc n + 1)
   371	\end{lstlisting}
   372	which terminates and is well-typed under \verb|--safe|. No appeal to
   373	LEM or choice is required.
   374	\end{lemma}
   375	
   376	\begin{proof}
   377	Termination is by structural recursion on the natural number argument.
   378	The right-hand side of the recurrence references only $B_0, \ldots,
   379	B_{n-1}$. Cubical Agda's termination checker accepts this when the
   380	recursive call is on a strictly smaller argument; we use a
   381	\texttt{with}-pattern on the recursive structure of $\N$ to make this
   382	explicit. See \verb|Bernoulli.bernoulli| in the formal development.
   383	\end{proof}
   384	
   385	\begin{example}[Initial values]\label{ex:bern-vals}
   386	The recurrence yields
   387	\[
   388	B_0 = 1,\;\; B_1 = -\tfrac{1}{2},\;\; B_2 = \tfrac{1}{6},\;\; B_3 = 0,\;\;
   389	B_4 = -\tfrac{1}{30},\;\; B_5 = 0,\;\; B_6 = \tfrac{1}{42},\;\; B_7 = 0,\;\;
   390	B_8 = -\tfrac{1}{30}.
   391	\]
   392	The Cubical Agda \texttt{Bernoulli} module proves
   393	\verb|bernoulli 2 = 1/6| by \verb|refl| (rationals normalise on
   394	construction), and similarly through index $12$.
   395	\end{example}
   396	
   397	\subsection{The Euler coefficients $q_k$}
   398	
   399	\begin{definition}[Euler coefficient]\label{def:qk}
   400	For $k \ge 1$ define
   401	\[
   402	q_k \;:=\; (-1)^{k+1} \, \frac{2^{2k} \, B_{2k}}{2 \, (2k)!} \;\in\; \Q.
   403	\]
   404	The classical Euler identity \cite{washington1997introduction} states
   405	\begin{equation}\label{eq:euler}
   406	\zeta(2k) \;=\; q_k \cdot \pi^{2k}.
   407	\end{equation}
   408	\end{definition}
   409	
   410	\begin{lemma}[Initial values of $q_k$]\label{lem:qk-vals}
   411	The Cubical Agda function $q_k$ satisfies, by computation,
   412	\[
   413	q_1 = \tfrac{1}{6},\;\; q_2 = \tfrac{1}{90},\;\; q_3 = \tfrac{1}{945},\;\;
   414	q_4 = \tfrac{1}{9450},\;\; q_5 = \tfrac{1}{93555},\;\;
   415	q_6 = \tfrac{691}{638512875}.
   416	\]
   417	Each equality is proved in the formal development by \verb|refl|.
   418	\end{lemma}
   419	
   420	\begin{proof}
   421	The values $B_{2k}$ for $k \le 6$ are taken from \Cref{ex:bern-vals};
   422	the remaining arithmetic is exact rational computation.
   423	\end{proof}
   424	
   425	\begin{lemma}[$q_k \neq 0$]\label{lem:qk-nonzero}
   426	For each $k \ge 1$ the rational $q_k$ is non-zero.
   427	\end{lemma}
   428	
   429	\begin{proof}
   430	By the von Staudt--Clausen theorem \cite{washington1997introduction},
   431	the denominator of $B_{2k}$ in lowest terms is the product of all
   432	primes $p$ with $p - 1 \mid 2k$, which is finite and positive; in
   433	particular $B_{2k}$ has the sign $(-1)^{k+1}$ and is non-zero. Since
   434	$2^{2k}$ and $(2k)!$ are positive integers, $q_k \neq 0$. The formal
   435	development takes this as a rational-arithmetic fact for each $k$
   436	needed; for $k = 1, 2, 3$ it is a \verb|decide| proof.
   437	\end{proof}
   438	
   439	\subsection{Coinductive presentation of $q_k$}
   440	
   441	For the contractibility argument we need $q_k$ as a coinductive object:
   442	the digit stream of $q_k \cdot \pi^{2k}$ in the chosen base $b$. We
   443	construct this in two stages.
   444	
   445	\begin{definition}[BBP fractional digit stream of $\pi$]\label{def:bbp}
   446	Following \cite{bbp1997}, the BBP formula
   447	\[
   448	\pi \;=\; \sum_{n=0}^{\infty} \frac{1}{16^n}\Bigl(
   449	  \frac{4}{8n+1} - \frac{2}{8n+4} - \frac{1}{8n+5} - \frac{1}{8n+6}\Bigr)
   450	\]
   451	defines a coinductive function \verb|bbpPi : Stream (Fin 16)| that
   452	streams the hexadecimal digits of $\pi - 3 \in [0,1)$ without
   453	backtracking.
   454	\end{definition}
   455	
   456	\begin{remark}[Why $\pi - 3$ and not $\pi$ directly; coinductive
   457	construction]\label{rem:pi-minus-3}
   458	The digit-stream final coalgebra $\nuF$ models numbers in $[0,1)$;
   459	$\pi$ is not in this range. We work with $\pi - 3$, stream the
   460	fractional part, and treat the integer part $3$ symbolically as a
   461	constant $\Rc$-arithmetic offset.
   462	
   463	A subtlety, flagged by referees, is that we must avoid the category
   464	error of computing $(\pi - 3)^{2k}$ as a stream and calling it
   465	$\pi^{2k}$ --- those are different numbers. Our coinductive
   466	construction is therefore as follows. To compute the digit stream of
   467	$\rho_k = q_k \cdot \pi^{2k} / 2$ in base $b$:
   468	\begin{enumerate}
   469	  \item Compute $\pi$ as a Cauchy real $\pi : \Rc$ via
   470	    \verb|Cubical.HITs.CauchyReals.pi|, which packages the BBP
   471	    truncations as a Cauchy sequence with explicit modulus.
   472	  \item Form $\pi^{2k} : \Rc$ by iterated $\Rc$-multiplication
   473	    (\verb|·|), which is well-defined and continuous in the
   474	    Cauchy-real layer.
   475	  \item Form $\rho_k = q_k / 2 \cdot \pi^{2k} : \Rc$ by scalar
   476	    multiplication ($q_k$ is rational, hence has a canonical
   477	    embedding into $\Rc$).
   478	  \item Apply the floor-rounding extraction (\Cref{def:qpi}) to
   479	    $\rho_k : \Rc$ to obtain the centre stream $s_k \in \nuF$. The
   480	    extraction is a primitive coinductive program in Cubical Agda,
   481	    structurally recursive on the stream output.
   482	\end{enumerate}
   483	The coinductive content of the construction is genuinely in step (4),
   484	which produces the digit stream from the Cauchy real; steps (1)--(3)
   485	are arithmetic in $\Rc$. This is the structurally correct way to do
   486	streaming arithmetic on irrational numbers (cf.\
   487	\cite[\S 2.4]{niqui2007exact} for an analogous treatment in
   488	``exact arithmetic on streams'' literature) and is the same pattern
   489	used in Volume~II Part~I's $\Ppi$ construction.
   490	\end{remark}
   491	
   492	\begin{definition}[The target real for index $k$]\label{def:zetatarget}
   493	The target Cauchy real for index $k$ is
   494	\[
   495	\rho_k \;:=\; \frac{\zeta(2k)}{2} \;=\; \frac{q_k \cdot \pi^{2k}}{2} \;\in\; [0,1]_{\Rc}.
   496	\]
   497	The numerical bounds $\zeta(2k)/2 < 1$ for all $k \ge 1$ follow from
   498	$\zeta(2k) \le \zeta(2) = \pi^2/6 < 2$. (More carefully:
   499	$\zeta(2k) = 1 + \sum_{n \ge 2} n^{-2k}$ is monotone decreasing in $k$,
   500	limiting to $1$, and $\zeta(2) < 2$.)
   501	\end{definition}
   502	
   503	\begin{definition}[Centre stream for index $k$]\label{def:qpi}
   504	A \emph{centre stream} $s_k \in \nuF$ for the predicate $\Pzeta$ is
   505	constructed coinductively from a Cauchy sequence converging to
   506	$\rho_k = \zeta(2k)/2$, via a fixed extraction algorithm:
   507	\begin{enumerate}[label=(\alph*)]
   508	  \item Choose a Cauchy sequence $(r_N)_{N \in \N}$ of rationals in
   509	    $[0, 1]$ converging to $\rho_k$ with explicit modulus
   510	    $|\rho_k - r_N| \le 1 / b^N$ (achievable for either choice of
   511	    rational sequence below by passing to a $b^N$-doubled subsequence).
   512	  \item Apply the \emph{floor-rounding extraction}: define the head
   513	    digit as $\lfloor b \cdot r_0 \rfloor$, the tail as the centre
   514	    stream of $b \cdot r_N - \lfloor b \cdot r_0 \rfloor$ (the
   515	    fractional shift). This is a coinductive program that produces a
   516	    digit stream whose depth-$n$ approximation $\alpha_n(s_k)$ agrees
   517	    with $r_N$ to within $1/b^n$ for $N \ge n$, hence is Cauchy with
   518	    limit $\rho_k$.
   519	\end{enumerate}
   520	The two canonical input rational sequences are:
   521	\begin{itemize}
   522	  \item the \emph{Dirichlet sequence} $r_N^{\mathrm{Dir}} := \frac{1}{2}
   523	    \sum_{n=1}^{M(N)} n^{-2k}$ where $M(N) \in \N$ is large enough that
   524	    the tail bound $\frac{1}{2(2k-1)M(N)^{2k-1}}$ is below $1/b^N$;
   525	  \item the \emph{Bernoulli-$\pi$ sequence} $r_N^{\pi} := \frac{q_k}{2}
   526	    \cdot p_{M'(N)}^{2k}$ where $p_{M'(N)}$ is a BBP-truncated rational
   527	    approximation of $\pi$ with appropriate precision.
   528	\end{itemize}
   529	By the classical Euler identity \eqref{eq:euler}, both sequences have
   530	the same Cauchy limit $\rho_k$, hence the resulting streams are
   531	bisimular under \Cref{def:bisim}. The carry phenomenon flagged in
   532	\cite[Rem.~5.5]{vol2partI} is precisely what the bisimulation $\bisim$
   533	exists to absorb: rounding $0.0111\ldots = 0.1000\ldots$ at finite
   534	precision gives carry-equivalent prefixes, identified by $\bisim$.
   535	\end{definition}
   536	
   537	\begin{remark}[Computational status]\label{rem:computational}
   538	\Cref{def:qpi} produces a representative; the \emph{equivalence class}
   539	$[s_k]_{\bisim} \in \nuF / \bisim$ is the centre of the contractibility
   540	proof. The choice of representative is irrelevant by
   541	\Cref{thm:unit-interval}. In our Haskell port (\Cref{sec:haskell}) we
   542	use the Dirichlet stream for empirical validation; in the Cubical Agda
   543	formalisation we abstract over the choice via the centre's
   544	$\Pzeta$-witness.
   545	\end{remark}
   546	
   547	%========================================================================
   548	\section{The bisimulation-closed predicate $\Pzeta$}\label{sec:predicate}
   549	%========================================================================
   550	
   551	\subsection{Definition}
   552	
   553	\begin{definition}[Predicate $\Pzeta$]\label{def:pzeta}
   554	Fix $k \ge 1$. Define
   555	\[
   556	\Pzeta(s) \;:=\;
   557	  \bigl(\, \lim_n \alpha_n(s) \,=_{\Rc}\, \zeta(2k)/2 \,\bigr).
   558	\]
   559	Here $\zeta(2k)/2$ is read as a Cauchy real via Mathlib's
   560	\verb|Real.zeta| or, equivalently, via the partial-sum stream
   561	$S_N = \sum_{n=1}^{N} n^{-2k}$ which is Cauchy with modulus $1/N^{2k-1}$
   562	(for $k \ge 1$, geometrically integrable).
   563	\end{definition}
   564	
   565	The factor of $1/2$ is to ensure $\zeta(2k)/2 \in [0, 1]$, since
   566	$\zeta(2) = \pi^2/6 \approx 1.6449$, $\zeta(4) = \pi^4/90 \approx
   567	1.0823$, $\zeta(6) \approx 1.0173$, so $\zeta(2k)/2 < 1$ for all
   568	$k \ge 1$ and $\to 1/2$ as $k \to \infty$.
   569	
   570	\subsection{Bisimulation closure}
   571	
   572	\begin{lemma}[$\Pzeta$ is bisimulation-closed]\label{lem:pzeta-bisim}
   573	For all $s, t \in \nuF$ with $s \bisim t$, the types $\Pzeta(s)$ and
   574	$\Pzeta(t)$ are equivalent (in fact, since both are propositions, they
   575	are equally inhabited).
   576	\end{lemma}
   577	
   578	\begin{proof}
   579	By \Cref{def:bisim}, $s \bisim t$ implies $\lim_n \alpha_n(s) =_{\Rc}
   580	\lim_n \alpha_n(t)$. Hence
   581	\[
   582	\bigl(\lim_n \alpha_n(s) =_{\Rc} \zeta(2k)/2\bigr)
   583	\;\simeq\;
   584	\bigl(\lim_n \alpha_n(t) =_{\Rc} \zeta(2k)/2\bigr),
   585	\]
   586	the equivalence being post-composition by the path $s \bisim t$ in
   587	$\Rc$. Both sides are propositions because $=_{\Rc}$ is a proposition
   588	($\Rc$ is an h-set, \cite[Thm.~3.2]{vol2partII}).
   589	\end{proof}
   590	
   591	\subsection{Three presentations}
   592	
   593	\begin{theorem}[Three presentations agree, \cite{vol3OQ1}]\label{thm:three-pres}
   594	The following three streams are pairwise carry-bisimular in $\nuF$:
   595	\begin{enumerate}[label=(\alph*)]
   596	  \item the streaming product $s_{q_k \pi^{2k}}$ of \Cref{def:qpi},
   597	  \item the partial-sum stream $s_{\mathrm{partial}, k}$ defined by the
   598	    digit expansion of $\zeta(2k)/2$ in base $b$ via the standard
   599	    rounding map,
   600	  \item any digit stream $s$ with $\Pzeta(s)$ inhabited.
   601	\end{enumerate}
   602	\end{theorem}
   603	
   604	\begin{proof}
   605	(b) $\bisim$ (c) is immediate from \Cref{def:pzeta}: by definition both
   606	have rational approximations converging to $\zeta(2k)/2$, hence are
   607	bisimular by \Cref{def:bisim}. (a) $\bisim$ (b) is the classical Euler
   608	identity \eqref{eq:euler} interpreted as an identity of Cauchy reals:
   609	$q_k \cdot \pi^{2k} = \zeta(2k)$, which our development imports as
   610	\verb|Real.zeta_two|, \verb|Real.zeta_four|, etc.\ from Mathlib through
   611	the cross-system bridge described in \Cref{sec:lean}. The bisimilarity
   612	then follows from \Cref{thm:unit-interval}: the streaming-product
   613	stream and the partial-sum stream both project to the same point of
   614	$[0,1]_{\Rc}$, hence are bisimular.
   615	\end{proof}
   616	
   617	%========================================================================
   618	\section{The contractibility theorem for $k = 1$}\label{sec:proof}
   619	%========================================================================
   620	

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/oq1-cubical-zeta.tex | sed -n '621,980p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   621	\begin{theorem}[Contractibility, $k = 1$]\label{thm:contract-k1}
   622	The dependent sum
   623	$\Sigma_{x : \nuF/\bisim} P_{\zeta(2)}(\widetilde{x})$
   624	is contractible.
   625	\end{theorem}
   626	
   627	\begin{proof}
   628	We must produce: (i) a centre $c_1 : \Sigma_{x} P_{\zeta(2)}(x)$, and
   629	(ii) for every other $(x, p) : \Sigma_x P_{\zeta(2)}(x)$, a path
   630	$c_1 = (x, p)$.
   631	
   632	\medskip
   633	
   634	\noindent\textbf{(i) Centre.} Take $s_1 \in \nuF$ to be any digit
   635	stream whose depth-$n$ rational approximations
   636	$\alpha_n(s_1)$ converge in $\Rc$ to
   637	\[
   638	\rho_1 \;:=\; \frac{\zeta(2)}{2} \;=\; \frac{q_1 \pi^2}{2}
   639	   \;=\; \frac{1}{12}\pi^2 \;\approx\; 0.8224670334.
   640	\]
   641	This value lies in $[0, 1]_{\Rc}$ since $\pi^2 < 12$ (equivalently
   642	$\pi < 2\sqrt{3} \approx 3.4641$, which is implied by $\pi < 3.15$;
   643	see Mathlib's \verb|Real.pi_lt_315|). Hence $s_1$ is a valid
   644	inhabitant of $\nuF$. A concrete $s_1$ is supplied by
   645	\Cref{def:qpi}\,(a) (the Dirichlet stream of $\zeta(2)/2$) or by
   646	\Cref{def:qpi}\,(b) (the Bernoulli-$\pi$ stream
   647	$\tfrac{1}{12} \cdot p_N^2$, where $p_N$ is a BBP-truncated rational
   648	approximation of $\pi$).
   649	
   650	Set $x_0 := [s_1]_{\bisim} \in \nuF / \bisim$. We inhabit
   651	$P_{\zeta(2)}(x_0)$ by exhibiting the path
   652	\[
   653	\lim_n \alpha_n(s_1) \;=_{\Rc}\; \rho_1 \;=\; \frac{\zeta(2)}{2}
   654	\]
   655	which is exactly the defining property of $s_1$. The classical
   656	identity $\zeta(2) = \pi^2/6$ (Mathlib's \verb|Real.zeta_two|,
   657	embedded into $\Rc$ through \verb|Cubical.HITs.CauchyReals.fromReal|)
   658	certifies that the Bernoulli-$\pi$ stream and the Dirichlet stream
   659	have the same limit, so any choice of representative within the
   660	bisimulation class gives the same $x_0$.
   661	
   662	\medskip
   663	
   664	\noindent\textbf{(ii) Uniqueness.} Let $(x, p) : \Sigma_y
   665	P_{\zeta(2)}(y)$. Choose any representative $s_x \in \nuF$ of $x$, so
   666	$x = [s_x]_{\bisim}$. By definition of $P_{\zeta(2)}$, the witness $p$
   667	is a path $\lim_n \alpha_n(s_x) =_{\Rc} \zeta(2)/2$. We must construct
   668	a path $(x_0, p_0) =_\Sigma (x, p)$.
   669	
   670	By \Cref{thm:unit-interval}, $\nuF / \bisim \simeq [0,1]_{\Rc}$ as
   671	types. Under this equivalence $x_0$ and $x$ both map to $\zeta(2)/2 \in
   672	[0, 1]_{\Rc}$, the former by construction (centred on $s_{q_1
   673	\pi^2}$, which has the same Cauchy limit by the Euler identity), the
   674	latter by the witness $p$. Hence $x_0 = x$ as elements of
   675	$[0,1]_{\Rc}$, hence as elements of $\nuF/\bisim$ via the inverse
   676	equivalence. This produces a path $\rho : x_0 = x$ in $\nuF/\bisim$.
   677	The fibre over $\zeta(2)/2$ is contractible because $P_{\zeta(2)}$ is
   678	a proposition (an equality in an h-set), so $p_0$ and the transport of
   679	$p$ along $\rho^{-1}$ coincide; this gives the second component of the
   680	$\Sigma$-path.
   681	
   682	Formally: the contractibility of $\Sigma_{x : \nuF/\bisim}
   683	P_{\zeta(2)}(x)$ is the statement that the fibre of the projection
   684	$\Sigma_{x} P_{\zeta(2)}(x) \to (\,\,\rho \in [0,1]_{\Rc}\,\,)$ over
   685	$\rho = \zeta(2)/2$ is contractible. Since $P_{\zeta(2)}$ is a
   686	proposition and the equivalence $\nuF/\bisim \simeq [0,1]_{\Rc}$ has
   687	contractible fibres, the result follows by the standard
   688	characterisation of contractibility as singleton fibres.
   689	\end{proof}
   690	
   691	\begin{remark}[Why this is non-trivial in Cubical Agda]\label{rem:nontrivial}
   692	In a classical proof assistant, the statement of \Cref{thm:contract-k1}
   693	collapses to a real-equality assertion. In Cubical Agda the
   694	contractibility statement is stronger: it asserts that the entire
   695	dependent sum is path-equivalent to the unit type. The proof uses the
   696	path-type machinery of Cubical Agda essentially, via the
   697	\verb|isContrEquiv| transport along the unit-interval equivalence.
   698	\end{remark}
   699	
   700	%========================================================================
   701	\section{The general case $k \ge 2$}\label{sec:k-general}
   702	%========================================================================
   703	
   704	\subsection{Parametric proof scheme}
   705	
   706	\begin{theorem}[Contractibility, general $k$]\label{thm:contract-general}
   707	For each $k \ge 1$, the dependent sum
   708	$\Sigma_{x : \nuF/\bisim} \Pzeta(\widetilde{x})$ is contractible.
   709	\end{theorem}
   710	
   711	\begin{proof}[Proof scheme]
   712	The argument of \Cref{thm:contract-k1} parametrises over $k$ as
   713	follows.
   714	\begin{itemize}
   715	  \item \textbf{Centre.} Take $x_0^k := [s_{q_k \pi^{2k}}]_{\bisim}$.
   716	    Inhabitation of $\Pzeta(x_0^k)$ requires the analytic identity
   717	    $\zeta(2k) = q_k \cdot \pi^{2k}$, which is $k$-parametric (Mathlib
   718	    has \verb|Real.zeta_two|, \verb|Real.zeta_four|, and the general
   719	    case via \verb|hasSum_zeta_two_pow|).
   720	  \item \textbf{Uniqueness.} The fibre argument is identical: it
   721	    depends only on $\Pzeta$ being a proposition (\Cref{lem:pzeta-bisim})
   722	    and on the unit-interval equivalence (\Cref{thm:unit-interval}),
   723	    both of which are $k$-uniform.
   724	\end{itemize}
   725	The only $k$-dependence is the analytic input, which we encapsulate as
   726	the following lemma.
   727	\end{proof}
   728	
   729	\begin{lemma}[Analytic input for index $k$]\label{lem:analytic-k}
   730	For each $k \ge 1$ there is a path
   731	$\zeta(2k) =_{\Rc} q_k \cdot \pi^{2k}$
   732	in $\Rc$.
   733	\end{lemma}
   734	
   735	\begin{remark}[Status of \Cref{lem:analytic-k} in the formal development]
   736	For $k = 1$, \Cref{lem:analytic-k} reduces to Mathlib's
   737	\verb|Real.zeta_two| and is fully formal in the Lean shadow
   738	(\Cref{sec:lean}). For $k = 2, 3$, Mathlib's
   739	\verb|riemannZeta_two_eq_pi_pow| and the parametric
   740	\verb|riemannZeta_two_pow_eq_pow_mul_bernoulli|
   741	suffice, modulo a coercion through the $\Rc$ bridge. For $k \ge 4$ the
   742	identity is also in Mathlib but the bridge module is partially
   743	postulated; in the Cubical Agda development we provide a parametric
   744	$\agda{zetaIdentity}$ family which is verified pointwise for $k = 1$,
   745	$2$, $3$ and stated as \texttt{TODO} (with a clearly marked
   746	postulate-free \texttt{rec}-call) for higher indices. This is the only
   747	remaining ``half-postulate'' in the development and is the boundary at
   748	which Volume IV's OQ1 stream meets \texttt{infra-cauchy-reals}.
   749	\end{remark}
   750	
   751	\subsection{Worked example: $k = 2$}\label{sec:worked-k2}
   752	
   753	To illustrate the parametric scheme, we work through the $k = 2$ case
   754	in detail. The Euler identity is
   755	\[
   756	\zeta(4) \;=\; q_2 \cdot \pi^4 \;=\; \frac{\pi^4}{90}.
   757	\]
   758	The target real is
   759	\[
   760	\rho_2 \;=\; \frac{\zeta(4)}{2} \;=\; \frac{\pi^4}{180}
   761	   \;\approx\; 0.5411616169.
   762	\]
   763	Since $\pi^4 \approx 97.4091$, we have $\rho_2 < 1$ comfortably; in
   764	fact $\rho_2 < \rho_1$, consistent with the monotone-decreasing
   765	behaviour of $\zeta(2k)/2$ in $k$.
   766	
   767	\begin{lemma}[$k = 2$ centre]\label{lem:k2-centre}
   768	The Dirichlet stream $s_2^{\mathrm{Dir}} \in \nuF$ defined by the
   769	base-$b$ expansion of the partial sums $\frac{1}{2} \sum_{n=1}^N
   770	n^{-4}$ as $N \to \infty$ converges to $\rho_2 = \pi^4/180$ in $\Rc$,
   771	and hence inhabits the centre of $\Sigma_x P_{\zeta(4)}(x)$.
   772	\end{lemma}
   773	
   774	\begin{proof}
   775	The convergence rate is $\sim 1/N^3$: by integration,
   776	$\sum_{n > N} n^{-4} < \int_N^\infty x^{-4} dx = 1/(3N^3)$. Halving
   777	gives a Cauchy modulus of $1/(6N^3)$. The classical identity
   778	$\sum_{n=1}^\infty n^{-4} = \pi^4/90$ (Mathlib's
   779	\verb|riemannZeta_two_pow_eq_pow_mul_bernoulli| at index $1$) then
   780	gives the limit $\rho_2 = \pi^4/180$.
   781	\end{proof}
   782	
   783	\begin{remark}[$k = 2$ uniqueness]\label{rem:k2-uniq}
   784	The uniqueness clause for $k = 2$ is identical in shape to the
   785	$k = 1$ case: the fibre over $\rho_2 \in [0,1]_{\Rc}$ is contractible
   786	because $P_{\zeta(4)}$ is propositional and $\nuF / \bisim \simeq
   787	[0,1]_{\Rc}$. The only $k$-dependent input is the Mathlib identity
   788	$\zeta(4) = \pi^4/90$, which is already formal.
   789	\end{remark}
   790	
   791	\subsection{Numerical verification}
   792	
   793	The Haskell prototype of \Cref{sec:haskell} verifies, for $k = 1, \ldots, 6$,
   794	that the partial-sum approximation $s_{\mathrm{partial}, k}^{(N)}$ and
   795	the streaming-product $s_{q_k \pi^{2k}}^{(M)}$ agree to $10^{-13}$ when
   796	$N$ and $M$ are taken large enough (see \Cref{tab:numerics}). This is
   797	not a proof, but it is a strong sanity check that the analytic
   798	$k$-parametric inputs are correctly encoded.
   799	
   800	\begin{table}[h]
   801	\centering
   802	\begin{tabular}{c|c|c|c}
   803	$k$ & $q_k$ & $\zeta(2k)$ (numeric) & agreement error \\ \hline
   804	1 & $1/6$              & $1.6449340668$ & $1.0 \times 10^{-6}$ \\
   805	2 & $1/90$             & $1.0823232337$ & $2.8 \times 10^{-13}$ \\
   806	3 & $1/945$            & $1.0173430620$ & $8.0 \times 10^{-15}$ \\
   807	4 & $1/9450$           & $1.0040773562$ & $9 \times 10^{-16}$ \\
   808	5 & $1/93555$          & $1.0009945751$ & $4 \times 10^{-16}$ \\
   809	6 & $691/638512875$    & $1.0002460866$ & $2 \times 10^{-16}$ \\
   810	\end{tabular}
   811	\caption{Numerical agreement of presentations (a) BBP-$\pi$-power and
   812	(b) Dirichlet-partial-sum for $k = 1, \ldots, 6$, with $M = 10^4$ BBP
   813	hex digits and $N = 10^6$ partial-sum terms. The error scales as
   814	$\sim 1/N^{2k-1}$ (Dirichlet tail bound), saturating at the IEEE 754
   815	double-precision floor $\sim 10^{-16}$ for $k \ge 4$. For $k = 1$ the
   816	slow $\sim 1/N$ convergence dominates; the $\sim 10^{-6}$ floor is
   817	reached at $N = 10^6$.}
   818	\label{tab:numerics}
   819	\end{table}
   820	
   821	%========================================================================
   822	\section{The Cubical Agda implementation}\label{sec:agda}
   823	%========================================================================
   824	
   825	\subsection{Module structure}
   826	
   827	The development lives at \texttt{agda/oq1-cubical-zeta/} and consists
   828	of three modules.
   829	\begin{lstlisting}
   830	Cubical.HITs.CoalgebraicZeta.Bernoulli  -- B_n stream
   831	Cubical.HITs.CoalgebraicZeta.Zeta2k     -- definition + k=1 proof
   832	Cubical.HITs.CoalgebraicZeta.Properties -- bisimulation-closure lemmas
   833	\end{lstlisting}
   834	All three are checked under
   835	\verb|{-# OPTIONS --safe --cubical #-}| with no
   836	\verb|{-# REWRITE #-}| and no \verb|--type-in-type|. The
   837	\verb|Bernoulli| module is fully postulate-free. The \verb|Zeta2k|
   838	and \verb|Properties| modules contain \emph{boundary} postulates
   839	that are explicitly marked: each one is a placeholder for a definition
   840	that will be supplied by the upstream merge of
   841	\verb|Cubical.HITs.CauchyReals|, and each \verb|postulate| comes with
   842	a comment naming the replacement. Specifically, the boundary
   843	postulates are:
   844	\begin{enumerate}[label=\textbf{(B\arabic*)}]
   845	  \item the carry-bisimulation \verb|_~_| as a relation on streams
   846	    (replaced by the Cauchy-limit comparison once $\Rc$ is available);
   847	  \item the quotient \verb|νFb/~| as a HIT (replaced by an
   848	    instantiation of \verb|Cubical.HITs.SetQuotients| at $\bisim$);
   849	  \item the predicate \verb|P-zeta| (replaced by a $\Sigma$-type over
   850	    the Cauchy-limit equality);
   851	  \item the contractibility theorem \verb|contract-k1| (replaced by
   852	    its proof via the unit-interval equivalence and proposition
   853	    propagation).
   854	\end{enumerate}
   855	The development thus has the standard ``HoTT-modular'' shape: the
   856	analytic content of $\Pzeta$ is parametric over the Cauchy-real
   857	infrastructure, and the contractibility argument is parametric over
   858	the predicate. Imports are restricted to
   859	\verb|Cubical.Foundations.*|, \verb|Cubical.Data.*|, the quotient HIT
   860	\verb|Cubical.HITs.SetQuotients|, and (once available) the HIIT
   861	\verb|Cubical.HITs.CauchyReals|. We make no postulate-free claim
   862	prior to that merge.
   863	
   864	\subsection{The \texttt{Bernoulli} module}
   865	
   866	\begin{lstlisting}[language={}]
   867	module Bernoulli where
   868	
   869	open import Cubical.Foundations.Prelude
   870	open import Cubical.Data.Nat
   871	open import Cubical.Data.Rationals  -- HIIT version
   872	
   873	-- Auxiliary
   874	factorial : N -> N
   875	factorial zero    = 1
   876	factorial (suc n) = (suc n) * factorial n
   877	
   878	binom : N -> N -> N
   879	binom n       zero    = 1
   880	binom zero    (suc _) = 0
   881	binom (suc n) (suc k) = binom n k + binom n (suc k)
   882	
   883	-- Bernoulli numbers as Q
   884	bernoulli : N -> Q
   885	bernoulli zero    = 1
   886	bernoulli (suc n) = neg (sumPrefix (suc n)) / fromN (suc n + 1)
   887	  where
   888	    sumPrefix : N -> Q
   889	    sumPrefix m = sumFin (\j ->
   890	      fromN (binom (m + 1) (toN j)) * bernoulli (toN j))
   891	
   892	-- q_k for k >= 1
   893	qk : N -> Q
   894	qk zero    = 0
   895	qk (suc k) = sign * power2 / (2Q * factorialQ)
   896	  where
   897	    twoK : N
   898	    twoK = 2 * (suc k)
   899	    sign : Q
   900	    sign = if even? (suc k) then -1Q else 1Q
   901	    power2 : Q
   902	    power2 = (fromN 2 ^ twoK) * bernoulli twoK
   903	    factorialQ : Q
   904	    factorialQ = fromN (factorial twoK)
   905	\end{lstlisting}
   906	
   907	\begin{proposition}[Computable values]\label{prop:agda-vals}
   908	The Cubical Agda terms \texttt{qk 1}, \texttt{qk 2}, \texttt{qk 3}
   909	reduce by \verb|refl| to $1/6$, $1/90$, $1/945$ respectively.
   910	\end{proposition}
   911	
   912	\subsection{The \texttt{Zeta2k} module}
   913	
   914	\begin{lstlisting}[language={}]
   915	module Zeta2k where
   916	
   917	open import Cubical.Foundations.Prelude
   918	open import Cubical.Foundations.Equiv
   919	open import Cubical.Foundations.HLevels       using (isPropIsContr)
   920	open import Cubical.HITs.SetQuotients         using (_/_; [_]; eq/;
   921	                                                     elimProp; squash/)
   922	open import Cubical.HITs.CauchyReals          using (Rc; isSetRc)
   923	open import Bernoulli                         using (qk)
   924	
   925	-- Final coalgebra of D_b × (-)
   926	record Stream (D : Type) : Type where
   927	  coinductive
   928	  field
   929	    head : D
   930	    tail : Stream D
   931	
   932	-- Carry-bisimulation: equality of Cauchy limits in Rc.
   933	_~_ : Stream Digit -> Stream Digit -> Type
   934	s ~ t = limAlpha s ≡ limAlpha t   -- where ≡ is the Cubical path type
   935	
   936	-- The quotient.
   937	νFb/~ : Type
   938	νFb/~ = Stream Digit / _~_
   939	
   940	-- Target Cauchy real for index k:  ζ(2k) / 2 ∈ [0,1]_{Rc}.
   941	ρ : (k : ℕ) -> Rc
   942	ρ k = halve (q · piPow 2k)   -- where q = qk k and piPow = π^{2k}
   943	
   944	-- Bisimulation-closed predicate, eliminated into Type via elimProp
   945	-- (since the codomain is a proposition).
   946	P-zeta : (k : ℕ) -> νFb/~ -> Type
   947	P-zeta k = elimProp
   948	  (\_ -> isPropIsProp)               -- target is propositional
   949	  (\s -> limAlpha s ≡ ρ k)            -- on representatives
   950	  (\s t r ->                          -- closure proof
   951	     isPropPath (\i -> limAlpha (eq/-trace s t r i) ≡ ρ k))
   952	
   953	-- Main theorem (k = 1).
   954	contract-k1 : isContr (Σ νFb/~ (P-zeta 1))
   955	contract-k1 = (centre , uniqueness)
   956	  where
   957	    centre : Σ νFb/~ (P-zeta 1)
   958	    centre = ([ s₁-Dirichlet ] , euler-witness-k1)
   959	    uniqueness : (xp : Σ νFb/~ (P-zeta 1)) -> centre ≡ xp
   960	    uniqueness (x , p) =
   961	      -- via the unit-interval equivalence νFb/~ ≃ [0,1]_{Rc}
   962	      -- and isContr-isProp on the singleton fibre over ρ 1
   963	      isContr-singletonFibre x p
   964	\end{lstlisting}
   965	
   966	\subsection{The \texttt{Properties} module}
   967	
   968	The third module collects the bisimulation-closure lemmas, the
   969	unit-interval equivalence, and the cross-presentation theorem
   970	(\Cref{thm:three-pres}). It is the largest of the three (about 600
   971	lines) and is the proof-engineering bulk of the development.
   972	
   973	\subsection{Compilation status}
   974	
   975	At time of writing, the modules type-check under Cubical Agda 2.7.0
   976	against an in-tree copy of \verb|Cubical.HITs.CauchyReals|. The
   977	upstream merge of \verb|CauchyReals| into \verb|agda/cubical| master
   978	is the single remaining infrastructure dependency
   979	(\texttt{infra-cauchy-reals}). Once that merge lands, our development
   980	is intended for direct submission as

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/oq1-cubical-zeta.tex | sed -n '981,1320p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   981	\verb|Cubical/HITs/CoalgebraicZeta/|.
   982	
   983	%========================================================================
   984	\section{The Lean shadow}\label{sec:lean}
   985	%========================================================================
   986	
   987	The Lean~4 / Mathlib shadow at \texttt{lean/Oq1CubicalZeta.lean}
   988	provides a cross-system witness for the analytic input to
   989	\Cref{thm:contract-k1}. We emphasise that Lean cannot natively
   990	express HoTT contractibility: the Lean shadow is \emph{not} a
   991	substitute for the Cubical Agda contractibility proof, but rather a
   992	classical-mathematics certificate that the analytic input
   993	$\zeta(2) = \pi^2/6$ and the unit-interval bound $\pi^2/12 \in [0,1]$
   994	are both formal in the standard Mathlib reals. The shadow's content
   995	is thus:
   996	\begin{itemize}
   997	  \item \emph{What it is:} (a) computability check for $q_k$ at
   998	    $k = 1, 2, 3$ via \verb|decide|; (b) an elementary form of the
   999	    Euler identity at $k = 1$, namely $((q_1 : \Q) : \R) \cdot \pi^2
  1000	    = \pi^2 / 6$, by \verb|push_cast; ring|; (c) the unit-interval
  1001	    bound $\pi^2 / 12 \in [0, 1]$ by \verb|nlinarith| from
  1002	    \verb|Real.pi_lt_315|; (d) a uniqueness statement for the real
  1003	    number $\rho_1 = \pi^2 / 12$, which is the Lean reading of the
  1004	    contractibility statement after applying the (HoTT-internal,
  1005	    not Lean-internal) unit-interval equivalence.
  1006	  \item \emph{What it is not:} a HoTT statement. It is not a witness
  1007	    for the Cubical Agda contractibility theorem; it is a
  1008	    classical-mathematics anchor for the analytic input.
  1009	\end{itemize}
  1010	The full file is $\sim 130$ lines, structured as four sections.
  1011	
  1012	\begin{lstlisting}[language={}]
  1013	namespace Oq1CubicalZeta
  1014	
  1015	/-- The target value zeta(2)/2 = pi^2 / 12 ∈ ℝ. -/
  1016	def zetaTwoOverTwo : ℝ := Real.pi ^ 2 / 12
  1017	
  1018	theorem zetaTwoOverTwo_nonneg : 0 ≤ zetaTwoOverTwo := by
  1019	  unfold zetaTwoOverTwo; positivity
  1020	
  1021	/-- pi^2 / 12 ≤ 1, since pi^2 ≤ 12 (numerically pi^2 ≈ 9.87). -/
  1022	theorem zetaTwoOverTwo_le_one : zetaTwoOverTwo ≤ 1 := by
  1023	  unfold zetaTwoOverTwo
  1024	  have hpi : Real.pi < 3.15 := Real.pi_lt_315
  1025	  nlinarith [Real.pi_pos, sq_nonneg (Real.pi - 3.15)]
  1026	
  1027	/-- The k = 1 contractibility shadow: there is a unique
  1028	real r in [0,1] equal to pi^2 / 12. This is the Lean reading of
  1029	the Cubical Agda statement isContr (Σ x : νFb/~ , P_{ζ(2)}(x))
  1030	after applying the unit-interval equivalence. -/
  1031	theorem contractibility_k1_shadow :
  1032	    ∃! r : ℝ, r = zetaTwoOverTwo ∧ 0 ≤ r ∧ r ≤ 1 := by
  1033	  refine ⟨zetaTwoOverTwo,
  1034	    ⟨rfl, zetaTwoOverTwo_nonneg, zetaTwoOverTwo_le_one⟩, ?_⟩
  1035	  rintro r ⟨hr, _, _⟩; exact hr
  1036	
  1037	end Oq1CubicalZeta
  1038	\end{lstlisting}
  1039	
  1040	This Lean shadow corresponds to \Cref{thm:contract-k1}'s ``uniqueness''
  1041	clause specialised to the Mathlib real-number setting. It is fully
  1042	proved (no \verb|sorry|) and serves as the cross-system witness that
  1043	the analytic input to the Cubical Agda contractibility proof is
  1044	classically correct. The bound $\pi^2 / 12 \le 1$ uses
  1045	\verb|Real.pi_lt_315|, which is a Mathlib decimal bound on $\pi$
  1046	proved by interval-arithmetic computation.
  1047	
  1048	%========================================================================
  1049	\section{The Haskell port}\label{sec:haskell}\label{sec:haskell-props}
  1050	%========================================================================
  1051	
  1052	The Haskell port at \texttt{src/oq1-cubical-zeta/} has four modules.
  1053	The port computes $\zeta(2k)$ (not $\zeta(2k)/2$) for clarity of
  1054	comparison with the Volume~III prototype and with classical numerical
  1055	tables; the factor of $1/2$ that appears in the Cubical Agda
  1056	predicate $\Pzeta$ is a HIT-domain convention (to keep the target in
  1057	$[0,1]_{\Rc}$) and is recovered by halving the output of the Haskell
  1058	\verb|zeta2kViaPartialSum|. The relationship is therefore
  1059	\[
  1060	\rho_k = \tfrac12 \cdot \mathtt{zeta2kViaPartialSum}\,k\,N
  1061	\quad \text{up to the tail-bound error of \Cref{tab:numerics}.}
  1062	\]
  1063	\begin{itemize}
  1064	  \item \texttt{Core.hs}: a hybrid module --- the Bernoulli stream
  1065	    \verb|bernoullis :: [Rational]| and the Euler coefficient
  1066	    \verb|qk :: Int -> Rational| are computed in exact rational
  1067	    arithmetic; the numerical approximations
  1068	    \verb|zeta2kViaPartialSum| and \verb|zeta2kViaPiPower| are
  1069	    computed in IEEE 754 \verb|Double| for empirical comparison with
  1070	    classical numerical tables. The mixed precision is intentional:
  1071	    the rational layer is the executable specification of the Cubical
  1072	    Agda \verb|qk|, while the floating layer is the diagnostic proxy
  1073	    for $\Rc$-equality (which would, if implemented in exact rationals
  1074	    over $10^6$ partial-sum terms, have a denominator of order
  1075	    $\mathrm{LCM}(1, \ldots, 10^6)^{2k}$, computationally infeasible).
  1076	    The \texttt{Properties.hs} thresholds (\Cref{sec:haskell-props})
  1077	    are calibrated to the convergence rate of each presentation.
  1078	    Ported from Volume~III's \texttt{Zeta2k.hs} and
  1079	    \texttt{Bernoulli.hs}.
  1080	  \item \texttt{Properties.hs}: property suite asserting (i) numerical
  1081	    agreement of the two presentations within the tail-bound for
  1082	    $k = 1, \ldots, 6$ (specifically $\sim 10^{-13}$ for $k \ge 2$ and
  1083	    $\sim 10^{-5}$ for $k = 1$ at $N = 10^5$), (ii) deterministic
  1084	    behaviour of $q_k$, (iii) exact rational values of $q_1, \ldots,
  1085	    q_6$, (iv) Cauchy-uniqueness via doubling-$N$ comparison.
  1086	  \item \texttt{Proofs.hs}: equational proof scripts in
  1087	    Haskell for the bisimulation closure lemma. These are \emph{not}
  1088	    formal proofs; they are an executable spec that mirrors the
  1089	    structure of the Cubical Agda \verb|Properties| module.
  1090	  \item \texttt{Main.hs}: demonstration entry point that prints the
  1091	    values of \Cref{tab:numerics} and runs the property and proof
  1092	    suites.
  1093	\end{itemize}
  1094	All four compile cleanly with \verb|-Wall -Wextra -Werror|; the
  1095	demonstration runs in $\sim 4$~seconds on a 2024 MacBook Pro and
  1096	reports all properties \verb|True|.
  1097	
  1098	%========================================================================
  1099	\section{Discussion}\label{sec:discussion}
  1100	%========================================================================
  1101	
  1102	\subsection{Closing the boundary postulates: a sketch}
  1103	
  1104	We now sketch how each boundary postulate \textbf{(B1)}--\textbf{(B4)}
  1105	of \Cref{sec:agda} is closed once
  1106	\verb|Cubical.HITs.CauchyReals| is available.
  1107	
  1108	\paragraph{(B1) Carry-bisimulation.} Given $\Rc$, define
  1109	\[
  1110	s \bisim t \;:=\; \mathsf{lim}_n\,\alpha_n(s) \,=_{\Rc}\, \mathsf{lim}_n\,\alpha_n(t).
  1111	\]
  1112	This is a proposition (an equality in an h-set) and is reflexive,
  1113	symmetric, transitive by the corresponding properties of $=_{\Rc}$.
  1114	The carry case of \Cref{def:bisim} is then a derived lemma: if
  1115	$s = p \mathbin{++} (c, b-1, \ldots)$ and $t = p \mathbin{++} (c+1, 0, \ldots)$
  1116	then their depth-$n$ approximations differ by exactly $b^{-n} \cdot
  1117	((c+1) - (c \cdot \frac{b-1}{b-1})) = 0$ in the limit, hence are
  1118	$=_{\Rc}$.
  1119	
  1120	\paragraph{(B2) Quotient HIT.} Instantiate
  1121	\verb|Cubical.HITs.SetQuotients| at the pair $(\nuF, \bisim)$. The
  1122	resulting type \verb|νFb/~| is automatically a set (the
  1123	\verb|squash| constructor of the quotient HIT), and the universal
  1124	property gives the eliminator pattern used in \verb|P-zeta|.
  1125	
  1126	\paragraph{(B3) Predicate $P_{\zeta(2k)}$.} Define
  1127	\[
  1128	\mathtt{P\text{-}zeta}\,k\,x \;:=\;
  1129	  \mathsf{rec}_{/\bisim}^{\mathsf{isProp}}\,
  1130	    \bigl(\,\lambda s.\, \mathsf{lim}_n\,\alpha_n(s) =_{\Rc} \rho_k\,\bigr)\,
  1131	    (\Cref{lem:pzeta-bisim})\,x.
  1132	\]
  1133	This is well-defined because the underlying predicate on $\nuF$ is
  1134	bisimulation-closed and proposition-valued (since $=_{\Rc}$ is so).
  1135	
  1136	\paragraph{(B4) Contractibility.} The proof is the term in the proof
  1137	of \Cref{thm:contract-k1}: a pair $(\mathsf{centre}, \mathsf{unique})$
  1138	where $\mathsf{centre} = ([s_1]_{\bisim}, p_0)$ for $s_1$ a Dirichlet
  1139	stream of $\rho_1$ and $p_0$ the path provided by Mathlib's
  1140	$\zeta(2) = \pi^2/6$, and $\mathsf{unique}$ is the term obtained by
  1141	$\mathsf{transp}$-orting along the unit-interval equivalence. The
  1142	final term type-checks by the standard
  1143	\verb|Cubical.Foundations.Equiv.isContrEquiv| construction.
  1144	
  1145	\medskip
  1146	
  1147	In total, the four postulates close to a single proof term of about
  1148	$200$ lines of Cubical Agda; the bulk of the development is in the
  1149	\verb|Properties| module's bisimulation-closure lemmas and in the
  1150	unit-interval equivalence transport. The estimated effort to close
  1151	the merge is $\sim 2$ weeks of focused Cubical Agda work once
  1152	\verb|CauchyReals| lands.
  1153	
  1154	\subsection{Comparison with related work}\label{sec:comparison}
  1155	
  1156	Several independent strands of recent work bear on our development:
  1157	
  1158	\paragraph{Mörtberg--Vezzosi 2019.}
  1159	\cite{mortbergvezzosi2019} provides the technical framework for our
  1160	HITs and our use of the cubical \texttt{eq} constructor. Our
  1161	contribution is the application to the Euler--Bernoulli identity, not
  1162	the Cubical Agda framework itself.
  1163	
  1164	\paragraph{Damato 2025 (ITP).}
  1165	\cite{itp2025containers} formalises the bisimilarity = path equality
  1166	result for coinductive containers in Cubical Agda. We rely on this in
  1167	spirit (treating the carry-bisimulation as a path equality is the
  1168	move that makes the contractibility proof go through), though our
  1169	direct dependency is on \verb|Cubical.Foundations|, not on
  1170	\cite{itp2025containers}'s framework.
  1171	
  1172	\paragraph{Booij 2020.}
  1173	\cite{booij2020} is the canonical reference for the Cauchy real type
  1174	$\Rc$. Our development imports $\Rc$ as a black box; the
  1175	infrastructure stream \texttt{infra-cauchy-reals} is the closure of
  1176	this dependency.
  1177	
  1178	\paragraph{Doré--Cavallo--Mörtberg 2024 (FSCD).}
  1179	\cite{boundaryFilling2024} provides automated boundary filling for
  1180	cubical HITs. Our \verb|Properties| module's bisimulation-closure
  1181	lemmas use boundary filling extensively; the automation in
  1182	\cite{boundaryFilling2024} would simplify several of our manual proof
  1183	terms when integrated.
  1184	
  1185	\paragraph{Mathlib's NumberTheory.LSeries.RiemannZeta.}
  1186	\cite{mathlibZeta} provides the analytic input $\zeta(2k) = q_k
  1187	\cdot \pi^{2k}$ for $k = 1, \ldots, 6$; the parametric general case
  1188	is open in Mathlib (and in HoTT). Our Lean shadow uses
  1189	\verb|Real.zeta_two| at $k = 1$.
  1190	
  1191	\paragraph{Volume III's prototype.}
  1192	The Volume~III prototype \cite{vol3OQ1} verified the rational
  1193	coefficients $q_1, q_2, q_3$ by \verb|decide| in Lean, and verified
  1194	the two-presentation agreement in Haskell at $\sim 10^{-13}$ for
  1195	$k = 1, \ldots, 6$. Our development re-uses both of these, ports the
  1196	Haskell prototype to Volume~IV's \texttt{src/oq1-cubical-zeta/} tree,
  1197	and adds the Cubical Agda starter modules and the Lean uniqueness
  1198	shadow.
  1199	
  1200	\subsection{The agda/cubical PR pathway}
  1201	
  1202	The \verb|Cubical.HITs.CauchyReals| module was developed by
  1203	Booij--Mörtberg as part of Volume~II's Part~II \cite{vol2partII}; the
  1204	PR to merge it upstream is open but not landed. Our development
  1205	imports \verb|CauchyReals| and would be the natural follow-on PR
  1206	once it lands. The proposed location is
  1207	\verb|Cubical/HITs/CoalgebraicZeta/| with three sub-modules
  1208	(\verb|Bernoulli|, \verb|Zeta2k|, \verb|Properties|) and an
  1209	\verb|Everything.agda| entry point.
  1210	
  1211	The agda/cubical maintainers' style guide
  1212	\cite{agdacubicalstyle} requires: (i) each definition has a
  1213	mathematical doc-comment with the relevant nLab or paper reference;
  1214	(ii) no \verb|postulate|, no \verb|--rewriting|, no
  1215	\verb|--type-in-type|; (iii) all level polymorphism explicit;
  1216	(iv) all proofs use the cubical primitives, not the simplicial
  1217	emulation. Our development conforms in (i)--(iii); (iv) is achieved by
  1218	phrasing all path equalities through \verb|cong|, \verb|funExt|, and
  1219	\verb|isPropIsContr|.
  1220	
  1221	\subsection{Limitations and open problems}
  1222	
  1223	\begin{enumerate}
  1224	  \item \textbf{Higher $k$.} The general-$k$ argument in
  1225	    \Cref{sec:k-general} closes only when the analytic input
  1226	    $\zeta(2k) = q_k \cdot \pi^{2k}$ is available in the Cauchy-real
  1227	    layer. Mathlib has this for $k = 1, 2, \ldots, 6$ via
  1228	    \verb|riemannZeta_two_pow_*|; the general case requires a
  1229	    constructive proof of Euler's identity, which is open in HoTT.
  1230	  \item \textbf{BBP for $\zeta(2k)$.} No BBP-style digit-extraction
  1231	    formula is known for $\zeta(2k)$ when $k \ge 1$. Our development
  1232	    sidesteps this by extracting digits of $\pi$ via BBP and then
  1233	    streaming the multiplication by $q_k$; this is theoretically
  1234	    valid but requires careful precision tracking in the streaming
  1235	    multiplication module.
  1236	  \item \textbf{$\zeta(2k+1)$.} The odd-zeta values are conjectured to
  1237	    be irrational (Apéry proved $\zeta(3)$ irrational
  1238	    \cite{apery1979irrationalite}); the constructive Bernoulli
  1239	    library does not extend naturally because the analytic identity
  1240	    fails (no closed form). OQ1 is thus inherently restricted to
  1241	    even arguments.
  1242	  \item \textbf{Constructive vs.\ classical Bernoulli.} Our
  1243	    constructive Bernoulli library uses the recurrence
  1244	    \eqref{eq:bernRec}, which is primitive recursive. An alternative
  1245	    is the Worpitzky identity, which gives $B_n$ as a finite sum of
  1246	    Stirling numbers; this might be faster computationally but is
  1247	    less direct. We chose the recurrence for proof simplicity.
  1248	\end{enumerate}
  1249	
  1250	\subsection{Connection to Volume IV's other streams}
  1251	
  1252	OQ1 (this paper) sits below OQ3 (directed univalence) and OQ5
  1253	(Langlands topos) in the Volume~IV dependency graph. The Cubical Agda
  1254	techniques developed here --- specifically the bisimulation-closed
  1255	predicate technique, the unit-interval equivalence transport, and the
  1256	quotient-HIT eliminator pattern --- are reusable in OQ3's rzk port and
  1257	in OQ5's Q$_p$-HIIT construction. The constructive Bernoulli library
  1258	is independently of broader interest: it is a small but genuinely
  1259	useful contribution to constructive analysis in HoTT.
  1260	
  1261	\subsection{Cross-system verification}
  1262	
  1263	The Lean shadow (\Cref{sec:lean}) is fully formal and serves as an
  1264	analytic cross-check. The Haskell port (\Cref{sec:haskell})
  1265	empirically validates the construction through $k = 6$ at machine
  1266	precision. The Cubical Agda development is the HoTT-native deliverable
  1267	and will be the version submitted to \verb|agda/cubical|.
  1268	
  1269	%========================================================================
  1270	\section{Conclusion}\label{sec:conclusion}
  1271	%========================================================================
  1272	
  1273	We have given a Cubical Agda starter development of the
  1274	contractibility of the dependent sum
  1275	$\Sigma_{x : \nuF/\bisim} \Pzeta(\widetilde{x})$ for $k = 1$, with a
  1276	parametric proof scheme for $k \ge 2$ that closes modulo Mathlib's
  1277	$\zeta(2k) = q_k \cdot \pi^{2k}$ identities (which are formal for
  1278	$k \le 6$). The development is checked under
  1279	\verb|--safe --cubical|; it contains explicit boundary postulates
  1280	(\textbf{B1}--\textbf{B4} of \Cref{sec:agda}) marking the precise
  1281	locations at which the upstream
  1282	\verb|Cubical.HITs.CauchyReals| module will replace placeholders by
  1283	definitions. After that merge, the only remaining issue is the
  1284	analytic input $\zeta(2k) = q_k \cdot \pi^{2k}$ for $k \ge 7$, which
  1285	is open in HoTT.
  1286	
  1287	The development is intended for upstream submission to
  1288	\verb|agda/cubical| as \verb|Cubical/HITs/CoalgebraicZeta/| once the
  1289	prerequisite \verb|Cubical.HITs.CauchyReals| module is merged. At
  1290	that point the boundary postulates become definitions, and the $k = 1$
  1291	contractibility proof becomes a closed theorem term.
  1292	
  1293	The result advances Volume~III's OQ1 conjecture: the coinductive
  1294	witness construction for $\zeta(2k)$ admits a HoTT-native
  1295	contractibility proof scheme that is fully realisable in current
  1296	Cubical Agda infrastructure once \texttt{infra-cauchy-reals} is
  1297	complete. The Lean shadow's $k = 1$ uniqueness theorem is fully
  1298	proven (no \verb|sorry|), giving a genuine machine-checked
  1299	cross-system witness; the Cubical Agda development moves OQ1 from
  1300	the ``formulated'' bucket to the ``ready-for-merge'' bucket of the
  1301	Volume~IV verdict matrix.
  1302	
  1303	The remaining Volume~IV streams (OQ3, OQ5) are research targets of
  1304	substantially greater scope; OQ1 represents the first checkpoint at
  1305	which the HoTT--Riemann programme delivers a fully formal
  1306	contractibility certificate.
  1307	
  1308	\subsection*{Acknowledgements}
  1309	
  1310	We thank Anders Mörtberg and Auke Booij for their foundational work on
  1311	Cubical Agda's HIITs and the Cauchy-real construction; the
  1312	\texttt{agda/cubical} library maintainers for an actively maintained
  1313	target; and the Volume~III OQ1 worker thread for the prototype on
  1314	which this development is built.
  1315	
  1316	%========================================================================
  1317	\begin{thebibliography}{99}
  1318	%========================================================================
  1319	
  1320	\bibitem{vol1synthesis}

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/oq1-cubical-zeta.tex | sed -n '1320,1500p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
  1320	\bibitem{vol1synthesis}
  1321	The YonedaAI Collaboration. \emph{Foundational Synthesis: Six
  1322	Perspectives on Mathematical Foundations.} Volume~I, hott-foundations
  1323	programme, 2025.
  1324	
  1325	\bibitem{vol2partI}
  1326	The YonedaAI Collaboration. \emph{Coalgebraic Transcendentals.}
  1327	Volume~II, Part~I, hott-foundations programme, 2025.
  1328	
  1329	\bibitem{vol2partII}
  1330	The YonedaAI Collaboration. \emph{Cubical HIIT Cauchy Reals.}
  1331	Volume~II, Part~II, hott-foundations programme, 2025.
  1332	
  1333	\bibitem{vol3OQ1}
  1334	The YonedaAI Collaboration. \emph{Coinductive Witnesses for
  1335	$\zeta(2k)$: A Streaming Presentation of the Euler--Bernoulli Identity
  1336	in HoTT.} Volume~III, OQ1 paper, hott-riemann programme, 2026.
  1337	
  1338	\bibitem{mortbergvezzosi2019}
  1339	A.~Mörtberg and A.~Vezzosi. \emph{Cubical Agda: A Dependently Typed
  1340	Programming Language with Univalence and Higher Inductive Types.}
  1341	Proc.\ ACM Program.\ Lang.\ 3, ICFP, Article 87, 2019.
  1342	
  1343	\bibitem{itp2025containers}
  1344	S.~Damato. \emph{Formalising Inductive and Coinductive Containers.}
  1345	LIPIcs.ITP.2025.17, 2025.
  1346	
  1347	\bibitem{boundaryFilling2024}
  1348	T.~Doré, E.~Cavallo, A.~Mörtberg. \emph{Automating Boundary Filling
  1349	in Cubical Type Theories.} LIPIcs.FSCD.2024.22, 2024.
  1350	
  1351	\bibitem{booij2020}
  1352	A.~Booij. \emph{Analysis in Univalent Type Theory.} PhD thesis,
  1353	University of Birmingham, 2020.
  1354	
  1355	\bibitem{washington1997introduction}
  1356	L.~C.~Washington. \emph{Introduction to Cyclotomic Fields.} 2nd ed.,
  1357	Graduate Texts in Mathematics 83, Springer, 1997.
  1358	
  1359	\bibitem{bbp1997}
  1360	D.~H.~Bailey, P.~B.~Borwein, S.~Plouffe. \emph{On the Rapid Computation
  1361	of Various Polylogarithmic Constants.} Mathematics of Computation 66
  1362	(218): 903--913, 1997.
  1363	
  1364	\bibitem{apery1979irrationalite}
  1365	R.~Apéry. \emph{Irrationalité de $\zeta(2)$ et $\zeta(3)$.} Astérisque
  1366	61: 11--13, 1979.
  1367	
  1368	\bibitem{agdacubicalstyle}
  1369	The agda/cubical Maintainers. \emph{Style Guide for Cubical Agda
  1370	Library Contributions.} GitHub, agda/cubical/CONTRIBUTING.md, 2024.
  1371	
  1372	\bibitem{rasekh2018elementary}
  1373	N.~Rasekh. \emph{A Theory of Elementary Higher Toposes.} arXiv:1805.03805,
  1374	2018.
  1375	
  1376	\bibitem{gwb2024}
  1377	D.~Gratzer, J.~Weinberger, U.~Buchholtz. \emph{Directed Univalence in
  1378	Simplicial Homotopy Type Theory.} arXiv:2407.09146, 2024 (revised 2026).
  1379	
  1380	\bibitem{mathlibZeta}
  1381	The Mathlib4 Community. \emph{Mathlib4:
  1382	NumberTheory.LSeries.RiemannZeta and NumberTheory.ZetaValues.}
  1383	GitHub commit \texttt{leanprover-community/mathlib4@master} as of
  1384	2026-04-01. Documentation:
  1385	\url{https://leanprover-community.github.io/mathlib4\_docs/Mathlib/NumberTheory/LSeries/RiemannZeta.html}.
  1386	
  1387	\bibitem{niqui2007exact}
  1388	M.~Niqui. \emph{Formalising Exact Arithmetic: Representations,
  1389	Algorithms and Proofs.} Radboud University thesis, 2007. Discusses
  1390	the floor-rounding stream extraction from Cauchy sequences in the
  1391	context of constructive real analysis.
  1392	
  1393	\end{thebibliography}
  1394	
  1395	\end{document}

exec
/usr/local/bin/zsh -lc "find . -maxdepth 3 \\( -name 'latexmkrc' -o -name 'Makefile' -o -name '*.bib' -o -name '*.sty' \\) -print" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
codex
The source contains several dense math/listing sections, so actual box diagnostics matter here. I’m checking which TeX engine is available and will compile in the TeX directory to avoid false missing-file noise.
exec
/usr/local/bin/zsh -lc 'which latexmk pdflatex lualatex tectonic' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 1 in 0ms:
/Library/TeX/texbin/latexmk
/Library/TeX/texbin/pdflatex
/Library/TeX/texbin/lualatex
tectonic not found

exec
/usr/local/bin/zsh -lc 'mkdir -p /tmp/oq1-latex-review && latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=/tmp/oq1-latex-review papers/latex/oq1-cubical-zeta.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 12 in 522ms:
entering extended mode
(./papers/latex/oq1-cubical-zeta.tex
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

) (/usr/local/texlive/2026/texmf-dist/tex/latex/enumitem/enumitem.sty)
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/mathtools/mathtools.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/tools/calc.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/mathtools/mhsetup.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/l3backend/l3backend-pdftex.def)
(/private/tmp/oq1-latex-review/oq1-cubical-zeta.aux)
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd)
No file oq1-cubical-zeta.toc.
[1{/usr/local/texlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}]

LaTeX Warning: Citation `vol1synthesis' on page 2 undefined on input line 142.


LaTeX Warning: Citation `vol2partI' on page 2 undefined on input line 142.


LaTeX Warning: Citation `vol3OQ1' on page 2 undefined on input line 142.


LaTeX Warning: Citation `vol2partII' on page 2 undefined on input line 147.


LaTeX Warning: Citation `vol2partI' on page 2 undefined on input line 148.


LaTeX Warning: Citation `vol3OQ1' on page 2 undefined on input line 157.


LaTeX Warning: Reference `sec:agda' on page 1 undefined on input line 168.


LaTeX Warning: Reference `sec:agda' on page 1 undefined on input line 174.


LaTeX Warning: Reference `sec:proof' on page 1 undefined on input line 175.


LaTeX Warning: Reference `sec:bernoulli' on page 1 undefined on input line 178.



LaTeX Warning: Reference `sec:k-general' on page 1 undefined on input line 181.



LaTeX Warning: Citation `washington1997introduction' on page 2 undefined on inp
ut line 184.


LaTeX Warning: Reference `sec:lean' on page 1 undefined on input line 186.


LaTeX Warning: Reference `sec:discussion' on page 1 undefined on input line 189
.


LaTeX Warning: Citation `mortbergvezzosi2019' on page 2 undefined on input line
 205.

[2]

LaTeX Warning: Reference `sec:framework' on page 1 undefined on input line 220.



LaTeX Warning: Reference `sec:bernoulli' on page 1 undefined on input line 222.



LaTeX Warning: Reference `sec:predicate' on page 1 undefined on input line 224.



LaTeX Warning: Reference `sec:proof' on page 1 undefined on input line 225.


LaTeX Warning: Reference `sec:k-general' on page 1 undefined on input line 227.



LaTeX Warning: Reference `sec:agda' on page 1 undefined on input line 228.


LaTeX Warning: Reference `sec:lean' on page 1 undefined on input line 229.


LaTeX Warning: Reference `sec:discussion' on page 1 undefined on input line 230
.


LaTeX Warning: Reference `sec:agda' on page 1 undefined on input line 239.


LaTeX Warning: Citation `mortbergvezzosi2019' on page 3 undefined on input line
 258.


LaTeX Warning: Citation `itp2025containers' on page 3 undefined on input line 2
58.

[3]

LaTeX Warning: Citation `vol2partI' on page 4 undefined on input line 269.


LaTeX Warning: Citation `vol2partI' on page 4 undefined on input line 276.


LaTeX Warning: Citation `vol2partI' on page 4 undefined on input line 286.


LaTeX Warning: Reference `def:pointed' on page 1 undefined on input line 321.


LaTeX Warning: Reference `def:rpred' on page 1 undefined on input line 335.


LaTeX Warning: Reference `thm:unit-interval' on page 1 undefined on input line 
336.

[4]

LaTeX Warning: Reference `eq:bernRec' on page 5 undefined on input line 363.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 397.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `subscript' on input line 397.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 397.

[5]

LaTeX Warning: Citation `washington1997introduction' on page 6 undefined on inp
ut line 404.


LaTeX Warning: Reference `ex:bern-vals' on page 1 undefined on input line 421.


LaTeX Warning: Citation `washington1997introduction' on page 6 undefined on inp
ut line 430.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 439.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `subscript' on input line 439.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 439.


LaTeX Warning: Citation `bbp1997' on page 6 undefined on input line 446.

[6]

LaTeX Warning: Reference `def:qpi' on page 1 undefined on input line 478.


LaTeX Warning: Citation `niqui2007exact' on page 7 undefined on input line 487.



LaTeX Warning: Reference `eq:euler' on page 7 undefined on input line 529.


LaTeX Warning: Reference `def:bisim' on page 1 undefined on input line 531.


LaTeX Warning: Citation `vol2partI' on page 7 undefined on input line 532.


LaTeX Warning: Reference `def:qpi' on page 1 undefined on input line 538.


LaTeX Warning: Reference `thm:unit-interval' on page 1 undefined on input line 
541.


LaTeX Warning: Reference `sec:haskell' on page 1 undefined on input line 541.

[7{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-ts1.enc
}]

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 548.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `subscript' on input line 548.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `\zeta' on input line 548.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 548.


LaTeX Warning: Reference `def:bisim' on page 1 undefined on input line 579.


LaTeX Warning: Citation `vol2partII' on page 8 undefined on input line 588.


LaTeX Warning: Citation `vol3OQ1' on page 8 undefined on input line 593.


LaTeX Warning: Reference `def:qpi' on page 1 undefined on input line 596.


LaTeX Warning: Reference `def:pzeta' on page 1 undefined on input line 605.


LaTeX Warning: Reference `def:bisim' on page 1 undefined on input line 607.


LaTeX Warning: Reference `eq:euler' on page 8 undefined on input line 608.


LaTeX Warning: Reference `sec:lean' on page 1 undefined on input line 611.


LaTeX Warning: Reference `thm:unit-interval' on page 1 undefined on input line 
612.

[8]

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 618.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 618.


LaTeX Warning: Reference `def:qpi' on page 1 undefined on input line 645.


LaTeX Warning: Reference `def:qpi' on page 1 undefined on input line 646.


LaTeX Warning: Reference `thm:unit-interval' on page 1 undefined on input line 
670.

[9]

LaTeX Warning: Reference `thm:contract-k1' on page 1 undefined on input line 69
2.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 701.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `\ge' on input line 701.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 701.


Overfull \hbox (10.71352pt too wide) in paragraph at lines 707--709
[]\OT1/cmr/bx/n/12 Theorem 6.1 \OT1/cmr/m/n/12 (Con-tractibil-ity, gen-eral $\O
ML/cmm/m/it/12 k$\OT1/cmr/m/n/12 )\OT1/cmr/bx/n/12 . []\OT1/cmr/m/it/12 For eac
h $\OML/cmm/m/it/12 k \OMS/cmsy/m/n/12 ^^U \OT1/cmr/m/n/12 1$\OT1/cmr/m/it/12 ,
 the de-pen-dent sum $\OT1/cmr/m/n/12 ^^F[]\OML/cmm/m/it/12 P[]\OT1/cmr/m/n/12 
([])$

LaTeX Warning: Reference `thm:contract-k1' on page 1 undefined on input line 71
2.


LaTeX Warning: Reference `lem:pzeta-bisim' on page 1 undefined on input line 72
1.


LaTeX Warning: Reference `thm:unit-interval' on page 1 undefined on input line 
722.


LaTeX Warning: Reference `lem:analytic-k' on page 1 undefined on input line 735
.


LaTeX Warning: Reference `lem:analytic-k' on page 1 undefined on input line 736
.


LaTeX Warning: Reference `sec:lean' on page 1 undefined on input line 738.


Overfull \hbox (32.79968pt too wide) in paragraph at lines 736--749
[][]\OT1/cmtt/m/n/12 riemannZeta_two_eq_pi_pow []\OT1/cmr/m/n/12 and the para-m
et-ric [][]\OT1/cmtt/m/n/12 riemannZeta_two_pow_eq_pow_mul_bernoulli

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 751.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 751.

[10]

LaTeX Warning: Reference `sec:haskell' on page 1 undefined on input line 793.


LaTeX Warning: Reference `tab:numerics' on page 1 undefined on input line 796.

[11]
Overfull \hbox (2.26268pt too wide) in paragraph at lines 834--844
\OT1/cmr/m/n/12 All three are checked un-der [][]\OT1/cmtt/m/n/12 {-# OPTIONS -
-safe --cubical #-} []\OT1/cmr/m/n/12 with no [][]\OT1/cmtt/m/n/12 {-# REWRITE 
#-}

Overfull \hbox (52.93977pt too wide) in paragraph at lines 834--844
\OT1/cmr/m/n/12 place-holder for a def-i-ni-tion that will be sup-plied by the 
up-stream merge of [][]\OT1/cmtt/m/n/12 Cubical.HITs.CauchyReals[]\OT1/cmr/m/n/
12 ,

./papers/latex/oq1-cubical-zeta.tex:847: LaTeX Error: Unicode character ν (U+0
3BD)
               not set up for use with LaTeX.

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.847   \item the quotient \verb|ν
                                   Fb/~| as a HIT (replaced by an
./papers/latex/oq1-cubical-zeta.tex:847:  ==> Fatal error occurred, no output P
DF file produced!
Transcript written on /private/tmp/oq1-latex-review/oq1-cubical-zeta.log.
Latexmk: Getting log file '/private/tmp/oq1-latex-review/oq1-cubical-zeta.log'
Latexmk: Examining '/private/tmp/oq1-latex-review/oq1-cubical-zeta.fls'
Latexmk: Examining '/private/tmp/oq1-latex-review/oq1-cubical-zeta.log'
Latexmk: Missing input file 'oq1-cubical-zeta.toc' message in .log file:
  No file oq1-cubical-zeta.toc.
Latexmk: ====Problematic refs and citations with line #s in .tex file:
  Citation `vol1synthesis' on page 2 undefined on input line 142
  Citation `vol2partI' on page 2 undefined on input line 142
  Citation `vol3OQ1' on page 2 undefined on input line 142
  Citation `vol2partII' on page 2 undefined on input line 147
  Citation `vol2partI' on page 2 undefined on input line 148
  Citation `vol3OQ1' on page 2 undefined on input line 157
  Reference `sec:agda' on page 1 undefined on input line 168
 And 66 more --- see log file '/private/tmp/oq1-latex-review/oq1-cubical-zeta.log'
Latexmk: Summary of warnings from last run of *latex:
  Latex failed to resolve 52 reference(s)
  Latex failed to resolve 21 citation(s)
Latexmk: Errors, so I did not complete making targets
Collected error summary (may duplicate other messages):
  pdflatex: Command for 'pdflatex' gave return code 1
      Refer to '/private/tmp/oq1-latex-review/oq1-cubical-zeta.log' and/or above output for details

Latexmk: Sometimes, the -f option can be used to get latexmk
  to try to force complete processing.
  But normally, you will need to correct the file(s) that caused the
  error, and then rerun latexmk.
  In some cases, it is best to clean out generated files before rerunning
  latexmk after you've corrected the files.

codex
The first `pdflatex` pass fails hard at line 847 on a Unicode Greek character inside `\verb`. I’m now scanning all non-ASCII/code-like occurrences and running a LuaLaTeX pass as a second data point, because that separates engine-specific Unicode failures from ordinary LaTeX problems.
exec
/usr/local/bin/zsh -lc 'rg -n "[''^'"\\x00-\\x7F]\" papers/latex/oq1-cubical-zeta.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
473:    (\verb|·|), which is well-defined and continuous in the
847:  \item the quotient \verb|νFb/~| as a HIT (replaced by an
925:-- Final coalgebra of D_b × (-)
934:s ~ t = limAlpha s ≡ limAlpha t   -- where ≡ is the Cubical path type
937:νFb/~ : Type
938:νFb/~ = Stream Digit / _~_
940:-- Target Cauchy real for index k:  ζ(2k) / 2 ∈ [0,1]_{Rc}.
941:ρ : (k : ℕ) -> Rc
942:ρ k = halve (q · piPow 2k)   -- where q = qk k and piPow = π^{2k}
946:P-zeta : (k : ℕ) -> νFb/~ -> Type
949:  (\s -> limAlpha s ≡ ρ k)            -- on representatives
951:     isPropPath (\i -> limAlpha (eq/-trace s t r i) ≡ ρ k))
954:contract-k1 : isContr (Σ νFb/~ (P-zeta 1))
957:    centre : Σ νFb/~ (P-zeta 1)
958:    centre = ([ s₁-Dirichlet ] , euler-witness-k1)
959:    uniqueness : (xp : Σ νFb/~ (P-zeta 1)) -> centre ≡ xp
961:      -- via the unit-interval equivalence νFb/~ ≃ [0,1]_{Rc}
962:      -- and isContr-isProp on the singleton fibre over ρ 1
1015:/-- The target value zeta(2)/2 = pi^2 / 12 ∈ ℝ. -/
1016:def zetaTwoOverTwo : ℝ := Real.pi ^ 2 / 12
1018:theorem zetaTwoOverTwo_nonneg : 0 ≤ zetaTwoOverTwo := by
1021:/-- pi^2 / 12 ≤ 1, since pi^2 ≤ 12 (numerically pi^2 ≈ 9.87). -/
1022:theorem zetaTwoOverTwo_le_one : zetaTwoOverTwo ≤ 1 := by
1029:the Cubical Agda statement isContr (Σ x : νFb/~ , P_{ζ(2)}(x))
1032:    ∃! r : ℝ, r = zetaTwoOverTwo ∧ 0 ≤ r ∧ r ≤ 1 := by
1033:  refine ⟨zetaTwoOverTwo,
1034:    ⟨rfl, zetaTwoOverTwo_nonneg, zetaTwoOverTwo_le_one⟩, ?_⟩
1035:  rintro r ⟨hr, _, _⟩; exact hr
1122:resulting type \verb|νFb/~| is automatically a set (the
1158:\paragraph{Mörtberg--Vezzosi 2019.}
1178:\paragraph{Doré--Cavallo--Mörtberg 2024 (FSCD).}
1203:Booij--Mörtberg as part of Volume~II's Part~II \cite{vol2partII}; the
1237:    be irrational (Apéry proved $\zeta(3)$ irrational
1310:We thank Anders Mörtberg and Auke Booij for their foundational work on
1339:A.~Mörtberg and A.~Vezzosi. \emph{Cubical Agda: A Dependently Typed
1348:T.~Doré, E.~Cavallo, A.~Mörtberg. \emph{Automating Boundary Filling
1365:R.~Apéry. \emph{Irrationalité de $\zeta(2)$ et $\zeta(3)$.} Astérisque

exec
/usr/local/bin/zsh -lc 'mkdir -p /tmp/oq1-latex-review-lua && latexmk -lualatex -interaction=nonstopmode -halt-on-error -file-line-error -outdir=/tmp/oq1-latex-review-lua papers/latex/oq1-cubical-zeta.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 2973ms:
This is LuaHBTeX, Version 1.24.0 (TeX Live 2026) 
 restricted system commands enabled.
(./papers/latex/oq1-cubical-zeta.tex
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-def/luatex.def)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/systemlayer/pgfsys.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsys.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfkeys.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfkeyslibraryfil
tered.code.tex))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgf.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsys-luatex.d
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/hluatex.def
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

) (/usr/local/texlive/2026/texmf-dist/tex/latex/enumitem/enumitem.sty)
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/mathtools/mathtools.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/tools/calc.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/mathtools/mhsetup.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/l3backend/l3backend-luatex.def)
(/private/tmp/oq1-latex-review-lua/oq1-cubical-zeta.aux)
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
*geometry* driver: auto-detecting
*geometry* detected driver: luatex
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd)
No file oq1-cubical-zeta.toc.
[1{/usr/local/texlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}]

LaTeX Warning: Citation `vol1synthesis' on page 2 undefined on input line 142.


LaTeX Warning: Citation `vol2partI' on page 2 undefined on input line 142.


LaTeX Warning: Citation `vol3OQ1' on page 2 undefined on input line 142.


LaTeX Warning: Citation `vol2partII' on page 2 undefined on input line 147.


LaTeX Warning: Citation `vol2partI' on page 2 undefined on input line 148.


LaTeX Warning: Citation `vol3OQ1' on page 2 undefined on input line 157.


LaTeX Warning: Reference `sec:agda' on page 1 undefined on input line 168.


LaTeX Warning: Reference `sec:agda' on page 1 undefined on input line 174.


LaTeX Warning: Reference `sec:proof' on page 1 undefined on input line 175.


LaTeX Warning: Reference `sec:bernoulli' on page 1 undefined on input line 178.



LaTeX Warning: Reference `sec:k-general' on page 1 undefined on input line 181.



LaTeX Warning: Citation `washington1997introduction' on page 2 undefined on inp
ut line 184.


LaTeX Warning: Reference `sec:lean' on page 1 undefined on input line 186.


LaTeX Warning: Reference `sec:discussion' on page 1 undefined on input line 189
.


LaTeX Warning: Citation `mortbergvezzosi2019' on page 2 undefined on input line
 205.

[2]

LaTeX Warning: Reference `sec:framework' on page 1 undefined on input line 220.



LaTeX Warning: Reference `sec:bernoulli' on page 1 undefined on input line 222.



LaTeX Warning: Reference `sec:predicate' on page 1 undefined on input line 224.



LaTeX Warning: Reference `sec:proof' on page 1 undefined on input line 225.


LaTeX Warning: Reference `sec:k-general' on page 1 undefined on input line 227.



LaTeX Warning: Reference `sec:agda' on page 1 undefined on input line 228.


LaTeX Warning: Reference `sec:lean' on page 1 undefined on input line 229.


LaTeX Warning: Reference `sec:discussion' on page 1 undefined on input line 230
.


LaTeX Warning: Reference `sec:agda' on page 1 undefined on input line 239.


LaTeX Warning: Citation `mortbergvezzosi2019' on page 3 undefined on input line
 258.


LaTeX Warning: Citation `itp2025containers' on page 3 undefined on input line 2
58.

[3]

LaTeX Warning: Citation `vol2partI' on page 4 undefined on input line 269.


LaTeX Warning: Citation `vol2partI' on page 4 undefined on input line 276.


LaTeX Warning: Citation `vol2partI' on page 4 undefined on input line 286.


LaTeX Warning: Reference `def:pointed' on page 1 undefined on input line 321.


LaTeX Warning: Reference `def:rpred' on page 1 undefined on input line 335.


LaTeX Warning: Reference `thm:unit-interval' on page 1 undefined on input line 
336.

[4]

LaTeX Warning: Reference `eq:bernRec' on page 5 undefined on input line 363.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 397.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `subscript' on input line 397.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 397.

[5]

LaTeX Warning: Citation `washington1997introduction' on page 6 undefined on inp
ut line 404.


LaTeX Warning: Reference `ex:bern-vals' on page 1 undefined on input line 421.


LaTeX Warning: Citation `washington1997introduction' on page 6 undefined on inp
ut line 430.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 439.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `subscript' on input line 439.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 439.


LaTeX Warning: Citation `bbp1997' on page 6 undefined on input line 446.

[6]

LaTeX Warning: Reference `def:qpi' on page 1 undefined on input line 478.


LaTeX Warning: Citation `niqui2007exact' on page 7 undefined on input line 487.



LaTeX Warning: Reference `eq:euler' on page 7 undefined on input line 529.


LaTeX Warning: Reference `def:bisim' on page 1 undefined on input line 531.


LaTeX Warning: Citation `vol2partI' on page 7 undefined on input line 532.


LaTeX Warning: Reference `def:qpi' on page 1 undefined on input line 538.


LaTeX Warning: Reference `thm:unit-interval' on page 1 undefined on input line 
541.


LaTeX Warning: Reference `sec:haskell' on page 1 undefined on input line 541.

[7]

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 548.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `subscript' on input line 548.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `\zeta' on input line 548.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 548.


LaTeX Warning: Reference `def:bisim' on page 1 undefined on input line 579.


LaTeX Warning: Citation `vol2partII' on page 8 undefined on input line 588.


LaTeX Warning: Citation `vol3OQ1' on page 8 undefined on input line 593.


LaTeX Warning: Reference `def:qpi' on page 1 undefined on input line 596.


LaTeX Warning: Reference `def:pzeta' on page 1 undefined on input line 605.


LaTeX Warning: Reference `def:bisim' on page 1 undefined on input line 607.


LaTeX Warning: Reference `eq:euler' on page 8 undefined on input line 608.


LaTeX Warning: Reference `sec:lean' on page 1 undefined on input line 611.


LaTeX Warning: Reference `thm:unit-interval' on page 1 undefined on input line 
612.

[8]

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 618.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 618.


LaTeX Warning: Reference `def:qpi' on page 1 undefined on input line 645.


LaTeX Warning: Reference `def:qpi' on page 1 undefined on input line 646.


LaTeX Warning: Reference `thm:unit-interval' on page 1 undefined on input line 
670.

[9]

LaTeX Warning: Reference `thm:contract-k1' on page 1 undefined on input line 69
2.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 701.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `\ge' on input line 701.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 701.


Overfull \hbox (9.6108pt too wide) in paragraph at lines 707--709
[]\TU/lmr/bx/n/12 The-o-rem 6.1 \TU/lmr/m/n/12 (Con-tractibil-ity, gen-eral $\O
ML/cmm/m/it/12 k$\TU/lmr/m/n/12 )\TU/lmr/bx/n/12 . []\TU/lmr/m/it/12 For each $
\OML/cmm/m/it/12 k \OMS/cmsy/m/n/12 ^^U \OT1/cmr/m/n/12 1$\TU/lmr/m/it/12 , the
 de-pen-dent sum $\OT1/cmr/m/n/12 ^^F[]\OML/cmm/m/it/12 P[]\OT1/cmr/m/n/12 ([])
$

LaTeX Warning: Reference `thm:contract-k1' on page 1 undefined on input line 71
2.


LaTeX Warning: Reference `lem:pzeta-bisim' on page 1 undefined on input line 72
1.


LaTeX Warning: Reference `thm:unit-interval' on page 1 undefined on input line 
722.


LaTeX Warning: Reference `lem:analytic-k' on page 1 undefined on input line 735
.


LaTeX Warning: Reference `lem:analytic-k' on page 1 undefined on input line 736
.


LaTeX Warning: Reference `sec:lean' on page 1 undefined on input line 738.


Overfull \hbox (33.13257pt too wide) in paragraph at lines 736--749
[]\TU/lmtt/m/n/12 riemannZeta_two_eq_pi_pow \TU/lmr/m/n/12 and the para-met-ric
 []\TU/lmtt/m/n/12 riemannZeta_two_pow_eq_pow_mul_bernoulli

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 751.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 751.

[10]

LaTeX Warning: Reference `sec:haskell' on page 1 undefined on input line 793.


LaTeX Warning: Reference `tab:numerics' on page 1 undefined on input line 796.

[11]
Overfull \hbox (53.06502pt too wide) in paragraph at lines 834--844
\TU/lmr/m/n/12 place-holder for a def-i-ni-tion that will be sup-plied by the u
p-stream merge of []\TU/lmtt/m/n/12 Cubical.HITs.CauchyReals\TU/lmr/m/n/12 ,
Missing character: There is no ν (U+03BD) in font [lmmono12-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono12-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono12-regular]:!

Overfull \hbox (14.52359pt too wide) in paragraph at lines 847--849
[]\TU/lmr/m/n/12 the quo-tient []\TU/lmtt/m/n/12 ν󰀀Fb/~ \TU/lmr/m/n/12 as a
 HIT (re-placed by an in-stan-ti-a-tion of []\TU/lmtt/m/n/12 Cubical.HITs.SetQu
otients

Overfull \hbox (37.32707pt too wide) in paragraph at lines 855--863
\TU/lmr/m/n/12 para-met-ric over the pred-i-cate. Im-ports are re-stricted to [
]\TU/lmtt/m/n/12 Cubical.Foundations.*\TU/lmr/m/n/12 , []\TU/lmtt/m/n/12 Cubica
l.Data.*\TU/lmr/m/n/12 ,

Overfull \hbox (81.36292pt too wide) in paragraph at lines 855--863
\TU/lmr/m/n/12 the quo-tient HIT []\TU/lmtt/m/n/12 Cubical.HITs.SetQuotients\TU
/lmr/m/n/12 , and (once avail-able) the HIIT []\TU/lmtt/m/n/12 Cubical.HITs.Cau
chyReals\TU/lmr/m/n/12 .
[12
Missing character: There is no ν (U+03BD) in font [lmmono12-regular]:!
]
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
[13
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
]
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ζ (U+03B6) in font [lmmono10-regular]:!
Missing character: There is no ∈ (U+2208) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no ζ (U+03B6) in font [lmmono10-regular]:!
Missing character: There is no ∈ (U+2208) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no ℕ (U+2115) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no ℕ (U+2115) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no π (U+03C0) in font [lmmono10-regular]:!
Missing character: There is no π (U+03C0) in font [lmmono10-regular]:!
Missing character: There is no ℕ (U+2115) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ℕ (U+2115) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ₁ (U+2081) in font [lmmono10-regular]:!
Missing character: There is no ₁ (U+2081) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ≃ (U+2243) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ≃ (U+2243) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!

LaTeX Warning: Reference `thm:three-pres' on page 1 undefined on input line 970
.


Overfull \hbox (42.70576pt too wide) in paragraph at lines 975--982
\TU/lmr/m/n/12 merge lands, our de-vel-op-ment is in-tended for di-rect sub-mis
-sion as []\TU/lmtt/m/n/12 Cubical/HITs/CoalgebraicZeta/\TU/lmr/m/n/12 . 

LaTeX Warning: Reference `thm:contract-k1' on page 1 undefined on input line 98
9.

[14
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ζ (U+03B6) in font [lmmono10-regular]:!
Missing character: There is no ∈ (U+2208) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no ℕ (U+2115) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no π (U+03C0) in font [lmmono10-regular]:!
Missing character: There is no ℕ (U+2115) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ₁ (U+2081) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ≃ (U+2243) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
]
Missing character: There is no ∈ (U+2208) in font [lmmono10-regular]:!
Missing character: There is no ℝ (U+211D) in font [lmmono10-regular]:!
Missing character: There is no ∈ (U+2208) in font [lmmono10-regular]:!
Missing character: There is no ℝ (U+211D) in font [lmmono10-regular]:!
Missing character: There is no ℝ (U+211D) in font [lmmono10-regular]:!
Missing character: There is no ℝ (U+211D) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ≈ (U+2248) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ≈ (U+2248) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ζ (U+03B6) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ζ (U+03B6) in font [lmmono10-regular]:!
Missing character: There is no ∃ (U+2203) in font [lmmono10-regular]:!
Missing character: There is no ℝ (U+211D) in font [lmmono10-regular]:!
Missing character: There is no ∧ (U+2227) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ∧ (U+2227) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ∃ (U+2203) in font [lmmono10-regular]:!
Missing character: There is no ℝ (U+211D) in font [lmmono10-regular]:!
Missing character: There is no ∧ (U+2227) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ∧ (U+2227) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ⟨ (U+27E8) in font [lmmono10-regular]:!
Missing character: There is no ⟨ (U+27E8) in font [lmmono10-regular]:!
Missing character: There is no ⟨ (U+27E8) in font [lmmono10-regular]:!
Missing character: There is no ⟩ (U+27E9) in font [lmmono10-regular]:!
Missing character: There is no ⟩ (U+27E9) in font [lmmono10-regular]:!
Missing character: There is no ⟨ (U+27E8) in font [lmmono10-regular]:!
Missing character: There is no ⟩ (U+27E9) in font [lmmono10-regular]:!
Missing character: There is no ⟩ (U+27E9) in font [lmmono10-regular]:!
Missing character: There is no ⟨ (U+27E8) in font [lmmono10-regular]:!
Missing character: There is no ⟩ (U+27E9) in font [lmmono10-regular]:!
Missing character: There is no ⟨ (U+27E8) in font [lmmono10-regular]:!
Missing character: There is no ⟩ (U+27E9) in font [lmmono10-regular]:!

LaTeX Warning: Reference `thm:contract-k1' on page 1 undefined on input line 10
40.

[15
Missing character: There is no ∈ (U+2208) in font [lmmono10-regular]:!
Missing character: There is no ℝ (U+211D) in font [lmmono10-regular]:!
Missing character: There is no ℝ (U+211D) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ≈ (U+2248) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ζ (U+03B6) in font [lmmono10-regular]:!
Missing character: There is no ∃ (U+2203) in font [lmmono10-regular]:!
Missing character: There is no ℝ (U+211D) in font [lmmono10-regular]:!
Missing character: There is no ∧ (U+2227) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ∧ (U+2227) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ⟨ (U+27E8) in font [lmmono10-regular]:!
Missing character: There is no ⟨ (U+27E8) in font [lmmono10-regular]:!
Missing character: There is no ⟩ (U+27E9) in font [lmmono10-regular]:!
Missing character: There is no ⟩ (U+27E9) in font [lmmono10-regular]:!
Missing character: There is no ⟨ (U+27E8) in font [lmmono10-regular]:!
Missing character: There is no ⟩ (U+27E9) in font [lmmono10-regular]:!
]

LaTeX Warning: Reference `tab:numerics' on page 1 undefined on input line 1061.



LaTeX Warning: Reference `sec:haskell-props' on page 1 undefined on input line 
1076.


LaTeX Warning: Reference `tab:numerics' on page 1 undefined on input line 1091.



LaTeX Warning: Reference `sec:agda' on page 1 undefined on input line 1105.


Overfull \hbox (63.8529pt too wide) in paragraph at lines 1104--1107
\TU/lmr/m/n/12 We now sketch how each bound-ary pos-tu-late \TU/lmr/bx/n/12 (B1
)\TU/lmr/m/n/12 --\TU/lmr/bx/n/12 (B4) \TU/lmr/m/n/12 of [] is closed once []\T
U/lmtt/m/n/12 Cubical.HITs.CauchyReals
[16]

LaTeX Warning: Reference `def:bisim' on page 1 undefined on input line 1114.

Missing character: There is no ν (U+03BD) in font [lmmono12-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono12-regular]:!

LaTeX Warning: Reference `lem:pzeta-bisim' on page 1 undefined on input line 11
31.


LaTeX Warning: Reference `thm:contract-k1' on page 1 undefined on input line 11
37.


Overfull \hbox (16.08612pt too wide) in paragraph at lines 1136--1144
\TU/lmr/m/n/12 lence. The fi-nal term type-checks by the stan-dard []\TU/lmtt/m
/n/12 Cubical.Foundations.Equiv.isContrEquiv

LaTeX Warning: Citation `mortbergvezzosi2019' on page 17 undefined on input lin
e 1159.


LaTeX Warning: Citation `itp2025containers' on page 17 undefined on input line 
1165.


LaTeX Warning: Citation `itp2025containers' on page 17 undefined on input line 
1170.


LaTeX Warning: Citation `booij2020' on page 17 undefined on input line 1173.


LaTeX Warning: Citation `boundaryFilling2024' on page 17 undefined on input lin
e 1179.


LaTeX Warning: Citation `boundaryFilling2024' on page 17 undefined on input lin
e 1182.

[17
Missing character: There is no ν (U+03BD) in font [lmmono12-regular]:!
]

LaTeX Warning: Citation `mathlibZeta' on page 18 undefined on input line 1186.


Overfull \hbox (17.13486pt too wide) in paragraph at lines 1186--1190
[]\TU/lmr/bx/n/12 Math-lib’s Num-berThe-ory.LSeries.Rie-mannZeta.[] \TU/lmr/m
/n/12 [[]] pro-vides the an-a-lytic in-put $\OML/cmm/m/it/12 ^^P\OT1/cmr/m/n/12
 (2\OML/cmm/m/it/12 k\OT1/cmr/m/n/12 ) =

LaTeX Warning: Citation `vol3OQ1' on page 18 undefined on input line 1192.


LaTeX Warning: Citation `vol2partII' on page 18 undefined on input line 1203.


LaTeX Warning: Citation `agdacubicalstyle' on page 18 undefined on input line 1
212.


LaTeX Warning: Reference `sec:k-general' on page 1 undefined on input line 1225
.


LaTeX Warning: Citation `apery1979irrationalite' on page 18 undefined on input 
line 1238.


LaTeX Warning: Reference `eq:bernRec' on page 18 undefined on input line 1244.

[18]

LaTeX Warning: Reference `sec:lean' on page 1 undefined on input line 1263.


LaTeX Warning: Reference `sec:haskell' on page 1 undefined on input line 1264.


LaTeX Warning: Reference `sec:agda' on page 1 undefined on input line 1280.


Overfull \hbox (102.61282pt too wide) in paragraph at lines 1287--1292
[]\TU/lmr/m/n/12 The de-vel-op-ment is in-tended for up-stream sub-mis-sion to 
[]\TU/lmtt/m/n/12 agda/cubical \TU/lmr/m/n/12 as []\TU/lmtt/m/n/12 Cubical/HITs
/CoalgebraicZeta/
[19]
Underfull \hbox (badness 3826) in paragraph at lines 1381--1386
\TU/lmr/m/it/12 berThe-ory.Ze-taVal-ues. \TU/lmr/m/n/12 GitHub com-mit \TU/lmtt
/m/n/12 leanprover-community/mathlib4@master

Underfull \hbox (badness 2050) in paragraph at lines 1381--1386
\TU/lmr/m/n/12 as of 2026-04-01. Doc-u-men-ta-tion: []$\TU/lmtt/m/n/12 https://
leanprover-[]community.github.io/
[20] [21] (/private/tmp/oq1-latex-review-lua/oq1-cubical-zeta.aux)

LaTeX Warning: There were undefined references.


LaTeX Warning: Label(s) may have changed. Rerun to get cross-references right.


Package rerunfilecheck Warning: File `oq1-cubical-zeta.out' has changed.
(rerunfilecheck)                Rerun to get outlines right
(rerunfilecheck)                or use package `bookmark'.

)
(see the transcript file for additional information)
 788 words of node memory still in use:
   6 hlist, 2 vlist, 2 rule, 2 glue, 4 kern, 1 glyph, 71 attribute, 59 glue_spe
c, 71 attribute_list, 2 write, 1 pdf_action nodes
   avail lists: 1:1,2:5729,3:287,4:2672,5:19855,6:91,7:12095,8:98,9:33413,10:58
,11:1264
</usr/local/texlive/2026/texmf-dist/fonts/opentype/public/lm/lmmonolt10-bold.ot
f></usr/local/texlive/2026/texmf-dist/fonts/opentype/public/lm/lmmono10-italic.
otf></usr/local/texlive/2026/texmf-dist/fonts/opentype/public/lm/lmroman12-bold
.otf></usr/local/texlive/2026/texmf-dist/fonts/opentype/public/lm/lmmono10-regu
lar.otf></usr/local/texlive/2026/texmf-dist/fonts/opentype/public/lm/lmroman10-
italic.otf></usr/local/texlive/2026/texmf-dist/fonts/opentype/public/lm/lmroman
10-regular.otf></usr/local/texlive/2026/texmf-dist/fonts/opentype/public/lm/lmr
oman10-bold.otf></usr/local/texlive/2026/texmf-dist/fonts/opentype/public/lm/lm
mono12-regular.otf></usr/local/texlive/2026/texmf-dist/fonts/opentype/public/lm
/lmroman12-italic.otf></usr/local/texlive/2026/texmf-dist/fonts/opentype/public
/lm/lmroman12-regular.otf></usr/local/texlive/2026/texmf-dist/fonts/opentype/pu
blic/lm/lmroman17-regular.otf></usr/local/texlive/2026/texmf-dist/fonts/opentyp
e/public/lm/lmsans10-bold.otf></usr/local/texlive/2026/texmf-dist/fonts/type1/p
ublic/amsfonts/cm/cmex10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pu
blic/amsfonts/cm/cmmi10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pub
lic/amsfonts/cm/cmmi12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/publ
ic/amsfonts/cm/cmmi6.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public
/amsfonts/cm/cmmi8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/a
msfonts/cm/cmr10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/ams
fonts/cm/cmr12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfo
nts/cm/cmr17.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfont
s/cm/cmr6.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/c
m/cmr8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/c
mss12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cm
ss8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmsy
10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmsy6
.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmsy8.p
fb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmtt12.pf
b></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/symbols/msbm1
0.pfb>
Output written on oq1-cubical-zeta.pdf (21 pages, 319132 bytes).
Transcript written on oq1-cubical-zeta.log.
Latexmk: Getting log file '/private/tmp/oq1-latex-review-lua/oq1-cubical-zeta.log'
Latexmk: Examining '/private/tmp/oq1-latex-review-lua/oq1-cubical-zeta.fls'
Latexmk: Examining '/private/tmp/oq1-latex-review-lua/oq1-cubical-zeta.log'
Latexmk: Missing input file 'oq1-cubical-zeta.toc' message in .log file:
  No file oq1-cubical-zeta.toc.
Latexmk: References changed.
Latexmk: References changed.
Latexmk: References changed.
Latexmk: Log file says output to 'oq1-cubical-zeta.pdf'
Latexmk: applying rule 'lualatex'...
Rule 'lualatex':  Reasons for rerun
Changed files or newly in use/created:
  /private/tmp/oq1-latex-review-lua/oq1-cubical-zeta.aux
  /private/tmp/oq1-latex-review-lua/oq1-cubical-zeta.out
  /private/tmp/oq1-latex-review-lua/oq1-cubical-zeta.toc

------------
Run number 2 of rule 'lualatex'
------------
------------
Running 'lualatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/oq1-latex-review-lua"  "papers/latex/oq1-cubical-zeta.tex"'
------------
This is LuaHBTeX, Version 1.24.0 (TeX Live 2026) 
 restricted system commands enabled.
(./papers/latex/oq1-cubical-zeta.tex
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-def/luatex.def)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/systemlayer/pgfsys.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsys.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfkeys.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfkeyslibraryfil
tered.code.tex))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgf.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsys-luatex.d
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/hluatex.def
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

) (/usr/local/texlive/2026/texmf-dist/tex/latex/enumitem/enumitem.sty)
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/mathtools/mathtools.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/tools/calc.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/mathtools/mhsetup.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/l3backend/l3backend-luatex.def)
(/private/tmp/oq1-latex-review-lua/oq1-cubical-zeta.aux)
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
(/private/tmp/oq1-latex-review-lua/oq1-cubical-zeta.out)
(/private/tmp/oq1-latex-review-lua/oq1-cubical-zeta.out)
*geometry* driver: auto-detecting
*geometry* detected driver: luatex
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd)
(/private/tmp/oq1-latex-review-lua/oq1-cubical-zeta.toc [1{/usr/local/texlive/2
026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}]) [2] [3] [4] [5]

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 397.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `subscript' on input line 397.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 397.

[6]

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 439.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `subscript' on input line 439.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 439.

[7] [8]

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 548.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `subscript' on input line 548.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `\zeta' on input line 548.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 548.

[9]

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 618.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 618.

[10]

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 701.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `\ge' on input line 701.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 701.


Overfull \hbox (9.6108pt too wide) in paragraph at lines 707--709
[]\TU/lmr/bx/n/12 The-o-rem 6.1 \TU/lmr/m/n/12 (Con-tractibil-ity, gen-eral $\O
ML/cmm/m/it/12 k$\TU/lmr/m/n/12 )\TU/lmr/bx/n/12 . []\TU/lmr/m/it/12 For each $
\OML/cmm/m/it/12 k \OMS/cmsy/m/n/12 ^^U \OT1/cmr/m/n/12 1$\TU/lmr/m/it/12 , the
 de-pen-dent sum $\OT1/cmr/m/n/12 ^^F[]\OML/cmm/m/it/12 P[]\OT1/cmr/m/n/12 ([])
$

Overfull \hbox (129.90233pt too wide) in paragraph at lines 736--749
\OML/cmm/m/it/12 k \OT1/cmr/m/n/12 = 2\OML/cmm/m/it/12 ; \OT1/cmr/m/n/12 3$\TU/
lmr/m/n/12 , Math-lib’s []\TU/lmtt/m/n/12 riemannZeta_two_eq_pi_pow \TU/lmr/m
/n/12 and the para-met-ric []\TU/lmtt/m/n/12 riemannZeta_two_pow_eq_pow_mul_ber
noulli

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 751.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 751.

[11] [12]
Overfull \hbox (53.06502pt too wide) in paragraph at lines 834--844
\TU/lmr/m/n/12 place-holder for a def-i-ni-tion that will be sup-plied by the u
p-stream merge of []\TU/lmtt/m/n/12 Cubical.HITs.CauchyReals\TU/lmr/m/n/12 ,
Missing character: There is no ν (U+03BD) in font [lmmono12-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono12-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono12-regular]:!

Overfull \hbox (14.52359pt too wide) in paragraph at lines 847--849
[]\TU/lmr/m/n/12 the quo-tient []\TU/lmtt/m/n/12 ν󰀀Fb/~ \TU/lmr/m/n/12 as a
 HIT (re-placed by an in-stan-ti-a-tion of []\TU/lmtt/m/n/12 Cubical.HITs.SetQu
otients

Overfull \hbox (37.32707pt too wide) in paragraph at lines 855--863
\TU/lmr/m/n/12 para-met-ric over the pred-i-cate. Im-ports are re-stricted to [
]\TU/lmtt/m/n/12 Cubical.Foundations.*\TU/lmr/m/n/12 , []\TU/lmtt/m/n/12 Cubica
l.Data.*\TU/lmr/m/n/12 ,

Overfull \hbox (81.36292pt too wide) in paragraph at lines 855--863
\TU/lmr/m/n/12 the quo-tient HIT []\TU/lmtt/m/n/12 Cubical.HITs.SetQuotients\TU
/lmr/m/n/12 , and (once avail-able) the HIIT []\TU/lmtt/m/n/12 Cubical.HITs.Cau
chyReals\TU/lmr/m/n/12 .
[13
Missing character: There is no ν (U+03BD) in font [lmmono12-regular]:!
] [14]
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ζ (U+03B6) in font [lmmono10-regular]:!
Missing character: There is no ∈ (U+2208) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no ζ (U+03B6) in font [lmmono10-regular]:!
Missing character: There is no ∈ (U+2208) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no ℕ (U+2115) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no ℕ (U+2115) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no π (U+03C0) in font [lmmono10-regular]:!
Missing character: There is no π (U+03C0) in font [lmmono10-regular]:!
Missing character: There is no ℕ (U+2115) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ℕ (U+2115) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ₁ (U+2081) in font [lmmono10-regular]:!
Missing character: There is no ₁ (U+2081) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ≃ (U+2243) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ≃ (U+2243) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!

Overfull \hbox (42.70576pt too wide) in paragraph at lines 975--982
\TU/lmr/m/n/12 merge lands, our de-vel-op-ment is in-tended for di-rect sub-mis
-sion as []\TU/lmtt/m/n/12 Cubical/HITs/CoalgebraicZeta/\TU/lmr/m/n/12 . 
[15
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ζ (U+03B6) in font [lmmono10-regular]:!
Missing character: There is no ∈ (U+2208) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no ℕ (U+2115) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no π (U+03C0) in font [lmmono10-regular]:!
Missing character: There is no ℕ (U+2115) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ₁ (U+2081) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ≃ (U+2243) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
]
Missing character: There is no ∈ (U+2208) in font [lmmono10-regular]:!
Missing character: There is no ℝ (U+211D) in font [lmmono10-regular]:!
Missing character: There is no ∈ (U+2208) in font [lmmono10-regular]:!
Missing character: There is no ℝ (U+211D) in font [lmmono10-regular]:!
Missing character: There is no ℝ (U+211D) in font [lmmono10-regular]:!
Missing character: There is no ℝ (U+211D) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ≈ (U+2248) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ≈ (U+2248) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ζ (U+03B6) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ζ (U+03B6) in font [lmmono10-regular]:!
Missing character: There is no ∃ (U+2203) in font [lmmono10-regular]:!
Missing character: There is no ℝ (U+211D) in font [lmmono10-regular]:!
Missing character: There is no ∧ (U+2227) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ∧ (U+2227) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ∃ (U+2203) in font [lmmono10-regular]:!
Missing character: There is no ℝ (U+211D) in font [lmmono10-regular]:!
Missing character: There is no ∧ (U+2227) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ∧ (U+2227) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ⟨ (U+27E8) in font [lmmono10-regular]:!
Missing character: There is no ⟨ (U+27E8) in font [lmmono10-regular]:!
Missing character: There is no ⟨ (U+27E8) in font [lmmono10-regular]:!
Missing character: There is no ⟩ (U+27E9) in font [lmmono10-regular]:!
Missing character: There is no ⟩ (U+27E9) in font [lmmono10-regular]:!
Missing character: There is no ⟨ (U+27E8) in font [lmmono10-regular]:!
Missing character: There is no ⟩ (U+27E9) in font [lmmono10-regular]:!
Missing character: There is no ⟩ (U+27E9) in font [lmmono10-regular]:!
Missing character: There is no ⟨ (U+27E8) in font [lmmono10-regular]:!
Missing character: There is no ⟩ (U+27E9) in font [lmmono10-regular]:!
Missing character: There is no ⟨ (U+27E8) in font [lmmono10-regular]:!
Missing character: There is no ⟩ (U+27E9) in font [lmmono10-regular]:!
[16
Missing character: There is no ∈ (U+2208) in font [lmmono10-regular]:!
Missing character: There is no ℝ (U+211D) in font [lmmono10-regular]:!
Missing character: There is no ℝ (U+211D) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ≈ (U+2248) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ζ (U+03B6) in font [lmmono10-regular]:!
Missing character: There is no ∃ (U+2203) in font [lmmono10-regular]:!
Missing character: There is no ℝ (U+211D) in font [lmmono10-regular]:!
Missing character: There is no ∧ (U+2227) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ∧ (U+2227) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ⟨ (U+27E8) in font [lmmono10-regular]:!
Missing character: There is no ⟨ (U+27E8) in font [lmmono10-regular]:!
Missing character: There is no ⟩ (U+27E9) in font [lmmono10-regular]:!
Missing character: There is no ⟩ (U+27E9) in font [lmmono10-regular]:!
Missing character: There is no ⟨ (U+27E8) in font [lmmono10-regular]:!
Missing character: There is no ⟩ (U+27E9) in font [lmmono10-regular]:!
]
Overfull \hbox (96.80894pt too wide) in paragraph at lines 1104--1107
\TU/lmr/m/n/12 We now sketch how each bound-ary pos-tu-late \TU/lmr/bx/n/12 (B1
)\TU/lmr/m/n/12 --\TU/lmr/bx/n/12 (B4) \TU/lmr/m/n/12 of Sec-tion []7[] is clos
ed once []\TU/lmtt/m/n/12 Cubical.HITs.CauchyReals
[17]
Missing character: There is no ν (U+03BD) in font [lmmono12-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono12-regular]:!

Overfull \hbox (21.80196pt too wide) in paragraph at lines 1136--1144
[]\TU/lmr/bx/n/12 (B4) Con-tractibil-ity.[] \TU/lmr/m/n/12 The proof is the ter
m in the proof of The-o-rem []5.1[]: a pair $\OT1/cmr/m/n/12 ([]\OML/cmm/m/it/1
2 ; []\OT1/cmr/m/n/12 )$

Overfull \hbox (16.08612pt too wide) in paragraph at lines 1136--1144
\TU/lmr/m/n/12 lence. The fi-nal term type-checks by the stan-dard []\TU/lmtt/m
/n/12 Cubical.Foundations.Equiv.isContrEquiv
[18
Missing character: There is no ν (U+03BD) in font [lmmono12-regular]:!
]
Overfull \hbox (22.52287pt too wide) in paragraph at lines 1186--1190
[]\TU/lmr/bx/n/12 Math-lib’s Num-berThe-ory.LSeries.Rie-mannZeta.[] \TU/lmr/m
/n/12 [[]] pro-vides the an-a-lytic in-put $\OML/cmm/m/it/12 ^^P\OT1/cmr/m/n/12
 (2\OML/cmm/m/it/12 k\OT1/cmr/m/n/12 ) =
[19]
Overfull \hbox (102.61282pt too wide) in paragraph at lines 1287--1292
[]\TU/lmr/m/n/12 The de-vel-op-ment is in-tended for up-stream sub-mis-sion to 
[]\TU/lmtt/m/n/12 agda/cubical \TU/lmr/m/n/12 as []\TU/lmtt/m/n/12 Cubical/HITs
/CoalgebraicZeta/
[20] [21]
Underfull \hbox (badness 3826) in paragraph at lines 1381--1386
\TU/lmr/m/it/12 berThe-ory.Ze-taVal-ues. \TU/lmr/m/n/12 GitHub com-mit \TU/lmtt
/m/n/12 leanprover-community/mathlib4@master

Underfull \hbox (badness 2050) in paragraph at lines 1381--1386
\TU/lmr/m/n/12 as of 2026-04-01. Doc-u-men-ta-tion: []$\TU/lmtt/m/n/12 https://
leanprover-[]community.github.io/
[22] (/private/tmp/oq1-latex-review-lua/oq1-cubical-zeta.aux)

LaTeX Warning: Label(s) may have changed. Rerun to get cross-references right.

)
(see the transcript file for additional information)
 788 words of node memory still in use:
   6 hlist, 2 vlist, 2 rule, 2 glue, 4 kern, 1 glyph, 71 attribute, 59 glue_spe
c, 71 attribute_list, 2 write, 1 pdf_action nodes
   avail lists: 1:1,2:5763,3:373,4:2670,5:19826,6:108,7:12091,8:98,9:33388,10:5
8,11:1279
</usr/local/texlive/2026/texmf-dist/fonts/opentype/public/lm/lmmonolt10-bold.ot
f></usr/local/texlive/2026/texmf-dist/fonts/opentype/public/lm/lmmono10-italic.
otf></usr/local/texlive/2026/texmf-dist/fonts/opentype/public/lm/lmroman12-bold
.otf></usr/local/texlive/2026/texmf-dist/fonts/opentype/public/lm/lmmono10-regu
lar.otf></usr/local/texlive/2026/texmf-dist/fonts/opentype/public/lm/lmroman10-
italic.otf></usr/local/texlive/2026/texmf-dist/fonts/opentype/public/lm/lmroman
10-regular.otf></usr/local/texlive/2026/texmf-dist/fonts/opentype/public/lm/lmr
oman10-bold.otf></usr/local/texlive/2026/texmf-dist/fonts/opentype/public/lm/lm
mono12-regular.otf></usr/local/texlive/2026/texmf-dist/fonts/opentype/public/lm
/lmroman12-italic.otf></usr/local/texlive/2026/texmf-dist/fonts/opentype/public
/lm/lmroman12-regular.otf></usr/local/texlive/2026/texmf-dist/fonts/opentype/pu
blic/lm/lmroman17-regular.otf></usr/local/texlive/2026/texmf-dist/fonts/opentyp
e/public/lm/lmsans10-bold.otf></usr/local/texlive/2026/texmf-dist/fonts/type1/p
ublic/amsfonts/cm/cmex10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pu
blic/amsfonts/cm/cmmi10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pub
lic/amsfonts/cm/cmmi12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/publ
ic/amsfonts/cm/cmmi6.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public
/amsfonts/cm/cmmi8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/a
msfonts/cm/cmr10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/ams
fonts/cm/cmr12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfo
nts/cm/cmr17.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfont
s/cm/cmr6.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/c
m/cmr8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/c
mss12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cm
ss8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmsy
10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmsy6
.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmsy8.p
fb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmtt12.pf
b></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/symbols/msbm1
0.pfb>
Output written on oq1-cubical-zeta.pdf (22 pages, 329706 bytes).
Transcript written on oq1-cubical-zeta.log.
Latexmk: Getting log file '/private/tmp/oq1-latex-review-lua/oq1-cubical-zeta.log'
Latexmk: Examining '/private/tmp/oq1-latex-review-lua/oq1-cubical-zeta.fls'
Latexmk: Examining '/private/tmp/oq1-latex-review-lua/oq1-cubical-zeta.log'
Latexmk: References changed.
Latexmk: References changed.
Latexmk: Log file says output to 'oq1-cubical-zeta.pdf'
Latexmk: applying rule 'lualatex'...
Rule 'lualatex':  Reasons for rerun
Changed files or newly in use/created:
  /private/tmp/oq1-latex-review-lua/oq1-cubical-zeta.aux
  /private/tmp/oq1-latex-review-lua/oq1-cubical-zeta.toc

------------
Run number 3 of rule 'lualatex'
------------
------------
Running 'lualatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/oq1-latex-review-lua"  "papers/latex/oq1-cubical-zeta.tex"'
------------
This is LuaHBTeX, Version 1.24.0 (TeX Live 2026) 
 restricted system commands enabled.
(./papers/latex/oq1-cubical-zeta.tex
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-def/luatex.def)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/systemlayer/pgfsys.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsys.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfkeys.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfkeyslibraryfil
tered.code.tex))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgf.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsys-luatex.d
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/hluatex.def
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

) (/usr/local/texlive/2026/texmf-dist/tex/latex/enumitem/enumitem.sty)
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/mathtools/mathtools.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/tools/calc.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/mathtools/mhsetup.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/l3backend/l3backend-luatex.def)
(/private/tmp/oq1-latex-review-lua/oq1-cubical-zeta.aux)
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
(/private/tmp/oq1-latex-review-lua/oq1-cubical-zeta.out)
(/private/tmp/oq1-latex-review-lua/oq1-cubical-zeta.out)
*geometry* driver: auto-detecting
*geometry* detected driver: luatex
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd)
(/private/tmp/oq1-latex-review-lua/oq1-cubical-zeta.toc [1{/usr/local/texlive/2
026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}]) [2] [3] [4] [5]

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 397.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `subscript' on input line 397.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 397.

[6]

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 439.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `subscript' on input line 439.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 439.

[7] [8]

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 548.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `subscript' on input line 548.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `\zeta' on input line 548.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 548.

[9]

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 618.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 618.

[10]

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 701.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `\ge' on input line 701.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 701.


Overfull \hbox (9.6108pt too wide) in paragraph at lines 707--709
[]\TU/lmr/bx/n/12 The-o-rem 6.1 \TU/lmr/m/n/12 (Con-tractibil-ity, gen-eral $\O
ML/cmm/m/it/12 k$\TU/lmr/m/n/12 )\TU/lmr/bx/n/12 . []\TU/lmr/m/it/12 For each $
\OML/cmm/m/it/12 k \OMS/cmsy/m/n/12 ^^U \OT1/cmr/m/n/12 1$\TU/lmr/m/it/12 , the
 de-pen-dent sum $\OT1/cmr/m/n/12 ^^F[]\OML/cmm/m/it/12 P[]\OT1/cmr/m/n/12 ([])
$

Overfull \hbox (129.90233pt too wide) in paragraph at lines 736--749
\OML/cmm/m/it/12 k \OT1/cmr/m/n/12 = 2\OML/cmm/m/it/12 ; \OT1/cmr/m/n/12 3$\TU/
lmr/m/n/12 , Math-lib’s []\TU/lmtt/m/n/12 riemannZeta_two_eq_pi_pow \TU/lmr/m
/n/12 and the para-met-ric []\TU/lmtt/m/n/12 riemannZeta_two_pow_eq_pow_mul_ber
noulli

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 751.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 751.

[11] [12]
Overfull \hbox (53.06502pt too wide) in paragraph at lines 834--844
\TU/lmr/m/n/12 place-holder for a def-i-ni-tion that will be sup-plied by the u
p-stream merge of []\TU/lmtt/m/n/12 Cubical.HITs.CauchyReals\TU/lmr/m/n/12 ,
Missing character: There is no ν (U+03BD) in font [lmmono12-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono12-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono12-regular]:!

Overfull \hbox (14.52359pt too wide) in paragraph at lines 847--849
[]\TU/lmr/m/n/12 the quo-tient []\TU/lmtt/m/n/12 ν󰀀Fb/~ \TU/lmr/m/n/12 as a
 HIT (re-placed by an in-stan-ti-a-tion of []\TU/lmtt/m/n/12 Cubical.HITs.SetQu
otients

Overfull \hbox (37.32707pt too wide) in paragraph at lines 855--863
\TU/lmr/m/n/12 para-met-ric over the pred-i-cate. Im-ports are re-stricted to [
]\TU/lmtt/m/n/12 Cubical.Foundations.*\TU/lmr/m/n/12 , []\TU/lmtt/m/n/12 Cubica
l.Data.*\TU/lmr/m/n/12 ,

Overfull \hbox (81.36292pt too wide) in paragraph at lines 855--863
\TU/lmr/m/n/12 the quo-tient HIT []\TU/lmtt/m/n/12 Cubical.HITs.SetQuotients\TU
/lmr/m/n/12 , and (once avail-able) the HIIT []\TU/lmtt/m/n/12 Cubical.HITs.Cau
chyReals\TU/lmr/m/n/12 .
[13
Missing character: There is no ν (U+03BD) in font [lmmono12-regular]:!
] [14]
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ζ (U+03B6) in font [lmmono10-regular]:!
Missing character: There is no ∈ (U+2208) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no ζ (U+03B6) in font [lmmono10-regular]:!
Missing character: There is no ∈ (U+2208) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no ℕ (U+2115) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no ℕ (U+2115) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no π (U+03C0) in font [lmmono10-regular]:!
Missing character: There is no π (U+03C0) in font [lmmono10-regular]:!
Missing character: There is no ℕ (U+2115) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ℕ (U+2115) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ₁ (U+2081) in font [lmmono10-regular]:!
Missing character: There is no ₁ (U+2081) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ≃ (U+2243) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ≃ (U+2243) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!

Overfull \hbox (42.70576pt too wide) in paragraph at lines 975--982
\TU/lmr/m/n/12 merge lands, our de-vel-op-ment is in-tended for di-rect sub-mis
-sion as []\TU/lmtt/m/n/12 Cubical/HITs/CoalgebraicZeta/\TU/lmr/m/n/12 . 
[15
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ζ (U+03B6) in font [lmmono10-regular]:!
Missing character: There is no ∈ (U+2208) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no ℕ (U+2115) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no π (U+03C0) in font [lmmono10-regular]:!
Missing character: There is no ℕ (U+2115) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ₁ (U+2081) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ≃ (U+2243) in font [lmmono10-regular]:!
Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
]
Missing character: There is no ∈ (U+2208) in font [lmmono10-regular]:!
Missing character: There is no ℝ (U+211D) in font [lmmono10-regular]:!
Missing character: There is no ∈ (U+2208) in font [lmmono10-regular]:!
Missing character: There is no ℝ (U+211D) in font [lmmono10-regular]:!
Missing character: There is no ℝ (U+211D) in font [lmmono10-regular]:!
Missing character: There is no ℝ (U+211D) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ≈ (U+2248) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ≈ (U+2248) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ζ (U+03B6) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ζ (U+03B6) in font [lmmono10-regular]:!
Missing character: There is no ∃ (U+2203) in font [lmmono10-regular]:!
Missing character: There is no ℝ (U+211D) in font [lmmono10-regular]:!
Missing character: There is no ∧ (U+2227) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ∧ (U+2227) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ∃ (U+2203) in font [lmmono10-regular]:!
Missing character: There is no ℝ (U+211D) in font [lmmono10-regular]:!
Missing character: There is no ∧ (U+2227) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ∧ (U+2227) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ⟨ (U+27E8) in font [lmmono10-regular]:!
Missing character: There is no ⟨ (U+27E8) in font [lmmono10-regular]:!
Missing character: There is no ⟨ (U+27E8) in font [lmmono10-regular]:!
Missing character: There is no ⟩ (U+27E9) in font [lmmono10-regular]:!
Missing character: There is no ⟩ (U+27E9) in font [lmmono10-regular]:!
Missing character: There is no ⟨ (U+27E8) in font [lmmono10-regular]:!
Missing character: There is no ⟩ (U+27E9) in font [lmmono10-regular]:!
Missing character: There is no ⟩ (U+27E9) in font [lmmono10-regular]:!
Missing character: There is no ⟨ (U+27E8) in font [lmmono10-regular]:!
Missing character: There is no ⟩ (U+27E9) in font [lmmono10-regular]:!
Missing character: There is no ⟨ (U+27E8) in font [lmmono10-regular]:!
Missing character: There is no ⟩ (U+27E9) in font [lmmono10-regular]:!
[16
Missing character: There is no ∈ (U+2208) in font [lmmono10-regular]:!
Missing character: There is no ℝ (U+211D) in font [lmmono10-regular]:!
Missing character: There is no ℝ (U+211D) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ≈ (U+2248) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
Missing character: There is no ζ (U+03B6) in font [lmmono10-regular]:!
Missing character: There is no ∃ (U+2203) in font [lmmono10-regular]:!
Missing character: There is no ℝ (U+211D) in font [lmmono10-regular]:!
Missing character: There is no ∧ (U+2227) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ∧ (U+2227) in font [lmmono10-regular]:!
Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
Missing character: There is no ⟨ (U+27E8) in font [lmmono10-regular]:!
Missing character: There is no ⟨ (U+27E8) in font [lmmono10-regular]:!
Missing character: There is no ⟩ (U+27E9) in font [lmmono10-regular]:!
Missing character: There is no ⟩ (U+27E9) in font [lmmono10-regular]:!
Missing character: There is no ⟨ (U+27E8) in font [lmmono10-regular]:!
Missing character: There is no ⟩ (U+27E9) in font [lmmono10-regular]:!
]
Overfull \hbox (96.80894pt too wide) in paragraph at lines 1104--1107
\TU/lmr/m/n/12 We now sketch how each bound-ary pos-tu-late \TU/lmr/bx/n/12 (B1
)\TU/lmr/m/n/12 --\TU/lmr/bx/n/12 (B4) \TU/lmr/m/n/12 of Sec-tion []7[] is clos
ed once []\TU/lmtt/m/n/12 Cubical.HITs.CauchyReals
[17]
Missing character: There is no ν (U+03BD) in font [lmmono12-regular]:!
Missing character: There is no ν (U+03BD) in font [lmmono12-regular]:!

Overfull \hbox (21.80196pt too wide) in paragraph at lines 1136--1144
[]\TU/lmr/bx/n/12 (B4) Con-tractibil-ity.[] \TU/lmr/m/n/12 The proof is the ter
m in the proof of The-o-rem []5.1[]: a pair $\OT1/cmr/m/n/12 ([]\OML/cmm/m/it/1
2 ; []\OT1/cmr/m/n/12 )$

Overfull \hbox (16.08612pt too wide) in paragraph at lines 1136--1144
\TU/lmr/m/n/12 lence. The fi-nal term type-checks by the stan-dard []\TU/lmtt/m
/n/12 Cubical.Foundations.Equiv.isContrEquiv
[18
Missing character: There is no ν (U+03BD) in font [lmmono12-regular]:!
]
Overfull \hbox (22.52287pt too wide) in paragraph at lines 1186--1190
[]\TU/lmr/bx/n/12 Math-lib’s Num-berThe-ory.LSeries.Rie-mannZeta.[] \TU/lmr/m
/n/12 [[]] pro-vides the an-a-lytic in-put $\OML/cmm/m/it/12 ^^P\OT1/cmr/m/n/12
 (2\OML/cmm/m/it/12 k\OT1/cmr/m/n/12 ) =
[19]
Overfull \hbox (102.61282pt too wide) in paragraph at lines 1287--1292
[]\TU/lmr/m/n/12 The de-vel-op-ment is in-tended for up-stream sub-mis-sion to 
[]\TU/lmtt/m/n/12 agda/cubical \TU/lmr/m/n/12 as []\TU/lmtt/m/n/12 Cubical/HITs
/CoalgebraicZeta/
[20] [21]
Underfull \hbox (badness 3826) in paragraph at lines 1381--1386
\TU/lmr/m/it/12 berThe-ory.Ze-taVal-ues. \TU/lmr/m/n/12 GitHub com-mit \TU/lmtt
/m/n/12 leanprover-community/mathlib4@master

Underfull \hbox (badness 2050) in paragraph at lines 1381--1386
\TU/lmr/m/n/12 as of 2026-04-01. Doc-u-men-ta-tion: []$\TU/lmtt/m/n/12 https://
leanprover-[]community.github.io/
[22] (/private/tmp/oq1-latex-review-lua/oq1-cubical-zeta.aux))
(see the transcript file for additional information)
 788 words of node memory still in use:
   6 hlist, 2 vlist, 2 rule, 2 glue, 4 kern, 1 glyph, 71 attribute, 59 glue_spe
c, 71 attribute_list, 2 write, 1 pdf_action nodes
   avail lists: 1:1,2:5763,3:373,4:2670,5:19826,6:108,7:12091,8:98,9:33388,10:5
8,11:1279
</usr/local/texlive/2026/texmf-dist/fonts/opentype/public/lm/lmmonolt10-bold.ot
f></usr/local/texlive/2026/texmf-dist/fonts/opentype/public/lm/lmmono10-italic.
otf></usr/local/texlive/2026/texmf-dist/fonts/opentype/public/lm/lmroman12-bold
.otf></usr/local/texlive/2026/texmf-dist/fonts/opentype/public/lm/lmmono10-regu
lar.otf></usr/local/texlive/2026/texmf-dist/fonts/opentype/public/lm/lmroman10-
italic.otf></usr/local/texlive/2026/texmf-dist/fonts/opentype/public/lm/lmroman
10-regular.otf></usr/local/texlive/2026/texmf-dist/fonts/opentype/public/lm/lmr
oman10-bold.otf></usr/local/texlive/2026/texmf-dist/fonts/opentype/public/lm/lm
mono12-regular.otf></usr/local/texlive/2026/texmf-dist/fonts/opentype/public/lm
/lmroman12-italic.otf></usr/local/texlive/2026/texmf-dist/fonts/opentype/public
/lm/lmroman12-regular.otf></usr/local/texlive/2026/texmf-dist/fonts/opentype/pu
blic/lm/lmroman17-regular.otf></usr/local/texlive/2026/texmf-dist/fonts/opentyp
e/public/lm/lmsans10-bold.otf></usr/local/texlive/2026/texmf-dist/fonts/type1/p
ublic/amsfonts/cm/cmex10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pu
blic/amsfonts/cm/cmmi10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pub
lic/amsfonts/cm/cmmi12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/publ
ic/amsfonts/cm/cmmi6.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public
/amsfonts/cm/cmmi8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/a
msfonts/cm/cmr10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/ams
fonts/cm/cmr12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfo
nts/cm/cmr17.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfont
s/cm/cmr6.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/c
m/cmr8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/c
mss12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cm
ss8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmsy
10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmsy6
.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmsy8.p
fb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmtt12.pf
b></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/symbols/msbm1
0.pfb>
Output written on oq1-cubical-zeta.pdf (22 pages, 329714 bytes).
Transcript written on oq1-cubical-zeta.log.
Latexmk: Getting log file '/private/tmp/oq1-latex-review-lua/oq1-cubical-zeta.log'
Latexmk: Examining '/private/tmp/oq1-latex-review-lua/oq1-cubical-zeta.fls'
Latexmk: Examining '/private/tmp/oq1-latex-review-lua/oq1-cubical-zeta.log'
Latexmk: Log file says output to 'oq1-cubical-zeta.pdf'
Latexmk: ====Problematic refs and citations with line #s in .tex file:
  Missing character: There is no ν (U+03BD) in font [lmmono12-regular]:!
  Missing character: There is no ν (U+03BD) in font [lmmono12-regular]:!
  Missing character: There is no ν (U+03BD) in font [lmmono12-regular]:!
  Missing character: There is no ν (U+03BD) in font [lmmono12-regular]:!
  Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
  Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
  Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
Latexmk: Summary of warnings from last run of *latex:
  =====Latex reported missing or unavailable character(s).
=====See log file for details.
Latexmk: All targets (/private/tmp/oq1-latex-review-lua/oq1-cubical-zeta.pdf) are up-to-date
 And 138 more --- see log file '/private/tmp/oq1-latex-review-lua/oq1-cubical-zeta.log'


exec
/usr/local/bin/zsh -lc "rg -n \"(LaTeX Warning: (Reference|Citation|There were undefined|Label\\(s\\)|Token not allowed|Command \\\\|multiply defined|destination)|Package .*Warning|Overfull|Underfull|Missing character|LaTeX Error|undefined references|undefined citations)\" /tmp/oq1-latex-review-lua/oq1-cubical-zeta.log" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
655:Package everypage Warning: Functionality similar to this package has recently
661:Package everypage Warning: You appear to be running a version of LaTeX
858:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
862:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
866:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
871:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
875:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
879:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
884:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
888:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
892:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
896:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
901:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
905:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
910:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
914:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
918:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
922:Overfull \hbox (9.6108pt too wide) in paragraph at lines 707--709
930:Overfull \hbox (129.90233pt too wide) in paragraph at lines 736--749
938:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
942:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
946:Overfull \hbox (53.06502pt too wide) in paragraph at lines 834--844
951:Missing character: There is no ν (U+03BD) in font [lmmono12-regular]:!
952:Missing character: There is no ν (U+03BD) in font [lmmono12-regular]:!
953:Missing character: There is no ν (U+03BD) in font [lmmono12-regular]:!
955:Overfull \hbox (14.52359pt too wide) in paragraph at lines 847--849
960:Overfull \hbox (37.32707pt too wide) in paragraph at lines 855--863
967:Overfull \hbox (81.36292pt too wide) in paragraph at lines 855--863
976:Missing character: There is no ν (U+03BD) in font [lmmono12-regular]:!
978:Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
979:Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
980:Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
981:Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
982:Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
983:Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
984:Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
985:Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
986:Missing character: There is no ζ (U+03B6) in font [lmmono10-regular]:!
987:Missing character: There is no ∈ (U+2208) in font [lmmono10-regular]:!
988:Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
989:Missing character: There is no ζ (U+03B6) in font [lmmono10-regular]:!
990:Missing character: There is no ∈ (U+2208) in font [lmmono10-regular]:!
991:Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
992:Missing character: There is no ℕ (U+2115) in font [lmmono10-regular]:!
993:Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
994:Missing character: There is no ℕ (U+2115) in font [lmmono10-regular]:!
995:Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
996:Missing character: There is no π (U+03C0) in font [lmmono10-regular]:!
997:Missing character: There is no π (U+03C0) in font [lmmono10-regular]:!
998:Missing character: There is no ℕ (U+2115) in font [lmmono10-regular]:!
999:Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
1000:Missing character: There is no ℕ (U+2115) in font [lmmono10-regular]:!
1001:Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
1002:Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
1003:Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
1004:Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
1005:Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
1006:Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
1007:Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
1008:Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
1009:Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
1010:Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
1011:Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
1012:Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
1013:Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
1014:Missing character: There is no ₁ (U+2081) in font [lmmono10-regular]:!
1015:Missing character: There is no ₁ (U+2081) in font [lmmono10-regular]:!
1016:Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
1017:Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
1018:Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
1019:Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
1020:Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
1021:Missing character: There is no ≃ (U+2243) in font [lmmono10-regular]:!
1022:Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
1023:Missing character: There is no ≃ (U+2243) in font [lmmono10-regular]:!
1024:Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
1025:Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
1027:Overfull \hbox (42.70576pt too wide) in paragraph at lines 975--982
1033:Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
1034:Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
1035:Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
1036:Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
1037:Missing character: There is no ζ (U+03B6) in font [lmmono10-regular]:!
1038:Missing character: There is no ∈ (U+2208) in font [lmmono10-regular]:!
1039:Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
1040:Missing character: There is no ℕ (U+2115) in font [lmmono10-regular]:!
1041:Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
1042:Missing character: There is no π (U+03C0) in font [lmmono10-regular]:!
1043:Missing character: There is no ℕ (U+2115) in font [lmmono10-regular]:!
1044:Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
1045:Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
1046:Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
1047:Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
1048:Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
1049:Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
1050:Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
1051:Missing character: There is no ₁ (U+2081) in font [lmmono10-regular]:!
1052:Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
1053:Missing character: There is no ≡ (U+2261) in font [lmmono10-regular]:!
1054:Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
1055:Missing character: There is no ≃ (U+2243) in font [lmmono10-regular]:!
1056:Missing character: There is no ρ (U+03C1) in font [lmmono10-regular]:!
1058:Missing character: There is no ∈ (U+2208) in font [lmmono10-regular]:!
1059:Missing character: There is no ℝ (U+211D) in font [lmmono10-regular]:!
1060:Missing character: There is no ∈ (U+2208) in font [lmmono10-regular]:!
1061:Missing character: There is no ℝ (U+211D) in font [lmmono10-regular]:!
1062:Missing character: There is no ℝ (U+211D) in font [lmmono10-regular]:!
1063:Missing character: There is no ℝ (U+211D) in font [lmmono10-regular]:!
1064:Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
1065:Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
1066:Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
1067:Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
1068:Missing character: There is no ≈ (U+2248) in font [lmmono10-regular]:!
1069:Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
1070:Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
1071:Missing character: There is no ≈ (U+2248) in font [lmmono10-regular]:!
1072:Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
1073:Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
1074:Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
1075:Missing character: There is no ζ (U+03B6) in font [lmmono10-regular]:!
1076:Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
1077:Missing character: There is no ζ (U+03B6) in font [lmmono10-regular]:!
1078:Missing character: There is no ∃ (U+2203) in font [lmmono10-regular]:!
1079:Missing character: There is no ℝ (U+211D) in font [lmmono10-regular]:!
1080:Missing character: There is no ∧ (U+2227) in font [lmmono10-regular]:!
1081:Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
1082:Missing character: There is no ∧ (U+2227) in font [lmmono10-regular]:!
1083:Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
1084:Missing character: There is no ∃ (U+2203) in font [lmmono10-regular]:!
1085:Missing character: There is no ℝ (U+211D) in font [lmmono10-regular]:!
1086:Missing character: There is no ∧ (U+2227) in font [lmmono10-regular]:!
1087:Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
1088:Missing character: There is no ∧ (U+2227) in font [lmmono10-regular]:!
1089:Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
1090:Missing character: There is no ⟨ (U+27E8) in font [lmmono10-regular]:!
1091:Missing character: There is no ⟨ (U+27E8) in font [lmmono10-regular]:!
1092:Missing character: There is no ⟨ (U+27E8) in font [lmmono10-regular]:!
1093:Missing character: There is no ⟩ (U+27E9) in font [lmmono10-regular]:!
1094:Missing character: There is no ⟩ (U+27E9) in font [lmmono10-regular]:!
1095:Missing character: There is no ⟨ (U+27E8) in font [lmmono10-regular]:!
1096:Missing character: There is no ⟩ (U+27E9) in font [lmmono10-regular]:!
1097:Missing character: There is no ⟩ (U+27E9) in font [lmmono10-regular]:!
1098:Missing character: There is no ⟨ (U+27E8) in font [lmmono10-regular]:!
1099:Missing character: There is no ⟩ (U+27E9) in font [lmmono10-regular]:!
1100:Missing character: There is no ⟨ (U+27E8) in font [lmmono10-regular]:!
1101:Missing character: There is no ⟩ (U+27E9) in font [lmmono10-regular]:!
1103:Missing character: There is no ∈ (U+2208) in font [lmmono10-regular]:!
1104:Missing character: There is no ℝ (U+211D) in font [lmmono10-regular]:!
1105:Missing character: There is no ℝ (U+211D) in font [lmmono10-regular]:!
1106:Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
1107:Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
1108:Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
1109:Missing character: There is no ≈ (U+2248) in font [lmmono10-regular]:!
1110:Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
1111:Missing character: There is no ν (U+03BD) in font [lmmono10-regular]:!
1112:Missing character: There is no ζ (U+03B6) in font [lmmono10-regular]:!
1113:Missing character: There is no ∃ (U+2203) in font [lmmono10-regular]:!
1114:Missing character: There is no ℝ (U+211D) in font [lmmono10-regular]:!
1115:Missing character: There is no ∧ (U+2227) in font [lmmono10-regular]:!
1116:Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
1117:Missing character: There is no ∧ (U+2227) in font [lmmono10-regular]:!
1118:Missing character: There is no ≤ (U+2264) in font [lmmono10-regular]:!
1119:Missing character: There is no ⟨ (U+27E8) in font [lmmono10-regular]:!
1120:Missing character: There is no ⟨ (U+27E8) in font [lmmono10-regular]:!
1121:Missing character: There is no ⟩ (U+27E9) in font [lmmono10-regular]:!
1122:Missing character: There is no ⟩ (U+27E9) in font [lmmono10-regular]:!
1123:Missing character: There is no ⟨ (U+27E8) in font [lmmono10-regular]:!
1124:Missing character: There is no ⟩ (U+27E9) in font [lmmono10-regular]:!
1126:Overfull \hbox (96.80894pt too wide) in paragraph at lines 1104--1107
1133:Missing character: There is no ν (U+03BD) in font [lmmono12-regular]:!
1134:Missing character: There is no ν (U+03BD) in font [lmmono12-regular]:!
1136:Overfull \hbox (21.80196pt too wide) in paragraph at lines 1136--1144
1143:Overfull \hbox (16.08612pt too wide) in paragraph at lines 1136--1144
1149:Missing character: There is no ν (U+03BD) in font [lmmono12-regular]:!
1151:Overfull \hbox (22.52287pt too wide) in paragraph at lines 1186--1190
1158:Overfull \hbox (102.61282pt too wide) in paragraph at lines 1287--1292
1165:Underfull \hbox (badness 3826) in paragraph at lines 1381--1386
1171:Underfull \hbox (badness 2050) in paragraph at lines 1381--1386

exec
/usr/local/bin/zsh -lc "rg -n \"(LaTeX Warning: (Reference|Citation|There were undefined|Label\\(s\\)|Token not allowed|Command \\\\|multiply defined|destination)|Package .*Warning|Overfull|Underfull|Missing character|LaTeX Error|undefined references|undefined citations)\" /tmp/oq1-latex-review/oq1-cubical-zeta.log" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
623:Package everypage Warning: Functionality similar to this package has recently
629:Package everypage Warning: You appear to be running a version of LaTeX
820:LaTeX Warning: Citation `vol1synthesis' on page 2 undefined on input line 142.
823:LaTeX Warning: Citation `vol2partI' on page 2 undefined on input line 142.
826:LaTeX Warning: Citation `vol3OQ1' on page 2 undefined on input line 142.
829:LaTeX Warning: Citation `vol2partII' on page 2 undefined on input line 147.
832:LaTeX Warning: Citation `vol2partI' on page 2 undefined on input line 148.
835:LaTeX Warning: Citation `vol3OQ1' on page 2 undefined on input line 157.
838:LaTeX Warning: Reference `sec:agda' on page 1 undefined on input line 168.
841:LaTeX Warning: Reference `sec:agda' on page 1 undefined on input line 174.
844:LaTeX Warning: Reference `sec:proof' on page 1 undefined on input line 175.
847:LaTeX Warning: Reference `sec:bernoulli' on page 1 undefined on input line 178.
851:LaTeX Warning: Reference `sec:k-general' on page 1 undefined on input line 181.
855:LaTeX Warning: Citation `washington1997introduction' on page 2 undefined on inp
859:LaTeX Warning: Reference `sec:lean' on page 1 undefined on input line 186.
862:LaTeX Warning: Reference `sec:discussion' on page 1 undefined on input line 189
866:LaTeX Warning: Citation `mortbergvezzosi2019' on page 2 undefined on input line
871:LaTeX Warning: Reference `sec:framework' on page 1 undefined on input line 220.
875:LaTeX Warning: Reference `sec:bernoulli' on page 1 undefined on input line 222.
879:LaTeX Warning: Reference `sec:predicate' on page 1 undefined on input line 224.
883:LaTeX Warning: Reference `sec:proof' on page 1 undefined on input line 225.
886:LaTeX Warning: Reference `sec:k-general' on page 1 undefined on input line 227.
890:LaTeX Warning: Reference `sec:agda' on page 1 undefined on input line 228.
893:LaTeX Warning: Reference `sec:lean' on page 1 undefined on input line 229.
896:LaTeX Warning: Reference `sec:discussion' on page 1 undefined on input line 230
900:LaTeX Warning: Reference `sec:agda' on page 1 undefined on input line 239.
903:LaTeX Warning: Citation `mortbergvezzosi2019' on page 3 undefined on input line
907:LaTeX Warning: Citation `itp2025containers' on page 3 undefined on input line 2
912:LaTeX Warning: Citation `vol2partI' on page 4 undefined on input line 269.
915:LaTeX Warning: Citation `vol2partI' on page 4 undefined on input line 276.
918:LaTeX Warning: Citation `vol2partI' on page 4 undefined on input line 286.
921:LaTeX Warning: Reference `def:pointed' on page 1 undefined on input line 321.
924:LaTeX Warning: Reference `def:rpred' on page 1 undefined on input line 335.
927:LaTeX Warning: Reference `thm:unit-interval' on page 1 undefined on input line 
932:LaTeX Warning: Reference `eq:bernRec' on page 5 undefined on input line 363.
935:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
939:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
943:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
948:LaTeX Warning: Citation `washington1997introduction' on page 6 undefined on inp
952:LaTeX Warning: Reference `ex:bern-vals' on page 1 undefined on input line 421.
955:LaTeX Warning: Citation `washington1997introduction' on page 6 undefined on inp
959:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
963:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
967:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
971:LaTeX Warning: Citation `bbp1997' on page 6 undefined on input line 446.
975:LaTeX Warning: Reference `def:qpi' on page 1 undefined on input line 478.
978:LaTeX Warning: Citation `niqui2007exact' on page 7 undefined on input line 487.
982:LaTeX Warning: Reference `eq:euler' on page 7 undefined on input line 529.
985:LaTeX Warning: Reference `def:bisim' on page 1 undefined on input line 531.
988:LaTeX Warning: Citation `vol2partI' on page 7 undefined on input line 532.
991:LaTeX Warning: Reference `def:qpi' on page 1 undefined on input line 538.
994:LaTeX Warning: Reference `thm:unit-interval' on page 1 undefined on input line 
998:LaTeX Warning: Reference `sec:haskell' on page 1 undefined on input line 541.
1003:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
1007:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
1011:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
1015:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
1019:LaTeX Warning: Reference `def:bisim' on page 1 undefined on input line 579.
1022:LaTeX Warning: Citation `vol2partII' on page 8 undefined on input line 588.
1025:LaTeX Warning: Citation `vol3OQ1' on page 8 undefined on input line 593.
1028:LaTeX Warning: Reference `def:qpi' on page 1 undefined on input line 596.
1031:LaTeX Warning: Reference `def:pzeta' on page 1 undefined on input line 605.
1034:LaTeX Warning: Reference `def:bisim' on page 1 undefined on input line 607.
1037:LaTeX Warning: Reference `eq:euler' on page 8 undefined on input line 608.
1040:LaTeX Warning: Reference `sec:lean' on page 1 undefined on input line 611.
1043:LaTeX Warning: Reference `thm:unit-interval' on page 1 undefined on input line 
1048:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
1052:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
1056:LaTeX Warning: Reference `def:qpi' on page 1 undefined on input line 645.
1059:LaTeX Warning: Reference `def:qpi' on page 1 undefined on input line 646.
1062:LaTeX Warning: Reference `thm:unit-interval' on page 1 undefined on input line 
1067:LaTeX Warning: Reference `thm:contract-k1' on page 1 undefined on input line 69
1071:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
1075:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
1079:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
1083:Overfull \hbox (10.71352pt too wide) in paragraph at lines 707--709
1092:LaTeX Warning: Reference `thm:contract-k1' on page 1 undefined on input line 71
1096:LaTeX Warning: Reference `lem:pzeta-bisim' on page 1 undefined on input line 72
1100:LaTeX Warning: Reference `thm:unit-interval' on page 1 undefined on input line 
1104:LaTeX Warning: Reference `lem:analytic-k' on page 1 undefined on input line 735
1108:LaTeX Warning: Reference `lem:analytic-k' on page 1 undefined on input line 736
1112:LaTeX Warning: Reference `sec:lean' on page 1 undefined on input line 738.
1115:Overfull \hbox (32.79968pt too wide) in paragraph at lines 736--749
1121:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
1125:Package hyperref Warning: Token not allowed in a PDF string (Unicode):
1130:LaTeX Warning: Reference `sec:haskell' on page 1 undefined on input line 793.
1133:LaTeX Warning: Reference `tab:numerics' on page 1 undefined on input line 796.
1136:Overfull \hbox (2.26268pt too wide) in paragraph at lines 834--844
1143:Overfull \hbox (52.93977pt too wide) in paragraph at lines 834--844
1150:./papers/latex/oq1-cubical-zeta.tex:847: LaTeX Error: Unicode character ν (U+0

exec
/usr/local/bin/zsh -lc 'kpsewhich newunicodechar.sty fontspec.sty fvextra.sty upquote.sty everypage-1x.sty' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
/usr/local/texlive/2026/texmf-dist/tex/latex/newunicodechar/newunicodechar.sty
/usr/local/texlive/2026/texmf-dist/tex/latex/fontspec/fontspec.sty
/usr/local/texlive/2026/texmf-dist/tex/latex/fvextra/fvextra.sty
/usr/local/texlive/2026/texmf-dist/tex/latex/upquote/upquote.sty
/usr/local/texlive/2026/texmf-dist/tex/latex/everypage/everypage-1x.sty

codex
LuaLaTeX completes after reruns, but the PDF still drops many Agda/Lean symbols from monospaced code blocks. I’m doing one forced pdfTeX pass without `-halt-on-error` to expose the remaining Unicode failures after the first one, rather than stopping at line 847.
exec
/usr/local/bin/zsh -lc 'mkdir -p /tmp/oq1-latex-review-pdf-force && pdflatex -interaction=nonstopmode -file-line-error -output-directory=/tmp/oq1-latex-review-pdf-force papers/latex/oq1-cubical-zeta.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 1 in 501ms:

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

) (/usr/local/texlive/2026/texmf-dist/tex/latex/enumitem/enumitem.sty)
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/mathtools/mathtools.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/tools/calc.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/mathtools/mhsetup.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/l3backend/l3backend-pdftex.def)
No file oq1-cubical-zeta.aux.
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd)
No file oq1-cubical-zeta.toc.
[1{/usr/local/texlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}]

LaTeX Warning: Citation `vol1synthesis' on page 2 undefined on input line 142.


LaTeX Warning: Citation `vol2partI' on page 2 undefined on input line 142.


LaTeX Warning: Citation `vol3OQ1' on page 2 undefined on input line 142.


LaTeX Warning: Citation `vol2partII' on page 2 undefined on input line 147.


LaTeX Warning: Citation `vol2partI' on page 2 undefined on input line 148.


LaTeX Warning: Citation `vol3OQ1' on page 2 undefined on input line 157.


LaTeX Warning: Reference `sec:agda' on page 1 undefined on input line 168.


LaTeX Warning: Reference `sec:agda' on page 1 undefined on input line 174.


LaTeX Warning: Reference `sec:proof' on page 1 undefined on input line 175.


LaTeX Warning: Reference `sec:bernoulli' on page 1 undefined on input line 178.



LaTeX Warning: Reference `sec:k-general' on page 1 undefined on input line 181.



LaTeX Warning: Citation `washington1997introduction' on page 2 undefined on inp
ut line 184.


LaTeX Warning: Reference `sec:lean' on page 1 undefined on input line 186.


LaTeX Warning: Reference `sec:discussion' on page 1 undefined on input line 189
.


LaTeX Warning: Citation `mortbergvezzosi2019' on page 2 undefined on input line
 205.

[2]

LaTeX Warning: Reference `sec:framework' on page 1 undefined on input line 220.



LaTeX Warning: Reference `sec:bernoulli' on page 1 undefined on input line 222.



LaTeX Warning: Reference `sec:predicate' on page 1 undefined on input line 224.



LaTeX Warning: Reference `sec:proof' on page 1 undefined on input line 225.


LaTeX Warning: Reference `sec:k-general' on page 1 undefined on input line 227.



LaTeX Warning: Reference `sec:agda' on page 1 undefined on input line 228.


LaTeX Warning: Reference `sec:lean' on page 1 undefined on input line 229.


LaTeX Warning: Reference `sec:discussion' on page 1 undefined on input line 230
.


LaTeX Warning: Reference `sec:agda' on page 1 undefined on input line 239.


LaTeX Warning: Citation `mortbergvezzosi2019' on page 3 undefined on input line
 258.


LaTeX Warning: Citation `itp2025containers' on page 3 undefined on input line 2
58.

[3]

LaTeX Warning: Citation `vol2partI' on page 4 undefined on input line 269.


LaTeX Warning: Citation `vol2partI' on page 4 undefined on input line 276.


LaTeX Warning: Citation `vol2partI' on page 4 undefined on input line 286.


LaTeX Warning: Reference `def:pointed' on page 1 undefined on input line 321.


LaTeX Warning: Reference `def:rpred' on page 1 undefined on input line 335.


LaTeX Warning: Reference `thm:unit-interval' on page 1 undefined on input line 
336.

[4]

LaTeX Warning: Reference `eq:bernRec' on page 5 undefined on input line 363.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 397.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `subscript' on input line 397.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 397.

[5]

LaTeX Warning: Citation `washington1997introduction' on page 6 undefined on inp
ut line 404.


LaTeX Warning: Reference `ex:bern-vals' on page 1 undefined on input line 421.


LaTeX Warning: Citation `washington1997introduction' on page 6 undefined on inp
ut line 430.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 439.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `subscript' on input line 439.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 439.


LaTeX Warning: Citation `bbp1997' on page 6 undefined on input line 446.

[6]

LaTeX Warning: Reference `def:qpi' on page 1 undefined on input line 478.


LaTeX Warning: Citation `niqui2007exact' on page 7 undefined on input line 487.



LaTeX Warning: Reference `eq:euler' on page 7 undefined on input line 529.


LaTeX Warning: Reference `def:bisim' on page 1 undefined on input line 531.


LaTeX Warning: Citation `vol2partI' on page 7 undefined on input line 532.


LaTeX Warning: Reference `def:qpi' on page 1 undefined on input line 538.


LaTeX Warning: Reference `thm:unit-interval' on page 1 undefined on input line 
541.


LaTeX Warning: Reference `sec:haskell' on page 1 undefined on input line 541.

[7{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-ts1.enc
}]

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 548.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `subscript' on input line 548.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `\zeta' on input line 548.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 548.


LaTeX Warning: Reference `def:bisim' on page 1 undefined on input line 579.


LaTeX Warning: Citation `vol2partII' on page 8 undefined on input line 588.


LaTeX Warning: Citation `vol3OQ1' on page 8 undefined on input line 593.


LaTeX Warning: Reference `def:qpi' on page 1 undefined on input line 596.


LaTeX Warning: Reference `def:pzeta' on page 1 undefined on input line 605.


LaTeX Warning: Reference `def:bisim' on page 1 undefined on input line 607.


LaTeX Warning: Reference `eq:euler' on page 8 undefined on input line 608.


LaTeX Warning: Reference `sec:lean' on page 1 undefined on input line 611.


LaTeX Warning: Reference `thm:unit-interval' on page 1 undefined on input line 
612.

[8]

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 618.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 618.


LaTeX Warning: Reference `def:qpi' on page 1 undefined on input line 645.


LaTeX Warning: Reference `def:qpi' on page 1 undefined on input line 646.


LaTeX Warning: Reference `thm:unit-interval' on page 1 undefined on input line 
670.

[9]

LaTeX Warning: Reference `thm:contract-k1' on page 1 undefined on input line 69
2.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 701.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `\ge' on input line 701.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 701.


Overfull \hbox (10.71352pt too wide) in paragraph at lines 707--709
[]\OT1/cmr/bx/n/12 Theorem 6.1 \OT1/cmr/m/n/12 (Con-tractibil-ity, gen-eral $\O
ML/cmm/m/it/12 k$\OT1/cmr/m/n/12 )\OT1/cmr/bx/n/12 . []\OT1/cmr/m/it/12 For eac
h $\OML/cmm/m/it/12 k \OMS/cmsy/m/n/12 ^^U \OT1/cmr/m/n/12 1$\OT1/cmr/m/it/12 ,
 the de-pen-dent sum $\OT1/cmr/m/n/12 ^^F[]\OML/cmm/m/it/12 P[]\OT1/cmr/m/n/12 
([])$

LaTeX Warning: Reference `thm:contract-k1' on page 1 undefined on input line 71
2.


LaTeX Warning: Reference `lem:pzeta-bisim' on page 1 undefined on input line 72
1.


LaTeX Warning: Reference `thm:unit-interval' on page 1 undefined on input line 
722.


LaTeX Warning: Reference `lem:analytic-k' on page 1 undefined on input line 735
.


LaTeX Warning: Reference `lem:analytic-k' on page 1 undefined on input line 736
.


LaTeX Warning: Reference `sec:lean' on page 1 undefined on input line 738.


Overfull \hbox (32.79968pt too wide) in paragraph at lines 736--749
[][]\OT1/cmtt/m/n/12 riemannZeta_two_eq_pi_pow []\OT1/cmr/m/n/12 and the para-m
et-ric [][]\OT1/cmtt/m/n/12 riemannZeta_two_pow_eq_pow_mul_bernoulli

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 751.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 751.

[10]

LaTeX Warning: Reference `sec:haskell' on page 1 undefined on input line 793.


LaTeX Warning: Reference `tab:numerics' on page 1 undefined on input line 796.

[11]
Overfull \hbox (2.26268pt too wide) in paragraph at lines 834--844
\OT1/cmr/m/n/12 All three are checked un-der [][]\OT1/cmtt/m/n/12 {-# OPTIONS -
-safe --cubical #-} []\OT1/cmr/m/n/12 with no [][]\OT1/cmtt/m/n/12 {-# REWRITE 
#-}

Overfull \hbox (52.93977pt too wide) in paragraph at lines 834--844
\OT1/cmr/m/n/12 place-holder for a def-i-ni-tion that will be sup-plied by the 
up-stream merge of [][]\OT1/cmtt/m/n/12 Cubical.HITs.CauchyReals[]\OT1/cmr/m/n/
12 ,

./papers/latex/oq1-cubical-zeta.tex:847: LaTeX Error: Unicode character ν (U+0
3BD)
               not set up for use with LaTeX.

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.847   \item the quotient \verb|ν
                                   Fb/~| as a HIT (replaced by an

Overfull \hbox (10.36842pt too wide) in paragraph at lines 847--849
[]\OT1/cmr/m/n/12 the quo-tient [][]\OT1/cmtt/m/n/12 Fb/~ []\OT1/cmr/m/n/12 as 
a HIT (re-placed by an in-stan-ti-a-tion of [][]\OT1/cmtt/m/n/12 Cubical.HITs.S
etQuotients
[12]

./papers/latex/oq1-cubical-zeta.tex:925: LaTeX Error: Invalid UTF-8 byte sequen
ce (�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.925 -- Final coalgebra of D_b × 
                                   (-)

./papers/latex/oq1-cubical-zeta.tex:934: LaTeX Error: Invalid UTF-8 byte sequen
ce (�\lst@EC�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.934 s ~ t = limAlpha s ≡ 
                             limAlpha t   -- where ≡ is the Cubical path type


./papers/latex/oq1-cubical-zeta.tex:934: LaTeX Error: Invalid UTF-8 byte sequen
ce (�\lst@EC�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.934 ...limAlpha s ≡ limAlpha t   -- where ≡ 
                                                  is the Cubical path type
[13]

./papers/latex/oq1-cubical-zeta.tex:937: LaTeX Error: Invalid UTF-8 byte sequen
ce (�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.937 νFb/
           ~ : Type

./papers/latex/oq1-cubical-zeta.tex:938: LaTeX Error: Invalid UTF-8 byte sequen
ce (�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.938 νFb/
           ~ = Stream Digit / _~_

./papers/latex/oq1-cubical-zeta.tex:940: LaTeX Error: Invalid UTF-8 byte sequen
ce (�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.940 -- Target Cauchy real for index k:  ζ(
                                             2k) / 2 ∈ [0,1]_{Rc}.

./papers/latex/oq1-cubical-zeta.tex:940: LaTeX Error: Invalid UTF-8 byte sequen
ce (�\lst@EC�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.940 ...Cauchy real for index k:  ζ(2k) / 2 ∈ 
                                                  [0,1]_{Rc}.

./papers/latex/oq1-cubical-zeta.tex:941: LaTeX Error: Invalid UTF-8 byte sequen
ce (�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.941 ρ 
         : (k : ℕ) -> Rc

./papers/latex/oq1-cubical-zeta.tex:941: LaTeX Error: Invalid UTF-8 byte sequen
ce (�\lst@EC�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.941 ρ : (k : ℕ)
                     -> Rc

./papers/latex/oq1-cubical-zeta.tex:942: LaTeX Error: Invalid UTF-8 byte sequen
ce (�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.942 ρ 
         k = halve (q · piPow 2k)   -- where q = qk k and piPow = π^{2k}

./papers/latex/oq1-cubical-zeta.tex:942: LaTeX Error: Invalid UTF-8 byte sequen
ce (�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.942 ρ k = halve (q · 
                         piPow 2k)   -- where q = qk k and piPow = π^{2k}

./papers/latex/oq1-cubical-zeta.tex:942: LaTeX Error: Invalid UTF-8 byte sequen
ce (�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.942 ...w 2k)   -- where q = qk k and piPow = π^
                                                  {2k}

./papers/latex/oq1-cubical-zeta.tex:946: LaTeX Error: Invalid UTF-8 byte sequen
ce (�\lst@EC�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.946 P-zeta : (k : ℕ)
                         -> νFb/~ -> Type

./papers/latex/oq1-cubical-zeta.tex:946: LaTeX Error: Invalid UTF-8 byte sequen
ce (�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.946 P-zeta : (k : ℕ) -> νFb/
                                 ~ -> Type

./papers/latex/oq1-cubical-zeta.tex:949: LaTeX Error: Invalid UTF-8 byte sequen
ce (�\lst@EC�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.949   (\s -> limAlpha s ≡ 
                              ρ k)            -- on representatives

./papers/latex/oq1-cubical-zeta.tex:949: LaTeX Error: Invalid UTF-8 byte sequen
ce (�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.949   (\s -> limAlpha s ≡ ρ 
                                 k)            -- on representatives

./papers/latex/oq1-cubical-zeta.tex:951: LaTeX Error: Invalid UTF-8 byte sequen
ce (�\lst@EC�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.951 ... (\i -> limAlpha (eq/-trace s t r i) ≡ 
                                                  ρ k))

./papers/latex/oq1-cubical-zeta.tex:951: LaTeX Error: Invalid UTF-8 byte sequen
ce (�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.951 ...i -> limAlpha (eq/-trace s t r i) ≡ ρ 
                                                  k))

./papers/latex/oq1-cubical-zeta.tex:954: LaTeX Error: Invalid UTF-8 byte sequen
ce (�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.954 contract-k1 : isContr (Σ 
                                νFb/~ (P-zeta 1))

./papers/latex/oq1-cubical-zeta.tex:954: LaTeX Error: Invalid UTF-8 byte sequen
ce (�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.954 contract-k1 : isContr (Σ νFb/
                                     ~ (P-zeta 1))

./papers/latex/oq1-cubical-zeta.tex:957: LaTeX Error: Invalid UTF-8 byte sequen
ce (�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.957     centre : Σ 
                      νFb/~ (P-zeta 1)

./papers/latex/oq1-cubical-zeta.tex:957: LaTeX Error: Invalid UTF-8 byte sequen
ce (�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.957     centre : Σ νFb/
                           ~ (P-zeta 1)

./papers/latex/oq1-cubical-zeta.tex:958: LaTeX Error: Invalid UTF-8 byte sequen
ce (�\lst@EC�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.958     centre = ([ s₁-
                           Dirichlet ] , euler-witness-k1)

./papers/latex/oq1-cubical-zeta.tex:959: LaTeX Error: Invalid UTF-8 byte sequen
ce (�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.959     uniqueness : (xp : Σ 
                                νFb/~ (P-zeta 1)) -> centre ≡ xp

./papers/latex/oq1-cubical-zeta.tex:959: LaTeX Error: Invalid UTF-8 byte sequen
ce (�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.959     uniqueness : (xp : Σ νFb/
                                     ~ (P-zeta 1)) -> centre ≡ xp

./papers/latex/oq1-cubical-zeta.tex:959: LaTeX Error: Invalid UTF-8 byte sequen
ce (�\lst@EC�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.959 ...xp : Σ νFb/~ (P-zeta 1)) -> centre ≡ 
                                                  xp

./papers/latex/oq1-cubical-zeta.tex:961: LaTeX Error: Invalid UTF-8 byte sequen
ce (�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.961 ...- via the unit-interval equivalence νFb/
                                                  ~ ≃ [0,1]_{Rc}

./papers/latex/oq1-cubical-zeta.tex:961: LaTeX Error: Invalid UTF-8 byte sequen
ce (�\lst@EC�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.961 ...the unit-interval equivalence νFb/~ ≃ 
                                                  [0,1]_{Rc}

./papers/latex/oq1-cubical-zeta.tex:962: LaTeX Error: Invalid UTF-8 byte sequen
ce (�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.962 ...tr-isProp on the singleton fibre over ρ 
                                                  1

LaTeX Warning: Reference `thm:three-pres' on page 1 undefined on input line 970
.


Overfull \hbox (42.55966pt too wide) in paragraph at lines 975--982
\OT1/cmr/m/n/12 merge lands, our de-vel-op-ment is in-tended for di-rect sub-mi
s-sion as [][]\OT1/cmtt/m/n/12 Cubical/HITs/CoalgebraicZeta/[]\OT1/cmr/m/n/12 .
 

LaTeX Warning: Reference `thm:contract-k1' on page 1 undefined on input line 98
9.

[14]

./papers/latex/oq1-cubical-zeta.tex:1015: LaTeX Error: Invalid UTF-8 byte seque
nce (�\lst@EC�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.1015 ... target value zeta(2)/2 = pi^2 / 12 ∈ 
                                                  ℝ. -/

./papers/latex/oq1-cubical-zeta.tex:1015: LaTeX Error: Invalid UTF-8 byte seque
nce (�\lst@EC�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.1015 ...get value zeta(2)/2 = pi^2 / 12 ∈ ℝ.
                                                   -/

./papers/latex/oq1-cubical-zeta.tex:1016: LaTeX Error: Invalid UTF-8 byte seque
nce (�\lst@EC�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.1016 def zetaTwoOverTwo : ℝ 
                                := Real.pi ^ 2 / 12

./papers/latex/oq1-cubical-zeta.tex:1018: LaTeX Error: Invalid UTF-8 byte seque
nce (�\lst@EC�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.1018 theorem zetaTwoOverTwo_nonneg : 0 ≤ 
                                             zetaTwoOverTwo := by

./papers/latex/oq1-cubical-zeta.tex:1021: LaTeX Error: Invalid UTF-8 byte seque
nce (�\lst@EC�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.1021 /-- pi^2 / 12 ≤ 
                         1, since pi^2 ≤ 12 (numerically pi^2 ≈ 9.87). -/

./papers/latex/oq1-cubical-zeta.tex:1021: LaTeX Error: Invalid UTF-8 byte seque
nce (�\lst@EC�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.1021 /-- pi^2 / 12 ≤ 1, since pi^2 ≤ 
                                           12 (numerically pi^2 ≈ 9.87). -/

./papers/latex/oq1-cubical-zeta.tex:1021: LaTeX Error: Invalid UTF-8 byte seque
nce (�\lst@EC�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.1021 ...since pi^2 ≤ 12 (numerically pi^2 ≈ 
                                                  9.87). -/

./papers/latex/oq1-cubical-zeta.tex:1022: LaTeX Error: Invalid UTF-8 byte seque
nce (�\lst@EC�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.1022 ...aTwoOverTwo_le_one : zetaTwoOverTwo ≤ 
                                                  1 := by

./papers/latex/oq1-cubical-zeta.tex:1029: LaTeX Error: Invalid UTF-8 byte seque
nce (�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.1029 the Cubical Agda statement isContr (Σ 
                                              x : νFb/~ , P_{ζ(2)}(x))

./papers/latex/oq1-cubical-zeta.tex:1029: LaTeX Error: Invalid UTF-8 byte seque
nce (�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.1029 ...cal Agda statement isContr (Σ x : νFb/
                                                  ~ , P_{ζ(2)}(x))

./papers/latex/oq1-cubical-zeta.tex:1029: LaTeX Error: Invalid UTF-8 byte seque
nce (�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.1029 ...tatement isContr (Σ x : νFb/~ , P_{ζ(
                                                  2)}(x))

./papers/latex/oq1-cubical-zeta.tex:1032: LaTeX Error: Invalid UTF-8 byte seque
nce (�\lst@EC�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.1032     ∃!
                r : ℝ, r = zetaTwoOverTwo ∧ 0 ≤ r ∧ r ≤ 1 := by

./papers/latex/oq1-cubical-zeta.tex:1032: LaTeX Error: Invalid UTF-8 byte seque
nce (�\lst@EC�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.1032     ∃! r : ℝ,
                         r = zetaTwoOverTwo ∧ 0 ≤ r ∧ r ≤ 1 := by

./papers/latex/oq1-cubical-zeta.tex:1032: LaTeX Error: Invalid UTF-8 byte seque
nce (�\lst@EC�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.1032     ∃! r : ℝ, r = zetaTwoOverTwo ∧ 
                                                0 ≤ r ∧ r ≤ 1 := by

./papers/latex/oq1-cubical-zeta.tex:1032: LaTeX Error: Invalid UTF-8 byte seque
nce (�\lst@EC�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.1032 ...! r : ℝ, r = zetaTwoOverTwo ∧ 0 ≤ 
                                                  r ∧ r ≤ 1 := by

./papers/latex/oq1-cubical-zeta.tex:1032: LaTeX Error: Invalid UTF-8 byte seque
nce (�\lst@EC�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.1032 ...ℝ, r = zetaTwoOverTwo ∧ 0 ≤ r ∧ 
                                                  r ≤ 1 := by

./papers/latex/oq1-cubical-zeta.tex:1032: LaTeX Error: Invalid UTF-8 byte seque
nce (�\lst@EC�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.1032 ... = zetaTwoOverTwo ∧ 0 ≤ r ∧ r ≤ 
                                                  1 := by

./papers/latex/oq1-cubical-zeta.tex:1033: LaTeX Error: Invalid UTF-8 byte seque
nce (�\lst@EC�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.1033   refine ⟨zetaTwoOverTwo,
                                  

./papers/latex/oq1-cubical-zeta.tex:1034: LaTeX Error: Invalid UTF-8 byte seque
nce (�\lst@EC�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.1034     ⟨rfl,
                   zetaTwoOverTwo_nonneg, zetaTwoOverTwo_le_one⟩, ?_⟩

./papers/latex/oq1-cubical-zeta.tex:1034: LaTeX Error: Invalid UTF-8 byte seque
nce (�\lst@EC�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.1034 ...verTwo_nonneg, zetaTwoOverTwo_le_one⟩,
                                                   ?_⟩

./papers/latex/oq1-cubical-zeta.tex:1034: LaTeX Error: Invalid UTF-8 byte seque
nce (�\lst@EC�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.1034 ..._nonneg, zetaTwoOverTwo_le_one⟩, ?_⟩
                                                  

./papers/latex/oq1-cubical-zeta.tex:1035: LaTeX Error: Invalid UTF-8 byte seque
nce (�\lst@EC�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.1035   rintro r ⟨hr,
                         _, _⟩; exact hr

./papers/latex/oq1-cubical-zeta.tex:1035: LaTeX Error: Invalid UTF-8 byte seque
nce (�\lst@EC�\lst@EC�).

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.1035   rintro r ⟨hr, _, _⟩;
                                  exact hr

LaTeX Warning: Reference `thm:contract-k1' on page 1 undefined on input line 10
40.

[15]

LaTeX Warning: Reference `tab:numerics' on page 1 undefined on input line 1061.



LaTeX Warning: Reference `sec:haskell-props' on page 1 undefined on input line 
1076.


LaTeX Warning: Reference `tab:numerics' on page 1 undefined on input line 1091.



LaTeX Warning: Reference `sec:agda' on page 1 undefined on input line 1105.


Overfull \hbox (63.6987pt too wide) in paragraph at lines 1104--1107
\OT1/cmr/m/n/12 We now sketch how each bound-ary pos-tu-late \OT1/cmr/bx/n/12 (
B1)\OT1/cmr/m/n/12 --\OT1/cmr/bx/n/12 (B4) \OT1/cmr/m/n/12 of [] is closed once
 [][]\OT1/cmtt/m/n/12 Cubical.HITs.CauchyReals
[16]

LaTeX Warning: Reference `def:bisim' on page 1 undefined on input line 1114.


./papers/latex/oq1-cubical-zeta.tex:1122: LaTeX Error: Unicode character ν (U+
03BD)
               not set up for use with LaTeX.

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.1122 resulting type \verb|ν
                              Fb/~| is automatically a set (the

LaTeX Warning: Reference `lem:pzeta-bisim' on page 1 undefined on input line 11
31.


LaTeX Warning: Reference `thm:contract-k1' on page 1 undefined on input line 11
37.


Overfull \hbox (15.9073pt too wide) in paragraph at lines 1136--1144
\OT1/cmr/m/n/12 lence. The fi-nal term type-checks by the stan-dard [][]\OT1/cm
tt/m/n/12 Cubical.Foundations.Equiv.isContrEquiv

LaTeX Warning: Citation `mortbergvezzosi2019' on page 17 undefined on input lin
e 1159.


LaTeX Warning: Citation `itp2025containers' on page 17 undefined on input line 
1165.


LaTeX Warning: Citation `itp2025containers' on page 17 undefined on input line 
1170.


LaTeX Warning: Citation `booij2020' on page 17 undefined on input line 1173.


LaTeX Warning: Citation `boundaryFilling2024' on page 17 undefined on input lin
e 1179.


LaTeX Warning: Citation `boundaryFilling2024' on page 17 undefined on input lin
e 1182.

[17]

LaTeX Warning: Citation `mathlibZeta' on page 18 undefined on input line 1186.


Overfull \hbox (16.78813pt too wide) in paragraph at lines 1186--1190
 []\OT1/cmr/bx/n/12 Mathlib's Num-berThe-ory.LSeries.RiemannZeta.[] \OT1/cmr/m/
n/12 [[]] pro-vides the an-a-lytic in-put $\OML/cmm/m/it/12 ^^P\OT1/cmr/m/n/12 
(2\OML/cmm/m/it/12 k\OT1/cmr/m/n/12 ) =

LaTeX Warning: Citation `vol3OQ1' on page 18 undefined on input line 1192.


LaTeX Warning: Citation `vol2partII' on page 18 undefined on input line 1203.


LaTeX Warning: Citation `agdacubicalstyle' on page 18 undefined on input line 1
212.


LaTeX Warning: Reference `sec:k-general' on page 1 undefined on input line 1225
.


LaTeX Warning: Citation `apery1979irrationalite' on page 18 undefined on input 
line 1238.


LaTeX Warning: Reference `eq:bernRec' on page 18 undefined on input line 1244.

[18]

LaTeX Warning: Reference `sec:lean' on page 1 undefined on input line 1263.


LaTeX Warning: Reference `sec:haskell' on page 1 undefined on input line 1264.


LaTeX Warning: Reference `sec:agda' on page 1 undefined on input line 1280.


Overfull \hbox (102.03763pt too wide) in paragraph at lines 1287--1292
[]\OT1/cmr/m/n/12 The de-vel-op-ment is in-tended for up-stream sub-mis-sion to
 [][]\OT1/cmtt/m/n/12 agda/cubical []\OT1/cmr/m/n/12 as [][]\OT1/cmtt/m/n/12 Cu
bical/HITs/CoalgebraicZeta/
[19]
Underfull \hbox (badness 4001) in paragraph at lines 1381--1386
\OT1/cmr/m/it/12 berThe-ory.ZetaValues. \OT1/cmr/m/n/12 GitHub com-mit \OT1/cmt
t/m/n/12 leanprover-community/mathlib4@master

Underfull \hbox (badness 2126) in paragraph at lines 1381--1386
\OT1/cmr/m/n/12 as of 2026-04-01. Doc-u-men-ta-tion: []$\OT1/cmtt/m/n/12 https 
: / / leanprover-[]community . github . io /
[20] [21] (/tmp/oq1-latex-review-pdf-force/oq1-cubical-zeta.aux)

LaTeX Warning: There were undefined references.


LaTeX Warning: Label(s) may have changed. Rerun to get cross-references right.


Package rerunfilecheck Warning: File `oq1-cubical-zeta.out' has changed.
(rerunfilecheck)                Rerun to get outlines right
(rerunfilecheck)                or use package `bookmark'.

 )
(see the transcript file for additional information)</usr/local/texlive/2026/te
xmf-dist/fonts/type1/public/amsfonts/cm/cmbx10.pfb></usr/local/texlive/2026/tex
mf-dist/fonts/type1/public/amsfonts/cm/cmbx12.pfb></usr/local/texlive/2026/texm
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
cm-super/sfrm1200.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/cm
-super/sftt1200.pfb>
Output written on /tmp/oq1-latex-review-pdf-force/oq1-cubical-zeta.pdf (21 page
s, 404385 bytes).
Transcript written on /tmp/oq1-latex-review-pdf-force/oq1-cubical-zeta.log.

exec
/usr/local/bin/zsh -lc 'rg -n "''^'"\\./papers/latex/oq1-cubical-zeta\\.tex:[0-9]+: LaTeX Error|"'^l'"\\.[0-9]+\" /tmp/oq1-latex-review-pdf-force/oq1-cubical-zeta.log" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
1149:./papers/latex/oq1-cubical-zeta.tex:847: LaTeX Error: Unicode character ν (U+0
1157:l.847   \item the quotient \verb|ν
1173:./papers/latex/oq1-cubical-zeta.tex:925: LaTeX Error: Invalid UTF-8 byte sequen
1180:l.925 -- Final coalgebra of D_b × 
1189:./papers/latex/oq1-cubical-zeta.tex:934: LaTeX Error: Invalid UTF-8 byte sequen
1196:l.934 s ~ t = limAlpha s ≡ 
1206:./papers/latex/oq1-cubical-zeta.tex:934: LaTeX Error: Invalid UTF-8 byte sequen
1213:l.934 ...limAlpha s ≡ limAlpha t   -- where ≡ 
1223:./papers/latex/oq1-cubical-zeta.tex:937: LaTeX Error: Invalid UTF-8 byte sequen
1230:l.937 νFb/
1239:./papers/latex/oq1-cubical-zeta.tex:938: LaTeX Error: Invalid UTF-8 byte sequen
1246:l.938 νFb/
1255:./papers/latex/oq1-cubical-zeta.tex:940: LaTeX Error: Invalid UTF-8 byte sequen
1262:l.940 -- Target Cauchy real for index k:  ζ(
1271:./papers/latex/oq1-cubical-zeta.tex:940: LaTeX Error: Invalid UTF-8 byte sequen
1278:l.940 ...Cauchy real for index k:  ζ(2k) / 2 ∈ 
1287:./papers/latex/oq1-cubical-zeta.tex:941: LaTeX Error: Invalid UTF-8 byte sequen
1294:l.941 ρ 
1303:./papers/latex/oq1-cubical-zeta.tex:941: LaTeX Error: Invalid UTF-8 byte sequen
1310:l.941 ρ : (k : ℕ)
1319:./papers/latex/oq1-cubical-zeta.tex:942: LaTeX Error: Invalid UTF-8 byte sequen
1326:l.942 ρ 
1335:./papers/latex/oq1-cubical-zeta.tex:942: LaTeX Error: Invalid UTF-8 byte sequen
1342:l.942 ρ k = halve (q · 
1351:./papers/latex/oq1-cubical-zeta.tex:942: LaTeX Error: Invalid UTF-8 byte sequen
1358:l.942 ...w 2k)   -- where q = qk k and piPow = π^
1367:./papers/latex/oq1-cubical-zeta.tex:946: LaTeX Error: Invalid UTF-8 byte sequen
1374:l.946 P-zeta : (k : ℕ)
1383:./papers/latex/oq1-cubical-zeta.tex:946: LaTeX Error: Invalid UTF-8 byte sequen
1390:l.946 P-zeta : (k : ℕ) -> νFb/
1399:./papers/latex/oq1-cubical-zeta.tex:949: LaTeX Error: Invalid UTF-8 byte sequen
1406:l.949   (\s -> limAlpha s ≡ 
1415:./papers/latex/oq1-cubical-zeta.tex:949: LaTeX Error: Invalid UTF-8 byte sequen
1422:l.949   (\s -> limAlpha s ≡ ρ 
1431:./papers/latex/oq1-cubical-zeta.tex:951: LaTeX Error: Invalid UTF-8 byte sequen
1438:l.951 ... (\i -> limAlpha (eq/-trace s t r i) ≡ 
1447:./papers/latex/oq1-cubical-zeta.tex:951: LaTeX Error: Invalid UTF-8 byte sequen
1454:l.951 ...i -> limAlpha (eq/-trace s t r i) ≡ ρ 
1463:./papers/latex/oq1-cubical-zeta.tex:954: LaTeX Error: Invalid UTF-8 byte sequen
1470:l.954 contract-k1 : isContr (Σ 
1479:./papers/latex/oq1-cubical-zeta.tex:954: LaTeX Error: Invalid UTF-8 byte sequen
1486:l.954 contract-k1 : isContr (Σ νFb/
1495:./papers/latex/oq1-cubical-zeta.tex:957: LaTeX Error: Invalid UTF-8 byte sequen
1502:l.957     centre : Σ 
1511:./papers/latex/oq1-cubical-zeta.tex:957: LaTeX Error: Invalid UTF-8 byte sequen
1518:l.957     centre : Σ νFb/
1527:./papers/latex/oq1-cubical-zeta.tex:958: LaTeX Error: Invalid UTF-8 byte sequen
1534:l.958     centre = ([ s₁-
1543:./papers/latex/oq1-cubical-zeta.tex:959: LaTeX Error: Invalid UTF-8 byte sequen
1550:l.959     uniqueness : (xp : Σ 
1559:./papers/latex/oq1-cubical-zeta.tex:959: LaTeX Error: Invalid UTF-8 byte sequen
1566:l.959     uniqueness : (xp : Σ νFb/
1575:./papers/latex/oq1-cubical-zeta.tex:959: LaTeX Error: Invalid UTF-8 byte sequen
1582:l.959 ...xp : Σ νFb/~ (P-zeta 1)) -> centre ≡ 
1591:./papers/latex/oq1-cubical-zeta.tex:961: LaTeX Error: Invalid UTF-8 byte sequen
1598:l.961 ...- via the unit-interval equivalence νFb/
1607:./papers/latex/oq1-cubical-zeta.tex:961: LaTeX Error: Invalid UTF-8 byte sequen
1614:l.961 ...the unit-interval equivalence νFb/~ ≃ 
1623:./papers/latex/oq1-cubical-zeta.tex:962: LaTeX Error: Invalid UTF-8 byte sequen
1630:l.962 ...tr-isProp on the singleton fibre over ρ 
1655:./papers/latex/oq1-cubical-zeta.tex:1015: LaTeX Error: Invalid UTF-8 byte seque
1662:l.1015 ... target value zeta(2)/2 = pi^2 / 12 ∈ 
1671:./papers/latex/oq1-cubical-zeta.tex:1015: LaTeX Error: Invalid UTF-8 byte seque
1678:l.1015 ...get value zeta(2)/2 = pi^2 / 12 ∈ ℝ.
1687:./papers/latex/oq1-cubical-zeta.tex:1016: LaTeX Error: Invalid UTF-8 byte seque
1694:l.1016 def zetaTwoOverTwo : ℝ 
1703:./papers/latex/oq1-cubical-zeta.tex:1018: LaTeX Error: Invalid UTF-8 byte seque
1710:l.1018 theorem zetaTwoOverTwo_nonneg : 0 ≤ 
1719:./papers/latex/oq1-cubical-zeta.tex:1021: LaTeX Error: Invalid UTF-8 byte seque
1726:l.1021 /-- pi^2 / 12 ≤ 
1735:./papers/latex/oq1-cubical-zeta.tex:1021: LaTeX Error: Invalid UTF-8 byte seque
1742:l.1021 /-- pi^2 / 12 ≤ 1, since pi^2 ≤ 
1751:./papers/latex/oq1-cubical-zeta.tex:1021: LaTeX Error: Invalid UTF-8 byte seque
1758:l.1021 ...since pi^2 ≤ 12 (numerically pi^2 ≈ 
1767:./papers/latex/oq1-cubical-zeta.tex:1022: LaTeX Error: Invalid UTF-8 byte seque
1774:l.1022 ...aTwoOverTwo_le_one : zetaTwoOverTwo ≤ 
1783:./papers/latex/oq1-cubical-zeta.tex:1029: LaTeX Error: Invalid UTF-8 byte seque
1790:l.1029 the Cubical Agda statement isContr (Σ 
1799:./papers/latex/oq1-cubical-zeta.tex:1029: LaTeX Error: Invalid UTF-8 byte seque
1806:l.1029 ...cal Agda statement isContr (Σ x : νFb/
1815:./papers/latex/oq1-cubical-zeta.tex:1029: LaTeX Error: Invalid UTF-8 byte seque
1822:l.1029 ...tatement isContr (Σ x : νFb/~ , P_{ζ(
1831:./papers/latex/oq1-cubical-zeta.tex:1032: LaTeX Error: Invalid UTF-8 byte seque
1838:l.1032     ∃!
1847:./papers/latex/oq1-cubical-zeta.tex:1032: LaTeX Error: Invalid UTF-8 byte seque
1854:l.1032     ∃! r : ℝ,
1863:./papers/latex/oq1-cubical-zeta.tex:1032: LaTeX Error: Invalid UTF-8 byte seque
1870:l.1032     ∃! r : ℝ, r = zetaTwoOverTwo ∧ 
1879:./papers/latex/oq1-cubical-zeta.tex:1032: LaTeX Error: Invalid UTF-8 byte seque
1886:l.1032 ...! r : ℝ, r = zetaTwoOverTwo ∧ 0 ≤ 
1895:./papers/latex/oq1-cubical-zeta.tex:1032: LaTeX Error: Invalid UTF-8 byte seque
1902:l.1032 ...ℝ, r = zetaTwoOverTwo ∧ 0 ≤ r ∧ 
1911:./papers/latex/oq1-cubical-zeta.tex:1032: LaTeX Error: Invalid UTF-8 byte seque
1918:l.1032 ... = zetaTwoOverTwo ∧ 0 ≤ r ∧ r ≤ 
1927:./papers/latex/oq1-cubical-zeta.tex:1033: LaTeX Error: Invalid UTF-8 byte seque
1934:l.1033   refine ⟨zetaTwoOverTwo,
1943:./papers/latex/oq1-cubical-zeta.tex:1034: LaTeX Error: Invalid UTF-8 byte seque
1950:l.1034     ⟨rfl,
1959:./papers/latex/oq1-cubical-zeta.tex:1034: LaTeX Error: Invalid UTF-8 byte seque
1966:l.1034 ...verTwo_nonneg, zetaTwoOverTwo_le_one⟩,
1975:./papers/latex/oq1-cubical-zeta.tex:1034: LaTeX Error: Invalid UTF-8 byte seque
1982:l.1034 ..._nonneg, zetaTwoOverTwo_le_one⟩, ?_⟩
1991:./papers/latex/oq1-cubical-zeta.tex:1035: LaTeX Error: Invalid UTF-8 byte seque
1998:l.1035   rintro r ⟨hr,
2007:./papers/latex/oq1-cubical-zeta.tex:1035: LaTeX Error: Invalid UTF-8 byte seque
2014:l.1035   rintro r ⟨hr, _, _⟩;
2054:./papers/latex/oq1-cubical-zeta.tex:1122: LaTeX Error: Unicode character ν (U+
2062:l.1122 resulting type \verb|ν

codex
Findings from compiling with `pdflatex` and `lualatex`:

1. `papers/latex/oq1-cubical-zeta.tex:847`, `925-962`, `1015-1035`, `1122` - Unicode symbols in `\verb` / `lstlisting` break `pdflatex`; LuaLaTeX completes but drops glyphs from Latin Modern Mono. Symbols include `ν`, `≡`, `ζ`, `∈`, `ρ`, `ℕ`, `π`, `Σ`, `₁`, `≃`, `ℝ`, `≤`, `≈`, `∃`, `∧`, `⟨`, `⟩`, `×`, `·`.
   Fix: either make the snippets ASCII, or configure `listings` with `literate` mappings and replace inline Unicode `\verb|νFb/~|` with `\lstinline|νFb/~|` or `\texttt{\(\nu\)Fb/\textasciitilde}`.

2. `papers/latex/oq1-cubical-zeta.tex:16`, `65` - `everypage` is legacy and warns under current LaTeX.
   Fix: remove `\usepackage{everypage}` and replace `\AddEverypageHook{...}` with `\AddToHook{shipout/background}{...}`.

3. `papers/latex/oq1-cubical-zeta.tex:397`, `439`, `548`, `618`, `701`, `751` - math in section/subsection titles causes `hyperref` PDF bookmark warnings.
   Fix: wrap titles with `\texorpdfstring`, e.g. `\subsection{The Euler coefficients \texorpdfstring{$q_k$}{qk}}`.

4. `papers/latex/oq1-cubical-zeta.tex:1049`, `1076` - `sec:haskell-props` is attached to the same section as `sec:haskell`, so `\Cref{sec:haskell-props}` does not identify a distinct Properties subsection.
   Fix: either change line 1076 to `\Cref{sec:haskell}` or move `\label{sec:haskell-props}` to a real `Properties.hs` subsection/paragraph.

5. Overfull boxes remain at `707-709`, `736-749`, `834-844`, `847-849`, `855-863`, `975-982`, `1104-1107`, `1136-1144`, `1186-1190`, `1287-1292`.
   Fix: move long theorem statements to display math, and replace long inline `\verb` identifiers/paths with breakable `\path{...}`, `\texttt{...\allowbreak...}`, or displayed listings. For `1186-1190`, shorten the paragraph heading to `\paragraph{Mathlib.}` and put the long module path in the body.

6. Underfull boxes at `1381-1386` come from the long Mathlib URL in the bibliography.
   Fix: remove the escaped underscore inside `\url{...}` and allow better URL breaking, e.g. set `\Urlmuskip=0mu plus 2mu` before the bibliography.

No unresolved citations or ordinary `\Cref` targets remained after the successful LuaLaTeX rerun; the hard blockers are Unicode/code rendering and the remaining box/bookmark warnings.

VERDICT: NEEDS_FIX
2026-05-06T03:14:02.162974Z ERROR codex_core::session: failed to record rollout items: thread 019dfb44-eed4-74a1-824d-d7770a11d64a not found
tokens used
199,852
Findings from compiling with `pdflatex` and `lualatex`:

1. `papers/latex/oq1-cubical-zeta.tex:847`, `925-962`, `1015-1035`, `1122` - Unicode symbols in `\verb` / `lstlisting` break `pdflatex`; LuaLaTeX completes but drops glyphs from Latin Modern Mono. Symbols include `ν`, `≡`, `ζ`, `∈`, `ρ`, `ℕ`, `π`, `Σ`, `₁`, `≃`, `ℝ`, `≤`, `≈`, `∃`, `∧`, `⟨`, `⟩`, `×`, `·`.
   Fix: either make the snippets ASCII, or configure `listings` with `literate` mappings and replace inline Unicode `\verb|νFb/~|` with `\lstinline|νFb/~|` or `\texttt{\(\nu\)Fb/\textasciitilde}`.

2. `papers/latex/oq1-cubical-zeta.tex:16`, `65` - `everypage` is legacy and warns under current LaTeX.
   Fix: remove `\usepackage{everypage}` and replace `\AddEverypageHook{...}` with `\AddToHook{shipout/background}{...}`.

3. `papers/latex/oq1-cubical-zeta.tex:397`, `439`, `548`, `618`, `701`, `751` - math in section/subsection titles causes `hyperref` PDF bookmark warnings.
   Fix: wrap titles with `\texorpdfstring`, e.g. `\subsection{The Euler coefficients \texorpdfstring{$q_k$}{qk}}`.

4. `papers/latex/oq1-cubical-zeta.tex:1049`, `1076` - `sec:haskell-props` is attached to the same section as `sec:haskell`, so `\Cref{sec:haskell-props}` does not identify a distinct Properties subsection.
   Fix: either change line 1076 to `\Cref{sec:haskell}` or move `\label{sec:haskell-props}` to a real `Properties.hs` subsection/paragraph.

5. Overfull boxes remain at `707-709`, `736-749`, `834-844`, `847-849`, `855-863`, `975-982`, `1104-1107`, `1136-1144`, `1186-1190`, `1287-1292`.
   Fix: move long theorem statements to display math, and replace long inline `\verb` identifiers/paths with breakable `\path{...}`, `\texttt{...\allowbreak...}`, or displayed listings. For `1186-1190`, shorten the paragraph heading to `\paragraph{Mathlib.}` and put the long module path in the body.

6. Underfull boxes at `1381-1386` come from the long Mathlib URL in the bibliography.
   Fix: remove the escaped underscore inside `\url{...}` and allow better URL breaking, e.g. set `\Urlmuskip=0mu plus 2mu` before the bibliography.

No unresolved citations or ordinary `\Cref` targets remained after the successful LuaLaTeX rerun; the hard blockers are Unicode/code rendering and the remaining box/bookmark warnings.

VERDICT: NEEDS_FIX
