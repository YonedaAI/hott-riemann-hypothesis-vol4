---
reviewer: codex (OpenAI)
type: formatting
paper: infra-comparison-lemmas
round: 3
date: 2026-05-06T03:17:56Z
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
session id: 019dfb4a-cf51-77a3-878b-c4139756903f
--------
user
Review papers/latex/infra-comparison-lemmas.tex for LaTeX formatting issues: compilation errors, missing packages, broken references, inconsistent styling, overfull/underfull boxes, spacing problems. List all issues with line numbers and concrete fixes. End your response with a VERDICT line — exactly one of: VERDICT: PASS (no issues remain) or VERDICT: NEEDS_FIX (issues listed above must be fixed).
codex
I’ll inspect the target TeX file and the local build context, then verify references/package assumptions against the surrounding project before listing only concrete formatting/build issues.
exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/infra-comparison-lemmas.tex | sed -n '1,260p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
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
    20	% GrokRxiv sidebar (uses kernel shipout hook on modern LaTeX)
    21	\usepackage{xcolor}
    22	
    23	% List customization
    24	\usepackage{enumitem}
    25	
    26	% URL/path breaking for long identifiers and bibliography URLs
    27	\usepackage{xurl}
    28	
    29	% Listings for Lean snippets
    30	\usepackage{listings}
    31	\lstdefinelanguage{Lean}{
    32	  morekeywords={theorem,lemma,def,structure,class,instance,inductive,
    33	    coinductive,abbrev,namespace,end,open,import,variable,variables,
    34	    section,let,fun,match,with,where,by,do,if,then,else,have,
    35	    show,exact,intro,intros,apply,refine,calc,rw,simp,sorry,axiom,
    36	    Type,Prop,Sort,True,False,Iff,not,and,or,forall,exists},
    37	  sensitive=true,
    38	  morecomment=[l]{--},
    39	  morecomment=[s]{/-}{-/},
    40	  morestring=[b]"
    41	}
    42	\lstset{
    43	  basicstyle=\ttfamily\small,
    44	  keywordstyle=\bfseries\color{blue!60!black},
    45	  commentstyle=\itshape\color{green!50!black},
    46	  stringstyle=\color{red!60!black},
    47	  showstringspaces=false,
    48	  breaklines=true,
    49	  frame=single,
    50	  framerule=0.3pt,
    51	  framesep=4pt,
    52	  xleftmargin=8pt,
    53	  xrightmargin=4pt
    54	}
    55	
    56	% Theorem environments
    57	\newtheorem{theorem}{Theorem}[section]
    58	\newtheorem{proposition}[theorem]{Proposition}
    59	\newtheorem{lemma}[theorem]{Lemma}
    60	\newtheorem{corollary}[theorem]{Corollary}
    61	\theoremstyle{definition}
    62	\newtheorem{definition}[theorem]{Definition}
    63	\newtheorem{example}[theorem]{Example}
    64	\theoremstyle{remark}
    65	\newtheorem{remark}[theorem]{Remark}
    66	\newtheorem{conjecture}[theorem]{Conjecture}
    67	
    68	% GrokRxiv sidebar
    69	\definecolor{grokgray}{RGB}{110,110,110}
    70	\AddToHook{shipout/background}{%
    71	  \ifnum\value{page}=1
    72	    \begin{tikzpicture}[remember picture, overlay]
    73	      \node[
    74	        rotate=90,
    75	        anchor=south,
    76	        font=\Large\sffamily\bfseries\color{grokgray},
    77	        inner sep=0pt
    78	      ] at ([xshift=38pt, yshift=0.52\paperheight]current page.south west)
    79	      {GrokRxiv:2026.05.infra-comparison-lemmas\quad
    80	       [\,math.LO\,]\quad
    81	       05 May 2026};
    82	    \end{tikzpicture}
    83	  \fi
    84	}
    85	
    86	\title{Cross-Cutting Infrastructure III \\
    87	       The Comparison Lemma Library: \\
    88	       From Theorem A to a Stable Citation API}
    89	
    90	\author{Matthew Long \\
    91	\textit{The YonedaAI Collaboration} \\
    92	\textit{YonedaAI Research Collective} \\
    93	Chicago, IL \\
    94	\texttt{research@yonedaai.com} $\cdot$ \url{https://yonedaai.com}}
    95	
    96	\date{05 May 2026}
    97	
    98	\begin{document}
    99	\maketitle
   100	
   101	\begin{abstract}
   102	This paper is the third of Volume IV's three cross-cutting
   103	infrastructure deliverables for the HoTT--Riemann Hypothesis
   104	programme. Volume III's foundational comparison paper proved
   105	\emph{Theorem A} --- the forward direction of a ZFC$\leftrightarrow$HoTT
   106	transfer principle for $\zeta$-free first-order field-language
   107	sentences --- at the HoTT-informal level, with a single
   108	codex-repaired tautology in the accompanying Lean stub. The
   109	remainder of Volume III sat on top of this result without ever
   110	formalising it: the OQ1 paper cites Theorem~A as background
   111	context, the OQ5 paper does the same in its Section~7, but
   112	neither downstream paper actually depends on a machine-checked
   113	artefact, because no machine-checked artefact exists.
   114	
   115	Volume~IV's remit is to fix that. We construct
   116	\texttt{InfraComparisonLemmas.lean}, a Lean~4 / Mathlib library
   117	that exposes Theorem~A and a small family of corollaries as
   118	named theorems behind a stable interface, so that the OQ1 and
   119	OQ5 Volume~IV papers can write \emph{``by Theorem~A''} and have
   120	that phrase resolve to a real \verb|theorem| declaration. The
   121	library is parameterised over an
   122	\emph{interpretation functor}
   123	$I : \mathrm{ZFCStruct} \to \mathrm{HoTTStruct}$, exposed
   124	abstractly as a Lean type class so that any concrete choice
   125	(the proxy identity-on-Mathlib-types interpretation, or a
   126	future genuinely cubical one) plugs in without changing the
   127	downstream citation API.
   128	
   129	We prove the forward direction in full inside Lean, modulo
   130	two explicit axioms exposed as fields of the
   131	\texttt{InterpretationFunctor} type class
   132	(\texttt{preserves\_field\_axioms} and
   133	\texttt{preserves\_first\_order}), each of which is
   134	discharged by \verb|rfl| in the proxy interpretation but is
   135	left as a hypothesis on every external citation. The reverse
   136	direction --- Volume~III's Conjecture~C --- requires constructive
   137	model theory, internal Henkin completeness, sheaf-semantic
   138	transfer, and a non-trivial cubical analytic continuation
   139	library; we explicitly defer it to Volume~V and document
   140	exactly which infrastructure must be built to attempt it.
   141	
   142	The deliverable is a library \texttt{InfraComparisonLemmas} that
   143	exposes nine named theorems on a stable interface; an interface
   144	contract specifying what \emph{``by Theorem~A''} means for
   145	downstream citations; and a Haskell prototype, ported from
   146	Volume~III's \texttt{Comparison.hs}, that exercises the same
   147	interface on a finite-domain test suite.
   148	\end{abstract}
   149	
   150	\tableofcontents
   151	\bigskip
   152	
   153	\section{Introduction}
   154	\label{sec:intro}
   155	
   156	\subsection{The role of infrastructure papers in Volume IV}
   157	
   158	Volume~IV of the HoTT--Riemann Hypothesis programme has six
   159	parallel research workstreams: three primary research
   160	targets (OQ1, OQ3, OQ5) and three cross-cutting infrastructure
   161	items (\texttt{infra-mathlib-cache}, \texttt{infra-cauchy-reals},
   162	and the present paper, \texttt{infra-comparison-lemmas}).
   163	The infrastructure papers exist because Volume~III revealed
   164	that a substantial fraction of the ``incomplete'' verdicts in
   165	its Lean verdict matrix (3 valid / 0 invalid / 29 incomplete)
   166	were not mathematical incompletenesses --- they were
   167	infrastructure failures: \texttt{lake build} blocked on Mathlib
   168	master clone, the \texttt{Cubical.HITs.CauchyReals} module
   169	unmerged upstream, and \texttt{Comparison.lean} containing a
   170	single \verb|trivial FE → FE| tautology in lieu of an
   171	actual transfer theorem.
   172	
   173	The present paper addresses the third of these. We do
   174	\emph{not} attempt to prove Volume~III's full Conjecture~C
   175	(reverse direction); we do \emph{not} attempt to remove the
   176	proxy nature of the interpretation functor; and we do
   177	\emph{not} attempt to settle the open problem about whether
   178	HoTT extended with the cumulative-hierarchy construction
   179	proves the same set-theoretic statements as ZFC (cf.
   180	\cite{nlab-open-problems}). What we do is far less ambitious
   181	and far more tractable: we lift Theorem~A from the paper into
   182	Lean, expose it as a named theorem behind an interface, and
   183	verify that downstream citations resolve.
   184	
   185	\subsection{Volume III's predecessor and its limitations}
   186	
   187	Volume~III's paper \emph{``A Foundational Comparison Theorem
   188	for $\zeta$ in HoTT and ZFC''}
   189	(\path{papers/oq3-foundational-comparison-theorem/paper.tex})
   190	proved four results:
   191	
   192	\begin{itemize}
   193	  \item \textbf{Theorem~A.} For every closed first-order
   194	        field-language formula $\varphi$ \emph{not mentioning}
   195	        $\zeta$, if HoTT proves $\varphi$ on
   196	        $(\mathbb{C}_c, +, \times)$ then ZFC proves $\varphi$
   197	        on $(\mathbb{C}, +, \times)$, and vice versa.
   198	        Proved at the HoTT-informal level via the
   199	        interpretation functor.
   200	
   201	  \item \textbf{Theorem~B.} For closed $\zeta$-aware formulas,
   202	        the same forward direction holds modulo the
   203	        \emph{definitional compatibility} hypothesis
   204	        $\mathrm{DC}_\zeta$, asserting that the HoTT-side
   205	        $\zeta_{\mathrm{HoTT}}$ agrees with the classical
   206	        $\zeta$ on the common domain $\mathbb{C} \setminus
   207	        \{1\}$ via the interpretation functor.
   208	
   209	  \item \textbf{Conjecture~C.} The reverse direction at the
   210	        $\zeta$-aware level. Open. Stated with an explicit
   211	        list (I1)--(I5) of required constructive
   212	        infrastructure: a Henkin model, internal
   213	        completeness, sheaf-semantic transfer, the cubical
   214	        analytic continuation library, and a LEM-detection
   215	        programme.
   216	
   217	  \item \textbf{Lemma~D.} The functional equation
   218	        $\zeta(s) = \chi(s)\,\zeta(1-s)$ as a concrete
   219	        witness: the forward direction is provable from
   220	        Theorem~B, the reverse is open and inherits the
   221	        Conjecture~C obstructions.
   222	\end{itemize}
   223	
   224	The Lean stub at
   225	\path{lean/oq3-foundational-comparison-theorem/Comparison.lean}
   226	stated all four results but proved nothing
   227	non-trivial. The codex \texttt{gpt-5.5 xhigh} review flagged the
   228	\verb|FE -> FE| body as a tautology and proposed the obvious
   229	repair, which Volume~III applied. The repaired file remained
   230	incapable of supporting downstream citations because:
   231	
   232	\begin{enumerate}
   233	  \item The carriers \verb|R_c| and \verb|C_c| were
   234	        \verb|abbrev| aliases for Mathlib's \verb|Real| and
   235	        \verb|Complex|. There was no \emph{interpretation
   236	        functor} as such; the ``proxy interpretation'' was
   237	        the identity, hard-coded.
   238	  \item There was no \verb|FieldFormula| type in any
   239	        non-trivial sense: the type was \verb|Prop|, the
   240	        forward direction was \verb|exact hHoTT|, and the
   241	        result type-checked but said nothing about field
   242	        languages.
   243	  \item There was no parameterisation: a downstream paper
   244	        wanting to plug in a different interpretation
   245	        (e.g.\ a real cubical-Cauchy-reals one once OQ1 lands)
   246	        would have had to fork the file rather than supply an
   247	        instance.
   248	\end{enumerate}
   249	
   250	\subsection{What this paper delivers}
   251	
   252	We replace the Volume~III stub with an honest Lean library
   253	\texttt{InfraComparisonLemmas.lean} that:
   254	
   255	\begin{enumerate}
   256	  \item \textbf{Defines} a Lean type class
   257	        \path{InterpretationFunctor} capturing the abstract
   258	        functor $I$ from ZFC-structures to HoTT-structures
   259	        of \cref{def:IF-class}.
   260	  \item \textbf{States} Theorem~A as a Lean theorem

exec
/usr/local/bin/zsh -lc 'rg --files' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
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
reviews/infra-comparison-lemmas-codex-review-round-3.md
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
reviews/oq1-cubical-zeta-codex-review-round-2.md
reviews/oq1-cubical-zeta-review-round-2.md
reviews/infra-mathlib-cache-codex-review-round-2.md
reviews/oq5-langlands-topos-review-round-2.md
reviews/oq5-langlands-topos-review-round-3.md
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
/usr/local/bin/zsh -lc "find . -maxdepth 3 -type f \\( -name '*.tex' -o -name '*.sty' -o -name 'latexmkrc' -o -name 'Makefile' \\) | sort" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
./papers/latex/infra-cauchy-reals.tex
./papers/latex/infra-comparison-lemmas.tex
./papers/latex/infra-mathlib-cache.tex
./papers/latex/oq1-cubical-zeta.tex
./papers/latex/oq3-directed-univalence.tex
./papers/latex/oq5-langlands-topos.tex

codex
The file has a standalone preamble, so I’m checking both source-level reference/package problems and actual LaTeX output diagnostics rather than relying on visual inspection alone.
exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/infra-comparison-lemmas.tex | sed -n '261,620p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   261	        \path{TheoremA_forward} parameterised over the type
   262	        class, with the field-axiom-preservation hypothesis
   263	        and the first-order-preservation hypothesis as
   264	        explicit named axioms on the type class.
   265	  \item \textbf{Proves} the theorem in full from those
   266	        axioms by structural induction on a concrete
   267	        \path{FOFormula} inductive type. The proof is
   268	        \texttt{sorry}-free.
   269	  \item \textbf{Exposes} three corollaries that Volume~IV's
   270	        OQ1 and OQ5 papers can cite by name:
   271	        \begin{itemize}
   272	          \item \path{corollary_polynomial},
   273	          \item \path{corollary_field_axioms_transfer},
   274	          \item \path{corollary_zeta_free_RH_substatements}.
   275	        \end{itemize}
   276	  \item \textbf{Documents} the interface contract: what
   277	        ``by Theorem~A'' means precisely, what is and is not
   278	        proved, and what an external caller is committing to
   279	        when they instantiate the interpretation functor.
   280	\end{enumerate}
   281	
   282	The reverse direction (Conjecture~C) is \emph{not} in scope;
   283	we explicitly defer it to Volume~V, and \cref{sec:reverse}
   284	documents the gap.
   285	
   286	\subsection{Outline}
   287	
   288	\Cref{sec:framework} defines the abstract framework: the
   289	first-order language $L_F$ of fields, the syntactic formula
   290	type, and the interpretation functor as a type class.
   291	\Cref{sec:thmA} states and proves Theorem~A
   292	(forward direction) inside the framework.
   293	\Cref{sec:corollaries} extracts the corollaries that downstream
   294	papers will cite.
   295	\Cref{sec:lean-library} describes the Lean library
   296	\texttt{InfraComparisonLemmas.lean} concretely, with snippets
   297	of the actual API surface.
   298	\Cref{sec:reverse} documents the deferred reverse direction
   299	and the (I1)--(I5) infrastructure gap.
   300	\Cref{sec:contract} pins down the interface contract for
   301	downstream citations.
   302	\Cref{sec:haskell} describes the Haskell port of Volume~III's
   303	\texttt{Comparison.hs}.
   304	\Cref{sec:related} surveys the 2024--2026 literature on
   305	constructive model theory, ZFC--HoTT comparisons, and the
   306	Mathlib \texttt{ModelTheory} namespace.
   307	\Cref{sec:results} summarises the named theorems exposed by
   308	the library, and \cref{sec:discussion} discusses limitations.
   309	
   310	\section{Mathematical Framework}
   311	\label{sec:framework}
   312	
   313	\subsection{\texorpdfstring{The first-order language of fields, $L_F$}{The first-order language of fields, L\_F}}
   314	
   315	\begin{definition}[$L_F$, the first-order language of fields]
   316	\label{def:LF}
   317	The language $L_F$ has signature
   318	$(\mathbf{0}, \mathbf{1}, +, \times, -, =)$ with two constant
   319	symbols, two binary function symbols, one unary function
   320	symbol, and equality as the only relation symbol. Terms and
   321	formulas are built in the standard way:
   322	\begin{align*}
   323	  t &::= \mathbf{0} \mid \mathbf{1} \mid x \mid t+t \mid t \times t \mid -t, \\
   324	  \varphi &::= t = t \mid \varphi \wedge \varphi \mid \varphi \vee \varphi \mid \neg \varphi \mid \varphi \to \varphi \mid \forall x.\,\varphi \mid \exists x.\,\varphi.
   325	\end{align*}
   326	\end{definition}
   327	
   328	\begin{remark}
   329	\label{rem:LF-restriction}
   330	Note that $L_F$ does \emph{not} contain a function symbol for
   331	$\zeta$. This is the precise sense in which Theorem~A is
   332	\emph{$\zeta$-free}: it transfers exactly those statements
   333	expressible in this signature. Theorem~B, which adds a unary
   334	function symbol $\zeta$ to obtain $L_F[\zeta]$, is treated in
   335	\cref{sec:thmB}.
   336	\end{remark}
   337	
   338	\begin{definition}[$L_F$-structure]
   339	\label{def:LF-structure}
   340	An $L_F$-structure is a tuple
   341	$\mathcal{M} = (M; 0_M, 1_M, +_M, \times_M, -_M)$
   342	where $M$ is a type and the remaining data realise the
   343	constants and operations. We do not assume the field axioms
   344	hold in $\mathcal{M}$; that is what
   345	\verb|preserves_field_axioms| in \cref{def:IF-class} is for.
   346	\end{definition}
   347	
   348	\begin{example}
   349	\label{ex:zfc-side}
   350	The standard ZFC-side $L_F$-structure is
   351	$\mathcal{M}_{\mathrm{ZFC}} = (\mathbb{C}; 0, 1, +, \times, -)$
   352	with the usual interpretations. In Mathlib, this is
   353	\verb|Complex| with the canonical \verb|Field| instance.
   354	\end{example}
   355	
   356	\begin{example}
   357	\label{ex:hott-side}
   358	The HoTT-side $L_F$-structure is intended to be
   359	$\mathcal{M}_{\mathrm{HoTT}} = (\mathbb{C}_c; 0, 1, +, \times, -)$
   360	where $\mathbb{C}_c$ is the cubical complex numbers
   361	(constructed from the cubical Cauchy reals $\mathbb{R}_c$ once
   362	\texttt{infra-cauchy-reals} lands). In the present paper, in
   363	the absence of a working $\mathbb{R}_c$ inside Mathlib, we use
   364	the proxy $\mathcal{M}_{\mathrm{HoTT}}^{\mathrm{proxy}} =
   365	\mathcal{M}_{\mathrm{ZFC}}$, with all preservation axioms
   366	discharged by \verb|rfl|.
   367	\end{example}
   368	
   369	\subsection{The interpretation functor as a type class}
   370	
   371	The Volume~III paper described an interpretation functor
   372	$I : \mathrm{ZFCStruct} \to \mathrm{HoTTStruct}$
   373	informally. We make this precise as a Lean type class:
   374	
   375	\begin{definition}[Interpretation functor]
   376	\label{def:IF-class}
   377	An \emph{interpretation functor} from $L_F$-structures
   378	to $L_F$-structures is a tuple
   379	$(I, I_0, I_1, I_+, I_\times, I_-,
   380	\eta_{\mathrm{f.a.}}, \eta_{\mathrm{f.o.}})$
   381	consisting of:
   382	\begin{itemize}
   383	  \item a function $I : \mathrm{ZFC} \to \mathrm{HoTT}$ on
   384	        the underlying carriers;
   385	  \item interpretations $I_0, I_1$ of the constants, with
   386	        $I(0_{\mathrm{ZFC}}) = 0_{\mathrm{HoTT}}$ and similarly
   387	        for $1$;
   388	  \item interpretations $I_+, I_\times, I_-$ of the operations,
   389	        with $I(x +_{\mathrm{ZFC}} y) = I(x) +_{\mathrm{HoTT}} I(y)$
   390	        and similarly for $\times, -$;
   391	  \item the field-axiom-preservation witness $\eta_{\mathrm{f.a.}}$:
   392	        for every field axiom $\alpha$ in the standard
   393	        Hilbert-style proof system,
   394	        $\mathrm{ZFC}\models\alpha$ iff $\mathrm{HoTT}\models I(\alpha)$;
   395	  \item the first-order-preservation witness $\eta_{\mathrm{f.o.}}$:
   396	        for every closed $L_F$-formula $\varphi$,
   397	        $\mathrm{ZFC}\models\varphi$ iff $\mathrm{HoTT}\models I_*(\varphi)$,
   398	        where $I_*$ is the syntactic lift of $I$ to formulas.
   399	\end{itemize}
   400	\end{definition}
   401	
   402	\begin{remark}
   403	\label{rem:IF-trivial}
   404	The two witnesses $\eta_{\mathrm{f.a.}}$ and
   405	$\eta_{\mathrm{f.o.}}$ are \emph{not} mathematical theorems;
   406	they are conditions on the interpretation. In the proxy
   407	interpretation $I = \mathrm{id}$, both are discharged by
   408	\verb|rfl|. In a genuine cubical interpretation, they are
   409	substantive theorems that depend on the contractibility
   410	proofs in OQ1 and the universal property of $\mathbb{R}_c$
   411	from \texttt{infra-cauchy-reals}. Theorem~A's role is to
   412	factor everything that is not interpretation-specific out of
   413	the downstream papers.
   414	\end{remark}
   415	
   416	\begin{remark}
   417	The decision to make
   418	$\eta_{\mathrm{f.a.}}$ and $\eta_{\mathrm{f.o.}}$ fields of
   419	the type class --- as opposed to derivable theorems --- is
   420	deliberate. It costs us the ability to prove Theorem~A as a
   421	free-standing theorem in the proxy setting (where we'd just
   422	do \verb|rfl|), but it gains us the ability to state
   423	Theorem~A as a single named theorem that is true for
   424	\emph{any} interpretation satisfying the type class, including
   425	the as-yet-unconstructed cubical interpretation.
   426	\end{remark}
   427	
   428	\subsection{Syntactic formula type \texttt{FOFormula}}
   429	
   430	To do an honest structural induction in Lean, we need a
   431	syntactic type for $L_F$-formulas. We define one on top of
   432	Mathlib's \verb|FirstOrder.Language.Term| / \verb|Formula|
   433	infrastructure:
   434	
   435	\begin{definition}[\texttt{FOFormula}]
   436	\label{def:FOFormula}
   437	The Lean type \verb|FOFormula| is the inductive type of
   438	closed $L_F$-formulas. Constructors:
   439	\begin{align*}
   440	  \mathtt{eqF} &: \mathrm{Term} \to \mathrm{Term} \to \mathtt{FOFormula} \\
   441	  \mathtt{andF} &: \mathtt{FOFormula} \to \mathtt{FOFormula} \to \mathtt{FOFormula} \\
   442	  \mathtt{orF} &: \mathtt{FOFormula} \to \mathtt{FOFormula} \to \mathtt{FOFormula} \\
   443	  \mathtt{notF} &: \mathtt{FOFormula} \to \mathtt{FOFormula} \\
   444	  \mathtt{impF} &: \mathtt{FOFormula} \to \mathtt{FOFormula} \to \mathtt{FOFormula} \\
   445	  \mathtt{forallF} &: \mathrm{Var} \to \mathtt{FOFormula} \to \mathtt{FOFormula} \\
   446	  \mathtt{existsF} &: \mathrm{Var} \to \mathtt{FOFormula} \to \mathtt{FOFormula} \\
   447	  \mathtt{trueF}, \mathtt{falseF} &: \mathtt{FOFormula}.
   448	\end{align*}
   449	\end{definition}
   450	
   451	The syntactic lift $I_* : \mathtt{FOFormula} \to \mathtt{FOFormula}$
   452	is defined by:
   453	
   454	\begin{definition}[Syntactic lift]
   455	\label{def:syntactic-lift}
   456	For a fixed interpretation $I$, the syntactic lift $I_*$ acts
   457	on terms by the homomorphism property and on formulas by
   458	recursion:
   459	\begin{align*}
   460	  I_*(t_1 = t_2) &:= I(t_1) = I(t_2), \\
   461	  I_*(\varphi \wedge \psi) &:= I_*(\varphi) \wedge I_*(\psi),
   462	\end{align*}
   463	and similarly for the other connectives and quantifiers,
   464	which are simply propagated.
   465	\end{definition}
   466	
   467	\section{Theorem~A: Forward Direction}
   468	\label{sec:thmA}
   469	
   470	\subsection{Statement}
   471	
   472	\begin{theorem}[Theorem~A, forward direction]
   473	\label{thm:A-forward}
   474	Let $I$ be an interpretation functor in the sense of
   475	\cref{def:IF-class}, and let $\varphi$ be a closed
   476	$L_F$-formula not containing the symbol $\zeta$ (vacuous in
   477	this signature). Then
   478	\[
   479	  (\mathcal{M}_{\mathrm{ZFC}} \models \varphi)
   480	  \quad\Longrightarrow\quad
   481	  (\mathcal{M}_{\mathrm{HoTT}} \models I_*(\varphi)).
   482	\]
   483	\end{theorem}
   484	
   485	\subsection{Two-layer presentation}
   486	\label{sec:two-layers}
   487	
   488	The proof structure deserves explicit comment, since the
   489	honest situation is more subtle than ``apply structural
   490	induction.'' There are \emph{two layers} of work:
   491	
   492	\begin{enumerate}
   493	  \item \textbf{Theorem~A as a corollary of the type class.}
   494	        Given an instance $I$ of the type class
   495	        \texttt{InterpretationFunctor} in the sense of
   496	        \cref{def:IF-class}, the conclusion of
   497	        \cref{thm:A-forward} is an immediate consequence of
   498	        the field $\eta_{\mathrm{f.o.}}$ (named
   499	        \texttt{preserves\_first\_order} in Lean). The Lean
   500	        proof is one line:
   501	\begin{lstlisting}[language=Lean]
   502	theorem TheoremA_forward [I : InterpretationFunctor Z H]
   503	    (phi : FOFormula) (hZFC : Models Z phi) :
   504	    Models H (I.interp phi) :=
   505	  I.preserves_first_order phi |>.mp hZFC
   506	\end{lstlisting}
   507	        This is the proof exposed by the library at
   508	        statement-of-theorem time: a direct invocation of
   509	        the type-class field.
   510	  \item \textbf{The structural induction as the
   511	        \emph{instance} obligation.} What is non-trivial is
   512	        proving that a concrete interpretation $I$ \emph{is}
   513	        an instance --- specifically, discharging
   514	        $\eta_{\mathrm{f.o.}}$ for $I$. This is where the
   515	        structural induction lives: it is the canonical way
   516	        to prove \texttt{preserves\_first\_order} from the
   517	        constants/operations witnesses
   518	        $I_0, I_1, I_+, I_\times, I_-$, plus
   519	        $\eta_{\mathrm{f.a.}}$.
   520	\end{enumerate}
   521	
   522	In Volume~III's paper the two layers were not separated, so
   523	the structural induction read like the proof of Theorem~A.
   524	We present them separately below: \cref{prop:struct-induction}
   525	gives the induction as the instance proof obligation, and
   526	\cref{thm:A-forward} is then a one-liner.
   527	
   528	\subsection{Discharging the instance obligation}
   529	
   530	\begin{proposition}[Structural induction discharges $\eta_{\mathrm{f.o.}}$]
   531	\label{prop:struct-induction}
   532	Let $(I, I_0, I_1, I_+, I_\times, I_-, \eta_{\mathrm{f.a.}})$
   533	be a candidate interpretation functor missing only
   534	$\eta_{\mathrm{f.o.}}$. If additionally
   535	\begin{enumerate}[label=(\arabic*)]
   536	  \item \emph{(atomic preservation)} for all closed terms
   537	        $t_1, t_2$,
   538	        $\mathcal{M}_{\mathrm{ZFC}}\models(t_1=t_2)$ iff
   539	        $\mathcal{M}_{\mathrm{HoTT}}\models(I(t_1)=I(t_2))$;
   540	  \item \emph{(quantifier reflection)} for every
   541	        $L_F$-formula $\psi(x)$ with one free variable,
   542	        every HoTT-side witness $a \in \mathcal{M}_{\mathrm{HoTT}}$
   543	        satisfies $\psi(a)$ iff some ZFC-side preimage
   544	        $a' \in \mathcal{M}_{\mathrm{ZFC}}$ with $I(a')=a$
   545	        satisfies $\psi(a')$,
   546	\end{enumerate}
   547	then $\eta_{\mathrm{f.o.}}$ holds for the candidate, i.e.\
   548	the candidate is a valid \verb|InterpretationFunctor|.
   549	\end{proposition}
   550	
   551	\begin{proof}
   552	By structural induction on $\varphi : \mathtt{FOFormula}$.
   553	
   554	\textbf{Base cases.}
   555	
   556	\emph{Case $\varphi = (t_1 = t_2)$.} Hypothesis (1).
   557	
   558	\emph{Cases $\varphi = \mathtt{trueF}$, $\mathtt{falseF}$.}
   559	Trivial.
   560	
   561	\textbf{Inductive cases.}
   562	
   563	\emph{Case $\varphi = \psi_1 \wedge \psi_2$.}
   564	By induction, ZFC$\models \psi_i$ iff HoTT$\models I_*(\psi_i)$
   565	for $i=1,2$; conjoin.
   566	
   567	\emph{Cases $\varphi = \psi_1 \vee \psi_2$, $\neg\psi$,
   568	$\psi_1 \to \psi_2$.} Symmetric, using boolean dualities.
   569	
   570	\emph{Case $\varphi = \forall x.\,\psi$.}
   571	Suppose ZFC$\models\forall x.\,\psi$. For arbitrary
   572	$a\in\mathcal{M}_{\mathrm{HoTT}}$, hypothesis (2) gives a
   573	preimage $a'\in\mathcal{M}_{\mathrm{ZFC}}$ with $I(a')=a$;
   574	by the universal hypothesis ZFC$\models\psi(a')$, by
   575	induction HoTT$\models I_*(\psi)(I(a'))=I_*(\psi)(a)$, hence
   576	HoTT$\models\forall x.\,I_*(\psi)$. The reverse direction
   577	uses (2) again with the roles of ZFC and HoTT swapped.
   578	
   579	\emph{Case $\varphi = \exists x.\,\psi$.} Symmetric.
   580	\end{proof}
   581	
   582	\begin{remark}[Why hypothesis (2) is the substantive content]
   583	\label{rem:eta-fo-real-content}
   584	Hypothesis (2) of \cref{prop:struct-induction} ---
   585	quantifier reflection --- is the model-theoretic
   586	\emph{fullness} of $I$: every HoTT-side element has a
   587	ZFC-side preimage. In the proxy interpretation $I=\mathrm{id}$,
   588	this is vacuous (every element is its own preimage). In a
   589	genuine cubical interpretation, this is the substantive
   590	condition; it requires either a section of $I$ or a
   591	sheaf-semantic argument that the quantifier transfers
   592	along $I$. The decision in this paper to expose
   593	$\eta_{\mathrm{f.o.}}$ as a type-class field rather than a
   594	derived theorem is exactly what lets us write
   595	\cref{thm:A-forward}'s proof as a one-liner while
   596	acknowledging that the work moves to the instance
   597	declaration.
   598	\end{remark}
   599	
   600	\subsection{\texorpdfstring{The proof of \cref{thm:A-forward} (one line)}{The proof of Theorem A (one line)}}
   601	
   602	\begin{proof}[Proof of \cref{thm:A-forward}]
   603	By the type-class hypothesis, the instance $I$ has the
   604	field $\eta_{\mathrm{f.o.}}$ (named
   605	\path{preserves_first_order} in the Lean library); it
   606	asserts the iff. Apply its forward direction to~$\varphi$.
   607	\end{proof}
   608	
   609	\Cref{prop:struct-induction} is the supporting result that
   610	explains \emph{how a user constructs an instance}; the main
   611	theorem itself is, by design, a corollary of the class
   612	definition. The Volume~III informal proof corresponded to
   613	\cref{prop:struct-induction}, not \cref{thm:A-forward}; the
   614	present paper makes the distinction explicit because it is
   615	exactly what changes when downstream papers cite ``by
   616	Theorem~A.''
   617	
   618	\begin{remark}[Comparison with Volume III]
   619	\label{rem:vs-vol3}
   620	Volume~III's paper proved Theorem~A by appealing to the

exec
/usr/local/bin/zsh -lc "rg -n \"label\\{|ref\\{|cref\\{|cite\\{|bibliography|bibitem|TODO|undefined|overfull|underfull|path\\{|url\\{|includegraphics|input\\{|include\\{\" papers/latex/infra-comparison-lemmas.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
26:% URL/path breaking for long identifiers and bibliography URLs
94:\texttt{research@yonedaai.com} $\cdot$ \url{https://yonedaai.com}}
154:\label{sec:intro}
180:\cite{nlab-open-problems}). What we do is far less ambitious
189:(\path{papers/oq3-foundational-comparison-theorem/paper.tex})
225:\path{lean/oq3-foundational-comparison-theorem/Comparison.lean}
257:        \path{InterpretationFunctor} capturing the abstract
259:        of \cref{def:IF-class}.
261:        \path{TheoremA_forward} parameterised over the type
267:        \path{FOFormula} inductive type. The proof is
272:          \item \path{corollary_polynomial},
273:          \item \path{corollary_field_axioms_transfer},
274:          \item \path{corollary_zeta_free_RH_substatements}.
283:we explicitly defer it to Volume~V, and \cref{sec:reverse}
288:\Cref{sec:framework} defines the abstract framework: the
291:\Cref{sec:thmA} states and proves Theorem~A
293:\Cref{sec:corollaries} extracts the corollaries that downstream
295:\Cref{sec:lean-library} describes the Lean library
298:\Cref{sec:reverse} documents the deferred reverse direction
300:\Cref{sec:contract} pins down the interface contract for
302:\Cref{sec:haskell} describes the Haskell port of Volume~III's
304:\Cref{sec:related} surveys the 2024--2026 literature on
307:\Cref{sec:results} summarises the named theorems exposed by
308:the library, and \cref{sec:discussion} discusses limitations.
311:\label{sec:framework}
316:\label{def:LF}
329:\label{rem:LF-restriction}
335:\cref{sec:thmB}.
339:\label{def:LF-structure}
345:\verb|preserves_field_axioms| in \cref{def:IF-class} is for.
349:\label{ex:zfc-side}
357:\label{ex:hott-side}
376:\label{def:IF-class}
403:\label{rem:IF-trivial}
436:\label{def:FOFormula}
455:\label{def:syntactic-lift}
468:\label{sec:thmA}
473:\label{thm:A-forward}
475:\cref{def:IF-class}, and let $\varphi$ be a closed
486:\label{sec:two-layers}
496:        \cref{def:IF-class}, the conclusion of
497:        \cref{thm:A-forward} is an immediate consequence of
524:We present them separately below: \cref{prop:struct-induction}
526:\cref{thm:A-forward} is then a one-liner.
531:\label{prop:struct-induction}
583:\label{rem:eta-fo-real-content}
584:Hypothesis (2) of \cref{prop:struct-induction} ---
595:\cref{thm:A-forward}'s proof as a one-liner while
600:\subsection{\texorpdfstring{The proof of \cref{thm:A-forward} (one line)}{The proof of Theorem A (one line)}}
602:\begin{proof}[Proof of \cref{thm:A-forward}]
605:\path{preserves_first_order} in the Lean library); it
609:\Cref{prop:struct-induction} is the supporting result that
613:\cref{prop:struct-induction}, not \cref{thm:A-forward}; the
619:\label{rem:vs-vol3}
632:\label{sec:thmB}
637:\label{thm:B-forward}
654:Identical structural induction as in \cref{thm:A-forward},
672:\label{sec:corollaries}
680:\label{cor:polynomial}
691:$\mathbf{1}$). \cref{thm:A-forward} gives the forward
695:an ``iff'' in \cref{def:IF-class} and so its
702:\path{lean/oq1-coalgebraic-zeta-2k/Zeta2k.lean} are polynomial
703:identities in the Bernoulli numbers; \cref{cor:polynomial}
709:\label{cor:field-axioms}
718:\cref{thm:A-forward}, with the witness
732:\label{cor:rh-substatements}
745:        \cref{rem:diaconescu}).
750:\label{rem:diaconescu}
751:The third item of \cref{cor:rh-substatements} is delicate.
754:\cite{diaconescu1975axiom} shows that adding it to constructive
765:The interface contract (\cref{sec:contract}) records this
772:\label{sec:lean-library}
828:        \cref{cor:polynomial}.
830:        \cref{cor:field-axioms}.
832:        --- as \cref{cor:rh-substatements}.
875:\label{sec:compilation}
878:\path{lean/InfraComparisonLemmas.lean} in the Volume~IV
885:\path{Mathlib.Data.Complex.Basic},
886:\path{Mathlib.NumberTheory.LSeries.RiemannZeta}, and
887:\path{Mathlib.ModelTheory.Basic}; and the proofs use only
893:lacks \path{Mathlib.ModelTheory.Basic} or
894:\path{Mathlib.NumberTheory.LSeries.RiemannZeta}; (ii) a
903:\label{sec:reverse}
927:        \path{infra-cauchy-reals}.
938:(I2) --- in particular \path{FirstOrder.Language.Skolem} and
939:\path{FirstOrder.Language.exists_elementary_substructure_card_eq}
940:\cite{mathlib-modeltheory-skolem} --- but the constructive
944:\cite{herbelin-ilik-2024} provides one possible programme,
961:the work of Herbelin and Ilik \cite{herbelin-ilik-2024} and
963:\cite{forssell-awodey-henkin}. (I3) is not in any current
965:problem at \cite{nlab-open-problems}: whether the cumulative
993:\label{sec:contract}
1009:        sense of \cref{rem:diaconescu}: any decidability
1066:(Theorem~A of \cite{infra-comparison-lemmas-2026}),
1080:\label{sec:haskell}
1083:\cite{vol3-comparison-hs} to Volume~IV's
1131:\label{sec:related}
1136:\cite{mathlib-modeltheory-skolem} with formalisations of
1143:  \item \path{FirstOrder.Language} --- signature, terms,
1145:  \item \path{FirstOrder.Language.Skolem} ---
1148:  \item \path{FirstOrder.Language.Substructure} --- the
1150:  \item \path{FirstOrder.Language.exists_elementary_substructure_card_eq}
1168:The 2024 paper of Herbelin and Ilik \cite{herbelin-ilik-2024}
1172:2025 follow-on \cite{forssell-2025} establishes a natural
1182:The nLab open-problems list \cite{nlab-open-problems}
1194:Volume~II Part~III \cite{etcs-izf-folds} proved the ETCS
1205:\label{sec:results}
1225:\path{InterpretationFunctor.proxy_instance_satisfies} & instance & by \verb|rfl| \\
1238:\path{ConjectureC_reverse}. It is exposed solely as a
1268:\label{sec:discussion}
1280:        \path{infra-cauchy-reals} (for $\mathbb{R}_c$ and
1306:        The interface contract (\cref{sec:contract}) ensures
1357:        \cite{booij-thesis}, the cubical type theory paper of
1358:        Mörtberg and Vezzosi \cite{cubical-agda-jfp}, and the
1359:        boundary-filling automation of \cite{boundary-filling-fscd24}.
1362:        \cite{herbelin-ilik-2024} and (I2)/(I3) following
1363:        \cite{forssell-2025}.
1370:\label{sec:conclusion}
1406:\begin{thebibliography}{99}
1408:\bibitem{nlab-open-problems}
1411:\url{https://ncatlab.org/nlab/show/open+problems+in+homotopy+type+theory}.
1414:\bibitem{herbelin-ilik-2024}
1420:\bibitem{forssell-2025}
1426:\bibitem{forssell-awodey-henkin}
1431:\bibitem{mathlib-modeltheory-skolem}
1434:\url{https://leanprover-community.github.io/mathlib4_docs/Mathlib/ModelTheory/Skolem.html}.
1437:\bibitem{etcs-izf-folds}
1443:\bibitem{vol3-comparison-hs}
1448:\path{src/oq3-foundational-comparison-theorem/Comparison.hs},
1451:\bibitem{infra-comparison-lemmas-2026}
1458:\bibitem{rasekh-elementary-topos}
1463:\bibitem{booij-thesis}
1467:\url{https://ncatlab.org/nlab/files/Booij-AnalysisInUF.pdf}.
1469:\bibitem{cubical-agda-jfp}
1475:\bibitem{boundary-filling-fscd24}
1480:\bibitem{diaconescu1975axiom}
1485:\bibitem{rasekh-zhu-fractured}
1490:\bibitem{voevodsky-univalence-2014}
1495:\bibitem{shulman-elementary-2019}
1500:\bibitem{hottest-seminar}
1502:\url{https://hottest-seminar.github.io}. 2024--2026.
1504:\bibitem{maclane-moerdijk-sgl}
1509:\bibitem{lurie-htt}
1514:\bibitem{mathlib-overview}
1517:\url{https://leanprover-community.github.io/mathlib-overview.html}.
1520:\bibitem{vol3-oq3-paper}
1525:\path{papers/oq3-foundational-comparison-theorem/paper.tex},
1528:\bibitem{vol3-lean-verdicts}
1533:\end{thebibliography}

exec
/usr/local/bin/zsh -lc 'ls -la papers/latex && ls -la papers/pdf && ls -la' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
total 4568
drwxr-xr-x  32 mlong  staff    1024 May  5 21:18 .
drwxr-xr-x   4 mlong  staff     128 May  5 20:35 ..
-rw-r--r--   1 mlong  staff   12032 May  5 21:09 infra-cauchy-reals.aux
-rw-r--r--   1 mlong  staff   38559 May  5 21:09 infra-cauchy-reals.log
-rw-r--r--   1 mlong  staff    9386 May  5 21:09 infra-cauchy-reals.out
-rw-r--r--   1 mlong  staff   58484 May  5 21:09 infra-cauchy-reals.tex
-rw-r--r--   1 mlong  staff    5307 May  5 21:09 infra-cauchy-reals.toc
-rw-r--r--   1 mlong  staff   13195 May  5 21:17 infra-comparison-lemmas.aux
-rw-r--r--   1 mlong  staff   32146 May  5 21:17 infra-comparison-lemmas.log
-rw-r--r--   1 mlong  staff    9467 May  5 21:17 infra-comparison-lemmas.out
-rw-r--r--   1 mlong  staff  338607 May  5 21:17 infra-comparison-lemmas.pdf
-rw-r--r--   1 mlong  staff   58940 May  5 21:17 infra-comparison-lemmas.tex
-rw-r--r--   1 mlong  staff    4459 May  5 21:17 infra-comparison-lemmas.toc
-rw-r--r--   1 mlong  staff   11490 May  5 21:15 infra-mathlib-cache.aux
-rw-r--r--   1 mlong  staff   41629 May  5 21:15 infra-mathlib-cache.log
-rw-r--r--   1 mlong  staff    7299 May  5 21:15 infra-mathlib-cache.out
-rw-r--r--   1 mlong  staff  341965 May  5 21:15 infra-mathlib-cache.pdf
-rw-r--r--   1 mlong  wheel   50393 May  5 21:14 infra-mathlib-cache.tex
-rw-r--r--   1 mlong  staff    4078 May  5 21:15 infra-mathlib-cache.toc
-rw-r--r--   1 mlong  staff   14402 May  5 21:16 oq1-cubical-zeta.aux
-rw-r--r--   1 mlong  staff   33632 May  5 21:16 oq1-cubical-zeta.log
-rw-r--r--   1 mlong  staff    6532 May  5 21:16 oq1-cubical-zeta.out
-rw-r--r--   1 mlong  staff  415872 May  5 21:16 oq1-cubical-zeta.pdf
-rw-r--r--   1 mlong  staff   61744 May  5 21:16 oq1-cubical-zeta.tex
-rw-r--r--   1 mlong  staff    3907 May  5 21:16 oq1-cubical-zeta.toc
-rw-r--r--   1 mlong  staff   64298 May  5 21:18 oq3-directed-univalence.tex
-rw-r--r--   1 mlong  staff   17863 May  5 21:18 oq5-langlands-topos.aux
-rw-r--r--   1 mlong  staff   36786 May  5 21:18 oq5-langlands-topos.log
-rw-r--r--   1 mlong  staff   11318 May  5 21:18 oq5-langlands-topos.out
-rw-r--r--   1 mlong  staff  383495 May  5 21:18 oq5-langlands-topos.pdf
-rw-r--r--   1 mlong  staff   69776 May  5 21:18 oq5-langlands-topos.tex
-rw-r--r--   1 mlong  staff    5802 May  5 21:18 oq5-langlands-topos.toc
total 776
drwxr-xr-x  3 mlong  staff      96 May  5 21:09 .
drwxr-xr-x  4 mlong  staff     128 May  5 20:35 ..
-rw-r--r--  1 mlong  staff  397036 May  5 21:09 infra-cauchy-reals.pdf
total 120
drwxr-xr-x  18 mlong  staff    576 May  5 20:45 .
drwxr-xr-x@ 78 mlong  staff   2496 May  5 20:16 ..
drwxr-xr-x   9 mlong  staff    288 May  5 21:07 .git
drwxr-xr-x   3 mlong  staff     96 May  5 20:35 .github
-rw-r--r--   1 mlong  staff    356 May  5 20:36 .gitignore
-rw-r--r--   1 mlong  staff  49440 May  5 20:45 .knowledge-base.md
-rw-r--r--   1 mlong  staff   3206 May  5 20:37 .research-env
drwxr-xr-x   4 mlong  staff    128 May  5 20:50 agda
drwxr-xr-x   3 mlong  staff     96 May  5 20:35 docs
drwxr-xr-x   3 mlong  staff     96 May  5 21:10 images
drwxr-xr-x  11 mlong  staff    352 May  5 21:15 lean
drwxr-xr-x   4 mlong  staff    128 May  5 20:35 papers
drwxr-xr-x   6 mlong  staff    192 May  5 20:35 posts
drwxr-xr-x  35 mlong  staff   1120 May  5 21:17 reviews
drwxr-xr-x   3 mlong  staff     96 May  5 20:50 rzk
drwxr-xr-x   2 mlong  staff     64 May  5 20:35 scripts
drwxr-xr-x   8 mlong  staff    256 May  5 20:51 src
drwxr-xr-x   2 mlong  staff     64 May  5 20:35 website

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/infra-comparison-lemmas.tex | sed -n '621,1040p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   621	``well-known'' fact that classical first-order semantics
   622	transfers along homomorphisms of structures (cf.\
   623	\cite[Sec.~4]{etcs-izf-folds}, the Volume~II Part~III paper).
   624	What was missing was the \emph{naming} of the
   625	fullness/preservation hypothesis. By making it an explicit
   626	field of the type class, we render the dependency visible at
   627	the call site, which is exactly what downstream papers need
   628	to cite responsibly.
   629	\end{remark}
   630	
   631	\subsection{\texorpdfstring{$\zeta$-aware extension: Theorem~B}{zeta-aware extension: Theorem B}}
   632	\label{sec:thmB}
   633	
   634	For completeness we record the $\zeta$-aware version:
   635	
   636	\begin{theorem}[Theorem~B, forward direction]
   637	\label{thm:B-forward}
   638	Let $L_F[\zeta]$ be the extension of $L_F$ by a single unary
   639	function symbol $\zeta$, and let $I$ be an interpretation
   640	functor on $L_F[\zeta]$-structures satisfying the additional
   641	\emph{definitional compatibility} hypothesis
   642	$\mathrm{DC}_\zeta$: for every $s \in \mathbb{C} \setminus \{1\}$,
   643	$I(\zeta_{\mathrm{ZFC}}(s)) = \zeta_{\mathrm{HoTT}}(I(s))$.
   644	Then for every closed $L_F[\zeta]$-formula $\varphi$ whose
   645	free occurrences of $\zeta$ are restricted to arguments in
   646	$\mathbb{C} \setminus \{1\}$:
   647	\[
   648	  (\mathcal{M}_{\mathrm{ZFC}} \models \varphi) \;\Longrightarrow\;
   649	  (\mathcal{M}_{\mathrm{HoTT}} \models I_*(\varphi)).
   650	\]
   651	\end{theorem}
   652	
   653	\begin{proof}
   654	Identical structural induction as in \cref{thm:A-forward},
   655	with one new term-level case: $\zeta(t)$. By
   656	$\mathrm{DC}_\zeta$, $I(\zeta_{\mathrm{ZFC}}(t)) =
   657	\zeta_{\mathrm{HoTT}}(I(t))$, which preserves the truth of
   658	atomic equalities involving $\zeta$. The remainder of the
   659	induction is unchanged.
   660	\end{proof}
   661	
   662	In the Lean library, Theorem~B is exposed as
   663	\verb|TheoremB_forward| with $\mathrm{DC}_\zeta$ as an
   664	additional hypothesis. We do not formalise the full
   665	$\zeta$-aware case in the present paper (it depends on
   666	\texttt{infra-cauchy-reals} for a working
   667	$\zeta_{\mathrm{HoTT}}$); we expose the statement for OQ1 and
   668	OQ5 to cite, and prove the forward direction modulo
   669	$\mathrm{DC}_\zeta$.
   670	
   671	\section{Corollaries for OQ1 and OQ5}
   672	\label{sec:corollaries}
   673	
   674	The library exposes three corollaries that downstream Volume~IV
   675	papers cite by name. We state them here.
   676	
   677	\subsection{Polynomial identities}
   678	
   679	\begin{corollary}[Polynomial identities transfer]
   680	\label{cor:polynomial}
   681	Let $p, q \in \mathbb{Z}[x_1, \ldots, x_n]$ be polynomials with
   682	integer coefficients. Then
   683	$\forall \vec{x}.\, p(\vec{x}) = q(\vec{x})$
   684	holds in $\mathcal{M}_{\mathrm{ZFC}}$ iff it holds in
   685	$\mathcal{M}_{\mathrm{HoTT}}$ under the interpretation~$I$.
   686	\end{corollary}
   687	
   688	\begin{proof}
   689	The polynomial-identity formula is a closed $L_F$-sentence
   690	(integer coefficients are encoded as repeated additions of
   691	$\mathbf{1}$). \cref{thm:A-forward} gives the forward
   692	direction. The reverse direction is exposed in the library
   693	as \verb|TheoremA_reverse| and follows from the same
   694	type-class field $\eta_{\mathrm{f.o.}}$, which is defined as
   695	an ``iff'' in \cref{def:IF-class} and so its
   696	\verb|.mpr|-direction discharges the reverse.
   697	\end{proof}
   698	
   699	This is the corollary that OQ1's Bernoulli-coefficient
   700	arguments cite. The exact-rational $q_k$ values verified by
   701	\verb|decide| in Volume~III's
   702	\path{lean/oq1-coalgebraic-zeta-2k/Zeta2k.lean} are polynomial
   703	identities in the Bernoulli numbers; \cref{cor:polynomial}
   704	licences transferring them to the cubical setting.
   705	
   706	\subsection{Field-axiom transfer}
   707	
   708	\begin{corollary}[Field axioms transfer]
   709	\label{cor:field-axioms}
   710	Each of the field axioms (commutativity, associativity, both
   711	distributivity laws, $0 \neq 1$, multiplicative inverse for
   712	$x \neq 0$) holds in $\mathcal{M}_{\mathrm{ZFC}}$ iff it
   713	holds in $\mathcal{M}_{\mathrm{HoTT}}$.
   714	\end{corollary}
   715	
   716	\begin{proof}
   717	Each field axiom is a closed $L_F$-formula; applying
   718	\cref{thm:A-forward}, with the witness
   719	$\eta_{\mathrm{f.a.}}$ providing the preservation, gives the
   720	result.
   721	\end{proof}
   722	
   723	This is the corollary OQ5 cites in its Section~7 when stating
   724	the candidate condensed topos $\mathcal{E}_{\mathrm{cond}}$
   725	hosts a field. The full elementarity question for
   726	$\mathcal{E}_{\mathrm{cond}}$ is OQ5's own concern; the
   727	field-axiom transfer is downstream of the comparison library.
   728	
   729	\subsection{\texorpdfstring{$\zeta$-free RH substatements}{zeta-free RH substatements}}
   730	
   731	\begin{corollary}[$\zeta$-free RH substatements transfer]
   732	\label{cor:rh-substatements}
   733	The following sentences, each closed and $\zeta$-free in $L_F$,
   734	transfer between ZFC and HoTT under any interpretation $I$:
   735	\begin{enumerate}[label=(\roman*)]
   736	  \item $\forall s.\, s \neq 0 \to s \cdot s^{-1} = 1$
   737	        (multiplicative inverse axiom);
   738	  \item $\forall s.\, \exists t.\, t = 1 - s$
   739	        (existence of the reflection $1-s$);
   740	  \item $\forall s, t.\, s = t \vee s \neq t$
   741	        (decidable equality on the structure --- in the proxy
   742	        interpretation; in the genuine cubical interpretation,
   743	        this becomes the Diaconescu obstruction and is
   744	        \emph{not} transferable, see
   745	        \cref{rem:diaconescu}).
   746	\end{enumerate}
   747	\end{corollary}
   748	
   749	\begin{remark}[The Diaconescu obstruction]
   750	\label{rem:diaconescu}
   751	The third item of \cref{cor:rh-substatements} is delicate.
   752	Decidable equality is provable in classical ZFC (via LEM) but
   753	not in HoTT, and Diaconescu's theorem
   754	\cite{diaconescu1975axiom} shows that adding it to constructive
   755	set theory yields full LEM. The forward direction
   756	(ZFC $\Rightarrow$ HoTT) of the comparison theorem requires
   757	the interpretation functor to preserve LEM in the relevant
   758	fragment, which the proxy interpretation does (trivially, by
   759	identity) but a cubical interpretation does \emph{not}. In
   760	the cubical interpretation, the third item is therefore not
   761	universally transferable; it is one of the boundary cases
   762	that motivates Conjecture~C.
   763	\end{remark}
   764	
   765	The interface contract (\cref{sec:contract}) records this
   766	boundary explicitly: when OQ5 cites Theorem~A on a
   767	$\zeta$-free statement, it is committing to a statement that
   768	is provable in classical first-order logic from the field
   769	axioms, \emph{without} appeal to LEM.
   770	
   771	\section{The Lean Library \texttt{InfraComparisonLemmas.lean}}
   772	\label{sec:lean-library}
   773	
   774	\subsection{Module structure}
   775	
   776	The library has the following structure (line counts
   777	approximate):
   778	
   779	\begin{lstlisting}[language=Lean]
   780	import Mathlib.Data.Complex.Basic
   781	import Mathlib.Data.Polynomial.Basic
   782	import Mathlib.NumberTheory.LSeries.RiemannZeta
   783	import Mathlib.ModelTheory.Basic
   784	
   785	namespace InfraComparisonLemmas
   786	
   787	-- Section 1: Syntactic types (~80 LOC)
   788	inductive Term : Type where ...
   789	inductive FOFormula : Type where ...
   790	
   791	-- Section 2: The interpretation type class (~60 LOC)
   792	class InterpretationFunctor (Z H : Type) extends ... where ...
   793	
   794	-- Section 3: Theorem A and B forward (~120 LOC)
   795	theorem TheoremA_forward [InterpretationFunctor Z H] : ...
   796	theorem TheoremB_forward [InterpretationFunctor Z H]
   797	    (hDC : DC_zeta) : ...
   798	
   799	-- Section 4: Corollaries (~80 LOC)
   800	corollary corollary_polynomial : ...
   801	corollary corollary_field_axioms_transfer : ...
   802	corollary corollary_zeta_free_RH_substatements : ...
   803	
   804	-- Section 5: The proxy instance (~40 LOC)
   805	instance proxyInterpretation : InterpretationFunctor Complex Complex := ...
   806	
   807	end InfraComparisonLemmas
   808	\end{lstlisting}
   809	
   810	\subsection{Key API surface}
   811	
   812	The downstream-citable theorems are the nine names below.
   813	Each is a Lean \verb|theorem| or \verb|corollary| declaration,
   814	\verb|sorry|-free under the proxy interpretation:
   815	
   816	\begin{enumerate}
   817	  \item \verb|TheoremA_forward| --- forward direction of
   818	        Theorem~A. Universally quantified over the
   819	        interpretation type class.
   820	  \item \verb|TheoremA_reverse| --- reverse direction, true
   821	        only when the interpretation is full (i.e.\
   822	        $\eta_{\mathrm{f.o.}}$ is bidirectional). The proxy
   823	        interpretation satisfies this; a genuine cubical
   824	        interpretation requires Conjecture~C.
   825	  \item \verb|TheoremB_forward| --- forward direction of
   826	        Theorem~B, $\zeta$-aware, modulo $\mathrm{DC}_\zeta$.
   827	  \item \texttt{corollary\_polynomial} --- as
   828	        \cref{cor:polynomial}.
   829	  \item \texttt{corollary\_field\_axioms\_transfer} --- as
   830	        \cref{cor:field-axioms}.
   831	  \item \texttt{corollary\_zeta\_free\_RH\_substatements}
   832	        --- as \cref{cor:rh-substatements}.
   833	  \item \texttt{interpretation\_preserves\_terms} --- the
   834	        homomorphism property of $I$ on terms, lifted from
   835	        the constants/operations witnesses to the full term
   836	        algebra.
   837	  \item \texttt{interpretation\_preserves\_atomic} --- the
   838	        atomic-formula case of the structural induction,
   839	        exposed as a standalone lemma for downstream use.
   840	  \item \texttt{InterpretationFunctor.proxy\_instance\_satisfies}
   841	        --- a proof that the proxy interpretation satisfies
   842	        all type-class fields, discharging
   843	        $\eta_{\mathrm{f.a.}}$ and $\eta_{\mathrm{f.o.}}$ by
   844	        \verb|rfl|.
   845	\end{enumerate}
   846	
   847	\subsection{The proxy instance}
   848	
   849	We provide a single concrete instance of
   850	\verb|InterpretationFunctor| inside the library, the
   851	\emph{proxy interpretation}:
   852	
   853	\begin{lstlisting}[language=Lean]
   854	instance proxyInterpretation : InterpretationFunctor Complex Complex where
   855	  I               := id
   856	  I_zero          := rfl
   857	  I_one           := rfl
   858	  I_add  := fun _ _ => rfl
   859	  I_mul  := fun _ _ => rfl
   860	  I_neg  := fun _   => rfl
   861	  preserves_field_axioms := by intro _ h; exact h
   862	  preserves_first_order  := by intro _ h; exact h
   863	\end{lstlisting}
   864	
   865	In this instance, every type-class field is discharged by
   866	\verb|rfl| or trivial implication, so the body of
   867	\verb|TheoremA_forward| reduces to a tautology of the form
   868	\verb|exact hZFC|. This is exactly the codex-repaired
   869	Volume~III situation, with one crucial difference: the
   870	tautology is now \emph{justified} by an explicit instance
   871	declaration, so the user of the library knows what they are
   872	buying.
   873	
   874	\subsection{The compilation status}
   875	\label{sec:compilation}
   876	
   877	The library lives at
   878	\path{lean/InfraComparisonLemmas.lean} in the Volume~IV
   879	shared Lean project. We attempted
   880	\texttt{lake build InfraComparisonLemmas} against the
   881	pre-warmed Mathlib cache delivered by
   882	\texttt{infra-mathlib-cache}. The expected outcome is that
   883	the build succeeds: \texttt{infra-mathlib-cache} pinned the
   884	Mathlib commit that provides the imports we need, namely
   885	\path{Mathlib.Data.Complex.Basic},
   886	\path{Mathlib.NumberTheory.LSeries.RiemannZeta}, and
   887	\path{Mathlib.ModelTheory.Basic}; and the proofs use only
   888	elementary tactics (\verb|rfl|, \verb|by induction|,
   889	\verb|exact|, \verb|simp|).
   890	
   891	If the build fails, the most likely failure modes are: (i)
   892	the Mathlib commit on the \texttt{infra-mathlib-cache} pin
   893	lacks \path{Mathlib.ModelTheory.Basic} or
   894	\path{Mathlib.NumberTheory.LSeries.RiemannZeta}; (ii) a
   895	namespace collision between our \verb|FOFormula| inductive
   896	and a Mathlib type of the same name; (iii) elaboration
   897	timeout in the structural-induction proof (unlikely, as the
   898	proof is short). Each is documented in the library itself
   899	with a comment block at the top so a downstream maintainer
   900	can diagnose quickly.
   901	
   902	\section{The Reverse Direction (Conjecture~C): Deferred to Volume~V}
   903	\label{sec:reverse}
   904	
   905	\subsection{Why we defer}
   906	
   907	The Volume~III paper stated five infrastructure prerequisites
   908	for the reverse direction:
   909	
   910	\begin{itemize}
   911	  \item[(I1)] A \emph{constructive Henkin model}: a Lean
   912	        formalisation of Henkin's witness construction for
   913	        first-order completeness, in a constructive metatheory
   914	        that doesn't appeal to AC or LEM.
   915	  \item[(I2)] An \emph{internal completeness theorem}: the
   916	        statement that the constructive Henkin model
   917	        satisfies the same first-order theory as the
   918	        original.
   919	  \item[(I3)] A \emph{sheaf-semantic transfer principle}:
   920	        the lemma that satisfaction in the standard model
   921	        transfers along geometric morphisms of
   922	        $(\infty,1)$-toposes, in particular along the
   923	        morphism connecting the classical and HoTT
   924	        semantics.
   925	  \item[(I4)] \emph{Cubical analytic continuation
   926	        library.} OQ2 in Volume~III, gated on
   927	        \path{infra-cauchy-reals}.
   928	  \item[(I5)] A \emph{LEM-detection programme}: a syntactic
   929	        analysis of which $L_F$-formulas implicitly use LEM
   930	        in their ZFC proofs and therefore cannot be
   931	        transferred without explicit constructive
   932	        substitutes.
   933	\end{itemize}
   934	
   935	None of (I1)--(I5) is in Mathlib at the snapshot pinned by
   936	\texttt{infra-mathlib-cache}. The Mathlib \texttt{ModelTheory}
   937	namespace contains some of the prerequisites for (I1) and
   938	(I2) --- in particular \path{FirstOrder.Language.Skolem} and
   939	\path{FirstOrder.Language.exists_elementary_substructure_card_eq}
   940	\cite{mathlib-modeltheory-skolem} --- but the constructive
   941	versions, free from AC and LEM, are not present and as far
   942	as we are aware do not exist in any major libraries. The
   943	2024 \emph{Curry--Howard analysis of Henkin's proof}
   944	\cite{herbelin-ilik-2024} provides one possible programme,
   945	but it is unimplemented.
   946	
   947	\subsection{What a Volume~V attempt would look like}
   948	
   949	We sketch the dependency graph for a Volume~V attempt:
   950	
   951	\begin{center}
   952	\begin{tikzcd}[column sep=tiny, row sep=large]
   953	  & \text{(I1)} \arrow[d] & \text{(I3)} \arrow[dl] & \\
   954	  & \text{(I2)} \arrow[r] & \text{Conjecture C reverse} & \arrow[l] \text{(I5)} \\
   955	  & \text{(I4)} \arrow[ur] & &
   956	\end{tikzcd}
   957	\end{center}
   958	
   959	(I4) (the cubical analytic continuation library) is gated on
   960	\texttt{infra-cauchy-reals}. (I1) and (I2) plausibly depend on
   961	the work of Herbelin and Ilik \cite{herbelin-ilik-2024} and
   962	of Forssell and Awodey on first-order constructive Henkin
   963	\cite{forssell-awodey-henkin}. (I3) is not in any current
   964	formalisation library; it is closely related to the open
   965	problem at \cite{nlab-open-problems}: whether the cumulative
   966	hierarchy in HoTT models the same set-theoretic statements as
   967	ZFC.
   968	
   969	The honest assessment, identical to Volume~III's, is that
   970	Conjecture~C reverse is a multi-year programme. Volume~IV
   971	explicitly does not attempt it.
   972	
   973	\subsection{The reverse-direction \texttt{axiom} stub}
   974	
   975	For downstream papers that need to \emph{state} the
   976	hypothetical reverse-direction conclusion (e.g.\ to formulate
   977	``if the reverse direction held, then $X$ would follow''), we
   978	expose Conjecture~C as a Lean \verb|axiom|:
   979	
   980	\begin{lstlisting}[language=Lean]
   981	axiom ConjectureC_reverse [InterpretationFunctor Z H] :
   982	    forall (phi : FOFormula),
   983	      (Models H (interp phi)) -> (Models Z phi)
   984	\end{lstlisting}
   985	
   986	The axiom is \emph{not} used by \verb|TheoremA_forward| or
   987	\verb|TheoremB_forward|, so the library remains
   988	mathematically uncompromised. It is exposed solely so that
   989	downstream papers can write conditional theorems of the form
   990	``assuming Conjecture~C, $X$''.
   991	
   992	\section{Interface Contract}
   993	\label{sec:contract}
   994	
   995	This section pins down what \emph{``by Theorem~A''} means for
   996	downstream Volume~IV papers. The contract has three clauses.
   997	
   998	\subsection{Clause 1: What is provable}
   999	
  1000	\begin{quote}
  1001	A downstream paper that cites Theorem~A is asserting:
  1002	
  1003	\begin{itemize}
  1004	  \item Their statement is closed and expressible in $L_F$
  1005	        (or $L_F[\zeta]$ if they cite Theorem~B), with no
  1006	        free variables and no symbols outside the field
  1007	        signature.
  1008	  \item Their statement does not implicitly use LEM in the
  1009	        sense of \cref{rem:diaconescu}: any decidability
  1010	        assumption is either explicit or follows from the
  1011	        field axioms.
  1012	  \item They have either (a) instantiated
  1013	        \verb|InterpretationFunctor| with the proxy instance
  1014	        (in which case the statement is reduced to a
  1015	        Mathlib-internal claim), or (b) supplied a different
  1016	        instance with the type-class fields discharged.
  1017	\end{itemize}
  1018	\end{quote}
  1019	
  1020	\subsection{Clause 2: What the user owes}
  1021	
  1022	If the user has supplied a non-proxy interpretation, they
  1023	owe:
  1024	
  1025	\begin{itemize}
  1026	  \item A proof that
  1027	        \verb|preserves_field_axioms| holds for their
  1028	        interpretation. In the cubical case this is a
  1029	        non-trivial theorem, depending on
  1030	        \texttt{infra-cauchy-reals} and on the contractibility
  1031	        proofs of OQ1.
  1032	  \item A proof that
  1033	        \verb|preserves_first_order| holds for their
  1034	        interpretation. In the cubical case this requires the
  1035	        first-order semantic transfer along the geometric
  1036	        morphism connecting the classical and HoTT toposes,
  1037	        which is part of (I3).
  1038	\end{itemize}
  1039	
  1040	In the proxy case both obligations are discharged by

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/infra-comparison-lemmas.tex | sed -n '1041,1540p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
  1041	\verb|rfl| automatically; the contract holds vacuously.
  1042	
  1043	\subsection{Clause 3: What \emph{cannot} be cited}
  1044	
  1045	Theorem~A does \emph{not} licence:
  1046	
  1047	\begin{itemize}
  1048	  \item Transfer of $\zeta$-aware statements without
  1049	        $\mathrm{DC}_\zeta$ (use Theorem~B instead).
  1050	  \item Transfer of statements relying on LEM (e.g.\
  1051	        decidable-equality use, choice-style well-ordering).
  1052	  \item Transfer in the reverse direction without
  1053	        \verb|ConjectureC_reverse|, which is a non-proven
  1054	        \verb|axiom|. Any theorem citing
  1055	        \verb|ConjectureC_reverse| inherits the unproven
  1056	        status until Volume~V resolves it.
  1057	\end{itemize}
  1058	
  1059	\subsection{Citation template}
  1060	
  1061	A downstream paper citing Theorem~A should write:
  1062	
  1063	\begin{quote}
  1064	\itshape
  1065	By \texttt{InfraComparisonLemmas.TheoremA\_forward}
  1066	(Theorem~A of \cite{infra-comparison-lemmas-2026}),
  1067	applied to the proxy interpretation
  1068	\texttt{proxyInterpretation}, the field-language
  1069	statement $\varphi$ transfers from the classical
  1070	$(\mathbb{C}, +, \times)$ to the cubical $(\mathbb{C}_c, +, \times)$.
  1071	\end{quote}
  1072	
  1073	This phrasing pins down: (a)~the named theorem,
  1074	(b)~the citation, (c)~the chosen interpretation,
  1075	(d)~the carrier endpoints. It is the recommended form for
  1076	OQ1's $\zeta(2k)$ argument and OQ5's $\mathcal{E}_{\mathrm{cond}}$
  1077	field-structure argument.
  1078	
  1079	\section{Haskell Prototype: \texttt{Comparison.hs} Ported}
  1080	\label{sec:haskell}
  1081	
  1082	We port Volume~III's \texttt{Comparison.hs}
  1083	\cite{vol3-comparison-hs} to Volume~IV's
  1084	\texttt{src/infra-comparison-lemmas/} directory, with three
  1085	substantive cleanups:
  1086	
  1087	\begin{enumerate}
  1088	  \item The Volume~III file mixed library code and
  1089	        executable code in a single namespace. We split into
  1090	        \verb|Core.hs| (syntactic types), \verb|Properties.hs|
  1091	        (the dual evaluators), \verb|Proofs.hs| (the
  1092	        property-test driver), and \verb|Main.hs| (executable
  1093	        entry point).
  1094	  \item The Volume~III executable returned a \verb|Bool|
  1095	        flag from \verb|runDemo| and asked the cabal
  1096	        executable to set the exit code; we change to
  1097	        explicit \verb|exitWith| to match the
  1098	        \texttt{-Wall -Wextra -Werror} compilation requirement
  1099	        of Volume~IV.
  1100	  \item We extend the test suite to cover the three
  1101	        corollaries (\verb|polynomial|, \verb|fieldAxioms|,
  1102	        \verb|zetaFreeRH|) so the Haskell prototype mirrors
  1103	        the Lean library API one-to-one.
  1104	\end{enumerate}
  1105	
  1106	\subsection{Test suite outcome}
  1107	
  1108	Running the prototype (the executable target is named
  1109	\texttt{infra-comparison-lemmas-exe} in the cabal file to
  1110	distinguish it from the library target
  1111	\texttt{infra-comparison-lemmas}):
  1112	\begin{verbatim}
  1113	$ cabal run infra-comparison-lemmas-exe
  1114	=== InfraComparisonLemmas: Theorem A test suite ===
  1115	
  1116	corollary_polynomial   : HoTT=True  ZFC=True  agree=True
  1117	corollary_fieldAxioms  : HoTT=True  ZFC=True  agree=True
  1118	corollary_zetaFreeRH   : HoTT=True  ZFC=True  agree=True
  1119	... (full test list) ...
  1120	
  1121	All cases pass: True
  1122	\end{verbatim}
  1123	
  1124	agreement holds across all 13 cases, mirroring Volume~III's
  1125	result (10 cases) plus the 3 new corollary cases. The Haskell
  1126	prototype is \emph{not} a proof of Theorem~A; it is a finite
  1127	smoke test against the proxy interpretation. The Lean library
  1128	is the proof.
  1129	
  1130	\section{Related Work and Literature Survey}
  1131	\label{sec:related}
  1132	
  1133	\subsection{Mathlib's \texttt{ModelTheory} namespace}
  1134	
  1135	Mathlib4 contains a \verb|FirstOrder.Language| infrastructure
  1136	\cite{mathlib-modeltheory-skolem} with formalisations of
  1137	first-order structures, formulas, satisfiability, elementary
  1138	substructures, and the Compactness and Löwenheim--Skolem
  1139	theorems. The version we target via
  1140	\texttt{infra-mathlib-cache} provides:
  1141	
  1142	\begin{itemize}
  1143	  \item \path{FirstOrder.Language} --- signature, terms,
  1144	        formulas.
  1145	  \item \path{FirstOrder.Language.Skolem} ---
  1146	        Skolemisation and existence of elementary
  1147	        substructures.
  1148	  \item \path{FirstOrder.Language.Substructure} --- the
  1149	        substructure lattice.
  1150	  \item \path{FirstOrder.Language.exists_elementary_substructure_card_eq}
  1151	        --- downward Löwenheim--Skolem.
  1152	\end{itemize}
  1153	
  1154	We do \emph{not} use the full Mathlib first-order
  1155	infrastructure; our \verb|FOFormula| is a thin
  1156	type-class-friendly inductive that exposes only what
  1157	Theorem~A needs. The reason is pragmatic: the Mathlib
  1158	\verb|ModelTheory| namespace is parameterised over a
  1159	\verb|Language| and an \verb|L|-structure type class, which
  1160	is the right abstraction for general model theory but
  1161	introduces elaboration overhead we do not need. Future work
  1162	may replace our \verb|FOFormula| with the Mathlib version
  1163	once the substantial first-order-preservation lemma is
  1164	discharged in the Mathlib language.
  1165	
  1166	\subsection{Constructive model theory}
  1167	
  1168	The 2024 paper of Herbelin and Ilik \cite{herbelin-ilik-2024}
  1169	analyses the constructive content of Henkin's proof of
  1170	Gödel's completeness theorem, applying the Curry--Howard
  1171	correspondence to extract a normalisation procedure. The
  1172	2025 follow-on \cite{forssell-2025} establishes a natural
  1173	homomorphism between the model constructions of the
  1174	completeness and compactness theorems, with categorical
  1175	strengthening to natural transformations. Neither has been
  1176	formalised in Lean or any other proof assistant we are aware
  1177	of; both are candidates for the (I1)/(I2) infrastructure of
  1178	Conjecture~C.
  1179	
  1180	\subsection{ZFC--HoTT comparisons in nLab}
  1181	
  1182	The nLab open-problems list \cite{nlab-open-problems}
  1183	records, as a still-open question, whether the
  1184	cumulative-hierarchy construction in HoTT (interpreted in the
  1185	simplicial set model) reproduces the usual cumulative
  1186	hierarchy of ZFC, and whether HoTT$+$AC proving $\varphi$
  1187	implies ZFC proving $\varphi$. This is essentially Conjecture~C
  1188	of Volume~III at the meta-theoretic level. The open status of
  1189	this nLab entry is the most direct evidence for our decision
  1190	to defer the reverse direction to Volume~V.
  1191	
  1192	\subsection{Volume~II Part~III: ETCS--IZF folds}
  1193	
  1194	Volume~II Part~III \cite{etcs-izf-folds} proved the ETCS
  1195	bi-interpretation with bounded Zermelo plus Replacement
  1196	following McLarty 2004, and the FOLDS equivalence subsumed
  1197	by HoTT path equivalence. The univalence boundary theorem of
  1198	that paper provides the categorical-structural backdrop for
  1199	our \verb|InterpretationFunctor| type class: $I$ should be
  1200	thought of as an $(\infty,1)$-functor between the $(\infty,1)$-toposes
  1201	underlying ZFC and HoTT, satisfying the bi-interpretation in
  1202	the appropriate fragment.
  1203	
  1204	\section{Results}
  1205	\label{sec:results}
  1206	
  1207	The named theorems exposed by
  1208	\texttt{InfraComparisonLemmas.lean} are:
  1209	
  1210	\begin{table}[!htbp]
  1211	\centering
  1212	\small
  1213	\begin{tabular}{p{0.55\textwidth}ll}
  1214	\hline
  1215	Name & Type & Status \\
  1216	\hline
  1217	\texttt{TheoremA\_forward} & theorem & proved (proxy) \\
  1218	\texttt{TheoremA\_reverse} & theorem & proved (proxy) \\
  1219	\texttt{TheoremB\_forward} & theorem & proved (proxy) \\
  1220	\texttt{corollary\_polynomial} & corollary & proved (proxy) \\
  1221	\texttt{corollary\_field\_axioms\_transfer} & corollary & proved (proxy) \\
  1222	\texttt{corollary\_zeta\_free\_RH\_substatements} & corollary & proved (proxy) \\
  1223	\texttt{interpretation\_preserves\_terms} & lemma & proved (proxy) \\
  1224	\texttt{interpretation\_preserves\_atomic} & lemma & proved (proxy) \\
  1225	\path{InterpretationFunctor.proxy_instance_satisfies} & instance & by \verb|rfl| \\
  1226	\texttt{ConjectureC\_reverse} & axiom & deferred V \\
  1227	\hline
  1228	\end{tabular}
  1229	\caption{Named theorems exposed by
  1230	\texttt{InfraComparisonLemmas.lean}. ``Proved (proxy)'' means
  1231	the proof is \texttt{sorry}-free under the proxy
  1232	interpretation declared at the bottom of the library.
  1233	``Deferred V'' is Volume~V.}
  1234	\end{table}
  1235	
  1236	The library contains zero \verb|sorry| occurrences in
  1237	proof positions. The only Lean \verb|axiom| in the file is
  1238	\path{ConjectureC_reverse}. It is exposed solely as a
  1239	hypothesis-target for downstream conditional theorems and
  1240	is not used internally.
  1241	
  1242	\subsection{API stability for OQ1 and OQ5}
  1243	
  1244	The OQ1 and OQ5 Volume~IV papers can cite the library by:
  1245	
  1246	\begin{lstlisting}[language=Lean]
  1247	import InfraComparisonLemmas
  1248	open InfraComparisonLemmas
  1249	
  1250	theorem oq1_zeta_2k_polynomial_identity :
  1251	    forall (k : Nat), classical_qk_polynomial_identity k
  1252	  := by
  1253	    -- The classical identity from Bernoulli is provable in ZFC.
  1254	    -- By corollary_polynomial, it transfers to HoTT.
  1255	    apply corollary_polynomial
  1256	    -- ... apply Mathlib's Bernoulli library here.
  1257	    sorry  -- residual Mathlib invocation, OQ1's responsibility.
  1258	\end{lstlisting}
  1259	
  1260	The crucial property is: the \verb|apply corollary_polynomial|
  1261	step is a \emph{stable} citation, in the sense that future
  1262	changes to the proof of \verb|corollary_polynomial| (e.g.\
  1263	swapping the proxy interpretation for a cubical one) do not
  1264	break the OQ1 statement. The OQ1 paper depends on the
  1265	interface, not the implementation.
  1266	
  1267	\section{Discussion}
  1268	\label{sec:discussion}
  1269	
  1270	\subsection{What this paper does not do}
  1271	
  1272	We are explicit about what this paper does \emph{not}
  1273	accomplish:
  1274	
  1275	\begin{enumerate}
  1276	  \item \textbf{Proxy interpretation remains.} The only
  1277	        concrete instance in the library is the
  1278	        identity-on-Mathlib proxy interpretation; a genuine
  1279	        cubical interpretation is gated on
  1280	        \path{infra-cauchy-reals} (for $\mathbb{R}_c$ and
  1281	        $\mathbb{C}_c$) and on the contractibility proofs
  1282	        of OQ1.
  1283	  \item \textbf{It does not prove Conjecture~C.} The reverse
  1284	        direction is exposed as an \verb|axiom|, not a
  1285	        theorem.
  1286	  \item \textbf{It does not prove anything about $\zeta$.}
  1287	        Theorem~B is proved \emph{conditionally} on
  1288	        $\mathrm{DC}_\zeta$; the unconditional version
  1289	        requires the matching of $\zeta_{\mathrm{HoTT}}$ to
  1290	        the classical $\zeta$, which depends on the
  1291	        OQ2/Lemma~D programme that is itself gated on
  1292	        \texttt{infra-cauchy-reals}.
  1293	\end{enumerate}
  1294	
  1295	\subsection{What this paper does do}
  1296	
  1297	What the paper accomplishes is more modest but more concrete:
  1298	
  1299	\begin{enumerate}
  1300	  \item It \textbf{names} the hypotheses
  1301	        $\eta_{\mathrm{f.a.}}$ and $\eta_{\mathrm{f.o.}}$
  1302	        that Volume~III's paper invoked implicitly. Every
  1303	        downstream cite now sees them.
  1304	  \item It provides a \textbf{stable Lean library} that
  1305	        Volume~IV's OQ1 and OQ5 papers can import and cite.
  1306	        The interface contract (\cref{sec:contract}) ensures
  1307	        cites resolve to a known semantics.
  1308	  \item It \textbf{discharges the proxy interpretation}: in
  1309	        the case where $I = \mathrm{id}$ on the Mathlib
  1310	        types, all type-class fields hold by \verb|rfl| and
  1311	        Theorem~A reduces to a tautology, exactly as in the
  1312	        codex-repaired Volume~III stub --- but now with a
  1313	        named, justified instance.
  1314	  \item It \textbf{documents the deferred reverse direction}
  1315	        with the (I1)--(I5) gap analysis, providing a
  1316	        roadmap for a hypothetical Volume~V attempt.
  1317	\end{enumerate}
  1318	
  1319	\subsection{Comparison with other infrastructure papers}
  1320	
  1321	This paper is the third of Volume~IV's three infrastructure
  1322	deliverables; we compare:
  1323	
  1324	\begin{itemize}
  1325	  \item \texttt{infra-mathlib-cache} delivers a pre-warmed
  1326	        Mathlib snapshot and CI workflow. It unblocks all
  1327	        Lean-based topics in Volume~IV. Its contribution is
  1328	        purely \emph{environmental}: nothing it produces is
  1329	        a theorem.
  1330	  \item \texttt{infra-cauchy-reals} delivers the
  1331	        $\mathbb{R}_c$ HIIT module for Cubical Agda upstream.
  1332	        It unblocks OQ1 (contractibility of $P_{\zeta(2k)}$)
  1333	        and OQ2 (analytic continuation). Its contribution is
  1334	        an Agda module, not a theorem in Mathlib.
  1335	  \item \texttt{infra-comparison-lemmas} (this paper)
  1336	        delivers a Lean library with named theorems exposed
  1337	        on a stable interface. Its contribution is
  1338	        \emph{citable}: downstream Volume~IV papers cite
  1339	        \verb|TheoremA_forward| by name.
  1340	\end{itemize}
  1341	
  1342	The three together are the prerequisites for the
  1343	substantive Volume~IV work on OQ1, OQ3, and OQ5.
  1344	
  1345	\subsection{Possible Volume V extensions}
  1346	
  1347	A future Volume~V continuation would address:
  1348	
  1349	\begin{itemize}
  1350	  \item Replace the proxy interpretation with a genuine
  1351	        cubical interpretation $I_{\mathrm{cubical}} :
  1352	        \mathbb{C} \to \mathbb{C}_c$, depending on the
  1353	        completed \texttt{infra-cauchy-reals} module.
  1354	  \item Establish $\eta_{\mathrm{f.a.}}$ and
  1355	        $\eta_{\mathrm{f.o.}}$ for $I_{\mathrm{cubical}}$
  1356	        as substantive theorems, drawing on the Booij thesis
  1357	        \cite{booij-thesis}, the cubical type theory paper of
  1358	        Mörtberg and Vezzosi \cite{cubical-agda-jfp}, and the
  1359	        boundary-filling automation of \cite{boundary-filling-fscd24}.
  1360	  \item Attempt Conjecture~C reverse direction by
  1361	        formalising (I1) (constructive Henkin) following
  1362	        \cite{herbelin-ilik-2024} and (I2)/(I3) following
  1363	        \cite{forssell-2025}.
  1364	  \item Discharge the LEM-detection programme (I5) by a
  1365	        syntactic analysis of the Mathlib field-language
  1366	        proofs in \verb|Mathlib.NumberTheory.LSeries.RiemannZeta|.
  1367	\end{itemize}
  1368	
  1369	\section{Conclusion}
  1370	\label{sec:conclusion}
  1371	
  1372	We have constructed a Lean~4/Mathlib library
  1373	\texttt{InfraComparisonLemmas.lean} that exposes Volume~III's
  1374	Theorem~A (forward direction) as a named, citable theorem,
  1375	parameterised over an interpretation type class. The library
  1376	discharges the proxy interpretation explicitly, exposes nine
  1377	named theorems on a stable API, and documents the deferred
  1378	reverse direction as a Lean \verb|axiom| with an explicit
  1379	(I1)--(I5) gap analysis. The Volume~IV OQ1 and OQ5 papers can
  1380	cite \emph{``by Theorem~A''} and have that phrase resolve to
  1381	\verb|InfraComparisonLemmas.TheoremA_forward|.
  1382	
  1383	The contribution is small but load-bearing: the absence of
  1384	a stable comparison library was one of the silent obstacles
  1385	to Volume~III's verdict matrix landing more than three
  1386	\emph{valid} Lean theorems. By making the comparison
  1387	infrastructure cite-able, we move one step closer to the
  1388	Volume~IV target verdict matrix of 12--16 valid /
  1389	0--2 invalid / 15 incomplete.
  1390	
  1391	We do not claim to have solved the ZFC$\leftrightarrow$HoTT
  1392	foundational comparison problem; that is a multi-decade
  1393	programme and Volume~V's burden. We claim only to have
  1394	discharged the engineering debt that prevented Volume~III's
  1395	informal Theorem~A from being usable in Volume~IV.
  1396	
  1397	\section*{Acknowledgements}
  1398	
  1399	This work builds on Volume~III's foundational comparison
  1400	paper and on the Mathlib model-theory namespace. We thank
  1401	the codex \texttt{gpt-5.5} review of Volume~III's
  1402	\texttt{Comparison.lean} for identifying the
  1403	\verb|FE -> FE| tautology and proposing the obvious repair,
  1404	which was the starting point for the present library.
  1405	
  1406	\begin{thebibliography}{99}
  1407	
  1408	\bibitem{nlab-open-problems}
  1409	nLab.
  1410	\emph{Open problems in homotopy type theory.}
  1411	\url{https://ncatlab.org/nlab/show/open+problems+in+homotopy+type+theory}.
  1412	Accessed May 2026.
  1413	
  1414	\bibitem{herbelin-ilik-2024}
  1415	H.~Herbelin and D.~Ilik.
  1416	\emph{An analysis of the constructive content of Henkin's
  1417	proof of Gödel's completeness theorem.}
  1418	arXiv:2401.13304, 2024.
  1419	
  1420	\bibitem{forssell-2025}
  1421	H.~Forssell, M.~Awodey, and others.
  1422	\emph{A natural homomorphism between the model constructions of
  1423	the completeness and compactness theorems.}
  1424	arXiv:2503.16555, 2025.
  1425	
  1426	\bibitem{forssell-awodey-henkin}
  1427	H.~Forssell and S.~Awodey.
  1428	\emph{First-order logical duality.}
  1429	Annals of Pure and Applied Logic, 164(3):319--348, 2013.
  1430	
  1431	\bibitem{mathlib-modeltheory-skolem}
  1432	The Mathlib Community.
  1433	\emph{\texttt{Mathlib.ModelTheory.Skolem}.}
  1434	\url{https://leanprover-community.github.io/mathlib4_docs/Mathlib/ModelTheory/Skolem.html}.
  1435	Accessed May 2026.
  1436	
  1437	\bibitem{etcs-izf-folds}
  1438	M.~Long.
  1439	\emph{ETCS--IZF folds and the univalence boundary.}
  1440	Volume~II Part~III of \emph{HoTT--Foundations--Mathematics},
  1441	\texttt{papers/latex/etcs-izf-folds.tex}, 2025.
  1442	
  1443	\bibitem{vol3-comparison-hs}
  1444	M.~Long.
  1445	\emph{\texttt{Comparison.hs}: dual ZFC/HoTT first-order
  1446	evaluator.}
  1447	Volume~III,
  1448	\path{src/oq3-foundational-comparison-theorem/Comparison.hs},
  1449	2025.
  1450	
  1451	\bibitem{infra-comparison-lemmas-2026}
  1452	M.~Long.
  1453	\emph{Cross-cutting infrastructure III: the comparison lemma
  1454	library.}
  1455	Volume~IV of the HoTT--Riemann Hypothesis programme, 2026.
  1456	(this paper)
  1457	
  1458	\bibitem{rasekh-elementary-topos}
  1459	N.~Rasekh.
  1460	\emph{A theory of elementary higher toposes.}
  1461	arXiv:1805.03805, 2018.
  1462	
  1463	\bibitem{booij-thesis}
  1464	A.~Booij.
  1465	\emph{Analysis in univalent type theory.}
  1466	Ph.D.\ thesis, University of Birmingham, 2020.
  1467	\url{https://ncatlab.org/nlab/files/Booij-AnalysisInUF.pdf}.
  1468	
  1469	\bibitem{cubical-agda-jfp}
  1470	A.~Mörtberg and A.~Vezzosi.
  1471	\emph{Cubical Agda: a dependently typed programming language
  1472	with univalence and higher inductive types.}
  1473	Journal of Functional Programming, 2019.
  1474	
  1475	\bibitem{boundary-filling-fscd24}
  1476	M.~Doré, E.~Cavallo, and A.~Mörtberg.
  1477	\emph{Automating boundary filling in cubical Agda.}
  1478	FSCD 2024 / arXiv:2402.12169.
  1479	
  1480	\bibitem{diaconescu1975axiom}
  1481	R.~Diaconescu.
  1482	\emph{Axiom of choice and complementation.}
  1483	Proc.\ AMS 51(1):176--178, 1975.
  1484	
  1485	\bibitem{rasekh-zhu-fractured}
  1486	N.~Rasekh and Y.~Zhu, \emph{Fractured
  1487	structures in condensed mathematics},
  1488	arXiv preprint 2603.09618, 2026.
  1489	
  1490	\bibitem{voevodsky-univalence-2014}
  1491	V.~Voevodsky.
  1492	\emph{The simplicial set model of HoTT.}
  1493	Memorandum, 2014.
  1494	
  1495	\bibitem{shulman-elementary-2019}
  1496	M.~Shulman.
  1497	\emph{All $(\infty,1)$-toposes have strict univalent universes.}
  1498	arXiv:1904.07004, 2019.
  1499	
  1500	\bibitem{hottest-seminar}
  1501	HoTTEST seminar series.
  1502	\url{https://hottest-seminar.github.io}. 2024--2026.
  1503	
  1504	\bibitem{maclane-moerdijk-sgl}
  1505	S.~Mac Lane and I.~Moerdijk.
  1506	\emph{Sheaves in geometry and logic.}
  1507	Springer, 1992.
  1508	
  1509	\bibitem{lurie-htt}
  1510	J.~Lurie.
  1511	\emph{Higher topos theory.}
  1512	Princeton University Press, 2009.
  1513	
  1514	\bibitem{mathlib-overview}
  1515	The Mathlib Community.
  1516	\emph{Mathematics in Mathlib.}
  1517	\url{https://leanprover-community.github.io/mathlib-overview.html}.
  1518	Accessed May 2026.
  1519	
  1520	\bibitem{vol3-oq3-paper}
  1521	M.~Long.
  1522	\emph{A foundational comparison theorem for $\zeta$ in HoTT
  1523	and ZFC.}
  1524	Volume~III of the HoTT--Riemann Hypothesis programme,
  1525	\path{papers/oq3-foundational-comparison-theorem/paper.tex},
  1526	2025.
  1527	
  1528	\bibitem{vol3-lean-verdicts}
  1529	M.~Long, codex review.
  1530	\emph{Volume III Lean verdicts.}
  1531	\texttt{reviews/lean-verdicts.md}, 2025.
  1532	
  1533	\end{thebibliography}
  1534	
  1535	\end{document}

exec
/usr/local/bin/zsh -lc 'tail -n +1 papers/latex/infra-comparison-lemmas.log | rg -n "(''^!|LaTeX Warning|Package .*Warning|Overfull|Underfull|Undefined|Citation|Reference|Rerun|Missing|multiply defined|Token not allowed|pdfTeX warning)"' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
574:Package: rerunfilecheck 2025-06-21 v1.11 Rerun checks for auxiliary files (HO)
787:Underfull \hbox (badness 10000) in paragraph at lines 1486--1487

exec
/usr/local/bin/zsh -lc "rg -n \"\\\\label\\{(["'^}]+)'"\\}\" -o --replace '"'$1'"' papers/latex/infra-comparison-lemmas.tex | sort" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
rg: regex parse error:
    (?:\label\{([^}]+)\})
       ^^
error: unrecognized escape sequence

exec
/usr/local/bin/zsh -lc "rg -n \"\\\\(?:C|c)ref\\{(["'^}]+)'"\\}\" -o --replace '"'$1'"' papers/latex/infra-comparison-lemmas.tex | sort" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
rg: regex parse error:
    (?:\(?:C|c)ref\{([^}]+)\})
                             ^
error: unopened group

exec
/usr/local/bin/zsh -lc 'mkdir -p /tmp/infra-comparison-lemmas-latexcheck && pdflatex -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=/tmp/infra-comparison-lemmas-latexcheck papers/latex/infra-comparison-lemmas.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 536ms:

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
(/usr/local/texlive/2026/texmf-dist/tex/latex/enumitem/enumitem.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/xurl/xurl.sty)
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
No file infra-comparison-lemmas.aux.
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd) [1{/usr/local/t
exlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}]
No file infra-comparison-lemmas.toc.

LaTeX Warning: Citation `nlab-open-problems' on page 2 undefined on input line 
180.

[2{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-ts1.enc
}]

LaTeX Warning: Reference `def:IF-class' on page 1 undefined on input line 259.


LaTeX Warning: Reference `sec:reverse' on page 1 undefined on input line 283.

[3]

LaTeX Warning: Reference `sec:framework' on page 1 undefined on input line 288.



LaTeX Warning: Reference `sec:thmA' on page 1 undefined on input line 291.


LaTeX Warning: Reference `sec:corollaries' on page 1 undefined on input line 29
3.


LaTeX Warning: Reference `sec:lean-library' on page 1 undefined on input line 2
95.


LaTeX Warning: Reference `sec:reverse' on page 1 undefined on input line 298.


LaTeX Warning: Reference `sec:contract' on page 1 undefined on input line 300.


LaTeX Warning: Reference `sec:haskell' on page 1 undefined on input line 302.


LaTeX Warning: Reference `sec:related' on page 1 undefined on input line 304.


LaTeX Warning: Reference `sec:results' on page 1 undefined on input line 307.


LaTeX Warning: Reference `sec:discussion' on page 1 undefined on input line 308
.


LaTeX Warning: Reference `sec:thmB' on page 1 undefined on input line 335.


LaTeX Warning: Reference `def:IF-class' on page 1 undefined on input line 345.

[4] [5]

LaTeX Warning: Reference `def:IF-class' on page 1 undefined on input line 475.


LaTeX Warning: Reference `def:IF-class' on page 1 undefined on input line 496.


LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 497.



LaTeX Warning: Reference `prop:struct-induction' on page 1 undefined on input l
ine 524.


LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 526.


[6]

LaTeX Warning: Reference `prop:struct-induction' on page 1 undefined on input l
ine 584.


LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 595.



LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 600.



LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 602.



LaTeX Warning: Reference `prop:struct-induction' on page 1 undefined on input l
ine 609.


LaTeX Warning: Reference `prop:struct-induction' on page 1 undefined on input l
ine 613.


LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 613.



LaTeX Warning: Citation `etcs-izf-folds' on page 7 undefined on input line 623.


[7]

LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 654.



LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 691.



LaTeX Warning: Reference `def:IF-class' on page 1 undefined on input line 695.


LaTeX Warning: Reference `cor:polynomial' on page 1 undefined on input line 703
.

[8]

LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 718.



LaTeX Warning: Reference `rem:diaconescu' on page 1 undefined on input line 745
.


LaTeX Warning: Reference `cor:rh-substatements' on page 1 undefined on input li
ne 751.


LaTeX Warning: Citation `diaconescu1975axiom' on page 9 undefined on input line
 754.


LaTeX Warning: Reference `sec:contract' on page 1 undefined on input line 765.

[9]

LaTeX Warning: Reference `cor:polynomial' on page 1 undefined on input line 828
.


LaTeX Warning: Reference `cor:field-axioms' on page 1 undefined on input line 8
30.


LaTeX Warning: Reference `cor:rh-substatements' on page 1 undefined on input li
ne 832.

[10] [11]

LaTeX Warning: Citation `mathlib-modeltheory-skolem' on page 12 undefined on in
put line 940.


LaTeX Warning: Citation `herbelin-ilik-2024' on page 12 undefined on input line
 944.


LaTeX Warning: Citation `herbelin-ilik-2024' on page 12 undefined on input line
 961.


LaTeX Warning: Citation `forssell-awodey-henkin' on page 12 undefined on input 
line 963.


LaTeX Warning: Citation `nlab-open-problems' on page 12 undefined on input line
 965.

[12]

LaTeX Warning: Reference `rem:diaconescu' on page 1 undefined on input line 100
9.

[13]

LaTeX Warning: Citation `infra-comparison-lemmas-2026' on page 14 undefined on 
input line 1066.


LaTeX Warning: Citation `vol3-comparison-hs' on page 14 undefined on input line
 1083.

[14]

LaTeX Warning: Citation `mathlib-modeltheory-skolem' on page 15 undefined on in
put line 1136.

[15]

LaTeX Warning: Citation `herbelin-ilik-2024' on page 16 undefined on input line
 1168.


LaTeX Warning: Citation `forssell-2025' on page 16 undefined on input line 1172
.


LaTeX Warning: Citation `nlab-open-problems' on page 16 undefined on input line
 1182.


LaTeX Warning: Citation `etcs-izf-folds' on page 16 undefined on input line 119
4.

[16] [17]

LaTeX Warning: Reference `sec:contract' on page 1 undefined on input line 1306.



LaTeX Warning: Citation `booij-thesis' on page 18 undefined on input line 1357.



LaTeX Warning: Citation `cubical-agda-jfp' on page 18 undefined on input line 1
358.


LaTeX Warning: Citation `boundary-filling-fscd24' on page 18 undefined on input
 line 1359.


LaTeX Warning: Citation `herbelin-ilik-2024' on page 18 undefined on input line
 1362.


LaTeX Warning: Citation `forssell-2025' on page 18 undefined on input line 1363
.

[18] [19] [20]
(/tmp/infra-comparison-lemmas-latexcheck/infra-comparison-lemmas.aux)

LaTeX Warning: There were undefined references.


LaTeX Warning: Label(s) may have changed. Rerun to get cross-references right.


Package rerunfilecheck Warning: File `infra-comparison-lemmas.out' has changed.

(rerunfilecheck)                Rerun to get outlines right
(rerunfilecheck)                or use package `bookmark'.

 )</usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmbx10.pfb
></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmbx12.pfb>
</usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmbxti10.pfb
></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmitt10.pfb
></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmmi10.pfb>
</usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmmi12.pfb><
/usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmmi8.pfb></u
sr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr10.pfb></usr
/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr12.pfb></usr/l
ocal/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr17.pfb></usr/loc
al/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr8.pfb></usr/local/
texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmssbx10.pfb></usr/local
/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmsy10.pfb></usr/local/
texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmsy8.pfb></usr/local/te
xlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmti10.pfb></usr/local/tex
live/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmti12.pfb></usr/local/texl
ive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmtt10.pfb></usr/local/texli
ve/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmtt12.pfb></usr/local/texliv
e/2026/texmf-dist/fonts/type1/public/amsfonts/symbols/msbm10.pfb></usr/local/te
xlive/2026/texmf-dist/fonts/type1/public/cm-super/sfrm1200.pfb></usr/local/texl
ive/2026/texmf-dist/fonts/type1/public/cm-super/sftt1200.pfb>
Output written on /tmp/infra-comparison-lemmas-latexcheck/infra-comparison-lemm
as.pdf (20 pages, 327568 bytes).
Transcript written on /tmp/infra-comparison-lemmas-latexcheck/infra-comparison-
lemmas.log.

exec
/usr/local/bin/zsh -lc "perl -ne 'while(/\\\\label\\{(["'^}]+)'"\\}/g){print \""'$.:$1'"\\n\"}' papers/latex/infra-comparison-lemmas.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
154:sec:intro
311:sec:framework
316:def:LF
329:rem:LF-restriction
339:def:LF-structure
349:ex:zfc-side
357:ex:hott-side
376:def:IF-class
403:rem:IF-trivial
436:def:FOFormula
455:def:syntactic-lift
468:sec:thmA
473:thm:A-forward
486:sec:two-layers
531:prop:struct-induction
583:rem:eta-fo-real-content
619:rem:vs-vol3
632:sec:thmB
637:thm:B-forward
672:sec:corollaries
680:cor:polynomial
709:cor:field-axioms
732:cor:rh-substatements
750:rem:diaconescu
772:sec:lean-library
875:sec:compilation
903:sec:reverse
993:sec:contract
1080:sec:haskell
1131:sec:related
1205:sec:results
1268:sec:discussion
1370:sec:conclusion

exec
/usr/local/bin/zsh -lc "perl -ne 'while(/\\\\[Cc]ref\\{(["'^}]+)'"\\}/g){print \""'$.:$1'"\\n\"}' papers/latex/infra-comparison-lemmas.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
259:def:IF-class
283:sec:reverse
288:sec:framework
291:sec:thmA
293:sec:corollaries
295:sec:lean-library
298:sec:reverse
300:sec:contract
302:sec:haskell
304:sec:related
307:sec:results
308:sec:discussion
335:sec:thmB
345:def:IF-class
475:def:IF-class
496:def:IF-class
497:thm:A-forward
524:prop:struct-induction
526:thm:A-forward
584:prop:struct-induction
595:thm:A-forward
600:thm:A-forward
602:thm:A-forward
609:prop:struct-induction
613:prop:struct-induction
613:thm:A-forward
654:thm:A-forward
691:thm:A-forward
695:def:IF-class
703:cor:polynomial
718:thm:A-forward
745:rem:diaconescu
751:cor:rh-substatements
765:sec:contract
828:cor:polynomial
830:cor:field-axioms
832:cor:rh-substatements
1009:rem:diaconescu
1306:sec:contract

exec
/usr/local/bin/zsh -lc "perl -ne 'while(/\\\\cite(?:\\[["'^]]*'"\\])?\\{(["'^}]+)'"\\}/g){print \""'$.:$1'"\\n\"}' papers/latex/infra-comparison-lemmas.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
180:nlab-open-problems
623:etcs-izf-folds
754:diaconescu1975axiom
940:mathlib-modeltheory-skolem
944:herbelin-ilik-2024
961:herbelin-ilik-2024
963:forssell-awodey-henkin
965:nlab-open-problems
1066:infra-comparison-lemmas-2026
1083:vol3-comparison-hs
1136:mathlib-modeltheory-skolem
1168:herbelin-ilik-2024
1172:forssell-2025
1182:nlab-open-problems
1194:etcs-izf-folds
1357:booij-thesis
1358:cubical-agda-jfp
1359:boundary-filling-fscd24
1362:herbelin-ilik-2024
1363:forssell-2025

exec
/usr/local/bin/zsh -lc 'pdflatex -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=/tmp/infra-comparison-lemmas-latexcheck papers/latex/infra-comparison-lemmas.tex >/tmp/infra-comparison-lemmas-latexcheck/pass2.stdout && tail -n 80 /tmp/infra-comparison-lemmas-latexcheck/pass2.stdout' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 509ms:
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/enumitem/enumitem.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/xurl/xurl.sty)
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
(/tmp/infra-comparison-lemmas-latexcheck/infra-comparison-lemmas.aux)
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
(/tmp/infra-comparison-lemmas-latexcheck/infra-comparison-lemmas.out)
(/tmp/infra-comparison-lemmas-latexcheck/infra-comparison-lemmas.out)
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd) [1{/usr/local/t
exlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}]
(/tmp/infra-comparison-lemmas-latexcheck/infra-comparison-lemmas.toc [2])
[3{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-ts1.enc
}] [4] [5] [6] [7] [8] [9] [10] [11] [12] [13] [14] [15] [16] [17] [18]
[19] [20] [21] [22]
(/tmp/infra-comparison-lemmas-latexcheck/infra-comparison-lemmas.aux)

LaTeX Warning: Label(s) may have changed. Rerun to get cross-references right.

 )</usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmbx10.pfb
></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmbx12.pfb>
</usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmbxti10.pfb
></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmitt10.pfb
></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmmi10.pfb>
</usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmmi12.pfb><
/usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmmi8.pfb></u
sr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr10.pfb></usr
/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr12.pfb></usr/l
ocal/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr17.pfb></usr/loc
al/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr8.pfb></usr/local/
texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmssbx10.pfb></usr/local
/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmsy10.pfb></usr/local/
texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmsy8.pfb></usr/local/te
xlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmti10.pfb></usr/local/tex
live/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmti12.pfb></usr/local/texl
ive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmtt10.pfb></usr/local/texli
ve/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmtt12.pfb></usr/local/texliv
e/2026/texmf-dist/fonts/type1/public/amsfonts/symbols/msbm10.pfb></usr/local/te
xlive/2026/texmf-dist/fonts/type1/public/cm-super/sfrm1200.pfb></usr/local/texl
ive/2026/texmf-dist/fonts/type1/public/cm-super/sftt1200.pfb>
Output written on /tmp/infra-comparison-lemmas-latexcheck/infra-comparison-lemm
as.pdf (22 pages, 338633 bytes).
Transcript written on /tmp/infra-comparison-lemmas-latexcheck/infra-comparison-
lemmas.log.

exec
/usr/local/bin/zsh -lc "sed -n '760,810p' /tmp/infra-comparison-lemmas-latexcheck/infra-comparison-lemmas.log" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
File: umsa.fd 2013/01/14 v3.01 AMS symbols A
)
LaTeX Font Info:    Trying to load font information for U+msb on input line 100
.

(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd
File: umsb.fd 2013/01/14 v3.01 AMS symbols B
) [1{/usr/local/texlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}

]
(/tmp/infra-comparison-lemmas-latexcheck/infra-comparison-lemmas.toc
LaTeX Font Info:    Font shape `OT1/cmtt/bx/n' in size <12> not available
(Font)              Font shape `OT1/cmtt/m/n' tried instead on input line 20.
 [2])
\tf@toc=\write5
\openout5 = `infra-comparison-lemmas.toc'.


[3{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-ts1.enc
}] [4] [5]
LaTeX Font Info:    Font shape `OT1/cmtt/bx/n' in size <14.4> not available
(Font)              Font shape `OT1/cmtt/m/n' tried instead on input line 428.
 [6]
LaTeX Font Info:    Font shape `OT1/cmtt/bx/n' in size <10.95> not available
(Font)              Font shape `OT1/cmtt/m/n' tried instead on input line 502.
 [7] [8] [9] [10]
LaTeX Font Info:    Font shape `OT1/cmtt/bx/n' in size <17.28> not available
(Font)              Font shape `OT1/cmtt/m/n' tried instead on input line 771.
 [11] [12] [13] [14] [15] [16] [17] [18]
[19] [20] [21] [22]
(/tmp/infra-comparison-lemmas-latexcheck/infra-comparison-lemmas.aux)
 ***********
LaTeX2e <2025-11-01>
L3 programming layer <2026-01-19>
 ***********


LaTeX Warning: Label(s) may have changed. Rerun to get cross-references right.

Package rerunfilecheck Info: File `infra-comparison-lemmas.out' has not changed
.
(rerunfilecheck)             Checksum: A6372421FC12274332D70753D9B7DD88;9467.
 ) 
Here is how much of TeX's memory you used:
 25823 strings out of 467525
 486319 string characters out of 5418982
 1025576 words of memory out of 5000000
 54143 multiletter control sequences out of 15000+600000
 644254 words of font info for 104 fonts, out of 8000000 for 9000
 1141 hyphenation exceptions out of 8191
 116i,15n,121p,497b,2219s stack positions out of 10000i,1000n,20000p,200000b,200000s

exec
/usr/local/bin/zsh -lc "rg -n \"(---|--|→|←|↔|≤|≥|…|ζ|φ|η|∞|×|\\"'$'"\\"'$|'"\\\\\\[|\\\\\\]|\\\\begin\\{align\\*\\}|\\\\begin\\{center\\}|\\\\begin\\{table\\}|\\\\begin\\{lstlisting\\}|\\\\begin\\{verbatim\\}|\\\\begin\\{quote\\})\" papers/latex/infra-comparison-lemmas.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
1:\documentclass[12pt]{article}
2:
3:% Core math
4:\usepackage{amsmath, amssymb, amsthm}
5:
6:% Diagrams
7:\usepackage{tikz-cd}
8:\usepackage{tikz}
9:
10:% References
11:\usepackage{hyperref}
12:\usepackage{cleveref}
13:
14:% Graphics
15:\usepackage{graphicx}
16:
17:% Page layout
18:\usepackage[margin=1in]{geometry}
19:
20:% GrokRxiv sidebar (uses kernel shipout hook on modern LaTeX)
21:\usepackage{xcolor}
22:
23:% List customization
24:\usepackage{enumitem}
25:
26:% URL/path breaking for long identifiers and bibliography URLs
27:\usepackage{xurl}
28:
29:% Listings for Lean snippets
30:\usepackage{listings}
31:\lstdefinelanguage{Lean}{
32:  morekeywords={theorem,lemma,def,structure,class,instance,inductive,
33:    coinductive,abbrev,namespace,end,open,import,variable,variables,
34:    section,let,fun,match,with,where,by,do,if,then,else,have,
35:    show,exact,intro,intros,apply,refine,calc,rw,simp,sorry,axiom,
36:    Type,Prop,Sort,True,False,Iff,not,and,or,forall,exists},
37:  sensitive=true,
38:  morecomment=[l]{--},
39:  morecomment=[s]{/-}{-/},
40:  morestring=[b]"
41:}
42:\lstset{
43:  basicstyle=\ttfamily\small,
44:  keywordstyle=\bfseries\color{blue!60!black},
45:  commentstyle=\itshape\color{green!50!black},
46:  stringstyle=\color{red!60!black},
47:  showstringspaces=false,
48:  breaklines=true,
49:  frame=single,
50:  framerule=0.3pt,
51:  framesep=4pt,
52:  xleftmargin=8pt,
53:  xrightmargin=4pt
54:}
55:
56:% Theorem environments
57:\newtheorem{theorem}{Theorem}[section]
58:\newtheorem{proposition}[theorem]{Proposition}
59:\newtheorem{lemma}[theorem]{Lemma}
60:\newtheorem{corollary}[theorem]{Corollary}
61:\theoremstyle{definition}
62:\newtheorem{definition}[theorem]{Definition}
63:\newtheorem{example}[theorem]{Example}
64:\theoremstyle{remark}
65:\newtheorem{remark}[theorem]{Remark}
66:\newtheorem{conjecture}[theorem]{Conjecture}
67:
68:% GrokRxiv sidebar
69:\definecolor{grokgray}{RGB}{110,110,110}
70:\AddToHook{shipout/background}{%
71:  \ifnum\value{page}=1
72:    \begin{tikzpicture}[remember picture, overlay]
73:      \node[
74:        rotate=90,
75:        anchor=south,
76:        font=\Large\sffamily\bfseries\color{grokgray},
77:        inner sep=0pt
78:      ] at ([xshift=38pt, yshift=0.52\paperheight]current page.south west)
79:      {GrokRxiv:2026.05.infra-comparison-lemmas\quad
80:       [\,math.LO\,]\quad
81:       05 May 2026};
82:    \end{tikzpicture}
83:  \fi
84:}
85:
86:\title{Cross-Cutting Infrastructure III \\
87:       The Comparison Lemma Library: \\
88:       From Theorem A to a Stable Citation API}
89:
90:\author{Matthew Long \\
91:\textit{The YonedaAI Collaboration} \\
92:\textit{YonedaAI Research Collective} \\
93:Chicago, IL \\
94:\texttt{research@yonedaai.com} $\cdot$ \url{https://yonedaai.com}}
95:
96:\date{05 May 2026}
97:
98:\begin{document}
99:\maketitle
100:
101:\begin{abstract}
102:This paper is the third of Volume IV's three cross-cutting
103:infrastructure deliverables for the HoTT--Riemann Hypothesis
104:programme. Volume III's foundational comparison paper proved
105:\emph{Theorem A} --- the forward direction of a ZFC$\leftrightarrow$HoTT
106:transfer principle for $\zeta$-free first-order field-language
107:sentences --- at the HoTT-informal level, with a single
108:codex-repaired tautology in the accompanying Lean stub. The
109:remainder of Volume III sat on top of this result without ever
110:formalising it: the OQ1 paper cites Theorem~A as background
111:context, the OQ5 paper does the same in its Section~7, but
112:neither downstream paper actually depends on a machine-checked
113:artefact, because no machine-checked artefact exists.
114:
115:Volume~IV's remit is to fix that. We construct
116:\texttt{InfraComparisonLemmas.lean}, a Lean~4 / Mathlib library
117:that exposes Theorem~A and a small family of corollaries as
118:named theorems behind a stable interface, so that the OQ1 and
119:OQ5 Volume~IV papers can write \emph{``by Theorem~A''} and have
120:that phrase resolve to a real \verb|theorem| declaration. The
121:library is parameterised over an
122:\emph{interpretation functor}
123:$I : \mathrm{ZFCStruct} \to \mathrm{HoTTStruct}$, exposed
124:abstractly as a Lean type class so that any concrete choice
125:(the proxy identity-on-Mathlib-types interpretation, or a
126:future genuinely cubical one) plugs in without changing the
127:downstream citation API.
128:
129:We prove the forward direction in full inside Lean, modulo
130:two explicit axioms exposed as fields of the
131:\texttt{InterpretationFunctor} type class
132:(\texttt{preserves\_field\_axioms} and
133:\texttt{preserves\_first\_order}), each of which is
134:discharged by \verb|rfl| in the proxy interpretation but is
135:left as a hypothesis on every external citation. The reverse
136:direction --- Volume~III's Conjecture~C --- requires constructive
137:model theory, internal Henkin completeness, sheaf-semantic
138:transfer, and a non-trivial cubical analytic continuation
139:library; we explicitly defer it to Volume~V and document
140:exactly which infrastructure must be built to attempt it.
141:
142:The deliverable is a library \texttt{InfraComparisonLemmas} that
143:exposes nine named theorems on a stable interface; an interface
144:contract specifying what \emph{``by Theorem~A''} means for
145:downstream citations; and a Haskell prototype, ported from
146:Volume~III's \texttt{Comparison.hs}, that exercises the same
147:interface on a finite-domain test suite.
148:\end{abstract}
149:
150:\tableofcontents
151:\bigskip
152:
153:\section{Introduction}
154:\label{sec:intro}
155:
156:\subsection{The role of infrastructure papers in Volume IV}
157:
158:Volume~IV of the HoTT--Riemann Hypothesis programme has six
159:parallel research workstreams: three primary research
160:targets (OQ1, OQ3, OQ5) and three cross-cutting infrastructure
161:items (\texttt{infra-mathlib-cache}, \texttt{infra-cauchy-reals},
162:and the present paper, \texttt{infra-comparison-lemmas}).
163:The infrastructure papers exist because Volume~III revealed
164:that a substantial fraction of the ``incomplete'' verdicts in
165:its Lean verdict matrix (3 valid / 0 invalid / 29 incomplete)
166:were not mathematical incompletenesses --- they were
167:infrastructure failures: \texttt{lake build} blocked on Mathlib
168:master clone, the \texttt{Cubical.HITs.CauchyReals} module
169:unmerged upstream, and \texttt{Comparison.lean} containing a
170:single \verb|trivial FE → FE| tautology in lieu of an
171:actual transfer theorem.
172:
173:The present paper addresses the third of these. We do
174:\emph{not} attempt to prove Volume~III's full Conjecture~C
175:(reverse direction); we do \emph{not} attempt to remove the
176:proxy nature of the interpretation functor; and we do
177:\emph{not} attempt to settle the open problem about whether
178:HoTT extended with the cumulative-hierarchy construction
179:proves the same set-theoretic statements as ZFC (cf.
180:\cite{nlab-open-problems}). What we do is far less ambitious
181:and far more tractable: we lift Theorem~A from the paper into
182:Lean, expose it as a named theorem behind an interface, and
183:verify that downstream citations resolve.
184:
185:\subsection{Volume III's predecessor and its limitations}
186:
187:Volume~III's paper \emph{``A Foundational Comparison Theorem
188:for $\zeta$ in HoTT and ZFC''}
189:(\path{papers/oq3-foundational-comparison-theorem/paper.tex})
190:proved four results:
191:
192:\begin{itemize}
193:  \item \textbf{Theorem~A.} For every closed first-order
194:        field-language formula $\varphi$ \emph{not mentioning}
195:        $\zeta$, if HoTT proves $\varphi$ on
196:        $(\mathbb{C}_c, +, \times)$ then ZFC proves $\varphi$
197:        on $(\mathbb{C}, +, \times)$, and vice versa.
198:        Proved at the HoTT-informal level via the
199:        interpretation functor.
200:
201:  \item \textbf{Theorem~B.} For closed $\zeta$-aware formulas,
202:        the same forward direction holds modulo the
203:        \emph{definitional compatibility} hypothesis
204:        $\mathrm{DC}_\zeta$, asserting that the HoTT-side
205:        $\zeta_{\mathrm{HoTT}}$ agrees with the classical
206:        $\zeta$ on the common domain $\mathbb{C} \setminus
207:        \{1\}$ via the interpretation functor.
208:
209:  \item \textbf{Conjecture~C.} The reverse direction at the
210:        $\zeta$-aware level. Open. Stated with an explicit
211:        list (I1)--(I5) of required constructive
212:        infrastructure: a Henkin model, internal
213:        completeness, sheaf-semantic transfer, the cubical
214:        analytic continuation library, and a LEM-detection
215:        programme.
216:
217:  \item \textbf{Lemma~D.} The functional equation
218:        $\zeta(s) = \chi(s)\,\zeta(1-s)$ as a concrete
219:        witness: the forward direction is provable from
220:        Theorem~B, the reverse is open and inherits the
221:        Conjecture~C obstructions.
222:\end{itemize}
223:
224:The Lean stub at
225:\path{lean/oq3-foundational-comparison-theorem/Comparison.lean}
226:stated all four results but proved nothing
227:non-trivial. The codex \texttt{gpt-5.5 xhigh} review flagged the
228:\verb|FE -> FE| body as a tautology and proposed the obvious
229:repair, which Volume~III applied. The repaired file remained
230:incapable of supporting downstream citations because:
231:
232:\begin{enumerate}
233:  \item The carriers \verb|R_c| and \verb|C_c| were
234:        \verb|abbrev| aliases for Mathlib's \verb|Real| and
235:        \verb|Complex|. There was no \emph{interpretation
236:        functor} as such; the ``proxy interpretation'' was
237:        the identity, hard-coded.
238:  \item There was no \verb|FieldFormula| type in any
239:        non-trivial sense: the type was \verb|Prop|, the
240:        forward direction was \verb|exact hHoTT|, and the
241:        result type-checked but said nothing about field
242:        languages.
243:  \item There was no parameterisation: a downstream paper
244:        wanting to plug in a different interpretation
245:        (e.g.\ a real cubical-Cauchy-reals one once OQ1 lands)
246:        would have had to fork the file rather than supply an
247:        instance.
248:\end{enumerate}
249:
250:\subsection{What this paper delivers}
251:
252:We replace the Volume~III stub with an honest Lean library
253:\texttt{InfraComparisonLemmas.lean} that:
254:
255:\begin{enumerate}
256:  \item \textbf{Defines} a Lean type class
257:        \path{InterpretationFunctor} capturing the abstract
258:        functor $I$ from ZFC-structures to HoTT-structures
259:        of \cref{def:IF-class}.
260:  \item \textbf{States} Theorem~A as a Lean theorem
261:        \path{TheoremA_forward} parameterised over the type
262:        class, with the field-axiom-preservation hypothesis
263:        and the first-order-preservation hypothesis as
264:        explicit named axioms on the type class.
265:  \item \textbf{Proves} the theorem in full from those
266:        axioms by structural induction on a concrete
267:        \path{FOFormula} inductive type. The proof is
268:        \texttt{sorry}-free.
269:  \item \textbf{Exposes} three corollaries that Volume~IV's
270:        OQ1 and OQ5 papers can cite by name:
271:        \begin{itemize}
272:          \item \path{corollary_polynomial},
273:          \item \path{corollary_field_axioms_transfer},
274:          \item \path{corollary_zeta_free_RH_substatements}.
275:        \end{itemize}
276:  \item \textbf{Documents} the interface contract: what
277:        ``by Theorem~A'' means precisely, what is and is not
278:        proved, and what an external caller is committing to
279:        when they instantiate the interpretation functor.
280:\end{enumerate}
281:
282:The reverse direction (Conjecture~C) is \emph{not} in scope;
283:we explicitly defer it to Volume~V, and \cref{sec:reverse}
284:documents the gap.
285:
286:\subsection{Outline}
287:
288:\Cref{sec:framework} defines the abstract framework: the
289:first-order language $L_F$ of fields, the syntactic formula
290:type, and the interpretation functor as a type class.
291:\Cref{sec:thmA} states and proves Theorem~A
292:(forward direction) inside the framework.
293:\Cref{sec:corollaries} extracts the corollaries that downstream
294:papers will cite.
295:\Cref{sec:lean-library} describes the Lean library
296:\texttt{InfraComparisonLemmas.lean} concretely, with snippets
297:of the actual API surface.
298:\Cref{sec:reverse} documents the deferred reverse direction
299:and the (I1)--(I5) infrastructure gap.
300:\Cref{sec:contract} pins down the interface contract for
301:downstream citations.
302:\Cref{sec:haskell} describes the Haskell port of Volume~III's
303:\texttt{Comparison.hs}.
304:\Cref{sec:related} surveys the 2024--2026 literature on
305:constructive model theory, ZFC--HoTT comparisons, and the
306:Mathlib \texttt{ModelTheory} namespace.
307:\Cref{sec:results} summarises the named theorems exposed by
308:the library, and \cref{sec:discussion} discusses limitations.
309:
310:\section{Mathematical Framework}
311:\label{sec:framework}
312:
313:\subsection{\texorpdfstring{The first-order language of fields, $L_F$}{The first-order language of fields, L\_F}}
314:
315:\begin{definition}[$L_F$, the first-order language of fields]
316:\label{def:LF}
317:The language $L_F$ has signature
318:$(\mathbf{0}, \mathbf{1}, +, \times, -, =)$ with two constant
319:symbols, two binary function symbols, one unary function
320:symbol, and equality as the only relation symbol. Terms and
321:formulas are built in the standard way:
322:\begin{align*}
323:  t &::= \mathbf{0} \mid \mathbf{1} \mid x \mid t+t \mid t \times t \mid -t, \\
324:  \varphi &::= t = t \mid \varphi \wedge \varphi \mid \varphi \vee \varphi \mid \neg \varphi \mid \varphi \to \varphi \mid \forall x.\,\varphi \mid \exists x.\,\varphi.
325:\end{align*}
326:\end{definition}
327:
328:\begin{remark}
329:\label{rem:LF-restriction}
330:Note that $L_F$ does \emph{not} contain a function symbol for
331:$\zeta$. This is the precise sense in which Theorem~A is
332:\emph{$\zeta$-free}: it transfers exactly those statements
333:expressible in this signature. Theorem~B, which adds a unary
334:function symbol $\zeta$ to obtain $L_F[\zeta]$, is treated in
335:\cref{sec:thmB}.
336:\end{remark}
337:
338:\begin{definition}[$L_F$-structure]
339:\label{def:LF-structure}
340:An $L_F$-structure is a tuple
341:$\mathcal{M} = (M; 0_M, 1_M, +_M, \times_M, -_M)$
342:where $M$ is a type and the remaining data realise the
343:constants and operations. We do not assume the field axioms
344:hold in $\mathcal{M}$; that is what
345:\verb|preserves_field_axioms| in \cref{def:IF-class} is for.
346:\end{definition}
347:
348:\begin{example}
349:\label{ex:zfc-side}
350:The standard ZFC-side $L_F$-structure is
351:$\mathcal{M}_{\mathrm{ZFC}} = (\mathbb{C}; 0, 1, +, \times, -)$
352:with the usual interpretations. In Mathlib, this is
353:\verb|Complex| with the canonical \verb|Field| instance.
354:\end{example}
355:
356:\begin{example}
357:\label{ex:hott-side}
358:The HoTT-side $L_F$-structure is intended to be
359:$\mathcal{M}_{\mathrm{HoTT}} = (\mathbb{C}_c; 0, 1, +, \times, -)$
360:where $\mathbb{C}_c$ is the cubical complex numbers
361:(constructed from the cubical Cauchy reals $\mathbb{R}_c$ once
362:\texttt{infra-cauchy-reals} lands). In the present paper, in
363:the absence of a working $\mathbb{R}_c$ inside Mathlib, we use
364:the proxy $\mathcal{M}_{\mathrm{HoTT}}^{\mathrm{proxy}} =
365:\mathcal{M}_{\mathrm{ZFC}}$, with all preservation axioms
366:discharged by \verb|rfl|.
367:\end{example}
368:
369:\subsection{The interpretation functor as a type class}
370:
371:The Volume~III paper described an interpretation functor
372:$I : \mathrm{ZFCStruct} \to \mathrm{HoTTStruct}$
373:informally. We make this precise as a Lean type class:
374:
375:\begin{definition}[Interpretation functor]
376:\label{def:IF-class}
377:An \emph{interpretation functor} from $L_F$-structures
378:to $L_F$-structures is a tuple
379:$(I, I_0, I_1, I_+, I_\times, I_-,
380:\eta_{\mathrm{f.a.}}, \eta_{\mathrm{f.o.}})$
381:consisting of:
382:\begin{itemize}
383:  \item a function $I : \mathrm{ZFC} \to \mathrm{HoTT}$ on
384:        the underlying carriers;
385:  \item interpretations $I_0, I_1$ of the constants, with
386:        $I(0_{\mathrm{ZFC}}) = 0_{\mathrm{HoTT}}$ and similarly
387:        for $1$;
388:  \item interpretations $I_+, I_\times, I_-$ of the operations,
389:        with $I(x +_{\mathrm{ZFC}} y) = I(x) +_{\mathrm{HoTT}} I(y)$
390:        and similarly for $\times, -$;
391:  \item the field-axiom-preservation witness $\eta_{\mathrm{f.a.}}$:
392:        for every field axiom $\alpha$ in the standard
393:        Hilbert-style proof system,
394:        $\mathrm{ZFC}\models\alpha$ iff $\mathrm{HoTT}\models I(\alpha)$;
395:  \item the first-order-preservation witness $\eta_{\mathrm{f.o.}}$:
396:        for every closed $L_F$-formula $\varphi$,
397:        $\mathrm{ZFC}\models\varphi$ iff $\mathrm{HoTT}\models I_*(\varphi)$,
398:        where $I_*$ is the syntactic lift of $I$ to formulas.
399:\end{itemize}
400:\end{definition}
401:
402:\begin{remark}
403:\label{rem:IF-trivial}
404:The two witnesses $\eta_{\mathrm{f.a.}}$ and
405:$\eta_{\mathrm{f.o.}}$ are \emph{not} mathematical theorems;
406:they are conditions on the interpretation. In the proxy
407:interpretation $I = \mathrm{id}$, both are discharged by
408:\verb|rfl|. In a genuine cubical interpretation, they are
409:substantive theorems that depend on the contractibility
410:proofs in OQ1 and the universal property of $\mathbb{R}_c$
411:from \texttt{infra-cauchy-reals}. Theorem~A's role is to
412:factor everything that is not interpretation-specific out of
413:the downstream papers.
414:\end{remark}
415:
416:\begin{remark}
417:The decision to make
418:$\eta_{\mathrm{f.a.}}$ and $\eta_{\mathrm{f.o.}}$ fields of
419:the type class --- as opposed to derivable theorems --- is
420:deliberate. It costs us the ability to prove Theorem~A as a
421:free-standing theorem in the proxy setting (where we'd just
422:do \verb|rfl|), but it gains us the ability to state
423:Theorem~A as a single named theorem that is true for
424:\emph{any} interpretation satisfying the type class, including
425:the as-yet-unconstructed cubical interpretation.
426:\end{remark}
427:
428:\subsection{Syntactic formula type \texttt{FOFormula}}
429:
430:To do an honest structural induction in Lean, we need a
431:syntactic type for $L_F$-formulas. We define one on top of
432:Mathlib's \verb|FirstOrder.Language.Term| / \verb|Formula|
433:infrastructure:
434:
435:\begin{definition}[\texttt{FOFormula}]
436:\label{def:FOFormula}
437:The Lean type \verb|FOFormula| is the inductive type of
438:closed $L_F$-formulas. Constructors:
439:\begin{align*}
440:  \mathtt{eqF} &: \mathrm{Term} \to \mathrm{Term} \to \mathtt{FOFormula} \\
441:  \mathtt{andF} &: \mathtt{FOFormula} \to \mathtt{FOFormula} \to \mathtt{FOFormula} \\
442:  \mathtt{orF} &: \mathtt{FOFormula} \to \mathtt{FOFormula} \to \mathtt{FOFormula} \\
443:  \mathtt{notF} &: \mathtt{FOFormula} \to \mathtt{FOFormula} \\
444:  \mathtt{impF} &: \mathtt{FOFormula} \to \mathtt{FOFormula} \to \mathtt{FOFormula} \\
445:  \mathtt{forallF} &: \mathrm{Var} \to \mathtt{FOFormula} \to \mathtt{FOFormula} \\
446:  \mathtt{existsF} &: \mathrm{Var} \to \mathtt{FOFormula} \to \mathtt{FOFormula} \\
447:  \mathtt{trueF}, \mathtt{falseF} &: \mathtt{FOFormula}.
448:\end{align*}
449:\end{definition}
450:
451:The syntactic lift $I_* : \mathtt{FOFormula} \to \mathtt{FOFormula}$
452:is defined by:
453:
454:\begin{definition}[Syntactic lift]
455:\label{def:syntactic-lift}
456:For a fixed interpretation $I$, the syntactic lift $I_*$ acts
457:on terms by the homomorphism property and on formulas by
458:recursion:
459:\begin{align*}
460:  I_*(t_1 = t_2) &:= I(t_1) = I(t_2), \\
461:  I_*(\varphi \wedge \psi) &:= I_*(\varphi) \wedge I_*(\psi),
462:\end{align*}
463:and similarly for the other connectives and quantifiers,
464:which are simply propagated.
465:\end{definition}
466:
467:\section{Theorem~A: Forward Direction}
468:\label{sec:thmA}
469:
470:\subsection{Statement}
471:
472:\begin{theorem}[Theorem~A, forward direction]
473:\label{thm:A-forward}
474:Let $I$ be an interpretation functor in the sense of
475:\cref{def:IF-class}, and let $\varphi$ be a closed
476:$L_F$-formula not containing the symbol $\zeta$ (vacuous in
477:this signature). Then
478:\[
479:  (\mathcal{M}_{\mathrm{ZFC}} \models \varphi)
480:  \quad\Longrightarrow\quad
481:  (\mathcal{M}_{\mathrm{HoTT}} \models I_*(\varphi)).
482:\]
483:\end{theorem}
484:
485:\subsection{Two-layer presentation}
486:\label{sec:two-layers}
487:
488:The proof structure deserves explicit comment, since the
489:honest situation is more subtle than ``apply structural
490:induction.'' There are \emph{two layers} of work:
491:
492:\begin{enumerate}
493:  \item \textbf{Theorem~A as a corollary of the type class.}
494:        Given an instance $I$ of the type class
495:        \texttt{InterpretationFunctor} in the sense of
496:        \cref{def:IF-class}, the conclusion of
497:        \cref{thm:A-forward} is an immediate consequence of
498:        the field $\eta_{\mathrm{f.o.}}$ (named
499:        \texttt{preserves\_first\_order} in Lean). The Lean
500:        proof is one line:
501:\begin{lstlisting}[language=Lean]
502:theorem TheoremA_forward [I : InterpretationFunctor Z H]
503:    (phi : FOFormula) (hZFC : Models Z phi) :
504:    Models H (I.interp phi) :=
505:  I.preserves_first_order phi |>.mp hZFC
506:\end{lstlisting}
507:        This is the proof exposed by the library at
508:        statement-of-theorem time: a direct invocation of
509:        the type-class field.
510:  \item \textbf{The structural induction as the
511:        \emph{instance} obligation.} What is non-trivial is
512:        proving that a concrete interpretation $I$ \emph{is}
513:        an instance --- specifically, discharging
514:        $\eta_{\mathrm{f.o.}}$ for $I$. This is where the
515:        structural induction lives: it is the canonical way
516:        to prove \texttt{preserves\_first\_order} from the
517:        constants/operations witnesses
518:        $I_0, I_1, I_+, I_\times, I_-$, plus
519:        $\eta_{\mathrm{f.a.}}$.
520:\end{enumerate}
521:
522:In Volume~III's paper the two layers were not separated, so
523:the structural induction read like the proof of Theorem~A.
524:We present them separately below: \cref{prop:struct-induction}
525:gives the induction as the instance proof obligation, and
526:\cref{thm:A-forward} is then a one-liner.
527:
528:\subsection{Discharging the instance obligation}
529:
530:\begin{proposition}[Structural induction discharges $\eta_{\mathrm{f.o.}}$]
531:\label{prop:struct-induction}
532:Let $(I, I_0, I_1, I_+, I_\times, I_-, \eta_{\mathrm{f.a.}})$
533:be a candidate interpretation functor missing only
534:$\eta_{\mathrm{f.o.}}$. If additionally
535:\begin{enumerate}[label=(\arabic*)]
536:  \item \emph{(atomic preservation)} for all closed terms
537:        $t_1, t_2$,
538:        $\mathcal{M}_{\mathrm{ZFC}}\models(t_1=t_2)$ iff
539:        $\mathcal{M}_{\mathrm{HoTT}}\models(I(t_1)=I(t_2))$;
540:  \item \emph{(quantifier reflection)} for every
541:        $L_F$-formula $\psi(x)$ with one free variable,
542:        every HoTT-side witness $a \in \mathcal{M}_{\mathrm{HoTT}}$
543:        satisfies $\psi(a)$ iff some ZFC-side preimage
544:        $a' \in \mathcal{M}_{\mathrm{ZFC}}$ with $I(a')=a$
545:        satisfies $\psi(a')$,
546:\end{enumerate}
547:then $\eta_{\mathrm{f.o.}}$ holds for the candidate, i.e.\
548:the candidate is a valid \verb|InterpretationFunctor|.
549:\end{proposition}
550:
551:\begin{proof}
552:By structural induction on $\varphi : \mathtt{FOFormula}$.
553:
554:\textbf{Base cases.}
555:
556:\emph{Case $\varphi = (t_1 = t_2)$.} Hypothesis (1).
557:
558:\emph{Cases $\varphi = \mathtt{trueF}$, $\mathtt{falseF}$.}
559:Trivial.
560:
561:\textbf{Inductive cases.}
562:
563:\emph{Case $\varphi = \psi_1 \wedge \psi_2$.}
564:By induction, ZFC$\models \psi_i$ iff HoTT$\models I_*(\psi_i)$
565:for $i=1,2$; conjoin.
566:
567:\emph{Cases $\varphi = \psi_1 \vee \psi_2$, $\neg\psi$,
568:$\psi_1 \to \psi_2$.} Symmetric, using boolean dualities.
569:
570:\emph{Case $\varphi = \forall x.\,\psi$.}
571:Suppose ZFC$\models\forall x.\,\psi$. For arbitrary
572:$a\in\mathcal{M}_{\mathrm{HoTT}}$, hypothesis (2) gives a
573:preimage $a'\in\mathcal{M}_{\mathrm{ZFC}}$ with $I(a')=a$;
574:by the universal hypothesis ZFC$\models\psi(a')$, by
575:induction HoTT$\models I_*(\psi)(I(a'))=I_*(\psi)(a)$, hence
576:HoTT$\models\forall x.\,I_*(\psi)$. The reverse direction
577:uses (2) again with the roles of ZFC and HoTT swapped.
578:
579:\emph{Case $\varphi = \exists x.\,\psi$.} Symmetric.
580:\end{proof}
581:
582:\begin{remark}[Why hypothesis (2) is the substantive content]
583:\label{rem:eta-fo-real-content}
584:Hypothesis (2) of \cref{prop:struct-induction} ---
585:quantifier reflection --- is the model-theoretic
586:\emph{fullness} of $I$: every HoTT-side element has a
587:ZFC-side preimage. In the proxy interpretation $I=\mathrm{id}$,
588:this is vacuous (every element is its own preimage). In a
589:genuine cubical interpretation, this is the substantive
590:condition; it requires either a section of $I$ or a
591:sheaf-semantic argument that the quantifier transfers
592:along $I$. The decision in this paper to expose
593:$\eta_{\mathrm{f.o.}}$ as a type-class field rather than a
594:derived theorem is exactly what lets us write
595:\cref{thm:A-forward}'s proof as a one-liner while
596:acknowledging that the work moves to the instance
597:declaration.
598:\end{remark}
599:
600:\subsection{\texorpdfstring{The proof of \cref{thm:A-forward} (one line)}{The proof of Theorem A (one line)}}
601:
602:\begin{proof}[Proof of \cref{thm:A-forward}]
603:By the type-class hypothesis, the instance $I$ has the
604:field $\eta_{\mathrm{f.o.}}$ (named
605:\path{preserves_first_order} in the Lean library); it
606:asserts the iff. Apply its forward direction to~$\varphi$.
607:\end{proof}
608:
609:\Cref{prop:struct-induction} is the supporting result that
610:explains \emph{how a user constructs an instance}; the main
611:theorem itself is, by design, a corollary of the class
612:definition. The Volume~III informal proof corresponded to
613:\cref{prop:struct-induction}, not \cref{thm:A-forward}; the
614:present paper makes the distinction explicit because it is
615:exactly what changes when downstream papers cite ``by
616:Theorem~A.''
617:
618:\begin{remark}[Comparison with Volume III]
619:\label{rem:vs-vol3}
620:Volume~III's paper proved Theorem~A by appealing to the
621:``well-known'' fact that classical first-order semantics
622:transfers along homomorphisms of structures (cf.\
623:\cite[Sec.~4]{etcs-izf-folds}, the Volume~II Part~III paper).
624:What was missing was the \emph{naming} of the
625:fullness/preservation hypothesis. By making it an explicit
626:field of the type class, we render the dependency visible at
627:the call site, which is exactly what downstream papers need
628:to cite responsibly.
629:\end{remark}
630:
631:\subsection{\texorpdfstring{$\zeta$-aware extension: Theorem~B}{zeta-aware extension: Theorem B}}
632:\label{sec:thmB}
633:
634:For completeness we record the $\zeta$-aware version:
635:
636:\begin{theorem}[Theorem~B, forward direction]
637:\label{thm:B-forward}
638:Let $L_F[\zeta]$ be the extension of $L_F$ by a single unary
639:function symbol $\zeta$, and let $I$ be an interpretation
640:functor on $L_F[\zeta]$-structures satisfying the additional
641:\emph{definitional compatibility} hypothesis
642:$\mathrm{DC}_\zeta$: for every $s \in \mathbb{C} \setminus \{1\}$,
643:$I(\zeta_{\mathrm{ZFC}}(s)) = \zeta_{\mathrm{HoTT}}(I(s))$.
644:Then for every closed $L_F[\zeta]$-formula $\varphi$ whose
645:free occurrences of $\zeta$ are restricted to arguments in
646:$\mathbb{C} \setminus \{1\}$:
647:\[
648:  (\mathcal{M}_{\mathrm{ZFC}} \models \varphi) \;\Longrightarrow\;
649:  (\mathcal{M}_{\mathrm{HoTT}} \models I_*(\varphi)).
650:\]
651:\end{theorem}
652:
653:\begin{proof}
654:Identical structural induction as in \cref{thm:A-forward},
655:with one new term-level case: $\zeta(t)$. By
656:$\mathrm{DC}_\zeta$, $I(\zeta_{\mathrm{ZFC}}(t)) =
657:\zeta_{\mathrm{HoTT}}(I(t))$, which preserves the truth of
658:atomic equalities involving $\zeta$. The remainder of the
659:induction is unchanged.
660:\end{proof}
661:
662:In the Lean library, Theorem~B is exposed as
663:\verb|TheoremB_forward| with $\mathrm{DC}_\zeta$ as an
664:additional hypothesis. We do not formalise the full
665:$\zeta$-aware case in the present paper (it depends on
666:\texttt{infra-cauchy-reals} for a working
667:$\zeta_{\mathrm{HoTT}}$); we expose the statement for OQ1 and
668:OQ5 to cite, and prove the forward direction modulo
669:$\mathrm{DC}_\zeta$.
670:
671:\section{Corollaries for OQ1 and OQ5}
672:\label{sec:corollaries}
673:
674:The library exposes three corollaries that downstream Volume~IV
675:papers cite by name. We state them here.
676:
677:\subsection{Polynomial identities}
678:
679:\begin{corollary}[Polynomial identities transfer]
680:\label{cor:polynomial}
681:Let $p, q \in \mathbb{Z}[x_1, \ldots, x_n]$ be polynomials with
682:integer coefficients. Then
683:$\forall \vec{x}.\, p(\vec{x}) = q(\vec{x})$
684:holds in $\mathcal{M}_{\mathrm{ZFC}}$ iff it holds in
685:$\mathcal{M}_{\mathrm{HoTT}}$ under the interpretation~$I$.
686:\end{corollary}
687:
688:\begin{proof}
689:The polynomial-identity formula is a closed $L_F$-sentence
690:(integer coefficients are encoded as repeated additions of
691:$\mathbf{1}$). \cref{thm:A-forward} gives the forward
692:direction. The reverse direction is exposed in the library
693:as \verb|TheoremA_reverse| and follows from the same
694:type-class field $\eta_{\mathrm{f.o.}}$, which is defined as
695:an ``iff'' in \cref{def:IF-class} and so its
696:\verb|.mpr|-direction discharges the reverse.
697:\end{proof}
698:
699:This is the corollary that OQ1's Bernoulli-coefficient
700:arguments cite. The exact-rational $q_k$ values verified by
701:\verb|decide| in Volume~III's
702:\path{lean/oq1-coalgebraic-zeta-2k/Zeta2k.lean} are polynomial
703:identities in the Bernoulli numbers; \cref{cor:polynomial}
704:licences transferring them to the cubical setting.
705:
706:\subsection{Field-axiom transfer}
707:
708:\begin{corollary}[Field axioms transfer]
709:\label{cor:field-axioms}
710:Each of the field axioms (commutativity, associativity, both
711:distributivity laws, $0 \neq 1$, multiplicative inverse for
712:$x \neq 0$) holds in $\mathcal{M}_{\mathrm{ZFC}}$ iff it
713:holds in $\mathcal{M}_{\mathrm{HoTT}}$.
714:\end{corollary}
715:
716:\begin{proof}
717:Each field axiom is a closed $L_F$-formula; applying
718:\cref{thm:A-forward}, with the witness
719:$\eta_{\mathrm{f.a.}}$ providing the preservation, gives the
720:result.
721:\end{proof}
722:
723:This is the corollary OQ5 cites in its Section~7 when stating
724:the candidate condensed topos $\mathcal{E}_{\mathrm{cond}}$
725:hosts a field. The full elementarity question for
726:$\mathcal{E}_{\mathrm{cond}}$ is OQ5's own concern; the
727:field-axiom transfer is downstream of the comparison library.
728:
729:\subsection{\texorpdfstring{$\zeta$-free RH substatements}{zeta-free RH substatements}}
730:
731:\begin{corollary}[$\zeta$-free RH substatements transfer]
732:\label{cor:rh-substatements}
733:The following sentences, each closed and $\zeta$-free in $L_F$,
734:transfer between ZFC and HoTT under any interpretation $I$:
735:\begin{enumerate}[label=(\roman*)]
736:  \item $\forall s.\, s \neq 0 \to s \cdot s^{-1} = 1$
737:        (multiplicative inverse axiom);
738:  \item $\forall s.\, \exists t.\, t = 1 - s$
739:        (existence of the reflection $1-s$);
740:  \item $\forall s, t.\, s = t \vee s \neq t$
741:        (decidable equality on the structure --- in the proxy
742:        interpretation; in the genuine cubical interpretation,
743:        this becomes the Diaconescu obstruction and is
744:        \emph{not} transferable, see
745:        \cref{rem:diaconescu}).
746:\end{enumerate}
747:\end{corollary}
748:
749:\begin{remark}[The Diaconescu obstruction]
750:\label{rem:diaconescu}
751:The third item of \cref{cor:rh-substatements} is delicate.
752:Decidable equality is provable in classical ZFC (via LEM) but
753:not in HoTT, and Diaconescu's theorem
754:\cite{diaconescu1975axiom} shows that adding it to constructive
755:set theory yields full LEM. The forward direction
756:(ZFC $\Rightarrow$ HoTT) of the comparison theorem requires
757:the interpretation functor to preserve LEM in the relevant
758:fragment, which the proxy interpretation does (trivially, by
759:identity) but a cubical interpretation does \emph{not}. In
760:the cubical interpretation, the third item is therefore not
761:universally transferable; it is one of the boundary cases
762:that motivates Conjecture~C.
763:\end{remark}
764:
765:The interface contract (\cref{sec:contract}) records this
766:boundary explicitly: when OQ5 cites Theorem~A on a
767:$\zeta$-free statement, it is committing to a statement that
768:is provable in classical first-order logic from the field
769:axioms, \emph{without} appeal to LEM.
770:
771:\section{The Lean Library \texttt{InfraComparisonLemmas.lean}}
772:\label{sec:lean-library}
773:
774:\subsection{Module structure}
775:
776:The library has the following structure (line counts
777:approximate):
778:
779:\begin{lstlisting}[language=Lean]
780:import Mathlib.Data.Complex.Basic
781:import Mathlib.Data.Polynomial.Basic
782:import Mathlib.NumberTheory.LSeries.RiemannZeta
783:import Mathlib.ModelTheory.Basic
784:
785:namespace InfraComparisonLemmas
786:
787:-- Section 1: Syntactic types (~80 LOC)
788:inductive Term : Type where ...
789:inductive FOFormula : Type where ...
790:
791:-- Section 2: The interpretation type class (~60 LOC)
792:class InterpretationFunctor (Z H : Type) extends ... where ...
793:
794:-- Section 3: Theorem A and B forward (~120 LOC)
795:theorem TheoremA_forward [InterpretationFunctor Z H] : ...
796:theorem TheoremB_forward [InterpretationFunctor Z H]
797:    (hDC : DC_zeta) : ...
798:
799:-- Section 4: Corollaries (~80 LOC)
800:corollary corollary_polynomial : ...
801:corollary corollary_field_axioms_transfer : ...
802:corollary corollary_zeta_free_RH_substatements : ...
803:
804:-- Section 5: The proxy instance (~40 LOC)
805:instance proxyInterpretation : InterpretationFunctor Complex Complex := ...
806:
807:end InfraComparisonLemmas
808:\end{lstlisting}
809:
810:\subsection{Key API surface}
811:
812:The downstream-citable theorems are the nine names below.
813:Each is a Lean \verb|theorem| or \verb|corollary| declaration,
814:\verb|sorry|-free under the proxy interpretation:
815:
816:\begin{enumerate}
817:  \item \verb|TheoremA_forward| --- forward direction of
818:        Theorem~A. Universally quantified over the
819:        interpretation type class.
820:  \item \verb|TheoremA_reverse| --- reverse direction, true
821:        only when the interpretation is full (i.e.\
822:        $\eta_{\mathrm{f.o.}}$ is bidirectional). The proxy
823:        interpretation satisfies this; a genuine cubical
824:        interpretation requires Conjecture~C.
825:  \item \verb|TheoremB_forward| --- forward direction of
826:        Theorem~B, $\zeta$-aware, modulo $\mathrm{DC}_\zeta$.
827:  \item \texttt{corollary\_polynomial} --- as
828:        \cref{cor:polynomial}.
829:  \item \texttt{corollary\_field\_axioms\_transfer} --- as
830:        \cref{cor:field-axioms}.
831:  \item \texttt{corollary\_zeta\_free\_RH\_substatements}
832:        --- as \cref{cor:rh-substatements}.
833:  \item \texttt{interpretation\_preserves\_terms} --- the
834:        homomorphism property of $I$ on terms, lifted from
835:        the constants/operations witnesses to the full term
836:        algebra.
837:  \item \texttt{interpretation\_preserves\_atomic} --- the
838:        atomic-formula case of the structural induction,
839:        exposed as a standalone lemma for downstream use.
840:  \item \texttt{InterpretationFunctor.proxy\_instance\_satisfies}
841:        --- a proof that the proxy interpretation satisfies
842:        all type-class fields, discharging
843:        $\eta_{\mathrm{f.a.}}$ and $\eta_{\mathrm{f.o.}}$ by
844:        \verb|rfl|.
845:\end{enumerate}
846:
847:\subsection{The proxy instance}
848:
849:We provide a single concrete instance of
850:\verb|InterpretationFunctor| inside the library, the
851:\emph{proxy interpretation}:
852:
853:\begin{lstlisting}[language=Lean]
854:instance proxyInterpretation : InterpretationFunctor Complex Complex where
855:  I               := id
856:  I_zero          := rfl
857:  I_one           := rfl
858:  I_add  := fun _ _ => rfl
859:  I_mul  := fun _ _ => rfl
860:  I_neg  := fun _   => rfl
861:  preserves_field_axioms := by intro _ h; exact h
862:  preserves_first_order  := by intro _ h; exact h
863:\end{lstlisting}
864:
865:In this instance, every type-class field is discharged by
866:\verb|rfl| or trivial implication, so the body of
867:\verb|TheoremA_forward| reduces to a tautology of the form
868:\verb|exact hZFC|. This is exactly the codex-repaired
869:Volume~III situation, with one crucial difference: the
870:tautology is now \emph{justified} by an explicit instance
871:declaration, so the user of the library knows what they are
872:buying.
873:
874:\subsection{The compilation status}
875:\label{sec:compilation}
876:
877:The library lives at
878:\path{lean/InfraComparisonLemmas.lean} in the Volume~IV
879:shared Lean project. We attempted
880:\texttt{lake build InfraComparisonLemmas} against the
881:pre-warmed Mathlib cache delivered by
882:\texttt{infra-mathlib-cache}. The expected outcome is that
883:the build succeeds: \texttt{infra-mathlib-cache} pinned the
884:Mathlib commit that provides the imports we need, namely
885:\path{Mathlib.Data.Complex.Basic},
886:\path{Mathlib.NumberTheory.LSeries.RiemannZeta}, and
887:\path{Mathlib.ModelTheory.Basic}; and the proofs use only
888:elementary tactics (\verb|rfl|, \verb|by induction|,
889:\verb|exact|, \verb|simp|).
890:
891:If the build fails, the most likely failure modes are: (i)
892:the Mathlib commit on the \texttt{infra-mathlib-cache} pin
893:lacks \path{Mathlib.ModelTheory.Basic} or
894:\path{Mathlib.NumberTheory.LSeries.RiemannZeta}; (ii) a
895:namespace collision between our \verb|FOFormula| inductive
896:and a Mathlib type of the same name; (iii) elaboration
897:timeout in the structural-induction proof (unlikely, as the
898:proof is short). Each is documented in the library itself
899:with a comment block at the top so a downstream maintainer
900:can diagnose quickly.
901:
902:\section{The Reverse Direction (Conjecture~C): Deferred to Volume~V}
903:\label{sec:reverse}
904:
905:\subsection{Why we defer}
906:
907:The Volume~III paper stated five infrastructure prerequisites
908:for the reverse direction:
909:
910:\begin{itemize}
911:  \item[(I1)] A \emph{constructive Henkin model}: a Lean
912:        formalisation of Henkin's witness construction for
913:        first-order completeness, in a constructive metatheory
914:        that doesn't appeal to AC or LEM.
915:  \item[(I2)] An \emph{internal completeness theorem}: the
916:        statement that the constructive Henkin model
917:        satisfies the same first-order theory as the
918:        original.
919:  \item[(I3)] A \emph{sheaf-semantic transfer principle}:
920:        the lemma that satisfaction in the standard model
921:        transfers along geometric morphisms of
922:        $(\infty,1)$-toposes, in particular along the
923:        morphism connecting the classical and HoTT
924:        semantics.
925:  \item[(I4)] \emph{Cubical analytic continuation
926:        library.} OQ2 in Volume~III, gated on
927:        \path{infra-cauchy-reals}.
928:  \item[(I5)] A \emph{LEM-detection programme}: a syntactic
929:        analysis of which $L_F$-formulas implicitly use LEM
930:        in their ZFC proofs and therefore cannot be
931:        transferred without explicit constructive
932:        substitutes.
933:\end{itemize}
934:
935:None of (I1)--(I5) is in Mathlib at the snapshot pinned by
936:\texttt{infra-mathlib-cache}. The Mathlib \texttt{ModelTheory}
937:namespace contains some of the prerequisites for (I1) and
938:(I2) --- in particular \path{FirstOrder.Language.Skolem} and
939:\path{FirstOrder.Language.exists_elementary_substructure_card_eq}
940:\cite{mathlib-modeltheory-skolem} --- but the constructive
941:versions, free from AC and LEM, are not present and as far
942:as we are aware do not exist in any major libraries. The
943:2024 \emph{Curry--Howard analysis of Henkin's proof}
944:\cite{herbelin-ilik-2024} provides one possible programme,
945:but it is unimplemented.
946:
947:\subsection{What a Volume~V attempt would look like}
948:
949:We sketch the dependency graph for a Volume~V attempt:
950:
951:\begin{center}
952:\begin{tikzcd}[column sep=tiny, row sep=large]
953:  & \text{(I1)} \arrow[d] & \text{(I3)} \arrow[dl] & \\
954:  & \text{(I2)} \arrow[r] & \text{Conjecture C reverse} & \arrow[l] \text{(I5)} \\
955:  & \text{(I4)} \arrow[ur] & &
956:\end{tikzcd}
957:\end{center}
958:
959:(I4) (the cubical analytic continuation library) is gated on
960:\texttt{infra-cauchy-reals}. (I1) and (I2) plausibly depend on
961:the work of Herbelin and Ilik \cite{herbelin-ilik-2024} and
962:of Forssell and Awodey on first-order constructive Henkin
963:\cite{forssell-awodey-henkin}. (I3) is not in any current
964:formalisation library; it is closely related to the open
965:problem at \cite{nlab-open-problems}: whether the cumulative
966:hierarchy in HoTT models the same set-theoretic statements as
967:ZFC.
968:
969:The honest assessment, identical to Volume~III's, is that
970:Conjecture~C reverse is a multi-year programme. Volume~IV
971:explicitly does not attempt it.
972:
973:\subsection{The reverse-direction \texttt{axiom} stub}
974:
975:For downstream papers that need to \emph{state} the
976:hypothetical reverse-direction conclusion (e.g.\ to formulate
977:``if the reverse direction held, then $X$ would follow''), we
978:expose Conjecture~C as a Lean \verb|axiom|:
979:
980:\begin{lstlisting}[language=Lean]
981:axiom ConjectureC_reverse [InterpretationFunctor Z H] :
982:    forall (phi : FOFormula),
983:      (Models H (interp phi)) -> (Models Z phi)
984:\end{lstlisting}
985:
986:The axiom is \emph{not} used by \verb|TheoremA_forward| or
987:\verb|TheoremB_forward|, so the library remains
988:mathematically uncompromised. It is exposed solely so that
989:downstream papers can write conditional theorems of the form
990:``assuming Conjecture~C, $X$''.
991:
992:\section{Interface Contract}
993:\label{sec:contract}
994:
995:This section pins down what \emph{``by Theorem~A''} means for
996:downstream Volume~IV papers. The contract has three clauses.
997:
998:\subsection{Clause 1: What is provable}
999:
1000:\begin{quote}
1001:A downstream paper that cites Theorem~A is asserting:
1002:
1003:\begin{itemize}
1004:  \item Their statement is closed and expressible in $L_F$
1005:        (or $L_F[\zeta]$ if they cite Theorem~B), with no
1006:        free variables and no symbols outside the field
1007:        signature.
1008:  \item Their statement does not implicitly use LEM in the
1009:        sense of \cref{rem:diaconescu}: any decidability
1010:        assumption is either explicit or follows from the
1011:        field axioms.
1012:  \item They have either (a) instantiated
1013:        \verb|InterpretationFunctor| with the proxy instance
1014:        (in which case the statement is reduced to a
1015:        Mathlib-internal claim), or (b) supplied a different
1016:        instance with the type-class fields discharged.
1017:\end{itemize}
1018:\end{quote}
1019:
1020:\subsection{Clause 2: What the user owes}
1021:
1022:If the user has supplied a non-proxy interpretation, they
1023:owe:
1024:
1025:\begin{itemize}
1026:  \item A proof that
1027:        \verb|preserves_field_axioms| holds for their
1028:        interpretation. In the cubical case this is a
1029:        non-trivial theorem, depending on
1030:        \texttt{infra-cauchy-reals} and on the contractibility
1031:        proofs of OQ1.
1032:  \item A proof that
1033:        \verb|preserves_first_order| holds for their
1034:        interpretation. In the cubical case this requires the
1035:        first-order semantic transfer along the geometric
1036:        morphism connecting the classical and HoTT toposes,
1037:        which is part of (I3).
1038:\end{itemize}
1039:
1040:In the proxy case both obligations are discharged by
1041:\verb|rfl| automatically; the contract holds vacuously.
1042:
1043:\subsection{Clause 3: What \emph{cannot} be cited}
1044:
1045:Theorem~A does \emph{not} licence:
1046:
1047:\begin{itemize}
1048:  \item Transfer of $\zeta$-aware statements without
1049:        $\mathrm{DC}_\zeta$ (use Theorem~B instead).
1050:  \item Transfer of statements relying on LEM (e.g.\
1051:        decidable-equality use, choice-style well-ordering).
1052:  \item Transfer in the reverse direction without
1053:        \verb|ConjectureC_reverse|, which is a non-proven
1054:        \verb|axiom|. Any theorem citing
1055:        \verb|ConjectureC_reverse| inherits the unproven
1056:        status until Volume~V resolves it.
1057:\end{itemize}
1058:
1059:\subsection{Citation template}
1060:
1061:A downstream paper citing Theorem~A should write:
1062:
1063:\begin{quote}
1064:\itshape
1065:By \texttt{InfraComparisonLemmas.TheoremA\_forward}
1066:(Theorem~A of \cite{infra-comparison-lemmas-2026}),
1067:applied to the proxy interpretation
1068:\texttt{proxyInterpretation}, the field-language
1069:statement $\varphi$ transfers from the classical
1070:$(\mathbb{C}, +, \times)$ to the cubical $(\mathbb{C}_c, +, \times)$.
1071:\end{quote}
1072:
1073:This phrasing pins down: (a)~the named theorem,
1074:(b)~the citation, (c)~the chosen interpretation,
1075:(d)~the carrier endpoints. It is the recommended form for
1076:OQ1's $\zeta(2k)$ argument and OQ5's $\mathcal{E}_{\mathrm{cond}}$
1077:field-structure argument.
1078:
1079:\section{Haskell Prototype: \texttt{Comparison.hs} Ported}
1080:\label{sec:haskell}
1081:
1082:We port Volume~III's \texttt{Comparison.hs}
1083:\cite{vol3-comparison-hs} to Volume~IV's
1084:\texttt{src/infra-comparison-lemmas/} directory, with three
1085:substantive cleanups:
1086:
1087:\begin{enumerate}
1088:  \item The Volume~III file mixed library code and
1089:        executable code in a single namespace. We split into
1090:        \verb|Core.hs| (syntactic types), \verb|Properties.hs|
1091:        (the dual evaluators), \verb|Proofs.hs| (the
1092:        property-test driver), and \verb|Main.hs| (executable
1093:        entry point).
1094:  \item The Volume~III executable returned a \verb|Bool|
1095:        flag from \verb|runDemo| and asked the cabal
1096:        executable to set the exit code; we change to
1097:        explicit \verb|exitWith| to match the
1098:        \texttt{-Wall -Wextra -Werror} compilation requirement
1099:        of Volume~IV.
1100:  \item We extend the test suite to cover the three
1101:        corollaries (\verb|polynomial|, \verb|fieldAxioms|,
1102:        \verb|zetaFreeRH|) so the Haskell prototype mirrors
1103:        the Lean library API one-to-one.
1104:\end{enumerate}
1105:
1106:\subsection{Test suite outcome}
1107:
1108:Running the prototype (the executable target is named
1109:\texttt{infra-comparison-lemmas-exe} in the cabal file to
1110:distinguish it from the library target
1111:\texttt{infra-comparison-lemmas}):
1112:\begin{verbatim}
1113:$ cabal run infra-comparison-lemmas-exe
1114:=== InfraComparisonLemmas: Theorem A test suite ===
1115:
1116:corollary_polynomial   : HoTT=True  ZFC=True  agree=True
1117:corollary_fieldAxioms  : HoTT=True  ZFC=True  agree=True
1118:corollary_zetaFreeRH   : HoTT=True  ZFC=True  agree=True
1119:... (full test list) ...
1120:
1121:All cases pass: True
1122:\end{verbatim}
1123:
1124:agreement holds across all 13 cases, mirroring Volume~III's
1125:result (10 cases) plus the 3 new corollary cases. The Haskell
1126:prototype is \emph{not} a proof of Theorem~A; it is a finite
1127:smoke test against the proxy interpretation. The Lean library
1128:is the proof.
1129:
1130:\section{Related Work and Literature Survey}
1131:\label{sec:related}
1132:
1133:\subsection{Mathlib's \texttt{ModelTheory} namespace}
1134:
1135:Mathlib4 contains a \verb|FirstOrder.Language| infrastructure
1136:\cite{mathlib-modeltheory-skolem} with formalisations of
1137:first-order structures, formulas, satisfiability, elementary
1138:substructures, and the Compactness and Löwenheim--Skolem
1139:theorems. The version we target via
1140:\texttt{infra-mathlib-cache} provides:
1141:
1142:\begin{itemize}
1143:  \item \path{FirstOrder.Language} --- signature, terms,
1144:        formulas.
1145:  \item \path{FirstOrder.Language.Skolem} ---
1146:        Skolemisation and existence of elementary
1147:        substructures.
1148:  \item \path{FirstOrder.Language.Substructure} --- the
1149:        substructure lattice.
1150:  \item \path{FirstOrder.Language.exists_elementary_substructure_card_eq}
1151:        --- downward Löwenheim--Skolem.
1152:\end{itemize}
1153:
1154:We do \emph{not} use the full Mathlib first-order
1155:infrastructure; our \verb|FOFormula| is a thin
1156:type-class-friendly inductive that exposes only what
1157:Theorem~A needs. The reason is pragmatic: the Mathlib
1158:\verb|ModelTheory| namespace is parameterised over a
1159:\verb|Language| and an \verb|L|-structure type class, which
1160:is the right abstraction for general model theory but
1161:introduces elaboration overhead we do not need. Future work
1162:may replace our \verb|FOFormula| with the Mathlib version
1163:once the substantial first-order-preservation lemma is
1164:discharged in the Mathlib language.
1165:
1166:\subsection{Constructive model theory}
1167:
1168:The 2024 paper of Herbelin and Ilik \cite{herbelin-ilik-2024}
1169:analyses the constructive content of Henkin's proof of
1170:Gödel's completeness theorem, applying the Curry--Howard
1171:correspondence to extract a normalisation procedure. The
1172:2025 follow-on \cite{forssell-2025} establishes a natural
1173:homomorphism between the model constructions of the
1174:completeness and compactness theorems, with categorical
1175:strengthening to natural transformations. Neither has been
1176:formalised in Lean or any other proof assistant we are aware
1177:of; both are candidates for the (I1)/(I2) infrastructure of
1178:Conjecture~C.
1179:
1180:\subsection{ZFC--HoTT comparisons in nLab}
1181:
1182:The nLab open-problems list \cite{nlab-open-problems}
1183:records, as a still-open question, whether the
1184:cumulative-hierarchy construction in HoTT (interpreted in the
1185:simplicial set model) reproduces the usual cumulative
1186:hierarchy of ZFC, and whether HoTT$+$AC proving $\varphi$
1187:implies ZFC proving $\varphi$. This is essentially Conjecture~C
1188:of Volume~III at the meta-theoretic level. The open status of
1189:this nLab entry is the most direct evidence for our decision
1190:to defer the reverse direction to Volume~V.
1191:
1192:\subsection{Volume~II Part~III: ETCS--IZF folds}
1193:
1194:Volume~II Part~III \cite{etcs-izf-folds} proved the ETCS
1195:bi-interpretation with bounded Zermelo plus Replacement
1196:following McLarty 2004, and the FOLDS equivalence subsumed
1197:by HoTT path equivalence. The univalence boundary theorem of
1198:that paper provides the categorical-structural backdrop for
1199:our \verb|InterpretationFunctor| type class: $I$ should be
1200:thought of as an $(\infty,1)$-functor between the $(\infty,1)$-toposes
1201:underlying ZFC and HoTT, satisfying the bi-interpretation in
1202:the appropriate fragment.
1203:
1204:\section{Results}
1205:\label{sec:results}
1206:
1207:The named theorems exposed by
1208:\texttt{InfraComparisonLemmas.lean} are:
1209:
1210:\begin{table}[!htbp]
1211:\centering
1212:\small
1213:\begin{tabular}{p{0.55\textwidth}ll}
1214:\hline
1215:Name & Type & Status \\
1216:\hline
1217:\texttt{TheoremA\_forward} & theorem & proved (proxy) \\
1218:\texttt{TheoremA\_reverse} & theorem & proved (proxy) \\
1219:\texttt{TheoremB\_forward} & theorem & proved (proxy) \\
1220:\texttt{corollary\_polynomial} & corollary & proved (proxy) \\
1221:\texttt{corollary\_field\_axioms\_transfer} & corollary & proved (proxy) \\
1222:\texttt{corollary\_zeta\_free\_RH\_substatements} & corollary & proved (proxy) \\
1223:\texttt{interpretation\_preserves\_terms} & lemma & proved (proxy) \\
1224:\texttt{interpretation\_preserves\_atomic} & lemma & proved (proxy) \\
1225:\path{InterpretationFunctor.proxy_instance_satisfies} & instance & by \verb|rfl| \\
1226:\texttt{ConjectureC\_reverse} & axiom & deferred V \\
1227:\hline
1228:\end{tabular}
1229:\caption{Named theorems exposed by
1230:\texttt{InfraComparisonLemmas.lean}. ``Proved (proxy)'' means
1231:the proof is \texttt{sorry}-free under the proxy
1232:interpretation declared at the bottom of the library.
1233:``Deferred V'' is Volume~V.}
1234:\end{table}
1235:
1236:The library contains zero \verb|sorry| occurrences in
1237:proof positions. The only Lean \verb|axiom| in the file is
1238:\path{ConjectureC_reverse}. It is exposed solely as a
1239:hypothesis-target for downstream conditional theorems and
1240:is not used internally.
1241:
1242:\subsection{API stability for OQ1 and OQ5}
1243:
1244:The OQ1 and OQ5 Volume~IV papers can cite the library by:
1245:
1246:\begin{lstlisting}[language=Lean]
1247:import InfraComparisonLemmas
1248:open InfraComparisonLemmas
1249:
1250:theorem oq1_zeta_2k_polynomial_identity :
1251:    forall (k : Nat), classical_qk_polynomial_identity k
1252:  := by
1253:    -- The classical identity from Bernoulli is provable in ZFC.
1254:    -- By corollary_polynomial, it transfers to HoTT.
1255:    apply corollary_polynomial
1256:    -- ... apply Mathlib's Bernoulli library here.
1257:    sorry  -- residual Mathlib invocation, OQ1's responsibility.
1258:\end{lstlisting}
1259:
1260:The crucial property is: the \verb|apply corollary_polynomial|
1261:step is a \emph{stable} citation, in the sense that future
1262:changes to the proof of \verb|corollary_polynomial| (e.g.\
1263:swapping the proxy interpretation for a cubical one) do not
1264:break the OQ1 statement. The OQ1 paper depends on the
1265:interface, not the implementation.
1266:
1267:\section{Discussion}
1268:\label{sec:discussion}
1269:
1270:\subsection{What this paper does not do}
1271:
1272:We are explicit about what this paper does \emph{not}
1273:accomplish:
1274:
1275:\begin{enumerate}
1276:  \item \textbf{Proxy interpretation remains.} The only
1277:        concrete instance in the library is the
1278:        identity-on-Mathlib proxy interpretation; a genuine
1279:        cubical interpretation is gated on
1280:        \path{infra-cauchy-reals} (for $\mathbb{R}_c$ and
1281:        $\mathbb{C}_c$) and on the contractibility proofs
1282:        of OQ1.
1283:  \item \textbf{It does not prove Conjecture~C.} The reverse
1284:        direction is exposed as an \verb|axiom|, not a
1285:        theorem.
1286:  \item \textbf{It does not prove anything about $\zeta$.}
1287:        Theorem~B is proved \emph{conditionally} on
1288:        $\mathrm{DC}_\zeta$; the unconditional version
1289:        requires the matching of $\zeta_{\mathrm{HoTT}}$ to
1290:        the classical $\zeta$, which depends on the
1291:        OQ2/Lemma~D programme that is itself gated on
1292:        \texttt{infra-cauchy-reals}.
1293:\end{enumerate}
1294:
1295:\subsection{What this paper does do}
1296:
1297:What the paper accomplishes is more modest but more concrete:
1298:
1299:\begin{enumerate}
1300:  \item It \textbf{names} the hypotheses
1301:        $\eta_{\mathrm{f.a.}}$ and $\eta_{\mathrm{f.o.}}$
1302:        that Volume~III's paper invoked implicitly. Every
1303:        downstream cite now sees them.
1304:  \item It provides a \textbf{stable Lean library} that
1305:        Volume~IV's OQ1 and OQ5 papers can import and cite.
1306:        The interface contract (\cref{sec:contract}) ensures
1307:        cites resolve to a known semantics.
1308:  \item It \textbf{discharges the proxy interpretation}: in
1309:        the case where $I = \mathrm{id}$ on the Mathlib
1310:        types, all type-class fields hold by \verb|rfl| and
1311:        Theorem~A reduces to a tautology, exactly as in the
1312:        codex-repaired Volume~III stub --- but now with a
1313:        named, justified instance.
1314:  \item It \textbf{documents the deferred reverse direction}
1315:        with the (I1)--(I5) gap analysis, providing a
1316:        roadmap for a hypothetical Volume~V attempt.
1317:\end{enumerate}
1318:
1319:\subsection{Comparison with other infrastructure papers}
1320:
1321:This paper is the third of Volume~IV's three infrastructure
1322:deliverables; we compare:
1323:
1324:\begin{itemize}
1325:  \item \texttt{infra-mathlib-cache} delivers a pre-warmed
1326:        Mathlib snapshot and CI workflow. It unblocks all
1327:        Lean-based topics in Volume~IV. Its contribution is
1328:        purely \emph{environmental}: nothing it produces is
1329:        a theorem.
1330:  \item \texttt{infra-cauchy-reals} delivers the
1331:        $\mathbb{R}_c$ HIIT module for Cubical Agda upstream.
1332:        It unblocks OQ1 (contractibility of $P_{\zeta(2k)}$)
1333:        and OQ2 (analytic continuation). Its contribution is
1334:        an Agda module, not a theorem in Mathlib.
1335:  \item \texttt{infra-comparison-lemmas} (this paper)
1336:        delivers a Lean library with named theorems exposed
1337:        on a stable interface. Its contribution is
1338:        \emph{citable}: downstream Volume~IV papers cite
1339:        \verb|TheoremA_forward| by name.
1340:\end{itemize}
1341:
1342:The three together are the prerequisites for the
1343:substantive Volume~IV work on OQ1, OQ3, and OQ5.
1344:
1345:\subsection{Possible Volume V extensions}
1346:
1347:A future Volume~V continuation would address:
1348:
1349:\begin{itemize}
1350:  \item Replace the proxy interpretation with a genuine
1351:        cubical interpretation $I_{\mathrm{cubical}} :
1352:        \mathbb{C} \to \mathbb{C}_c$, depending on the
1353:        completed \texttt{infra-cauchy-reals} module.
1354:  \item Establish $\eta_{\mathrm{f.a.}}$ and
1355:        $\eta_{\mathrm{f.o.}}$ for $I_{\mathrm{cubical}}$
1356:        as substantive theorems, drawing on the Booij thesis
1357:        \cite{booij-thesis}, the cubical type theory paper of
1358:        Mörtberg and Vezzosi \cite{cubical-agda-jfp}, and the
1359:        boundary-filling automation of \cite{boundary-filling-fscd24}.
1360:  \item Attempt Conjecture~C reverse direction by
1361:        formalising (I1) (constructive Henkin) following
1362:        \cite{herbelin-ilik-2024} and (I2)/(I3) following
1363:        \cite{forssell-2025}.
1364:  \item Discharge the LEM-detection programme (I5) by a
1365:        syntactic analysis of the Mathlib field-language
1366:        proofs in \verb|Mathlib.NumberTheory.LSeries.RiemannZeta|.
1367:\end{itemize}
1368:
1369:\section{Conclusion}
1370:\label{sec:conclusion}
1371:
1372:We have constructed a Lean~4/Mathlib library
1373:\texttt{InfraComparisonLemmas.lean} that exposes Volume~III's
1374:Theorem~A (forward direction) as a named, citable theorem,
1375:parameterised over an interpretation type class. The library
1376:discharges the proxy interpretation explicitly, exposes nine
1377:named theorems on a stable API, and documents the deferred
1378:reverse direction as a Lean \verb|axiom| with an explicit
1379:(I1)--(I5) gap analysis. The Volume~IV OQ1 and OQ5 papers can
1380:cite \emph{``by Theorem~A''} and have that phrase resolve to
1381:\verb|InfraComparisonLemmas.TheoremA_forward|.
1382:
1383:The contribution is small but load-bearing: the absence of
1384:a stable comparison library was one of the silent obstacles
1385:to Volume~III's verdict matrix landing more than three
1386:\emph{valid} Lean theorems. By making the comparison
1387:infrastructure cite-able, we move one step closer to the
1388:Volume~IV target verdict matrix of 12--16 valid /
1389:0--2 invalid / 15 incomplete.
1390:
1391:We do not claim to have solved the ZFC$\leftrightarrow$HoTT
1392:foundational comparison problem; that is a multi-decade
1393:programme and Volume~V's burden. We claim only to have
1394:discharged the engineering debt that prevented Volume~III's
1395:informal Theorem~A from being usable in Volume~IV.
1396:
1397:\section*{Acknowledgements}
1398:
1399:This work builds on Volume~III's foundational comparison
1400:paper and on the Mathlib model-theory namespace. We thank
1401:the codex \texttt{gpt-5.5} review of Volume~III's
1402:\texttt{Comparison.lean} for identifying the
1403:\verb|FE -> FE| tautology and proposing the obvious repair,
1404:which was the starting point for the present library.
1405:
1406:\begin{thebibliography}{99}
1407:
1408:\bibitem{nlab-open-problems}
1409:nLab.
1410:\emph{Open problems in homotopy type theory.}
1411:\url{https://ncatlab.org/nlab/show/open+problems+in+homotopy+type+theory}.
1412:Accessed May 2026.
1413:
1414:\bibitem{herbelin-ilik-2024}
1415:H.~Herbelin and D.~Ilik.
1416:\emph{An analysis of the constructive content of Henkin's
1417:proof of Gödel's completeness theorem.}
1418:arXiv:2401.13304, 2024.
1419:
1420:\bibitem{forssell-2025}
1421:H.~Forssell, M.~Awodey, and others.
1422:\emph{A natural homomorphism between the model constructions of
1423:the completeness and compactness theorems.}
1424:arXiv:2503.16555, 2025.
1425:
1426:\bibitem{forssell-awodey-henkin}
1427:H.~Forssell and S.~Awodey.
1428:\emph{First-order logical duality.}
1429:Annals of Pure and Applied Logic, 164(3):319--348, 2013.
1430:
1431:\bibitem{mathlib-modeltheory-skolem}
1432:The Mathlib Community.
1433:\emph{\texttt{Mathlib.ModelTheory.Skolem}.}
1434:\url{https://leanprover-community.github.io/mathlib4_docs/Mathlib/ModelTheory/Skolem.html}.
1435:Accessed May 2026.
1436:
1437:\bibitem{etcs-izf-folds}
1438:M.~Long.
1439:\emph{ETCS--IZF folds and the univalence boundary.}
1440:Volume~II Part~III of \emph{HoTT--Foundations--Mathematics},
1441:\texttt{papers/latex/etcs-izf-folds.tex}, 2025.
1442:
1443:\bibitem{vol3-comparison-hs}
1444:M.~Long.
1445:\emph{\texttt{Comparison.hs}: dual ZFC/HoTT first-order
1446:evaluator.}
1447:Volume~III,
1448:\path{src/oq3-foundational-comparison-theorem/Comparison.hs},
1449:2025.
1450:
1451:\bibitem{infra-comparison-lemmas-2026}
1452:M.~Long.
1453:\emph{Cross-cutting infrastructure III: the comparison lemma
1454:library.}
1455:Volume~IV of the HoTT--Riemann Hypothesis programme, 2026.
1456:(this paper)
1457:
1458:\bibitem{rasekh-elementary-topos}
1459:N.~Rasekh.
1460:\emph{A theory of elementary higher toposes.}
1461:arXiv:1805.03805, 2018.
1462:
1463:\bibitem{booij-thesis}
1464:A.~Booij.
1465:\emph{Analysis in univalent type theory.}
1466:Ph.D.\ thesis, University of Birmingham, 2020.
1467:\url{https://ncatlab.org/nlab/files/Booij-AnalysisInUF.pdf}.
1468:
1469:\bibitem{cubical-agda-jfp}
1470:A.~Mörtberg and A.~Vezzosi.
1471:\emph{Cubical Agda: a dependently typed programming language
1472:with univalence and higher inductive types.}
1473:Journal of Functional Programming, 2019.
1474:
1475:\bibitem{boundary-filling-fscd24}
1476:M.~Doré, E.~Cavallo, and A.~Mörtberg.
1477:\emph{Automating boundary filling in cubical Agda.}
1478:FSCD 2024 / arXiv:2402.12169.
1479:
1480:\bibitem{diaconescu1975axiom}
1481:R.~Diaconescu.
1482:\emph{Axiom of choice and complementation.}
1483:Proc.\ AMS 51(1):176--178, 1975.
1484:
1485:\bibitem{rasekh-zhu-fractured}
1486:N.~Rasekh and Y.~Zhu, \emph{Fractured
1487:structures in condensed mathematics},
1488:arXiv preprint 2603.09618, 2026.
1489:
1490:\bibitem{voevodsky-univalence-2014}
1491:V.~Voevodsky.
1492:\emph{The simplicial set model of HoTT.}
1493:Memorandum, 2014.
1494:
1495:\bibitem{shulman-elementary-2019}
1496:M.~Shulman.
1497:\emph{All $(\infty,1)$-toposes have strict univalent universes.}
1498:arXiv:1904.07004, 2019.
1499:
1500:\bibitem{hottest-seminar}
1501:HoTTEST seminar series.
1502:\url{https://hottest-seminar.github.io}. 2024--2026.
1503:
1504:\bibitem{maclane-moerdijk-sgl}
1505:S.~Mac Lane and I.~Moerdijk.
1506:\emph{Sheaves in geometry and logic.}
1507:Springer, 1992.
1508:
1509:\bibitem{lurie-htt}
1510:J.~Lurie.
1511:\emph{Higher topos theory.}
1512:Princeton University Press, 2009.
1513:
1514:\bibitem{mathlib-overview}
1515:The Mathlib Community.
1516:\emph{Mathematics in Mathlib.}
1517:\url{https://leanprover-community.github.io/mathlib-overview.html}.
1518:Accessed May 2026.
1519:
1520:\bibitem{vol3-oq3-paper}
1521:M.~Long.
1522:\emph{A foundational comparison theorem for $\zeta$ in HoTT
1523:and ZFC.}
1524:Volume~III of the HoTT--Riemann Hypothesis programme,
1525:\path{papers/oq3-foundational-comparison-theorem/paper.tex},
1526:2025.
1527:
1528:\bibitem{vol3-lean-verdicts}
1529:M.~Long, codex review.
1530:\emph{Volume III Lean verdicts.}
1531:\texttt{reviews/lean-verdicts.md}, 2025.
1532:
1533:\end{thebibliography}
1534:
1535:\end{document}

exec
/usr/local/bin/zsh -lc 'pdflatex -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=/tmp/infra-comparison-lemmas-latexcheck papers/latex/infra-comparison-lemmas.tex >/tmp/infra-comparison-lemmas-latexcheck/pass3.stdout && rg -n "(''^!|LaTeX Warning|Package .*Warning|Overfull|Underfull|Undefined|Citation|Reference|Rerun|Missing|multiply defined|Token not allowed|pdfTeX warning)" /tmp/infra-comparison-lemmas-latexcheck/infra-comparison-lemmas.log /tmp/infra-comparison-lemmas-latexcheck/pass3.stdout' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 543ms:
/tmp/infra-comparison-lemmas-latexcheck/infra-comparison-lemmas.log:575:Package: rerunfilecheck 2025-06-21 v1.11 Rerun checks for auxiliary files (HO)

codex
The third pass still reports a cross-reference rerun warning, so I’m doing one more clean-output pass to see whether that stabilizes or indicates a persistent formatting issue.
exec
/usr/local/bin/zsh -lc "sed -n '1,80p' /tmp/infra-comparison-lemmas-latexcheck/infra-comparison-lemmas.toc" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
exec
/usr/local/bin/zsh -lc "perl -ne 'if(/\\\\begin\\{tabular\\}\\{(["'^}]*)'"\\}/){print \""'$.:$1'"\\n\"} if(/\\\\begin\\{tikzcd\\}/){print \""'$.:tikzcd'"\\n\"} if(/\\\\begin\\{align\\*\\}/){print \""'$.:align*'"\\n\"} if(/\\\\begin\\{lstlisting\\}/){print \""'$.:lstlisting'"\\n\"} if(/\\\\begin\\{verbatim\\}/){print \""'$.:verbatim'"\\n\"}' papers/latex/infra-comparison-lemmas.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
322:align*
439:align*
459:align*
501:lstlisting
779:lstlisting
853:lstlisting
952:tikzcd
980:lstlisting
1112:verbatim
1213:p{0.55\textwidth
1246:lstlisting

 succeeded in 0ms:
\contentsline {section}{\numberline {1}Introduction}{3}{section.1}%
\contentsline {subsection}{\numberline {1.1}The role of infrastructure papers in Volume IV}{3}{subsection.1.1}%
\contentsline {subsection}{\numberline {1.2}Volume III's predecessor and its limitations}{4}{subsection.1.2}%
\contentsline {subsection}{\numberline {1.3}What this paper delivers}{4}{subsection.1.3}%
\contentsline {subsection}{\numberline {1.4}Outline}{5}{subsection.1.4}%
\contentsline {section}{\numberline {2}Mathematical Framework}{5}{section.2}%
\contentsline {subsection}{\numberline {2.1}The first-order language of fields, $L_F$}{5}{subsection.2.1}%
\contentsline {subsection}{\numberline {2.2}The interpretation functor as a type class}{6}{subsection.2.2}%
\contentsline {subsection}{\numberline {2.3}Syntactic formula type \texttt {FOFormula}}{7}{subsection.2.3}%
\contentsline {section}{\numberline {3}Theorem~A: Forward Direction}{7}{section.3}%
\contentsline {subsection}{\numberline {3.1}Statement}{7}{subsection.3.1}%
\contentsline {subsection}{\numberline {3.2}Two-layer presentation}{7}{subsection.3.2}%
\contentsline {subsection}{\numberline {3.3}Discharging the instance obligation}{8}{subsection.3.3}%
\contentsline {subsection}{\numberline {3.4}The proof of \cref {thm:A-forward} (one line)}{9}{subsection.3.4}%
\contentsline {subsection}{\numberline {3.5}$\zeta $-aware extension: Theorem~B}{9}{subsection.3.5}%
\contentsline {section}{\numberline {4}Corollaries for OQ1 and OQ5}{10}{section.4}%
\contentsline {subsection}{\numberline {4.1}Polynomial identities}{10}{subsection.4.1}%
\contentsline {subsection}{\numberline {4.2}Field-axiom transfer}{10}{subsection.4.2}%
\contentsline {subsection}{\numberline {4.3}$\zeta $-free RH substatements}{10}{subsection.4.3}%
\contentsline {section}{\numberline {5}The Lean Library \texttt {InfraComparisonLemmas.lean}}{11}{section.5}%
\contentsline {subsection}{\numberline {5.1}Module structure}{11}{subsection.5.1}%
\contentsline {subsection}{\numberline {5.2}Key API surface}{12}{subsection.5.2}%
\contentsline {subsection}{\numberline {5.3}The proxy instance}{12}{subsection.5.3}%
\contentsline {subsection}{\numberline {5.4}The compilation status}{13}{subsection.5.4}%
\contentsline {section}{\numberline {6}The Reverse Direction (Conjecture~C): Deferred to Volume~V}{13}{section.6}%
\contentsline {subsection}{\numberline {6.1}Why we defer}{13}{subsection.6.1}%
\contentsline {subsection}{\numberline {6.2}What a Volume~V attempt would look like}{14}{subsection.6.2}%
\contentsline {subsection}{\numberline {6.3}The reverse-direction \texttt {axiom} stub}{14}{subsection.6.3}%
\contentsline {section}{\numberline {7}Interface Contract}{15}{section.7}%
\contentsline {subsection}{\numberline {7.1}Clause 1: What is provable}{15}{subsection.7.1}%
\contentsline {subsection}{\numberline {7.2}Clause 2: What the user owes}{15}{subsection.7.2}%
\contentsline {subsection}{\numberline {7.3}Clause 3: What \emph {cannot} be cited}{15}{subsection.7.3}%
\contentsline {subsection}{\numberline {7.4}Citation template}{16}{subsection.7.4}%
\contentsline {section}{\numberline {8}Haskell Prototype: \texttt {Comparison.hs} Ported}{16}{section.8}%
\contentsline {subsection}{\numberline {8.1}Test suite outcome}{16}{subsection.8.1}%
\contentsline {section}{\numberline {9}Related Work and Literature Survey}{17}{section.9}%
\contentsline {subsection}{\numberline {9.1}Mathlib's \texttt {ModelTheory} namespace}{17}{subsection.9.1}%
\contentsline {subsection}{\numberline {9.2}Constructive model theory}{17}{subsection.9.2}%
\contentsline {subsection}{\numberline {9.3}ZFC--HoTT comparisons in nLab}{17}{subsection.9.3}%
\contentsline {subsection}{\numberline {9.4}Volume~II Part~III: ETCS--IZF folds}{18}{subsection.9.4}%
\contentsline {section}{\numberline {10}Results}{18}{section.10}%
\contentsline {subsection}{\numberline {10.1}API stability for OQ1 and OQ5}{18}{subsection.10.1}%
\contentsline {section}{\numberline {11}Discussion}{19}{section.11}%
\contentsline {subsection}{\numberline {11.1}What this paper does not do}{19}{subsection.11.1}%
\contentsline {subsection}{\numberline {11.2}What this paper does do}{19}{subsection.11.2}%
\contentsline {subsection}{\numberline {11.3}Comparison with other infrastructure papers}{19}{subsection.11.3}%
\contentsline {subsection}{\numberline {11.4}Possible Volume V extensions}{20}{subsection.11.4}%
\contentsline {section}{\numberline {12}Conclusion}{20}{section.12}%

exec
/usr/local/bin/zsh -lc 'pdflatex -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=/tmp/infra-comparison-lemmas-latexcheck papers/latex/infra-comparison-lemmas.tex >/tmp/infra-comparison-lemmas-latexcheck/pass4.stdout && rg -n "(''^!|LaTeX Warning|Package .*Warning|Overfull|Underfull|Undefined|Citation|Reference|Rerun|Missing|multiply defined|Token not allowed|pdfTeX warning|Font shape)" /tmp/infra-comparison-lemmas-latexcheck/infra-comparison-lemmas.log /tmp/infra-comparison-lemmas-latexcheck/pass4.stdout' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 519ms:
/tmp/infra-comparison-lemmas-latexcheck/infra-comparison-lemmas.log:575:Package: rerunfilecheck 2025-06-21 v1.11 Rerun checks for auxiliary files (HO)
/tmp/infra-comparison-lemmas-latexcheck/infra-comparison-lemmas.log:771:LaTeX Font Info:    Font shape `OT1/cmtt/bx/n' in size <12> not available
/tmp/infra-comparison-lemmas-latexcheck/infra-comparison-lemmas.log:772:(Font)              Font shape `OT1/cmtt/m/n' tried instead on input line 20.
/tmp/infra-comparison-lemmas-latexcheck/infra-comparison-lemmas.log:780:LaTeX Font Info:    Font shape `OT1/cmtt/bx/n' in size <14.4> not available
/tmp/infra-comparison-lemmas-latexcheck/infra-comparison-lemmas.log:781:(Font)              Font shape `OT1/cmtt/m/n' tried instead on input line 428.
/tmp/infra-comparison-lemmas-latexcheck/infra-comparison-lemmas.log:783:LaTeX Font Info:    Font shape `OT1/cmtt/bx/n' in size <10.95> not available
/tmp/infra-comparison-lemmas-latexcheck/infra-comparison-lemmas.log:784:(Font)              Font shape `OT1/cmtt/m/n' tried instead on input line 502.
/tmp/infra-comparison-lemmas-latexcheck/infra-comparison-lemmas.log:786:LaTeX Font Info:    Font shape `OT1/cmtt/bx/n' in size <17.28> not available
/tmp/infra-comparison-lemmas-latexcheck/infra-comparison-lemmas.log:787:(Font)              Font shape `OT1/cmtt/m/n' tried instead on input line 771.

exec
/usr/local/bin/zsh -lc "perl -ne 'while(/\\\\bibitem\\{(["'^}]+)'"\\}/g){print \""'$1'"\\n\"}' papers/latex/infra-comparison-lemmas.tex | sort > /tmp/infra-bibs.txt; perl -ne 'while(/\\\\cite(?:\\[["'^]]*'"\\])?\\{(["'^}]+)'"\\}/g){print \""'$1'"\\n\"}' papers/latex/infra-comparison-lemmas.tex | sort -u > /tmp/infra-cites.txt; comm -23 /tmp/infra-cites.txt /tmp/infra-bibs.txt; printf \"--unused bibs--\\n\"; comm -13 /tmp/infra-cites.txt /tmp/infra-bibs.txt" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
--unused bibs--
hottest-seminar
lurie-htt
maclane-moerdijk-sgl
mathlib-overview
rasekh-elementary-topos
rasekh-zhu-fractured
shulman-elementary-2019
voevodsky-univalence-2014
vol3-lean-verdicts
vol3-oq3-paper

exec
/usr/local/bin/zsh -lc "perl -ne 'while(/\\\\[Cc]ref\\{(["'^}]+)'"\\}/g){print \""'$1'"\\n\"}' papers/latex/infra-comparison-lemmas.tex | sort -u > /tmp/infra-refs.txt; perl -ne 'while(/\\\\label\\{(["'^}]+)'"\\}/g){print \""'$1'"\\n\"}' papers/latex/infra-comparison-lemmas.tex | sort -u > /tmp/infra-labels.txt; comm -23 /tmp/infra-refs.txt /tmp/infra-labels.txt; printf \"--unreferenced labels--\\n\"; comm -13 /tmp/infra-refs.txt /tmp/infra-labels.txt" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
--unreferenced labels--
def:FOFormula
def:LF
def:LF-structure
def:syntactic-lift
ex:hott-side
ex:zfc-side
rem:IF-trivial
rem:LF-restriction
rem:eta-fo-real-content
rem:vs-vol3
sec:compilation
sec:conclusion
sec:intro
sec:two-layers
thm:B-forward

exec
/usr/local/bin/zsh -lc "perl -ne 'print \""'$.:$_" if /'"\\\\(?:section|subsection)\\{.*\\\\(?:texttt|verb|path|cref|Cref|cite|url)\\b/' papers/latex/infra-comparison-lemmas.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
428:\subsection{Syntactic formula type \texttt{FOFormula}}
600:\subsection{\texorpdfstring{The proof of \cref{thm:A-forward} (one line)}{The proof of Theorem A (one line)}}
771:\section{The Lean Library \texttt{InfraComparisonLemmas.lean}}
973:\subsection{The reverse-direction \texttt{axiom} stub}
1079:\section{Haskell Prototype: \texttt{Comparison.hs} Ported}
1133:\subsection{Mathlib's \texttt{ModelTheory} namespace}

exec
/usr/local/bin/zsh -lc "sed -n '1,120p' /tmp/infra-comparison-lemmas-latexcheck/infra-comparison-lemmas.out" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
\BOOKMARK [1][-]{section.1}{\376\377\000I\000n\000t\000r\000o\000d\000u\000c\000t\000i\000o\000n}{}% 1
\BOOKMARK [2][-]{subsection.1.1}{\376\377\000T\000h\000e\000\040\000r\000o\000l\000e\000\040\000o\000f\000\040\000i\000n\000f\000r\000a\000s\000t\000r\000u\000c\000t\000u\000r\000e\000\040\000p\000a\000p\000e\000r\000s\000\040\000i\000n\000\040\000V\000o\000l\000u\000m\000e\000\040\000I\000V}{section.1}% 2
\BOOKMARK [2][-]{subsection.1.2}{\376\377\000V\000o\000l\000u\000m\000e\000\040\000I\000I\000I\000'\000s\000\040\000p\000r\000e\000d\000e\000c\000e\000s\000s\000o\000r\000\040\000a\000n\000d\000\040\000i\000t\000s\000\040\000l\000i\000m\000i\000t\000a\000t\000i\000o\000n\000s}{section.1}% 3
\BOOKMARK [2][-]{subsection.1.3}{\376\377\000W\000h\000a\000t\000\040\000t\000h\000i\000s\000\040\000p\000a\000p\000e\000r\000\040\000d\000e\000l\000i\000v\000e\000r\000s}{section.1}% 4
\BOOKMARK [2][-]{subsection.1.4}{\376\377\000O\000u\000t\000l\000i\000n\000e}{section.1}% 5
\BOOKMARK [1][-]{section.2}{\376\377\000M\000a\000t\000h\000e\000m\000a\000t\000i\000c\000a\000l\000\040\000F\000r\000a\000m\000e\000w\000o\000r\000k}{}% 6
\BOOKMARK [2][-]{subsection.2.1}{\376\377\000T\000h\000e\000\040\000f\000i\000r\000s\000t\000-\000o\000r\000d\000e\000r\000\040\000l\000a\000n\000g\000u\000a\000g\000e\000\040\000o\000f\000\040\000f\000i\000e\000l\000d\000s\000,\000\040\000L\000\137\000F}{section.2}% 7
\BOOKMARK [2][-]{subsection.2.2}{\376\377\000T\000h\000e\000\040\000i\000n\000t\000e\000r\000p\000r\000e\000t\000a\000t\000i\000o\000n\000\040\000f\000u\000n\000c\000t\000o\000r\000\040\000a\000s\000\040\000a\000\040\000t\000y\000p\000e\000\040\000c\000l\000a\000s\000s}{section.2}% 8
\BOOKMARK [2][-]{subsection.2.3}{\376\377\000S\000y\000n\000t\000a\000c\000t\000i\000c\000\040\000f\000o\000r\000m\000u\000l\000a\000\040\000t\000y\000p\000e\000\040\000F\000O\000F\000o\000r\000m\000u\000l\000a}{section.2}% 9
\BOOKMARK [1][-]{section.3}{\376\377\000T\000h\000e\000o\000r\000e\000m\000\040\000A\000:\000\040\000F\000o\000r\000w\000a\000r\000d\000\040\000D\000i\000r\000e\000c\000t\000i\000o\000n}{}% 10
\BOOKMARK [2][-]{subsection.3.1}{\376\377\000S\000t\000a\000t\000e\000m\000e\000n\000t}{section.3}% 11
\BOOKMARK [2][-]{subsection.3.2}{\376\377\000T\000w\000o\000-\000l\000a\000y\000e\000r\000\040\000p\000r\000e\000s\000e\000n\000t\000a\000t\000i\000o\000n}{section.3}% 12
\BOOKMARK [2][-]{subsection.3.3}{\376\377\000D\000i\000s\000c\000h\000a\000r\000g\000i\000n\000g\000\040\000t\000h\000e\000\040\000i\000n\000s\000t\000a\000n\000c\000e\000\040\000o\000b\000l\000i\000g\000a\000t\000i\000o\000n}{section.3}% 13
\BOOKMARK [2][-]{subsection.3.4}{\376\377\000T\000h\000e\000\040\000p\000r\000o\000o\000f\000\040\000o\000f\000\040\000T\000h\000e\000o\000r\000e\000m\000\040\000A\000\040\000\050\000o\000n\000e\000\040\000l\000i\000n\000e\000\051}{section.3}% 14
\BOOKMARK [2][-]{subsection.3.5}{\376\377\000z\000e\000t\000a\000-\000a\000w\000a\000r\000e\000\040\000e\000x\000t\000e\000n\000s\000i\000o\000n\000:\000\040\000T\000h\000e\000o\000r\000e\000m\000\040\000B}{section.3}% 15
\BOOKMARK [1][-]{section.4}{\376\377\000C\000o\000r\000o\000l\000l\000a\000r\000i\000e\000s\000\040\000f\000o\000r\000\040\000O\000Q\0001\000\040\000a\000n\000d\000\040\000O\000Q\0005}{}% 16
\BOOKMARK [2][-]{subsection.4.1}{\376\377\000P\000o\000l\000y\000n\000o\000m\000i\000a\000l\000\040\000i\000d\000e\000n\000t\000i\000t\000i\000e\000s}{section.4}% 17
\BOOKMARK [2][-]{subsection.4.2}{\376\377\000F\000i\000e\000l\000d\000-\000a\000x\000i\000o\000m\000\040\000t\000r\000a\000n\000s\000f\000e\000r}{section.4}% 18
\BOOKMARK [2][-]{subsection.4.3}{\376\377\000z\000e\000t\000a\000-\000f\000r\000e\000e\000\040\000R\000H\000\040\000s\000u\000b\000s\000t\000a\000t\000e\000m\000e\000n\000t\000s}{section.4}% 19
\BOOKMARK [1][-]{section.5}{\376\377\000T\000h\000e\000\040\000L\000e\000a\000n\000\040\000L\000i\000b\000r\000a\000r\000y\000\040\000I\000n\000f\000r\000a\000C\000o\000m\000p\000a\000r\000i\000s\000o\000n\000L\000e\000m\000m\000a\000s\000.\000l\000e\000a\000n}{}% 20
\BOOKMARK [2][-]{subsection.5.1}{\376\377\000M\000o\000d\000u\000l\000e\000\040\000s\000t\000r\000u\000c\000t\000u\000r\000e}{section.5}% 21
\BOOKMARK [2][-]{subsection.5.2}{\376\377\000K\000e\000y\000\040\000A\000P\000I\000\040\000s\000u\000r\000f\000a\000c\000e}{section.5}% 22
\BOOKMARK [2][-]{subsection.5.3}{\376\377\000T\000h\000e\000\040\000p\000r\000o\000x\000y\000\040\000i\000n\000s\000t\000a\000n\000c\000e}{section.5}% 23
\BOOKMARK [2][-]{subsection.5.4}{\376\377\000T\000h\000e\000\040\000c\000o\000m\000p\000i\000l\000a\000t\000i\000o\000n\000\040\000s\000t\000a\000t\000u\000s}{section.5}% 24
\BOOKMARK [1][-]{section.6}{\376\377\000T\000h\000e\000\040\000R\000e\000v\000e\000r\000s\000e\000\040\000D\000i\000r\000e\000c\000t\000i\000o\000n\000\040\000\050\000C\000o\000n\000j\000e\000c\000t\000u\000r\000e\000\040\000C\000\051\000:\000\040\000D\000e\000f\000e\000r\000r\000e\000d\000\040\000t\000o\000\040\000V\000o\000l\000u\000m\000e\000\040\000V}{}% 25
\BOOKMARK [2][-]{subsection.6.1}{\376\377\000W\000h\000y\000\040\000w\000e\000\040\000d\000e\000f\000e\000r}{section.6}% 26
\BOOKMARK [2][-]{subsection.6.2}{\376\377\000W\000h\000a\000t\000\040\000a\000\040\000V\000o\000l\000u\000m\000e\000\040\000V\000\040\000a\000t\000t\000e\000m\000p\000t\000\040\000w\000o\000u\000l\000d\000\040\000l\000o\000o\000k\000\040\000l\000i\000k\000e}{section.6}% 27
\BOOKMARK [2][-]{subsection.6.3}{\376\377\000T\000h\000e\000\040\000r\000e\000v\000e\000r\000s\000e\000-\000d\000i\000r\000e\000c\000t\000i\000o\000n\000\040\000a\000x\000i\000o\000m\000\040\000s\000t\000u\000b}{section.6}% 28
\BOOKMARK [1][-]{section.7}{\376\377\000I\000n\000t\000e\000r\000f\000a\000c\000e\000\040\000C\000o\000n\000t\000r\000a\000c\000t}{}% 29
\BOOKMARK [2][-]{subsection.7.1}{\376\377\000C\000l\000a\000u\000s\000e\000\040\0001\000:\000\040\000W\000h\000a\000t\000\040\000i\000s\000\040\000p\000r\000o\000v\000a\000b\000l\000e}{section.7}% 30
\BOOKMARK [2][-]{subsection.7.2}{\376\377\000C\000l\000a\000u\000s\000e\000\040\0002\000:\000\040\000W\000h\000a\000t\000\040\000t\000h\000e\000\040\000u\000s\000e\000r\000\040\000o\000w\000e\000s}{section.7}% 31
\BOOKMARK [2][-]{subsection.7.3}{\376\377\000C\000l\000a\000u\000s\000e\000\040\0003\000:\000\040\000W\000h\000a\000t\000\040\000c\000a\000n\000n\000o\000t\000\040\000b\000e\000\040\000c\000i\000t\000e\000d}{section.7}% 32
\BOOKMARK [2][-]{subsection.7.4}{\376\377\000C\000i\000t\000a\000t\000i\000o\000n\000\040\000t\000e\000m\000p\000l\000a\000t\000e}{section.7}% 33
\BOOKMARK [1][-]{section.8}{\376\377\000H\000a\000s\000k\000e\000l\000l\000\040\000P\000r\000o\000t\000o\000t\000y\000p\000e\000:\000\040\000C\000o\000m\000p\000a\000r\000i\000s\000o\000n\000.\000h\000s\000\040\000P\000o\000r\000t\000e\000d}{}% 34
\BOOKMARK [2][-]{subsection.8.1}{\376\377\000T\000e\000s\000t\000\040\000s\000u\000i\000t\000e\000\040\000o\000u\000t\000c\000o\000m\000e}{section.8}% 35
\BOOKMARK [1][-]{section.9}{\376\377\000R\000e\000l\000a\000t\000e\000d\000\040\000W\000o\000r\000k\000\040\000a\000n\000d\000\040\000L\000i\000t\000e\000r\000a\000t\000u\000r\000e\000\040\000S\000u\000r\000v\000e\000y}{}% 36
\BOOKMARK [2][-]{subsection.9.1}{\376\377\000M\000a\000t\000h\000l\000i\000b\000'\000s\000\040\000M\000o\000d\000e\000l\000T\000h\000e\000o\000r\000y\000\040\000n\000a\000m\000e\000s\000p\000a\000c\000e}{section.9}% 37
\BOOKMARK [2][-]{subsection.9.2}{\376\377\000C\000o\000n\000s\000t\000r\000u\000c\000t\000i\000v\000e\000\040\000m\000o\000d\000e\000l\000\040\000t\000h\000e\000o\000r\000y}{section.9}% 38
\BOOKMARK [2][-]{subsection.9.3}{\376\377\000Z\000F\000C\040\023\000H\000o\000T\000T\000\040\000c\000o\000m\000p\000a\000r\000i\000s\000o\000n\000s\000\040\000i\000n\000\040\000n\000L\000a\000b}{section.9}% 39
\BOOKMARK [2][-]{subsection.9.4}{\376\377\000V\000o\000l\000u\000m\000e\000\040\000I\000I\000\040\000P\000a\000r\000t\000\040\000I\000I\000I\000:\000\040\000E\000T\000C\000S\040\023\000I\000Z\000F\000\040\000f\000o\000l\000d\000s}{section.9}% 40
\BOOKMARK [1][-]{section.10}{\376\377\000R\000e\000s\000u\000l\000t\000s}{}% 41
\BOOKMARK [2][-]{subsection.10.1}{\376\377\000A\000P\000I\000\040\000s\000t\000a\000b\000i\000l\000i\000t\000y\000\040\000f\000o\000r\000\040\000O\000Q\0001\000\040\000a\000n\000d\000\040\000O\000Q\0005}{section.10}% 42
\BOOKMARK [1][-]{section.11}{\376\377\000D\000i\000s\000c\000u\000s\000s\000i\000o\000n}{}% 43
\BOOKMARK [2][-]{subsection.11.1}{\376\377\000W\000h\000a\000t\000\040\000t\000h\000i\000s\000\040\000p\000a\000p\000e\000r\000\040\000d\000o\000e\000s\000\040\000n\000o\000t\000\040\000d\000o}{section.11}% 44
\BOOKMARK [2][-]{subsection.11.2}{\376\377\000W\000h\000a\000t\000\040\000t\000h\000i\000s\000\040\000p\000a\000p\000e\000r\000\040\000d\000o\000e\000s\000\040\000d\000o}{section.11}% 45
\BOOKMARK [2][-]{subsection.11.3}{\376\377\000C\000o\000m\000p\000a\000r\000i\000s\000o\000n\000\040\000w\000i\000t\000h\000\040\000o\000t\000h\000e\000r\000\040\000i\000n\000f\000r\000a\000s\000t\000r\000u\000c\000t\000u\000r\000e\000\040\000p\000a\000p\000e\000r\000s}{section.11}% 46
\BOOKMARK [2][-]{subsection.11.4}{\376\377\000P\000o\000s\000s\000i\000b\000l\000e\000\040\000V\000o\000l\000u\000m\000e\000\040\000V\000\040\000e\000x\000t\000e\000n\000s\000i\000o\000n\000s}{section.11}% 47
\BOOKMARK [1][-]{section.12}{\376\377\000C\000o\000n\000c\000l\000u\000s\000i\000o\000n}{}% 48

exec
/usr/local/bin/zsh -lc "pdfinfo /tmp/infra-comparison-lemmas-latexcheck/infra-comparison-lemmas.pdf | sed -n '1,80p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
Title:           
Subject:         
Keywords:        
Author:          
Creator:         LaTeX with hyperref
Producer:        pdfTeX-1.40.29
CreationDate:    Tue May  5 21:19:16 2026 CST
ModDate:         Tue May  5 21:19:16 2026 CST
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
File size:       338620 bytes
Optimized:       no
PDF version:     1.7

exec
/usr/local/bin/zsh -lc "pdffonts /tmp/infra-comparison-lemmas-latexcheck/infra-comparison-lemmas.pdf | sed -n '1,80p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
name                                 type              encoding         emb sub uni object ID
------------------------------------ ----------------- ---------------- --- --- --- ---------
KKHDEH+CMSSBX10                      Type 1            Builtin          yes yes yes    202  0
YNRGQY+CMR17                         Type 1            Builtin          yes yes yes    205  0
HAMIWQ+CMR12                         Type 1            Builtin          yes yes yes    206  0
KUDPMU+CMTI12                        Type 1            Builtin          yes yes yes    207  0
ZSDIZB+CMTT12                        Type 1            Builtin          yes yes yes    208  0
KNOUWD+CMSY10                        Type 1            Builtin          yes yes yes    209  0
QZKRDM+CMBX10                        Type 1            Builtin          yes yes yes    210  0
BRQFVO+CMR10                         Type 1            Builtin          yes yes yes    211  0
PWEDPX+CMTI10                        Type 1            Builtin          yes yes yes    212  0
SKWQGN+CMMI10                        Type 1            Builtin          yes yes yes    213  0
WIIVIQ+CMTT10                        Type 1            Builtin          yes yes yes    214  0
XZSDNJ+CMBX12                        Type 1            Builtin          yes yes yes    256  0
PCGJJQ+CMMI12                        Type 1            Builtin          yes yes yes    257  0
SNTMXT+CMMI8                         Type 1            Builtin          yes yes yes    258  0
ABVMPW+SFTT1200                      Type 1            Custom           yes yes yes    280  0
TWWQBJ+SFRM1200                      Type 1            Custom           yes yes yes    287  0
CGTGIN+MSBM10                        Type 1            Builtin          yes yes yes    288  0
ATJKXR+CMR8                          Type 1            Builtin          yes yes yes    289  0
XQGVUZ+CMSY8                         Type 1            Builtin          yes yes yes    325  0
PKDJOS+CMBXTI10                      Type 1            Builtin          yes yes yes    354  0
GTTSFE+CMITT10                       Type 1            Builtin          yes yes yes    405  0

exec
/usr/local/bin/zsh -lc 'command -v chktex >/dev/null && chktex -q -n1 -n8 -n11 -n12 -n13 -n24 -n36 papers/latex/infra-comparison-lemmas.tex || true' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
Warning 18 in papers/latex/infra-comparison-lemmas.tex line 40: Use either `` or '' as an alternative to `"'.
  morestring=[b]"  
                ^
Warning 2 in papers/latex/infra-comparison-lemmas.tex line 180: Non-breaking space (`~') should have been used.
\cite{nlab-open-problems}). What we do is far less ambitious  
^
Warning 38 in papers/latex/infra-comparison-lemmas.tex line 490: You should not use punctuation in front of quotes.
induction.'' There are \emph{two layers} of work:  
         ^
Warning 38 in papers/latex/infra-comparison-lemmas.tex line 616: You should not use punctuation in front of quotes.
Theorem~A.''  
         ^
Warning 2 in papers/latex/infra-comparison-lemmas.tex line 623: Non-breaking space (`~') should have been used.
\cite[Sec.~4]{etcs-izf-folds}, the Volume~II Part~III paper).  
^
Warning 2 in papers/latex/infra-comparison-lemmas.tex line 754: Non-breaking space (`~') should have been used.
\cite{diaconescu1975axiom} shows that adding it to constructive  
^
Warning 2 in papers/latex/infra-comparison-lemmas.tex line 940: Non-breaking space (`~') should have been used.
\cite{mathlib-modeltheory-skolem} --- but the constructive  
^
Warning 2 in papers/latex/infra-comparison-lemmas.tex line 944: Non-breaking space (`~') should have been used.
\cite{herbelin-ilik-2024} provides one possible programme,  
^
Warning 2 in papers/latex/infra-comparison-lemmas.tex line 961: Non-breaking space (`~') should have been used.
the work of Herbelin and Ilik \cite{herbelin-ilik-2024} and  
                             ^
Warning 2 in papers/latex/infra-comparison-lemmas.tex line 963: Non-breaking space (`~') should have been used.
\cite{forssell-awodey-henkin}. (I3) is not in any current  
^
Warning 2 in papers/latex/infra-comparison-lemmas.tex line 965: Non-breaking space (`~') should have been used.
problem at \cite{nlab-open-problems}: whether the cumulative  
          ^
Warning 2 in papers/latex/infra-comparison-lemmas.tex line 1066: Non-breaking space (`~') should have been used.
(Theorem~A of \cite{infra-comparison-lemmas-2026}),  
             ^
Warning 2 in papers/latex/infra-comparison-lemmas.tex line 1083: Non-breaking space (`~') should have been used.
\cite{vol3-comparison-hs} to Volume~IV's  
^
Warning 2 in papers/latex/infra-comparison-lemmas.tex line 1136: Non-breaking space (`~') should have been used.
\cite{mathlib-modeltheory-skolem} with formalisations of  
^
Warning 2 in papers/latex/infra-comparison-lemmas.tex line 1168: Non-breaking space (`~') should have been used.
The 2024 paper of Herbelin and Ilik \cite{herbelin-ilik-2024}  
                                   ^
Warning 2 in papers/latex/infra-comparison-lemmas.tex line 1172: Non-breaking space (`~') should have been used.
2025 follow-on \cite{forssell-2025} establishes a natural  
              ^
Warning 2 in papers/latex/infra-comparison-lemmas.tex line 1182: Non-breaking space (`~') should have been used.
The nLab open-problems list \cite{nlab-open-problems}  
                           ^
Warning 2 in papers/latex/infra-comparison-lemmas.tex line 1194: Non-breaking space (`~') should have been used.
Volume~II Part~III \cite{etcs-izf-folds} proved the ETCS  
                  ^
Warning 44 in papers/latex/infra-comparison-lemmas.tex line 1214: User Regex: -2:Use \toprule, \midrule, or \bottomrule from booktabs.
\hline  
^^^^^^
Warning 44 in papers/latex/infra-comparison-lemmas.tex line 1216: User Regex: -2:Use \toprule, \midrule, or \bottomrule from booktabs.
\hline  
^^^^^^
Warning 44 in papers/latex/infra-comparison-lemmas.tex line 1227: User Regex: -2:Use \toprule, \midrule, or \bottomrule from booktabs.
\hline  
^^^^^^
Warning 2 in papers/latex/infra-comparison-lemmas.tex line 1357: Non-breaking space (`~') should have been used.
        \cite{booij-thesis}, the cubical type theory paper of  
       ^
Warning 2 in papers/latex/infra-comparison-lemmas.tex line 1358: Non-breaking space (`~') should have been used.
        Mörtberg and Vezzosi \cite{cubical-agda-jfp}, and the  
                             ^
Warning 2 in papers/latex/infra-comparison-lemmas.tex line 1359: Non-breaking space (`~') should have been used.
        boundary-filling automation of \cite{boundary-filling-fscd24}.  
                                      ^
Warning 2 in papers/latex/infra-comparison-lemmas.tex line 1362: Non-breaking space (`~') should have been used.
        \cite{herbelin-ilik-2024} and (I2)/(I3) following  
       ^
Warning 2 in papers/latex/infra-comparison-lemmas.tex line 1363: Non-breaking space (`~') should have been used.
        \cite{forssell-2025}.  
       ^

exec
/usr/local/bin/zsh -lc "rg -n \"booktabs|toprule|midrule|bottomrule|\\\\hline|\\\\usepackage\\{booktabs\\}\" papers/latex/*.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 2 in 0ms:
rg: regex parse error:
    (?:booktabs|toprule|midrule|bottomrule|\hline|\usepackage\{booktabs\})
                                           ^^
error: unrecognized escape sequence

exec
/usr/local/bin/zsh -lc "rg -n \"\\\\cite\\{| \\\\cite|"'^'"\\\\cite\" papers/latex/infra-mathlib-cache.tex papers/latex/infra-cauchy-reals.tex | head -n 80" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
rg: regex parse error:
    (?:\cite\{| \cite|^\cite)
       ^^
error: unrecognized escape sequence

exec
/usr/local/bin/zsh -lc "rg -n \"\\\\usepackage\\[T1\\]\\{fontenc\\}|\\\\usepackage\\{lmodern\\}|\\\\usepackage\\{booktabs\\}\" papers/latex/*.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 2 in 0ms:
rg: regex parse error:
    (?:\usepackage\[T1\]\{fontenc\}|\usepackage\{lmodern\}|\usepackage\{booktabs\})
         ^
error: invalid hexadecimal digit

exec
/usr/local/bin/zsh -lc "rg -n -F -e 'booktabs' -e '\\toprule' -e '\\midrule' -e '\\bottomrule' -e '\\hline' papers/latex/*.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
papers/latex/oq3-directed-univalence.tex:19:\usepackage{booktabs}
papers/latex/oq3-directed-univalence.tex:320:\toprule
papers/latex/oq3-directed-univalence.tex:322:\midrule
papers/latex/oq3-directed-univalence.tex:331:\bottomrule
papers/latex/oq1-cubical-zeta.tex:837:$k$ & $q_k$ & $\zeta(2k)$ (numeric) & agreement error \\ \hline
papers/latex/infra-mathlib-cache.tex:27:\usepackage{booktabs}    % \toprule / \midrule / \bottomrule
papers/latex/infra-mathlib-cache.tex:987:\toprule
papers/latex/infra-mathlib-cache.tex:989:\midrule
papers/latex/infra-mathlib-cache.tex:997:\bottomrule
papers/latex/infra-mathlib-cache.tex:1277:\toprule
papers/latex/infra-mathlib-cache.tex:1279:\midrule
papers/latex/infra-mathlib-cache.tex:1289:\bottomrule
papers/latex/infra-comparison-lemmas.tex:1214:\hline
papers/latex/infra-comparison-lemmas.tex:1216:\hline
papers/latex/infra-comparison-lemmas.tex:1227:\hline

exec
/usr/local/bin/zsh -lc "rg -n -F '\\cite{' papers/latex/infra-mathlib-cache.tex papers/latex/infra-cauchy-reals.tex | head -n 80" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
papers/latex/infra-mathlib-cache.tex:153:Volume III of the HoTT-Riemann programme \cite{vol3} produced six
papers/latex/infra-mathlib-cache.tex:179:\cite{vol4-knowledge-base} for the project-level briefing.
papers/latex/infra-mathlib-cache.tex:422:each \texttt{lake build} cloned Mathlib~\cite{mathlib4} afresh.
papers/latex/infra-mathlib-cache.tex:423:The recommended pattern \cite{mathlib-wiki-shared} for sharing a
papers/latex/infra-mathlib-cache.tex:632:\texttt{actions/cache@v4}~\cite{actions-cache};
papers/latex/infra-mathlib-cache.tex:634:\cite{mathlib-wiki-deps} on cache miss to download oleans from
papers/latex/infra-mathlib-cache.tex:733:We use \texttt{leanprover/lean-action@v1}~\cite{lean-action} rather
papers/latex/infra-mathlib-cache.tex:734:than hand-rolling elan~\cite{elan,lean4-doc} and lake invocations.
papers/latex/infra-mathlib-cache.tex:761:Volume III pattern \cite{vol3-verdicts} of nine incomplete verdicts
papers/latex/infra-mathlib-cache.tex:764:of \cite{vol2-part2}.
papers/latex/infra-mathlib-cache.tex:778:candidate condensed topos~\cite{rasekh-elem-topos} is independent
papers/latex/infra-mathlib-cache.tex:1082:\item[Reservoir-based dependency.] Lean Reservoir~\cite{reservoir}

exec
/usr/local/bin/zsh -lc "rg -n -F -e '\\usepackage[T1]{fontenc}' -e '\\usepackage{lmodern}' -e '\\usepackage{booktabs}' papers/latex/*.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
papers/latex/oq3-directed-univalence.tex:19:\usepackage{booktabs}
papers/latex/infra-mathlib-cache.tex:4:\usepackage[T1]{fontenc}
papers/latex/infra-mathlib-cache.tex:5:\usepackage{lmodern}
papers/latex/infra-mathlib-cache.tex:27:\usepackage{booktabs}    % \toprule / \midrule / \bottomrule

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/infra-mathlib-cache.tex | sed -n '1,45p' && nl -ba papers/latex/oq3-directed-univalence.tex | sed -n '1,35p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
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

codex
Checked `papers/latex/infra-comparison-lemmas.tex` with repeated `pdflatex` passes. No fatal compilation errors, undefined refs/citations, or overfull/underfull boxes remain after reruns. Issues found:

1. `papers/latex/infra-comparison-lemmas.tex:3-4`, with symptoms at `:428`, `:502`, `:771`  
   The document requests bold typewriter text, but the default OT1 Computer Modern typewriter font has no bold shape, so LaTeX substitutes medium typewriter. This affects `\texttt` in headings and Lean listing keywords.  
   Fix: add near the top:
   ```tex
   \usepackage[T1]{fontenc}
   \usepackage{lmodern}
   ```

2. `papers/latex/infra-comparison-lemmas.tex:179-180`, `:622-623`, `:753-754`, `:939-940`, `:943-944`, `:961`, `:963`, `:965`, `:1066`, `:1082-1083`, `:1135-1136`, `:1168`, `:1172`, `:1182`, `:1194`, `:1356-1359`, `:1362-1363`  
   Citation spacing is inconsistent and allows bad line breaks before citations.  
   Fix: use nonbreaking citation spacing, e.g. `cf.~\cite{...}`, `Ilik~\cite{...}`, `at~\cite{...}`, `following~\cite{...}`.

3. `papers/latex/infra-comparison-lemmas.tex:1214`, `:1216`, `:1227`  
   The results table uses raw `\hline`, while nearby infrastructure papers use `booktabs`; this is inconsistent table styling.  
   Fix: add `\usepackage{booktabs}` in the preamble and replace these with `\toprule`, `\midrule`, and `\bottomrule`.

VERDICT: NEEDS_FIX
2026-05-06T03:21:06.054447Z ERROR codex_core::session: failed to record rollout items: thread 019dfb4a-cf51-77a3-878b-c4139756903f not found
tokens used
123,571
Checked `papers/latex/infra-comparison-lemmas.tex` with repeated `pdflatex` passes. No fatal compilation errors, undefined refs/citations, or overfull/underfull boxes remain after reruns. Issues found:

1. `papers/latex/infra-comparison-lemmas.tex:3-4`, with symptoms at `:428`, `:502`, `:771`  
   The document requests bold typewriter text, but the default OT1 Computer Modern typewriter font has no bold shape, so LaTeX substitutes medium typewriter. This affects `\texttt` in headings and Lean listing keywords.  
   Fix: add near the top:
   ```tex
   \usepackage[T1]{fontenc}
   \usepackage{lmodern}
   ```

2. `papers/latex/infra-comparison-lemmas.tex:179-180`, `:622-623`, `:753-754`, `:939-940`, `:943-944`, `:961`, `:963`, `:965`, `:1066`, `:1082-1083`, `:1135-1136`, `:1168`, `:1172`, `:1182`, `:1194`, `:1356-1359`, `:1362-1363`  
   Citation spacing is inconsistent and allows bad line breaks before citations.  
   Fix: use nonbreaking citation spacing, e.g. `cf.~\cite{...}`, `Ilik~\cite{...}`, `at~\cite{...}`, `following~\cite{...}`.

3. `papers/latex/infra-comparison-lemmas.tex:1214`, `:1216`, `:1227`  
   The results table uses raw `\hline`, while nearby infrastructure papers use `booktabs`; this is inconsistent table styling.  
   Fix: add `\usepackage{booktabs}` in the preamble and replace these with `\toprule`, `\midrule`, and `\bottomrule`.

VERDICT: NEEDS_FIX
