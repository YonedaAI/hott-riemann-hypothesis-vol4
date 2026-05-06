---
reviewer: codex (OpenAI)
type: formatting
paper: infra-comparison-lemmas
round: 2
date: 2026-05-06T03:13:48Z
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
session id: 019dfb47-04ca-78d1-b054-0ea90d3d42a1
--------
user
Review papers/latex/infra-comparison-lemmas.tex for LaTeX formatting issues: compilation errors, missing packages, broken references, inconsistent styling, overfull/underfull boxes, spacing problems. List all issues with line numbers and concrete fixes. End your response with a VERDICT line — exactly one of: VERDICT: PASS (no issues remain) or VERDICT: NEEDS_FIX (issues listed above must be fixed).
codex
I’ll review this read-only: first inspect the target TeX and surrounding project config, then run the narrowest compilation/checks I can to separate real failures from stylistic risks.
exec
/usr/local/bin/zsh -lc "find . -maxdepth 3 \\( -name 'latexmkrc' -o -name '*.bib' -o -name 'Makefile' -o -name 'package.json' -o -name '*.cls' -o -name '*.sty' \\) -print" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/infra-comparison-lemmas.tex | sed -n '1,260p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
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
    27	% URL/path breaking for long identifiers and bibliography URLs
    28	\usepackage{xurl}
    29	
    30	% Listings for Lean snippets
    31	\usepackage{listings}
    32	\lstdefinelanguage{Lean}{
    33	  morekeywords={theorem,lemma,def,structure,class,instance,inductive,
    34	    coinductive,abbrev,namespace,end,open,import,variable,variables,
    35	    section,let,fun,match,with,where,by,do,if,then,else,have,
    36	    show,exact,intro,intros,apply,refine,calc,rw,simp,sorry,axiom,
    37	    Type,Prop,Sort,True,False,Iff,not,and,or,forall,exists},
    38	  sensitive=true,
    39	  morecomment=[l]{--},
    40	  morecomment=[s]{/-}{-/},
    41	  morestring=[b]"
    42	}
    43	\lstset{
    44	  basicstyle=\ttfamily\small,
    45	  keywordstyle=\bfseries\color{blue!60!black},
    46	  commentstyle=\itshape\color{green!50!black},
    47	  stringstyle=\color{red!60!black},
    48	  showstringspaces=false,
    49	  breaklines=true,
    50	  frame=single,
    51	  framerule=0.3pt,
    52	  framesep=4pt,
    53	  xleftmargin=8pt,
    54	  xrightmargin=4pt
    55	}
    56	
    57	% Theorem environments
    58	\newtheorem{theorem}{Theorem}[section]
    59	\newtheorem{proposition}[theorem]{Proposition}
    60	\newtheorem{lemma}[theorem]{Lemma}
    61	\newtheorem{corollary}[theorem]{Corollary}
    62	\theoremstyle{definition}
    63	\newtheorem{definition}[theorem]{Definition}
    64	\newtheorem{example}[theorem]{Example}
    65	\theoremstyle{remark}
    66	\newtheorem{remark}[theorem]{Remark}
    67	\newtheorem{conjecture}[theorem]{Conjecture}
    68	
    69	% GrokRxiv sidebar
    70	\definecolor{grokgray}{RGB}{110,110,110}
    71	\AddEverypageHook{%
    72	  \ifnum\value{page}=1
    73	    \begin{tikzpicture}[remember picture, overlay]
    74	      \node[
    75	        rotate=90,
    76	        anchor=south,
    77	        font=\Large\sffamily\bfseries\color{grokgray},
    78	        inner sep=0pt
    79	      ] at ([xshift=38pt, yshift=0.52\paperheight]current page.south west)
    80	      {GrokRxiv:2026.05.infra-comparison-lemmas\quad
    81	       [\,math.LO\,]\quad
    82	       05 May 2026};
    83	    \end{tikzpicture}
    84	  \fi
    85	}
    86	
    87	\title{Cross-Cutting Infrastructure III \\
    88	       The Comparison Lemma Library: \\
    89	       From Theorem A to a Stable Citation API}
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
   103	This paper is the third of Volume IV's three cross-cutting
   104	infrastructure deliverables for the HoTT--Riemann Hypothesis
   105	programme. Volume III's foundational comparison paper proved
   106	\emph{Theorem A} --- the forward direction of a ZFC$\leftrightarrow$HoTT
   107	transfer principle for $\zeta$-free first-order field-language
   108	sentences --- at the HoTT-informal level, with a single
   109	codex-repaired tautology in the accompanying Lean stub. The
   110	remainder of Volume III sat on top of this result without ever
   111	formalising it: the OQ1 paper cites Theorem~A as background
   112	context, the OQ5 paper does the same in its Section~7, but
   113	neither downstream paper actually depends on a machine-checked
   114	artefact, because no machine-checked artefact exists.
   115	
   116	Volume~IV's remit is to fix that. We construct
   117	\texttt{InfraComparisonLemmas.lean}, a Lean~4 / Mathlib library
   118	that exposes Theorem~A and a small family of corollaries as
   119	named theorems behind a stable interface, so that the OQ1 and
   120	OQ5 Volume~IV papers can write \emph{``by Theorem~A''} and have
   121	that phrase resolve to a real \verb|theorem| declaration. The
   122	library is parameterised over an
   123	\emph{interpretation functor}
   124	$I : \mathrm{ZFCStruct} \to \mathrm{HoTTStruct}$, exposed
   125	abstractly as a Lean type class so that any concrete choice
   126	(the proxy identity-on-Mathlib-types interpretation, or a
   127	future genuinely cubical one) plugs in without changing the
   128	downstream citation API.
   129	
   130	We prove the forward direction in full inside Lean, modulo
   131	two explicit axioms exposed as fields of the
   132	\texttt{InterpretationFunctor} type class
   133	(\texttt{preserves\_field\_axioms} and
   134	\texttt{preserves\_first\_order}), each of which is
   135	discharged by \verb|rfl| in the proxy interpretation but is
   136	left as a hypothesis on every external citation. The reverse
   137	direction --- Volume~III's Conjecture~C --- requires constructive
   138	model theory, internal Henkin completeness, sheaf-semantic
   139	transfer, and a non-trivial cubical analytic continuation
   140	library; we explicitly defer it to Volume~V and document
   141	exactly which infrastructure must be built to attempt it.
   142	
   143	The deliverable is a library \texttt{InfraComparisonLemmas} that
   144	exposes nine named theorems on a stable interface; an interface
   145	contract specifying what \emph{``by Theorem~A''} means for
   146	downstream citations; and a Haskell prototype, ported from
   147	Volume~III's \texttt{Comparison.hs}, that exercises the same
   148	interface on a finite-domain test suite.
   149	\end{abstract}
   150	
   151	\tableofcontents
   152	\bigskip
   153	
   154	\section{Introduction}
   155	\label{sec:intro}
   156	
   157	\subsection{The role of infrastructure papers in Volume IV}
   158	
   159	Volume~IV of the HoTT--Riemann Hypothesis programme has six
   160	parallel research workstreams: three primary research
   161	targets (OQ1, OQ3, OQ5) and three cross-cutting infrastructure
   162	items (\texttt{infra-mathlib-cache}, \texttt{infra-cauchy-reals},
   163	and the present paper, \texttt{infra-comparison-lemmas}).
   164	The infrastructure papers exist because Volume~III revealed
   165	that a substantial fraction of the ``incomplete'' verdicts in
   166	its Lean verdict matrix (3 valid / 0 invalid / 29 incomplete)
   167	were not mathematical incompletenesses --- they were
   168	infrastructure failures: \texttt{lake build} blocked on Mathlib
   169	master clone, the \texttt{Cubical.HITs.CauchyReals} module
   170	unmerged upstream, and \texttt{Comparison.lean} containing a
   171	single \verb|trivial FE → FE| tautology in lieu of an
   172	actual transfer theorem.
   173	
   174	The present paper addresses the third of these. We do
   175	\emph{not} attempt to prove Volume~III's full Conjecture~C
   176	(reverse direction); we do \emph{not} attempt to remove the
   177	proxy nature of the interpretation functor; and we do
   178	\emph{not} attempt to settle the open problem about whether
   179	HoTT extended with the cumulative-hierarchy construction
   180	proves the same set-theoretic statements as ZFC (cf.
   181	\cite{nlab-open-problems}). What we do is far less ambitious
   182	and far more tractable: we lift Theorem~A from the paper into
   183	Lean, expose it as a named theorem behind an interface, and
   184	verify that downstream citations resolve.
   185	
   186	\subsection{Volume III's predecessor and its limitations}
   187	
   188	Volume~III's paper \emph{``A Foundational Comparison Theorem
   189	for $\zeta$ in HoTT and ZFC''}
   190	(\path{papers/oq3-foundational-comparison-theorem/paper.tex})
   191	proved four results:
   192	
   193	\begin{itemize}
   194	  \item \textbf{Theorem~A.} For every closed first-order
   195	        field-language formula $\varphi$ \emph{not mentioning}
   196	        $\zeta$, if HoTT proves $\varphi$ on
   197	        $(\mathbb{C}_c, +, \times)$ then ZFC proves $\varphi$
   198	        on $(\mathbb{C}, +, \times)$, and vice versa.
   199	        Proved at the HoTT-informal level via the
   200	        interpretation functor.
   201	
   202	  \item \textbf{Theorem~B.} For closed $\zeta$-aware formulas,
   203	        the same forward direction holds modulo the
   204	        \emph{definitional compatibility} hypothesis
   205	        $\mathrm{DC}_\zeta$, asserting that the HoTT-side
   206	        $\zeta_{\mathrm{HoTT}}$ agrees with the classical
   207	        $\zeta$ on the common domain $\mathbb{C} \setminus
   208	        \{1\}$ via the interpretation functor.
   209	
   210	  \item \textbf{Conjecture~C.} The reverse direction at the
   211	        $\zeta$-aware level. Open. Stated with an explicit
   212	        list (I1)--(I5) of required constructive
   213	        infrastructure: a Henkin model, internal
   214	        completeness, sheaf-semantic transfer, the cubical
   215	        analytic continuation library, and a LEM-detection
   216	        programme.
   217	
   218	  \item \textbf{Lemma~D.} The functional equation
   219	        $\zeta(s) = \chi(s)\,\zeta(1-s)$ as a concrete
   220	        witness: the forward direction is provable from
   221	        Theorem~B, the reverse is open and inherits the
   222	        Conjecture~C obstructions.
   223	\end{itemize}
   224	
   225	The Lean stub at
   226	\path{lean/oq3-foundational-comparison-theorem/Comparison.lean}
   227	stated all four results but proved nothing
   228	non-trivial. The codex \texttt{gpt-5.5 xhigh} review flagged the
   229	\verb|FE -> FE| body as a tautology and proposed the obvious
   230	repair, which Volume~III applied. The repaired file remained
   231	incapable of supporting downstream citations because:
   232	
   233	\begin{enumerate}
   234	  \item The carriers \verb|R_c| and \verb|C_c| were
   235	        \verb|abbrev| aliases for Mathlib's \verb|Real| and
   236	        \verb|Complex|. There was no \emph{interpretation
   237	        functor} as such; the ``proxy interpretation'' was
   238	        the identity, hard-coded.
   239	  \item There was no \verb|FieldFormula| type in any
   240	        non-trivial sense: the type was \verb|Prop|, the
   241	        forward direction was \verb|exact hHoTT|, and the
   242	        result type-checked but said nothing about field
   243	        languages.
   244	  \item There was no parameterisation: a downstream paper
   245	        wanting to plug in a different interpretation
   246	        (e.g.\ a real cubical-Cauchy-reals one once OQ1 lands)
   247	        would have had to fork the file rather than supply an
   248	        instance.
   249	\end{enumerate}
   250	
   251	\subsection{What this paper delivers}
   252	
   253	We replace the Volume~III stub with an honest Lean library
   254	\texttt{InfraComparisonLemmas.lean} that:
   255	
   256	\begin{enumerate}
   257	  \item \textbf{Defines} a Lean type class
   258	        \texttt{InterpretationFunctor} capturing the
   259	        abstract $I : \mathrm{ZFCStruct} \to
   260	        \mathrm{HoTTStruct}$ used in Volume~III's paper.

