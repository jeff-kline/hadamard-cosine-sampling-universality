# A row-correlation criterion for universality in compressed sensing

Trimmed mathematical source · 21 December 2026 · Working version for examination

## Main result

We consider **normalized real Hadamard matrices and the orthonormal DCT-II**. Fix a sequence $H_n$ from either family. Fix signs $\sigma_n\in\{-1,1\}^n$ before sampling. Independently sample a uniform support of limiting density $\rho$ and a uniform set of distinct rows of limiting density $\delta$, both strictly between zero and one. On the support give the signal the prescribed signs and arbitrary positive magnitudes. Use ordinary real basis pursuit, with no sign information given to the solver.

The following statements are equivalent.

1. The maximum absolute correlation of the prescribed signs with a row tends to zero,
$$
 \gamma_n=\frac{\|H_n\sigma_n\|_\infty}{\sqrt n}\longrightarrow0 .
$$
2. At **every** fixed pair of densities off the Gaussian curve
$$
 \Delta(\rho)=\min_{\tau\ge0}\{\rho(1+\tau^2)+(1-\rho)\mathbb E(|Z|-\tau)_+^2\},
 \qquad Z\sim N(0,1),
$$
the Gaussian recovery law holds. Above the curve the target is the unique minimizer with probability tending to one. Below the curve a strictly better feasible vector exists with probability tending to one.
3. At every fixed pair strictly above the curve the success probability tends to one.

The statement also holds for independent Bernoulli sampling. The quantifier across densities matters. One persistent correlation already creates a failure above the Gaussian curve **at some sufficiently dense support**. There is no converse at each individual sparsity and no claim on the boundary. Magnitudes can vary simultaneously on the sampled signed support. The mask is not asserted to work for all choices of signs.

## A direct argument shared by the two transforms

Write $B_{ai}=H_{ai}^2$ and $J_n=\mathbf1\mathbf1^\top/n$. The direct theorem assumes the entry and squared-entry bounds
$$
 \max_{a,i}|H_{ai}|\le K/\sqrt n,\qquad
 \|B-J_n\|_{\rm op}\le L/\sqrt n \tag{S}
$$
for fixed constants. Column sign changes preserve both. For Hadamards $B=J_n$. For DCT-II the second norm is exactly $1/\sqrt n$ for $n\ge3$ and zero for $n=1,2$. See [§11.1](11-variance.md) for the calculation. Thus the DCT-II result applies along arbitrary increasing dimensions.

The critical estimate is [Chapter 2, (2.5a)](02-mask.md). The leading covariance at a site is a weighted average of Fourier energies. The deterministic estimates already bound the Euclidean norm of the energy vector by $O(n\epsilon_n)$. The second bound in (S) makes the departure from the common average $O(\epsilon_n)$ in root mean square over sites.

## Related conclusions and limits

