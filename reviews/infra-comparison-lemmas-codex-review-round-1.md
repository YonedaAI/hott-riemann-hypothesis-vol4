---
reviewer: codex (OpenAI)
type: formatting
paper: infra-comparison-lemmas
round: 1
date: 2026-05-06T03:05:01Z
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
session id: 019dfb3e-fbde-7683-b804-a0a5ea60485d
--------
user
Review papers/latex/infra-comparison-lemmas.tex for LaTeX formatting issues: compilation errors, missing packages, broken references, inconsistent styling, overfull/underfull boxes, spacing problems. List all issues with line numbers and concrete fixes. End your response with a VERDICT line — exactly one of: VERDICT: PASS (no issues remain) or VERDICT: NEEDS_FIX (issues listed above must be fixed).
codex
I’ll review the target TeX file directly and check the local build context so the findings are grounded in actual line numbers and package/reference setup.
exec
/usr/local/bin/zsh -lc "pwd && rg --files | rg '("'^papers/latex/infra-comparison-lemmas'"\\.tex"'$|(''^|/)Makefile$|latexmkrc|'"\\.sty"'$|'"\\.cls"'$|'"\\.bib"'$|main'"\\.tex|root\\.tex|preamble|macros)'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
papers/latex/infra-comparison-lemmas.tex

