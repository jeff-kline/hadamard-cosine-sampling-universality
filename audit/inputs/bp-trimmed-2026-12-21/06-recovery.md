# 6. Exact recovery and its converse

Let $H$ be deterministic real orthogonal of order $n$ satisfying (S) of [Chapter 2](02-mask.md), and $\sigma$ a prescribed sign vector. This includes normalized real Hadamard matrices and the orthonormal DCT-II. In ordinary basis pursuit one minimizes $\|y\|_1$ subject to agreement with the sampled measurements of the target x. No positivity constraint is imposed. Write $U=H\operatorname{diag}(\sigma)$. A column change of signs lets us take x positive on its random support S and zero elsewhere, and the measurement rows from U. Use independent uniform subsets of rows and coordinates of sizes $m/n\to\delta$, $k/n\to\rho$ in $(0,1)$, or independent Bernoulli masks with these limiting rates. The sign vector is fixed before sampling. Write
$$
 \Delta(\rho)=\min_{\tau\ge0}\{\rho(1+\tau^2)+(1-\rho)E(|Z|-\tau)_+^2\}
$$
with Z standard normal.

**Theorem.** The following are equivalent along any such sequence as the order tends to infinity.

1. $\|U\mathbf1\|_\infty/\sqrt n\to0$.
2. For every fixed pair of densities strictly off the curve, recovery has the Gaussian transition. Above $\Delta$ the target is uniquely recovered with probability tending to one. Below $\Delta$ it is not a minimizer with probability tending to one.
3. For every fixed pair strictly above the curve the success probability tends to one.

These conclusions apply simultaneously to all positive magnitudes on the sampled signed support. They are for the whole diagram. Necessity at any one sparsity is not asserted. See §6.5 for the Gaussian benchmark.

## 6.1 Finite-dimensional geometry

Let P project onto the measured row space. For any kernel direction h the one-sided derivative is
$$
 D_S(h)=\sum_{i\in S}h_i+\sum_{i\notin S}|h_i|.
$$
Indeed for a sufficiently small positive step the support signs do not change. A negative derivative certifies strict improvement. A nonzero h with zero derivative gives a competing point at exactly the same objective, precluding unique recovery whether or not the target minimizes. Conversely strict positivity on all nonzero kernel directions gives uniqueness by convexity. If $SPS$ is injective on the support and a row vector w in the measured span equals one on S and has modulus at most $1-t$ elsewhere, then $D_S(h)\ge t\|(I-S)h\|_1$ by $\langle w,h\rangle=0$. Injectivity excludes the remaining nonzero directions. We use S both for the set and its diagonal projection.

## 6.2 A fixed-time witness lemma

Use independent Bernoulli support bits s at rate ρ and a row pool of independent Bernoulli rate $\lambda\in(0,1)$ with projection A. This pool may consist of either measured or unmeasured rows. Put
$$
 N=A/\lambda-I,\qquad \omega=(1-\lambda)/\lambda.
