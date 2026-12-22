# Release record

**Current verdict: ADMITTED.** Version 1.0.0, 22 December 2026 (Chicago). Jeffery Kline. Admission is a release decision, not peer review or a certificate of correctness. Independent human expert review remains outstanding.

22 December 2026. This is the record for version 1.0.0 of *A geometric criterion for universality in Hadamard and cosine sampling*. The author approved the following on 21 December 2026 ([approved text](audit/approved-prose-2026-12-21.md)):
- the title;
- the abstract, which is also the README introduction;
- the repository name.

On 22 December 2026 the author approved the introduction pass (definitions before Theorems A and B, the numbered questions, the opening of Theorem D and the paragraph before it), the fixes from claims check 4 and the Theorem B wording, recorded in the same file.

| Gate | Result | Evidence |
| --- | --- | --- |
| P1 · Prior work and attribution | PARTIAL (searches not performed are listed below) | See below. |
| A1 · Claims and verification | PASS | See below. |
| R1 · Reproduction and archive | PASS | `make paper` builds byte-identical PDFs twice, also from a clean `git archive` extraction and from the Zenodo archive; `make lean` rebuilds the Lean project and compares its axiom report with the one pinned from CI; `MANIFEST.sha256` lists the tracked files. Tag, archive and DOI: see Publication below. [Verification](VERIFICATION.md) |

Hexagon deposit: [hexagon:2612.06220v1](https://hexagonmath.org/abs/2612.06220), 22 December 2026, CC BY 4.0, subject math.IT with cross-lists math.PR and math.ST. Hexagon compiled it from the uploaded source, `main.tex` (byte-identical to `paper/main.tex` at commit `a9d6449`); its text is identical to the living PDF apart from Hexagon's identifier stamp.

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

**Publication.**
- GitHub published v1.0.0 on 22 December 2026. The annotated tag `v1.0.0` (tag object e9bb9d7, tagger the author's GitHub noreply identity) points to commit 6f80cffe98b634462f0b7bb677142e81f8242569. [Release](https://github.com/jeff-kline/hadamard-cosine-sampling-universality/releases/tag/v1.0.0)
- Zenodo record 25533985, published 22 December 2026: version DOI [10.5281/zenodo.25533985](https://doi.org/10.5281/zenodo.25533985), all versions [10.5281/zenodo.25533984](https://doi.org/10.5281/zenodo.25533984). Title, creator, version v1.0.0, license GPL-3.0 and resource type match; the DOI resolves.
- The Zenodo file `jeff-kline/hadamard-cosine-sampling-universality-v1.0.0.zip` (1174758 bytes, MD5 ee6cf5d8f7f03ce8acf44f00dc5e002b, SHA-256 c9da1180e54266fad05c87f480fa0fa763338a5a0e13eec45230e7a88e7fb82c) is byte-identical to the GitHub `zipball/v1.0.0` downloaded twice and pinned before the release. As a secondary check, `git archive v1.0.0` (zip, 1171248 bytes) gave identical bytes twice; it is not expected to equal the provider zipball.
- `make paper` on the extracted Zenodo archive reproduces the tagged PDF (SHA-256 329139f7ce43fdcaa04535873eea9a148fdef96eec143825b4620fcacb48167c), and every hash in its `MANIFEST.sha256` verifies.
- Site entry: [jeff-kline.github.io](https://jeff-kline.github.io/#project-hadamard-cosine-sampling-universality), commit 704df26, deployed and read back on 22 December 2026, with the repository link and the version DOI.

Admission is a release decision. It is not peer review and not a certificate of correctness.
