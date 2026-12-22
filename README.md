# A geometric criterion for universality in Hadamard and cosine sampling

Jeffery Kline

**Status: version 1.0.0 admitted 2026-12-22.** Tag [`v1.0.0`](https://github.com/jeff-kline/hadamard-cosine-sampling-universality/releases/tag/v1.0.0), version DOI [10.5281/zenodo.25533985](https://doi.org/10.5281/zenodo.25533985), all versions [10.5281/zenodo.25533984](https://doi.org/10.5281/zenodo.25533984). The archive has been verified. The proofs passed process-separated AI reviews; admission is a release decision, not peer review, and independent expert review is pending. [Read the paper (PDF)](paper/main.pdf) · [Release record](ADMISSION.md)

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

[Read the paper](paper/main.pdf) or [inspect the TeX source](paper/main.tex). Build it with `make paper`. Figure 1, on page 5, maps how the results depend on one another.

- Section 1 states the results and credits earlier work, and Section 2 fixes the setting.
- Sections 3 and 4 prove the tensor evaluation and the comparison with a uniformly rotated projection.
- Sections 5 and 6 prove the spectral bound and the reserve repair.
- Section 7 proves Theorem A, Section 8 Theorem C, Section 9 Theorem B(ii), and Section 10 treats the DCT-II.
- Section 11 states Theorem D, with proofs in Appendices A and B. Section 12 lists open problems.

The formalization is in [`lean/`](lean/) (Lean 4 with Mathlib). The CI build compiles every Lean file in it, contains no `sorry`, and its axiom report shows only `propext`, `Classical.choice` and `Quot.sound`.

| Result | Proof in the paper | Formalized in Lean 4 |
|---|---|---|
| Theorem A | yes | partial: the implication (3) ⇒ (1); statement (2) for Bernoulli sampling at constant rates, from four inputs that the paper derives from (1) and (S) (see below) |
| Theorem B | yes | partial: the variance step of the converses in (i) and (ii), at fixed counts and at constant Bernoulli rates (see below) |
| Theorems C and D (stated in full as Theorems 8.1 and 11.1) | yes | partial: the deterministic certificate and kernel-witness steps shared with Theorem A (see below) |
| Corollary 10.1 | yes | partial: its first sentence (the bounds (S) for the DCT-II) and the necessity half of its recovery criterion (see below) |
| Lemma 3.2 | yes | partial: polynomial forms of the derivative energy identity and the product bound used in its proof (see below) |
| Lemma 3.3 | yes | partial: polynomial forms of energy estimates used in its proof (see below) |
| Lemma A.1 | yes | partial: polynomial forms of the product bound and of Parseval for the base matrix, and the Cauchy–Schwarz bound on the crossed Gram term (see below) |
| Lemmas 3.1 and 6.1; Proposition 5.1 | yes | no |

No result depends on a numerical computation. Lean checks the necessity half of Theorem A, the deterministic steps that turn four probabilistic inputs into its statement (2) for Bernoulli sampling at constant rates, the variance step behind the converses of Theorem B, the DCT-II entry bounds and polynomial forms of the tensor energy estimates of Section 3. The rest (the pairing lemma and the limit laws for tensor evaluations, the Haar comparison of Section 4, the random-matrix spectral bound of Section 5, the reserve repair of Section 6, the Gaussian calibration of Section 7, the regression analysis of Section 9 and the threshold analysis of Sections 8, 11 and the appendices) is mostly probability and asymptotic analysis; formalizing it was outside the budget for this release.

The paper's proofs were checked by process-separated AI reviews ([examinations](audit/exams/README.md), [audits](audit/reports/)); independent human expert review is pending. See [Verification](VERIFICATION.md) and the [release record](ADMISSION.md).

- **Theorem A.** `necessity_fixedCount`, `necessity_bernoulli` and `necessity_bernoulli_rates` prove (3) ⇒ (1) for fixed counts and for Bernoulli sampling at constant rates or at rates tending to the limits, for every sequence of real orthogonal matrices; (S) is not assumed. `failure_fixedCount_of_not_diffuse` and `failure_bernoulli_of_not_diffuse` give an explicit instance of the failure of Section 7.4: if the sequence is not diffuse, they produce a cosine $c\in(0,1]$ that recurs infinitely often such that, at $\rho=1-c^2/8$ and $\delta=(1+\Delta(\rho))/2$, a pair above the curve, a feasible vector of strictly smaller $\ell_1$ norm exists with probability at least $(1-\delta)/2$ at all large orders at which some row has absolute cosine at least $c$. `sufficiency_of_inputs` proves success with probability tending to one above the curve, for Bernoulli sampling at constant rates, from three inputs taken as hypotheses: an approximate dual witness (Sections 7.2–7.3), a spectral gap on the support (Section 5) and the reserve repair of Lemma 6.1. `failure_below_of_input` proves strict failure with probability tending to one below the curve from a fourth input, an approximate kernel witness (Sections 7.2–7.3). The inputs are `WitnessAbove`, `GapInput`, `RepairInput` and `WitnessBelow` in `lean/SamplingBP/L4/Statements.lean`. Lean does not prove them, and it contains no example satisfying them; the paper proves them for diffuse sequences satisfying (S). Lean proves the deterministic steps between the inputs and the conclusions, including the dual-certificate criterion of Section 7.1 and the conversion of Section 6.4. Not formalized: statement (2) at fixed counts or at varying Bernoulli rates.
- **Theorem B.** `diagnostic_iff_diffuse_fixedCount` and `diagnostic_iff_diffuse_bernoulli` prove that the statistic $\sum_{a\in R}v_a^2$ of Section 4.4, with $v=U\mathbf 1/\sqrt n$ and $R$ the sampled rows, tends in probability to the sampling fraction if and only if $\|U\mathbf 1\|_\infty/\sqrt n\to0$, for fixed counts and for Bernoulli sampling at a constant rate, for every sequence of real orthogonal matrices $U$. The converse of (i) in Section 4.4 and the ridge converse of (ii) in Section 9 end with this step. Lean does not prove that the statistic equals $n^{-1}\mathbf 1^\top P\mathbf 1$, its rotated-projection limit, or the ridge risk identities.
- **Theorems C and D.** Their proofs end as that of Theorem A does, by turning an approximate witness into a dual certificate through reserve repair, or an approximate kernel witness into a strict decrease (Sections 8.3 and B.2). Lean checks these steps for every real orthogonal matrix, row set and support: `conversion`, `success_of_cert` and `injective_of_gap` (Sections 6.4, 7.1 and 7.3) and `strictFailure_of_kernel_witness` (Section 7.3). Nothing specific to one or two exceptional rows is formalized.
- **Corollary 10.1.** `dct_entryBounds` proves (S) with $K=\sqrt2$ and $L=1$ for the orthonormal DCT-II of every order, and `dct_entryBounds_signs` after any column sign changes. `dct_mul_transpose` proves the DCT-II orthogonal, so `necessity_fixedCount`, `necessity_bernoulli` and `necessity_bernoulli_rates` apply to it: success above the curve forces $\|H\sigma\|_\infty=o(\sqrt n)$. Sufficiency, and the computation and regression conclusions, are not formalized.
- **Lemma 3.3.** The files in `lean/SamplingBP/Mask/` model a symmetric tensor of degree at most $D$ as a polynomial, and `bracket_sum_toPoly` proves that their pairing is the starred inner product of Section 3.1. On polynomials they prove the derivative energy identity of Section 3.1, the product bound, the bound on mixed derivatives with the maximum taken before the sum, the Cauchy–Schwarz bound on the crossed Gram term, and collision cases (b), (c) and (d) of the proof of Lemma 3.3. The estimates are not restated for tensors, and the first lines of the display of deterministic estimates in that proof, collision case (a), the Gram identity, the leading-term bound (11) and the limit statements are not formalized.
- **Lemma 3.2.** Its deletion step uses the derivative energy identity (3) and the product bound, which Lean proves for polynomials (`sum_energy_pderiv`, `sum_energy_pderiv_toPoly`, `energy_mul_le`; see Lemma 3.3). The collision bound (5), the replacement and pairing steps, and the statement are not formalized.
- **Lemma A.1.** Appendix A uses the starred norm of Section 3.1 on labels $(a,\alpha)$, so the polynomial model of Lemma 3.3 applies. Claim 1 of Section A.4 uses the product bound and Parseval for the orthogonal base matrix $B$, which Lean proves for polynomials (`energy_mul_le`, `sum_energy_sum_smul`). `sum_abs_crossed_le`, a real inequality, is the Cauchy–Schwarz bound on the crossed Gram term in Section A.7, with $B$ in place of $U$. The rest of the proof, including the collision, reused-frequency and Gram estimates, is not formalized.

Jeffery Kline directed the work and used AI in deriving, checking and writing it.

## Citation

Jeffery Kline, *A geometric criterion for universality in Hadamard and cosine sampling*, version 1.0.0, [doi:10.5281/zenodo.25533985](https://doi.org/10.5281/zenodo.25533985). All versions: [doi:10.5281/zenodo.25533984](https://doi.org/10.5281/zenodo.25533984). See the [citation metadata](CITATION.cff) and [correction policy](CORRECTIONS.md).

The paper is also deposited on Hexagon as [hexagon:2612.06220](https://hexagonmath.org/abs/2612.06220) under CC BY 4.0. Hexagon does not assign DOIs, so please cite the version DOI.

## License

The paper and its source are available under GPL-3.0-only. The paper itself (`paper/main.tex` and `paper/main.pdf`) is also available under CC BY 4.0. [License](LICENSE) · [Citation metadata](CITATION.cff) · [Corrections and versions](CORRECTIONS.md)
