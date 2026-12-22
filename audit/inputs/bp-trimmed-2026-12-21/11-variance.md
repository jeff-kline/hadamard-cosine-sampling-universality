# 11. The cosine transform and the entry bounds

## 11.1 The DCT-II at every order

Use rows indexed by $0\le a<n$ and columns by $0\le i<n$. The real orthonormal DCT-II has $H_{0i}=1/\sqrt n$ and
$$
 H_{ai}=\sqrt{2/n}\cos(\pi a(i+1/2)/n)\quad(a>0).
$$
The cosine sums $\sum_i\cos(\pi l(i+1/2)/n)$ vanish for $1\le l<2n$ by the geometric sum (for odd $l$ the sum before real part is purely imaginary). Product-to-sum gives orthogonality. For $B=H^{\circ2}$ and $J_n=\mathbf1\mathbf1^\top/n$, row zero of $B-J_n$ vanishes. Its other entries are $n^{-1}\cos(2\pi a(i+1/2)/n)$. For $a,c>0$ the row Gram is
$$
 [(B-J_n)(B-J_n)^\top]_{ac}
 =\frac{\mathbf1_{a=c}-\mathbf1_{a+c=n}}{2n}.
$$
Indeed the difference frequency contributes only at zero, and at the alias frequency $n$ the half-step phase gives $-1$. Thus on nonzero indices this is $(I-R)/(2n)$ with $R$ the permutation $a\mapsto n-a$. Every two-cycle contributes eigenvalues $0,1/n$ and a fixed point contributes zero. Consequently
$$
 \|B-J_n\|_{\rm op}=
 \begin{cases}0&n=1,2,\\ 1/\sqrt n&n\ge3.\end{cases}
$$

**Direct corollary.** The DCT-II satisfies (S) with $K=\sqrt2,L=1$ along arbitrary orders. For any prescribed signs fixed before sampling, ordinary real basis pursuit with independent uniform support and uniform distinct rows has the full Gaussian diagram exactly when $\|H\sigma\|_\infty=o(\sqrt n)$. The conclusion includes the Bernoulli versions of Chapter 6. The equivalent computation and strongly convex comparisons hold in the signed coordinates $U=H\operatorname{diag}(\sigma)$. The ordinary LASSO conclusions concern the value, fit and prediction. This addresses part of the [survey's question about convex estimators without strong convexity](https://arxiv.org/pdf/2605.05076v2#page=30). Coefficient risk for ordinary LASSO remains open. These statements follow directly from Chapters 2, 3, 6 and 8.

An independent fair sign prescription drawn before the experiment is almost surely diffuse along increasing orders by the unit-row Hoeffding bound and summability. The all-positive prescription has correlation one with the DC row. The converse of §6.4 excludes full-diagram agreement in that example. We give no DCT analogue of Chapter 7's two conditional thresholds.

## 11.2 Where the entry bounds enter

Here is a proof map for the direct route. Constants in the table are at fixed degrees, horizon, row law and $K$. Use $B$ for entry squares, independently of the formal derivative matrix $B^{jl}$ in Chapter 2.

| Step | Bound or hypothesis used |
|---|---|
| Chapter 1 | The labels are independent row variables. No transform hypothesis. |
| (2.1), §3.1 | Squared weight sums $1/n$ for the normalized mean and at most $K^2/n$ for the derivative. The maximum over $O(n^2)$ entries is allowed. |
| (2.3), energy and synthesis | Orthogonality preserves total energy and synthesis. A site output has squared norm at most $CK^2 n^{-1}\sum_a\Vert Y_a\Vert _*^2$. Degree one costs $K\max_a\Vert Y_a\Vert _*/\sqrt n$. |
| (2.3), cuts and reuse | Test the side away from the inserted label with squared weight at most $K^2/n$. The positive derivative component costs at most $K/\sqrt n$ times its synthesis norm. The maximum before the sum in (2.3) follows by orthogonality in the inserted leg. |
| (2.4) and (2.2) | Sum over sites using unit row norms for deletion and Parseval for the update. No pointwise equality of squared entries. |
| (2.5), crossed and two-site terms | Cauchy–Schwarz in the sites uses the unit norm of a row and Parseval. The two-site average uses synthesis times Hilbert–Schmidt norm. |
| (2.5), leading term | (S) gives error $CL\epsilon$ in normalized RMS by (2.5a), including deterministic type placements satisfying (2.1). |
| Chapter 3 | The projection quadratic identity, Haar proof and count coupling use orthogonality. |
| Chapters 4–5 | Both use the entry bound with fixed $K$ directly. They do not require (S)'s second inequality. |
| Chapter 6 | Use the scalar calibrations with i.i.d. support and monotone count transfer. The first two paragraphs of §6.4 use only orthogonality. |
| Chapter 7 and the channel supplement | Restricted to real Hadamards. No transfer of the exceptional-row laws is asserted. |
| Chapter 8 | The strongly convex limit uses the computation law. The reserve in §4 costs $3K^4$ in the fourth moment. The converses use only orthogonality. |
