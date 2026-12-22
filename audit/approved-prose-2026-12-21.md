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
