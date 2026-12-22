# Draft prose, 21 December 2026 — NOT APPROVED

## Title (pick one)

- A. Row correlations and Gaussian recovery for subsampled orthogonal transforms
- B. A row-correlation criterion for Gaussian recovery from subsampled Hadamard and cosine transforms
- C. A row-correlation criterion for universality in compressed sensing (Codex's working title)

Coordinator recommends A. C reads as covering all of compressed sensing.

## Abstract (draft)

Donoho and Tanner observed that basis pursuit with randomly chosen rows of a Hadamard or discrete cosine transform usually recovers sparse signals at the same densities as Gaussian measurements, reported departures for Hadamard ensembles, and asked for a characterization of the universality class of the Gaussian. Dudeja, Sen and Lu traced such departures to the action of the transform on the all-ones vector and asked for easily verifiable deterministic conditions on the matrix and the signal.

We give such a condition for normalized real Hadamard matrices and the orthonormal DCT-II. Fix the signs of the signal in advance, choose its support and the measured rows uniformly at random at fixed densities, and let its magnitudes be arbitrary. Then basis pursuit follows the Gaussian phase transition at every pair of densities off the transition curve if and only if the largest absolute cosine between the sign vector and a row of the transform tends to zero. Below the curve the signal is then not even a minimizer, and success at every point above the curve already forces the condition. This proves, for basis pursuit, the proposal of Gorini, Jones, Kunisky and Pesenti that alignment with the all-ones vector causes the departures.

The same condition is equivalent to agreement with a uniformly rotated projection for every fixed-depth computation built from coordinatewise Lipschitz maps and multiplication by the projection onto the measured rows. It also gives the rotated-projection limits for strongly convex regression and for the optimal value, fitted values and prediction error of the LASSO; the LASSO coefficient error is left open.

For Hadamard matrices with one persistent correlation, the transition splits into two explicit conditional thresholds, according to whether that row is measured, which straddle the Gaussian curve; between them the success probability tends to the sampling density. Two exceptional rows behave differently. In one Paley–Walsh matrix, two sign patterns with the same exceptional correlations, the same joint pattern frequencies and the same measured rows have thresholds that differ at eighth order in the correlations. The proofs are self-contained and give no convergence rates.

(About 300 words. Each sentence maps to: P1 — Donoho–Tanner §1.1 and p. 45, Dudeja–Sen–Lu §6 p. 42; P2 — Ch. 6 main theorem, §6.4 converse, §11.1, GJKP p. 9; P3 — Ch. 3, Ch. 8; P4 — Ch. 7, Ch. 13.)

## Abstract v1: REJECTED by the author, 21 Dec

Reasons: too long; buries the main results; "persistent correlation" is unclear; opening with names is a boring start, and name-dropping adds no content. Priority should be credited, but not that way.

## Abstract v2 (draft)

Randomly subsampled Hadamard and cosine transforms usually recover sparse signals by basis pursuit as well as Gaussian measurements do, but not always. We show that one number decides which: the largest absolute cosine between the signal's sign vector and a row of the transform. For real Hadamard matrices and the DCT-II, with signs fixed in advance and the support and measured rows chosen at random, basis pursuit follows the Gaussian phase transition at every pair of densities off the curve if and only if this cosine tends to zero. The same condition makes fixed iterative algorithms that reuse the measured rows, strongly convex regression, and the LASSO's optimal value and prediction error behave as they would with a uniformly rotated projection.

When one row of a Hadamard matrix keeps a cosine r > 0 with the signs, the transition splits into two explicit thresholds, for that row measured or not, which straddle the Gaussian curve. With two such rows the cosines no longer decide: in one Paley–Walsh matrix, two sign patterns with the same cosines, pattern frequencies and measured rows have different thresholds. These results answer questions of Donoho and Tanner and of Dudeja, Sen and Lu, and prove for basis pursuit a proposal of Gorini, Jones, Kunisky and Pesenti.

## Abstract v2 superseded (citation audit, verified by coordinator against sources)
- GJKP p. 9 "this behavior" = AMP divergence with structured matrices, not basis pursuit.
- Dudeja–Sen–Lu p. 42: "one possible explanation", "our hypothesis"; elastic-net deviations. Question quote verbatim.
- Donoho–Tanner: lack of fit "consistent with the weak universality hypothesis"; no basis-pursuit source for "but not always".

## Abstract v3 (draft)

Whether basis pursuit recovers sparse signals from randomly subsampled rows of a Hadamard or cosine transform as well as from Gaussian measurements depends on the signs of the signal. We show that one number decides: the largest absolute cosine between the signal's sign vector and a row of the transform. For real Hadamard matrices and the DCT-II, with signs fixed in advance and the support and measured rows chosen at random, basis pursuit follows the Gaussian phase transition at every pair of densities off the curve if and only if this cosine tends to zero. The same condition makes fixed iterative algorithms that reuse the measured rows, strongly convex regression, and the LASSO's optimal value and prediction error behave as they would with a uniformly rotated projection.

When one row of a Hadamard matrix keeps a cosine r > 0 with the signs, the transition splits into two explicit thresholds, for that row measured or not, which straddle the Gaussian curve. With two such rows the cosines no longer decide: in one Paley–Walsh matrix, two sign patterns with the same cosines, pattern frequencies and measured rows have different thresholds. This gives, for basis pursuit with these transforms, the easily verifiable deterministic condition that Dudeja, Sen and Lu asked for, and extends to basis pursuit the alignment mechanism that Gorini, Jones, Kunisky and Pesenti proposed for first-order methods.

## Author edits to v2/v3 (21 Dec)
"one number decides which" → "a simple characterization determines the behavior"; "For real Hadamard…" → "More precisely, …"; "keeps a cosine r > 0" unclear (one matrix keeps nothing); "straddle the Gaussian curve" unclear; "no longer decide": no cosine motivation.

## Abstract v4 (draft)

Whether basis pursuit recovers sparse signals from randomly subsampled rows of a Hadamard or cosine transform as well as from Gaussian measurements depends on the signs of the signal. We show that a simple characterization determines the behavior, in terms of the largest absolute cosine between the signal's sign vector and a row of the transform. More precisely, for real Hadamard matrices and the DCT-II, with signs fixed in advance and the support and measured rows chosen at random, basis pursuit follows the Gaussian phase transition at every pair of densities off the curve if and only if this cosine tends to zero as the dimension grows. The same condition makes fixed iterative algorithms that reuse the measured rows, strongly convex regression, and the LASSO's optimal value and prediction error behave as they would with a uniformly rotated projection.

For Hadamard matrices, suppose instead that the cosine with one row tends to r > 0 while the cosines with all other rows tend to zero. Then the transition splits into two explicit thresholds: one below the Gaussian threshold when that row is measured, and one above it when it is not. Two such rows can produce different thresholds even when their cosines, the frequencies of the joint sign patterns and the measured rows all agree; a family built from Paley and Walsh matrices shows this. This gives, for basis pursuit with these transforms, the easily verifiable deterministic condition that Dudeja, Sen and Lu asked for, and extends to basis pursuit the alignment mechanism that Gorini, Jones, Kunisky and Pesenti proposed for first-order methods.
