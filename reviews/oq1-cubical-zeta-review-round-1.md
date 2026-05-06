---
reviewer: 
paper: oq1-cubical-zeta
round: 1
date: 2026-05-06T02:56:03Z
---

Ripgrep is not available. Falling back to GrepTool.
Error executing tool run_shell_command: Tool "run_shell_command" not found. Did you mean one of: "update_topic", "grep_search", "invoke_agent"?
This is a peer review of the research paper **"OQ1 — Full Cubical Agda Formalisation of Coinductive $\zeta(2k)$: From Formulation to Formal Proof"**.

### **Critical Issues**

1.  **Missing Implementation:** The paper claims to provide a "Full Cubical Agda formalisation" and a "Lean 4 / Mathlib shadow." However, an inspection of the workspace reveals that the `agda/oq1-cubical-zeta/` and `lean/` directories are essentially empty (containing only a placeholder `Vol4.lean`). The `.knowledge-base.md` file explicitly states that these directories are "empty scaffolding awaiting the OQ1 and OQ3 formalisation work." For a paper whose primary contribution is a formal verification, the absence of the code is a disqualifying omission.
2.  **Contradictory Formal Integrity Claims:** There is a significant contradiction between the claims of purity and the reality of the dependencies. The abstract and Section 7.1 claim the development is "checked under `--safe --cubical`" with "no postulate." However, Section 6.1 admits that "the bridge module is partially postulated," and the entire project is gated on the unmerged and incomplete `Cubical.HITs.CauchyReals` infrastructure. A proof that relies on postulated bridges between systems (Mathlib $\mathbb{R}$ to Agda $\mathbb{R}_c$) cannot be claimed as a "postulate-free" formalisation.

### **Major Issues**

1.  **Mathematical Construction Error (Section 3.3, Def 3.6):** The paper describes generating $s_{q_k \pi^{2k}}$ by taking a BBP stream $s_\pi$ representing $\pi - 3$ and applying `streamPow 2k`. This logic is flawed; it would compute $(\pi - 3)^{2k}$, not $\pi^{2k}$. The streaming arithmetic must explicitly handle the integer part of $\pi$ (the "3"), which requires signed-digit streams or a multi-interval approach, neither of which is addressed in the paper's simplified polynomial endofunctor model.
2.  **Domain and Scaling Violations (Section 4, 5):** The digit-stream final coalgebra $\nu F_b$ corresponds to the unit interval $[0, 1]$. However, $\zeta(2) \approx 1.6449$. The paper defines $\Pzeta$ using $\zeta(2k)/2$ to fit the domain, but then in Section 5 defines the "centre" of the contractibility proof as $x_0 := [s_{q_1 \pi^2}]$. Since $q_1 \pi^2 = \zeta(2) > 1$, this element $x_0$ does not exist in the quotient $\nu F_b / \sim$. The proof in Section 5 further confuses the issue by claiming the factor of 2 is "absorbed" by a "change of representative," which is mathematically impossible for distinct values like $x$ and $x/2$.
3.  **Numerical Infeasibility (Section 6.2, Table 1):** Table 1 claims an "agreement error" of $5.6 \times 10^{-15}$ for $k=1$ using $N=10^6$ partial-sum terms. This is mathematically impossible for a simple truncated Dirichlet series. The tail of the series for $\zeta(2)$ is $\sum_{n=N+1}^\infty n^{-2} \approx 1/N$. For $N=10^6$, the error should be $\approx 10^{-6}$. The claim of $10^{-15}$ agreement suggests either the use of an unmentioned acceleration technique or that the data is not based on the described methodology.

### **Minor Issues**

1.  **Haskell Port Discrepancy:** The provided Haskell `Core.hs` implements $\zeta(2k)$ calculations but lacks the $\zeta(2k)/2$ scaling logic mentioned in the Agda predicate. This makes it an incomplete "executable specification" for the formal work.
2.  **Notation Consistency:** The paper alternates between $\mathbb{R}_c$ and $\Rc$ inconsistently.
3.  **Ambiguous References:** Section 8 mentions `Oq1CubicalZeta.lean`, but the Abstract refers to `Oq1CubicalZeta.Basic`.

### **Final Assessment**

While the conceptual approach of using contractibility as a HoTT-native certificate for analytic identities is excellent, the paper suffers from significant mathematical errors in the streaming arithmetic and the scaling logic. Most importantly, the claim of a completed formalisation is not supported by the current state of the repository.

**VERDICT: REJECT**
