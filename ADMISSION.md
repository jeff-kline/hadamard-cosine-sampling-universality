# Release record

Current verdict: NOT YET ADMITTED

22 December 2026. This is the release candidate for version 1.0.0 of *A geometric criterion for universality in Hadamard and cosine sampling*. The author approved the following on 21 December 2026 ([approved text](audit/approved-prose-2026-12-21.md)):
- the title;
- the abstract, which is also the README introduction;
- the repository name.

On 22 December 2026 the author approved the introduction pass (definitions before Theorems A and B, the numbered questions, the opening of Theorem D and the paragraph before it), the fixes from claims check 4 and the Theorem B wording, recorded in the same file.

| Gate | Result | Evidence |
| --- | --- | --- |
| P1 · Prior work and attribution | PARTIAL (searches not performed are listed below) | See below. |
| A1 · Claims and verification | PASS (pending final rerun at freeze) | See below. |
| R1 · Reproduction and archive | PENDING (tag, archive, DOI) | `make paper` builds the PDF reproducibly; `make lean` rebuilds the Lean project and compares its axiom report with the one pinned from CI; `MANIFEST.sha256` lists the tracked files. Tag, archive and DOI are pending. [Verification](VERIFICATION.md) |

**P1.** A logged rescan on 21 December 2026 ([log](audit/P1-SEARCH-LOG.md), [report](audit/reports/priority.md)) refreshed an earlier screen made the same day. It covered:
- GitHub repositories and code, with a passing positive control;
- Zenodo;
- recent arXiv listings in math.PR, cs.IT, math.ST and stat.ML;
- the Hexagon listings for November and December 2026, and aiXiv;
- the works citing Dudeja, Sen and Lu and the works citing Gorini, Jones, Kunisky and Pesenti, screened by title and abstract, and the citers of Donoho and Tanner since 2025;
- the workspace.

It found no earlier statement of Theorems A, C or D, of Theorem B(ii) for these designs, or of the criterion for the DCT-II. For Theorem B(i) it found partial overlap only: Gorini, Jones, Kunisky and Pesenti prove sufficiency for punctured full matrices, and Wang, Zhong and Fan and Dudeja, Sen and Lu prove universality with random signs. The paper credits:
- Amelunxen, Lotz, McCoy and Tropp for the Gaussian transition;
- Donoho and Tanner, and Monajemi, Jafarpour, Gavish and Donoho, for the experiments;
- Dudeja, Sen and Lu, and Gorini, Jones, Kunisky and Pesenti, for the questions and the proposed mechanism;
- Wang, Zhong and Fan for universality with random signed permutations;
- Jiang, and Jiang and Xu, for the spectral upper edge, which Jiang and Xu's theorem already gives conditionally on the row mask;
- Chen, Zhang, Ji, Dong and Liu for the batches and clipping behind the reserve repair.

Not performed:
- the arXiv export API, which robots.txt disallows (the listings were read through OAI-PMH);
- citer searches for Jiang and for Jiang and Xu, whose preprints no index returned;
- the citers of Donoho and Tanner before 2025;
- full texts of citing works beyond their abstracts;
- Google Scholar, zbMATH, MathSciNet and IEEE Xplore.

The Zenodo record API was queried, although robots.txt disallows `/api` for crawlers; it is Zenodo's documented client API.

The Weil bound is cited to Lidl and Niederreiter, Theorem 5.41. That theorem number is corroborated by two papers that cite it for this form (arXiv:2007.04859, Theorem 2.4; arXiv:1205.1069), but the book itself was not opened. The proof needs only a bound of order $\sqrt p$.

**A1.**
- **Examinations of the frozen source** ([reports](audit/exams/README.md)). Two process-separated AI examinations, each an initial attack sealed before a proof audit. Exam A covered Theorems A and B, the one-row thresholds and the DCT-II. Exam B covered the two-row separation, including a blind computation of its leading coefficient. Both passed. Their corrections are applied in the paper.
- **End-to-end audit of the assembled paper** ([report](audit/reports/e2e-manuscript-audit.md)). It found no mathematical error and no gap. It found one overclaim, the model in Theorem B(ii), plus wording and reference fixes.
- **Citation audit** against the source documents ([report](audit/reports/citations.md)). It corrected the attributions to Gorini, Jones, Kunisky and Pesenti, to Dudeja, Sen and Lu, to Donoho and Tanner, and to Jiang and Jiang and Xu.
- **Fixes and rechecks.** The fixes are listed in the [fix log](audit/reports/fix-log.md). Cold rechecks: [recheck](audit/reports/fix-recheck-1.md) and claims checks [1](audit/reports/claims-check-1.md), [2](audit/reports/claims-check-2.md), [3](audit/reports/claims-check-3.md), [4](audit/reports/claims-check-4.md) and [5](audit/reports/claims-check-5.md). The last two checked the introduction changes of 22 December; the second of them found nothing that must be fixed.
- **Lean formalization.** Two cold statement-fidelity audits ([S-01](audit/lean-fidelity-S-01.md), [DML-01](audit/lean-fidelity-DML-01.md)) found nothing that must be fixed. Three rounds of a cold check of every sentence that describes the formalization ended with a round that found nothing that must be fixed ([report](audit/lean-prose-check.md); rounds [1](audit/lean-prose-check-r1.md) and [2](audit/lean-prose-check-r2.md)). The CI evidence is in [Verification](VERIFICATION.md).
- **Fonts.** Figure 1 had one Type 3 bitmap font from text-mode section signs; they are now set in math mode, and every font in the PDF is Type 1.

**Obstacle and reach.**
- **Obstacle: CITED.**
  - Donoho and Tanner (arXiv:0906.2530, §1.1): "Characterize the universality class containing the standard Gaussian".
  - Dudeja, Sen and Lu (p. 42) ask for "easily verifiable deterministic conditions on the sensing matrix and the signal vector".
  - Gorini, Jones, Kunisky and Pesenti (p. 6) propose alignment with the all-ones vector as the cause of first-order-method divergence.
- **Reach: CHECKED.**
  - The orthonormal DCT-II satisfies the hypotheses (Corollary 10.1).
  - The same criterion governs fixed computations (Theorem B(i)).
  - It gives the LASSO's optimal value and prediction error for these designs (Theorem B(ii)), which addresses part of the question that the 2026 survey of Maleki et al. poses for semi-random designs (§4.5.3, p. 30).

**Scope.** Theorems A–D and Corollary 10.1, with the supporting results of Sections 2–11 and Appendices A and B. The class-wide variance criterion, several persistent correlations, LASSO coefficient risk and convergence rates are open problems (Section 12).

**Repository.** The repository is jeff-kline/hadamard-cosine-sampling-universality on GitHub, private from 21 December 2026 and public since 22 December 2026; the Lean formalization was developed on its `lean` branch and merged into `main` on 22 December 2026 in merge commit e184e86 (branch tip 88815ec). The archive route is Zenodo's GitHub integration. The author controls visibility, push, tag, release, DOI and the site entry.

Admission is a release decision. It is not peer review and not a certificate of correctness.
