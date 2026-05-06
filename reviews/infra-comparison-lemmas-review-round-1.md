---
reviewer: gemini-2.5-pro
paper: infra-comparison-lemmas
round: 1
date: 2026-05-06T02:58:45Z
---

Ripgrep is not available. Falling back to GrepTool.
Here is a peer review of the provided research paper.

***

### Peer Review: Cross-Cutting Infrastructure III The Comparison Lemma Library

This paper presents an infrastructure deliverable for a larger research programme, focusing on the creation of a formal, citable Lean library for a previously informal "Theorem A." The work is well-scoped, clearly motivated, and addresses a concrete engineering problem in a formal verification context. The overall quality is high, with excellent structure and a clear articulation of what is and is not being delivered.

### Evaluation

#### **CRITICAL ISSUES**

None. The paper is mathematically sound within its self-imposed and clearly stated limitations.

#### **MAJOR ISSUES**

1.  **Logical Conflation in the Proof of Theorem A (Section 3.1, lines 243-281):** The central argument of the paper has a significant clarity problem. **Definition 2.5** introduces the `InterpretationFunctor` type class where `eta_f.o.` (`preserves_first_order`) is an **axiom** of the class. This axiom states that for every closed formula $\varphi$, ZFC proves $\varphi$ iff HoTT proves $I_*(\varphi)$.
    Given this definition, **Theorem 3.1** (`TheoremA_forward`) is a direct and trivial consequence of the type class's axioms. The proof is simply "the result follows from the `preserves_first_order` hypothesis on the `InterpretationFunctor` instance."
    However, the paper presents a proof by structural induction on the formula $\varphi$. This inductive proof is not the proof of Theorem 3.1 itself; rather, it is the **proof obligation** required to demonstrate that a specific, concrete interpretation functor is a valid instance of the type class.
    This conflation is misleading. The section should be restructured to:
    a. State that Theorem A is a direct corollary of the `InterpretationFunctor` class definition.
    b. Present the structural induction argument as the general method by which a user would prove that their specific interpretation (e.g., a future cubical one) satisfies the `preserves_first_order` axiom.
    c. Acknowledge that for the `proxyInterpretation`, this proof obligation is discharged trivially by `rfl`.

#### **MINOR ISSUES**

1.  **Ambiguous Phrasing (line 103):** The phrase "six research workers running in parallel" is slightly awkward. Suggest rephrasing to something like "six parallel research workstreams" or "themes."
2.  **Minor Typo (line 120):** There is an extraneous space in the file path: `.../ paper.tex`. It should be `.../paper.tex`.
3.  **Proof of Corollary 4.1 (line 307):** The proof states that the reverse direction "follows from the same preservation principle by symmetry of $\eta_{\mathrm{f.o.}}$". While correct, it would be clearer to explicitly state that the reverse direction of Theorem A also holds because `eta_f.o.` is defined as an "iff" and that the library exposes this as `TheoremA_reverse`.
4.  **Haskell Test Suite Output (line 494):** The `cabal run` command is shown as `cabal run infra-comparison-lemmas`. For a standard Cabal project structure, if the executable is named `infra-comparison-lemmas-exe` (a common convention to distinguish from the library `infra-comparison-lemmas`), the command would be `cabal run infra-comparison-lemmas-exe`. This is a minor detail but could be clarified.
5.  **Bibliography Style (lines 535-612):** The use of a manual `thebibliography` environment is functional but not best practice. Using BibTeX or BibLaTeX with a `.bib` file would make the bibliography more maintainable and conform to modern LaTeX standards.
6.  **Self-Citation (line 558):** The paper cites itself as `\bibitem{infra-comparison-lemmas-2026}` and also notes "(this paper)". This is slightly redundant. Retaining the bibitem is fine for series consistency, but it's a small point of style.

### Overall Assessment

*   **Mathematical Correctness:** Excellent. The paper is meticulously careful to state its assumptions and limitations. The core mathematical ideas are sound.
*   **Clarity:** Very high, with the notable exception of the major issue identified above. The "Interface Contract" (Section 7) is an exemplary piece of technical writing that greatly enhances the paper's utility.
*   **Completeness:** The paper feels complete for its stated goals. It successfully translates an informal theorem into a concrete, usable, and well-documented formal library.
*   **Logical Structure:** The organization is superb. It flows logically from motivation and background to the mathematical framework, the main result, implementation details, and future work.
*   **LaTeX Quality:** High. The document is well-formatted, uses packages like `cleveref` correctly, and has a professional appearance. The custom `listings` environment is a nice touch.

This is a strong paper that makes a valuable, if modest, contribution to a larger project. The main weakness is the confusing presentation of its central proof, but this is eminently fixable.

***

VERDICT: MAJOR REVISIONS
