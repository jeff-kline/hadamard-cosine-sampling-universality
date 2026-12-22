# Writing lane brief: paper/main.tex · 21 December 2026

Working directory: the release workspace (repository root)

## Binding rules

- No Python, no numerical experiments, no Git operations, no network except reading a cited source's own page to copy a bibliographic entry.
- Write only paper/main.tex, Makefile, and audit/reports/writing-log.md. Do not edit audit/inputs/, audit/*.md or anything under private/.
- Transcribe; do not invent mathematics. Where a proof step needs more than the source and the named corrections below supply, insert `% WRITING-FLAG n: …` in main.tex and a matching row in the log. Do not patch a gap with a new argument.
- Never copy into any file a rating, grade, examiner exposure note or process history ("Exam A", "Codex", "examiner", "agent"). Files under private/exams/ contain such lines: use them only for the mathematical reconstructions they record.
- If the harness refuses a write, put the full text in your final message and say so.

## Inputs

- Source (authoritative): audit/inputs/bp-trimmed-2026-12-21/, chapters 01–08, 11, 12, 13, README.md. CUTS.md and REVIEW.md are author records, not paper content.
- Reconstructions you may use to write out the corrections below: private/exams/v8-exam-a/audit.md and private/exams/v9-exam-b/audit.md.
- Presentation model: ../hadamard-strong-asymptotic-freeness_release/paper/main.tex and Makefile. Copy their preamble, the running heads (left: short title; right: "Draft"), the title block and status-line style, theorem environments, bibliography style and the Role of AI section verbatim. Use the TeX installation's default fonts (no lmodern, no T1 fontenc). Write Đoković with the \Dbar macro if that name appears. No \newpage before sections, no name-and-date footer.
- Title and abstract: use audit/draft-prose-2026-12-21.md, title A, abstract as drafted. Both are unapproved and will be replaced; keep them in one place each.

## Structure

1. Introduction: the posed questions (Donoho–Tanner §1.1 and p. 45; Dudeja–Sen–Lu §6 p. 42; Gorini–Jones–Kunisky–Pesenti p. 9; the 2026 survey p. 30), the main results stated plainly as Theorems A–D, what is credited and not new, and a short dependency paragraph saying which results use the spectral gap and repair (success sides) and which do not (failure sides, necessity, regression).
2. Setting, hypotheses (S), the diffuseness condition and the Gaussian curve Δ.
3. Tensor evaluation and the reused mask (sources 01, 02, with (2.5a)).
4. Fixed computations and the Haar comparison (03, with the §3.4 remark).
5. The spectral bound (04).
6. Reserve repair (05).
7. Basis pursuit: the criterion and its converse (06).
8. One exceptional row (07, including §4 endpoints and §5 geometric meaning).
9. Regression and the LASSO (08).
10. The DCT-II (11 §§11.1–11.2, with the table).
11. Two exceptional rows: the statement, order of limits and interpretation in about one page; proofs in Appendix A (channel lemma, 12) and Appendix B (separation computations, 13 §§13.2–13.6).
12. Open problems: several persistent correlations; a class-wide variance criterion for general bounded-entry transforms; LASSO coefficient risk; finite-size rates; necessity of the off-diagonal derivative test in the channel lemma.
Role of AI (verbatim from the model), References.

## Corrections to fold in (from the two examinations; presentation only)

1. Chapter 2: enumerate the inherited-collision cases of (2.4) (the bad-entry types are named in the source; list each case and its bound, using the v8 audit's worked case as the template).
2. Chapter 1–2: state the pairing-merge step as a lemma: merging two tensors along all shared legs creates no self-edge, and some merge in a component of at least three vertices uses a proper cut.
3. §11.2: say the constants depend on L as well as K.
4. Chapter 7: state in the theorem that omitted-row failures are strict also at r = 1 (proved in its §4).
5. Chapter 12 §9: the references to "channels §3" and "unified §3" point to files that are not part of the source. Replace them with the two facts they supply, each proved from §9's own Hoeffding and union-bound paragraph and the §13.1 construction: (i) $B\operatorname{diag}(s)B^\top=\rho I+o(1)$ uniformly in operator entries; (ii) the nonconstant coefficients of $s\epsilon$ vanish uniformly. If either needs more than that paragraph, flag it.
6. Chapters 12–13: remove symbol overloads (s, h, A, G, D, F); keep a notation table in Appendix A.
7. Attribution: Chapter 5's spectral section reproves a known upper edge. Credit Jiang (Theorem 1.1, exact flatness) and Jiang–Xu (Theorem 4.1) as earlier proofs of that edge; the paper's proof does not use them.
8. Cite Amelunxen–Lotz–McCoy–Tropp, Theorem II and Proposition 4.5, for the Gaussian transition (the source's §6.5).

## Bibliography

Use only entries the source or reviews/bp-paper-related-work-draft-2026-12-21.md (one level up from the workspace, read-only) supports. That draft marks some entries [unchecked]; include an unchecked entry only if the paper needs it, and list it in the log as unchecked. Cite the author's strong-freeness paper by its version DOI 10.5281/zenodo.25382985.

## Report

audit/reports/writing-log.md: a source map (paper section → source chapter and section), every correction above with the line range where it landed, all WRITING-FLAGs, unchecked citations, and the page count from `make paper` (PDFLATEX=/opt/local/bin/pdflatex if `pdflatex` is not on PATH). Build with zero LaTeX warnings if possible; list any that remain.
