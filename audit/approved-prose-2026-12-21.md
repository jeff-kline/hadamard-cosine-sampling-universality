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

## Approved 22 December 2026: introduction pass (author: "approved, apply all five")

1. Hypotheses paragraph with the (S) display before Theorem A; Section 2 points back.
2. Computations paragraph before Theorem B; Theorem B(i) says "every fixed computation"; Section 4.3 points back.
3. Theorem D opens with its conclusion ("The two exceptional row correlations, the joint sign-pattern frequencies and the signed support masses do not determine the basis-pursuit thresholds. Precisely, ...").
4. The Theorem D paragraph approved above.
5. Numbered questions (Q1)–(Q3) (DSL p. 42 twice, survey p. 30), first paragraph split after the Donoho–Tanner sentences; "the survey's question" becomes "(Q3)".
Wording as shown to the author in the session on 22 December 2026 (copy in the coordinator's draft).

## Approved 22 December 2026: fixes from claims check 4 (author: "apply as written")

1. "even when all three named rows are measured" -> "even when the distinguished rows of both prescriptions, three rows in all, are measured".
2. "the results allow" -> "Theorems A and B allow".
3. "recovery therefore depends on how the rows of the matrix multiply, not only on how the signs correlate with them" -> "the correlations therefore do not fix recovery; in this example the difference comes from how the rows of the matrix multiply".
4. "spreads each remaining base row almost evenly over the base rows" -> "gives each remaining base row correlations of order $m^{-1/2}$ with every base row".
5. "(Q3) Maleki et al., for semi-random designs," -> "(Q3) Maleki et al., in a 2026 survey, for semi-random designs,".
Coordinator correction to item 4, reported to the author: $m^{-1/2}$ -> $n^{-1/2}$, because in Section 1 $m$ is the number of measured rows; here $n=2m$ with $m$ the base order of Section 11, so the bound is the same.

## Approved 22 December 2026: Theorem B wording (author: "1 > yes")

Theorem B: "the span of independently sampled rows of $U$" -> "the span of sampled rows of $U$" (fixed-count sampling draws rows without replacement, so they are not independent).

## Approved 22 December 2026: outside reader's items 2 and 3 (author: "approve the recommendations")

2. Paragraph before Theorem D: "correlations of order $n^{-1/2}$" -> "correlations of magnitude $O(n^{-1/2})$" (some of these correlations are exactly zero). The reader's optional additional sentence for Theorem D was not part of the recommendation and is not applied.
3. "What is credited" renamed "Relation to earlier work"; the paragraph is split into three (the transition and the proposed mechanism; signed-permutation models; the spectral bound and other tools), with no wording change.

## Approved 22 December 2026: site entry (author: "use strongly convex regression, then do the admission bundle")

Title: A geometric criterion for universality in Hadamard and cosine sampling

Blurb: the author's own text, with "regression" changed to "strongly convex regression" at the coordinator's suggestion. When do structured measurements recover sparse signals as well as Gaussian ones? For Hadamard and cosine transforms, we show that the answer depends on a simple geometric quantity – the largest absolute cosine between the signal's prescribed sign vector and any row of the transform. With randomly chosen support and measured rows, basis pursuit follows the Gaussian phase transition at every density pair off the curve exactly when this cosine tends to zero. A single exceptional Hadamard row can split the transition into two thresholds. Between them, recovery succeeds with high probability precisely when that row is measured. With two exceptional rows, even their cosines and joint sign-pattern frequencies need not determine the outcome. The criterion answers two questions of Dudeja, Sen and Lu for these designs and extends to fixed-length iterative algorithms and strongly convex regression. Parts of the proofs are formally verified in Lean 4.
