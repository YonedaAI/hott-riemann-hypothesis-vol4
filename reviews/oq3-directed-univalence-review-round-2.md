---
reviewer: gemini-2.5-pro
paper: oq3-directed-univalence
round: 2
date: 2026-05-06T03:02:50Z
---

Ripgrep is not available. Falling back to GrepTool.
Attempt 1 failed with status 429. Retrying with backoff... _GaxiosError: [{
  "error": {
    "code": 429,
    "message": "No capacity available for model gemini-2.5-pro on the server",
    "errors": [
      {
        "message": "No capacity available for model gemini-2.5-pro on the server",
        "domain": "global",
        "reason": "rateLimitExceeded"
      }
    ],
    "status": "RESOURCE_EXHAUSTED",
    "details": [
      {
        "@type": "type.googleapis.com/google.rpc.ErrorInfo",
        "reason": "MODEL_CAPACITY_EXHAUSTED",
        "domain": "cloudcode-pa.googleapis.com",
        "metadata": {
          "model": "gemini-2.5-pro"
        }
      }
    ]
  }
}
]
    at Gaxios._request (file:///Users/mlong/.local/share/fnm/node-versions/v24.14.0/installation/lib/node_modules/@google/gemini-cli/bundle/chunk-SZYCJREE.js:8805:19)
    at process.processTicksAndRejections (node:internal/process/task_queues:104:5)
    at async _OAuth2Client.requestAsync (file:///Users/mlong/.local/share/fnm/node-versions/v24.14.0/installation/lib/node_modules/@google/gemini-cli/bundle/chunk-SZYCJREE.js:10768:16)
    at async CodeAssistServer.requestStreamingPost (file:///Users/mlong/.local/share/fnm/node-versions/v24.14.0/installation/lib/node_modules/@google/gemini-cli/bundle/chunk-SZYCJREE.js:272574:17)
    at async CodeAssistServer.generateContentStream (file:///Users/mlong/.local/share/fnm/node-versions/v24.14.0/installation/lib/node_modules/@google/gemini-cli/bundle/chunk-SZYCJREE.js:272374:23)
    at async file:///Users/mlong/.local/share/fnm/node-versions/v24.14.0/installation/lib/node_modules/@google/gemini-cli/bundle/chunk-SZYCJREE.js:273221:19
    at async file:///Users/mlong/.local/share/fnm/node-versions/v24.14.0/installation/lib/node_modules/@google/gemini-cli/bundle/chunk-SZYCJREE.js:250128:23
    at async retryWithBackoff (file:///Users/mlong/.local/share/fnm/node-versions/v24.14.0/installation/lib/node_modules/@google/gemini-cli/bundle/chunk-SZYCJREE.js:270322:23)
    at async GeminiChat.makeApiCallAndProcessStream (file:///Users/mlong/.local/share/fnm/node-versions/v24.14.0/installation/lib/node_modules/@google/gemini-cli/bundle/chunk-SZYCJREE.js:292938:28)
    at async GeminiChat.streamWithRetries (file:///Users/mlong/.local/share/fnm/node-versions/v24.14.0/installation/lib/node_modules/@google/gemini-cli/bundle/chunk-SZYCJREE.js:292776:29) {
  config: {
    url: 'https://cloudcode-pa.googleapis.com/v1internal:streamGenerateContent?alt=sse',
    method: 'POST',
    params: { alt: 'sse' },
    headers: {
      'Content-Type': 'application/json',
      'User-Agent': 'GeminiCLI/0.40.0/gemini-2.5-pro (darwin; arm64; terminal) google-api-nodejs-client/9.15.1',
      Authorization: '<<REDACTED> - See `errorRedactor` option in `gaxios` for configuration>.',
      'x-goog-api-client': 'gl-node/24.14.0'
    },
    responseType: 'stream',
    body: '<<REDACTED> - See `errorRedactor` option in `gaxios` for configuration>.',
    signal: AbortSignal { aborted: false },
    retry: false,
    paramsSerializer: [Function: paramsSerializer],
    validateStatus: [Function: validateStatus],
    errorRedactor: [Function: defaultErrorRedactor]
  },
  response: {
    config: {
      url: 'https://cloudcode-pa.googleapis.com/v1internal:streamGenerateContent?alt=sse',
      method: 'POST',
      params: [Object],
      headers: [Object],
      responseType: 'stream',
      body: '<<REDACTED> - See `errorRedactor` option in `gaxios` for configuration>.',
      signal: [AbortSignal],
      retry: false,
      paramsSerializer: [Function: paramsSerializer],
      validateStatus: [Function: validateStatus],
      errorRedactor: [Function: defaultErrorRedactor]
    },
    data: '[{\n' +
      '  "error": {\n' +
      '    "code": 429,\n' +
      '    "message": "No capacity available for model gemini-2.5-pro on the server",\n' +
      '    "errors": [\n' +
      '      {\n' +
      '        "message": "No capacity available for model gemini-2.5-pro on the server",\n' +
      '        "domain": "global",\n' +
      '        "reason": "rateLimitExceeded"\n' +
      '      }\n' +
      '    ],\n' +
      '    "status": "RESOURCE_EXHAUSTED",\n' +
      '    "details": [\n' +
      '      {\n' +
      '        "@type": "type.googleapis.com/google.rpc.ErrorInfo",\n' +
      '        "reason": "MODEL_CAPACITY_EXHAUSTED",\n' +
      '        "domain": "cloudcode-pa.googleapis.com",\n' +
      '        "metadata": {\n' +
      '          "model": "gemini-2.5-pro"\n' +
      '        }\n' +
      '      }\n' +
      '    ]\n' +
      '  }\n' +
      '}\n' +
      ']',
    headers: {
      'alt-svc': 'h3=":443"; ma=2592000,h3-29=":443"; ma=2592000',
      'content-length': '606',
      'content-type': 'application/json; charset=UTF-8',
      date: 'Wed, 06 May 2026 03:03:04 GMT',
      server: 'ESF',
      'server-timing': 'gfet4t7; dur=6610',
      vary: 'Origin, X-Origin, Referer',
      'x-cloudaicompanion-trace-id': '3b8cba7e6096265',
      'x-content-type-options': 'nosniff',
      'x-frame-options': 'SAMEORIGIN',
      'x-xss-protection': '0'
    },
    status: 429,
    statusText: 'Too Many Requests',
    request: {
      responseURL: 'https://cloudcode-pa.googleapis.com/v1internal:streamGenerateContent?alt=sse'
    }
  },
  error: undefined,
  status: 429,
  Symbol(gaxios-gaxios-error): '6.7.1'
}
Attempt 2 failed with status 429. Retrying with backoff... _GaxiosError: [{
  "error": {
    "code": 429,
    "message": "No capacity available for model gemini-2.5-pro on the server",
    "errors": [
      {
        "message": "No capacity available for model gemini-2.5-pro on the server",
        "domain": "global",
        "reason": "rateLimitExceeded"
      }
    ],
    "status": "RESOURCE_EXHAUSTED",
    "details": [
      {
        "@type": "type.googleapis.com/google.rpc.ErrorInfo",
        "reason": "MODEL_CAPACITY_EXHAUSTED",
        "domain": "cloudcode-pa.googleapis.com",
        "metadata": {
          "model": "gemini-2.5-pro"
        }
      }
    ]
  }
}
]
    at Gaxios._request (file:///Users/mlong/.local/share/fnm/node-versions/v24.14.0/installation/lib/node_modules/@google/gemini-cli/bundle/chunk-SZYCJREE.js:8805:19)
    at process.processTicksAndRejections (node:internal/process/task_queues:104:5)
    at async _OAuth2Client.requestAsync (file:///Users/mlong/.local/share/fnm/node-versions/v24.14.0/installation/lib/node_modules/@google/gemini-cli/bundle/chunk-SZYCJREE.js:10768:16)
    at async CodeAssistServer.requestStreamingPost (file:///Users/mlong/.local/share/fnm/node-versions/v24.14.0/installation/lib/node_modules/@google/gemini-cli/bundle/chunk-SZYCJREE.js:272574:17)
    at async CodeAssistServer.generateContentStream (file:///Users/mlong/.local/share/fnm/node-versions/v24.14.0/installation/lib/node_modules/@google/gemini-cli/bundle/chunk-SZYCJREE.js:272374:23)
    at async file:///Users/mlong/.local/share/fnm/node-versions/v24.14.0/installation/lib/node_modules/@google/gemini-cli/bundle/chunk-SZYCJREE.js:273221:19
    at async file:///Users/mlong/.local/share/fnm/node-versions/v24.14.0/installation/lib/node_modules/@google/gemini-cli/bundle/chunk-SZYCJREE.js:250128:23
    at async retryWithBackoff (file:///Users/mlong/.local/share/fnm/node-versions/v24.14.0/installation/lib/node_modules/@google/gemini-cli/bundle/chunk-SZYCJREE.js:270322:23)
    at async GeminiChat.makeApiCallAndProcessStream (file:///Users/mlong/.local/share/fnm/node-versions/v24.14.0/installation/lib/node_modules/@google/gemini-cli/bundle/chunk-SZYCJREE.js:292938:28)
    at async GeminiChat.streamWithRetries (file:///Users/mlong/.local/share/fnm/node-versions/v24.14.0/installation/lib/node_modules/@google/gemini-cli/bundle/chunk-SZYCJREE.js:292776:29) {
  config: {
    url: 'https://cloudcode-pa.googleapis.com/v1internal:streamGenerateContent?alt=sse',
    method: 'POST',
    params: { alt: 'sse' },
    headers: {
      'Content-Type': 'application/json',
      'User-Agent': 'GeminiCLI/0.40.0/gemini-2.5-pro (darwin; arm64; terminal) google-api-nodejs-client/9.15.1',
      Authorization: '<<REDACTED> - See `errorRedactor` option in `gaxios` for configuration>.',
      'x-goog-api-client': 'gl-node/24.14.0'
    },
    responseType: 'stream',
    body: '<<REDACTED> - See `errorRedactor` option in `gaxios` for configuration>.',
    signal: AbortSignal { aborted: false },
    retry: false,
    paramsSerializer: [Function: paramsSerializer],
    validateStatus: [Function: validateStatus],
    errorRedactor: [Function: defaultErrorRedactor]
  },
  response: {
    config: {
      url: 'https://cloudcode-pa.googleapis.com/v1internal:streamGenerateContent?alt=sse',
      method: 'POST',
      params: [Object],
      headers: [Object],
      responseType: 'stream',
      body: '<<REDACTED> - See `errorRedactor` option in `gaxios` for configuration>.',
      signal: [AbortSignal],
      retry: false,
      paramsSerializer: [Function: paramsSerializer],
      validateStatus: [Function: validateStatus],
      errorRedactor: [Function: defaultErrorRedactor]
    },
    data: '[{\n' +
      '  "error": {\n' +
      '    "code": 429,\n' +
      '    "message": "No capacity available for model gemini-2.5-pro on the server",\n' +
      '    "errors": [\n' +
      '      {\n' +
      '        "message": "No capacity available for model gemini-2.5-pro on the server",\n' +
      '        "domain": "global",\n' +
      '        "reason": "rateLimitExceeded"\n' +
      '      }\n' +
      '    ],\n' +
      '    "status": "RESOURCE_EXHAUSTED",\n' +
      '    "details": [\n' +
      '      {\n' +
      '        "@type": "type.googleapis.com/google.rpc.ErrorInfo",\n' +
      '        "reason": "MODEL_CAPACITY_EXHAUSTED",\n' +
      '        "domain": "cloudcode-pa.googleapis.com",\n' +
      '        "metadata": {\n' +
      '          "model": "gemini-2.5-pro"\n' +
      '        }\n' +
      '      }\n' +
      '    ]\n' +
      '  }\n' +
      '}\n' +
      ']',
    headers: {
      'alt-svc': 'h3=":443"; ma=2592000,h3-29=":443"; ma=2592000',
      'content-length': '606',
      'content-type': 'application/json; charset=UTF-8',
      date: 'Wed, 06 May 2026 03:03:15 GMT',
      server: 'ESF',
      'server-timing': 'gfet4t7; dur=6347',
      vary: 'Origin, X-Origin, Referer',
      'x-cloudaicompanion-trace-id': 'c31517cc8891f7fd',
      'x-content-type-options': 'nosniff',
      'x-frame-options': 'SAMEORIGIN',
      'x-xss-protection': '0'
    },
    status: 429,
    statusText: 'Too Many Requests',
    request: {
      responseURL: 'https://cloudcode-pa.googleapis.com/v1internal:streamGenerateContent?alt=sse'
    }
  },
  error: undefined,
  status: 429,
  Symbol(gaxios-gaxios-error): '6.7.1'
}
Here is a peer review of the provided research paper.

***

### Peer Review Report: "Directed Univalence for Non-Discrete Types: A No-Go Theorem and a Half-Reduction"

This report evaluates the paper's mathematical correctness, clarity, completeness, logical structure, and LaTeX quality.

---

### General Comments

The paper presents two significant results concerning the problem of directed univalence for non-discrete types in a simplicial/triangulated type-theoretic setting. It sharpens a previous "no-go observation" into a structural no-go theorem and proves one direction of a reduction conjecture, leveraging recent results in the field. The paper is well-structured, clearly motivated, and situates its contributions effectively within an ongoing research program. The honesty about the status of various claims (Theorem, Conjecture, Open) is commendable and a service to the reader. The overall quality is very high.

---

### Structured Feedback

#### **Critical Issues**

None identified. The core mathematical arguments appear sound, contingent on the correctness of cited external results (e.g., GWB 2024, Buchholtz--Gratzer 2025), which is standard practice.

#### **Major Issues**

1.  **Insufficient Rigor in Central Sub-Claim (Sec 5.3):** The proof of the main no-go theorem (\cref{thm:nogo}) hinges on a "Sub-claim" that the four GWB modalities are "0-coherent" and "cannot internalise the Segal predicate". The proof provided for this sub-claim is a high-level descriptive argument. While intuitively convincing to an expert, it lacks the formal rigor expected for a central pillar of the paper's main theorem.
    *   **Recommendation:** The argument should be expanded and formalized. For instance, the authors could explicitly define what it means for a modality to be "n-coherent" and then demonstrate that the definitions of the GWB modalities imply they are 0-coherent. Furthermore, showing concretely how these modalities fail to distinguish between a Segal and a non-Segal fibre would make the argument watertight. This is the most significant weakness of the paper and requires major revision to be considered complete.

#### **Minor Issues**

1.  **Clarity in Fibre Definition (Sec 5.2):** In the proof of \cref{nogo:fibre-prelim}, the description of objects in the fibre `\widetilde{Seg}_{\twoI}` could be clearer. The text states "A composable triple in this fibre is a triple of arrows `(B_1, f_1), (B_2, f_2), (B_3, f_3)`...". This phrasing is slightly ambiguous. An object in this fibre is a pair `(B, f)` where `B` is a Segal type and `f` is an arrow in `B`. The morphisms are between these pairs.
    *   **Recommendation:** Rephrase slightly for clarity, for example: "An object in `\widetilde{Seg}_{\twoI}` is a pair `(B, f)` where `B : Seg` and `f : ArrType(B)`. Consider three objects in this fibre: `O_1 = (P, f_1)`, `O_2 = (P, f_2)`, and `O_3 = (P, f_3)`, where `P` is the parallel pair type..."

2.  **Bibliographic Inconsistency (Sec 1.3 & Bibliography):** The introduction (Sec 1.3) explains that a previous open question was renumbered from `oq4...` to `OQ3`. However, the bibliography entry `\bibitem{VolIII-OQ3}` still uses the old slug `oq4-directed-univalence-non-discrete` in its GrokRxiv identifier.
    *   **Recommendation:** For consistency, update the bibliography entry to reflect the renumbering mentioned in the text, or add a note to the entry itself.

3.  **Ambiguous Term in Abstract:** The term "half-reduction" is used in the abstract without any immediate context. While it is fully explained in the paper, its meaning is not obvious from the abstract alone.
    *   **Recommendation:** Add a brief parenthetical explanation in the abstract, such as: "...we further prove the *forward direction* of the lax-pullback reduction conjecture (a 'half-reduction' theorem)..."

4.  **LaTeX and Formatting (Preamble & Page 1):**
    *   The "GrokRxiv" sidebar, while stylistically interesting, is non-standard for a traditional academic journal. If the paper is intended for such a venue, this should be removed. For an arXiv-style preprint, it is acceptable.
    *   The citation `[GWB2024]` refers to `(v3, January 2026)`. This is unconventional. A standard citation would just point to the arXiv identifier. While it fits the paper's internal timeline, it may be better to conform to standard citation practices.

5.  **Clarity of the `homtofun_fin` inverse (Sec 4.2):** The definition of the inverse `homtofun_fin(F)(t)` uses a piecewise construction. The paper notes that this is a valid extension term. A slightly more explicit justification could be helpful, perhaps by expanding on the properties of the `(t \equiv 0) \vee (t \equiv 1)` tope that make this construction work, especially for readers less familiar with the intricacies of STT.

---

### Final Verdict

The paper makes a clear and significant contribution to its field by establishing a formal no-go theorem for a major proof strategy and by proving a key reduction theorem. The results are well-motivated and clearly explained. The primary weakness is a lack of formal detail in the central argument of the no-go theorem. The other issues are minor and easily addressable.

**VERDICT: MAJOR REVISIONS**