exec
/usr/local/bin/zsh -lc "rg -n \"infra-comparison-lemmas|documentclass|usepackage|label\\{|ref\\{|cite\\{|bibliography|biblatex|hyperref|cleveref|geometry|microtype|overfull|underfull\" papers -S" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
papers/latex/oq1-cubical-zeta.tex:1:\documentclass[12pt]{article}
papers/latex/oq1-cubical-zeta.tex:9:\usepackage{amsmath,amssymb,amsthm}
papers/latex/oq1-cubical-zeta.tex:10:\usepackage{tikz-cd}
papers/latex/oq1-cubical-zeta.tex:11:\usepackage{tikz}
papers/latex/oq1-cubical-zeta.tex:12:\usepackage{hyperref}
papers/latex/oq1-cubical-zeta.tex:13:\usepackage{cleveref}
papers/latex/oq1-cubical-zeta.tex:14:\usepackage{graphicx}
papers/latex/oq1-cubical-zeta.tex:15:\usepackage[margin=1in]{geometry}
papers/latex/oq1-cubical-zeta.tex:16:\usepackage{everypage}
papers/latex/oq1-cubical-zeta.tex:17:\usepackage{xcolor}
papers/latex/oq1-cubical-zeta.tex:18:\usepackage{enumitem}
papers/latex/oq1-cubical-zeta.tex:19:\usepackage{listings}
papers/latex/oq1-cubical-zeta.tex:20:\usepackage{mathtools}
papers/latex/oq1-cubical-zeta.tex:142:The HoTT--Riemann programme of \cite{vol1synthesis,vol2partI,vol3OQ1} aims
papers/latex/oq1-cubical-zeta.tex:147:type (HIIT) Cauchy reals $\Rc$ \cite{vol2partII}, the unit-interval
papers/latex/oq1-cubical-zeta.tex:148:quotient $\nuF / \bisim \simeq [0,1]_{\Rc}$ \cite{vol2partI}, and the
papers/latex/oq1-cubical-zeta.tex:157:Volume~III's OQ1 paper \cite{vol3OQ1} delivered a 28-page argument at
papers/latex/oq1-cubical-zeta.tex:168:  \item A Cubical Agda starter implementation (\Cref{sec:agda}) of
papers/latex/oq1-cubical-zeta.tex:174:    (cf.\ \Cref{sec:agda} \textbf{(B1)--(B4)}). The proof scheme
papers/latex/oq1-cubical-zeta.tex:175:    (\Cref{sec:proof}) is given as a \emph{paper} proof, with the
papers/latex/oq1-cubical-zeta.tex:178:  \item A constructive Bernoulli library (\Cref{sec:bernoulli}) using
papers/latex/oq1-cubical-zeta.tex:181:  \item A schematic generalisation (\Cref{sec:k-general}) showing that
papers/latex/oq1-cubical-zeta.tex:184:    \cite{washington1997introduction}) and the partial-sum
papers/latex/oq1-cubical-zeta.tex:186:  \item A Lean~4 shadow (\Cref{sec:lean}) that states the $k = 1$
papers/latex/oq1-cubical-zeta.tex:189:  \item A discussion (\Cref{sec:discussion}) of the
papers/latex/oq1-cubical-zeta.tex:205:identified by Cubical Agda's path type (\cite{mortbergvezzosi2019}; in
papers/latex/oq1-cubical-zeta.tex:220:\Cref{sec:framework} fixes notation and recalls the digit-stream final
papers/latex/oq1-cubical-zeta.tex:222:\Cref{sec:bernoulli} gives the constructive Bernoulli library and
papers/latex/oq1-cubical-zeta.tex:224:3$. \Cref{sec:predicate} defines the bisimulation-closed predicate
papers/latex/oq1-cubical-zeta.tex:225:$\Pzeta$ and proves the bisimulation closure lemma. \Cref{sec:proof}
papers/latex/oq1-cubical-zeta.tex:227:\Cref{sec:k-general} sketches the $k \ge 2$ extension.
papers/latex/oq1-cubical-zeta.tex:228:\Cref{sec:agda} describes the formal Cubical Agda implementation in
papers/latex/oq1-cubical-zeta.tex:229:detail. \Cref{sec:lean} describes the Lean~4 shadow.
papers/latex/oq1-cubical-zeta.tex:230:\Cref{sec:discussion} discusses the upstream PR pathway and known
papers/latex/oq1-cubical-zeta.tex:234:\section{Mathematical framework}\label{sec:framework}
papers/latex/oq1-cubical-zeta.tex:239:\Cref{sec:agda}.
papers/latex/oq1-cubical-zeta.tex:250:\begin{equation}\label{eq:nuFb}
papers/latex/oq1-cubical-zeta.tex:257:are bisimilar in the standard sense (\cite{mortbergvezzosi2019,
papers/latex/oq1-cubical-zeta.tex:262:\begin{equation}\label{eq:alphan}
papers/latex/oq1-cubical-zeta.tex:269:\begin{definition}[Carry-bisimulation, \cite{vol2partI}]\label{def:bisim}
papers/latex/oq1-cubical-zeta.tex:286:\begin{theorem}[Unit-interval equivalence, \cite{vol2partI}]\label{thm:unit-interval}
papers/latex/oq1-cubical-zeta.tex:309:\begin{definition}[Pointed-class predicate]\label{def:pointed}
papers/latex/oq1-cubical-zeta.tex:321:\Cref{def:pointed} is the trivial case. The substantive case is the
papers/latex/oq1-cubical-zeta.tex:324:\begin{definition}[Real-valued pointed-class predicate]\label{def:rpred}
papers/latex/oq1-cubical-zeta.tex:335:The proof of contractibility in \Cref{def:rpred} reduces to the
papers/latex/oq1-cubical-zeta.tex:336:universal property of the quotient and to \Cref{thm:unit-interval}: the
papers/latex/oq1-cubical-zeta.tex:343:\section{The constructive Bernoulli library}\label{sec:bernoulli}
papers/latex/oq1-cubical-zeta.tex:350:\begin{equation}\label{eq:bernGF}
papers/latex/oq1-cubical-zeta.tex:356:\begin{equation}\label{eq:bernRec}
papers/latex/oq1-cubical-zeta.tex:362:\begin{lemma}[Constructive Bernoulli stream]\label{lem:bern-stream}
papers/latex/oq1-cubical-zeta.tex:363:The recurrence \eqref{eq:bernRec} defines a primitive recursive
papers/latex/oq1-cubical-zeta.tex:385:\begin{example}[Initial values]\label{ex:bern-vals}
papers/latex/oq1-cubical-zeta.tex:399:\begin{definition}[Euler coefficient]\label{def:qk}
papers/latex/oq1-cubical-zeta.tex:404:The classical Euler identity \cite{washington1997introduction} states
papers/latex/oq1-cubical-zeta.tex:405:\begin{equation}\label{eq:euler}
papers/latex/oq1-cubical-zeta.tex:410:\begin{lemma}[Initial values of $q_k$]\label{lem:qk-vals}
papers/latex/oq1-cubical-zeta.tex:421:The values $B_{2k}$ for $k \le 6$ are taken from \Cref{ex:bern-vals};
papers/latex/oq1-cubical-zeta.tex:425:\begin{lemma}[$q_k \neq 0$]\label{lem:qk-nonzero}
papers/latex/oq1-cubical-zeta.tex:430:By the von Staudt--Clausen theorem \cite{washington1997introduction},
papers/latex/oq1-cubical-zeta.tex:445:\begin{definition}[BBP fractional digit stream of $\pi$]\label{def:bbp}
papers/latex/oq1-cubical-zeta.tex:446:Following \cite{bbp1997}, the BBP formula
papers/latex/oq1-cubical-zeta.tex:457:construction]\label{rem:pi-minus-3}
papers/latex/oq1-cubical-zeta.tex:478:  \item Apply the floor-rounding extraction (\Cref{def:qpi}) to
papers/latex/oq1-cubical-zeta.tex:492:\begin{definition}[The target real for index $k$]\label{def:zetatarget}
papers/latex/oq1-cubical-zeta.tex:503:\begin{definition}[Centre stream for index $k$]\label{def:qpi}
papers/latex/oq1-cubical-zeta.tex:529:By the classical Euler identity \eqref{eq:euler}, both sequences have
papers/latex/oq1-cubical-zeta.tex:531:bisimular under \Cref{def:bisim}. The carry phenomenon flagged in
papers/latex/oq1-cubical-zeta.tex:537:\begin{remark}[Computational status]\label{rem:computational}
papers/latex/oq1-cubical-zeta.tex:538:\Cref{def:qpi} produces a representative; the \emph{equivalence class}
papers/latex/oq1-cubical-zeta.tex:541:\Cref{thm:unit-interval}. In our Haskell port (\Cref{sec:haskell}) we
papers/latex/oq1-cubical-zeta.tex:548:\section{The bisimulation-closed predicate $\Pzeta$}\label{sec:predicate}
papers/latex/oq1-cubical-zeta.tex:553:\begin{definition}[Predicate $\Pzeta$]\label{def:pzeta}
papers/latex/oq1-cubical-zeta.tex:572:\begin{lemma}[$\Pzeta$ is bisimulation-closed]\label{lem:pzeta-bisim}
papers/latex/oq1-cubical-zeta.tex:579:By \Cref{def:bisim}, $s \bisim t$ implies $\lim_n \alpha_n(s) =_{\Rc}
papers/latex/oq1-cubical-zeta.tex:593:\begin{theorem}[Three presentations agree, \cite{vol3OQ1}]\label{thm:three-pres}
papers/latex/oq1-cubical-zeta.tex:596:  \item the streaming product $s_{q_k \pi^{2k}}$ of \Cref{def:qpi},
papers/latex/oq1-cubical-zeta.tex:605:(b) $\bisim$ (c) is immediate from \Cref{def:pzeta}: by definition both
papers/latex/oq1-cubical-zeta.tex:607:bisimular by \Cref{def:bisim}. (a) $\bisim$ (b) is the classical Euler
papers/latex/oq1-cubical-zeta.tex:608:identity \eqref{eq:euler} interpreted as an identity of Cauchy reals:
papers/latex/oq1-cubical-zeta.tex:611:the cross-system bridge described in \Cref{sec:lean}. The bisimilarity
papers/latex/oq1-cubical-zeta.tex:612:then follows from \Cref{thm:unit-interval}: the streaming-product
papers/latex/oq1-cubical-zeta.tex:618:\section{The contractibility theorem for $k = 1$}\label{sec:proof}
papers/latex/oq1-cubical-zeta.tex:621:\begin{theorem}[Contractibility, $k = 1$]\label{thm:contract-k1}
papers/latex/oq1-cubical-zeta.tex:645:\Cref{def:qpi}\,(a) (the Dirichlet stream of $\zeta(2)/2$) or by
papers/latex/oq1-cubical-zeta.tex:646:\Cref{def:qpi}\,(b) (the Bernoulli-$\pi$ stream
papers/latex/oq1-cubical-zeta.tex:670:By \Cref{thm:unit-interval}, $\nuF / \bisim \simeq [0,1]_{\Rc}$ as
papers/latex/oq1-cubical-zeta.tex:691:\begin{remark}[Why this is non-trivial in Cubical Agda]\label{rem:nontrivial}
papers/latex/oq1-cubical-zeta.tex:692:In a classical proof assistant, the statement of \Cref{thm:contract-k1}
papers/latex/oq1-cubical-zeta.tex:701:\section{The general case $k \ge 2$}\label{sec:k-general}
papers/latex/oq1-cubical-zeta.tex:706:\begin{theorem}[Contractibility, general $k$]\label{thm:contract-general}
papers/latex/oq1-cubical-zeta.tex:712:The argument of \Cref{thm:contract-k1} parametrises over $k$ as
papers/latex/oq1-cubical-zeta.tex:721:    depends only on $\Pzeta$ being a proposition (\Cref{lem:pzeta-bisim})
papers/latex/oq1-cubical-zeta.tex:722:    and on the unit-interval equivalence (\Cref{thm:unit-interval}),
papers/latex/oq1-cubical-zeta.tex:729:\begin{lemma}[Analytic input for index $k$]\label{lem:analytic-k}
papers/latex/oq1-cubical-zeta.tex:735:\begin{remark}[Status of \Cref{lem:analytic-k} in the formal development]
papers/latex/oq1-cubical-zeta.tex:736:For $k = 1$, \Cref{lem:analytic-k} reduces to Mathlib's
papers/latex/oq1-cubical-zeta.tex:738:(\Cref{sec:lean}). For $k = 2, 3$, Mathlib's
papers/latex/oq1-cubical-zeta.tex:751:\subsection{Worked example: $k = 2$}\label{sec:worked-k2}
papers/latex/oq1-cubical-zeta.tex:767:\begin{lemma}[$k = 2$ centre]\label{lem:k2-centre}
papers/latex/oq1-cubical-zeta.tex:783:\begin{remark}[$k = 2$ uniqueness]\label{rem:k2-uniq}
papers/latex/oq1-cubical-zeta.tex:793:The Haskell prototype of \Cref{sec:haskell} verifies, for $k = 1, \ldots, 6$,
papers/latex/oq1-cubical-zeta.tex:796:$N$ and $M$ are taken large enough (see \Cref{tab:numerics}). This is
papers/latex/oq1-cubical-zeta.tex:818:\label{tab:numerics}
papers/latex/oq1-cubical-zeta.tex:822:\section{The Cubical Agda implementation}\label{sec:agda}
papers/latex/oq1-cubical-zeta.tex:907:\begin{proposition}[Computable values]\label{prop:agda-vals}
papers/latex/oq1-cubical-zeta.tex:970:(\Cref{thm:three-pres}). It is the largest of the three (about 600
papers/latex/oq1-cubical-zeta.tex:984:\section{The Lean shadow}\label{sec:lean}
papers/latex/oq1-cubical-zeta.tex:989:\Cref{thm:contract-k1}. We emphasise that Lean cannot natively
papers/latex/oq1-cubical-zeta.tex:1040:This Lean shadow corresponds to \Cref{thm:contract-k1}'s ``uniqueness''
papers/latex/oq1-cubical-zeta.tex:1049:\section{The Haskell port}\label{sec:haskell}\label{sec:haskell-props}
papers/latex/oq1-cubical-zeta.tex:1061:\quad \text{up to the tail-bound error of \Cref{tab:numerics}.}
papers/latex/oq1-cubical-zeta.tex:1076:    The \texttt{Properties.hs} thresholds (\Cref{sec:haskell-props})
papers/latex/oq1-cubical-zeta.tex:1091:    values of \Cref{tab:numerics} and runs the property and proof
papers/latex/oq1-cubical-zeta.tex:1099:\section{Discussion}\label{sec:discussion}
papers/latex/oq1-cubical-zeta.tex:1105:of \Cref{sec:agda} is closed once
papers/latex/oq1-cubical-zeta.tex:1114:The carry case of \Cref{def:bisim} is then a derived lemma: if
papers/latex/oq1-cubical-zeta.tex:1131:    (\Cref{lem:pzeta-bisim})\,x.
papers/latex/oq1-cubical-zeta.tex:1137:of \Cref{thm:contract-k1}: a pair $(\mathsf{centre}, \mathsf{unique})$
papers/latex/oq1-cubical-zeta.tex:1154:\subsection{Comparison with related work}\label{sec:comparison}
papers/latex/oq1-cubical-zeta.tex:1159:\cite{mortbergvezzosi2019} provides the technical framework for our
papers/latex/oq1-cubical-zeta.tex:1165:\cite{itp2025containers} formalises the bisimilarity = path equality
papers/latex/oq1-cubical-zeta.tex:1170:\cite{itp2025containers}'s framework.
papers/latex/oq1-cubical-zeta.tex:1173:\cite{booij2020} is the canonical reference for the Cauchy real type
papers/latex/oq1-cubical-zeta.tex:1179:\cite{boundaryFilling2024} provides automated boundary filling for
papers/latex/oq1-cubical-zeta.tex:1182:\cite{boundaryFilling2024} would simplify several of our manual proof
papers/latex/oq1-cubical-zeta.tex:1186:\cite{mathlibZeta} provides the analytic input $\zeta(2k) = q_k
papers/latex/oq1-cubical-zeta.tex:1192:The Volume~III prototype \cite{vol3OQ1} verified the rational
papers/latex/oq1-cubical-zeta.tex:1203:Booij--Mörtberg as part of Volume~II's Part~II \cite{vol2partII}; the
papers/latex/oq1-cubical-zeta.tex:1212:\cite{agdacubicalstyle} requires: (i) each definition has a
papers/latex/oq1-cubical-zeta.tex:1225:    \Cref{sec:k-general} closes only when the analytic input
papers/latex/oq1-cubical-zeta.tex:1238:    \cite{apery1979irrationalite}); the constructive Bernoulli
papers/latex/oq1-cubical-zeta.tex:1244:    \eqref{eq:bernRec}, which is primitive recursive. An alternative
papers/latex/oq1-cubical-zeta.tex:1263:The Lean shadow (\Cref{sec:lean}) is fully formal and serves as an
papers/latex/oq1-cubical-zeta.tex:1264:analytic cross-check. The Haskell port (\Cref{sec:haskell})
papers/latex/oq1-cubical-zeta.tex:1270:\section{Conclusion}\label{sec:conclusion}
papers/latex/oq1-cubical-zeta.tex:1280:(\textbf{B1}--\textbf{B4} of \Cref{sec:agda}) marking the precise
papers/latex/oq1-cubical-zeta.tex:1317:\begin{thebibliography}{99}
papers/latex/oq1-cubical-zeta.tex:1393:\end{thebibliography}
papers/latex/oq5-langlands-topos.tex:1:\documentclass[12pt]{article}
papers/latex/oq5-langlands-topos.tex:4:\usepackage{amsmath, amssymb, amsthm}
papers/latex/oq5-langlands-topos.tex:5:\usepackage{mathtools}
papers/latex/oq5-langlands-topos.tex:8:\usepackage{tikz-cd}
papers/latex/oq5-langlands-topos.tex:9:\usepackage{tikz}
papers/latex/oq5-langlands-topos.tex:12:\usepackage{hyperref}
papers/latex/oq5-langlands-topos.tex:13:\usepackage{cleveref}
papers/latex/oq5-langlands-topos.tex:16:\usepackage{graphicx}
papers/latex/oq5-langlands-topos.tex:19:\usepackage[margin=1in]{geometry}
papers/latex/oq5-langlands-topos.tex:22:\usepackage{everypage}
papers/latex/oq5-langlands-topos.tex:23:\usepackage{xcolor}
papers/latex/oq5-langlands-topos.tex:112:We revisit the central topos-theoretic question of the HoTT-RH programme, raised as Open Question 5 of Volume III: in which elementary $(\infty,1)$-topos do automorphic representations of $\GL(n, \AA_\Q)$ live natively? Volume III sketched the candidate $\Topos_{\mathrm{cond}}$, the $(\infty,1)$-topos of light condensed anima of Clausen and Scholze, and asserted its elementarity by appeal to the Grothendieck-implies-elementary slogan. The slogan is essentially correct: by Lurie HTT and Shulman's theorem on strict univalent universes (arXiv:1904.07004), $\Topos_{\mathrm{cond}}$ admits a sequence of internal univalent universes $\Type^\kappa$ classifying $\kappa$-small fibrations for every regular cardinal $\kappa$ above an inaccessible threshold. This is enough to verify Rasekh's elementarity axioms (E1)--(E5) (arXiv:1805.03805) at each fixed universe level. Our principal positive result is therefore: \emph{$\Topos_{\mathrm{cond}}$ is an elementary $(\infty,1)$-topos in the universe-stratified Rasekh sense} (\Cref{thm:cond-elementary-stratified}).
papers/latex/oq5-langlands-topos.tex:114:Volume III's actual gap is more subtle and concerns the choice of $\kappa$. The natural automorphic-representation objects $\GL(n, \AA_\Q)$, $\AA_\Q$, and the smooth-representation categories sit at different cardinal levels of the universe stratification, and Volume III did not determine which $\kappa$ contains them all simultaneously. We make this gap explicit (\Cref{prop:adelic-cardinal-bound}, \Cref{rem:cardinal-stratification-gap}) and identify a precise \emph{universe-coherence question} (UCQ) which, if answered positively, would let one work in a single fixed $\kappa$. We do not answer UCQ in this paper; resolving it is the principal Volume V deliverable.
papers/latex/oq5-langlands-topos.tex:116:We then study a cohesive supplementary structure on $\Topos_{\mathrm{cond}}$ obtained by adjoining a shape modality $\Pi_{\mathrm{disc}}$ classifying the discrete cohesive component. This is \emph{not} a localisation that collapses $\Topos_{\mathrm{cond}}$ to its discrete part---the shape modality factors through a comodality whose flat-sharp adjoint pair preserves the analytic content, in the spirit of Schreiber-Shulman cohesive HoTT (arXiv:1310.7930, MSCS 2018). We give a HoTT-internal definition of $\GL(n, \AA_\Q)$-automorphic representations inside the modal subtype $\flat\,\Topos_{\mathrm{cond}}$ (\Cref{def:automorphic-internal}); show that the local liquid/solid obstruction of Volume III generalises strictly (\Cref{thm:obstruction-generalises}); and prove the framework composes with the directed-univalence machinery of OQ3 in the standard way (\Cref{thm:oq3-composition}).
papers/latex/oq5-langlands-topos.tex:125:\section{Introduction}\label{sec:intro}
papers/latex/oq5-langlands-topos.tex:129:Volume III of the HoTT-Riemann Hypothesis programme \cite{HoTTRHVolIII} formulated six open questions toward a HoTT-native proof of the Riemann Hypothesis. OQ5 asks: \emph{which elementary $(\infty,1)$-topos in the sense of Rasekh \cite{Rasekh2018} most naturally hosts automorphic representations of $\GL(n, \AA_\Q)$?} Volume III's answer was a candidate, $\Topos_{\mathrm{cond}} := \LCond_{(\infty,1)}$, the $(\infty,1)$-topos of light condensed anima of Clausen and Scholze \cite{ClausenScholze2023,ClausenScholzeAnalyticStacks2024}. The Volume III paper labelled this candidate's elementarity \textbf{[Provable]} and gave a one-line proof: every Grothendieck $(\infty,1)$-topos is elementary by Lurie HTT plus Volume II Part IV.
papers/latex/oq5-langlands-topos.tex:131:That one-line proof is, on more careful examination, essentially correct. By Shulman's theorem \cite{Shulman2019} (``All $(\infty,1)$-toposes have strict univalent universes''), every Grothendieck $(\infty,1)$-topos admits, for every Grothendieck universe level $\kappa$ above an inaccessible threshold, an internal $\kappa$-univalent universe object $\Type^\kappa$ classifying $\kappa$-small fibrations, satisfying univalence in the sense that its identity types compute equivalences. This is enough to verify Rasekh's axioms (E1)--(E5) at each fixed universe level $\kappa$. We make this verification explicit in \Cref{sec:cond-axiom-audit}. In particular, $\Topos_{\mathrm{cond}}$ is an elementary $(\infty,1)$-topos in the standard, universe-stratified Rasekh sense.
papers/latex/oq5-langlands-topos.tex:133:Volume III's claim was not wrong. What Volume III did not address---and what we sharpen here---is the question of \emph{which} cardinal $\kappa$ houses the natural objects of analytic Langlands ($\AA_\Q$, $\GL(n, \AA_\Q)$, the categories of smooth and automorphic representations) so that one can work in a single fixed universe level. We call this the \emph{universe-coherence question} (UCQ). We do not answer UCQ in this paper; we make it precise (\Cref{def:UCQ}) and show that Volume V will need to address it before HoTT-internalisation of analytic Langlands can be carried out at a single universe level.
papers/latex/oq5-langlands-topos.tex:137:\paragraph{Positive direction: stratified elementarity (\Cref{thm:cond-elementary-stratified}, \textbf{[Provable]}).}
papers/latex/oq5-langlands-topos.tex:138:\emph{$\Topos_{\mathrm{cond}}$ is an elementary $(\infty,1)$-topos in the universe-stratified Rasekh sense.} For each Grothendieck universe level $\kappa$ above an inaccessible threshold, axioms (E1)--(E5) hold relative to $\kappa$, with $\Type^\kappa$ classifying $\kappa$-small fibrations. This is essentially Shulman's theorem applied to the Grothendieck topos $\LCond_{(\infty,1)}$, with the elementarity dictionary of Rasekh--Shulman \cite{Rasekh2021,Shulman2019}.
papers/latex/oq5-langlands-topos.tex:140:\paragraph{Negative direction: the universe-coherence gap (\Cref{prop:adelic-cardinal-bound}, \textbf{[Conjectural]}).}
papers/latex/oq5-langlands-topos.tex:143:\paragraph{Cohesive supplement (\Cref{sec:cohesive-candidate}, \textbf{[Provable]}).}
papers/latex/oq5-langlands-topos.tex:144:\emph{Adjoining a shape modality $\Pi_{\mathrm{disc}}$ to $\Topos_{\mathrm{cond}}$ in the Schreiber-Shulman style does not collapse the analytic content.} Following the cohesive HoTT framework of \cite{Shulman2018,Schreiber2013}, the shape modality $\Pi_{\mathrm{disc}}$ is left adjoint to a flat modality $\flat$, which is in turn left adjoint to a sharp modality $\sharp$. The flat-sharp pair preserves the topology of $\AA_\Q$ encoded as a condensed structure: $\flat\,\AA_\Q \simeq \AA_\Q$ as condensed sets, since the flat modality acts as the constant-sheaf functor on already-discrete structures and as the identity on cohesive (locally constant) structures. Smooth representations live in $\flat\,\Topos_{\mathrm{cond}}$, the modal subtype.
papers/latex/oq5-langlands-topos.tex:146:\paragraph{Composition with OQ3 (\Cref{thm:oq3-composition}, \textbf{[Provable]}).}
papers/latex/oq5-langlands-topos.tex:147:\emph{The cohesive structure on $\Topos_{\mathrm{cond}}$ admits the simplicial type theory (STT) directed interval and so composes with directed univalence in the sense of Gratzer--Weinberger--Buchholtz} \cite{GWB2024,GWB2025Yoneda}. The shape modality commutes with the directed-interval-tensoring of STT.
papers/latex/oq5-langlands-topos.tex:149:\paragraph{Generalisation of the Volume III obstruction (\Cref{thm:obstruction-generalises}, \textbf{[Provable]}).}
papers/latex/oq5-langlands-topos.tex:154:Per the Volume IV deliverable matrix, OQ5 asks for one of three outcomes: (a) $\mathcal{E}_{\mathrm{cond}}$ IS an elementary $(\infty,1)$-topos in the Rasekh sense, with proof and HoTT-internal automorphic representation definition; (b) $\mathcal{E}_{\mathrm{cond}}$ IS NOT, with counter-construction and an alternative; (c) partial result punted to Volume V. The honest verdict of this paper is \emph{(c) partial result with clear path to Volume V}: positive direction (a) holds in the universe-stratified reading, and we give the HoTT-internal automorphic-representation definition (\Cref{def:automorphic-internal}); but the universe-coherence question UCQ, which is the actual obstacle to a single-universe internalisation, is open and is the principal Volume V deliverable.
papers/latex/oq5-langlands-topos.tex:162:Following the Volume III convention \cite{HoTTRHVolIII}, every result is labelled:
papers/latex/oq5-langlands-topos.tex:172:\Cref{sec:framework} sets the framework: HoTT, Rasekh elementarity (E1)--(E5), the universe-stratified reading, the Volume III input. \Cref{sec:cond-axiom-audit} performs the Rasekh-axiom-by-Rasekh-axiom audit of $\Topos_{\mathrm{cond}}$ (positive direction). \Cref{sec:UCQ} introduces the universe-coherence question UCQ and discusses the cardinal-stratification gap. \Cref{sec:cohesive-candidate} adjoins a cohesive structure to $\Topos_{\mathrm{cond}}$ via the shape-flat-sharp modality triple. \Cref{sec:automorphic-internal} gives the HoTT-internal definition of $\GL(n, \AA_\Q)$-automorphic representations inside $\flat\,\Topos_{\mathrm{cond}}$. \Cref{sec:obstruction-generalises} proves the local liquid/solid obstruction generalises. \Cref{sec:oq3-composition} composes with OQ3 directed univalence. \Cref{sec:results} stratifies the main theorems. \Cref{sec:lean} describes the Lean formalisation. \Cref{sec:haskell} describes the Haskell artifacts. \Cref{sec:not-prove} states what is not proved. \Cref{sec:discussion,sec:conclusion} discuss and conclude.
papers/latex/oq5-langlands-topos.tex:174:\section{Mathematical Framework}\label{sec:framework}
papers/latex/oq5-langlands-topos.tex:178:We work in homotopy type theory (HoTT) as in \cite{HoTTBook}, with univalent universes $\Type_0 : \Type_1 : \cdots$, identity types, $\Sigma$- and $\Pi$-types, higher inductive types, and the univalence axiom. Cubical Agda \cite{Vezzosi2019} provides an executable model. The Shulman correspondence \cite{Shulman2019} states that every Grothendieck $(\infty,1)$-topos (in the sense of Lurie \cite{Lurie2009}) admits, for every regular cardinal $\kappa$ above the inaccessibility threshold determined by the topos's site, a strictly univalent internal universe object $\Type^\kappa$, and is therefore a model of HoTT (with universe stratification matching $\kappa$).
papers/latex/oq5-langlands-topos.tex:184:Rasekh \cite{Rasekh2018,Rasekh2021} axiomatises elementary $(\infty,1)$-toposes as follows. Fix a regular cardinal $\kappa$ above the inaccessibility threshold of the relevant site. An $(\infty,1)$-category $\Topos$ is an \emph{elementary $(\infty,1)$-topos at level $\kappa$} if:
papers/latex/oq5-langlands-topos.tex:190:\item[(E4) Natural numbers object:] there is an NNO $N \in \Topos$ in the sense of Lawvere; cf.\ Volume II Part IV \cite{HoTTFoundsVolII}.
papers/latex/oq5-langlands-topos.tex:196:\begin{remark}\label{rem:universe-of-all-objects}
papers/latex/oq5-langlands-topos.tex:202:Volume III \cite{HoTTRHVolIIIOQ5} constructs:
papers/latex/oq5-langlands-topos.tex:216:Recall \cite{ClausenScholzeAnalyticStacks2024}: a \emph{light profinite set} is the inverse limit of a countable cofiltered diagram of finite sets; equivalently, a totally disconnected, second-countable, compact Hausdorff space. We write $\Lprof$ for the (essentially small) category of light profinite sets, equipped with the standard topology generated by finite jointly surjective families of morphisms. A \emph{light condensed anima} is a sheaf $X : \Lprof^{\mathrm{op}} \to \Anima$ valued in the $\infty$-category $\Anima$ of anima ($\infty$-groupoids). We write $\Topos_{\mathrm{cond}} := \LCond_{(\infty,1)}$ for the resulting Grothendieck $(\infty,1)$-topos.
papers/latex/oq5-langlands-topos.tex:224:Scholze's recent ``Geometry and Higher Category Theory (Gestalten)'' notes \cite{Scholze2026Gestalten} construct an $(\infty,1)$-category of \emph{Gestalten} sitting between analytic stacks and bare $(\infty,1)$-toposes. This provides additional structure (analytic-stack-flavoured) on top of the bare $\Topos_{\mathrm{cond}}$. We do not use the Gestalten language in our axiom audit but reference it in \Cref{sec:discussion} for context.
papers/latex/oq5-langlands-topos.tex:226:\section{Rasekh-Axiom Audit of $\Topos_{\mathrm{cond}}$ (Positive Direction)}\label{sec:cond-axiom-audit}
papers/latex/oq5-langlands-topos.tex:228:We audit each Rasekh axiom (E1)--(E5) against $\Topos_{\mathrm{cond}}$ at a fixed universe level $\kappa$. The audit is essentially routine, gathering known results from \cite{Lurie2009,Shulman2019,Rasekh2018,Rasekh2021}. The conclusion is that $\Topos_{\mathrm{cond}}$ is universe-stratified-Rasekh elementary.
papers/latex/oq5-langlands-topos.tex:232:\begin{proposition}[\textbf{[Provable]}]\label{prop:E1-cond}
papers/latex/oq5-langlands-topos.tex:242:\begin{proposition}[\textbf{[Provable]}]\label{prop:E2-cond}
papers/latex/oq5-langlands-topos.tex:252:\begin{proposition}[\textbf{[Provable]}]\label{prop:E3-cond}
papers/latex/oq5-langlands-topos.tex:262:\begin{proposition}[\textbf{[Provable, modulo Volume II Part IV]}]\label{prop:E4-cond}
papers/latex/oq5-langlands-topos.tex:267:Volume II Part IV \cite{HoTTFoundsVolII} (NNO contractibility theorem) shows that every elementary $(\infty,1)$-topos has an NNO. Independently, the constant-sheaf functor $\Anima \to \Topos_{\mathrm{cond}}$ is left adjoint to global sections; the image of $\N \in \Anima$ is the desired NNO. Concretely, $N(S) = \mathrm{Map}_{\mathrm{cont}}(S, \N) = \{$locally constant maps $S \to \N\}$.
papers/latex/oq5-langlands-topos.tex:272:\begin{proposition}[\textbf{[Provable]}, Shulman \cite{Shulman2019}]\label{prop:E5-cond-shulman}
papers/latex/oq5-langlands-topos.tex:282:\begin{theorem}[\textbf{[Provable]}, main positive result]\label{thm:cond-elementary-stratified}
papers/latex/oq5-langlands-topos.tex:287:Combine \Cref{prop:E1-cond,prop:E2-cond,prop:E3-cond,prop:E4-cond,prop:E5-cond-shulman}. Axioms (E1)--(E4) are universe-independent. Axiom (E5) holds at every $\kappa \ge \aleph_1$ by Shulman.
papers/latex/oq5-langlands-topos.tex:292:Volume III's claim ``$\Topos_{\mathrm{cond}}$ is elementary'' is correct in the universe-stratified reading. The Volume III paper did not say universe-stratified explicitly, leaving an interpretive gap that this Volume IV paper closes. Our \Cref{thm:cond-elementary-stratified} is the precise statement Volume III intended.
papers/latex/oq5-langlands-topos.tex:294:\section{The Universe-Coherence Question (UCQ)}\label{sec:UCQ}
papers/latex/oq5-langlands-topos.tex:296:\Cref{thm:cond-elementary-stratified} establishes elementarity at every fixed $\kappa$. Doing analytic Langlands inside HoTT, however, requires a single $\kappa$ housing all the natural objects simultaneously. We make this precise.
papers/latex/oq5-langlands-topos.tex:302:\begin{lemma}[\textbf{[Provable]}]\label{lem:adelic-cardinal}
papers/latex/oq5-langlands-topos.tex:310:\begin{lemma}[\textbf{[Conjectural]}]\label{prop:adelic-cardinal-bound}
papers/latex/oq5-langlands-topos.tex:318:\begin{definition}[Universe-Coherence Question (UCQ)]\label{def:UCQ}
papers/latex/oq5-langlands-topos.tex:329:\begin{remark}\label{rem:cardinal-stratification-gap}
papers/latex/oq5-langlands-topos.tex:330:By \Cref{lem:adelic-cardinal}, $\AA_\Q$ and $\GL(n, \AA_\Q)$ are $\aleph_1$-small. By \Cref{prop:adelic-cardinal-bound}, the smooth and automorphic representation categories require $\aleph_\omega$ (conjecturally tight). The map $L$ targets $\mathrm{Hol}(\C, \C)$, which involves the cohesive structure of $\C$ and is $\aleph_1$-small. So the universe of all five objects together is at level $\aleph_\omega$, which is large enough to be inaccessible in many contexts. UCQ at $\aleph_\omega$ asks whether $\Type^{\aleph_\omega}$ contains all of them as elements; this is a non-trivial closure-under-cardinal-bounded-colimits property.
papers/latex/oq5-langlands-topos.tex:333:\begin{remark}\label{rem:UCQ-status}
papers/latex/oq5-langlands-topos.tex:334:UCQ is, to our knowledge, not addressed in the literature on condensed mathematics. Clausen and Scholze \cite{ClausenScholze2019,ClausenScholzeAnalyticStacks2024} work in a fixed Grothendieck universe sufficient for their analytic-stack constructions, without tracking cardinal stratification within HoTT. Rasekh and Zhu \cite{RasekhZhu2026} analyse the points and limit structure of $\Topos_{\mathrm{cond}}$ at the level of fractured structures, again without addressing universe stratification. Resolving UCQ at $\aleph_\omega$ is the principal Volume V deliverable.
papers/latex/oq5-langlands-topos.tex:339:If UCQ holds at $\kappa$, then HoTT-internal definitions of all five objects in \Cref{def:UCQ} can be carried out at the single universe level $\kappa$, and one can write $\Pi$- and $\Sigma$-types over them in the standard way. If UCQ fails at every $\kappa$ below some inaccessibility threshold, then HoTT-internal definitions must be stratified across multiple universes, with explicit lifts and projections handling the cardinal jumps. The latter is workable but conceptually unsatisfying; the former is the desired situation.
papers/latex/oq5-langlands-topos.tex:341:\section{Cohesive Supplementary Structure}\label{sec:cohesive-candidate}
papers/latex/oq5-langlands-topos.tex:343:We now describe additional structure on $\Topos_{\mathrm{cond}}$ obtained by adjoining a cohesive modality triple in the Schreiber-Shulman style. This is \emph{not} a localisation but a modal supplementation: we add a triple of adjoint modalities (shape $\Pi_{\mathrm{disc}}$, flat $\flat$, sharp $\sharp$) on top of $\Topos_{\mathrm{cond}}$, in the spirit of cohesive HoTT \cite{Shulman2018,Schreiber2013}.
papers/latex/oq5-langlands-topos.tex:345:The role of this section in the paper is two-fold: (i) provide the modal-categorical infrastructure needed for the OQ3-composition theorem (\Cref{thm:oq3-composition}); (ii) provide a natural ambient setting for the HoTT-internal automorphic-representation definition of \Cref{sec:automorphic-internal}, in which the smoothness condition factors naturally through the flat modality.
papers/latex/oq5-langlands-topos.tex:349:\begin{definition}\label{def:cohesive-triple}
papers/latex/oq5-langlands-topos.tex:362:\begin{proposition}[\textbf{[Provable]}, cohesive structure on $\Topos_{\mathrm{cond}}$]\label{prop:cond-cohesive}
papers/latex/oq5-langlands-topos.tex:373:The cohesive structure on the topos of condensed sets is folklore (going back to Shulman's expository writings on cohesive HoTT \cite{Shulman2018}). Concretely:
papers/latex/oq5-langlands-topos.tex:377:\item The codiscrete functor $\mathrm{codisc}$ is right adjoint to global sections; its description on profinite sets follows from the Yoneda-type computation in \cite{ClausenScholze2019}.
papers/latex/oq5-langlands-topos.tex:384:\begin{proposition}[\textbf{[Provable]}, no collapse]\label{prop:no-collapse}
papers/latex/oq5-langlands-topos.tex:394:\begin{remark}\label{rem:why-cohesion-helpful}
papers/latex/oq5-langlands-topos.tex:398:\section{HoTT-Internal Automorphic Representations}\label{sec:automorphic-internal}
papers/latex/oq5-langlands-topos.tex:400:We now use the cohesive structure of \Cref{sec:cohesive-candidate} to give a HoTT-internal definition of $\GL(n, \AA_\Q)$-automorphic representations. Throughout this section we work inside the internal language of $\Topos_{\mathrm{cond}}$ at universe level $\kappa$, conditional on UCQ at $\kappa$.
papers/latex/oq5-langlands-topos.tex:404:\begin{definition}\label{def:gln-adele-cohesive}
papers/latex/oq5-langlands-topos.tex:412:\begin{definition}[Smooth representation, internal]\label{def:smooth-internal}
papers/latex/oq5-langlands-topos.tex:421:\begin{definition}[Automorphic representation, internal]\label{def:automorphic-internal}
papers/latex/oq5-langlands-topos.tex:425:\begin{theorem}[\textbf{[Conditional]}, on UCQ]\label{thm:auto-internal-makes-sense}
papers/latex/oq5-langlands-topos.tex:426:Conditional on UCQ at $\kappa = \aleph_\omega$, \Cref{def:smooth-internal,def:automorphic-internal} are well-formed types in HoTT internal to $\Topos_{\mathrm{cond}}$ at universe level $\kappa$, with truth value computed pointwise on light profinite sets via the cohesive presentation.
papers/latex/oq5-langlands-topos.tex:430:Each clause of \Cref{def:smooth-internal} is a typing judgement in HoTT: continuous group action is a $\Sigma$-type over the internal hom $\GL \times V \to V$; the smoothness condition is a $\Pi$-type quantifying over points $v : * \to V$ of a propositionally truncated existence statement involving a $\flat$-modal subgroup.
papers/latex/oq5-langlands-topos.tex:432:Conditional on UCQ at $\kappa = \aleph_\omega$, the universe $\Type^\kappa$ contains all five objects of \Cref{def:UCQ} simultaneously, so $\Pi$- and $\Sigma$-types over $\Type^\kappa$ are well-formed including the smoothness $\Pi$-type. The cuspidality condition adds a further $\Pi$-type over the type of parabolic subgroups (which is itself $\kappa$-small by the standard counting).
papers/latex/oq5-langlands-topos.tex:437:\begin{theorem}[\textbf{[Conjectural]}, classical comparison]\label{thm:auto-internal-comparison}
papers/latex/oq5-langlands-topos.tex:438:Conditional on UCQ at $\aleph_\omega$, there is a natural transformation from the global-section functor $\Gamma : \Topos_{\mathrm{cond}} \to \Anima$ applied to the type of automorphic representations of \Cref{def:automorphic-internal}, to the classical anima of automorphic representations of $\GL(n, \AA_\Q)$ in the Bernstein-Zelevinsky sense \cite{BernsteinZelevinsky1976}. This natural transformation is conjecturally an equivalence.
papers/latex/oq5-langlands-topos.tex:445:\section{Generalisation of the Liquid/Solid Obstruction}\label{sec:obstruction-generalises}
papers/latex/oq5-langlands-topos.tex:455:\begin{theorem}[\textbf{[Provable]}, obstruction generalises]\label{thm:obstruction-generalises}
papers/latex/oq5-langlands-topos.tex:465:\begin{corollary}\label{cor:obstruction-coh}
papers/latex/oq5-langlands-topos.tex:466:In particular, the cohesive supplement of \Cref{sec:cohesive-candidate} does not eliminate the liquid/solid obstruction.
papers/latex/oq5-langlands-topos.tex:476:\item It \emph{does} prevent direct HoTT proofs of duality theorems (Poitou-Tate, etc.) used externally in classical Langlands. These would need to be re-proved internally to $\Topos_{\mathrm{cond}}$, or a monoidal HoTT extension would need to be developed (cf.\ \cite{Riehl2025}).
papers/latex/oq5-langlands-topos.tex:479:\section{Composition with OQ3 (Directed Univalence)}\label{sec:oq3-composition}
papers/latex/oq5-langlands-topos.tex:481:OQ3 of the Volume III roadmap concerns directed univalence for non-discrete (Segal) types. The Volume III paper \cite{HoTTRHVolIIIOQ4} formulated the question and proved it for finite Segal types. Our task here is to verify that the cohesive structure of \Cref{sec:cohesive-candidate} is compatible with the directed-univalence machinery---so that the two Volume IV results, OQ3 and OQ5, compose.
papers/latex/oq5-langlands-topos.tex:485:Riehl-Shulman simplicial type theory (STT) \cite{RiehlShulman2017} extends HoTT with a directed interval $\mathbf{2}$ and tope-extension types. The theory works in any $(\infty,1)$-topos with a chosen interval object; in particular, in any locally cartesian closed $(\infty,1)$-category with a designated $\mathbf{2}$.
papers/latex/oq5-langlands-topos.tex:487:\begin{definition}\label{def:directed-interval-coh}
papers/latex/oq5-langlands-topos.tex:491:\begin{theorem}[\textbf{[Provable]}, OQ3-compatibility]\label{thm:oq3-composition}
papers/latex/oq5-langlands-topos.tex:492:$\Topos_{\mathrm{cond}}$ admits the structure of an STT model: there exists a chosen directed interval $\mathbf{2}_{\mathrm{cond}}$ together with tope-classifiers and extension-type formers compatible with the cohesive modality structure of \Cref{prop:cond-cohesive}. Consequently, the directed-univalence machinery of \cite{GWB2024,GWB2025Yoneda} extends to $\Topos_{\mathrm{cond}}$ in the same way it extends to any cohesive $(\infty,1)$-topos: the shape modality $\Pi_{\mathrm{disc}}$ commutes with the directed-interval-tensoring $(-) \otimes \mathbf{2}_{\mathrm{cond}}$ of STT.
papers/latex/oq5-langlands-topos.tex:496:The shape modality $\Pi_{\mathrm{disc}}$ is left adjoint, hence preserves all colimits and (being left exact for a cohesive structure) preserves finite limits including the directed-interval-tensoring $(-) \otimes \mathbf{2}_{\mathrm{cond}}$. The tope-classifier of STT is a particular $n$-truncated object classifier (\cite[\S 2]{RiehlShulman2017}); $\Topos_{\mathrm{cond}}$ has these by \Cref{prop:E3-cond}. The extension-type former is a particular dependent product over a tope; $\Topos_{\mathrm{cond}}$ has these by \Cref{prop:E2-cond}.
papers/latex/oq5-langlands-topos.tex:498:Consequently, all the constructions of \cite{GWB2024} (Hom-types, Segal predicate, Rezk predicate, the universal coCartesian fibration) are well-formed inside $\Topos_{\mathrm{cond}}$. The directed-univalence theorem $\mathrm{Hom}_{\Spc}(A, B) \simeq (A \to B)$ for discrete $A, B$ holds in $\Topos_{\mathrm{cond}}$ because the discrete sub-universe of $\Topos_{\mathrm{cond}}$ is $\Anima$. Whether it extends to non-discrete (Segal) types is the open OQ3 question, on which we make no claim here.
papers/latex/oq5-langlands-topos.tex:503:\begin{theorem}[\textbf{[Conditional]}, on OQ3 and UCQ]\label{thm:oq3-oq5-composition}
papers/latex/oq5-langlands-topos.tex:504:Suppose Volume IV's OQ3 worker establishes directed univalence for some class $\mathcal{C}$ of non-discrete Segal types in STT. Then the directed-univalence theorem extends to $\Topos_{\mathrm{cond}}$-internal Segal types in $\mathcal{C}$, provided UCQ holds at the universe level housing those Segal types. In particular, if $\mathcal{C}$ contains the type of automorphic representations (which by \Cref{thm:auto-internal-makes-sense} is at level $\aleph_\omega$), then the Langlands functoriality maps (which are directed) become first-class HoTT terms inside $\Topos_{\mathrm{cond}}$.
papers/latex/oq5-langlands-topos.tex:508:\Cref{thm:oq3-composition} establishes that $\Topos_{\mathrm{cond}}$ is an STT model. By the standard transfer theorem of STT \cite{RiehlShulman2017}, any directed-univalence statement provable in syntactic STT holds in any STT model. Restricting to the Segal types in $\mathcal{C}$, the Volume IV OQ3 result transfers. The HoTT-first-class-ness of Langlands functoriality follows from the type-theoretic nature of directed univalence.
papers/latex/oq5-langlands-topos.tex:511:\section{Summary of Main Results}\label{sec:results}
papers/latex/oq5-langlands-topos.tex:516:\item \textbf{[Provable]} \Cref{prop:E1-cond,prop:E2-cond,prop:E3-cond,prop:E4-cond}: $\Topos_{\mathrm{cond}}$ satisfies (E1)--(E4) of Rasekh.
papers/latex/oq5-langlands-topos.tex:517:\item \textbf{[Provable]} \Cref{prop:E5-cond-shulman}: $\Topos_{\mathrm{cond}}$ satisfies (E5) at every regular cardinal $\kappa \ge \aleph_1$ via Shulman.
papers/latex/oq5-langlands-topos.tex:518:\item \textbf{[Provable]}, main positive result: \Cref{thm:cond-elementary-stratified}: $\Topos_{\mathrm{cond}}$ is universe-stratified-elementary in the Rasekh sense.
papers/latex/oq5-langlands-topos.tex:519:\item \textbf{[Provable]} \Cref{lem:adelic-cardinal}: $\AA_\Q$ is $\aleph_1$-small.
papers/latex/oq5-langlands-topos.tex:520:\item \textbf{[Conjectural]} \Cref{prop:adelic-cardinal-bound}: $\Sm(\GL(n, \AA_\Q))$ requires $\aleph_\omega$, conjecturally tight.
papers/latex/oq5-langlands-topos.tex:521:\item Open: UCQ at $\aleph_\omega$ (\Cref{def:UCQ}, \Cref{rem:UCQ-status}).
papers/latex/oq5-langlands-topos.tex:522:\item \textbf{[Provable]} \Cref{prop:cond-cohesive}: $\Topos_{\mathrm{cond}}$ admits cohesive structure.
papers/latex/oq5-langlands-topos.tex:523:\item \textbf{[Provable]} \Cref{prop:no-collapse}: cohesive structure does not collapse analytic content.
papers/latex/oq5-langlands-topos.tex:524:\item \textbf{[Conditional]}, on UCQ: \Cref{thm:auto-internal-makes-sense}: HoTT-internal automorphic representations are well-formed.
papers/latex/oq5-langlands-topos.tex:525:\item \textbf{[Conjectural]} \Cref{thm:auto-internal-comparison}: classical-comparison conjecture.
papers/latex/oq5-langlands-topos.tex:526:\item \textbf{[Provable]} \Cref{thm:obstruction-generalises}: liquid/solid obstruction generalises to all monoidal $\infty$-localisations.
papers/latex/oq5-langlands-topos.tex:527:\item \textbf{[Provable]} \Cref{thm:oq3-composition}: $\Topos_{\mathrm{cond}}$ is an STT model.
papers/latex/oq5-langlands-topos.tex:528:\item \textbf{[Conditional]}, on OQ3 and UCQ: \Cref{thm:oq3-oq5-composition}: Volume IV OQ3 + OQ5 compose.
papers/latex/oq5-langlands-topos.tex:531:\section{Lean Formalisation}\label{sec:lean}
papers/latex/oq5-langlands-topos.tex:545:\section{Haskell Implementation}\label{sec:haskell}
papers/latex/oq5-langlands-topos.tex:557:The class-sum convention from Volume III is preserved: $T_p$ is the formal sum of $\GL_2(\Z/N)$-conjugates of $\mathrm{diag}(p, 1)$, lying in the centre of the group algebra $\C[\GL_2(\Z/N)]$, hence commuting with $T_q$ for any other unit $q$. This is a classical theorem of finite-group representation theory \cite{Serre1977}, not a deep $(\infty,1)$-topos fact, and we verify it numerically.
papers/latex/oq5-langlands-topos.tex:559:\section{What This Paper Does Not Prove}\label{sec:not-prove}
papers/latex/oq5-langlands-topos.tex:564:\item \textbf{We do not answer UCQ.} The universe-coherence question of \Cref{def:UCQ}, asking whether all natural analytic-Langlands objects fit at a single cardinal level $\kappa$, is the principal Volume V deliverable. Without UCQ, HoTT-internal definitions must be stratified across multiple universes.
papers/latex/oq5-langlands-topos.tex:566:\item \textbf{We do not give a complete cohesive HoTT theory for $\Topos_{\mathrm{cond}}$.} \Cref{prop:cond-cohesive} provides the modality triple; deeper consequences (e.g., differential cohomology) are out of scope.
papers/latex/oq5-langlands-topos.tex:570:\item \textbf{We do not eliminate the liquid/solid obstruction.} \Cref{thm:obstruction-generalises} confirms the obstruction generalises; it is not eliminated by the cohesive supplement.
papers/latex/oq5-langlands-topos.tex:572:\item \textbf{We do not prove the analytic Langlands correspondence.} The internal definition of automorphic representations (\Cref{def:automorphic-internal}) is well-formed conditional on UCQ; we do not establish the correspondence between internal and external automorphic representations beyond the natural transformation of \Cref{thm:auto-internal-comparison}.
papers/latex/oq5-langlands-topos.tex:576:\item \textbf{We do not prove the OQ3 directed-univalence result for non-discrete types.} \Cref{thm:oq3-oq5-composition} is conditional on a Volume IV OQ3 result that is currently in progress.
papers/latex/oq5-langlands-topos.tex:579:\section{Discussion}\label{sec:discussion}
papers/latex/oq5-langlands-topos.tex:587:The Volume IV contribution is to make UCQ precise. UCQ is a topos-theoretic question about cardinal stratification of natural automorphic-representation objects in $\Topos_{\mathrm{cond}}$. It is not, to our knowledge, in the literature: Clausen-Scholze \cite{ClausenScholze2019,ClausenScholzeAnalyticStacks2024} work in a fixed Grothendieck universe sufficient for analytic stacks but do not track cardinal levels within the topos's internal language; Rasekh and Zhu \cite{RasekhZhu2026} work at the level of fractured structures.
papers/latex/oq5-langlands-topos.tex:589:Resolving UCQ at $\aleph_\omega$ would unconditionally establish the HoTT-internal automorphic-representation definition (\Cref{def:automorphic-internal}) and the OQ3 composition theorem (\Cref{thm:oq3-oq5-composition}).
papers/latex/oq5-langlands-topos.tex:593:Cohesion has been part of the synthetic-geometry conversation since Lawvere \cite{Lawvere2007}, taken up by Schreiber-Shulman \cite{Shulman2018,Schreiber2013}. Our use of cohesion here adds a modality triple to $\Topos_{\mathrm{cond}}$ without altering the elementarity status. The modality triple is needed for the OQ3-composition result and provides a natural setting for the smoothness condition in \Cref{def:smooth-internal}.
papers/latex/oq5-langlands-topos.tex:597:Scholze's recent ``Gestalten'' work \cite{Scholze2026Gestalten} sits in a related space: he proposes a category of Gestalten between analytic stacks and bare $(\infty,1)$-toposes. Whether Gestalten provides additional structure that could resolve UCQ is an interesting open question.
papers/latex/oq5-langlands-topos.tex:601:Loeffler and Stoll \cite{LoefflerStoll2025} have begun formalising $\zeta$ and $L$-functions in Lean/Mathlib. Their formalisation is classical (in ZFC-style Lean) and does not address topos-theoretic foundations. Our paper provides a HoTT-native counterpart: under UCQ, the Loeffler-Stoll \texttt{RiemannHypothesisStatement} is provable in $\Topos_{\mathrm{cond}}$-internal HoTT iff it is provable classically, by Volume III's foundational comparison theorem (OQ3 in the Volume III numbering). The lack of an internal solid/liquid axiom (\Cref{cor:obstruction-coh}) means classical proofs of $L$-function-positivity-type results cannot be lifted directly.
papers/latex/oq5-langlands-topos.tex:608:\item \textbf{Establish UCQ.} Determine the smallest cardinal $\kappa$ such that all five objects of \Cref{def:UCQ} are simultaneously $\kappa$-small in $\Topos_{\mathrm{cond}}$.
papers/latex/oq5-langlands-topos.tex:615:\section{Conclusion}\label{sec:conclusion}
papers/latex/oq5-langlands-topos.tex:617:We have given a Rasekh-axiom audit of the candidate $(\infty,1)$-topos $\Topos_{\mathrm{cond}}$ from Volume III. The verdict is positive in the universe-stratified Rasekh sense: $\Topos_{\mathrm{cond}}$ is an elementary $(\infty,1)$-topos at every regular cardinal $\kappa \ge \aleph_1$ (\Cref{thm:cond-elementary-stratified}), via Shulman's theorem on strict univalent universes \cite{Shulman2019} combined with the standard Lurie-HTT machinery.
papers/latex/oq5-langlands-topos.tex:621:We have provided the cohesive supplementary structure on $\Topos_{\mathrm{cond}}$ (\Cref{prop:cond-cohesive}), shown that it does not collapse the analytic content (\Cref{prop:no-collapse}), and used it to give a HoTT-internal definition of $\GL(n, \AA_\Q)$-automorphic representations (\Cref{def:automorphic-internal}). We have shown the local liquid/solid obstruction of Volume III generalises to all monoidal $\infty$-localisations (\Cref{thm:obstruction-generalises}), and that $\Topos_{\mathrm{cond}}$ composes with the directed-univalence machinery of OQ3 (\Cref{thm:oq3-composition}, \Cref{thm:oq3-oq5-composition}).
papers/latex/oq5-langlands-topos.tex:629:\section{Lean Formalisation Outline}\label{app:lean-outline}
papers/latex/oq5-langlands-topos.tex:639:\item \texttt{cond\_elementary\_stratified}: corresponding to \Cref{thm:cond-elementary-stratified}.
papers/latex/oq5-langlands-topos.tex:640:\item \texttt{obstruction\_generalises}: corresponding to \Cref{thm:obstruction-generalises}.
papers/latex/oq5-langlands-topos.tex:641:\item \texttt{oq3\_composition}: corresponding to \Cref{thm:oq3-composition}.
papers/latex/oq5-langlands-topos.tex:642:\item \texttt{ucq\_stmt}: corresponding to \Cref{def:UCQ}.
papers/latex/oq5-langlands-topos.tex:647:\section{Haskell Module Outline}\label{app:haskell-outline}
papers/latex/oq5-langlands-topos.tex:659:\begin{thebibliography}{99}
papers/latex/oq5-langlands-topos.tex:695:P.~Scholze. \emph{Geometry and Higher Category Theory (Gestalten).} Notes, MPIM Bonn, February 2026. \url{https://people.mpim-bonn.mpg.de/scholze/Gestalten.pdf}.
papers/latex/oq5-langlands-topos.tex:760:\end{thebibliography}
papers/latex/infra-cauchy-reals.tex:1:\documentclass[12pt]{article}
papers/latex/infra-cauchy-reals.tex:4:\usepackage{amsmath, amssymb, amsthm}
papers/latex/infra-cauchy-reals.tex:7:\usepackage{tikz-cd}
papers/latex/infra-cauchy-reals.tex:8:\usepackage{tikz}
papers/latex/infra-cauchy-reals.tex:11:\usepackage{hyperref}
papers/latex/infra-cauchy-reals.tex:12:\usepackage{cleveref}
papers/latex/infra-cauchy-reals.tex:15:\usepackage{graphicx}
papers/latex/infra-cauchy-reals.tex:18:\usepackage[margin=1in]{geometry}
papers/latex/infra-cauchy-reals.tex:23:\usepackage{everypage}
papers/latex/infra-cauchy-reals.tex:24:\usepackage{xcolor}
papers/latex/infra-cauchy-reals.tex:26:% --- Microtype for typography (helps overfull boxes) ---
papers/latex/infra-cauchy-reals.tex:27:\usepackage{microtype}
papers/latex/infra-cauchy-reals.tex:30:\usepackage{listings}
papers/latex/infra-cauchy-reals.tex:164:(\Cref{sec:gaps}).  The list is reconstructed from (a) Booij's
papers/latex/infra-cauchy-reals.tex:176:HoTT/UF, which we present in \Cref{sec:proofs}.  The other two
papers/latex/infra-cauchy-reals.tex:190:(\Cref{sec:upstream}): module layout, dependency declaration,
papers/latex/infra-cauchy-reals.tex:216:\Cref{sec:framework} gives the mathematical framework: the higher
papers/latex/infra-cauchy-reals.tex:219:property.  \Cref{sec:gaps} catalogues the nine
papers/latex/infra-cauchy-reals.tex:220:Booij--M\"ortberg gaps.  \Cref{sec:proofs} closes the seven
papers/latex/infra-cauchy-reals.tex:222:\Cref{sec:hard-gaps} treats the two harder gaps and isolates the
papers/latex/infra-cauchy-reals.tex:223:hypotheses under which they hold.  \Cref{sec:upstream} describes
papers/latex/infra-cauchy-reals.tex:224:the pull-request engineering.  \Cref{sec:downstream} explains how
papers/latex/infra-cauchy-reals.tex:226:\Cref{sec:formal-systems} summarises the accompanying Cubical
papers/latex/infra-cauchy-reals.tex:228:\Cref{sec:discussion,sec:conclusion} discuss limitations and
papers/latex/infra-cauchy-reals.tex:231:\section{Mathematical framework}\label{sec:framework}
papers/latex/infra-cauchy-reals.tex:242:\begin{definition}[The Cauchy-real HIIT]\label{def:rc-hiit}
papers/latex/infra-cauchy-reals.tex:308:incomplete (\textsc{Gap-1}--\textsc{Gap-3}, see \Cref{sec:gaps}).
papers/latex/infra-cauchy-reals.tex:318:\begin{lemma}\label{lem:rc-isset}
papers/latex/infra-cauchy-reals.tex:334:the prototype, \S\ref{sec:prototype}); this is \textsc{Gap-5}.
papers/latex/infra-cauchy-reals.tex:371:type itself.  This is what \Cref{def:rc-hiit} does: the
papers/latex/infra-cauchy-reals.tex:396:\begin{definition}[Cauchy completeness]\label{def:cauchy-complete}
papers/latex/infra-cauchy-reals.tex:404:\begin{theorem}[Universal property of $\Rc$]\label{thm:univ-prop}
papers/latex/infra-cauchy-reals.tex:410:\Cref{sec:hard-gaps} for the discussion of the precise hypothesis
papers/latex/infra-cauchy-reals.tex:414:\section{The nine gaps}\label{sec:gaps}
papers/latex/infra-cauchy-reals.tex:485:Statement.  \Cref{thm:univ-prop}.
papers/latex/infra-cauchy-reals.tex:506:\section{Closing the seven easy gaps}\label{sec:proofs}
papers/latex/infra-cauchy-reals.tex:510:\begin{proposition}\label{prop:gap1}
papers/latex/infra-cauchy-reals.tex:544:\begin{proposition}\label{prop:gap2}
papers/latex/infra-cauchy-reals.tex:586:The double induction in the proof of \Cref{prop:gap2} is
papers/latex/infra-cauchy-reals.tex:597:\begin{proposition}\label{prop:gap3a}
papers/latex/infra-cauchy-reals.tex:605:we apply \Cref{prop:gap2} (triangle) at $u, v, v$ with
papers/latex/infra-cauchy-reals.tex:611:\begin{proposition}[Round closeness]\label{prop:gap3b}
papers/latex/infra-cauchy-reals.tex:615:$(\Leftarrow)$ is \Cref{prop:gap3a}.
papers/latex/infra-cauchy-reals.tex:640:\begin{proposition}\label{prop:gap5}
papers/latex/infra-cauchy-reals.tex:647:budget-allocation scheme of \Cref{eq:bound-allocation} below.
papers/latex/infra-cauchy-reals.tex:658:\begin{equation}\label{eq:bound-allocation}
papers/latex/infra-cauchy-reals.tex:676:which by \eqref{eq:bound-allocation} is at most
papers/latex/infra-cauchy-reals.tex:683:\begin{proposition}[Recursion principle]\label{prop:gap6}
papers/latex/infra-cauchy-reals.tex:709:\begin{proposition}\label{prop:gap7}
papers/latex/infra-cauchy-reals.tex:735:\begin{proposition}\label{prop:gap9}
papers/latex/infra-cauchy-reals.tex:757:(\Cref{lem:rc-isset}).
papers/latex/infra-cauchy-reals.tex:760:\section{The two harder gaps}\label{sec:hard-gaps}
papers/latex/infra-cauchy-reals.tex:764:\begin{theorem}[Multiplicative inverse, conditional]\label{thm:gap4}
papers/latex/infra-cauchy-reals.tex:809:\begin{theorem}[Universal Cauchy completion, conditional]\label{thm:gap8}
papers/latex/infra-cauchy-reals.tex:811:(\Cref{def:cauchy-complete}).  Assume the closeness relation on
papers/latex/infra-cauchy-reals.tex:818:Define $\hat{\iota}$ by recursion on $\Rc$ (\Cref{prop:gap6}):
papers/latex/infra-cauchy-reals.tex:836:in \Cref{prop:gap6}: any other extension agrees with
papers/latex/infra-cauchy-reals.tex:847:discharges $f_{\eq}$).  We use \Cref{prop:gap2} (triangle) and
papers/latex/infra-cauchy-reals.tex:848:\Cref{prop:gap3a} (monotonicity) to close this in our submitted
papers/latex/infra-cauchy-reals.tex:852:\section[Worked example: sqrt(2) as an element of Rc]{Worked example: \texorpdfstring{$\sqrt{2}$ as an element of $\Rc$}{sqrt(2) as an element of Rc}}\label{sec:worked}
papers/latex/infra-cauchy-reals.tex:856:\Cref{sec:proofs} concrete, and to verify that the budget
papers/latex/infra-cauchy-reals.tex:869:\begin{example}\label{ex:sqrt2-newton}
papers/latex/infra-cauchy-reals.tex:897:\begin{lemma}\label{lem:newton-cauchy}
papers/latex/infra-cauchy-reals.tex:947:principle (\Cref{prop:gap6}), this reduces to showing that the
papers/latex/infra-cauchy-reals.tex:951:\begin{proposition}\label{prop:sqrt2-squared}
papers/latex/infra-cauchy-reals.tex:966:\Cref{sec:proofs}.  The same template applies, with different
papers/latex/infra-cauchy-reals.tex:971:\section{Upstreaming to agda/cubical}\label{sec:upstream}
papers/latex/infra-cauchy-reals.tex:1037:The Haskell prototype (\Cref{sec:formal-systems}) implements all
papers/latex/infra-cauchy-reals.tex:1041:\section{Downstream consumers}\label{sec:downstream}
papers/latex/infra-cauchy-reals.tex:1083:\section{Formal-system artefacts}\label{sec:formal-systems}
papers/latex/infra-cauchy-reals.tex:1100:references to \Cref{thm:gap4,thm:gap8} in this paper.
papers/latex/infra-cauchy-reals.tex:1102:\subsection{Lean shadow}\label{sec:lean-shadow}
papers/latex/infra-cauchy-reals.tex:1109:Lean analogue of \Cref{thm:gap8} by appeal to the universal
papers/latex/infra-cauchy-reals.tex:1115:\subsection{Haskell prototype}\label{sec:prototype}
papers/latex/infra-cauchy-reals.tex:1122:budget-allocation logic from \Cref{prop:gap5}.
papers/latex/infra-cauchy-reals.tex:1127:(\Cref{prop:gap1}--\Cref{prop:gap9}) re-presented as Haskell
papers/latex/infra-cauchy-reals.tex:1143:\section{Discussion}\label{sec:discussion}
papers/latex/infra-cauchy-reals.tex:1165:\Cref{sec:proofs}).  The Cubical Agda formalisation of these
papers/latex/infra-cauchy-reals.tex:1209:(\Cref{sec:lean-shadow}) imports
papers/latex/infra-cauchy-reals.tex:1211:analogue of \Cref{thm:gap8} by appeal to this classical
papers/latex/infra-cauchy-reals.tex:1227:(\Cref{thm:univ-prop}).  Our \texttt{Cubical.HITs.CauchyReals}
papers/latex/infra-cauchy-reals.tex:1255:\section{Conclusion}\label{sec:conclusion}
papers/latex/infra-cauchy-reals.tex:1261:direct constructive proofs (\Cref{sec:proofs}), gave precise
papers/latex/infra-cauchy-reals.tex:1263:(\Cref{sec:hard-gaps}), packaged the result as a Cubical Agda
papers/latex/infra-cauchy-reals.tex:1277:closeness algebra of \Cref{sec:proofs} as a template for the
papers/latex/infra-cauchy-reals.tex:1299:\Cref{sec:proofs} via \texttt{ComparisonLemmas.lean} from
papers/latex/infra-cauchy-reals.tex:1300:\texttt{infra-comparison-lemmas} (the sister Volume IV
papers/latex/infra-mathlib-cache.tex:1:\documentclass[12pt]{article}
papers/latex/infra-mathlib-cache.tex:4:\usepackage{amsmath, amssymb, amsthm}
papers/latex/infra-mathlib-cache.tex:7:\usepackage{tikz-cd}
papers/latex/infra-mathlib-cache.tex:8:\usepackage{tikz}
papers/latex/infra-mathlib-cache.tex:11:\usepackage{hyperref}
papers/latex/infra-mathlib-cache.tex:12:\usepackage{cleveref}
papers/latex/infra-mathlib-cache.tex:15:\usepackage{graphicx}
papers/latex/infra-mathlib-cache.tex:18:\usepackage{listings}
papers/latex/infra-mathlib-cache.tex:19:\usepackage{xcolor}
papers/latex/infra-mathlib-cache.tex:22:\usepackage[margin=1in]{geometry}
papers/latex/infra-mathlib-cache.tex:25:\usepackage{everypage}
papers/latex/infra-mathlib-cache.tex:129:\label{sec:intro}
papers/latex/infra-mathlib-cache.tex:131:Volume III of the HoTT-Riemann programme \cite{vol3} produced six
papers/latex/infra-mathlib-cache.tex:156:\texttt{infra-cauchy-reals}, \texttt{infra-comparison-lemmas}).
papers/latex/infra-mathlib-cache.tex:163:\label{sec:contrib}
papers/latex/infra-mathlib-cache.tex:168:(\Cref{sec:transfer}) that physically copies the
papers/latex/infra-mathlib-cache.tex:174:(\Cref{sec:toolchain-postmortem}) that explains the
papers/latex/infra-mathlib-cache.tex:180:(\Cref{sec:ci-workflow}) at
papers/latex/infra-mathlib-cache.tex:195:(\Cref{sec:haskell}) providing a pretty-printer for resolved Lake
papers/latex/infra-mathlib-cache.tex:199:\item A \emph{postmortem} (\Cref{sec:postmortem}) of the Volume III
papers/latex/infra-mathlib-cache.tex:208:\label{sec:warm-meanings}
papers/latex/infra-mathlib-cache.tex:232:\texttt{.lake/build/lib/} directory empty. \Cref{sec:results}
papers/latex/infra-mathlib-cache.tex:239:\Cref{sec:framework} fixes notation, package-graph definitions, and
papers/latex/infra-mathlib-cache.tex:241:\Cref{sec:postmortem} dissects the Volume III failure mode.
papers/latex/infra-mathlib-cache.tex:242:\Cref{sec:toolchain-postmortem} states and proves the toolchain
papers/latex/infra-mathlib-cache.tex:243:compatibility theorem. \Cref{sec:transfer} presents the cache
papers/latex/infra-mathlib-cache.tex:244:transfer protocol and proves its idempotence. \Cref{sec:ci-workflow}
papers/latex/infra-mathlib-cache.tex:245:specifies the GitHub Actions workflow. \Cref{sec:downstream}
papers/latex/infra-mathlib-cache.tex:247:\Cref{sec:haskell} describes the Haskell support code.
papers/latex/infra-mathlib-cache.tex:248:\Cref{sec:results} summarises the results, including the empirical
papers/latex/infra-mathlib-cache.tex:249:test of the inherited cache. \Cref{sec:discussion} addresses
papers/latex/infra-mathlib-cache.tex:253:\label{sec:framework}
papers/latex/infra-mathlib-cache.tex:260:(\Cref{thm:toolchain-coherence}, \Cref{thm:seal-stability},
papers/latex/infra-mathlib-cache.tex:261:\Cref{thm:ci-warm}) over this vocabulary, and because Volume IV's
papers/latex/infra-mathlib-cache.tex:272:\label{def:package}
papers/latex/infra-mathlib-cache.tex:284:\label{def:package-graph}
papers/latex/infra-mathlib-cache.tex:293:\label{def:manifest}
papers/latex/infra-mathlib-cache.tex:302:\Cref{def:manifest} captures exactly the information stored in
papers/latex/infra-mathlib-cache.tex:309:\label{def:toolchain-compat}
papers/latex/infra-mathlib-cache.tex:317:\Cref{def:toolchain-compat} is strict: Lean's elan does not
papers/latex/infra-mathlib-cache.tex:326:\label{def:olean-cache}
papers/latex/infra-mathlib-cache.tex:338:\label{def:warm-states}
papers/latex/infra-mathlib-cache.tex:351:\label{def:cache-transfer}
papers/latex/infra-mathlib-cache.tex:366:\label{sec:postmortem}
papers/latex/infra-mathlib-cache.tex:399:each \texttt{lake build} cloned Mathlib~\cite{mathlib4} afresh.
papers/latex/infra-mathlib-cache.tex:400:The recommended pattern \cite{mathlib-wiki-shared} for sharing a
papers/latex/infra-mathlib-cache.tex:430:\label{sec:toolchain-postmortem}
papers/latex/infra-mathlib-cache.tex:436:\label{thm:toolchain-coherence}
papers/latex/infra-mathlib-cache.tex:456:\label{cor:vol3-cannot-build}
papers/latex/infra-mathlib-cache.tex:461:\Cref{thm:toolchain-coherence}, no Volume III \texttt{lake build}
papers/latex/infra-mathlib-cache.tex:467:\Cref{cor:vol3-cannot-build} is the formal reason the Volume III
papers/latex/infra-mathlib-cache.tex:478:\Cref{def:toolchain-compat} the package graph is globally
papers/latex/infra-mathlib-cache.tex:482:\label{thm:vol4-coherent}
papers/latex/infra-mathlib-cache.tex:485:\Cref{def:toolchain-compat}.
papers/latex/infra-mathlib-cache.tex:507:\label{sec:transfer}
papers/latex/infra-mathlib-cache.tex:525:\label{rem:transfer-correctness}
papers/latex/infra-mathlib-cache.tex:532:\Cref{thm:seal-stability}.
papers/latex/infra-mathlib-cache.tex:559:\Cref{def:warm-states}.
papers/latex/infra-mathlib-cache.tex:565:\label{def:reprod-seal}
papers/latex/infra-mathlib-cache.tex:580:\label{thm:seal-stability}
papers/latex/infra-mathlib-cache.tex:582:operation of \Cref{def:cache-transfer}.
papers/latex/infra-mathlib-cache.tex:586:By \Cref{rem:transfer-correctness} the transfer operation
papers/latex/infra-mathlib-cache.tex:595:\label{sec:ci-workflow}
papers/latex/infra-mathlib-cache.tex:610:\cite{mathlib-wiki-deps} on cache miss to download oleans from
papers/latex/infra-mathlib-cache.tex:671:\label{thm:ci-warm}
papers/latex/infra-mathlib-cache.tex:707:We use \texttt{leanprover/lean-action@v1}~\cite{lean-action} rather
papers/latex/infra-mathlib-cache.tex:708:than hand-rolling elan~\cite{elan,lean4-doc} and lake invocations.
papers/latex/infra-mathlib-cache.tex:723:\label{sec:downstream}
papers/latex/infra-mathlib-cache.tex:757:\item[infra-comparison-lemmas.] Volume IV's
papers/latex/infra-mathlib-cache.tex:758:\texttt{infra-comparison-lemmas} library is a Lean library by
papers/latex/infra-mathlib-cache.tex:774:\text{OQ1, OQ3, OQ5} \arrow[dr] & \text{infra-cauchy-reals} \arrow[d] & \text{infra-comparison-lemmas} \arrow[dl] \\
papers/latex/infra-mathlib-cache.tex:800:\label{sec:empirical}
papers/latex/infra-mathlib-cache.tex:848:recorded in \Cref{sec:results}.
papers/latex/infra-mathlib-cache.tex:851:\label{sec:haskell}
papers/latex/infra-mathlib-cache.tex:870:(\Cref{def:package}, \Cref{def:package-graph}); pretty-printer.
papers/latex/infra-mathlib-cache.tex:899:\label{sec:results}
papers/latex/infra-mathlib-cache.tex:918:\Cref{thm:vol4-coherent} is satisfied.
papers/latex/infra-mathlib-cache.tex:934:\Cref{def:warm-states}.
papers/latex/infra-mathlib-cache.tex:938:The smoke test of \Cref{sec:empirical} executed cleanly:
papers/latex/infra-mathlib-cache.tex:988:\label{sec:discussion}
papers/latex/infra-mathlib-cache.tex:999:distinct states (\Cref{def:warm-states});
papers/latex/infra-mathlib-cache.tex:1000:\item the seal-stability theorem (\Cref{thm:seal-stability})
papers/latex/infra-mathlib-cache.tex:1072:failure mode (Cause 2 of \Cref{sec:postmortem}) is
papers/latex/infra-mathlib-cache.tex:1083:\label{sec:conclusion}
papers/latex/infra-mathlib-cache.tex:1099:infra-cauchy-reals, infra-comparison-lemmas) inherit a
papers/latex/infra-mathlib-cache.tex:1105:\item the toolchain pins agree (\Cref{thm:vol4-coherent});
papers/latex/infra-mathlib-cache.tex:1138:treat as \Cref{cor:vol3-cannot-build}).
papers/latex/infra-mathlib-cache.tex:1140:\begin{thebibliography}{99}
papers/latex/infra-mathlib-cache.tex:1201:\end{thebibliography}
papers/latex/infra-mathlib-cache.tex:1206:\label{app:full-yaml}
papers/latex/infra-mathlib-cache.tex:1270:\label{app:lean-validation}
papers/latex/infra-mathlib-cache.tex:1302:\label{app:manifest}
papers/latex/infra-comparison-lemmas.tex:1:\documentclass[12pt]{article}
papers/latex/infra-comparison-lemmas.tex:4:\usepackage{amsmath, amssymb, amsthm}
papers/latex/infra-comparison-lemmas.tex:7:\usepackage{tikz-cd}
papers/latex/infra-comparison-lemmas.tex:8:\usepackage{tikz}
papers/latex/infra-comparison-lemmas.tex:11:\usepackage{hyperref}
papers/latex/infra-comparison-lemmas.tex:12:\usepackage{cleveref}
papers/latex/infra-comparison-lemmas.tex:15:\usepackage{graphicx}
papers/latex/infra-comparison-lemmas.tex:18:\usepackage[margin=1in]{geometry}
papers/latex/infra-comparison-lemmas.tex:21:\usepackage{everypage}
papers/latex/infra-comparison-lemmas.tex:22:\usepackage{xcolor}
papers/latex/infra-comparison-lemmas.tex:25:\usepackage{enumitem}
papers/latex/infra-comparison-lemmas.tex:27:% URL/path breaking for long identifiers and bibliography URLs
papers/latex/infra-comparison-lemmas.tex:28:\usepackage{xurl}
papers/latex/infra-comparison-lemmas.tex:31:\usepackage{listings}
papers/latex/infra-comparison-lemmas.tex:80:      {GrokRxiv:2026.05.infra-comparison-lemmas\quad
papers/latex/infra-comparison-lemmas.tex:155:\label{sec:intro}
papers/latex/infra-comparison-lemmas.tex:163:and the present paper, \texttt{infra-comparison-lemmas}).
papers/latex/infra-comparison-lemmas.tex:181:\cite{nlab-open-problems}). What we do is far less ambitious
papers/latex/infra-comparison-lemmas.tex:282:we explicitly defer it to Volume~V, and \cref{sec:reverse}
papers/latex/infra-comparison-lemmas.tex:287:\Cref{sec:framework} defines the abstract framework: the
papers/latex/infra-comparison-lemmas.tex:290:\Cref{sec:thmA} states and proves Theorem~A
papers/latex/infra-comparison-lemmas.tex:292:\Cref{sec:corollaries} extracts the corollaries that downstream
papers/latex/infra-comparison-lemmas.tex:294:\Cref{sec:lean-library} describes the Lean library
papers/latex/infra-comparison-lemmas.tex:297:\Cref{sec:reverse} documents the deferred reverse direction
papers/latex/infra-comparison-lemmas.tex:299:\Cref{sec:contract} pins down the interface contract for
papers/latex/infra-comparison-lemmas.tex:301:\Cref{sec:haskell} describes the Haskell port of Volume~III's
papers/latex/infra-comparison-lemmas.tex:303:\Cref{sec:related} surveys the 2024--2026 literature on
papers/latex/infra-comparison-lemmas.tex:306:\Cref{sec:results} summarises the named theorems exposed by
papers/latex/infra-comparison-lemmas.tex:307:the library, and \cref{sec:discussion} discusses limitations.
papers/latex/infra-comparison-lemmas.tex:310:\label{sec:framework}
papers/latex/infra-comparison-lemmas.tex:315:\label{def:LF}
papers/latex/infra-comparison-lemmas.tex:328:\label{rem:LF-restriction}
papers/latex/infra-comparison-lemmas.tex:334:\cref{sec:thmB}.
papers/latex/infra-comparison-lemmas.tex:338:\label{def:LF-structure}
papers/latex/infra-comparison-lemmas.tex:344:\verb|preserves_field_axioms| in \cref{def:IF-class} is for.
papers/latex/infra-comparison-lemmas.tex:348:\label{ex:zfc-side}
papers/latex/infra-comparison-lemmas.tex:356:\label{ex:hott-side}
papers/latex/infra-comparison-lemmas.tex:375:\label{def:IF-class}
papers/latex/infra-comparison-lemmas.tex:402:\label{rem:IF-trivial}
papers/latex/infra-comparison-lemmas.tex:435:\label{def:FOFormula}
papers/latex/infra-comparison-lemmas.tex:454:\label{def:syntactic-lift}
papers/latex/infra-comparison-lemmas.tex:467:\label{sec:thmA}
papers/latex/infra-comparison-lemmas.tex:472:\label{thm:A-forward}
papers/latex/infra-comparison-lemmas.tex:474:\cref{def:IF-class}, and let $\varphi$ be a closed
papers/latex/infra-comparison-lemmas.tex:485:\label{sec:two-layers}
papers/latex/infra-comparison-lemmas.tex:495:        \cref{def:IF-class}, the conclusion of
papers/latex/infra-comparison-lemmas.tex:496:        \cref{thm:A-forward} is an immediate consequence of
papers/latex/infra-comparison-lemmas.tex:523:We present them separately below: \cref{prop:struct-induction}
papers/latex/infra-comparison-lemmas.tex:525:\cref{thm:A-forward} is then a one-liner.
papers/latex/infra-comparison-lemmas.tex:530:\label{prop:struct-induction}
papers/latex/infra-comparison-lemmas.tex:582:\label{rem:eta-fo-real-content}
papers/latex/infra-comparison-lemmas.tex:583:Hypothesis (2) of \cref{prop:struct-induction} ---
papers/latex/infra-comparison-lemmas.tex:594:\cref{thm:A-forward}'s proof as a one-liner while
papers/latex/infra-comparison-lemmas.tex:599:\subsection{\texorpdfstring{The proof of \cref{thm:A-forward} (one line)}{The proof of Theorem A (one line)}}
papers/latex/infra-comparison-lemmas.tex:601:\begin{proof}[Proof of \cref{thm:A-forward}]
papers/latex/infra-comparison-lemmas.tex:608:\Cref{prop:struct-induction} is the supporting result that
papers/latex/infra-comparison-lemmas.tex:612:\cref{prop:struct-induction}, not \cref{thm:A-forward}; the
papers/latex/infra-comparison-lemmas.tex:618:\label{rem:vs-vol3}
papers/latex/infra-comparison-lemmas.tex:631:\label{sec:thmB}
papers/latex/infra-comparison-lemmas.tex:636:\label{thm:B-forward}
papers/latex/infra-comparison-lemmas.tex:653:Identical structural induction as in \cref{thm:A-forward},
papers/latex/infra-comparison-lemmas.tex:671:\label{sec:corollaries}
papers/latex/infra-comparison-lemmas.tex:679:\label{cor:polynomial}
papers/latex/infra-comparison-lemmas.tex:690:$\mathbf{1}$). \cref{thm:A-forward} gives the forward
papers/latex/infra-comparison-lemmas.tex:694:an ``iff'' in \cref{def:IF-class} and so its
papers/latex/infra-comparison-lemmas.tex:702:identities in the Bernoulli numbers; \cref{cor:polynomial}
papers/latex/infra-comparison-lemmas.tex:708:\label{cor:field-axioms}
papers/latex/infra-comparison-lemmas.tex:717:\cref{thm:A-forward}, with the witness
papers/latex/infra-comparison-lemmas.tex:731:\label{cor:rh-substatements}
papers/latex/infra-comparison-lemmas.tex:744:        \cref{rem:diaconescu}).
papers/latex/infra-comparison-lemmas.tex:749:\label{rem:diaconescu}
papers/latex/infra-comparison-lemmas.tex:750:The third item of \cref{cor:rh-substatements} is delicate.
papers/latex/infra-comparison-lemmas.tex:753:\cite{diaconescu1975axiom} shows that adding it to constructive
papers/latex/infra-comparison-lemmas.tex:764:The interface contract (\cref{sec:contract}) records this
papers/latex/infra-comparison-lemmas.tex:771:\label{sec:lean-library}
papers/latex/infra-comparison-lemmas.tex:827:        \cref{cor:polynomial}.
papers/latex/infra-comparison-lemmas.tex:829:        \cref{cor:field-axioms}.
papers/latex/infra-comparison-lemmas.tex:831:        --- as \cref{cor:rh-substatements}.
papers/latex/infra-comparison-lemmas.tex:874:\label{sec:compilation}
papers/latex/infra-comparison-lemmas.tex:902:\label{sec:reverse}
papers/latex/infra-comparison-lemmas.tex:939:\cite{mathlib-modeltheory-skolem} --- but the constructive
papers/latex/infra-comparison-lemmas.tex:943:\cite{herbelin-ilik-2024} provides one possible programme,
papers/latex/infra-comparison-lemmas.tex:960:the work of Herbelin and Ilik \cite{herbelin-ilik-2024} and
papers/latex/infra-comparison-lemmas.tex:962:\cite{forssell-awodey-henkin}. (I3) is not in any current
papers/latex/infra-comparison-lemmas.tex:964:problem at \cite{nlab-open-problems}: whether the cumulative
papers/latex/infra-comparison-lemmas.tex:992:\label{sec:contract}
papers/latex/infra-comparison-lemmas.tex:1008:        sense of \cref{rem:diaconescu}: any decidability
papers/latex/infra-comparison-lemmas.tex:1065:(Theorem~A of \cite{infra-comparison-lemmas-2026}),
papers/latex/infra-comparison-lemmas.tex:1079:\label{sec:haskell}
papers/latex/infra-comparison-lemmas.tex:1082:\cite{vol3-comparison-hs} to Volume~IV's
papers/latex/infra-comparison-lemmas.tex:1083:\texttt{src/infra-comparison-lemmas/} directory, with three
papers/latex/infra-comparison-lemmas.tex:1108:\texttt{infra-comparison-lemmas-exe} in the cabal file to
papers/latex/infra-comparison-lemmas.tex:1110:\texttt{infra-comparison-lemmas}):
papers/latex/infra-comparison-lemmas.tex:1112:$ cabal run infra-comparison-lemmas-exe
papers/latex/infra-comparison-lemmas.tex:1130:\label{sec:related}
papers/latex/infra-comparison-lemmas.tex:1135:\cite{mathlib-modeltheory-skolem} with formalisations of
papers/latex/infra-comparison-lemmas.tex:1167:The 2024 paper of Herbelin and Ilik \cite{herbelin-ilik-2024}
papers/latex/infra-comparison-lemmas.tex:1171:2025 follow-on \cite{forssell-2025} establishes a natural
papers/latex/infra-comparison-lemmas.tex:1181:The nLab open-problems list \cite{nlab-open-problems}
papers/latex/infra-comparison-lemmas.tex:1193:Volume~II Part~III \cite{etcs-izf-folds} proved the ETCS
papers/latex/infra-comparison-lemmas.tex:1204:\label{sec:results}
papers/latex/infra-comparison-lemmas.tex:1267:\label{sec:discussion}
papers/latex/infra-comparison-lemmas.tex:1306:        The interface contract (\cref{sec:contract}) ensures
papers/latex/infra-comparison-lemmas.tex:1335:  \item \texttt{infra-comparison-lemmas} (this paper)
papers/latex/infra-comparison-lemmas.tex:1357:        \cite{booij-thesis}, the cubical type theory paper of
papers/latex/infra-comparison-lemmas.tex:1358:        Mörtberg and Vezzosi \cite{cubical-agda-jfp}, and the
papers/latex/infra-comparison-lemmas.tex:1359:        boundary-filling automation of \cite{boundary-filling-fscd24}.
papers/latex/infra-comparison-lemmas.tex:1362:        \cite{herbelin-ilik-2024} and (I2)/(I3) following
papers/latex/infra-comparison-lemmas.tex:1363:        \cite{forssell-2025}.
papers/latex/infra-comparison-lemmas.tex:1370:\label{sec:conclusion}
papers/latex/infra-comparison-lemmas.tex:1406:\begin{thebibliography}{99}
papers/latex/infra-comparison-lemmas.tex:1451:\bibitem{infra-comparison-lemmas-2026}
papers/latex/infra-comparison-lemmas.tex:1506:\emph{Sheaves in geometry and logic.}
papers/latex/infra-comparison-lemmas.tex:1533:\end{thebibliography}
papers/latex/oq3-directed-univalence.tex:1:\documentclass[12pt]{article}
papers/latex/oq3-directed-univalence.tex:4:\usepackage{amsmath, amssymb, amsthm}
papers/latex/oq3-directed-univalence.tex:7:\usepackage[margin=1in]{geometry}
papers/latex/oq3-directed-univalence.tex:10:\usepackage{graphicx}
papers/latex/oq3-directed-univalence.tex:11:\usepackage{xcolor}
papers/latex/oq3-directed-univalence.tex:14:\usepackage{tikz-cd}
papers/latex/oq3-directed-univalence.tex:15:\usepackage{tikz}
papers/latex/oq3-directed-univalence.tex:19:\usepackage{booktabs}
papers/latex/oq3-directed-univalence.tex:22:\usepackage{listings}
papers/latex/oq3-directed-univalence.tex:24:% Microtype
papers/latex/oq3-directed-univalence.tex:25:\usepackage[final]{microtype}
papers/latex/oq3-directed-univalence.tex:28:\usepackage{xspace}
papers/latex/oq3-directed-univalence.tex:31:\usepackage{hyperref}
papers/latex/oq3-directed-univalence.tex:32:\usepackage{cleveref}
papers/latex/oq3-directed-univalence.tex:140:The directed univalence theorem of Gratzer, Weinberger and Buchholtz~\cite{GWB2024}
papers/latex/oq3-directed-univalence.tex:154:This paper resolves both. We prove a \emph{no-go theorem} (\cref{thm:nogo})
papers/latex/oq3-directed-univalence.tex:162:lax-pullback reduction conjecture as a theorem (\cref{thm:half-reduction}); we
papers/latex/oq3-directed-univalence.tex:188:\section{Introduction}\label{sec:intro}
papers/latex/oq3-directed-univalence.tex:192:Voevodsky's univalence axiom~\cite{HoTTBook} is symmetric: for any types $A, B :\U$
papers/latex/oq3-directed-univalence.tex:198:Riehl--Shulman simplicial type theory (\STT)~\cite{RiehlShulman} introduces a
papers/latex/oq3-directed-univalence.tex:201:the universe itself. Gratzer, Weinberger and Buchholtz~\cite{GWB2024} (henceforth
papers/latex/oq3-directed-univalence.tex:212:The Volume~III paper~\cite{VolIII-OQ3} formulated the natural extension to
papers/latex/oq3-directed-univalence.tex:213:Segal types (Problem~\ref{prob:seg-univ} below), proved it for finite Segal
papers/latex/oq3-directed-univalence.tex:226:\paragraph{No-go theorem (\cref{thm:nogo}).}
papers/latex/oq3-directed-univalence.tex:238:\paragraph{Half-reduction theorem (\cref{thm:half-reduction}).}
papers/latex/oq3-directed-univalence.tex:242:\cite{BuchholtzGratzer2025} which was not available to Volume~III\@. The reverse
papers/latex/oq3-directed-univalence.tex:244:\cref{sec:reverse-direction} the precise infrastructure that would settle it,
papers/latex/oq3-directed-univalence.tex:247:\emph{et al.}~\cite{Gratzer2025Yoneda}.
papers/latex/oq3-directed-univalence.tex:249:\paragraph{Synthetic representation-theoretic corollary (\cref{cor:rep-theory}).}
papers/latex/oq3-directed-univalence.tex:283:\HoTT~\cite{VolIII-OQ5}. The no-go theorem of \cref{thm:nogo} therefore has
papers/latex/oq3-directed-univalence.tex:286:\cref{thm:half-reduction}, or it must extend \TTT by a new modality. Either
papers/latex/oq3-directed-univalence.tex:291:\Cref{sec:framework} fixes the type-theoretic setting, recapping \STT,
papers/latex/oq3-directed-univalence.tex:294:\Cref{sec:formulations} states the four candidate directed-univalence
papers/latex/oq3-directed-univalence.tex:295:principles and proves the necessary-agreement proposition. \Cref{sec:finite}
papers/latex/oq3-directed-univalence.tex:298:a corrected functoriality clause in case~5 of the cylinder Lemma). \Cref{sec:nogo}
papers/latex/oq3-directed-univalence.tex:299:contains the no-go theorem (\cref{thm:nogo}) and a discussion of which
papers/latex/oq3-directed-univalence.tex:301:\Cref{sec:half-reduction} contains the half-reduction theorem
papers/latex/oq3-directed-univalence.tex:302:(\cref{thm:half-reduction}) using Buchholtz--Gratzer cocompleteness.
papers/latex/oq3-directed-univalence.tex:303:\Cref{sec:rep-theory} states the representation-theoretic corollary.
papers/latex/oq3-directed-univalence.tex:304:\Cref{sec:reverse-direction} discusses the open reverse direction.
papers/latex/oq3-directed-univalence.tex:305:\Cref{sec:implementation} describes the \rzk{}, Lean~4, and Haskell artefacts.
papers/latex/oq3-directed-univalence.tex:306:\Cref{sec:discussion} contains discussion. \Cref{sec:conclusion} concludes.
papers/latex/oq3-directed-univalence.tex:313:\cref{tab:stratification}.
papers/latex/oq3-directed-univalence.tex:317:\caption{Stratification of the results in this paper.}\label{tab:stratification}
papers/latex/oq3-directed-univalence.tex:322:GWB recap (\cref{thm:gwb-recap}) & \ref{sec:framework} & \textbf{[Theorem]} (cite GWB 2024) \\
papers/latex/oq3-directed-univalence.tex:323:Necessary condition (\cref{prop:nec}) & \ref{sec:formulations} & \textbf{[Theorem]} \\
papers/latex/oq3-directed-univalence.tex:324:Finite directed univalence (\cref{thm:fin-dir-univ}) & \ref{sec:finite} & \textbf{[Theorem]} \\
papers/latex/oq3-directed-univalence.tex:325:No-go theorem (\cref{thm:nogo}) & \ref{sec:nogo} & \textbf{[Theorem]} (this paper) \\
papers/latex/oq3-directed-univalence.tex:326:Half-reduction (\cref{thm:half-reduction}) & \ref{sec:half-reduction} & \textbf{[Theorem]} (this paper) \\
papers/latex/oq3-directed-univalence.tex:327:Rep-theoretic corollary (\cref{cor:rep-theory}) & \ref{sec:rep-theory} & \textbf{[Theorem]} \\
papers/latex/oq3-directed-univalence.tex:328:Reverse reduction & \ref{sec:reverse-direction} & \textbf{[Open]} \\
papers/latex/oq3-directed-univalence.tex:329:Full directed univalence (\cref{prob:seg-univ}) & \ref{sec:open} & \textbf{[Open]} \\
papers/latex/oq3-directed-univalence.tex:334:\section{Mathematical Framework: \STT, \TTT, and the GWB recap}\label{sec:framework}
papers/latex/oq3-directed-univalence.tex:338:We work in Riehl--Shulman's simplicial type theory \STT~\cite{RiehlShulman}
papers/latex/oq3-directed-univalence.tex:339:extended by the modal apparatus of GWB~\cite{GWB2024}. \STT augments
papers/latex/oq3-directed-univalence.tex:354:\begin{definition}[Hom-type]\label{def:hom-type}
papers/latex/oq3-directed-univalence.tex:364:\begin{definition}[Segal type]\label{def:segal}
papers/latex/oq3-directed-univalence.tex:373:\begin{definition}[Rezk type]\label{def:rezk}
papers/latex/oq3-directed-univalence.tex:382:$(\infty,1)$-categories~\cite{RiehlShulman,Bergner}.
papers/latex/oq3-directed-univalence.tex:390:\begin{definition}[Discrete type, GWB Definition~3.4]\label{def:discrete}
papers/latex/oq3-directed-univalence.tex:401:\begin{theorem}[GWB 2024, directed univalence for $\Spc$, \textbf{[Theorem]}]\label{thm:gwb-recap}
papers/latex/oq3-directed-univalence.tex:409:\begin{proof}[Proof structure (after~\cite{GWB2024}, with steps annotated)]
papers/latex/oq3-directed-univalence.tex:419:(\cref{lem:gwb-5-7} below, restating GWB Lemma~5.7).
papers/latex/oq3-directed-univalence.tex:421:(in the sense of Cisinski--Nguyen~\cite{CisinskiNguyen2022}) is discrete;
papers/latex/oq3-directed-univalence.tex:432:\begin{lemma}[GWB Lemma~5.7, restated]\label{lem:gwb-5-7}
papers/latex/oq3-directed-univalence.tex:438:\Cref{thm:nogo} below makes precise that step~(GWB-3), and only step~(GWB-3),
papers/latex/oq3-directed-univalence.tex:443:\begin{definition}[Segal universe]\label{def:seg-universe}
papers/latex/oq3-directed-univalence.tex:457:defined by extension along $\twoI$ as in \cref{def:hom-type}. The
papers/latex/oq3-directed-univalence.tex:459:Buchholtz--Gratzer~\cite{BuchholtzGratzer2025} guarantees $\Seg$ is itself
papers/latex/oq3-directed-univalence.tex:463:\section{Formulations of directed univalence beyond the discrete}\label{sec:formulations}
papers/latex/oq3-directed-univalence.tex:467:\begin{definition}[$\Spc$-directed univalence, the GWB theorem]\label{def:du-spc}
papers/latex/oq3-directed-univalence.tex:472:\begin{definition}[$1$-Segal directed univalence]\label{def:du-1seg}
papers/latex/oq3-directed-univalence.tex:480:\begin{definition}[Segal directed univalence]\label{def:du-seg}
papers/latex/oq3-directed-univalence.tex:488:\begin{definition}[Rezk directed univalence]\label{def:du-rezk}
papers/latex/oq3-directed-univalence.tex:498:and \textbf{DU-Rezk} is a sub-statement of \textbf{DU-Seg}. GWB~\cite{GWB2024}
papers/latex/oq3-directed-univalence.tex:503:\begin{proposition}[Necessary agreement, \textbf{[Theorem]}]\label{prop:nec}
papers/latex/oq3-directed-univalence.tex:539:\section{The finite-Segal partial theorem}\label{sec:finite}
papers/latex/oq3-directed-univalence.tex:548:\begin{definition}[Finite Segal type]\label{def:finite-segal}
papers/latex/oq3-directed-univalence.tex:556:comprises Segal types satisfying \cref{def:finite-segal}.
papers/latex/oq3-directed-univalence.tex:562:\cref{thm:nogo} below.
papers/latex/oq3-directed-univalence.tex:572:\begin{theorem}[Finite directed univalence, \textbf{[Theorem]}]\label{thm:fin-dir-univ}
papers/latex/oq3-directed-univalence.tex:587:\cref{def:hom-type}, a term $p : \prod_{t:\twoI} \Seg^{\mathrm{fin}}$ with
papers/latex/oq3-directed-univalence.tex:625:\begin{lemma}[Mapping-cylinder Segal, \textbf{[Theorem]}]\label{lem:cyl-segal}
papers/latex/oq3-directed-univalence.tex:674:remark~\cite{VolIII-OQ3} gives the same construction; we have spelled out
papers/latex/oq3-directed-univalence.tex:689:The Haskell simulator (\cref{sec:implementation}) verifies the bijection on a
papers/latex/oq3-directed-univalence.tex:694:\begin{remark}[On the strength of \cref{thm:fin-dir-univ}]\label{rmk:fin-strength}
papers/latex/oq3-directed-univalence.tex:700:\section{The no-go theorem}\label{sec:nogo}
papers/latex/oq3-directed-univalence.tex:706:\begin{definition}[Fibre-rank]\label{def:fibre-rank}
papers/latex/oq3-directed-univalence.tex:712:\begin{theorem}[GWB pattern is not Segal-extensible, \textbf{[Theorem]}]\label{thm:nogo}
papers/latex/oq3-directed-univalence.tex:720:that enables \cref{lem:gwb-5-7}-style globalisation;
papers/latex/oq3-directed-univalence.tex:724:(\cref{def:fibre-rank}), the fibre $\widetilde{\Seg}_A$ is discrete.
papers/latex/oq3-directed-univalence.tex:727:\cref{nogo:fibre-prelim} proves that $\widetilde{\Seg}_{\twoI}$ is
papers/latex/oq3-directed-univalence.tex:736:\textbf{[Theorem]}]\label{nogo:fibre-prelim}
papers/latex/oq3-directed-univalence.tex:779:\begin{proof}[Proof of \cref{thm:nogo}]
papers/latex/oq3-directed-univalence.tex:785:The role of \cref{lem:gwb-5-7} in GWB is to provide a \emph{contractibility-up-to-fibre}
papers/latex/oq3-directed-univalence.tex:798:$0$-truncated, in \TTT\@. Hence the analogue of \cref{lem:gwb-5-7} requires
papers/latex/oq3-directed-univalence.tex:810:\begin{definition}[$n$-coherent modality, after \cite{GWB2024,RiehlShulman}]\label{def:n-coherent}
papers/latex/oq3-directed-univalence.tex:823:\begin{lemma}[GWB modalities are $0$-coherent, \textbf{[Theorem]}]\label{lem:gwb-0-coh}
papers/latex/oq3-directed-univalence.tex:825:sense of \cref{def:n-coherent}.
papers/latex/oq3-directed-univalence.tex:844:\begin{lemma}[$\isSegal$ is $1$-coherent, \textbf{[Theorem]}]\label{lem:segal-1-coh}
papers/latex/oq3-directed-univalence.tex:866:\begin{corollary}[Failure to internalise]\label{cor:no-internalise}
papers/latex/oq3-directed-univalence.tex:869:\cref{lem:gwb-0-coh}, none of $\flat, \sharp, \Disc, \op$ qualifies. Hence the
papers/latex/oq3-directed-univalence.tex:873:This proves the sub-claim. We can now finish the proof of \cref{thm:nogo}.
papers/latex/oq3-directed-univalence.tex:877:contradicts \cref{nogo:fibre-prelim}.
papers/latex/oq3-directed-univalence.tex:883:half-reduction of \cref{sec:half-reduction} below shows that
papers/latex/oq3-directed-univalence.tex:891:\Cref{thm:nogo} does not assert \textbf{DU-Seg} is false. It asserts
papers/latex/oq3-directed-univalence.tex:894:Buchholtz--Gratzer cocompleteness (\cref{sec:half-reduction} settles one
papers/latex/oq3-directed-univalence.tex:899:of~\cite{Gratzer2025Yoneda} together with the
papers/latex/oq3-directed-univalence.tex:900:$\infty$-category-of-$\infty$-categories construction of~\cite{InftyInfty2026}
papers/latex/oq3-directed-univalence.tex:907:The synthetic-1-categories framework of~\cite{AltenkirchNeumann2024}
papers/latex/oq3-directed-univalence.tex:916:\section{The half-reduction theorem}\label{sec:half-reduction}
papers/latex/oq3-directed-univalence.tex:920:The Riehl--Verity formalism~\cite{RiehlVerity} treats $(\infty,1)$-categories
papers/latex/oq3-directed-univalence.tex:932:\begin{theorem}[Buchholtz--Gratzer cocompleteness, \cite{BuchholtzGratzer2025}, \textbf{[Theorem]}]\label{thm:bg-cocomp}
papers/latex/oq3-directed-univalence.tex:943:\begin{theorem}[Half-reduction, \textbf{[Theorem]}]\label{thm:half-reduction}
papers/latex/oq3-directed-univalence.tex:967:cocompleteness~\cref{thm:bg-cocomp}, $\Seg$ is itself a Segal type closed
papers/latex/oq3-directed-univalence.tex:976:\cref{thm:half-reduction} takes $(A, B) \in \mathcal{K}_{\CSS}^2 = \Rezk^2$
papers/latex/oq3-directed-univalence.tex:987:\begin{remark}[Rezk vs.\ Segal restriction]\label{rmk:rezk-vs-segal}
papers/latex/oq3-directed-univalence.tex:990:Segal types and the lax pullback in \cref{thm:half-reduction} is the cosmos
papers/latex/oq3-directed-univalence.tex:995:cosmos is a sub-question subsumed by \cref{prob:rezk}.
papers/latex/oq3-directed-univalence.tex:1000:\cref{thm:bg-cocomp}, the step ``$\Seg$ is itself a Segal type closed under
papers/latex/oq3-directed-univalence.tex:1005:\subsection{The reverse direction}\label{sec:reverse-direction}
papers/latex/oq3-directed-univalence.tex:1010:\begin{problem}[\textbf{[Open]}]\label{prob:reverse-reduction}
papers/latex/oq3-directed-univalence.tex:1012:\cref{thm:half-reduction}. Does \textbf{DU-Seg} hold?
papers/latex/oq3-directed-univalence.tex:1025:in~\cite{Gratzer2025Yoneda}: the universal property of presheaf categories,
papers/latex/oq3-directed-univalence.tex:1036:\begin{conjecture}[Cosmos-internal Yoneda, \textbf{[Conjectural]}]\label{conj:cosmos-yoneda}
papers/latex/oq3-directed-univalence.tex:1043:\Cref{conj:cosmos-yoneda} would imply, by composition with
papers/latex/oq3-directed-univalence.tex:1044:\cref{thm:half-reduction}'s identification, that closure under lax pullback
papers/latex/oq3-directed-univalence.tex:1047:We do not prove \cref{conj:cosmos-yoneda}. Its proof would be the natural
papers/latex/oq3-directed-univalence.tex:1049:of~\cite{Gratzer2025Yoneda}; by the no-go theorem, such a proof must use
papers/latex/oq3-directed-univalence.tex:1052:\section{The synthetic representation-theoretic corollary}\label{sec:rep-theory}
papers/latex/oq3-directed-univalence.tex:1058:\begin{definition}[Directed group object]\label{def:dir-group}
papers/latex/oq3-directed-univalence.tex:1067:constructions of Volume~II Part~VI~\cite{VolII-Langlands}.
papers/latex/oq3-directed-univalence.tex:1069:\begin{definition}[Smooth representation]\label{def:smooth-rep}
papers/latex/oq3-directed-univalence.tex:1080:\textbf{[Theorem]}]\label{cor:rep-theory}
papers/latex/oq3-directed-univalence.tex:1102:machinery, \textbf{[Theorem]}]\label{cor:no-go-rep}
papers/latex/oq3-directed-univalence.tex:1103:\Cref{cor:rep-theory} cannot be derived within \TTT alone using the GWB
papers/latex/oq3-directed-univalence.tex:1108:By \cref{thm:nogo}, no proof of \textbf{DU-Seg} of the GWB shape exists. The
papers/latex/oq3-directed-univalence.tex:1109:proof of \cref{cor:rep-theory} uses \textbf{DU-Seg}; hence by contrapositive,
papers/latex/oq3-directed-univalence.tex:1116:In conventional terms, \cref{cor:rep-theory} says: under \textbf{DU-Seg}, the
papers/latex/oq3-directed-univalence.tex:1123:\section{Implementation: \rzk{}, Lean~4, Haskell}\label{sec:implementation}
papers/latex/oq3-directed-univalence.tex:1131:in \STT syntax, following~\cite{Kudasov2024} and the
papers/latex/oq3-directed-univalence.tex:1133:\item \texttt{Main.rzk.md}: the precise statement of \cref{thm:nogo} as a
papers/latex/oq3-directed-univalence.tex:1142:(\cref{thm:fin-dir-univ}) admits a complete \rzk{} proof for finite
papers/latex/oq3-directed-univalence.tex:1151:\item The half-reduction theorem (\cref{thm:half-reduction}) stated as a
papers/latex/oq3-directed-univalence.tex:1156:(\cref{conj:cosmos-yoneda});
papers/latex/oq3-directed-univalence.tex:1158:\cref{nogo:fibre-prelim}.
papers/latex/oq3-directed-univalence.tex:1162:\cref{thm:half-reduction}, only a structured statement-level Lean target.
papers/latex/oq3-directed-univalence.tex:1163:The proof of \cref{thm:half-reduction} is text-level only.
papers/latex/oq3-directed-univalence.tex:1172:\cref{thm:nogo}; \texttt{parallelPair} encodes the parallel-pair fibre
papers/latex/oq3-directed-univalence.tex:1180:(witness for \cref{thm:fin-dir-univ}, near the section header
papers/latex/oq3-directed-univalence.tex:1183:(witness for \cref{nogo:fibre-prelim}, defined immediately under the
papers/latex/oq3-directed-univalence.tex:1186:\cref{thm:fin-dir-univ} on a $6$-type test library and the no-go
papers/latex/oq3-directed-univalence.tex:1193:\section{Discussion}\label{sec:discussion}
papers/latex/oq3-directed-univalence.tex:1205:(\cref{thm:nogo}): no GWB-pattern proof of \textbf{DU-Seg} exists in \TTT.
papers/latex/oq3-directed-univalence.tex:1207:(\cref{thm:half-reduction}), using Buchholtz--Gratzer cocompleteness which
papers/latex/oq3-directed-univalence.tex:1212:(\cref{conj:cosmos-yoneda}).
papers/latex/oq3-directed-univalence.tex:1222:\item \textbf{DU-Seg} holds via \cref{conj:cosmos-yoneda} plus the
papers/latex/oq3-directed-univalence.tex:1228:of~\cite{AltenkirchNeumann2024} provides $1$-coherent infrastructure
papers/latex/oq3-directed-univalence.tex:1239:(\cref{cor:rep-theory},\cref{cor:no-go-rep}) implies that any HoTT-native
papers/latex/oq3-directed-univalence.tex:1253:\section{Open problems}\label{sec:open}
papers/latex/oq3-directed-univalence.tex:1255:\begin{problem}[\textbf{[Open]} -- Full \textbf{DU-Seg}]\label{prob:seg-univ}
papers/latex/oq3-directed-univalence.tex:1257:all $A, B : \Seg$. By \cref{thm:nogo}, the proof must use either
papers/latex/oq3-directed-univalence.tex:1258:\cref{conj:cosmos-yoneda} or a $1$-coherent modal extension of \TTT.
papers/latex/oq3-directed-univalence.tex:1261:\begin{problem}[\textbf{[Open]} -- Reverse reduction]\label{prob:reverse-2}
papers/latex/oq3-directed-univalence.tex:1262:Prove \cref{conj:cosmos-yoneda}: cosmos closure plus a synthetic Yoneda
papers/latex/oq3-directed-univalence.tex:1266:\begin{problem}[\textbf{[Open]} -- 2-discreteness modality]\label{prob:2-disc}
papers/latex/oq3-directed-univalence.tex:1268:the Segal predicate. By \cref{thm:nogo}, such a modality (if it exists) would
papers/latex/oq3-directed-univalence.tex:1272:\begin{problem}[\textbf{[Open]} -- \textbf{DU-Rezk}]\label{prob:rezk}
papers/latex/oq3-directed-univalence.tex:1278:\begin{problem}[\textbf{[Open]} -- $n$-truncated analogue]\label{prob:higher}
papers/latex/oq3-directed-univalence.tex:1281:statement for posets; \cref{thm:fin-dir-univ} settles a finite version.
papers/latex/oq3-directed-univalence.tex:1285:\section{Conclusion}\label{sec:conclusion}
papers/latex/oq3-directed-univalence.tex:1289:(\cref{thm:nogo}): no proof of \textbf{DU-Seg} can use the GWB four-step
papers/latex/oq3-directed-univalence.tex:1291:is now a \emph{theorem} (\cref{thm:half-reduction}), enabled by
papers/latex/oq3-directed-univalence.tex:1294:(\cref{cor:rep-theory},\cref{cor:no-go-rep}) is precise, with its
papers/latex/oq3-directed-univalence.tex:1297:(\cref{conj:cosmos-yoneda}), which provides a clean target for Volume~V.
papers/latex/oq3-directed-univalence.tex:1306:\begin{thebibliography}{99}
papers/latex/oq3-directed-univalence.tex:1312:\href{https://homotopytypetheory.org/book/}{homotopytypetheory.org/book}.
papers/latex/oq3-directed-univalence.tex:1338:\href{https://ulrikbuchholtz.dk/types2025.pdf}{ulrikbuchholtz.dk/types2025.pdf}.
papers/latex/oq3-directed-univalence.tex:1395:\href{https://ulrikbuchholtz.dk/universes-in-simplicial-type-theory.pdf}%
papers/latex/oq3-directed-univalence.tex:1415:\cref{sec:intro}).
papers/latex/oq3-directed-univalence.tex:1443:\end{thebibliography}

codex
The file has its own preamble, so I’m treating it as the compilation unit rather than an include. I’ve got the first section and am reading the remaining line ranges plus the local build surface now.
exec
/usr/local/bin/zsh -lc 'wc -l papers/latex/infra-comparison-lemmas.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
    1535 papers/latex/infra-comparison-lemmas.tex

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/infra-comparison-lemmas.tex | sed -n '261,620p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   261	  \item \textbf{States} Theorem~A as a Lean theorem
   262	        \texttt{TheoremA\_forward} parameterised over the
   263	        type class, with the field-axiom-preservation
   264	        hypothesis and first-order-preservation hypothesis
   265	        as explicit named axioms on the type class.
   266	  \item \textbf{Proves} the theorem in full from those
   267	        axioms by structural induction on a concrete
   268	        \texttt{FOFormula} inductive type. The proof is
   269	        \texttt{sorry}-free.
   270	  \item \textbf{Exposes} the corollaries
   271	        \texttt{corollary\_polynomial},
   272	        \texttt{corollary\_field\_axioms\_transfer}, and
   273	        \texttt{corollary\_zeta\_free\_RH\_substatements},
   274	        which Volume~IV's OQ1 and OQ5 papers can cite by name.
   275	  \item \textbf{Documents} the interface contract: what
   276	        ``by Theorem~A'' means precisely, what is and is not
   277	        proved, and what an external caller is committing to
   278	        when they instantiate the interpretation functor.
   279	\end{enumerate}
   280	
   281	The reverse direction (Conjecture~C) is \emph{not} in scope;
   282	we explicitly defer it to Volume~V, and \cref{sec:reverse}
   283	documents the gap.
   284	
   285	\subsection{Outline}
   286	
   287	\Cref{sec:framework} defines the abstract framework: the
   288	first-order language $L_F$ of fields, the syntactic formula
   289	type, and the interpretation functor as a type class.
   290	\Cref{sec:thmA} states and proves Theorem~A
   291	(forward direction) inside the framework.
   292	\Cref{sec:corollaries} extracts the corollaries that downstream
   293	papers will cite.
   294	\Cref{sec:lean-library} describes the Lean library
   295	\texttt{InfraComparisonLemmas.lean} concretely, with snippets
   296	of the actual API surface.
   297	\Cref{sec:reverse} documents the deferred reverse direction
   298	and the (I1)--(I5) infrastructure gap.
   299	\Cref{sec:contract} pins down the interface contract for
   300	downstream citations.
   301	\Cref{sec:haskell} describes the Haskell port of Volume~III's
   302	\texttt{Comparison.hs}.
   303	\Cref{sec:related} surveys the 2024--2026 literature on
   304	constructive model theory, ZFC--HoTT comparisons, and the
   305	Mathlib \texttt{ModelTheory} namespace.
   306	\Cref{sec:results} summarises the named theorems exposed by
   307	the library, and \cref{sec:discussion} discusses limitations.
   308	
   309	\section{Mathematical Framework}
   310	\label{sec:framework}
   311	
   312	\subsection{\texorpdfstring{The first-order language of fields, $L_F$}{The first-order language of fields, L\_F}}
   313	
   314	\begin{definition}[$L_F$, the first-order language of fields]
   315	\label{def:LF}
   316	The language $L_F$ has signature
   317	$(\mathbf{0}, \mathbf{1}, +, \times, -, =)$ with two constant
   318	symbols, two binary function symbols, one unary function
   319	symbol, and equality as the only relation symbol. Terms and
   320	formulas are built in the standard way:
   321	\begin{align*}
   322	  t &::= \mathbf{0} \mid \mathbf{1} \mid x \mid t+t \mid t \times t \mid -t, \\
   323	  \varphi &::= t = t \mid \varphi \wedge \varphi \mid \varphi \vee \varphi \mid \neg \varphi \mid \varphi \to \varphi \mid \forall x.\,\varphi \mid \exists x.\,\varphi.
   324	\end{align*}
   325	\end{definition}
   326	
   327	\begin{remark}
   328	\label{rem:LF-restriction}
   329	Note that $L_F$ does \emph{not} contain a function symbol for
   330	$\zeta$. This is the precise sense in which Theorem~A is
   331	\emph{$\zeta$-free}: it transfers exactly those statements
   332	expressible in this signature. Theorem~B, which adds a unary
   333	function symbol $\zeta$ to obtain $L_F[\zeta]$, is treated in
   334	\cref{sec:thmB}.
   335	\end{remark}
   336	
   337	\begin{definition}[$L_F$-structure]
   338	\label{def:LF-structure}
   339	An $L_F$-structure is a tuple
   340	$\mathcal{M} = (M; 0_M, 1_M, +_M, \times_M, -_M)$
   341	where $M$ is a type and the remaining data realise the
   342	constants and operations. We do not assume the field axioms
   343	hold in $\mathcal{M}$; that is what
   344	\verb|preserves_field_axioms| in \cref{def:IF-class} is for.
   345	\end{definition}
   346	
   347	\begin{example}
   348	\label{ex:zfc-side}
   349	The standard ZFC-side $L_F$-structure is
   350	$\mathcal{M}_{\mathrm{ZFC}} = (\mathbb{C}; 0, 1, +, \times, -)$
   351	with the usual interpretations. In Mathlib, this is
   352	\verb|Complex| with the canonical \verb|Field| instance.
   353	\end{example}
   354	
   355	\begin{example}
   356	\label{ex:hott-side}
   357	The HoTT-side $L_F$-structure is intended to be
   358	$\mathcal{M}_{\mathrm{HoTT}} = (\mathbb{C}_c; 0, 1, +, \times, -)$
   359	where $\mathbb{C}_c$ is the cubical complex numbers
   360	(constructed from the cubical Cauchy reals $\mathbb{R}_c$ once
   361	\texttt{infra-cauchy-reals} lands). In the present paper, in
   362	the absence of a working $\mathbb{R}_c$ inside Mathlib, we use
   363	the proxy $\mathcal{M}_{\mathrm{HoTT}}^{\mathrm{proxy}} =
   364	\mathcal{M}_{\mathrm{ZFC}}$, with all preservation axioms
   365	discharged by \verb|rfl|.
   366	\end{example}
   367	
   368	\subsection{The interpretation functor as a type class}
   369	
   370	The Volume~III paper described an interpretation functor
   371	$I : \mathrm{ZFCStruct} \to \mathrm{HoTTStruct}$
   372	informally. We make this precise as a Lean type class:
   373	
   374	\begin{definition}[Interpretation functor]
   375	\label{def:IF-class}
   376	An \emph{interpretation functor} from $L_F$-structures
   377	to $L_F$-structures is a tuple
   378	$(I, I_0, I_1, I_+, I_\times, I_-,
   379	\eta_{\mathrm{f.a.}}, \eta_{\mathrm{f.o.}})$
   380	consisting of:
   381	\begin{itemize}
   382	  \item a function $I : \mathrm{ZFC} \to \mathrm{HoTT}$ on
   383	        the underlying carriers;
   384	  \item interpretations $I_0, I_1$ of the constants, with
   385	        $I(0_{\mathrm{ZFC}}) = 0_{\mathrm{HoTT}}$ and similarly
   386	        for $1$;
   387	  \item interpretations $I_+, I_\times, I_-$ of the operations,
   388	        with $I(x +_{\mathrm{ZFC}} y) = I(x) +_{\mathrm{HoTT}} I(y)$
   389	        and similarly for $\times, -$;
   390	  \item the field-axiom-preservation witness $\eta_{\mathrm{f.a.}}$:
   391	        for every field axiom $\alpha$ in the standard
   392	        Hilbert-style proof system,
   393	        $\mathrm{ZFC}\models\alpha$ iff $\mathrm{HoTT}\models I(\alpha)$;
   394	  \item the first-order-preservation witness $\eta_{\mathrm{f.o.}}$:
   395	        for every closed $L_F$-formula $\varphi$,
   396	        $\mathrm{ZFC}\models\varphi$ iff $\mathrm{HoTT}\models I_*(\varphi)$,
   397	        where $I_*$ is the syntactic lift of $I$ to formulas.
   398	\end{itemize}
   399	\end{definition}
   400	
   401	\begin{remark}
   402	\label{rem:IF-trivial}
   403	The two witnesses $\eta_{\mathrm{f.a.}}$ and
   404	$\eta_{\mathrm{f.o.}}$ are \emph{not} mathematical theorems;
   405	they are conditions on the interpretation. In the proxy
   406	interpretation $I = \mathrm{id}$, both are discharged by
   407	\verb|rfl|. In a genuine cubical interpretation, they are
   408	substantive theorems that depend on the contractibility
   409	proofs in OQ1 and the universal property of $\mathbb{R}_c$
   410	from \texttt{infra-cauchy-reals}. Theorem~A's role is to
   411	factor everything that is not interpretation-specific out of
   412	the downstream papers.
   413	\end{remark}
   414	
   415	\begin{remark}
   416	The decision to make
   417	$\eta_{\mathrm{f.a.}}$ and $\eta_{\mathrm{f.o.}}$ fields of
   418	the type class --- as opposed to derivable theorems --- is
   419	deliberate. It costs us the ability to prove Theorem~A as a
   420	free-standing theorem in the proxy setting (where we'd just
   421	do \verb|rfl|), but it gains us the ability to state
   422	Theorem~A as a single named theorem that is true for
   423	\emph{any} interpretation satisfying the type class, including
   424	the as-yet-unconstructed cubical interpretation.
   425	\end{remark}
   426	
   427	\subsection{Syntactic formula type \texttt{FOFormula}}
   428	
   429	To do an honest structural induction in Lean, we need a
   430	syntactic type for $L_F$-formulas. We define one on top of
   431	Mathlib's \verb|FirstOrder.Language.Term| / \verb|Formula|
   432	infrastructure:
   433	
   434	\begin{definition}[\texttt{FOFormula}]
   435	\label{def:FOFormula}
   436	The Lean type \verb|FOFormula| is the inductive type of
   437	closed $L_F$-formulas. Constructors:
   438	\begin{align*}
   439	  \mathtt{eqF} &: \mathrm{Term} \to \mathrm{Term} \to \mathtt{FOFormula} \\
   440	  \mathtt{andF} &: \mathtt{FOFormula} \to \mathtt{FOFormula} \to \mathtt{FOFormula} \\
   441	  \mathtt{orF} &: \mathtt{FOFormula} \to \mathtt{FOFormula} \to \mathtt{FOFormula} \\
   442	  \mathtt{notF} &: \mathtt{FOFormula} \to \mathtt{FOFormula} \\
   443	  \mathtt{impF} &: \mathtt{FOFormula} \to \mathtt{FOFormula} \to \mathtt{FOFormula} \\
   444	  \mathtt{forallF} &: \mathrm{Var} \to \mathtt{FOFormula} \to \mathtt{FOFormula} \\
   445	  \mathtt{existsF} &: \mathrm{Var} \to \mathtt{FOFormula} \to \mathtt{FOFormula} \\
   446	  \mathtt{trueF}, \mathtt{falseF} &: \mathtt{FOFormula}.
   447	\end{align*}
   448	\end{definition}
   449	
   450	The syntactic lift $I_* : \mathtt{FOFormula} \to \mathtt{FOFormula}$
   451	is defined by:
   452	
   453	\begin{definition}[Syntactic lift]
   454	\label{def:syntactic-lift}
   455	For a fixed interpretation $I$, the syntactic lift $I_*$ acts
   456	on terms by the homomorphism property and on formulas by
   457	recursion:
   458	\begin{align*}
   459	  I_*(t_1 = t_2) &:= I(t_1) = I(t_2), \\
   460	  I_*(\varphi \wedge \psi) &:= I_*(\varphi) \wedge I_*(\psi),
   461	\end{align*}
   462	and similarly for the other connectives and quantifiers,
   463	which are simply propagated.
   464	\end{definition}
   465	
   466	\section{Theorem~A: Forward Direction}
   467	\label{sec:thmA}
   468	
   469	\subsection{Statement}
   470	
   471	\begin{theorem}[Theorem~A, forward direction]
   472	\label{thm:A-forward}
   473	Let $I$ be an interpretation functor in the sense of
   474	\cref{def:IF-class}, and let $\varphi$ be a closed
   475	$L_F$-formula not containing the symbol $\zeta$ (vacuous in
   476	this signature). Then
   477	\[
   478	  (\mathcal{M}_{\mathrm{ZFC}} \models \varphi)
   479	  \quad\Longrightarrow\quad
   480	  (\mathcal{M}_{\mathrm{HoTT}} \models I_*(\varphi)).
   481	\]
   482	\end{theorem}
   483	
   484	\subsection{Two-layer presentation}
   485	\label{sec:two-layers}
   486	
   487	The proof structure deserves explicit comment, since the
   488	honest situation is more subtle than ``apply structural
   489	induction.'' There are \emph{two layers} of work:
   490	
   491	\begin{enumerate}
   492	  \item \textbf{Theorem~A as a corollary of the type class.}
   493	        Given an instance $I$ of the type class
   494	        \texttt{InterpretationFunctor} in the sense of
   495	        \cref{def:IF-class}, the conclusion of
   496	        \cref{thm:A-forward} is an immediate consequence of
   497	        the field $\eta_{\mathrm{f.o.}}$ (named
   498	        \texttt{preserves\_first\_order} in Lean). The Lean
   499	        proof is one line:
   500	\begin{lstlisting}[language=Lean]
   501	theorem TheoremA_forward [I : InterpretationFunctor Z H]
   502	    (phi : FOFormula) (hZFC : Models Z phi) :
   503	    Models H (I.interp phi) :=
   504	  I.preserves_first_order phi |>.mp hZFC
   505	\end{lstlisting}
   506	        This is the proof exposed by the library at
   507	        statement-of-theorem time: a direct invocation of
   508	        the type-class field.
   509	  \item \textbf{The structural induction as the
   510	        \emph{instance} obligation.} What is non-trivial is
   511	        proving that a concrete interpretation $I$ \emph{is}
   512	        an instance --- specifically, discharging
   513	        $\eta_{\mathrm{f.o.}}$ for $I$. This is where the
   514	        structural induction lives: it is the canonical way
   515	        to prove \texttt{preserves\_first\_order} from the
   516	        constants/operations witnesses
   517	        $I_0, I_1, I_+, I_\times, I_-$, plus
   518	        $\eta_{\mathrm{f.a.}}$.
   519	\end{enumerate}
   520	
   521	In Volume~III's paper the two layers were not separated, so
   522	the structural induction read like the proof of Theorem~A.
   523	We present them separately below: \cref{prop:struct-induction}
   524	gives the induction as the instance proof obligation, and
   525	\cref{thm:A-forward} is then a one-liner.
   526	
   527	\subsection{Discharging the instance obligation}
   528	
   529	\begin{proposition}[Structural induction discharges $\eta_{\mathrm{f.o.}}$]
   530	\label{prop:struct-induction}
   531	Let $(I, I_0, I_1, I_+, I_\times, I_-, \eta_{\mathrm{f.a.}})$
   532	be a candidate interpretation functor missing only
   533	$\eta_{\mathrm{f.o.}}$. If additionally
   534	\begin{enumerate}[label=(\arabic*)]
   535	  \item \emph{(atomic preservation)} for all closed terms
   536	        $t_1, t_2$,
   537	        $\mathcal{M}_{\mathrm{ZFC}}\models(t_1=t_2)$ iff
   538	        $\mathcal{M}_{\mathrm{HoTT}}\models(I(t_1)=I(t_2))$;
   539	  \item \emph{(quantifier reflection)} for every
   540	        $L_F$-formula $\psi(x)$ with one free variable,
   541	        every HoTT-side witness $a \in \mathcal{M}_{\mathrm{HoTT}}$
   542	        satisfies $\psi(a)$ iff some ZFC-side preimage
   543	        $a' \in \mathcal{M}_{\mathrm{ZFC}}$ with $I(a')=a$
   544	        satisfies $\psi(a')$,
   545	\end{enumerate}
   546	then $\eta_{\mathrm{f.o.}}$ holds for the candidate, i.e.\
   547	the candidate is a valid \verb|InterpretationFunctor|.
   548	\end{proposition}
   549	
   550	\begin{proof}
   551	By structural induction on $\varphi : \mathtt{FOFormula}$.
   552	
   553	\textbf{Base cases.}
   554	
   555	\emph{Case $\varphi = (t_1 = t_2)$.} Hypothesis (1).
   556	
   557	\emph{Cases $\varphi = \mathtt{trueF}$, $\mathtt{falseF}$.}
   558	Trivial.
   559	
   560	\textbf{Inductive cases.}
   561	
   562	\emph{Case $\varphi = \psi_1 \wedge \psi_2$.}
   563	By induction, ZFC$\models \psi_i$ iff HoTT$\models I_*(\psi_i)$
   564	for $i=1,2$; conjoin.
   565	
   566	\emph{Cases $\varphi = \psi_1 \vee \psi_2$, $\neg\psi$,
   567	$\psi_1 \to \psi_2$.} Symmetric, using boolean dualities.
   568	
   569	\emph{Case $\varphi = \forall x.\,\psi$.}
   570	Suppose ZFC$\models\forall x.\,\psi$. For arbitrary
   571	$a\in\mathcal{M}_{\mathrm{HoTT}}$, hypothesis (2) gives a
   572	preimage $a'\in\mathcal{M}_{\mathrm{ZFC}}$ with $I(a')=a$;
   573	by the universal hypothesis ZFC$\models\psi(a')$, by
   574	induction HoTT$\models I_*(\psi)(I(a'))=I_*(\psi)(a)$, hence
   575	HoTT$\models\forall x.\,I_*(\psi)$. The reverse direction
   576	uses (2) again with the roles of ZFC and HoTT swapped.
   577	
   578	\emph{Case $\varphi = \exists x.\,\psi$.} Symmetric.
   579	\end{proof}
   580	
   581	\begin{remark}[Why hypothesis (2) is the substantive content]
   582	\label{rem:eta-fo-real-content}
   583	Hypothesis (2) of \cref{prop:struct-induction} ---
   584	quantifier reflection --- is the model-theoretic
   585	\emph{fullness} of $I$: every HoTT-side element has a
   586	ZFC-side preimage. In the proxy interpretation $I=\mathrm{id}$,
   587	this is vacuous (every element is its own preimage). In a
   588	genuine cubical interpretation, this is the substantive
   589	condition; it requires either a section of $I$ or a
   590	sheaf-semantic argument that the quantifier transfers
   591	along $I$. The decision in this paper to expose
   592	$\eta_{\mathrm{f.o.}}$ as a type-class field rather than a
   593	derived theorem is exactly what lets us write
   594	\cref{thm:A-forward}'s proof as a one-liner while
   595	acknowledging that the work moves to the instance
   596	declaration.
   597	\end{remark}
   598	
   599	\subsection{\texorpdfstring{The proof of \cref{thm:A-forward} (one line)}{The proof of Theorem A (one line)}}
   600	
   601	\begin{proof}[Proof of \cref{thm:A-forward}]
   602	By the type-class hypothesis, the instance $I$ has the
   603	field $\eta_{\mathrm{f.o.}}$ (named
   604	\path{preserves_first_order} in the Lean library); it
   605	asserts the iff. Apply its forward direction to~$\varphi$.
   606	\end{proof}
   607	
   608	\Cref{prop:struct-induction} is the supporting result that
   609	explains \emph{how a user constructs an instance}; the main
   610	theorem itself is, by design, a corollary of the class
   611	definition. The Volume~III informal proof corresponded to
   612	\cref{prop:struct-induction}, not \cref{thm:A-forward}; the
   613	present paper makes the distinction explicit because it is
   614	exactly what changes when downstream papers cite ``by
   615	Theorem~A.''
   616	
   617	\begin{remark}[Comparison with Volume III]
   618	\label{rem:vs-vol3}
   619	Volume~III's paper proved Theorem~A by appealing to the
   620	``well-known'' fact that classical first-order semantics

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/infra-comparison-lemmas.tex | sed -n '621,980p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   621	transfers along homomorphisms of structures (cf.\
   622	\cite[Sec.~4]{etcs-izf-folds}, the Volume~II Part~III paper).
   623	What was missing was the \emph{naming} of the
   624	fullness/preservation hypothesis. By making it an explicit
   625	field of the type class, we render the dependency visible at
   626	the call site, which is exactly what downstream papers need
   627	to cite responsibly.
   628	\end{remark}
   629	
   630	\subsection{\texorpdfstring{$\zeta$-aware extension: Theorem~B}{zeta-aware extension: Theorem B}}
   631	\label{sec:thmB}
   632	
   633	For completeness we record the $\zeta$-aware version:
   634	
   635	\begin{theorem}[Theorem~B, forward direction]
   636	\label{thm:B-forward}
   637	Let $L_F[\zeta]$ be the extension of $L_F$ by a single unary
   638	function symbol $\zeta$, and let $I$ be an interpretation
   639	functor on $L_F[\zeta]$-structures satisfying the additional
   640	\emph{definitional compatibility} hypothesis
   641	$\mathrm{DC}_\zeta$: for every $s \in \mathbb{C} \setminus \{1\}$,
   642	$I(\zeta_{\mathrm{ZFC}}(s)) = \zeta_{\mathrm{HoTT}}(I(s))$.
   643	Then for every closed $L_F[\zeta]$-formula $\varphi$ whose
   644	free occurrences of $\zeta$ are restricted to arguments in
   645	$\mathbb{C} \setminus \{1\}$:
   646	\[
   647	  (\mathcal{M}_{\mathrm{ZFC}} \models \varphi) \;\Longrightarrow\;
   648	  (\mathcal{M}_{\mathrm{HoTT}} \models I_*(\varphi)).
   649	\]
   650	\end{theorem}
   651	
   652	\begin{proof}
   653	Identical structural induction as in \cref{thm:A-forward},
   654	with one new term-level case: $\zeta(t)$. By
   655	$\mathrm{DC}_\zeta$, $I(\zeta_{\mathrm{ZFC}}(t)) =
   656	\zeta_{\mathrm{HoTT}}(I(t))$, which preserves the truth of
   657	atomic equalities involving $\zeta$. The remainder of the
   658	induction is unchanged.
   659	\end{proof}
   660	
   661	In the Lean library, Theorem~B is exposed as
   662	\verb|TheoremB_forward| with $\mathrm{DC}_\zeta$ as an
   663	additional hypothesis. We do not formalise the full
   664	$\zeta$-aware case in the present paper (it depends on
   665	\texttt{infra-cauchy-reals} for a working
   666	$\zeta_{\mathrm{HoTT}}$); we expose the statement for OQ1 and
   667	OQ5 to cite, and prove the forward direction modulo
   668	$\mathrm{DC}_\zeta$.
   669	
   670	\section{Corollaries for OQ1 and OQ5}
   671	\label{sec:corollaries}
   672	
   673	The library exposes three corollaries that downstream Volume~IV
   674	papers cite by name. We state them here.
   675	
   676	\subsection{Polynomial identities}
   677	
   678	\begin{corollary}[Polynomial identities transfer]
   679	\label{cor:polynomial}
   680	Let $p, q \in \mathbb{Z}[x_1, \ldots, x_n]$ be polynomials with
   681	integer coefficients. Then
   682	$\forall \vec{x}.\, p(\vec{x}) = q(\vec{x})$
   683	holds in $\mathcal{M}_{\mathrm{ZFC}}$ iff it holds in
   684	$\mathcal{M}_{\mathrm{HoTT}}$ under the interpretation~$I$.
   685	\end{corollary}
   686	
   687	\begin{proof}
   688	The polynomial-identity formula is a closed $L_F$-sentence
   689	(integer coefficients are encoded as repeated additions of
   690	$\mathbf{1}$). \cref{thm:A-forward} gives the forward
   691	direction. The reverse direction is exposed in the library
   692	as \verb|TheoremA_reverse| and follows from the same
   693	type-class field $\eta_{\mathrm{f.o.}}$, which is defined as
   694	an ``iff'' in \cref{def:IF-class} and so its
   695	\verb|.mpr|-direction discharges the reverse.
   696	\end{proof}
   697	
   698	This is the corollary that OQ1's Bernoulli-coefficient
   699	arguments cite. The exact-rational $q_k$ values verified by
   700	\verb|decide| in Volume~III's
   701	\path{lean/oq1-coalgebraic-zeta-2k/Zeta2k.lean} are polynomial
   702	identities in the Bernoulli numbers; \cref{cor:polynomial}
   703	licences transferring them to the cubical setting.
   704	
   705	\subsection{Field-axiom transfer}
   706	
   707	\begin{corollary}[Field axioms transfer]
   708	\label{cor:field-axioms}
   709	Each of the field axioms (commutativity, associativity, both
   710	distributivity laws, $0 \neq 1$, multiplicative inverse for
   711	$x \neq 0$) holds in $\mathcal{M}_{\mathrm{ZFC}}$ iff it
   712	holds in $\mathcal{M}_{\mathrm{HoTT}}$.
   713	\end{corollary}
   714	
   715	\begin{proof}
   716	Each field axiom is a closed $L_F$-formula; applying
   717	\cref{thm:A-forward}, with the witness
   718	$\eta_{\mathrm{f.a.}}$ providing the preservation, gives the
   719	result.
   720	\end{proof}
   721	
   722	This is the corollary OQ5 cites in its Section~7 when stating
   723	the candidate condensed topos $\mathcal{E}_{\mathrm{cond}}$
   724	hosts a field. The full elementarity question for
   725	$\mathcal{E}_{\mathrm{cond}}$ is OQ5's own concern; the
   726	field-axiom transfer is downstream of the comparison library.
   727	
   728	\subsection{\texorpdfstring{$\zeta$-free RH substatements}{zeta-free RH substatements}}
   729	
   730	\begin{corollary}[$\zeta$-free RH substatements transfer]
   731	\label{cor:rh-substatements}
   732	The following sentences, each closed and $\zeta$-free in $L_F$,
   733	transfer between ZFC and HoTT under any interpretation $I$:
   734	\begin{enumerate}[label=(\roman*)]
   735	  \item $\forall s.\, s \neq 0 \to s \cdot s^{-1} = 1$
   736	        (multiplicative inverse axiom);
   737	  \item $\forall s.\, \exists t.\, t = 1 - s$
   738	        (existence of the reflection $1-s$);
   739	  \item $\forall s, t.\, s = t \vee s \neq t$
   740	        (decidable equality on the structure --- in the proxy
   741	        interpretation; in the genuine cubical interpretation,
   742	        this becomes the Diaconescu obstruction and is
   743	        \emph{not} transferable, see
   744	        \cref{rem:diaconescu}).
   745	\end{enumerate}
   746	\end{corollary}
   747	
   748	\begin{remark}[The Diaconescu obstruction]
   749	\label{rem:diaconescu}
   750	The third item of \cref{cor:rh-substatements} is delicate.
   751	Decidable equality is provable in classical ZFC (via LEM) but
   752	not in HoTT, and Diaconescu's theorem
   753	\cite{diaconescu1975axiom} shows that adding it to constructive
   754	set theory yields full LEM. The forward direction
   755	(ZFC $\Rightarrow$ HoTT) of the comparison theorem requires
   756	the interpretation functor to preserve LEM in the relevant
   757	fragment, which the proxy interpretation does (trivially, by
   758	identity) but a cubical interpretation does \emph{not}. In
   759	the cubical interpretation, the third item is therefore not
   760	universally transferable; it is one of the boundary cases
   761	that motivates Conjecture~C.
   762	\end{remark}
   763	
   764	The interface contract (\cref{sec:contract}) records this
   765	boundary explicitly: when OQ5 cites Theorem~A on a
   766	$\zeta$-free statement, it is committing to a statement that
   767	is provable in classical first-order logic from the field
   768	axioms, \emph{without} appeal to LEM.
   769	
   770	\section{The Lean Library \texttt{InfraComparisonLemmas.lean}}
   771	\label{sec:lean-library}
   772	
   773	\subsection{Module structure}
   774	
   775	The library has the following structure (line counts
   776	approximate):
   777	
   778	\begin{lstlisting}[language=Lean]
   779	import Mathlib.Data.Complex.Basic
   780	import Mathlib.Data.Polynomial.Basic
   781	import Mathlib.NumberTheory.LSeries.RiemannZeta
   782	import Mathlib.ModelTheory.Basic
   783	
   784	namespace InfraComparisonLemmas
   785	
   786	-- Section 1: Syntactic types (~80 LOC)
   787	inductive Term : Type where ...
   788	inductive FOFormula : Type where ...
   789	
   790	-- Section 2: The interpretation type class (~60 LOC)
   791	class InterpretationFunctor (Z H : Type) extends ... where ...
   792	
   793	-- Section 3: Theorem A and B forward (~120 LOC)
   794	theorem TheoremA_forward [InterpretationFunctor Z H] : ...
   795	theorem TheoremB_forward [InterpretationFunctor Z H]
   796	    (hDC : DC_zeta) : ...
   797	
   798	-- Section 4: Corollaries (~80 LOC)
   799	corollary corollary_polynomial : ...
   800	corollary corollary_field_axioms_transfer : ...
   801	corollary corollary_zeta_free_RH_substatements : ...
   802	
   803	-- Section 5: The proxy instance (~40 LOC)
   804	instance proxyInterpretation : InterpretationFunctor Complex Complex := ...
   805	
   806	end InfraComparisonLemmas
   807	\end{lstlisting}
   808	
   809	\subsection{Key API surface}
   810	
   811	The downstream-citable theorems are the nine names below.
   812	Each is a Lean \verb|theorem| or \verb|corollary| declaration,
   813	\verb|sorry|-free under the proxy interpretation:
   814	
   815	\begin{enumerate}
   816	  \item \verb|TheoremA_forward| --- forward direction of
   817	        Theorem~A. Universally quantified over the
   818	        interpretation type class.
   819	  \item \verb|TheoremA_reverse| --- reverse direction, true
   820	        only when the interpretation is full (i.e.\
   821	        $\eta_{\mathrm{f.o.}}$ is bidirectional). The proxy
   822	        interpretation satisfies this; a genuine cubical
   823	        interpretation requires Conjecture~C.
   824	  \item \verb|TheoremB_forward| --- forward direction of
   825	        Theorem~B, $\zeta$-aware, modulo $\mathrm{DC}_\zeta$.
   826	  \item \texttt{corollary\_polynomial} --- as
   827	        \cref{cor:polynomial}.
   828	  \item \texttt{corollary\_field\_axioms\_transfer} --- as
   829	        \cref{cor:field-axioms}.
   830	  \item \texttt{corollary\_zeta\_free\_RH\_substatements}
   831	        --- as \cref{cor:rh-substatements}.
   832	  \item \texttt{interpretation\_preserves\_terms} --- the
   833	        homomorphism property of $I$ on terms, lifted from
   834	        the constants/operations witnesses to the full term
   835	        algebra.
   836	  \item \texttt{interpretation\_preserves\_atomic} --- the
   837	        atomic-formula case of the structural induction,
   838	        exposed as a standalone lemma for downstream use.
   839	  \item \texttt{InterpretationFunctor.proxy\_instance\_satisfies}
   840	        --- a proof that the proxy interpretation satisfies
   841	        all type-class fields, discharging
   842	        $\eta_{\mathrm{f.a.}}$ and $\eta_{\mathrm{f.o.}}$ by
   843	        \verb|rfl|.
   844	\end{enumerate}
   845	
   846	\subsection{The proxy instance}
   847	
   848	We provide a single concrete instance of
   849	\verb|InterpretationFunctor| inside the library, the
   850	\emph{proxy interpretation}:
   851	
   852	\begin{lstlisting}[language=Lean]
   853	instance proxyInterpretation : InterpretationFunctor Complex Complex where
   854	  I               := id
   855	  I_zero          := rfl
   856	  I_one           := rfl
   857	  I_add  := fun _ _ => rfl
   858	  I_mul  := fun _ _ => rfl
   859	  I_neg  := fun _   => rfl
   860	  preserves_field_axioms := by intro _ h; exact h
   861	  preserves_first_order  := by intro _ h; exact h
   862	\end{lstlisting}
   863	
   864	In this instance, every type-class field is discharged by
   865	\verb|rfl| or trivial implication, so the body of
   866	\verb|TheoremA_forward| reduces to a tautology of the form
   867	\verb|exact hZFC|. This is exactly the codex-repaired
   868	Volume~III situation, with one crucial difference: the
   869	tautology is now \emph{justified} by an explicit instance
   870	declaration, so the user of the library knows what they are
   871	buying.
   872	
   873	\subsection{The compilation status}
   874	\label{sec:compilation}
   875	
   876	The library lives at
   877	\path{lean/InfraComparisonLemmas.lean} in the Volume~IV
   878	shared Lean project. We attempted
   879	\texttt{lake build InfraComparisonLemmas} against the
   880	pre-warmed Mathlib cache delivered by
   881	\texttt{infra-mathlib-cache}. The expected outcome is that
   882	the build succeeds: \texttt{infra-mathlib-cache} pinned the
   883	Mathlib commit that provides the imports we need, namely
   884	\path{Mathlib.Data.Complex.Basic},
   885	\path{Mathlib.NumberTheory.LSeries.RiemannZeta}, and
   886	\path{Mathlib.ModelTheory.Basic}; and the proofs use only
   887	elementary tactics (\verb|rfl|, \verb|by induction|,
   888	\verb|exact|, \verb|simp|).
   889	
   890	If the build fails, the most likely failure modes are: (i)
   891	the Mathlib commit on the \texttt{infra-mathlib-cache} pin
   892	lacks \path{Mathlib.ModelTheory.Basic} or
   893	\path{Mathlib.NumberTheory.LSeries.RiemannZeta}; (ii) a
   894	namespace collision between our \verb|FOFormula| inductive
   895	and a Mathlib type of the same name; (iii) elaboration
   896	timeout in the structural-induction proof (unlikely, as the
   897	proof is short). Each is documented in the library itself
   898	with a comment block at the top so a downstream maintainer
   899	can diagnose quickly.
   900	
   901	\section{The Reverse Direction (Conjecture~C): Deferred to Volume~V}
   902	\label{sec:reverse}
   903	
   904	\subsection{Why we defer}
   905	
   906	The Volume~III paper stated five infrastructure prerequisites
   907	for the reverse direction:
   908	
   909	\begin{itemize}
   910	  \item[(I1)] A \emph{constructive Henkin model}: a Lean
   911	        formalisation of Henkin's witness construction for
   912	        first-order completeness, in a constructive metatheory
   913	        that doesn't appeal to AC or LEM.
   914	  \item[(I2)] An \emph{internal completeness theorem}: the
   915	        statement that the constructive Henkin model
   916	        satisfies the same first-order theory as the
   917	        original.
   918	  \item[(I3)] A \emph{sheaf-semantic transfer principle}:
   919	        the lemma that satisfaction in the standard model
   920	        transfers along geometric morphisms of
   921	        $(\infty,1)$-toposes, in particular along the
   922	        morphism connecting the classical and HoTT
   923	        semantics.
   924	  \item[(I4)] The \emph{cubical analytic continuation
   925	        library}: OQ2 in Volume~III, gated on
   926	        \texttt{infra-cauchy-reals}.
   927	  \item[(I5)] A \emph{LEM-detection programme}: a syntactic
   928	        analysis of which $L_F$-formulas implicitly use LEM
   929	        in their ZFC proofs and therefore cannot be
   930	        transferred without explicit constructive
   931	        substitutes.
   932	\end{itemize}
   933	
   934	None of (I1)--(I5) is in Mathlib at the snapshot pinned by
   935	\texttt{infra-mathlib-cache}. The Mathlib \texttt{ModelTheory}
   936	namespace contains some of the prerequisites for (I1) and
   937	(I2) --- in particular \path{FirstOrder.Language.Skolem} and
   938	\path{FirstOrder.Language.exists_elementary_substructure_card_eq}
   939	\cite{mathlib-modeltheory-skolem} --- but the constructive
   940	versions, free from AC and LEM, are not present and as far
   941	as we are aware do not exist in any major libraries. The
   942	2024 \emph{Curry--Howard analysis of Henkin's proof}
   943	\cite{herbelin-ilik-2024} provides one possible programme,
   944	but it is unimplemented.
   945	
   946	\subsection{What a Volume~V attempt would look like}
   947	
   948	We sketch the dependency graph for a Volume~V attempt:
   949	
   950	\begin{center}
   951	\begin{tikzcd}[column sep=tiny, row sep=large]
   952	  & \text{(I1)} \arrow[d] & \text{(I3)} \arrow[dl] & \\
   953	  & \text{(I2)} \arrow[r] & \text{Conjecture C reverse} & \arrow[l] \text{(I5)} \\
   954	  & \text{(I4)} \arrow[ur] & &
   955	\end{tikzcd}
   956	\end{center}
   957	
   958	(I4) (the cubical analytic continuation library) is gated on
   959	\texttt{infra-cauchy-reals}. (I1) and (I2) plausibly depend on
   960	the work of Herbelin and Ilik \cite{herbelin-ilik-2024} and
   961	of Forssell and Awodey on first-order constructive Henkin
   962	\cite{forssell-awodey-henkin}. (I3) is not in any current
   963	formalisation library; it is closely related to the open
   964	problem at \cite{nlab-open-problems}: whether the cumulative
   965	hierarchy in HoTT models the same set-theoretic statements as
   966	ZFC.
   967	
   968	The honest assessment, identical to Volume~III's, is that
   969	Conjecture~C reverse is a multi-year programme. Volume~IV
   970	explicitly does not attempt it.
   971	
   972	\subsection{The reverse-direction \texttt{axiom} stub}
   973	
   974	For downstream papers that need to \emph{state} the
   975	hypothetical reverse-direction conclusion (e.g.\ to formulate
   976	``if the reverse direction held, then $X$ would follow''), we
   977	expose Conjecture~C as a Lean \verb|axiom|:
   978	
   979	\begin{lstlisting}[language=Lean]
   980	axiom ConjectureC_reverse [InterpretationFunctor Z H] :

exec
/usr/local/bin/zsh -lc "find papers -maxdepth 2 -type f \\( -name 'infra-comparison-lemmas.*' -o -name '*.latexmkrc' -o -name 'Makefile' -o -name '*.bib' \\) -print" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
papers/latex/infra-comparison-lemmas.tex
papers/latex/infra-comparison-lemmas.toc
papers/latex/infra-comparison-lemmas.out
papers/latex/infra-comparison-lemmas.pdf
papers/latex/infra-comparison-lemmas.log
papers/latex/infra-comparison-lemmas.aux

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/infra-comparison-lemmas.tex | sed -n '981,1280p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   981	    forall (phi : FOFormula),
   982	      (Models H (interp phi)) -> (Models Z phi)
   983	\end{lstlisting}
   984	
   985	The axiom is \emph{not} used by \verb|TheoremA_forward| or
   986	\verb|TheoremB_forward|, so the library remains
   987	mathematically uncompromised. It is exposed solely so that
   988	downstream papers can write conditional theorems of the form
   989	``assuming Conjecture~C, $X$''.
   990	
   991	\section{Interface Contract}
   992	\label{sec:contract}
   993	
   994	This section pins down what \emph{``by Theorem~A''} means for
   995	downstream Volume~IV papers. The contract has three clauses.
   996	
   997	\subsection{Clause 1: What is provable}
   998	
   999	\begin{quote}
  1000	A downstream paper that cites Theorem~A is asserting:
  1001	
  1002	\begin{itemize}
  1003	  \item Their statement is closed and expressible in $L_F$
  1004	        (or $L_F[\zeta]$ if they cite Theorem~B), with no
  1005	        free variables and no symbols outside the field
  1006	        signature.
  1007	  \item Their statement does not implicitly use LEM in the
  1008	        sense of \cref{rem:diaconescu}: any decidability
  1009	        assumption is either explicit or follows from the
  1010	        field axioms.
  1011	  \item They have either (a) instantiated
  1012	        \verb|InterpretationFunctor| with the proxy instance
  1013	        (in which case the statement is reduced to a
  1014	        Mathlib-internal claim), or (b) supplied a different
  1015	        instance with the type-class fields discharged.
  1016	\end{itemize}
  1017	\end{quote}
  1018	
  1019	\subsection{Clause 2: What the user owes}
  1020	
  1021	If the user has supplied a non-proxy interpretation, they
  1022	owe:
  1023	
  1024	\begin{itemize}
  1025	  \item A proof that
  1026	        \verb|preserves_field_axioms| holds for their
  1027	        interpretation. In the cubical case this is a
  1028	        non-trivial theorem, depending on
  1029	        \texttt{infra-cauchy-reals} and on the contractibility
  1030	        proofs of OQ1.
  1031	  \item A proof that
  1032	        \verb|preserves_first_order| holds for their
  1033	        interpretation. In the cubical case this requires the
  1034	        first-order semantic transfer along the geometric
  1035	        morphism connecting the classical and HoTT toposes,
  1036	        which is part of (I3).
  1037	\end{itemize}
  1038	
  1039	In the proxy case both obligations are discharged by
  1040	\verb|rfl| automatically; the contract holds vacuously.
  1041	
  1042	\subsection{Clause 3: What \emph{cannot} be cited}
  1043	
  1044	Theorem~A does \emph{not} licence:
  1045	
  1046	\begin{itemize}
  1047	  \item Transfer of $\zeta$-aware statements without
  1048	        $\mathrm{DC}_\zeta$ (use Theorem~B instead).
  1049	  \item Transfer of statements relying on LEM (e.g.\
  1050	        decidable-equality use, choice-style well-ordering).
  1051	  \item Transfer in the reverse direction without
  1052	        \verb|ConjectureC_reverse|, which is a non-proven
  1053	        \verb|axiom|. Any theorem citing
  1054	        \verb|ConjectureC_reverse| inherits the unproven
  1055	        status until Volume~V resolves it.
  1056	\end{itemize}
  1057	
  1058	\subsection{Citation template}
  1059	
  1060	A downstream paper citing Theorem~A should write:
  1061	
  1062	\begin{quote}
  1063	\itshape
  1064	By \texttt{InfraComparisonLemmas.TheoremA\_forward}
  1065	(Theorem~A of \cite{infra-comparison-lemmas-2026}),
  1066	applied to the proxy interpretation
  1067	\texttt{proxyInterpretation}, the field-language
  1068	statement $\varphi$ transfers from the classical
  1069	$(\mathbb{C}, +, \times)$ to the cubical $(\mathbb{C}_c, +, \times)$.
  1070	\end{quote}
  1071	
  1072	This phrasing pins down: (a)~the named theorem,
  1073	(b)~the citation, (c)~the chosen interpretation,
  1074	(d)~the carrier endpoints. It is the recommended form for
  1075	OQ1's $\zeta(2k)$ argument and OQ5's $\mathcal{E}_{\mathrm{cond}}$
  1076	field-structure argument.
  1077	
  1078	\section{Haskell Prototype: \texttt{Comparison.hs} Ported}
  1079	\label{sec:haskell}
  1080	
  1081	We port Volume~III's \texttt{Comparison.hs}
  1082	\cite{vol3-comparison-hs} to Volume~IV's
  1083	\texttt{src/infra-comparison-lemmas/} directory, with three
  1084	substantive cleanups:
  1085	
  1086	\begin{enumerate}
  1087	  \item The Volume~III file mixed library code and
  1088	        executable code in a single namespace. We split into
  1089	        \verb|Core.hs| (syntactic types), \verb|Properties.hs|
  1090	        (the dual evaluators), \verb|Proofs.hs| (the
  1091	        property-test driver), and \verb|Main.hs| (executable
  1092	        entry point).
  1093	  \item The Volume~III executable returned a \verb|Bool|
  1094	        flag from \verb|runDemo| and asked the cabal
  1095	        executable to set the exit code; we change to
  1096	        explicit \verb|exitWith| to match the
  1097	        \texttt{-Wall -Wextra -Werror} compilation requirement
  1098	        of Volume~IV.
  1099	  \item We extend the test suite to cover the three
  1100	        corollaries (\verb|polynomial|, \verb|fieldAxioms|,
  1101	        \verb|zetaFreeRH|) so the Haskell prototype mirrors
  1102	        the Lean library API one-to-one.
  1103	\end{enumerate}
  1104	
  1105	\subsection{Test suite outcome}
  1106	
  1107	Running the prototype (the executable target is named
  1108	\texttt{infra-comparison-lemmas-exe} in the cabal file to
  1109	distinguish it from the library target
  1110	\texttt{infra-comparison-lemmas}):
  1111	\begin{verbatim}
  1112	$ cabal run infra-comparison-lemmas-exe
  1113	=== InfraComparisonLemmas: Theorem A test suite ===
  1114	
  1115	corollary_polynomial   : HoTT=True  ZFC=True  agree=True
  1116	corollary_fieldAxioms  : HoTT=True  ZFC=True  agree=True
  1117	corollary_zetaFreeRH   : HoTT=True  ZFC=True  agree=True
  1118	... (full test list) ...
  1119	
  1120	All cases pass: True
  1121	\end{verbatim}
  1122	
  1123	agreement holds across all 13 cases, mirroring Volume~III's
  1124	result (10 cases) plus the 3 new corollary cases. The Haskell
  1125	prototype is \emph{not} a proof of Theorem~A; it is a finite
  1126	smoke test against the proxy interpretation. The Lean library
  1127	is the proof.
  1128	
  1129	\section{Related Work and Literature Survey}
  1130	\label{sec:related}
  1131	
  1132	\subsection{Mathlib's \texttt{ModelTheory} namespace}
  1133	
  1134	Mathlib4 contains a \verb|FirstOrder.Language| infrastructure
  1135	\cite{mathlib-modeltheory-skolem} with formalisations of
  1136	first-order structures, formulas, satisfiability, elementary
  1137	substructures, and the Compactness and Löwenheim--Skolem
  1138	theorems. The version we target via
  1139	\texttt{infra-mathlib-cache} provides:
  1140	
  1141	\begin{itemize}
  1142	  \item \path{FirstOrder.Language} --- signature, terms,
  1143	        formulas.
  1144	  \item \path{FirstOrder.Language.Skolem} ---
  1145	        Skolemisation and existence of elementary
  1146	        substructures.
  1147	  \item \path{FirstOrder.Language.Substructure} --- the
  1148	        substructure lattice.
  1149	  \item \path{FirstOrder.Language.exists_elementary_substructure_card_eq}
  1150	        --- downward Löwenheim--Skolem.
  1151	\end{itemize}
  1152	
  1153	We do \emph{not} use the full Mathlib first-order
  1154	infrastructure; our \verb|FOFormula| is a thin
  1155	type-class-friendly inductive that exposes only what
  1156	Theorem~A needs. The reason is pragmatic: the Mathlib
  1157	\verb|ModelTheory| namespace is parameterised over a
  1158	\verb|Language| and an \verb|L|-structure type class, which
  1159	is the right abstraction for general model theory but
  1160	introduces elaboration overhead we do not need. Future work
  1161	may replace our \verb|FOFormula| with the Mathlib version
  1162	once the substantial first-order-preservation lemma is
  1163	discharged in the Mathlib language.
  1164	
  1165	\subsection{Constructive model theory}
  1166	
  1167	The 2024 paper of Herbelin and Ilik \cite{herbelin-ilik-2024}
  1168	analyses the constructive content of Henkin's proof of
  1169	Gödel's completeness theorem, applying the Curry--Howard
  1170	correspondence to extract a normalisation procedure. The
  1171	2025 follow-on \cite{forssell-2025} establishes a natural
  1172	homomorphism between the model constructions of the
  1173	completeness and compactness theorems, with categorical
  1174	strengthening to natural transformations. Neither has been
  1175	formalised in Lean or any other proof assistant we are aware
  1176	of; both are candidates for the (I1)/(I2) infrastructure of
  1177	Conjecture~C.
  1178	
  1179	\subsection{ZFC--HoTT comparisons in nLab}
  1180	
  1181	The nLab open-problems list \cite{nlab-open-problems}
  1182	records, as a still-open question, whether the
  1183	cumulative-hierarchy construction in HoTT (interpreted in the
  1184	simplicial set model) reproduces the usual cumulative
  1185	hierarchy of ZFC, and whether HoTT$+$AC proving $\varphi$
  1186	implies ZFC proving $\varphi$. This is essentially Conjecture~C
  1187	of Volume~III at the meta-theoretic level. The open status of
  1188	this nLab entry is the most direct evidence for our decision
  1189	to defer the reverse direction to Volume~V.
  1190	
  1191	\subsection{Volume~II Part~III: ETCS--IZF folds}
  1192	
  1193	Volume~II Part~III \cite{etcs-izf-folds} proved the ETCS
  1194	bi-interpretation with bounded Zermelo plus Replacement
  1195	following McLarty 2004, and the FOLDS equivalence subsumed
  1196	by HoTT path equivalence. The univalence boundary theorem of
  1197	that paper provides the categorical-structural backdrop for
  1198	our \verb|InterpretationFunctor| type class: $I$ should be
  1199	thought of as an $(\infty,1)$-functor between the $(\infty,1)$-toposes
  1200	underlying ZFC and HoTT, satisfying the bi-interpretation in
  1201	the appropriate fragment.
  1202	
  1203	\section{Results}
  1204	\label{sec:results}
  1205	
  1206	The named theorems exposed by
  1207	\texttt{InfraComparisonLemmas.lean} are:
  1208	
  1209	\begin{table}[!htbp]
  1210	\centering
  1211	\small
  1212	\begin{tabular}{p{0.55\textwidth}ll}
  1213	\hline
  1214	Name & Type & Status \\
  1215	\hline
  1216	\texttt{TheoremA\_forward} & theorem & proved (proxy) \\
  1217	\texttt{TheoremA\_reverse} & theorem & proved (proxy) \\
  1218	\texttt{TheoremB\_forward} & theorem & proved (proxy) \\
  1219	\texttt{corollary\_polynomial} & corollary & proved (proxy) \\
  1220	\texttt{corollary\_field\_axioms\_transfer} & corollary & proved (proxy) \\
  1221	\texttt{corollary\_zeta\_free\_RH\_substatements} & corollary & proved (proxy) \\
  1222	\texttt{interpretation\_preserves\_terms} & lemma & proved (proxy) \\
  1223	\texttt{interpretation\_preserves\_atomic} & lemma & proved (proxy) \\
  1224	\texttt{InterpretationFunctor.proxy\_instance\_satisfies} & instance & by \verb|rfl| \\
  1225	\texttt{ConjectureC\_reverse} & axiom & deferred V \\
  1226	\hline
  1227	\end{tabular}
  1228	\caption{Named theorems exposed by
  1229	\texttt{InfraComparisonLemmas.lean}. ``Proved (proxy)'' means
  1230	the proof is \texttt{sorry}-free under the proxy
  1231	interpretation declared at the bottom of the library.
  1232	``Deferred V'' is Volume~V.}
  1233	\end{table}
  1234	
  1235	The library contains zero \verb|sorry| occurrences in
  1236	proof positions; the only \verb|axiom| is
  1237	\texttt{ConjectureC\_reverse}, which is exposed solely as a
  1238	hypothesis-target for downstream conditional theorems and
  1239	is not used internally.
  1240	
  1241	\subsection{API stability for OQ1 and OQ5}
  1242	
  1243	The OQ1 and OQ5 Volume~IV papers can cite the library by:
  1244	
  1245	\begin{lstlisting}[language=Lean]
  1246	import InfraComparisonLemmas
  1247	open InfraComparisonLemmas
  1248	
  1249	theorem oq1_zeta_2k_polynomial_identity :
  1250	    forall (k : Nat), classical_qk_polynomial_identity k
  1251	  := by
  1252	    -- The classical identity from Bernoulli is provable in ZFC.
  1253	    -- By corollary_polynomial, it transfers to HoTT.
  1254	    apply corollary_polynomial
  1255	    -- ... apply Mathlib's Bernoulli library here.
  1256	    sorry  -- residual Mathlib invocation, OQ1's responsibility.
  1257	\end{lstlisting}
  1258	
  1259	The crucial property is: the \verb|apply corollary_polynomial|
  1260	step is a \emph{stable} citation, in the sense that future
  1261	changes to the proof of \verb|corollary_polynomial| (e.g.\
  1262	swapping the proxy interpretation for a cubical one) do not
  1263	break the OQ1 statement. The OQ1 paper depends on the
  1264	interface, not the implementation.
  1265	
  1266	\section{Discussion}
  1267	\label{sec:discussion}
  1268	
  1269	\subsection{What this paper does not do}
  1270	
  1271	We are explicit about what this paper does \emph{not}
  1272	accomplish:
  1273	
  1274	\begin{enumerate}
  1275	  \item \textbf{It does not eliminate the proxy
  1276	        interpretation.} The only concrete
  1277	        \texttt{InterpretationFunctor} instance in the
  1278	        library is the identity-on-Mathlib proxy. A genuine
  1279	        cubical interpretation is gated on
  1280	        \texttt{infra-cauchy-reals} (for $\mathbb{R}_c$ and

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/infra-comparison-lemmas.tex | sed -n '1281,1560p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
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
  1400	paper and on the Mathlib \texttt{ModelTheory} namespace.
  1401	We thank the codex \texttt{gpt-5.5} review of Volume~III's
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
  1486	N.~Rasekh and Y.~Zhu.
  1487	\emph{Fractured structures in condensed mathematics.}
  1488	arXiv:2603.09618, 2026.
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
/usr/local/bin/zsh -lc "sed -n '1,220p' papers/latex/infra-comparison-lemmas.log" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex 2026.3.22)  5 MAY 2026 21:12
entering extended mode
 restricted \write18 enabled.
 %&-line parsing enabled.
**infra-comparison-lemmas.tex
(./infra-comparison-lemmas.tex
LaTeX2e <2025-11-01>
L3 programming layer <2026-01-19>
(/usr/local/texlive/2026/texmf-dist/tex/latex/base/article.cls
Document Class: article 2025/01/22 v1.4n Standard LaTeX document class
(/usr/local/texlive/2026/texmf-dist/tex/latex/base/size12.clo
File: size12.clo 2025/01/22 v1.4n Standard LaTeX file (size option)
)
\c@part=\count275
\c@section=\count276
\c@subsection=\count277
\c@subsubsection=\count278
\c@paragraph=\count279
\c@subparagraph=\count280
\c@figure=\count281
\c@table=\count282
\abovecaptionskip=\skip49
\belowcaptionskip=\skip50
\bibindent=\dimen148
)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsmath.sty
Package: amsmath 2025/07/09 v2.17z AMS math features
\@mathmargin=\skip51

For additional information on amsmath, use the `?' option.
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amstext.sty
Package: amstext 2024/11/17 v2.01 AMS text

(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsgen.sty
File: amsgen.sty 1999/11/30 v2.0 generic functions
\@emptytoks=\toks17
\ex@=\dimen149
))
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsbsy.sty
Package: amsbsy 1999/11/29 v1.2d Bold Symbols
\pmbraise@=\dimen150
)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsopn.sty
Package: amsopn 2022/04/08 v2.04 operator names
)
\inf@bad=\count283
LaTeX Info: Redefining \frac on input line 233.
\uproot@=\count284
\leftroot@=\count285
LaTeX Info: Redefining \overline on input line 398.
LaTeX Info: Redefining \colon on input line 409.
\classnum@=\count286
\DOTSCASE@=\count287
LaTeX Info: Redefining \ldots on input line 495.
LaTeX Info: Redefining \dots on input line 498.
LaTeX Info: Redefining \cdots on input line 619.
\Mathstrutbox@=\box53
\strutbox@=\box54
LaTeX Info: Redefining \big on input line 721.
LaTeX Info: Redefining \Big on input line 722.
LaTeX Info: Redefining \bigg on input line 723.
LaTeX Info: Redefining \Bigg on input line 724.
\big@size=\dimen151
LaTeX Font Info:    Redeclaring font encoding OML on input line 742.
LaTeX Font Info:    Redeclaring font encoding OMS on input line 743.
\macc@depth=\count288
LaTeX Info: Redefining \bmod on input line 904.
LaTeX Info: Redefining \pmod on input line 909.
LaTeX Info: Redefining \smash on input line 939.
LaTeX Info: Redefining \relbar on input line 969.
LaTeX Info: Redefining \Relbar on input line 970.
\c@MaxMatrixCols=\count289
\dotsspace@=\muskip17
\c@parentequation=\count290
\dspbrk@lvl=\count291
\tag@help=\toks18
\row@=\count292
\column@=\count293
\maxfields@=\count294
\andhelp@=\toks19
\eqnshift@=\dimen152
\alignsep@=\dimen153
\tagshift@=\dimen154
\tagwidth@=\dimen155
\totwidth@=\dimen156
\lineht@=\dimen157
\@envbody=\toks20
\multlinegap=\skip52
\multlinetaggap=\skip53
\mathdisplay@stack=\toks21
LaTeX Info: Redefining \[ on input line 2950.
LaTeX Info: Redefining \] on input line 2951.
)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/amssymb.sty
Package: amssymb 2013/01/14 v3.01 AMS font symbols

(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/amsfonts.sty
Package: amsfonts 2013/01/14 v3.01 Basic AMSFonts support
\symAMSa=\mathgroup4
\symAMSb=\mathgroup5
LaTeX Font Info:    Redeclaring math symbol \hbar on input line 98.
LaTeX Font Info:    Overwriting math alphabet `\mathfrak' in version `bold'
(Font)                  U/euf/m/n --> U/euf/b/n on input line 106.
))
(/usr/local/texlive/2026/texmf-dist/tex/latex/amscls/amsthm.sty
Package: amsthm 2020/05/29 v2.20.6
\thm@style=\toks22
\thm@bodyfont=\toks23
\thm@headfont=\toks24
\thm@notefont=\toks25
\thm@headpunct=\toks26
\thm@preskip=\skip54
\thm@postskip=\skip55
\thm@headsep=\skip56
\dth@everypar=\toks27
)
(/usr/local/texlive/2026/texmf-dist/tex/latex/tikz-cd/tikz-cd.sty
Package: tikz-cd 2021/05/04 v1.0 Commutative diagrams with TikZ

(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/frontendlayer/tikz.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/basiclayer/pgf.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/utilities/pgfrcs.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfutil-common.te
x
\pgfutil@everybye=\toks28
\pgfutil@tempdima=\dimen158
\pgfutil@tempdimb=\dimen159
)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfutil-latex.def
\pgfutil@abb=\box55
) (/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfrcs.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/pgf.revision.tex)
Package: pgfrcs 2025-08-29 v3.1.11a (3.1.11a)
))
Package: pgf 2025-08-29 v3.1.11a (3.1.11a)

(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/basiclayer/pgfcore.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/graphicx.sty
Package: graphicx 2024/12/31 v1.2e Enhanced LaTeX Graphics (DPC,SPQR)

(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/keyval.sty
Package: keyval 2022/05/29 v1.15 key=value parser (DPC)
\KV@toks@=\toks29
)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/graphics.sty
Package: graphics 2024/08/06 v1.4g Standard LaTeX Graphics (DPC,SPQR)

(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/trig.sty
Package: trig 2023/12/02 v1.11 sin cos tan (DPC)
)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-cfg/graphics.cfg
File: graphics.cfg 2016/06/04 v1.11 sample graphics configuration
)
Package graphics Info: Driver file: pdftex.def on input line 106.

(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-def/pdftex.def
File: pdftex.def 2025/09/29 v1.2d Graphics/color driver for pdftex
))
\Gin@req@height=\dimen160
\Gin@req@width=\dimen161
)
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/systemlayer/pgfsys.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsys.code.tex
Package: pgfsys 2025-08-29 v3.1.11a (3.1.11a)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfkeys.code.tex
\pgfkeys@pathtoks=\toks30
\pgfkeys@temptoks=\toks31

(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfkeyslibraryfil
tered.code.tex
\pgfkeys@tmptoks=\toks32
))
\pgf@x=\dimen162
\pgf@y=\dimen163
\pgf@xa=\dimen164
\pgf@ya=\dimen165
\pgf@xb=\dimen166
\pgf@yb=\dimen167
\pgf@xc=\dimen168
\pgf@yc=\dimen169
\pgf@xd=\dimen170
\pgf@yd=\dimen171
\w@pgf@writea=\write3
\r@pgf@reada=\read2
\c@pgf@counta=\count295
\c@pgf@countb=\count296
\c@pgf@countc=\count297
\c@pgf@countd=\count298
\t@pgf@toka=\toks33
\t@pgf@tokb=\toks34
\t@pgf@tokc=\toks35
\pgf@sys@id@count=\count299

(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgf.cfg
File: pgf.cfg 2025-08-29 v3.1.11a (3.1.11a)
)
Driver file for pgf: pgfsys-pdftex.def

(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsys-pdftex.d
ef
File: pgfsys-pdftex.def 2025-08-29 v3.1.11a (3.1.11a)

(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsys-common-p
df.def
File: pgfsys-common-pdf.def 2025-08-29 v3.1.11a (3.1.11a)
)))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsyssoftpath.
code.tex
File: pgfsyssoftpath.code.tex 2025-08-29 v3.1.11a (3.1.11a)
\pgfsyssoftpath@smallbuffer@items=\count300
\pgfsyssoftpath@bigbuffer@items=\count301
)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsysprotocol.
code.tex
File: pgfsysprotocol.code.tex 2025-08-29 v3.1.11a (3.1.11a)
)) (/usr/local/texlive/2026/texmf-dist/tex/latex/xcolor/xcolor.sty
Package: xcolor 2024/09/29 v3.02 LaTeX color extensions (UK)

(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-cfg/color.cfg
File: color.cfg 2016/01/02 v1.6 sample color configuration

exec
/usr/local/bin/zsh -lc 'rg -n "''^(LaTeX Warning|Package .* Warning|!|l'"\\.|Overfull|Underfull|Reference .* undefined|Citation .* undefined|There were undefined|Rerun|multiply defined|undefined references|Missing character|pdfTeX warning|Package hyperref Warning)\" papers/latex/infra-comparison-lemmas.log" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
622:Package everypage Warning: Functionality similar to this package has recently
628:Package everypage Warning: You appear to be running a version of LaTeX
795:Overfull \hbox (26.28142pt too wide) in paragraph at lines 257--261
802:Overfull \hbox (0.23628pt too wide) in paragraph at lines 270--275
815:Overfull \hbox (53.6638pt too wide) in paragraph at lines 602--606
825:Overfull \hbox (31.59317pt too wide) in paragraph at lines 923--926
832:Overfull \hbox (2.85368pt too wide) in paragraph at lines 1223--1223
837:Overfull \hbox (72.69592pt too wide) in paragraph at lines 1234--1239
845:Overfull \hbox (52.8016pt too wide) in paragraph at lines 1274--1281
851:Overfull \hbox (22.71144pt too wide) in paragraph at lines 1397--1403
857:Underfull \hbox (badness 10000) in paragraph at lines 1484--1487

codex
The existing log shows no hard error, but it was produced in the repo and may include stale aux state. I’m going to compile into a temp output directory from a clean aux state so reference and box diagnostics are current without changing tracked source files.
exec
/usr/local/bin/zsh -lc 'mkdir -p /tmp/latex-review-infra-comparison' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
exec
/usr/local/bin/zsh -lc "rg -n \"\\\\(ref|cref|Cref|eqref|cite)\\{|\\\\label\\{|\\\\usepackage|\\\\begin\\{|\\\\end\\{|\\\\path\\{|\\\\url\\{|\\\\verb\" papers/latex/infra-comparison-lemmas.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 2 in 0ms:
rg: regex parse error:
    (?:\(ref|cref|Cref|eqref|cite)\{|\label\{|\usepackage|\begin\{|\end\{|\path\{|\url\{|\verb)
                                     ^^
error: unrecognized escape sequence

exec
/usr/local/bin/zsh -lc "rg -n -F '\\ref{' papers/latex/infra-comparison-lemmas.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 1 in 0ms:
exec
/usr/local/bin/zsh -lc "rg -n -F '\\cref{' papers/latex/infra-comparison-lemmas.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
282:we explicitly defer it to Volume~V, and \cref{sec:reverse}
307:the library, and \cref{sec:discussion} discusses limitations.
334:\cref{sec:thmB}.
344:\verb|preserves_field_axioms| in \cref{def:IF-class} is for.
474:\cref{def:IF-class}, and let $\varphi$ be a closed
495:        \cref{def:IF-class}, the conclusion of
496:        \cref{thm:A-forward} is an immediate consequence of
523:We present them separately below: \cref{prop:struct-induction}
525:\cref{thm:A-forward} is then a one-liner.
583:Hypothesis (2) of \cref{prop:struct-induction} ---
594:\cref{thm:A-forward}'s proof as a one-liner while
599:\subsection{\texorpdfstring{The proof of \cref{thm:A-forward} (one line)}{The proof of Theorem A (one line)}}
601:\begin{proof}[Proof of \cref{thm:A-forward}]
612:\cref{prop:struct-induction}, not \cref{thm:A-forward}; the
653:Identical structural induction as in \cref{thm:A-forward},
690:$\mathbf{1}$). \cref{thm:A-forward} gives the forward
694:an ``iff'' in \cref{def:IF-class} and so its
702:identities in the Bernoulli numbers; \cref{cor:polynomial}
717:\cref{thm:A-forward}, with the witness
744:        \cref{rem:diaconescu}).
750:The third item of \cref{cor:rh-substatements} is delicate.
764:The interface contract (\cref{sec:contract}) records this
827:        \cref{cor:polynomial}.
829:        \cref{cor:field-axioms}.
831:        --- as \cref{cor:rh-substatements}.
1008:        sense of \cref{rem:diaconescu}: any decidability
1306:        The interface contract (\cref{sec:contract}) ensures

exec
/usr/local/bin/zsh -lc "rg -n -F '\\Cref{' papers/latex/infra-comparison-lemmas.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
287:\Cref{sec:framework} defines the abstract framework: the
290:\Cref{sec:thmA} states and proves Theorem~A
292:\Cref{sec:corollaries} extracts the corollaries that downstream
294:\Cref{sec:lean-library} describes the Lean library
297:\Cref{sec:reverse} documents the deferred reverse direction
299:\Cref{sec:contract} pins down the interface contract for
301:\Cref{sec:haskell} describes the Haskell port of Volume~III's
303:\Cref{sec:related} surveys the 2024--2026 literature on
306:\Cref{sec:results} summarises the named theorems exposed by
608:\Cref{prop:struct-induction} is the supporting result that

exec
/usr/local/bin/zsh -lc 'pdflatex -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=/tmp/latex-review-infra-comparison papers/latex/infra-comparison-lemmas.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 510ms:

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
181.

[2{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-ts1.enc
}]
Overfull \hbox (26.28142pt too wide) in paragraph at lines 257--261
[]\OT1/cmr/bx/n/12 Defines \OT1/cmr/m/n/12 a Lean type class \OT1/cmtt/m/n/12 I
nterpretationFunctor \OT1/cmr/m/n/12 cap-tur-ing the ab-stract $\OML/cmm/m/it/1
2 I \OT1/cmr/m/n/12 : [] \OMS/cmsy/m/n/12 !

Overfull \hbox (0.23628pt too wide) in paragraph at lines 270--275
[]\OT1/cmr/bx/n/12 Exposes \OT1/cmr/m/n/12 the corol-lar-ies \OT1/cmtt/m/n/12 c
orollary[]polynomial\OT1/cmr/m/n/12 , \OT1/cmtt/m/n/12 corollary[]field[]axioms
[]transfer\OT1/cmr/m/n/12 ,

LaTeX Warning: Reference `sec:reverse' on page 1 undefined on input line 282.


LaTeX Warning: Reference `sec:framework' on page 1 undefined on input line 287.



LaTeX Warning: Reference `sec:thmA' on page 1 undefined on input line 290.


LaTeX Warning: Reference `sec:corollaries' on page 1 undefined on input line 29
2.


LaTeX Warning: Reference `sec:lean-library' on page 1 undefined on input line 2
94.


LaTeX Warning: Reference `sec:reverse' on page 1 undefined on input line 297.


LaTeX Warning: Reference `sec:contract' on page 1 undefined on input line 299.


LaTeX Warning: Reference `sec:haskell' on page 1 undefined on input line 301.


LaTeX Warning: Reference `sec:related' on page 1 undefined on input line 303.


LaTeX Warning: Reference `sec:results' on page 1 undefined on input line 306.


LaTeX Warning: Reference `sec:discussion' on page 1 undefined on input line 307
.

[3]

LaTeX Warning: Reference `sec:thmB' on page 1 undefined on input line 334.


LaTeX Warning: Reference `def:IF-class' on page 1 undefined on input line 344.

[4] [5]

LaTeX Warning: Reference `def:IF-class' on page 1 undefined on input line 474.


LaTeX Warning: Reference `def:IF-class' on page 1 undefined on input line 495.


LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 496.



LaTeX Warning: Reference `prop:struct-induction' on page 1 undefined on input l
ine 523.


LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 525.


[6]

LaTeX Warning: Reference `prop:struct-induction' on page 1 undefined on input l
ine 583.


LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 594.



LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 599.



LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 601.



LaTeX Warning: Reference `prop:struct-induction' on page 1 undefined on input l
ine 608.


LaTeX Warning: Reference `prop:struct-induction' on page 1 undefined on input l
ine 612.


LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 612.



LaTeX Warning: Citation `etcs-izf-folds' on page 7 undefined on input line 622.


[7]

LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 653.



LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 690.



LaTeX Warning: Reference `def:IF-class' on page 1 undefined on input line 694.


LaTeX Warning: Reference `cor:polynomial' on page 1 undefined on input line 702
.

[8]

LaTeX Warning: Reference `thm:A-forward' on page 1 undefined on input line 717.



LaTeX Warning: Reference `rem:diaconescu' on page 1 undefined on input line 744
.


LaTeX Warning: Reference `cor:rh-substatements' on page 1 undefined on input li
ne 750.


LaTeX Warning: Citation `diaconescu1975axiom' on page 9 undefined on input line
 753.


LaTeX Warning: Reference `sec:contract' on page 1 undefined on input line 764.

[9]

LaTeX Warning: Reference `cor:polynomial' on page 1 undefined on input line 827
.


LaTeX Warning: Reference `cor:field-axioms' on page 1 undefined on input line 8
29.


LaTeX Warning: Reference `cor:rh-substatements' on page 1 undefined on input li
ne 831.

[10] [11]
Overfull \hbox (31.59317pt too wide) in paragraph at lines 924--927
[]\OT1/cmr/m/n/12 The \OT1/cmr/m/it/12 cu-bi-cal an-a-lytic con-tin-u-a-tion li
-brary\OT1/cmr/m/n/12 : OQ2 in Vol-ume III, gated on \OT1/cmtt/m/n/12 infra-cau
chy-reals\OT1/cmr/m/n/12 . 

LaTeX Warning: Citation `mathlib-modeltheory-skolem' on page 12 undefined on in
put line 939.


LaTeX Warning: Citation `herbelin-ilik-2024' on page 12 undefined on input line
 943.


LaTeX Warning: Citation `herbelin-ilik-2024' on page 12 undefined on input line
 960.


LaTeX Warning: Citation `forssell-awodey-henkin' on page 12 undefined on input 
line 962.


LaTeX Warning: Citation `nlab-open-problems' on page 12 undefined on input line
 964.

[12]

LaTeX Warning: Reference `rem:diaconescu' on page 1 undefined on input line 100
8.

[13]

LaTeX Warning: Citation `infra-comparison-lemmas-2026' on page 14 undefined on 
input line 1065.


LaTeX Warning: Citation `vol3-comparison-hs' on page 14 undefined on input line
 1082.

[14]

LaTeX Warning: Citation `mathlib-modeltheory-skolem' on page 15 undefined on in
put line 1135.

[15]

LaTeX Warning: Citation `herbelin-ilik-2024' on page 16 undefined on input line
 1167.


LaTeX Warning: Citation `forssell-2025' on page 16 undefined on input line 1171
.


LaTeX Warning: Citation `nlab-open-problems' on page 16 undefined on input line
 1181.


LaTeX Warning: Citation `etcs-izf-folds' on page 16 undefined on input line 119
3.


Overfull \hbox (2.85368pt too wide) in paragraph at lines 1224--1224
[]\OT1/cmtt/m/n/10.95 InterpretationFunctor.proxy[]instance[]satisfies| 

Overfull \hbox (70.96692pt too wide) in paragraph at lines 1235--1240
[]\OT1/cmr/m/n/12 The li-brary con-tains zero [][]\OT1/cmtt/m/n/12 sorry []\OT1
/cmr/m/n/12 oc-cur-rences in proof po-si-tions; the only [][]\OT1/cmtt/m/n/12 a
xiom []\OT1/cmr/m/n/12 is \OT1/cmtt/m/n/12 ConjectureC[]reverse\OT1/cmr/m/n/12 
,
[16]
Overfull \hbox (52.8016pt too wide) in paragraph at lines 1276--1283
[]\OT1/cmr/bx/n/12 It does not elim-i-nate the proxy in-ter-pre-ta-tion. \OT1/c
mr/m/n/12 The only con-crete \OT1/cmtt/m/n/12 InterpretationFunctor
[17]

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

[18]
Overfull \hbox (22.71144pt too wide) in paragraph at lines 1399--1405
\OT1/cmr/m/n/12 This work builds on Vol-ume III's foun-da-tional com-par-i-son 
pa-per and on the Math-lib \OT1/cmtt/m/n/12 ModelTheory
[19]
Underfull \hbox (badness 10000) in paragraph at lines 1486--1489
[]\OT1/cmr/m/n/12 N. Rasekh and Y. Zhu. \OT1/cmr/m/it/12 Frac-tured struc-tures
 in con-densed math-e-mat-ics.
[20] (/tmp/latex-review-infra-comparison/infra-comparison-lemmas.aux)

LaTeX Warning: There were undefined references.


LaTeX Warning: Label(s) may have changed. Rerun to get cross-references right.


Package rerunfilecheck Warning: File `infra-comparison-lemmas.out' has changed.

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
Output written on /tmp/latex-review-infra-comparison/infra-comparison-lemmas.pd
f (20 pages, 327719 bytes).
Transcript written on /tmp/latex-review-infra-comparison/infra-comparison-lemma
s.log.

codex
The clean first pass succeeded but, as expected, created first-pass undefined cross-reference/citation warnings. I’m running a second pass now; any warnings left after that are real formatting issues.
exec
/usr/local/bin/zsh -lc "rg -n -F '\\cite{' papers/latex/infra-comparison-lemmas.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
181:\cite{nlab-open-problems}). What we do is far less ambitious
753:\cite{diaconescu1975axiom} shows that adding it to constructive
939:\cite{mathlib-modeltheory-skolem} --- but the constructive
943:\cite{herbelin-ilik-2024} provides one possible programme,
960:the work of Herbelin and Ilik \cite{herbelin-ilik-2024} and
962:\cite{forssell-awodey-henkin}. (I3) is not in any current
964:problem at \cite{nlab-open-problems}: whether the cumulative
1065:(Theorem~A of \cite{infra-comparison-lemmas-2026}),
1082:\cite{vol3-comparison-hs} to Volume~IV's
1135:\cite{mathlib-modeltheory-skolem} with formalisations of
1167:The 2024 paper of Herbelin and Ilik \cite{herbelin-ilik-2024}
1171:2025 follow-on \cite{forssell-2025} establishes a natural
1181:The nLab open-problems list \cite{nlab-open-problems}
1193:Volume~II Part~III \cite{etcs-izf-folds} proved the ETCS
1357:        \cite{booij-thesis}, the cubical type theory paper of
1358:        Mörtberg and Vezzosi \cite{cubical-agda-jfp}, and the
1359:        boundary-filling automation of \cite{boundary-filling-fscd24}.
1362:        \cite{herbelin-ilik-2024} and (I2)/(I3) following
1363:        \cite{forssell-2025}.

exec
/usr/local/bin/zsh -lc "rg -n -F '\\label{' papers/latex/infra-comparison-lemmas.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
155:\label{sec:intro}
310:\label{sec:framework}
315:\label{def:LF}
328:\label{rem:LF-restriction}
338:\label{def:LF-structure}
348:\label{ex:zfc-side}
356:\label{ex:hott-side}
375:\label{def:IF-class}
402:\label{rem:IF-trivial}
435:\label{def:FOFormula}
454:\label{def:syntactic-lift}
467:\label{sec:thmA}
472:\label{thm:A-forward}
485:\label{sec:two-layers}
530:\label{prop:struct-induction}
582:\label{rem:eta-fo-real-content}
618:\label{rem:vs-vol3}
631:\label{sec:thmB}
636:\label{thm:B-forward}
671:\label{sec:corollaries}
679:\label{cor:polynomial}
708:\label{cor:field-axioms}
731:\label{cor:rh-substatements}
749:\label{rem:diaconescu}
771:\label{sec:lean-library}
874:\label{sec:compilation}
902:\label{sec:reverse}
992:\label{sec:contract}
1079:\label{sec:haskell}
1130:\label{sec:related}
1204:\label{sec:results}
1267:\label{sec:discussion}
1370:\label{sec:conclusion}

exec
/usr/local/bin/zsh -lc 'pdflatex -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=/tmp/latex-review-infra-comparison papers/latex/infra-comparison-lemmas.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 560ms:
)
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
(/tmp/latex-review-infra-comparison/infra-comparison-lemmas.aux)
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
(/tmp/latex-review-infra-comparison/infra-comparison-lemmas.out)
(/tmp/latex-review-infra-comparison/infra-comparison-lemmas.out)
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd) [1{/usr/local/t
exlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}]
(/tmp/latex-review-infra-comparison/infra-comparison-lemmas.toc [2]) [3{/usr/lo
cal/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-ts1.enc}]
Overfull \hbox (26.28142pt too wide) in paragraph at lines 257--261
[]\OT1/cmr/bx/n/12 Defines \OT1/cmr/m/n/12 a Lean type class \OT1/cmtt/m/n/12 I
nterpretationFunctor \OT1/cmr/m/n/12 cap-tur-ing the ab-stract $\OML/cmm/m/it/1
2 I \OT1/cmr/m/n/12 : [] \OMS/cmsy/m/n/12 !
[4]
Overfull \hbox (0.23628pt too wide) in paragraph at lines 270--275
[]\OT1/cmr/bx/n/12 Exposes \OT1/cmr/m/n/12 the corol-lar-ies \OT1/cmtt/m/n/12 c
orollary[]polynomial\OT1/cmr/m/n/12 , \OT1/cmtt/m/n/12 corollary[]field[]axioms
[]transfer\OT1/cmr/m/n/12 ,
[5] [6] [7] [8] [9] [10] [11] [12]
Overfull \hbox (31.59317pt too wide) in paragraph at lines 924--927
[]\OT1/cmr/m/n/12 The \OT1/cmr/m/it/12 cu-bi-cal an-a-lytic con-tin-u-a-tion li
-brary\OT1/cmr/m/n/12 : OQ2 in Vol-ume III, gated on \OT1/cmtt/m/n/12 infra-cau
chy-reals\OT1/cmr/m/n/12 . 
[13] [14] [15] [16] [17]
Overfull \hbox (2.85368pt too wide) in paragraph at lines 1224--1224
[]\OT1/cmtt/m/n/10.95 InterpretationFunctor.proxy[]instance[]satisfies| 

Overfull \hbox (70.96692pt too wide) in paragraph at lines 1235--1240
[]\OT1/cmr/m/n/12 The li-brary con-tains zero [][]\OT1/cmtt/m/n/12 sorry []\OT1
/cmr/m/n/12 oc-cur-rences in proof po-si-tions; the only [][]\OT1/cmtt/m/n/12 a
xiom []\OT1/cmr/m/n/12 is \OT1/cmtt/m/n/12 ConjectureC[]reverse\OT1/cmr/m/n/12 
,
[18]
Overfull \hbox (52.8016pt too wide) in paragraph at lines 1276--1283
[]\OT1/cmr/bx/n/12 It does not elim-i-nate the proxy in-ter-pre-ta-tion. \OT1/c
mr/m/n/12 The only con-crete \OT1/cmtt/m/n/12 InterpretationFunctor
[19] [20]
Overfull \hbox (22.71144pt too wide) in paragraph at lines 1399--1405
\OT1/cmr/m/n/12 This work builds on Vol-ume III's foun-da-tional com-par-i-son 
pa-per and on the Math-lib \OT1/cmtt/m/n/12 ModelTheory
[21]
Underfull \hbox (badness 10000) in paragraph at lines 1486--1489
[]\OT1/cmr/m/n/12 N. Rasekh and Y. Zhu. \OT1/cmr/m/it/12 Frac-tured struc-tures
 in con-densed math-e-mat-ics.
[22] (/tmp/latex-review-infra-comparison/infra-comparison-lemmas.aux)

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
Output written on /tmp/latex-review-infra-comparison/infra-comparison-lemmas.pd
f (22 pages, 338751 bytes).
Transcript written on /tmp/latex-review-infra-comparison/infra-comparison-lemma
s.log.

exec
/usr/local/bin/zsh -lc "rg -n \"mathbb\\{Z\\}\\[|\\\\begin\\{tikzcd\\}|\\\\texttt\\{InterpretationFunctor|ConjectureC\\\\_reverse|infra-cauchy-reals|ModelTheory|Fractured\" papers/latex/infra-comparison-lemmas.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
162:items (\texttt{infra-mathlib-cache}, \texttt{infra-cauchy-reals},
305:Mathlib \texttt{ModelTheory} namespace.
361:\texttt{infra-cauchy-reals} lands). In the present paper, in
410:from \texttt{infra-cauchy-reals}. Theorem~A's role is to
665:\texttt{infra-cauchy-reals} for a working
680:Let $p, q \in \mathbb{Z}[x_1, \ldots, x_n]$ be polynomials with
782:import Mathlib.ModelTheory.Basic
886:\path{Mathlib.ModelTheory.Basic}; and the proofs use only
892:lacks \path{Mathlib.ModelTheory.Basic} or
926:        \texttt{infra-cauchy-reals}.
935:\texttt{infra-mathlib-cache}. The Mathlib \texttt{ModelTheory}
959:\texttt{infra-cauchy-reals}. (I1) and (I2) plausibly depend on
980:axiom ConjectureC_reverse [InterpretationFunctor Z H] :
1029:        \texttt{infra-cauchy-reals} and on the contractibility
1052:        \verb|ConjectureC_reverse|, which is a non-proven
1054:        \verb|ConjectureC_reverse| inherits the unproven
1132:\subsection{Mathlib's \texttt{ModelTheory} namespace}
1157:\verb|ModelTheory| namespace is parameterised over a
1280:        \texttt{infra-cauchy-reals} (for $\mathbb{R}_c$ and
1292:        \texttt{infra-cauchy-reals}.
1330:  \item \texttt{infra-cauchy-reals} delivers the
1353:        completed \texttt{infra-cauchy-reals} module.
1400:paper and on the Mathlib \texttt{ModelTheory} namespace.
1433:\emph{\texttt{Mathlib.ModelTheory.Skolem}.}
1434:\url{https://leanprover-community.github.io/mathlib4_docs/Mathlib/ModelTheory/Skolem.html}.
1487:\emph{Fractured structures in condensed mathematics.}

exec
/usr/local/bin/zsh -lc 'pdflatex -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=/tmp/latex-review-infra-comparison papers/latex/infra-comparison-lemmas.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 520ms:
))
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
(/tmp/latex-review-infra-comparison/infra-comparison-lemmas.aux)
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
(/tmp/latex-review-infra-comparison/infra-comparison-lemmas.out)
(/tmp/latex-review-infra-comparison/infra-comparison-lemmas.out)
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd) [1{/usr/local/t
exlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}]
(/tmp/latex-review-infra-comparison/infra-comparison-lemmas.toc [2]) [3{/usr/lo
cal/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-ts1.enc}]
Overfull \hbox (26.28142pt too wide) in paragraph at lines 257--261
[]\OT1/cmr/bx/n/12 Defines \OT1/cmr/m/n/12 a Lean type class \OT1/cmtt/m/n/12 I
nterpretationFunctor \OT1/cmr/m/n/12 cap-tur-ing the ab-stract $\OML/cmm/m/it/1
2 I \OT1/cmr/m/n/12 : [] \OMS/cmsy/m/n/12 !
[4]
Overfull \hbox (0.23628pt too wide) in paragraph at lines 270--275
[]\OT1/cmr/bx/n/12 Exposes \OT1/cmr/m/n/12 the corol-lar-ies \OT1/cmtt/m/n/12 c
orollary[]polynomial\OT1/cmr/m/n/12 , \OT1/cmtt/m/n/12 corollary[]field[]axioms
[]transfer\OT1/cmr/m/n/12 ,
[5] [6] [7] [8] [9] [10] [11] [12]
Overfull \hbox (31.59317pt too wide) in paragraph at lines 924--927
[]\OT1/cmr/m/n/12 The \OT1/cmr/m/it/12 cu-bi-cal an-a-lytic con-tin-u-a-tion li
-brary\OT1/cmr/m/n/12 : OQ2 in Vol-ume III, gated on \OT1/cmtt/m/n/12 infra-cau
chy-reals\OT1/cmr/m/n/12 . 
[13] [14] [15] [16] [17]
Overfull \hbox (2.85368pt too wide) in paragraph at lines 1224--1224
[]\OT1/cmtt/m/n/10.95 InterpretationFunctor.proxy[]instance[]satisfies| 

Overfull \hbox (70.96692pt too wide) in paragraph at lines 1235--1240
[]\OT1/cmr/m/n/12 The li-brary con-tains zero [][]\OT1/cmtt/m/n/12 sorry []\OT1
/cmr/m/n/12 oc-cur-rences in proof po-si-tions; the only [][]\OT1/cmtt/m/n/12 a
xiom []\OT1/cmr/m/n/12 is \OT1/cmtt/m/n/12 ConjectureC[]reverse\OT1/cmr/m/n/12 
,
[18]
Overfull \hbox (52.8016pt too wide) in paragraph at lines 1276--1283
[]\OT1/cmr/bx/n/12 It does not elim-i-nate the proxy in-ter-pre-ta-tion. \OT1/c
mr/m/n/12 The only con-crete \OT1/cmtt/m/n/12 InterpretationFunctor
[19] [20]
Overfull \hbox (22.71144pt too wide) in paragraph at lines 1399--1405
\OT1/cmr/m/n/12 This work builds on Vol-ume III's foun-da-tional com-par-i-son 
pa-per and on the Math-lib \OT1/cmtt/m/n/12 ModelTheory
[21]
Underfull \hbox (badness 10000) in paragraph at lines 1486--1489
[]\OT1/cmr/m/n/12 N. Rasekh and Y. Zhu. \OT1/cmr/m/it/12 Frac-tured struc-tures
 in con-densed math-e-mat-ics.
[22] (/tmp/latex-review-infra-comparison/infra-comparison-lemmas.aux) )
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
Output written on /tmp/latex-review-infra-comparison/infra-comparison-lemmas.pd
f (22 pages, 338741 bytes).
Transcript written on /tmp/latex-review-infra-comparison/infra-comparison-lemma
s.log.

exec
/usr/local/bin/zsh -lc 'rg -n "''^(LaTeX Warning|Package .* Warning|!|l'"\\.|Overfull|Underfull|Reference .* undefined|Citation .* undefined|There were undefined|Rerun|multiply defined|Missing character|pdfTeX warning|Package hyperref Warning)\" /tmp/latex-review-infra-comparison/infra-comparison-lemmas.log" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/infra-comparison-lemmas.tex | sed -n '250,278p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
623:Package everypage Warning: Functionality similar to this package has recently
629:Package everypage Warning: You appear to be running a version of LaTeX
797:Overfull \hbox (26.28142pt too wide) in paragraph at lines 257--261
804:Overfull \hbox (0.23628pt too wide) in paragraph at lines 270--275
820:Overfull \hbox (31.59317pt too wide) in paragraph at lines 924--927
827:Overfull \hbox (2.85368pt too wide) in paragraph at lines 1224--1224
832:Overfull \hbox (70.96692pt too wide) in paragraph at lines 1235--1240
840:Overfull \hbox (52.8016pt too wide) in paragraph at lines 1276--1283
846:Overfull \hbox (22.71144pt too wide) in paragraph at lines 1399--1405
852:Underfull \hbox (badness 10000) in paragraph at lines 1486--1489

 succeeded in 0ms:
   250	
   251	\subsection{What this paper delivers}
   252	
   253	We replace the Volume~III stub with an honest Lean library
   254	\texttt{InfraComparisonLemmas.lean} that:
   255	
   256	\begin{enumerate}
   257	  \item \textbf{Defines} a Lean type class
   258	        \texttt{InterpretationFunctor} capturing the
   259	        abstract $I : \mathrm{ZFCStruct} \to
   260	        \mathrm{HoTTStruct}$ used in Volume~III's paper.
   261	  \item \textbf{States} Theorem~A as a Lean theorem
   262	        \texttt{TheoremA\_forward} parameterised over the
   263	        type class, with the field-axiom-preservation
   264	        hypothesis and first-order-preservation hypothesis
   265	        as explicit named axioms on the type class.
   266	  \item \textbf{Proves} the theorem in full from those
   267	        axioms by structural induction on a concrete
   268	        \texttt{FOFormula} inductive type. The proof is
   269	        \texttt{sorry}-free.
   270	  \item \textbf{Exposes} the corollaries
   271	        \texttt{corollary\_polynomial},
   272	        \texttt{corollary\_field\_axioms\_transfer}, and
   273	        \texttt{corollary\_zeta\_free\_RH\_substatements},
   274	        which Volume~IV's OQ1 and OQ5 papers can cite by name.
   275	  \item \textbf{Documents} the interface contract: what
   276	        ``by Theorem~A'' means precisely, what is and is not
   277	        proved, and what an external caller is committing to
   278	        when they instantiate the interpretation functor.

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/infra-comparison-lemmas.tex | sed -n '918,930p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   918	  \item[(I3)] A \emph{sheaf-semantic transfer principle}:
   919	        the lemma that satisfaction in the standard model
   920	        transfers along geometric morphisms of
   921	        $(\infty,1)$-toposes, in particular along the
   922	        morphism connecting the classical and HoTT
   923	        semantics.
   924	  \item[(I4)] The \emph{cubical analytic continuation
   925	        library}: OQ2 in Volume~III, gated on
   926	        \texttt{infra-cauchy-reals}.
   927	  \item[(I5)] A \emph{LEM-detection programme}: a syntactic
   928	        analysis of which $L_F$-formulas implicitly use LEM
   929	        in their ZFC proofs and therefore cannot be
   930	        transferred without explicit constructive

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/infra-comparison-lemmas.tex | sed -n '1218,1241p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
  1218	\texttt{TheoremB\_forward} & theorem & proved (proxy) \\
  1219	\texttt{corollary\_polynomial} & corollary & proved (proxy) \\
  1220	\texttt{corollary\_field\_axioms\_transfer} & corollary & proved (proxy) \\
  1221	\texttt{corollary\_zeta\_free\_RH\_substatements} & corollary & proved (proxy) \\
  1222	\texttt{interpretation\_preserves\_terms} & lemma & proved (proxy) \\
  1223	\texttt{interpretation\_preserves\_atomic} & lemma & proved (proxy) \\
  1224	\texttt{InterpretationFunctor.proxy\_instance\_satisfies} & instance & by \verb|rfl| \\
  1225	\texttt{ConjectureC\_reverse} & axiom & deferred V \\
  1226	\hline
  1227	\end{tabular}
  1228	\caption{Named theorems exposed by
  1229	\texttt{InfraComparisonLemmas.lean}. ``Proved (proxy)'' means
  1230	the proof is \texttt{sorry}-free under the proxy
  1231	interpretation declared at the bottom of the library.
  1232	``Deferred V'' is Volume~V.}
  1233	\end{table}
  1234	
  1235	The library contains zero \verb|sorry| occurrences in
  1236	proof positions; the only \verb|axiom| is
  1237	\texttt{ConjectureC\_reverse}, which is exposed solely as a
  1238	hypothesis-target for downstream conditional theorems and
  1239	is not used internally.
  1240	
  1241	\subsection{API stability for OQ1 and OQ5}

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/infra-comparison-lemmas.tex | sed -n '1268,1285p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
  1268	
  1269	\subsection{What this paper does not do}
  1270	
  1271	We are explicit about what this paper does \emph{not}
  1272	accomplish:
  1273	
  1274	\begin{enumerate}
  1275	  \item \textbf{It does not eliminate the proxy
  1276	        interpretation.} The only concrete
  1277	        \texttt{InterpretationFunctor} instance in the
  1278	        library is the identity-on-Mathlib proxy. A genuine
  1279	        cubical interpretation is gated on
  1280	        \texttt{infra-cauchy-reals} (for $\mathbb{R}_c$ and
  1281	        $\mathbb{C}_c$) and on the contractibility proofs
  1282	        of OQ1.
  1283	  \item \textbf{It does not prove Conjecture~C.} The reverse
  1284	        direction is exposed as an \verb|axiom|, not a
  1285	        theorem.

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/infra-comparison-lemmas.tex | sed -n '1396,1406p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
  1396	
  1397	\section*{Acknowledgements}
  1398	
  1399	This work builds on Volume~III's foundational comparison
  1400	paper and on the Mathlib \texttt{ModelTheory} namespace.
  1401	We thank the codex \texttt{gpt-5.5} review of Volume~III's
  1402	\texttt{Comparison.lean} for identifying the
  1403	\verb|FE -> FE| tautology and proposing the obvious repair,
  1404	which was the starting point for the present library.
  1405	
  1406	\begin{thebibliography}{99}

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/infra-comparison-lemmas.tex | sed -n '1480,1491p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
  1480	\bibitem{diaconescu1975axiom}
  1481	R.~Diaconescu.
  1482	\emph{Axiom of choice and complementation.}
  1483	Proc.\ AMS 51(1):176--178, 1975.
  1484	
  1485	\bibitem{rasekh-zhu-fractured}
  1486	N.~Rasekh and Y.~Zhu.
  1487	\emph{Fractured structures in condensed mathematics.}
  1488	arXiv:2603.09618, 2026.
  1489	
  1490	\bibitem{voevodsky-univalence-2014}
  1491	V.~Voevodsky.

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/infra-comparison-lemmas.tex | sed -n '17,24p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
    17	% Page layout
    18	\usepackage[margin=1in]{geometry}
    19	
    20	% GrokRxiv sidebar
    21	\usepackage{everypage}
    22	\usepackage{xcolor}
    23	
    24	% List customization

codex
I compiled `papers/latex/infra-comparison-lemmas.tex` cleanly with `pdflatex` into `/tmp/latex-review-infra-comparison` for three passes. No compilation errors, missing required packages, undefined references, or unresolved citations remained. Issues left:

1. [line 21](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/infra-comparison-lemmas.tex:21): `everypage` emits legacy-package warnings on current LaTeX.
   Fix: remove `\usepackage{everypage}` and replace `\AddEverypageHook{...}` at line 71 with LaTeX’s native `\AddToHook{shipout/background}{...}`.

2. [lines 257-261](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/infra-comparison-lemmas.tex:257): overfull hbox, 26.28pt, from `InterpretationFunctor` plus the long inline type expression.
   Fix: split the item into two sentences, or add a display for `$I : \mathrm{ZFCStruct}\to\mathrm{HoTTStruct}$`; also consider `\path{InterpretationFunctor}` or a shorter prose name.

3. [lines 270-275](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/infra-comparison-lemmas.tex:270): overfull hbox, 0.24pt, from the three long corollary names inline.
   Fix: put the three `\texttt{...}` names in a short displayed/nested list, one per line.

4. [lines 924-927](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/infra-comparison-lemmas.tex:924): overfull hbox, 31.59pt, from the long italic phrase plus `\texttt{infra-cauchy-reals}`.
   Fix: shorten the item head to `\emph{Cubical analytic continuation library.}` and use `\path{infra-cauchy-reals}` or move the package name to the next line.

5. [line 1224](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/infra-comparison-lemmas.tex:1224): overfull hbox, 2.85pt, from `\texttt{InterpretationFunctor.proxy_instance_satisfies}` inside the table.
   Fix: use `\path{InterpretationFunctor.proxy_instance_satisfies}` or manually break it after the dot.

6. [lines 1235-1240](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/infra-comparison-lemmas.tex:1235): overfull hbox, 70.97pt, from inline code terms including `ConjectureC_reverse`.
   Fix: rewrite as two shorter sentences, or move `\texttt{ConjectureC\_reverse}` to a displayed code line.

7. [lines 1276-1283](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/infra-comparison-lemmas.tex:1276): overfull hbox, 52.80pt, from the bold item heading plus long `\texttt{InterpretationFunctor}`.
   Fix: shorten the bold lead-in to `\textbf{Proxy interpretation remains.}` and put `\texttt{InterpretationFunctor}` later in normal prose.

8. [lines 1399-1405](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/infra-comparison-lemmas.tex:1399): overfull hbox, 22.71pt, around `\texttt{ModelTheory}`.
   Fix: rewrite to “the Mathlib model theory namespace” or insert a sentence break before the code identifier.

9. [lines 1486-1489](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/infra-comparison-lemmas.tex:1486): underfull hbox, badness 10000, in the bibliography entry.
   Fix: combine the title and arXiv line into one sentence, e.g. `\emph{Fractured structures in condensed mathematics} (arXiv:2603.09618), 2026.`

VERDICT: NEEDS_FIX
2026-05-06T03:16:10.456046Z ERROR codex_core::session: failed to record rollout items: thread 019dfb47-04ca-78d1-b054-0ea90d3d42a1 not found
tokens used
94,940
I compiled `papers/latex/infra-comparison-lemmas.tex` cleanly with `pdflatex` into `/tmp/latex-review-infra-comparison` for three passes. No compilation errors, missing required packages, undefined references, or unresolved citations remained. Issues left:

1. [line 21](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/infra-comparison-lemmas.tex:21): `everypage` emits legacy-package warnings on current LaTeX.
   Fix: remove `\usepackage{everypage}` and replace `\AddEverypageHook{...}` at line 71 with LaTeX’s native `\AddToHook{shipout/background}{...}`.

2. [lines 257-261](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/infra-comparison-lemmas.tex:257): overfull hbox, 26.28pt, from `InterpretationFunctor` plus the long inline type expression.
   Fix: split the item into two sentences, or add a display for `$I : \mathrm{ZFCStruct}\to\mathrm{HoTTStruct}$`; also consider `\path{InterpretationFunctor}` or a shorter prose name.

3. [lines 270-275](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/infra-comparison-lemmas.tex:270): overfull hbox, 0.24pt, from the three long corollary names inline.
   Fix: put the three `\texttt{...}` names in a short displayed/nested list, one per line.

4. [lines 924-927](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/infra-comparison-lemmas.tex:924): overfull hbox, 31.59pt, from the long italic phrase plus `\texttt{infra-cauchy-reals}`.
   Fix: shorten the item head to `\emph{Cubical analytic continuation library.}` and use `\path{infra-cauchy-reals}` or move the package name to the next line.

5. [line 1224](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/infra-comparison-lemmas.tex:1224): overfull hbox, 2.85pt, from `\texttt{InterpretationFunctor.proxy_instance_satisfies}` inside the table.
   Fix: use `\path{InterpretationFunctor.proxy_instance_satisfies}` or manually break it after the dot.

6. [lines 1235-1240](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/infra-comparison-lemmas.tex:1235): overfull hbox, 70.97pt, from inline code terms including `ConjectureC_reverse`.
   Fix: rewrite as two shorter sentences, or move `\texttt{ConjectureC\_reverse}` to a displayed code line.

7. [lines 1276-1283](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/infra-comparison-lemmas.tex:1276): overfull hbox, 52.80pt, from the bold item heading plus long `\texttt{InterpretationFunctor}`.
   Fix: shorten the bold lead-in to `\textbf{Proxy interpretation remains.}` and put `\texttt{InterpretationFunctor}` later in normal prose.

8. [lines 1399-1405](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/infra-comparison-lemmas.tex:1399): overfull hbox, 22.71pt, around `\texttt{ModelTheory}`.
   Fix: rewrite to “the Mathlib model theory namespace” or insert a sentence break before the code identifier.

9. [lines 1486-1489](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/infra-comparison-lemmas.tex:1486): underfull hbox, badness 10000, in the bibliography entry.
   Fix: combine the title and arXiv line into one sentence, e.g. `\emph{Fractured structures in condensed mathematics} (arXiv:2603.09618), 2026.`

VERDICT: NEEDS_FIX