exec
/usr/local/bin/zsh -lc 'nl -ba papers/latex/infra-comparison-lemmas.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
     1	\documentclass[12pt]{article}
     2	
     3	% Core math
     4	\usepackage{amsmath, amssymb, amsthm}
     5	
     6	% Diagrams
     7	\usepackage{tikz-cd}
     8	\usepackage{tikz}
     9	
    10	% References
    11	\usepackage{hyperref}
    12	\usepackage{cleveref}
    13	
    14	% Graphics
    15	\usepackage{graphicx}
    16	
    17	% Page layout
    18	\usepackage[margin=1in]{geometry}
    19	
    20	% GrokRxiv sidebar
    21	\usepackage{everypage}
    22	\usepackage{xcolor}
    23	
    24	% List customization
    25	\usepackage{enumitem}
    26	
    27	% Listings for Lean snippets
    28	\usepackage{listings}
    29	\lstdefinelanguage{Lean}{
    30	  morekeywords={theorem,lemma,def,structure,class,instance,inductive,
    31	    coinductive,abbrev,namespace,end,open,import,variable,variables,
    32	    section,let,fun,match,with,where,by,do,if,then,else,have,
    33	    show,exact,intro,intros,apply,refine,calc,rw,simp,sorry,axiom,
    34	    Type,Prop,Sort,True,False,Iff,not,and,or,forall,exists},
    35	  sensitive=true,
    36	  morecomment=[l]{--},
    37	  morecomment=[s]{/-}{-/},
    38	  morestring=[b]"
    39	}
    40	\lstset{
    41	  basicstyle=\ttfamily\small,
    42	  keywordstyle=\bfseries\color{blue!60!black},
    43	  commentstyle=\itshape\color{green!50!black},
    44	  stringstyle=\color{red!60!black},
    45	  showstringspaces=false,
    46	  breaklines=true,
    47	  frame=single,
    48	  framerule=0.3pt,
    49	  framesep=4pt,
    50	  xleftmargin=8pt,
    51	  xrightmargin=4pt
    52	}
    53	
    54	% Theorem environments
    55	\newtheorem{theorem}{Theorem}[section]
    56	\newtheorem{proposition}[theorem]{Proposition}
    57	\newtheorem{lemma}[theorem]{Lemma}
    58	\newtheorem{corollary}[theorem]{Corollary}
    59	\theoremstyle{definition}
    60	\newtheorem{definition}[theorem]{Definition}
    61	\newtheorem{example}[theorem]{Example}
    62	\theoremstyle{remark}
    63	\newtheorem{remark}[theorem]{Remark}
    64	\newtheorem{conjecture}[theorem]{Conjecture}
    65	
    66	% GrokRxiv sidebar
    67	\definecolor{grokgray}{RGB}{110,110,110}
    68	\AddEverypageHook{%
    69	  \ifnum\value{page}=1
    70	    \begin{tikzpicture}[remember picture, overlay]
    71	      \node[
    72	        rotate=90,
    73	        anchor=south,
    74	        font=\Large\sffamily\bfseries\color{grokgray},
    75	        inner sep=0pt
    76	      ] at ([xshift=38pt, yshift=0.52\paperheight]current page.south west)
    77	      {GrokRxiv:2026.05.infra-comparison-lemmas\quad
    78	       [\,math.LO\,]\quad
    79	       05 May 2026};
    80	    \end{tikzpicture}
    81	  \fi
    82	}
    83	
    84	\title{Cross-Cutting Infrastructure III \\
    85	       The Comparison Lemma Library: \\
    86	       From Theorem A to a Stable Citation API}
    87	
    88	\author{Matthew Long \\
    89	\textit{The YonedaAI Collaboration} \\
    90	\textit{YonedaAI Research Collective} \\
    91	Chicago, IL \\
    92	\texttt{research@yonedaai.com} $\cdot$ \url{https://yonedaai.com}}
    93	
    94	\date{05 May 2026}
    95	
    96	\begin{document}
    97	\maketitle
    98	
    99	\begin{abstract}
   100	This paper is the third of Volume IV's three cross-cutting
   101	infrastructure deliverables for the HoTT--Riemann Hypothesis
   102	programme. Volume III's foundational comparison paper proved
   103	\emph{Theorem A} --- the forward direction of a ZFC$\leftrightarrow$HoTT
   104	transfer principle for $\zeta$-free first-order field-language
   105	sentences --- at the HoTT-informal level, with a single
   106	codex-repaired tautology in the accompanying Lean stub. The
   107	remainder of Volume III sat on top of this result without ever
   108	formalising it: the OQ1 paper cites Theorem~A as background
   109	context, the OQ5 paper does the same in its Section~7, but
   110	neither downstream paper actually depends on a machine-checked
   111	artefact, because no machine-checked artefact exists.
   112	
   113	Volume~IV's remit is to fix that. We construct
   114	\texttt{InfraComparisonLemmas.lean}, a Lean~4 / Mathlib library
   115	that exposes Theorem~A and a small family of corollaries as
   116	named theorems behind a stable interface, so that the OQ1 and
   117	OQ5 Volume~IV papers can write \emph{``by Theorem~A''} and have
   118	that phrase resolve to a real \verb|theorem| declaration. The
   119	library is parameterised over an
   120	\emph{interpretation functor}
   121	$I : \mathrm{ZFCStruct} \to \mathrm{HoTTStruct}$, exposed
   122	abstractly as a Lean type class so that any concrete choice
   123	(the proxy identity-on-Mathlib-types interpretation, or a
   124	future genuinely cubical one) plugs in without changing the
   125	downstream citation API.
   126	
   127	We prove the forward direction in full inside Lean, modulo two
   128	explicit axioms (\texttt{InterpretationFunctor.preserves\_field\_axioms} and
   129	\texttt{InterpretationFunctor.preserves\_first\_order}), each of which is
   130	discharged by \verb|rfl| in the proxy interpretation but is left
   131	as a hypothesis on every external citation. The reverse
   132	direction --- Volume~III's Conjecture~C --- requires constructive
   133	model theory, internal Henkin completeness, sheaf-semantic
   134	transfer, and a non-trivial cubical analytic continuation
   135	library; we explicitly defer it to Volume~V and document
   136	exactly which infrastructure must be built to attempt it.
   137	
   138	The deliverable is a library \texttt{InfraComparisonLemmas} that
   139	exposes nine named theorems on a stable interface; an interface
   140	contract specifying what \emph{``by Theorem~A''} means for
   141	downstream citations; and a Haskell prototype, ported from
   142	Volume~III's \texttt{Comparison.hs}, that exercises the same
   143	interface on a finite-domain test suite.
   144	\end{abstract}
   145	
   146	\tableofcontents
   147	\bigskip
   148	
   149	\section{Introduction}
   150	\label{sec:intro}
   151	
   152	\subsection{The role of infrastructure papers in Volume IV}
   153	
   154	Volume~IV of the HoTT--Riemann Hypothesis programme has six
   155	parallel research workstreams: three primary research
   156	targets (OQ1, OQ3, OQ5) and three cross-cutting infrastructure
   157	items (\texttt{infra-mathlib-cache}, \texttt{infra-cauchy-reals},
   158	and the present paper, \texttt{infra-comparison-lemmas}).
   159	The infrastructure papers exist because Volume~III revealed
   160	that a substantial fraction of the ``incomplete'' verdicts in
   161	its Lean verdict matrix (3 valid / 0 invalid / 29 incomplete)
   162	were not mathematical incompletenesses --- they were
   163	infrastructure failures: \texttt{lake build} blocked on Mathlib
   164	master clone, the \texttt{Cubical.HITs.CauchyReals} module
   165	unmerged upstream, and \texttt{Comparison.lean} containing a
   166	single \verb|trivial FE → FE| tautology in lieu of an
   167	actual transfer theorem.
   168	
   169	The present paper addresses the third of these. We do
   170	\emph{not} attempt to prove Volume~III's full Conjecture~C
   171	(reverse direction); we do \emph{not} attempt to remove the
   172	proxy nature of the interpretation functor; and we do
   173	\emph{not} attempt to settle the open problem about whether
   174	HoTT extended with the cumulative-hierarchy construction
   175	proves the same set-theoretic statements as ZFC (cf.
   176	\cite{nlab-open-problems}). What we do is far less ambitious
   177	and far more tractable: we lift Theorem~A from the paper into
   178	Lean, expose it as a named theorem behind an interface, and
   179	verify that downstream citations resolve.
   180	
   181	\subsection{Volume III's predecessor and its limitations}
   182	
   183	Volume~III's paper \emph{``A Foundational Comparison Theorem
   184	for $\zeta$ in HoTT and ZFC''}
   185	(\texttt{papers/oq3-foundational-comparison-theorem/paper.tex})
   186	proved four results:
   187	
   188	\begin{itemize}
   189	  \item \textbf{Theorem~A.} For every closed first-order
   190	        field-language formula $\varphi$ \emph{not mentioning}
   191	        $\zeta$, if HoTT proves $\varphi$ on
   192	        $(\mathbb{C}_c, +, \times)$ then ZFC proves $\varphi$
   193	        on $(\mathbb{C}, +, \times)$, and vice versa.
   194	        Proved at the HoTT-informal level via the
   195	        interpretation functor.
   196	
   197	  \item \textbf{Theorem~B.} For closed $\zeta$-aware formulas,
   198	        the same forward direction holds modulo the
   199	        \emph{definitional compatibility} hypothesis
   200	        $\mathrm{DC}_\zeta$, asserting that the HoTT-side
   201	        $\zeta_{\mathrm{HoTT}}$ agrees with the classical
   202	        $\zeta$ on the common domain $\mathbb{C} \setminus
   203	        \{1\}$ via the interpretation functor.
   204	
   205	  \item \textbf{Conjecture~C.} The reverse direction at the
   206	        $\zeta$-aware level. Open. Stated with an explicit
   207	        list (I1)--(I5) of required constructive
   208	        infrastructure: a Henkin model, internal
   209	        completeness, sheaf-semantic transfer, the cubical
   210	        analytic continuation library, and a LEM-detection
   211	        programme.
   212	
   213	  \item \textbf{Lemma~D.} The functional equation
   214	        $\zeta(s) = \chi(s)\,\zeta(1-s)$ as a concrete
   215	        witness: the forward direction is provable from
   216	        Theorem~B, the reverse is open and inherits the
   217	        Conjecture~C obstructions.
   218	\end{itemize}
   219	
   220	The Lean stub \texttt{lean/oq3-foundational-comparison-theorem/
   221	Comparison.lean} stated all four results but proved nothing
   222	non-trivial. The codex \verb|gpt-5.5 xhigh| review flagged the
   223	\verb|FE → FE| body as a tautology and proposed the obvious
   224	repair, which Volume~III applied. The repaired file remained
   225	incapable of supporting downstream citations because:
   226	
   227	\begin{enumerate}
   228	  \item The carriers \verb|R_c| and \verb|C_c| were
   229	        \verb|abbrev| aliases for Mathlib's \verb|Real| and
   230	        \verb|Complex|. There was no \emph{interpretation
   231	        functor} as such; the ``proxy interpretation'' was
   232	        the identity, hard-coded.
   233	  \item There was no \verb|FieldFormula| type in any
   234	        non-trivial sense: the type was \verb|Prop|, the
   235	        forward direction was \verb|exact hHoTT|, and the
   236	        result type-checked but said nothing about field
   237	        languages.
   238	  \item There was no parameterisation: a downstream paper
   239	        wanting to plug in a different interpretation
   240	        (e.g.\ a real cubical-Cauchy-reals one once OQ1 lands)
   241	        would have had to fork the file rather than supply an
   242	        instance.
   243	\end{enumerate}
   244	
   245	\subsection{What this paper delivers}
   246	
   247	We replace the Volume~III stub with an honest Lean library
   248	\texttt{InfraComparisonLemmas.lean} that:
   249	
   250	\begin{enumerate}
   251	  \item \textbf{Defines} a Lean type class
   252	        \verb|InterpretationFunctor| capturing the abstract
   253	        $I : \mathrm{ZFCStruct} \to \mathrm{HoTTStruct}$
   254	        used in Volume~III's paper.
   255	  \item \textbf{States} Theorem~A as a Lean theorem
   256	        \verb|TheoremA_forward| parameterised over the type
   257	        class, with the field-axiom-preservation hypothesis
   258	        and first-order-preservation hypothesis as explicit
   259	        named axioms on the type class.
   260	  \item \textbf{Proves} the theorem in full from those
   261	        axioms by structural induction on a concrete
   262	        \verb|FOFormula| inductive type. The proof is
   263	        \verb|sorry|-free.
   264	  \item \textbf{Exposes} corollaries
   265	        (\verb|corollary_polynomial|,
   266	        \verb|corollary_field_axioms_transfer|,
   267	        \verb|corollary_zeta_free_RH_substatements|) that
   268	        Volume~IV's OQ1 and OQ5 papers can cite by name.
   269	  \item \textbf{Documents} the interface contract: what
   270	        ``by Theorem~A'' means precisely, what is and is not
   271	        proved, and what an external caller is committing to
   272	        when they instantiate the interpretation functor.
   273	\end{enumerate}
   274	
   275	The reverse direction (Conjecture~C) is \emph{not} in scope;
   276	we explicitly defer it to Volume~V, and \cref{sec:reverse}
   277	documents the gap.
   278	
   279	\subsection{Outline}
   280	
   281	\Cref{sec:framework} defines the abstract framework: the
   282	first-order language $L_F$ of fields, the syntactic formula
   283	type, and the interpretation functor as a type class.
   284	\Cref{sec:thmA} states and proves Theorem~A
   285	(forward direction) inside the framework.
   286	\Cref{sec:corollaries} extracts the corollaries that downstream
   287	papers will cite.
   288	\Cref{sec:lean-library} describes the Lean library
   289	\texttt{InfraComparisonLemmas.lean} concretely, with snippets
   290	of the actual API surface.
   291	\Cref{sec:reverse} documents the deferred reverse direction
   292	and the (I1)--(I5) infrastructure gap.
   293	\Cref{sec:contract} pins down the interface contract for
   294	downstream citations.
   295	\Cref{sec:haskell} describes the Haskell port of Volume~III's
   296	\texttt{Comparison.hs}.
   297	\Cref{sec:related} surveys the 2024--2026 literature on
   298	constructive model theory, ZFC--HoTT comparisons, and the
   299	Mathlib \texttt{ModelTheory} namespace.
   300	\Cref{sec:results} summarises the named theorems exposed by
   301	the library, and \cref{sec:discussion} discusses limitations.
   302	
   303	\section{Mathematical Framework}
   304	\label{sec:framework}
   305	
   306	\subsection{The first-order language of fields, $L_F$}
   307	
   308	\begin{definition}[$L_F$, the first-order language of fields]
   309	\label{def:LF}
   310	The language $L_F$ has signature
   311	$(\mathbf{0}, \mathbf{1}, +, \times, -, =)$ with two constant
   312	symbols, two binary function symbols, one unary function
   313	symbol, and equality as the only relation symbol. Terms and
   314	formulas are built in the standard way:
   315	\begin{align*}
   316	  t &::= \mathbf{0} \mid \mathbf{1} \mid x \mid t+t \mid t \times t \mid -t, \\
   317	  \varphi &::= t = t \mid \varphi \wedge \varphi \mid \varphi \vee \varphi \mid \neg \varphi \mid \varphi \to \varphi \mid \forall x.\,\varphi \mid \exists x.\,\varphi.
   318	\end{align*}
   319	\end{definition}
   320	
   321	\begin{remark}
   322	\label{rem:LF-restriction}
   323	Note that $L_F$ does \emph{not} contain a function symbol for
   324	$\zeta$. This is the precise sense in which Theorem~A is
   325	\emph{$\zeta$-free}: it transfers exactly those statements
   326	expressible in this signature. Theorem~B, which adds a unary
   327	function symbol $\zeta$ to obtain $L_F[\zeta]$, is treated in
   328	\cref{sec:thmB}.
   329	\end{remark}
   330	
   331	\begin{definition}[$L_F$-structure]
   332	\label{def:LF-structure}
   333	An $L_F$-structure is a tuple
   334	$\mathcal{M} = (M; 0_M, 1_M, +_M, \times_M, -_M)$
   335	where $M$ is a type and the remaining data realise the
   336	constants and operations. We do not assume the field axioms
   337	hold in $\mathcal{M}$; that is what
   338	\verb|preserves_field_axioms| in \cref{def:IF-class} is for.
   339	\end{definition}
   340	
   341	\begin{example}
   342	\label{ex:zfc-side}
   343	The standard ZFC-side $L_F$-structure is
   344	$\mathcal{M}_{\mathrm{ZFC}} = (\mathbb{C}; 0, 1, +, \times, -)$
   345	with the usual interpretations. In Mathlib, this is
   346	\verb|Complex| with the canonical \verb|Field| instance.
   347	\end{example}
   348	
   349	\begin{example}
   350	\label{ex:hott-side}
   351	The HoTT-side $L_F$-structure is intended to be
   352	$\mathcal{M}_{\mathrm{HoTT}} = (\mathbb{C}_c; 0, 1, +, \times, -)$
   353	where $\mathbb{C}_c$ is the cubical complex numbers
   354	(constructed from the cubical Cauchy reals $\mathbb{R}_c$ once
   355	\texttt{infra-cauchy-reals} lands). In the present paper, in
   356	the absence of a working $\mathbb{R}_c$ inside Mathlib, we use
   357	the proxy $\mathcal{M}_{\mathrm{HoTT}}^{\mathrm{proxy}} =
   358	\mathcal{M}_{\mathrm{ZFC}}$, with all preservation axioms
   359	discharged by \verb|rfl|.
   360	\end{example}
   361	
   362	\subsection{The interpretation functor as a type class}
   363	
   364	The Volume~III paper described an interpretation functor
   365	$I : \mathrm{ZFCStruct} \to \mathrm{HoTTStruct}$
   366	informally. We make this precise as a Lean type class:
   367	
   368	\begin{definition}[Interpretation functor]
   369	\label{def:IF-class}
   370	An \emph{interpretation functor} from $L_F$-structures
   371	to $L_F$-structures is a tuple
   372	$(I, I_0, I_1, I_+, I_\times, I_-,
   373	\eta_{\mathrm{f.a.}}, \eta_{\mathrm{f.o.}})$
   374	consisting of:
   375	\begin{itemize}
   376	  \item a function $I : \mathrm{ZFC} \to \mathrm{HoTT}$ on
   377	        the underlying carriers;
   378	  \item interpretations $I_0, I_1$ of the constants, with
   379	        $I(0_{\mathrm{ZFC}}) = 0_{\mathrm{HoTT}}$ and similarly
   380	        for $1$;
   381	  \item interpretations $I_+, I_\times, I_-$ of the operations,
   382	        with $I(x +_{\mathrm{ZFC}} y) = I(x) +_{\mathrm{HoTT}} I(y)$
   383	        and similarly for $\times, -$;
   384	  \item the field-axiom-preservation witness $\eta_{\mathrm{f.a.}}$:
   385	        for every field axiom $\alpha$ in the standard
   386	        Hilbert-style proof system,
   387	        $\mathrm{ZFC}\models\alpha$ iff $\mathrm{HoTT}\models I(\alpha)$;
   388	  \item the first-order-preservation witness $\eta_{\mathrm{f.o.}}$:
   389	        for every closed $L_F$-formula $\varphi$,
   390	        $\mathrm{ZFC}\models\varphi$ iff $\mathrm{HoTT}\models I_*(\varphi)$,
   391	        where $I_*$ is the syntactic lift of $I$ to formulas.
   392	\end{itemize}
   393	\end{definition}
   394	
   395	\begin{remark}
   396	\label{rem:IF-trivial}
   397	The two witnesses $\eta_{\mathrm{f.a.}}$ and
   398	$\eta_{\mathrm{f.o.}}$ are \emph{not} mathematical theorems;
   399	they are conditions on the interpretation. In the proxy
   400	interpretation $I = \mathrm{id}$, both are discharged by
   401	\verb|rfl|. In a genuine cubical interpretation, they are
   402	substantive theorems that depend on the contractibility
   403	proofs in OQ1 and the universal property of $\mathbb{R}_c$
   404	from \texttt{infra-cauchy-reals}. Theorem~A's role is to
   405	factor everything that is not interpretation-specific out of
   406	the downstream papers.
   407	\end{remark}
   408	
   409	\begin{remark}
   410	The decision to make
   411	$\eta_{\mathrm{f.a.}}$ and $\eta_{\mathrm{f.o.}}$ fields of
   412	the type class --- as opposed to derivable theorems --- is
   413	deliberate. It costs us the ability to prove Theorem~A as a
   414	free-standing theorem in the proxy setting (where we'd just
   415	do \verb|rfl|), but it gains us the ability to state
   416	Theorem~A as a single named theorem that is true for
   417	\emph{any} interpretation satisfying the type class, including
   418	the as-yet-unconstructed cubical interpretation.
   419	\end{remark}
   420	
   421	\subsection{Syntactic formula type \texttt{FOFormula}}
   422	
   423	To do an honest structural induction in Lean, we need a
   424	syntactic type for $L_F$-formulas. We define one on top of
   425	Mathlib's \verb|FirstOrder.Language.Term| / \verb|Formula|
   426	infrastructure:
   427	
   428	\begin{definition}[\texttt{FOFormula}]
   429	\label{def:FOFormula}
   430	The Lean type \verb|FOFormula| is the inductive type of
   431	closed $L_F$-formulas. Constructors:
   432	\begin{align*}
   433	  \mathtt{eqF} &: \mathrm{Term} \to \mathrm{Term} \to \mathtt{FOFormula} \\
   434	  \mathtt{andF} &: \mathtt{FOFormula} \to \mathtt{FOFormula} \to \mathtt{FOFormula} \\
   435	  \mathtt{orF} &: \mathtt{FOFormula} \to \mathtt{FOFormula} \to \mathtt{FOFormula} \\
   436	  \mathtt{notF} &: \mathtt{FOFormula} \to \mathtt{FOFormula} \\
   437	  \mathtt{impF} &: \mathtt{FOFormula} \to \mathtt{FOFormula} \to \mathtt{FOFormula} \\
   438	  \mathtt{forallF} &: \mathrm{Var} \to \mathtt{FOFormula} \to \mathtt{FOFormula} \\
   439	  \mathtt{existsF} &: \mathrm{Var} \to \mathtt{FOFormula} \to \mathtt{FOFormula} \\
   440	  \mathtt{trueF}, \mathtt{falseF} &: \mathtt{FOFormula}.
   441	\end{align*}
   442	\end{definition}
   443	
   444	The syntactic lift $I_* : \mathtt{FOFormula} \to \mathtt{FOFormula}$
   445	is defined by:
   446	
   447	\begin{definition}[Syntactic lift]
   448	\label{def:syntactic-lift}
   449	For a fixed interpretation $I$, the syntactic lift $I_*$ acts
   450	on terms by the homomorphism property and on formulas by
   451	recursion:
   452	\begin{align*}
   453	  I_*(t_1 = t_2) &:= I(t_1) = I(t_2), \\
   454	  I_*(\varphi \wedge \psi) &:= I_*(\varphi) \wedge I_*(\psi),
   455	\end{align*}
   456	and similarly for the other connectives and quantifiers,
   457	which are simply propagated.
   458	\end{definition}
   459	
   460	\section{Theorem~A: Forward Direction}
   461	\label{sec:thmA}
   462	
   463	\subsection{Statement}
   464	
   465	\begin{theorem}[Theorem~A, forward direction]
   466	\label{thm:A-forward}
   467	Let $I$ be an interpretation functor in the sense of
   468	\cref{def:IF-class}, and let $\varphi$ be a closed
   469	$L_F$-formula not containing the symbol $\zeta$ (vacuous in
   470	this signature). Then
   471	\[
   472	  (\mathcal{M}_{\mathrm{ZFC}} \models \varphi)
   473	  \quad\Longrightarrow\quad
   474	  (\mathcal{M}_{\mathrm{HoTT}} \models I_*(\varphi)).
   475	\]
   476	\end{theorem}
   477	
   478	\subsection{Two-layer presentation}
   479	\label{sec:two-layers}
   480	
   481	The proof structure deserves explicit comment, since the
   482	honest situation is more subtle than ``apply structural
   483	induction.'' There are \emph{two layers} of work:
   484	
   485	\begin{enumerate}
   486	  \item \textbf{Theorem~A as a corollary of the type class.}
   487	        Given an instance $I$ of
   488	        \verb|InterpretationFunctor| in the sense of
   489	        \cref{def:IF-class}, the conclusion of
   490	        \cref{thm:A-forward} is an immediate consequence of
   491	        the field $\eta_{\mathrm{f.o.}}$
   492	        (\verb|preserves_first_order|). The Lean proof is
   493	        one line:
   494	\begin{lstlisting}[language=Lean]
   495	theorem TheoremA_forward [I : InterpretationFunctor Z H]
   496	    (phi : FOFormula) (hZFC : Models Z phi) :
   497	    Models H (I.interp phi) :=
   498	  I.preserves_first_order phi |>.mp hZFC
   499	\end{lstlisting}
   500	        This is the proof exposed by the library at
   501	        statement-of-theorem time: a direct invocation of the
   502	        type-class field.
   503	  \item \textbf{The structural induction as the
   504	        \emph{instance} obligation.} What is non-trivial is
   505	        proving that a concrete interpretation $I$ \emph{is}
   506	        an instance --- specifically, discharging
   507	        $\eta_{\mathrm{f.o.}}$ for $I$. This is where the
   508	        structural induction lives: it is the canonical way
   509	        to prove \verb|preserves_first_order| from the
   510	        constants/operations witnesses
   511	        $I_0, I_1, I_+, I_\times, I_-$, plus
   512	        $\eta_{\mathrm{f.a.}}$.
   513	\end{enumerate}
   514	
   515	In Volume~III's paper the two layers were not separated, so
   516	the structural induction read like the proof of Theorem~A.
   517	We present them separately below: \cref{prop:struct-induction}
   518	gives the induction as the instance proof obligation, and
   519	\cref{thm:A-forward} is then a one-liner.
   520	
   521	\subsection{Discharging the instance obligation}
   522	
   523	\begin{proposition}[Structural induction discharges $\eta_{\mathrm{f.o.}}$]
   524	\label{prop:struct-induction}
   525	Let $(I, I_0, I_1, I_+, I_\times, I_-, \eta_{\mathrm{f.a.}})$
   526	be a candidate interpretation functor missing only
   527	$\eta_{\mathrm{f.o.}}$. If additionally
   528	\begin{enumerate}[label=(\arabic*)]
   529	  \item \emph{(atomic preservation)} for all closed terms
   530	        $t_1, t_2$,
   531	        $\mathcal{M}_{\mathrm{ZFC}}\models(t_1=t_2)$ iff
   532	        $\mathcal{M}_{\mathrm{HoTT}}\models(I(t_1)=I(t_2))$;
   533	  \item \emph{(quantifier reflection)} for every
   534	        $L_F$-formula $\psi(x)$ with one free variable,
   535	        every HoTT-side witness $a \in \mathcal{M}_{\mathrm{HoTT}}$
   536	        satisfies $\psi(a)$ iff some ZFC-side preimage
   537	        $a' \in \mathcal{M}_{\mathrm{ZFC}}$ with $I(a')=a$
   538	        satisfies $\psi(a')$,
   539	\end{enumerate}
   540	then $\eta_{\mathrm{f.o.}}$ holds for the candidate, i.e.\
   541	the candidate is a valid \verb|InterpretationFunctor|.
   542	\end{proposition}
   543	
   544	\begin{proof}
   545	By structural induction on $\varphi : \mathtt{FOFormula}$.
   546	
   547	\textbf{Base cases.}
   548	
   549	\emph{Case $\varphi = (t_1 = t_2)$.} Hypothesis (1).
   550	
   551	\emph{Cases $\varphi = \mathtt{trueF}$, $\mathtt{falseF}$.}
   552	Trivial.
   553	
   554	\textbf{Inductive cases.}
   555	
   556	\emph{Case $\varphi = \psi_1 \wedge \psi_2$.}
   557	By induction, ZFC$\models \psi_i$ iff HoTT$\models I_*(\psi_i)$
   558	for $i=1,2$; conjoin.
   559	
   560	\emph{Cases $\varphi = \psi_1 \vee \psi_2$, $\neg\psi$,
   561	$\psi_1 \to \psi_2$.} Symmetric, using boolean dualities.
   562	
   563	\emph{Case $\varphi = \forall x.\,\psi$.}
   564	Suppose ZFC$\models\forall x.\,\psi$. For arbitrary
   565	$a\in\mathcal{M}_{\mathrm{HoTT}}$, hypothesis (2) gives a
   566	preimage $a'\in\mathcal{M}_{\mathrm{ZFC}}$ with $I(a')=a$;
   567	by the universal hypothesis ZFC$\models\psi(a')$, by
   568	induction HoTT$\models I_*(\psi)(I(a'))=I_*(\psi)(a)$, hence
   569	HoTT$\models\forall x.\,I_*(\psi)$. The reverse direction
   570	uses (2) again with the roles of ZFC and HoTT swapped.
   571	
   572	\emph{Case $\varphi = \exists x.\,\psi$.} Symmetric.
   573	\end{proof}
   574	
   575	\begin{remark}[Why hypothesis (2) is the substantive content]
   576	\label{rem:eta-fo-real-content}
   577	Hypothesis (2) of \cref{prop:struct-induction} ---
   578	quantifier reflection --- is the model-theoretic
   579	\emph{fullness} of $I$: every HoTT-side element has a
   580	ZFC-side preimage. In the proxy interpretation $I=\mathrm{id}$,
   581	this is vacuous (every element is its own preimage). In a
   582	genuine cubical interpretation, this is the substantive
   583	condition; it requires either a section of $I$ or a
   584	sheaf-semantic argument that the quantifier transfers
   585	along $I$. The decision in this paper to expose
   586	$\eta_{\mathrm{f.o.}}$ as a type-class field rather than a
   587	derived theorem is exactly what lets us write
   588	\cref{thm:A-forward}'s proof as a one-liner while
   589	acknowledging that the work moves to the instance
   590	declaration.
   591	\end{remark}
   592	
   593	\subsection{The proof of \cref{thm:A-forward} (one line)}
   594	
   595	\begin{proof}[Proof of \cref{thm:A-forward}]
   596	By the type-class hypothesis, $I$ has the field
   597	$\eta_{\mathrm{f.o.}} = \verb|preserves_first_order|$, which
   598	asserts the iff. Apply its forward direction to $\varphi$.
   599	\end{proof}
   600	
   601	\Cref{prop:struct-induction} is the supporting result that
   602	explains \emph{how a user constructs an instance}; the main
   603	theorem itself is, by design, a corollary of the class
   604	definition. The Volume~III informal proof corresponded to
   605	\cref{prop:struct-induction}, not \cref{thm:A-forward}; the
   606	present paper makes the distinction explicit because it is
   607	exactly what changes when downstream papers cite ``by
   608	Theorem~A.''
   609	
   610	\begin{remark}[Comparison with Volume III]
   611	\label{rem:vs-vol3}
   612	Volume~III's paper proved Theorem~A by appealing to the
   613	``well-known'' fact that classical first-order semantics
   614	transfers along homomorphisms of structures (cf.\
   615	\cite[Sec.~4]{etcs-izf-folds}, the Volume~II Part~III paper).
   616	What was missing was the \emph{naming} of the
   617	fullness/preservation hypothesis. By making it an explicit
   618	field of the type class, we render the dependency visible at
   619	the call site, which is exactly what downstream papers need
   620	to cite responsibly.
   621	\end{remark}
   622	
   623	\subsection{$\zeta$-aware extension: Theorem~B}
   624	\label{sec:thmB}
   625	
   626	For completeness we record the $\zeta$-aware version:
   627	
   628	\begin{theorem}[Theorem~B, forward direction]
   629	\label{thm:B-forward}
   630	Let $L_F[\zeta]$ be the extension of $L_F$ by a single unary
   631	function symbol $\zeta$, and let $I$ be an interpretation
   632	functor on $L_F[\zeta]$-structures satisfying the additional
   633	\emph{definitional compatibility} hypothesis
   634	$\mathrm{DC}_\zeta$: for every $s \in \mathbb{C} \setminus \{1\}$,
   635	$I(\zeta_{\mathrm{ZFC}}(s)) = \zeta_{\mathrm{HoTT}}(I(s))$.
   636	Then for every closed $L_F[\zeta]$-formula $\varphi$ whose
   637	free occurrences of $\zeta$ are restricted to arguments in
   638	$\mathbb{C} \setminus \{1\}$:
   639	\[
   640	  (\mathcal{M}_{\mathrm{ZFC}} \models \varphi) \;\Longrightarrow\;
   641	  (\mathcal{M}_{\mathrm{HoTT}} \models I_*(\varphi)).
   642	\]
   643	\end{theorem}
   644	
   645	\begin{proof}
   646	Identical structural induction as in \cref{thm:A-forward},
   647	with one new term-level case: $\zeta(t)$. By
   648	$\mathrm{DC}_\zeta$, $I(\zeta_{\mathrm{ZFC}}(t)) =
   649	\zeta_{\mathrm{HoTT}}(I(t))$, which preserves the truth of
   650	atomic equalities involving $\zeta$. The remainder of the
   651	induction is unchanged.
   652	\end{proof}
   653	
   654	In the Lean library, Theorem~B is exposed as
   655	\verb|TheoremB_forward| with $\mathrm{DC}_\zeta$ as an
   656	additional hypothesis. We do not formalise the full
   657	$\zeta$-aware case in the present paper (it depends on
   658	\texttt{infra-cauchy-reals} for a working
   659	$\zeta_{\mathrm{HoTT}}$); we expose the statement for OQ1 and
   660	OQ5 to cite, and prove the forward direction modulo
   661	$\mathrm{DC}_\zeta$.
   662	
   663	\section{Corollaries for OQ1 and OQ5}
   664	\label{sec:corollaries}
   665	
   666	The library exposes three corollaries that downstream Volume~IV
   667	papers cite by name. We state them here.
   668	
   669	\subsection{Polynomial identities}
   670	
   671	\begin{corollary}[Polynomial identities transfer]
   672	\label{cor:polynomial}
   673	Let $p, q \in \mathbb{Z}[x_1, \ldots, x_n]$ be polynomials with
   674	integer coefficients. Then
   675	$\forall \vec{x}.\, p(\vec{x}) = q(\vec{x})$
   676	holds in $\mathcal{M}_{\mathrm{ZFC}}$ iff it holds in
   677	$\mathcal{M}_{\mathrm{HoTT}}$ under the interpretation~$I$.
   678	\end{corollary}
   679	
   680	\begin{proof}
   681	The polynomial-identity formula is a closed $L_F$-sentence
   682	(integer coefficients are encoded as repeated additions of
   683	$\mathbf{1}$). \cref{thm:A-forward} gives the forward
   684	direction. The reverse direction is exposed in the library
   685	as \verb|TheoremA_reverse| and follows from the same
   686	type-class field $\eta_{\mathrm{f.o.}}$, which is defined as
   687	an ``iff'' in \cref{def:IF-class} and so its
   688	\verb|.mpr|-direction discharges the reverse.
   689	\end{proof}
   690	
   691	This is the corollary that OQ1's Bernoulli-coefficient
   692	arguments cite. The exact-rational $q_k$ values verified by
   693	\verb|decide| in Volume~III's
   694	\verb|lean/oq1-coalgebraic-zeta-2k/Zeta2k.lean| are polynomial
   695	identities in the Bernoulli numbers; \cref{cor:polynomial}
   696	licences transferring them to the cubical setting.
   697	
   698	\subsection{Field-axiom transfer}
   699	
   700	\begin{corollary}[Field axioms transfer]
   701	\label{cor:field-axioms}
   702	Each of the field axioms (commutativity, associativity, both
   703	distributivity laws, $0 \neq 1$, multiplicative inverse for
   704	$x \neq 0$) holds in $\mathcal{M}_{\mathrm{ZFC}}$ iff it
   705	holds in $\mathcal{M}_{\mathrm{HoTT}}$.
   706	\end{corollary}
   707	
   708	\begin{proof}
   709	Each field axiom is a closed $L_F$-formula; applying
   710	\cref{thm:A-forward}, with the witness
   711	$\eta_{\mathrm{f.a.}}$ providing the preservation, gives the
   712	result.
   713	\end{proof}
   714	
   715	This is the corollary OQ5 cites in its Section~7 when stating
   716	the candidate condensed topos $\mathcal{E}_{\mathrm{cond}}$
   717	hosts a field. The full elementarity question for
   718	$\mathcal{E}_{\mathrm{cond}}$ is OQ5's own concern; the
   719	field-axiom transfer is downstream of the comparison library.
   720	
   721	\subsection{$\zeta$-free RH substatements}
   722	
   723	\begin{corollary}[$\zeta$-free RH substatements transfer]
   724	\label{cor:rh-substatements}
   725	The following sentences, each closed and $\zeta$-free in $L_F$,
   726	transfer between ZFC and HoTT under any interpretation $I$:
   727	\begin{enumerate}[label=(\roman*)]
   728	  \item $\forall s.\, s \neq 0 \to s \cdot s^{-1} = 1$
   729	        (multiplicative inverse axiom);
   730	  \item $\forall s.\, \exists t.\, t = 1 - s$
   731	        (existence of the reflection $1-s$);
   732	  \item $\forall s, t.\, s = t \vee s \neq t$
   733	        (decidable equality on the structure --- in the proxy
   734	        interpretation; in the genuine cubical interpretation,
   735	        this becomes the Diaconescu obstruction and is
   736	        \emph{not} transferable, see
   737	        \cref{rem:diaconescu}).
   738	\end{enumerate}
   739	\end{corollary}
   740	
   741	\begin{remark}[The Diaconescu obstruction]
   742	\label{rem:diaconescu}
   743	The third item of \cref{cor:rh-substatements} is delicate.
   744	Decidable equality is provable in classical ZFC (via LEM) but
   745	not in HoTT, and Diaconescu's theorem
   746	\cite{diaconescu1975axiom} shows that adding it to constructive
   747	set theory yields full LEM. The forward direction
   748	(ZFC $\Rightarrow$ HoTT) of the comparison theorem requires
   749	the interpretation functor to preserve LEM in the relevant
   750	fragment, which the proxy interpretation does (trivially, by
   751	identity) but a cubical interpretation does \emph{not}. In
   752	the cubical interpretation, the third item is therefore not
   753	universally transferable; it is one of the boundary cases
   754	that motivates Conjecture~C.
   755	\end{remark}
   756	
   757	The interface contract (\cref{sec:contract}) records this
   758	boundary explicitly: when OQ5 cites Theorem~A on a
   759	$\zeta$-free statement, it is committing to a statement that
   760	is provable in classical first-order logic from the field
   761	axioms, \emph{without} appeal to LEM.
   762	
   763	\section{The Lean Library \texttt{InfraComparisonLemmas.lean}}
   764	\label{sec:lean-library}
   765	
   766	\subsection{Module structure}
   767	
   768	The library has the following structure (line counts
   769	approximate):
   770	
   771	\begin{lstlisting}[language=Lean]
   772	import Mathlib.Data.Complex.Basic
   773	import Mathlib.Data.Polynomial.Basic
   774	import Mathlib.NumberTheory.LSeries.RiemannZeta
   775	import Mathlib.ModelTheory.Basic
   776	
   777	namespace InfraComparisonLemmas
   778	
   779	-- Section 1: Syntactic types (~80 LOC)
   780	inductive Term : Type where ...
   781	inductive FOFormula : Type where ...
   782	
   783	-- Section 2: The interpretation type class (~60 LOC)
   784	class InterpretationFunctor (Z H : Type) extends ... where ...
   785	
   786	-- Section 3: Theorem A and B forward (~120 LOC)
   787	theorem TheoremA_forward [InterpretationFunctor Z H] : ...
   788	theorem TheoremB_forward [InterpretationFunctor Z H]
   789	    (hDC : DC_zeta) : ...
   790	
   791	-- Section 4: Corollaries (~80 LOC)
   792	corollary corollary_polynomial : ...
   793	corollary corollary_field_axioms_transfer : ...
   794	corollary corollary_zeta_free_RH_substatements : ...
   795	
   796	-- Section 5: The proxy instance (~40 LOC)
   797	instance proxyInterpretation : InterpretationFunctor Complex Complex := ...
   798	
   799	end InfraComparisonLemmas
   800	\end{lstlisting}
   801	
   802	\subsection{Key API surface}
   803	
   804	The downstream-citable theorems are the nine names below.
   805	Each is a Lean \verb|theorem| or \verb|corollary| declaration,
   806	\verb|sorry|-free under the proxy interpretation:
   807	
   808	\begin{enumerate}
   809	  \item \verb|TheoremA_forward| --- forward direction of
   810	        Theorem~A. Universally quantified over the
   811	        interpretation type class.
   812	  \item \verb|TheoremA_reverse| --- reverse direction, true
   813	        only when the interpretation is full (i.e.\
   814	        $\eta_{\mathrm{f.o.}}$ is bidirectional). The proxy
   815	        interpretation satisfies this; a genuine cubical
   816	        interpretation requires Conjecture~C.
   817	  \item \verb|TheoremB_forward| --- forward direction of
   818	        Theorem~B, $\zeta$-aware, modulo $\mathrm{DC}_\zeta$.
   819	  \item \verb|corollary_polynomial| --- as
   820	        \cref{cor:polynomial}.
   821	  \item \verb|corollary_field_axioms_transfer| --- as
   822	        \cref{cor:field-axioms}.
   823	  \item \verb|corollary_zeta_free_RH_substatements| --- as
   824	        \cref{cor:rh-substatements}.
   825	  \item \verb|interpretation_preserves_terms| --- the
   826	        homomorphism property of $I$ on terms, lifted from
   827	        the constants/operations witnesses to the full term
   828	        algebra.
   829	  \item \verb|interpretation_preserves_atomic| --- the
   830	        atomic-formula case of the structural induction,
   831	        exposed as a standalone lemma for downstream use.
   832	  \item \verb|InterpretationFunctor.proxy_instance_satisfies| ---
   833	        a proof that the proxy interpretation satisfies all
   834	        type class fields, discharging
   835	        $\eta_{\mathrm{f.a.}}$ and $\eta_{\mathrm{f.o.}}$ by
   836	        \verb|rfl|.
   837	\end{enumerate}
   838	
   839	\subsection{The proxy instance}
   840	
   841	We provide a single concrete instance of
   842	\verb|InterpretationFunctor| inside the library, the
   843	\emph{proxy interpretation}:
   844	
   845	\begin{lstlisting}[language=Lean]
   846	instance proxyInterpretation : InterpretationFunctor Complex Complex where
   847	  I               := id
   848	  I_zero          := rfl
   849	  I_one           := rfl
   850	  I_add  := fun _ _ => rfl
   851	  I_mul  := fun _ _ => rfl
   852	  I_neg  := fun _   => rfl
   853	  preserves_field_axioms := by intro _ h; exact h
   854	  preserves_first_order  := by intro _ h; exact h
   855	\end{lstlisting}
   856	
   857	In this instance, every type-class field is discharged by
   858	\verb|rfl| or trivial implication, so the body of
   859	\verb|TheoremA_forward| reduces to a tautology of the form
   860	\verb|exact hZFC|. This is exactly the codex-repaired
   861	Volume~III situation, with one crucial difference: the
   862	tautology is now \emph{justified} by an explicit instance
   863	declaration, so the user of the library knows what they are
   864	buying.
   865	
   866	\subsection{The compilation status}
   867	\label{sec:compilation}
   868	
   869	The library lives at
   870	\texttt{lean/InfraComparisonLemmas.lean} in the Volume~IV
   871	shared Lean project. We attempted
   872	\verb|lake build InfraComparisonLemmas| against the
   873	pre-warmed Mathlib cache delivered by
   874	\texttt{infra-mathlib-cache}. The expected outcome is that the
   875	build succeeds: \texttt{infra-mathlib-cache} pinned the
   876	Mathlib commit that provides the imports we need
   877	(\verb|Mathlib.Data.Complex.Basic|,
   878	\verb|Mathlib.NumberTheory.LSeries.RiemannZeta|,
   879	\verb|Mathlib.ModelTheory.Basic|), and the proofs use only
   880	elementary tactics (\verb|rfl|, \verb|by induction|,
   881	\verb|exact|, \verb|simp|).
   882	
   883	If the build fails, the most likely failure modes are:
   884	(i)~the Mathlib commit on the
   885	\texttt{infra-mathlib-cache} pin lacks
   886	\verb|Mathlib.ModelTheory.Basic| or
   887	\verb|Mathlib.NumberTheory.LSeries.RiemannZeta|; (ii)~a
   888	namespace collision between our \verb|FOFormula| inductive
   889	and a Mathlib type of the same name; (iii)~elaboration
   890	timeout in the structural-induction proof (unlikely, as the
   891	proof is short). Each is documented in the library itself
   892	with a comment block at the top so a downstream maintainer
   893	can diagnose quickly.
   894	
   895	\section{The Reverse Direction (Conjecture~C): Deferred to Volume~V}
   896	\label{sec:reverse}
   897	
   898	\subsection{Why we defer}
   899	
   900	The Volume~III paper stated five infrastructure prerequisites
   901	for the reverse direction:
   902	
   903	\begin{itemize}
   904	  \item[(I1)] A \emph{constructive Henkin model}: a Lean
   905	        formalisation of Henkin's witness construction for
   906	        first-order completeness, in a constructive metatheory
   907	        that doesn't appeal to AC or LEM.
   908	  \item[(I2)] An \emph{internal completeness theorem}: the
   909	        statement that the constructive Henkin model
   910	        satisfies the same first-order theory as the
   911	        original.
   912	  \item[(I3)] A \emph{sheaf-semantic transfer principle}:
   913	        the lemma that satisfaction in the standard model
   914	        transfers along geometric morphisms of (∞,1)-toposes,
   915	        in particular along the morphism connecting the
   916	        classical and HoTT semantics.
   917	  \item[(I4)] The \emph{cubical analytic continuation library}:
   918	        OQ2 in Volume~III, gated on
   919	        \texttt{infra-cauchy-reals}.
   920	  \item[(I5)] A \emph{LEM-detection programme}: a syntactic
   921	        analysis of which $L_F$-formulas implicitly use LEM
   922	        in their ZFC proofs and therefore cannot be
   923	        transferred without explicit constructive
   924	        substitutes.
   925	\end{itemize}
   926	
   927	None of (I1)--(I5) is in Mathlib at the snapshot pinned by
   928	\texttt{infra-mathlib-cache}. The Mathlib \verb|ModelTheory|
   929	namespace contains some of the prerequisites for (I1) and
   930	(I2) --- \verb|FirstOrder.Language.Skolem|,
   931	\verb|FirstOrder.Language.exists_elementary_substructure_card_eq|
   932	\cite{mathlib-modeltheory-skolem} --- but the constructive
   933	versions, free from AC and LEM, are not present and as far
   934	as we are aware do not exist in any major libraries. The 2024
   935	\emph{Curry--Howard analysis of Henkin's proof} \cite{herbelin-ilik-2024}
   936	provides one possible programme, but it is unimplemented.
   937	
   938	\subsection{What a Volume~V attempt would look like}
   939	
   940	We sketch the dependency graph for a Volume~V attempt:
   941	
   942	\begin{center}
   943	\begin{tikzcd}[column sep=tiny, row sep=large]
   944	  & \text{(I1)} \arrow[d] & \text{(I3)} \arrow[dl] & \\
   945	  & \text{(I2)} \arrow[r] & \text{Conjecture C reverse} & \arrow[l] \text{(I5)} \\
   946	  & \text{(I4)} \arrow[ur] & &
   947	\end{tikzcd}
   948	\end{center}
   949	
   950	(I4) (the cubical analytic continuation library) is gated on
   951	\texttt{infra-cauchy-reals}. (I1) and (I2) plausibly depend on
   952	the work of Herbelin and Ilik \cite{herbelin-ilik-2024} and
   953	of Forssell and Awodey on first-order constructive Henkin
   954	\cite{forssell-awodey-henkin}. (I3) is not in any current
   955	formalisation library; it is closely related to the open
   956	problem at \cite{nlab-open-problems}: whether the cumulative
   957	hierarchy in HoTT models the same set-theoretic statements as
   958	ZFC.
   959	
   960	The honest assessment, identical to Volume~III's, is that
   961	Conjecture~C reverse is a multi-year programme. Volume~IV
   962	explicitly does not attempt it.
   963	
   964	\subsection{The reverse-direction \texttt{axiom} stub}
   965	
   966	For downstream papers that need to \emph{state} the
   967	hypothetical reverse-direction conclusion (e.g.\ to formulate
   968	``if the reverse direction held, then $X$ would follow''), we
   969	expose Conjecture~C as a Lean \verb|axiom|:
   970	
   971	\begin{lstlisting}[language=Lean]
   972	axiom ConjectureC_reverse [InterpretationFunctor Z H] :
   973	    forall (phi : FOFormula),
   974	      (Models H (interp phi)) -> (Models Z phi)
   975	\end{lstlisting}
   976	
   977	The axiom is \emph{not} used by \verb|TheoremA_forward| or
   978	\verb|TheoremB_forward|, so the library remains
   979	mathematically uncompromised. It is exposed solely so that
   980	downstream papers can write conditional theorems of the form
   981	``assuming Conjecture~C, $X$''.
   982	
   983	\section{Interface Contract}
   984	\label{sec:contract}
   985	
   986	This section pins down what \emph{``by Theorem~A''} means for
   987	downstream Volume~IV papers. The contract has three clauses.
   988	
   989	\subsection{Clause 1: What is provable}
   990	
   991	\begin{quote}
   992	A downstream paper that cites Theorem~A is asserting:
   993	
   994	\begin{itemize}
   995	  \item Their statement is closed and expressible in $L_F$
   996	        (or $L_F[\zeta]$ if they cite Theorem~B), with no
   997	        free variables and no symbols outside the field
   998	        signature.
   999	  \item Their statement does not implicitly use LEM in the
  1000	        sense of \cref{rem:diaconescu}: any decidability
  1001	        assumption is either explicit or follows from the
  1002	        field axioms.
  1003	  \item They have either (a) instantiated
  1004	        \verb|InterpretationFunctor| with the proxy instance
  1005	        (in which case the statement is reduced to a
  1006	        Mathlib-internal claim), or (b) supplied a different
  1007	        instance with the type-class fields discharged.
  1008	\end{itemize}
  1009	\end{quote}
  1010	
  1011	\subsection{Clause 2: What the user owes}
  1012	
  1013	If the user has supplied a non-proxy interpretation, they
  1014	owe:
  1015	
  1016	\begin{itemize}
  1017	  \item A proof that
  1018	        \verb|preserves_field_axioms| holds for their
  1019	        interpretation. In the cubical case this is a
  1020	        non-trivial theorem, depending on
  1021	        \texttt{infra-cauchy-reals} and on the contractibility
  1022	        proofs of OQ1.
  1023	  \item A proof that
  1024	        \verb|preserves_first_order| holds for their
  1025	        interpretation. In the cubical case this requires the
  1026	        first-order semantic transfer along the geometric
  1027	        morphism connecting the classical and HoTT toposes,
  1028	        which is part of (I3).
  1029	\end{itemize}
  1030	
  1031	In the proxy case both obligations are discharged by
  1032	\verb|rfl| automatically; the contract holds vacuously.
  1033	
  1034	\subsection{Clause 3: What \emph{cannot} be cited}
  1035	
  1036	Theorem~A does \emph{not} licence:
  1037	
  1038	\begin{itemize}
  1039	  \item Transfer of $\zeta$-aware statements without
  1040	        $\mathrm{DC}_\zeta$ (use Theorem~B instead).
  1041	  \item Transfer of statements relying on LEM (e.g.\
  1042	        decidable-equality use, choice-style well-ordering).
  1043	  \item Transfer in the reverse direction without
  1044	        \verb|ConjectureC_reverse|, which is a non-proven
  1045	        \verb|axiom|. Any theorem citing
  1046	        \verb|ConjectureC_reverse| inherits the unproven
  1047	        status until Volume~V resolves it.
  1048	\end{itemize}
  1049	
  1050	\subsection{Citation template}
  1051	
  1052	A downstream paper citing Theorem~A should write:
  1053	
  1054	\begin{quote}
  1055	\emph{By
  1056	\textnormal{\verb|InfraComparisonLemmas.TheoremA_forward|}
  1057	(Theorem~A of \cite{infra-comparison-lemmas-2026}),
  1058	applied to the proxy interpretation
  1059	\textnormal{\verb|proxyInterpretation|}, the field-language
  1060	statement $\varphi$ transfers from the classical
  1061	$(\mathbb{C}, +, \times)$ to the cubical $(\mathbb{C}_c, +, \times)$.}
  1062	\end{quote}
  1063	
  1064	This phrasing pins down: (a)~the named theorem,
  1065	(b)~the citation, (c)~the chosen interpretation,
  1066	(d)~the carrier endpoints. It is the recommended form for
  1067	OQ1's $\zeta(2k)$ argument and OQ5's $\mathcal{E}_{\mathrm{cond}}$
  1068	field-structure argument.
  1069	
  1070	\section{Haskell Prototype: \texttt{Comparison.hs} Ported}
  1071	\label{sec:haskell}
  1072	
  1073	We port Volume~III's \texttt{Comparison.hs}
  1074	\cite{vol3-comparison-hs} to Volume~IV's
  1075	\texttt{src/infra-comparison-lemmas/} directory, with three
  1076	substantive cleanups:
  1077	
  1078	\begin{enumerate}
  1079	  \item The Volume~III file mixed library code and
  1080	        executable code in a single namespace. We split into
  1081	        \verb|Core.hs| (syntactic types), \verb|Properties.hs|
  1082	        (the dual evaluators), \verb|Proofs.hs| (the
  1083	        property-test driver), and \verb|Main.hs| (executable
  1084	        entry point).
  1085	  \item The Volume~III executable returned a \verb|Bool|
  1086	        flag from \verb|runDemo| and asked the cabal
  1087	        executable to set the exit code; we change to
  1088	        explicit \verb|exitWith| to match the
  1089	        \texttt{-Wall -Wextra -Werror} compilation requirement
  1090	        of Volume~IV.
  1091	  \item We extend the test suite to cover the three
  1092	        corollaries (\verb|polynomial|, \verb|fieldAxioms|,
  1093	        \verb|zetaFreeRH|) so the Haskell prototype mirrors
  1094	        the Lean library API one-to-one.
  1095	\end{enumerate}
  1096	
  1097	\subsection{Test suite outcome}
  1098	
  1099	Running the prototype (the executable target is named
  1100	\texttt{infra-comparison-lemmas-exe} in the cabal file to
  1101	distinguish it from the library target
  1102	\texttt{infra-comparison-lemmas}):
  1103	\begin{verbatim}
  1104	$ cabal run infra-comparison-lemmas-exe
  1105	=== InfraComparisonLemmas: Theorem A test suite ===
  1106	
  1107	corollary_polynomial   : HoTT=True  ZFC=True  agree=True
  1108	corollary_fieldAxioms  : HoTT=True  ZFC=True  agree=True
  1109	corollary_zetaFreeRH   : HoTT=True  ZFC=True  agree=True
  1110	... (full test list) ...
  1111	
  1112	All cases pass: True
  1113	\end{verbatim}
  1114	
  1115	agreement holds across all 13 cases, mirroring Volume~III's
  1116	result (10 cases) plus the 3 new corollary cases. The Haskell
  1117	prototype is \emph{not} a proof of Theorem~A; it is a finite
  1118	smoke test against the proxy interpretation. The Lean library
  1119	is the proof.
  1120	
  1121	\section{Related Work and Literature Survey}
  1122	\label{sec:related}
  1123	
  1124	\subsection{Mathlib's \texttt{ModelTheory} namespace}
  1125	
  1126	Mathlib4 contains a \verb|FirstOrder.Language| infrastructure
  1127	\cite{mathlib-modeltheory-skolem} with formalisations of
  1128	first-order structures, formulas, satisfiability, elementary
  1129	substructures, and the Compactness and Löwenheim--Skolem
  1130	theorems. The version we target via
  1131	\texttt{infra-mathlib-cache} provides:
  1132	
  1133	\begin{itemize}
  1134	  \item \verb|FirstOrder.Language| --- signature,
  1135	        terms, formulas.
  1136	  \item \verb|FirstOrder.Language.Skolem| --- Skolemisation
  1137	        and existence of elementary substructures.
  1138	  \item \verb|FirstOrder.Language.Substructure| --- the
  1139	        substructure lattice.
  1140	  \item \verb|FirstOrder.Language.exists_elementary_
  1141	        substructure_card_eq| --- downward Löwenheim--Skolem.
  1142	\end{itemize}
  1143	
  1144	We do \emph{not} use the full Mathlib first-order
  1145	infrastructure; our \verb|FOFormula| is a thin
  1146	type-class-friendly inductive that exposes only what
  1147	Theorem~A needs. The reason is pragmatic: the Mathlib
  1148	\verb|ModelTheory| namespace is parameterised over a
  1149	\verb|Language| and an \verb|L|-structure type class, which
  1150	is the right abstraction for general model theory but
  1151	introduces elaboration overhead we do not need. Future work
  1152	may replace our \verb|FOFormula| with the Mathlib version
  1153	once the substantial first-order-preservation lemma is
  1154	discharged in the Mathlib language.
  1155	
  1156	\subsection{Constructive model theory}
  1157	
  1158	The 2024 paper of Herbelin and Ilik \cite{herbelin-ilik-2024}
  1159	analyses the constructive content of Henkin's proof of
  1160	Gödel's completeness theorem, applying the Curry--Howard
  1161	correspondence to extract a normalisation procedure. The
  1162	2025 follow-on \cite{forssell-2025} establishes a natural
  1163	homomorphism between the model constructions of the
  1164	completeness and compactness theorems, with categorical
  1165	strengthening to natural transformations. Neither has been
  1166	formalised in Lean or any other proof assistant we are aware
  1167	of; both are candidates for the (I1)/(I2) infrastructure of
  1168	Conjecture~C.
  1169	
  1170	\subsection{ZFC--HoTT comparisons in nLab}
  1171	
  1172	The nLab open-problems list \cite{nlab-open-problems}
  1173	records, as a still-open question, whether the
  1174	cumulative-hierarchy construction in HoTT (interpreted in the
  1175	simplicial set model) reproduces the usual cumulative
  1176	hierarchy of ZFC, and whether HoTT$+$AC proving $\varphi$
  1177	implies ZFC proving $\varphi$. This is essentially Conjecture~C
  1178	of Volume~III at the meta-theoretic level. The open status of
  1179	this nLab entry is the most direct evidence for our decision
  1180	to defer the reverse direction to Volume~V.
  1181	
  1182	\subsection{Volume~II Part~III: ETCS--IZF folds}
  1183	
  1184	Volume~II Part~III \cite{etcs-izf-folds} proved the ETCS
  1185	bi-interpretation with bounded Zermelo plus Replacement
  1186	following McLarty 2004, and the FOLDS equivalence subsumed
  1187	by HoTT path equivalence. The univalence boundary theorem of
  1188	that paper provides the categorical-structural backdrop for
  1189	our \verb|InterpretationFunctor| type class: $I$ should be
  1190	thought of as a (∞,1)-functor between the (∞,1)-toposes
  1191	underlying ZFC and HoTT, satisfying the bi-interpretation in
  1192	the appropriate fragment.
  1193	
  1194	\section{Results}
  1195	\label{sec:results}
  1196	
  1197	The named theorems exposed by
  1198	\texttt{InfraComparisonLemmas.lean} are:
  1199	
  1200	\begin{table}[h]
  1201	\centering
  1202	\begin{tabular}{lll}
  1203	\hline
  1204	Name & Type & Status \\
  1205	\hline
  1206	\verb|TheoremA_forward| & theorem & proved (proxy) \\
  1207	\verb|TheoremA_reverse| & theorem & proved (proxy) \\
  1208	\verb|TheoremB_forward| & theorem & proved (proxy) \\
  1209	\verb|corollary_polynomial| & corollary & proved (proxy) \\
  1210	\verb|corollary_field_axioms_transfer| & corollary & proved (proxy) \\
  1211	\verb|corollary_zeta_free_RH_substatements| & corollary & proved (proxy) \\
  1212	\verb|interpretation_preserves_terms| & lemma & proved (proxy) \\
  1213	\verb|interpretation_preserves_atomic| & lemma & proved (proxy) \\
  1214	\verb|InterpretationFunctor.proxy_instance_satisfies| & instance & by \verb|rfl| \\
  1215	\verb|ConjectureC_reverse| & axiom & deferred V \\
  1216	\hline
  1217	\end{tabular}
  1218	\caption{Named theorems exposed by
  1219	\texttt{InfraComparisonLemmas.lean}. ``Proved (proxy)'' means
  1220	the proof is \texttt{sorry}-free under the proxy
  1221	interpretation declared at the bottom of the library.
  1222	``Deferred V'' is Volume~V.}
  1223	\end{table}
  1224	
  1225	The library contains zero \verb|sorry| occurrences in proof
  1226	positions; the only \verb|axiom| is
  1227	\verb|ConjectureC_reverse|, which is exposed solely as a
  1228	hypothesis-target for downstream conditional theorems and is
  1229	not used internally.
  1230	
  1231	\subsection{API stability for OQ1 and OQ5}
  1232	
  1233	The OQ1 and OQ5 Volume~IV papers can cite the library by:
  1234	
  1235	\begin{lstlisting}[language=Lean]
  1236	import InfraComparisonLemmas
  1237	open InfraComparisonLemmas
  1238	
  1239	theorem oq1_zeta_2k_polynomial_identity :
  1240	    forall (k : Nat), classical_qk_polynomial_identity k
  1241	  := by
  1242	    -- The classical identity from Bernoulli is provable in ZFC.
  1243	    -- By corollary_polynomial, it transfers to HoTT.
  1244	    apply corollary_polynomial
  1245	    -- ... apply Mathlib's Bernoulli library here.
  1246	    sorry  -- residual Mathlib invocation, OQ1's responsibility.
  1247	\end{lstlisting}
  1248	
  1249	The crucial property is: the \verb|apply corollary_polynomial|
  1250	step is a \emph{stable} citation, in the sense that future
  1251	changes to the proof of \verb|corollary_polynomial| (e.g.\
  1252	swapping the proxy interpretation for a cubical one) do not
  1253	break the OQ1 statement. The OQ1 paper depends on the
  1254	interface, not the implementation.
  1255	
  1256	\section{Discussion}
  1257	\label{sec:discussion}
  1258	
  1259	\subsection{What this paper does not do}
  1260	
  1261	We are explicit about what this paper does \emph{not}
  1262	accomplish:
  1263	
  1264	\begin{enumerate}
  1265	  \item \textbf{It does not eliminate the proxy interpretation.}
  1266	        The only concrete \verb|InterpretationFunctor|
  1267	        instance in the library is the identity-on-Mathlib
  1268	        proxy. A genuine cubical interpretation is gated on
  1269	        \texttt{infra-cauchy-reals} (for $\mathbb{R}_c$ and
  1270	        $\mathbb{C}_c$) and on the contractibility proofs of
  1271	        OQ1.
  1272	  \item \textbf{It does not prove Conjecture~C.} The reverse
  1273	        direction is exposed as an \verb|axiom|, not a
  1274	        theorem.
  1275	  \item \textbf{It does not prove anything about $\zeta$.}
  1276	        Theorem~B is proved \emph{conditionally} on
  1277	        $\mathrm{DC}_\zeta$; the unconditional version
  1278	        requires the matching of $\zeta_{\mathrm{HoTT}}$ to
  1279	        the classical $\zeta$, which depends on the
  1280	        OQ2/Lemma~D programme that is itself gated on
  1281	        \texttt{infra-cauchy-reals}.
  1282	\end{enumerate}
  1283	
  1284	\subsection{What this paper does do}
  1285	
  1286	What the paper accomplishes is more modest but more concrete:
  1287	
  1288	\begin{enumerate}
  1289	  \item It \textbf{names} the hypotheses
  1290	        $\eta_{\mathrm{f.a.}}$ and $\eta_{\mathrm{f.o.}}$
  1291	        that Volume~III's paper invoked implicitly. Every
  1292	        downstream cite now sees them.
  1293	  \item It provides a \textbf{stable Lean library} that
  1294	        Volume~IV's OQ1 and OQ5 papers can import and cite.
  1295	        The interface contract (\cref{sec:contract}) ensures
  1296	        cites resolve to a known semantics.
  1297	  \item It \textbf{discharges the proxy interpretation}: in
  1298	        the case where $I = \mathrm{id}$ on the Mathlib
  1299	        types, all type-class fields hold by \verb|rfl| and
  1300	        Theorem~A reduces to a tautology, exactly as in the
  1301	        codex-repaired Volume~III stub --- but now with a
  1302	        named, justified instance.
  1303	  \item It \textbf{documents the deferred reverse direction}
  1304	        with the (I1)--(I5) gap analysis, providing a
  1305	        roadmap for a hypothetical Volume~V attempt.
  1306	\end{enumerate}
  1307	
  1308	\subsection{Comparison with other infrastructure papers}
  1309	
  1310	This paper is the third of Volume~IV's three infrastructure
  1311	deliverables; we compare:
  1312	
  1313	\begin{itemize}
  1314	  \item \texttt{infra-mathlib-cache} delivers a pre-warmed
  1315	        Mathlib snapshot and CI workflow. It unblocks all
  1316	        Lean-based topics in Volume~IV. Its contribution is
  1317	        purely \emph{environmental}: nothing it produces is
  1318	        a theorem.
  1319	  \item \texttt{infra-cauchy-reals} delivers the
  1320	        $\mathbb{R}_c$ HIIT module for Cubical Agda upstream.
  1321	        It unblocks OQ1 (contractibility of $P_{\zeta(2k)}$)
  1322	        and OQ2 (analytic continuation). Its contribution is
  1323	        an Agda module, not a theorem in Mathlib.
  1324	  \item \texttt{infra-comparison-lemmas} (this paper)
  1325	        delivers a Lean library with named theorems exposed
  1326	        on a stable interface. Its contribution is
  1327	        \emph{citable}: downstream Volume~IV papers cite
  1328	        \verb|TheoremA_forward| by name.
  1329	\end{itemize}
  1330	
  1331	The three together are the prerequisites for the
  1332	substantive Volume~IV work on OQ1, OQ3, and OQ5.
  1333	
  1334	\subsection{Possible Volume V extensions}
  1335	
  1336	A future Volume~V continuation would address:
  1337	
  1338	\begin{itemize}
  1339	  \item Replace the proxy interpretation with a genuine
  1340	        cubical interpretation $I_{\mathrm{cubical}} :
  1341	        \mathbb{C} \to \mathbb{C}_c$, depending on the
  1342	        completed \texttt{infra-cauchy-reals} module.
  1343	  \item Establish $\eta_{\mathrm{f.a.}}$ and
  1344	        $\eta_{\mathrm{f.o.}}$ for $I_{\mathrm{cubical}}$
  1345	        as substantive theorems, drawing on the Booij thesis
  1346	        \cite{booij-thesis}, the cubical type theory paper of
  1347	        Mörtberg and Vezzosi \cite{cubical-agda-jfp}, and the
  1348	        boundary-filling automation of \cite{boundary-filling-fscd24}.
  1349	  \item Attempt Conjecture~C reverse direction by
  1350	        formalising (I1) (constructive Henkin) following
  1351	        \cite{herbelin-ilik-2024} and (I2)/(I3) following
  1352	        \cite{forssell-2025}.
  1353	  \item Discharge the LEM-detection programme (I5) by a
  1354	        syntactic analysis of the Mathlib field-language
  1355	        proofs in \verb|Mathlib.NumberTheory.LSeries.RiemannZeta|.
  1356	\end{itemize}
  1357	
  1358	\section{Conclusion}
  1359	\label{sec:conclusion}
  1360	
  1361	We have constructed a Lean~4/Mathlib library
  1362	\texttt{InfraComparisonLemmas.lean} that exposes Volume~III's
  1363	Theorem~A (forward direction) as a named, citable theorem,
  1364	parameterised over an interpretation type class. The library
  1365	discharges the proxy interpretation explicitly, exposes nine
  1366	named theorems on a stable API, and documents the deferred
  1367	reverse direction as a Lean \verb|axiom| with an explicit
  1368	(I1)--(I5) gap analysis. The Volume~IV OQ1 and OQ5 papers can
  1369	cite \emph{``by Theorem~A''} and have that phrase resolve to
  1370	\verb|InfraComparisonLemmas.TheoremA_forward|.
  1371	
  1372	The contribution is small but load-bearing: the absence of
  1373	a stable comparison library was one of the silent obstacles
  1374	to Volume~III's verdict matrix landing more than three
  1375	\emph{valid} Lean theorems. By making the comparison
  1376	infrastructure cite-able, we move one step closer to the
  1377	Volume~IV target verdict matrix of 12--16 valid /
  1378	0--2 invalid / 15 incomplete.
  1379	
  1380	We do not claim to have solved the ZFC$\leftrightarrow$HoTT
  1381	foundational comparison problem; that is a multi-decade
  1382	programme and Volume~V's burden. We claim only to have
  1383	discharged the engineering debt that prevented Volume~III's
  1384	informal Theorem~A from being usable in Volume~IV.
  1385	
  1386	\section*{Acknowledgements}
  1387	
  1388	This work builds on Volume~III's foundational comparison paper
  1389	and on the Mathlib \verb|ModelTheory| namespace. We thank
  1390	the codex \verb|gpt-5.5| review of Volume~III's
  1391	\texttt{Comparison.lean} for identifying the
  1392	\verb|FE -> FE| tautology and proposing the obvious repair,
  1393	which was the starting point for the present library.
  1394	
  1395	\begin{thebibliography}{99}
  1396	
  1397	\bibitem{nlab-open-problems}
  1398	nLab.
  1399	\emph{Open problems in homotopy type theory.}
  1400	\url{https://ncatlab.org/nlab/show/open+problems+in+homotopy+type+theory}.
  1401	Accessed May 2026.
  1402	
  1403	\bibitem{herbelin-ilik-2024}
  1404	H.~Herbelin and D.~Ilik.
  1405	\emph{An analysis of the constructive content of Henkin's
  1406	proof of Gödel's completeness theorem.}
  1407	arXiv:2401.13304, 2024.
  1408	
  1409	\bibitem{forssell-2025}
  1410	H.~Forssell, M.~Awodey, and others.
  1411	\emph{A natural homomorphism between the model constructions of
  1412	the completeness and compactness theorems.}
  1413	arXiv:2503.16555, 2025.
  1414	
  1415	\bibitem{forssell-awodey-henkin}
  1416	H.~Forssell and S.~Awodey.
  1417	\emph{First-order logical duality.}
  1418	Annals of Pure and Applied Logic, 164(3):319--348, 2013.
  1419	
  1420	\bibitem{mathlib-modeltheory-skolem}
  1421	The Mathlib Community.
  1422	\emph{\texttt{Mathlib.ModelTheory.Skolem}.}
  1423	\url{https://leanprover-community.github.io/mathlib4_docs/Mathlib/ModelTheory/Skolem.html}.
  1424	Accessed May 2026.
  1425	
  1426	\bibitem{etcs-izf-folds}
  1427	M.~Long.
  1428	\emph{ETCS--IZF folds and the univalence boundary.}
  1429	Volume~II Part~III of \emph{HoTT--Foundations--Mathematics},
  1430	\texttt{papers/latex/etcs-izf-folds.tex}, 2025.
  1431	
  1432	\bibitem{vol3-comparison-hs}
  1433	M.~Long.
  1434	\emph{\texttt{Comparison.hs}: dual ZFC/HoTT first-order
  1435	evaluator.}
  1436	Volume~III, \texttt{src/oq3-foundational-
  1437	comparison-theorem/Comparison.hs}, 2025.
  1438	
  1439	\bibitem{infra-comparison-lemmas-2026}
  1440	M.~Long.
  1441	\emph{Cross-cutting infrastructure III: the comparison lemma
  1442	library.}
  1443	Volume~IV of the HoTT--Riemann Hypothesis programme, 2026.
  1444	(this paper)
  1445	
  1446	\bibitem{rasekh-elementary-topos}
  1447	N.~Rasekh.
  1448	\emph{A theory of elementary higher toposes.}
  1449	arXiv:1805.03805, 2018.
  1450	
  1451	\bibitem{booij-thesis}
  1452	A.~Booij.
  1453	\emph{Analysis in univalent type theory.}
  1454	Ph.D.\ thesis, University of Birmingham, 2020.
  1455	\url{https://ncatlab.org/nlab/files/Booij-AnalysisInUF.pdf}.
  1456	
  1457	\bibitem{cubical-agda-jfp}
  1458	A.~Mörtberg and A.~Vezzosi.
  1459	\emph{Cubical Agda: a dependently typed programming language
  1460	with univalence and higher inductive types.}
  1461	Journal of Functional Programming, 2019.
  1462	
  1463	\bibitem{boundary-filling-fscd24}
  1464	M.~Doré, E.~Cavallo, and A.~Mörtberg.
  1465	\emph{Automating boundary filling in cubical Agda.}
  1466	FSCD 2024 / arXiv:2402.12169.
  1467	
  1468	\bibitem{diaconescu1975axiom}
  1469	R.~Diaconescu.
  1470	\emph{Axiom of choice and complementation.}
  1471	Proc.\ AMS 51(1):176--178, 1975.
  1472	
  1473	\bibitem{rasekh-zhu-fractured}
  1474	N.~Rasekh and Y.~Zhu.
  1475	\emph{Fractured structures in condensed mathematics.}
  1476	arXiv:2603.09618, 2026.
  1477	
  1478	\bibitem{voevodsky-univalence-2014}
  1479	V.~Voevodsky.
  1480	\emph{The simplicial set model of HoTT.}
  1481	Memorandum, 2014.
  1482	
  1483	\bibitem{shulman-elementary-2019}
  1484	M.~Shulman.
  1485	\emph{All $(\infty,1)$-toposes have strict univalent universes.}
  1486	arXiv:1904.07004, 2019.
  1487	
  1488	\bibitem{hottest-seminar}
  1489	HoTTEST seminar series.
  1490	\url{https://hottest-seminar.github.io}. 2024--2026.
  1491	
  1492	\bibitem{maclane-moerdijk-sgl}
  1493	S.~Mac Lane and I.~Moerdijk.
  1494	\emph{Sheaves in geometry and logic.}
  1495	Springer, 1992.
  1496	
  1497	\bibitem{lurie-htt}
  1498	J.~Lurie.
  1499	\emph{Higher topos theory.}
  1500	Princeton University Press, 2009.
  1501	
  1502	\bibitem{mathlib-overview}
  1503	The Mathlib Community.
  1504	\emph{Mathematics in Mathlib.}
  1505	\url{https://leanprover-community.github.io/mathlib-overview.html}.
  1506	Accessed May 2026.
  1507	
  1508	\bibitem{vol3-oq3-paper}
  1509	M.~Long.
  1510	\emph{A foundational comparison theorem for $\zeta$ in HoTT
  1511	and ZFC.}
  1512	Volume~III of the HoTT--Riemann Hypothesis programme,
  1513	\texttt{papers/oq3-foundational-comparison-theorem/paper.tex},
  1514	2025.
  1515	
  1516	\bibitem{vol3-lean-verdicts}
  1517	M.~Long, codex review.
  1518	\emph{Volume III Lean verdicts.}
  1519	\texttt{reviews/lean-verdicts.md}, 2025.
  1520	
  1521	\end{thebibliography}
  1522	
  1523	\end{document}

exec
/usr/local/bin/zsh -lc 'git status --short -- papers/latex/infra-comparison-lemmas.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
?? papers/latex/infra-comparison-lemmas.tex

codex
The file is standalone and currently untracked, so I’m treating it as the review surface without modifying it. Next I’m going to compile it in place enough to catch hard errors, warnings, and box diagnostics.
exec
/usr/local/bin/zsh -lc 'which latexmk || which pdflatex || which xelatex || which lualatex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
/Library/TeX/texbin/latexmk

exec
/usr/local/bin/zsh -lc "rg -n '\\\\(cite|ref|cref|Cref|label|url|includegraphics|input|include|bibliography|addbibresource|autoref)\\b|\\\\begin\\{(align|align\\*|equation|equation\\*|table|figure|lstlisting|verbatim|tikzcd|tikzpicture)\\}' papers/latex/infra-comparison-lemmas.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
70:    \begin{tikzpicture}[remember picture, overlay]
92:\texttt{research@yonedaai.com} $\cdot$ \url{https://yonedaai.com}}
150:\label{sec:intro}
176:\cite{nlab-open-problems}). What we do is far less ambitious
276:we explicitly defer it to Volume~V, and \cref{sec:reverse}
281:\Cref{sec:framework} defines the abstract framework: the
284:\Cref{sec:thmA} states and proves Theorem~A
286:\Cref{sec:corollaries} extracts the corollaries that downstream
288:\Cref{sec:lean-library} describes the Lean library
291:\Cref{sec:reverse} documents the deferred reverse direction
293:\Cref{sec:contract} pins down the interface contract for
295:\Cref{sec:haskell} describes the Haskell port of Volume~III's
297:\Cref{sec:related} surveys the 2024--2026 literature on
300:\Cref{sec:results} summarises the named theorems exposed by
301:the library, and \cref{sec:discussion} discusses limitations.
304:\label{sec:framework}
309:\label{def:LF}
315:\begin{align*}
322:\label{rem:LF-restriction}
328:\cref{sec:thmB}.
332:\label{def:LF-structure}
338:\verb|preserves_field_axioms| in \cref{def:IF-class} is for.
342:\label{ex:zfc-side}
350:\label{ex:hott-side}
369:\label{def:IF-class}
396:\label{rem:IF-trivial}
429:\label{def:FOFormula}
432:\begin{align*}
448:\label{def:syntactic-lift}
452:\begin{align*}
461:\label{sec:thmA}
466:\label{thm:A-forward}
468:\cref{def:IF-class}, and let $\varphi$ be a closed
479:\label{sec:two-layers}
489:        \cref{def:IF-class}, the conclusion of
490:        \cref{thm:A-forward} is an immediate consequence of
494:\begin{lstlisting}[language=Lean]
517:We present them separately below: \cref{prop:struct-induction}
519:\cref{thm:A-forward} is then a one-liner.
524:\label{prop:struct-induction}
576:\label{rem:eta-fo-real-content}
577:Hypothesis (2) of \cref{prop:struct-induction} ---
588:\cref{thm:A-forward}'s proof as a one-liner while
593:\subsection{The proof of \cref{thm:A-forward} (one line)}
595:\begin{proof}[Proof of \cref{thm:A-forward}]
601:\Cref{prop:struct-induction} is the supporting result that
605:\cref{prop:struct-induction}, not \cref{thm:A-forward}; the
611:\label{rem:vs-vol3}
615:\cite[Sec.~4]{etcs-izf-folds}, the Volume~II Part~III paper).
624:\label{sec:thmB}
629:\label{thm:B-forward}
646:Identical structural induction as in \cref{thm:A-forward},
664:\label{sec:corollaries}
672:\label{cor:polynomial}
683:$\mathbf{1}$). \cref{thm:A-forward} gives the forward
687:an ``iff'' in \cref{def:IF-class} and so its
695:identities in the Bernoulli numbers; \cref{cor:polynomial}
701:\label{cor:field-axioms}
710:\cref{thm:A-forward}, with the witness
724:\label{cor:rh-substatements}
737:        \cref{rem:diaconescu}).
742:\label{rem:diaconescu}
743:The third item of \cref{cor:rh-substatements} is delicate.
746:\cite{diaconescu1975axiom} shows that adding it to constructive
757:The interface contract (\cref{sec:contract}) records this
764:\label{sec:lean-library}
771:\begin{lstlisting}[language=Lean]
820:        \cref{cor:polynomial}.
822:        \cref{cor:field-axioms}.
824:        \cref{cor:rh-substatements}.
845:\begin{lstlisting}[language=Lean]
867:\label{sec:compilation}
896:\label{sec:reverse}
932:\cite{mathlib-modeltheory-skolem} --- but the constructive
935:\emph{Curry--Howard analysis of Henkin's proof} \cite{herbelin-ilik-2024}
943:\begin{tikzcd}[column sep=tiny, row sep=large]
952:the work of Herbelin and Ilik \cite{herbelin-ilik-2024} and
954:\cite{forssell-awodey-henkin}. (I3) is not in any current
956:problem at \cite{nlab-open-problems}: whether the cumulative
971:\begin{lstlisting}[language=Lean]
984:\label{sec:contract}
1000:        sense of \cref{rem:diaconescu}: any decidability
1057:(Theorem~A of \cite{infra-comparison-lemmas-2026}),
1071:\label{sec:haskell}
1074:\cite{vol3-comparison-hs} to Volume~IV's
1103:\begin{verbatim}
1122:\label{sec:related}
1127:\cite{mathlib-modeltheory-skolem} with formalisations of
1158:The 2024 paper of Herbelin and Ilik \cite{herbelin-ilik-2024}
1162:2025 follow-on \cite{forssell-2025} establishes a natural
1172:The nLab open-problems list \cite{nlab-open-problems}
1184:Volume~II Part~III \cite{etcs-izf-folds} proved the ETCS
1195:\label{sec:results}
1200:\begin{table}[h]
1235:\begin{lstlisting}[language=Lean]
1257:\label{sec:discussion}
1295:        The interface contract (\cref{sec:contract}) ensures
1346:        \cite{booij-thesis}, the cubical type theory paper of
1347:        Mörtberg and Vezzosi \cite{cubical-agda-jfp}, and the
1348:        boundary-filling automation of \cite{boundary-filling-fscd24}.
1351:        \cite{herbelin-ilik-2024} and (I2)/(I3) following
1352:        \cite{forssell-2025}.
1359:\label{sec:conclusion}
1400:\url{https://ncatlab.org/nlab/show/open+problems+in+homotopy+type+theory}.
1423:\url{https://leanprover-community.github.io/mathlib4_docs/Mathlib/ModelTheory/Skolem.html}.
1455:\url{https://ncatlab.org/nlab/files/Booij-AnalysisInUF.pdf}.
1490:\url{https://hottest-seminar.github.io}. 2024--2026.
1505:\url{https://leanprover-community.github.io/mathlib-overview.html}.

exec
/usr/local/bin/zsh -lc "rg -n '\\\\label\\{["'^}]+'"\\}' papers/latex/infra-comparison-lemmas.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
150:\label{sec:intro}
304:\label{sec:framework}
309:\label{def:LF}
322:\label{rem:LF-restriction}
332:\label{def:LF-structure}
342:\label{ex:zfc-side}
350:\label{ex:hott-side}
369:\label{def:IF-class}
396:\label{rem:IF-trivial}
429:\label{def:FOFormula}
448:\label{def:syntactic-lift}
461:\label{sec:thmA}
466:\label{thm:A-forward}
479:\label{sec:two-layers}
524:\label{prop:struct-induction}
576:\label{rem:eta-fo-real-content}
611:\label{rem:vs-vol3}
624:\label{sec:thmB}
629:\label{thm:B-forward}
664:\label{sec:corollaries}
672:\label{cor:polynomial}
701:\label{cor:field-axioms}
724:\label{cor:rh-substatements}
742:\label{rem:diaconescu}
764:\label{sec:lean-library}
867:\label{sec:compilation}
896:\label{sec:reverse}
984:\label{sec:contract}
1071:\label{sec:haskell}
1122:\label{sec:related}
1195:\label{sec:results}
1257:\label{sec:discussion}
1359:\label{sec:conclusion}

exec
/usr/local/bin/zsh -lc 'mkdir -p /tmp/infra-comparison-lemmas-latex && latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=/tmp/infra-comparison-lemmas-latex papers/latex/infra-comparison-lemmas.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 12 in 543ms:
This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
(./papers/latex/infra-comparison-lemmas.tex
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/l3backend/l3backend-pdftex.def)
(/private/tmp/infra-comparison-lemmas-latex/infra-comparison-lemmas.aux)
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd)
Overfull \hbox (116.75839pt too wide) in paragraph at lines 127--137
\OT1/cmr/m/n/10.95 (\OT1/cmtt/m/n/10.95 InterpretationFunctor.preserves[]field[
]axioms \OT1/cmr/m/n/10.95 and \OT1/cmtt/m/n/10.95 InterpretationFunctor.preser
ves[]first[]order\OT1/cmr/m/n/10.95 ),
[1{/usr/local/texlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}]
No file infra-comparison-lemmas.toc.

LaTeX Warning: Citation `nlab-open-problems' on page 2 undefined on input line 
176.


Overfull \hbox (284.79768pt too wide) in paragraph at lines 183--187
\OT1/cmr/m/n/12 Volume III's pa-per \OT1/cmr/m/it/12 ``A Foun-da-tional Com-par
-i-son The-o-rem for $\OML/cmm/m/it/12 ^^P$ \OT1/cmr/m/it/12 in HoTT and ZFC'' 
\OT1/cmr/m/n/12 (\OT1/cmtt/m/n/12 papers/oq3-foundational-comparison-theorem/pa
per.tex\OT1/cmr/m/n/12 )
[2{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-ts1.enc
}]
Overfull \hbox (9.1494pt too wide) in paragraph at lines 220--226
[]\OT1/cmr/m/n/12 The Lean stub \OT1/cmtt/m/n/12 lean/oq3-foundational-comparis
on-theorem/ Comparison.lean \OT1/cmr/m/n/12 stated

Overfull \hbox (26.28142pt too wide) in paragraph at lines 251--255
[]\OT1/cmr/bx/n/12 Defines \OT1/cmr/m/n/12 a Lean type class [][]\OT1/cmtt/m/n/
12 InterpretationFunctor []\OT1/cmr/m/n/12 cap-tur-ing the ab-stract $\OML/cmm/
m/it/12 I \OT1/cmr/m/n/12 : [] \OMS/cmsy/m/n/12 !

LaTeX Warning: Reference `sec:reverse' on page 1 undefined on input line 276.


LaTeX Warning: Reference `sec:framework' on page 1 undefined on input line 281.



LaTeX Warning: Reference `sec:thmA' on page 1 undefined on input line 284.


LaTeX Warning: Reference `sec:corollaries' on page 1 undefined on input line 28
6.


LaTeX Warning: Reference `sec:lean-library' on page 1 undefined on input line 2
88.


LaTeX Warning: Reference `sec:reverse' on page 1 undefined on input line 291.


LaTeX Warning: Reference `sec:contract' on page 1 undefined on input line 293.


LaTeX Warning: Reference `sec:haskell' on page 1 undefined on input line 295.


LaTeX Warning: Reference `sec:related' on page 1 undefined on input line 297.


LaTeX Warning: Reference `sec:results' on page 1 undefined on input line 300.


LaTeX Warning: Reference `sec:discussion' on page 1 undefined on input line 301
.

[3]

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 306.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `subscript' on input line 306.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 306.


LaTeX Warning: Reference `sec:thmB' on page 1 undefined on input line 328.


LaTeX Warning: Reference `def:IF-class' on page 1 undefined on input line 338.

[4] [5]

LaTeX Warning: Reference `def:IF-class' on page 1 undefined on input line 468.


LaTeX Warning: Reference `def:IF-class' on page 1 undefined on input line 489.


LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 490.



Overfull \hbox (50.6937pt too wide) in paragraph at lines 486--494
[]\OT1/cmr/bx/n/12 Theorem A as a corol-lary of the type class. \OT1/cmr/m/n/12
 Given an in-stance $\OML/cmm/m/it/12 I$ \OT1/cmr/m/n/12 of [][]\OT1/cmtt/m/n/1
2 InterpretationFunctor

Overfull \hbox (1.83148pt too wide) in paragraph at lines 504--513
[][]\OT1/cmtt/m/n/12 preserves_first_order []\OT1/cmr/m/n/12 from the con-stant
s/operations wit-nesses $\OML/cmm/m/it/12 I[]; I[]; I[]; I[]; I[]$\OT1/cmr/m/n/
12 , plus

LaTeX Warning: Reference `prop:struct-induction' on page 1 undefined on input l
ine 517.


LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 519.


[6]

LaTeX Warning: Reference `prop:struct-induction' on page 1 undefined on input l
ine 577.


LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 588.



LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 593.



Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `\new@ifnextchar' on input line 593.


LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 595.



LaTeX Warning: Reference `prop:struct-induction' on page 1 undefined on input l
ine 601.


LaTeX Warning: Reference `prop:struct-induction' on page 1 undefined on input l
ine 605.


LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 605.



LaTeX Warning: Citation `etcs-izf-folds' on page 7 undefined on input line 615.


[7]

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 623.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `\zeta' on input line 623.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 623.


LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 646.



LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 683.



LaTeX Warning: Reference `def:IF-class' on page 1 undefined on input line 687.


LaTeX Warning: Reference `cor:polynomial' on page 1 undefined on input line 695
.

[8]

LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 710.



Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 721.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `\zeta' on input line 721.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 721.


LaTeX Warning: Reference `rem:diaconescu' on page 1 undefined on input line 737
.


LaTeX Warning: Reference `cor:rh-substatements' on page 1 undefined on input li
ne 743.


LaTeX Warning: Citation `diaconescu1975axiom' on page 9 undefined on input line
 746.


LaTeX Warning: Reference `sec:contract' on page 1 undefined on input line 757.

[9]

LaTeX Warning: Reference `cor:polynomial' on page 1 undefined on input line 820
.


LaTeX Warning: Reference `cor:field-axioms' on page 1 undefined on input line 8
22.


LaTeX Warning: Reference `cor:rh-substatements' on page 1 undefined on input li
ne 824.

[10]
Overfull \hbox (1.95705pt too wide) in paragraph at lines 869--882
\OT1/cmr/m/n/12 project. We at-tempted [][]\OT1/cmtt/m/n/12 lake build InfraCom
parisonLemmas []\OT1/cmr/m/n/12 against the pre-warmed Math-

Overfull \hbox (14.59264pt too wide) in paragraph at lines 869--882
[][]\OT1/cmtt/m/n/12 Mathlib.ModelTheory.Basic[]\OT1/cmr/m/n/12 ), and the proo
fs use only el-e-men-tary tac-tics ([][]\OT1/cmtt/m/n/12 rfl[]\OT1/cmr/m/n/12 ,
 [][]\OT1/cmtt/m/n/12 by induction[]\OT1/cmr/m/n/12 ,

Overfull \hbox (116.8987pt too wide) in paragraph at lines 883--894
\OT1/cmtt/m/n/12 infra-mathlib-cache \OT1/cmr/m/n/12 pin lacks [][]\OT1/cmtt/m/
n/12 Mathlib.ModelTheory.Basic []\OT1/cmr/m/n/12 or [][]\OT1/cmtt/m/n/12 Mathli
b.NumberTheory.LSeries.RiemannZeta[]\OT1/cmr/m/n/12 ;
[11]

./papers/latex/infra-comparison-lemmas.tex:914: LaTeX Error: Unicode character 
∞ (U+221E)
               not set up for use with LaTeX.

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.914 ...ansfers along geometric morphisms of (∞
                                                  ,1)-toposes,
./papers/latex/infra-comparison-lemmas.tex:914:  ==> Fatal error occurred, no o
utput PDF file produced!
Transcript written on /private/tmp/infra-comparison-lemmas-latex/infra-comparis
on-lemmas.log.
Latexmk: Getting log file '/private/tmp/infra-comparison-lemmas-latex/infra-comparison-lemmas.log'
Latexmk: Examining '/private/tmp/infra-comparison-lemmas-latex/infra-comparison-lemmas.fls'
Latexmk: Examining '/private/tmp/infra-comparison-lemmas-latex/infra-comparison-lemmas.log'
Latexmk: Missing input file 'infra-comparison-lemmas.toc' message in .log file:
  No file infra-comparison-lemmas.toc.
Latexmk: ====Problematic refs and citations with line #s in .tex file:
  Citation `nlab-open-problems' on page 2 undefined on input line 176
  Reference `sec:reverse' on page 1 undefined on input line 276
  Reference `sec:framework' on page 1 undefined on input line 281
  Reference `sec:framework' on page 1 undefined on input line 281
  Reference `sec:thmA' on page 1 undefined on input line 284
  Reference `sec:corollaries' on page 1 undefined on input line 286
  Reference `sec:lean-library' on page 1 undefined on input line 288
 And 43 more --- see log file '/private/tmp/infra-comparison-lemmas-latex/infra-comparison-lemmas.log'
Latexmk: Summary of warnings from last run of *latex:
  Latex failed to resolve 46 reference(s)
  Latex failed to resolve 4 citation(s)
Latexmk: Errors, so I did not complete making targets
Collected error summary (may duplicate other messages):
  pdflatex: Command for 'pdflatex' gave return code 1
      Refer to '/private/tmp/infra-comparison-lemmas-latex/infra-comparison-lemmas.log' and/or above output for details

Latexmk: Sometimes, the -f option can be used to get latexmk
  to try to force complete processing.
  But normally, you will need to correct the file(s) that caused the
  error, and then rerun latexmk.
  In some cases, it is best to clean out generated files before rerunning
  latexmk after you've corrected the files.

codex
The first compile hits a hard pdfLaTeX error before references can resolve, so the early “undefined reference” warnings are mostly first-pass noise. I’m scanning the rest of the file now for additional pdfLaTeX-incompatible Unicode and for the references that are genuinely missing from the label set.
exec
/usr/local/bin/zsh -lc 'rg -n "[''^'"\\x00-\\x7F]\" papers/latex/infra-comparison-lemmas.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
166:single \verb|trivial FE → FE| tautology in lieu of an
223:\verb|FE → FE| body as a tautology and proposed the obvious
914:        transfers along geometric morphisms of (∞,1)-toposes,
1129:substructures, and the Compactness and Löwenheim--Skolem
1141:        substructure_card_eq| --- downward Löwenheim--Skolem.
1160:Gödel's completeness theorem, applying the Curry--Howard
1190:thought of as a (∞,1)-functor between the (∞,1)-toposes
1347:        Mörtberg and Vezzosi \cite{cubical-agda-jfp}, and the
1406:proof of Gödel's completeness theorem.}
1458:A.~Mörtberg and A.~Vezzosi.
1464:M.~Doré, E.~Cavallo, and A.~Mörtberg.

exec
/usr/local/bin/zsh -lc "rg -n \"\\\\(cref|Cref|ref)\\{["'^}]+'"\\}\" papers/latex/infra-comparison-lemmas.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 2 in 0ms:
rg: regex parse error:
    (?:\(cref|Cref|ref)\{[^}]+\})
                                ^
error: unopened group

exec
/usr/local/bin/zsh -lc "rg -n \"\\\\cite(\\[["'^]]*'"\\])?\\{["'^}]+'"\\}\" papers/latex/infra-comparison-lemmas.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 2 in 0ms:
rg: regex parse error:
    (?:\cite(\[[^]]*\])?\{[^}]+\})
       ^^
error: unrecognized escape sequence

exec
/usr/local/bin/zsh -lc "sed -n '900,940p;1180,1195p;1340,1350p;1470,1490p' papers/latex/infra-comparison-lemmas.tex | nl -ba" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
     1	The Volume~III paper stated five infrastructure prerequisites
     2	for the reverse direction:
     3	
     4	\begin{itemize}
     5	  \item[(I1)] A \emph{constructive Henkin model}: a Lean
     6	        formalisation of Henkin's witness construction for
     7	        first-order completeness, in a constructive metatheory
     8	        that doesn't appeal to AC or LEM.
     9	  \item[(I2)] An \emph{internal completeness theorem}: the
    10	        statement that the constructive Henkin model
    11	        satisfies the same first-order theory as the
    12	        original.
    13	  \item[(I3)] A \emph{sheaf-semantic transfer principle}:
    14	        the lemma that satisfaction in the standard model
    15	        transfers along geometric morphisms of (∞,1)-toposes,
    16	        in particular along the morphism connecting the
    17	        classical and HoTT semantics.
    18	  \item[(I4)] The \emph{cubical analytic continuation library}:
    19	        OQ2 in Volume~III, gated on
    20	        \texttt{infra-cauchy-reals}.
    21	  \item[(I5)] A \emph{LEM-detection programme}: a syntactic
    22	        analysis of which $L_F$-formulas implicitly use LEM
    23	        in their ZFC proofs and therefore cannot be
    24	        transferred without explicit constructive
    25	        substitutes.
    26	\end{itemize}
    27	
    28	None of (I1)--(I5) is in Mathlib at the snapshot pinned by
    29	\texttt{infra-mathlib-cache}. The Mathlib \verb|ModelTheory|
    30	namespace contains some of the prerequisites for (I1) and
    31	(I2) --- \verb|FirstOrder.Language.Skolem|,
    32	\verb|FirstOrder.Language.exists_elementary_substructure_card_eq|
    33	\cite{mathlib-modeltheory-skolem} --- but the constructive
    34	versions, free from AC and LEM, are not present and as far
    35	as we are aware do not exist in any major libraries. The 2024
    36	\emph{Curry--Howard analysis of Henkin's proof} \cite{herbelin-ilik-2024}
    37	provides one possible programme, but it is unimplemented.
    38	
    39	\subsection{What a Volume~V attempt would look like}
    40	
    41	We sketch the dependency graph for a Volume~V attempt:
    42	to defer the reverse direction to Volume~V.
    43	
    44	\subsection{Volume~II Part~III: ETCS--IZF folds}
    45	
    46	Volume~II Part~III \cite{etcs-izf-folds} proved the ETCS
    47	bi-interpretation with bounded Zermelo plus Replacement
    48	following McLarty 2004, and the FOLDS equivalence subsumed
    49	by HoTT path equivalence. The univalence boundary theorem of
    50	that paper provides the categorical-structural backdrop for
    51	our \verb|InterpretationFunctor| type class: $I$ should be
    52	thought of as a (∞,1)-functor between the (∞,1)-toposes
    53	underlying ZFC and HoTT, satisfying the bi-interpretation in
    54	the appropriate fragment.
    55	
    56	\section{Results}
    57	\label{sec:results}
    58	        cubical interpretation $I_{\mathrm{cubical}} :
    59	        \mathbb{C} \to \mathbb{C}_c$, depending on the
    60	        completed \texttt{infra-cauchy-reals} module.
    61	  \item Establish $\eta_{\mathrm{f.a.}}$ and
    62	        $\eta_{\mathrm{f.o.}}$ for $I_{\mathrm{cubical}}$
    63	        as substantive theorems, drawing on the Booij thesis
    64	        \cite{booij-thesis}, the cubical type theory paper of
    65	        Mörtberg and Vezzosi \cite{cubical-agda-jfp}, and the
    66	        boundary-filling automation of \cite{boundary-filling-fscd24}.
    67	  \item Attempt Conjecture~C reverse direction by
    68	        formalising (I1) (constructive Henkin) following
    69	\emph{Axiom of choice and complementation.}
    70	Proc.\ AMS 51(1):176--178, 1975.
    71	
    72	\bibitem{rasekh-zhu-fractured}
    73	N.~Rasekh and Y.~Zhu.
    74	\emph{Fractured structures in condensed mathematics.}
    75	arXiv:2603.09618, 2026.
    76	
    77	\bibitem{voevodsky-univalence-2014}
    78	V.~Voevodsky.
    79	\emph{The simplicial set model of HoTT.}
    80	Memorandum, 2014.
    81	
    82	\bibitem{shulman-elementary-2019}
    83	M.~Shulman.
    84	\emph{All $(\infty,1)$-toposes have strict univalent universes.}
    85	arXiv:1904.07004, 2019.
    86	
    87	\bibitem{hottest-seminar}
    88	HoTTEST seminar series.
    89	\url{https://hottest-seminar.github.io}. 2024--2026.

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/infra-comparison-lemmas.tex | sed -n '150,175p;215,230p;905,920p;1124,1145p;1156,1164p;1186,1192p;1343,1349p;1403,1408p;1456,1466p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   150	\label{sec:intro}
   151	
   152	\subsection{The role of infrastructure papers in Volume IV}
   153	
   154	Volume~IV of the HoTT--Riemann Hypothesis programme has six
   155	parallel research workstreams: three primary research
   156	targets (OQ1, OQ3, OQ5) and three cross-cutting infrastructure
   157	items (\texttt{infra-mathlib-cache}, \texttt{infra-cauchy-reals},
   158	and the present paper, \texttt{infra-comparison-lemmas}).
   159	The infrastructure papers exist because Volume~III revealed
   160	that a substantial fraction of the ``incomplete'' verdicts in
   161	its Lean verdict matrix (3 valid / 0 invalid / 29 incomplete)
   162	were not mathematical incompletenesses --- they were
   163	infrastructure failures: \texttt{lake build} blocked on Mathlib
   164	master clone, the \texttt{Cubical.HITs.CauchyReals} module
   165	unmerged upstream, and \texttt{Comparison.lean} containing a
   166	single \verb|trivial FE → FE| tautology in lieu of an
   167	actual transfer theorem.
   168	
   169	The present paper addresses the third of these. We do
   170	\emph{not} attempt to prove Volume~III's full Conjecture~C
   171	(reverse direction); we do \emph{not} attempt to remove the
   172	proxy nature of the interpretation functor; and we do
   173	\emph{not} attempt to settle the open problem about whether
   174	HoTT extended with the cumulative-hierarchy construction
   175	proves the same set-theoretic statements as ZFC (cf.
   215	        witness: the forward direction is provable from
   216	        Theorem~B, the reverse is open and inherits the
   217	        Conjecture~C obstructions.
   218	\end{itemize}
   219	
   220	The Lean stub \texttt{lean/oq3-foundational-comparison-theorem/
   221	Comparison.lean} stated all four results but proved nothing
   222	non-trivial. The codex \verb|gpt-5.5 xhigh| review flagged the
   223	\verb|FE → FE| body as a tautology and proposed the obvious
   224	repair, which Volume~III applied. The repaired file remained
   225	incapable of supporting downstream citations because:
   226	
   227	\begin{enumerate}
   228	  \item The carriers \verb|R_c| and \verb|C_c| were
   229	        \verb|abbrev| aliases for Mathlib's \verb|Real| and
   230	        \verb|Complex|. There was no \emph{interpretation
   905	        formalisation of Henkin's witness construction for
   906	        first-order completeness, in a constructive metatheory
   907	        that doesn't appeal to AC or LEM.
   908	  \item[(I2)] An \emph{internal completeness theorem}: the
   909	        statement that the constructive Henkin model
   910	        satisfies the same first-order theory as the
   911	        original.
   912	  \item[(I3)] A \emph{sheaf-semantic transfer principle}:
   913	        the lemma that satisfaction in the standard model
   914	        transfers along geometric morphisms of (∞,1)-toposes,
   915	        in particular along the morphism connecting the
   916	        classical and HoTT semantics.
   917	  \item[(I4)] The \emph{cubical analytic continuation library}:
   918	        OQ2 in Volume~III, gated on
   919	        \texttt{infra-cauchy-reals}.
   920	  \item[(I5)] A \emph{LEM-detection programme}: a syntactic
  1124	\subsection{Mathlib's \texttt{ModelTheory} namespace}
  1125	
  1126	Mathlib4 contains a \verb|FirstOrder.Language| infrastructure
  1127	\cite{mathlib-modeltheory-skolem} with formalisations of
  1128	first-order structures, formulas, satisfiability, elementary
  1129	substructures, and the Compactness and Löwenheim--Skolem
  1130	theorems. The version we target via
  1131	\texttt{infra-mathlib-cache} provides:
  1132	
  1133	\begin{itemize}
  1134	  \item \verb|FirstOrder.Language| --- signature,
  1135	        terms, formulas.
  1136	  \item \verb|FirstOrder.Language.Skolem| --- Skolemisation
  1137	        and existence of elementary substructures.
  1138	  \item \verb|FirstOrder.Language.Substructure| --- the
  1139	        substructure lattice.
  1140	  \item \verb|FirstOrder.Language.exists_elementary_
  1141	        substructure_card_eq| --- downward Löwenheim--Skolem.
  1142	\end{itemize}
  1143	
  1144	We do \emph{not} use the full Mathlib first-order
  1145	infrastructure; our \verb|FOFormula| is a thin
  1156	\subsection{Constructive model theory}
  1157	
  1158	The 2024 paper of Herbelin and Ilik \cite{herbelin-ilik-2024}
  1159	analyses the constructive content of Henkin's proof of
  1160	Gödel's completeness theorem, applying the Curry--Howard
  1161	correspondence to extract a normalisation procedure. The
  1162	2025 follow-on \cite{forssell-2025} establishes a natural
  1163	homomorphism between the model constructions of the
  1164	completeness and compactness theorems, with categorical
  1186	following McLarty 2004, and the FOLDS equivalence subsumed
  1187	by HoTT path equivalence. The univalence boundary theorem of
  1188	that paper provides the categorical-structural backdrop for
  1189	our \verb|InterpretationFunctor| type class: $I$ should be
  1190	thought of as a (∞,1)-functor between the (∞,1)-toposes
  1191	underlying ZFC and HoTT, satisfying the bi-interpretation in
  1192	the appropriate fragment.
  1343	  \item Establish $\eta_{\mathrm{f.a.}}$ and
  1344	        $\eta_{\mathrm{f.o.}}$ for $I_{\mathrm{cubical}}$
  1345	        as substantive theorems, drawing on the Booij thesis
  1346	        \cite{booij-thesis}, the cubical type theory paper of
  1347	        Mörtberg and Vezzosi \cite{cubical-agda-jfp}, and the
  1348	        boundary-filling automation of \cite{boundary-filling-fscd24}.
  1349	  \item Attempt Conjecture~C reverse direction by
  1403	\bibitem{herbelin-ilik-2024}
  1404	H.~Herbelin and D.~Ilik.
  1405	\emph{An analysis of the constructive content of Henkin's
  1406	proof of Gödel's completeness theorem.}
  1407	arXiv:2401.13304, 2024.
  1408	
  1456	
  1457	\bibitem{cubical-agda-jfp}
  1458	A.~Mörtberg and A.~Vezzosi.
  1459	\emph{Cubical Agda: a dependently typed programming language
  1460	with univalence and higher inductive types.}
  1461	Journal of Functional Programming, 2019.
  1462	
  1463	\bibitem{boundary-filling-fscd24}
  1464	M.~Doré, E.~Cavallo, and A.~Mörtberg.
  1465	\emph{Automating boundary filling in cubical Agda.}
  1466	FSCD 2024 / arXiv:2402.12169.

exec
/usr/local/bin/zsh -lc "rg -n -F '\\cite' papers/latex/infra-comparison-lemmas.tex && rg -n '"'^'"\\\\bibitem' papers/latex/infra-comparison-lemmas.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
exec
/usr/local/bin/zsh -lc "rg -n -F '\\cref{' papers/latex/infra-comparison-lemmas.tex && rg -n -F '\\Cref{' papers/latex/infra-comparison-lemmas.tex && rg -n -F '\\ref{' papers/latex/infra-comparison-lemmas.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
176:\cite{nlab-open-problems}). What we do is far less ambitious
615:\cite[Sec.~4]{etcs-izf-folds}, the Volume~II Part~III paper).
746:\cite{diaconescu1975axiom} shows that adding it to constructive
932:\cite{mathlib-modeltheory-skolem} --- but the constructive
935:\emph{Curry--Howard analysis of Henkin's proof} \cite{herbelin-ilik-2024}
952:the work of Herbelin and Ilik \cite{herbelin-ilik-2024} and
954:\cite{forssell-awodey-henkin}. (I3) is not in any current
956:problem at \cite{nlab-open-problems}: whether the cumulative
1057:(Theorem~A of \cite{infra-comparison-lemmas-2026}),
1074:\cite{vol3-comparison-hs} to Volume~IV's
1127:\cite{mathlib-modeltheory-skolem} with formalisations of
1158:The 2024 paper of Herbelin and Ilik \cite{herbelin-ilik-2024}
1162:2025 follow-on \cite{forssell-2025} establishes a natural
1172:The nLab open-problems list \cite{nlab-open-problems}
1184:Volume~II Part~III \cite{etcs-izf-folds} proved the ETCS
1346:        \cite{booij-thesis}, the cubical type theory paper of
1347:        Mörtberg and Vezzosi \cite{cubical-agda-jfp}, and the
1348:        boundary-filling automation of \cite{boundary-filling-fscd24}.
1351:        \cite{herbelin-ilik-2024} and (I2)/(I3) following
1352:        \cite{forssell-2025}.
1397:\bibitem{nlab-open-problems}
1403:\bibitem{herbelin-ilik-2024}
1409:\bibitem{forssell-2025}
1415:\bibitem{forssell-awodey-henkin}
1420:\bibitem{mathlib-modeltheory-skolem}
1426:\bibitem{etcs-izf-folds}
1432:\bibitem{vol3-comparison-hs}
1439:\bibitem{infra-comparison-lemmas-2026}
1446:\bibitem{rasekh-elementary-topos}
1451:\bibitem{booij-thesis}
1457:\bibitem{cubical-agda-jfp}
1463:\bibitem{boundary-filling-fscd24}
1468:\bibitem{diaconescu1975axiom}
1473:\bibitem{rasekh-zhu-fractured}
1478:\bibitem{voevodsky-univalence-2014}
1483:\bibitem{shulman-elementary-2019}
1488:\bibitem{hottest-seminar}
1492:\bibitem{maclane-moerdijk-sgl}
1497:\bibitem{lurie-htt}
1502:\bibitem{mathlib-overview}
1508:\bibitem{vol3-oq3-paper}
1516:\bibitem{vol3-lean-verdicts}

 exited 1 in 0ms:
276:we explicitly defer it to Volume~V, and \cref{sec:reverse}
301:the library, and \cref{sec:discussion} discusses limitations.
328:\cref{sec:thmB}.
338:\verb|preserves_field_axioms| in \cref{def:IF-class} is for.
468:\cref{def:IF-class}, and let $\varphi$ be a closed
489:        \cref{def:IF-class}, the conclusion of
490:        \cref{thm:A-forward} is an immediate consequence of
517:We present them separately below: \cref{prop:struct-induction}
519:\cref{thm:A-forward} is then a one-liner.
577:Hypothesis (2) of \cref{prop:struct-induction} ---
588:\cref{thm:A-forward}'s proof as a one-liner while
593:\subsection{The proof of \cref{thm:A-forward} (one line)}
595:\begin{proof}[Proof of \cref{thm:A-forward}]
605:\cref{prop:struct-induction}, not \cref{thm:A-forward}; the
646:Identical structural induction as in \cref{thm:A-forward},
683:$\mathbf{1}$). \cref{thm:A-forward} gives the forward
687:an ``iff'' in \cref{def:IF-class} and so its
695:identities in the Bernoulli numbers; \cref{cor:polynomial}
710:\cref{thm:A-forward}, with the witness
737:        \cref{rem:diaconescu}).
743:The third item of \cref{cor:rh-substatements} is delicate.
757:The interface contract (\cref{sec:contract}) records this
820:        \cref{cor:polynomial}.
822:        \cref{cor:field-axioms}.
824:        \cref{cor:rh-substatements}.
1000:        sense of \cref{rem:diaconescu}: any decidability
1295:        The interface contract (\cref{sec:contract}) ensures
281:\Cref{sec:framework} defines the abstract framework: the
284:\Cref{sec:thmA} states and proves Theorem~A
286:\Cref{sec:corollaries} extracts the corollaries that downstream
288:\Cref{sec:lean-library} describes the Lean library
291:\Cref{sec:reverse} documents the deferred reverse direction
293:\Cref{sec:contract} pins down the interface contract for
295:\Cref{sec:haskell} describes the Haskell port of Volume~III's
297:\Cref{sec:related} surveys the 2024--2026 literature on
300:\Cref{sec:results} summarises the named theorems exposed by
601:\Cref{prop:struct-induction} is the supporting result that

exec
/usr/local/bin/zsh -lc "rg -n '\\\\(emph|textbf|textit|texttt|verb|url)\\{["'^}]*'"\\"'$|'"\\"'$[''^$]*'"\\\\(texttt|verb)\\{' papers/latex/infra-comparison-lemmas.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
325:\emph{$\zeta$-free}: it transfers exactly those statements
549:\emph{Case $\varphi = (t_1 = t_2)$.} Hypothesis (1).
551:\emph{Cases $\varphi = \mathtt{trueF}$, $\mathtt{falseF}$.}
556:\emph{Case $\varphi = \psi_1 \wedge \psi_2$.}
560:\emph{Cases $\varphi = \psi_1 \vee \psi_2$, $\neg\psi$,
563:\emph{Case $\varphi = \forall x.\,\psi$.}
572:\emph{Case $\varphi = \exists x.\,\psi$.} Symmetric.
1275:  \item \textbf{It does not prove anything about $\zeta$.}
1485:\emph{All $(\infty,1)$-toposes have strict univalent universes.}
1510:\emph{A foundational comparison theorem for $\zeta$ in HoTT

exec
/usr/local/bin/zsh -lc "mkdir -p /tmp/infra-comparison-lemmas-review && perl -CS -pe 's/∞/\\\\infty/g' papers/latex/infra-comparison-lemmas.tex > /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-noinfty.tex && latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=/tmp/infra-comparison-lemmas-review /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-noinfty.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 12 in 483ms:
This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
(/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-noinfty.tex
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/l3backend/l3backend-pdftex.def)
(/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-noinfty.au
x) (/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd)
Overfull \hbox (116.75839pt too wide) in paragraph at lines 127--137
\OT1/cmr/m/n/10.95 (\OT1/cmtt/m/n/10.95 InterpretationFunctor.preserves[]field[
]axioms \OT1/cmr/m/n/10.95 and \OT1/cmtt/m/n/10.95 InterpretationFunctor.preser
ves[]first[]order\OT1/cmr/m/n/10.95 ),
[1{/usr/local/texlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}]
No file infra-comparison-lemmas-noinfty.toc.

/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-noinfty.tex:166: La
TeX Error: Unicode character  (U+0086)
               not set up for use with LaTeX.

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.166 single \verb|trivial FE â
                                   FE| tautology in lieu of an
/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-noinfty.tex:166:  =
=> Fatal error occurred, no output PDF file produced!
Transcript written on /private/tmp/infra-comparison-lemmas-review/infra-compari
son-lemmas-noinfty.log.
Latexmk: Getting log file '/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-noinfty.log'
Latexmk: Examining '/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-noinfty.fls'
Latexmk: Examining '/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-noinfty.log'
Latexmk: Missing input file 'infra-comparison-lemmas-noinfty.toc' message in .log file:
  No file infra-comparison-lemmas-noinfty.toc.
Latexmk: Errors, so I did not complete making targets
Collected error summary (may duplicate other messages):
  pdflatex: Command for 'pdflatex' gave return code 1
      Refer to '/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-noinfty.log' and/or above output for details

Latexmk: Sometimes, the -f option can be used to get latexmk
  to try to force complete processing.
  But normally, you will need to correct the file(s) that caused the
  error, and then rerun latexmk.
  In some cases, it is best to clean out generated files before rerunning
  latexmk after you've corrected the files.

exec
/usr/local/bin/zsh -lc "perl -Mutf8 -CSDA -pe 's/∞/\\\\infty/g' papers/latex/infra-comparison-lemmas.tex > /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-noinfty.tex && rg -n \"["'^'"\\x00-\\x7F]\" /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-noinfty.tex && latexmk -C -outdir=/tmp/infra-comparison-lemmas-review /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-noinfty.tex >/dev/null 2>&1; latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=/tmp/infra-comparison-lemmas-review /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-noinfty.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 12 in 586ms:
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
Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/infra-comparison-lemmas-review"  "/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-noinfty.tex"'
------------
This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
(/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-noinfty.tex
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/l3backend/l3backend-pdftex.def)
(/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-noinfty.au
x) (/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd)
Overfull \hbox (116.75839pt too wide) in paragraph at lines 127--137
\OT1/cmr/m/n/10.95 (\OT1/cmtt/m/n/10.95 InterpretationFunctor.preserves[]field[
]axioms \OT1/cmr/m/n/10.95 and \OT1/cmtt/m/n/10.95 InterpretationFunctor.preser
ves[]first[]order\OT1/cmr/m/n/10.95 ),
[1{/usr/local/texlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}]
No file infra-comparison-lemmas-noinfty.toc.

LaTeX Warning: Citation `nlab-open-problems' on page 2 undefined on input line 
176.


Overfull \hbox (284.79768pt too wide) in paragraph at lines 183--187
\OT1/cmr/m/n/12 Volume III's pa-per \OT1/cmr/m/it/12 ``A Foun-da-tional Com-par
-i-son The-o-rem for $\OML/cmm/m/it/12 ^^P$ \OT1/cmr/m/it/12 in HoTT and ZFC'' 
\OT1/cmr/m/n/12 (\OT1/cmtt/m/n/12 papers/oq3-foundational-comparison-theorem/pa
per.tex\OT1/cmr/m/n/12 )
[2{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-ts1.enc
}]
Overfull \hbox (9.1494pt too wide) in paragraph at lines 220--226
[]\OT1/cmr/m/n/12 The Lean stub \OT1/cmtt/m/n/12 lean/oq3-foundational-comparis
on-theorem/ Comparison.lean \OT1/cmr/m/n/12 stated

Overfull \hbox (26.28142pt too wide) in paragraph at lines 251--255
[]\OT1/cmr/bx/n/12 Defines \OT1/cmr/m/n/12 a Lean type class [][]\OT1/cmtt/m/n/
12 InterpretationFunctor []\OT1/cmr/m/n/12 cap-tur-ing the ab-stract $\OML/cmm/
m/it/12 I \OT1/cmr/m/n/12 : [] \OMS/cmsy/m/n/12 !

LaTeX Warning: Reference `sec:reverse' on page 1 undefined on input line 276.


LaTeX Warning: Reference `sec:framework' on page 1 undefined on input line 281.



LaTeX Warning: Reference `sec:thmA' on page 1 undefined on input line 284.


LaTeX Warning: Reference `sec:corollaries' on page 1 undefined on input line 28
6.


LaTeX Warning: Reference `sec:lean-library' on page 1 undefined on input line 2
88.


LaTeX Warning: Reference `sec:reverse' on page 1 undefined on input line 291.


LaTeX Warning: Reference `sec:contract' on page 1 undefined on input line 293.


LaTeX Warning: Reference `sec:haskell' on page 1 undefined on input line 295.


LaTeX Warning: Reference `sec:related' on page 1 undefined on input line 297.


LaTeX Warning: Reference `sec:results' on page 1 undefined on input line 300.


LaTeX Warning: Reference `sec:discussion' on page 1 undefined on input line 301
.

[3]

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 306.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `subscript' on input line 306.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 306.


LaTeX Warning: Reference `sec:thmB' on page 1 undefined on input line 328.


LaTeX Warning: Reference `def:IF-class' on page 1 undefined on input line 338.

[4] [5]

LaTeX Warning: Reference `def:IF-class' on page 1 undefined on input line 468.


LaTeX Warning: Reference `def:IF-class' on page 1 undefined on input line 489.


LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 490.



Overfull \hbox (50.6937pt too wide) in paragraph at lines 486--494
[]\OT1/cmr/bx/n/12 Theorem A as a corol-lary of the type class. \OT1/cmr/m/n/12
 Given an in-stance $\OML/cmm/m/it/12 I$ \OT1/cmr/m/n/12 of [][]\OT1/cmtt/m/n/1
2 InterpretationFunctor

Overfull \hbox (1.83148pt too wide) in paragraph at lines 504--513
[][]\OT1/cmtt/m/n/12 preserves_first_order []\OT1/cmr/m/n/12 from the con-stant
s/operations wit-nesses $\OML/cmm/m/it/12 I[]; I[]; I[]; I[]; I[]$\OT1/cmr/m/n/
12 , plus

LaTeX Warning: Reference `prop:struct-induction' on page 1 undefined on input l
ine 517.


LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 519.


[6]

LaTeX Warning: Reference `prop:struct-induction' on page 1 undefined on input l
ine 577.


LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 588.



LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 593.



Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `\new@ifnextchar' on input line 593.


LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 595.



LaTeX Warning: Reference `prop:struct-induction' on page 1 undefined on input l
ine 601.


LaTeX Warning: Reference `prop:struct-induction' on page 1 undefined on input l
ine 605.


LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 605.



LaTeX Warning: Citation `etcs-izf-folds' on page 7 undefined on input line 615.


[7]

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 623.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `\zeta' on input line 623.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 623.


LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 646.



LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 683.



LaTeX Warning: Reference `def:IF-class' on page 1 undefined on input line 687.


LaTeX Warning: Reference `cor:polynomial' on page 1 undefined on input line 695
.

[8]

LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 710.



Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 721.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `\zeta' on input line 721.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 721.


LaTeX Warning: Reference `rem:diaconescu' on page 1 undefined on input line 737
.


LaTeX Warning: Reference `cor:rh-substatements' on page 1 undefined on input li
ne 743.


LaTeX Warning: Citation `diaconescu1975axiom' on page 9 undefined on input line
 746.


LaTeX Warning: Reference `sec:contract' on page 1 undefined on input line 757.

[9]

LaTeX Warning: Reference `cor:polynomial' on page 1 undefined on input line 820
.


LaTeX Warning: Reference `cor:field-axioms' on page 1 undefined on input line 8
22.


LaTeX Warning: Reference `cor:rh-substatements' on page 1 undefined on input li
ne 824.

[10]
Overfull \hbox (1.95705pt too wide) in paragraph at lines 869--882
\OT1/cmr/m/n/12 project. We at-tempted [][]\OT1/cmtt/m/n/12 lake build InfraCom
parisonLemmas []\OT1/cmr/m/n/12 against the pre-warmed Math-

Overfull \hbox (14.59264pt too wide) in paragraph at lines 869--882
[][]\OT1/cmtt/m/n/12 Mathlib.ModelTheory.Basic[]\OT1/cmr/m/n/12 ), and the proo
fs use only el-e-men-tary tac-tics ([][]\OT1/cmtt/m/n/12 rfl[]\OT1/cmr/m/n/12 ,
 [][]\OT1/cmtt/m/n/12 by induction[]\OT1/cmr/m/n/12 ,

Overfull \hbox (116.8987pt too wide) in paragraph at lines 883--894
\OT1/cmtt/m/n/12 infra-mathlib-cache \OT1/cmr/m/n/12 pin lacks [][]\OT1/cmtt/m/
n/12 Mathlib.ModelTheory.Basic []\OT1/cmr/m/n/12 or [][]\OT1/cmtt/m/n/12 Mathli
b.NumberTheory.LSeries.RiemannZeta[]\OT1/cmr/m/n/12 ;
[11]
/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-noinfty.tex:914: Mi
ssing $ inserted.
<inserted text> 
                $
l.914 ...fers along geometric morphisms of (\infty
                                                  ,1)-toposes,
/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-noinfty.tex:914:  =
=> Fatal error occurred, no output PDF file produced!
Transcript written on /private/tmp/infra-comparison-lemmas-review/infra-compari
son-lemmas-noinfty.log.
Latexmk: Getting log file '/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-noinfty.log'
Latexmk: Examining '/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-noinfty.fls'
Latexmk: Examining '/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-noinfty.log'
Latexmk: Missing input file 'infra-comparison-lemmas-noinfty.toc' message in .log file:
  No file infra-comparison-lemmas-noinfty.toc.
Latexmk: ====Problematic refs and citations with line #s in .tex file:
  Citation `nlab-open-problems' on page 2 undefined on input line 176
  Reference `sec:reverse' on page 1 undefined on input line 276
  Reference `sec:framework' on page 1 undefined on input line 281
  Reference `sec:framework' on page 1 undefined on input line 281
  Reference `sec:thmA' on page 1 undefined on input line 284
  Reference `sec:corollaries' on page 1 undefined on input line 286
  Reference `sec:lean-library' on page 1 undefined on input line 288
 And 43 more --- see log file '/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-noinfty.log'
Latexmk: Summary of warnings from last run of *latex:
  Latex failed to resolve 46 reference(s)
  Latex failed to resolve 4 citation(s)
Latexmk: Errors, so I did not complete making targets
Collected error summary (may duplicate other messages):
  pdflatex: Command for 'pdflatex' gave return code 1
      Refer to '/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-noinfty.log' and/or above output for details

Latexmk: Sometimes, the -f option can be used to get latexmk
  to try to force complete processing.
  But normally, you will need to correct the file(s) that caused the
  error, and then rerun latexmk.
  In some cases, it is best to clean out generated files before rerunning
  latexmk after you've corrected the files.

exec
/usr/local/bin/zsh -lc "perl -Mutf8 -CSDA -pe 's/\\(∞,1\\)/"'$('"\\\\infty,1)"'$/g'"' papers/latex/infra-comparison-lemmas.tex > /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-fixedinfty.tex && latexmk -C -outdir=/tmp/infra-comparison-lemmas-review /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-fixedinfty.tex >/dev/null 2>&1; latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=/tmp/infra-comparison-lemmas-review /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-fixedinfty.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 12 in 144ms:
This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
(/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-fixedinfty.tex
LaTeX2e <2025-11-01>
L3 programming layer <2026-01-19>
)
! Emergency stop.
<*> ...view/infra-comparison-lemmas-fixedinfty.tex
                                                  
!  ==> Fatal error occurred, no output PDF file produced!
Transcript written on /private/tmp/infra-comparison-lemmas-review/infra-compari
son-lemmas-fixedinfty.log.
Latexmk: Getting log file '/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-fixedinfty.log'
Latexmk: Examining '/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-fixedinfty.fls'
Latexmk: Examining '/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-fixedinfty.log'
Latexmk: Errors, so I did not complete making targets
Collected error summary (may duplicate other messages):
  pdflatex: Command for 'pdflatex' gave return code 1
      Refer to '/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-fixedinfty.log' and/or above output for details

Latexmk: Sometimes, the -f option can be used to get latexmk
  to try to force complete processing.
  But normally, you will need to correct the file(s) that caused the
  error, and then rerun latexmk.
  In some cases, it is best to clean out generated files before rerunning
  latexmk after you've corrected the files.

exec
/usr/local/bin/zsh -lc "perl -Mutf8 -CSDA -pe 's/\\(∞,1\\)/\\"'$('"\\\\infty,1)\\"'$/g'"' papers/latex/infra-comparison-lemmas.tex > /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-fixedinfty.tex && latexmk -C -outdir=/tmp/infra-comparison-lemmas-review /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-fixedinfty.tex >/dev/null 2>&1; latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=/tmp/infra-comparison-lemmas-review /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-fixedinfty.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 12 in 602ms:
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
Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/infra-comparison-lemmas-review"  "/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-fixedinfty.tex"'
------------
This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
(/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-fixedinfty.tex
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/l3backend/l3backend-pdftex.def)
(/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-fixedinfty
.aux) (/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd)
Overfull \hbox (116.75839pt too wide) in paragraph at lines 127--137
\OT1/cmr/m/n/10.95 (\OT1/cmtt/m/n/10.95 InterpretationFunctor.preserves[]field[
]axioms \OT1/cmr/m/n/10.95 and \OT1/cmtt/m/n/10.95 InterpretationFunctor.preser
ves[]first[]order\OT1/cmr/m/n/10.95 ),
[1{/usr/local/texlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}]
No file infra-comparison-lemmas-fixedinfty.toc.

LaTeX Warning: Citation `nlab-open-problems' on page 2 undefined on input line 
176.


Overfull \hbox (284.79768pt too wide) in paragraph at lines 183--187
\OT1/cmr/m/n/12 Volume III's pa-per \OT1/cmr/m/it/12 ``A Foun-da-tional Com-par
-i-son The-o-rem for $\OML/cmm/m/it/12 ^^P$ \OT1/cmr/m/it/12 in HoTT and ZFC'' 
\OT1/cmr/m/n/12 (\OT1/cmtt/m/n/12 papers/oq3-foundational-comparison-theorem/pa
per.tex\OT1/cmr/m/n/12 )
[2{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-ts1.enc
}]
Overfull \hbox (9.1494pt too wide) in paragraph at lines 220--226
[]\OT1/cmr/m/n/12 The Lean stub \OT1/cmtt/m/n/12 lean/oq3-foundational-comparis
on-theorem/ Comparison.lean \OT1/cmr/m/n/12 stated

Overfull \hbox (26.28142pt too wide) in paragraph at lines 251--255
[]\OT1/cmr/bx/n/12 Defines \OT1/cmr/m/n/12 a Lean type class [][]\OT1/cmtt/m/n/
12 InterpretationFunctor []\OT1/cmr/m/n/12 cap-tur-ing the ab-stract $\OML/cmm/
m/it/12 I \OT1/cmr/m/n/12 : [] \OMS/cmsy/m/n/12 !

LaTeX Warning: Reference `sec:reverse' on page 1 undefined on input line 276.


LaTeX Warning: Reference `sec:framework' on page 1 undefined on input line 281.



LaTeX Warning: Reference `sec:thmA' on page 1 undefined on input line 284.


LaTeX Warning: Reference `sec:corollaries' on page 1 undefined on input line 28
6.


LaTeX Warning: Reference `sec:lean-library' on page 1 undefined on input line 2
88.


LaTeX Warning: Reference `sec:reverse' on page 1 undefined on input line 291.


LaTeX Warning: Reference `sec:contract' on page 1 undefined on input line 293.


LaTeX Warning: Reference `sec:haskell' on page 1 undefined on input line 295.


LaTeX Warning: Reference `sec:related' on page 1 undefined on input line 297.


LaTeX Warning: Reference `sec:results' on page 1 undefined on input line 300.


LaTeX Warning: Reference `sec:discussion' on page 1 undefined on input line 301
.

[3]

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 306.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `subscript' on input line 306.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 306.


LaTeX Warning: Reference `sec:thmB' on page 1 undefined on input line 328.


LaTeX Warning: Reference `def:IF-class' on page 1 undefined on input line 338.

[4] [5]

LaTeX Warning: Reference `def:IF-class' on page 1 undefined on input line 468.


LaTeX Warning: Reference `def:IF-class' on page 1 undefined on input line 489.


LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 490.



Overfull \hbox (50.6937pt too wide) in paragraph at lines 486--494
[]\OT1/cmr/bx/n/12 Theorem A as a corol-lary of the type class. \OT1/cmr/m/n/12
 Given an in-stance $\OML/cmm/m/it/12 I$ \OT1/cmr/m/n/12 of [][]\OT1/cmtt/m/n/1
2 InterpretationFunctor

Overfull \hbox (1.83148pt too wide) in paragraph at lines 504--513
[][]\OT1/cmtt/m/n/12 preserves_first_order []\OT1/cmr/m/n/12 from the con-stant
s/operations wit-nesses $\OML/cmm/m/it/12 I[]; I[]; I[]; I[]; I[]$\OT1/cmr/m/n/
12 , plus

LaTeX Warning: Reference `prop:struct-induction' on page 1 undefined on input l
ine 517.


LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 519.


[6]

LaTeX Warning: Reference `prop:struct-induction' on page 1 undefined on input l
ine 577.


LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 588.



LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 593.



Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `\new@ifnextchar' on input line 593.


LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 595.



LaTeX Warning: Reference `prop:struct-induction' on page 1 undefined on input l
ine 601.


LaTeX Warning: Reference `prop:struct-induction' on page 1 undefined on input l
ine 605.


LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 605.



LaTeX Warning: Citation `etcs-izf-folds' on page 7 undefined on input line 615.


[7]

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 623.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `\zeta' on input line 623.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 623.


LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 646.



LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 683.



LaTeX Warning: Reference `def:IF-class' on page 1 undefined on input line 687.


LaTeX Warning: Reference `cor:polynomial' on page 1 undefined on input line 695
.

[8]

LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 710.



Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 721.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `\zeta' on input line 721.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 721.


LaTeX Warning: Reference `rem:diaconescu' on page 1 undefined on input line 737
.


LaTeX Warning: Reference `cor:rh-substatements' on page 1 undefined on input li
ne 743.


LaTeX Warning: Citation `diaconescu1975axiom' on page 9 undefined on input line
 746.


LaTeX Warning: Reference `sec:contract' on page 1 undefined on input line 757.

[9]

LaTeX Warning: Reference `cor:polynomial' on page 1 undefined on input line 820
.


LaTeX Warning: Reference `cor:field-axioms' on page 1 undefined on input line 8
22.


LaTeX Warning: Reference `cor:rh-substatements' on page 1 undefined on input li
ne 824.

[10]
Overfull \hbox (1.95705pt too wide) in paragraph at lines 869--882
\OT1/cmr/m/n/12 project. We at-tempted [][]\OT1/cmtt/m/n/12 lake build InfraCom
parisonLemmas []\OT1/cmr/m/n/12 against the pre-warmed Math-

Overfull \hbox (14.59264pt too wide) in paragraph at lines 869--882
[][]\OT1/cmtt/m/n/12 Mathlib.ModelTheory.Basic[]\OT1/cmr/m/n/12 ), and the proo
fs use only el-e-men-tary tac-tics ([][]\OT1/cmtt/m/n/12 rfl[]\OT1/cmr/m/n/12 ,
 [][]\OT1/cmtt/m/n/12 by induction[]\OT1/cmr/m/n/12 ,

Overfull \hbox (116.8987pt too wide) in paragraph at lines 883--894
\OT1/cmtt/m/n/12 infra-mathlib-cache \OT1/cmr/m/n/12 pin lacks [][]\OT1/cmtt/m/
n/12 Mathlib.ModelTheory.Basic []\OT1/cmr/m/n/12 or [][]\OT1/cmtt/m/n/12 Mathli
b.NumberTheory.LSeries.RiemannZeta[]\OT1/cmr/m/n/12 ;
[11]
Overfull \hbox (31.59317pt too wide) in paragraph at lines 917--920
[]\OT1/cmr/m/n/12 The \OT1/cmr/m/it/12 cu-bi-cal an-a-lytic con-tin-u-a-tion li
-brary\OT1/cmr/m/n/12 : OQ2 in Vol-ume III, gated on \OT1/cmtt/m/n/12 infra-cau
chy-reals\OT1/cmr/m/n/12 . 

LaTeX Warning: Citation `mathlib-modeltheory-skolem' on page 12 undefined on in
put line 932.


LaTeX Warning: Citation `herbelin-ilik-2024' on page 12 undefined on input line
 935.


Overfull \hbox (55.08128pt too wide) in paragraph at lines 927--937
[][]\OT1/cmtt/m/n/12 FirstOrder.Language.Skolem[]\OT1/cmr/m/n/12 , [][]\OT1/cmt
t/m/n/12 FirstOrder.Language.exists_elementary_substructure_card_eq

LaTeX Warning: Citation `herbelin-ilik-2024' on page 12 undefined on input line
 952.


LaTeX Warning: Citation `forssell-awodey-henkin' on page 12 undefined on input 
line 954.


LaTeX Warning: Citation `nlab-open-problems' on page 12 undefined on input line
 956.

[12]

LaTeX Warning: Reference `rem:diaconescu' on page 1 undefined on input line 100
0.

[13]
/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-fixedinfty.tex:1061
: Missing $ inserted.
<inserted text> 
                $
l.1061 ...he cubical $(\mathbb{C}_c, +, \times)$.}
                                                  
/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-fixedinfty.tex:1061
:  ==> Fatal error occurred, no output PDF file produced!
Transcript written on /private/tmp/infra-comparison-lemmas-review/infra-compari
son-lemmas-fixedinfty.log.
Latexmk: Getting log file '/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-fixedinfty.log'
Latexmk: Examining '/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-fixedinfty.fls'
Latexmk: Examining '/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-fixedinfty.log'
Latexmk: Missing input file 'infra-comparison-lemmas-fixedinfty.toc' message in .log file:
  No file infra-comparison-lemmas-fixedinfty.toc.
Latexmk: ====Problematic refs and citations with line #s in .tex file:
  Citation `nlab-open-problems' on page 2 undefined on input line 176
  Reference `sec:reverse' on page 1 undefined on input line 276
  Reference `sec:framework' on page 1 undefined on input line 281
  Reference `sec:framework' on page 1 undefined on input line 281
  Reference `sec:thmA' on page 1 undefined on input line 284
  Reference `sec:corollaries' on page 1 undefined on input line 286
  Reference `sec:lean-library' on page 1 undefined on input line 288
Latexmk: Summary of warnings from last run of *latex:
  Latex failed to resolve 47 reference(s)
  Latex failed to resolve 9 citation(s)
Latexmk: Errors, so I did not complete making targets
 And 49 more --- see log file '/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-fixedinfty.log'
Collected error summary (may duplicate other messages):
  pdflatex: Command for 'pdflatex' gave return code 1
      Refer to '/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-fixedinfty.log' and/or above output for details

Latexmk: Sometimes, the -f option can be used to get latexmk
  to try to force complete processing.
  But normally, you will need to correct the file(s) that caused the
  error, and then rerun latexmk.
  In some cases, it is best to clean out generated files before rerunning
  latexmk after you've corrected the files.

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/infra-comparison-lemmas.tex | sed -n '1048,1066p;430,460p;520,575p;840,885p;920,965p;1136,1143p;1200,1225p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   430	The Lean type \verb|FOFormula| is the inductive type of
   431	closed $L_F$-formulas. Constructors:
   432	\begin{align*}
   433	  \mathtt{eqF} &: \mathrm{Term} \to \mathrm{Term} \to \mathtt{FOFormula} \\
   434	  \mathtt{andF} &: \mathtt{FOFormula} \to \mathtt{FOFormula} \to \mathtt{FOFormula} \\
   435	  \mathtt{orF} &: \mathtt{FOFormula} \to \mathtt{FOFormula} \to \mathtt{FOFormula} \\
   436	  \mathtt{notF} &: \mathtt{FOFormula} \to \mathtt{FOFormula} \\
   437	  \mathtt{impF} &: \mathtt{FOFormula} \to \mathtt{FOFormula} \to \mathtt{FOFormula} \\
   438	  \mathtt{forallF} &: \mathrm{Var} \to \mathtt{FOFormula} \to \mathtt{FOFormula} \\
   439	  \mathtt{existsF} &: \mathrm{Var} \to \mathtt{FOFormula} \to \mathtt{FOFormula} \\
   440	  \mathtt{trueF}, \mathtt{falseF} &: \mathtt{FOFormula}.
   441	\end{align*}
   442	\end{definition}
   443	
   444	The syntactic lift $I_* : \mathtt{FOFormula} \to \mathtt{FOFormula}$
   445	is defined by:
   446	
   447	\begin{definition}[Syntactic lift]
   448	\label{def:syntactic-lift}
   449	For a fixed interpretation $I$, the syntactic lift $I_*$ acts
   450	on terms by the homomorphism property and on formulas by
   451	recursion:
   452	\begin{align*}
   453	  I_*(t_1 = t_2) &:= I(t_1) = I(t_2), \\
   454	  I_*(\varphi \wedge \psi) &:= I_*(\varphi) \wedge I_*(\psi),
   455	\end{align*}
   456	and similarly for the other connectives and quantifiers,
   457	which are simply propagated.
   458	\end{definition}
   459	
   460	\section{Theorem~A: Forward Direction}
   520	
   521	\subsection{Discharging the instance obligation}
   522	
   523	\begin{proposition}[Structural induction discharges $\eta_{\mathrm{f.o.}}$]
   524	\label{prop:struct-induction}
   525	Let $(I, I_0, I_1, I_+, I_\times, I_-, \eta_{\mathrm{f.a.}})$
   526	be a candidate interpretation functor missing only
   527	$\eta_{\mathrm{f.o.}}$. If additionally
   528	\begin{enumerate}[label=(\arabic*)]
   529	  \item \emph{(atomic preservation)} for all closed terms
   530	        $t_1, t_2$,
   531	        $\mathcal{M}_{\mathrm{ZFC}}\models(t_1=t_2)$ iff
   532	        $\mathcal{M}_{\mathrm{HoTT}}\models(I(t_1)=I(t_2))$;
   533	  \item \emph{(quantifier reflection)} for every
   534	        $L_F$-formula $\psi(x)$ with one free variable,
   535	        every HoTT-side witness $a \in \mathcal{M}_{\mathrm{HoTT}}$
   536	        satisfies $\psi(a)$ iff some ZFC-side preimage
   537	        $a' \in \mathcal{M}_{\mathrm{ZFC}}$ with $I(a')=a$
   538	        satisfies $\psi(a')$,
   539	\end{enumerate}
   540	then $\eta_{\mathrm{f.o.}}$ holds for the candidate, i.e.\
   541	the candidate is a valid \verb|InterpretationFunctor|.
   542	\end{proposition}
   543	
   544	\begin{proof}
   545	By structural induction on $\varphi : \mathtt{FOFormula}$.
   546	
   547	\textbf{Base cases.}
   548	
   549	\emph{Case $\varphi = (t_1 = t_2)$.} Hypothesis (1).
   550	
   551	\emph{Cases $\varphi = \mathtt{trueF}$, $\mathtt{falseF}$.}
   552	Trivial.
   553	
   554	\textbf{Inductive cases.}
   555	
   556	\emph{Case $\varphi = \psi_1 \wedge \psi_2$.}
   557	By induction, ZFC$\models \psi_i$ iff HoTT$\models I_*(\psi_i)$
   558	for $i=1,2$; conjoin.
   559	
   560	\emph{Cases $\varphi = \psi_1 \vee \psi_2$, $\neg\psi$,
   561	$\psi_1 \to \psi_2$.} Symmetric, using boolean dualities.
   562	
   563	\emph{Case $\varphi = \forall x.\,\psi$.}
   564	Suppose ZFC$\models\forall x.\,\psi$. For arbitrary
   565	$a\in\mathcal{M}_{\mathrm{HoTT}}$, hypothesis (2) gives a
   566	preimage $a'\in\mathcal{M}_{\mathrm{ZFC}}$ with $I(a')=a$;
   567	by the universal hypothesis ZFC$\models\psi(a')$, by
   568	induction HoTT$\models I_*(\psi)(I(a'))=I_*(\psi)(a)$, hence
   569	HoTT$\models\forall x.\,I_*(\psi)$. The reverse direction
   570	uses (2) again with the roles of ZFC and HoTT swapped.
   571	
   572	\emph{Case $\varphi = \exists x.\,\psi$.} Symmetric.
   573	\end{proof}
   574	
   575	\begin{remark}[Why hypothesis (2) is the substantive content]
   840	
   841	We provide a single concrete instance of
   842	\verb|InterpretationFunctor| inside the library, the
   843	\emph{proxy interpretation}:
   844	
   845	\begin{lstlisting}[language=Lean]
   846	instance proxyInterpretation : InterpretationFunctor Complex Complex where
   847	  I               := id
   848	  I_zero          := rfl
   849	  I_one           := rfl
   850	  I_add  := fun _ _ => rfl
   851	  I_mul  := fun _ _ => rfl
   852	  I_neg  := fun _   => rfl
   853	  preserves_field_axioms := by intro _ h; exact h
   854	  preserves_first_order  := by intro _ h; exact h
   855	\end{lstlisting}
   856	
   857	In this instance, every type-class field is discharged by
   858	\verb|rfl| or trivial implication, so the body of
   859	\verb|TheoremA_forward| reduces to a tautology of the form
   860	\verb|exact hZFC|. This is exactly the codex-repaired
   861	Volume~III situation, with one crucial difference: the
   862	tautology is now \emph{justified} by an explicit instance
   863	declaration, so the user of the library knows what they are
   864	buying.
   865	
   866	\subsection{The compilation status}
   867	\label{sec:compilation}
   868	
   869	The library lives at
   870	\texttt{lean/InfraComparisonLemmas.lean} in the Volume~IV
   871	shared Lean project. We attempted
   872	\verb|lake build InfraComparisonLemmas| against the
   873	pre-warmed Mathlib cache delivered by
   874	\texttt{infra-mathlib-cache}. The expected outcome is that the
   875	build succeeds: \texttt{infra-mathlib-cache} pinned the
   876	Mathlib commit that provides the imports we need
   877	(\verb|Mathlib.Data.Complex.Basic|,
   878	\verb|Mathlib.NumberTheory.LSeries.RiemannZeta|,
   879	\verb|Mathlib.ModelTheory.Basic|), and the proofs use only
   880	elementary tactics (\verb|rfl|, \verb|by induction|,
   881	\verb|exact|, \verb|simp|).
   882	
   883	If the build fails, the most likely failure modes are:
   884	(i)~the Mathlib commit on the
   885	\texttt{infra-mathlib-cache} pin lacks
   920	  \item[(I5)] A \emph{LEM-detection programme}: a syntactic
   921	        analysis of which $L_F$-formulas implicitly use LEM
   922	        in their ZFC proofs and therefore cannot be
   923	        transferred without explicit constructive
   924	        substitutes.
   925	\end{itemize}
   926	
   927	None of (I1)--(I5) is in Mathlib at the snapshot pinned by
   928	\texttt{infra-mathlib-cache}. The Mathlib \verb|ModelTheory|
   929	namespace contains some of the prerequisites for (I1) and
   930	(I2) --- \verb|FirstOrder.Language.Skolem|,
   931	\verb|FirstOrder.Language.exists_elementary_substructure_card_eq|
   932	\cite{mathlib-modeltheory-skolem} --- but the constructive
   933	versions, free from AC and LEM, are not present and as far
   934	as we are aware do not exist in any major libraries. The 2024
   935	\emph{Curry--Howard analysis of Henkin's proof} \cite{herbelin-ilik-2024}
   936	provides one possible programme, but it is unimplemented.
   937	
   938	\subsection{What a Volume~V attempt would look like}
   939	
   940	We sketch the dependency graph for a Volume~V attempt:
   941	
   942	\begin{center}
   943	\begin{tikzcd}[column sep=tiny, row sep=large]
   944	  & \text{(I1)} \arrow[d] & \text{(I3)} \arrow[dl] & \\
   945	  & \text{(I2)} \arrow[r] & \text{Conjecture C reverse} & \arrow[l] \text{(I5)} \\
   946	  & \text{(I4)} \arrow[ur] & &
   947	\end{tikzcd}
   948	\end{center}
   949	
   950	(I4) (the cubical analytic continuation library) is gated on
   951	\texttt{infra-cauchy-reals}. (I1) and (I2) plausibly depend on
   952	the work of Herbelin and Ilik \cite{herbelin-ilik-2024} and
   953	of Forssell and Awodey on first-order constructive Henkin
   954	\cite{forssell-awodey-henkin}. (I3) is not in any current
   955	formalisation library; it is closely related to the open
   956	problem at \cite{nlab-open-problems}: whether the cumulative
   957	hierarchy in HoTT models the same set-theoretic statements as
   958	ZFC.
   959	
   960	The honest assessment, identical to Volume~III's, is that
   961	Conjecture~C reverse is a multi-year programme. Volume~IV
   962	explicitly does not attempt it.
   963	
   964	\subsection{The reverse-direction \texttt{axiom} stub}
   965	
  1048	\end{itemize}
  1049	
  1050	\subsection{Citation template}
  1051	
  1052	A downstream paper citing Theorem~A should write:
  1053	
  1054	\begin{quote}
  1055	\emph{By
  1056	\textnormal{\verb|InfraComparisonLemmas.TheoremA_forward|}
  1057	(Theorem~A of \cite{infra-comparison-lemmas-2026}),
  1058	applied to the proxy interpretation
  1059	\textnormal{\verb|proxyInterpretation|}, the field-language
  1060	statement $\varphi$ transfers from the classical
  1061	$(\mathbb{C}, +, \times)$ to the cubical $(\mathbb{C}_c, +, \times)$.}
  1062	\end{quote}
  1063	
  1064	This phrasing pins down: (a)~the named theorem,
  1065	(b)~the citation, (c)~the chosen interpretation,
  1066	(d)~the carrier endpoints. It is the recommended form for
  1136	  \item \verb|FirstOrder.Language.Skolem| --- Skolemisation
  1137	        and existence of elementary substructures.
  1138	  \item \verb|FirstOrder.Language.Substructure| --- the
  1139	        substructure lattice.
  1140	  \item \verb|FirstOrder.Language.exists_elementary_
  1141	        substructure_card_eq| --- downward Löwenheim--Skolem.
  1142	\end{itemize}
  1143	
  1200	\begin{table}[h]
  1201	\centering
  1202	\begin{tabular}{lll}
  1203	\hline
  1204	Name & Type & Status \\
  1205	\hline
  1206	\verb|TheoremA_forward| & theorem & proved (proxy) \\
  1207	\verb|TheoremA_reverse| & theorem & proved (proxy) \\
  1208	\verb|TheoremB_forward| & theorem & proved (proxy) \\
  1209	\verb|corollary_polynomial| & corollary & proved (proxy) \\
  1210	\verb|corollary_field_axioms_transfer| & corollary & proved (proxy) \\
  1211	\verb|corollary_zeta_free_RH_substatements| & corollary & proved (proxy) \\
  1212	\verb|interpretation_preserves_terms| & lemma & proved (proxy) \\
  1213	\verb|interpretation_preserves_atomic| & lemma & proved (proxy) \\
  1214	\verb|InterpretationFunctor.proxy_instance_satisfies| & instance & by \verb|rfl| \\
  1215	\verb|ConjectureC_reverse| & axiom & deferred V \\
  1216	\hline
  1217	\end{tabular}
  1218	\caption{Named theorems exposed by
  1219	\texttt{InfraComparisonLemmas.lean}. ``Proved (proxy)'' means
  1220	the proof is \texttt{sorry}-free under the proxy
  1221	interpretation declared at the bottom of the library.
  1222	``Deferred V'' is Volume~V.}
  1223	\end{table}
  1224	
  1225	The library contains zero \verb|sorry| occurrences in proof

exec
/usr/local/bin/zsh -lc "rg -n '\\\\verb\\|["'^|]*$|''^[''^|]*'"\\|' papers/latex/infra-comparison-lemmas.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
exec
/usr/local/bin/zsh -lc "rg -n '\\\\emph\\{["'^}]*'"\\"'$|'"\\\\textbf\\{["'^}]*'"\\"'$|'"\\\\textit\\{["'^}]*'"\\"'$|'"\\"'$[''^$]*'"\\}' papers/latex/infra-comparison-lemmas.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
118:that phrase resolve to a real \verb|theorem| declaration. The
130:discharged by \verb|rfl| in the proxy interpretation but is left
166:single \verb|trivial FE → FE| tautology in lieu of an
222:non-trivial. The codex \verb|gpt-5.5 xhigh| review flagged the
223:\verb|FE → FE| body as a tautology and proposed the obvious
228:  \item The carriers \verb|R_c| and \verb|C_c| were
229:        \verb|abbrev| aliases for Mathlib's \verb|Real| and
230:        \verb|Complex|. There was no \emph{interpretation
233:  \item There was no \verb|FieldFormula| type in any
234:        non-trivial sense: the type was \verb|Prop|, the
235:        forward direction was \verb|exact hHoTT|, and the
252:        \verb|InterpretationFunctor| capturing the abstract
256:        \verb|TheoremA_forward| parameterised over the type
262:        \verb|FOFormula| inductive type. The proof is
263:        \verb|sorry|-free.
265:        (\verb|corollary_polynomial|,
266:        \verb|corollary_field_axioms_transfer|,
267:        \verb|corollary_zeta_free_RH_substatements|) that
338:\verb|preserves_field_axioms| in \cref{def:IF-class} is for.
346:\verb|Complex| with the canonical \verb|Field| instance.
359:discharged by \verb|rfl|.
401:\verb|rfl|. In a genuine cubical interpretation, they are
415:do \verb|rfl|), but it gains us the ability to state
425:Mathlib's \verb|FirstOrder.Language.Term| / \verb|Formula|
430:The Lean type \verb|FOFormula| is the inductive type of
488:        \verb|InterpretationFunctor| in the sense of
492:        (\verb|preserves_first_order|). The Lean proof is
498:  I.preserves_first_order phi |>.mp hZFC
509:        to prove \verb|preserves_first_order| from the
541:the candidate is a valid \verb|InterpretationFunctor|.
597:$\eta_{\mathrm{f.o.}} = \verb|preserves_first_order|$, which
655:\verb|TheoremB_forward| with $\mathrm{DC}_\zeta$ as an
685:as \verb|TheoremA_reverse| and follows from the same
688:\verb|.mpr|-direction discharges the reverse.
693:\verb|decide| in Volume~III's
694:\verb|lean/oq1-coalgebraic-zeta-2k/Zeta2k.lean| are polynomial
805:Each is a Lean \verb|theorem| or \verb|corollary| declaration,
806:\verb|sorry|-free under the proxy interpretation:
809:  \item \verb|TheoremA_forward| --- forward direction of
812:  \item \verb|TheoremA_reverse| --- reverse direction, true
817:  \item \verb|TheoremB_forward| --- forward direction of
819:  \item \verb|corollary_polynomial| --- as
821:  \item \verb|corollary_field_axioms_transfer| --- as
823:  \item \verb|corollary_zeta_free_RH_substatements| --- as
825:  \item \verb|interpretation_preserves_terms| --- the
829:  \item \verb|interpretation_preserves_atomic| --- the
832:  \item \verb|InterpretationFunctor.proxy_instance_satisfies| ---
836:        \verb|rfl|.
842:\verb|InterpretationFunctor| inside the library, the
858:\verb|rfl| or trivial implication, so the body of
859:\verb|TheoremA_forward| reduces to a tautology of the form
860:\verb|exact hZFC|. This is exactly the codex-repaired
872:\verb|lake build InfraComparisonLemmas| against the
877:(\verb|Mathlib.Data.Complex.Basic|,
878:\verb|Mathlib.NumberTheory.LSeries.RiemannZeta|,
879:\verb|Mathlib.ModelTheory.Basic|), and the proofs use only
880:elementary tactics (\verb|rfl|, \verb|by induction|,
881:\verb|exact|, \verb|simp|).
886:\verb|Mathlib.ModelTheory.Basic| or
887:\verb|Mathlib.NumberTheory.LSeries.RiemannZeta|; (ii)~a
888:namespace collision between our \verb|FOFormula| inductive
928:\texttt{infra-mathlib-cache}. The Mathlib \verb|ModelTheory|
930:(I2) --- \verb|FirstOrder.Language.Skolem|,
931:\verb|FirstOrder.Language.exists_elementary_substructure_card_eq|
969:expose Conjecture~C as a Lean \verb|axiom|:
977:The axiom is \emph{not} used by \verb|TheoremA_forward| or
978:\verb|TheoremB_forward|, so the library remains
1004:        \verb|InterpretationFunctor| with the proxy instance
1018:        \verb|preserves_field_axioms| holds for their
1024:        \verb|preserves_first_order| holds for their
1032:\verb|rfl| automatically; the contract holds vacuously.
1044:        \verb|ConjectureC_reverse|, which is a non-proven
1045:        \verb|axiom|. Any theorem citing
1046:        \verb|ConjectureC_reverse| inherits the unproven
1056:\textnormal{\verb|InfraComparisonLemmas.TheoremA_forward|}
1059:\textnormal{\verb|proxyInterpretation|}, the field-language
1081:        \verb|Core.hs| (syntactic types), \verb|Properties.hs|
1082:        (the dual evaluators), \verb|Proofs.hs| (the
1083:        property-test driver), and \verb|Main.hs| (executable
1085:  \item The Volume~III executable returned a \verb|Bool|
1086:        flag from \verb|runDemo| and asked the cabal
1088:        explicit \verb|exitWith| to match the
1092:        corollaries (\verb|polynomial|, \verb|fieldAxioms|,
1093:        \verb|zetaFreeRH|) so the Haskell prototype mirrors
1126:Mathlib4 contains a \verb|FirstOrder.Language| infrastructure
1134:  \item \verb|FirstOrder.Language| --- signature,
1136:  \item \verb|FirstOrder.Language.Skolem| --- Skolemisation
1138:  \item \verb|FirstOrder.Language.Substructure| --- the
1140:  \item \verb|FirstOrder.Language.exists_elementary_
1141:        substructure_card_eq| --- downward Löwenheim--Skolem.
1145:infrastructure; our \verb|FOFormula| is a thin
1148:\verb|ModelTheory| namespace is parameterised over a
1149:\verb|Language| and an \verb|L|-structure type class, which
1152:may replace our \verb|FOFormula| with the Mathlib version
1189:our \verb|InterpretationFunctor| type class: $I$ should be
1206:\verb|TheoremA_forward| & theorem & proved (proxy) \\
1207:\verb|TheoremA_reverse| & theorem & proved (proxy) \\
1208:\verb|TheoremB_forward| & theorem & proved (proxy) \\
1209:\verb|corollary_polynomial| & corollary & proved (proxy) \\
1210:\verb|corollary_field_axioms_transfer| & corollary & proved (proxy) \\
1211:\verb|corollary_zeta_free_RH_substatements| & corollary & proved (proxy) \\
1212:\verb|interpretation_preserves_terms| & lemma & proved (proxy) \\
1213:\verb|interpretation_preserves_atomic| & lemma & proved (proxy) \\
1214:\verb|InterpretationFunctor.proxy_instance_satisfies| & instance & by \verb|rfl| \\
1215:\verb|ConjectureC_reverse| & axiom & deferred V \\
1225:The library contains zero \verb|sorry| occurrences in proof
1226:positions; the only \verb|axiom| is
1227:\verb|ConjectureC_reverse|, which is exposed solely as a
1249:The crucial property is: the \verb|apply corollary_polynomial|
1251:changes to the proof of \verb|corollary_polynomial| (e.g.\
1266:        The only concrete \verb|InterpretationFunctor|
1273:        direction is exposed as an \verb|axiom|, not a
1299:        types, all type-class fields hold by \verb|rfl| and
1328:        \verb|TheoremA_forward| by name.
1355:        proofs in \verb|Mathlib.NumberTheory.LSeries.RiemannZeta|.
1367:reverse direction as a Lean \verb|axiom| with an explicit
1370:\verb|InfraComparisonLemmas.TheoremA_forward|.
1389:and on the Mathlib \verb|ModelTheory| namespace. We thank
1390:the codex \verb|gpt-5.5| review of Volume~III's
1392:\verb|FE -> FE| tautology and proposing the obvious repair,

 succeeded in 0ms:
92:\texttt{research@yonedaai.com} $\cdot$ \url{https://yonedaai.com}}
121:$I : \mathrm{ZFCStruct} \to \mathrm{HoTTStruct}$, exposed
184:for $\zeta$ in HoTT and ZFC''}
190:        field-language formula $\varphi$ \emph{not mentioning}
192:        $(\mathbb{C}_c, +, \times)$ then ZFC proves $\varphi$
193:        on $(\mathbb{C}, +, \times)$, and vice versa.
200:        $\mathrm{DC}_\zeta$, asserting that the HoTT-side
201:        $\zeta_{\mathrm{HoTT}}$ agrees with the classical
202:        $\zeta$ on the common domain $\mathbb{C} \setminus
253:        $I : \mathrm{ZFCStruct} \to \mathrm{HoTTStruct}$
306:\subsection{The first-order language of fields, $L_F$}
311:$(\mathbf{0}, \mathbf{1}, +, \times, -, =)$ with two constant
323:Note that $L_F$ does \emph{not} contain a function symbol for
325:\emph{$\zeta$-free}: it transfers exactly those statements
334:$\mathcal{M} = (M; 0_M, 1_M, +_M, \times_M, -_M)$
337:hold in $\mathcal{M}$; that is what
344:$\mathcal{M}_{\mathrm{ZFC}} = (\mathbb{C}; 0, 1, +, \times, -)$
352:$\mathcal{M}_{\mathrm{HoTT}} = (\mathbb{C}_c; 0, 1, +, \times, -)$
353:where $\mathbb{C}_c$ is the cubical complex numbers
354:(constructed from the cubical Cauchy reals $\mathbb{R}_c$ once
356:the absence of a working $\mathbb{R}_c$ inside Mathlib, we use
357:the proxy $\mathcal{M}_{\mathrm{HoTT}}^{\mathrm{proxy}} =
365:$I : \mathrm{ZFCStruct} \to \mathrm{HoTTStruct}$
376:  \item a function $I : \mathrm{ZFC} \to \mathrm{HoTT}$ on
379:        $I(0_{\mathrm{ZFC}}) = 0_{\mathrm{HoTT}}$ and similarly
382:        with $I(x +_{\mathrm{ZFC}} y) = I(x) +_{\mathrm{HoTT}} I(y)$
384:  \item the field-axiom-preservation witness $\eta_{\mathrm{f.a.}}$:
387:        $\mathrm{ZFC}\models\alpha$ iff $\mathrm{HoTT}\models I(\alpha)$;
388:  \item the first-order-preservation witness $\eta_{\mathrm{f.o.}}$:
390:        $\mathrm{ZFC}\models\varphi$ iff $\mathrm{HoTT}\models I_*(\varphi)$,
397:The two witnesses $\eta_{\mathrm{f.a.}}$ and
398:$\eta_{\mathrm{f.o.}}$ are \emph{not} mathematical theorems;
400:interpretation $I = \mathrm{id}$, both are discharged by
403:proofs in OQ1 and the universal property of $\mathbb{R}_c$
411:$\eta_{\mathrm{f.a.}}$ and $\eta_{\mathrm{f.o.}}$ fields of
444:The syntactic lift $I_* : \mathtt{FOFormula} \to \mathtt{FOFormula}$
491:        the field $\eta_{\mathrm{f.o.}}$
505:        proving that a concrete interpretation $I$ \emph{is}
507:        $\eta_{\mathrm{f.o.}}$ for $I$. This is where the
512:        $\eta_{\mathrm{f.a.}}$.
523:\begin{proposition}[Structural induction discharges $\eta_{\mathrm{f.o.}}$]
525:Let $(I, I_0, I_1, I_+, I_\times, I_-, \eta_{\mathrm{f.a.}})$
527:$\eta_{\mathrm{f.o.}}$. If additionally
531:        $\mathcal{M}_{\mathrm{ZFC}}\models(t_1=t_2)$ iff
532:        $\mathcal{M}_{\mathrm{HoTT}}\models(I(t_1)=I(t_2))$;
535:        every HoTT-side witness $a \in \mathcal{M}_{\mathrm{HoTT}}$
537:        $a' \in \mathcal{M}_{\mathrm{ZFC}}$ with $I(a')=a$
540:then $\eta_{\mathrm{f.o.}}$ holds for the candidate, i.e.\
545:By structural induction on $\varphi : \mathtt{FOFormula}$.
549:\emph{Case $\varphi = (t_1 = t_2)$.} Hypothesis (1).
551:\emph{Cases $\varphi = \mathtt{trueF}$, $\mathtt{falseF}$.}
556:\emph{Case $\varphi = \psi_1 \wedge \psi_2$.}
560:\emph{Cases $\varphi = \psi_1 \vee \psi_2$, $\neg\psi$,
561:$\psi_1 \to \psi_2$.} Symmetric, using boolean dualities.
563:\emph{Case $\varphi = \forall x.\,\psi$.}
565:$a\in\mathcal{M}_{\mathrm{HoTT}}$, hypothesis (2) gives a
566:preimage $a'\in\mathcal{M}_{\mathrm{ZFC}}$ with $I(a')=a$;
572:\emph{Case $\varphi = \exists x.\,\psi$.} Symmetric.
580:ZFC-side preimage. In the proxy interpretation $I=\mathrm{id}$,
586:$\eta_{\mathrm{f.o.}}$ as a type-class field rather than a
597:$\eta_{\mathrm{f.o.}} = \verb|preserves_first_order|$, which
623:\subsection{$\zeta$-aware extension: Theorem~B}
634:$\mathrm{DC}_\zeta$: for every $s \in \mathbb{C} \setminus \{1\}$,
635:$I(\zeta_{\mathrm{ZFC}}(s)) = \zeta_{\mathrm{HoTT}}(I(s))$.
638:$\mathbb{C} \setminus \{1\}$:
648:$\mathrm{DC}_\zeta$, $I(\zeta_{\mathrm{ZFC}}(t)) =
655:\verb|TheoremB_forward| with $\mathrm{DC}_\zeta$ as an
659:$\zeta_{\mathrm{HoTT}}$); we expose the statement for OQ1 and
661:$\mathrm{DC}_\zeta$.
673:Let $p, q \in \mathbb{Z}[x_1, \ldots, x_n]$ be polynomials with
675:$\forall \vec{x}.\, p(\vec{x}) = q(\vec{x})$
676:holds in $\mathcal{M}_{\mathrm{ZFC}}$ iff it holds in
677:$\mathcal{M}_{\mathrm{HoTT}}$ under the interpretation~$I$.
683:$\mathbf{1}$). \cref{thm:A-forward} gives the forward
686:type-class field $\eta_{\mathrm{f.o.}}$, which is defined as
704:$x \neq 0$) holds in $\mathcal{M}_{\mathrm{ZFC}}$ iff it
705:holds in $\mathcal{M}_{\mathrm{HoTT}}$.
711:$\eta_{\mathrm{f.a.}}$ providing the preservation, gives the
716:the candidate condensed topos $\mathcal{E}_{\mathrm{cond}}$
718:$\mathcal{E}_{\mathrm{cond}}$ is OQ5's own concern; the
721:\subsection{$\zeta$-free RH substatements}
728:  \item $\forall s.\, s \neq 0 \to s \cdot s^{-1} = 1$
814:        $\eta_{\mathrm{f.o.}}$ is bidirectional). The proxy
818:        Theorem~B, $\zeta$-aware, modulo $\mathrm{DC}_\zeta$.
835:        $\eta_{\mathrm{f.a.}}$ and $\eta_{\mathrm{f.o.}}$ by
1040:        $\mathrm{DC}_\zeta$ (use Theorem~B instead).
1061:$(\mathbb{C}, +, \times)$ to the cubical $(\mathbb{C}_c, +, \times)$.}
1067:OQ1's $\zeta(2k)$ argument and OQ5's $\mathcal{E}_{\mathrm{cond}}$
1269:        \texttt{infra-cauchy-reals} (for $\mathbb{R}_c$ and
1270:        $\mathbb{C}_c$) and on the contractibility proofs of
1275:  \item \textbf{It does not prove anything about $\zeta$.}
1277:        $\mathrm{DC}_\zeta$; the unconditional version
1278:        requires the matching of $\zeta_{\mathrm{HoTT}}$ to
1290:        $\eta_{\mathrm{f.a.}}$ and $\eta_{\mathrm{f.o.}}$
1298:        the case where $I = \mathrm{id}$ on the Mathlib
1320:        $\mathbb{R}_c$ HIIT module for Cubical Agda upstream.
1321:        It unblocks OQ1 (contractibility of $P_{\zeta(2k)}$)
1340:        cubical interpretation $I_{\mathrm{cubical}} :
1343:  \item Establish $\eta_{\mathrm{f.a.}}$ and
1344:        $\eta_{\mathrm{f.o.}}$ for $I_{\mathrm{cubical}}$
1485:\emph{All $(\infty,1)$-toposes have strict univalent universes.}
1510:\emph{A foundational comparison theorem for $\zeta$ in HoTT

codex
There is a second hard error after the infinity fix: the citation-template quote puts fragile `\verb` and math inside one `\emph{...}` argument. I’m using a temporary copy to simulate the obvious LaTeX repairs so I can continue past that point and catch later issues instead of stopping at the first fatal error.
exec
/usr/local/bin/zsh -lc 'cp papers/latex/infra-comparison-lemmas.tex /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
2026-05-06T03:07:04.987038Z ERROR codex_core::tools::router: error=apply_patch verification failed: Failed to find expected lines in /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex:
  \item \verb|FirstOrder.Language.exists_elementary_
        substructure_card_eq| --- downward Löwenheim--Skolem.
exec
/usr/local/bin/zsh -lc "nl -ba /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex | sed -n '910,916p;1054,1062p;1188,1191p;1138,1142p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   910	        satisfies the same first-order theory as the
   911	        original.
   912	  \item[(I3)] A \emph{sheaf-semantic transfer principle}:
   913	        the lemma that satisfaction in the standard model
   914	        transfers along geometric morphisms of (∞,1)-toposes,
   915	        in particular along the morphism connecting the
   916	        classical and HoTT semantics.
  1054	\begin{quote}
  1055	\emph{By
  1056	\textnormal{\verb|InfraComparisonLemmas.TheoremA_forward|}
  1057	(Theorem~A of \cite{infra-comparison-lemmas-2026}),
  1058	applied to the proxy interpretation
  1059	\textnormal{\verb|proxyInterpretation|}, the field-language
  1060	statement $\varphi$ transfers from the classical
  1061	$(\mathbb{C}, +, \times)$ to the cubical $(\mathbb{C}_c, +, \times)$.}
  1062	\end{quote}
  1138	  \item \verb|FirstOrder.Language.Substructure| --- the
  1139	        substructure lattice.
  1140	  \item \verb|FirstOrder.Language.exists_elementary_
  1141	        substructure_card_eq| --- downward Löwenheim--Skolem.
  1142	\end{itemize}
  1188	that paper provides the categorical-structural backdrop for
  1189	our \verb|InterpretationFunctor| type class: $I$ should be
  1190	thought of as a (∞,1)-functor between the (∞,1)-toposes
  1191	underlying ZFC and HoTT, satisfying the bi-interpretation in

exec
/usr/local/bin/zsh -lc "rg -n 'exists_elementary|∞|InfraComparisonLemmas.TheoremA_forward|proxyInterpretation' /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
797:instance proxyInterpretation : InterpretationFunctor Complex Complex := ...
846:instance proxyInterpretation : InterpretationFunctor Complex Complex where
914:        transfers along geometric morphisms of (∞,1)-toposes,
931:\verb|FirstOrder.Language.exists_elementary_substructure_card_eq|
1056:\textnormal{\verb|InfraComparisonLemmas.TheoremA_forward|}
1059:\textnormal{\verb|proxyInterpretation|}, the field-language
1140:  \item \verb|FirstOrder.Language.exists_elementary_
1190:thought of as a (∞,1)-functor between the (∞,1)-toposes
1370:\verb|InfraComparisonLemmas.TheoremA_forward|.

apply patch
patch: completed
/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex
diff --git a//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex b//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex
index 472dc689c72f800bb66f395ea9fd81520e4eabe6..30c16f3df9251e5313fea635f05f1b1e1e9c1028
--- a//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex
+++ b//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex
@@ -911,7 +911,7 @@
         original.
   \item[(I3)] A \emph{sheaf-semantic transfer principle}:
         the lemma that satisfaction in the standard model
-        transfers along geometric morphisms of (∞,1)-toposes,
+        transfers along geometric morphisms of $(\infty,1)$-toposes,
         in particular along the morphism connecting the
         classical and HoTT semantics.
   \item[(I4)] The \emph{cubical analytic continuation library}:
@@ -1052,13 +1052,13 @@
 A downstream paper citing Theorem~A should write:
 
 \begin{quote}
-\emph{By
-\textnormal{\verb|InfraComparisonLemmas.TheoremA_forward|}
+\emph{By}
+\texttt{InfraComparisonLemmas.TheoremA\_forward}
 (Theorem~A of \cite{infra-comparison-lemmas-2026}),
 applied to the proxy interpretation
-\textnormal{\verb|proxyInterpretation|}, the field-language
+\texttt{proxyInterpretation}, the field-language
 statement $\varphi$ transfers from the classical
-$(\mathbb{C}, +, \times)$ to the cubical $(\mathbb{C}_c, +, \times)$.}
+$(\mathbb{C}, +, \times)$ to the cubical $(\mathbb{C}_c, +, \times)$.
 \end{quote}
 
 This phrasing pins down: (a)~the named theorem,
@@ -1137,8 +1137,8 @@
         and existence of elementary substructures.
   \item \verb|FirstOrder.Language.Substructure| --- the
         substructure lattice.
-  \item \verb|FirstOrder.Language.exists_elementary_
-        substructure_card_eq| --- downward Löwenheim--Skolem.
+  \item \texttt{FirstOrder.Language.exists\_elementary\_substructure\_card\_eq}
+        --- downward Löwenheim--Skolem.
 \end{itemize}
 
 We do \emph{not} use the full Mathlib first-order
@@ -1187,7 +1187,7 @@
 by HoTT path equivalence. The univalence boundary theorem of
 that paper provides the categorical-structural backdrop for
 our \verb|InterpretationFunctor| type class: $I$ should be
-thought of as a (∞,1)-functor between the (∞,1)-toposes
+thought of as a $(\infty,1)$-functor between the $(\infty,1)$-toposes
 underlying ZFC and HoTT, satisfying the bi-interpretation in
 the appropriate fragment.
 

diff --git a//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex b//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex
index 472dc689c72f800bb66f395ea9fd81520e4eabe6..30c16f3df9251e5313fea635f05f1b1e1e9c1028
--- a//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex
+++ b//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex
@@ -911,7 +911,7 @@
         original.
   \item[(I3)] A \emph{sheaf-semantic transfer principle}:
         the lemma that satisfaction in the standard model
-        transfers along geometric morphisms of (∞,1)-toposes,
+        transfers along geometric morphisms of $(\infty,1)$-toposes,
         in particular along the morphism connecting the
         classical and HoTT semantics.
   \item[(I4)] The \emph{cubical analytic continuation library}:
@@ -1052,13 +1052,13 @@
 A downstream paper citing Theorem~A should write:
 
 \begin{quote}
-\emph{By
-\textnormal{\verb|InfraComparisonLemmas.TheoremA_forward|}
+\emph{By}
+\texttt{InfraComparisonLemmas.TheoremA\_forward}
 (Theorem~A of \cite{infra-comparison-lemmas-2026}),
 applied to the proxy interpretation
-\textnormal{\verb|proxyInterpretation|}, the field-language
+\texttt{proxyInterpretation}, the field-language
 statement $\varphi$ transfers from the classical
-$(\mathbb{C}, +, \times)$ to the cubical $(\mathbb{C}_c, +, \times)$.}
+$(\mathbb{C}, +, \times)$ to the cubical $(\mathbb{C}_c, +, \times)$.
 \end{quote}
 
 This phrasing pins down: (a)~the named theorem,
@@ -1137,8 +1137,8 @@
         and existence of elementary substructures.
   \item \verb|FirstOrder.Language.Substructure| --- the
         substructure lattice.
-  \item \verb|FirstOrder.Language.exists_elementary_
-        substructure_card_eq| --- downward Löwenheim--Skolem.
+  \item \texttt{FirstOrder.Language.exists\_elementary\_substructure\_card\_eq}
+        --- downward Löwenheim--Skolem.
 \end{itemize}
 
 We do \emph{not} use the full Mathlib first-order
@@ -1187,7 +1187,7 @@
 by HoTT path equivalence. The univalence boundary theorem of
 that paper provides the categorical-structural backdrop for
 our \verb|InterpretationFunctor| type class: $I$ should be
-thought of as a (∞,1)-functor between the (∞,1)-toposes
+thought of as a $(\infty,1)$-functor between the $(\infty,1)$-toposes
 underlying ZFC and HoTT, satisfying the bi-interpretation in
 the appropriate fragment.
 

exec
/usr/local/bin/zsh -lc 'latexmk -C -outdir=/tmp/infra-comparison-lemmas-review /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex >/dev/null 2>&1; latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=/tmp/infra-comparison-lemmas-review /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
diff --git a//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex b//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex
index 472dc689c72f800bb66f395ea9fd81520e4eabe6..30c16f3df9251e5313fea635f05f1b1e1e9c1028
--- a//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex
+++ b//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex
@@ -911,7 +911,7 @@
         original.
   \item[(I3)] A \emph{sheaf-semantic transfer principle}:
         the lemma that satisfaction in the standard model
-        transfers along geometric morphisms of (∞,1)-toposes,
+        transfers along geometric morphisms of $(\infty,1)$-toposes,
         in particular along the morphism connecting the
         classical and HoTT semantics.
   \item[(I4)] The \emph{cubical analytic continuation library}:
@@ -1052,13 +1052,13 @@
 A downstream paper citing Theorem~A should write:
 
 \begin{quote}
-\emph{By
-\textnormal{\verb|InfraComparisonLemmas.TheoremA_forward|}
+\emph{By}
+\texttt{InfraComparisonLemmas.TheoremA\_forward}
 (Theorem~A of \cite{infra-comparison-lemmas-2026}),
 applied to the proxy interpretation
-\textnormal{\verb|proxyInterpretation|}, the field-language
+\texttt{proxyInterpretation}, the field-language
 statement $\varphi$ transfers from the classical
-$(\mathbb{C}, +, \times)$ to the cubical $(\mathbb{C}_c, +, \times)$.}
+$(\mathbb{C}, +, \times)$ to the cubical $(\mathbb{C}_c, +, \times)$.
 \end{quote}
 
 This phrasing pins down: (a)~the named theorem,
@@ -1137,8 +1137,8 @@
         and existence of elementary substructures.
   \item \verb|FirstOrder.Language.Substructure| --- the
         substructure lattice.
-  \item \verb|FirstOrder.Language.exists_elementary_
-        substructure_card_eq| --- downward Löwenheim--Skolem.
+  \item \texttt{FirstOrder.Language.exists\_elementary\_substructure\_card\_eq}
+        --- downward Löwenheim--Skolem.
 \end{itemize}
 
 We do \emph{not} use the full Mathlib first-order
@@ -1187,7 +1187,7 @@
 by HoTT path equivalence. The univalence boundary theorem of
 that paper provides the categorical-structural backdrop for
 our \verb|InterpretationFunctor| type class: $I$ should be
-thought of as a (∞,1)-functor between the (∞,1)-toposes
+thought of as a $(\infty,1)$-functor between the $(\infty,1)$-toposes
 underlying ZFC and HoTT, satisfying the bi-interpretation in
 the appropriate fragment.
 

 succeeded in 1755ms:
Latexmk: applying rule 'pdflatex'...
Rule 'pdflatex':  Reasons for rerun
Category 'other':
  Rerun of 'pdflatex' forced or previously required:
    Reason or flag: 'Initial setup'

------------
Run number 1 of rule 'pdflatex'
------------
------------
Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/infra-comparison-lemmas-review"  "/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex"'
------------
This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
(/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/l3backend/l3backend-pdftex.def)
(/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.au
x) (/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd)
Overfull \hbox (116.75839pt too wide) in paragraph at lines 127--137
\OT1/cmr/m/n/10.95 (\OT1/cmtt/m/n/10.95 InterpretationFunctor.preserves[]field[
]axioms \OT1/cmr/m/n/10.95 and \OT1/cmtt/m/n/10.95 InterpretationFunctor.preser
ves[]first[]order\OT1/cmr/m/n/10.95 ),
[1{/usr/local/texlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}]
No file infra-comparison-lemmas-patched.toc.

LaTeX Warning: Citation `nlab-open-problems' on page 2 undefined on input line 
176.


Overfull \hbox (284.79768pt too wide) in paragraph at lines 183--187
\OT1/cmr/m/n/12 Volume III's pa-per \OT1/cmr/m/it/12 ``A Foun-da-tional Com-par
-i-son The-o-rem for $\OML/cmm/m/it/12 ^^P$ \OT1/cmr/m/it/12 in HoTT and ZFC'' 
\OT1/cmr/m/n/12 (\OT1/cmtt/m/n/12 papers/oq3-foundational-comparison-theorem/pa
per.tex\OT1/cmr/m/n/12 )
[2{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-ts1.enc
}]
Overfull \hbox (9.1494pt too wide) in paragraph at lines 220--226
[]\OT1/cmr/m/n/12 The Lean stub \OT1/cmtt/m/n/12 lean/oq3-foundational-comparis
on-theorem/ Comparison.lean \OT1/cmr/m/n/12 stated

Overfull \hbox (26.28142pt too wide) in paragraph at lines 251--255
[]\OT1/cmr/bx/n/12 Defines \OT1/cmr/m/n/12 a Lean type class [][]\OT1/cmtt/m/n/
12 InterpretationFunctor []\OT1/cmr/m/n/12 cap-tur-ing the ab-stract $\OML/cmm/
m/it/12 I \OT1/cmr/m/n/12 : [] \OMS/cmsy/m/n/12 !

LaTeX Warning: Reference `sec:reverse' on page 1 undefined on input line 276.


LaTeX Warning: Reference `sec:framework' on page 1 undefined on input line 281.



LaTeX Warning: Reference `sec:thmA' on page 1 undefined on input line 284.


LaTeX Warning: Reference `sec:corollaries' on page 1 undefined on input line 28
6.


LaTeX Warning: Reference `sec:lean-library' on page 1 undefined on input line 2
88.


LaTeX Warning: Reference `sec:reverse' on page 1 undefined on input line 291.


LaTeX Warning: Reference `sec:contract' on page 1 undefined on input line 293.


LaTeX Warning: Reference `sec:haskell' on page 1 undefined on input line 295.


LaTeX Warning: Reference `sec:related' on page 1 undefined on input line 297.


LaTeX Warning: Reference `sec:results' on page 1 undefined on input line 300.


LaTeX Warning: Reference `sec:discussion' on page 1 undefined on input line 301
.

[3]

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 306.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `subscript' on input line 306.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 306.


LaTeX Warning: Reference `sec:thmB' on page 1 undefined on input line 328.


LaTeX Warning: Reference `def:IF-class' on page 1 undefined on input line 338.

[4] [5]

LaTeX Warning: Reference `def:IF-class' on page 1 undefined on input line 468.


LaTeX Warning: Reference `def:IF-class' on page 1 undefined on input line 489.


LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 490.



Overfull \hbox (50.6937pt too wide) in paragraph at lines 486--494
[]\OT1/cmr/bx/n/12 Theorem A as a corol-lary of the type class. \OT1/cmr/m/n/12
 Given an in-stance $\OML/cmm/m/it/12 I$ \OT1/cmr/m/n/12 of [][]\OT1/cmtt/m/n/1
2 InterpretationFunctor

Overfull \hbox (1.83148pt too wide) in paragraph at lines 504--513
[][]\OT1/cmtt/m/n/12 preserves_first_order []\OT1/cmr/m/n/12 from the con-stant
s/operations wit-nesses $\OML/cmm/m/it/12 I[]; I[]; I[]; I[]; I[]$\OT1/cmr/m/n/
12 , plus

LaTeX Warning: Reference `prop:struct-induction' on page 1 undefined on input l
ine 517.


LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 519.


[6]

LaTeX Warning: Reference `prop:struct-induction' on page 1 undefined on input l
ine 577.


LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 588.



LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 593.



Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `\new@ifnextchar' on input line 593.


LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 595.



LaTeX Warning: Reference `prop:struct-induction' on page 1 undefined on input l
ine 601.


LaTeX Warning: Reference `prop:struct-induction' on page 1 undefined on input l
ine 605.


LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 605.



LaTeX Warning: Citation `etcs-izf-folds' on page 7 undefined on input line 615.


[7]

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 623.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `\zeta' on input line 623.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 623.


LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 646.



LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 683.



LaTeX Warning: Reference `def:IF-class' on page 1 undefined on input line 687.


LaTeX Warning: Reference `cor:polynomial' on page 1 undefined on input line 695
.

[8]

LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 710.



Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 721.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `\zeta' on input line 721.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 721.


LaTeX Warning: Reference `rem:diaconescu' on page 1 undefined on input line 737
.


LaTeX Warning: Reference `cor:rh-substatements' on page 1 undefined on input li
ne 743.


LaTeX Warning: Citation `diaconescu1975axiom' on page 9 undefined on input line
 746.


LaTeX Warning: Reference `sec:contract' on page 1 undefined on input line 757.

[9]

LaTeX Warning: Reference `cor:polynomial' on page 1 undefined on input line 820
.


LaTeX Warning: Reference `cor:field-axioms' on page 1 undefined on input line 8
22.


LaTeX Warning: Reference `cor:rh-substatements' on page 1 undefined on input li
ne 824.

[10]
Overfull \hbox (1.95705pt too wide) in paragraph at lines 869--882
\OT1/cmr/m/n/12 project. We at-tempted [][]\OT1/cmtt/m/n/12 lake build InfraCom
parisonLemmas []\OT1/cmr/m/n/12 against the pre-warmed Math-

Overfull \hbox (14.59264pt too wide) in paragraph at lines 869--882
[][]\OT1/cmtt/m/n/12 Mathlib.ModelTheory.Basic[]\OT1/cmr/m/n/12 ), and the proo
fs use only el-e-men-tary tac-tics ([][]\OT1/cmtt/m/n/12 rfl[]\OT1/cmr/m/n/12 ,
 [][]\OT1/cmtt/m/n/12 by induction[]\OT1/cmr/m/n/12 ,

Overfull \hbox (116.8987pt too wide) in paragraph at lines 883--894
\OT1/cmtt/m/n/12 infra-mathlib-cache \OT1/cmr/m/n/12 pin lacks [][]\OT1/cmtt/m/
n/12 Mathlib.ModelTheory.Basic []\OT1/cmr/m/n/12 or [][]\OT1/cmtt/m/n/12 Mathli
b.NumberTheory.LSeries.RiemannZeta[]\OT1/cmr/m/n/12 ;
[11]
Overfull \hbox (31.59317pt too wide) in paragraph at lines 917--920
[]\OT1/cmr/m/n/12 The \OT1/cmr/m/it/12 cu-bi-cal an-a-lytic con-tin-u-a-tion li
-brary\OT1/cmr/m/n/12 : OQ2 in Vol-ume III, gated on \OT1/cmtt/m/n/12 infra-cau
chy-reals\OT1/cmr/m/n/12 . 

LaTeX Warning: Citation `mathlib-modeltheory-skolem' on page 12 undefined on in
put line 932.


LaTeX Warning: Citation `herbelin-ilik-2024' on page 12 undefined on input line
 935.


Overfull \hbox (55.08128pt too wide) in paragraph at lines 927--937
[][]\OT1/cmtt/m/n/12 FirstOrder.Language.Skolem[]\OT1/cmr/m/n/12 , [][]\OT1/cmt
t/m/n/12 FirstOrder.Language.exists_elementary_substructure_card_eq

LaTeX Warning: Citation `herbelin-ilik-2024' on page 12 undefined on input line
 952.


LaTeX Warning: Citation `forssell-awodey-henkin' on page 12 undefined on input 
line 954.


LaTeX Warning: Citation `nlab-open-problems' on page 12 undefined on input line
 956.

[12]

LaTeX Warning: Reference `rem:diaconescu' on page 1 undefined on input line 100
0.

[13]

LaTeX Warning: Citation `infra-comparison-lemmas-2026' on page 14 undefined on 
input line 1057.


LaTeX Warning: Citation `vol3-comparison-hs' on page 14 undefined on input line
 1074.

[14]

LaTeX Warning: Citation `mathlib-modeltheory-skolem' on page 15 undefined on in
put line 1127.


Overfull \hbox (46.13855pt too wide) in paragraph at lines 1140--1142
[]\OT1/cmtt/m/n/12 FirstOrder.Language.exists[]elementary[]substructure[]card[]
eq \OT1/cmr/m/n/12 --- down-ward L^^?owenheim--
[15]

LaTeX Warning: Citation `herbelin-ilik-2024' on page 16 undefined on input line
 1158.


LaTeX Warning: Citation `forssell-2025' on page 16 undefined on input line 1162
.


LaTeX Warning: Citation `nlab-open-problems' on page 16 undefined on input line
 1172.


LaTeX Warning: Citation `etcs-izf-folds' on page 16 undefined on input line 118
4.


LaTeX Warning: `h' float specifier changed to `ht'.


Overfull \hbox (72.69592pt too wide) in paragraph at lines 1225--1230
[]\OT1/cmr/m/n/12 The li-brary con-tains zero [][]\OT1/cmtt/m/n/12 sorry []\OT1
/cmr/m/n/12 oc-cur-rences in proof po-si-tions; the only [][]\OT1/cmtt/m/n/12 a
xiom []\OT1/cmr/m/n/12 is [][]\OT1/cmtt/m/n/12 ConjectureC_reverse[]\OT1/cmr/m/
n/12 ,
[16]
Overfull \hbox (52.8016pt too wide) in paragraph at lines 1265--1272
[]\OT1/cmr/bx/n/12 It does not elim-i-nate the proxy in-ter-pre-ta-tion. \OT1/c
mr/m/n/12 The only con-crete [][]\OT1/cmtt/m/n/12 InterpretationFunctor
[17]

LaTeX Warning: Reference `sec:contract' on page 1 undefined on input line 1295.



LaTeX Warning: Citation `booij-thesis' on page 18 undefined on input line 1346.



LaTeX Warning: Citation `cubical-agda-jfp' on page 18 undefined on input line 1
347.


LaTeX Warning: Citation `boundary-filling-fscd24' on page 18 undefined on input
 line 1348.


LaTeX Warning: Citation `herbelin-ilik-2024' on page 18 undefined on input line
 1351.


LaTeX Warning: Citation `forssell-2025' on page 18 undefined on input line 1352
.

[18]
Overfull \hbox (22.71144pt too wide) in paragraph at lines 1388--1394
\OT1/cmr/m/n/12 This work builds on Vol-ume III's foun-da-tional com-par-i-son 
pa-per and on the Math-lib [][]\OT1/cmtt/m/n/12 ModelTheory
[19]
Underfull \hbox (badness 10000) in paragraph at lines 1421--1425
[]\OT1/cmr/m/n/12 The Math-lib Com-mu-nity. \OT1/cmtt/m/it/12 Mathlib.ModelTheo
ry.Skolem\OT1/cmr/m/it/12 . []$\OT1/cmtt/m/n/12 https : / /

Underfull \hbox (badness 10000) in paragraph at lines 1421--1425
\OT1/cmtt/m/n/12 leanprover-[]community . github . io / mathlib4 _ docs / Mathl
ib / ModelTheory / Skolem .

Underfull \hbox (badness 1895) in paragraph at lines 1433--1438
[]\OT1/cmr/m/n/12 M. Long. \OT1/cmtt/m/it/12 Comparison.hs\OT1/cmr/m/it/12 : du
al ZFC/HoTT first-order eval-u-a-tor. \OT1/cmr/m/n/12 Vol-ume III,

Underfull \hbox (badness 10000) in paragraph at lines 1474--1477
[]\OT1/cmr/m/n/12 N. Rasekh and Y. Zhu. \OT1/cmr/m/it/12 Frac-tured struc-tures
 in con-densed math-e-mat-ics.

Underfull \hbox (badness 10000) in paragraph at lines 1509--1515
[]\OT1/cmr/m/n/12 M. Long. \OT1/cmr/m/it/12 A foun-da-tional com-par-i-son the-
o-rem for $\OML/cmm/m/it/12 ^^P$ \OT1/cmr/m/it/12 in HoTT and

Underfull \hbox (badness 10000) in paragraph at lines 1509--1515
\OT1/cmr/m/it/12 ZFC. \OT1/cmr/m/n/12 Vol-ume III of the HoTT--Riemann Hy-poth-
e-sis pro-gramme,
[20]
(/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.au
x)

LaTeX Warning: There were undefined references.


LaTeX Warning: Label(s) may have changed. Rerun to get cross-references right.


Package rerunfilecheck Warning: File `infra-comparison-lemmas-patched.out' has 
changed.
(rerunfilecheck)                Rerun to get outlines right
(rerunfilecheck)                or use package `bookmark'.

 )
(see the transcript file for additional information)</usr/local/texlive/2026/te
xmf-dist/fonts/type1/public/amsfonts/cm/cmbx10.pfb></usr/local/texlive/2026/tex
mf-dist/fonts/type1/public/amsfonts/cm/cmbx12.pfb></usr/local/texlive/2026/texm
f-dist/fonts/type1/public/amsfonts/cm/cmbxti10.pfb></usr/local/texlive/2026/tex
mf-dist/fonts/type1/public/amsfonts/cm/cmitt10.pfb></usr/local/texlive/2026/tex
mf-dist/fonts/type1/public/amsfonts/cm/cmmi10.pfb></usr/local/texlive/2026/texm
f-dist/fonts/type1/public/amsfonts/cm/cmmi12.pfb></usr/local/texlive/2026/texmf
-dist/fonts/type1/public/amsfonts/cm/cmmi8.pfb></usr/local/texlive/2026/texmf-d
ist/fonts/type1/public/amsfonts/cm/cmr10.pfb></usr/local/texlive/2026/texmf-dis
t/fonts/type1/public/amsfonts/cm/cmr12.pfb></usr/local/texlive/2026/texmf-dist/
fonts/type1/public/amsfonts/cm/cmr17.pfb></usr/local/texlive/2026/texmf-dist/fo
nts/type1/public/amsfonts/cm/cmr8.pfb></usr/local/texlive/2026/texmf-dist/fonts
/type1/public/amsfonts/cm/cmssbx10.pfb></usr/local/texlive/2026/texmf-dist/font
s/type1/public/amsfonts/cm/cmsy10.pfb></usr/local/texlive/2026/texmf-dist/fonts
/type1/public/amsfonts/cm/cmsy8.pfb></usr/local/texlive/2026/texmf-dist/fonts/t
ype1/public/amsfonts/cm/cmti10.pfb></usr/local/texlive/2026/texmf-dist/fonts/ty
pe1/public/amsfonts/cm/cmti12.pfb></usr/local/texlive/2026/texmf-dist/fonts/typ
e1/public/amsfonts/cm/cmtt10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type
1/public/amsfonts/cm/cmtt12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1
/public/amsfonts/symbols/msbm10.pfb></usr/local/texlive/2026/texmf-dist/fonts/t
ype1/public/cm-super/sfrm1200.pfb></usr/local/texlive/2026/texmf-dist/fonts/typ
e1/public/cm-super/sftt1200.pfb>
Output written on /private/tmp/infra-comparison-lemmas-review/infra-comparison-
lemmas-patched.pdf (20 pages, 325382 bytes).
Transcript written on /private/tmp/infra-comparison-lemmas-review/infra-compari
son-lemmas-patched.log.
Latexmk: Getting log file '/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.log'
Latexmk: Examining '/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.fls'
Latexmk: Examining '/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.log'
Latexmk: Missing input file 'infra-comparison-lemmas-patched.toc' message in .log file:
  No file infra-comparison-lemmas-patched.toc.
Latexmk: References changed.
Latexmk: References changed.
Latexmk: Log file says output to '/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.pdf'
Latexmk: applying rule 'pdflatex'...
Rule 'pdflatex':  Reasons for rerun
Changed files or newly in use/created:
  /private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.aux
  /private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.out
  /private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.toc

------------
Run number 2 of rule 'pdflatex'
------------
------------
Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/infra-comparison-lemmas-review"  "/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex"'
------------
This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
(/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/l3backend/l3backend-pdftex.def)
(/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.au
x) (/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
(/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.ou
t)
(/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.ou
t)
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd)
Overfull \hbox (116.75839pt too wide) in paragraph at lines 127--137
\OT1/cmr/m/n/10.95 (\OT1/cmtt/m/n/10.95 InterpretationFunctor.preserves[]field[
]axioms \OT1/cmr/m/n/10.95 and \OT1/cmtt/m/n/10.95 InterpretationFunctor.preser
ves[]first[]order\OT1/cmr/m/n/10.95 ),
[1{/usr/local/texlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}]
(/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.to
c [2])
Overfull \hbox (284.79768pt too wide) in paragraph at lines 183--187
\OT1/cmr/m/n/12 Volume III's pa-per \OT1/cmr/m/it/12 ``A Foun-da-tional Com-par
-i-son The-o-rem for $\OML/cmm/m/it/12 ^^P$ \OT1/cmr/m/it/12 in HoTT and ZFC'' 
\OT1/cmr/m/n/12 (\OT1/cmtt/m/n/12 papers/oq3-foundational-comparison-theorem/pa
per.tex\OT1/cmr/m/n/12 )
[3{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-ts1.enc
}]
Overfull \hbox (9.1494pt too wide) in paragraph at lines 220--226
[]\OT1/cmr/m/n/12 The Lean stub \OT1/cmtt/m/n/12 lean/oq3-foundational-comparis
on-theorem/ Comparison.lean \OT1/cmr/m/n/12 stated

Overfull \hbox (26.28142pt too wide) in paragraph at lines 251--255
[]\OT1/cmr/bx/n/12 Defines \OT1/cmr/m/n/12 a Lean type class [][]\OT1/cmtt/m/n/
12 InterpretationFunctor []\OT1/cmr/m/n/12 cap-tur-ing the ab-stract $\OML/cmm/
m/it/12 I \OT1/cmr/m/n/12 : [] \OMS/cmsy/m/n/12 !
[4]

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 306.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `subscript' on input line 306.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 306.

[5] [6]
Overfull \hbox (50.6937pt too wide) in paragraph at lines 486--494
[]\OT1/cmr/bx/n/12 Theorem A as a corol-lary of the type class. \OT1/cmr/m/n/12
 Given an in-stance $\OML/cmm/m/it/12 I$ \OT1/cmr/m/n/12 of [][]\OT1/cmtt/m/n/1
2 InterpretationFunctor

Overfull \hbox (1.83148pt too wide) in paragraph at lines 504--513
[][]\OT1/cmtt/m/n/12 preserves_first_order []\OT1/cmr/m/n/12 from the con-stant
s/operations wit-nesses $\OML/cmm/m/it/12 I[]; I[]; I[]; I[]; I[]$\OT1/cmr/m/n/
12 , plus
[7]

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `\new@ifnextchar' on input line 593.


Overfull \hbox (32.45537pt too wide) in paragraph at lines 596--599
[]\OT1/cmr/m/n/12 By the type-class hy-poth-e-sis, $\OML/cmm/m/it/12 I$ \OT1/cm
r/m/n/12 has the field $\OML/cmm/m/it/12 ^^Q[] \OT1/cmr/m/n/12 = []$,
[8]

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 623.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `\zeta' on input line 623.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 623.

[9]

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 721.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `\zeta' on input line 721.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 721.

[10] [11]
Overfull \hbox (1.95705pt too wide) in paragraph at lines 869--882
\OT1/cmr/m/n/12 project. We at-tempted [][]\OT1/cmtt/m/n/12 lake build InfraCom
parisonLemmas []\OT1/cmr/m/n/12 against the pre-warmed Math-

Overfull \hbox (14.59264pt too wide) in paragraph at lines 869--882
[][]\OT1/cmtt/m/n/12 Mathlib.ModelTheory.Basic[]\OT1/cmr/m/n/12 ), and the proo
fs use only el-e-men-tary tac-tics ([][]\OT1/cmtt/m/n/12 rfl[]\OT1/cmr/m/n/12 ,
 [][]\OT1/cmtt/m/n/12 by induction[]\OT1/cmr/m/n/12 ,

Overfull \hbox (116.8987pt too wide) in paragraph at lines 883--894
\OT1/cmtt/m/n/12 infra-mathlib-cache \OT1/cmr/m/n/12 pin lacks [][]\OT1/cmtt/m/
n/12 Mathlib.ModelTheory.Basic []\OT1/cmr/m/n/12 or [][]\OT1/cmtt/m/n/12 Mathli
b.NumberTheory.LSeries.RiemannZeta[]\OT1/cmr/m/n/12 ;
[12]
Overfull \hbox (31.59317pt too wide) in paragraph at lines 917--920
[]\OT1/cmr/m/n/12 The \OT1/cmr/m/it/12 cu-bi-cal an-a-lytic con-tin-u-a-tion li
-brary\OT1/cmr/m/n/12 : OQ2 in Vol-ume III, gated on \OT1/cmtt/m/n/12 infra-cau
chy-reals\OT1/cmr/m/n/12 . 

Overfull \hbox (55.08128pt too wide) in paragraph at lines 927--937
[][]\OT1/cmtt/m/n/12 FirstOrder.Language.Skolem[]\OT1/cmr/m/n/12 , [][]\OT1/cmt
t/m/n/12 FirstOrder.Language.exists_elementary_substructure_card_eq
[13] [14] [15]
Overfull \hbox (46.13855pt too wide) in paragraph at lines 1140--1142
[]\OT1/cmtt/m/n/12 FirstOrder.Language.exists[]elementary[]substructure[]card[]
eq \OT1/cmr/m/n/12 --- down-ward L^^?owenheim--
[16]

LaTeX Warning: `h' float specifier changed to `ht'.


Overfull \hbox (72.69592pt too wide) in paragraph at lines 1225--1230
[]\OT1/cmr/m/n/12 The li-brary con-tains zero [][]\OT1/cmtt/m/n/12 sorry []\OT1
/cmr/m/n/12 oc-cur-rences in proof po-si-tions; the only [][]\OT1/cmtt/m/n/12 a
xiom []\OT1/cmr/m/n/12 is [][]\OT1/cmtt/m/n/12 ConjectureC_reverse[]\OT1/cmr/m/
n/12 ,
[17]
Overfull \hbox (52.8016pt too wide) in paragraph at lines 1265--1272
[]\OT1/cmr/bx/n/12 It does not elim-i-nate the proxy in-ter-pre-ta-tion. \OT1/c
mr/m/n/12 The only con-crete [][]\OT1/cmtt/m/n/12 InterpretationFunctor
[18] [19]
Overfull \hbox (22.71144pt too wide) in paragraph at lines 1388--1394
\OT1/cmr/m/n/12 This work builds on Vol-ume III's foun-da-tional com-par-i-son 
pa-per and on the Math-lib [][]\OT1/cmtt/m/n/12 ModelTheory
[20]
Underfull \hbox (badness 10000) in paragraph at lines 1421--1425
[]\OT1/cmr/m/n/12 The Math-lib Com-mu-nity. \OT1/cmtt/m/it/12 Mathlib.ModelTheo
ry.Skolem\OT1/cmr/m/it/12 . []$\OT1/cmtt/m/n/12 https : / /

Underfull \hbox (badness 10000) in paragraph at lines 1421--1425
\OT1/cmtt/m/n/12 leanprover-[]community . github . io / mathlib4 _ docs / Mathl
ib / ModelTheory / Skolem .

Underfull \hbox (badness 1895) in paragraph at lines 1433--1438
[]\OT1/cmr/m/n/12 M. Long. \OT1/cmtt/m/it/12 Comparison.hs\OT1/cmr/m/it/12 : du
al ZFC/HoTT first-order eval-u-a-tor. \OT1/cmr/m/n/12 Vol-ume III,

Underfull \hbox (badness 10000) in paragraph at lines 1474--1477
[]\OT1/cmr/m/n/12 N. Rasekh and Y. Zhu. \OT1/cmr/m/it/12 Frac-tured struc-tures
 in con-densed math-e-mat-ics.
[21]
Underfull \hbox (badness 10000) in paragraph at lines 1509--1515
[]\OT1/cmr/m/n/12 M. Long. \OT1/cmr/m/it/12 A foun-da-tional com-par-i-son the-
o-rem for $\OML/cmm/m/it/12 ^^P$ \OT1/cmr/m/it/12 in HoTT and

Underfull \hbox (badness 10000) in paragraph at lines 1509--1515
\OT1/cmr/m/it/12 ZFC. \OT1/cmr/m/n/12 Vol-ume III of the HoTT--Riemann Hy-poth-
e-sis pro-gramme,
[22]
(/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.au
x)

LaTeX Warning: Label(s) may have changed. Rerun to get cross-references right.

 )
(see the transcript file for additional information)</usr/local/texlive/2026/te
xmf-dist/fonts/type1/public/amsfonts/cm/cmbx10.pfb></usr/local/texlive/2026/tex
mf-dist/fonts/type1/public/amsfonts/cm/cmbx12.pfb></usr/local/texlive/2026/texm
f-dist/fonts/type1/public/amsfonts/cm/cmbxti10.pfb></usr/local/texlive/2026/tex
mf-dist/fonts/type1/public/amsfonts/cm/cmitt10.pfb></usr/local/texlive/2026/tex
mf-dist/fonts/type1/public/amsfonts/cm/cmmi10.pfb></usr/local/texlive/2026/texm
f-dist/fonts/type1/public/amsfonts/cm/cmmi12.pfb></usr/local/texlive/2026/texmf
-dist/fonts/type1/public/amsfonts/cm/cmmi8.pfb></usr/local/texlive/2026/texmf-d
ist/fonts/type1/public/amsfonts/cm/cmr10.pfb></usr/local/texlive/2026/texmf-dis
t/fonts/type1/public/amsfonts/cm/cmr12.pfb></usr/local/texlive/2026/texmf-dist/
fonts/type1/public/amsfonts/cm/cmr17.pfb></usr/local/texlive/2026/texmf-dist/fo
nts/type1/public/amsfonts/cm/cmr8.pfb></usr/local/texlive/2026/texmf-dist/fonts
/type1/public/amsfonts/cm/cmssbx10.pfb></usr/local/texlive/2026/texmf-dist/font
s/type1/public/amsfonts/cm/cmsy10.pfb></usr/local/texlive/2026/texmf-dist/fonts
/type1/public/amsfonts/cm/cmsy8.pfb></usr/local/texlive/2026/texmf-dist/fonts/t
ype1/public/amsfonts/cm/cmti10.pfb></usr/local/texlive/2026/texmf-dist/fonts/ty
pe1/public/amsfonts/cm/cmti12.pfb></usr/local/texlive/2026/texmf-dist/fonts/typ
e1/public/amsfonts/cm/cmtt10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type
1/public/amsfonts/cm/cmtt12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1
/public/amsfonts/symbols/msbm10.pfb></usr/local/texlive/2026/texmf-dist/fonts/t
ype1/public/cm-super/sfrm1200.pfb></usr/local/texlive/2026/texmf-dist/fonts/typ
e1/public/cm-super/sftt1200.pfb>
Output written on /private/tmp/infra-comparison-lemmas-review/infra-comparison-
lemmas-patched.pdf (22 pages, 336288 bytes).
Transcript written on /private/tmp/infra-comparison-lemmas-review/infra-compari
son-lemmas-patched.log.
Latexmk: Getting log file '/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.log'
Latexmk: Examining '/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.fls'
Latexmk: Examining '/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.log'
Latexmk: References changed.
Latexmk: Log file says output to '/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.pdf'
Latexmk: applying rule 'pdflatex'...
Rule 'pdflatex':  Reasons for rerun
Changed files or newly in use/created:
  /private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.aux
  /private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.toc

------------
Run number 3 of rule 'pdflatex'
------------
------------
Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/infra-comparison-lemmas-review"  "/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex"'
------------
This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
(/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/l3backend/l3backend-pdftex.def)
(/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.au
x) (/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
(/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.ou
t)
(/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.ou
t)
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd)
Overfull \hbox (116.75839pt too wide) in paragraph at lines 127--137
\OT1/cmr/m/n/10.95 (\OT1/cmtt/m/n/10.95 InterpretationFunctor.preserves[]field[
]axioms \OT1/cmr/m/n/10.95 and \OT1/cmtt/m/n/10.95 InterpretationFunctor.preser
ves[]first[]order\OT1/cmr/m/n/10.95 ),
[1{/usr/local/texlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}]
(/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.to
c [2])
Overfull \hbox (284.79768pt too wide) in paragraph at lines 183--187
\OT1/cmr/m/n/12 Volume III's pa-per \OT1/cmr/m/it/12 ``A Foun-da-tional Com-par
-i-son The-o-rem for $\OML/cmm/m/it/12 ^^P$ \OT1/cmr/m/it/12 in HoTT and ZFC'' 
\OT1/cmr/m/n/12 (\OT1/cmtt/m/n/12 papers/oq3-foundational-comparison-theorem/pa
per.tex\OT1/cmr/m/n/12 )
[3{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-ts1.enc
}]
Overfull \hbox (9.1494pt too wide) in paragraph at lines 220--226
[]\OT1/cmr/m/n/12 The Lean stub \OT1/cmtt/m/n/12 lean/oq3-foundational-comparis
on-theorem/ Comparison.lean \OT1/cmr/m/n/12 stated

Overfull \hbox (26.28142pt too wide) in paragraph at lines 251--255
[]\OT1/cmr/bx/n/12 Defines \OT1/cmr/m/n/12 a Lean type class [][]\OT1/cmtt/m/n/
12 InterpretationFunctor []\OT1/cmr/m/n/12 cap-tur-ing the ab-stract $\OML/cmm/
m/it/12 I \OT1/cmr/m/n/12 : [] \OMS/cmsy/m/n/12 !
[4]

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 306.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `subscript' on input line 306.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 306.

[5] [6]
Overfull \hbox (50.6937pt too wide) in paragraph at lines 486--494
[]\OT1/cmr/bx/n/12 Theorem A as a corol-lary of the type class. \OT1/cmr/m/n/12
 Given an in-stance $\OML/cmm/m/it/12 I$ \OT1/cmr/m/n/12 of [][]\OT1/cmtt/m/n/1
2 InterpretationFunctor

Overfull \hbox (1.83148pt too wide) in paragraph at lines 504--513
[][]\OT1/cmtt/m/n/12 preserves_first_order []\OT1/cmr/m/n/12 from the con-stant
s/operations wit-nesses $\OML/cmm/m/it/12 I[]; I[]; I[]; I[]; I[]$\OT1/cmr/m/n/
12 , plus
[7]

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `\new@ifnextchar' on input line 593.


Overfull \hbox (32.45537pt too wide) in paragraph at lines 596--599
[]\OT1/cmr/m/n/12 By the type-class hy-poth-e-sis, $\OML/cmm/m/it/12 I$ \OT1/cm
r/m/n/12 has the field $\OML/cmm/m/it/12 ^^Q[] \OT1/cmr/m/n/12 = []$,
[8]

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 623.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `\zeta' on input line 623.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 623.

[9]

Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 721.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `\zeta' on input line 721.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `math shift' on input line 721.

[10] [11]
Overfull \hbox (1.95705pt too wide) in paragraph at lines 869--882
\OT1/cmr/m/n/12 project. We at-tempted [][]\OT1/cmtt/m/n/12 lake build InfraCom
parisonLemmas []\OT1/cmr/m/n/12 against the pre-warmed Math-

Overfull \hbox (14.59264pt too wide) in paragraph at lines 869--882
[][]\OT1/cmtt/m/n/12 Mathlib.ModelTheory.Basic[]\OT1/cmr/m/n/12 ), and the proo
fs use only el-e-men-tary tac-tics ([][]\OT1/cmtt/m/n/12 rfl[]\OT1/cmr/m/n/12 ,
 [][]\OT1/cmtt/m/n/12 by induction[]\OT1/cmr/m/n/12 ,

Overfull \hbox (116.8987pt too wide) in paragraph at lines 883--894
\OT1/cmtt/m/n/12 infra-mathlib-cache \OT1/cmr/m/n/12 pin lacks [][]\OT1/cmtt/m/
n/12 Mathlib.ModelTheory.Basic []\OT1/cmr/m/n/12 or [][]\OT1/cmtt/m/n/12 Mathli
b.NumberTheory.LSeries.RiemannZeta[]\OT1/cmr/m/n/12 ;
[12]
Overfull \hbox (31.59317pt too wide) in paragraph at lines 917--920
[]\OT1/cmr/m/n/12 The \OT1/cmr/m/it/12 cu-bi-cal an-a-lytic con-tin-u-a-tion li
-brary\OT1/cmr/m/n/12 : OQ2 in Vol-ume III, gated on \OT1/cmtt/m/n/12 infra-cau
chy-reals\OT1/cmr/m/n/12 . 

Overfull \hbox (55.08128pt too wide) in paragraph at lines 927--937
[][]\OT1/cmtt/m/n/12 FirstOrder.Language.Skolem[]\OT1/cmr/m/n/12 , [][]\OT1/cmt
t/m/n/12 FirstOrder.Language.exists_elementary_substructure_card_eq
[13] [14] [15]
Overfull \hbox (46.13855pt too wide) in paragraph at lines 1140--1142
[]\OT1/cmtt/m/n/12 FirstOrder.Language.exists[]elementary[]substructure[]card[]
eq \OT1/cmr/m/n/12 --- down-ward L^^?owenheim--
[16]

LaTeX Warning: `h' float specifier changed to `ht'.


Overfull \hbox (72.69592pt too wide) in paragraph at lines 1225--1230
[]\OT1/cmr/m/n/12 The li-brary con-tains zero [][]\OT1/cmtt/m/n/12 sorry []\OT1
/cmr/m/n/12 oc-cur-rences in proof po-si-tions; the only [][]\OT1/cmtt/m/n/12 a
xiom []\OT1/cmr/m/n/12 is [][]\OT1/cmtt/m/n/12 ConjectureC_reverse[]\OT1/cmr/m/
n/12 ,
[17]
Overfull \hbox (52.8016pt too wide) in paragraph at lines 1265--1272
[]\OT1/cmr/bx/n/12 It does not elim-i-nate the proxy in-ter-pre-ta-tion. \OT1/c
mr/m/n/12 The only con-crete [][]\OT1/cmtt/m/n/12 InterpretationFunctor
[18] [19]
Overfull \hbox (22.71144pt too wide) in paragraph at lines 1388--1394
\OT1/cmr/m/n/12 This work builds on Vol-ume III's foun-da-tional com-par-i-son 
pa-per and on the Math-lib [][]\OT1/cmtt/m/n/12 ModelTheory
[20]
Underfull \hbox (badness 10000) in paragraph at lines 1421--1425
[]\OT1/cmr/m/n/12 The Math-lib Com-mu-nity. \OT1/cmtt/m/it/12 Mathlib.ModelTheo
ry.Skolem\OT1/cmr/m/it/12 . []$\OT1/cmtt/m/n/12 https : / /

Underfull \hbox (badness 10000) in paragraph at lines 1421--1425
\OT1/cmtt/m/n/12 leanprover-[]community . github . io / mathlib4 _ docs / Mathl
ib / ModelTheory / Skolem .

Underfull \hbox (badness 1895) in paragraph at lines 1433--1438
[]\OT1/cmr/m/n/12 M. Long. \OT1/cmtt/m/it/12 Comparison.hs\OT1/cmr/m/it/12 : du
al ZFC/HoTT first-order eval-u-a-tor. \OT1/cmr/m/n/12 Vol-ume III,

Underfull \hbox (badness 10000) in paragraph at lines 1474--1477
[]\OT1/cmr/m/n/12 N. Rasekh and Y. Zhu. \OT1/cmr/m/it/12 Frac-tured struc-tures
 in con-densed math-e-mat-ics.
[21]
Underfull \hbox (badness 10000) in paragraph at lines 1509--1515
[]\OT1/cmr/m/n/12 M. Long. \OT1/cmr/m/it/12 A foun-da-tional com-par-i-son the-
o-rem for $\OML/cmm/m/it/12 ^^P$ \OT1/cmr/m/it/12 in HoTT and

Underfull \hbox (badness 10000) in paragraph at lines 1509--1515
\OT1/cmr/m/it/12 ZFC. \OT1/cmr/m/n/12 Vol-ume III of the HoTT--Riemann Hy-poth-
e-sis pro-gramme,
[22]
(/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.au
x) )
(see the transcript file for additional information)</usr/local/texlive/2026/te
xmf-dist/fonts/type1/public/amsfonts/cm/cmbx10.pfb></usr/local/texlive/2026/tex
mf-dist/fonts/type1/public/amsfonts/cm/cmbx12.pfb></usr/local/texlive/2026/texm
f-dist/fonts/type1/public/amsfonts/cm/cmbxti10.pfb></usr/local/texlive/2026/tex
mf-dist/fonts/type1/public/amsfonts/cm/cmitt10.pfb></usr/local/texlive/2026/tex
mf-dist/fonts/type1/public/amsfonts/cm/cmmi10.pfb></usr/local/texlive/2026/texm
f-dist/fonts/type1/public/amsfonts/cm/cmmi12.pfb></usr/local/texlive/2026/texmf
-dist/fonts/type1/public/amsfonts/cm/cmmi8.pfb></usr/local/texlive/2026/texmf-d
ist/fonts/type1/public/amsfonts/cm/cmr10.pfb></usr/local/texlive/2026/texmf-dis
t/fonts/type1/public/amsfonts/cm/cmr12.pfb></usr/local/texlive/2026/texmf-dist/
fonts/type1/public/amsfonts/cm/cmr17.pfb></usr/local/texlive/2026/texmf-dist/fo
nts/type1/public/amsfonts/cm/cmr8.pfb></usr/local/texlive/2026/texmf-dist/fonts
/type1/public/amsfonts/cm/cmssbx10.pfb></usr/local/texlive/2026/texmf-dist/font
s/type1/public/amsfonts/cm/cmsy10.pfb></usr/local/texlive/2026/texmf-dist/fonts
/type1/public/amsfonts/cm/cmsy8.pfb></usr/local/texlive/2026/texmf-dist/fonts/t
ype1/public/amsfonts/cm/cmti10.pfb></usr/local/texlive/2026/texmf-dist/fonts/ty
pe1/public/amsfonts/cm/cmti12.pfb></usr/local/texlive/2026/texmf-dist/fonts/typ
e1/public/amsfonts/cm/cmtt10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type
1/public/amsfonts/cm/cmtt12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1
/public/amsfonts/symbols/msbm10.pfb></usr/local/texlive/2026/texmf-dist/fonts/t
ype1/public/cm-super/sfrm1200.pfb></usr/local/texlive/2026/texmf-dist/fonts/typ
e1/public/cm-super/sftt1200.pfb>
Output written on /private/tmp/infra-comparison-lemmas-review/infra-comparison-
lemmas-patched.pdf (22 pages, 336286 bytes).
Transcript written on /private/tmp/infra-comparison-lemmas-review/infra-compari
son-lemmas-patched.log.
Latexmk: Getting log file '/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.log'
Latexmk: Examining '/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.fls'
Latexmk: Examining '/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.log'
Latexmk: Log file says output to '/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.pdf'
Latexmk: All targets (/private/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.pdf) are up-to-date


diff --git a//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex b//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex
index 472dc689c72f800bb66f395ea9fd81520e4eabe6..30c16f3df9251e5313fea635f05f1b1e1e9c1028
--- a//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex
+++ b//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex
@@ -911,7 +911,7 @@
         original.
   \item[(I3)] A \emph{sheaf-semantic transfer principle}:
         the lemma that satisfaction in the standard model
-        transfers along geometric morphisms of (∞,1)-toposes,
+        transfers along geometric morphisms of $(\infty,1)$-toposes,
         in particular along the morphism connecting the
         classical and HoTT semantics.
   \item[(I4)] The \emph{cubical analytic continuation library}:
@@ -1052,13 +1052,13 @@
 A downstream paper citing Theorem~A should write:
 
 \begin{quote}
-\emph{By
-\textnormal{\verb|InfraComparisonLemmas.TheoremA_forward|}
+\emph{By}
+\texttt{InfraComparisonLemmas.TheoremA\_forward}
 (Theorem~A of \cite{infra-comparison-lemmas-2026}),
 applied to the proxy interpretation
-\textnormal{\verb|proxyInterpretation|}, the field-language
+\texttt{proxyInterpretation}, the field-language
 statement $\varphi$ transfers from the classical
-$(\mathbb{C}, +, \times)$ to the cubical $(\mathbb{C}_c, +, \times)$.}
+$(\mathbb{C}, +, \times)$ to the cubical $(\mathbb{C}_c, +, \times)$.
 \end{quote}
 
 This phrasing pins down: (a)~the named theorem,
@@ -1137,8 +1137,8 @@
         and existence of elementary substructures.
   \item \verb|FirstOrder.Language.Substructure| --- the
         substructure lattice.
-  \item \verb|FirstOrder.Language.exists_elementary_
-        substructure_card_eq| --- downward Löwenheim--Skolem.
+  \item \texttt{FirstOrder.Language.exists\_elementary\_substructure\_card\_eq}
+        --- downward Löwenheim--Skolem.
 \end{itemize}
 
 We do \emph{not} use the full Mathlib first-order
@@ -1187,7 +1187,7 @@
 by HoTT path equivalence. The univalence boundary theorem of
 that paper provides the categorical-structural backdrop for
 our \verb|InterpretationFunctor| type class: $I$ should be
-thought of as a (∞,1)-functor between the (∞,1)-toposes
+thought of as a $(\infty,1)$-functor between the $(\infty,1)$-toposes
 underlying ZFC and HoTT, satisfying the bi-interpretation in
 the appropriate fragment.
 

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/infra-comparison-lemmas.tex | sed -n '590,600p;120,138p;180,187p;246,256p;482,514p;880,894p;1218,1230p;1263,1272p;1386,1394p;1420,1425p;1432,1438p;1472,1477p;1508,1515p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   120	\emph{interpretation functor}
   121	$I : \mathrm{ZFCStruct} \to \mathrm{HoTTStruct}$, exposed
   122	abstractly as a Lean type class so that any concrete choice
   123	(the proxy identity-on-Mathlib-types interpretation, or a
   124	future genuinely cubical one) plugs in without changing the
   125	downstream citation API.
   126	
   127	We prove the forward direction in full inside Lean, modulo two
   128	explicit axioms (\texttt{InterpretationFunctor.preserves\_field\_axioms} and
   129	\texttt{InterpretationFunctor.preserves\_first\_order}), each of which is
   130	discharged by \verb|rfl| in the proxy interpretation but is left
   131	as a hypothesis on every external citation. The reverse
   132	direction --- Volume~III's Conjecture~C --- requires constructive
   133	model theory, internal Henkin completeness, sheaf-semantic
   134	transfer, and a non-trivial cubical analytic continuation
   135	library; we explicitly defer it to Volume~V and document
   136	exactly which infrastructure must be built to attempt it.
   137	
   138	The deliverable is a library \texttt{InfraComparisonLemmas} that
   180	
   181	\subsection{Volume III's predecessor and its limitations}
   182	
   183	Volume~III's paper \emph{``A Foundational Comparison Theorem
   184	for $\zeta$ in HoTT and ZFC''}
   185	(\texttt{papers/oq3-foundational-comparison-theorem/paper.tex})
   186	proved four results:
   187	
   246	
   247	We replace the Volume~III stub with an honest Lean library
   248	\texttt{InfraComparisonLemmas.lean} that:
   249	
   250	\begin{enumerate}
   251	  \item \textbf{Defines} a Lean type class
   252	        \verb|InterpretationFunctor| capturing the abstract
   253	        $I : \mathrm{ZFCStruct} \to \mathrm{HoTTStruct}$
   254	        used in Volume~III's paper.
   255	  \item \textbf{States} Theorem~A as a Lean theorem
   256	        \verb|TheoremA_forward| parameterised over the type
   482	honest situation is more subtle than ``apply structural
   483	induction.'' There are \emph{two layers} of work:
   484	
   485	\begin{enumerate}
   486	  \item \textbf{Theorem~A as a corollary of the type class.}
   487	        Given an instance $I$ of
   488	        \verb|InterpretationFunctor| in the sense of
   489	        \cref{def:IF-class}, the conclusion of
   490	        \cref{thm:A-forward} is an immediate consequence of
   491	        the field $\eta_{\mathrm{f.o.}}$
   492	        (\verb|preserves_first_order|). The Lean proof is
   493	        one line:
   494	\begin{lstlisting}[language=Lean]
   495	theorem TheoremA_forward [I : InterpretationFunctor Z H]
   496	    (phi : FOFormula) (hZFC : Models Z phi) :
   497	    Models H (I.interp phi) :=
   498	  I.preserves_first_order phi |>.mp hZFC
   499	\end{lstlisting}
   500	        This is the proof exposed by the library at
   501	        statement-of-theorem time: a direct invocation of the
   502	        type-class field.
   503	  \item \textbf{The structural induction as the
   504	        \emph{instance} obligation.} What is non-trivial is
   505	        proving that a concrete interpretation $I$ \emph{is}
   506	        an instance --- specifically, discharging
   507	        $\eta_{\mathrm{f.o.}}$ for $I$. This is where the
   508	        structural induction lives: it is the canonical way
   509	        to prove \verb|preserves_first_order| from the
   510	        constants/operations witnesses
   511	        $I_0, I_1, I_+, I_\times, I_-$, plus
   512	        $\eta_{\mathrm{f.a.}}$.
   513	\end{enumerate}
   514	
   590	declaration.
   591	\end{remark}
   592	
   593	\subsection{The proof of \cref{thm:A-forward} (one line)}
   594	
   595	\begin{proof}[Proof of \cref{thm:A-forward}]
   596	By the type-class hypothesis, $I$ has the field
   597	$\eta_{\mathrm{f.o.}} = \verb|preserves_first_order|$, which
   598	asserts the iff. Apply its forward direction to $\varphi$.
   599	\end{proof}
   600	
   880	elementary tactics (\verb|rfl|, \verb|by induction|,
   881	\verb|exact|, \verb|simp|).
   882	
   883	If the build fails, the most likely failure modes are:
   884	(i)~the Mathlib commit on the
   885	\texttt{infra-mathlib-cache} pin lacks
   886	\verb|Mathlib.ModelTheory.Basic| or
   887	\verb|Mathlib.NumberTheory.LSeries.RiemannZeta|; (ii)~a
   888	namespace collision between our \verb|FOFormula| inductive
   889	and a Mathlib type of the same name; (iii)~elaboration
   890	timeout in the structural-induction proof (unlikely, as the
   891	proof is short). Each is documented in the library itself
   892	with a comment block at the top so a downstream maintainer
   893	can diagnose quickly.
   894	
  1218	\caption{Named theorems exposed by
  1219	\texttt{InfraComparisonLemmas.lean}. ``Proved (proxy)'' means
  1220	the proof is \texttt{sorry}-free under the proxy
  1221	interpretation declared at the bottom of the library.
  1222	``Deferred V'' is Volume~V.}
  1223	\end{table}
  1224	
  1225	The library contains zero \verb|sorry| occurrences in proof
  1226	positions; the only \verb|axiom| is
  1227	\verb|ConjectureC_reverse|, which is exposed solely as a
  1228	hypothesis-target for downstream conditional theorems and is
  1229	not used internally.
  1230	
  1263	
  1264	\begin{enumerate}
  1265	  \item \textbf{It does not eliminate the proxy interpretation.}
  1266	        The only concrete \verb|InterpretationFunctor|
  1267	        instance in the library is the identity-on-Mathlib
  1268	        proxy. A genuine cubical interpretation is gated on
  1269	        \texttt{infra-cauchy-reals} (for $\mathbb{R}_c$ and
  1270	        $\mathbb{C}_c$) and on the contractibility proofs of
  1271	        OQ1.
  1272	  \item \textbf{It does not prove Conjecture~C.} The reverse
  1386	\section*{Acknowledgements}
  1387	
  1388	This work builds on Volume~III's foundational comparison paper
  1389	and on the Mathlib \verb|ModelTheory| namespace. We thank
  1390	the codex \verb|gpt-5.5| review of Volume~III's
  1391	\texttt{Comparison.lean} for identifying the
  1392	\verb|FE -> FE| tautology and proposing the obvious repair,
  1393	which was the starting point for the present library.
  1394	
  1420	\bibitem{mathlib-modeltheory-skolem}
  1421	The Mathlib Community.
  1422	\emph{\texttt{Mathlib.ModelTheory.Skolem}.}
  1423	\url{https://leanprover-community.github.io/mathlib4_docs/Mathlib/ModelTheory/Skolem.html}.
  1424	Accessed May 2026.
  1425	
  1432	\bibitem{vol3-comparison-hs}
  1433	M.~Long.
  1434	\emph{\texttt{Comparison.hs}: dual ZFC/HoTT first-order
  1435	evaluator.}
  1436	Volume~III, \texttt{src/oq3-foundational-
  1437	comparison-theorem/Comparison.hs}, 2025.
  1438	
  1472	
  1473	\bibitem{rasekh-zhu-fractured}
  1474	N.~Rasekh and Y.~Zhu.
  1475	\emph{Fractured structures in condensed mathematics.}
  1476	arXiv:2603.09618, 2026.
  1477	
  1508	\bibitem{vol3-oq3-paper}
  1509	M.~Long.
  1510	\emph{A foundational comparison theorem for $\zeta$ in HoTT
  1511	and ZFC.}
  1512	Volume~III of the HoTT--Riemann Hypothesis programme,
  1513	\texttt{papers/oq3-foundational-comparison-theorem/paper.tex},
  1514	2025.
  1515	

exec
/usr/local/bin/zsh -lc "rg -n '\\"'$[''^$]*'"\\\\verb|\\\\verb["'^'"\\n]*\\"'$'"' papers/latex/infra-comparison-lemmas.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
597:$\eta_{\mathrm{f.o.}} = \verb|preserves_first_order|$, which
655:\verb|TheoremB_forward| with $\mathrm{DC}_\zeta$ as an
1189:our \verb|InterpretationFunctor| type class: $I$ should be

exec
/usr/local/bin/zsh -lc "rg -n '"'^'"\\\\subsection\\{.*\\"'$|''^'"\\\\subsection\\{.*\\\\cref|"'^'"\\\\section\\{.*\\"'$|''^'"\\\\subsection\\{.*\\\\zeta' papers/latex/infra-comparison-lemmas.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
306:\subsection{The first-order language of fields, $L_F$}
593:\subsection{The proof of \cref{thm:A-forward} (one line)}
623:\subsection{$\zeta$-aware extension: Theorem~B}
721:\subsection{$\zeta$-free RH substatements}

diff --git a//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex b//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex
index 472dc689c72f800bb66f395ea9fd81520e4eabe6..30c16f3df9251e5313fea635f05f1b1e1e9c1028
--- a//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex
+++ b//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex
@@ -911,7 +911,7 @@
         original.
   \item[(I3)] A \emph{sheaf-semantic transfer principle}:
         the lemma that satisfaction in the standard model
-        transfers along geometric morphisms of (∞,1)-toposes,
+        transfers along geometric morphisms of $(\infty,1)$-toposes,
         in particular along the morphism connecting the
         classical and HoTT semantics.
   \item[(I4)] The \emph{cubical analytic continuation library}:
@@ -1052,13 +1052,13 @@
 A downstream paper citing Theorem~A should write:
 
 \begin{quote}
-\emph{By
-\textnormal{\verb|InfraComparisonLemmas.TheoremA_forward|}
+\emph{By}
+\texttt{InfraComparisonLemmas.TheoremA\_forward}
 (Theorem~A of \cite{infra-comparison-lemmas-2026}),
 applied to the proxy interpretation
-\textnormal{\verb|proxyInterpretation|}, the field-language
+\texttt{proxyInterpretation}, the field-language
 statement $\varphi$ transfers from the classical
-$(\mathbb{C}, +, \times)$ to the cubical $(\mathbb{C}_c, +, \times)$.}
+$(\mathbb{C}, +, \times)$ to the cubical $(\mathbb{C}_c, +, \times)$.
 \end{quote}
 
 This phrasing pins down: (a)~the named theorem,
@@ -1137,8 +1137,8 @@
         and existence of elementary substructures.
   \item \verb|FirstOrder.Language.Substructure| --- the
         substructure lattice.
-  \item \verb|FirstOrder.Language.exists_elementary_
-        substructure_card_eq| --- downward Löwenheim--Skolem.
+  \item \texttt{FirstOrder.Language.exists\_elementary\_substructure\_card\_eq}
+        --- downward Löwenheim--Skolem.
 \end{itemize}
 
 We do \emph{not} use the full Mathlib first-order
@@ -1187,7 +1187,7 @@
 by HoTT path equivalence. The univalence boundary theorem of
 that paper provides the categorical-structural backdrop for
 our \verb|InterpretationFunctor| type class: $I$ should be
-thought of as a (∞,1)-functor between the (∞,1)-toposes
+thought of as a $(\infty,1)$-functor between the $(\infty,1)$-toposes
 underlying ZFC and HoTT, satisfying the bi-interpretation in
 the appropriate fragment.
 

exec
/usr/local/bin/zsh -lc 'cp papers/latex/infra-comparison-lemmas.tex /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-testverbline.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
diff --git a//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex b//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex
index 472dc689c72f800bb66f395ea9fd81520e4eabe6..30c16f3df9251e5313fea635f05f1b1e1e9c1028
--- a//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex
+++ b//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex
@@ -911,7 +911,7 @@
         original.
   \item[(I3)] A \emph{sheaf-semantic transfer principle}:
         the lemma that satisfaction in the standard model
-        transfers along geometric morphisms of (∞,1)-toposes,
+        transfers along geometric morphisms of $(\infty,1)$-toposes,
         in particular along the morphism connecting the
         classical and HoTT semantics.
   \item[(I4)] The \emph{cubical analytic continuation library}:
@@ -1052,13 +1052,13 @@
 A downstream paper citing Theorem~A should write:
 
 \begin{quote}
-\emph{By
-\textnormal{\verb|InfraComparisonLemmas.TheoremA_forward|}
+\emph{By}
+\texttt{InfraComparisonLemmas.TheoremA\_forward}
 (Theorem~A of \cite{infra-comparison-lemmas-2026}),
 applied to the proxy interpretation
-\textnormal{\verb|proxyInterpretation|}, the field-language
+\texttt{proxyInterpretation}, the field-language
 statement $\varphi$ transfers from the classical
-$(\mathbb{C}, +, \times)$ to the cubical $(\mathbb{C}_c, +, \times)$.}
+$(\mathbb{C}, +, \times)$ to the cubical $(\mathbb{C}_c, +, \times)$.
 \end{quote}
 
 This phrasing pins down: (a)~the named theorem,
@@ -1137,8 +1137,8 @@
         and existence of elementary substructures.
   \item \verb|FirstOrder.Language.Substructure| --- the
         substructure lattice.
-  \item \verb|FirstOrder.Language.exists_elementary_
-        substructure_card_eq| --- downward Löwenheim--Skolem.
+  \item \texttt{FirstOrder.Language.exists\_elementary\_substructure\_card\_eq}
+        --- downward Löwenheim--Skolem.
 \end{itemize}
 
 We do \emph{not} use the full Mathlib first-order
@@ -1187,7 +1187,7 @@
 by HoTT path equivalence. The univalence boundary theorem of
 that paper provides the categorical-structural backdrop for
 our \verb|InterpretationFunctor| type class: $I$ should be
-thought of as a (∞,1)-functor between the (∞,1)-toposes
+thought of as a $(\infty,1)$-functor between the $(\infty,1)$-toposes
 underlying ZFC and HoTT, satisfying the bi-interpretation in
 the appropriate fragment.
 

apply patch
patch: completed
/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-testverbline.tex
diff --git a//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex b//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex
index 472dc689c72f800bb66f395ea9fd81520e4eabe6..30c16f3df9251e5313fea635f05f1b1e1e9c1028
--- a//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex
+++ b//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex
@@ -911,7 +911,7 @@
         original.
   \item[(I3)] A \emph{sheaf-semantic transfer principle}:
         the lemma that satisfaction in the standard model
-        transfers along geometric morphisms of (∞,1)-toposes,
+        transfers along geometric morphisms of $(\infty,1)$-toposes,
         in particular along the morphism connecting the
         classical and HoTT semantics.
   \item[(I4)] The \emph{cubical analytic continuation library}:
@@ -1052,13 +1052,13 @@
 A downstream paper citing Theorem~A should write:
 
 \begin{quote}
-\emph{By
-\textnormal{\verb|InfraComparisonLemmas.TheoremA_forward|}
+\emph{By}
+\texttt{InfraComparisonLemmas.TheoremA\_forward}
 (Theorem~A of \cite{infra-comparison-lemmas-2026}),
 applied to the proxy interpretation
-\textnormal{\verb|proxyInterpretation|}, the field-language
+\texttt{proxyInterpretation}, the field-language
 statement $\varphi$ transfers from the classical
-$(\mathbb{C}, +, \times)$ to the cubical $(\mathbb{C}_c, +, \times)$.}
+$(\mathbb{C}, +, \times)$ to the cubical $(\mathbb{C}_c, +, \times)$.
 \end{quote}
 
 This phrasing pins down: (a)~the named theorem,
@@ -1137,8 +1137,8 @@
         and existence of elementary substructures.
   \item \verb|FirstOrder.Language.Substructure| --- the
         substructure lattice.
-  \item \verb|FirstOrder.Language.exists_elementary_
-        substructure_card_eq| --- downward Löwenheim--Skolem.
+  \item \texttt{FirstOrder.Language.exists\_elementary\_substructure\_card\_eq}
+        --- downward Löwenheim--Skolem.
 \end{itemize}
 
 We do \emph{not} use the full Mathlib first-order
@@ -1187,7 +1187,7 @@
 by HoTT path equivalence. The univalence boundary theorem of
 that paper provides the categorical-structural backdrop for
 our \verb|InterpretationFunctor| type class: $I$ should be
-thought of as a (∞,1)-functor between the (∞,1)-toposes
+thought of as a $(\infty,1)$-functor between the $(\infty,1)$-toposes
 underlying ZFC and HoTT, satisfying the bi-interpretation in
 the appropriate fragment.
 
diff --git a//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-testverbline.tex b//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-testverbline.tex
index 472dc689c72f800bb66f395ea9fd81520e4eabe6..3e80c81a0193e3cb280c8be2821c5bcb7127437b
--- a//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-testverbline.tex
+++ b//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-testverbline.tex
@@ -911,7 +911,7 @@
         original.
   \item[(I3)] A \emph{sheaf-semantic transfer principle}:
         the lemma that satisfaction in the standard model
-        transfers along geometric morphisms of (∞,1)-toposes,
+        transfers along geometric morphisms of $(\infty,1)$-toposes,
         in particular along the morphism connecting the
         classical and HoTT semantics.
   \item[(I4)] The \emph{cubical analytic continuation library}:
@@ -1052,13 +1052,13 @@
 A downstream paper citing Theorem~A should write:
 
 \begin{quote}
-\emph{By
-\textnormal{\verb|InfraComparisonLemmas.TheoremA_forward|}
+\emph{By}
+\verb|InfraComparisonLemmas.TheoremA_forward|
 (Theorem~A of \cite{infra-comparison-lemmas-2026}),
 applied to the proxy interpretation
-\textnormal{\verb|proxyInterpretation|}, the field-language
+\verb|proxyInterpretation|, the field-language
 statement $\varphi$ transfers from the classical
-$(\mathbb{C}, +, \times)$ to the cubical $(\mathbb{C}_c, +, \times)$.}
+$(\mathbb{C}, +, \times)$ to the cubical $(\mathbb{C}_c, +, \times)$.
 \end{quote}
 
 This phrasing pins down: (a)~the named theorem,
@@ -1187,7 +1187,7 @@
 by HoTT path equivalence. The univalence boundary theorem of
 that paper provides the categorical-structural backdrop for
 our \verb|InterpretationFunctor| type class: $I$ should be
-thought of as a (∞,1)-functor between the (∞,1)-toposes
+thought of as a $(\infty,1)$-functor between the $(\infty,1)$-toposes
 underlying ZFC and HoTT, satisfying the bi-interpretation in
 the appropriate fragment.
 

diff --git a//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex b//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex
index 472dc689c72f800bb66f395ea9fd81520e4eabe6..30c16f3df9251e5313fea635f05f1b1e1e9c1028
--- a//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex
+++ b//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex
@@ -911,7 +911,7 @@
         original.
   \item[(I3)] A \emph{sheaf-semantic transfer principle}:
         the lemma that satisfaction in the standard model
-        transfers along geometric morphisms of (∞,1)-toposes,
+        transfers along geometric morphisms of $(\infty,1)$-toposes,
         in particular along the morphism connecting the
         classical and HoTT semantics.
   \item[(I4)] The \emph{cubical analytic continuation library}:
@@ -1052,13 +1052,13 @@
 A downstream paper citing Theorem~A should write:
 
 \begin{quote}
-\emph{By
-\textnormal{\verb|InfraComparisonLemmas.TheoremA_forward|}
+\emph{By}
+\texttt{InfraComparisonLemmas.TheoremA\_forward}
 (Theorem~A of \cite{infra-comparison-lemmas-2026}),
 applied to the proxy interpretation
-\textnormal{\verb|proxyInterpretation|}, the field-language
+\texttt{proxyInterpretation}, the field-language
 statement $\varphi$ transfers from the classical
-$(\mathbb{C}, +, \times)$ to the cubical $(\mathbb{C}_c, +, \times)$.}
+$(\mathbb{C}, +, \times)$ to the cubical $(\mathbb{C}_c, +, \times)$.
 \end{quote}
 
 This phrasing pins down: (a)~the named theorem,
@@ -1137,8 +1137,8 @@
         and existence of elementary substructures.
   \item \verb|FirstOrder.Language.Substructure| --- the
         substructure lattice.
-  \item \verb|FirstOrder.Language.exists_elementary_
-        substructure_card_eq| --- downward Löwenheim--Skolem.
+  \item \texttt{FirstOrder.Language.exists\_elementary\_substructure\_card\_eq}
+        --- downward Löwenheim--Skolem.
 \end{itemize}
 
 We do \emph{not} use the full Mathlib first-order
@@ -1187,7 +1187,7 @@
 by HoTT path equivalence. The univalence boundary theorem of
 that paper provides the categorical-structural backdrop for
 our \verb|InterpretationFunctor| type class: $I$ should be
-thought of as a (∞,1)-functor between the (∞,1)-toposes
+thought of as a $(\infty,1)$-functor between the $(\infty,1)$-toposes
 underlying ZFC and HoTT, satisfying the bi-interpretation in
 the appropriate fragment.
 
diff --git a//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-testverbline.tex b//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-testverbline.tex
index 472dc689c72f800bb66f395ea9fd81520e4eabe6..3e80c81a0193e3cb280c8be2821c5bcb7127437b
--- a//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-testverbline.tex
+++ b//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-testverbline.tex
@@ -911,7 +911,7 @@
         original.
   \item[(I3)] A \emph{sheaf-semantic transfer principle}:
         the lemma that satisfaction in the standard model
-        transfers along geometric morphisms of (∞,1)-toposes,
+        transfers along geometric morphisms of $(\infty,1)$-toposes,
         in particular along the morphism connecting the
         classical and HoTT semantics.
   \item[(I4)] The \emph{cubical analytic continuation library}:
@@ -1052,13 +1052,13 @@
 A downstream paper citing Theorem~A should write:
 
 \begin{quote}
-\emph{By
-\textnormal{\verb|InfraComparisonLemmas.TheoremA_forward|}
+\emph{By}
+\verb|InfraComparisonLemmas.TheoremA_forward|
 (Theorem~A of \cite{infra-comparison-lemmas-2026}),
 applied to the proxy interpretation
-\textnormal{\verb|proxyInterpretation|}, the field-language
+\verb|proxyInterpretation|, the field-language
 statement $\varphi$ transfers from the classical
-$(\mathbb{C}, +, \times)$ to the cubical $(\mathbb{C}_c, +, \times)$.}
+$(\mathbb{C}, +, \times)$ to the cubical $(\mathbb{C}_c, +, \times)$.
 \end{quote}
 
 This phrasing pins down: (a)~the named theorem,
@@ -1187,7 +1187,7 @@
 by HoTT path equivalence. The univalence boundary theorem of
 that paper provides the categorical-structural backdrop for
 our \verb|InterpretationFunctor| type class: $I$ should be
-thought of as a (∞,1)-functor between the (∞,1)-toposes
+thought of as a $(\infty,1)$-functor between the $(\infty,1)$-toposes
 underlying ZFC and HoTT, satisfying the bi-interpretation in
 the appropriate fragment.
 

exec
/usr/local/bin/zsh -lc "latexmk -C -outdir=/tmp/infra-comparison-lemmas-review /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-testverbline.tex >/dev/null 2>&1; latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=/tmp/infra-comparison-lemmas-review /tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-testverbline.tex 2>&1 | rg -n '("'^!|LaTeX Error|testverbline'"\\.tex:|Overfull|Underfull|Warning: "'`h|undefined|Fatal)'"'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
diff --git a//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex b//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex
index 472dc689c72f800bb66f395ea9fd81520e4eabe6..30c16f3df9251e5313fea635f05f1b1e1e9c1028
--- a//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex
+++ b//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex
@@ -911,7 +911,7 @@
         original.
   \item[(I3)] A \emph{sheaf-semantic transfer principle}:
         the lemma that satisfaction in the standard model
-        transfers along geometric morphisms of (∞,1)-toposes,
+        transfers along geometric morphisms of $(\infty,1)$-toposes,
         in particular along the morphism connecting the
         classical and HoTT semantics.
   \item[(I4)] The \emph{cubical analytic continuation library}:
@@ -1052,13 +1052,13 @@
 A downstream paper citing Theorem~A should write:
 
 \begin{quote}
-\emph{By
-\textnormal{\verb|InfraComparisonLemmas.TheoremA_forward|}
+\emph{By}
+\texttt{InfraComparisonLemmas.TheoremA\_forward}
 (Theorem~A of \cite{infra-comparison-lemmas-2026}),
 applied to the proxy interpretation
-\textnormal{\verb|proxyInterpretation|}, the field-language
+\texttt{proxyInterpretation}, the field-language
 statement $\varphi$ transfers from the classical
-$(\mathbb{C}, +, \times)$ to the cubical $(\mathbb{C}_c, +, \times)$.}
+$(\mathbb{C}, +, \times)$ to the cubical $(\mathbb{C}_c, +, \times)$.
 \end{quote}
 
 This phrasing pins down: (a)~the named theorem,
@@ -1137,8 +1137,8 @@
         and existence of elementary substructures.
   \item \verb|FirstOrder.Language.Substructure| --- the
         substructure lattice.
-  \item \verb|FirstOrder.Language.exists_elementary_
-        substructure_card_eq| --- downward Löwenheim--Skolem.
+  \item \texttt{FirstOrder.Language.exists\_elementary\_substructure\_card\_eq}
+        --- downward Löwenheim--Skolem.
 \end{itemize}
 
 We do \emph{not} use the full Mathlib first-order
@@ -1187,7 +1187,7 @@
 by HoTT path equivalence. The univalence boundary theorem of
 that paper provides the categorical-structural backdrop for
 our \verb|InterpretationFunctor| type class: $I$ should be
-thought of as a (∞,1)-functor between the (∞,1)-toposes
+thought of as a $(\infty,1)$-functor between the $(\infty,1)$-toposes
 underlying ZFC and HoTT, satisfying the bi-interpretation in
 the appropriate fragment.
 
diff --git a//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-testverbline.tex b//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-testverbline.tex
index 472dc689c72f800bb66f395ea9fd81520e4eabe6..3e80c81a0193e3cb280c8be2821c5bcb7127437b
--- a//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-testverbline.tex
+++ b//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-testverbline.tex
@@ -911,7 +911,7 @@
         original.
   \item[(I3)] A \emph{sheaf-semantic transfer principle}:
         the lemma that satisfaction in the standard model
-        transfers along geometric morphisms of (∞,1)-toposes,
+        transfers along geometric morphisms of $(\infty,1)$-toposes,
         in particular along the morphism connecting the
         classical and HoTT semantics.
   \item[(I4)] The \emph{cubical analytic continuation library}:
@@ -1052,13 +1052,13 @@
 A downstream paper citing Theorem~A should write:
 
 \begin{quote}
-\emph{By
-\textnormal{\verb|InfraComparisonLemmas.TheoremA_forward|}
+\emph{By}
+\verb|InfraComparisonLemmas.TheoremA_forward|
 (Theorem~A of \cite{infra-comparison-lemmas-2026}),
 applied to the proxy interpretation
-\textnormal{\verb|proxyInterpretation|}, the field-language
+\verb|proxyInterpretation|, the field-language
 statement $\varphi$ transfers from the classical
-$(\mathbb{C}, +, \times)$ to the cubical $(\mathbb{C}_c, +, \times)$.}
+$(\mathbb{C}, +, \times)$ to the cubical $(\mathbb{C}_c, +, \times)$.
 \end{quote}
 
 This phrasing pins down: (a)~the named theorem,
@@ -1187,7 +1187,7 @@
 by HoTT path equivalence. The univalence boundary theorem of
 that paper provides the categorical-structural backdrop for
 our \verb|InterpretationFunctor| type class: $I$ should be
-thought of as a (∞,1)-functor between the (∞,1)-toposes
+thought of as a $(\infty,1)$-functor between the $(\infty,1)$-toposes
 underlying ZFC and HoTT, satisfying the bi-interpretation in
 the appropriate fragment.
 

 succeeded in 606ms:
224:Overfull \hbox (116.75839pt too wide) in paragraph at lines 127--137
231:LaTeX Warning: Citation `nlab-open-problems' on page 2 undefined on input line 
235:Overfull \hbox (284.79768pt too wide) in paragraph at lines 183--187
242:Overfull \hbox (9.1494pt too wide) in paragraph at lines 220--226
246:Overfull \hbox (26.28142pt too wide) in paragraph at lines 251--255
251:LaTeX Warning: Reference `sec:reverse' on page 1 undefined on input line 276.
254:LaTeX Warning: Reference `sec:framework' on page 1 undefined on input line 281.
258:LaTeX Warning: Reference `sec:thmA' on page 1 undefined on input line 284.
261:LaTeX Warning: Reference `sec:corollaries' on page 1 undefined on input line 28
265:LaTeX Warning: Reference `sec:lean-library' on page 1 undefined on input line 2
269:LaTeX Warning: Reference `sec:reverse' on page 1 undefined on input line 291.
272:LaTeX Warning: Reference `sec:contract' on page 1 undefined on input line 293.
275:LaTeX Warning: Reference `sec:haskell' on page 1 undefined on input line 295.
278:LaTeX Warning: Reference `sec:related' on page 1 undefined on input line 297.
281:LaTeX Warning: Reference `sec:results' on page 1 undefined on input line 300.
284:LaTeX Warning: Reference `sec:discussion' on page 1 undefined on input line 301
301:LaTeX Warning: Reference `sec:thmB' on page 1 undefined on input line 328.
304:LaTeX Warning: Reference `def:IF-class' on page 1 undefined on input line 338.
308:LaTeX Warning: Reference `def:IF-class' on page 1 undefined on input line 468.
311:LaTeX Warning: Reference `def:IF-class' on page 1 undefined on input line 489.
314:LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 490.
318:Overfull \hbox (50.6937pt too wide) in paragraph at lines 486--494
323:Overfull \hbox (1.83148pt too wide) in paragraph at lines 504--513
328:LaTeX Warning: Reference `prop:struct-induction' on page 1 undefined on input l
332:LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 519.
337:LaTeX Warning: Reference `prop:struct-induction' on page 1 undefined on input l
341:LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 588.
345:LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 593.
353:LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 595.
357:LaTeX Warning: Reference `prop:struct-induction' on page 1 undefined on input l
361:LaTeX Warning: Reference `prop:struct-induction' on page 1 undefined on input l
365:LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 605.
369:LaTeX Warning: Citation `etcs-izf-folds' on page 7 undefined on input line 615.
386:LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 646.
390:LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 683.
394:LaTeX Warning: Reference `def:IF-class' on page 1 undefined on input line 687.
397:LaTeX Warning: Reference `cor:polynomial' on page 1 undefined on input line 695
402:LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 710.
418:LaTeX Warning: Reference `rem:diaconescu' on page 1 undefined on input line 737
422:LaTeX Warning: Reference `cor:rh-substatements' on page 1 undefined on input li
426:LaTeX Warning: Citation `diaconescu1975axiom' on page 9 undefined on input line
430:LaTeX Warning: Reference `sec:contract' on page 1 undefined on input line 757.
434:LaTeX Warning: Reference `cor:polynomial' on page 1 undefined on input line 820
438:LaTeX Warning: Reference `cor:field-axioms' on page 1 undefined on input line 8
442:LaTeX Warning: Reference `cor:rh-substatements' on page 1 undefined on input li
446:Overfull \hbox (1.95705pt too wide) in paragraph at lines 869--882
450:Overfull \hbox (14.59264pt too wide) in paragraph at lines 869--882
455:Overfull \hbox (116.8987pt too wide) in paragraph at lines 883--894
460:Overfull \hbox (31.59317pt too wide) in paragraph at lines 917--920
465:LaTeX Warning: Citation `mathlib-modeltheory-skolem' on page 12 undefined on in
469:LaTeX Warning: Citation `herbelin-ilik-2024' on page 12 undefined on input line
473:Overfull \hbox (55.08128pt too wide) in paragraph at lines 927--937
477:LaTeX Warning: Citation `herbelin-ilik-2024' on page 12 undefined on input line
481:LaTeX Warning: Citation `forssell-awodey-henkin' on page 12 undefined on input 
485:LaTeX Warning: Citation `nlab-open-problems' on page 12 undefined on input line
490:LaTeX Warning: Reference `rem:diaconescu' on page 1 undefined on input line 100
495:LaTeX Warning: Citation `infra-comparison-lemmas-2026' on page 14 undefined on 
499:LaTeX Warning: Citation `vol3-comparison-hs' on page 14 undefined on input line
504:LaTeX Warning: Citation `mathlib-modeltheory-skolem' on page 15 undefined on in
508:/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-testverbline.tex:11
509:40: LaTeX Error: \verb ended by end of line.
517:/tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-testverbline.tex:11
518:40:  ==> Fatal error occurred, no output PDF file produced!
530:  Citation `nlab-open-problems' on page 2 undefined on input line 176
531:  Reference `sec:reverse' on page 1 undefined on input line 276
532:  Reference `sec:framework' on page 1 undefined on input line 281
533:  Reference `sec:framework' on page 1 undefined on input line 281
534:  Reference `sec:thmA' on page 1 undefined on input line 284
535:  Reference `sec:corollaries' on page 1 undefined on input line 286
536:  Reference `sec:lean-library' on page 1 undefined on input line 288

codex
Reviewed `papers/latex/infra-comparison-lemmas.tex` with `latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error`. Issues:

1. Lines 914 and 1190: raw Unicode `∞` causes pdfLaTeX fatal error. Use `$(\infty,1)$-toposes` / `$(\infty,1)$-functor`.
2. Lines 1055-1061: `\verb` is inside an `\emph{...}` argument, and the quote also contains math. After fixing line 914, this reaches a `Missing $ inserted` failure. Remove the outer `\emph{...}` or use `\itshape` in the quote, and replace the code names with safe text, e.g. `\texttt{InfraComparisonLemmas.TheoremA\_forward}`.
3. Lines 1140-1141: `\verb|...|` spans a physical line break; LaTeX errors with `\verb ended by end of line`. Keep it on one line, or use `\path{FirstOrder.Language.exists_elementary_substructure_card_eq}` with `\usepackage{xurl}`.
4. Line 597: `\verb|preserves_first_order|` is inside math mode, producing malformed output/overfull text. Write `\(\eta_{\mathrm{f.o.}}\) is the \verb|preserves_first_order| field`, or use `\mathtt{preserves\_first\_order}`.
5. Lines 306, 593, 623, 721: math and `\cref` in subsection titles produce `hyperref` PDF-string warnings. Add optional bookmark-safe titles or `\texorpdfstring`, e.g. `\subsection[\zeta-free RH substatements]{\texorpdfstring{$\zeta$}{zeta}-free RH substatements}`.
6. Lines 21 and 68: `everypage` is legacy on current LaTeX and warns that breakage may occur. Prefer the kernel hook, e.g. replace `\AddEverypageHook` with `\AddToHook{shipout/foreground}{...}` and drop `\usepackage{everypage}`.
7. Line 1200: `[h]` float specifier is changed to `[ht]`. Use `[htbp]` or `[!htbp]`.

Overfull/underfull box issues found after simulating the compile-blocking fixes:

8. Lines 127-137: overfull 116.8pt from long `\texttt{InterpretationFunctor...}` names. Break the sentence or display the two field names.
9. Lines 183-187: overfull 284.8pt from the long path in `\texttt{...}`. Use `\path{papers/oq3-foundational-comparison-theorem/paper.tex}` with `xurl`.
10. Lines 220-226: overfull 9.1pt from the split Lean path. Use `\path{lean/oq3-foundational-comparison-theorem/Comparison.lean}`.
11. Lines 251-255, 486-494, 504-513: overfull boxes from long code identifiers in list text. Move identifiers to displayed code or reflow the prose.
12. Lines 869-894 and 927-937: overfull boxes from long Mathlib module names. Put imports/modules in a `lstlisting`, `verbatim`, or `\path{...}` form.
13. Lines 917-920, 1225-1230, 1265-1272, 1388-1394: overfull boxes from long inline code/prose in list or paragraph text. Split sentences or move identifiers out of running text.
14. Lines 1421-1425, 1433-1438, 1474-1477, 1509-1515: underfull bibliography paragraphs, mostly URLs/paths and short entries. Add `\usepackage{xurl}` and use `\path{...}` for paths.

References/citations: I did not find a genuinely missing `\label` or `\bibitem`. The undefined-reference warnings are first-pass fallout because the original file stops at fatal compile errors before LaTeX can rerun.

VERDICT: NEEDS_FIX
diff --git a//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex b//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex
index 472dc689c72f800bb66f395ea9fd81520e4eabe6..30c16f3df9251e5313fea635f05f1b1e1e9c1028
--- a//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex
+++ b//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-patched.tex
@@ -911,7 +911,7 @@
         original.
   \item[(I3)] A \emph{sheaf-semantic transfer principle}:
         the lemma that satisfaction in the standard model
-        transfers along geometric morphisms of (∞,1)-toposes,
+        transfers along geometric morphisms of $(\infty,1)$-toposes,
         in particular along the morphism connecting the
         classical and HoTT semantics.
   \item[(I4)] The \emph{cubical analytic continuation library}:
@@ -1052,13 +1052,13 @@
 A downstream paper citing Theorem~A should write:
 
 \begin{quote}
-\emph{By
-\textnormal{\verb|InfraComparisonLemmas.TheoremA_forward|}
+\emph{By}
+\texttt{InfraComparisonLemmas.TheoremA\_forward}
 (Theorem~A of \cite{infra-comparison-lemmas-2026}),
 applied to the proxy interpretation
-\textnormal{\verb|proxyInterpretation|}, the field-language
+\texttt{proxyInterpretation}, the field-language
 statement $\varphi$ transfers from the classical
-$(\mathbb{C}, +, \times)$ to the cubical $(\mathbb{C}_c, +, \times)$.}
+$(\mathbb{C}, +, \times)$ to the cubical $(\mathbb{C}_c, +, \times)$.
 \end{quote}
 
 This phrasing pins down: (a)~the named theorem,
@@ -1137,8 +1137,8 @@
         and existence of elementary substructures.
   \item \verb|FirstOrder.Language.Substructure| --- the
         substructure lattice.
-  \item \verb|FirstOrder.Language.exists_elementary_
-        substructure_card_eq| --- downward Löwenheim--Skolem.
+  \item \texttt{FirstOrder.Language.exists\_elementary\_substructure\_card\_eq}
+        --- downward Löwenheim--Skolem.
 \end{itemize}
 
 We do \emph{not} use the full Mathlib first-order
@@ -1187,7 +1187,7 @@
 by HoTT path equivalence. The univalence boundary theorem of
 that paper provides the categorical-structural backdrop for
 our \verb|InterpretationFunctor| type class: $I$ should be
-thought of as a (∞,1)-functor between the (∞,1)-toposes
+thought of as a $(\infty,1)$-functor between the $(\infty,1)$-toposes
 underlying ZFC and HoTT, satisfying the bi-interpretation in
 the appropriate fragment.
 
diff --git a//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-testverbline.tex b//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-testverbline.tex
index 472dc689c72f800bb66f395ea9fd81520e4eabe6..3e80c81a0193e3cb280c8be2821c5bcb7127437b
--- a//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-testverbline.tex
+++ b//tmp/infra-comparison-lemmas-review/infra-comparison-lemmas-testverbline.tex
@@ -911,7 +911,7 @@
         original.
   \item[(I3)] A \emph{sheaf-semantic transfer principle}:
         the lemma that satisfaction in the standard model
-        transfers along geometric morphisms of (∞,1)-toposes,
+        transfers along geometric morphisms of $(\infty,1)$-toposes,
         in particular along the morphism connecting the
         classical and HoTT semantics.
   \item[(I4)] The \emph{cubical analytic continuation library}:
@@ -1052,13 +1052,13 @@
 A downstream paper citing Theorem~A should write:
 
 \begin{quote}
-\emph{By
-\textnormal{\verb|InfraComparisonLemmas.TheoremA_forward|}
+\emph{By}
+\verb|InfraComparisonLemmas.TheoremA_forward|
 (Theorem~A of \cite{infra-comparison-lemmas-2026}),
 applied to the proxy interpretation
-\textnormal{\verb|proxyInterpretation|}, the field-language
+\verb|proxyInterpretation|, the field-language
 statement $\varphi$ transfers from the classical
-$(\mathbb{C}, +, \times)$ to the cubical $(\mathbb{C}_c, +, \times)$.}
+$(\mathbb{C}, +, \times)$ to the cubical $(\mathbb{C}_c, +, \times)$.
 \end{quote}
 
 This phrasing pins down: (a)~the named theorem,
@@ -1187,7 +1187,7 @@
 by HoTT path equivalence. The univalence boundary theorem of
 that paper provides the categorical-structural backdrop for
 our \verb|InterpretationFunctor| type class: $I$ should be
-thought of as a (∞,1)-functor between the (∞,1)-toposes
+thought of as a $(\infty,1)$-functor between the $(\infty,1)$-toposes
 underlying ZFC and HoTT, satisfying the bi-interpretation in
 the appropriate fragment.
 

2026-05-06T03:09:16.092686Z ERROR codex_core::session: failed to record rollout items: thread 019dfb3e-fbde-7683-b804-a0a5ea60485d not found
tokens used
129,865
Reviewed `papers/latex/infra-comparison-lemmas.tex` with `latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error`. Issues:

1. Lines 914 and 1190: raw Unicode `∞` causes pdfLaTeX fatal error. Use `$(\infty,1)$-toposes` / `$(\infty,1)$-functor`.
2. Lines 1055-1061: `\verb` is inside an `\emph{...}` argument, and the quote also contains math. After fixing line 914, this reaches a `Missing $ inserted` failure. Remove the outer `\emph{...}` or use `\itshape` in the quote, and replace the code names with safe text, e.g. `\texttt{InfraComparisonLemmas.TheoremA\_forward}`.
3. Lines 1140-1141: `\verb|...|` spans a physical line break; LaTeX errors with `\verb ended by end of line`. Keep it on one line, or use `\path{FirstOrder.Language.exists_elementary_substructure_card_eq}` with `\usepackage{xurl}`.
4. Line 597: `\verb|preserves_first_order|` is inside math mode, producing malformed output/overfull text. Write `\(\eta_{\mathrm{f.o.}}\) is the \verb|preserves_first_order| field`, or use `\mathtt{preserves\_first\_order}`.
5. Lines 306, 593, 623, 721: math and `\cref` in subsection titles produce `hyperref` PDF-string warnings. Add optional bookmark-safe titles or `\texorpdfstring`, e.g. `\subsection[\zeta-free RH substatements]{\texorpdfstring{$\zeta$}{zeta}-free RH substatements}`.
6. Lines 21 and 68: `everypage` is legacy on current LaTeX and warns that breakage may occur. Prefer the kernel hook, e.g. replace `\AddEverypageHook` with `\AddToHook{shipout/foreground}{...}` and drop `\usepackage{everypage}`.
7. Line 1200: `[h]` float specifier is changed to `[ht]`. Use `[htbp]` or `[!htbp]`.

Overfull/underfull box issues found after simulating the compile-blocking fixes:

8. Lines 127-137: overfull 116.8pt from long `\texttt{InterpretationFunctor...}` names. Break the sentence or display the two field names.
9. Lines 183-187: overfull 284.8pt from the long path in `\texttt{...}`. Use `\path{papers/oq3-foundational-comparison-theorem/paper.tex}` with `xurl`.
10. Lines 220-226: overfull 9.1pt from the split Lean path. Use `\path{lean/oq3-foundational-comparison-theorem/Comparison.lean}`.
11. Lines 251-255, 486-494, 504-513: overfull boxes from long code identifiers in list text. Move identifiers to displayed code or reflow the prose.
12. Lines 869-894 and 927-937: overfull boxes from long Mathlib module names. Put imports/modules in a `lstlisting`, `verbatim`, or `\path{...}` form.
13. Lines 917-920, 1225-1230, 1265-1272, 1388-1394: overfull boxes from long inline code/prose in list or paragraph text. Split sentences or move identifiers out of running text.
14. Lines 1421-1425, 1433-1438, 1474-1477, 1509-1515: underfull bibliography paragraphs, mostly URLs/paths and short entries. Add `\usepackage{xurl}` and use `\path{...}` for paths.

References/citations: I did not find a genuinely missing `\label` or `\bibitem`. The undefined-reference warnings are first-pass fallout because the original file stops at fatal compile errors before LaTeX can rerun.

VERDICT: NEEDS_FIX
