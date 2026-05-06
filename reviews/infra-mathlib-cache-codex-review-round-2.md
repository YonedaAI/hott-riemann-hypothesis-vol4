---
reviewer: codex (OpenAI)
type: formatting
paper: infra-mathlib-cache
round: 2
date: 2026-05-06T03:15:18Z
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
session id: 019dfb48-65cc-7ed0-863f-5862e63c783e
--------
user
Review papers/latex/infra-mathlib-cache.tex for LaTeX formatting issues: compilation errors, missing packages, broken references, inconsistent styling, overfull/underfull boxes, spacing problems. List all issues with line numbers and concrete fixes. End your response with a VERDICT line — exactly one of: VERDICT: PASS (no issues remain) or VERDICT: NEEDS_FIX (issues listed above must be fixed).
codex
I’ll review the TeX source directly and cross-check any labels/citations/package-sensitive commands against the surrounding project where needed. This will stay read-only.
exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/infra-mathlib-cache.tex | sed -n '1,260p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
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
    17	% Code listings
    18	\usepackage{listings}
    19	\usepackage{xcolor}
    20	
    21	% Page layout
    22	\usepackage[margin=1in]{geometry}
    23	
    24	% GrokRxiv sidebar
    25	\usepackage{everypage}
    26	
    27	% Theorem environments
    28	\newtheorem{theorem}{Theorem}[section]
    29	\newtheorem{proposition}[theorem]{Proposition}
    30	\newtheorem{lemma}[theorem]{Lemma}
    31	\newtheorem{corollary}[theorem]{Corollary}
    32	\theoremstyle{definition}
    33	\newtheorem{definition}[theorem]{Definition}
    34	\theoremstyle{remark}
    35	\newtheorem{remark}[theorem]{Remark}
    36	
    37	% Listings configuration
    38	\lstdefinestyle{shellstyle}{
    39	  basicstyle=\ttfamily\small,
    40	  breaklines=true,
    41	  frame=single,
    42	  backgroundcolor=\color{black!3},
    43	  showstringspaces=false,
    44	  columns=fullflexible,
    45	}
    46	\lstdefinestyle{yamlstyle}{
    47	  basicstyle=\ttfamily\footnotesize,
    48	  breaklines=true,
    49	  frame=single,
    50	  backgroundcolor=\color{black!3},
    51	  showstringspaces=false,
    52	  columns=fullflexible,
    53	}
    54	\lstdefinestyle{leanstyle}{
    55	  basicstyle=\ttfamily\small,
    56	  breaklines=true,
    57	  frame=single,
    58	  backgroundcolor=\color{black!3},
    59	  showstringspaces=false,
    60	  keywordstyle=\bfseries,
    61	  morekeywords={import,theorem,by,rfl,def,namespace,end,open,example,Mathlib},
    62	  columns=fullflexible,
    63	}
    64	
    65	% GrokRxiv sidebar
    66	\definecolor{grokgray}{RGB}{110,110,110}
    67	\AddEverypageHook{%
    68	  \ifnum\value{page}=1
    69	    \begin{tikzpicture}[remember picture, overlay]
    70	      \node[
    71	        rotate=90,
    72	        anchor=south,
    73	        font=\Large\sffamily\bfseries\color{grokgray},
    74	        inner sep=0pt
    75	      ] at ([xshift=38pt, yshift=0.52\paperheight]current page.south west)
    76	      {GrokRxiv:2026.05.infra-mathlib-cache\quad
    77	       [\,cs.LO\,]\quad
    78	       05 May 2026};
    79	    \end{tikzpicture}
    80	  \fi
    81	}
    82	
    83	\title{Cross-Cutting Infrastructure I:\\
    84	A Pre-Warmed Mathlib Build Cache for Volume IV of the HoTT-Riemann Programme}
    85	
    86	\author{Matthew Long \\
    87	\textit{The YonedaAI Collaboration} \\
    88	\textit{YonedaAI Research Collective} \\
    89	Chicago, IL \\
    90	\texttt{research@yonedaai.com} $\cdot$ \url{https://yonedaai.com}}
    91	
    92	\date{5 May 2026}
    93	
    94	\begin{document}
    95	\maketitle
    96	
    97	\begin{abstract}
    98	Volume III of the HoTT-Riemann programme produced 29 \emph{incomplete}
    99	Lean verdicts, of which approximately one quarter were caused not by
   100	mathematical incompleteness but by an infrastructure failure: every
   101	Lean topic ran \texttt{lake build} from scratch, every \texttt{lake
   102	build} demanded a fresh clone of \texttt{leanprover-community/mathlib4}
   103	on its \texttt{master} branch, and the build window was insufficient
   104	for an end-to-end Mathlib compilation. This paper documents the
   105	\emph{Pre-Warmed Mathlib Build Cache} that anchors Volume IV's
   106	engineering infrastructure. We present the cache transfer protocol
   107	that physically inherits a 530\,MB Mathlib source snapshot from
   108	Volume III's working tree; the toolchain pinning that resolves the
   109	Lean \texttt{v4.13.0} versus Mathlib \texttt{v4.30.0-rc2} mismatch
   110	(the single largest cause of Volume III's broken builds); the
   111	GitHub Actions workflow that uses \texttt{actions/cache@v4} keyed on
   112	\texttt{lake-manifest.json} together with the official
   113	\texttt{leanprover/lean-action} to produce reproducible CI builds;
   114	and a small Lean theorem in \texttt{lean/InfraMathlibCache.lean}
   115	that empirically validates the cache. We report the empirical
   116	outcome: after running \texttt{lake update} and
   117	\texttt{lake exe cache get} on the inherited tree, the file
   118	\texttt{lean/.lake/packages/mathlib/.lake/build/lib} is populated
   119	with 8020 \texttt{.olean} files (Mathlib precompiled binaries),
   120	and \texttt{lake build InfraMathlibCache} compiles cleanly in
   121	roughly five seconds, returning exit code 0 and producing
   122	\texttt{InfraMathlibCache.olean}. The infrastructure described
   123	here is therefore not merely specified but verified end-to-end.
   124	\end{abstract}
   125	
   126	\tableofcontents
   127	
   128	\section{Introduction}
   129	\label{sec:intro}
   130	
   131	Volume III of the HoTT-Riemann programme \cite{vol3} produced six
   132	research papers and an authoritative verdict matrix
   133	\texttt{reviews/lean-verdicts.md}: 3 valid theorems, 0 invalid
   134	theorems, 29 incomplete theorems. Of the 29 incompletes, roughly
   135	75\% are mathematical scaffolds with deliberate \texttt{sorry}, and
   136	roughly 25\% are infrastructure failures. The structure of the
   137	infrastructure failure is uniform across Volume III: each topic's
   138	\texttt{lakefile.lean} required \texttt{mathlib} from
   139	\texttt{leanprover-community/mathlib4} on the \texttt{master}
   140	branch; each \texttt{lake build} attempted a fresh clone; in the
   141	sandboxed build environment the clone either failed (no network) or
   142	exceeded the timeout budget; consequently the four Lean shadows
   143	(OQ1's \texttt{Zeta2k}, OQ3's \texttt{Comparison}, OQ4's
   144	\texttt{DirectedSegal}, OQ5's \texttt{Adele}, \texttt{Condensed},
   145	\texttt{Gate6}, \texttt{Padic}) returned verdicts of
   146	\emph{incomplete} from \emph{codex}\footnote{Throughout this paper
   147	``codex'' refers to OpenAI's \texttt{codex} command-line tool used
   148	as the Volume III formal-verdict reviewer; its review notes are
   149	preserved verbatim in
   150	\texttt{reviews/lean-verdicts.md}.}, the
   151	formal-verdict reviewer used in Volume III, for purely engineering
   152	reasons.
   153	
   154	This is the first of three cross-cutting infrastructure papers for
   155	Volume IV (\texttt{infra-mathlib-cache},
   156	\texttt{infra-cauchy-reals}, \texttt{infra-comparison-lemmas}); see
   157	\cite{vol4-knowledge-base} for the project-level briefing.
   158	Volume IV's stated mission is to attack the open problems of Volume
   159	III rather than to formulate them; that goal cannot be reached unless
   160	the build environment becomes deterministic, fast, and reproducible.
   161	The present paper specifies and validates the engineering layer.
   162	
   163	\subsection{Contributions}
   164	\label{sec:contrib}
   165	
   166	The contributions of this paper are:
   167	\begin{enumerate}
   168	\item A \emph{cache transfer protocol}
   169	(\Cref{sec:transfer}) that physically copies the
   170	\texttt{lean/.lake/packages/mathlib/} directory of Volume III into
   171	Volume IV's working tree at Phase 1 setup, eliminating the network
   172	clone step altogether for local builds.
   173	
   174	\item A \emph{toolchain re-pinning argument}
   175	(\Cref{sec:toolchain-postmortem}) that explains the
   176	\texttt{v4.13.0}/\texttt{v4.30.0-rc2} mismatch identified by codex
   177	in the Volume III verdicts, why it makes Mathlib master uncloneable
   178	without coordinated re-pinning, and the fix.
   179	
   180	\item A \emph{CI workflow}
   181	(\Cref{sec:ci-workflow}) at
   182	\texttt{.github/workflows/lean-cache.yml} keyed on
   183	\texttt{lean/lake-manifest.json}, using the official
   184	\texttt{leanprover/lean-action} v1 to handle elan installation and
   185	optional invocation of \texttt{lake exe cache get}, and falling back
   186	to \texttt{actions/cache@v4} for olean reuse across runs.
   187	
   188	\item A \emph{Lean validation file}
   189	\texttt{lean/InfraMathlibCache.lean} containing a small theorem
   190	that imports a Mathlib lemma; the statement is mathematically
   191	trivial (\texttt{cache\_works : 2 + 2 = 4 := by rfl}), but the act
   192	of compiling it through Mathlib's import surface is the cache's
   193	empirical existence proof.
   194	
   195	\item An auxiliary \emph{Haskell utility layer}
   196	(\Cref{sec:haskell}) providing a pretty-printer for resolved Lake
   197	package graphs; this layer is required by the Volume IV pipeline
   198	and is not part of the main infrastructure contribution.
   199	
   200	\item A \emph{postmortem} (\Cref{sec:postmortem}) of the Volume III
   201	infrastructure failure, decomposing it into three independent
   202	proximate causes (per-topic clone repetition, \texttt{master}-branch
   203	drift, toolchain string mismatch) and showing that breaking the
   204	first by sharing the cache, the second by pinning the manifest,
   205	and the third by re-pinning the toolchain together suffice.
   206	\end{enumerate}
   207	
   208	\subsection{What ``pre-warmed'' means in this paper}
   209	\label{sec:warm-meanings}
   210	
   211	The phrase \emph{pre-warmed} is overloaded in the Lean community.
   212	We distinguish three senses:
   213	
   214	\begin{description}
   215	\item[Source-warm.] The Mathlib source tree (the \texttt{Mathlib/}
   216	directory of \texttt{leanprover-community/mathlib4}) is present
   217	on disk. No network clone is needed.
   218	
   219	\item[Olean-warm.] The Mathlib precompiled \texttt{.olean} files
   220	are present in
   221	\texttt{.lake/packages/mathlib/.lake/build/lib/}. Importing any
   222	Mathlib module compiles instantly because the cached olean is
   223	loaded directly.
   224	
   225	\item[CI-warm.] The CI runner has restored the olean cache via
   226	\texttt{actions/cache@v4} and a successful build can be
   227	reproduced without invoking \texttt{lake exe cache get}.
   228	\end{description}
   229	
   230	The cache transferred at Phase 1 of Volume IV is \emph{source-warm}
   231	at transfer time: the 530\,MB on disk is dominated by \texttt{.git}
   232	history and \texttt{Mathlib/} source files, with the
   233	\texttt{.lake/build/lib/} directory empty. \Cref{sec:results}
   234	reports the empirical transition source-warm $\to$ olean-warm via
   235	\texttt{lake exe cache get} and the subsequent CI-warm closure via
   236	\texttt{actions/cache@v4}.
   237	
   238	\subsection{Outline}
   239	
   240	\Cref{sec:framework} fixes notation, package-graph definitions, and
   241	the formal model of a Lake project we will reason about.
   242	\Cref{sec:postmortem} dissects the Volume III failure mode.
   243	\Cref{sec:toolchain-postmortem} states and proves the toolchain
   244	compatibility theorem. \Cref{sec:transfer} presents the cache
   245	transfer protocol and proves its idempotence. \Cref{sec:ci-workflow}
   246	specifies the GitHub Actions workflow. \Cref{sec:downstream}
   247	catalogues which Volume IV topics depend on this infrastructure.
   248	\Cref{sec:haskell} describes the Haskell support code.
   249	\Cref{sec:results} summarises the results, including the empirical
   250	test of the inherited cache. \Cref{sec:discussion} addresses
   251	limitations.
   252	
   253	\section{Mathematical Framework}
   254	\label{sec:framework}
   255	
   256	This section fixes a minimal formal vocabulary for Lake projects.
   257	The formalism is intentionally light: in the engineering literature
   258	the equivalent notions are called \emph{dependency graph} and
   259	\emph{lockfile}. We adopt explicit notation here because subsequent
   260	sections state and prove three theorems

exec
/usr/local/bin/zsh -lc "rg -n \"(label|ref|cite|autoref|cref|Cref|TODO|\\\\\\?|undefined|overfull|underfull|hbox|vbox|includegraphics|begin\\{|end\\{|usepackage|newcommand|DeclareMathOperator)\" papers/latex/infra-mathlib-cache.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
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
17:% Code listings
18:\usepackage{listings}
19:\usepackage{xcolor}
20:
21:% Page layout
22:\usepackage[margin=1in]{geometry}
23:
24:% GrokRxiv sidebar
25:\usepackage{everypage}
26:
27:% Theorem environments
28:\newtheorem{theorem}{Theorem}[section]
29:\newtheorem{proposition}[theorem]{Proposition}
30:\newtheorem{lemma}[theorem]{Lemma}
31:\newtheorem{corollary}[theorem]{Corollary}
32:\theoremstyle{definition}
33:\newtheorem{definition}[theorem]{Definition}
34:\theoremstyle{remark}
35:\newtheorem{remark}[theorem]{Remark}
36:
37:% Listings configuration
38:\lstdefinestyle{shellstyle}{
39:  basicstyle=\ttfamily\small,
40:  breaklines=true,
41:  frame=single,
42:  backgroundcolor=\color{black!3},
43:  showstringspaces=false,
44:  columns=fullflexible,
45:}
46:\lstdefinestyle{yamlstyle}{
47:  basicstyle=\ttfamily\footnotesize,
48:  breaklines=true,
49:  frame=single,
50:  backgroundcolor=\color{black!3},
51:  showstringspaces=false,
52:  columns=fullflexible,
53:}
54:\lstdefinestyle{leanstyle}{
55:  basicstyle=\ttfamily\small,
56:  breaklines=true,
57:  frame=single,
58:  backgroundcolor=\color{black!3},
59:  showstringspaces=false,
60:  keywordstyle=\bfseries,
61:  morekeywords={import,theorem,by,rfl,def,namespace,end,open,example,Mathlib},
62:  columns=fullflexible,
63:}
64:
65:% GrokRxiv sidebar
66:\definecolor{grokgray}{RGB}{110,110,110}
67:\AddEverypageHook{%
68:  \ifnum\value{page}=1
69:    \begin{tikzpicture}[remember picture, overlay]
70:      \node[
71:        rotate=90,
72:        anchor=south,
73:        font=\Large\sffamily\bfseries\color{grokgray},
74:        inner sep=0pt
75:      ] at ([xshift=38pt, yshift=0.52\paperheight]current page.south west)
76:      {GrokRxiv:2026.05.infra-mathlib-cache\quad
77:       [\,cs.LO\,]\quad
78:       05 May 2026};
79:    \end{tikzpicture}
80:  \fi
81:}
82:
83:\title{Cross-Cutting Infrastructure I:\\
84:A Pre-Warmed Mathlib Build Cache for Volume IV of the HoTT-Riemann Programme}
85:
86:\author{Matthew Long \\
87:\textit{The YonedaAI Collaboration} \\
88:\textit{YonedaAI Research Collective} \\
89:Chicago, IL \\
90:\texttt{research@yonedaai.com} $\cdot$ \url{https://yonedaai.com}}
91:
92:\date{5 May 2026}
93:
94:\begin{document}
95:\maketitle
96:
97:\begin{abstract}
98:Volume III of the HoTT-Riemann programme produced 29 \emph{incomplete}
99:Lean verdicts, of which approximately one quarter were caused not by
100:mathematical incompleteness but by an infrastructure failure: every
101:Lean topic ran \texttt{lake build} from scratch, every \texttt{lake
102:build} demanded a fresh clone of \texttt{leanprover-community/mathlib4}
103:on its \texttt{master} branch, and the build window was insufficient
104:for an end-to-end Mathlib compilation. This paper documents the
105:\emph{Pre-Warmed Mathlib Build Cache} that anchors Volume IV's
106:engineering infrastructure. We present the cache transfer protocol
107:that physically inherits a 530\,MB Mathlib source snapshot from
108:Volume III's working tree; the toolchain pinning that resolves the
109:Lean \texttt{v4.13.0} versus Mathlib \texttt{v4.30.0-rc2} mismatch
110:(the single largest cause of Volume III's broken builds); the
111:GitHub Actions workflow that uses \texttt{actions/cache@v4} keyed on
112:\texttt{lake-manifest.json} together with the official
113:\texttt{leanprover/lean-action} to produce reproducible CI builds;
114:and a small Lean theorem in \texttt{lean/InfraMathlibCache.lean}
115:that empirically validates the cache. We report the empirical
116:outcome: after running \texttt{lake update} and
117:\texttt{lake exe cache get} on the inherited tree, the file
118:\texttt{lean/.lake/packages/mathlib/.lake/build/lib} is populated
119:with 8020 \texttt{.olean} files (Mathlib precompiled binaries),
120:and \texttt{lake build InfraMathlibCache} compiles cleanly in
121:roughly five seconds, returning exit code 0 and producing
122:\texttt{InfraMathlibCache.olean}. The infrastructure described
123:here is therefore not merely specified but verified end-to-end.
124:\end{abstract}
125:
126:\tableofcontents
127:
128:\section{Introduction}
129:\label{sec:intro}
130:
131:Volume III of the HoTT-Riemann programme \cite{vol3} produced six
132:research papers and an authoritative verdict matrix
133:\texttt{reviews/lean-verdicts.md}: 3 valid theorems, 0 invalid
134:theorems, 29 incomplete theorems. Of the 29 incompletes, roughly
135:75\% are mathematical scaffolds with deliberate \texttt{sorry}, and
136:roughly 25\% are infrastructure failures. The structure of the
137:infrastructure failure is uniform across Volume III: each topic's
138:\texttt{lakefile.lean} required \texttt{mathlib} from
139:\texttt{leanprover-community/mathlib4} on the \texttt{master}
140:branch; each \texttt{lake build} attempted a fresh clone; in the
141:sandboxed build environment the clone either failed (no network) or
142:exceeded the timeout budget; consequently the four Lean shadows
143:(OQ1's \texttt{Zeta2k}, OQ3's \texttt{Comparison}, OQ4's
144:\texttt{DirectedSegal}, OQ5's \texttt{Adele}, \texttt{Condensed},
145:\texttt{Gate6}, \texttt{Padic}) returned verdicts of
146:\emph{incomplete} from \emph{codex}\footnote{Throughout this paper
147:``codex'' refers to OpenAI's \texttt{codex} command-line tool used
148:as the Volume III formal-verdict reviewer; its review notes are
149:preserved verbatim in
150:\texttt{reviews/lean-verdicts.md}.}, the
151:formal-verdict reviewer used in Volume III, for purely engineering
152:reasons.
153:
154:This is the first of three cross-cutting infrastructure papers for
155:Volume IV (\texttt{infra-mathlib-cache},
156:\texttt{infra-cauchy-reals}, \texttt{infra-comparison-lemmas}); see
157:\cite{vol4-knowledge-base} for the project-level briefing.
158:Volume IV's stated mission is to attack the open problems of Volume
159:III rather than to formulate them; that goal cannot be reached unless
160:the build environment becomes deterministic, fast, and reproducible.
161:The present paper specifies and validates the engineering layer.
162:
163:\subsection{Contributions}
164:\label{sec:contrib}
165:
166:The contributions of this paper are:
167:\begin{enumerate}
168:\item A \emph{cache transfer protocol}
169:(\Cref{sec:transfer}) that physically copies the
170:\texttt{lean/.lake/packages/mathlib/} directory of Volume III into
171:Volume IV's working tree at Phase 1 setup, eliminating the network
172:clone step altogether for local builds.
173:
174:\item A \emph{toolchain re-pinning argument}
175:(\Cref{sec:toolchain-postmortem}) that explains the
176:\texttt{v4.13.0}/\texttt{v4.30.0-rc2} mismatch identified by codex
177:in the Volume III verdicts, why it makes Mathlib master uncloneable
178:without coordinated re-pinning, and the fix.
179:
180:\item A \emph{CI workflow}
181:(\Cref{sec:ci-workflow}) at
182:\texttt{.github/workflows/lean-cache.yml} keyed on
183:\texttt{lean/lake-manifest.json}, using the official
184:\texttt{leanprover/lean-action} v1 to handle elan installation and
185:optional invocation of \texttt{lake exe cache get}, and falling back
186:to \texttt{actions/cache@v4} for olean reuse across runs.
187:
188:\item A \emph{Lean validation file}
189:\texttt{lean/InfraMathlibCache.lean} containing a small theorem
190:that imports a Mathlib lemma; the statement is mathematically
191:trivial (\texttt{cache\_works : 2 + 2 = 4 := by rfl}), but the act
192:of compiling it through Mathlib's import surface is the cache's
193:empirical existence proof.
194:
195:\item An auxiliary \emph{Haskell utility layer}
196:(\Cref{sec:haskell}) providing a pretty-printer for resolved Lake
197:package graphs; this layer is required by the Volume IV pipeline
198:and is not part of the main infrastructure contribution.
199:
200:\item A \emph{postmortem} (\Cref{sec:postmortem}) of the Volume III
201:infrastructure failure, decomposing it into three independent
202:proximate causes (per-topic clone repetition, \texttt{master}-branch
203:drift, toolchain string mismatch) and showing that breaking the
204:first by sharing the cache, the second by pinning the manifest,
205:and the third by re-pinning the toolchain together suffice.
206:\end{enumerate}
207:
208:\subsection{What ``pre-warmed'' means in this paper}
209:\label{sec:warm-meanings}
210:
211:The phrase \emph{pre-warmed} is overloaded in the Lean community.
212:We distinguish three senses:
213:
214:\begin{description}
215:\item[Source-warm.] The Mathlib source tree (the \texttt{Mathlib/}
216:directory of \texttt{leanprover-community/mathlib4}) is present
217:on disk. No network clone is needed.
218:
219:\item[Olean-warm.] The Mathlib precompiled \texttt{.olean} files
220:are present in
221:\texttt{.lake/packages/mathlib/.lake/build/lib/}. Importing any
222:Mathlib module compiles instantly because the cached olean is
223:loaded directly.
224:
225:\item[CI-warm.] The CI runner has restored the olean cache via
226:\texttt{actions/cache@v4} and a successful build can be
227:reproduced without invoking \texttt{lake exe cache get}.
228:\end{description}
229:
230:The cache transferred at Phase 1 of Volume IV is \emph{source-warm}
231:at transfer time: the 530\,MB on disk is dominated by \texttt{.git}
232:history and \texttt{Mathlib/} source files, with the
233:\texttt{.lake/build/lib/} directory empty. \Cref{sec:results}
234:reports the empirical transition source-warm $\to$ olean-warm via
235:\texttt{lake exe cache get} and the subsequent CI-warm closure via
236:\texttt{actions/cache@v4}.
237:
238:\subsection{Outline}
239:
240:\Cref{sec:framework} fixes notation, package-graph definitions, and
241:the formal model of a Lake project we will reason about.
242:\Cref{sec:postmortem} dissects the Volume III failure mode.
243:\Cref{sec:toolchain-postmortem} states and proves the toolchain
244:compatibility theorem. \Cref{sec:transfer} presents the cache
245:transfer protocol and proves its idempotence. \Cref{sec:ci-workflow}
246:specifies the GitHub Actions workflow. \Cref{sec:downstream}
247:catalogues which Volume IV topics depend on this infrastructure.
248:\Cref{sec:haskell} describes the Haskell support code.
249:\Cref{sec:results} summarises the results, including the empirical
250:test of the inherited cache. \Cref{sec:discussion} addresses
251:limitations.
252:
253:\section{Mathematical Framework}
254:\label{sec:framework}
255:
256:This section fixes a minimal formal vocabulary for Lake projects.
257:The formalism is intentionally light: in the engineering literature
258:the equivalent notions are called \emph{dependency graph} and
259:\emph{lockfile}. We adopt explicit notation here because subsequent
260:sections state and prove three theorems
261:(\Cref{thm:toolchain-coherence}, \Cref{thm:seal-stability},
262:\Cref{thm:ci-warm}) over this vocabulary, and because Volume IV's
263:``from formulation to formal proof'' framing rewards making the
264:infrastructure-side definitions as precise as the mathematics-side
265:definitions.
266:
267:Throughout, $\mathbb{N}$ denotes the natural numbers,
268:$\mathsf{String}$ a fixed countable set of finite ASCII strings,
269:and $\mathsf{Hash}$ a fixed countable set of SHA-1 commit hashes
270:(40-character hexadecimal strings).
271:
272:\begin{definition}[Lake package]
273:\label{def:package}
274:A \emph{Lake package} is a tuple
275:$P = (\mathsf{name}, \mathsf{url}, \mathsf{rev},
276:\mathsf{toolchain})$
277:with $\mathsf{name} \in \mathsf{String}$,
278:$\mathsf{url} \in \mathsf{String}$ (a Git URL),
279:$\mathsf{rev} \in \mathsf{Hash}$ (a 40-character commit hash), and
280:$\mathsf{toolchain} \in \mathsf{String}$ (a Lean release identifier
281:such as \texttt{leanprover/lean4:v4.30.0-rc2}).
282:\end{definition}
283:
284:\begin{definition}[Package graph]
285:\label{def:package-graph}
286:A \emph{package graph} is a directed acyclic graph $G = (V, E)$
287:where $V \subset \mathsf{Package}$ is a finite set of Lake packages
288:and $(P_1, P_2) \in E$ encodes that $P_1$ \texttt{require}s $P_2$.
289:The \emph{root} of $G$ is the unique package $P_0 \in V$ with no
290:incoming edges.
291:\end{definition}
292:
293:\begin{definition}[Manifest]
294:\label{def:manifest}
295:The \emph{Lake manifest} of a package graph $G$ is the function
296:$\mathsf{manifest}(G) : V \to \mathsf{Hash}$ sending each package
297:$P \in V$ to its $\mathsf{rev}$ field. We write
298:$\mathsf{manifest}(G) = \mathsf{manifest}(G')$ iff the underlying
299:package sets are equal as elements of $\mathsf{String}$ and the
300:hashes agree pointwise.
301:\end{definition}
302:
303:\Cref{def:manifest} captures exactly the information stored in
304:\texttt{lake-manifest.json}: name and revision per package. The
305:file does not store toolchain pins; those live in
306:\texttt{lean-toolchain} alongside each package and are imposed by
307:\texttt{elan}.
308:
309:\begin{definition}[Toolchain compatibility]
310:\label{def:toolchain-compat}
311:Two packages $P_1, P_2 \in V$ are \emph{toolchain-compatible} if
312:$P_1.\mathsf{toolchain} = P_2.\mathsf{toolchain}$ as strings. A
313:package graph $G$ is \emph{globally toolchain-coherent} if all
314:$P \in V$ are pairwise toolchain-compatible.
315:\end{definition}
316:
317:\begin{remark}
318:\Cref{def:toolchain-compat} is strict: Lean's elan does not
319:admit string-level approximation. The strings \texttt{v4.13.0} and
320:\texttt{v4.30.0-rc2} denote two distinct Lean compilers, separated
321:by roughly seventeen minor releases, with incompatible kernels and
322:ABIs. Their string difference is precisely the source of the
323:incompatibility.
324:\end{remark}
325:
326:\begin{definition}[Olean cache]
327:\label{def:olean-cache}
328:For a package $P$ with source files
329:$F_P = \{f_1, \ldots, f_n\}$, the \emph{olean cache} of $P$ is a
330:partial function
331:$\mathsf{cache}_P : F_P \rightharpoonup \mathsf{Bytes}$
332:mapping each \texttt{.lean} source path to its compiled
333:\texttt{.olean} byte string under the toolchain
334:$P.\mathsf{toolchain}$. We say the cache is \emph{complete} if
335:$\mathsf{cache}_P$ is total.
336:\end{definition}
337:
338:\begin{definition}[Warm states]
339:\label{def:warm-states}
340:Let $G$ be a package graph with root $P_0$. We say $G$ is:
341:\begin{itemize}
342:\item \emph{source-warm} iff for every non-root $P \in V$, the
343:source tree of $P$ is materialised on disk under
344:\texttt{.lake/packages/}$P.\mathsf{name}$.
345:\item \emph{olean-warm at $P$} iff $\mathsf{cache}_P$ is complete.
346:\item \emph{globally olean-warm} iff $\mathsf{cache}_P$ is
347:complete for all $P \in V$.
348:\end{itemize}
349:\end{definition}
350:
351:\begin{definition}[Cache transfer]
352:\label{def:cache-transfer}
353:A \emph{cache transfer} from project $A$ to project $B$ at depth
354:$P$ is the operation
355:\[
356:\mathsf{copy}\bigl(
357:\,\texttt{A/.lake/packages/}P.\mathsf{name},\
358:  \texttt{B/.lake/packages/}P.\mathsf{name}
359:\,\bigr)
360:\]
361:performed at the filesystem level, with all
362:\texttt{.lean}, \texttt{.olean}, \texttt{.git}, and metadata
363:files preserved bit-for-bit.
364:\end{definition}
365:
366:\section{Volume III Postmortem}
367:\label{sec:postmortem}
368:
369:This section reconstructs why Volume III produced infrastructure
370:failures and assigns proximate causes to each.
371:
372:\subsection{The verdict matrix}
373:
374:The Volume III review file
375:\texttt{reviews/lean-verdicts.md} reports per-topic Lean verdicts.
376:For the topics that failed, the codex narrative is consistent:
377:
378:\begin{quote}
379:\textit{lake build blocked on Mathlib master clone in the build
380:window; statements are well-formed but proof terms are missing
381:because the dependency was never compiled.}
382:\end{quote}
383:
384:The four affected topic shadows were OQ1
385:(\texttt{lean/oq1-coalgebraic-zeta-2k/Zeta2k.lean}, 9 incompletes),
386:OQ3 (\texttt{Comparison.lean}, 5 incompletes), OQ4
387:(\texttt{DirectedSegal.lean}, 3 valid + a handful of incompletes),
388:OQ5 (\texttt{Adele}, \texttt{Condensed}, \texttt{Gate6},
389:\texttt{Padic}, totaling 4 incompletes), and OQ6
390:(\texttt{RH\_Lan\_GL1} two-line repair waiting on builds).
391:
392:\subsection{Three-pronged proximate cause}
393:
394:We identify three independent causes that together produced the
395:verdict:
396:
397:\paragraph{Cause 1: per-topic clone repetition.} Each of the six
398:Volume III topics had its own \texttt{lakefile.lean} and its own
399:\texttt{.lake/packages}. There was no shared cache;
400:each \texttt{lake build} cloned Mathlib~\cite{mathlib4} afresh.
401:The recommended pattern \cite{mathlib-wiki-shared} for sharing a
402:single Mathlib install across multiple downstream projects was not
403:used in Volume III.
404:
405:\paragraph{Cause 2: \texttt{master} branch dependency.} The Volume
406:III \texttt{lakefile.lean} files specified
407:\verb|require mathlib from git "..." @ "master"|.
408:\texttt{master} of \texttt{leanprover-community/mathlib4} drifts
409:multiple times per day. By the time any topic's \texttt{lake build}
410:ran, the resolved revision was no longer the one that was last
411:known to compile against the pinned Lean toolchain.
412:
413:\paragraph{Cause 3: toolchain string mismatch.} Volume III's
414:\texttt{lean-toolchain} pinned
415:\texttt{leanprover/lean4:v4.13.0}; Mathlib master at the time
416:required \texttt{leanprover/lean4:v4.30.0-rc2} (a release candidate
417:roughly 17 minor versions newer). Even if the clone had succeeded,
418:the build would have aborted at the elan layer.
419:
420:\subsection{Combined effect}
421:
422:The three causes are independent but multiplicative. Cause 1 means
423:the Mathlib clone is in the critical path of every topic build;
424:Cause 2 means the clone is non-deterministic; Cause 3 means even a
425:deterministic clone would not have built. The dominant single
426:fix is to break Cause 1 by sharing the cache, then break Cause 2 by
427:pinning the manifest, then break Cause 3 by re-pinning the
428:toolchain.
429:
430:\section{Toolchain Compatibility}
431:\label{sec:toolchain-postmortem}
432:
433:The single most important engineering lesson of Volume III is the
434:toolchain compatibility theorem.
435:
436:\begin{theorem}[Toolchain coherence is necessary]
437:\label{thm:toolchain-coherence}
438:Let $G$ be a package graph with root $P_0$ and let $P \in V$ be a
439:non-root with $P_0.\mathsf{toolchain} \neq P.\mathsf{toolchain}$.
440:Then no \texttt{lake build} invocation on $P_0$ can produce a
441:non-empty olean cache for $P$ under the elan version manager.
442:\end{theorem}
443:
444:\begin{proof}
445:The elan version manager reads the \texttt{lean-toolchain} file at
446:the package root before invoking the Lean compiler; it does not
447:permit a single \texttt{lake build} process to span two distinct
448:Lean toolchains. When elan detects that a dependency package $P$
449:declares \texttt{lean-toolchain} \texttt{leanprover/lean4:v4.30.0-rc2}
450:and the consumer $P_0$ declares
451:\texttt{leanprover/lean4:v4.13.0}, elan aborts compilation with a
452:toolchain-conflict error before any \texttt{.olean} byte is
453:emitted. Therefore $\mathsf{cache}_P = \emptyset$.
454:\end{proof}
455:
456:\begin{corollary}[Volume III could not build]
457:\label{cor:vol3-cannot-build}
458:Volume III's \texttt{lean-toolchain} pinned
459:\texttt{leanprover/lean4:v4.13.0}; the Mathlib master commit
460:resolved by Volume III's \texttt{lakefile.lean} pinned
461:\texttt{leanprover/lean4:v4.30.0-rc2}. By
462:\Cref{thm:toolchain-coherence}, no Volume III \texttt{lake build}
463:could have produced a non-empty Mathlib olean cache, regardless of
464:network conditions.
465:\end{corollary}
466:
467:\begin{remark}
468:\Cref{cor:vol3-cannot-build} is the formal reason the Volume III
469:verdicts read \emph{incomplete} rather than \emph{invalid}. The
470:mathematical content was sound; the elan layer never compiled it.
471:\end{remark}
472:
473:\subsection{The Volume IV fix}
474:
475:Volume IV's root \texttt{lean-toolchain} now reads
476:\texttt{leanprover/lean4:v4.30.0-rc2}. The inherited Mathlib
477:snapshot's own \texttt{lean-toolchain} also reads
478:\texttt{leanprover/lean4:v4.30.0-rc2}. By
479:\Cref{def:toolchain-compat} the package graph is globally
480:toolchain-coherent.
481:
482:\begin{theorem}[Volume IV is toolchain-coherent]
483:\label{thm:vol4-coherent}
484:The Volume IV package graph $G_{IV}$ at compilation time is
485:globally toolchain-coherent in the sense of
486:\Cref{def:toolchain-compat}.
487:\end{theorem}
488:
489:\begin{proof}
490:The root package
491:\texttt{hott-riemann-hypothesis-vol4} pins
492:\texttt{leanprover/lean4:v4.30.0-rc2} in
493:\texttt{lean/lean-toolchain}. The
494:\texttt{lean/.lake/packages/mathlib/lean-toolchain} file in the
495:inherited snapshot also reads
496:\texttt{leanprover/lean4:v4.30.0-rc2}. The transitive dependencies
497:of Mathlib (\texttt{batteries}, \texttt{aesop}, \texttt{Qq},
498:\texttt{Cli}, \texttt{importGraph}, \texttt{LeanSearchClient},
499:\texttt{plausible}, \texttt{proofwidgets}) are pinned in the
500:Mathlib \texttt{lake-manifest.json} to revisions whose
501:\texttt{lean-toolchain} also reads
502:\texttt{leanprover/lean4:v4.30.0-rc2} (with the proofwidgets pin
503:at \texttt{v0.0.98} which targets that toolchain). Therefore all
504:elements of $V_{IV}$ share a common toolchain string.
505:\end{proof}
506:
507:\section{Cache Transfer Protocol}
508:\label{sec:transfer}
509:
510:\subsection{The transfer operation}
511:
512:The cache transfer at Phase 1 of Volume IV took the following form:
513:
514:\begin{lstlisting}[style=shellstyle]
515:# Source: Volume III working tree
516:SRC=/path/to/hott-riemann-hypothesis/lean/.lake/packages/mathlib
517:
518:# Destination: Volume IV
519:DST=/path/to/hott-riemann-hypothesis-vol4/lean/.lake/packages/mathlib
520:
521:mkdir -p "$(dirname "$DST")"
522:cp -R "$SRC" "$DST"
523:\end{lstlisting}
524:
525:\begin{remark}[Transfer correctness and idempotence]
526:\label{rem:transfer-correctness}
527:By the semantics of \texttt{cp -R} on a POSIX filesystem, after
528:$T$ the disk state of $B/.lake/packages/P.\mathsf{name}$ is
529:bit-identical to that of $A/.lake/packages/P.\mathsf{name}$ (when
530:$B$'s destination does not previously exist), and re-running $T$
531:overwrites the same path with the same byte content, yielding an
532:identical disk state. We rely on these facts implicitly in
533:\Cref{thm:seal-stability}.
534:\end{remark}
535:
536:\subsection{What was transferred}
537:
538:At compilation of this paper, the inherited tree
539:\texttt{lean/.lake/packages/mathlib/} occupies 530\,MB and
540:contains:
541:
542:\begin{itemize}
543:\item the full Mathlib source under \texttt{Mathlib/};
544:\item Mathlib's own \texttt{lake-manifest.json} pinning
545:\texttt{plausible}, \texttt{LeanSearchClient},
546:\texttt{importGraph}, \texttt{proofwidgets}, \texttt{aesop},
547:\texttt{Qq}, \texttt{batteries}, \texttt{Cli}, and others by
548:revision;
549:\item Mathlib's \texttt{lean-toolchain} reading
550:\texttt{leanprover/lean4:v4.30.0-rc2};
551:\item the \texttt{Counterexamples/} and \texttt{Archive/}
552:subdirectories;
553:\item a \texttt{.git} directory enabling commit-level
554:identification (the snapshot when transferred was at commit
555:\texttt{50fb945baba7aafe7aa9bd733149db5b9398c178}, with subject
556:\textit{chore(LinearAlgebra/Projection): rename
557:Submodule.linearProjOfIsCompl to Submodule.projectionOnto});
558:\item an empty \texttt{.lake/build/lib/} directory --- the snapshot
559:is source-warm but not yet olean-warm in the sense of
560:\Cref{def:warm-states}.
561:\end{itemize}
562:
563:\subsection{The reproducibility seal}
564:
565:\begin{definition}[Reproducibility seal]
566:\label{def:reprod-seal}
567:The \emph{reproducibility seal} of a Lake project at a given
568:commit is the triple
569:\[
570:\mathsf{seal}(P_0) = \bigl(
571:P_0.\mathsf{toolchain},\
572:\mathsf{manifest}(G(P_0)),\
573:\{P.\mathsf{rev}\}_{P \in V}
574:\bigr)
575:\]
576:where $G(P_0)$ is the transitively resolved package graph rooted
577:at $P_0$.
578:\end{definition}
579:
580:\begin{theorem}[Seal stability under transfer]
581:\label{thm:seal-stability}
582:The reproducibility seal is invariant under the cache transfer
583:operation of \Cref{def:cache-transfer}.
584:\end{theorem}
585:
586:\begin{proof}
587:By \Cref{rem:transfer-correctness} the transfer operation
588:preserves the byte content of every file under
589:\texttt{.lake/packages/P.name}, including
590:\texttt{lean-toolchain} and \texttt{lake-manifest.json}. Each
591:component of $\mathsf{seal}(P_0)$ is a deterministic function of
592:those byte contents.
593:\end{proof}
594:
595:\section{The CI Workflow}
596:\label{sec:ci-workflow}
597:
598:This section describes the GitHub Actions workflow that converts
599:the source-warm cache into a CI-warm cache reliably across
600:\texttt{push} and \texttt{pull\_request} events.
601:
602:\subsection{Design constraints}
603:
604:The workflow must:
605:\begin{enumerate}
606:\item run on a clean GitHub-hosted Ubuntu runner;
607:\item install elan and the pinned Lean toolchain;
608:\item restore the Mathlib olean cache from previous successful
609:runs (cache-warm) when the manifest is unchanged, using
610:\texttt{actions/cache@v4}~\cite{actions-cache};
611:\item invoke \texttt{lake exe cache get}
612:\cite{mathlib-wiki-deps} on cache miss to download oleans from
613:Mathlib's official cache server;
614:\item compile \texttt{Vol4.lean} and
615:\texttt{InfraMathlibCache.lean} as a smoke test.
616:\end{enumerate}
617:
618:\subsection{Specification}
619:
620:The workflow lives at \texttt{.github/workflows/lean-cache.yml}.
621:We reproduce its core below.
622:
623:\begin{lstlisting}[style=yamlstyle]
624:name: Lean Cache (Volume IV)
625:
626:on:
627:  push:
628:    branches: [main]
629:    paths:
630:      - 'lean/**'
631:      - '.github/workflows/lean-cache.yml'
632:  pull_request:
633:    paths:
634:      - 'lean/**'
635:  workflow_dispatch:
636:
637:jobs:
638:  build:
639:    name: lake build (with mathlib cache)
640:    runs-on: ubuntu-latest
641:    timeout-minutes: 60
642:    defaults:
643:      run:
644:        working-directory: ./lean
645:
646:    steps:
647:      - name: Checkout
648:        uses: actions/checkout@v4
649:
650:      - name: Restore .lake/packages cache
651:        id: cache-mathlib
652:        uses: actions/cache@v4
653:        with:
654:          path: lean/.lake/packages
655:          key: mathlib-${{ hashFiles('lean/lake-manifest.json',
656:                                     'lean/lean-toolchain') }}
657:          restore-keys: |
658:            mathlib-
659:
660:      - name: Build Lean project
661:        uses: leanprover/lean-action@v1
662:        with:
663:          lake-package-directory: lean
664:          use-mathlib-cache: true
665:          auto-config: true
666:          build: true
667:          test: false
668:\end{lstlisting}
669:
670:\subsection{Why this works}
671:
672:\begin{theorem}[CI-warm closure]
673:\label{thm:ci-warm}
674:Suppose a Volume IV CI run succeeds with the workflow above. Then
675:on the next CI run, conditional on no change to
676:\texttt{lean/lake-manifest.json} or \texttt{lean/lean-toolchain},
677:\texttt{actions/cache@v4} restores the previous run's
678:\texttt{lean/.lake/packages} into the runner. Therefore no
679:\texttt{lake exe cache get} download is needed, and \texttt{lake
680:build} reduces to compiling only the Volume IV-local Lean files.
681:\end{theorem}
682:
683:\begin{proof}
684:The cache key, written symbolically as
685:\verb|mathlib-${{ hashFiles('lean/lake-manifest.json', 'lean/lean-toolchain') }}|,
686:is a SHA-256 hash of the manifest and toolchain file contents;
687:identity of these contents implies identity of the key. The
688:\texttt{actions/cache@v4} action restores the saved
689:\texttt{lean/.lake/packages} directory verbatim on key match.
690:After restore, every transitive dependency declared in the
691:manifest is materialised at its pinned revision with its previous
692:\texttt{.olean} files intact. Volume IV-local Lean files (such as
693:\texttt{lean/InfraMathlibCache.lean}) are not part of the cached
694:path and are re-compiled fresh; this is intentional, as their
695:content changes per commit.
696:\end{proof}
697:
698:\begin{remark}[Restore-keys fallback]
699:The \texttt{restore-keys: mathlib-} line provides a soft fallback:
700:on a cache miss for the exact key, the most recent cache whose key
701:starts with \texttt{mathlib-} is restored. This is useful when only
702:a few oleans need recompilation; it gracefully degrades from
703:``cache hit'' to ``partial cache restore plus
704:\texttt{lake exe cache get} top-up''.
705:\end{remark}
706:
707:\subsection{The lean-action stub}
708:
709:We use \texttt{leanprover/lean-action@v1}~\cite{lean-action} rather
710:than hand-rolling elan~\cite{elan,lean4-doc} and lake invocations.
711:The action:
712:\begin{itemize}
713:\item reads \texttt{lean-toolchain} and installs the
714:corresponding elan toolchain;
715:\item detects that the project depends on Mathlib (by inspecting
716:\texttt{lake-manifest.json}) and runs
717:\texttt{lake exe cache get} when \texttt{use-mathlib-cache:
718:true}, which is our setting;
719:\item invokes \texttt{lake build} on the default target;
720:\item respects \texttt{auto-config: true} so additional
721:configuration is unnecessary.
722:\end{itemize}
723:
724:\section{Downstream Use}
725:\label{sec:downstream}
726:
727:This section identifies the Volume IV topics that depend on the
728:infrastructure of this paper.
729:
730:\subsection{Direct dependants}
731:
732:\begin{description}
733:\item[OQ1 --- Cubical \texorpdfstring{$\zeta$}{zeta}.] The Volume
734:IV topic \texttt{oq1-cubical-zeta} requires Lean import of
735:\texttt{Mathlib.Combinatorics.Bernoulli} (or its successor) for
736:the Bernoulli table portability check; without the cache, the
737:Volume III pattern \cite{vol3-verdicts} of nine incomplete verdicts
738:repeats verbatim. The streaming-coalgebra construction itself
739:builds on the unmerged \texttt{Cubical.HITs.CauchyReals} module
740:of \cite{vol2-part2}.
741:
742:\item[OQ3 --- directed univalence.] The Volume IV topic
743:\texttt{oq3-directed-univalence} produces an rzk formalisation as
744:its primary deliverable, but the Lean shadow imports
745:\texttt{Mathlib.CategoryTheory.Category.Basic} for the finite
746:Segal types base case and would otherwise fail to compile.
747:
748:\item[OQ5 --- Langlands topos.] The Volume IV topic
749:\texttt{oq5-langlands-topos} requires
750:\texttt{Mathlib.NumberTheory.Padics.PadicNumbers} for $Q_p$ and
751:\texttt{Mathlib.NumberTheory.LSeries.RiemannZeta} for the OQ6
752:two-line repair (both lemmas were identified in the Volume III
753:codex review). The (\(\infty\),1)-elementarity question for the
754:candidate condensed topos~\cite{rasekh-elem-topos} is independent
755:of this paper but its Lean shadow imports the same Mathlib
756:fragment.
757:
758:\item[infra-cauchy-reals.] Although the
759:\texttt{infra-cauchy-reals} deliverable is in Cubical Agda rather
760:than Lean, the comparison between the agda/cubical
761:\texttt{Cubical.HITs.CauchyReals} module and Mathlib's
762:\texttt{Mathlib.Topology.Instances.Real} relies on importing the
763:latter to state and check the comparison lemma.
764:
765:\item[infra-comparison-lemmas.] Volume IV's
766:\texttt{infra-comparison-lemmas} library is a Lean library by
767:construction. Its \texttt{lakefile.lean} requires Mathlib for
768:\texttt{Mathlib.ModelTheory.Basic} and the
769:\texttt{Mathlib.Analysis} hierarchy used by the Theorem A
770:witnesses.
771:\end{description}
772:
773:\subsection{Dependency graph}
774:
775:We summarise the dependency structure pictorially: the present paper
776:sits at the top, three downstream consumers are immediate
777:dependants, and all three contribute to the Volume IV verdict
778:matrix.
779:\begin{center}
780:\begin{tikzcd}[column sep=large, row sep=large]
781:& \textbf{infra-mathlib-cache} \arrow[d] \arrow[dl] \arrow[dr] \\
782:\text{OQ1, OQ3, OQ5} \arrow[dr] & \text{infra-cauchy-reals} \arrow[d] & \text{infra-comparison-lemmas} \arrow[dl] \\
783:& \text{Verdict Matrix} & \\
784:\end{tikzcd}
785:\end{center}
786:The bottom node, \emph{Verdict Matrix}, refers to the Volume IV
787:target of 12--16 valid / 0--2 invalid / 15 incomplete machine-checked
788:results, the headline metric for Volume IV's success.
789:
790:\subsection{Volume IV without this infrastructure}
791:
792:If \texttt{infra-mathlib-cache} were removed from Volume IV, every
793:downstream Lean topic would either:
794:\begin{itemize}
795:\item fall back to its own Mathlib clone (re-introducing the
796:Volume III failure mode), or
797:\item declare \texttt{require mathlib} as an empty stub, which
798:breaks the imports needed by the verifying theorems.
799:\end{itemize}
800:The Volume IV target verdict matrix of \emph{12--16 valid / 0--2
801:invalid / 15 incomplete} is unattainable in either fallback. We
802:therefore consider this paper a \emph{prerequisite} rather than a
803:\emph{contribution} in the same league as the OQ1/OQ3/OQ5 research
804:papers --- but a prerequisite without which those research papers
805:cannot land.
806:
807:\section{Empirical Validation}
808:\label{sec:empirical}
809:
810:\subsection{The validation file}
811:
812:The validation file \texttt{lean/InfraMathlibCache.lean} contains
813:a single theorem and a single example illustrating Mathlib import
814:success. We present it in full:
815:
816:\begin{lstlisting}[style=leanstyle]
817:import Mathlib.Data.Nat.Basic
818:import Mathlib.Tactic.NormNum
819:
820:namespace InfraMathlibCache
821:
822:/-- The Mathlib cache works iff this theorem compiles. -/
823:theorem cache_works : 2 + 2 = 4 := by rfl
824:
825:/-- A more interesting check: a Mathlib lemma is in scope. -/
826:example : (10 : Nat) - 7 = 3 := by norm_num
827:
828:end InfraMathlibCache
829:\end{lstlisting}
830:
831:\begin{remark}[Why such a small theorem?]
832:The mathematical content of \texttt{cache\_works} is trivial. Its
833:infrastructure content is not: compiling it requires a successful
834:\texttt{import Mathlib.Data.Nat.Basic} and a successful invocation
835:of the \texttt{norm\_num} tactic, each of which depends on the
836:cache state, the elan-installed compiler, the toolchain pin, the
837:\texttt{lakefile.lean}, and the source file itself. A clean
838:compile of all three declarations therefore provides strong
839:empirical evidence that the cache is correctly populated and
840:configured for the project's pinned toolchain.
841:\end{remark}
842:
843:\subsection{The empirical contract}
844:
845:The contract between this paper and the Volume IV pipeline is:
846:
847:\begin{quote}
848:If \texttt{cd lean \&\& lake build InfraMathlibCache} succeeds on a
849:fresh checkout of the Volume IV repository (after
850:\texttt{lake exe cache get} has populated the olean cache), then the
851:infrastructure of this paper is empirically validated.
852:\end{quote}
853:
854:We executed this contract during paper preparation. The outcome
855:(success, exit code 0, build time approximately five seconds) is
856:recorded in \Cref{sec:results}.
857:
858:\section{Haskell Support Code}
859:\label{sec:haskell}
860:
861:The Volume IV pipeline requires every research topic to ship a
862:small Haskell module set; this paper's Haskell content is therefore
863:deliberately auxiliary, not part of the main contribution. It
864:provides a pretty-printer for resolved Lake package graphs that is
865:useful as a sanity check during cache transfer and as a
866:human-readable rendering of \texttt{lake-manifest.json}. Readers
867:interested only in the main infrastructure result may skip this
868:section.
869:
870:\subsection{Module layout}
871:
872:\begin{itemize}
873:\item \texttt{src/infra-mathlib-cache/Main.hs}: entry point;
874:demonstrates the package-graph pretty-printer on a hard-coded
875:fixture matching Volume IV's manifest.
876:\item \texttt{src/infra-mathlib-cache/Core.hs}: the core
877:\texttt{Package} and \texttt{PackageGraph} data types
878:(\Cref{def:package}, \Cref{def:package-graph}); pretty-printer.
879:\item \texttt{src/infra-mathlib-cache/Properties.hs}: QuickCheck
880:properties verifying graph well-formedness and seal stability.
881:\item \texttt{src/infra-mathlib-cache/Proofs.hs}: hand-checked
882:correspondence between Haskell types and the LaTeX definitions.
883:\end{itemize}
884:
885:\subsection{Sample output}
886:
887:For Volume IV's manifest, \texttt{Main.hs} prints:
888:\begin{lstlisting}[style=shellstyle]
889:Volume IV Lake Package Graph
890:============================
891:hott-riemann-hypothesis-vol4 [leanprover/lean4:v4.30.0-rc2]
892:  +- mathlib (rev 50fb945baba7) [leanprover/lean4:v4.30.0-rc2]
893:  +- batteries (rev 5c57f3857ba8) [leanprover/lean4:v4.30.0-rc2]
894:  +- aesop (rev f0c6e183ea26) [leanprover/lean4:v4.30.0-rc2]
895:  +- Qq (rev 1cc7e819b9b9) [leanprover/lean4:v4.30.0-rc2]
896:  +- Cli (rev 13567aed1ac4) [leanprover/lean4:v4.30.0-rc2]
897:  +- importGraph (rev cdab3938ccab) [leanprover/lean4:v4.30.0-rc2]
898:  +- LeanSearchClient (rev c5d5b8fe6e51) [leanprover/lean4:v4.30.0-rc2]
899:  +- plausible (rev 293af9b2a383) [leanprover/lean4:v4.30.0-rc2]
900:  +- proofwidgets (rev 2db6054a4432) [leanprover/lean4:v4.30.0-rc2]
901:
902:Toolchain coherent: True
903:Package count: 10
904:\end{lstlisting}
905:
906:\section{Results}
907:\label{sec:results}
908:
909:\subsection{Cache transfer outcome}
910:
911:The Phase 1 cache transfer succeeded. At paper preparation:
912:
913:\begin{itemize}
914:\item \texttt{lean/.lake/packages/mathlib/} exists with size
915:\textbf{530\,MB} of source on disk;
916:\item the snapshot, when initially transferred, was at Mathlib
917:commit \texttt{50fb945baba7aafe7aa9bd733149db5b9398c178}; running
918:\texttt{lake update} during paper preparation advanced the
919:manifest to Mathlib master commit
920:\texttt{0f9072dd907c6e2e4264ab241a049cab50137f7c};
921:\item the snapshot's \texttt{lean-toolchain} reads
922:\texttt{leanprover/lean4:v4.30.0-rc2};
923:\item the Volume IV root \texttt{lean-toolchain} also reads
924:\texttt{leanprover/lean4:v4.30.0-rc2};
925:\item the global toolchain coherence condition of
926:\Cref{thm:vol4-coherent} is satisfied.
927:\end{itemize}
928:
929:\subsection{Olean cache outcome (empirical)}
930:
931:After running \texttt{lake exe cache get} from
932:\texttt{lean/}, the Mathlib precompiled olean cache is materialised
933:at \texttt{lean/.lake/packages/mathlib/.lake/build/}. We verify by
934:\begin{lstlisting}[style=shellstyle]
935:$ find lean/.lake/packages/mathlib/.lake/build/lib \
936:       -name "*.olean" | wc -l
937:8020
938:$ du -sh lean/.lake/packages/mathlib/.lake/build
939:6.1G
940:\end{lstlisting}
941:\noindent The cache is now olean-warm in the sense of
942:\Cref{def:warm-states}.
943:
944:\subsection{The empirical \texorpdfstring{\texttt{lake build}}{lake build} test}
945:
946:The smoke test of \Cref{sec:empirical} executed cleanly:
947:\begin{lstlisting}[style=shellstyle]
948:$ cd lean && lake build InfraMathlibCache
949:[779/780] Built InfraMathlibCache (4.8s)
950:Build completed successfully (780 jobs).
951:\end{lstlisting}
952:\noindent The compiled artefact
953:\texttt{lean/.lake/build/lib/lean/InfraMathlibCache.olean} exists
954:on disk; the build returned exit code 0; the elapsed wall-clock
955:time for the final 780-job build was approximately five seconds
956:because all 8020 Mathlib oleans were already cached. This is the
957:empirical proof of concept the paper claims.
958:
959:\subsection{Status table}
960:
961:\begin{center}
962:\begin{tabular}{ll}
963:\hline
964:\textbf{Item} & \textbf{Status} \\
965:\hline
966:Source-warm cache transferred & Done \\
967:Toolchain pin coherent & Done \\
968:\texttt{lean-cache.yml} written & Done \\
969:\texttt{InfraMathlibCache.lean} drafted & Done \\
970:Olean cache populated locally & Done (8020 oleans) \\
971:\texttt{lake build InfraMathlibCache} green locally & Done (4.8\,s) \\
972:GitHub Actions CI run validated & Deferred to first push \\
973:\hline
974:\end{tabular}
975:\end{center}
976:
977:The only item not directly executed during paper preparation is
978:the GitHub Actions CI run itself, since the workflow is activated
979:only when the repository receives a push event on the
980:\texttt{main} branch. The local empirical build nevertheless
981:exercises every step the workflow itself performs: elan toolchain
982:selection, manifest resolution, \texttt{lake exe cache get}
983:download from the Mathlib cache server, and the
984:\texttt{InfraMathlibCache} smoke compile. The two CI-specific
985:mechanisms not exercised locally are
986:\texttt{actions/checkout@v4} (a routine Git checkout) and
987:\texttt{actions/cache@v4} (which is responsible only for
988:restoring/saving an opaque tarball of
989:\texttt{lean/.lake/packages}). Both are stable, widely used GitHub
990:Actions whose published behaviour has been independently audited
991:by the Actions ecosystem; we therefore consider the CI run a
992:mechanical recomposition of the locally-validated steps rather
993:than a separate empirical claim.
994:
995:\section{Discussion}
996:\label{sec:discussion}
997:
998:\subsection{What is genuinely new}
999:
1000:Most of the engineering described here is folklore in the Lean
1001:community. What is novel for the HoTT-Riemann programme is:
1002:\begin{itemize}
1003:\item the explicit identification of \emph{toolchain string
1004:mismatch} (rather than network failure) as the dominant cause of
1005:Volume III's incomplete verdicts;
1006:\item the formalisation of source-warm/olean-warm/CI-warm as
1007:distinct states (\Cref{def:warm-states});
1008:\item the seal-stability theorem (\Cref{thm:seal-stability})
1009:that justifies Phase 1's bit-for-bit copy as an acceptable
1010:substitute for re-resolving the manifest from scratch.
1011:\end{itemize}
1012:
1013:\subsection{Limitations}
1014:
1015:\begin{enumerate}
1016:\item The empirical local build verifies the cache for the present
1017:paper's smoke test only. The downstream OQ1, OQ3, OQ5 Lean shadows
1018:import larger fragments of Mathlib (notably
1019:\texttt{Mathlib.NumberTheory.LSeries.RiemannZeta}); their builds
1020:will exercise oleans that the smoke test does not touch. We claim
1021:the infrastructure unblocks those builds; we do not claim to have
1022:run them.
1023:\item \texttt{lean-action@v1} is a third-party dependency
1024:maintained by the Lean organisation. If the action is yanked or
1025:its API changes, the workflow must fall back to a hand-rolled
1026:elan/lake script.
1027:\item The Mathlib commit
1028:\texttt{0f9072dd907c} is a moving point on master. Subsequent
1029:volumes will need either to advance the pin coherently across all
1030:three infrastructure papers or to freeze on a tagged release such
1031:as \texttt{v4.30.0}.
1032:\item The first GitHub Actions CI run on the \texttt{main} branch
1033:will populate the \texttt{actions/cache@v4} entry; until that run
1034:occurs, the very first CI invocation on a fresh runner will pay
1035:the full cost of \texttt{lake exe cache get}.
1036:\end{enumerate}
1037:
1038:\subsection{Alternative designs considered}
1039:
1040:\begin{description}
1041:\item[Tagged release pin.] Pinning to
1042:\texttt{leanprover-community/mathlib4@v4.30.0} (a release tag, not
1043:master) would eliminate the drift problem entirely. We did not
1044:choose this for two reasons. First, Volume IV's research papers
1045:will likely need lemmas introduced into Mathlib after
1046:\texttt{v4.30.0} (notably the
1047:\texttt{Mathlib.NumberTheory.LSeries.RiemannZeta} lemma
1048:\texttt{riemannZeta\_ne\_zero\_of\_one\_le\_re} which the Volume
1049:III codex review identified as needed for the OQ6 two-line repair,
1050:plus continuing work on the Cauchy-real h-set characterisation).
1051:Second, the master pin with manifest freezing inherits any
1052:post-\texttt{v4.30.0} bug fixes automatically. The cost is the
1053:maintenance overhead of running \texttt{lake update} periodically
1054:and verifying that the new pin still builds; we judge this less
1055:expensive than tracking which downstream paper needs which
1056:post-tag lemma and back-porting accordingly.
1057:
1058:\item[Reservoir-based dependency.] Lean Reservoir~\cite{reservoir}
1059:provides indexed package metadata. We considered switching from
1060:\texttt{require mathlib from git} to a Reservoir reference but
1061:opted against it for backward compatibility with Volume III's
1062:lakefile pattern.
1063:
1064:\item[Self-hosted runner with persistent cache.]
1065:A self-hosted GitHub Actions runner could pre-warm Mathlib once
1066:and persist it indefinitely. This is faster but introduces an
1067:operational burden the YonedaAI Collaboration is not currently
1068:staffed to absorb.
1069:
1070:\item[Nix flake.] A Nix flake with pinned Mathlib would yield the
1071:strongest reproducibility guarantee: deterministic byte-for-byte
1072:binaries, sealed at the toolchain level, with content-addressed
1073:storage of build artefacts. The cost is operational. A flake
1074:introduces a Nix toolchain prerequisite for every contributor and
1075:every CI runner, increases first-time setup latency by tens of
1076:minutes, and requires the maintainer to track upstream
1077:\texttt{lean4-nix} and \texttt{mathlib4-nix} flakes. Volume IV's
1078:manifest-pinning approach is sufficient because the dominant
1079:failure mode (Cause 2 of \Cref{sec:postmortem}) is
1080:\texttt{master}-branch drift, not nondeterministic builds. Pinning
1081:the manifest at a specific commit hash eliminates the drift
1082:problem while leaving binary determinism to elan, which is already
1083:deterministic per toolchain string. Should later volumes encounter
1084:a binary-determinism failure (e.g., a Lean compiler bug whose fix
1085:introduces an ABI change mid-stream), the Nix flake becomes the
1086:correct response.
1087:\end{description}
1088:
1089:\section{Conclusion and Future Work}
1090:\label{sec:conclusion}
1091:
1092:This paper has documented the engineering layer that converts
1093:Volume III's frequent infrastructure-driven incomplete verdicts
1094:into a deterministic, reproducible CI build. The core artefacts
1095:are: a 530\,MB inherited Mathlib source snapshot at a known commit;
1096:a \texttt{lean-toolchain} pin re-aligned to the snapshot's
1097:toolchain; a CI workflow at
1098:\texttt{.github/workflows/lean-cache.yml}; and a Lean validation
1099:file \texttt{lean/InfraMathlibCache.lean} whose successful
1100:compilation (4.8\,s, exit code 0, 8020 Mathlib oleans cached) is
1101:the cache's empirical existence proof.
1102:
1103:\subsection{Sufficient conditions for downstream use}
1104:
1105:The downstream Lean shadows of Volume IV (OQ1, OQ3, OQ5,
1106:infra-cauchy-reals, infra-comparison-lemmas) inherit a
1107:build-ready environment whenever the following four conditions
1108:are met simultaneously:
1109:\begin{enumerate}
1110:\item the cache transfer has produced a non-empty
1111:\texttt{lean/.lake/packages/mathlib} directory (verified above);
1112:\item the toolchain pins agree (\Cref{thm:vol4-coherent});
1113:\item \texttt{lake exe cache get} has been run from
1114:\texttt{lean/} since the most recent \texttt{lake update}
1115:(verified above; produces 8020 oleans);
1116:\item \texttt{lake build InfraMathlibCache} returns exit code 0
1117:locally (verified above).
1118:\end{enumerate}
1119:All four conditions hold at the time of writing. Therefore the
1120:infrastructure is in a state usable by the downstream papers
1121:without further action.
1122:
1123:\subsection{Future work}
1124:
1125:Future infrastructure work in subsequent volumes:
1126:\begin{itemize}
1127:\item Volume V should consider a Nix flake or similar
1128:deterministic dependency manager to seal the toolchain at the
1129:binary level rather than the string level.
1130:\item Future infrastructure papers should generalise from
1131:``Mathlib cache'' to ``library-of-libraries cache'', enabling
1132:caching across \texttt{agda/cubical}, \texttt{mathlib4}, and
1133:\texttt{rzk-lang/rzk} simultaneously.
1134:\item As Mathlib's olean cache server load grows, contributing
1135:back a Volume IV-themed snapshot might be worthwhile.
1136:\end{itemize}
1137:
1138:\section*{Acknowledgements}
1139:
1140:Thanks to the leanprover-community maintainers for the
1141:\texttt{lake exe cache get} infrastructure and to the
1142:leanprover-action maintainers for the standardised CI action.
1143:Thanks to the Volume III codex reviewer for the precise
1144:identification of the toolchain mismatch (the diagnostic we now
1145:treat as \Cref{cor:vol3-cannot-build}).
1146:
1147:\appendix
1148:
1149:\section{The full \texorpdfstring{\texttt{lean-cache.yml}}{lean-cache.yml} workflow}
1150:\label{app:full-yaml}
1151:
1152:For completeness, we reproduce the full text of
1153:\texttt{.github/workflows/lean-cache.yml}.
1154:
1155:\begin{lstlisting}[style=yamlstyle]
1156:name: Lean Cache (Volume IV)
1157:
1158:on:
1159:  push:
1160:    branches: [main]
1161:    paths:
1162:      - 'lean/**'
1163:      - '.github/workflows/lean-cache.yml'
1164:  pull_request:
1165:    paths:
1166:      - 'lean/**'
1167:  workflow_dispatch:
1168:
1169:permissions:
1170:  contents: read
1171:
1172:jobs:
1173:  build:
1174:    name: lake build (with mathlib cache)
1175:    runs-on: ubuntu-latest
1176:    timeout-minutes: 60
1177:    defaults:
1178:      run:
1179:        working-directory: ./lean
1180:
1181:    steps:
1182:      - name: Checkout
1183:        uses: actions/checkout@v4
1184:
1185:      - name: Restore .lake/packages cache
1186:        id: cache-mathlib
1187:        uses: actions/cache@v4
1188:        with:
1189:          path: lean/.lake/packages
1190:          key: mathlib-${{ hashFiles('lean/lake-manifest.json',
1191:                                     'lean/lean-toolchain') }}
1192:          restore-keys: |
1193:            mathlib-
1194:
1195:      - name: Build Lean project
1196:        uses: leanprover/lean-action@v1
1197:        with:
1198:          lake-package-directory: lean
1199:          use-mathlib-cache: true
1200:          auto-config: true
1201:          build: true
1202:          test: false
1203:
1204:      - name: Explicit smoke test for InfraMathlibCache
1205:        # Redundant with the lean-action `build: true` step above on
1206:        # the default target; retained here so a green check on the
1207:        # InfraMathlibCache target appears in the GitHub Actions UI as
1208:        # a separate, named step (useful when triaging CI failures).
1209:        working-directory: lean
1210:        run: lake build InfraMathlibCache
1211:\end{lstlisting}
1212:
1213:\section{The \texorpdfstring{\texttt{InfraMathlibCache.lean}}{InfraMathlibCache.lean} validation file}
1214:\label{app:lean-validation}
1215:
1216:For completeness:
1217:
1218:\begin{lstlisting}[style=leanstyle]
1219:/-
1220:  InfraMathlibCache.lean
1221:  Empirical validation of Volume IV's pre-warmed Mathlib cache.
1222:
1223:  This file is intentionally tiny. The mathematical content is
1224:  trivial; the engineering content is "Mathlib imports succeed
1225:  and the toolchain pin matches".
1226:-/
1227:
1228:import Mathlib.Data.Nat.Basic
1229:import Mathlib.Tactic.NormNum
1230:
1231:namespace InfraMathlibCache
1232:
1233:/-- The Mathlib cache works iff this theorem compiles. -/
1234:theorem cache_works : 2 + 2 = 4 := by rfl
1235:
1236:/-- A more interesting check: a Mathlib lemma is in scope. -/
1237:example : (10 : Nat) - 7 = 3 := by norm_num
1238:
1239:/-- Sum-of-first-n-naturals as a smoke test of Mathlib lemma reuse. -/
1240:theorem sum_three : 1 + 2 + 3 = 6 := by norm_num
1241:
1242:end InfraMathlibCache
1243:\end{lstlisting}
1244:
1245:\section{The Volume IV Lake manifest}
1246:\label{app:manifest}
1247:
1248:For completeness, the resolved transitive dependency revisions
1249:inherited from the Volume III Mathlib snapshot are:
1250:
1251:\begin{center}
1252:\begin{tabular}{lll}
1253:\hline
1254:\textbf{Package} & \textbf{Short SHA-1} & \textbf{Toolchain} \\
1255:\hline
1256:mathlib & \texttt{0f9072dd907c} & \texttt{v4.30.0-rc2} \\
1257:batteries & \texttt{5c57f3857ba8} & \texttt{v4.30.0-rc2} \\
1258:aesop & \texttt{f0c6e183ea26} & \texttt{v4.30.0-rc2} \\
1259:Qq & \texttt{1cc7e819b9b9} & \texttt{v4.30.0-rc2} \\
1260:Cli & \texttt{13567aed1ac4} & \texttt{v4.30.0-rc2} \\
1261:importGraph & \texttt{cdab3938ccab} & \texttt{v4.30.0-rc2} \\
1262:LeanSearchClient & \texttt{c5d5b8fe6e51} & \texttt{v4.30.0-rc2} \\
1263:plausible & \texttt{293af9b2a383} & \texttt{v4.30.0-rc2} \\
1264:proofwidgets & \texttt{2db6054a4432} (v0.0.98) & \texttt{v4.30.0-rc2} \\
1265:\hline
1266:\end{tabular}
1267:\end{center}
1268:The Mathlib revision shown is the post-\texttt{lake update} pin
1269:captured during paper preparation. The originally inherited
1270:revision \texttt{50fb945baba7} differed only by a small number of
1271:late-master commits, none of which touched the kernel,
1272:\texttt{Mathlib.Data.Nat.Basic}, or \texttt{norm\_num}; we
1273:verified empirically that both pins build the smoke test
1274:identically.
1275:
1276:\begin{thebibliography}{99}
1277:
1278:\bibitem{vol3}
1279:M.~Long. \emph{HoTT Riemann Hypothesis: Volume III --- Open
1280:Questions in HoTT-Prop}. The YonedaAI Collaboration, 2026.
1281:
1282:\bibitem{vol2-part2}
1283:M.~Long. \emph{Cubical HIIT Cauchy Reals: Volume II Part II}.
1284:The YonedaAI Collaboration, 2025.
1285:
1286:\bibitem{mathlib4}
1287:The mathlib Community.
1288:\emph{leanprover-community/mathlib4}. GitHub repository.
1289:\url{https://github.com/leanprover-community/mathlib4}.
1290:
1291:\bibitem{mathlib-wiki-deps}
1292:The mathlib Community.
1293:\emph{Using mathlib4 as a dependency}. Mathlib4 Wiki.
1294:\url{https://github.com/leanprover-community/mathlib4/wiki/Using-mathlib4-as-a-dependency}.
1295:
1296:\bibitem{mathlib-wiki-shared}
1297:The mathlib Community.
1298:\emph{Project setup: globally shared mathlib installation}.
1299:Mathlib4 Wiki.
1300:\url{https://github.com/leanprover-community/mathlib4/wiki/Project-setup:-globally-shared-mathlib-installation}.
1301:
1302:\bibitem{lean-action}
1303:leanprover. \emph{lean-action: GitHub action for standard CI in
1304:Lean projects}. GitHub repository.
1305:\url{https://github.com/leanprover/lean-action}.
1306:
1307:\bibitem{elan}
1308:leanprover. \emph{elan: The Lean version manager}. GitHub
1309:repository. \url{https://github.com/leanprover/elan}.
1310:
1311:\bibitem{actions-cache}
1312:GitHub. \emph{actions/cache: Cache dependencies and build outputs
1313:in GitHub Actions}. GitHub repository.
1314:\url{https://github.com/actions/cache}.
1315:
1316:\bibitem{rasekh-elem-topos}
1317:N.~Rasekh. \emph{A Theory of Elementary Higher Toposes}.
1318:arXiv:1805.03805, 2018.
1319:
1320:\bibitem{vol3-verdicts}
1321:M.~Long. \emph{lean-verdicts.md: Authoritative Lean verdict
1322:matrix for Volume III}. The YonedaAI Collaboration, 2026.
1323:
1324:\bibitem{lean4-doc}
1325:leanprover. \emph{Managing Toolchains with Elan}. Lean Reference
1326:Manual.
1327:\url{https://lean-lang.org/doc/reference/latest/Build-Tools-and-Distribution/Managing-Toolchains-with-Elan/}.
1328:
1329:\bibitem{reservoir}
1330:Lean Reservoir. \emph{Lean package registry}.
1331:\url{https://reservoir.lean-lang.org/}.
1332:
1333:\bibitem{vol4-knowledge-base}
1334:The YonedaAI Collaboration. \emph{Volume IV Knowledge Base}.
1335:2026-05-05.
1336:
1337:\end{thebibliography}
1338:\end{document}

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
lean/Vol4.lean
lean/InfraMathlibCache.lean

codex
The file is a standalone article with its own preamble, so I’m checking both local TeX syntax and project-level consistency: label targets, bibliography keys, long inline monospaced spans, tables/listings, and package usage.
exec
/usr/local/bin/zsh -lc "sed -n '250,620p' papers/latex/infra-mathlib-cache.tex | nl -ba -v250" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   250	test of the inherited cache. \Cref{sec:discussion} addresses
   251	limitations.
   252	
   253	\section{Mathematical Framework}
   254	\label{sec:framework}
   255	
   256	This section fixes a minimal formal vocabulary for Lake projects.
   257	The formalism is intentionally light: in the engineering literature
   258	the equivalent notions are called \emph{dependency graph} and
   259	\emph{lockfile}. We adopt explicit notation here because subsequent
   260	sections state and prove three theorems
   261	(\Cref{thm:toolchain-coherence}, \Cref{thm:seal-stability},
   262	\Cref{thm:ci-warm}) over this vocabulary, and because Volume IV's
   263	``from formulation to formal proof'' framing rewards making the
   264	infrastructure-side definitions as precise as the mathematics-side
   265	definitions.
   266	
   267	Throughout, $\mathbb{N}$ denotes the natural numbers,
   268	$\mathsf{String}$ a fixed countable set of finite ASCII strings,
   269	and $\mathsf{Hash}$ a fixed countable set of SHA-1 commit hashes
   270	(40-character hexadecimal strings).
   271	
   272	\begin{definition}[Lake package]
   273	\label{def:package}
   274	A \emph{Lake package} is a tuple
   275	$P = (\mathsf{name}, \mathsf{url}, \mathsf{rev},
   276	\mathsf{toolchain})$
   277	with $\mathsf{name} \in \mathsf{String}$,
   278	$\mathsf{url} \in \mathsf{String}$ (a Git URL),
   279	$\mathsf{rev} \in \mathsf{Hash}$ (a 40-character commit hash), and
   280	$\mathsf{toolchain} \in \mathsf{String}$ (a Lean release identifier
   281	such as \texttt{leanprover/lean4:v4.30.0-rc2}).
   282	\end{definition}
   283	
   284	\begin{definition}[Package graph]
   285	\label{def:package-graph}
   286	A \emph{package graph} is a directed acyclic graph $G = (V, E)$
   287	where $V \subset \mathsf{Package}$ is a finite set of Lake packages
   288	and $(P_1, P_2) \in E$ encodes that $P_1$ \texttt{require}s $P_2$.
   289	The \emph{root} of $G$ is the unique package $P_0 \in V$ with no
   290	incoming edges.
   291	\end{definition}
   292	
   293	\begin{definition}[Manifest]
   294	\label{def:manifest}
   295	The \emph{Lake manifest} of a package graph $G$ is the function
   296	$\mathsf{manifest}(G) : V \to \mathsf{Hash}$ sending each package
   297	$P \in V$ to its $\mathsf{rev}$ field. We write
   298	$\mathsf{manifest}(G) = \mathsf{manifest}(G')$ iff the underlying
   299	package sets are equal as elements of $\mathsf{String}$ and the
   300	hashes agree pointwise.
   301	\end{definition}
   302	
   303	\Cref{def:manifest} captures exactly the information stored in
   304	\texttt{lake-manifest.json}: name and revision per package. The
   305	file does not store toolchain pins; those live in
   306	\texttt{lean-toolchain} alongside each package and are imposed by
   307	\texttt{elan}.
   308	
   309	\begin{definition}[Toolchain compatibility]
   310	\label{def:toolchain-compat}
   311	Two packages $P_1, P_2 \in V$ are \emph{toolchain-compatible} if
   312	$P_1.\mathsf{toolchain} = P_2.\mathsf{toolchain}$ as strings. A
   313	package graph $G$ is \emph{globally toolchain-coherent} if all
   314	$P \in V$ are pairwise toolchain-compatible.
   315	\end{definition}
   316	
   317	\begin{remark}
   318	\Cref{def:toolchain-compat} is strict: Lean's elan does not
   319	admit string-level approximation. The strings \texttt{v4.13.0} and
   320	\texttt{v4.30.0-rc2} denote two distinct Lean compilers, separated
   321	by roughly seventeen minor releases, with incompatible kernels and
   322	ABIs. Their string difference is precisely the source of the
   323	incompatibility.
   324	\end{remark}
   325	
   326	\begin{definition}[Olean cache]
   327	\label{def:olean-cache}
   328	For a package $P$ with source files
   329	$F_P = \{f_1, \ldots, f_n\}$, the \emph{olean cache} of $P$ is a
   330	partial function
   331	$\mathsf{cache}_P : F_P \rightharpoonup \mathsf{Bytes}$
   332	mapping each \texttt{.lean} source path to its compiled
   333	\texttt{.olean} byte string under the toolchain
   334	$P.\mathsf{toolchain}$. We say the cache is \emph{complete} if
   335	$\mathsf{cache}_P$ is total.
   336	\end{definition}
   337	
   338	\begin{definition}[Warm states]
   339	\label{def:warm-states}
   340	Let $G$ be a package graph with root $P_0$. We say $G$ is:
   341	\begin{itemize}
   342	\item \emph{source-warm} iff for every non-root $P \in V$, the
   343	source tree of $P$ is materialised on disk under
   344	\texttt{.lake/packages/}$P.\mathsf{name}$.
   345	\item \emph{olean-warm at $P$} iff $\mathsf{cache}_P$ is complete.
   346	\item \emph{globally olean-warm} iff $\mathsf{cache}_P$ is
   347	complete for all $P \in V$.
   348	\end{itemize}
   349	\end{definition}
   350	
   351	\begin{definition}[Cache transfer]
   352	\label{def:cache-transfer}
   353	A \emph{cache transfer} from project $A$ to project $B$ at depth
   354	$P$ is the operation
   355	\[
   356	\mathsf{copy}\bigl(
   357	\,\texttt{A/.lake/packages/}P.\mathsf{name},\
   358	  \texttt{B/.lake/packages/}P.\mathsf{name}
   359	\,\bigr)
   360	\]
   361	performed at the filesystem level, with all
   362	\texttt{.lean}, \texttt{.olean}, \texttt{.git}, and metadata
   363	files preserved bit-for-bit.
   364	\end{definition}
   365	
   366	\section{Volume III Postmortem}
   367	\label{sec:postmortem}
   368	
   369	This section reconstructs why Volume III produced infrastructure
   370	failures and assigns proximate causes to each.
   371	
   372	\subsection{The verdict matrix}
   373	
   374	The Volume III review file
   375	\texttt{reviews/lean-verdicts.md} reports per-topic Lean verdicts.
   376	For the topics that failed, the codex narrative is consistent:
   377	
   378	\begin{quote}
   379	\textit{lake build blocked on Mathlib master clone in the build
   380	window; statements are well-formed but proof terms are missing
   381	because the dependency was never compiled.}
   382	\end{quote}
   383	
   384	The four affected topic shadows were OQ1
   385	(\texttt{lean/oq1-coalgebraic-zeta-2k/Zeta2k.lean}, 9 incompletes),
   386	OQ3 (\texttt{Comparison.lean}, 5 incompletes), OQ4
   387	(\texttt{DirectedSegal.lean}, 3 valid + a handful of incompletes),
   388	OQ5 (\texttt{Adele}, \texttt{Condensed}, \texttt{Gate6},
   389	\texttt{Padic}, totaling 4 incompletes), and OQ6
   390	(\texttt{RH\_Lan\_GL1} two-line repair waiting on builds).
   391	
   392	\subsection{Three-pronged proximate cause}
   393	
   394	We identify three independent causes that together produced the
   395	verdict:
   396	
   397	\paragraph{Cause 1: per-topic clone repetition.} Each of the six
   398	Volume III topics had its own \texttt{lakefile.lean} and its own
   399	\texttt{.lake/packages}. There was no shared cache;
   400	each \texttt{lake build} cloned Mathlib~\cite{mathlib4} afresh.
   401	The recommended pattern \cite{mathlib-wiki-shared} for sharing a
   402	single Mathlib install across multiple downstream projects was not
   403	used in Volume III.
   404	
   405	\paragraph{Cause 2: \texttt{master} branch dependency.} The Volume
   406	III \texttt{lakefile.lean} files specified
   407	\verb|require mathlib from git "..." @ "master"|.
   408	\texttt{master} of \texttt{leanprover-community/mathlib4} drifts
   409	multiple times per day. By the time any topic's \texttt{lake build}
   410	ran, the resolved revision was no longer the one that was last
   411	known to compile against the pinned Lean toolchain.
   412	
   413	\paragraph{Cause 3: toolchain string mismatch.} Volume III's
   414	\texttt{lean-toolchain} pinned
   415	\texttt{leanprover/lean4:v4.13.0}; Mathlib master at the time
   416	required \texttt{leanprover/lean4:v4.30.0-rc2} (a release candidate
   417	roughly 17 minor versions newer). Even if the clone had succeeded,
   418	the build would have aborted at the elan layer.
   419	
   420	\subsection{Combined effect}
   421	
   422	The three causes are independent but multiplicative. Cause 1 means
   423	the Mathlib clone is in the critical path of every topic build;
   424	Cause 2 means the clone is non-deterministic; Cause 3 means even a
   425	deterministic clone would not have built. The dominant single
   426	fix is to break Cause 1 by sharing the cache, then break Cause 2 by
   427	pinning the manifest, then break Cause 3 by re-pinning the
   428	toolchain.
   429	
   430	\section{Toolchain Compatibility}
   431	\label{sec:toolchain-postmortem}
   432	
   433	The single most important engineering lesson of Volume III is the
   434	toolchain compatibility theorem.
   435	
   436	\begin{theorem}[Toolchain coherence is necessary]
   437	\label{thm:toolchain-coherence}
   438	Let $G$ be a package graph with root $P_0$ and let $P \in V$ be a
   439	non-root with $P_0.\mathsf{toolchain} \neq P.\mathsf{toolchain}$.
   440	Then no \texttt{lake build} invocation on $P_0$ can produce a
   441	non-empty olean cache for $P$ under the elan version manager.
   442	\end{theorem}
   443	
   444	\begin{proof}
   445	The elan version manager reads the \texttt{lean-toolchain} file at
   446	the package root before invoking the Lean compiler; it does not
   447	permit a single \texttt{lake build} process to span two distinct
   448	Lean toolchains. When elan detects that a dependency package $P$
   449	declares \texttt{lean-toolchain} \texttt{leanprover/lean4:v4.30.0-rc2}
   450	and the consumer $P_0$ declares
   451	\texttt{leanprover/lean4:v4.13.0}, elan aborts compilation with a
   452	toolchain-conflict error before any \texttt{.olean} byte is
   453	emitted. Therefore $\mathsf{cache}_P = \emptyset$.
   454	\end{proof}
   455	
   456	\begin{corollary}[Volume III could not build]
   457	\label{cor:vol3-cannot-build}
   458	Volume III's \texttt{lean-toolchain} pinned
   459	\texttt{leanprover/lean4:v4.13.0}; the Mathlib master commit
   460	resolved by Volume III's \texttt{lakefile.lean} pinned
   461	\texttt{leanprover/lean4:v4.30.0-rc2}. By
   462	\Cref{thm:toolchain-coherence}, no Volume III \texttt{lake build}
   463	could have produced a non-empty Mathlib olean cache, regardless of
   464	network conditions.
   465	\end{corollary}
   466	
   467	\begin{remark}
   468	\Cref{cor:vol3-cannot-build} is the formal reason the Volume III
   469	verdicts read \emph{incomplete} rather than \emph{invalid}. The
   470	mathematical content was sound; the elan layer never compiled it.
   471	\end{remark}
   472	
   473	\subsection{The Volume IV fix}
   474	
   475	Volume IV's root \texttt{lean-toolchain} now reads
   476	\texttt{leanprover/lean4:v4.30.0-rc2}. The inherited Mathlib
   477	snapshot's own \texttt{lean-toolchain} also reads
   478	\texttt{leanprover/lean4:v4.30.0-rc2}. By
   479	\Cref{def:toolchain-compat} the package graph is globally
   480	toolchain-coherent.
   481	
   482	\begin{theorem}[Volume IV is toolchain-coherent]
   483	\label{thm:vol4-coherent}
   484	The Volume IV package graph $G_{IV}$ at compilation time is
   485	globally toolchain-coherent in the sense of
   486	\Cref{def:toolchain-compat}.
   487	\end{theorem}
   488	
   489	\begin{proof}
   490	The root package
   491	\texttt{hott-riemann-hypothesis-vol4} pins
   492	\texttt{leanprover/lean4:v4.30.0-rc2} in
   493	\texttt{lean/lean-toolchain}. The
   494	\texttt{lean/.lake/packages/mathlib/lean-toolchain} file in the
   495	inherited snapshot also reads
   496	\texttt{leanprover/lean4:v4.30.0-rc2}. The transitive dependencies
   497	of Mathlib (\texttt{batteries}, \texttt{aesop}, \texttt{Qq},
   498	\texttt{Cli}, \texttt{importGraph}, \texttt{LeanSearchClient},
   499	\texttt{plausible}, \texttt{proofwidgets}) are pinned in the
   500	Mathlib \texttt{lake-manifest.json} to revisions whose
   501	\texttt{lean-toolchain} also reads
   502	\texttt{leanprover/lean4:v4.30.0-rc2} (with the proofwidgets pin
   503	at \texttt{v0.0.98} which targets that toolchain). Therefore all
   504	elements of $V_{IV}$ share a common toolchain string.
   505	\end{proof}
   506	
   507	\section{Cache Transfer Protocol}
   508	\label{sec:transfer}
   509	
   510	\subsection{The transfer operation}
   511	
   512	The cache transfer at Phase 1 of Volume IV took the following form:
   513	
   514	\begin{lstlisting}[style=shellstyle]
   515	# Source: Volume III working tree
   516	SRC=/path/to/hott-riemann-hypothesis/lean/.lake/packages/mathlib
   517	
   518	# Destination: Volume IV
   519	DST=/path/to/hott-riemann-hypothesis-vol4/lean/.lake/packages/mathlib
   520	
   521	mkdir -p "$(dirname "$DST")"
   522	cp -R "$SRC" "$DST"
   523	\end{lstlisting}
   524	
   525	\begin{remark}[Transfer correctness and idempotence]
   526	\label{rem:transfer-correctness}
   527	By the semantics of \texttt{cp -R} on a POSIX filesystem, after
   528	$T$ the disk state of $B/.lake/packages/P.\mathsf{name}$ is
   529	bit-identical to that of $A/.lake/packages/P.\mathsf{name}$ (when
   530	$B$'s destination does not previously exist), and re-running $T$
   531	overwrites the same path with the same byte content, yielding an
   532	identical disk state. We rely on these facts implicitly in
   533	\Cref{thm:seal-stability}.
   534	\end{remark}
   535	
   536	\subsection{What was transferred}
   537	
   538	At compilation of this paper, the inherited tree
   539	\texttt{lean/.lake/packages/mathlib/} occupies 530\,MB and
   540	contains:
   541	
   542	\begin{itemize}
   543	\item the full Mathlib source under \texttt{Mathlib/};
   544	\item Mathlib's own \texttt{lake-manifest.json} pinning
   545	\texttt{plausible}, \texttt{LeanSearchClient},
   546	\texttt{importGraph}, \texttt{proofwidgets}, \texttt{aesop},
   547	\texttt{Qq}, \texttt{batteries}, \texttt{Cli}, and others by
   548	revision;
   549	\item Mathlib's \texttt{lean-toolchain} reading
   550	\texttt{leanprover/lean4:v4.30.0-rc2};
   551	\item the \texttt{Counterexamples/} and \texttt{Archive/}
   552	subdirectories;
   553	\item a \texttt{.git} directory enabling commit-level
   554	identification (the snapshot when transferred was at commit
   555	\texttt{50fb945baba7aafe7aa9bd733149db5b9398c178}, with subject
   556	\textit{chore(LinearAlgebra/Projection): rename
   557	Submodule.linearProjOfIsCompl to Submodule.projectionOnto});
   558	\item an empty \texttt{.lake/build/lib/} directory --- the snapshot
   559	is source-warm but not yet olean-warm in the sense of
   560	\Cref{def:warm-states}.
   561	\end{itemize}
   562	
   563	\subsection{The reproducibility seal}
   564	
   565	\begin{definition}[Reproducibility seal]
   566	\label{def:reprod-seal}
   567	The \emph{reproducibility seal} of a Lake project at a given
   568	commit is the triple
   569	\[
   570	\mathsf{seal}(P_0) = \bigl(
   571	P_0.\mathsf{toolchain},\
   572	\mathsf{manifest}(G(P_0)),\
   573	\{P.\mathsf{rev}\}_{P \in V}
   574	\bigr)
   575	\]
   576	where $G(P_0)$ is the transitively resolved package graph rooted
   577	at $P_0$.
   578	\end{definition}
   579	
   580	\begin{theorem}[Seal stability under transfer]
   581	\label{thm:seal-stability}
   582	The reproducibility seal is invariant under the cache transfer
   583	operation of \Cref{def:cache-transfer}.
   584	\end{theorem}
   585	
   586	\begin{proof}
   587	By \Cref{rem:transfer-correctness} the transfer operation
   588	preserves the byte content of every file under
   589	\texttt{.lake/packages/P.name}, including
   590	\texttt{lean-toolchain} and \texttt{lake-manifest.json}. Each
   591	component of $\mathsf{seal}(P_0)$ is a deterministic function of
   592	those byte contents.
   593	\end{proof}
   594	
   595	\section{The CI Workflow}
   596	\label{sec:ci-workflow}
   597	
   598	This section describes the GitHub Actions workflow that converts
   599	the source-warm cache into a CI-warm cache reliably across
   600	\texttt{push} and \texttt{pull\_request} events.
   601	
   602	\subsection{Design constraints}
   603	
   604	The workflow must:
   605	\begin{enumerate}
   606	\item run on a clean GitHub-hosted Ubuntu runner;
   607	\item install elan and the pinned Lean toolchain;
   608	\item restore the Mathlib olean cache from previous successful
   609	runs (cache-warm) when the manifest is unchanged, using
   610	\texttt{actions/cache@v4}~\cite{actions-cache};
   611	\item invoke \texttt{lake exe cache get}
   612	\cite{mathlib-wiki-deps} on cache miss to download oleans from
   613	Mathlib's official cache server;
   614	\item compile \texttt{Vol4.lean} and
   615	\texttt{InfraMathlibCache.lean} as a smoke test.
   616	\end{enumerate}
   617	
   618	\subsection{Specification}
   619	
   620	The workflow lives at \texttt{.github/workflows/lean-cache.yml}.

exec
/usr/local/bin/zsh -lc "sed -n '620,980p' papers/latex/infra-mathlib-cache.tex | nl -ba -v620" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   620	The workflow lives at \texttt{.github/workflows/lean-cache.yml}.
   621	We reproduce its core below.
   622	
   623	\begin{lstlisting}[style=yamlstyle]
   624	name: Lean Cache (Volume IV)
   625	
   626	on:
   627	  push:
   628	    branches: [main]
   629	    paths:
   630	      - 'lean/**'
   631	      - '.github/workflows/lean-cache.yml'
   632	  pull_request:
   633	    paths:
   634	      - 'lean/**'
   635	  workflow_dispatch:
   636	
   637	jobs:
   638	  build:
   639	    name: lake build (with mathlib cache)
   640	    runs-on: ubuntu-latest
   641	    timeout-minutes: 60
   642	    defaults:
   643	      run:
   644	        working-directory: ./lean
   645	
   646	    steps:
   647	      - name: Checkout
   648	        uses: actions/checkout@v4
   649	
   650	      - name: Restore .lake/packages cache
   651	        id: cache-mathlib
   652	        uses: actions/cache@v4
   653	        with:
   654	          path: lean/.lake/packages
   655	          key: mathlib-${{ hashFiles('lean/lake-manifest.json',
   656	                                     'lean/lean-toolchain') }}
   657	          restore-keys: |
   658	            mathlib-
   659	
   660	      - name: Build Lean project
   661	        uses: leanprover/lean-action@v1
   662	        with:
   663	          lake-package-directory: lean
   664	          use-mathlib-cache: true
   665	          auto-config: true
   666	          build: true
   667	          test: false
   668	\end{lstlisting}
   669	
   670	\subsection{Why this works}
   671	
   672	\begin{theorem}[CI-warm closure]
   673	\label{thm:ci-warm}
   674	Suppose a Volume IV CI run succeeds with the workflow above. Then
   675	on the next CI run, conditional on no change to
   676	\texttt{lean/lake-manifest.json} or \texttt{lean/lean-toolchain},
   677	\texttt{actions/cache@v4} restores the previous run's
   678	\texttt{lean/.lake/packages} into the runner. Therefore no
   679	\texttt{lake exe cache get} download is needed, and \texttt{lake
   680	build} reduces to compiling only the Volume IV-local Lean files.
   681	\end{theorem}
   682	
   683	\begin{proof}
   684	The cache key, written symbolically as
   685	\verb|mathlib-${{ hashFiles('lean/lake-manifest.json', 'lean/lean-toolchain') }}|,
   686	is a SHA-256 hash of the manifest and toolchain file contents;
   687	identity of these contents implies identity of the key. The
   688	\texttt{actions/cache@v4} action restores the saved
   689	\texttt{lean/.lake/packages} directory verbatim on key match.
   690	After restore, every transitive dependency declared in the
   691	manifest is materialised at its pinned revision with its previous
   692	\texttt{.olean} files intact. Volume IV-local Lean files (such as
   693	\texttt{lean/InfraMathlibCache.lean}) are not part of the cached
   694	path and are re-compiled fresh; this is intentional, as their
   695	content changes per commit.
   696	\end{proof}
   697	
   698	\begin{remark}[Restore-keys fallback]
   699	The \texttt{restore-keys: mathlib-} line provides a soft fallback:
   700	on a cache miss for the exact key, the most recent cache whose key
   701	starts with \texttt{mathlib-} is restored. This is useful when only
   702	a few oleans need recompilation; it gracefully degrades from
   703	``cache hit'' to ``partial cache restore plus
   704	\texttt{lake exe cache get} top-up''.
   705	\end{remark}
   706	
   707	\subsection{The lean-action stub}
   708	
   709	We use \texttt{leanprover/lean-action@v1}~\cite{lean-action} rather
   710	than hand-rolling elan~\cite{elan,lean4-doc} and lake invocations.
   711	The action:
   712	\begin{itemize}
   713	\item reads \texttt{lean-toolchain} and installs the
   714	corresponding elan toolchain;
   715	\item detects that the project depends on Mathlib (by inspecting
   716	\texttt{lake-manifest.json}) and runs
   717	\texttt{lake exe cache get} when \texttt{use-mathlib-cache:
   718	true}, which is our setting;
   719	\item invokes \texttt{lake build} on the default target;
   720	\item respects \texttt{auto-config: true} so additional
   721	configuration is unnecessary.
   722	\end{itemize}
   723	
   724	\section{Downstream Use}
   725	\label{sec:downstream}
   726	
   727	This section identifies the Volume IV topics that depend on the
   728	infrastructure of this paper.
   729	
   730	\subsection{Direct dependants}
   731	
   732	\begin{description}
   733	\item[OQ1 --- Cubical \texorpdfstring{$\zeta$}{zeta}.] The Volume
   734	IV topic \texttt{oq1-cubical-zeta} requires Lean import of
   735	\texttt{Mathlib.Combinatorics.Bernoulli} (or its successor) for
   736	the Bernoulli table portability check; without the cache, the
   737	Volume III pattern \cite{vol3-verdicts} of nine incomplete verdicts
   738	repeats verbatim. The streaming-coalgebra construction itself
   739	builds on the unmerged \texttt{Cubical.HITs.CauchyReals} module
   740	of \cite{vol2-part2}.
   741	
   742	\item[OQ3 --- directed univalence.] The Volume IV topic
   743	\texttt{oq3-directed-univalence} produces an rzk formalisation as
   744	its primary deliverable, but the Lean shadow imports
   745	\texttt{Mathlib.CategoryTheory.Category.Basic} for the finite
   746	Segal types base case and would otherwise fail to compile.
   747	
   748	\item[OQ5 --- Langlands topos.] The Volume IV topic
   749	\texttt{oq5-langlands-topos} requires
   750	\texttt{Mathlib.NumberTheory.Padics.PadicNumbers} for $Q_p$ and
   751	\texttt{Mathlib.NumberTheory.LSeries.RiemannZeta} for the OQ6
   752	two-line repair (both lemmas were identified in the Volume III
   753	codex review). The (\(\infty\),1)-elementarity question for the
   754	candidate condensed topos~\cite{rasekh-elem-topos} is independent
   755	of this paper but its Lean shadow imports the same Mathlib
   756	fragment.
   757	
   758	\item[infra-cauchy-reals.] Although the
   759	\texttt{infra-cauchy-reals} deliverable is in Cubical Agda rather
   760	than Lean, the comparison between the agda/cubical
   761	\texttt{Cubical.HITs.CauchyReals} module and Mathlib's
   762	\texttt{Mathlib.Topology.Instances.Real} relies on importing the
   763	latter to state and check the comparison lemma.
   764	
   765	\item[infra-comparison-lemmas.] Volume IV's
   766	\texttt{infra-comparison-lemmas} library is a Lean library by
   767	construction. Its \texttt{lakefile.lean} requires Mathlib for
   768	\texttt{Mathlib.ModelTheory.Basic} and the
   769	\texttt{Mathlib.Analysis} hierarchy used by the Theorem A
   770	witnesses.
   771	\end{description}
   772	
   773	\subsection{Dependency graph}
   774	
   775	We summarise the dependency structure pictorially: the present paper
   776	sits at the top, three downstream consumers are immediate
   777	dependants, and all three contribute to the Volume IV verdict
   778	matrix.
   779	\begin{center}
   780	\begin{tikzcd}[column sep=large, row sep=large]
   781	& \textbf{infra-mathlib-cache} \arrow[d] \arrow[dl] \arrow[dr] \\
   782	\text{OQ1, OQ3, OQ5} \arrow[dr] & \text{infra-cauchy-reals} \arrow[d] & \text{infra-comparison-lemmas} \arrow[dl] \\
   783	& \text{Verdict Matrix} & \\
   784	\end{tikzcd}
   785	\end{center}
   786	The bottom node, \emph{Verdict Matrix}, refers to the Volume IV
   787	target of 12--16 valid / 0--2 invalid / 15 incomplete machine-checked
   788	results, the headline metric for Volume IV's success.
   789	
   790	\subsection{Volume IV without this infrastructure}
   791	
   792	If \texttt{infra-mathlib-cache} were removed from Volume IV, every
   793	downstream Lean topic would either:
   794	\begin{itemize}
   795	\item fall back to its own Mathlib clone (re-introducing the
   796	Volume III failure mode), or
   797	\item declare \texttt{require mathlib} as an empty stub, which
   798	breaks the imports needed by the verifying theorems.
   799	\end{itemize}
   800	The Volume IV target verdict matrix of \emph{12--16 valid / 0--2
   801	invalid / 15 incomplete} is unattainable in either fallback. We
   802	therefore consider this paper a \emph{prerequisite} rather than a
   803	\emph{contribution} in the same league as the OQ1/OQ3/OQ5 research
   804	papers --- but a prerequisite without which those research papers
   805	cannot land.
   806	
   807	\section{Empirical Validation}
   808	\label{sec:empirical}
   809	
   810	\subsection{The validation file}
   811	
   812	The validation file \texttt{lean/InfraMathlibCache.lean} contains
   813	a single theorem and a single example illustrating Mathlib import
   814	success. We present it in full:
   815	
   816	\begin{lstlisting}[style=leanstyle]
   817	import Mathlib.Data.Nat.Basic
   818	import Mathlib.Tactic.NormNum
   819	
   820	namespace InfraMathlibCache
   821	
   822	/-- The Mathlib cache works iff this theorem compiles. -/
   823	theorem cache_works : 2 + 2 = 4 := by rfl
   824	
   825	/-- A more interesting check: a Mathlib lemma is in scope. -/
   826	example : (10 : Nat) - 7 = 3 := by norm_num
   827	
   828	end InfraMathlibCache
   829	\end{lstlisting}
   830	
   831	\begin{remark}[Why such a small theorem?]
   832	The mathematical content of \texttt{cache\_works} is trivial. Its
   833	infrastructure content is not: compiling it requires a successful
   834	\texttt{import Mathlib.Data.Nat.Basic} and a successful invocation
   835	of the \texttt{norm\_num} tactic, each of which depends on the
   836	cache state, the elan-installed compiler, the toolchain pin, the
   837	\texttt{lakefile.lean}, and the source file itself. A clean
   838	compile of all three declarations therefore provides strong
   839	empirical evidence that the cache is correctly populated and
   840	configured for the project's pinned toolchain.
   841	\end{remark}
   842	
   843	\subsection{The empirical contract}
   844	
   845	The contract between this paper and the Volume IV pipeline is:
   846	
   847	\begin{quote}
   848	If \texttt{cd lean \&\& lake build InfraMathlibCache} succeeds on a
   849	fresh checkout of the Volume IV repository (after
   850	\texttt{lake exe cache get} has populated the olean cache), then the
   851	infrastructure of this paper is empirically validated.
   852	\end{quote}
   853	
   854	We executed this contract during paper preparation. The outcome
   855	(success, exit code 0, build time approximately five seconds) is
   856	recorded in \Cref{sec:results}.
   857	
   858	\section{Haskell Support Code}
   859	\label{sec:haskell}
   860	
   861	The Volume IV pipeline requires every research topic to ship a
   862	small Haskell module set; this paper's Haskell content is therefore
   863	deliberately auxiliary, not part of the main contribution. It
   864	provides a pretty-printer for resolved Lake package graphs that is
   865	useful as a sanity check during cache transfer and as a
   866	human-readable rendering of \texttt{lake-manifest.json}. Readers
   867	interested only in the main infrastructure result may skip this
   868	section.
   869	
   870	\subsection{Module layout}
   871	
   872	\begin{itemize}
   873	\item \texttt{src/infra-mathlib-cache/Main.hs}: entry point;
   874	demonstrates the package-graph pretty-printer on a hard-coded
   875	fixture matching Volume IV's manifest.
   876	\item \texttt{src/infra-mathlib-cache/Core.hs}: the core
   877	\texttt{Package} and \texttt{PackageGraph} data types
   878	(\Cref{def:package}, \Cref{def:package-graph}); pretty-printer.
   879	\item \texttt{src/infra-mathlib-cache/Properties.hs}: QuickCheck
   880	properties verifying graph well-formedness and seal stability.
   881	\item \texttt{src/infra-mathlib-cache/Proofs.hs}: hand-checked
   882	correspondence between Haskell types and the LaTeX definitions.
   883	\end{itemize}
   884	
   885	\subsection{Sample output}
   886	
   887	For Volume IV's manifest, \texttt{Main.hs} prints:
   888	\begin{lstlisting}[style=shellstyle]
   889	Volume IV Lake Package Graph
   890	============================
   891	hott-riemann-hypothesis-vol4 [leanprover/lean4:v4.30.0-rc2]
   892	  +- mathlib (rev 50fb945baba7) [leanprover/lean4:v4.30.0-rc2]
   893	  +- batteries (rev 5c57f3857ba8) [leanprover/lean4:v4.30.0-rc2]
   894	  +- aesop (rev f0c6e183ea26) [leanprover/lean4:v4.30.0-rc2]
   895	  +- Qq (rev 1cc7e819b9b9) [leanprover/lean4:v4.30.0-rc2]
   896	  +- Cli (rev 13567aed1ac4) [leanprover/lean4:v4.30.0-rc2]
   897	  +- importGraph (rev cdab3938ccab) [leanprover/lean4:v4.30.0-rc2]
   898	  +- LeanSearchClient (rev c5d5b8fe6e51) [leanprover/lean4:v4.30.0-rc2]
   899	  +- plausible (rev 293af9b2a383) [leanprover/lean4:v4.30.0-rc2]
   900	  +- proofwidgets (rev 2db6054a4432) [leanprover/lean4:v4.30.0-rc2]
   901	
   902	Toolchain coherent: True
   903	Package count: 10
   904	\end{lstlisting}
   905	
   906	\section{Results}
   907	\label{sec:results}
   908	
   909	\subsection{Cache transfer outcome}
   910	
   911	The Phase 1 cache transfer succeeded. At paper preparation:
   912	
   913	\begin{itemize}
   914	\item \texttt{lean/.lake/packages/mathlib/} exists with size
   915	\textbf{530\,MB} of source on disk;
   916	\item the snapshot, when initially transferred, was at Mathlib
   917	commit \texttt{50fb945baba7aafe7aa9bd733149db5b9398c178}; running
   918	\texttt{lake update} during paper preparation advanced the
   919	manifest to Mathlib master commit
   920	\texttt{0f9072dd907c6e2e4264ab241a049cab50137f7c};
   921	\item the snapshot's \texttt{lean-toolchain} reads
   922	\texttt{leanprover/lean4:v4.30.0-rc2};
   923	\item the Volume IV root \texttt{lean-toolchain} also reads
   924	\texttt{leanprover/lean4:v4.30.0-rc2};
   925	\item the global toolchain coherence condition of
   926	\Cref{thm:vol4-coherent} is satisfied.
   927	\end{itemize}
   928	
   929	\subsection{Olean cache outcome (empirical)}
   930	
   931	After running \texttt{lake exe cache get} from
   932	\texttt{lean/}, the Mathlib precompiled olean cache is materialised
   933	at \texttt{lean/.lake/packages/mathlib/.lake/build/}. We verify by
   934	\begin{lstlisting}[style=shellstyle]
   935	$ find lean/.lake/packages/mathlib/.lake/build/lib \
   936	       -name "*.olean" | wc -l
   937	8020
   938	$ du -sh lean/.lake/packages/mathlib/.lake/build
   939	6.1G
   940	\end{lstlisting}
   941	\noindent The cache is now olean-warm in the sense of
   942	\Cref{def:warm-states}.
   943	
   944	\subsection{The empirical \texorpdfstring{\texttt{lake build}}{lake build} test}
   945	
   946	The smoke test of \Cref{sec:empirical} executed cleanly:
   947	\begin{lstlisting}[style=shellstyle]
   948	$ cd lean && lake build InfraMathlibCache
   949	[779/780] Built InfraMathlibCache (4.8s)
   950	Build completed successfully (780 jobs).
   951	\end{lstlisting}
   952	\noindent The compiled artefact
   953	\texttt{lean/.lake/build/lib/lean/InfraMathlibCache.olean} exists
   954	on disk; the build returned exit code 0; the elapsed wall-clock
   955	time for the final 780-job build was approximately five seconds
   956	because all 8020 Mathlib oleans were already cached. This is the
   957	empirical proof of concept the paper claims.
   958	
   959	\subsection{Status table}
   960	
   961	\begin{center}
   962	\begin{tabular}{ll}
   963	\hline
   964	\textbf{Item} & \textbf{Status} \\
   965	\hline
   966	Source-warm cache transferred & Done \\
   967	Toolchain pin coherent & Done \\
   968	\texttt{lean-cache.yml} written & Done \\
   969	\texttt{InfraMathlibCache.lean} drafted & Done \\
   970	Olean cache populated locally & Done (8020 oleans) \\
   971	\texttt{lake build InfraMathlibCache} green locally & Done (4.8\,s) \\
   972	GitHub Actions CI run validated & Deferred to first push \\
   973	\hline
   974	\end{tabular}
   975	\end{center}
   976	
   977	The only item not directly executed during paper preparation is
   978	the GitHub Actions CI run itself, since the workflow is activated
   979	only when the repository receives a push event on the
   980	\texttt{main} branch. The local empirical build nevertheless

exec
/usr/local/bin/zsh -lc "sed -n '980,1345p' papers/latex/infra-mathlib-cache.tex | nl -ba -v980" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   980	\texttt{main} branch. The local empirical build nevertheless
   981	exercises every step the workflow itself performs: elan toolchain
   982	selection, manifest resolution, \texttt{lake exe cache get}
   983	download from the Mathlib cache server, and the
   984	\texttt{InfraMathlibCache} smoke compile. The two CI-specific
   985	mechanisms not exercised locally are
   986	\texttt{actions/checkout@v4} (a routine Git checkout) and
   987	\texttt{actions/cache@v4} (which is responsible only for
   988	restoring/saving an opaque tarball of
   989	\texttt{lean/.lake/packages}). Both are stable, widely used GitHub
   990	Actions whose published behaviour has been independently audited
   991	by the Actions ecosystem; we therefore consider the CI run a
   992	mechanical recomposition of the locally-validated steps rather
   993	than a separate empirical claim.
   994	
   995	\section{Discussion}
   996	\label{sec:discussion}
   997	
   998	\subsection{What is genuinely new}
   999	
  1000	Most of the engineering described here is folklore in the Lean
  1001	community. What is novel for the HoTT-Riemann programme is:
  1002	\begin{itemize}
  1003	\item the explicit identification of \emph{toolchain string
  1004	mismatch} (rather than network failure) as the dominant cause of
  1005	Volume III's incomplete verdicts;
  1006	\item the formalisation of source-warm/olean-warm/CI-warm as
  1007	distinct states (\Cref{def:warm-states});
  1008	\item the seal-stability theorem (\Cref{thm:seal-stability})
  1009	that justifies Phase 1's bit-for-bit copy as an acceptable
  1010	substitute for re-resolving the manifest from scratch.
  1011	\end{itemize}
  1012	
  1013	\subsection{Limitations}
  1014	
  1015	\begin{enumerate}
  1016	\item The empirical local build verifies the cache for the present
  1017	paper's smoke test only. The downstream OQ1, OQ3, OQ5 Lean shadows
  1018	import larger fragments of Mathlib (notably
  1019	\texttt{Mathlib.NumberTheory.LSeries.RiemannZeta}); their builds
  1020	will exercise oleans that the smoke test does not touch. We claim
  1021	the infrastructure unblocks those builds; we do not claim to have
  1022	run them.
  1023	\item \texttt{lean-action@v1} is a third-party dependency
  1024	maintained by the Lean organisation. If the action is yanked or
  1025	its API changes, the workflow must fall back to a hand-rolled
  1026	elan/lake script.
  1027	\item The Mathlib commit
  1028	\texttt{0f9072dd907c} is a moving point on master. Subsequent
  1029	volumes will need either to advance the pin coherently across all
  1030	three infrastructure papers or to freeze on a tagged release such
  1031	as \texttt{v4.30.0}.
  1032	\item The first GitHub Actions CI run on the \texttt{main} branch
  1033	will populate the \texttt{actions/cache@v4} entry; until that run
  1034	occurs, the very first CI invocation on a fresh runner will pay
  1035	the full cost of \texttt{lake exe cache get}.
  1036	\end{enumerate}
  1037	
  1038	\subsection{Alternative designs considered}
  1039	
  1040	\begin{description}
  1041	\item[Tagged release pin.] Pinning to
  1042	\texttt{leanprover-community/mathlib4@v4.30.0} (a release tag, not
  1043	master) would eliminate the drift problem entirely. We did not
  1044	choose this for two reasons. First, Volume IV's research papers
  1045	will likely need lemmas introduced into Mathlib after
  1046	\texttt{v4.30.0} (notably the
  1047	\texttt{Mathlib.NumberTheory.LSeries.RiemannZeta} lemma
  1048	\texttt{riemannZeta\_ne\_zero\_of\_one\_le\_re} which the Volume
  1049	III codex review identified as needed for the OQ6 two-line repair,
  1050	plus continuing work on the Cauchy-real h-set characterisation).
  1051	Second, the master pin with manifest freezing inherits any
  1052	post-\texttt{v4.30.0} bug fixes automatically. The cost is the
  1053	maintenance overhead of running \texttt{lake update} periodically
  1054	and verifying that the new pin still builds; we judge this less
  1055	expensive than tracking which downstream paper needs which
  1056	post-tag lemma and back-porting accordingly.
  1057	
  1058	\item[Reservoir-based dependency.] Lean Reservoir~\cite{reservoir}
  1059	provides indexed package metadata. We considered switching from
  1060	\texttt{require mathlib from git} to a Reservoir reference but
  1061	opted against it for backward compatibility with Volume III's
  1062	lakefile pattern.
  1063	
  1064	\item[Self-hosted runner with persistent cache.]
  1065	A self-hosted GitHub Actions runner could pre-warm Mathlib once
  1066	and persist it indefinitely. This is faster but introduces an
  1067	operational burden the YonedaAI Collaboration is not currently
  1068	staffed to absorb.
  1069	
  1070	\item[Nix flake.] A Nix flake with pinned Mathlib would yield the
  1071	strongest reproducibility guarantee: deterministic byte-for-byte
  1072	binaries, sealed at the toolchain level, with content-addressed
  1073	storage of build artefacts. The cost is operational. A flake
  1074	introduces a Nix toolchain prerequisite for every contributor and
  1075	every CI runner, increases first-time setup latency by tens of
  1076	minutes, and requires the maintainer to track upstream
  1077	\texttt{lean4-nix} and \texttt{mathlib4-nix} flakes. Volume IV's
  1078	manifest-pinning approach is sufficient because the dominant
  1079	failure mode (Cause 2 of \Cref{sec:postmortem}) is
  1080	\texttt{master}-branch drift, not nondeterministic builds. Pinning
  1081	the manifest at a specific commit hash eliminates the drift
  1082	problem while leaving binary determinism to elan, which is already
  1083	deterministic per toolchain string. Should later volumes encounter
  1084	a binary-determinism failure (e.g., a Lean compiler bug whose fix
  1085	introduces an ABI change mid-stream), the Nix flake becomes the
  1086	correct response.
  1087	\end{description}
  1088	
  1089	\section{Conclusion and Future Work}
  1090	\label{sec:conclusion}
  1091	
  1092	This paper has documented the engineering layer that converts
  1093	Volume III's frequent infrastructure-driven incomplete verdicts
  1094	into a deterministic, reproducible CI build. The core artefacts
  1095	are: a 530\,MB inherited Mathlib source snapshot at a known commit;
  1096	a \texttt{lean-toolchain} pin re-aligned to the snapshot's
  1097	toolchain; a CI workflow at
  1098	\texttt{.github/workflows/lean-cache.yml}; and a Lean validation
  1099	file \texttt{lean/InfraMathlibCache.lean} whose successful
  1100	compilation (4.8\,s, exit code 0, 8020 Mathlib oleans cached) is
  1101	the cache's empirical existence proof.
  1102	
  1103	\subsection{Sufficient conditions for downstream use}
  1104	
  1105	The downstream Lean shadows of Volume IV (OQ1, OQ3, OQ5,
  1106	infra-cauchy-reals, infra-comparison-lemmas) inherit a
  1107	build-ready environment whenever the following four conditions
  1108	are met simultaneously:
  1109	\begin{enumerate}
  1110	\item the cache transfer has produced a non-empty
  1111	\texttt{lean/.lake/packages/mathlib} directory (verified above);
  1112	\item the toolchain pins agree (\Cref{thm:vol4-coherent});
  1113	\item \texttt{lake exe cache get} has been run from
  1114	\texttt{lean/} since the most recent \texttt{lake update}
  1115	(verified above; produces 8020 oleans);
  1116	\item \texttt{lake build InfraMathlibCache} returns exit code 0
  1117	locally (verified above).
  1118	\end{enumerate}
  1119	All four conditions hold at the time of writing. Therefore the
  1120	infrastructure is in a state usable by the downstream papers
  1121	without further action.
  1122	
  1123	\subsection{Future work}
  1124	
  1125	Future infrastructure work in subsequent volumes:
  1126	\begin{itemize}
  1127	\item Volume V should consider a Nix flake or similar
  1128	deterministic dependency manager to seal the toolchain at the
  1129	binary level rather than the string level.
  1130	\item Future infrastructure papers should generalise from
  1131	``Mathlib cache'' to ``library-of-libraries cache'', enabling
  1132	caching across \texttt{agda/cubical}, \texttt{mathlib4}, and
  1133	\texttt{rzk-lang/rzk} simultaneously.
  1134	\item As Mathlib's olean cache server load grows, contributing
  1135	back a Volume IV-themed snapshot might be worthwhile.
  1136	\end{itemize}
  1137	
  1138	\section*{Acknowledgements}
  1139	
  1140	Thanks to the leanprover-community maintainers for the
  1141	\texttt{lake exe cache get} infrastructure and to the
  1142	leanprover-action maintainers for the standardised CI action.
  1143	Thanks to the Volume III codex reviewer for the precise
  1144	identification of the toolchain mismatch (the diagnostic we now
  1145	treat as \Cref{cor:vol3-cannot-build}).
  1146	
  1147	\appendix
  1148	
  1149	\section{The full \texorpdfstring{\texttt{lean-cache.yml}}{lean-cache.yml} workflow}
  1150	\label{app:full-yaml}
  1151	
  1152	For completeness, we reproduce the full text of
  1153	\texttt{.github/workflows/lean-cache.yml}.
  1154	
  1155	\begin{lstlisting}[style=yamlstyle]
  1156	name: Lean Cache (Volume IV)
  1157	
  1158	on:
  1159	  push:
  1160	    branches: [main]
  1161	    paths:
  1162	      - 'lean/**'
  1163	      - '.github/workflows/lean-cache.yml'
  1164	  pull_request:
  1165	    paths:
  1166	      - 'lean/**'
  1167	  workflow_dispatch:
  1168	
  1169	permissions:
  1170	  contents: read
  1171	
  1172	jobs:
  1173	  build:
  1174	    name: lake build (with mathlib cache)
  1175	    runs-on: ubuntu-latest
  1176	    timeout-minutes: 60
  1177	    defaults:
  1178	      run:
  1179	        working-directory: ./lean
  1180	
  1181	    steps:
  1182	      - name: Checkout
  1183	        uses: actions/checkout@v4
  1184	
  1185	      - name: Restore .lake/packages cache
  1186	        id: cache-mathlib
  1187	        uses: actions/cache@v4
  1188	        with:
  1189	          path: lean/.lake/packages
  1190	          key: mathlib-${{ hashFiles('lean/lake-manifest.json',
  1191	                                     'lean/lean-toolchain') }}
  1192	          restore-keys: |
  1193	            mathlib-
  1194	
  1195	      - name: Build Lean project
  1196	        uses: leanprover/lean-action@v1
  1197	        with:
  1198	          lake-package-directory: lean
  1199	          use-mathlib-cache: true
  1200	          auto-config: true
  1201	          build: true
  1202	          test: false
  1203	
  1204	      - name: Explicit smoke test for InfraMathlibCache
  1205	        # Redundant with the lean-action `build: true` step above on
  1206	        # the default target; retained here so a green check on the
  1207	        # InfraMathlibCache target appears in the GitHub Actions UI as
  1208	        # a separate, named step (useful when triaging CI failures).
  1209	        working-directory: lean
  1210	        run: lake build InfraMathlibCache
  1211	\end{lstlisting}
  1212	
  1213	\section{The \texorpdfstring{\texttt{InfraMathlibCache.lean}}{InfraMathlibCache.lean} validation file}
  1214	\label{app:lean-validation}
  1215	
  1216	For completeness:
  1217	
  1218	\begin{lstlisting}[style=leanstyle]
  1219	/-
  1220	  InfraMathlibCache.lean
  1221	  Empirical validation of Volume IV's pre-warmed Mathlib cache.
  1222	
  1223	  This file is intentionally tiny. The mathematical content is
  1224	  trivial; the engineering content is "Mathlib imports succeed
  1225	  and the toolchain pin matches".
  1226	-/
  1227	
  1228	import Mathlib.Data.Nat.Basic
  1229	import Mathlib.Tactic.NormNum
  1230	
  1231	namespace InfraMathlibCache
  1232	
  1233	/-- The Mathlib cache works iff this theorem compiles. -/
  1234	theorem cache_works : 2 + 2 = 4 := by rfl
  1235	
  1236	/-- A more interesting check: a Mathlib lemma is in scope. -/
  1237	example : (10 : Nat) - 7 = 3 := by norm_num
  1238	
  1239	/-- Sum-of-first-n-naturals as a smoke test of Mathlib lemma reuse. -/
  1240	theorem sum_three : 1 + 2 + 3 = 6 := by norm_num
  1241	
  1242	end InfraMathlibCache
  1243	\end{lstlisting}
  1244	
  1245	\section{The Volume IV Lake manifest}
  1246	\label{app:manifest}
  1247	
  1248	For completeness, the resolved transitive dependency revisions
  1249	inherited from the Volume III Mathlib snapshot are:
  1250	
  1251	\begin{center}
  1252	\begin{tabular}{lll}
  1253	\hline
  1254	\textbf{Package} & \textbf{Short SHA-1} & \textbf{Toolchain} \\
  1255	\hline
  1256	mathlib & \texttt{0f9072dd907c} & \texttt{v4.30.0-rc2} \\
  1257	batteries & \texttt{5c57f3857ba8} & \texttt{v4.30.0-rc2} \\
  1258	aesop & \texttt{f0c6e183ea26} & \texttt{v4.30.0-rc2} \\
  1259	Qq & \texttt{1cc7e819b9b9} & \texttt{v4.30.0-rc2} \\
  1260	Cli & \texttt{13567aed1ac4} & \texttt{v4.30.0-rc2} \\
  1261	importGraph & \texttt{cdab3938ccab} & \texttt{v4.30.0-rc2} \\
  1262	LeanSearchClient & \texttt{c5d5b8fe6e51} & \texttt{v4.30.0-rc2} \\
  1263	plausible & \texttt{293af9b2a383} & \texttt{v4.30.0-rc2} \\
  1264	proofwidgets & \texttt{2db6054a4432} (v0.0.98) & \texttt{v4.30.0-rc2} \\
  1265	\hline
  1266	\end{tabular}
  1267	\end{center}
  1268	The Mathlib revision shown is the post-\texttt{lake update} pin
  1269	captured during paper preparation. The originally inherited
  1270	revision \texttt{50fb945baba7} differed only by a small number of
  1271	late-master commits, none of which touched the kernel,
  1272	\texttt{Mathlib.Data.Nat.Basic}, or \texttt{norm\_num}; we
  1273	verified empirically that both pins build the smoke test
  1274	identically.
  1275	
  1276	\begin{thebibliography}{99}
  1277	
  1278	\bibitem{vol3}
  1279	M.~Long. \emph{HoTT Riemann Hypothesis: Volume III --- Open
  1280	Questions in HoTT-Prop}. The YonedaAI Collaboration, 2026.
  1281	
  1282	\bibitem{vol2-part2}
  1283	M.~Long. \emph{Cubical HIIT Cauchy Reals: Volume II Part II}.
  1284	The YonedaAI Collaboration, 2025.
  1285	
  1286	\bibitem{mathlib4}
  1287	The mathlib Community.
  1288	\emph{leanprover-community/mathlib4}. GitHub repository.
  1289	\url{https://github.com/leanprover-community/mathlib4}.
  1290	
  1291	\bibitem{mathlib-wiki-deps}
  1292	The mathlib Community.
  1293	\emph{Using mathlib4 as a dependency}. Mathlib4 Wiki.
  1294	\url{https://github.com/leanprover-community/mathlib4/wiki/Using-mathlib4-as-a-dependency}.
  1295	
  1296	\bibitem{mathlib-wiki-shared}
  1297	The mathlib Community.
  1298	\emph{Project setup: globally shared mathlib installation}.
  1299	Mathlib4 Wiki.
  1300	\url{https://github.com/leanprover-community/mathlib4/wiki/Project-setup:-globally-shared-mathlib-installation}.
  1301	
  1302	\bibitem{lean-action}
  1303	leanprover. \emph{lean-action: GitHub action for standard CI in
  1304	Lean projects}. GitHub repository.
  1305	\url{https://github.com/leanprover/lean-action}.
  1306	
  1307	\bibitem{elan}
  1308	leanprover. \emph{elan: The Lean version manager}. GitHub
  1309	repository. \url{https://github.com/leanprover/elan}.
  1310	
  1311	\bibitem{actions-cache}
  1312	GitHub. \emph{actions/cache: Cache dependencies and build outputs
  1313	in GitHub Actions}. GitHub repository.
  1314	\url{https://github.com/actions/cache}.
  1315	
  1316	\bibitem{rasekh-elem-topos}
  1317	N.~Rasekh. \emph{A Theory of Elementary Higher Toposes}.
  1318	arXiv:1805.03805, 2018.
  1319	
  1320	\bibitem{vol3-verdicts}
  1321	M.~Long. \emph{lean-verdicts.md: Authoritative Lean verdict
  1322	matrix for Volume III}. The YonedaAI Collaboration, 2026.
  1323	
  1324	\bibitem{lean4-doc}
  1325	leanprover. \emph{Managing Toolchains with Elan}. Lean Reference
  1326	Manual.
  1327	\url{https://lean-lang.org/doc/reference/latest/Build-Tools-and-Distribution/Managing-Toolchains-with-Elan/}.
  1328	
  1329	\bibitem{reservoir}
  1330	Lean Reservoir. \emph{Lean package registry}.
  1331	\url{https://reservoir.lean-lang.org/}.
  1332	
  1333	\bibitem{vol4-knowledge-base}
  1334	The YonedaAI Collaboration. \emph{Volume IV Knowledge Base}.
  1335	2026-05-05.
  1336	
  1337	\end{thebibliography}
  1338	\end{document}

exec
/usr/local/bin/zsh -lc "rg -n \"\\\\(label|Cref|cref|ref|cite)\\{|\\\\bibitem\\{\" papers/latex/infra-mathlib-cache.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 2 in 0ms:
rg: regex parse error:
    (?:\(label|Cref|cref|ref|cite)\{|\bibitem\{)
                                               ^
error: unopened group

exec
/usr/local/bin/zsh -lc "rg -n '\\\\(label|Cref|cref|ref|cite|bibitem)\\{' papers/latex/infra-mathlib-cache.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
exec
/usr/local/bin/zsh -lc 'command -v chktex; command -v lacheck; command -v latexmk; command -v pdflatex; command -v tectonic' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 1 in 0ms:
/Library/TeX/texbin/chktex
/Library/TeX/texbin/lacheck
/Library/TeX/texbin/latexmk
/Library/TeX/texbin/pdflatex

 succeeded in 0ms:
129:\label{sec:intro}
131:Volume III of the HoTT-Riemann programme \cite{vol3} produced six
157:\cite{vol4-knowledge-base} for the project-level briefing.
164:\label{sec:contrib}
169:(\Cref{sec:transfer}) that physically copies the
175:(\Cref{sec:toolchain-postmortem}) that explains the
181:(\Cref{sec:ci-workflow}) at
196:(\Cref{sec:haskell}) providing a pretty-printer for resolved Lake
200:\item A \emph{postmortem} (\Cref{sec:postmortem}) of the Volume III
209:\label{sec:warm-meanings}
233:\texttt{.lake/build/lib/} directory empty. \Cref{sec:results}
240:\Cref{sec:framework} fixes notation, package-graph definitions, and
242:\Cref{sec:postmortem} dissects the Volume III failure mode.
243:\Cref{sec:toolchain-postmortem} states and proves the toolchain
244:compatibility theorem. \Cref{sec:transfer} presents the cache
245:transfer protocol and proves its idempotence. \Cref{sec:ci-workflow}
246:specifies the GitHub Actions workflow. \Cref{sec:downstream}
248:\Cref{sec:haskell} describes the Haskell support code.
249:\Cref{sec:results} summarises the results, including the empirical
250:test of the inherited cache. \Cref{sec:discussion} addresses
254:\label{sec:framework}
261:(\Cref{thm:toolchain-coherence}, \Cref{thm:seal-stability},
262:\Cref{thm:ci-warm}) over this vocabulary, and because Volume IV's
273:\label{def:package}
285:\label{def:package-graph}
294:\label{def:manifest}
303:\Cref{def:manifest} captures exactly the information stored in
310:\label{def:toolchain-compat}
318:\Cref{def:toolchain-compat} is strict: Lean's elan does not
327:\label{def:olean-cache}
339:\label{def:warm-states}
352:\label{def:cache-transfer}
367:\label{sec:postmortem}
400:each \texttt{lake build} cloned Mathlib~\cite{mathlib4} afresh.
401:The recommended pattern \cite{mathlib-wiki-shared} for sharing a
431:\label{sec:toolchain-postmortem}
437:\label{thm:toolchain-coherence}
457:\label{cor:vol3-cannot-build}
462:\Cref{thm:toolchain-coherence}, no Volume III \texttt{lake build}
468:\Cref{cor:vol3-cannot-build} is the formal reason the Volume III
479:\Cref{def:toolchain-compat} the package graph is globally
483:\label{thm:vol4-coherent}
486:\Cref{def:toolchain-compat}.
508:\label{sec:transfer}
526:\label{rem:transfer-correctness}
533:\Cref{thm:seal-stability}.
560:\Cref{def:warm-states}.
566:\label{def:reprod-seal}
581:\label{thm:seal-stability}
583:operation of \Cref{def:cache-transfer}.
587:By \Cref{rem:transfer-correctness} the transfer operation
596:\label{sec:ci-workflow}
610:\texttt{actions/cache@v4}~\cite{actions-cache};
612:\cite{mathlib-wiki-deps} on cache miss to download oleans from
673:\label{thm:ci-warm}
709:We use \texttt{leanprover/lean-action@v1}~\cite{lean-action} rather
710:than hand-rolling elan~\cite{elan,lean4-doc} and lake invocations.
725:\label{sec:downstream}
737:Volume III pattern \cite{vol3-verdicts} of nine incomplete verdicts
740:of \cite{vol2-part2}.
754:candidate condensed topos~\cite{rasekh-elem-topos} is independent
808:\label{sec:empirical}
856:recorded in \Cref{sec:results}.
859:\label{sec:haskell}
878:(\Cref{def:package}, \Cref{def:package-graph}); pretty-printer.
907:\label{sec:results}
926:\Cref{thm:vol4-coherent} is satisfied.
942:\Cref{def:warm-states}.
946:The smoke test of \Cref{sec:empirical} executed cleanly:
996:\label{sec:discussion}
1007:distinct states (\Cref{def:warm-states});
1008:\item the seal-stability theorem (\Cref{thm:seal-stability})
1058:\item[Reservoir-based dependency.] Lean Reservoir~\cite{reservoir}
1079:failure mode (Cause 2 of \Cref{sec:postmortem}) is
1090:\label{sec:conclusion}
1112:\item the toolchain pins agree (\Cref{thm:vol4-coherent});
1145:treat as \Cref{cor:vol3-cannot-build}).
1150:\label{app:full-yaml}
1214:\label{app:lean-validation}
1246:\label{app:manifest}
1278:\bibitem{vol3}
1282:\bibitem{vol2-part2}
1286:\bibitem{mathlib4}
1291:\bibitem{mathlib-wiki-deps}
1296:\bibitem{mathlib-wiki-shared}
1302:\bibitem{lean-action}
1307:\bibitem{elan}
1311:\bibitem{actions-cache}
1316:\bibitem{rasekh-elem-topos}
1320:\bibitem{vol3-verdicts}
1324:\bibitem{lean4-doc}
1329:\bibitem{reservoir}
1333:\bibitem{vol4-knowledge-base}

exec
/usr/local/bin/zsh -lc "rg -n '(\\\\texttt\\{["'^}]{45,}|'"\\\\url\\{["'^}]{55,}|'"\\\\verb\\|["'^|]{55,}|[A-Za-z0-9_./:-]{65,})'"' papers/latex/infra-mathlib-cache.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
519:DST=/path/to/hott-riemann-hypothesis-vol4/lean/.lake/packages/mathlib
685:\verb|mathlib-${{ hashFiles('lean/lake-manifest.json', 'lean/lean-toolchain') }}|,
953:\texttt{lean/.lake/build/lib/lean/InfraMathlibCache.olean} exists
1294:\url{https://github.com/leanprover-community/mathlib4/wiki/Using-mathlib4-as-a-dependency}.
1300:\url{https://github.com/leanprover-community/mathlib4/wiki/Project-setup:-globally-shared-mathlib-installation}.
1327:\url{https://lean-lang.org/doc/reference/latest/Build-Tools-and-Distribution/Managing-Toolchains-with-Elan/}.

exec
/usr/local/bin/zsh -lc "rg -n '\\\\\\\\"'$|'"\\\\\\(|\\\\\\)|\\"'$'"\\"'$|'"\\\\begin\\{tabular\\}|\\\\begin\\{lstlisting\\}|\\\\end\\{lstlisting\\}|\\\\begin\\{tikzcd\\}|\\\\end\\{tikzcd\\}' papers/latex/infra-mathlib-cache.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
83:\title{Cross-Cutting Infrastructure I:\\
86:\author{Matthew Long \\
87:\textit{The YonedaAI Collaboration} \\
88:\textit{YonedaAI Research Collective} \\
89:Chicago, IL \\
514:\begin{lstlisting}[style=shellstyle]
523:\end{lstlisting}
623:\begin{lstlisting}[style=yamlstyle]
668:\end{lstlisting}
753:codex review). The (\(\infty\),1)-elementarity question for the
780:\begin{tikzcd}[column sep=large, row sep=large]
781:& \textbf{infra-mathlib-cache} \arrow[d] \arrow[dl] \arrow[dr] \\
782:\text{OQ1, OQ3, OQ5} \arrow[dr] & \text{infra-cauchy-reals} \arrow[d] & \text{infra-comparison-lemmas} \arrow[dl] \\
783:& \text{Verdict Matrix} & \\
784:\end{tikzcd}
816:\begin{lstlisting}[style=leanstyle]
829:\end{lstlisting}
888:\begin{lstlisting}[style=shellstyle]
904:\end{lstlisting}
934:\begin{lstlisting}[style=shellstyle]
940:\end{lstlisting}
947:\begin{lstlisting}[style=shellstyle]
951:\end{lstlisting}
962:\begin{tabular}{ll}
964:\textbf{Item} & \textbf{Status} \\
966:Source-warm cache transferred & Done \\
967:Toolchain pin coherent & Done \\
968:\texttt{lean-cache.yml} written & Done \\
969:\texttt{InfraMathlibCache.lean} drafted & Done \\
970:Olean cache populated locally & Done (8020 oleans) \\
971:\texttt{lake build InfraMathlibCache} green locally & Done (4.8\,s) \\
972:GitHub Actions CI run validated & Deferred to first push \\
1155:\begin{lstlisting}[style=yamlstyle]
1211:\end{lstlisting}
1218:\begin{lstlisting}[style=leanstyle]
1243:\end{lstlisting}
1252:\begin{tabular}{lll}
1254:\textbf{Package} & \textbf{Short SHA-1} & \textbf{Toolchain} \\
1256:mathlib & \texttt{0f9072dd907c} & \texttt{v4.30.0-rc2} \\
1257:batteries & \texttt{5c57f3857ba8} & \texttt{v4.30.0-rc2} \\
1258:aesop & \texttt{f0c6e183ea26} & \texttt{v4.30.0-rc2} \\
1259:Qq & \texttt{1cc7e819b9b9} & \texttt{v4.30.0-rc2} \\
1260:Cli & \texttt{13567aed1ac4} & \texttt{v4.30.0-rc2} \\
1261:importGraph & \texttt{cdab3938ccab} & \texttt{v4.30.0-rc2} \\
1262:LeanSearchClient & \texttt{c5d5b8fe6e51} & \texttt{v4.30.0-rc2} \\
1263:plausible & \texttt{293af9b2a383} & \texttt{v4.30.0-rc2} \\
1264:proofwidgets & \texttt{2db6054a4432} (v0.0.98) & \texttt{v4.30.0-rc2} \\

codex
The static pass shows all declared `\Cref`/`\cite` keys have plausible local definitions. I’m going to run the installed TeX checkers and a PDF build into `/tmp` so any actual compilation or box diagnostics come from LaTeX rather than inference.
2026-05-06T03:16:16.936470Z ERROR codex_core::tools::router: error=exec_command failed for `/usr/local/bin/zsh -lc 'rm -rf /tmp/infra-mathlib-cache-review && mkdir -p /tmp/infra-mathlib-cache-review && pdflatex -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=/tmp/infra-mathlib-cache-review papers/latex/infra-mathlib-cache.tex'`: CreateProcess { message: "Rejected(\"`/usr/local/bin/zsh -lc 'rm -rf /tmp/infra-mathlib-cache-review && mkdir -p /tmp/infra-mathlib-cache-review && pdflatex -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=/tmp/infra-mathlib-cache-review papers/latex/infra-mathlib-cache.tex'` rejected: blocked by policy\")" }
exec
/usr/local/bin/zsh -lc 'lacheck papers/latex/infra-mathlib-cache.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
"papers/latex/infra-mathlib-cache.tex", line 38: possible unwanted space at "{"
"papers/latex/infra-mathlib-cache.tex", line 46: possible unwanted space at "{"
"papers/latex/infra-mathlib-cache.tex", line 54: possible unwanted space at "{"
"papers/latex/infra-mathlib-cache.tex", line 630: Use ` to begin quotation, not ' " 'lean"
"papers/latex/infra-mathlib-cache.tex", line 634: Use ` to begin quotation, not ' " 'lean"
"papers/latex/infra-mathlib-cache.tex", line 644: Whitespace before punctation mark in " ."
"papers/latex/infra-mathlib-cache.tex", line 650: Whitespace before punctation mark in " ."
"papers/latex/infra-mathlib-cache.tex", line 655: possible unwanted space at "{"
"papers/latex/infra-mathlib-cache.tex", line 656: Use ` to begin quotation, not ' " 'lean"
"papers/latex/infra-mathlib-cache.tex", line 668: <- unmatched "\end{lstlisting}"
"papers/latex/infra-mathlib-cache.tex", line 655: -> unmatched "math begin $"
"papers/latex/infra-mathlib-cache.tex", line 951: <- unmatched "\end{lstlisting}"
"papers/latex/infra-mathlib-cache.tex", line 948: -> unmatched "math begin $"
"papers/latex/infra-mathlib-cache.tex", line 1162: Use ` to begin quotation, not ' " 'lean"
"papers/latex/infra-mathlib-cache.tex", line 1166: Use ` to begin quotation, not ' " 'lean"
"papers/latex/infra-mathlib-cache.tex", line 1179: Whitespace before punctation mark in " ."
"papers/latex/infra-mathlib-cache.tex", line 1185: Whitespace before punctation mark in " ."
"papers/latex/infra-mathlib-cache.tex", line 1190: possible unwanted space at "{"
"papers/latex/infra-mathlib-cache.tex", line 1191: Use ` to begin quotation, not ' " 'lean"
"papers/latex/infra-mathlib-cache.tex", line 1205: Use ' to end quotation, not ` "true`"
"papers/latex/infra-mathlib-cache.tex", line 1211: <- unmatched "\end{lstlisting}"
"papers/latex/infra-mathlib-cache.tex", line 1190: -> unmatched "math begin $"
"papers/latex/infra-mathlib-cache.tex", line 1338: <- unmatched "\end{document}"
"papers/latex/infra-mathlib-cache.tex", line 1155: -> unmatched "\begin{lstlisting}"
"papers/latex/infra-mathlib-cache.tex", line 1339: <- unmatched "end of file papers/latex/infra-mathlib-cache.tex"
"papers/latex/infra-mathlib-cache.tex", line 947: -> unmatched "\begin{lstlisting}"
"papers/latex/infra-mathlib-cache.tex", line 1339: <- unmatched "end of file papers/latex/infra-mathlib-cache.tex"
"papers/latex/infra-mathlib-cache.tex", line 623: -> unmatched "\begin{lstlisting}"
"papers/latex/infra-mathlib-cache.tex", line 1339: <- unmatched "end of file papers/latex/infra-mathlib-cache.tex"
"papers/latex/infra-mathlib-cache.tex", line 94: -> unmatched "\begin{document}"

exec
/usr/local/bin/zsh -lc 'chktex -q papers/latex/infra-mathlib-cache.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 2 in 0ms:
Warning 24 in papers/latex/infra-mathlib-cache.tex line 129: Delete this space to maintain correct pagereferences.
\label{sec:intro}  
^
Warning 2 in papers/latex/infra-mathlib-cache.tex line 131: Non-breaking space (`~') should have been used.
Volume III of the HoTT-Riemann programme \cite{vol3} produced six  
                                        ^
Warning 13 in papers/latex/infra-mathlib-cache.tex line 137: Intersentence spacing (`\@') should perhaps be used.
infrastructure failure is uniform across Volume III: each topic's  
                                                   ^
Warning 2 in papers/latex/infra-mathlib-cache.tex line 157: Non-breaking space (`~') should have been used.
\cite{vol4-knowledge-base} for the project-level briefing.  
^
Warning 24 in papers/latex/infra-mathlib-cache.tex line 164: Delete this space to maintain correct pagereferences.
\label{sec:contrib}  
^
Warning 26 in papers/latex/infra-mathlib-cache.tex line 191: You ought to remove spaces in front of punctuation.
trivial (\texttt{cache\_works : 2 + 2 = 4 := by rfl}), but the act  
                             ^
Warning 26 in papers/latex/infra-mathlib-cache.tex line 191: You ought to remove spaces in front of punctuation.
trivial (\texttt{cache\_works : 2 + 2 = 4 := by rfl}), but the act  
                                         ^
Warning 24 in papers/latex/infra-mathlib-cache.tex line 209: Delete this space to maintain correct pagereferences.
\label{sec:warm-meanings}  
^
Warning 24 in papers/latex/infra-mathlib-cache.tex line 254: Delete this space to maintain correct pagereferences.
\label{sec:framework}  
^
Warning 24 in papers/latex/infra-mathlib-cache.tex line 273: Delete this space to maintain correct pagereferences.
\label{def:package}  
^
Warning 24 in papers/latex/infra-mathlib-cache.tex line 285: Delete this space to maintain correct pagereferences.
\label{def:package-graph}  
^
Warning 24 in papers/latex/infra-mathlib-cache.tex line 294: Delete this space to maintain correct pagereferences.
\label{def:manifest}  
^
Warning 24 in papers/latex/infra-mathlib-cache.tex line 310: Delete this space to maintain correct pagereferences.
\label{def:toolchain-compat}  
^
Warning 24 in papers/latex/infra-mathlib-cache.tex line 327: Delete this space to maintain correct pagereferences.
\label{def:olean-cache}  
^
Warning 24 in papers/latex/infra-mathlib-cache.tex line 339: Delete this space to maintain correct pagereferences.
\label{def:warm-states}  
^
Warning 24 in papers/latex/infra-mathlib-cache.tex line 352: Delete this space to maintain correct pagereferences.
\label{def:cache-transfer}  
^
Warning 24 in papers/latex/infra-mathlib-cache.tex line 367: Delete this space to maintain correct pagereferences.
\label{sec:postmortem}  
^
Warning 2 in papers/latex/infra-mathlib-cache.tex line 401: Non-breaking space (`~') should have been used.
The recommended pattern \cite{mathlib-wiki-shared} for sharing a  
                       ^
Warning 13 in papers/latex/infra-mathlib-cache.tex line 403: Intersentence spacing (`\@') should perhaps be used.
used in Volume III.  
                  ^
Warning 24 in papers/latex/infra-mathlib-cache.tex line 431: Delete this space to maintain correct pagereferences.
\label{sec:toolchain-postmortem}  
^
Warning 24 in papers/latex/infra-mathlib-cache.tex line 437: Delete this space to maintain correct pagereferences.
\label{thm:toolchain-coherence}  
^
Warning 24 in papers/latex/infra-mathlib-cache.tex line 457: Delete this space to maintain correct pagereferences.
\label{cor:vol3-cannot-build}  
^
Warning 24 in papers/latex/infra-mathlib-cache.tex line 483: Delete this space to maintain correct pagereferences.
\label{thm:vol4-coherent}  
^
Warning 24 in papers/latex/infra-mathlib-cache.tex line 508: Delete this space to maintain correct pagereferences.
\label{sec:transfer}  
^
Warning 24 in papers/latex/infra-mathlib-cache.tex line 526: Delete this space to maintain correct pagereferences.
\label{rem:transfer-correctness}  
^
Warning 36 in papers/latex/infra-mathlib-cache.tex line 556: You should put a space in front of parenthesis.
\textit{chore(LinearAlgebra/Projection): rename  
             ^
Warning 24 in papers/latex/infra-mathlib-cache.tex line 566: Delete this space to maintain correct pagereferences.
\label{def:reprod-seal}  
^
Warning 3 in papers/latex/infra-mathlib-cache.tex line 573: You should enclose the previous parenthesis with `{}'.
\{P.\mathsf{rev}\}_{P \in V}  
                ^^
Warning 24 in papers/latex/infra-mathlib-cache.tex line 581: Delete this space to maintain correct pagereferences.
\label{thm:seal-stability}  
^
Warning 24 in papers/latex/infra-mathlib-cache.tex line 596: Delete this space to maintain correct pagereferences.
\label{sec:ci-workflow}  
^
Warning 2 in papers/latex/infra-mathlib-cache.tex line 612: Non-breaking space (`~') should have been used.
\cite{mathlib-wiki-deps} on cache miss to download oleans from  
^
Warning 24 in papers/latex/infra-mathlib-cache.tex line 673: Delete this space to maintain correct pagereferences.
\label{thm:ci-warm}  
^
Warning 24 in papers/latex/infra-mathlib-cache.tex line 725: Delete this space to maintain correct pagereferences.
\label{sec:downstream}  
^
Warning 2 in papers/latex/infra-mathlib-cache.tex line 737: Non-breaking space (`~') should have been used.
Volume III pattern \cite{vol3-verdicts} of nine incomplete verdicts  
                  ^
Warning 2 in papers/latex/infra-mathlib-cache.tex line 740: Non-breaking space (`~') should have been used.
of \cite{vol2-part2}.  
  ^
Warning 24 in papers/latex/infra-mathlib-cache.tex line 808: Delete this space to maintain correct pagereferences.
\label{sec:empirical}  
^
Warning 24 in papers/latex/infra-mathlib-cache.tex line 859: Delete this space to maintain correct pagereferences.
\label{sec:haskell}  
^
Warning 24 in papers/latex/infra-mathlib-cache.tex line 907: Delete this space to maintain correct pagereferences.
\label{sec:results}  
^
Warning 44 in papers/latex/infra-mathlib-cache.tex line 963: User Regex: -2:Use \toprule, \midrule, or \bottomrule from booktabs.
\hline  
^^^^^^
Warning 44 in papers/latex/infra-mathlib-cache.tex line 965: User Regex: -2:Use \toprule, \midrule, or \bottomrule from booktabs.
\hline  
^^^^^^
Warning 44 in papers/latex/infra-mathlib-cache.tex line 973: User Regex: -2:Use \toprule, \midrule, or \bottomrule from booktabs.
\hline  
^^^^^^
Warning 24 in papers/latex/infra-mathlib-cache.tex line 996: Delete this space to maintain correct pagereferences.
\label{sec:discussion}  
^
Warning 24 in papers/latex/infra-mathlib-cache.tex line 1090: Delete this space to maintain correct pagereferences.
\label{sec:conclusion}  
^
Warning 24 in papers/latex/infra-mathlib-cache.tex line 1150: Delete this space to maintain correct pagereferences.
\label{app:full-yaml}  
^
Warning 24 in papers/latex/infra-mathlib-cache.tex line 1214: Delete this space to maintain correct pagereferences.
\label{app:lean-validation}  
^
Warning 24 in papers/latex/infra-mathlib-cache.tex line 1246: Delete this space to maintain correct pagereferences.
\label{app:manifest}  
^
Warning 44 in papers/latex/infra-mathlib-cache.tex line 1253: User Regex: -2:Use \toprule, \midrule, or \bottomrule from booktabs.
\hline  
^^^^^^
Warning 44 in papers/latex/infra-mathlib-cache.tex line 1255: User Regex: -2:Use \toprule, \midrule, or \bottomrule from booktabs.
\hline  
^^^^^^
Warning 44 in papers/latex/infra-mathlib-cache.tex line 1265: User Regex: -2:Use \toprule, \midrule, or \bottomrule from booktabs.
\hline  
^^^^^^
Warning 12 in papers/latex/infra-mathlib-cache.tex line 1279: Interword spacing (`\ ') should perhaps be used.
M.~Long. \emph{HoTT Riemann Hypothesis: Volume III --- Open  
        ^
Warning 12 in papers/latex/infra-mathlib-cache.tex line 1283: Interword spacing (`\ ') should perhaps be used.
M.~Long. \emph{Cubical HIIT Cauchy Reals: Volume II Part II}.  
        ^
Warning 12 in papers/latex/infra-mathlib-cache.tex line 1303: Interword spacing (`\ ') should perhaps be used.
leanprover. \emph{lean-action: GitHub action for standard CI in  
           ^
Warning 12 in papers/latex/infra-mathlib-cache.tex line 1308: Interword spacing (`\ ') should perhaps be used.
leanprover. \emph{elan: The Lean version manager}. GitHub  
           ^
Warning 12 in papers/latex/infra-mathlib-cache.tex line 1309: Interword spacing (`\ ') should perhaps be used.
repository. \url{https://github.com/leanprover/elan}.  
           ^
Warning 12 in papers/latex/infra-mathlib-cache.tex line 1312: Interword spacing (`\ ') should perhaps be used.
GitHub. \emph{actions/cache: Cache dependencies and build outputs  
       ^
Warning 12 in papers/latex/infra-mathlib-cache.tex line 1317: Interword spacing (`\ ') should perhaps be used.
N.~Rasekh. \emph{A Theory of Elementary Higher Toposes}.  
          ^
Warning 12 in papers/latex/infra-mathlib-cache.tex line 1321: Interword spacing (`\ ') should perhaps be used.
M.~Long. \emph{lean-verdicts.md: Authoritative Lean verdict  
        ^
Warning 12 in papers/latex/infra-mathlib-cache.tex line 1325: Interword spacing (`\ ') should perhaps be used.
leanprover. \emph{Managing Toolchains with Elan}. Lean Reference  
           ^
Warning 12 in papers/latex/infra-mathlib-cache.tex line 1330: Interword spacing (`\ ') should perhaps be used.
Lean Reservoir. \emph{Lean package registry}.  
               ^
Warning 12 in papers/latex/infra-mathlib-cache.tex line 1334: Interword spacing (`\ ') should perhaps be used.
The YonedaAI Collaboration. \emph{Volume IV Knowledge Base}.  
                           ^
Warning 8 in papers/latex/infra-mathlib-cache.tex line 1335: Wrong length of dash may have been used.
2026-05-05.  
    ^
Warning 8 in papers/latex/infra-mathlib-cache.tex line 1335: Wrong length of dash may have been used.
2026-05-05.  
       ^

exec
/usr/local/bin/zsh -lc 'pdflatex -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=/tmp -jobname=infra-mathlib-cache-review papers/latex/infra-mathlib-cache.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 1 in 0ms:
This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
./papers/latex/infra-mathlib-cache.tex:0: I can't write on file `infra-mathlib-
cache-review.log'.
(Press Enter to retry, or Control-D to exit; default file extension is `.log')
Please type another transcript file name
./papers/latex/infra-mathlib-cache.tex:0: Emergency stop
./papers/latex/infra-mathlib-cache.tex:0:  ==> Fatal error occurred, no output 
PDF file produced!

codex
The TeX binary is installed, but the sandbox refused even the transcript/log write, so the build cannot progress past TeX’s log-file open. I’ll still report that explicitly and keep the findings grounded in source inspection plus `chktex`/`lacheck` output.
exec
/usr/local/bin/zsh -lc "perl -ne 'while(/\\\\(?:Cref|cref|ref)\\{(["'^}]+)'"\\}/g){for(split /,\\s*/, "'$1){print "$_'"\\n\"}}' papers/latex/infra-mathlib-cache.tex | sort -u" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
cor:vol3-cannot-build
def:cache-transfer
def:manifest
def:package
def:package-graph
def:toolchain-compat
def:warm-states
rem:transfer-correctness
sec:ci-workflow
sec:discussion
sec:downstream
sec:empirical
sec:framework
sec:haskell
sec:postmortem
sec:results
sec:toolchain-postmortem
sec:transfer
thm:ci-warm
thm:seal-stability
thm:toolchain-coherence
thm:vol4-coherent

exec
/usr/local/bin/zsh -lc "perl -ne 'while(/\\\\label\\{(["'^}]+)'"\\}/g){print \""'$1'"\\n\"}' papers/latex/infra-mathlib-cache.tex | sort | uniq -d" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
exec
/usr/local/bin/zsh -lc "perl -ne 'while(/\\\\label\\{(["'^}]+)'"\\}/g){print \""'$1'"\\n\"}' papers/latex/infra-mathlib-cache.tex | sort -u" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
app:full-yaml
app:lean-validation
app:manifest
cor:vol3-cannot-build
def:cache-transfer
def:manifest
def:olean-cache
def:package
def:package-graph
def:reprod-seal
def:toolchain-compat
def:warm-states
rem:transfer-correctness
sec:ci-workflow
sec:conclusion
sec:contrib
sec:discussion
sec:downstream
sec:empirical
sec:framework
sec:haskell
sec:intro
sec:postmortem
sec:results
sec:toolchain-postmortem
sec:transfer
sec:warm-meanings
thm:ci-warm
thm:seal-stability
thm:toolchain-coherence
thm:vol4-coherent

exec
/usr/local/bin/zsh -lc "perl -ne 'while(/\\\\cite\\{(["'^}]+)'"\\}/g){for(split /,\\s*/, "'$1){print "$_'"\\n\"}}' papers/latex/infra-mathlib-cache.tex | sort -u" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
actions-cache
elan
lean-action
lean4-doc
mathlib-wiki-deps
mathlib-wiki-shared
mathlib4
rasekh-elem-topos
reservoir
vol2-part2
vol3
vol3-verdicts
vol4-knowledge-base

exec
/usr/local/bin/zsh -lc "comm -23 <(perl -ne 'while(/\\\\(?:Cref|cref|ref)\\{(["'^}]+)'"\\}/g){for(split /,\\s*/, "'$1){print "$_'"\\n\"}}' papers/latex/infra-mathlib-cache.tex | sort -u) <(perl -ne 'while(/\\\\label\\{(["'^}]+)'"\\}/g){print \""'$1'"\\n\"}' papers/latex/infra-mathlib-cache.tex | sort -u)" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
exec
/usr/local/bin/zsh -lc "comm -23 <(perl -ne 'while(/\\\\cite\\{(["'^}]+)'"\\}/g){for(split /,\\s*/, "'$1){print "$_'"\\n\"}}' papers/latex/infra-mathlib-cache.tex | sort -u) <(perl -ne 'while(/\\\\bibitem\\{(["'^}]+)'"\\}/g){print \""'$1'"\\n\"}' papers/latex/infra-mathlib-cache.tex | sort -u)" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
 succeeded in 0ms:
exec
/usr/local/bin/zsh -lc 'ls -l papers/latex/infra-mathlib-cache.pdf papers/latex/infra-mathlib-cache.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
exec
/usr/local/bin/zsh -lc "perl -ne 'while(/\\\\(begin|end)\\{(["'^}]+)'"\\}/g){print \""'$1 $2 $.'"\\n\"}' papers/latex/infra-mathlib-cache.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
-rw-r--r--  1 mlong  staff  341965 May  5 21:15 papers/latex/infra-mathlib-cache.pdf
-rw-r--r--  1 mlong  wheel   50393 May  5 21:14 papers/latex/infra-mathlib-cache.tex

 succeeded in 0ms:
begin tikzpicture 69
end tikzpicture 79
begin document 94
begin abstract 97
end abstract 124
begin enumerate 167
end enumerate 206
begin description 214
end description 228
begin definition 272
end definition 282
begin definition 284
end definition 291
begin definition 293
end definition 301
begin definition 309
end definition 315
begin remark 317
end remark 324
begin definition 326
end definition 336
begin definition 338
begin itemize 341
end itemize 348
end definition 349
begin definition 351
end definition 364
begin quote 378
end quote 382
begin theorem 436
end theorem 442
begin proof 444
end proof 454
begin corollary 456
end corollary 465
begin remark 467
end remark 471
begin theorem 482
end theorem 487
begin proof 489
end proof 505
begin lstlisting 514
end lstlisting 523
begin remark 525
end remark 534
begin itemize 542
end itemize 561
begin definition 565
end definition 578
begin theorem 580
end theorem 584
begin proof 586
end proof 593
begin enumerate 605
end enumerate 616
begin lstlisting 623
end lstlisting 668
begin theorem 672
end theorem 681
begin proof 683
end proof 696
begin remark 698
end remark 705
begin itemize 712
end itemize 722
begin description 732
end description 771
begin center 779
begin tikzcd 780
end tikzcd 784
end center 785
begin itemize 794
end itemize 799
begin lstlisting 816
end lstlisting 829
begin remark 831
end remark 841
begin quote 847
end quote 852
begin itemize 872
end itemize 883
begin lstlisting 888
end lstlisting 904
begin itemize 913
end itemize 927
begin lstlisting 934
end lstlisting 940
begin lstlisting 947
end lstlisting 951
begin center 961
begin tabular 962
end tabular 974
end center 975
begin itemize 1002
end itemize 1011
begin enumerate 1015
end enumerate 1036
begin description 1040
end description 1087
begin enumerate 1109
end enumerate 1118
begin itemize 1126
end itemize 1136
begin lstlisting 1155
end lstlisting 1211
begin lstlisting 1218
end lstlisting 1243
begin center 1251
begin tabular 1252
end tabular 1266
end center 1267
begin thebibliography 1276
end thebibliography 1337
end document 1338

exec
/usr/local/bin/zsh -lc 'pdfinfo papers/latex/infra-mathlib-cache.pdf' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
Title:           
Subject:         
Keywords:        
Author:          
Creator:         LaTeX with hyperref
Producer:        pdfTeX-1.40.29
CreationDate:    Tue May  5 21:15:01 2026 CST
ModDate:         Tue May  5 21:15:01 2026 CST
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
File size:       341965 bytes
Optimized:       no
PDF version:     1.7

exec
/usr/local/bin/zsh -lc 'pdftotext -layout -f 24 -l 27 papers/latex/infra-mathlib-cache.pdf -' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 99 in 0ms:
Command Line Error: Wrong page range given: the first page (24) can not be after the last page (21).

exec
/usr/local/bin/zsh -lc 'pdftotext -layout -f 1 -l 2 papers/latex/infra-mathlib-cache.pdf -' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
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
                                       1 Introduction                                                                                2
                                         1.1 Contributions . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .     2
                                         1.2 What “pre-warmed” means in this paper . . . . . . . . . . . . . . . . . . . .           3
                                         1.3 Outline . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .   3

                                                                                      1
2 Mathematical Framework                                                                        3

3 Volume III Postmortem                                                                         4
  3.1 The verdict matrix . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .        5
  3.2 Three-pronged proximate cause . . . . . . . . . . . . . . . . . . . . . . . . .           5
  3.3 Combined effect . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .       5

4 Toolchain Compatibility                                                                       5
  4.1 The Volume IV fix . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .         6

5 Cache Transfer Protocol                                                                       6
  5.1 The transfer operation . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .        6
  5.2 What was transferred . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .        7
  5.3 The reproducibility seal . . . . . . . . . . . . . . . . . . . . . . . . . . . . .        7

6 The CI Workflow                                                                              8
  6.1 Design constraints . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .       8
  6.2 Specification . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .    8
  6.3 Why this works . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .       9
  6.4 The lean-action stub . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .       9

7 Downstream Use                                                                               10
  7.1 Direct dependants . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .      10
  7.2 Dependency graph . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .         10
  7.3 Volume IV without this infrastructure . . . . . . . . . . . . . . . . . . . . .          11

8 Empirical Validation                                                                         11
  8.1 The validation file . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .    11
  8.2 The empirical contract . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .       12

9 Haskell Support Code                                                                         12
  9.1 Module layout . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .      12
  9.2 Sample output . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .      12

10 Results                                                                                     13
   10.1 Cache transfer outcome . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .     13
   10.2 Olean cache outcome (empirical) . . . . . . . . . . . . . . . . . . . . . . . .        13
   10.3 The empirical lake build test . . . . . . . . . . . . . . . . . . . . . . . . .        14
   10.4 Status table . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .   14

11 Discussion                                                                                  14
   11.1 What is genuinely new . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .      14
   11.2 Limitations . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .    15
   11.3 Alternative designs considered . . . . . . . . . . . . . . . . . . . . . . . . . .     15




                                                2

exec
/usr/local/bin/zsh -lc 'pdftotext -layout -f 14 -l 18 papers/latex/infra-mathlib-cache.pdf -' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
9.2    Sample output
For Volume IV’s manifest, Main.hs prints:
Volume IV Lake Package Graph
============================
hott-riemann-hypothesis-vol4 [leanprover/lean4:v4.30.0-rc2]
  +- mathlib (rev 50fb945baba7) [leanprover/lean4:v4.30.0-rc2]
  +- batteries (rev 5c57f3857ba8) [leanprover/lean4:v4.30.0-rc2]
  +- aesop (rev f0c6e183ea26) [leanprover/lean4:v4.30.0-rc2]
  +- Qq (rev 1cc7e819b9b9) [leanprover/lean4:v4.30.0-rc2]
  +- Cli (rev 13567aed1ac4) [leanprover/lean4:v4.30.0-rc2]
  +- importGraph (rev cdab3938ccab) [leanprover/lean4:v4.30.0-rc2]
  +- LeanSearchClient (rev c5d5b8fe6e51) [leanprover/lean4:v4.30.0-rc2]
  +- plausible (rev 293af9b2a383) [leanprover/lean4:v4.30.0-rc2]
  +- proofwidgets (rev 2db6054a4432) [leanprover/lean4:v4.30.0-rc2]

Toolchain coherent: True
Package count: 10



10     Results
10.1    Cache transfer outcome
The Phase 1 cache transfer succeeded. At paper preparation:
   • lean/.lake/packages/mathlib/ exists with size 530 MB of source on disk;
   • the snapshot, when initially transferred, was at Mathlib commit 50fb945baba7aafe7aa9bd733149db5
     running lake update during paper preparation advanced the manifest to Mathlib mas-
     ter commit 0f9072dd907c6e2e4264ab241a049cab50137f7c;
   • the snapshot’s lean-toolchain reads leanprover/lean4:v4.30.0-rc2;
   • the Volume IV root lean-toolchain also reads leanprover/lean4:v4.30.0-rc2;
   • the global toolchain coherence condition of Theorem 4.4 is satisfied.

10.2    Olean cache outcome (empirical)
After running lake exe cache get from lean/, the Mathlib precompiled olean cache is
materialised at lean/.lake/packages/mathlib/.lake/build/. We verify by
$ find lean/.lake/packages/mathlib/.lake/build/lib \
      -name "*.olean" | wc -l
8020
$ du -sh lean/.lake/packages/mathlib/.lake/build
6.1G

The cache is now olean-warm in the sense of Theorem 2.7.

                                            14
10.3    The empirical lake build test
The smoke test of Section 8 executed cleanly:
$ cd lean && lake build InfraMathlibCache
[779/780] Built InfraMathlibCache (4.8s)
Build completed successfully (780 jobs).

The compiled artefact lean/.lake/build/lib/lean/InfraMathlibCache.olean exists on
disk; the build returned exit code 0; the elapsed wall-clock time for the final 780-job build
was approximately five seconds because all 8020 Mathlib oleans were already cached. This
is the empirical proof of concept the paper claims.

10.4    Status table
          Item                                       Status
          Source-warm cache transferred              Done
          Toolchain pin coherent                     Done
          lean-cache.yml written                     Done
          InfraMathlibCache.lean drafted             Done
          Olean cache populated locally              Done (8020 oleans)
          lake build InfraMathlibCache green locally Done (4.8 s)
          GitHub Actions CI run validated            Deferred to first push

    The only item not directly executed during paper preparation is the GitHub Actions CI
run itself, since the workflow is activated only when the repository receives a push event on
the main branch. The local empirical build nevertheless exercises every step the workflow
itself performs: elan toolchain selection, manifest resolution, lake exe cache get download
from the Mathlib cache server, and the InfraMathlibCache smoke compile. The two CI-
specific mechanisms not exercised locally are actions/checkout@v4 (a routine Git checkout)
and actions/cache@v4 (which is responsible only for restoring/saving an opaque tarball of
lean/.lake/packages). Both are stable, widely used GitHub Actions whose published
behaviour has been independently audited by the Actions ecosystem; we therefore consider
the CI run a mechanical recomposition of the locally-validated steps rather than a separate
empirical claim.


11     Discussion
11.1    What is genuinely new
Most of the engineering described here is folklore in the Lean community. What is novel for
the HoTT-Riemann programme is:

   • the explicit identification of toolchain string mismatch (rather than network failure) as
     the dominant cause of Volume III’s incomplete verdicts;

   • the formalisation of source-warm/olean-warm/CI-warm as distinct states (Theorem 2.7);

                                             15
   • the seal-stability theorem (Theorem 5.3) that justifies Phase 1’s bit-for-bit copy as an
     acceptable substitute for re-resolving the manifest from scratch.

11.2    Limitations
  1. The empirical local build verifies the cache for the present paper’s smoke test only.
     The downstream OQ1, OQ3, OQ5 Lean shadows import larger fragments of Mathlib
     (notably Mathlib.NumberTheory.LSeries.RiemannZeta); their builds will exercise
     oleans that the smoke test does not touch. We claim the infrastructure unblocks those
     builds; we do not claim to have run them.

  2. lean-action@v1 is a third-party dependency maintained by the Lean organisation. If
     the action is yanked or its API changes, the workflow must fall back to a hand-rolled
     elan/lake script.

  3. The Mathlib commit 0f9072dd907c is a moving point on master. Subsequent volumes
     will need either to advance the pin coherently across all three infrastructure papers or
     to freeze on a tagged release such as v4.30.0.

  4. The first GitHub Actions CI run on the main branch will populate the actions/cache@v4
     entry; until that run occurs, the very first CI invocation on a fresh runner will pay the
     full cost of lake exe cache get.

11.3    Alternative designs considered
Tagged release pin. Pinning to leanprover-community/mathlib4@v4.30.0 (a release tag,
    not master) would eliminate the drift problem entirely. We did not choose this for two
    reasons. First, Volume IV’s research papers will likely need lemmas introduced into
    Mathlib after v4.30.0 (notably the Mathlib.NumberTheory.LSeries.RiemannZeta
    lemma riemannZeta ne zero of one le re which the Volume III codex review iden-
    tified as needed for the OQ6 two-line repair, plus continuing work on the Cauchy-real
    h-set characterisation). Second, the master pin with manifest freezing inherits any
    post-v4.30.0 bug fixes automatically. The cost is the maintenance overhead of run-
    ning lake update periodically and verifying that the new pin still builds; we judge
    this less expensive than tracking which downstream paper needs which post-tag lemma
    and back-porting accordingly.

Reservoir-based dependency. Lean Reservoir [12] provides indexed package metadata.
    We considered switching from require mathlib from git to a Reservoir reference
    but opted against it for backward compatibility with Volume III’s lakefile pattern.

Self-hosted runner with persistent cache. A self-hosted GitHub Actions runner could
     pre-warm Mathlib once and persist it indefinitely. This is faster but introduces an
     operational burden the YonedaAI Collaboration is not currently staffed to absorb.




                                             16
Nix flake. A Nix flake with pinned Mathlib would yield the strongest reproducibility guar-
     antee: deterministic byte-for-byte binaries, sealed at the toolchain level, with content-
     addressed storage of build artefacts. The cost is operational. A flake introduces a
     Nix toolchain prerequisite for every contributor and every CI runner, increases first-
     time setup latency by tens of minutes, and requires the maintainer to track upstream
     lean4-nix and mathlib4-nix flakes. Volume IV’s manifest-pinning approach is suffi-
     cient because the dominant failure mode (Cause 2 of Section 3) is master-branch drift,
     not nondeterministic builds. Pinning the manifest at a specific commit hash eliminates
     the drift problem while leaving binary determinism to elan, which is already determin-
     istic per toolchain string. Should later volumes encounter a binary-determinism failure
     (e.g., a Lean compiler bug whose fix introduces an ABI change mid-stream), the Nix
     flake becomes the correct response.


12     Conclusion and Future Work
This paper has documented the engineering layer that converts Volume III’s frequent infrastructure-
driven incomplete verdicts into a deterministic, reproducible CI build. The core artefacts are:
a 530 MB inherited Mathlib source snapshot at a known commit; a lean-toolchain pin re-
aligned to the snapshot’s toolchain; a CI workflow at .github/workflows/lean-cache.yml;
and a Lean validation file lean/InfraMathlibCache.lean whose successful compilation
(4.8 s, exit code 0, 8020 Mathlib oleans cached) is the cache’s empirical existence proof.

12.1     Sufficient conditions for downstream use
The downstream Lean shadows of Volume IV (OQ1, OQ3, OQ5, infra-cauchy-reals, infra-
comparison-lemmas) inherit a build-ready environment whenever the following four condi-
tions are met simultaneously:
  1. the cache transfer has produced a non-empty lean/.lake/packages/mathlib direc-
     tory (verified above);
  2. the toolchain pins agree (Theorem 4.4);
  3. lake exe cache get has been run from lean/ since the most recent lake update
     (verified above; produces 8020 oleans);
  4. lake build InfraMathlibCache returns exit code 0 locally (verified above).
All four conditions hold at the time of writing. Therefore the infrastructure is in a state
usable by the downstream papers without further action.

12.2     Future work
Future infrastructure work in subsequent volumes:
   • Volume V should consider a Nix flake or similar deterministic dependency manager to
     seal the toolchain at the binary level rather than the string level.

                                             17
    • Future infrastructure papers should generalise from “Mathlib cache” to “library-of-
      libraries cache”, enabling caching across agda/cubical, mathlib4, and rzk-lang/rzk
      simultaneously.

    • As Mathlib’s olean cache server load grows, contributing back a Volume IV-themed
      snapshot might be worthwhile.


Acknowledgements
Thanks to the leanprover-community maintainers for the lake exe cache get infrastruc-
ture and to the leanprover-action maintainers for the standardised CI action. Thanks to
the Volume III codex reviewer for the precise identification of the toolchain mismatch (the
diagnostic we now treat as Theorem 4.2).


A      The full lean-cache.yml workflow
For completeness, we reproduce the full text of .github/workflows/lean-cache.yml.
name: Lean Cache (Volume IV)

on:
  push:
    branches: [main]
    paths:
      - ’lean/**’
      - ’.github/workflows/lean-cache.yml’
  pull_request:
    paths:
      - ’lean/**’
  workflow_dispatch:

permissions:
  contents: read

jobs:
  build:
    name: lake build (with mathlib cache)
    runs-on: ubuntu-latest
    timeout-minutes: 60
    defaults:
      run:
        working-directory: ./lean

    steps:
      - name: Checkout
        uses: actions/checkout@v4

      - name: Restore .lake/packages cache
        id: cache-mathlib
        uses: actions/cache@v4


                                             18

exec
/usr/local/bin/zsh -lc "rg -n '[0-9a-f]{32,}|[A-Za-z0-9_./@:-]{38,}' papers/latex/infra-mathlib-cache.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
118:\texttt{lean/.lake/packages/mathlib/.lake/build/lib} is populated
221:\texttt{.lake/packages/mathlib/.lake/build/lib/}. Importing any
385:(\texttt{lean/oq1-coalgebraic-zeta-2k/Zeta2k.lean}, 9 incompletes),
494:\texttt{lean/.lake/packages/mathlib/lean-toolchain} file in the
516:SRC=/path/to/hott-riemann-hypothesis/lean/.lake/packages/mathlib
519:DST=/path/to/hott-riemann-hypothesis-vol4/lean/.lake/packages/mathlib
555:\texttt{50fb945baba7aafe7aa9bd733149db5b9398c178}, with subject
750:\texttt{Mathlib.NumberTheory.Padics.PadicNumbers} for $Q_p$ and
751:\texttt{Mathlib.NumberTheory.LSeries.RiemannZeta} for the OQ6
917:commit \texttt{50fb945baba7aafe7aa9bd733149db5b9398c178}; running
920:\texttt{0f9072dd907c6e2e4264ab241a049cab50137f7c};
933:at \texttt{lean/.lake/packages/mathlib/.lake/build/}. We verify by
935:$ find lean/.lake/packages/mathlib/.lake/build/lib \
938:$ du -sh lean/.lake/packages/mathlib/.lake/build
953:\texttt{lean/.lake/build/lib/lean/InfraMathlibCache.olean} exists
1019:\texttt{Mathlib.NumberTheory.LSeries.RiemannZeta}); their builds
1047:\texttt{Mathlib.NumberTheory.LSeries.RiemannZeta} lemma
1289:\url{https://github.com/leanprover-community/mathlib4}.
1294:\url{https://github.com/leanprover-community/mathlib4/wiki/Using-mathlib4-as-a-dependency}.
1300:\url{https://github.com/leanprover-community/mathlib4/wiki/Project-setup:-globally-shared-mathlib-installation}.
1305:\url{https://github.com/leanprover/lean-action}.
1327:\url{https://lean-lang.org/doc/reference/latest/Build-Tools-and-Distribution/Managing-Toolchains-with-Elan/}.

exec
/usr/local/bin/zsh -lc 'pdftotext -layout -f 18 -l 21 papers/latex/infra-mathlib-cache.pdf -' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
    • Future infrastructure papers should generalise from “Mathlib cache” to “library-of-
      libraries cache”, enabling caching across agda/cubical, mathlib4, and rzk-lang/rzk
      simultaneously.

    • As Mathlib’s olean cache server load grows, contributing back a Volume IV-themed
      snapshot might be worthwhile.


Acknowledgements
Thanks to the leanprover-community maintainers for the lake exe cache get infrastruc-
ture and to the leanprover-action maintainers for the standardised CI action. Thanks to
the Volume III codex reviewer for the precise identification of the toolchain mismatch (the
diagnostic we now treat as Theorem 4.2).


A      The full lean-cache.yml workflow
For completeness, we reproduce the full text of .github/workflows/lean-cache.yml.
name: Lean Cache (Volume IV)

on:
  push:
    branches: [main]
    paths:
      - ’lean/**’
      - ’.github/workflows/lean-cache.yml’
  pull_request:
    paths:
      - ’lean/**’
  workflow_dispatch:

permissions:
  contents: read

jobs:
  build:
    name: lake build (with mathlib cache)
    runs-on: ubuntu-latest
    timeout-minutes: 60
    defaults:
      run:
        working-directory: ./lean

    steps:
      - name: Checkout
        uses: actions/checkout@v4

      - name: Restore .lake/packages cache
        id: cache-mathlib
        uses: actions/cache@v4


                                             18
       with:
         path: lean/.lake/packages
         key: mathlib-${{ hashFiles(’lean/lake-manifest.json’,
                                 ’lean/lean-toolchain’) }}
         restore-keys: |
           mathlib-

     - name: Build Lean project
       uses: leanprover/lean-action@v1
       with:
         lake-package-directory: lean
         use-mathlib-cache: true
         auto-config: true
         build: true
         test: false

     - name: Explicit smoke test for InfraMathlibCache
       # Redundant with the lean-action ‘build: true‘ step above on
       # the default target; retained here so a green check on the
       # InfraMathlibCache target appears in the GitHub Actions UI as
       # a separate, named step (useful when triaging CI failures).
       working-directory: lean
       run: lake build InfraMathlibCache



B     The InfraMathlibCache.lean validation file
For completeness:
/-
  InfraMathlibCache.lean
  Empirical validation of Volume IV’s pre-warmed Mathlib cache.

  This file is intentionally tiny. The mathematical content is
  trivial; the engineering content is "Mathlib imports succeed
  and the toolchain pin matches".
-/

import Mathlib.Data.Nat.Basic
import Mathlib.Tactic.NormNum

namespace InfraMathlibCache

/-- The Mathlib cache works iff this theorem compiles. -/
theorem cache_works : 2 + 2 = 4 := by rfl

/-- A more interesting check: a Mathlib lemma is in scope. -/
example : (10 : Nat) - 7 = 3 := by norm_num

/-- Sum-of-first-n-naturals as a smoke test of Mathlib lemma reuse. -/


                                           19
theorem sum_three : 1 + 2 + 3 = 6 := by norm_num

end InfraMathlibCache



C     The Volume IV Lake manifest
For completeness, the resolved transitive dependency revisions inherited from the Volume
III Mathlib snapshot are:
               Package          Short SHA-1                  Toolchain
               mathlib          0f9072dd907c                 v4.30.0-rc2
               batteries        5c57f3857ba8                 v4.30.0-rc2
               aesop            f0c6e183ea26                 v4.30.0-rc2
               Qq               1cc7e819b9b9                 v4.30.0-rc2
               Cli              13567aed1ac4                 v4.30.0-rc2
               importGraph      cdab3938ccab                 v4.30.0-rc2
               LeanSearchClient c5d5b8fe6e51                 v4.30.0-rc2
               plausible        293af9b2a383                 v4.30.0-rc2
               proofwidgets     2db6054a4432 (v0.0.98)       v4.30.0-rc2
The Mathlib revision shown is the post-lake update pin captured during paper preparation.
The originally inherited revision 50fb945baba7 differed only by a small number of late-
master commits, none of which touched the kernel, Mathlib.Data.Nat.Basic, or norm num;
we verified empirically that both pins build the smoke test identically.


References
 [1] M. Long. HoTT Riemann Hypothesis: Volume III — Open Questions in HoTT-Prop.
     The YonedaAI Collaboration, 2026.
 [2] M. Long. Cubical HIIT Cauchy Reals: Volume II Part II. The YonedaAI Collaboration,
     2025.
 [3] The mathlib Community. leanprover-community/mathlib4. GitHub repository. https:
     //github.com/leanprover-community/mathlib4.
 [4] The   mathlib  Community.    Using mathlib4 as a dependency.       Math-
     lib4    Wiki.     https://github.com/leanprover-community/mathlib4/wiki/
     Using-mathlib4-as-a-dependency.
 [5] The mathlib Community. Project setup: globally shared mathlib installation.
     Mathlib4  Wiki.   https://github.com/leanprover-community/mathlib4/wiki/
     Project-setup:-globally-shared-mathlib-installation.
 [6] leanprover. lean-action: GitHub action for standard CI in Lean projects. GitHub repos-
     itory. https://github.com/leanprover/lean-action.

                                            20
 [7] leanprover. elan: The Lean version manager. GitHub repository. https://github.com/
     leanprover/elan.

 [8] GitHub. actions/cache: Cache dependencies and build outputs in GitHub Actions.
     GitHub repository. https://github.com/actions/cache.

 [9] N. Rasekh. A Theory of Elementary Higher Toposes. arXiv:1805.03805, 2018.

[10] M. Long. lean-verdicts.md: Authoritative Lean verdict matrix for Volume III. The
     YonedaAI Collaboration, 2026.

[11] leanprover. Managing Toolchains with Elan. Lean Reference Manual. https:
     //lean-lang.org/doc/reference/latest/Build-Tools-and-Distribution/
     Managing-Toolchains-with-Elan/.

[12] Lean Reservoir. Lean package registry. https://reservoir.lean-lang.org/.

[13] The YonedaAI Collaboration. Volume IV Knowledge Base. 2026-05-05.




                                          21

exec
/usr/local/bin/zsh -lc "ls -la /tmp | sed -n '1,80p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
lrwxr-xr-x@ 1 root  wheel  11 Apr  6 02:10 /tmp -> private/tmp

exec
/usr/local/bin/zsh -lc 'pdftotext -layout -f 7 -l 10 papers/latex/infra-mathlib-cache.pdf -' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
3.3    Combined effect
The three causes are independent but multiplicative. Cause 1 means the Mathlib clone is in
the critical path of every topic build; Cause 2 means the clone is non-deterministic; Cause 3
means even a deterministic clone would not have built. The dominant single fix is to break
Cause 1 by sharing the cache, then break Cause 2 by pinning the manifest, then break Cause
3 by re-pinning the toolchain.


4     Toolchain Compatibility
The single most important engineering lesson of Volume III is the toolchain compatibility
theorem.
Theorem 4.1 (Toolchain coherence is necessary). Let G be a package graph with root P0 and
let P ∈ V be a non-root with P0 .toolchain ̸= P.toolchain. Then no lake build invocation
on P0 can produce a non-empty olean cache for P under the elan version manager.
Proof. The elan version manager reads the lean-toolchain file at the package root before in-
voking the Lean compiler; it does not permit a single lake build process to span two distinct
Lean toolchains. When elan detects that a dependency package P declares lean-toolchain
leanprover/lean4:v4.30.0-rc2 and the consumer P0 declares leanprover/lean4:v4.13.0,
elan aborts compilation with a toolchain-conflict error before any .olean byte is emitted.
Therefore cacheP = ∅.
Corollary 4.2 (Volume III could not build). Volume III’s lean-toolchain pinned leanprover/lean4:v4
the Mathlib master commit resolved by Volume III’s lakefile.lean pinned leanprover/lean4:v4.30.0-r
By Theorem 4.1, no Volume III lake build could have produced a non-empty Mathlib olean
cache, regardless of network conditions.
Remark 4.3. Theorem 4.2 is the formal reason the Volume III verdicts read incomplete rather
than invalid. The mathematical content was sound; the elan layer never compiled it.

4.1    The Volume IV fix
Volume IV’s root lean-toolchain now reads leanprover/lean4:v4.30.0-rc2. The inher-
ited Mathlib snapshot’s own lean-toolchain also reads leanprover/lean4:v4.30.0-rc2.
By Theorem 2.4 the package graph is globally toolchain-coherent.
Theorem 4.4 (Volume IV is toolchain-coherent). The Volume IV package graph GIV at
compilation time is globally toolchain-coherent in the sense of Theorem 2.4.
Proof. The root package hott-riemann-hypothesis-vol4 pins leanprover/lean4:v4.30.0-rc2
in lean/lean-toolchain. The lean/.lake/packages/mathlib/lean-toolchain file in the
inherited snapshot also reads leanprover/lean4:v4.30.0-rc2. The transitive dependen-
cies of Mathlib (batteries, aesop, Qq, Cli, importGraph, LeanSearchClient, plausible,
proofwidgets) are pinned in the Mathlib lake-manifest.json to revisions whose lean-toolchain
also reads leanprover/lean4:v4.30.0-rc2 (with the proofwidgets pin at v0.0.98 which
targets that toolchain). Therefore all elements of VIV share a common toolchain string.

                                             7
5     Cache Transfer Protocol
5.1    The transfer operation
The cache transfer at Phase 1 of Volume IV took the following form:
# Source: Volume III working tree
SRC=/path/to/hott-riemann-hypothesis/lean/.lake/packages/mathlib

# Destination: Volume IV
DST=/path/to/hott-riemann-hypothesis-vol4/lean/.lake/packages/mathlib

mkdir -p "$(dirname "$DST")"
cp -R "$SRC" "$DST"

Remark 5.1 (Transfer correctness and idempotence). By the semantics of cp -R on a POSIX
filesystem, after T the disk state of B/.lake/packages/P.name is bit-identical to that of
A/.lake/packages/P.name (when B’s destination does not previously exist), and re-running
T overwrites the same path with the same byte content, yielding an identical disk state. We
rely on these facts implicitly in Theorem 5.3.

5.2    What was transferred
At compilation of this paper, the inherited tree lean/.lake/packages/mathlib/ occupies
530 MB and contains:
    • the full Mathlib source under Mathlib/;
    • Mathlib’s own lake-manifest.json pinning plausible, LeanSearchClient, importGraph,
      proofwidgets, aesop, Qq, batteries, Cli, and others by revision;
    • Mathlib’s lean-toolchain reading leanprover/lean4:v4.30.0-rc2;
    • the Counterexamples/ and Archive/ subdirectories;
    • a .git directory enabling commit-level identification (the snapshot when transferred
      was at commit 50fb945baba7aafe7aa9bd733149db5b9398c178, with subject chore(LinearAlgebra/Pr
      rename Submodule.linearProjOfIsCompl to Submodule.projectionOnto);
    • an empty .lake/build/lib/ directory — the snapshot is source-warm but not yet
      olean-warm in the sense of Theorem 2.7.

5.3    The reproducibility seal
Definition 5.2 (Reproducibility seal). The reproducibility seal of a Lake project at a given
commit is the triple
                                                                           
                  seal(P0 ) = P0 .toolchain, manifest(G(P0 )), {P.rev}P ∈V
where G(P0 ) is the transitively resolved package graph rooted at P0 .

                                              8
Theorem 5.3 (Seal stability under transfer). The reproducibility seal is invariant under the
cache transfer operation of Theorem 2.8.

Proof. By Theorem 5.1 the transfer operation preserves the byte content of every file un-
der .lake/packages/P.name, including lean-toolchain and lake-manifest.json. Each
component of seal(P0 ) is a deterministic function of those byte contents.


6     The CI Workflow
This section describes the GitHub Actions workflow that converts the source-warm cache
into a CI-warm cache reliably across push and pull request events.

6.1     Design constraints
The workflow must:

    1. run on a clean GitHub-hosted Ubuntu runner;

    2. install elan and the pinned Lean toolchain;

    3. restore the Mathlib olean cache from previous successful runs (cache-warm) when the
       manifest is unchanged, using actions/cache@v4 [8];

    4. invoke lake exe cache get [4] on cache miss to download oleans from Mathlib’s of-
       ficial cache server;

    5. compile Vol4.lean and InfraMathlibCache.lean as a smoke test.

6.2     Specification
The workflow lives at .github/workflows/lean-cache.yml. We reproduce its core below.
name: Lean Cache (Volume IV)

on:
  push:
    branches: [main]
    paths:
      - ’lean/**’
      - ’.github/workflows/lean-cache.yml’
  pull_request:
    paths:
      - ’lean/**’
  workflow_dispatch:

jobs:
  build:
    name: lake build (with mathlib cache)
    runs-on: ubuntu-latest
    timeout-minutes: 60


                                              9
   defaults:
     run:
       working-directory: ./lean

   steps:
     - name: Checkout
       uses: actions/checkout@v4

      - name: Restore .lake/packages cache
        id: cache-mathlib
        uses: actions/cache@v4
        with:
          path: lean/.lake/packages
          key: mathlib-${{ hashFiles(’lean/lake-manifest.json’,
                                  ’lean/lean-toolchain’) }}
          restore-keys: |
            mathlib-

      - name: Build Lean project
        uses: leanprover/lean-action@v1
        with:
          lake-package-directory: lean
          use-mathlib-cache: true
          auto-config: true
          build: true
          test: false



6.3    Why this works
Theorem 6.1 (CI-warm closure). Suppose a Volume IV CI run succeeds with the workflow
above. Then on the next CI run, conditional on no change to lean/lake-manifest.json or
lean/lean-toolchain, actions/cache@v4 restores the previous run’s lean/.lake/packages
into the runner. Therefore no lake exe cache get download is needed, and lake build
reduces to compiling only the Volume IV-local Lean files.

Proof. The cache key, written symbolically as mathlib-${{ hashFiles(’lean/lake-manifest.json’, ’l
is a SHA-256 hash of the manifest and toolchain file contents; identity of these contents im-
plies identity of the key. The actions/cache@v4 action restores the saved lean/.lake/packages
directory verbatim on key match. After restore, every transitive dependency declared in the
manifest is materialised at its pinned revision with its previous .olean files intact. Volume
IV-local Lean files (such as lean/InfraMathlibCache.lean) are not part of the cached path
and are re-compiled fresh; this is intentional, as their content changes per commit.
Remark 6.2 (Restore-keys fallback). The restore-keys: mathlib- line provides a soft
fallback: on a cache miss for the exact key, the most recent cache whose key starts with
mathlib- is restored. This is useful when only a few oleans need recompilation; it gracefully
degrades from “cache hit” to “partial cache restore plus lake exe cache get top-up”.




                                             10

exec
/usr/local/bin/zsh -lc "rg -n '\\\\texttt\\{["'^}]*'"\\\\_' papers/latex/infra-mathlib-cache.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
191:trivial (\texttt{cache\_works : 2 + 2 = 4 := by rfl}), but the act
390:(\texttt{RH\_Lan\_GL1} two-line repair waiting on builds).
600:\texttt{push} and \texttt{pull\_request} events.
832:The mathematical content of \texttt{cache\_works} is trivial. Its
835:of the \texttt{norm\_num} tactic, each of which depends on the
1048:\texttt{riemannZeta\_ne\_zero\_of\_one\_le\_re} which the Volume
1272:\texttt{Mathlib.Data.Nat.Basic}, or \texttt{norm\_num}; we

exec
/usr/local/bin/zsh -lc "rg -n '\\\\begin\\{tabular\\}|\\\\hline|\\\\end\\{tabular\\}' papers/latex/infra-mathlib-cache.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
962:\begin{tabular}{ll}
963:\hline
965:\hline
973:\hline
974:\end{tabular}
1252:\begin{tabular}{lll}
1253:\hline
1255:\hline
1265:\hline
1266:\end{tabular}

exec
/usr/local/bin/zsh -lc "rg -n \"['"'`]|'"\\\\verb\\||\\\\texttt\\{leanprover/lean4|[0-9a-f]{40}\" papers/latex/infra-mathlib-cache.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 1 in 0ms:
zsh:1: unmatched "

exec
/usr/local/bin/zsh -lc 'pdffonts papers/latex/infra-mathlib-cache.pdf' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 453ms:
name                                 type              encoding         emb sub uni object ID
------------------------------------ ----------------- ---------------- --- --- --- ---------
KQYRCG+CMSSBX10                      Type 1            Builtin          yes yes yes    195  0
JVEYHL+CMR17                         Type 1            Builtin          yes yes yes    198  0
ODVAWD+CMR12                         Type 1            Builtin          yes yes yes    199  0
SUNROL+CMTI12                        Type 1            Builtin          yes yes yes    200  0
HBBZBZ+CMTT12                        Type 1            Builtin          yes yes yes    201  0
HJSBCU+CMSY10                        Type 1            Builtin          yes yes yes    202  0
QZKRDM+CMBX10                        Type 1            Builtin          yes yes yes    203  0
WWPPGD+CMR10                         Type 1            Builtin          yes yes yes    204  0
MYZYLZ+CMTI10                        Type 1            Builtin          yes yes yes    205  0
SAFPAN+CMTT10                        Type 1            Builtin          yes yes yes    206  0
KTOSGV+CMBX12                        Type 1            Builtin          yes yes yes    208  0
PVPDHM+CMR8                          Type 1            Builtin          yes yes yes    265  0
EJASTL+CMR7                          Type 1            Builtin          yes yes yes    269  0
TZYURE+MSBM10                        Type 1            Builtin          yes yes yes    301  0
LWKPPG+CMSS12                        Type 1            Builtin          yes yes yes    302  0
IBBPOA+CMMI12                        Type 1            Builtin          yes yes yes    304  0
BMKUDY+CMSY8                         Type 1            Builtin          yes yes yes    307  0
KSFAGB+CMMI8                         Type 1            Builtin          yes yes yes    311  0
TWWQBJ+SFRM1200                      Type 1            Custom           yes yes yes    313  0
DXJXEP+CMEX10                        Type 1            Builtin          yes yes yes    324  0
WTTTKD+CMITT10                       Type 1            Builtin          yes yes yes    339  0
FYRUVN+SFTT1095                      Type 1            Custom           yes yes yes    359  0
SEPRJN+SFTT1000                      Type 1            Custom           yes yes yes    417  0

exec
/usr/local/bin/zsh -lc 'pdftotext -layout -f 3 -l 6 papers/latex/infra-mathlib-cache.pdf -' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
exec
/usr/local/bin/zsh -lc 'pdftotext -layout -f 11 -l 13 papers/latex/infra-mathlib-cache.pdf -' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
6.4    The lean-action stub
We use leanprover/lean-action@v1 [6] rather than hand-rolling elan [7, 11] and lake in-
vocations. The action:

    • reads lean-toolchain and installs the corresponding elan toolchain;

    • detects that the project depends on Mathlib (by inspecting lake-manifest.json) and
      runs lake exe cache get when use-mathlib-cache: true, which is our setting;

    • invokes lake build on the default target;

    • respects auto-config:    true so additional configuration is unnecessary.


7     Downstream Use
This section identifies the Volume IV topics that depend on the infrastructure of this paper.

7.1    Direct dependants
OQ1 — Cubical ζ. The Volume IV topic oq1-cubical-zeta requires Lean import of
    Mathlib.Combinatorics.Bernoulli (or its successor) for the Bernoulli table porta-
    bility check; without the cache, the Volume III pattern [10] of nine incomplete verdicts
    repeats verbatim. The streaming-coalgebra construction itself builds on the unmerged
    Cubical.HITs.CauchyReals module of [2].

OQ3 — directed univalence. The Volume IV topic oq3-directed-univalence produces
    an rzk formalisation as its primary deliverable, but the Lean shadow imports Mathlib.CategoryTheor
    for the finite Segal types base case and would otherwise fail to compile.

OQ5 — Langlands topos. The Volume IV topic oq5-langlands-topos requires Mathlib.NumberTheor
    for Qp and Mathlib.NumberTheory.LSeries.RiemannZeta for the OQ6 two-line repair
    (both lemmas were identified in the Volume III codex review). The (∞,1)-elementarity
    question for the candidate condensed topos [9] is independent of this paper but its Lean
    shadow imports the same Mathlib fragment.

infra-cauchy-reals. Although the infra-cauchy-reals deliverable is in Cubical Agda
     rather than Lean, the comparison between the agda/cubical Cubical.HITs.CauchyReals
     module and Mathlib’s Mathlib.Topology.Instances.Real relies on importing the
     latter to state and check the comparison lemma.

infra-comparison-lemmas. Volume IV’s infra-comparison-lemmas library is a Lean li-
     brary by construction. Its lakefile.lean requires Mathlib for Mathlib.ModelTheory.Basic
     and the Mathlib.Analysis hierarchy used by the Theorem A witnesses.




                                             11
7.2    Dependency graph
We summarise the dependency structure pictorially: the present paper sits at the top, three
downstream consumers are immediate dependants, and all three contribute to the Volume
IV verdict matrix.
                               infra-mathlib-cache



    OQ1, OQ3, OQ5                infra-cauchy-reals             infra-comparison-lemmas



                                  Verdict Matrix



The bottom node, Verdict Matrix, refers to the Volume IV target of 12–16 valid / 0–2 invalid
/ 15 incomplete machine-checked results, the headline metric for Volume IV’s success.

7.3    Volume IV without this infrastructure
If infra-mathlib-cache were removed from Volume IV, every downstream Lean topic would
either:
    • fall back to its own Mathlib clone (re-introducing the Volume III failure mode), or

    • declare require mathlib as an empty stub, which breaks the imports needed by the
      verifying theorems.
The Volume IV target verdict matrix of 12–16 valid / 0–2 invalid / 15 incomplete is unattain-
able in either fallback. We therefore consider this paper a prerequisite rather than a con-
tribution in the same league as the OQ1/OQ3/OQ5 research papers — but a prerequisite
without which those research papers cannot land.


8     Empirical Validation
8.1    The validation file
The validation file lean/InfraMathlibCache.lean contains a single theorem and a single
example illustrating Mathlib import success. We present it in full:
import Mathlib.Data.Nat.Basic
import Mathlib.Tactic.NormNum

namespace InfraMathlibCache

/-- The Mathlib cache works iff this theorem compiles. -/

                                             12
theorem cache_works : 2 + 2 = 4 := by rfl

/-- A more interesting check: a Mathlib lemma is in scope. -/
example : (10 : Nat) - 7 = 3 := by norm_num

end InfraMathlibCache

Remark 8.1 (Why such a small theorem?). The mathematical content of cache works is triv-
ial. Its infrastructure content is not: compiling it requires a successful import Mathlib.Data.Nat.Basic
and a successful invocation of the norm num tactic, each of which depends on the cache state,
the elan-installed compiler, the toolchain pin, the lakefile.lean, and the source file itself.
A clean compile of all three declarations therefore provides strong empirical evidence that
the cache is correctly populated and configured for the project’s pinned toolchain.

8.2    The empirical contract
The contract between this paper and the Volume IV pipeline is:

      If cd lean && lake build InfraMathlibCache succeeds on a fresh checkout of
      the Volume IV repository (after lake exe cache get has populated the olean
      cache), then the infrastructure of this paper is empirically validated.

   We executed this contract during paper preparation. The outcome (success, exit code 0,
build time approximately five seconds) is recorded in Section 10.


9     Haskell Support Code
The Volume IV pipeline requires every research topic to ship a small Haskell module set; this
paper’s Haskell content is therefore deliberately auxiliary, not part of the main contribution.
It provides a pretty-printer for resolved Lake package graphs that is useful as a sanity check
during cache transfer and as a human-readable rendering of lake-manifest.json. Readers
interested only in the main infrastructure result may skip this section.

9.1    Module layout
    • src/infra-mathlib-cache/Main.hs: entry point; demonstrates the package-graph
      pretty-printer on a hard-coded fixture matching Volume IV’s manifest.

    • src/infra-mathlib-cache/Core.hs: the core Package and PackageGraph data types
      (Theorem 2.1, Theorem 2.2); pretty-printer.

    • src/infra-mathlib-cache/Properties.hs: QuickCheck properties verifying graph
      well-formedness and seal stability.

    • src/infra-mathlib-cache/Proofs.hs: hand-checked correspondence between Haskell
      types and the LaTeX definitions.

                                              13

 succeeded in 0ms:
12 Conclusion and Future Work                                                                   16
   12.1 Sufficient conditions for downstream use . . . . . . . . . . . . . . . . . . . .        16
   12.2 Future work . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .     16

A The full lean-cache.yml workflow                                                              17

B The InfraMathlibCache.lean validation file                                                    18

C The Volume IV Lake manifest                                                                   19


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
    3. A CI workflow (Section 6) at .github/workflows/lean-cache.yml keyed on lean/lake-manifest.j
       using the official leanprover/lean-action v1 to handle elan installation and optional
    1
    Throughout this paper “codex” refers to OpenAI’s codex command-line tool used as the Volume III
formal-verdict reviewer; its review notes are preserved verbatim in reviews/lean-verdicts.md.


                                                3
      invocation of lake exe cache get, and falling back to actions/cache@v4 for olean
      reuse across runs.

  4. A Lean validation file lean/InfraMathlibCache.lean containing a small theorem that
     imports a Mathlib lemma; the statement is mathematically trivial (cache works : 2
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

Olean-warm. The Mathlib precompiled .olean files are present in .lake/packages/mathlib/.lake/buil
    Importing any Mathlib module compiles instantly because the cached olean is loaded
    directly.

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
where V ⊂ Package is a finite set of Lake packages and (P1 , P2 ) ∈ E encodes that P1 requires
P2 . The root of G is the unique package P0 ∈ V with no incoming edges.

Definition 2.3 (Manifest). The Lake manifest of a package graph G is the function manifest(G) :
V → Hash sending each package P ∈ V to its rev field. We write manifest(G) = manifest(G′ )
iff the underlying package sets are equal as elements of String and the hashes agree pointwise.

   Theorem 2.3 captures exactly the information stored in lake-manifest.json: name and
revision per package. The file does not store toolchain pins; those live in lean-toolchain
alongside each package and are imposed by elan.

Definition 2.4 (Toolchain compatibility). Two packages P1 , P2 ∈ V are toolchain-compatible
if P1 .toolchain = P2 .toolchain as strings. A package graph G is globally toolchain-coherent if
all P ∈ V are pairwise toolchain-compatible.

Remark 2.5. Theorem 2.4 is strict: Lean’s elan does not admit string-level approximation.
The strings v4.13.0 and v4.30.0-rc2 denote two distinct Lean compilers, separated by
roughly seventeen minor releases, with incompatible kernels and ABIs. Their string difference
is precisely the source of the incompatibility.

Definition 2.6 (Olean cache). For a package P with source files FP = {f1 , . . . , fn }, the
olean cache of P is a partial function cacheP : FP ⇀ Bytes mapping each .lean source path
to its compiled .olean byte string under the toolchain P.toolchain. We say the cache is
complete if cacheP is total.

Definition 2.7 (Warm states). Let G be a package graph with root P0 . We say G is:

    • source-warm iff for every non-root P ∈ V , the source tree of P is materialised on disk
      under .lake/packages/P.name.

    • olean-warm at P iff cacheP is complete.

                                               5
    • globally olean-warm iff cacheP is complete for all P ∈ V .
Definition 2.8 (Cache transfer). A cache transfer from project A to project B at depth P
is the operation
                                                                           
              copy A/.lake/packages/P.name, B/.lake/packages/P.name
performed at the filesystem level, with all .lean, .olean, .git, and metadata files preserved
bit-for-bit.


3     Volume III Postmortem
This section reconstructs why Volume III produced infrastructure failures and assigns prox-
imate causes to each.

3.1    The verdict matrix
The Volume III review file reviews/lean-verdicts.md reports per-topic Lean verdicts. For
the topics that failed, the codex narrative is consistent:
      lake build blocked on Mathlib master clone in the build window; statements are
      well-formed but proof terms are missing because the dependency was never com-
      piled.
    The four affected topic shadows were OQ1 (lean/oq1-coalgebraic-zeta-2k/Zeta2k.lean,
9 incompletes), OQ3 (Comparison.lean, 5 incompletes), OQ4 (DirectedSegal.lean, 3
valid + a handful of incompletes), OQ5 (Adele, Condensed, Gate6, Padic, totaling 4 incom-
pletes), and OQ6 (RH Lan GL1 two-line repair waiting on builds).

3.2    Three-pronged proximate cause
We identify three independent causes that together produced the verdict:

Cause 1: per-topic clone repetition. Each of the six Volume III topics had its own
lakefile.lean and its own .lake/packages. There was no shared cache; each lake build
cloned Mathlib [3] afresh. The recommended pattern [5] for sharing a single Mathlib install
across multiple downstream projects was not used in Volume III.

Cause 2: master branch dependency. The Volume III lakefile.lean files specified
require mathlib from git "..." @ "master". master of leanprover-community/mathlib4
drifts multiple times per day. By the time any topic’s lake build ran, the resolved revision
was no longer the one that was last known to compile against the pinned Lean toolchain.

Cause 3: toolchain string mismatch. Volume III’s lean-toolchain pinned leanprover/lean4:v4.13
Mathlib master at the time required leanprover/lean4:v4.30.0-rc2 (a release candidate
roughly 17 minor versions newer). Even if the clone had succeeded, the build would have
aborted at the elan layer.

                                              6

exec
/usr/local/bin/zsh -lc "rg -n \"leanprover/lean4:v4\\.|[0-9a-f]{40}|mathlib-\\"'$|riemannZeta|Mathlib'"\\.NumberTheory|InfraMathlibCache\\.olean|hott-riemann-hypothesis-vol4|chore\\(\" papers/latex/infra-mathlib-cache.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
122:\texttt{InfraMathlibCache.olean}. The infrastructure described
281:such as \texttt{leanprover/lean4:v4.30.0-rc2}).
415:\texttt{leanprover/lean4:v4.13.0}; Mathlib master at the time
416:required \texttt{leanprover/lean4:v4.30.0-rc2} (a release candidate
449:declares \texttt{lean-toolchain} \texttt{leanprover/lean4:v4.30.0-rc2}
451:\texttt{leanprover/lean4:v4.13.0}, elan aborts compilation with a
459:\texttt{leanprover/lean4:v4.13.0}; the Mathlib master commit
461:\texttt{leanprover/lean4:v4.30.0-rc2}. By
476:\texttt{leanprover/lean4:v4.30.0-rc2}. The inherited Mathlib
478:\texttt{leanprover/lean4:v4.30.0-rc2}. By
491:\texttt{hott-riemann-hypothesis-vol4} pins
492:\texttt{leanprover/lean4:v4.30.0-rc2} in
496:\texttt{leanprover/lean4:v4.30.0-rc2}. The transitive dependencies
502:\texttt{leanprover/lean4:v4.30.0-rc2} (with the proofwidgets pin
519:DST=/path/to/hott-riemann-hypothesis-vol4/lean/.lake/packages/mathlib
550:\texttt{leanprover/lean4:v4.30.0-rc2};
555:\texttt{50fb945baba7aafe7aa9bd733149db5b9398c178}, with subject
556:\textit{chore(LinearAlgebra/Projection): rename
658:            mathlib-
750:\texttt{Mathlib.NumberTheory.Padics.PadicNumbers} for $Q_p$ and
751:\texttt{Mathlib.NumberTheory.LSeries.RiemannZeta} for the OQ6
891:hott-riemann-hypothesis-vol4 [leanprover/lean4:v4.30.0-rc2]
892:  +- mathlib (rev 50fb945baba7) [leanprover/lean4:v4.30.0-rc2]
893:  +- batteries (rev 5c57f3857ba8) [leanprover/lean4:v4.30.0-rc2]
894:  +- aesop (rev f0c6e183ea26) [leanprover/lean4:v4.30.0-rc2]
895:  +- Qq (rev 1cc7e819b9b9) [leanprover/lean4:v4.30.0-rc2]
896:  +- Cli (rev 13567aed1ac4) [leanprover/lean4:v4.30.0-rc2]
897:  +- importGraph (rev cdab3938ccab) [leanprover/lean4:v4.30.0-rc2]
898:  +- LeanSearchClient (rev c5d5b8fe6e51) [leanprover/lean4:v4.30.0-rc2]
899:  +- plausible (rev 293af9b2a383) [leanprover/lean4:v4.30.0-rc2]
900:  +- proofwidgets (rev 2db6054a4432) [leanprover/lean4:v4.30.0-rc2]
917:commit \texttt{50fb945baba7aafe7aa9bd733149db5b9398c178}; running
920:\texttt{0f9072dd907c6e2e4264ab241a049cab50137f7c};
922:\texttt{leanprover/lean4:v4.30.0-rc2};
924:\texttt{leanprover/lean4:v4.30.0-rc2};
953:\texttt{lean/.lake/build/lib/lean/InfraMathlibCache.olean} exists
1019:\texttt{Mathlib.NumberTheory.LSeries.RiemannZeta}); their builds
1047:\texttt{Mathlib.NumberTheory.LSeries.RiemannZeta} lemma
1048:\texttt{riemannZeta\_ne\_zero\_of\_one\_le\_re} which the Volume
1193:            mathlib-

exec
/usr/local/bin/zsh -lc 'rg -n "paths:|hashFiles|`build: true`|'"'lean|'.github\" papers/latex/infra-mathlib-cache.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
zsh:1: command not found: build:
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
17:% Code listings
18:\usepackage{listings}
19:\usepackage{xcolor}
20:
21:% Page layout
22:\usepackage[margin=1in]{geometry}
23:
24:% GrokRxiv sidebar
25:\usepackage{everypage}
26:
27:% Theorem environments
28:\newtheorem{theorem}{Theorem}[section]
29:\newtheorem{proposition}[theorem]{Proposition}
30:\newtheorem{lemma}[theorem]{Lemma}
31:\newtheorem{corollary}[theorem]{Corollary}
32:\theoremstyle{definition}
33:\newtheorem{definition}[theorem]{Definition}
34:\theoremstyle{remark}
35:\newtheorem{remark}[theorem]{Remark}
36:
37:% Listings configuration
38:\lstdefinestyle{shellstyle}{
39:  basicstyle=\ttfamily\small,
40:  breaklines=true,
41:  frame=single,
42:  backgroundcolor=\color{black!3},
43:  showstringspaces=false,
44:  columns=fullflexible,
45:}
46:\lstdefinestyle{yamlstyle}{
47:  basicstyle=\ttfamily\footnotesize,
48:  breaklines=true,
49:  frame=single,
50:  backgroundcolor=\color{black!3},
51:  showstringspaces=false,
52:  columns=fullflexible,
53:}
54:\lstdefinestyle{leanstyle}{
55:  basicstyle=\ttfamily\small,
56:  breaklines=true,
57:  frame=single,
58:  backgroundcolor=\color{black!3},
59:  showstringspaces=false,
60:  keywordstyle=\bfseries,
61:  morekeywords={import,theorem,by,rfl,def,namespace,end,open,example,Mathlib},
62:  columns=fullflexible,
63:}
64:
65:% GrokRxiv sidebar
66:\definecolor{grokgray}{RGB}{110,110,110}
67:\AddEverypageHook{%
68:  \ifnum\value{page}=1
69:    \begin{tikzpicture}[remember picture, overlay]
70:      \node[
71:        rotate=90,
72:        anchor=south,
73:        font=\Large\sffamily\bfseries\color{grokgray},
74:        inner sep=0pt
75:      ] at ([xshift=38pt, yshift=0.52\paperheight]current page.south west)
76:      {GrokRxiv:2026.05.infra-mathlib-cache\quad
77:       [\,cs.LO\,]\quad
78:       05 May 2026};
79:    \end{tikzpicture}
80:  \fi
81:}
82:
83:\title{Cross-Cutting Infrastructure I:\\
84:A Pre-Warmed Mathlib Build Cache for Volume IV of the HoTT-Riemann Programme}
85:
86:\author{Matthew Long \\
87:\textit{The YonedaAI Collaboration} \\
88:\textit{YonedaAI Research Collective} \\
89:Chicago, IL \\
90:\texttt{research@yonedaai.com} $\cdot$ \url{https://yonedaai.com}}
91:
92:\date{5 May 2026}
93:
94:\begin{document}
95:\maketitle
96:
97:\begin{abstract}
98:Volume III of the HoTT-Riemann programme produced 29 \emph{incomplete}
99:Lean verdicts, of which approximately one quarter were caused not by
100:mathematical incompleteness but by an infrastructure failure: every
101:Lean topic ran \texttt{lake build} from scratch, every \texttt{lake
102:build} demanded a fresh clone of \texttt{leanprover-community/mathlib4}
103:on its \texttt{master} branch, and the build window was insufficient
104:for an end-to-end Mathlib compilation. This paper documents the
105:\emph{Pre-Warmed Mathlib Build Cache} that anchors Volume IV's
106:engineering infrastructure. We present the cache transfer protocol
107:that physically inherits a 530\,MB Mathlib source snapshot from
108:Volume III's working tree; the toolchain pinning that resolves the
109:Lean \texttt{v4.13.0} versus Mathlib \texttt{v4.30.0-rc2} mismatch
110:(the single largest cause of Volume III's broken builds); the
111:GitHub Actions workflow that uses \texttt{actions/cache@v4} keyed on
112:\texttt{lake-manifest.json} together with the official
113:\texttt{leanprover/lean-action} to produce reproducible CI builds;
114:and a small Lean theorem in \texttt{lean/InfraMathlibCache.lean}
115:that empirically validates the cache. We report the empirical
116:outcome: after running \texttt{lake update} and
117:\texttt{lake exe cache get} on the inherited tree, the file
118:\texttt{lean/.lake/packages/mathlib/.lake/build/lib} is populated
119:with 8020 \texttt{.olean} files (Mathlib precompiled binaries),
120:and \texttt{lake build InfraMathlibCache} compiles cleanly in
121:roughly five seconds, returning exit code 0 and producing
122:\texttt{InfraMathlibCache.olean}. The infrastructure described
123:here is therefore not merely specified but verified end-to-end.
124:\end{abstract}
125:
126:\tableofcontents
127:
128:\section{Introduction}
129:\label{sec:intro}
130:
131:Volume III of the HoTT-Riemann programme \cite{vol3} produced six
132:research papers and an authoritative verdict matrix
133:\texttt{reviews/lean-verdicts.md}: 3 valid theorems, 0 invalid
134:theorems, 29 incomplete theorems. Of the 29 incompletes, roughly
135:75\% are mathematical scaffolds with deliberate \texttt{sorry}, and
136:roughly 25\% are infrastructure failures. The structure of the
137:infrastructure failure is uniform across Volume III: each topic's
138:\texttt{lakefile.lean} required \texttt{mathlib} from
139:\texttt{leanprover-community/mathlib4} on the \texttt{master}
140:branch; each \texttt{lake build} attempted a fresh clone; in the
141:sandboxed build environment the clone either failed (no network) or
142:exceeded the timeout budget; consequently the four Lean shadows
143:(OQ1's \texttt{Zeta2k}, OQ3's \texttt{Comparison}, OQ4's
144:\texttt{DirectedSegal}, OQ5's \texttt{Adele}, \texttt{Condensed},
145:\texttt{Gate6}, \texttt{Padic}) returned verdicts of
146:\emph{incomplete} from \emph{codex}\footnote{Throughout this paper
147:``codex'' refers to OpenAI's \texttt{codex} command-line tool used
148:as the Volume III formal-verdict reviewer; its review notes are
149:preserved verbatim in
150:\texttt{reviews/lean-verdicts.md}.}, the
151:formal-verdict reviewer used in Volume III, for purely engineering
152:reasons.
153:
154:This is the first of three cross-cutting infrastructure papers for
155:Volume IV (\texttt{infra-mathlib-cache},
156:\texttt{infra-cauchy-reals}, \texttt{infra-comparison-lemmas}); see
157:\cite{vol4-knowledge-base} for the project-level briefing.
158:Volume IV's stated mission is to attack the open problems of Volume
159:III rather than to formulate them; that goal cannot be reached unless
160:the build environment becomes deterministic, fast, and reproducible.
161:The present paper specifies and validates the engineering layer.
162:
163:\subsection{Contributions}
164:\label{sec:contrib}
165:
166:The contributions of this paper are:
167:\begin{enumerate}
168:\item A \emph{cache transfer protocol}
169:(\Cref{sec:transfer}) that physically copies the
170:\texttt{lean/.lake/packages/mathlib/} directory of Volume III into
171:Volume IV's working tree at Phase 1 setup, eliminating the network
172:clone step altogether for local builds.
173:
174:\item A \emph{toolchain re-pinning argument}
175:(\Cref{sec:toolchain-postmortem}) that explains the
176:\texttt{v4.13.0}/\texttt{v4.30.0-rc2} mismatch identified by codex
177:in the Volume III verdicts, why it makes Mathlib master uncloneable
178:without coordinated re-pinning, and the fix.
179:
180:\item A \emph{CI workflow}
181:(\Cref{sec:ci-workflow}) at
182:\texttt{.github/workflows/lean-cache.yml} keyed on
183:\texttt{lean/lake-manifest.json}, using the official
184:\texttt{leanprover/lean-action} v1 to handle elan installation and
185:optional invocation of \texttt{lake exe cache get}, and falling back
186:to \texttt{actions/cache@v4} for olean reuse across runs.
187:
188:\item A \emph{Lean validation file}
189:\texttt{lean/InfraMathlibCache.lean} containing a small theorem
190:that imports a Mathlib lemma; the statement is mathematically
191:trivial (\texttt{cache\_works : 2 + 2 = 4 := by rfl}), but the act
192:of compiling it through Mathlib's import surface is the cache's
193:empirical existence proof.
194:
195:\item An auxiliary \emph{Haskell utility layer}
196:(\Cref{sec:haskell}) providing a pretty-printer for resolved Lake
197:package graphs; this layer is required by the Volume IV pipeline
198:and is not part of the main infrastructure contribution.
199:
200:\item A \emph{postmortem} (\Cref{sec:postmortem}) of the Volume III
201:infrastructure failure, decomposing it into three independent
202:proximate causes (per-topic clone repetition, \texttt{master}-branch
203:drift, toolchain string mismatch) and showing that breaking the
204:first by sharing the cache, the second by pinning the manifest,
205:and the third by re-pinning the toolchain together suffice.
206:\end{enumerate}
207:
208:\subsection{What ``pre-warmed'' means in this paper}
209:\label{sec:warm-meanings}
210:
211:The phrase \emph{pre-warmed} is overloaded in the Lean community.
212:We distinguish three senses:
213:
214:\begin{description}
215:\item[Source-warm.] The Mathlib source tree (the \texttt{Mathlib/}
216:directory of \texttt{leanprover-community/mathlib4}) is present
217:on disk. No network clone is needed.
218:
219:\item[Olean-warm.] The Mathlib precompiled \texttt{.olean} files
220:are present in
221:\texttt{.lake/packages/mathlib/.lake/build/lib/}. Importing any
222:Mathlib module compiles instantly because the cached olean is
223:loaded directly.
224:
225:\item[CI-warm.] The CI runner has restored the olean cache via
226:\texttt{actions/cache@v4} and a successful build can be
227:reproduced without invoking \texttt{lake exe cache get}.
228:\end{description}
229:
230:The cache transferred at Phase 1 of Volume IV is \emph{source-warm}
231:at transfer time: the 530\,MB on disk is dominated by \texttt{.git}
232:history and \texttt{Mathlib/} source files, with the
233:\texttt{.lake/build/lib/} directory empty. \Cref{sec:results}
234:reports the empirical transition source-warm $\to$ olean-warm via
235:\texttt{lake exe cache get} and the subsequent CI-warm closure via
236:\texttt{actions/cache@v4}.
237:
238:\subsection{Outline}
239:
240:\Cref{sec:framework} fixes notation, package-graph definitions, and
241:the formal model of a Lake project we will reason about.
242:\Cref{sec:postmortem} dissects the Volume III failure mode.
243:\Cref{sec:toolchain-postmortem} states and proves the toolchain
244:compatibility theorem. \Cref{sec:transfer} presents the cache
245:transfer protocol and proves its idempotence. \Cref{sec:ci-workflow}
246:specifies the GitHub Actions workflow. \Cref{sec:downstream}
247:catalogues which Volume IV topics depend on this infrastructure.
248:\Cref{sec:haskell} describes the Haskell support code.
249:\Cref{sec:results} summarises the results, including the empirical
250:test of the inherited cache. \Cref{sec:discussion} addresses
251:limitations.
252:
253:\section{Mathematical Framework}
254:\label{sec:framework}
255:
256:This section fixes a minimal formal vocabulary for Lake projects.
257:The formalism is intentionally light: in the engineering literature
258:the equivalent notions are called \emph{dependency graph} and
259:\emph{lockfile}. We adopt explicit notation here because subsequent
260:sections state and prove three theorems
261:(\Cref{thm:toolchain-coherence}, \Cref{thm:seal-stability},
262:\Cref{thm:ci-warm}) over this vocabulary, and because Volume IV's
263:``from formulation to formal proof'' framing rewards making the
264:infrastructure-side definitions as precise as the mathematics-side
265:definitions.
266:
267:Throughout, $\mathbb{N}$ denotes the natural numbers,
268:$\mathsf{String}$ a fixed countable set of finite ASCII strings,
269:and $\mathsf{Hash}$ a fixed countable set of SHA-1 commit hashes
270:(40-character hexadecimal strings).
271:
272:\begin{definition}[Lake package]
273:\label{def:package}
274:A \emph{Lake package} is a tuple
275:$P = (\mathsf{name}, \mathsf{url}, \mathsf{rev},
276:\mathsf{toolchain})$
277:with $\mathsf{name} \in \mathsf{String}$,
278:$\mathsf{url} \in \mathsf{String}$ (a Git URL),
279:$\mathsf{rev} \in \mathsf{Hash}$ (a 40-character commit hash), and
280:$\mathsf{toolchain} \in \mathsf{String}$ (a Lean release identifier
281:such as \texttt{leanprover/lean4:v4.30.0-rc2}).
282:\end{definition}
283:
284:\begin{definition}[Package graph]
285:\label{def:package-graph}
286:A \emph{package graph} is a directed acyclic graph $G = (V, E)$
287:where $V \subset \mathsf{Package}$ is a finite set of Lake packages
288:and $(P_1, P_2) \in E$ encodes that $P_1$ \texttt{require}s $P_2$.
289:The \emph{root} of $G$ is the unique package $P_0 \in V$ with no
290:incoming edges.
291:\end{definition}
292:
293:\begin{definition}[Manifest]
294:\label{def:manifest}
295:The \emph{Lake manifest} of a package graph $G$ is the function
296:$\mathsf{manifest}(G) : V \to \mathsf{Hash}$ sending each package
297:$P \in V$ to its $\mathsf{rev}$ field. We write
298:$\mathsf{manifest}(G) = \mathsf{manifest}(G')$ iff the underlying
299:package sets are equal as elements of $\mathsf{String}$ and the
300:hashes agree pointwise.
301:\end{definition}
302:
303:\Cref{def:manifest} captures exactly the information stored in
304:\texttt{lake-manifest.json}: name and revision per package. The
305:file does not store toolchain pins; those live in
306:\texttt{lean-toolchain} alongside each package and are imposed by
307:\texttt{elan}.
308:
309:\begin{definition}[Toolchain compatibility]
310:\label{def:toolchain-compat}
311:Two packages $P_1, P_2 \in V$ are \emph{toolchain-compatible} if
312:$P_1.\mathsf{toolchain} = P_2.\mathsf{toolchain}$ as strings. A
313:package graph $G$ is \emph{globally toolchain-coherent} if all
314:$P \in V$ are pairwise toolchain-compatible.
315:\end{definition}
316:
317:\begin{remark}
318:\Cref{def:toolchain-compat} is strict: Lean's elan does not
319:admit string-level approximation. The strings \texttt{v4.13.0} and
320:\texttt{v4.30.0-rc2} denote two distinct Lean compilers, separated
321:by roughly seventeen minor releases, with incompatible kernels and
322:ABIs. Their string difference is precisely the source of the
323:incompatibility.
324:\end{remark}
325:
326:\begin{definition}[Olean cache]
327:\label{def:olean-cache}
328:For a package $P$ with source files
329:$F_P = \{f_1, \ldots, f_n\}$, the \emph{olean cache} of $P$ is a
330:partial function
331:$\mathsf{cache}_P : F_P \rightharpoonup \mathsf{Bytes}$
332:mapping each \texttt{.lean} source path to its compiled
333:\texttt{.olean} byte string under the toolchain
334:$P.\mathsf{toolchain}$. We say the cache is \emph{complete} if
335:$\mathsf{cache}_P$ is total.
336:\end{definition}
337:
338:\begin{definition}[Warm states]
339:\label{def:warm-states}
340:Let $G$ be a package graph with root $P_0$. We say $G$ is:
341:\begin{itemize}
342:\item \emph{source-warm} iff for every non-root $P \in V$, the
343:source tree of $P$ is materialised on disk under
344:\texttt{.lake/packages/}$P.\mathsf{name}$.
345:\item \emph{olean-warm at $P$} iff $\mathsf{cache}_P$ is complete.
346:\item \emph{globally olean-warm} iff $\mathsf{cache}_P$ is
347:complete for all $P \in V$.
348:\end{itemize}
349:\end{definition}
350:
351:\begin{definition}[Cache transfer]
352:\label{def:cache-transfer}
353:A \emph{cache transfer} from project $A$ to project $B$ at depth
354:$P$ is the operation
355:\[
356:\mathsf{copy}\bigl(
357:\,\texttt{A/.lake/packages/}P.\mathsf{name},\
358:  \texttt{B/.lake/packages/}P.\mathsf{name}
359:\,\bigr)
360:\]
361:performed at the filesystem level, with all
362:\texttt{.lean}, \texttt{.olean}, \texttt{.git}, and metadata
363:files preserved bit-for-bit.
364:\end{definition}
365:
366:\section{Volume III Postmortem}
367:\label{sec:postmortem}
368:
369:This section reconstructs why Volume III produced infrastructure
370:failures and assigns proximate causes to each.
371:
372:\subsection{The verdict matrix}
373:
374:The Volume III review file
375:\texttt{reviews/lean-verdicts.md} reports per-topic Lean verdicts.
376:For the topics that failed, the codex narrative is consistent:
377:
378:\begin{quote}
379:\textit{lake build blocked on Mathlib master clone in the build
380:window; statements are well-formed but proof terms are missing
381:because the dependency was never compiled.}
382:\end{quote}
383:
384:The four affected topic shadows were OQ1
385:(\texttt{lean/oq1-coalgebraic-zeta-2k/Zeta2k.lean}, 9 incompletes),
386:OQ3 (\texttt{Comparison.lean}, 5 incompletes), OQ4
387:(\texttt{DirectedSegal.lean}, 3 valid + a handful of incompletes),
388:OQ5 (\texttt{Adele}, \texttt{Condensed}, \texttt{Gate6},
389:\texttt{Padic}, totaling 4 incompletes), and OQ6
390:(\texttt{RH\_Lan\_GL1} two-line repair waiting on builds).
391:
392:\subsection{Three-pronged proximate cause}
393:
394:We identify three independent causes that together produced the
395:verdict:
396:
397:\paragraph{Cause 1: per-topic clone repetition.} Each of the six
398:Volume III topics had its own \texttt{lakefile.lean} and its own
399:\texttt{.lake/packages}. There was no shared cache;
400:each \texttt{lake build} cloned Mathlib~\cite{mathlib4} afresh.
401:The recommended pattern \cite{mathlib-wiki-shared} for sharing a
402:single Mathlib install across multiple downstream projects was not
403:used in Volume III.
404:
405:\paragraph{Cause 2: \texttt{master} branch dependency.} The Volume
406:III \texttt{lakefile.lean} files specified
407:\verb|require mathlib from git "..." @ "master"|.
408:\texttt{master} of \texttt{leanprover-community/mathlib4} drifts
409:multiple times per day. By the time any topic's \texttt{lake build}
410:ran, the resolved revision was no longer the one that was last
411:known to compile against the pinned Lean toolchain.
412:
413:\paragraph{Cause 3: toolchain string mismatch.} Volume III's
414:\texttt{lean-toolchain} pinned
415:\texttt{leanprover/lean4:v4.13.0}; Mathlib master at the time
416:required \texttt{leanprover/lean4:v4.30.0-rc2} (a release candidate
417:roughly 17 minor versions newer). Even if the clone had succeeded,
418:the build would have aborted at the elan layer.
419:
420:\subsection{Combined effect}
421:
422:The three causes are independent but multiplicative. Cause 1 means
423:the Mathlib clone is in the critical path of every topic build;
424:Cause 2 means the clone is non-deterministic; Cause 3 means even a
425:deterministic clone would not have built. The dominant single
426:fix is to break Cause 1 by sharing the cache, then break Cause 2 by
427:pinning the manifest, then break Cause 3 by re-pinning the
428:toolchain.
429:
430:\section{Toolchain Compatibility}
431:\label{sec:toolchain-postmortem}
432:
433:The single most important engineering lesson of Volume III is the
434:toolchain compatibility theorem.
435:
436:\begin{theorem}[Toolchain coherence is necessary]
437:\label{thm:toolchain-coherence}
438:Let $G$ be a package graph with root $P_0$ and let $P \in V$ be a
439:non-root with $P_0.\mathsf{toolchain} \neq P.\mathsf{toolchain}$.
440:Then no \texttt{lake build} invocation on $P_0$ can produce a
441:non-empty olean cache for $P$ under the elan version manager.
442:\end{theorem}
443:
444:\begin{proof}
445:The elan version manager reads the \texttt{lean-toolchain} file at
446:the package root before invoking the Lean compiler; it does not
447:permit a single \texttt{lake build} process to span two distinct
448:Lean toolchains. When elan detects that a dependency package $P$
449:declares \texttt{lean-toolchain} \texttt{leanprover/lean4:v4.30.0-rc2}
450:and the consumer $P_0$ declares
451:\texttt{leanprover/lean4:v4.13.0}, elan aborts compilation with a
452:toolchain-conflict error before any \texttt{.olean} byte is
453:emitted. Therefore $\mathsf{cache}_P = \emptyset$.
454:\end{proof}
455:
456:\begin{corollary}[Volume III could not build]
457:\label{cor:vol3-cannot-build}
458:Volume III's \texttt{lean-toolchain} pinned
459:\texttt{leanprover/lean4:v4.13.0}; the Mathlib master commit
460:resolved by Volume III's \texttt{lakefile.lean} pinned
461:\texttt{leanprover/lean4:v4.30.0-rc2}. By
462:\Cref{thm:toolchain-coherence}, no Volume III \texttt{lake build}
463:could have produced a non-empty Mathlib olean cache, regardless of
464:network conditions.
465:\end{corollary}
466:
467:\begin{remark}
468:\Cref{cor:vol3-cannot-build} is the formal reason the Volume III
469:verdicts read \emph{incomplete} rather than \emph{invalid}. The
470:mathematical content was sound; the elan layer never compiled it.
471:\end{remark}
472:
473:\subsection{The Volume IV fix}
474:
475:Volume IV's root \texttt{lean-toolchain} now reads
476:\texttt{leanprover/lean4:v4.30.0-rc2}. The inherited Mathlib
477:snapshot's own \texttt{lean-toolchain} also reads
478:\texttt{leanprover/lean4:v4.30.0-rc2}. By
479:\Cref{def:toolchain-compat} the package graph is globally
480:toolchain-coherent.
481:
482:\begin{theorem}[Volume IV is toolchain-coherent]
483:\label{thm:vol4-coherent}
484:The Volume IV package graph $G_{IV}$ at compilation time is
485:globally toolchain-coherent in the sense of
486:\Cref{def:toolchain-compat}.
487:\end{theorem}
488:
489:\begin{proof}
490:The root package
491:\texttt{hott-riemann-hypothesis-vol4} pins
492:\texttt{leanprover/lean4:v4.30.0-rc2} in
493:\texttt{lean/lean-toolchain}. The
494:\texttt{lean/.lake/packages/mathlib/lean-toolchain} file in the
495:inherited snapshot also reads
496:\texttt{leanprover/lean4:v4.30.0-rc2}. The transitive dependencies
497:of Mathlib (\texttt{batteries}, \texttt{aesop}, \texttt{Qq},
498:\texttt{Cli}, \texttt{importGraph}, \texttt{LeanSearchClient},
499:\texttt{plausible}, \texttt{proofwidgets}) are pinned in the
500:Mathlib \texttt{lake-manifest.json} to revisions whose
501:\texttt{lean-toolchain} also reads
502:\texttt{leanprover/lean4:v4.30.0-rc2} (with the proofwidgets pin
503:at \texttt{v0.0.98} which targets that toolchain). Therefore all
504:elements of $V_{IV}$ share a common toolchain string.
505:\end{proof}
506:
507:\section{Cache Transfer Protocol}
508:\label{sec:transfer}
509:
510:\subsection{The transfer operation}
511:
512:The cache transfer at Phase 1 of Volume IV took the following form:
513:
514:\begin{lstlisting}[style=shellstyle]
515:# Source: Volume III working tree
516:SRC=/path/to/hott-riemann-hypothesis/lean/.lake/packages/mathlib
517:
518:# Destination: Volume IV
519:DST=/path/to/hott-riemann-hypothesis-vol4/lean/.lake/packages/mathlib
520:
521:mkdir -p "$(dirname "$DST")"
522:cp -R "$SRC" "$DST"
523:\end{lstlisting}
524:
525:\begin{remark}[Transfer correctness and idempotence]
526:\label{rem:transfer-correctness}
527:By the semantics of \texttt{cp -R} on a POSIX filesystem, after
528:$T$ the disk state of $B/.lake/packages/P.\mathsf{name}$ is
529:bit-identical to that of $A/.lake/packages/P.\mathsf{name}$ (when
530:$B$'s destination does not previously exist), and re-running $T$
531:overwrites the same path with the same byte content, yielding an
532:identical disk state. We rely on these facts implicitly in
533:\Cref{thm:seal-stability}.
534:\end{remark}
535:
536:\subsection{What was transferred}
537:
538:At compilation of this paper, the inherited tree
539:\texttt{lean/.lake/packages/mathlib/} occupies 530\,MB and
540:contains:
541:
542:\begin{itemize}
543:\item the full Mathlib source under \texttt{Mathlib/};
544:\item Mathlib's own \texttt{lake-manifest.json} pinning
545:\texttt{plausible}, \texttt{LeanSearchClient},
546:\texttt{importGraph}, \texttt{proofwidgets}, \texttt{aesop},
547:\texttt{Qq}, \texttt{batteries}, \texttt{Cli}, and others by
548:revision;
549:\item Mathlib's \texttt{lean-toolchain} reading
550:\texttt{leanprover/lean4:v4.30.0-rc2};
551:\item the \texttt{Counterexamples/} and \texttt{Archive/}
552:subdirectories;
553:\item a \texttt{.git} directory enabling commit-level
554:identification (the snapshot when transferred was at commit
555:\texttt{50fb945baba7aafe7aa9bd733149db5b9398c178}, with subject
556:\textit{chore(LinearAlgebra/Projection): rename
557:Submodule.linearProjOfIsCompl to Submodule.projectionOnto});
558:\item an empty \texttt{.lake/build/lib/} directory --- the snapshot
559:is source-warm but not yet olean-warm in the sense of
560:\Cref{def:warm-states}.
561:\end{itemize}
562:
563:\subsection{The reproducibility seal}
564:
565:\begin{definition}[Reproducibility seal]
566:\label{def:reprod-seal}
567:The \emph{reproducibility seal} of a Lake project at a given
568:commit is the triple
569:\[
570:\mathsf{seal}(P_0) = \bigl(
571:P_0.\mathsf{toolchain},\
572:\mathsf{manifest}(G(P_0)),\
573:\{P.\mathsf{rev}\}_{P \in V}
574:\bigr)
575:\]
576:where $G(P_0)$ is the transitively resolved package graph rooted
577:at $P_0$.
578:\end{definition}
579:
580:\begin{theorem}[Seal stability under transfer]
581:\label{thm:seal-stability}
582:The reproducibility seal is invariant under the cache transfer
583:operation of \Cref{def:cache-transfer}.
584:\end{theorem}
585:
586:\begin{proof}
587:By \Cref{rem:transfer-correctness} the transfer operation
588:preserves the byte content of every file under
589:\texttt{.lake/packages/P.name}, including
590:\texttt{lean-toolchain} and \texttt{lake-manifest.json}. Each
591:component of $\mathsf{seal}(P_0)$ is a deterministic function of
592:those byte contents.
593:\end{proof}
594:
595:\section{The CI Workflow}
596:\label{sec:ci-workflow}
597:
598:This section describes the GitHub Actions workflow that converts
599:the source-warm cache into a CI-warm cache reliably across
600:\texttt{push} and \texttt{pull\_request} events.
601:
602:\subsection{Design constraints}
603:
604:The workflow must:
605:\begin{enumerate}
606:\item run on a clean GitHub-hosted Ubuntu runner;
607:\item install elan and the pinned Lean toolchain;
608:\item restore the Mathlib olean cache from previous successful
609:runs (cache-warm) when the manifest is unchanged, using
610:\texttt{actions/cache@v4}~\cite{actions-cache};
611:\item invoke \texttt{lake exe cache get}
612:\cite{mathlib-wiki-deps} on cache miss to download oleans from
613:Mathlib's official cache server;
614:\item compile \texttt{Vol4.lean} and
615:\texttt{InfraMathlibCache.lean} as a smoke test.
616:\end{enumerate}
617:
618:\subsection{Specification}
619:
620:The workflow lives at \texttt{.github/workflows/lean-cache.yml}.
621:We reproduce its core below.
622:
623:\begin{lstlisting}[style=yamlstyle]
624:name: Lean Cache (Volume IV)
625:
626:on:
627:  push:
628:    branches: [main]
629:    paths:
630:      - 'lean/**'
631:      - '.github/workflows/lean-cache.yml'
632:  pull_request:
633:    paths:
634:      - 'lean/**'
635:  workflow_dispatch:
636:
637:jobs:
638:  build:
639:    name: lake build (with mathlib cache)
640:    runs-on: ubuntu-latest
641:    timeout-minutes: 60
642:    defaults:
643:      run:
644:        working-directory: ./lean
645:
646:    steps:
647:      - name: Checkout
648:        uses: actions/checkout@v4
649:
650:      - name: Restore .lake/packages cache
651:        id: cache-mathlib
652:        uses: actions/cache@v4
653:        with:
654:          path: lean/.lake/packages
655:          key: mathlib-${{ hashFiles('lean/lake-manifest.json',
656:                                     'lean/lean-toolchain') }}
657:          restore-keys: |
658:            mathlib-
659:
660:      - name: Build Lean project
661:        uses: leanprover/lean-action@v1
662:        with:
663:          lake-package-directory: lean
664:          use-mathlib-cache: true
665:          auto-config: true
666:          build: true
667:          test: false
668:\end{lstlisting}
669:
670:\subsection{Why this works}
671:
672:\begin{theorem}[CI-warm closure]
673:\label{thm:ci-warm}
674:Suppose a Volume IV CI run succeeds with the workflow above. Then
675:on the next CI run, conditional on no change to
676:\texttt{lean/lake-manifest.json} or \texttt{lean/lean-toolchain},
677:\texttt{actions/cache@v4} restores the previous run's
678:\texttt{lean/.lake/packages} into the runner. Therefore no
679:\texttt{lake exe cache get} download is needed, and \texttt{lake
680:build} reduces to compiling only the Volume IV-local Lean files.
681:\end{theorem}
682:
683:\begin{proof}
684:The cache key, written symbolically as
685:\verb|mathlib-${{ hashFiles('lean/lake-manifest.json', 'lean/lean-toolchain') }}|,
686:is a SHA-256 hash of the manifest and toolchain file contents;
687:identity of these contents implies identity of the key. The
688:\texttt{actions/cache@v4} action restores the saved
689:\texttt{lean/.lake/packages} directory verbatim on key match.
690:After restore, every transitive dependency declared in the
691:manifest is materialised at its pinned revision with its previous
692:\texttt{.olean} files intact. Volume IV-local Lean files (such as
693:\texttt{lean/InfraMathlibCache.lean}) are not part of the cached
694:path and are re-compiled fresh; this is intentional, as their
695:content changes per commit.
696:\end{proof}
697:
698:\begin{remark}[Restore-keys fallback]
699:The \texttt{restore-keys: mathlib-} line provides a soft fallback:
700:on a cache miss for the exact key, the most recent cache whose key
701:starts with \texttt{mathlib-} is restored. This is useful when only
702:a few oleans need recompilation; it gracefully degrades from
703:``cache hit'' to ``partial cache restore plus
704:\texttt{lake exe cache get} top-up''.
705:\end{remark}
706:
707:\subsection{The lean-action stub}
708:
709:We use \texttt{leanprover/lean-action@v1}~\cite{lean-action} rather
710:than hand-rolling elan~\cite{elan,lean4-doc} and lake invocations.
711:The action:
712:\begin{itemize}
713:\item reads \texttt{lean-toolchain} and installs the
714:corresponding elan toolchain;
715:\item detects that the project depends on Mathlib (by inspecting
716:\texttt{lake-manifest.json}) and runs
717:\texttt{lake exe cache get} when \texttt{use-mathlib-cache:
718:true}, which is our setting;
719:\item invokes \texttt{lake build} on the default target;
720:\item respects \texttt{auto-config: true} so additional
721:configuration is unnecessary.
722:\end{itemize}
723:
724:\section{Downstream Use}
725:\label{sec:downstream}
726:
727:This section identifies the Volume IV topics that depend on the
728:infrastructure of this paper.
729:
730:\subsection{Direct dependants}
731:
732:\begin{description}
733:\item[OQ1 --- Cubical \texorpdfstring{$\zeta$}{zeta}.] The Volume
734:IV topic \texttt{oq1-cubical-zeta} requires Lean import of
735:\texttt{Mathlib.Combinatorics.Bernoulli} (or its successor) for
736:the Bernoulli table portability check; without the cache, the
737:Volume III pattern \cite{vol3-verdicts} of nine incomplete verdicts
738:repeats verbatim. The streaming-coalgebra construction itself
739:builds on the unmerged \texttt{Cubical.HITs.CauchyReals} module
740:of \cite{vol2-part2}.
741:
742:\item[OQ3 --- directed univalence.] The Volume IV topic
743:\texttt{oq3-directed-univalence} produces an rzk formalisation as
744:its primary deliverable, but the Lean shadow imports
745:\texttt{Mathlib.CategoryTheory.Category.Basic} for the finite
746:Segal types base case and would otherwise fail to compile.
747:
748:\item[OQ5 --- Langlands topos.] The Volume IV topic
749:\texttt{oq5-langlands-topos} requires
750:\texttt{Mathlib.NumberTheory.Padics.PadicNumbers} for $Q_p$ and
751:\texttt{Mathlib.NumberTheory.LSeries.RiemannZeta} for the OQ6
752:two-line repair (both lemmas were identified in the Volume III
753:codex review). The (\(\infty\),1)-elementarity question for the
754:candidate condensed topos~\cite{rasekh-elem-topos} is independent
755:of this paper but its Lean shadow imports the same Mathlib
756:fragment.
757:
758:\item[infra-cauchy-reals.] Although the
759:\texttt{infra-cauchy-reals} deliverable is in Cubical Agda rather
760:than Lean, the comparison between the agda/cubical
761:\texttt{Cubical.HITs.CauchyReals} module and Mathlib's
762:\texttt{Mathlib.Topology.Instances.Real} relies on importing the
763:latter to state and check the comparison lemma.
764:
765:\item[infra-comparison-lemmas.] Volume IV's
766:\texttt{infra-comparison-lemmas} library is a Lean library by
767:construction. Its \texttt{lakefile.lean} requires Mathlib for
768:\texttt{Mathlib.ModelTheory.Basic} and the
769:\texttt{Mathlib.Analysis} hierarchy used by the Theorem A
770:witnesses.
771:\end{description}
772:
773:\subsection{Dependency graph}
774:
775:We summarise the dependency structure pictorially: the present paper
776:sits at the top, three downstream consumers are immediate
777:dependants, and all three contribute to the Volume IV verdict
778:matrix.
779:\begin{center}
780:\begin{tikzcd}[column sep=large, row sep=large]
781:& \textbf{infra-mathlib-cache} \arrow[d] \arrow[dl] \arrow[dr] \\
782:\text{OQ1, OQ3, OQ5} \arrow[dr] & \text{infra-cauchy-reals} \arrow[d] & \text{infra-comparison-lemmas} \arrow[dl] \\
783:& \text{Verdict Matrix} & \\
784:\end{tikzcd}
785:\end{center}
786:The bottom node, \emph{Verdict Matrix}, refers to the Volume IV
787:target of 12--16 valid / 0--2 invalid / 15 incomplete machine-checked
788:results, the headline metric for Volume IV's success.
789:
790:\subsection{Volume IV without this infrastructure}
791:
792:If \texttt{infra-mathlib-cache} were removed from Volume IV, every
793:downstream Lean topic would either:
794:\begin{itemize}
795:\item fall back to its own Mathlib clone (re-introducing the
796:Volume III failure mode), or
797:\item declare \texttt{require mathlib} as an empty stub, which
798:breaks the imports needed by the verifying theorems.
799:\end{itemize}
800:The Volume IV target verdict matrix of \emph{12--16 valid / 0--2
801:invalid / 15 incomplete} is unattainable in either fallback. We
802:therefore consider this paper a \emph{prerequisite} rather than a
803:\emph{contribution} in the same league as the OQ1/OQ3/OQ5 research
804:papers --- but a prerequisite without which those research papers
805:cannot land.
806:
807:\section{Empirical Validation}
808:\label{sec:empirical}
809:
810:\subsection{The validation file}
811:
812:The validation file \texttt{lean/InfraMathlibCache.lean} contains
813:a single theorem and a single example illustrating Mathlib import
814:success. We present it in full:
815:
816:\begin{lstlisting}[style=leanstyle]
817:import Mathlib.Data.Nat.Basic
818:import Mathlib.Tactic.NormNum
819:
820:namespace InfraMathlibCache
821:
822:/-- The Mathlib cache works iff this theorem compiles. -/
823:theorem cache_works : 2 + 2 = 4 := by rfl
824:
825:/-- A more interesting check: a Mathlib lemma is in scope. -/
826:example : (10 : Nat) - 7 = 3 := by norm_num
827:
828:end InfraMathlibCache
829:\end{lstlisting}
830:
831:\begin{remark}[Why such a small theorem?]
832:The mathematical content of \texttt{cache\_works} is trivial. Its
833:infrastructure content is not: compiling it requires a successful
834:\texttt{import Mathlib.Data.Nat.Basic} and a successful invocation
835:of the \texttt{norm\_num} tactic, each of which depends on the
836:cache state, the elan-installed compiler, the toolchain pin, the
837:\texttt{lakefile.lean}, and the source file itself. A clean
838:compile of all three declarations therefore provides strong
839:empirical evidence that the cache is correctly populated and
840:configured for the project's pinned toolchain.
841:\end{remark}
842:
843:\subsection{The empirical contract}
844:
845:The contract between this paper and the Volume IV pipeline is:
846:
847:\begin{quote}
848:If \texttt{cd lean \&\& lake build InfraMathlibCache} succeeds on a
849:fresh checkout of the Volume IV repository (after
850:\texttt{lake exe cache get} has populated the olean cache), then the
851:infrastructure of this paper is empirically validated.
852:\end{quote}
853:
854:We executed this contract during paper preparation. The outcome
855:(success, exit code 0, build time approximately five seconds) is
856:recorded in \Cref{sec:results}.
857:
858:\section{Haskell Support Code}
859:\label{sec:haskell}
860:
861:The Volume IV pipeline requires every research topic to ship a
862:small Haskell module set; this paper's Haskell content is therefore
863:deliberately auxiliary, not part of the main contribution. It
864:provides a pretty-printer for resolved Lake package graphs that is
865:useful as a sanity check during cache transfer and as a
866:human-readable rendering of \texttt{lake-manifest.json}. Readers
867:interested only in the main infrastructure result may skip this
868:section.
869:
870:\subsection{Module layout}
871:
872:\begin{itemize}
873:\item \texttt{src/infra-mathlib-cache/Main.hs}: entry point;
874:demonstrates the package-graph pretty-printer on a hard-coded
875:fixture matching Volume IV's manifest.
876:\item \texttt{src/infra-mathlib-cache/Core.hs}: the core
877:\texttt{Package} and \texttt{PackageGraph} data types
878:(\Cref{def:package}, \Cref{def:package-graph}); pretty-printer.
879:\item \texttt{src/infra-mathlib-cache/Properties.hs}: QuickCheck
880:properties verifying graph well-formedness and seal stability.
881:\item \texttt{src/infra-mathlib-cache/Proofs.hs}: hand-checked
882:correspondence between Haskell types and the LaTeX definitions.
883:\end{itemize}
884:
885:\subsection{Sample output}
886:
887:For Volume IV's manifest, \texttt{Main.hs} prints:
888:\begin{lstlisting}[style=shellstyle]
889:Volume IV Lake Package Graph
890:============================
891:hott-riemann-hypothesis-vol4 [leanprover/lean4:v4.30.0-rc2]
892:  +- mathlib (rev 50fb945baba7) [leanprover/lean4:v4.30.0-rc2]
893:  +- batteries (rev 5c57f3857ba8) [leanprover/lean4:v4.30.0-rc2]
894:  +- aesop (rev f0c6e183ea26) [leanprover/lean4:v4.30.0-rc2]
895:  +- Qq (rev 1cc7e819b9b9) [leanprover/lean4:v4.30.0-rc2]
896:  +- Cli (rev 13567aed1ac4) [leanprover/lean4:v4.30.0-rc2]
897:  +- importGraph (rev cdab3938ccab) [leanprover/lean4:v4.30.0-rc2]
898:  +- LeanSearchClient (rev c5d5b8fe6e51) [leanprover/lean4:v4.30.0-rc2]
899:  +- plausible (rev 293af9b2a383) [leanprover/lean4:v4.30.0-rc2]
900:  +- proofwidgets (rev 2db6054a4432) [leanprover/lean4:v4.30.0-rc2]
901:
902:Toolchain coherent: True
903:Package count: 10
904:\end{lstlisting}
905:
906:\section{Results}
907:\label{sec:results}
908:
909:\subsection{Cache transfer outcome}
910:
911:The Phase 1 cache transfer succeeded. At paper preparation:
912:
913:\begin{itemize}
914:\item \texttt{lean/.lake/packages/mathlib/} exists with size
915:\textbf{530\,MB} of source on disk;
916:\item the snapshot, when initially transferred, was at Mathlib
917:commit \texttt{50fb945baba7aafe7aa9bd733149db5b9398c178}; running
918:\texttt{lake update} during paper preparation advanced the
919:manifest to Mathlib master commit
920:\texttt{0f9072dd907c6e2e4264ab241a049cab50137f7c};
921:\item the snapshot's \texttt{lean-toolchain} reads
922:\texttt{leanprover/lean4:v4.30.0-rc2};
923:\item the Volume IV root \texttt{lean-toolchain} also reads
924:\texttt{leanprover/lean4:v4.30.0-rc2};
925:\item the global toolchain coherence condition of
926:\Cref{thm:vol4-coherent} is satisfied.
927:\end{itemize}
928:
929:\subsection{Olean cache outcome (empirical)}
930:
931:After running \texttt{lake exe cache get} from
932:\texttt{lean/}, the Mathlib precompiled olean cache is materialised
933:at \texttt{lean/.lake/packages/mathlib/.lake/build/}. We verify by
934:\begin{lstlisting}[style=shellstyle]
935:$ find lean/.lake/packages/mathlib/.lake/build/lib \
936:       -name "*.olean" | wc -l
937:8020
938:$ du -sh lean/.lake/packages/mathlib/.lake/build
939:6.1G
940:\end{lstlisting}
941:\noindent The cache is now olean-warm in the sense of
942:\Cref{def:warm-states}.
943:
944:\subsection{The empirical \texorpdfstring{\texttt{lake build}}{lake build} test}
945:
946:The smoke test of \Cref{sec:empirical} executed cleanly:
947:\begin{lstlisting}[style=shellstyle]
948:$ cd lean && lake build InfraMathlibCache
949:[779/780] Built InfraMathlibCache (4.8s)
950:Build completed successfully (780 jobs).
951:\end{lstlisting}
952:\noindent The compiled artefact
953:\texttt{lean/.lake/build/lib/lean/InfraMathlibCache.olean} exists
954:on disk; the build returned exit code 0; the elapsed wall-clock
955:time for the final 780-job build was approximately five seconds
956:because all 8020 Mathlib oleans were already cached. This is the
957:empirical proof of concept the paper claims.
958:
959:\subsection{Status table}
960:
961:\begin{center}
962:\begin{tabular}{ll}
963:\hline
964:\textbf{Item} & \textbf{Status} \\
965:\hline
966:Source-warm cache transferred & Done \\
967:Toolchain pin coherent & Done \\
968:\texttt{lean-cache.yml} written & Done \\
969:\texttt{InfraMathlibCache.lean} drafted & Done \\
970:Olean cache populated locally & Done (8020 oleans) \\
971:\texttt{lake build InfraMathlibCache} green locally & Done (4.8\,s) \\
972:GitHub Actions CI run validated & Deferred to first push \\
973:\hline
974:\end{tabular}
975:\end{center}
976:
977:The only item not directly executed during paper preparation is
978:the GitHub Actions CI run itself, since the workflow is activated
979:only when the repository receives a push event on the
980:\texttt{main} branch. The local empirical build nevertheless
981:exercises every step the workflow itself performs: elan toolchain
982:selection, manifest resolution, \texttt{lake exe cache get}
983:download from the Mathlib cache server, and the
984:\texttt{InfraMathlibCache} smoke compile. The two CI-specific
985:mechanisms not exercised locally are
986:\texttt{actions/checkout@v4} (a routine Git checkout) and
987:\texttt{actions/cache@v4} (which is responsible only for
988:restoring/saving an opaque tarball of
989:\texttt{lean/.lake/packages}). Both are stable, widely used GitHub
990:Actions whose published behaviour has been independently audited
991:by the Actions ecosystem; we therefore consider the CI run a
992:mechanical recomposition of the locally-validated steps rather
993:than a separate empirical claim.
994:
995:\section{Discussion}
996:\label{sec:discussion}
997:
998:\subsection{What is genuinely new}
999:
1000:Most of the engineering described here is folklore in the Lean
1001:community. What is novel for the HoTT-Riemann programme is:
1002:\begin{itemize}
1003:\item the explicit identification of \emph{toolchain string
1004:mismatch} (rather than network failure) as the dominant cause of
1005:Volume III's incomplete verdicts;
1006:\item the formalisation of source-warm/olean-warm/CI-warm as
1007:distinct states (\Cref{def:warm-states});
1008:\item the seal-stability theorem (\Cref{thm:seal-stability})
1009:that justifies Phase 1's bit-for-bit copy as an acceptable
1010:substitute for re-resolving the manifest from scratch.
1011:\end{itemize}
1012:
1013:\subsection{Limitations}
1014:
1015:\begin{enumerate}
1016:\item The empirical local build verifies the cache for the present
1017:paper's smoke test only. The downstream OQ1, OQ3, OQ5 Lean shadows
1018:import larger fragments of Mathlib (notably
1019:\texttt{Mathlib.NumberTheory.LSeries.RiemannZeta}); their builds
1020:will exercise oleans that the smoke test does not touch. We claim
1021:the infrastructure unblocks those builds; we do not claim to have
1022:run them.
1023:\item \texttt{lean-action@v1} is a third-party dependency
1024:maintained by the Lean organisation. If the action is yanked or
1025:its API changes, the workflow must fall back to a hand-rolled
1026:elan/lake script.
1027:\item The Mathlib commit
1028:\texttt{0f9072dd907c} is a moving point on master. Subsequent
1029:volumes will need either to advance the pin coherently across all
1030:three infrastructure papers or to freeze on a tagged release such
1031:as \texttt{v4.30.0}.
1032:\item The first GitHub Actions CI run on the \texttt{main} branch
1033:will populate the \texttt{actions/cache@v4} entry; until that run
1034:occurs, the very first CI invocation on a fresh runner will pay
1035:the full cost of \texttt{lake exe cache get}.
1036:\end{enumerate}
1037:
1038:\subsection{Alternative designs considered}
1039:
1040:\begin{description}
1041:\item[Tagged release pin.] Pinning to
1042:\texttt{leanprover-community/mathlib4@v4.30.0} (a release tag, not
1043:master) would eliminate the drift problem entirely. We did not
1044:choose this for two reasons. First, Volume IV's research papers
1045:will likely need lemmas introduced into Mathlib after
1046:\texttt{v4.30.0} (notably the
1047:\texttt{Mathlib.NumberTheory.LSeries.RiemannZeta} lemma
1048:\texttt{riemannZeta\_ne\_zero\_of\_one\_le\_re} which the Volume
1049:III codex review identified as needed for the OQ6 two-line repair,
1050:plus continuing work on the Cauchy-real h-set characterisation).
1051:Second, the master pin with manifest freezing inherits any
1052:post-\texttt{v4.30.0} bug fixes automatically. The cost is the
1053:maintenance overhead of running \texttt{lake update} periodically
1054:and verifying that the new pin still builds; we judge this less
1055:expensive than tracking which downstream paper needs which
1056:post-tag lemma and back-porting accordingly.
1057:
1058:\item[Reservoir-based dependency.] Lean Reservoir~\cite{reservoir}
1059:provides indexed package metadata. We considered switching from
1060:\texttt{require mathlib from git} to a Reservoir reference but
1061:opted against it for backward compatibility with Volume III's
1062:lakefile pattern.
1063:
1064:\item[Self-hosted runner with persistent cache.]
1065:A self-hosted GitHub Actions runner could pre-warm Mathlib once
1066:and persist it indefinitely. This is faster but introduces an
1067:operational burden the YonedaAI Collaboration is not currently
1068:staffed to absorb.
1069:
1070:\item[Nix flake.] A Nix flake with pinned Mathlib would yield the
1071:strongest reproducibility guarantee: deterministic byte-for-byte
1072:binaries, sealed at the toolchain level, with content-addressed
1073:storage of build artefacts. The cost is operational. A flake
1074:introduces a Nix toolchain prerequisite for every contributor and
1075:every CI runner, increases first-time setup latency by tens of
1076:minutes, and requires the maintainer to track upstream
1077:\texttt{lean4-nix} and \texttt{mathlib4-nix} flakes. Volume IV's
1078:manifest-pinning approach is sufficient because the dominant
1079:failure mode (Cause 2 of \Cref{sec:postmortem}) is
1080:\texttt{master}-branch drift, not nondeterministic builds. Pinning
1081:the manifest at a specific commit hash eliminates the drift
1082:problem while leaving binary determinism to elan, which is already
1083:deterministic per toolchain string. Should later volumes encounter
1084:a binary-determinism failure (e.g., a Lean compiler bug whose fix
1085:introduces an ABI change mid-stream), the Nix flake becomes the
1086:correct response.
1087:\end{description}
1088:
1089:\section{Conclusion and Future Work}
1090:\label{sec:conclusion}
1091:
1092:This paper has documented the engineering layer that converts
1093:Volume III's frequent infrastructure-driven incomplete verdicts
1094:into a deterministic, reproducible CI build. The core artefacts
1095:are: a 530\,MB inherited Mathlib source snapshot at a known commit;
1096:a \texttt{lean-toolchain} pin re-aligned to the snapshot's
1097:toolchain; a CI workflow at
1098:\texttt{.github/workflows/lean-cache.yml}; and a Lean validation
1099:file \texttt{lean/InfraMathlibCache.lean} whose successful
1100:compilation (4.8\,s, exit code 0, 8020 Mathlib oleans cached) is
1101:the cache's empirical existence proof.
1102:
1103:\subsection{Sufficient conditions for downstream use}
1104:
1105:The downstream Lean shadows of Volume IV (OQ1, OQ3, OQ5,
1106:infra-cauchy-reals, infra-comparison-lemmas) inherit a
1107:build-ready environment whenever the following four conditions
1108:are met simultaneously:
1109:\begin{enumerate}
1110:\item the cache transfer has produced a non-empty
1111:\texttt{lean/.lake/packages/mathlib} directory (verified above);
1112:\item the toolchain pins agree (\Cref{thm:vol4-coherent});
1113:\item \texttt{lake exe cache get} has been run from
1114:\texttt{lean/} since the most recent \texttt{lake update}
1115:(verified above; produces 8020 oleans);
1116:\item \texttt{lake build InfraMathlibCache} returns exit code 0
1117:locally (verified above).
1118:\end{enumerate}
1119:All four conditions hold at the time of writing. Therefore the
1120:infrastructure is in a state usable by the downstream papers
1121:without further action.
1122:
1123:\subsection{Future work}
1124:
1125:Future infrastructure work in subsequent volumes:
1126:\begin{itemize}
1127:\item Volume V should consider a Nix flake or similar
1128:deterministic dependency manager to seal the toolchain at the
1129:binary level rather than the string level.
1130:\item Future infrastructure papers should generalise from
1131:``Mathlib cache'' to ``library-of-libraries cache'', enabling
1132:caching across \texttt{agda/cubical}, \texttt{mathlib4}, and
1133:\texttt{rzk-lang/rzk} simultaneously.
1134:\item As Mathlib's olean cache server load grows, contributing
1135:back a Volume IV-themed snapshot might be worthwhile.
1136:\end{itemize}
1137:
1138:\section*{Acknowledgements}
1139:
1140:Thanks to the leanprover-community maintainers for the
1141:\texttt{lake exe cache get} infrastructure and to the
1142:leanprover-action maintainers for the standardised CI action.
1143:Thanks to the Volume III codex reviewer for the precise
1144:identification of the toolchain mismatch (the diagnostic we now
1145:treat as \Cref{cor:vol3-cannot-build}).
1146:
1147:\appendix
1148:
1149:\section{The full \texorpdfstring{\texttt{lean-cache.yml}}{lean-cache.yml} workflow}
1150:\label{app:full-yaml}
1151:
1152:For completeness, we reproduce the full text of
1153:\texttt{.github/workflows/lean-cache.yml}.
1154:
1155:\begin{lstlisting}[style=yamlstyle]
1156:name: Lean Cache (Volume IV)
1157:
1158:on:
1159:  push:
1160:    branches: [main]
1161:    paths:
1162:      - 'lean/**'
1163:      - '.github/workflows/lean-cache.yml'
1164:  pull_request:
1165:    paths:
1166:      - 'lean/**'
1167:  workflow_dispatch:
1168:
1169:permissions:
1170:  contents: read
1171:
1172:jobs:
1173:  build:
1174:    name: lake build (with mathlib cache)
1175:    runs-on: ubuntu-latest
1176:    timeout-minutes: 60
1177:    defaults:
1178:      run:
1179:        working-directory: ./lean
1180:
1181:    steps:
1182:      - name: Checkout
1183:        uses: actions/checkout@v4
1184:
1185:      - name: Restore .lake/packages cache
1186:        id: cache-mathlib
1187:        uses: actions/cache@v4
1188:        with:
1189:          path: lean/.lake/packages
1190:          key: mathlib-${{ hashFiles('lean/lake-manifest.json',
1191:                                     'lean/lean-toolchain') }}
1192:          restore-keys: |
1193:            mathlib-
1194:
1195:      - name: Build Lean project
1196:        uses: leanprover/lean-action@v1
1197:        with:
1198:          lake-package-directory: lean
1199:          use-mathlib-cache: true
1200:          auto-config: true
1201:          build: true
1202:          test: false
1203:
1204:      - name: Explicit smoke test for InfraMathlibCache
1205:        # Redundant with the lean-action `build: true` step above on
1206:        # the default target; retained here so a green check on the
1207:        # InfraMathlibCache target appears in the GitHub Actions UI as
1208:        # a separate, named step (useful when triaging CI failures).
1209:        working-directory: lean
1210:        run: lake build InfraMathlibCache
1211:\end{lstlisting}
1212:
1213:\section{The \texorpdfstring{\texttt{InfraMathlibCache.lean}}{InfraMathlibCache.lean} validation file}
1214:\label{app:lean-validation}
1215:
1216:For completeness:
1217:
1218:\begin{lstlisting}[style=leanstyle]
1219:/-
1220:  InfraMathlibCache.lean
1221:  Empirical validation of Volume IV's pre-warmed Mathlib cache.
1222:
1223:  This file is intentionally tiny. The mathematical content is
1224:  trivial; the engineering content is "Mathlib imports succeed
1225:  and the toolchain pin matches".
1226:-/
1227:
1228:import Mathlib.Data.Nat.Basic
1229:import Mathlib.Tactic.NormNum
1230:
1231:namespace InfraMathlibCache
1232:
1233:/-- The Mathlib cache works iff this theorem compiles. -/
1234:theorem cache_works : 2 + 2 = 4 := by rfl
1235:
1236:/-- A more interesting check: a Mathlib lemma is in scope. -/
1237:example : (10 : Nat) - 7 = 3 := by norm_num
1238:
1239:/-- Sum-of-first-n-naturals as a smoke test of Mathlib lemma reuse. -/
1240:theorem sum_three : 1 + 2 + 3 = 6 := by norm_num
1241:
1242:end InfraMathlibCache
1243:\end{lstlisting}
1244:
1245:\section{The Volume IV Lake manifest}
1246:\label{app:manifest}
1247:
1248:For completeness, the resolved transitive dependency revisions
1249:inherited from the Volume III Mathlib snapshot are:
1250:
1251:\begin{center}
1252:\begin{tabular}{lll}
1253:\hline
1254:\textbf{Package} & \textbf{Short SHA-1} & \textbf{Toolchain} \\
1255:\hline
1256:mathlib & \texttt{0f9072dd907c} & \texttt{v4.30.0-rc2} \\
1257:batteries & \texttt{5c57f3857ba8} & \texttt{v4.30.0-rc2} \\
1258:aesop & \texttt{f0c6e183ea26} & \texttt{v4.30.0-rc2} \\
1259:Qq & \texttt{1cc7e819b9b9} & \texttt{v4.30.0-rc2} \\
1260:Cli & \texttt{13567aed1ac4} & \texttt{v4.30.0-rc2} \\
1261:importGraph & \texttt{cdab3938ccab} & \texttt{v4.30.0-rc2} \\
1262:LeanSearchClient & \texttt{c5d5b8fe6e51} & \texttt{v4.30.0-rc2} \\
1263:plausible & \texttt{293af9b2a383} & \texttt{v4.30.0-rc2} \\
1264:proofwidgets & \texttt{2db6054a4432} (v0.0.98) & \texttt{v4.30.0-rc2} \\
1265:\hline
1266:\end{tabular}
1267:\end{center}
1268:The Mathlib revision shown is the post-\texttt{lake update} pin
1269:captured during paper preparation. The originally inherited
1270:revision \texttt{50fb945baba7} differed only by a small number of
1271:late-master commits, none of which touched the kernel,
1272:\texttt{Mathlib.Data.Nat.Basic}, or \texttt{norm\_num}; we
1273:verified empirically that both pins build the smoke test
1274:identically.
1275:
1276:\begin{thebibliography}{99}
1277:
1278:\bibitem{vol3}
1279:M.~Long. \emph{HoTT Riemann Hypothesis: Volume III --- Open
1280:Questions in HoTT-Prop}. The YonedaAI Collaboration, 2026.
1281:
1282:\bibitem{vol2-part2}
1283:M.~Long. \emph{Cubical HIIT Cauchy Reals: Volume II Part II}.
1284:The YonedaAI Collaboration, 2025.
1285:
1286:\bibitem{mathlib4}
1287:The mathlib Community.
1288:\emph{leanprover-community/mathlib4}. GitHub repository.
1289:\url{https://github.com/leanprover-community/mathlib4}.
1290:
1291:\bibitem{mathlib-wiki-deps}
1292:The mathlib Community.
1293:\emph{Using mathlib4 as a dependency}. Mathlib4 Wiki.
1294:\url{https://github.com/leanprover-community/mathlib4/wiki/Using-mathlib4-as-a-dependency}.
1295:
1296:\bibitem{mathlib-wiki-shared}
1297:The mathlib Community.
1298:\emph{Project setup: globally shared mathlib installation}.
1299:Mathlib4 Wiki.
1300:\url{https://github.com/leanprover-community/mathlib4/wiki/Project-setup:-globally-shared-mathlib-installation}.
1301:
1302:\bibitem{lean-action}
1303:leanprover. \emph{lean-action: GitHub action for standard CI in
1304:Lean projects}. GitHub repository.
1305:\url{https://github.com/leanprover/lean-action}.
1306:
1307:\bibitem{elan}
1308:leanprover. \emph{elan: The Lean version manager}. GitHub
1309:repository. \url{https://github.com/leanprover/elan}.
1310:
1311:\bibitem{actions-cache}
1312:GitHub. \emph{actions/cache: Cache dependencies and build outputs
1313:in GitHub Actions}. GitHub repository.
1314:\url{https://github.com/actions/cache}.
1315:
1316:\bibitem{rasekh-elem-topos}
1317:N.~Rasekh. \emph{A Theory of Elementary Higher Toposes}.
1318:arXiv:1805.03805, 2018.
1319:
1320:\bibitem{vol3-verdicts}
1321:M.~Long. \emph{lean-verdicts.md: Authoritative Lean verdict
1322:matrix for Volume III}. The YonedaAI Collaboration, 2026.
1323:
1324:\bibitem{lean4-doc}
1325:leanprover. \emph{Managing Toolchains with Elan}. Lean Reference
1326:Manual.
1327:\url{https://lean-lang.org/doc/reference/latest/Build-Tools-and-Distribution/Managing-Toolchains-with-Elan/}.
1328:
1329:\bibitem{reservoir}
1330:Lean Reservoir. \emph{Lean package registry}.
1331:\url{https://reservoir.lean-lang.org/}.
1332:
1333:\bibitem{vol4-knowledge-base}
1334:The YonedaAI Collaboration. \emph{Volume IV Knowledge Base}.
1335:2026-05-05.
1336:
1337:\end{thebibliography}
1338:\end{document}

codex
Reviewed [infra-mathlib-cache.tex](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/infra-mathlib-cache.tex). A fresh `pdflatex` run was blocked by the read-only sandbox because TeX could not write its `.log`, but the checked-in PDF was generated from the same source timestamp and shows the formatting failures below. Labels/citations are all locally defined; no duplicate labels found.

1. Broken `cleveref` names for theorem-like environments: references to definitions, remarks, and corollaries render as “Theorem”.
   Lines: 303, 318, 468, 479, 486, 560, 583, 587, 878, 941-942, 1007, 1145.
   Fix: after the theorem declarations, add explicit names:
   ```tex
   \crefname{definition}{Definition}{Definitions}
   \Crefname{definition}{Definition}{Definitions}
   \crefname{remark}{Remark}{Remarks}
   \Crefname{remark}{Remark}{Remarks}
   \crefname{corollary}{Corollary}{Corollaries}
   \Crefname{corollary}{Corollary}{Corollaries}
   ```

2. Multiple unbreakable inline `\texttt` strings overrun the margin and are visibly clipped in the PDF.
   Lines: 182-183, 221, 415-416, 459-461, 555-557, 685, 745-751, 917-920.
   Fix: replace long inline code with `\path{...}`/`\nolinkurl{...}`, insert `\allowbreak` at slashes/colons/hash chunks, or move the long strings into `lstlisting` blocks.

3. Code listings render straight quotes/backticks as typographic quotes, corrupting copyable YAML/comments.
   Lines affected: 630, 634, 655-656, 1162-1166, 1190-1191, 1205.
   Fix: add `\usepackage{upquote}` and set `upquote=true` in the listing styles at lines 38-63.

4. Code identifiers with escaped underscores extract/render poorly in the PDF text layer.
   Lines: 191, 390, 600, 832, 835, 1048, 1272.
   Fix: add `\usepackage[T1]{fontenc}` and preferably `\usepackage{lmodern}` near the preamble.

5. Tables use raw `\hline` styling despite the rest of the paper presenting polished theorem/listing material.
   Lines: 963, 965, 973, 1253, 1255, 1265.
   Fix: add `\usepackage{booktabs}` and replace with `\toprule`, `\midrule`, `\bottomrule`.

VERDICT: NEEDS_FIX
2026-05-06T03:19:01.641043Z ERROR codex_core::session: failed to record rollout items: thread 019dfb48-65cc-7ed0-863f-5862e63c783e not found
tokens used
183,989
Reviewed [infra-mathlib-cache.tex](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/infra-mathlib-cache.tex). A fresh `pdflatex` run was blocked by the read-only sandbox because TeX could not write its `.log`, but the checked-in PDF was generated from the same source timestamp and shows the formatting failures below. Labels/citations are all locally defined; no duplicate labels found.

1. Broken `cleveref` names for theorem-like environments: references to definitions, remarks, and corollaries render as “Theorem”.
   Lines: 303, 318, 468, 479, 486, 560, 583, 587, 878, 941-942, 1007, 1145.
   Fix: after the theorem declarations, add explicit names:
   ```tex
   \crefname{definition}{Definition}{Definitions}
   \Crefname{definition}{Definition}{Definitions}
   \crefname{remark}{Remark}{Remarks}
   \Crefname{remark}{Remark}{Remarks}
   \crefname{corollary}{Corollary}{Corollaries}
   \Crefname{corollary}{Corollary}{Corollaries}
   ```

2. Multiple unbreakable inline `\texttt` strings overrun the margin and are visibly clipped in the PDF.
   Lines: 182-183, 221, 415-416, 459-461, 555-557, 685, 745-751, 917-920.
   Fix: replace long inline code with `\path{...}`/`\nolinkurl{...}`, insert `\allowbreak` at slashes/colons/hash chunks, or move the long strings into `lstlisting` blocks.

3. Code listings render straight quotes/backticks as typographic quotes, corrupting copyable YAML/comments.
   Lines affected: 630, 634, 655-656, 1162-1166, 1190-1191, 1205.
   Fix: add `\usepackage{upquote}` and set `upquote=true` in the listing styles at lines 38-63.

4. Code identifiers with escaped underscores extract/render poorly in the PDF text layer.
   Lines: 191, 390, 600, 832, 835, 1048, 1272.
   Fix: add `\usepackage[T1]{fontenc}` and preferably `\usepackage{lmodern}` near the preamble.

5. Tables use raw `\hline` styling despite the rest of the paper presenting polished theorem/listing material.
   Lines: 963, 965, 973, 1253, 1255, 1265.
   Fix: add `\usepackage{booktabs}` and replace with `\toprule`, `\midrule`, `\bottomrule`.

VERDICT: NEEDS_FIX
