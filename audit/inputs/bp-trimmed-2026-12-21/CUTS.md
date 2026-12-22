# Editorial record

The comparison is between the numbered Markdown chapters of bp-consolidated-2026-12-21 and bp-trimmed-2026-12-21. Counts use wc -w, including formulas. The README, examination guide and this log are excluded. Each row gives the net reduction assigned to the edit, with the arithmetic shown to avoid charging a cross-reference twice.

| Original section | Net words removed | Disposition and repaired references |
|---|---:|---|
| Chapter 9 | 1,325 | Remove 1,611 words and move the 286-word counterexample from §A to the end of [§3.4](03-universality.md). Drop §§B, C and E. Fold §D limits into README. Remove the old contents entry and route README and the Exam A guide to §3.4. References to §9 of the channel lemma in Chapter 13 still refer to Chapter 12 and stay intact. |
| Chapter 10 | 1,377 | Remove alternative derivations including the short free-probability calculation. Replace the contents row and closing dependency statement with one attribution paragraph in README covering the alternative Haar and gap inputs, the source of the matrix norm, alignment and the known spectral upper edge. Remove the former guide's alternative-route references. The direct proofs remain in Chapters 3–4. |
| Chapter 11 §§11.3–6 and associated scope | 1,605 | Delete the 1,495-word qualitative extension. Keep §§11.1–2. Retitle Chapter 11 and remove the extra sign-test sentence in §11.1, the qualitative introduction in §11.2 and clauses at (2.5), the combined rate row, Chapter 3 and Chapters 4–5 (58 words net before the LASSO wording). The combined rate row is counted here once. Remove transfer references in Chapter 2 opening (14), Chapter 3 opening (10), Chapter 6 opening (16 net with the scope wording) and Chapter 8 §1 (12). Remove the README extension paragraph, retitle its contents entry, keep the limits sentence deferring the criterion and update the guide to §§11.1–2 only. |
| Chapter 2, finite error bound (2.6) | 481 | Remove 473 words at the end and trim 8 words following (2.5a). Remove the fixed-polynomial rate reference from README, the combined row in §11.2 (counted above) and the previous guide's rate checks. The guide now points to the qualitative induction. |
| Chapter 6 §6.5 | 390 | Compress 488 words to 118. Move the citation from §6 opening to §6.5 and replace the opening claim of a direct comparison by a pointer (20 words saved). Retain the reference in §6.2, Chapter 3 transfer on both branches and the §6.3 strict-failure witness. Update the README row and the Exam A guide. The citation is to Amelunxen–Lotz–McCoy–Tropp, Theorem II and Proposition 4.5. |
| Chapter 12 §10 | 287 | Delete only the final single-channel reduction. Chapter 13 has no reference to it. Keep Chapter 12 §§1–9 and all of Chapter 13 separate. The Exam B guide ends its Chapter 12 reading at §9. |
| Regression wording | −19 | Add 13 words net in Chapter 8 §1 and 6 in §11.1. Both and README point to the survey question on convex estimators without strong convexity and state that the ordinary LASSO result addresses part of it. Ordinary LASSO coefficient risk remains open. |
| **Total** | **5,446** | **28,762 to 23,316 words. Exam A has 15,349 and Exam B has 7,967.** |

## Dependency checks and restored text

**Restored after deletion — none.** The qualitative induction in Chapter 2 uses Chapter 1, (2.3)–(2.5a), the deletion norms and the selection lemma. In particular the two-site argument uses the synthesis and Frobenius estimates already present before the removed section. The final update comparison proves (2.2) there. The deleted quantitative corollary was never required.

The support-bit transfer and strict Haar failure argument were retained in §6.5 from the outset. The direct DCT-II proof via (S) and (2.5a) remains. Chapters 1, 4, 5, 7 and 13 match the consolidated copies byte for byte. Chapter 12 matches through the end of §9 apart from the blank line preceding the removed heading.

## Authorship and checks

Codex, GPT-6 family, single-agent editorial pass. High effort was requested and used for the dependency review. The precise deployment identifier and runtime effort setting are not exposed to the author. Checks were limited to editorial dependencies, local links, file comparisons, word counts and hashes. No new proof, experiment or build was undertaken.
