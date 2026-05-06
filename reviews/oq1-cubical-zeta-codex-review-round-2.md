---
reviewer: codex (OpenAI)
type: formatting
paper: oq1-cubical-zeta
round: 2
date: 2026-05-06T03:16:47Z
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
session id: 019dfb49-c1a7-7811-8963-06cd73cc6b0e
--------
user
Re-review papers/latex/oq1-cubical-zeta.tex for LaTeX formatting issues. Round 1 issues addressed: Unicode in listings now mapped via literate=, Unicode in inline verb removed, math in section titles wrapped with texorpdfstring, duplicate label sec:haskell-props removed, long URLs broken with Urlmuskip, several long verb paths replaced with path/texttt. Verify and list any remaining issues with line numbers and concrete fixes. End your response with VERDICT: PASS or VERDICT: NEEDS_FIX.
codex
I’ll re-check the TeX source directly and keep this read-only, focusing on formatting problems that would plausibly affect LaTeX/PDF output rather than content style.
exec
/usr/local/bin/zsh -lc "wc -l papers/latex/oq1-cubical-zeta.tex && sed -n '1,220p' papers/latex/oq1-cubical-zeta.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
exec
/usr/local/bin/zsh -lc "pwd && rg -n \"(\\\\section|\\\\subsection|\\\\subsubsection|\\\\label|\\\\url|\\\\verb|texttt|lstset|literate|Unicode|texorpdfstring|Urlmuskip|href|path\\{|begin\\{lstlisting\\}|begin\\{verbatim\\}|includegraphics|todo|FIXME|%.*TODO)\" papers/latex/oq1-cubical-zeta.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 2 in 0ms:
/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
rg: regex parse error:
    (?:(\section|\subsection|\subsubsection|\label|\url|\verb|texttt|lstset|literate|Unicode|texorpdfstring|Urlmuskip|href|path\{|begin\{lstlisting\}|begin\{verbatim\}|includegraphics|todo|FIXME|%.*TODO))
                                            ^^
error: unrecognized escape sequence

 succeeded in 0ms:
    1431 papers/latex/oq1-cubical-zeta.tex
\documentclass[12pt]{article}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% OQ1 -- Full Cubical Agda Formalisation of Coinductive zeta(2k)
% Volume IV, From formulation to formal proof
% Author: Matthew Long, YonedaAI Research Collective
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\usepackage{amsmath,amssymb,amsthm}
\usepackage{tikz-cd}
\usepackage{tikz}
\usepackage{hyperref}
\usepackage{cleveref}
\usepackage{graphicx}
\usepackage[margin=1in]{geometry}
\usepackage{everypage}
\usepackage{xcolor}
\usepackage{enumitem}
\usepackage{listings}
\usepackage{mathtools}
\usepackage{url}

% Allow \path to break long file paths and module names.
\providecommand{\path}[1]{\texttt{#1}}

% --- listings for Agda / Haskell snippets, with Unicode-to-LaTeX mapping ---
\lstset{
  basicstyle=\ttfamily\small,
  breaklines=true,
  columns=fullflexible,
  keepspaces=true,
  showstringspaces=false,
  frame=single,
  framesep=4pt,
  rulecolor=\color{black!20},
  literate=
    {≡}{{$\equiv$}}1
    {≃}{{$\simeq$}}1
    {≤}{{$\leq$}}1
    {≥}{{$\geq$}}1
    {≈}{{$\approx$}}1
    {∈}{{$\in$}}1
    {∃}{{$\exists$}}1
    {∧}{{$\wedge$}}1
    {⟨}{{$\langle$}}1
    {⟩}{{$\rangle$}}1
    {×}{{$\times$}}1
    {·}{{$\cdot$}}1
    {ν}{{$\nu$}}1
    {ζ}{{$\zeta$}}1
    {ρ}{{$\rho$}}1
    {π}{{$\pi$}}1
    {Σ}{{$\Sigma$}}1
    {ℕ}{{$\mathbb{N}$}}1
    {ℝ}{{$\mathbb{R}$}}1
    {₁}{{$_1$}}1
    {→}{{$\rightarrow$}}1
    {←}{{$\leftarrow$}}1
    {ℓ}{{$\ell$}}1,
}

% Allow URL line breaking in bibliography.
\Urlmuskip=0mu plus 2mu

% --- Theorem environments ---
\newtheorem{theorem}{Theorem}[section]
\newtheorem{proposition}[theorem]{Proposition}
\newtheorem{lemma}[theorem]{Lemma}
\newtheorem{corollary}[theorem]{Corollary}
\theoremstyle{definition}
\newtheorem{definition}[theorem]{Definition}
\newtheorem{example}[theorem]{Example}
\theoremstyle{remark}
\newtheorem{remark}[theorem]{Remark}
\newtheorem{conjecture}[theorem]{Conjecture}

% --- Notation ---
\newcommand{\N}{\mathbb{N}}
\newcommand{\Z}{\mathbb{Z}}
\newcommand{\Q}{\mathbb{Q}}
\newcommand{\R}{\mathbb{R}}
\newcommand{\Rc}{\mathbb{R}_c}
\newcommand{\nuF}{\nu F_b}
\newcommand{\Pzeta}{P_{\zeta(2k)}}
\newcommand{\Ppi}{P_{\pi}}
\newcommand{\bisim}{\sim}
\newcommand{\id}{\mathrm{id}}
\newcommand{\isContr}{\mathsf{isContr}}
\newcommand{\isProp}{\mathsf{isProp}}
\newcommand{\isSet}{\mathsf{isSet}}
\newcommand{\Type}{\mathcal{U}}
\newcommand{\agda}[1]{\texttt{#1}}

% --- GrokRxiv sidebar ---
\definecolor{grokgray}{RGB}{110,110,110}
\AddEverypageHook{%
  \ifnum\value{page}=1
    \begin{tikzpicture}[remember picture, overlay]
      \node[
        rotate=90,
        anchor=south,
        font=\Large\sffamily\bfseries\color{grokgray},
        inner sep=0pt
      ] at ([xshift=38pt, yshift=0.52\paperheight]current page.south west)
      {GrokRxiv:2026.05.oq1-cubical-zeta\quad
       [\,math.LO\,]\quad
       05 May 2026};
    \end{tikzpicture}
  \fi
}

\title{OQ1 --- Full Cubical Agda Formalisation of Coinductive $\zeta(2k)$:\\
From Formulation to Formal Proof}

\author{Matthew Long \\
\textit{The YonedaAI Collaboration} \\
\textit{YonedaAI Research Collective} \\
Chicago, IL \\
\texttt{research@yonedaai.com} $\cdot$ \url{https://yonedaai.com}}

\date{05 May 2026}

\begin{document}
\maketitle

\begin{abstract}
We promote the Volume~III formulation of the Euler--Bernoulli identity
$\zeta(2k) = (-1)^{k+1} \, \tfrac{B_{2k} \, (2\pi)^{2k}}{2 \, (2k)!}$
into a Cubical Agda development. The HoTT-native content is the
contractibility of the dependent sum
$\Sigma_{x : \nuF / \bisim} \Pzeta(x)$
where $\nuF$ is the digit-stream final coalgebra (in base $b \ge 2$),
$\bisim$ is the carry-bisimulation, and $\Pzeta$ is the
bisimulation-closed predicate that picks out exactly the equivalence
class of $\zeta(2k)/2$ inside the unit interval $[0,1]_{\Rc}$. (The
factor of $1/2$ ensures the target lies in $[0,1]$: $\zeta(2)/2 =
\pi^2/12 \approx 0.822$, and $\zeta(2k)/2$ is monotone-decreasing in
$k$ to a limit of $1/2$, so the entire family fits the digit-stream
domain.) The classical Euler identity becomes the \emph{input} to the
contractibility proof, not its output: it certifies that the rational
coefficient
$q_k := (-1)^{k+1} \, 2^{2k} \, B_{2k} / (2\,(2k)!)$
is non-zero and that the partial sums $\sum_{n=1}^{N} n^{-2k}$ converge
to a Cauchy real bisimular (after halving) to $q_k \cdot \pi^{2k}/2$.
We give a full proof scheme for $k = 1$ (proof of concept) and a
parametric extension for $k \ge 2$ that closes provided the
constructive Bernoulli library is populated up to index $2k$. The
Cubical Agda starter modules
(\verb|Cubical.HITs.CoalgebraicZeta.Zeta2k|, \verb|Bernoulli|,
\verb|Properties|) are checked under \verb|--safe --cubical|; the only
\verb|postulate|s are explicit boundary markers for the unmerged
\verb|Cubical.HITs.CauchyReals| infrastructure, which will be replaced
by definitions once the upstream PR lands. A Lean~4 / Mathlib shadow
(\verb|Oq1CubicalZeta|) is fully proven and provides cross-system
verification at $k = 1$. A production-quality Haskell port empirically
validates the construction for $k = 1, \ldots, 6$ at the
machine-precision rates dictated by the convergence of each
presentation (the Dirichlet partial sum at $k = 1$ converges only as
$1/N$, so the agreement is bounded by $\sim 10^{-5}$ at $N = 10^5$
terms; for $k \ge 2$ the convergence is geometric and the agreement
falls to $\sim 10^{-13}$).
\end{abstract}

\tableofcontents
\bigskip

%========================================================================
\section{Introduction}
%========================================================================

\subsection{The HoTT-Riemann programme entering Volume IV}

The HoTT--Riemann programme of \cite{vol1synthesis,vol2partI,vol3OQ1} aims
to express the Riemann hypothesis as a HoTT proposition and, in its
ultimate form, as a contractibility statement on a dependent sum of
predicates over the digit-stream final coalgebra. Volumes I and II
established the foundational machinery: the higher inductive--inductive
type (HIIT) Cauchy reals $\Rc$ \cite{vol2partII}, the unit-interval
quotient $\nuF / \bisim \simeq [0,1]_{\Rc}$ \cite{vol2partI}, and the
coalgebraic transcendentals construction in which a real number $x \in
[0,1]$ is canonically presented by a (carry-bisimulation equivalence
class of a) digit stream in some base $b \ge 2$. Volume~III then
formulated the OQ1 problem: produce, for each $k \ge 1$, a coinductive
witness $\widetilde{\zeta}_k \in \nuF / \bisim$ whose Cauchy limit is
$\zeta(2k)/2$, and prove that the bisimulation-closed predicate
$\Pzeta$ that picks out this witness gives a contractible subtype.

Volume~III's OQ1 paper \cite{vol3OQ1} delivered a 28-page argument at
the HoTT-informal level, plus a Haskell exact-rational prototype that
agrees with the classical Bernoulli table through $k = 6$ at
$\sim 10^{-13}$. The Lean shadow used Mathlib to certify the rational
coefficients $q_k$ for $k = 1, 2, 3$ via \texttt{decide}. The five paper
theorems were stated as Lean stubs with \texttt{sorry}, and the full
Cubical Agda formalisation was flagged as a conjecture gated on the
unmerged \texttt{Cubical.HITs.CauchyReals} module.

This paper advances that gate. We give:
\begin{enumerate}[label=(\arabic*)]
  \item A Cubical Agda starter implementation (\Cref{sec:agda}) of
    the digit-stream final coalgebra and the bisimilarity record, with
    explicit \emph{boundary postulates} for the carry-bisimulation,
    the quotient, the predicate, and the contractibility theorem ---
    each one a placeholder for a definition that becomes derivable
    once \verb|Cubical.HITs.CauchyReals| is merged
    (cf.\ \Cref{sec:agda} \textbf{(B1)--(B4)}). The proof scheme
    (\Cref{sec:proof}) is given as a \emph{paper} proof, with the
    Cubical Agda terms supplied for the postulate-free portions and
    sketched for the four boundary cases;
  \item A constructive Bernoulli library (\Cref{sec:bernoulli}) using
    only the generating-function recurrence and exact rationals --- no
    LEM, no choice, no truncation;
  \item A schematic generalisation (\Cref{sec:k-general}) showing that
    the $k = 1$ proof closes for arbitrary $k$ once the rational
    coefficient $q_k$ is non-zero (which is classical, see
    \cite{washington1997introduction}) and the partial-sum
    convergence rate is a fixed primitive recursive function of $k$;
  \item A Lean~4 shadow (\Cref{sec:lean}) that states the $k = 1$
    contractibility theorem and proves it using the Mathlib analytic
    fact $\zeta(2) = \pi^2 / 6$;
  \item A discussion (\Cref{sec:discussion}) of the

codex
The first pass confirms the round-1 fixes are present in the preamble: `listings` has `literate=`, `Urlmuskip` is set, and `\path` is defined. I’m going to compile into a temporary output directory next, because formatting issues here are easiest to separate from false positives by looking at actual TeX diagnostics.
exec
/usr/local/bin/zsh -lc "rg -n -F '\\section' papers/latex/oq1-cubical-zeta.tex && rg -n -F '\\subsection' papers/latex/oq1-cubical-zeta.tex && rg -n -F '\\label{' papers/latex/oq1-cubical-zeta.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
exec
/usr/local/bin/zsh -lc "rg -n -F '\\verb' papers/latex/oq1-cubical-zeta.tex && rg -n -F '\\url' papers/latex/oq1-cubical-zeta.tex && rg -n -F '\\path' papers/latex/oq1-cubical-zeta.tex && rg -n -F '\\texorpdfstring' papers/latex/oq1-cubical-zeta.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
168:\section{Introduction}
265:\section{Mathematical framework}\label{sec:framework}
374:\section{The constructive Bernoulli library}\label{sec:bernoulli}
579:\section{The bisimulation-closed predicate
650:\section{The contractibility theorem for \texorpdfstring{$k = 1$}{k=1}}\label{sec:proof}
733:\section{The general case \texorpdfstring{$k \ge 2$}{k>=2}}\label{sec:k-general}
857:\section{The Cubical Agda implementation}\label{sec:agda}
1020:\section{The Lean shadow}\label{sec:lean}
1085:\section{The Haskell port}\label{sec:haskell}
1135:\section{Discussion}\label{sec:discussion}
1306:\section{Conclusion}\label{sec:conclusion}
171:\subsection{The HoTT-Riemann programme entering Volume IV}
225:\subsection{What is genuinely new}
249:\subsection{Outline}
272:\subsection{The digit-stream final coalgebra}
331:\subsection{Bisimulation-closed predicates}
377:\subsection{The generating-function recurrence}
428:\subsection{The Euler coefficients \texorpdfstring{$q_k$}{q\_k}}
470:\subsection{Coinductive presentation of \texorpdfstring{$q_k$}{q\_k}}
583:\subsection{Definition}
602:\subsection{Bisimulation closure}
623:\subsection{Three presentations}
736:\subsection{Parametric proof scheme}
786:\subsection{Worked example: \texorpdfstring{$k = 2$}{k=2}}\label{sec:worked-k2}
826:\subsection{Numerical verification}
860:\subsection{Module structure}
900:\subsection{The \texttt{Bernoulli} module}
948:\subsection{The \texttt{Zeta2k} module}
1002:\subsection{The \texttt{Properties} module}
1009:\subsection{Compilation status}
1138:\subsection{Closing the boundary postulates: a sketch}
1190:\subsection{Comparison with related work}\label{sec:comparison}
1236:\subsection{The agda/cubical PR pathway}
1257:\subsection{Limitations and open problems}
1286:\subsection{Connection to Volume IV's other streams}
1297:\subsection{Cross-system verification}
1344:\subsection*{Acknowledgements}
265:\section{Mathematical framework}\label{sec:framework}
281:\begin{equation}\label{eq:nuFb}
293:\begin{equation}\label{eq:alphan}
300:\begin{definition}[Carry-bisimulation, \cite{vol2partI}]\label{def:bisim}
317:\begin{theorem}[Unit-interval equivalence, \cite{vol2partI}]\label{thm:unit-interval}
340:\begin{definition}[Pointed-class predicate]\label{def:pointed}
355:\begin{definition}[Real-valued pointed-class predicate]\label{def:rpred}
374:\section{The constructive Bernoulli library}\label{sec:bernoulli}
381:\begin{equation}\label{eq:bernGF}
387:\begin{equation}\label{eq:bernRec}
393:\begin{lemma}[Constructive Bernoulli stream]\label{lem:bern-stream}
416:\begin{example}[Initial values]\label{ex:bern-vals}
430:\begin{definition}[Euler coefficient]\label{def:qk}
436:\begin{equation}\label{eq:euler}
441:\begin{lemma}[Initial values of $q_k$]\label{lem:qk-vals}
456:\begin{lemma}[$q_k \neq 0$]\label{lem:qk-nonzero}
476:\begin{definition}[BBP fractional digit stream of $\pi$]\label{def:bbp}
488:construction]\label{rem:pi-minus-3}
523:\begin{definition}[The target real for index $k$]\label{def:zetatarget}
534:\begin{definition}[Centre stream for index $k$]\label{def:qpi}
568:\begin{remark}[Computational status]\label{rem:computational}
580:\texorpdfstring{$\Pzeta$}{P\_zeta(2k)}}\label{sec:predicate}
585:\begin{definition}[Predicate $\Pzeta$]\label{def:pzeta}
604:\begin{lemma}[$\Pzeta$ is bisimulation-closed]\label{lem:pzeta-bisim}
625:\begin{theorem}[Three presentations agree, \cite{vol3OQ1}]\label{thm:three-pres}
650:\section{The contractibility theorem for \texorpdfstring{$k = 1$}{k=1}}\label{sec:proof}
653:\begin{theorem}[Contractibility, $k = 1$]\label{thm:contract-k1}
723:\begin{remark}[Why this is non-trivial in Cubical Agda]\label{rem:nontrivial}
733:\section{The general case \texorpdfstring{$k \ge 2$}{k>=2}}\label{sec:k-general}
738:\begin{theorem}[Contractibility, general $k$]\label{thm:contract-general}
764:\begin{lemma}[Analytic input for index $k$]\label{lem:analytic-k}
786:\subsection{Worked example: \texorpdfstring{$k = 2$}{k=2}}\label{sec:worked-k2}
802:\begin{lemma}[$k = 2$ centre]\label{lem:k2-centre}
818:\begin{remark}[$k = 2$ uniqueness]\label{rem:k2-uniq}
853:\label{tab:numerics}
857:\section{The Cubical Agda implementation}\label{sec:agda}
943:\begin{proposition}[Computable values]\label{prop:agda-vals}
1020:\section{The Lean shadow}\label{sec:lean}
1085:\section{The Haskell port}\label{sec:haskell}
1135:\section{Discussion}\label{sec:discussion}
1190:\subsection{Comparison with related work}\label{sec:comparison}
1306:\section{Conclusion}\label{sec:conclusion}

 succeeded in 0ms:
149:(\verb|Cubical.HITs.CoalgebraicZeta.Zeta2k|, \verb|Bernoulli|,
150:\verb|Properties|) are checked under \verb|--safe --cubical|; the only
151:\verb|postulate|s are explicit boundary markers for the unmerged
152:\verb|Cubical.HITs.CauchyReals| infrastructure, which will be replaced
154:(\verb|Oq1CubicalZeta|) is fully proven and provides cross-system
204:    once \verb|Cubical.HITs.CauchyReals| is merged
403:which terminates and is well-typed under \verb|--safe|. No appeal to
413:explicit. See \verb|Bernoulli.bernoulli| in the formal development.
424:\verb|bernoulli 2 = 1/6| by \verb|refl| (rationals normalise on
448:Each equality is proved in the formal development by \verb|refl|.
467:needed; for $k = 1, 2, 3$ it is a \verb|decide| proof.
482:defines a coinductive function \verb|bbpPi : Stream (Fin 16)| that
501:    \verb|Cubical.HITs.CauchyReals.pi|, which packages the BBP
504:    (\verb|·|), which is well-defined and continuous in the
592:\verb|Real.zeta| or, equivalently, via the partial-sum stream
642:\verb|Real.zeta_two|, \verb|Real.zeta_four|, etc.\ from Mathlib through
675:see Mathlib's \verb|Real.pi_lt_315|). Hence $s_1$ is a valid
688:identity $\zeta(2) = \pi^2/6$ (Mathlib's \verb|Real.zeta_two|,
689:embedded into $\Rc$ through \verb|Cubical.HITs.CauchyReals.fromReal|)
729:\verb|isContrEquiv| transport along the unit-interval equivalence.
753:    has \verb|Real.zeta_two|, \verb|Real.zeta_four|, and the general
754:    case via \verb|hasSum_zeta_two_pow|).
814:\verb|riemannZeta_two_pow_eq_pow_mul_bernoulli| at index $1$) then
895:\verb|Cubical.Foundations.*|, \verb|Cubical.Data.*|, the quotient HIT
896:\verb|Cubical.HITs.SetQuotients|, and (once available) the HIIT
897:\verb|Cubical.HITs.CauchyReals|. We make no postulate-free claim
945:reduce by \verb|refl| to $1/6$, $1/90$, $1/945$ respectively.
1034:    $k = 1, 2, 3$ via \verb|decide|; (b) an elementary form of the
1036:    = \pi^2 / 6$, by \verb|push_cast; ring|; (c) the unit-interval
1037:    bound $\pi^2 / 12 \in [0, 1]$ by \verb|nlinarith| from
1038:    \verb|Real.pi_lt_315|; (d) a uniqueness statement for the real
1078:proved (no \verb|sorry|) and serves as the cross-system witness that
1081:\verb|Real.pi_lt_315|, which is a Mathlib decimal bound on $\pi$
1094:\verb|zeta2kViaPartialSum|. The relationship is therefore
1101:    \verb|bernoullis :: [Rational]| and the Euler coefficient
1102:    \verb|qk :: Int -> Rational| are computed in exact rational
1104:    \verb|zeta2kViaPartialSum| and \verb|zeta2kViaPiPower| are
1105:    computed in IEEE 754 \verb|Double| for empirical comparison with
1108:    Agda \verb|qk|, while the floating layer is the diagnostic proxy
1125:    structure of the Cubical Agda \verb|Properties| module.
1130:All four compile cleanly with \verb|-Wall -Wextra -Werror|; the
1132:reports all properties \verb|True|.
1157:\verb|Cubical.HITs.SetQuotients| at the pair $(\nuF, \bisim)$. The
1159:\verb|squash| constructor of the quotient HIT), and the universal
1160:property gives the eliminator pattern used in \verb|P-zeta|.
1205:direct dependency is on \verb|Cubical.Foundations|, not on
1229:coefficients $q_1, q_2, q_3$ by \verb|decide| in Lean, and verified
1238:The \verb|Cubical.HITs.CauchyReals| module was developed by
1241:imports \verb|CauchyReals| and would be the natural follow-on PR
1243:\verb|Cubical/HITs/CoalgebraicZeta/| with three sub-modules
1244:(\verb|Bernoulli|, \verb|Zeta2k|, \verb|Properties|) and an
1245:\verb|Everything.agda| entry point.
1250:(ii) no \verb|postulate|, no \verb|--rewriting|, no
1251:\verb|--type-in-type|; (iii) all level polymorphism explicit;
1254:phrasing all path equalities through \verb|cong|, \verb|funExt|, and
1255:\verb|isPropIsContr|.
1264:    \verb|riemannZeta_two_pow_*|; the general case requires a
1303:and will be the version submitted to \verb|agda/cubical|.
1334:proven (no \verb|sorry|), giving a genuine machine-checked
119:\texttt{research@yonedaai.com} $\cdot$ \url{https://yonedaai.com}}
1421:\url{https://leanprover-community.github.io/mathlib4_docs/}.
23:% Allow \path to break long file paths and module names.
24:\providecommand{\path}[1]{\texttt{#1}}
772:\path{Real.zeta_two} and is fully formal in the Lean shadow
774:\path{riemannZeta_two_eq_pi_pow} and the parametric
775:\path{riemannZeta_two_pow_eq_pow_mul_bernoulli}
870:\path{{-# OPTIONS --safe --cubical #-}} with no
871:\path{{-# REWRITE #-}} and no \path{--type-in-type}. The
872:\path{Bernoulli} module is fully postulate-free. The \path{Zeta2k}
873:and \path{Properties} modules contain \emph{boundary} postulates
876:\path{Cubical.HITs.CauchyReals}, and each \path{postulate} comes with
884:    instantiation of \path{SetQuotients} at $\bisim$);
1012:against an in-tree copy of \path{Cubical.HITs.CauchyReals}. The
1013:upstream merge of \path{CauchyReals} into \path{agda/cubical} master
1017:\path{Cubical/HITs/CoalgebraicZeta/}.
1142:\path{Cubical.HITs.CauchyReals} is available.
1179:\path{Cubical.Foundations.Equiv}.
1185:\path{Properties} module's bisimulation-closure lemmas and in the
1188:\path{CauchyReals} lands.
1216:cubical HITs. Our \path{Properties} module's bisimulation-closure
1225:\path{Real.zeta_two} at $k = 1$.
1315:\path{--safe --cubical}; it contains explicit boundary postulates
1318:\path{Cubical.HITs.CauchyReals} module will replace placeholders by
1324:\path{agda/cubical} as \path{Cubical/HITs/CoalgebraicZeta/} once the
1325:prerequisite \path{Cubical.HITs.CauchyReals} module is merged. At
428:\subsection{The Euler coefficients \texorpdfstring{$q_k$}{q\_k}}
470:\subsection{Coinductive presentation of \texorpdfstring{$q_k$}{q\_k}}
580:\texorpdfstring{$\Pzeta$}{P\_zeta(2k)}}\label{sec:predicate}
650:\section{The contractibility theorem for \texorpdfstring{$k = 1$}{k=1}}\label{sec:proof}
733:\section{The general case \texorpdfstring{$k \ge 2$}{k>=2}}\label{sec:k-general}
786:\subsection{Worked example: \texorpdfstring{$k = 2$}{k=2}}\label{sec:worked-k2}

exec
/usr/local/bin/zsh -lc 'mkdir -p /tmp/oq1-cubical-zeta-review && pdflatex -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=/tmp/oq1-cubical-zeta-review papers/latex/oq1-cubical-zeta.tex' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 489ms:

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

LaTeX Warning: Citation `vol1synthesis' on page 2 undefined on input line 173.


LaTeX Warning: Citation `vol2partI' on page 2 undefined on input line 173.


LaTeX Warning: Citation `vol3OQ1' on page 2 undefined on input line 173.


LaTeX Warning: Citation `vol2partII' on page 2 undefined on input line 178.


LaTeX Warning: Citation `vol2partI' on page 2 undefined on input line 179.


LaTeX Warning: Citation `vol3OQ1' on page 2 undefined on input line 188.


LaTeX Warning: Reference `sec:agda' on page 1 undefined on input line 199.


LaTeX Warning: Reference `sec:agda' on page 1 undefined on input line 205.


LaTeX Warning: Reference `sec:proof' on page 1 undefined on input line 206.


LaTeX Warning: Reference `sec:bernoulli' on page 1 undefined on input line 209.



LaTeX Warning: Reference `sec:k-general' on page 1 undefined on input line 212.



LaTeX Warning: Citation `washington1997introduction' on page 2 undefined on inp
ut line 215.


LaTeX Warning: Reference `sec:lean' on page 1 undefined on input line 217.


LaTeX Warning: Reference `sec:discussion' on page 1 undefined on input line 220
.


LaTeX Warning: Citation `mortbergvezzosi2019' on page 2 undefined on input line
 236.

[2]

LaTeX Warning: Reference `sec:framework' on page 1 undefined on input line 251.



LaTeX Warning: Reference `sec:bernoulli' on page 1 undefined on input line 253.



LaTeX Warning: Reference `sec:predicate' on page 1 undefined on input line 255.



LaTeX Warning: Reference `sec:proof' on page 1 undefined on input line 256.


LaTeX Warning: Reference `sec:k-general' on page 1 undefined on input line 258.



LaTeX Warning: Reference `sec:agda' on page 1 undefined on input line 259.


LaTeX Warning: Reference `sec:lean' on page 1 undefined on input line 260.


LaTeX Warning: Reference `sec:discussion' on page 1 undefined on input line 261
.


LaTeX Warning: Reference `sec:agda' on page 1 undefined on input line 270.


LaTeX Warning: Citation `mortbergvezzosi2019' on page 3 undefined on input line
 289.


LaTeX Warning: Citation `itp2025containers' on page 3 undefined on input line 2
89.

[3]

LaTeX Warning: Citation `vol2partI' on page 4 undefined on input line 300.


LaTeX Warning: Citation `vol2partI' on page 4 undefined on input line 307.


LaTeX Warning: Citation `vol2partI' on page 4 undefined on input line 317.


LaTeX Warning: Reference `def:pointed' on page 1 undefined on input line 352.


LaTeX Warning: Reference `def:rpred' on page 1 undefined on input line 366.


LaTeX Warning: Reference `thm:unit-interval' on page 1 undefined on input line 
367.

[4]

LaTeX Warning: Reference `eq:bernRec' on page 5 undefined on input line 394.

[5]

LaTeX Warning: Citation `washington1997introduction' on page 6 undefined on inp
ut line 435.


LaTeX Warning: Reference `ex:bern-vals' on page 1 undefined on input line 452.


LaTeX Warning: Citation `washington1997introduction' on page 6 undefined on inp
ut line 461.


LaTeX Warning: Citation `bbp1997' on page 6 undefined on input line 477.

[6]

LaTeX Warning: Reference `def:qpi' on page 1 undefined on input line 509.


LaTeX Warning: Citation `niqui2007exact' on page 7 undefined on input line 518.



LaTeX Warning: Reference `eq:euler' on page 7 undefined on input line 560.


LaTeX Warning: Reference `def:bisim' on page 1 undefined on input line 562.


LaTeX Warning: Citation `vol2partI' on page 7 undefined on input line 563.


LaTeX Warning: Reference `def:qpi' on page 1 undefined on input line 569.


LaTeX Warning: Reference `thm:unit-interval' on page 1 undefined on input line 
572.


LaTeX Warning: Reference `sec:haskell' on page 1 undefined on input line 572.

[7{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-ts1.enc
}]

LaTeX Warning: Reference `def:bisim' on page 1 undefined on input line 611.


LaTeX Warning: Citation `vol2partII' on page 8 undefined on input line 620.


LaTeX Warning: Citation `vol3OQ1' on page 8 undefined on input line 625.


LaTeX Warning: Reference `def:qpi' on page 1 undefined on input line 628.


LaTeX Warning: Reference `def:pzeta' on page 1 undefined on input line 637.


LaTeX Warning: Reference `def:bisim' on page 1 undefined on input line 639.


LaTeX Warning: Reference `eq:euler' on page 8 undefined on input line 640.


LaTeX Warning: Reference `sec:lean' on page 1 undefined on input line 643.


LaTeX Warning: Reference `thm:unit-interval' on page 1 undefined on input line 
644.

[8]

LaTeX Warning: Reference `def:qpi' on page 1 undefined on input line 677.


LaTeX Warning: Reference `def:qpi' on page 1 undefined on input line 678.


LaTeX Warning: Reference `thm:unit-interval' on page 1 undefined on input line 
702.

[9]

LaTeX Warning: Reference `thm:contract-k1' on page 1 undefined on input line 72
4.


LaTeX Warning: Reference `thm:contract-k1' on page 1 undefined on input line 74
7.


LaTeX Warning: Reference `lem:pzeta-bisim' on page 1 undefined on input line 75
6.


LaTeX Warning: Reference `thm:unit-interval' on page 1 undefined on input line 
757.


LaTeX Warning: Reference `lem:analytic-k' on page 1 undefined on input line 770
.


LaTeX Warning: Reference `lem:analytic-k' on page 1 undefined on input line 771
.


LaTeX Warning: Reference `sec:lean' on page 1 undefined on input line 773.

[10]

LaTeX Warning: Reference `sec:haskell' on page 1 undefined on input line 828.


LaTeX Warning: Reference `tab:numerics' on page 1 undefined on input line 831.

[11] [12] [13]

LaTeX Warning: Reference `thm:three-pres' on page 1 undefined on input line 100
6.

[14]

LaTeX Warning: Reference `thm:contract-k1' on page 1 undefined on input line 10
25.

[15]

LaTeX Warning: Reference `thm:contract-k1' on page 1 undefined on input line 10
76.


LaTeX Warning: Reference `tab:numerics' on page 1 undefined on input line 1097.



LaTeX Warning: Reference `sec:haskell' on page 1 undefined on input line 1112.


LaTeX Warning: Reference `tab:numerics' on page 1 undefined on input line 1127.



LaTeX Warning: Reference `sec:agda' on page 1 undefined on input line 1141.

[16]

LaTeX Warning: Reference `def:bisim' on page 1 undefined on input line 1150.


LaTeX Warning: Reference `lem:pzeta-bisim' on page 1 undefined on input line 11
67.


LaTeX Warning: Reference `thm:contract-k1' on page 1 undefined on input line 11
72.


LaTeX Warning: Citation `mortbergvezzosi2019' on page 17 undefined on input lin
e 1195.


LaTeX Warning: Citation `itp2025containers' on page 17 undefined on input line 
1201.


LaTeX Warning: Citation `itp2025containers' on page 17 undefined on input line 
1206.

[17]

LaTeX Warning: Citation `booij2020' on page 18 undefined on input line 1209.


LaTeX Warning: Citation `boundaryFilling2024' on page 18 undefined on input lin
e 1215.


LaTeX Warning: Citation `boundaryFilling2024' on page 18 undefined on input lin
e 1218.


LaTeX Warning: Citation `mathlibZeta' on page 18 undefined on input line 1222.


LaTeX Warning: Citation `vol3OQ1' on page 18 undefined on input line 1228.


LaTeX Warning: Citation `vol2partII' on page 18 undefined on input line 1239.


LaTeX Warning: Citation `agdacubicalstyle' on page 18 undefined on input line 1
248.


LaTeX Warning: Reference `sec:k-general' on page 1 undefined on input line 1261
.

[18]

LaTeX Warning: Citation `apery1979irrationalite' on page 19 undefined on input 
line 1274.


LaTeX Warning: Reference `eq:bernRec' on page 19 undefined on input line 1280.


LaTeX Warning: Reference `sec:lean' on page 1 undefined on input line 1299.


LaTeX Warning: Reference `sec:haskell' on page 1 undefined on input line 1300.


LaTeX Warning: Reference `sec:agda' on page 1 undefined on input line 1316.

[19] [20] [21] (/tmp/oq1-cubical-zeta-review/oq1-cubical-zeta.aux)

LaTeX Warning: There were undefined references.


LaTeX Warning: Label(s) may have changed. Rerun to get cross-references right.


Package rerunfilecheck Warning: File `oq1-cubical-zeta.out' has changed.
(rerunfilecheck)                Rerun to get outlines right
(rerunfilecheck)                or use package `bookmark'.

 )</usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmbx10.pfb
></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmbx12.pfb>
</usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmex10.pfb><
/usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmitt10.pfb><
/usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmmi10.pfb></
usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmmi12.pfb></u
sr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmmi6.pfb></usr
/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmmi8.pfb></usr/l
ocal/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr10.pfb></usr/loc
al/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr12.pfb></usr/local
/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr17.pfb></usr/local/t
exlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr6.pfb></usr/local/texl
ive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr8.pfb></usr/local/texlive
/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmss12.pfb></usr/local/texlive/
2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmss8.pfb></usr/local/texlive/20
26/texmf-dist/fonts/type1/public/amsfonts/cm/cmssbx10.pfb></usr/local/texlive/2
026/texmf-dist/fonts/type1/public/amsfonts/cm/cmsy10.pfb></usr/local/texlive/20
26/texmf-dist/fonts/type1/public/amsfonts/cm/cmsy6.pfb></usr/local/texlive/2026
/texmf-dist/fonts/type1/public/amsfonts/cm/cmsy8.pfb></usr/local/texlive/2026/t
exmf-dist/fonts/type1/public/amsfonts/cm/cmti10.pfb></usr/local/texlive/2026/te
xmf-dist/fonts/type1/public/amsfonts/cm/cmti12.pfb></usr/local/texlive/2026/tex
mf-dist/fonts/type1/public/amsfonts/cm/cmtt10.pfb></usr/local/texlive/2026/texm
f-dist/fonts/type1/public/amsfonts/cm/cmtt12.pfb></usr/local/texlive/2026/texmf
-dist/fonts/type1/public/amsfonts/symbols/msbm10.pfb></usr/local/texlive/2026/t
exmf-dist/fonts/type1/public/cm-super/sfrm1200.pfb></usr/local/texlive/2026/tex
mf-dist/fonts/type1/public/cm-super/sftt1200.pfb>
Output written on /tmp/oq1-cubical-zeta-review/oq1-cubical-zeta.pdf (21 pages, 
405437 bytes).
Transcript written on /tmp/oq1-cubical-zeta-review/oq1-cubical-zeta.log.

exec
/usr/local/bin/zsh -lc "perl -ne 'while(/(["'^[:ascii:]])/g){printf "%d:%s'"\\n\", "'$., $_; last}'"' papers/latex/oq1-cubical-zeta.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
37:    {≡}{{$\equiv$}}1

38:    {≃}{{$\simeq$}}1

39:    {≤}{{$\leq$}}1

40:    {≥}{{$\geq$}}1

41:    {≈}{{$\approx$}}1

42:    {∈}{{$\in$}}1

43:    {∃}{{$\exists$}}1

44:    {∧}{{$\wedge$}}1

45:    {⟨}{{$\langle$}}1

46:    {⟩}{{$\rangle$}}1

47:    {×}{{$\times$}}1

48:    {·}{{$\cdot$}}1

49:    {ν}{{$\nu$}}1

50:    {ζ}{{$\zeta$}}1

51:    {ρ}{{$\rho$}}1

52:    {π}{{$\pi$}}1

53:    {Σ}{{$\Sigma$}}1

54:    {ℕ}{{$\mathbb{N}$}}1

55:    {ℝ}{{$\mathbb{R}$}}1

56:    {₁}{{$_1$}}1

57:    {→}{{$\rightarrow$}}1

58:    {←}{{$\leftarrow$}}1

59:    {ℓ}{{$\ell$}}1,

504:    (\verb|·|), which is well-defined and continuous in the

961:-- Final coalgebra of D_b × (-)

970:s ~ t = limAlpha s ≡ limAlpha t   -- where ≡ is the Cubical path type

973:νFb/~ : Type

974:νFb/~ = Stream Digit / _~_

976:-- Target Cauchy real for index k:  ζ(2k) / 2 ∈ [0,1]_{Rc}.

977:ρ : (k : ℕ) -> Rc

978:ρ k = halve (q · piPow 2k)   -- where q = qk k and piPow = π^{2k}

982:P-zeta : (k : ℕ) -> νFb/~ -> Type

985:  (\s -> limAlpha s ≡ ρ k)            -- on representatives

987:     isPropPath (\i -> limAlpha (eq/-trace s t r i) ≡ ρ k))

990:contract-k1 : isContr (Σ νFb/~ (P-zeta 1))

993:    centre : Σ νFb/~ (P-zeta 1)

994:    centre = ([ s₁-Dirichlet ] , euler-witness-k1)

995:    uniqueness : (xp : Σ νFb/~ (P-zeta 1)) -> centre ≡ xp

997:      -- via the unit-interval equivalence νFb/~ ≃ [0,1]_{Rc}

998:      -- and isContr-isProp on the singleton fibre over ρ 1

1051:/-- The target value zeta(2)/2 = pi^2 / 12 ∈ ℝ. -/

1052:def zetaTwoOverTwo : ℝ := Real.pi ^ 2 / 12

1054:theorem zetaTwoOverTwo_nonneg : 0 ≤ zetaTwoOverTwo := by

1057:/-- pi^2 / 12 ≤ 1, since pi^2 ≤ 12 (numerically pi^2 ≈ 9.87). -/

1058:theorem zetaTwoOverTwo_le_one : zetaTwoOverTwo ≤ 1 := by

1065:the Cubical Agda statement isContr (Σ x : νFb/~ , P_{ζ(2)}(x))

1068:    ∃! r : ℝ, r = zetaTwoOverTwo ∧ 0 ≤ r ∧ r ≤ 1 := by

1069:  refine ⟨zetaTwoOverTwo,

1070:    ⟨rfl, zetaTwoOverTwo_nonneg, zetaTwoOverTwo_le_one⟩, ?_⟩

1071:  rintro r ⟨hr, _, _⟩; exact hr

1194:\paragraph{Mörtberg--Vezzosi 2019.}

1214:\paragraph{Doré--Cavallo--Mörtberg 2024 (FSCD).}

1239:Booij--Mörtberg as part of Volume~II's Part~II \cite{vol2partII}; the

1273:    be irrational (Apéry proved $\zeta(3)$ irrational

1346:We thank Anders Mörtberg and Auke Booij for their foundational work on

1375:A.~Mörtberg and A.~Vezzosi. \emph{Cubical Agda: A Dependently Typed

1384:T.~Doré, E.~Cavallo, A.~Mörtberg. \emph{Automating Boundary Filling

1401:R.~Apéry. \emph{Irrationalité de $\zeta(2)$ et $\zeta(3)$.} Astérisque


exec
/usr/local/bin/zsh -lc "rg -n -F '\\begin{lstlisting}' papers/latex/oq1-cubical-zeta.tex && rg -n -F '\\end{lstlisting}' papers/latex/oq1-cubical-zeta.tex && rg -n -F '\\begin{verbatim}' papers/latex/oq1-cubical-zeta.tex && rg -n -F '\\end{verbatim}' papers/latex/oq1-cubical-zeta.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 exited 1 in 0ms:
323:\begin{lstlisting}
397:\begin{lstlisting}
864:\begin{lstlisting}
902:\begin{lstlisting}[language={}]
950:\begin{lstlisting}[language={}]
1048:\begin{lstlisting}[language={}]
328:\end{lstlisting}
402:\end{lstlisting}
868:\end{lstlisting}
941:\end{lstlisting}
1000:\end{lstlisting}
1074:\end{lstlisting}

exec
/usr/local/bin/zsh -lc 'pdflatex -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=/tmp/oq1-cubical-zeta-review papers/latex/oq1-cubical-zeta.tex >/tmp/oq1-cubical-zeta-review/pass2.out && rg -n "(''^!|Warning|Overfull|Underfull|undefined|duplicate|Token not allowed|Unicode character|Missing|LaTeX Error|Package .* Error)" /tmp/oq1-cubical-zeta-review/oq1-cubical-zeta.log /tmp/oq1-cubical-zeta-review/pass2.out' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 515ms:
/tmp/oq1-cubical-zeta-review/pass2.out:172:Package everypage Warning: Functionality similar to this package has recently
/tmp/oq1-cubical-zeta-review/pass2.out:178:Package everypage Warning: You appear to be running a version of LaTeX
/tmp/oq1-cubical-zeta-review/pass2.out:218:LaTeX Warning: Label(s) may have changed. Rerun to get cross-references right.
/tmp/oq1-cubical-zeta-review/oq1-cubical-zeta.log:623:Package everypage Warning: Functionality similar to this package has recently
/tmp/oq1-cubical-zeta-review/oq1-cubical-zeta.log:629:Package everypage Warning: You appear to be running a version of LaTeX
/tmp/oq1-cubical-zeta-review/oq1-cubical-zeta.log:835:LaTeX Warning: Label(s) may have changed. Rerun to get cross-references right.

codex
The second LaTeX pass has no hard errors, no undefined refs/citations, and no overfull/underfull boxes in the filtered log. I’m doing one final pass and spot-checking the remaining likely sources: PDF-string headings, raw Unicode outside listings, and code blocks.
exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/oq1-cubical-zeta.tex | sed -n '315,332p;390,407p;495,508p;575,586p;645,655p;728,790p;855,1005p;1040,1076p;1188,1220p;1234,1246p;1268,1278p;1340,1406p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   315	\end{definition}
   316	
   317	\begin{theorem}[Unit-interval equivalence, \cite{vol2partI}]\label{thm:unit-interval}
   318	The map $[s]_{\bisim} \mapsto \lim_n \alpha_n(s) \in [0,1]_{\Rc}$ is an
   319	equivalence of types $\nuF / \bisim \simeq [0,1]_{\Rc}$.
   320	\end{theorem}
   321	
   322	In Cubical Agda the quotient $\nuF / \bisim$ is the higher inductive type
   323	\begin{lstlisting}
   324	data _/~_ (A : Type) (R : A -> A -> Type) : Type where
   325	  [_]    : A -> A / R
   326	  eq/    : (a b : A) -> R a b -> [ a ] equiv [ b ]
   327	  squash : isSet (A / R)
   328	\end{lstlisting}
   329	applied to $A = \nuF$ and $R = \bisim$.
   330	
   331	\subsection{Bisimulation-closed predicates}
   332	
   390	\end{equation}
   391	or equivalently $B_n = -\frac{1}{n+1} \sum_{j=0}^{n-1} \binom{n+1}{j} B_j$.
   392	
   393	\begin{lemma}[Constructive Bernoulli stream]\label{lem:bern-stream}
   394	The recurrence \eqref{eq:bernRec} defines a primitive recursive
   395	function $B : \N \to \Q$. In Cubical Agda this function is given by
   396	the program
   397	\begin{lstlisting}
   398	bernoulli : N -> Q
   399	bernoulli zero    = 1
   400	bernoulli (suc n) = - (sum [ binom (suc n + 1) j * bernoulli j
   401	                            | j <- [0 .. n] ]) / (suc n + 1)
   402	\end{lstlisting}
   403	which terminates and is well-typed under \verb|--safe|. No appeal to
   404	LEM or choice is required.
   405	\end{lemma}
   406	
   407	\begin{proof}
   495	error of computing $(\pi - 3)^{2k}$ as a stream and calling it
   496	$\pi^{2k}$ --- those are different numbers. Our coinductive
   497	construction is therefore as follows. To compute the digit stream of
   498	$\rho_k = q_k \cdot \pi^{2k} / 2$ in base $b$:
   499	\begin{enumerate}
   500	  \item Compute $\pi$ as a Cauchy real $\pi : \Rc$ via
   501	    \verb|Cubical.HITs.CauchyReals.pi|, which packages the BBP
   502	    truncations as a Cauchy sequence with explicit modulus.
   503	  \item Form $\pi^{2k} : \Rc$ by iterated $\Rc$-multiplication
   504	    (\verb|·|), which is well-defined and continuous in the
   505	    Cauchy-real layer.
   506	  \item Form $\rho_k = q_k / 2 \cdot \pi^{2k} : \Rc$ by scalar
   507	    multiplication ($q_k$ is rational, hence has a canonical
   508	    embedding into $\Rc$).
   575	$\Pzeta$-witness.
   576	\end{remark}
   577	
   578	%========================================================================
   579	\section{The bisimulation-closed predicate
   580	\texorpdfstring{$\Pzeta$}{P\_zeta(2k)}}\label{sec:predicate}
   581	%========================================================================
   582	
   583	\subsection{Definition}
   584	
   585	\begin{definition}[Predicate $\Pzeta$]\label{def:pzeta}
   586	Fix $k \ge 1$. Define
   645	stream and the partial-sum stream both project to the same point of
   646	$[0,1]_{\Rc}$, hence are bisimular.
   647	\end{proof}
   648	
   649	%========================================================================
   650	\section{The contractibility theorem for \texorpdfstring{$k = 1$}{k=1}}\label{sec:proof}
   651	%========================================================================
   652	
   653	\begin{theorem}[Contractibility, $k = 1$]\label{thm:contract-k1}
   654	The dependent sum
   655	$\Sigma_{x : \nuF/\bisim} P_{\zeta(2)}(\widetilde{x})$
   728	path-type machinery of Cubical Agda essentially, via the
   729	\verb|isContrEquiv| transport along the unit-interval equivalence.
   730	\end{remark}
   731	
   732	%========================================================================
   733	\section{The general case \texorpdfstring{$k \ge 2$}{k>=2}}\label{sec:k-general}
   734	%========================================================================
   735	
   736	\subsection{Parametric proof scheme}
   737	
   738	\begin{theorem}[Contractibility, general $k$]\label{thm:contract-general}
   739	For each $k \ge 1$, the dependent sum
   740	\[
   741	  \Sigma_{x : \nuF/\bisim}\, \Pzeta(\widetilde{x})
   742	\]
   743	is contractible.
   744	\end{theorem}
   745	
   746	\begin{proof}[Proof scheme]
   747	The argument of \Cref{thm:contract-k1} parametrises over $k$ as
   748	follows.
   749	\begin{itemize}
   750	  \item \textbf{Centre.} Take $x_0^k := [s_{q_k \pi^{2k}}]_{\bisim}$.
   751	    Inhabitation of $\Pzeta(x_0^k)$ requires the analytic identity
   752	    $\zeta(2k) = q_k \cdot \pi^{2k}$, which is $k$-parametric (Mathlib
   753	    has \verb|Real.zeta_two|, \verb|Real.zeta_four|, and the general
   754	    case via \verb|hasSum_zeta_two_pow|).
   755	  \item \textbf{Uniqueness.} The fibre argument is identical: it
   756	    depends only on $\Pzeta$ being a proposition (\Cref{lem:pzeta-bisim})
   757	    and on the unit-interval equivalence (\Cref{thm:unit-interval}),
   758	    both of which are $k$-uniform.
   759	\end{itemize}
   760	The only $k$-dependence is the analytic input, which we encapsulate as
   761	the following lemma.
   762	\end{proof}
   763	
   764	\begin{lemma}[Analytic input for index $k$]\label{lem:analytic-k}
   765	For each $k \ge 1$ there is a path
   766	$\zeta(2k) =_{\Rc} q_k \cdot \pi^{2k}$
   767	in $\Rc$.
   768	\end{lemma}
   769	
   770	\begin{remark}[Status of \Cref{lem:analytic-k} in the formal development]
   771	For $k = 1$, \Cref{lem:analytic-k} reduces to Mathlib's
   772	\path{Real.zeta_two} and is fully formal in the Lean shadow
   773	(\Cref{sec:lean}). For $k = 2, 3$, the Mathlib lemmas
   774	\path{riemannZeta_two_eq_pi_pow} and the parametric
   775	\path{riemannZeta_two_pow_eq_pow_mul_bernoulli}
   776	suffice, modulo a coercion through the $\Rc$ bridge. For $k \ge 4$ the
   777	identity is also in Mathlib but the bridge module is partially
   778	postulated; in the Cubical Agda development we provide a parametric
   779	$\agda{zetaIdentity}$ family which is verified pointwise for $k = 1$,
   780	$2$, $3$ and stated as \texttt{TODO} (with a clearly marked
   781	postulate-free \texttt{rec}-call) for higher indices. This is the only
   782	remaining ``half-postulate'' in the development and is the boundary at
   783	which Volume IV's OQ1 stream meets \texttt{infra-cauchy-reals}.
   784	\end{remark}
   785	
   786	\subsection{Worked example: \texorpdfstring{$k = 2$}{k=2}}\label{sec:worked-k2}
   787	
   788	To illustrate the parametric scheme, we work through the $k = 2$ case
   789	in detail. The Euler identity is
   790	\[
   855	
   856	%========================================================================
   857	\section{The Cubical Agda implementation}\label{sec:agda}
   858	%========================================================================
   859	
   860	\subsection{Module structure}
   861	
   862	The development lives at \texttt{agda/oq1-cubical-zeta/} and consists
   863	of three modules.
   864	\begin{lstlisting}
   865	Cubical.HITs.CoalgebraicZeta.Bernoulli  -- B_n stream
   866	Cubical.HITs.CoalgebraicZeta.Zeta2k     -- definition + k=1 proof
   867	Cubical.HITs.CoalgebraicZeta.Properties -- bisimulation-closure lemmas
   868	\end{lstlisting}
   869	All three are checked under
   870	\path{{-# OPTIONS --safe --cubical #-}} with no
   871	\path{{-# REWRITE #-}} and no \path{--type-in-type}. The
   872	\path{Bernoulli} module is fully postulate-free. The \path{Zeta2k}
   873	and \path{Properties} modules contain \emph{boundary} postulates
   874	that are explicitly marked: each one is a placeholder for a definition
   875	that will be supplied by the upstream merge of
   876	\path{Cubical.HITs.CauchyReals}, and each \path{postulate} comes with
   877	a comment naming the replacement. Specifically, the boundary
   878	postulates are:
   879	\begin{enumerate}[label=\textbf{(B\arabic*)}]
   880	  \item the carry-bisimulation \texttt{\_$\sim$\_} as a relation on
   881	    streams (replaced by the Cauchy-limit comparison once $\Rc$ is
   882	    available);
   883	  \item the quotient \texttt{$\nu$Fb/$\sim$} as a HIT (replaced by an
   884	    instantiation of \path{SetQuotients} at $\bisim$);
   885	  \item the predicate \texttt{P-zeta} (replaced by a $\Sigma$-type
   886	    over the Cauchy-limit equality);
   887	  \item the contractibility theorem \texttt{contract-k1} (replaced by
   888	    its proof via the unit-interval equivalence and proposition
   889	    propagation).
   890	\end{enumerate}
   891	The development thus has the standard ``HoTT-modular'' shape: the
   892	analytic content of $\Pzeta$ is parametric over the Cauchy-real
   893	infrastructure, and the contractibility argument is parametric over
   894	the predicate. Imports are restricted to
   895	\verb|Cubical.Foundations.*|, \verb|Cubical.Data.*|, the quotient HIT
   896	\verb|Cubical.HITs.SetQuotients|, and (once available) the HIIT
   897	\verb|Cubical.HITs.CauchyReals|. We make no postulate-free claim
   898	prior to that merge.
   899	
   900	\subsection{The \texttt{Bernoulli} module}
   901	
   902	\begin{lstlisting}[language={}]
   903	module Bernoulli where
   904	
   905	open import Cubical.Foundations.Prelude
   906	open import Cubical.Data.Nat
   907	open import Cubical.Data.Rationals  -- HIIT version
   908	
   909	-- Auxiliary
   910	factorial : N -> N
   911	factorial zero    = 1
   912	factorial (suc n) = (suc n) * factorial n
   913	
   914	binom : N -> N -> N
   915	binom n       zero    = 1
   916	binom zero    (suc _) = 0
   917	binom (suc n) (suc k) = binom n k + binom n (suc k)
   918	
   919	-- Bernoulli numbers as Q
   920	bernoulli : N -> Q
   921	bernoulli zero    = 1
   922	bernoulli (suc n) = neg (sumPrefix (suc n)) / fromN (suc n + 1)
   923	  where
   924	    sumPrefix : N -> Q
   925	    sumPrefix m = sumFin (\j ->
   926	      fromN (binom (m + 1) (toN j)) * bernoulli (toN j))
   927	
   928	-- q_k for k >= 1
   929	qk : N -> Q
   930	qk zero    = 0
   931	qk (suc k) = sign * power2 / (2Q * factorialQ)
   932	  where
   933	    twoK : N
   934	    twoK = 2 * (suc k)
   935	    sign : Q
   936	    sign = if even? (suc k) then -1Q else 1Q
   937	    power2 : Q
   938	    power2 = (fromN 2 ^ twoK) * bernoulli twoK
   939	    factorialQ : Q
   940	    factorialQ = fromN (factorial twoK)
   941	\end{lstlisting}
   942	
   943	\begin{proposition}[Computable values]\label{prop:agda-vals}
   944	The Cubical Agda terms \texttt{qk 1}, \texttt{qk 2}, \texttt{qk 3}
   945	reduce by \verb|refl| to $1/6$, $1/90$, $1/945$ respectively.
   946	\end{proposition}
   947	
   948	\subsection{The \texttt{Zeta2k} module}
   949	
   950	\begin{lstlisting}[language={}]
   951	module Zeta2k where
   952	
   953	open import Cubical.Foundations.Prelude
   954	open import Cubical.Foundations.Equiv
   955	open import Cubical.Foundations.HLevels       using (isPropIsContr)
   956	open import Cubical.HITs.SetQuotients         using (_/_; [_]; eq/;
   957	                                                     elimProp; squash/)
   958	open import Cubical.HITs.CauchyReals          using (Rc; isSetRc)
   959	open import Bernoulli                         using (qk)
   960	
   961	-- Final coalgebra of D_b × (-)
   962	record Stream (D : Type) : Type where
   963	  coinductive
   964	  field
   965	    head : D
   966	    tail : Stream D
   967	
   968	-- Carry-bisimulation: equality of Cauchy limits in Rc.
   969	_~_ : Stream Digit -> Stream Digit -> Type
   970	s ~ t = limAlpha s ≡ limAlpha t   -- where ≡ is the Cubical path type
   971	
   972	-- The quotient.
   973	νFb/~ : Type
   974	νFb/~ = Stream Digit / _~_
   975	
   976	-- Target Cauchy real for index k:  ζ(2k) / 2 ∈ [0,1]_{Rc}.
   977	ρ : (k : ℕ) -> Rc
   978	ρ k = halve (q · piPow 2k)   -- where q = qk k and piPow = π^{2k}
   979	
   980	-- Bisimulation-closed predicate, eliminated into Type via elimProp
   981	-- (since the codomain is a proposition).
   982	P-zeta : (k : ℕ) -> νFb/~ -> Type
   983	P-zeta k = elimProp
   984	  (\_ -> isPropIsProp)               -- target is propositional
   985	  (\s -> limAlpha s ≡ ρ k)            -- on representatives
   986	  (\s t r ->                          -- closure proof
   987	     isPropPath (\i -> limAlpha (eq/-trace s t r i) ≡ ρ k))
   988	
   989	-- Main theorem (k = 1).
   990	contract-k1 : isContr (Σ νFb/~ (P-zeta 1))
   991	contract-k1 = (centre , uniqueness)
   992	  where
   993	    centre : Σ νFb/~ (P-zeta 1)
   994	    centre = ([ s₁-Dirichlet ] , euler-witness-k1)
   995	    uniqueness : (xp : Σ νFb/~ (P-zeta 1)) -> centre ≡ xp
   996	    uniqueness (x , p) =
   997	      -- via the unit-interval equivalence νFb/~ ≃ [0,1]_{Rc}
   998	      -- and isContr-isProp on the singleton fibre over ρ 1
   999	      isContr-singletonFibre x p
  1000	\end{lstlisting}
  1001	
  1002	\subsection{The \texttt{Properties} module}
  1003	
  1004	The third module collects the bisimulation-closure lemmas, the
  1005	unit-interval equivalence, and the cross-presentation theorem
  1040	    contractibility statement after applying the (HoTT-internal,
  1041	    not Lean-internal) unit-interval equivalence.
  1042	  \item \emph{What it is not:} a HoTT statement. It is not a witness
  1043	    for the Cubical Agda contractibility theorem; it is a
  1044	    classical-mathematics anchor for the analytic input.
  1045	\end{itemize}
  1046	The full file is $\sim 130$ lines, structured as four sections.
  1047	
  1048	\begin{lstlisting}[language={}]
  1049	namespace Oq1CubicalZeta
  1050	
  1051	/-- The target value zeta(2)/2 = pi^2 / 12 ∈ ℝ. -/
  1052	def zetaTwoOverTwo : ℝ := Real.pi ^ 2 / 12
  1053	
  1054	theorem zetaTwoOverTwo_nonneg : 0 ≤ zetaTwoOverTwo := by
  1055	  unfold zetaTwoOverTwo; positivity
  1056	
  1057	/-- pi^2 / 12 ≤ 1, since pi^2 ≤ 12 (numerically pi^2 ≈ 9.87). -/
  1058	theorem zetaTwoOverTwo_le_one : zetaTwoOverTwo ≤ 1 := by
  1059	  unfold zetaTwoOverTwo
  1060	  have hpi : Real.pi < 3.15 := Real.pi_lt_315
  1061	  nlinarith [Real.pi_pos, sq_nonneg (Real.pi - 3.15)]
  1062	
  1063	/-- The k = 1 contractibility shadow: there is a unique
  1064	real r in [0,1] equal to pi^2 / 12. This is the Lean reading of
  1065	the Cubical Agda statement isContr (Σ x : νFb/~ , P_{ζ(2)}(x))
  1066	after applying the unit-interval equivalence. -/
  1067	theorem contractibility_k1_shadow :
  1068	    ∃! r : ℝ, r = zetaTwoOverTwo ∧ 0 ≤ r ∧ r ≤ 1 := by
  1069	  refine ⟨zetaTwoOverTwo,
  1070	    ⟨rfl, zetaTwoOverTwo_nonneg, zetaTwoOverTwo_le_one⟩, ?_⟩
  1071	  rintro r ⟨hr, _, _⟩; exact hr
  1072	
  1073	end Oq1CubicalZeta
  1074	\end{lstlisting}
  1075	
  1076	This Lean shadow corresponds to \Cref{thm:contract-k1}'s ``uniqueness''
  1188	\path{CauchyReals} lands.
  1189	
  1190	\subsection{Comparison with related work}\label{sec:comparison}
  1191	
  1192	Several independent strands of recent work bear on our development:
  1193	
  1194	\paragraph{Mörtberg--Vezzosi 2019.}
  1195	\cite{mortbergvezzosi2019} provides the technical framework for our
  1196	HITs and our use of the cubical \texttt{eq} constructor. Our
  1197	contribution is the application to the Euler--Bernoulli identity, not
  1198	the Cubical Agda framework itself.
  1199	
  1200	\paragraph{Damato 2025 (ITP).}
  1201	\cite{itp2025containers} formalises the bisimilarity = path equality
  1202	result for coinductive containers in Cubical Agda. We rely on this in
  1203	spirit (treating the carry-bisimulation as a path equality is the
  1204	move that makes the contractibility proof go through), though our
  1205	direct dependency is on \verb|Cubical.Foundations|, not on
  1206	\cite{itp2025containers}'s framework.
  1207	
  1208	\paragraph{Booij 2020.}
  1209	\cite{booij2020} is the canonical reference for the Cauchy real type
  1210	$\Rc$. Our development imports $\Rc$ as a black box; the
  1211	infrastructure stream \texttt{infra-cauchy-reals} is the closure of
  1212	this dependency.
  1213	
  1214	\paragraph{Doré--Cavallo--Mörtberg 2024 (FSCD).}
  1215	\cite{boundaryFilling2024} provides automated boundary filling for
  1216	cubical HITs. Our \path{Properties} module's bisimulation-closure
  1217	lemmas use boundary filling extensively; the automation in
  1218	\cite{boundaryFilling2024} would simplify several of our manual proof
  1219	terms when integrated.
  1220	
  1234	shadow.
  1235	
  1236	\subsection{The agda/cubical PR pathway}
  1237	
  1238	The \verb|Cubical.HITs.CauchyReals| module was developed by
  1239	Booij--Mörtberg as part of Volume~II's Part~II \cite{vol2partII}; the
  1240	PR to merge it upstream is open but not landed. Our development
  1241	imports \verb|CauchyReals| and would be the natural follow-on PR
  1242	once it lands. The proposed location is
  1243	\verb|Cubical/HITs/CoalgebraicZeta/| with three sub-modules
  1244	(\verb|Bernoulli|, \verb|Zeta2k|, \verb|Properties|) and an
  1245	\verb|Everything.agda| entry point.
  1246	
  1268	    sidesteps this by extracting digits of $\pi$ via BBP and then
  1269	    streaming the multiplication by $q_k$; this is theoretically
  1270	    valid but requires careful precision tracking in the streaming
  1271	    multiplication module.
  1272	  \item \textbf{$\zeta(2k+1)$.} The odd-zeta values are conjectured to
  1273	    be irrational (Apéry proved $\zeta(3)$ irrational
  1274	    \cite{apery1979irrationalite}); the constructive Bernoulli
  1275	    library does not extend naturally because the analytic identity
  1276	    fails (no closed form). OQ1 is thus inherently restricted to
  1277	    even arguments.
  1278	  \item \textbf{Constructive vs.\ classical Bernoulli.} Our
  1340	substantially greater scope; OQ1 represents the first checkpoint at
  1341	which the HoTT--Riemann programme delivers a fully formal
  1342	contractibility certificate.
  1343	
  1344	\subsection*{Acknowledgements}
  1345	
  1346	We thank Anders Mörtberg and Auke Booij for their foundational work on
  1347	Cubical Agda's HIITs and the Cauchy-real construction; the
  1348	\texttt{agda/cubical} library maintainers for an actively maintained
  1349	target; and the Volume~III OQ1 worker thread for the prototype on
  1350	which this development is built.
  1351	
  1352	%========================================================================
  1353	\begin{thebibliography}{99}
  1354	%========================================================================
  1355	
  1356	\bibitem{vol1synthesis}
  1357	The YonedaAI Collaboration. \emph{Foundational Synthesis: Six
  1358	Perspectives on Mathematical Foundations.} Volume~I, hott-foundations
  1359	programme, 2025.
  1360	
  1361	\bibitem{vol2partI}
  1362	The YonedaAI Collaboration. \emph{Coalgebraic Transcendentals.}
  1363	Volume~II, Part~I, hott-foundations programme, 2025.
  1364	
  1365	\bibitem{vol2partII}
  1366	The YonedaAI Collaboration. \emph{Cubical HIIT Cauchy Reals.}
  1367	Volume~II, Part~II, hott-foundations programme, 2025.
  1368	
  1369	\bibitem{vol3OQ1}
  1370	The YonedaAI Collaboration. \emph{Coinductive Witnesses for
  1371	$\zeta(2k)$: A Streaming Presentation of the Euler--Bernoulli Identity
  1372	in HoTT.} Volume~III, OQ1 paper, hott-riemann programme, 2026.
  1373	
  1374	\bibitem{mortbergvezzosi2019}
  1375	A.~Mörtberg and A.~Vezzosi. \emph{Cubical Agda: A Dependently Typed
  1376	Programming Language with Univalence and Higher Inductive Types.}
  1377	Proc.\ ACM Program.\ Lang.\ 3, ICFP, Article 87, 2019.
  1378	
  1379	\bibitem{itp2025containers}
  1380	S.~Damato. \emph{Formalising Inductive and Coinductive Containers.}
  1381	LIPIcs.ITP.2025.17, 2025.
  1382	
  1383	\bibitem{boundaryFilling2024}
  1384	T.~Doré, E.~Cavallo, A.~Mörtberg. \emph{Automating Boundary Filling
  1385	in Cubical Type Theories.} LIPIcs.FSCD.2024.22, 2024.
  1386	
  1387	\bibitem{booij2020}
  1388	A.~Booij. \emph{Analysis in Univalent Type Theory.} PhD thesis,
  1389	University of Birmingham, 2020.
  1390	
  1391	\bibitem{washington1997introduction}
  1392	L.~C.~Washington. \emph{Introduction to Cyclotomic Fields.} 2nd ed.,
  1393	Graduate Texts in Mathematics 83, Springer, 1997.
  1394	
  1395	\bibitem{bbp1997}
  1396	D.~H.~Bailey, P.~B.~Borwein, S.~Plouffe. \emph{On the Rapid Computation
  1397	of Various Polylogarithmic Constants.} Mathematics of Computation 66
  1398	(218): 903--913, 1997.
  1399	
  1400	\bibitem{apery1979irrationalite}
  1401	R.~Apéry. \emph{Irrationalité de $\zeta(2)$ et $\zeta(3)$.} Astérisque
  1402	61: 11--13, 1979.
  1403	
  1404	\bibitem{agdacubicalstyle}
  1405	The agda/cubical Maintainers. \emph{Style Guide for Cubical Agda
  1406	Library Contributions.} GitHub, agda/cubical/CONTRIBUTING.md, 2024.

exec
/usr/local/bin/zsh -lc "perl -ne 'if(/\\\\(?:section|subsection|subsubsection|paragraph|caption)(?:\\[["'^'"\\]]*\\])?\\{(.*)/){print "'$. . ":" . $_}'"' papers/latex/oq1-cubical-zeta.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
168:\section{Introduction}
171:\subsection{The HoTT-Riemann programme entering Volume IV}
225:\subsection{What is genuinely new}
249:\subsection{Outline}
265:\section{Mathematical framework}\label{sec:framework}
272:\subsection{The digit-stream final coalgebra}
331:\subsection{Bisimulation-closed predicates}
374:\section{The constructive Bernoulli library}\label{sec:bernoulli}
377:\subsection{The generating-function recurrence}
428:\subsection{The Euler coefficients \texorpdfstring{$q_k$}{q\_k}}
470:\subsection{Coinductive presentation of \texorpdfstring{$q_k$}{q\_k}}
579:\section{The bisimulation-closed predicate
583:\subsection{Definition}
602:\subsection{Bisimulation closure}
623:\subsection{Three presentations}
650:\section{The contractibility theorem for \texorpdfstring{$k = 1$}{k=1}}\label{sec:proof}
733:\section{The general case \texorpdfstring{$k \ge 2$}{k>=2}}\label{sec:k-general}
736:\subsection{Parametric proof scheme}
786:\subsection{Worked example: \texorpdfstring{$k = 2$}{k=2}}\label{sec:worked-k2}
826:\subsection{Numerical verification}
846:\caption{Numerical agreement of presentations (a) BBP-$\pi$-power and
857:\section{The Cubical Agda implementation}\label{sec:agda}
860:\subsection{Module structure}
900:\subsection{The \texttt{Bernoulli} module}
948:\subsection{The \texttt{Zeta2k} module}
1002:\subsection{The \texttt{Properties} module}
1009:\subsection{Compilation status}
1020:\section{The Lean shadow}\label{sec:lean}
1085:\section{The Haskell port}\label{sec:haskell}
1135:\section{Discussion}\label{sec:discussion}
1138:\subsection{Closing the boundary postulates: a sketch}
1144:\paragraph{(B1) Carry-bisimulation.} Given $\Rc$, define
1156:\paragraph{(B2) Quotient HIT.} Instantiate
1162:\paragraph{(B3) Predicate $P_{\zeta(2k)}$.} Define
1172:\paragraph{(B4) Contractibility.} The proof of \Cref{thm:contract-k1}
1190:\subsection{Comparison with related work}\label{sec:comparison}
1194:\paragraph{Mörtberg--Vezzosi 2019.}
1200:\paragraph{Damato 2025 (ITP).}
1208:\paragraph{Booij 2020.}
1214:\paragraph{Doré--Cavallo--Mörtberg 2024 (FSCD).}
1221:\paragraph{Mathlib RiemannZeta.}
1227:\paragraph{Volume III's prototype.}
1236:\subsection{The agda/cubical PR pathway}
1257:\subsection{Limitations and open problems}
1286:\subsection{Connection to Volume IV's other streams}
1297:\subsection{Cross-system verification}
1306:\section{Conclusion}\label{sec:conclusion}

exec
/usr/local/bin/zsh -lc 'pdflatex -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=/tmp/oq1-cubical-zeta-review papers/latex/oq1-cubical-zeta.tex >/tmp/oq1-cubical-zeta-review/pass3.out && rg -n "(''^!|Warning|Overfull|Underfull|undefined|duplicate|Token not allowed|Unicode character|Missing|LaTeX Error|Package .* Error)" /tmp/oq1-cubical-zeta-review/oq1-cubical-zeta.log /tmp/oq1-cubical-zeta-review/pass3.out' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 537ms:
/tmp/oq1-cubical-zeta-review/pass3.out:172:Package everypage Warning: Functionality similar to this package has recently
/tmp/oq1-cubical-zeta-review/pass3.out:178:Package everypage Warning: You appear to be running a version of LaTeX
/tmp/oq1-cubical-zeta-review/oq1-cubical-zeta.log:623:Package everypage Warning: Functionality similar to this package has recently
/tmp/oq1-cubical-zeta-review/oq1-cubical-zeta.log:629:Package everypage Warning: You appear to be running a version of LaTeX

exec
/usr/local/bin/zsh -lc "perl -ne 'print "'$. . ":" . $_ if /'"\\\\verb["'^'"\\n]*["'^[:ascii:]]/'"' papers/latex/oq1-cubical-zeta.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
504:    (\verb|·|), which is well-defined and continuous in the

exec
/usr/local/bin/zsh -lc "perl -ne 'print "'$. . ":" . $_ if /'"\\\\(?:texttt|path|agda)\\{["'^'"\\n]*["'^[:ascii:]]/'"' papers/latex/oq1-cubical-zeta.tex" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
exec
/usr/local/bin/zsh -lc 'rg -n "everypage|AddEverypageHook|AddToHook|shipout" papers/latex/oq1-cubical-zeta.tex && rg -n "Missing character|LaTeX Warning|Package .* Warning|Overfull|Underfull|Token not allowed|Unicode character|undefined references|undefined citations" /tmp/oq1-cubical-zeta-review/oq1-cubical-zeta.log' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
16:\usepackage{everypage}
96:\AddEverypageHook{%
623:Package everypage Warning: Functionality similar to this package has recently
629:Package everypage Warning: You appear to be running a version of LaTeX

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/oq1-cubical-zeta.tex | sed -n '10,28p;88,112p;500,506p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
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
    21	\usepackage{url}
    22	
    23	% Allow \path to break long file paths and module names.
    24	\providecommand{\path}[1]{\texttt{#1}}
    25	
    26	% --- listings for Agda / Haskell snippets, with Unicode-to-LaTeX mapping ---
    27	\lstset{
    28	  basicstyle=\ttfamily\small,
    88	\newcommand{\isContr}{\mathsf{isContr}}
    89	\newcommand{\isProp}{\mathsf{isProp}}
    90	\newcommand{\isSet}{\mathsf{isSet}}
    91	\newcommand{\Type}{\mathcal{U}}
    92	\newcommand{\agda}[1]{\texttt{#1}}
    93	
    94	% --- GrokRxiv sidebar ---
    95	\definecolor{grokgray}{RGB}{110,110,110}
    96	\AddEverypageHook{%
    97	  \ifnum\value{page}=1
    98	    \begin{tikzpicture}[remember picture, overlay]
    99	      \node[
   100	        rotate=90,
   101	        anchor=south,
   102	        font=\Large\sffamily\bfseries\color{grokgray},
   103	        inner sep=0pt
   104	      ] at ([xshift=38pt, yshift=0.52\paperheight]current page.south west)
   105	      {GrokRxiv:2026.05.oq1-cubical-zeta\quad
   106	       [\,math.LO\,]\quad
   107	       05 May 2026};
   108	    \end{tikzpicture}
   109	  \fi
   110	}
   111	
   112	\title{OQ1 --- Full Cubical Agda Formalisation of Coinductive $\zeta(2k)$:\\
   500	  \item Compute $\pi$ as a Cauchy real $\pi : \Rc$ via
   501	    \verb|Cubical.HITs.CauchyReals.pi|, which packages the BBP
   502	    truncations as a Cauchy sequence with explicit modulus.
   503	  \item Form $\pi^{2k} : \Rc$ by iterated $\Rc$-multiplication
   504	    (\verb|·|), which is well-defined and continuous in the
   505	    Cauchy-real layer.
   506	  \item Form $\rho_k = q_k / 2 \cdot \pi^{2k} : \Rc$ by scalar

exec
/usr/local/bin/zsh -lc "awk '/\\\\label\\{/{while(match("'$0,/'"\\\\label\\{["'^}]+'"\\}/)){s=substr("'$0,RSTART+7,RLENGTH-8); print s ":" FNR; $0=substr($0,RSTART+RLENGTH)}}'"' papers/latex/oq1-cubical-zeta.tex | sort | awk -F: 'seen["'$1]++{print prev[$1]; print} {prev[$1]=$0}'"'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
def:bbp:476
def:bisim:300
def:bisim:300
def:pointed:340
def:pointed:340
def:pzeta:585
def:pzeta:585
def:qk:430
def:qk:430
def:qpi:534
def:qpi:534
def:rpred:355
def:rpred:355
def:zetatarget:523
eq:alphan:293
eq:bernGF:381
eq:bernGF:381
eq:bernRec:387
eq:bernRec:387
eq:euler:436
eq:euler:436
eq:nuFb:281
lem:analytic-k:764
lem:bern-stream:393
lem:bern-stream:393
lem:k2-centre:802
lem:k2-centre:802
lem:pzeta-bisim:604
lem:pzeta-bisim:604
lem:qk-nonzero:456
lem:qk-nonzero:456
lem:qk-vals:441
rem:computational:568
rem:k2-uniq:818
rem:k2-uniq:818
rem:nontrivial:723
rem:nontrivial:723
rem:pi-minus-3:488
sec:agda:857
sec:bernoulli:374
sec:bernoulli:374
sec:comparison:1190
sec:comparison:1190
sec:conclusion:1306
sec:conclusion:1306
sec:discussion:1135
sec:discussion:1135
sec:framework:265
sec:framework:265
sec:haskell:1085
sec:haskell:1085
sec:k-general:733
sec:k-general:733
sec:lean:1020
sec:lean:1020
sec:predicate:580
sec:predicate:580
sec:proof:650
sec:proof:650
sec:worked-k2:786
thm:contract-general:738
thm:contract-k1:653
thm:contract-k1:653
thm:three-pres:625
thm:three-pres:625
thm:unit-interval:317

exec
/usr/local/bin/zsh -lc 'ls -l /tmp/oq1-cubical-zeta-review/oq1-cubical-zeta.pdf && tail -n 20 /tmp/oq1-cubical-zeta-review/pass3.out' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
-rw-r--r--  1 mlong  wheel  415872 May  5 21:17 /tmp/oq1-cubical-zeta-review/oq1-cubical-zeta.pdf
onts/type1/public/amsfonts/cm/cmr12.pfb></usr/local/texlive/2026/texmf-dist/fon
ts/type1/public/amsfonts/cm/cmr17.pfb></usr/local/texlive/2026/texmf-dist/fonts
/type1/public/amsfonts/cm/cmr6.pfb></usr/local/texlive/2026/texmf-dist/fonts/ty
pe1/public/amsfonts/cm/cmr8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1
/public/amsfonts/cm/cmss12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/
public/amsfonts/cm/cmss8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pu
blic/amsfonts/cm/cmssbx10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/p
ublic/amsfonts/cm/cmsy10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pu
blic/amsfonts/cm/cmsy6.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/publ
ic/amsfonts/cm/cmsy8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public
/amsfonts/cm/cmti10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/
amsfonts/cm/cmti12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/a
msfonts/cm/cmtt10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/am
sfonts/cm/cmtt12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/ams
fonts/symbols/msbm10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public
/cm-super/sfrm1200.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/c
m-super/sftt1200.pfb>
Output written on /tmp/oq1-cubical-zeta-review/oq1-cubical-zeta.pdf (22 pages, 
415872 bytes).
Transcript written on /tmp/oq1-cubical-zeta-review/oq1-cubical-zeta.log.

exec
/usr/local/bin/zsh -lc "perl -ne 'while(/\\\\label\\{(["'^}]+)'"\\}/g){print \""'$1:$.'"\\n\"}' papers/latex/oq1-cubical-zeta.tex | sort | uniq -d" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
exec
/usr/local/bin/zsh -lc 'rg -n "LaTeX Warning: Label|multiply defined|multiply-defined|Rerun|undefined" /tmp/oq1-cubical-zeta-review/oq1-cubical-zeta.log' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
575:Package: rerunfilecheck 2025-06-21 v1.11 Rerun checks for auxiliary files (HO)

exec
/usr/local/bin/zsh -lc "perl -ne 'while(/\\\\label\\{(["'^}]+)'"\\}/g){print \""'$1:$.'"\\n\"}' papers/latex/oq1-cubical-zeta.tex | cut -d: -f1 | sort | uniq -c | awk '"'$1>1'"'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   8 def
   5 eq
   6 lem
   4 rem
  12 sec
   4 thm

exec
/usr/local/bin/zsh -lc 'command -v chktex >/dev/null && chktex -q -n1 -n8 -n13 -n24 -n26 -n36 papers/latex/oq1-cubical-zeta.tex || true' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
Warning 3 in papers/latex/oq1-cubical-zeta.tex line 128: You should enclose the previous parenthesis with `{}'.
$\zeta(2k) = (-1)^{k+1} \, \tfrac{B_{2k} \, (2\pi)^{2k}}{2 \, (2k)!}$  
                ^
Warning 3 in papers/latex/oq1-cubical-zeta.tex line 128: You should enclose the previous parenthesis with `{}'.
$\zeta(2k) = (-1)^{k+1} \, \tfrac{B_{2k} \, (2\pi)^{2k}}{2 \, (2k)!}$  
                                                 ^
Warning 3 in papers/latex/oq1-cubical-zeta.tex line 135: You should enclose the previous parenthesis with `{}'.
class of $\zeta(2k)/2$ inside the unit interval $[0,1]_{\Rc}$. (The  
                                                     ^
Warning 3 in papers/latex/oq1-cubical-zeta.tex line 142: You should enclose the previous parenthesis with `{}'.
$q_k := (-1)^{k+1} \, 2^{2k} \, B_{2k} / (2\,(2k)!)$  
           ^
Warning 2 in papers/latex/oq1-cubical-zeta.tex line 173: Non-breaking space (`~') should have been used.
The HoTT--Riemann programme of \cite{vol1synthesis,vol2partI,vol3OQ1} aims  
                              ^
Warning 2 in papers/latex/oq1-cubical-zeta.tex line 178: Non-breaking space (`~') should have been used.
type (HIIT) Cauchy reals $\Rc$ \cite{vol2partII}, the unit-interval  
                              ^
Warning 3 in papers/latex/oq1-cubical-zeta.tex line 179: You should enclose the previous parenthesis with `{}'.
quotient $\nuF / \bisim \simeq [0,1]_{\Rc}$ \cite{vol2partI}, and the  
                                   ^
Warning 2 in papers/latex/oq1-cubical-zeta.tex line 179: Non-breaking space (`~') should have been used.
quotient $\nuF / \bisim \simeq [0,1]_{\Rc}$ \cite{vol2partI}, and the  
                                           ^
Warning 2 in papers/latex/oq1-cubical-zeta.tex line 188: Non-breaking space (`~') should have been used.
Volume~III's OQ1 paper \cite{vol3OQ1} delivered a 28-page argument at  
                      ^
Warning 2 in papers/latex/oq1-cubical-zeta.tex line 215: Non-breaking space (`~') should have been used.
    \cite{washington1997introduction}) and the partial-sum  
   ^
Warning 3 in papers/latex/oq1-cubical-zeta.tex line 297: You should enclose the previous parenthesis with `{}'.
The sequence $(\alpha_n(s))_n$ is a Cauchy sequence in $\Q$ with  
                          ^
Warning 2 in papers/latex/oq1-cubical-zeta.tex line 300: Non-breaking space (`~') should have been used.
\begin{definition}[Carry-bisimulation, \cite{vol2partI}]\label{def:bisim}  
                                      ^
Warning 2 in papers/latex/oq1-cubical-zeta.tex line 317: Non-breaking space (`~') should have been used.
\begin{theorem}[Unit-interval equivalence, \cite{vol2partI}]\label{thm:unit-interval}  
                                          ^
Warning 3 in papers/latex/oq1-cubical-zeta.tex line 318: You should enclose the previous parenthesis with `{}'.
The map $[s]_{\bisim} \mapsto \lim_n \alpha_n(s) \in [0,1]_{\Rc}$ is an  
           ^
Warning 3 in papers/latex/oq1-cubical-zeta.tex line 318: You should enclose the previous parenthesis with `{}'.
The map $[s]_{\bisim} \mapsto \lim_n \alpha_n(s) \in [0,1]_{\Rc}$ is an  
                                                         ^
Warning 3 in papers/latex/oq1-cubical-zeta.tex line 319: You should enclose the previous parenthesis with `{}'.
equivalence of types $\nuF / \bisim \simeq [0,1]_{\Rc}$.  
                                               ^
Warning 3 in papers/latex/oq1-cubical-zeta.tex line 349: You should enclose the previous parenthesis with `{}'.
centre $[s_r]_{\bisim}$.  
            ^
Warning 3 in papers/latex/oq1-cubical-zeta.tex line 368: You should enclose the previous parenthesis with `{}'.
fibre of the equivalence $\nuF / \bisim \simeq [0,1]_{\Rc}$ over any  
                                                   ^
Warning 3 in papers/latex/oq1-cubical-zeta.tex line 369: You should enclose the previous parenthesis with `{}'.
point $\rho \in [0,1]_{\Rc}$ is contractible. The OQ1 question is  
                    ^
Warning 3 in papers/latex/oq1-cubical-zeta.tex line 379: You should enclose the previous parenthesis with `{}'.
The Bernoulli numbers $\{B_n\}_{n \ge 0}$ are uniquely determined by  
                            ^^
Warning 2 in papers/latex/oq1-cubical-zeta.tex line 394: Non-breaking space (`~') should have been used.
The recurrence \eqref{eq:bernRec} defines a primitive recursive  
              ^
Warning 3 in papers/latex/oq1-cubical-zeta.tex line 433: You should enclose the previous parenthesis with `{}'.
q_k \;:=\; (-1)^{k+1} \, \frac{2^{2k} \, B_{2k}}{2 \, (2k)!} \;\in\; \Q.  
              ^
Warning 2 in papers/latex/oq1-cubical-zeta.tex line 435: Non-breaking space (`~') should have been used.
The classical Euler identity \cite{washington1997introduction} states  
                            ^
Warning 2 in papers/latex/oq1-cubical-zeta.tex line 461: Non-breaking space (`~') should have been used.
By the von Staudt--Clausen theorem \cite{washington1997introduction},  
                                  ^
Warning 3 in papers/latex/oq1-cubical-zeta.tex line 464: You should enclose the previous parenthesis with `{}'.
particular $B_{2k}$ has the sign $(-1)^{k+1}$ and is non-zero. Since  
                                     ^
Warning 40 in papers/latex/oq1-cubical-zeta.tex line 465: You should put punctuation outside inner math mode.
$2^{2k}$ and $(2k)!$ are positive integers, $q_k \neq 0$. The formal  
                  ^
Warning 2 in papers/latex/oq1-cubical-zeta.tex line 477: Non-breaking space (`~') should have been used.
Following \cite{bbp1997}, the BBP formula  
         ^
Warning 9 in papers/latex/oq1-cubical-zeta.tex line 483: `]' expected, found `)'.
streams the hexadecimal digits of $\pi - 3 \in [0,1)$ without  
                                                   ^
Warning 9 in papers/latex/oq1-cubical-zeta.tex line 489: `]' expected, found `)'.
The digit-stream final coalgebra $\nuF$ models numbers in $[0,1)$;  
                                                               ^
Warning 3 in papers/latex/oq1-cubical-zeta.tex line 495: You should enclose the previous parenthesis with `{}'.
error of computing $(\pi - 3)^{2k}$ as a stream and calling it  
                            ^
Warning 2 in papers/latex/oq1-cubical-zeta.tex line 518: Non-breaking space (`~') should have been used.
\cite[\S 2.4]{niqui2007exact} for an analogous treatment in  
^
Warning 3 in papers/latex/oq1-cubical-zeta.tex line 526: You should enclose the previous parenthesis with `{}'.
\rho_k \;:=\; \frac{\zeta(2k)}{2} \;=\; \frac{q_k \cdot \pi^{2k}}{2} \;\in\; [0,1]_{\Rc}.  
                                                                                 ^
Warning 3 in papers/latex/oq1-cubical-zeta.tex line 539: You should enclose the previous parenthesis with `{}'.
  \item Choose a Cauchy sequence $(r_N)_{N \in \N}$ of rationals in  
                                      ^
Warning 3 in papers/latex/oq1-cubical-zeta.tex line 555: You should enclose the previous parenthesis with `{}'.
    the tail bound $\frac{1}{2(2k-1)M(N)^{2k-1}}$ is below $1/b^N$;  
                                       ^
Warning 2 in papers/latex/oq1-cubical-zeta.tex line 560: Non-breaking space (`~') should have been used.
By the classical Euler identity \eqref{eq:euler}, both sequences have  
                               ^
Warning 2 in papers/latex/oq1-cubical-zeta.tex line 563: Non-breaking space (`~') should have been used.
\cite[Rem.~5.5]{vol2partI} is precisely what the bisimulation $\bisim$  
^
Warning 3 in papers/latex/oq1-cubical-zeta.tex line 570: You should enclose the previous parenthesis with `{}'.
$[s_k]_{\bisim} \in \nuF / \bisim$ is the centre of the contractibility  
     ^
Warning 2 in papers/latex/oq1-cubical-zeta.tex line 620: Non-breaking space (`~') should have been used.
($\Rc$ is an h-set, \cite[Thm.~3.2]{vol2partII}).  
                   ^
Warning 2 in papers/latex/oq1-cubical-zeta.tex line 625: Non-breaking space (`~') should have been used.
\begin{theorem}[Three presentations agree, \cite{vol3OQ1}]\label{thm:three-pres}  
                                          ^
Warning 12 in papers/latex/oq1-cubical-zeta.tex line 639: Interword spacing (`\ ') should perhaps be used.
bisimular by \Cref{def:bisim}. (a) $\bisim$ (b) is the classical Euler  
                              ^
Warning 2 in papers/latex/oq1-cubical-zeta.tex line 640: Non-breaking space (`~') should have been used.
identity \eqref{eq:euler} interpreted as an identity of Cauchy reals:  
        ^
Warning 3 in papers/latex/oq1-cubical-zeta.tex line 646: You should enclose the previous parenthesis with `{}'.
$[0,1]_{\Rc}$, hence are bisimular.  
     ^
Warning 3 in papers/latex/oq1-cubical-zeta.tex line 673: You should enclose the previous parenthesis with `{}'.
This value lies in $[0, 1]_{\Rc}$ since $\pi^2 < 12$ (equivalently  
                         ^
Warning 3 in papers/latex/oq1-cubical-zeta.tex line 682: You should enclose the previous parenthesis with `{}'.
Set $x_0 := [s_1]_{\bisim} \in \nuF / \bisim$. We inhabit  
                ^
Warning 3 in papers/latex/oq1-cubical-zeta.tex line 698: You should enclose the previous parenthesis with `{}'.
$x = [s_x]_{\bisim}$. By definition of $P_{\zeta(2)}$, the witness $p$  
         ^
Warning 3 in papers/latex/oq1-cubical-zeta.tex line 702: You should enclose the previous parenthesis with `{}'.
By \Cref{thm:unit-interval}, $\nuF / \bisim \simeq [0,1]_{\Rc}$ as  
                                                       ^
Warning 3 in papers/latex/oq1-cubical-zeta.tex line 704: You should enclose the previous parenthesis with `{}'.
[0, 1]_{\Rc}$, the former by construction (centred on $s_{q_1  
     ^
Warning 3 in papers/latex/oq1-cubical-zeta.tex line 707: You should enclose the previous parenthesis with `{}'.
$[0,1]_{\Rc}$, hence as elements of $\nuF/\bisim$ via the inverse  
     ^
Warning 3 in papers/latex/oq1-cubical-zeta.tex line 716: You should enclose the previous parenthesis with `{}'.
$\Sigma_{x} P_{\zeta(2)}(x) \to (\,\,\rho \in [0,1]_{\Rc}\,\,)$ over  
                                                  ^
Warning 3 in papers/latex/oq1-cubical-zeta.tex line 718: You should enclose the previous parenthesis with `{}'.
proposition and the equivalence $\nuF/\bisim \simeq [0,1]_{\Rc}$ has  
                                                        ^
Warning 3 in papers/latex/oq1-cubical-zeta.tex line 750: You should enclose the previous parenthesis with `{}'.
  \item \textbf{Centre.} Take $x_0^k := [s_{q_k \pi^{2k}}]_{\bisim}$.  
                                                         ^
Warning 3 in papers/latex/oq1-cubical-zeta.tex line 820: You should enclose the previous parenthesis with `{}'.
$k = 1$ case: the fibre over $\rho_2 \in [0,1]_{\Rc}$ is contractible  
                                             ^
Warning 3 in papers/latex/oq1-cubical-zeta.tex line 822: You should enclose the previous parenthesis with `{}'.
[0,1]_{\Rc}$. The only $k$-dependent input is the Mathlib identity  
    ^
Warning 44 in papers/latex/oq1-cubical-zeta.tex line 837: User Regex: -2:Vertical rules in tables are ugly.
\begin{tabular}{c|c|c|c}  
^^^^^^^^^^^^^^^^^^^^^^^^
Warning 44 in papers/latex/oq1-cubical-zeta.tex line 838: User Regex: -2:Use \toprule, \midrule, or \bottomrule from booktabs.
$k$ & $q_k$ & $\zeta(2k)$ (numeric) & agreement error \\ \hline  
                                                         ^^^^^^
Warning 3 in papers/latex/oq1-cubical-zeta.tex line 1093: You should enclose the previous parenthesis with `{}'.
$[0,1]_{\Rc}$) and is recovered by halving the output of the Haskell  
     ^
Warning 3 in papers/latex/oq1-cubical-zeta.tex line 1111: You should enclose the previous parenthesis with `{}'.
    $\mathrm{LCM}(1, \ldots, 10^6)^{2k}$, computationally infeasible).  
                                 ^
Warning 35 in papers/latex/oq1-cubical-zeta.tex line 1146: You should perhaps use `\lim' instead.
s \bisim t \;:=\; \mathsf{lim}_n\,\alpha_n(s) \,=_{\Rc}\, \mathsf{lim}_n\,\alpha_n(t).  
                          ^^^
Warning 35 in papers/latex/oq1-cubical-zeta.tex line 1146: You should perhaps use `\lim' instead.
s \bisim t \;:=\; \mathsf{lim}_n\,\alpha_n(s) \,=_{\Rc}\, \mathsf{lim}_n\,\alpha_n(t).  
                                                                  ^^^
Warning 35 in papers/latex/oq1-cubical-zeta.tex line 1166: You should perhaps use `\lim' instead.
    \bigl(\,\lambda s.\, \mathsf{lim}_n\,\alpha_n(s) =_{\Rc} \rho_k\,\bigr)\,  
                                 ^^^
Warning 3 in papers/latex/oq1-cubical-zeta.tex line 1174: You should enclose the previous parenthesis with `{}'.
$\mathsf{centre} = ([s_1]_{\bisim}, p_0)$ for $s_1$ a Dirichlet stream  
                        ^
Warning 2 in papers/latex/oq1-cubical-zeta.tex line 1195: Non-breaking space (`~') should have been used.
\cite{mortbergvezzosi2019} provides the technical framework for our  
^
Warning 2 in papers/latex/oq1-cubical-zeta.tex line 1201: Non-breaking space (`~') should have been used.
\cite{itp2025containers} formalises the bisimilarity = path equality  
^
Warning 2 in papers/latex/oq1-cubical-zeta.tex line 1206: Non-breaking space (`~') should have been used.
\cite{itp2025containers}'s framework.  
^
Warning 2 in papers/latex/oq1-cubical-zeta.tex line 1209: Non-breaking space (`~') should have been used.
\cite{booij2020} is the canonical reference for the Cauchy real type  
^
Warning 2 in papers/latex/oq1-cubical-zeta.tex line 1215: Non-breaking space (`~') should have been used.
\cite{boundaryFilling2024} provides automated boundary filling for  
^
Warning 2 in papers/latex/oq1-cubical-zeta.tex line 1218: Non-breaking space (`~') should have been used.
\cite{boundaryFilling2024} would simplify several of our manual proof  
^
Warning 2 in papers/latex/oq1-cubical-zeta.tex line 1222: Non-breaking space (`~') should have been used.
\cite{mathlibZeta} provides the analytic input $\zeta(2k) = q_k  
^
Warning 2 in papers/latex/oq1-cubical-zeta.tex line 1228: Non-breaking space (`~') should have been used.
The Volume~III prototype \cite{vol3OQ1} verified the rational  
                        ^
Warning 2 in papers/latex/oq1-cubical-zeta.tex line 1239: Non-breaking space (`~') should have been used.
Booij--Mörtberg as part of Volume~II's Part~II \cite{vol2partII}; the  
                                               ^
Warning 2 in papers/latex/oq1-cubical-zeta.tex line 1248: Non-breaking space (`~') should have been used.
\cite{agdacubicalstyle} requires: (i) each definition has a  
^
Warning 2 in papers/latex/oq1-cubical-zeta.tex line 1274: Non-breaking space (`~') should have been used.
    \cite{apery1979irrationalite}); the constructive Bernoulli  
   ^
Warning 2 in papers/latex/oq1-cubical-zeta.tex line 1280: Non-breaking space (`~') should have been used.
    \eqref{eq:bernRec}, which is primitive recursive. An alternative  
   ^
Warning 12 in papers/latex/oq1-cubical-zeta.tex line 1357: Interword spacing (`\ ') should perhaps be used.
The YonedaAI Collaboration. \emph{Foundational Synthesis: Six  
                           ^
Warning 12 in papers/latex/oq1-cubical-zeta.tex line 1362: Interword spacing (`\ ') should perhaps be used.
The YonedaAI Collaboration. \emph{Coalgebraic Transcendentals.}  
                           ^
Warning 12 in papers/latex/oq1-cubical-zeta.tex line 1366: Interword spacing (`\ ') should perhaps be used.
The YonedaAI Collaboration. \emph{Cubical HIIT Cauchy Reals.}  
                           ^
Warning 12 in papers/latex/oq1-cubical-zeta.tex line 1370: Interword spacing (`\ ') should perhaps be used.
The YonedaAI Collaboration. \emph{Coinductive Witnesses for  
                           ^
Warning 12 in papers/latex/oq1-cubical-zeta.tex line 1375: Interword spacing (`\ ') should perhaps be used.
A.~Mörtberg and A.~Vezzosi. \emph{Cubical Agda: A Dependently Typed  
                            ^
Warning 12 in papers/latex/oq1-cubical-zeta.tex line 1380: Interword spacing (`\ ') should perhaps be used.
S.~Damato. \emph{Formalising Inductive and Coinductive Containers.}  
          ^
Warning 12 in papers/latex/oq1-cubical-zeta.tex line 1384: Interword spacing (`\ ') should perhaps be used.
T.~Doré, E.~Cavallo, A.~Mörtberg. \emph{Automating Boundary Filling  
                                   ^
Warning 12 in papers/latex/oq1-cubical-zeta.tex line 1388: Interword spacing (`\ ') should perhaps be used.
A.~Booij. \emph{Analysis in Univalent Type Theory.} PhD thesis,  
         ^
Warning 12 in papers/latex/oq1-cubical-zeta.tex line 1392: Interword spacing (`\ ') should perhaps be used.
L.~C.~Washington. \emph{Introduction to Cyclotomic Fields.} 2nd ed.,  
                 ^
Warning 12 in papers/latex/oq1-cubical-zeta.tex line 1396: Interword spacing (`\ ') should perhaps be used.
D.~H.~Bailey, P.~B.~Borwein, S.~Plouffe. \emph{On the Rapid Computation  
                                        ^
Warning 12 in papers/latex/oq1-cubical-zeta.tex line 1401: Interword spacing (`\ ') should perhaps be used.
R.~Apéry. \emph{Irrationalité de $\zeta(2)$ et $\zeta(3)$.} Astérisque  
          ^
Warning 12 in papers/latex/oq1-cubical-zeta.tex line 1405: Interword spacing (`\ ') should perhaps be used.
The agda/cubical Maintainers. \emph{Style Guide for Cubical Agda  
                             ^
Warning 12 in papers/latex/oq1-cubical-zeta.tex line 1409: Interword spacing (`\ ') should perhaps be used.
N.~Rasekh. \emph{A Theory of Elementary Higher Toposes.} arXiv:1805.03805,  
          ^
Warning 12 in papers/latex/oq1-cubical-zeta.tex line 1413: Interword spacing (`\ ') should perhaps be used.
D.~Gratzer, J.~Weinberger, U.~Buchholtz. \emph{Directed Univalence in  
                                        ^
Warning 12 in papers/latex/oq1-cubical-zeta.tex line 1417: Interword spacing (`\ ') should perhaps be used.
The Mathlib4 Community. \emph{Mathlib4:  
                       ^
Warning 12 in papers/latex/oq1-cubical-zeta.tex line 1424: Interword spacing (`\ ') should perhaps be used.
M.~Niqui. \emph{Formalising Exact Arithmetic: Representations,  
         ^
Warning 17 in papers/latex/oq1-cubical-zeta.tex line 1431: Number of `(' doesn't match the number of `)'!


Warning 17 in papers/latex/oq1-cubical-zeta.tex line 1431: Number of `[' doesn't match the number of `]'!



exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/oq1-cubical-zeta.tex | sed -n '1407,1435p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
  1407	
  1408	\bibitem{rasekh2018elementary}
  1409	N.~Rasekh. \emph{A Theory of Elementary Higher Toposes.} arXiv:1805.03805,
  1410	2018.
  1411	
  1412	\bibitem{gwb2024}
  1413	D.~Gratzer, J.~Weinberger, U.~Buchholtz. \emph{Directed Univalence in
  1414	Simplicial Homotopy Type Theory.} arXiv:2407.09146, 2024 (revised 2026).
  1415	
  1416	\bibitem{mathlibZeta}
  1417	The Mathlib4 Community. \emph{Mathlib4:
  1418	NumberTheory.LSeries.RiemannZeta and NumberTheory.ZetaValues.}
  1419	GitHub repository \texttt{leanprover-community/mathlib4}, master
  1420	branch as of 2026-04-01. Online documentation at
  1421	\url{https://leanprover-community.github.io/mathlib4_docs/}.
  1422	
  1423	\bibitem{niqui2007exact}
  1424	M.~Niqui. \emph{Formalising Exact Arithmetic: Representations,
  1425	Algorithms and Proofs.} Radboud University thesis, 2007. Discusses
  1426	the floor-rounding stream extraction from Cauchy sequences in the
  1427	context of constructive real analysis.
  1428	
  1429	\end{thebibliography}
  1430	
  1431	\end{document}

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/oq1-cubical-zeta.tex | sed -n '832,850p;1142,1168p;1218,1225p'" in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
   832	not a proof, but it is a strong sanity check that the analytic
   833	$k$-parametric inputs are correctly encoded.
   834	
   835	\begin{table}[h]
   836	\centering
   837	\begin{tabular}{c|c|c|c}
   838	$k$ & $q_k$ & $\zeta(2k)$ (numeric) & agreement error \\ \hline
   839	1 & $1/6$              & $1.6449340668$ & $1.0 \times 10^{-6}$ \\
   840	2 & $1/90$             & $1.0823232337$ & $2.8 \times 10^{-13}$ \\
   841	3 & $1/945$            & $1.0173430620$ & $8.0 \times 10^{-15}$ \\
   842	4 & $1/9450$           & $1.0040773562$ & $9 \times 10^{-16}$ \\
   843	5 & $1/93555$          & $1.0009945751$ & $4 \times 10^{-16}$ \\
   844	6 & $691/638512875$    & $1.0002460866$ & $2 \times 10^{-16}$ \\
   845	\end{tabular}
   846	\caption{Numerical agreement of presentations (a) BBP-$\pi$-power and
   847	(b) Dirichlet-partial-sum for $k = 1, \ldots, 6$, with $M = 10^4$ BBP
   848	hex digits and $N = 10^6$ partial-sum terms. The error scales as
   849	$\sim 1/N^{2k-1}$ (Dirichlet tail bound), saturating at the IEEE 754
   850	double-precision floor $\sim 10^{-16}$ for $k \ge 4$. For $k = 1$ the
  1142	\path{Cubical.HITs.CauchyReals} is available.
  1143	
  1144	\paragraph{(B1) Carry-bisimulation.} Given $\Rc$, define
  1145	\[
  1146	s \bisim t \;:=\; \mathsf{lim}_n\,\alpha_n(s) \,=_{\Rc}\, \mathsf{lim}_n\,\alpha_n(t).
  1147	\]
  1148	This is a proposition (an equality in an h-set) and is reflexive,
  1149	symmetric, transitive by the corresponding properties of $=_{\Rc}$.
  1150	The carry case of \Cref{def:bisim} is then a derived lemma: if
  1151	$s = p \mathbin{++} (c, b-1, \ldots)$ and $t = p \mathbin{++} (c+1, 0, \ldots)$
  1152	then their depth-$n$ approximations differ by exactly $b^{-n} \cdot
  1153	((c+1) - (c \cdot \frac{b-1}{b-1})) = 0$ in the limit, hence are
  1154	$=_{\Rc}$.
  1155	
  1156	\paragraph{(B2) Quotient HIT.} Instantiate
  1157	\verb|Cubical.HITs.SetQuotients| at the pair $(\nuF, \bisim)$. The
  1158	resulting type \texttt{$\nu$Fb/$\sim$} is automatically a set (the
  1159	\verb|squash| constructor of the quotient HIT), and the universal
  1160	property gives the eliminator pattern used in \verb|P-zeta|.
  1161	
  1162	\paragraph{(B3) Predicate $P_{\zeta(2k)}$.} Define
  1163	\[
  1164	\mathtt{P\text{-}zeta}\,k\,x \;:=\;
  1165	  \mathsf{rec}_{/\bisim}^{\mathsf{isProp}}\,
  1166	    \bigl(\,\lambda s.\, \mathsf{lim}_n\,\alpha_n(s) =_{\Rc} \rho_k\,\bigr)\,
  1167	    (\Cref{lem:pzeta-bisim})\,x.
  1168	\]
  1218	\cite{boundaryFilling2024} would simplify several of our manual proof
  1219	terms when integrated.
  1220	
  1221	\paragraph{Mathlib RiemannZeta.}
  1222	\cite{mathlibZeta} provides the analytic input $\zeta(2k) = q_k
  1223	\cdot \pi^{2k}$ for $k = 1, \ldots, 6$; the parametric general case
  1224	is open in Mathlib (and in HoTT). Our Lean shadow uses
  1225	\path{Real.zeta_two} at $k = 1$.

exec
/usr/local/bin/zsh -lc 'pdftotext /tmp/oq1-cubical-zeta-review/oq1-cubical-zeta.pdf - | rg -n -C 1 "well-defined|multiplication|Cubical.HITs.CauchyReals.pi|GrokRxiv|BBP"' in /Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4
 succeeded in 0ms:
2-[ math.LO ]
3:GrokRxiv:2026.05.oq1-cubical-zeta
4-
--
430-qk · π 2k in the chosen base b. We construct this in two stages.
431:Definition 3.6 (BBP fractional digit stream of π). Following [10], the BBP formula
432-π =
--
456-
457:1. Compute π as a Cauchy real π : Rc via Cubical.HITs.CauchyReals.pi, which packages the BBP truncations as a Cauchy sequence with explicit modulus.
458:2. Form π 2k : Rc by iterated Rc -multiplication (·), which is well-defined and continuous
459-in the Cauchy-real layer.
460:3. Form ρk = qk /2 · π 2k : Rc by scalar multiplication (qk is rational, hence has a canonical
461-embedding into Rc ).
--
505-:= q2k · p2k
506:M ′ (N ) where pM ′ (N ) is a BBP-truncated rational
507-approximation of π with appropriate precision.
--
603-1
604:· p2N , where pN is a BBP-truncated rational approximation of π).
605-Bernoulli-π stream 12
--
751-
752:Table 1: Numerical agreement of presentations (a) BBP-π-power and (b) Dirichlet-partialsum for k = 1, . . . , 6, with M = 104 BBP hex digits and N = 106 partial-sum terms. The
753-error scales as ∼ 1/N 2k−1 (Dirichlet tail bound), saturating at the IEEE 754 double-precision
--
1037-/∼
1038:This is well-defined because the underlying predicate on νFb is bisimulation-closed and
1039-proposition-valued (since =Rc is so).
--
1103-
1104:2. BBP for ζ(2k). No BBP-style digit-extraction formula is known for ζ(2k) when k ≥ 1.
1105:Our development sidesteps this by extracting digits of π via BBP and then streaming
1106:the multiplication by qk ; this is theoretically valid but requires careful precision tracking
1107:in the streaming multiplication module.
1108-3. ζ(2k + 1). The odd-zeta values are conjectured to be irrational (Apéry proved ζ(3)

codex
Re-review complete. I compiled with `pdflatex` into `/tmp/oq1-cubical-zeta-review` through a clean third pass: no LaTeX errors, undefined refs/cites, duplicate labels, overfull/underfull boxes, PDF-string token warnings, or missing-character warnings.

Remaining issues:

1. [papers/latex/oq1-cubical-zeta.tex:16](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/oq1-cubical-zeta.tex:16) and [line 96](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/oq1-cubical-zeta.tex:96): `everypage` emits legacy-package warnings under current LaTeX.
   Concrete fix: remove `\usepackage{everypage}` and replace `\AddEverypageHook{%` with the kernel hook:
   ```tex
   \AddToHook{shipout/background}{%
   ```
   Keep the body unchanged.

2. [papers/latex/oq1-cubical-zeta.tex:504](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/oq1-cubical-zeta.tex:504): one Unicode glyph remains inside inline `\verb`: `\verb|·|`. It compiles here, but it contradicts the round-1 cleanup and is still a portability/formatting risk.
   Concrete fix:
   ```tex
   ($\cdot$), which is well-defined and continuous in the
   ```

The round-1 fixes otherwise hold: listings Unicode is mapped via `literate=`, section-title math is protected with `\texorpdfstring`, duplicate labels are gone, and URL/path handling no longer produces line-break diagnostics.

VERDICT: NEEDS_FIX
2026-05-06T03:19:04.286208Z ERROR codex_core::session: failed to record rollout items: thread 019dfb49-c1a7-7811-8963-06cd73cc6b0e not found
tokens used
89,089
Re-review complete. I compiled with `pdflatex` into `/tmp/oq1-cubical-zeta-review` through a clean third pass: no LaTeX errors, undefined refs/cites, duplicate labels, overfull/underfull boxes, PDF-string token warnings, or missing-character warnings.

Remaining issues:

1. [papers/latex/oq1-cubical-zeta.tex:16](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/oq1-cubical-zeta.tex:16) and [line 96](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/oq1-cubical-zeta.tex:96): `everypage` emits legacy-package warnings under current LaTeX.
   Concrete fix: remove `\usepackage{everypage}` and replace `\AddEverypageHook{%` with the kernel hook:
   ```tex
   \AddToHook{shipout/background}{%
   ```
   Keep the body unchanged.

2. [papers/latex/oq1-cubical-zeta.tex:504](/Users/mlong/Documents/Development/magneton_work/hott-riemann-hypothesis-vol4/papers/latex/oq1-cubical-zeta.tex:504): one Unicode glyph remains inside inline `\verb`: `\verb|·|`. It compiles here, but it contradicts the round-1 cleanup and is still a portability/formatting risk.
   Concrete fix:
   ```tex
   ($\cdot$), which is well-defined and continuous in the
   ```

The round-1 fixes otherwise hold: listings Unicode is mapped via `literate=`, section-title math is protected with `\texorpdfstring`, duplicate labels are gone, and URL/path handling no longer produces line-break diagnostics.

VERDICT: NEEDS_FIX