$$
Suppose a scalar Lipschitz comparison $G(Z,s,w)$, possibly depending in the Hadamard application on the deterministic finite mark of Chapter 3, satisfies
$$
 E G'=E ZG=\theta,\quad E G^2=\theta^2/(1-\lambda),
 \quad E(G')^2\le\theta,\quad 0<1-\theta<\lambda .
$$
Here $0<\theta<1$ and Gaussian derivatives are used. Require $E_{Z,s}ZG=\theta$ at each deterministic mark and the mean test of §3.4 for $G/\theta-Z$. In the unmarked case the mean test follows from diffuseness. Set
$$
 f=G/\theta-Z,\quad z^1=N(s-\rho)/\sqrt{\omega\rho(1-\rho)},\qquad
 z^{j+1}=N f(z^j,s,w).
$$
The initial input has zero mean at every deterministic mark. We have $E Zf=0$ at each w, $E f^2=1/\omega$, and $E(f')^2\le(1-\theta)/\theta$. Thus §3.4 with matrix $N/\sqrt\omega$ and input $\sqrt\omega f$ gives a limiting Gaussian trajectory with standard normal marginals independent of the site marks. For two standard normals X,Y of correlation c, with shared independent marks, the Hermite expansion gives
$$
 E|f(X)-f(Y)|^2\le E(f')^2\,E|X-Y|^2.
$$
Indeed the squared orthonormal coefficient at degree l is weighted by $2(1-c^l)\le 2l(1-c)$. The identity for derivative energy follows by Gaussian integration by parts against each Hermite and Parseval, valid for Lipschitz functions by absolute continuity. Consequently consecutive squared differences in the limiting trajectory contract from at most four by the fixed factor $\omega(1-\theta)/\theta<1$.

The exact vector
$$
 y^j=\theta A f(z^j,s,w)/\lambda
    =G(z^j,s,w)+\theta(z^{j+1}-z^j)
$$
lies in the desired pool. For any fixed tolerance its distance in $\|\cdot\|_{(n)}$ to the comparison is below that tolerance with high probability at a sufficiently late **fixed** j. The empirical comparison obeys the stated Gaussian law, including second moments. We take no limit in which j rises with n. Conditioning one row status at positive limiting probability preserves these conclusions. For the diffuse case the same lemma applies to a Haar pool, since the local functions used below can be implemented on the two support-bit branches and transferred as explained in §6.5.

## 6.3 Diffuse calibration and recovery

The strictly convex objective defining $\Delta$ has negative right derivative at zero and positive minimizer τ satisfying
$$
 \rho\tau=(1-\rho)E(|Z|-\tau)_+ .
$$
Set $g_B=sB+(1-s)\operatorname{clip}_\tau(Z)$, $h_B=Z-g_B$, and $a=(1-\rho)\Pr(|Z|<\tau)$. Gaussian integration by parts gives $E Zg_B=a$. At $B=\tau$ the stationarity equation gives
$E g_\tau h_\tau=-\rho\tau^2+(1-\rho)\tau E(|Z|-\tau)_+=0$.
Hence $d=\Delta=1-a$, $\rho<d<1$, and
$$
 E g_B^2=a+\rho(B^2-\tau^2),\qquad
 E h_B^2=d+\rho(B^2-\tau^2).
$$
The derivatives are indicators with respective means a,d.

Above d choose $\lambda$ strictly between d and δ, take measured base rows at this rate, and use $G=g_B,\theta=a$. Below d take unmeasured rows at rate $\lambda=1-\delta$ and use $G=h_B,\theta=d$. In either case set
$$
 \rho(B^2-\tau^2)=\theta^2/(1-\lambda)-\theta>0,\qquad B>\tau .
$$
Below d the limiting normalized derivative at the comparison equals
$-\rho B+(1-\rho)E(|Z|-\tau)_+=-\rho(B-\tau)<0$.
Since $|D_S(y)-D_S(G)|/n\le\|y-G\|_{(n)}$, the exact kernel witness also gives strict decrease.

Above d the comparison equals B on S and has modulus at most τ elsewhere. Take a fresh independent reserve of rate $\beta>0$ with $\lambda+(1-\lambda)\beta<\delta$. Enlarge its union with the base to a Bernoulli set of rate δ by independent padding. The base rate exceeds ρ. Divide the comparison and witness by B and use [Chapter 5](05-repair.md) with maximum error below half the resulting margin. The repair preserves exact support interpolation and gives a strict certificate in the final row space. The base Gram gap gives injectivity. First choose an arbitrarily small failure tolerance for the reserve. Then choose the required normalized error, and then the fixed time. The limsup of the failure probability is bounded by that arbitrary tolerance.

For uniform counts take independent random orderings and Bernoulli counts at slightly perturbed fixed densities on the same strict side of the curve. Counts concentrate by the variance bound. Adding measurements shrinks the kernel, and enlarging S weakly decreases the derivative for every h. Thus for success use slightly fewer rows and a slightly larger support, reversing the choices for failure. The curve is continuous by strict convexity and locally bounded optimizing τ. This also covers varying Bernoulli rates. Either transfer can be applied separately.

## 6.4 A finite converse

**All real orthogonal transforms.** Write $u$ for an oriented unit row of $U$ such that $\langle u,\mathbf1\rangle=c_n\sqrt n\ge0$. On its omission, $-u$ is an exact kernel direction and with $u_i^+=\max(u_i,0)$
$$
 D_S(-u)=-c_n\sqrt n+2\sum_{i\notin S}u_i^+
 \le -c_n\sqrt n+2\sqrt{n-|S|}.
$$
If diffuseness fails, on a subsequence $c_n\ge c>0$. Choose fixed $\rho>1-c^2/4$ and $\Delta(\rho)<\delta<1$. Every support of the indicated fixed size, and a Bernoulli support with high probability, gives strict failure on omission. The omission probability tends to $1-\delta>0$. This proves necessity without any entry bound.

There is a stronger random-support version. For a uniform support of size $k$, writing $p=k/n$,
$$
 E D_S(-u)=(1-p)\|u\|_1-pc_n\sqrt n
 \le [1-p(1+c_n)]\sqrt n,\qquad
 \operatorname{Var}D_S(-u)\le 4p(1-p)\sum_i(u_i^+)^2\le1 .
$$
The variance uses nonpositive pair covariances and nonnegative coefficients. For independent support bits use their common probability for $p$ with zero pair covariances. Thus any $\rho>1/(1+c)$ suffices along the subsequence by Chebyshev. Independence of the support and the row mask makes this valid conditional on omission. No sign-valued row assumption enters either inequality.

**Sharper deterministic range at exact flatness.** Take any row with sign entries $w_i=\pm1$ after absorbing the prescription. Orient it so that $c_n=n^{-1}\sum w_i\ge0$. If omitted, $-w$ is a kernel direction and exactly
$$
 D_S(-w)=n-2|\{i\in S:w_i=1\}|\le2(n-|S|)-nc_n .
$$
Therefore every support of size greater than $n(1-c_n/2)$ suffers strict failure on omission. Equality suffices to preclude uniqueness. This deterministic version alone proves (3) implies (1) by taking a subsequence with $c_n\ge c>0$, a fixed $\rho>1-c/2$, and $\Delta(\rho)<\delta<1$. There is no restriction on other correlations.

For an explicit finite probability bound in this case, let $X=|\{i\in S:w_i=1\}|$. At fixed size k, $EX=k(1+c_n)/2$ and $\operatorname{Var} X\le n/4$ by negative pair covariances of distinct inclusion indicators. For any mask independent of S with inclusion probability $\delta_n$ for that row,
$$
 \Pr(\text{unique recovery})\le
 \delta_n+(1-\delta_n)\Pr(X<n/2)
 \le\delta_n+(1-\delta_n)\frac{n}{[k(1+c_n)-n]^2}
$$
when $k(1+c_n)>n$. A binomial bound with $k=n\rho$ in the expectation works for Bernoulli support. Thus any $\rho>1/(1+c)$ works along this subsequence, with strict failure on omission with probability tending to one. This proof uses neither random matrix estimates nor the iteration.

## 6.5 The Gaussian benchmark

For i.i.d. standard Gaussian measurements, [Amelunxen, Lotz, McCoy and Tropp, Theorem II](https://arxiv.org/pdf/1303.6672#page=8) and [Proposition 4.5](https://arxiv.org/pdf/1303.6672#page=17) give the transition at $\Delta(\rho)$. The row space at fixed count is Haar by orthogonal invariance and almost sure full row rank. For strict failure below the curve, use §6.2 with the Haar kernel projector $A$ of limiting rank fraction $\lambda=1-\delta$. Chapter 3's orthogonal query argument applies to $(A-\lambda I)/\sqrt{\lambda(1-\lambda)}$. The two local support-bit branches are uniformly Lipschitz in the scalar input, and approximation and error propagation condition on the same bits throughout. The kernel witness of §6.3 therefore gives a strictly negative directional derivative. For fixed counts use the monotone coupling of §6.3 with nested Haar spaces.
