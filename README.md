# A geometric criterion for universality in Hadamard and cosine sampling

Jeffery Kline

**Status.** Local draft for version 1.0.0, 21 December 2026. It has no tag, archive or DOI. The proofs passed process-separated AI reviews; they are not independent expert peer review, and admission is a release decision, not peer review. [Release plan](audit/RELEASE-PLAN.md)

A recurring question in compressed sensing is when structured measurements recover sparse signals as well as Gaussian measurements. We give a simple geometric characterization for Hadamard and cosine transforms.

Let $H$ be a normalized real Hadamard matrix or the orthonormal discrete cosine transform of type II. Prescribe signs $\sigma\in\lbrace -1,1\rbrace^n$ in advance, and choose the signal support and measured rows independently and uniformly at random. We prove that basis pursuit follows the Gaussian phase transition at every pair of densities off the transition curve if and only if

```math
\frac{\|H\sigma\|_\infty}{\sqrt n}\longrightarrow 0.
```

Geometrically, the largest absolute cosine between the prescribed sign vector and any row of the transform must tend to zero.

For Hadamard matrices, suppose instead that one absolute cosine tends to $r>0$ while the largest of the others tends to zero. Then the transition splits into two explicit thresholds, one below and one above the Gaussian threshold. Between them, recovery succeeds with high probability precisely when that row is measured. With two exceptional rows, even their cosines and joint sign-pattern frequencies need not determine the thresholds, as we show with two sign prescriptions on the same matrix.

The same criterion characterizes agreement with uniformly rotated projections for classes of fixed-length iterative algorithms and strongly convex regression problems. We also establish agreement for the LASSO's optimal value and in-sample prediction error.

## What is new

Before this paper, Amelunxen, Lotz, McCoy and Tropp located the Gaussian phase transition of basis pursuit. Donoho and Tanner's experiments supported the same transition for structured ensembles, including Hadamard ensembles, and they asked to characterize the universality class containing the standard Gaussian. Dudeja, Sen and Lu proved universality for designs made sign-invariant by random signs, and asked for easily verifiable deterministic conditions on the sensing matrix and the signal. Gorini, Jones, Kunisky and Pesenti proposed that alignment with the all-ones vector causes first-order methods to diverge with structured matrices.

| Question | Before this paper | This paper |
|---|---|---|
| Gaussian phase transition of basis pursuit | Located for Gaussian measurements (Amelunxen, Lotz, McCoy and Tropp, Theorem II and Proposition 4.5) | Used as the benchmark; not claimed as new |
| Universality without random signs | Proved for sign-randomized designs (Dudeja, Sen and Lu, Theorems 1 and 3); deterministic conditions on the matrix and the signal asked for (their p. 42) | For Hadamard and DCT-II rows with signs prescribed in advance and a uniformly random support, a condition on the matrix and the signs alone: the cosine criterion is necessary and sufficient for the Gaussian transition at every pair of densities off the curve (Theorem A), and, for signals with i.i.d. entries, gives rotated-projection limits for strongly convex regression (Theorem B(ii)) |
| Alignment with the all-ones vector | Proposed as the cause of first-order-method divergence, with Haar-type dynamics after puncturing (Gorini, Jones, Kunisky and Pesenti, p. 6 and Theorem 1.6) | The corresponding criterion for row-sampled projections, for fixed computations (Theorem B(i)) and for basis pursuit (Theorem A) |
| The LASSO with semi-random designs | For semi-random designs, the survey of Maleki et al. records results restricted to strongly convex M-estimators and asks about estimators that are not strongly convex (§4.5.3, p. 30) | For row samples of matrices satisfying (S), with design signs fixed in advance, signals with i.i.d. entries, Gaussian noise and the cosine criterion: the LASSO's optimal value, fitted values, in-sample prediction error and normalized $\ell_1$ norm (Theorem B(ii)); LASSO coefficient risk remains open |

The paper contributes the following.

