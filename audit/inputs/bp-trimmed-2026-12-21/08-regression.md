# 8. Noisy regression with no random sign conjugation

Use the direct Haar comparison of [Chapter 3](03-universality.md). Neither the strongly convex nor the ordinary LASSO argument uses Chapter 4. The latter requires only empty-support correction, for which we include its norm control.

## 1. Claims

Let $U$ satisfy (S) of Chapter 2, with $\|U\mathbf1\|_\infty=o(\sqrt n)$. Let $A$ consist of uniformly sampled rows of $U$ at a fixed limiting fraction $\delta\in(0,1)$, either fixed count or Bernoulli. Write $P=A^\top A$. Let $x$ have i.i.d. real entries of finite second moment, with no restriction on the mean or sign, and observe
$$
 y=Ax+\sigma\varepsilon,\qquad \varepsilon\sim N(0,I).
$$
All random inputs are independent. Couple as $y=Az$ for $z=x+\sigma g$ with $g$ an independent standard Gaussian vector. Conditional on the matrix this gives exactly the prescribed noise.

The comparison is with an orthonormal row system spanning a uniformly rotated subspace of the same asymptotic dimension. We ask for equality of limiting empirical laws and scalar performance metrics. No formula for the Haar solution is assumed. The singular values matter here. A matrix of i.i.d. Gaussian entries has different singular values from an orthonormal row system.

* For any fixed proper closed strongly convex scalar penalty $J$, the solution of $\frac12\|Au-y\|^2+\sum_i J(u_i)$ has the Haar limiting joint empirical law with $x,z$ in Wasserstein-2, in probability, and hence the same normalized coefficient squared error. This includes elastic net with positive quadratic coefficient.
* For ordinary LASSO with fixed $\lambda>0$, put
$$
 V_\delta^{(n)}=\frac1n\min_u\{\tfrac12\|P(u-z)\|_2^2+\lambda\|u\|_1\}.
