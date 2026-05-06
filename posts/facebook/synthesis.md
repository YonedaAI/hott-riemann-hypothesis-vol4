---
platform: facebook
topic: synthesis
title: "Volume IV Synthesis — From Formulation to Formal Proof"
status: draft
created: 2026-05-05
---

Our research team has just released the full synthesis of Volume IV of the HoTT-Riemann Hypothesis programme — six papers, 62 machine-verified theorems, and a clear picture of what stands between the current state of knowledge and a formal computer-checked proof of the Riemann Hypothesis.

🔬 WHERE WE STARTED

Volume III of this programme was about formulating the right questions. It produced 29 theorems in Lean, the computer proof assistant — but only 3 of those were fully verified. About 7 of the remaining 26 were failing for engineering reasons (a broken build system), and the rest were deliberate placeholders awaiting future work.

Volume IV's mission was to actually PROVE things. And the results are substantial: 62 verified theorems, 0 invalid results, and a genuinely smaller set of remaining open questions — each now precisely specified rather than vaguely open.

🔩 HOW IT WORKED

Volume IV was structured around a key insight: infrastructure and research have to go hand in hand. Three infrastructure papers came first:

One fixed the broken build system, saving ~7 theorems that were failing for purely technical reasons. One completed a mathematical module that had been blocking two major research threads for years. One converted a paper-level theorem into a real machine-checked proof that other papers can actually cite.

Three research papers built on that foundation: a constructive formalisation of Euler's zeta identity, a structural impossibility result for directed univalence (proving that a certain approach CANNOT work, which is a real theorem), and an axiomatic verification of the right mathematical universe for the Langlands programme side of the story.

🎯 WHAT REMAINS

Volume IV is honest about what it does not do. It does not prove the Riemann Hypothesis. It does not fully close the connection to the Langlands Programme. What it does is convert vague open questions into precisely specified problems, each gated on a single clearly described next step.

The path to Volume V is clear.

Full synthesis paper and all six Volume IV papers:
https://hott-riemann-hypothesis-vol4-cr2df1o9d-magnetonio-s-team.vercel.app/papers/synthesis

GitHub repository: https://github.com/YonedaAI/hott-riemann-hypothesis-vol4

#HomotopyTypeTheory #RiemannHypothesis #FormalMathematics #LeanProver #MathematicsResearch #TheoremProving #OpenSourceMath
