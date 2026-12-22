# 7. The conditional law with one exceptional row

This chapter uses [the calibrated iteration](03-universality.md), [the reserve lemma](05-repair.md) and [the two witnesses](06-recovery.md). As in Chapter 6, only the success sides require the spectral bound of Chapter 4.

## 1. Statement

Use the sampling model of Chapter 6 with $H$ a normalized real Hadamard. The proof uses the two values of the exceptional row after rescaling. There is no DCT one-row claim. Let $U=H\operatorname{diag}(\sigma)$ and assume that, after a possible row negation and relabeling,
$$
 (U\mathbf1)_0/\sqrt n\to r\in[0,1],\qquad
 \max_{a\ne0}|(U\mathbf1)_a|/\sqrt n\to0.
$$
Write $w_i=\sqrt n\,U_{0i}$ and $W$ for the limiting distribution of these signs, with $\mathbb E W=r$. Take $Z$ standard normal and $s$ Bernoulli of mean $\rho$, all three independent.

For $\tau\ge0$ and $c\in\mathbb R$ put $T(\tau,c)=\mathbb E(|Z-c|-\tau)_+^2$. Define
$$
 \begin{aligned}
 d_+(\rho,r)&=\inf_{\tau\ge0,c\in\mathbb R}
       \{\rho(1+\tau^2-2r c\tau+c^2)+(1-\rho)T(\tau,c)\},\\
 d_-(\rho,r)&=\inf_{\tau\ge0}\sup_{c\in\mathbb R}
       \{\rho(1+\tau^2+2r c\tau)+(1-\rho)[T(\tau,c)-c^2]\}.
 \end{aligned} \tag{1}
$$
At $\rho r\ge1-\rho$ use $d_-=1$, as justified by the limiting argument below.

**Claim.** Conditional on sampling row 0 the uniqueness threshold is $d_+$. Conditional on omitting it the threshold is $d_-$. Above the corresponding threshold ordinary real basis pursuit has a unique solution equal to the target with high probability. Below it uniqueness fails with high probability. In the interior $0<r<1$ the failures are strict decreases. Both $d_\pm(\rho,0)$ equal the ordinary Gaussian threshold $\Delta$. For $r>0$,
$$
 \rho<d_+<\Delta<d_-\le1 .
$$
At $r=1$, $d_+$ reduces to the one-sided Gaussian curve. At every strictly intermediate measurement density $d_+<\delta<d_-$, the success event differs from inclusion of row 0 by an event of probability tending to zero. In particular its limiting probability is $\delta$. There is no boundary assertion. At the included endpoint $r=1$ the distinction between a tie and strict improvement depends on the realized support, as detailed in §4.

## 2. Interior stationary pairs

