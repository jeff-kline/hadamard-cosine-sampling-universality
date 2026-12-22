# Release plan

Paper: "A geometric criterion for universality in Hadamard and cosine sampling" (title and abstract approved 21 Dec; audit/approved-prose-2026-12-21.md). Author: Jeffery Kline.
Source: audit/inputs/bp-trimmed-2026-12-21 (14 files; hashes in audit/INPUTS-2026-12-21.sha256).
Sequence (the author's standard prose-first release): prose checkpoint; paper draft; bounded audits; candidate freeze; tag and GitHub Release after authorization; Zenodo archive verification; site entry and living metadata; admitted-state audit.
License: GPL-3.0-only (author default).

## Gates

| Gate | Status | Notes |
|---|---|---|
| P1 prior work | OPEN | Priority review of 21 Dec found none of the principal claims in the sources searched. Rescan within 7 days before the tag, with logged queries (GitHub code and repos, Zenodo, arXiv, Hexagon, aiXiv, citers of Donoho–Tanner, Dudeja–Sen–Lu, Gorini–Jones–Kunisky–Pesenti). |
| A1 claims | OPEN | Source examined in two process-separated AI examinations. Manuscript end-to-end audit (audit/reports/e2e-manuscript-audit.md) and citation audit (audit/reports/citations.md) done; fixes applied (audit/reports/fix-log.md) and rechecked (audit/reports/fix-recheck-1.md). Pending: cold check of pass 2 and of the README; claims consistency across abstract, introduction, README and prior work. |
| R1 release | OPEN | Makefile, CITATION.cff, LICENSE, VERIFICATION, MANIFEST, CORRECTIONS, ADMISSION to be written. |

## Obstacle and reach

- Obstacle (CITED): Donoho–Tanner §1.1 (arXiv:0906.2530), "Characterize the universality class containing the standard Gaussian"; Dudeja–Sen–Lu p. 42, "easily verifiable deterministic conditions on the sensing matrix and the signal vector", with the all-ones action offered as "one possible explanation" (§6); Gorini–Jones–Kunisky–Pesenti printed p. 6, alignment with the all-ones vector proposed as the cause of first-order-method divergence. Corrected 21 Dec after the citation audit: Donoho–Tanner's "lack of fit" concerns finite-size effects they judge consistent with universality, so it is not cited as an obstacle.
- Reach (CHECKED): the orthonormal DCT-II (§11.1 exact norm; Exam A); the fixed-computation class (Ch. 3); strongly convex regression and the LASSO value, fit and prediction error (Ch. 8), which addresses part of the 2026 survey's question on estimators that are not strongly convex (arXiv 2605.05076v2, p. 30).

## Scope decisions

- Included: Ch. 1–8, §§11.1–11.2, and the two-row separation (Ch. 12–13) with its proof in appendices.
- Deferred: the class-wide variance criterion (V); Fourier sampling of real signals; several persistent correlations; Ch. 12 merger with Ch. 1–3.
