# Examination guide for the trimmed source

## Version boundary

This is an editorial derivative of bp-consolidated-2026-12-21, whose files and manifest remain unchanged. Its SHA256SUMS has SHA-256 4b9a54d5c4b08d34bd192059016551ede8b4ffaffe151984560b6e291b0bb6a9. The present source has its own manifest. Chapter numbers are preserved, with gaps at 9 and 10.

The scope is normalized real Hadamard matrices and the orthonormal DCT-II under (S). The exceptional-row law and the channel supplement require exact flatness. The earlier examinations covered other snapshots. The trimmed source awaits examination. The [cut log](CUTS.md) is editorial metadata, outside both mathematical packets.

## Changes

The mathematical chapters total 23,316 words by wc -w, down from 28,762. Approximate net reductions below include nearby reference changes and exclude the guide, README and cut log.

| Edit | Approximate words saved |
|---|---:|
| Move the deterministic-mark counterexample to §3.4 and drop the rest of the stress-test chapter | 1,325 |
| Condense the alternative proofs to attribution in README | 1,377 |
| Retain only the DCT-II calculation and entry-bound table in Chapter 11, with scope corrections elsewhere | 1,605 |
| Remove the separate quantitative polynomial conclusion | 481 |
| Compress the Gaussian benchmark in §6.5 | 390 |
| Remove the single-channel reduction at the end of Chapter 12 | 287 |

Clarifications of the regression scope add 19 words across Chapters 8 and 11. There are no new proof arguments. The main result, notation and reading map are in [README](README.md).

## Exam A — Chapters 1–8 and 11

1. Read [Chapter 6](06-recovery.md) for the theorem, [§11.1](11-variance.md) for the squared-entry norm and [Chapter 2](02-mask.md) for (S). Check the entry-bound table in §11.2 against the actual estimates.
2. Examine [Chapter 1](01-tensors.md) and Chapter 2 together. Check the order of deletion and pairing, synthesis and cut estimates, maximum before summation in (2.3), inherited collisions in (2.4), crossed Gram in (2.5) and normalization in (2.5a). Verify that the selection lemma and qualitative induction suffice for (2.2).
3. Check [Chapter 3](03-universality.md). Track the conditioning of the support bits separately from deterministic marks, the deferred Haar construction, count coupling, singular histories and the counterexample at the end of §3.4.
4. Check the direct edge proof in [Chapter 4](04-gap.md) and [reserve repair](05-repair.md). Check the fourth centered moment, fixed-count transfer and choice of residual before the reserve. Trace both witnesses in §§6.2–3, the finite converse and the Gaussian reference in §6.5. The strict-failure claim uses the Haar witness.
5. Read [Chapter 7](07-one-row.md) in full, including saturation, the all-ones case, disagreement sites and the ambient polar correction. Check [Chapter 8](08-regression.md) separately. The ordinary LASSO result addresses part of the survey question about convex estimators without strong convexity. Ordinary LASSO coefficient risk remains open.

## Exam B — Chapters 12–13

1. Read the statement and §§2–8 of [Chapter 12](12-channels.md) independently. Check dependence within a frequency, the derivative bound (10), the update comparison and the crossed term in (12). Distinguish the unrestricted mean test from the bounded exceptional square allowed for derivatives.
2. Check the two interfaces in Chapter 12 §9, including the character-sum reduction. The conclusion concerns scalar trajectories within a channel.
3. Examine [Chapter 13](13-separation.md) §§13.1–3 for the matching of prescriptions and the order of conditioning, thresholds and reserve sampling. The random-support repair and injectivity inputs come from Exam A, Chapters 4–5. The scalar calibration uses Chapter 6. Record these dependencies separately from the channel lemma.
4. Reconstruct the local branch and quadratic gaps in §13.5, the common scale in §13.4, and the identity and eighth-order coefficient in §13.6. Check the normalization of the two masses and the order of limits. There is no finite-size estimate.

Exam A stands without Exam B. Chapter 12 is retained as a separate proof through §9, and Chapter 13 is unchanged.
