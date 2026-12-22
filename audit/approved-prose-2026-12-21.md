# Approved prose

Approved by the author on 21 December 2026 ("i agree with this"). The title supersedes the earlier approved title "A geometric criterion for Gaussian universality of subsampled Hadamard and cosine transforms". Not yet applied to paper/main.tex, because a read-only recheck lane is auditing the current hash.

## Title — APPROVED

A geometric criterion for universality in Hadamard and cosine sampling

## Abstract — APPROVED

A recurring question in compressed sensing is when structured measurements recover sparse signals as well as Gaussian measurements. We give a simple geometric characterization for Hadamard and cosine transforms.

Let $H$ be a normalized real Hadamard matrix or the orthonormal discrete cosine transform of type II. Prescribe signs $\sigma\in\{-1,1\}^n$ in advance, and choose the signal support and measured rows independently and uniformly at random. We prove that basis pursuit follows the Gaussian phase transition at every pair of densities off the transition curve if and only if
$$
\frac{\|H\sigma\|_\infty}{\sqrt n}\longrightarrow 0.
$$
Geometrically, the largest absolute cosine between the prescribed sign vector and any row of the transform must tend to zero.

For Hadamard matrices, suppose instead that one absolute cosine tends to $r>0$ while the largest of the others tends to zero. Then the transition splits into two explicit thresholds, one below and one above the Gaussian threshold. Between them, recovery succeeds with high probability precisely when that row is measured. With two exceptional rows, even their cosines and joint sign-pattern frequencies need not determine the thresholds, as we show with two sign prescriptions on the same matrix.

The same criterion characterizes agreement with uniformly rotated projections for classes of fixed-length iterative algorithms and strongly convex regression problems. We also establish agreement for the LASSO's optimal value and in-sample prediction error.

## Placement rules

- The paper abstract is this text, with TeX spellings.
- The README introduction, from the status paragraph to the first `##` heading, is this text word for word, with GitHub math.
- Attribution stays in the introduction (author, 21 Dec).

## Repository name: APPROVED by the author, 21 December 2026

jeff-kline/hadamard-cosine-sampling-universality

## Abstract amendment — APPROVED by the author, 21 December 2026

"prediction error" → "in-sample prediction error" in the last sentence of the abstract (and the README introduction), matching Theorem B(ii). Applied above.

## Approved 22 December 2026: paragraph before Theorem D (replaces "Theorem D is stated precisely in Section 11.")

> Theorem C raises a natural question: when finitely many rows keep a nonvanishing cosine with the signs, are the thresholds determined by those cosines, perhaps together with the frequencies of the joint sign patterns? Theorem D answers no, already for two rows. In a single Hadamard matrix it gives two sign prescriptions that agree in both exceptional cosines, in every joint sign-pattern frequency and in the signed support masses, yet have different thresholds. Between the two thresholds, one prescription is recovered with probability tending to one whenever both distinguished rows are measured, while the other fails with probability tending to one even when all three named rows are measured. The difference lies in the product of the two exceptional rows: multiplying by it permutes the rows of $H$ in one case and spreads each remaining base row almost evenly over the base rows in the other. Beyond one exceptional row, recovery therefore depends on how the rows of the matrix multiply, not only on how the signs correlate with them. The gap between the thresholds is of order $r^8$, small but nonzero, and inside it the outcome is all or nothing. The precise statement is Theorem 11.1.

Pending the cold claims check of the introduction pass ("spreads almost evenly" vs the O(m^{-1/2}) bound; the conditional limits of Theorem 11.1).
