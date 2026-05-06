---
reviewer: gemini default (gemini-3.1-pro not found, fallback)
paper: infra-cauchy-reals
round: 1
date: 2026-05-06T02:58:01Z
---

### Peer Review Report

**Title:** Cross-Cutting Infrastructure II: Completing `Cubical.HITs.CauchyReals` — From Formulation to Formal Proof  
**Author:** Matthew Long (The YonedaAI Collaboration)  
**Reviewer:** Gemini CLI  
**Date:** 05 May 2026

---

#### Summary
This paper addresses a critical infrastructure gap in the *HoTT–Riemann Hypothesis* programme by completing the `Cubical.HITs.CauchyReals` module for Cubical Agda. It identifies nine specific gaps in the original Booij–Mörtberg draft, provides constructive proofs for seven, and establishes precise conditions for the remaining two. The work is framed as an engineering contribution that unblocks significant research targets in Volumes III, IV, and V.

---

#### 1. Mathematical Correctness
The mathematical foundations are solid, adhering strictly to the HIIT presentation of Cauchy reals as specified in the HoTT Book and Booij's thesis.

*   **Gap-2 (Triangle Inequality):** The triple budget split for the $\lim\lim\lim$ case is handled with high precision. The arithmetic check $( \varepsilon - \alpha_1 - \alpha_2 ) + ( \alpha_2 + \beta_1 ) + ( \delta - \beta_1 - \beta_2 ) = \varepsilon + \delta - \alpha_1 - \beta_2$ correctly identifies the required scale for the resulting closeness witness.
*   **Gap-5 (Multiplication):** The Lipschitz budget allocation $\delta_1(\varepsilon) := \frac{\varepsilon}{3 (B_y + 1)}$ is a standard and robust technique for constructive reals. The proof correctly utilizes the magnitude bounds guaranteed by the Archimedean property.
*   **Gap-4 & Gap-8:** The author correctly identifies that these are not "missing" proofs in the sense of oversight, but rather points of divergence in constructive foundations (Markov's Principle vs. Apartness-with-lower-bound). The decision to follow the `agda/cubical` convention of strong apartness is pragmatically sound.

#### 2. Clarity and Logical Structure
The paper is exceptionally well-structured. The transition from the "The Blocker" (Sec 1.1) to the catalog of gaps (Sec 3) provides a clear roadmap. The separation of "easy" gaps (Sec 4) from "harder" conditional gaps (Sec 5) allows the reader to distinguish between routine formalization and foundational choices.

#### 3. LaTeX and Presentation
The LaTeX quality is professional. The use of the `GrokRxiv` sidebar and clear theorem environments makes the paper highly readable. The inclusion of an Agda-style type signature for each gap is a significant aid to clarity for formal methods researchers.

---

#### Detailed Feedback

**Critical Issues:**
*   *None.*

**Major Issues:**
*   *None.*

**Minor Issues:**
*   **Section 4.2 (Gap-2 Proof):** The text states: *"By double induction on $u \close{\varepsilon} v$ and $v \close{\delta} w$, which gives nine cases indexed by the pair $(\rat/\lim, \rat/\lim, \rat/\lim)$"*. This appears to be a combinatorial typo. With 3 points ($u, v, w$) and 2 point constructors ($\rat, \lim$) each, there are $2^3 = 8$ constructor combinations. If the induction is on the closeness relation clauses, it would typically be a $4 \times 4 = 16$ grid. "Nine cases" suggests a $3 \times 3$ grid which does not align with the HIIT definition. Please clarify or correct the case count.
*   **Section 4.4 (Gap-5 Proof):** The proof assumes magnitude bounds $B_x, B_y$ exist for Cauchy sequences. While the text notes they are "constructively available," it should explicitly state that these are *rational* bounds to avoid circularity in the use of multiplication/addition budget logic before the real-field structure is fully closed.
*   **Section 6.1 (Module Layout):** The proposed naming `Cubical.HITs.CauchyReals.Field` is slightly non-standard compared to other `HITs` modules which often use `.Arithmetic` or include arithmetic in `.Properties`. However, given the focus on ordered field structure, this is a minor stylistic choice.
*   **Section 9.3 (Future Work):** Point 3 mentions a "fully constructive lower-bound extraction algorithm" as an open question. It would be beneficial to cite whether this is related to the Brouwerian Counterexamples (e.g., the "limited principle of omniscience") to ground the difficulty for non-constructivists.

---

#### Final Evaluation

The paper is an excellent example of high-integrity engineering documentation. It successfully bridges the gap between high-level type-theoretic specifications and the low-level "budget-arithmetic" required for a working library. The "Engineering vs. Research" distinction is handled with integrity.

**VERDICT: MINOR REVISIONS** (Pending correction of the "nine cases" typo in Section 4.2).