$$
The optimal value, the joint empirical law of $(x,z,Px,Pz,P\hat u)$ in Wasserstein-2, and the in-sample prediction error $n^{-1}\|A(\hat u-x)\|_2^2$ have the Haar limits in probability. This includes the normalized residual energy and $\|\hat u\|_1/n$. The fitted vector $A\hat u$ is unique even for nonunique coefficients. This addresses part of the [survey's question about convex estimators without strong convexity](https://arxiv.org/pdf/2605.05076v2#page=30). Coefficient risk for ordinary LASSO remains open.

The signed and strongly convex comparison framework is [Dudeja–Sen–Lu, Theorem 1 and pp. 40–42](https://arxiv.org/pdf/2208.02753#page=8). The assertions here concern a particular mask model and deterministic transform.

## 2. Contractive iterates

If $J$ has strong convexity parameter $\alpha>0$, the minimizer is the unique fixed point of
$$
 u\longmapsto\operatorname{prox}_{J}((I-P)u+Pz).
$$
The scalar prox has Lipschitz constant at most $(1+\alpha)^{-1}$ by strong monotonicity, even for extended-valued penalties. Starting at zero, the first step has norm at most $\sqrt n |\operatorname{prox}_J(0)|+\|z\|_2$. The remaining fixed-point error in normalized norm is bounded by the normalized first step times the geometric tail. Each fixed number of iterations, with $Px,Pz,P u$ included, has a common limiting empirical law by universality. The geometric error bound transfers this to the limit of the algorithm, including joint second moments. For elastic net it also transfers the value, whose penalty is continuous with at most quadratic growth. The limiting laws exist by the Cauchy argument through the corresponding finite-dimensional coupled outputs.

For $J(u)=\lambda|u|+\alpha u^2/2$ write $v_\alpha(b)$ for the resulting deterministic limit at row fraction $b$. Use subscripts $\alpha$ for the finite-dimensional estimators, with $\alpha=0$ denoting ordinary LASSO.

## 3. Bounds from the Haar model

For row fractions $b$ in a compact neighborhood of $\delta$, in the Haar model all minimizers with $\alpha\ge0$ obey $\|\hat u_\alpha\|_2\le C\sqrt n$ with probability tending to one, with a common finite $C$. Here is a proof. With high probability for the Haar projection
$$
 \|v\|_2\le C_1(\|Pv\|_2+\|v\|_1/\sqrt n)\quad\text{for all }v.
$$
For any fixed unit vector its squared projection length is a ratio of independent chi-square sums (the projected sum divided by the total) and is bounded below by a positive constant except with exponentially small probability, uniformly over such $b$. A fixed fine Euclidean net on each support of size $\lfloor\epsilon n\rfloor$ has total size at most $\exp(O(\epsilon\log(1/\epsilon))n)$ over supports. Choose $\epsilon$ small to get a simultaneous lower bound by the union bound and $\|P\|\le1$. For a general vector, outside its largest $\lfloor\epsilon n\rfloor$ entries the Euclidean norm is at most $\|v\|_1/\sqrt{\lfloor\epsilon n\rfloor}$. This proves the inequality. Comparison of the objective to its value at zero now bounds $\|P\hat u_\alpha\|_2$ by $2\|z\|_2$ and $\lambda\|\hat u_\alpha\|_1$ by $\|z\|_2^2/2$. The law of large numbers finishes the proof. In the net bound, exponential tails follow by applying the exponential Markov inequality to the projected and total Gaussian squares, using $E\exp(tG^2)=(1-2t)^{-1/2}$ near zero. The net cardinality uses $\binom nk(1+2/\eta)^k$ for mesh $\eta$ on k coordinates, with mesh below half the fixed norm lower bound.

Consequently $v_\alpha(b)$ decreases as $\alpha\downarrow0$ to a deterministic $v_0(b)$ which is the limiting ordinary LASSO value in the Haar model, with $0\le v_\alpha(b)-v_0(b)\le C^2\alpha/2$. The same high-probability bound on $\|\hat u_\alpha\|_2/\sqrt n$ for each fixed $\alpha>0$ transfers to the sampled transform by §2, increasing $C$ slightly.

Also $v_0(b)$ is continuous there. Couple two Haar row spaces of proportions $b<b'$ by adding uniform orthogonal directions in the complement of the first. Evaluate the larger objective at a measurable minimizer for the first (for example the least Euclidean norm one). With high probability the residual before projection has squared norm at most $C' n$. Conditional on the smaller space and data vector $z$, the expected increment at this minimizer divided by $n$ is at most $(C'/2)(b'-b+o(1))/(1-b+o(1))$ on that event. Markov gives the same bound up to a fixed factor with probability bounded below. Since the two optimal values converge to deterministic limits and the increment is nonnegative, this suffices for continuity.

## 4. A small independent reserve

Here is the exact lemma needed in this application. Given any $t,\epsilon,\beta>0$ with $\beta<1$, a vector $r$ fixed before an independent Bernoulli reserve of rate $\beta$ and obeying $\|r\|_2/\sqrt n\le h$ can be approximated by $u$ in that reserve's row space with
$$
 \|r-u\|_\infty\le t,\qquad \|u\|_2/\sqrt n\le C_\beta h
$$
with probability at least $1-\epsilon$, provided $h$ is sufficiently small and $n$ sufficiently large.

Indeed take independent batches of rates $\gamma_j=\beta 2^{-j}$, whose union can be coupled inside the reserve. With $r_0=r$, $P_j$ the fresh row projector, use $u_j=P_j r_{j-1}/\gamma_j$, $e_j=r_{j-1}-u_j$, $r_j=e_j-\operatorname{clip}_{t2^{-j-1}}(e_j)$. Conditional on the past, the entry bound and fourth-moment expansion of independent centered multipliers give
$$
 \mathbb E_{j-1}\|e_j\|_4^4
 \le CK^4\gamma_j^{-4}\|r_{j-1}\|_2^4/n .
$$
Indeed with $\zeta_a=1-R_{j,aa}/\gamma_j$ a centered independent multiplier of modulus at most $1/\gamma_j$, each coordinate is $\sum_a\zeta_a h_a$ for $h_a=U_{ai}(Ur_{j-1})_a$. Its fourth moment is at most $3\gamma_j^{-4}(\sum h_a^2)^2$ by expanding the equal-index and two-pair terms. The squared coefficient sum is at most $K^2\|r_{j-1}\|_2^2/n$ by orthogonality. Sum over $i$. Thus the next normalized squared energy in conditional expectation is at most $C_{K,\beta,t}2^{6j}$ times the square of the current normalized squared energy. Compare to $h^2\exp(-j^3)$ by conditional Markov at the first failed step. The sum of the failure bounds is at most $C_{K,\beta,t} h^2\sum_{j\ge1}2^{6j}\exp(j^3-2(j-1)^3)$, arbitrarily small. Stop at $J=\lceil(3\log n)^{1/3}\rceil$, giving terminal Euclidean error at most $h/n$, and sum all $u_j$. Their total normalized norm is bounded by $h\sum_j\gamma_j^{-1}\exp(-(j-1)^3/2)$. The clipped terms cost at most $t/2$. This lemma uses neither the support inverse nor a spectral-edge result.

## 5. Transferring the unregularized value

For a projector $P$, the dual objective at a feasible row-space vector $p$ with $\|p\|_\infty\le\lambda$ is
$$
 D(p)=(\langle p,z\rangle-\|p\|_2^2/2)/n .
$$
It lower bounds the primal by completing the square and using $\langle p,u\rangle\le\lambda\|u\|_1$.

The upper bound in probability for the ordinary value for the sampled transform at $\delta$ is $v_0(\delta)$ by comparison to fixed $\alpha>0$ and then sending it to zero. For a lower bound generate a base Bernoulli subspace at rate $b<\delta$ and an independent reserve of fixed rate $\beta>0$ small enough for their union to lie in the final sampled space under a coupling with high probability. For fixed counts, add uniformly chosen remaining positions to the union whenever possible. This gives the required uniform marginal by exchangeability, completing the coupling on the rare overshoot by a uniform subset. For Bernoulli final rows use ordinary thinning in reverse.

On the base space set $p=P(z-\hat u_\alpha)$. By optimality
$$
 p=\lambda s+\alpha\hat u_\alpha,\quad s\in\partial\|\hat u_\alpha\|_1,\qquad
 D(p)=V_{\alpha,\mathrm{base}}^{(n)}+\frac{\alpha}{2n}\|\hat u_\alpha\|_2^2 .
$$
Here $D$ is evaluated algebraically even before feasibility, and $V_{\alpha,\mathrm{base}}^{(n)}$ denotes the normalized elastic-net optimum. The norm of $p$ is bounded by $\|z\|_2$. Given $0<\gamma<1$, approximate $r=(1-\gamma)\alpha\hat u_\alpha$ by the reserve vector from §4 with $t=\gamma\lambda$. The input has normalized norm at most $C\alpha$ with high probability for each fixed $\alpha$ by §§2–3. Then
$$
 p'=(1-\gamma)p-u
$$
is in the enlarged row space and has maximum norm at most $\lambda$. Its normalized Euclidean distance from $p$ is at most $\gamma\|z\|_2/\sqrt n+C_\beta C\alpha$, so the dual value loss is $O(\gamma+C_\beta\alpha)$ on a high-probability bounded-energy event. This compares the final optimum from below to $v_0(b)$ up to arbitrary error: first take $b$ close to $\delta$ and fix the reserve, then choose $\gamma$ small, then choose $\alpha>0$ sufficiently small for the chosen error and failure probability. Let $n$ tend to infinity for those fixed choices. The continuity in §3 and arbitrary tolerances prove the lower bound.

## 6. Fitted values

For any ordinary minimizer the difference in ordinary objective at $\hat u_\alpha$ and $\hat u_0$ is at least $\|P(\hat u_\alpha-\hat u_0)\|_2^2/2$ before normalization, by convexity of the penalty and first-order optimality. It is bounded above by the difference of the two optimal objective values with and without the quadratic regularizer. Thus, in both ensembles,
$$
 \frac{\|P(\hat u_\alpha-\hat u_0)\|_2^2}{2n}
 \le v_\alpha(\delta)-v_0(\delta)+o_{\Pr}(1)
 \le C^2\alpha/2+o_{\Pr}(1)
$$
for each fixed $\alpha$. Apply §2 and send $\alpha$ to zero. This proves the joint empirical and prediction statements. The normalized $\ell_1$ norm follows by subtracting the residual term from the objective and dividing by $\lambda$. This proof does not give control in the unmeasured directions for the ordinary estimator.

## 7. Sharpness for the class of strongly convex penalties

At every fixed interior sampling density, even matching the Haar coefficient risk for **all ridge examples** forces $\|U\mathbf1\|_\infty/\sqrt n\to0$. For a single example take signal $\mathbf1$, fixed noise level $\sigma\ge0$ and scalar penalty $\alpha u^2/2$, $\alpha>0$. Put $a=(1+\alpha)^{-1}$. The solution is $aP(\mathbf1+\sigma g)$. Its squared error per coordinate is
$$
 1-(2a-a^2)n^{-1}\mathbf1^\top P\mathbf1+a^2\sigma^2\delta+o_{\Pr}(1).
$$
This follows by conditional Gaussian variance for the cross term and concentration of the projected Gaussian square. The variance identity in [Chapter 3, §3.4](03-universality.md) now proves necessity. Thus the exact same condition characterizes the full strongly convex comparison, even for a fixed positive noise level. There is a converse even with an arbitrary **fixed** i.i.d. finite-second-moment signal law and fixed noise level, if comparison is required across the strongly convex penalty class. Take $J_l(t)=\alpha t^2/2-lt$ at $l=-1,0,1$. For $A_\alpha=(P+\alpha I)^{-1}=aP+\alpha^{-1}(I-P)$ the solution is $aPz+lA_\alpha\mathbf1$. Writing $R_l$ for its squared coefficient error divided by $n$, the exact second difference is
$$
 \tfrac12(R_1+R_{-1})-R_0
 =\|A_\alpha\mathbf1\|_2^2/n
 =a^2 m+\alpha^{-2}(1-m),\qquad m=n^{-1}\mathbf1^\top P\mathbf1 .
$$
Compare the three risks on common data. Convergence in probability of each to its Haar limit forces $m\to\delta$ since the slopes differ. Chapter 3 then forces diffuseness. This argument requires no centering of $x$. It gives no converse for the individual LASSO problem.
