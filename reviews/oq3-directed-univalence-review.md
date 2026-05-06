---
reviewer: gemini-2.5-pro
paper: oq3-directed-univalence
round: 3
date: 2026-05-06T03:06:11Z
---

Ripgrep is not available. Falling back to GrepTool.
This is a review of the paper "Directed Univalence for Non-Discrete Types: A No-Go Theorem and a Half-Reduction" by The YonedaAI Collaboration.

The paper presents two main results concerning the problem of directed univalence for non-discrete Segal types in triangulated type theory (TTT). First, it proves a no-go theorem stating that the proof strategy used by Gratzer, Weinberger, and Buchholtz (GWB) for the discrete case cannot be extended to the full Segal universe within TTT alone. Second, it proves one direction of a reduction conjecture, showing that the Directed Univalence for Segal types (DU-Seg) principle implies that the cosmos of complete Segal spaces is closed under a specific lax pullback.

Overall, this is an exceptionally strong paper. It addresses a significant open problem with precision and clarity. The results are novel and important, sharpening our understanding of the obstacles to proving directed univalence and providing a clear path forward. The paper is well-structured, the arguments are sophisticated and well-explained, and it appropriately situates its contributions within the very latest developments in the field.

### Detailed Feedback

---

#### **CRITICAL ISSUES**

None. The mathematical arguments appear sound and the main claims are well-supported.

---

#### **MAJOR ISSUES**

None. The paper's structure and core arguments are solid.

---

#### **MINOR ISSUES & SUGGESTIONS**

*   **Clarity (Title):** The subtitle "A No-Go Theorem and a Half-Reduction" is excellent and precise. No change is needed, but I wanted to commend its effectiveness.

*   **Clarity (Abstract, line 111):** The phrase "The proof is structural" is good. To make it even more impactful, consider a slight rephrasing: "The proof is structural, not merely an artifact of a specific counterexample: we identify..." This emphasizes the strength of the no-go result over the previous "observation".

*   **Clarity (Introduction, line 144):** The paragraph explaining the renumbering of the open question from OQ4 to OQ3 is a good piece of bookkeeping. However, it slightly interrupts the flow of the introduction. Consider moving this information to a footnote to maintain the narrative momentum.

*   **Clarity (Framework, line 290):** When introducing the Segal universe `Seg`, it is mentioned that it is "a type in a higher universe". It would be helpful to briefly state which axiom or principle guarantees this (e.g., universe polymorphism or an explicit "next universe" axiom) for readers not deeply familiar with the specific type theory variant in use.

*   **Citation (Framework, line 311):** The universal coCartesian fibration `\widetilde{\Seg}` is a central object in the no-go proof. While standard in the field, a direct citation to a canonical source like Cisinski & Nguyen [19] at its first mention would be appropriate, rather than waiting for the bibliography.

*   **Precision (Proof of Lemma 5.2, line 319-332):** The argument that the fibre `\widetilde{\Seg}_{\twoI}` is not Segal is correct. However, the example given could be slightly more formal. A composable pair in the fibre requires not just `g_{12}` and `g_{23}` but also that the target object of the first morphism matches the source object of the second. In your example, `(B_1, f_1)` must equal `(B_2, f_2)` in the fibre for composition of *fibre morphisms* to be defined this way, which you achieve by setting `g` to `id` and `f` to vary. The argument holds, but spelling out the structure of a morphism in the fibre more explicitly (`(g: B_1 -> B_2, alpha: g(f_1) => f_2)`) would make the subsequent logic about composing `alpha`s even clearer.

*   **LaTeX Quality (line 68, etc.):** The "GrokRxiv" identifier scheme and the author "The YonedaAI Collaboration" are unusual but are used consistently as part of an internal series. This is stylistically acceptable, though unconventional for standard academic journals. No change is required, but it is noted.

*   **Completeness (Implementation, Section 8):** The description of the formalisation artifacts is excellent and adds significant weight to the paper's claims. The honesty about what is fully proven versus what is a "target statement" is commendable. To slightly improve this, you could mention the specific lines of code or module names in the repository that correspond to the key definitions/theorems (e.g., `noGoWalkingArrowFibre` in `Proofs.hs`).

*   **Wording (Conclusion, line 790):** "We have done four things in Volume IV that Volume III did not." This is a direct and effective way to state the contribution. It could be marginally softened to something like, "This paper makes four key contributions beyond the work in Volume III."

---

### **VERDICT**

This is an outstanding paper that makes a significant contribution to the field of Homotopy Type Theory. The arguments are clear, correct, and address a difficult open problem with novel insights. The issues noted are minor and primarily aimed at enhancing clarity and polish. The paper is publishable in its current form, but the suggested minor revisions would improve it further.

**VERDICT: MINOR REVISIONS**