Write $\operatorname{clip}_\tau(x)=\max(-\tau,\min(x,\tau))$. We construct $g_0=g_0(Z,s,W)$ with
$$
 \mathbb E Wg_0=0,\quad \mathbb E g_0(Z-g_0)=0,\quad
 \mathbb E[g'_0\mid W=w]=a\quad(w=\pm1),
 \qquad g'_0\in\{0,1\}\ \text{a.e.} \tag{2}
$$
Then $\mathbb E g_0^2=\mathbb E Zg_0=a$ by Gaussian integration by parts and $\mathbb E(Z-g_0)^2=1-a=d$. The derivative is with respect to $Z$. When $r=1$, any conditional assertion on an absent sign is interpreted by evaluating the formula at that sign. In the omitted case the derivative probability is even in its shift.

### Included row, $0<r<1$

Minimize the first objective of (1). It is coercive by the support quadratic, strictly convex, and has minimum below $\Delta$ by taking the ordinary positive minimizer and moving $c$ slightly above zero (the derivative there is $-2\rho r\tau$). At $\tau=0$ the objective is $1+c^2$. Thus $\tau>0$ and $c>0$ by symmetry of $T$ and the negative derivative at $c=0$. Set
$$
 C=s\tau+(1-s)\operatorname{clip}_\tau(Z+cW),\qquad
 g_0=C-cW,\qquad h_0=Z-g_0.
$$
The objective is $\mathbb E h_0^2$. Stationarity gives $\mathbb E W h_0=0$ and
$\mathbb E[s h_0+(1-s)|h_0|]=0$. On the complement of the support $C h_0=\tau|h_0|$. These yield (2), with $a=(1-\rho)\Pr(|Z+c|<\tau)$. Moreover $c\le r\tau$ by stationarity in $c$ since $T$ is even convex in $c$.

### Omitted row, $\rho r<1-\rho$, $r>0$

At fixed $\tau>0$ let $g_0=s\tau+(1-s)\operatorname{clip}_\tau(Z-cW)$. The objective is
$$
 J(\tau,c)=\mathbb E(Z-cW-g_0)^2-c^2 .
$$
Its $c$ derivative is $2\mathbb E Wg_0$, strictly decreasing from $2\tau(\rho r+1-\rho)$ to $2\tau(\rho r-1+\rho)$, so the unique maximizer $c(\tau)$ is positive. The maximized value is $\mathbb E(Z-g_0)^2$. It diverges as $\tau\to\infty$ by the support contribution, tends to one at zero, and is strictly below one somewhere. Indeed as $\tau\downarrow0$, the mean equation divided by $\tau$ shows $c(\tau)\to c_*$ with $(1-\rho)(2\Phi(c_*)-1)=\rho r$ by pointwise convergence and monotonicity. Then $\mathbb E Zg_0\sim 2(1-\rho)\phi(c_*)\tau$ whereas $\mathbb E g_0^2\le\tau^2$. Here $\Phi,\phi$ are the standard normal distribution function and density. The positive minimizer and its maximizing $c$ satisfy
$$
 \rho(\tau+cr)=(1-\rho)\mathbb E(|Z-c|-\tau)_+ .
$$
This follows by differentiation, using strict negative second derivative in $c$. Multiplication by $\tau$ gives $\mathbb E g_0(Z-cW-g_0)=0$, proving (2). Again $a=(1-\rho)\Pr(|Z+c|<\tau)$. The optimum is strictly above $\Delta$, because at this positive $\tau$ the derivative in $c$ at zero is strictly positive and $J(\tau,0)\ge\Delta$.

For either optimizer, $0<a<1-\rho$ by positive finite τ, giving $d>\rho$. In the omitted case the derivative test for the failure witness is evaluated after the shift $-cW$. In fact
$$
 E[s(h_0-cW)+(1-s)|h_0-cW|]=0,\qquad h_0=Z-g_0 ,
$$
by the displayed stationarity equation.

## 3. Making strict slack while preserving centering

Let $\nu=\rho/(1-\rho)$. For the included case put $b=s-\rho r W$ and for the omitted case put $b=s-(1-s)\nu r W$. In both cases $\mathbb E W b=0$. Put
$$
 g=g_0+u b,\qquad h=Z-g .
$$
The second moments of $g,h$ increase from those of $g_0,h_0=Z-g_0$ by the same amount $I(u)=2u\,\mathbb E(g_0 b)+u^2\mathbb E b^2$. In the included case $\mathbb E(g_0 b)=\rho(\tau-cr)>0$. In the omitted case it equals $\rho\tau(1+\nu r^2)>0$ using the mean equation. Both derivatives are unchanged.

Above the relevant threshold $d$, use the row space projection $A$ at a fixed base density $\lambda$ strictly between $d$ and $\delta$, $G=g$ and $\theta=1-d$. Below $d$ use the kernel projection $A$ at density $\lambda=1-\delta$ for Bernoulli sampling, $G=h$ and $\theta=d$. The distinguished bit is forced according to the specified case in the measured rows, including when $A$ is the kernel projection. Choose $u>0$ by
$$
 I(u)=\theta^2/(1-\lambda)-\theta,\qquad
 f=G/\theta-Z,\qquad \omega=(1-\lambda)/\lambda .
$$
Equations (2) give the zero linear coefficient **at each sign of $W$**, $\mathbb E W f=0$, second moment $1/\omega$ and derivative energy $(1-\theta)/\theta$. Start with $(s-\rho)/\sqrt{\omega\rho(1-\rho)}$. Apply Chapter 3 §3.4 to $\sqrt\omega f$ and $(A/\lambda-I)/\sqrt\omega$. The scalar contraction in Chapter 6 §6.2 (condition on both marks in the Hermite estimate) supplies an exact vector in $\operatorname{ran}A$ within arbitrarily small fixed normalized Euclidean error of $G(z,s,w)$ with high probability. All limiting signed derivatives below may be evaluated using the independent $(Z,s,W)$ law.

* **Included, success.** Add $(c+u\rho r)w$ to the row-space witness. The comparison now equals $\tau+u$ on the support and $C$ elsewhere. The strict bound $|C|\le\tau$ permits exact interpolation by reserve repair.
* **Included, failure.** The expected signed derivative at $h$ is at most the value zero at $h_0$ plus
$$
 -u\rho+u\rho r\,\mathbb E[sW+(1-s)]
 =-u\rho(1-r)(1+\rho r)<0 .
$$
This uses the triangle inequality off the support. The exact kernel witness preserves the strict sign.
* **Omitted, success.** The comparison is $\tau+u$ on the support and bounded in absolute value by $\tau+u\nu r<\tau+u$ elsewhere. Again use reserve repair.
* **Omitted, failure.** Subtract $(c+u\nu r)w$ from the kernel witness. The off-support comparison is $Z-cW-\operatorname{clip}_\tau(Z-cW)$, unchanged from the unperturbed shifted comparison. On the support it is $Z-\tau-u-(c+u\nu r)W$. The expected signed derivative is $-u\rho(1+\nu r^2)<0$ by stationarity.

All sign tests are for the variables after absorbing the original deterministic signs. Row-space and kernel adjustments are exact since $w$ is a multiple of the distinguished row. The high-probability events on the base masks transfer to either fixed status of that row, of probability bounded below for fixed interior rates. In particular conditioning the independent reserve on its distinguished bit being zero multiplies failure bounds by at most a fixed factor. Arbitrarily accurate preliminary approximations are available before drawing the reserve. The previous double-limit proof applies without a quantitative state-evolution rate.

## 4. Endpoints

At $r=0$ use the diffuse theorem and condition on a bit of asymptotically positive probability. The formulas coincide with the ordinary curve by symmetry and convexity in $c$ for inclusion, concavity for omission.

**Omission and saturation.** When $r=1$ and $\rho<1/2$, use the omitted optimizer of §2 and the two omitted constructions in §3 directly. At finite size the sites with $w_i=-1$ need not be absent. Keep their formulas at this type, which has limiting mass zero. For either value of $w$ the conditional derivative of the clipped term averages to $(1-\rho)\Pr(|Z+c|<\tau)$ by symmetry. The mean test follows from $E W f=0$ and the final paragraph of §3.4 of Chapter 3. All moments defining the scale use the limiting type law. Thus the vanishing fraction of negative sites contributes no extra term.

**Continuity lemma.** At $\rho r=1-\rho$ the omitted threshold is one and tends to one from the nonsaturated side. To see the value, for fixed $\tau>0$ the derivative of $J$ in $c$ is positive at every finite $c$ at equality and tends to zero at $+\infty$. As $c\to+\infty$,
$T(\tau,c)=1+(c-\tau)^2+o(1)$
by the Gaussian tail on $Z\ge c-\tau$. Thus $J$ tends to $1+\tau^2$ at equality, and to infinity when $\rho r>1-\rho$. At $\tau=0$ it equals one for all $c$. This gives the claimed value in both cases.

For fixed $r>0$ let $\rho_l$ increase to $1/(1+r)$ through nonsaturated densities. At an optimum $(\tau_l,c_l)$, $1\ge d_-(\rho_l,r)\ge \rho_l(1+\tau_l^2)$ by testing $c=0$. Along any convergent subsequence of $\tau_l$ with limit $\tau_*$ we therefore have
$$
 \liminf_l d_-(\rho_l,r)\ge J_{1/(1+r)}(\tau_*,c)
 \quad\text{for every fixed }c
$$
along that subsequence by continuity. Taking the supremum gives a lower bound of at least one. Compactness yields continuity without a uniform estimate on the maximizing $c_l$. For a fixed $\delta<1$ at equality choose a slightly smaller support density with $d_->\delta$ and couple by inclusion. Strict failure on omission persists because enlarging the support lowers every directional derivative. Above saturation the direction $-w$ gives strict decrease directly since $D_S(-w)/n\to1-\rho-\rho r<0$ in probability.

For inclusion at $r=1$ write $t=\tau-c$ and $v=\tau+c$. The objective is
$$
 \rho(1+t^2)+(1-\rho)[E(Z-t)_+^2+E(Z-v)_+^2].
$$
For fixed t send v to infinity with $t+v\ge0$. The optimum in t is positive since the derivative at zero is negative and the objective strictly convex. Hence the answer is
$$
 d_+=\min_{\tau\ge0}\{\rho(1+\tau^2)+(1-\rho)E(Z-\tau)_+^2\}.
$$
It lies strictly between ρ and $\Delta$ by attainment and comparison at the positive signed optimizer. Change column signs to make the row exactly constant and positive. The signal signs now have a deterministic disagreement set $J_n$ of size $o(n)$. Initially construct the witnesses for all-positive signals. With τ denoting the one-sided minimizer, take
$$
 g_0=s\tau+(1-s)\min(Z,\tau),\qquad
 h_0=Z-g_0,\qquad b=s-(1-s)\nu,\quad \nu=\rho/(1-\rho).
$$
Stationarity is $\rho\tau=(1-\rho)E(Z-\tau)_+$. It implies $E g_0=0$ and $E g_0 h_0=\tau E h_0=0$. Thus $E g_0'=E g_0^2=1-d_+$ and $E h_0'=E h_0^2=d_+$. Put $g=g_0+ub$ and $h=h_0-ub$. Each second moment has increment $2u\nu\tau+u^2\nu$. Use §3's positive solution u and centered start with $W=1$. The mean test is exact because the comparison has mean zero. For failure here choose an unmeasured base pool strictly between $1-d_+$ and $1-\delta$, leaving room for an independent unmeasured reserve. Condition both pools to exclude the constant row. The entire union is kept unmeasured, so every constructed kernel vector has sum zero.

**Included success with exact agreement.** The row-space comparison equals $\tau+u$ on S and is bounded above by $\tau-\nu u$ elsewhere. Repair the full, unscaled error with tolerance below $(1+\nu)u/2$. Only after obtaining the finite repaired vector choose a sufficiently large positive constant to add to all coordinates, possible because the constant row is measured. Divide by the resulting support value. The added constant may depend on n and the vector. Only strict inequality is needed after rescaling.

**Included success with disagreements.** To keep the size of the sign changes controlled, truncate the off-support comparison below at $-L$ first. For any required normalized repair tolerance a fixed sufficiently large L makes this cost arbitrarily small by the empirical second-moment limit. Choose L so that $L+\tau+u$ is positive and exceeds $(1+\nu)u$. Add L to both the comparison and the approximate row witness. On $J_n\cap S$ change the prescribed comparison value from $L+\tau+u$ to its negative. The additional normalized error is at most $2(L+\tau+u)\sqrt{|J_n|/n}=o(1)$. Off support the comparison lies between zero and $L+\tau-\nu u$. Apply the unscaled repair with a fixed absolute tolerance below half the original upper gap. The interpolation and reserve constants depend on this tolerance and the normalized error, not on L. Divide by $L+\tau+u$. This ordering avoids multiplying exceptional entries by an uncontrolled n-dependent shift.

**Included failure, with or without disagreements.** Off S the kernel comparison h is at least $\nu u$. On $J_n\cap S$ replace its value by $\nu u$. This costs $o_{\Pr}(1)$ in normalized norm since convergence in empirical $W_2$ makes the squared mass on any vanishing fraction of sites negligible (truncate at a fixed level, then send that level to infinity). Empty-support repair from the unmeasured reserve with tolerance below $\nu u/2$ gives an exact kernel vector y strictly positive off S and on $J_n\cap S$. Its sum is zero. The actual derivative is therefore
$$
 -2\sum_{i\in J_n\cap S} y_i .
$$
If this set is empty, the sum measurement bounds the one-norm below by the target's value, and the nonzero witness gives another minimizer. If it is nonempty, the target is strictly improvable. These conclusions hold with total exception probability tending to zero, without conditioning on the disagreement event. In particular for uniform support of size k the tie probability below $d_+$ conditional on inclusion is
$$
 \binom{n-|J_n|}{k}/\binom nk+o(1).
$$
It tends to $(1-\rho)^j$ for fixed $|J_n|=j$ and to zero if $|J_n|\to\infty$. The Bernoulli counterpart is $(1-\rho)^{|J_n|}+o(1)$ at fixed rate.

On the interiors of these cases the curves are continuous in $\rho$ by the coercive support term and compactness of relevant optimizers, with uniform convergence of the omitted objective after maximization to one at $\tau=0$ by $|g_0|\le\tau$. At the saturation point use the preceding limit. Couple row counts outside the fixed bit and support counts using independent orderings at slightly perturbed Bernoulli rates. Enlarging the support with signs fixed lowers the directional derivative pointwise, and adding measurements shrinks the kernel. Thus fixed counts have the same conclusions. The probability of including the distinguished row tends to $\delta$, proving the assertion in the middle interval. At the included endpoint the positivity construction for the finer tie statement transfers too. For a slightly smaller support the vector is positive off that smaller support and on its disagreements, hence positive off the larger support and at all its disagreements. Removing ordinary measured rows preserves the vector and retains the sum measurement.

## 5. Geometric meaning of the two formulas

There is a direct way to see why these particular numbers appear. For $0\le r<1$ let $D$ be the ordinary one-norm descent cone at the sign-adjusted target. Its polar $K$ is the cone of vectors equal to a common $\tau\ge0$ on $S$ and in $[-\tau,\tau]$ elsewhere. Write $L=w^\perp$, $\Pi_L$ for the orthogonal projection. In probability over the random support, the normalized statistical dimensions satisfy
$$
 \frac{\operatorname{sdim}(D\cap L)}n\to d_+,\qquad
 \frac{\operatorname{sdim}(\Pi_L D)}n\to d_-.
$$
The first cone describes allowed descent directions after measuring $w$. The second describes them as seen by measurements perpendicular to $w$. In the second case a nonzero descent direction parallel to $w$ already prevents uniqueness. The saturation value $d_-=1$ is consistent with that obstruction.

Statistical dimension here means expected squared Gaussian distance to the polar. The ambient polar of $D\cap L$ is $K+\operatorname{span}w$ by polyhedral cone polarity (the polyhedral sum is closed, and its polar is exactly the intersection). Within L, the polar of $\Pi_LD$ is $K\cap L$ since testing a vector in L commutes with projecting the argument. Its **ambient** polar is $(K\cap L)+L^\perp$. For a standard Gaussian z, its normalized squared distance from this last polar is exactly
$$
 \frac1n\operatorname{dist}^2(z,K\cap L)-\frac{\langle z,w\rangle^2}{n^2}.
$$
The correction has law $\chi_1^2/n$ and vanishes in mean. Let $K_\tau$ denote the fixed-$\tau$ slice of K. The first normalized squared distance, for inclusion, is
$$
 \inf_{\tau\ge0,c\in\mathbb R} n^{-1}\operatorname{dist}^2(z+cw,K_\tau).
$$
The sample averages converge uniformly on compacts in probability to the included objective in (1). Indeed the frequencies of the four types $(s_i,w_i)$ converge by sampling without replacement, and Gaussian averages at fixed parameters concentrate by second moments. A finite net suffices because the Lipschitz bounds on each compact are at most a fixed constant times $1+n^{-1}\sum_i |z_i|$. With high probability the support term bounds the objective below by a fixed positive multiple of $\tau^2+c^2$ minus $n^{-1}\|z\|^2$, by the positive limiting proportions of both signs on the support. Thus compact convergence suffices.

For omission put
$$
 J_n(\tau,c)=n^{-1}\big[\operatorname{dist}^2(z-cw,K_\tau)
                 +2c\langle z,w\rangle-nc^2\big].
$$
For each $\tau$, the constrained distance squared to $K_\tau\cap L$ divided by $n$ equals $\sup_c J_n(\tau,c)$. This is the multiplier for the equality $\langle w,g\rangle=0$ in minimizing $\|z-g\|^2$. It follows also by clipping off the support and varying $c$ until the equality holds. An infeasible slice gives supremum infinity by strict separation. Again the objectives converge uniformly on compacts to $J$ in §2. Near-minimizing $\tau$ stay bounded by the support term at $c=0$. For a lower bound, take any subsequential limit of such $\tau$ along a further almost surely compact-convergent subsequence and test every fixed rational $c$ before taking the supremum. This proves the lower bound even at saturation. For the upper bound at saturation use $\tau=0$. Below saturation fix a positive optimizing $\tau$. The limiting derivative in $c$ has opposite strict signs at sufficiently large negative and positive constants, and the finite derivatives converge there by the same averaging. Concavity hence confines the maximizer to a compact interval with high probability. After subtracting the vanishing ambient correction this proves convergence of the second distance as well. The two optimized distances after division by $n$ are bounded by $\|z\|^2/n$, so convergence transfers in $L^1$ and then to the conditional Gaussian expectations given $S$.

Thus the one-row law has the two Gaussian cone geometries as benchmarks. The substantive claim in §§1–4 is that actual Hadamard sampling attains both values. This computation alone would say nothing about the orientation of its kernel. See [Amelunxen, Lotz, McCoy and Tropp](https://arxiv.org/abs/1303.6672) for the statistical-dimension framework.