| Result | Scope |
|---|---|
| [Fixed computations](03-universality.md) | In sign-adjusted coordinates, diffuseness is equivalent to agreement with a Haar projection for every fixed finite computation in §3.3. A single empirical mean detects necessity. |
| [Strong convexity and ordinary LASSO](08-regression.md) | Strongly convex separable penalties give the Haar coefficient risk. Ordinary LASSO gives the value, fitted law, prediction error and normalized one-norm. This addresses part of the [survey's question about convex estimators without strong convexity](https://arxiv.org/pdf/2605.05076v2#page=30). Coefficient risk for ordinary LASSO remains open. |
| [One persistent correlation](07-one-row.md) | For real Hadamards under the one-row hypothesis, the two conditional thresholds straddle the Gaussian curve. In between, the success probability tends to the sampling fraction. |
| [Two exceptional correlations](13-separation.md) | One same-matrix example on a Paley base with two Walsh channels. Matching exceptional coefficients, pattern frequencies and observation statuses do not determine the thresholds. The gap has order $r^8$ at small fixed biases on a fixed ray. There is no finite-size estimate. |

The last two rows concern Hadamard matrices. Only the first two and the full-diagram criterion are asserted here for DCT-II. Throughout, the benchmark for regression and computation is a uniformly rotated orthogonal projection. For noiseless basis pursuit only its kernel matters, so it also gives the i.i.d. Gaussian benchmark.

## Reading and proof dependencies

Start with [Chapter 6](06-recovery.md) for the main theorem and [Chapter 11](11-variance.md) for the cosine calculation and exact hypotheses. Chapter numbers follow the consolidated source. Exam A covers Chapters 1–8 and 11. Exam B covers Chapters 12–13.

| Component | Inputs and role |
|---|---|
| [1. Tensor evaluation](01-tensors.md) | Independent standardized row variables. Deletion, Gaussian replacement, pairing, Hermite comparison. |
| [2. Reusing one mask](02-mask.md) | Chapter 1 and (S) for the direct route. Includes the original exact-flat case $L=0$. |
| [3. Computations](03-universality.md) | Chapter 2 plus a direct Haar construction. Includes the calibrated scalar iteration and the two-step counterexample in §3.4. |
| [4. Spectral estimate](04-gap.md) | Independent selectors and entry bound $K/\sqrt n$. Direct proof of a known upper edge. |
| [5. Reserve repair](05-repair.md) | Entry bound and Chapter 4 for support interpolation. Empty-support correction needs no spectral input. |
| [6. Basis pursuit](06-recovery.md) | Above the curve use Chapters 1–5. Strict failure below uses Chapters 1–3. Necessity uses orthogonality alone. §6.5 cites the Gaussian transition and retains the Haar witness for strict failure. |
| [7. One row](07-one-row.md) | Chapters 3, 5 and 6 in the exactly flat case. Only success uses the support spectral input. |
| [8. Regression](08-regression.md) | Chapter 3 and an independent empty-support estimate. No spectral input. |
| [11. Cosine transform and entry bounds](11-variance.md) | §11.1 verifies (S) directly. §11.2 maps uses of flatness. |
| [12. Channel lemma](12-channels.md) | Self-contained fixed-channel scalar lemma for normalized real Hadamard bases. |
| [13. Separation](13-separation.md) | Chapter 12, random-support repair, elementary Paley construction and the classical Weil bound. |

Chapters 12–13 are removable together. Chapters 4–5 need only the entry bound $K/\sqrt n$. The one-row law and the channel results require exact flatness. Chapter 7 gives no classification for multiple persistent correlations. The source gives no convergence rates for the iteration laws or recovery probabilities. The results concern fixed depths and strict inequalities, with no efficiency guarantee, general deterministic-support assertion or complex Fourier theorem. A class-wide variance criterion for general bounded-entry transforms is deferred to later work.

See the [examination guide](REVIEW.md) and [editorial record](CUTS.md). The previous examinations concern earlier versions.

## Attribution

[Donoho and Tanner](https://arxiv.org/abs/0906.2530) motivate the universality question. [Dudeja, Sen and Lu, §6](https://arxiv.org/pdf/2208.02753#page=40) and [Gorini, Jones, Kunisky and Pesenti](https://arxiv.org/pdf/2604.11729#page=9) discuss the alignment mechanism. For exact flatness, [Dudeja, Sen and Lu, Theorem 3](https://arxiv.org/pdf/2208.02753#page=24) gives an alternative Haar identification via random signing. Their [matrix norm convention on p. 9](https://arxiv.org/pdf/2208.02753#page=9) is $\|Q\|_\infty=\max_{ij}|Q_{ij}|$. [Kline, strong-freeness Corollary 3](https://github.com/jeff-kline/hadamard-strong-asymptotic-freeness/blob/b27e23eb4336db2e5e891848ef8888036cca20c7/paper/main.tex#L98-L108) gives an alternative support gap. Chapter 4 reproves a known spectral upper edge, drawing on [Jiang, Theorem 1.1](https://github.com/LabmemJiang/farrell-fourier-minors/blob/617493b8375b821df531f6ca0f1efc6f31c418bc/main.tex#L58-L124) for exact flatness and the methods of [Jiang and Xu, Theorem 4.1](https://github.com/LabmemJiang/sampled-frame-edges/blob/f3f64cd78e1f41d63525010066ccd766641910ac/main.tex#L272-L332).