- **The criterion for basis pursuit (principal result, Theorem A).** Let $H_n$ be normalized real Hadamard matrices, orthonormal DCT-II matrices, or real orthogonal matrices satisfying conditions (S): a bound on the entries, and a bound on the operator norm of the matrix of squared entries minus $J_n=\mathbf 1\mathbf 1^\top/n$. Fix signs before sampling, sample a uniform support and uniform rows at densities $\rho$ and $\delta$, and give the signal arbitrary positive magnitudes. Then the largest absolute cosine tends to zero if and only if basis pursuit follows the Gaussian law at every pair off the curve, and if and only if it succeeds at every pair above the curve. Below the curve the signal is then not even a minimizer. The converse uses only orthogonality.
- **Computations and regression (Theorem B).** The same condition is equivalent to agreement with a uniformly rotated projection for every fixed computation of the class in Section 4.3, built from coordinatewise Lipschitz maps of independent site data and multiplication by the projection onto the measured rows. Under it, strongly convex regression and the LASSO quantities in the table have their rotated-projection limits.
- **One exceptional row (Theorem C).** For Hadamard matrices with one cosine tending to $r>0$ and the others uniformly to zero, two explicit thresholds $d_+<\Delta(\rho)<d_-$ govern recovery when that row is measured and when it is omitted; between them the success probability tends to $\delta$.
- **Two exceptional rows (Theorem D).** On a Hadamard matrix of order $2(p+1)$ built from a Paley matrix and the $2\times2$ Walsh matrix, two sign prescriptions agree in both exceptional cosines, in all joint sign-pattern frequencies and in the signed support masses, yet, conditional on measuring both distinguished rows, their thresholds differ at order $r^8$ for every sufficiently small fixed $r$.
- **The DCT-II (Corollary 10.1).** The orthonormal DCT-II satisfies (S) with $K=\sqrt2$ and $L=1$, so Theorems A and B apply to it.

The following are not new.

- The spectral upper edge used on the success side was proved before this work by Jiang for exactly flat matrices, and by Jiang and Xu, whose Theorem 4.1, applied conditionally on the row mask, already gives the bound of Section 5. The paper gives a self-contained proof.
- For matrices built from a delocalized orthogonal matrix, such as a Hadamard or Fourier matrix, and independent uniformly random signed permutations, Wang, Zhong and Fan proved that approximate message passing follows the state evolution of the orthogonally invariant model. With a random 0/1 diagonal, their model contains the projection onto randomly sampled rows conjugated by a uniformly random signed permutation. In Theorem B(i) the signs are fixed and the only randomness in the matrix is the row sample.
- The reserve repair develops the independent row batches and clipping of Chen, Zhang, Ji, Dong and Liu.
- The diagonal case of Kline's strong-freeness theorem ([doi:10.5281/zenodo.25382985](https://doi.org/10.5281/zenodo.25382985), Corollary 3) gives an alternative proof of the support gap.

These statements are bounded by the sources we searched. The [prior-work record](audit/P1-SEARCH-LOG.md) lists the searches, and the [priority report](audit/reports/priority.md) the closest sources.

## Earlier work

The Gaussian transition at $\Delta(\rho)$ is the statistical-dimension threshold of Amelunxen, Lotz, McCoy and Tropp. Donoho and Tanner observed it in experiments with many structured ensembles and judged the small-size discrepancies "consistent with the weak universality hypothesis". Monajemi, Jafarpour, Gavish and Donoho, with the Stat 330/CME 362 Collaboration, found the Gaussian transition empirically for many deterministic matrices, and observed that for several of them, among them a spikes-and-Hadamard frame, signals with nonnegative coefficients showed the nonnegative transition although the solver did not assume nonnegativity. Dudeja, Sen and Lu offered the action of their unsigned spikes-plus-Hadamard and row-subsampled DCT designs on the all-ones vector as "one possible explanation" of deviations in their elastic-net simulations. The full credit, with page and theorem numbers, is in Section 1 of the paper.

## Paper

[Read the paper](paper/main.pdf) or [inspect the TeX source](paper/main.tex). Build it with `make paper`. Figure 1, in Section 1, maps how the results depend on one another.

- Section 1 states the results and credits earlier work, and Section 2 fixes the setting.
- Sections 3 and 4 prove the tensor evaluation and the comparison with a uniformly rotated projection.
- Sections 5 and 6 prove the spectral bound and the reserve repair.
- Section 7 proves Theorem A, Section 8 Theorem C, Section 9 Theorem B(ii), and Section 10 treats the DCT-II.
- Section 11 states Theorem D, with proofs in Appendices A and B. Section 12 lists open problems.

| Result | Proof in the paper | Formalized in Lean 4 |
|---|---|---|
| Theorems A–D | yes | no |
| Corollary 10.1 and Theorems 8.1 and 11.1 | yes | no |
| Lemmas 3.1–3.3, 6.1 and A.1; Proposition 5.1 | yes | no |

No result depends on a numerical computation, and there is no Lean formalization.

The paper's proofs were checked by process-separated AI reviews ([examinations](audit/exams/README.md), [audits](audit/reports/)); independent human expert review is pending. See [Verification](VERIFICATION.md) and the [release record](ADMISSION.md).

Jeffery Kline directed the work and used AI in deriving, checking and writing it.

## License

The paper and its source are available under GPL-3.0-only. [License](LICENSE) · [Citation metadata](CITATION.cff) · [Corrections and versions](CORRECTIONS.md)
