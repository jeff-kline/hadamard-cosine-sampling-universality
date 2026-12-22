# 3. Fixed computations, the direct Haar comparison, and calibrated iterations

Write $P=U^\top R U$, with $U$ real orthogonal satisfying (S) of [Chapter 2](02-mask.md) and independent Bernoulli row indicators of mean δ. This includes orthonormal DCT-II and normalized real Hadamard matrices with arbitrary column signs. The one-row application in Chapter 7 stays restricted to normalized real Hadamards. Let
$$
 M=(P-\delta I)/\sqrt{\delta(1-\delta)},\quad
 M^2=I+\kappa M,\quad \kappa=(1-2\delta)/\sqrt{\delta(1-\delta)} .
$$
Use the same normalization for a Haar orthogonal projection of deterministic rank $m_n/n\to\delta\in(0,1)$. Throughout, empirical second-moment convergence means convergence in probability in Wasserstein distance $W_2$ of the joint empirical probability measure. Write $\|x\|_{(n)}=\|x\|_2/\sqrt n$.

## 3.1 Deterministic versus random site marks

For i.i.d. finite site marks independent of the rows, conditioning on them delivers (2.1) almost surely when $\|U\mathbf1\|_\infty/\sqrt n\to0$. Indeed the expectation of each constant array is constant on sites, and each expected first coefficient vanishes by orthogonality to $Z_l$. Centered entries of the two tests are sums with bounded independent factors and weights respectively $U_{ai}/\sqrt n$ and $U_{ai}U_{ci}$. The respective sums of squared weights are $1/n$ and at most $K^2/n$, since $\sum_i U_{ai}^2 U_{ci}^2\le\|U_{a,:}\|_\infty^2\sum_i U_{ci}^2$. Exponential Markov applied to independent bounded centered variables (or Hoeffding's inequality) and a union bound over $O(n^2)$ pairs give $O(\sqrt{\log n/n})$ almost surely for every fixed list. Type frequencies converge by the same argument. The conditional conclusions therefore pass to joint probability. Convergence in probability of the tests suffices by subsequences.

For the Hadamard one-row proof we also keep a deterministic mark $w_i$ in a fixed finite set, with limiting type law W, independent in the limit of the i.i.d. site mark s. For each orthogonal query q used in Chapter 2 it suffices that
$$
 \|U(E_{Z,s} q(Z,s,w_i))_i\|_\infty=o(\sqrt n),\qquad
 E_{Z,s} Z_l q(Z,s,w)=0\quad\text{at every mark w}. \tag{3.1}
$$
The same concentration after subtracting the displayed means proves the tests. If only a uniform support of size $k_n/n\to\rho$ is needed, the corresponding site averages can alternatively be taken by sampling without replacement. Below we use Bernoulli support and monotone transfer for recovery.

## 3.2 Direct Haar query lemma

For the same orthonormal queries $q_j$ as in Chapter 2, with independent Gaussian symbols $Z_j$ and finite site marks, the conclusions of that chapter hold for Haar M. The placement may be deterministic with convergent frequencies. No transform tests are required. Here the conclusion means qualitative empirical moment convergence and (2.2). There is no rate assertion for arbitrary rank convergence. Here is a proof by successively revealing images. This eliminates the dependence of this step on a theorem about general first-order methods.

Generate a projection of rank $m_n$ by deferred decisions. Given its action on previous query vectors $x_l$, it is known on
$$
 L=\operatorname{span}\{x_l,Px_l:l<j\}
   =\operatorname{span}\{x_l,Mx_l:l<j\} .
$$
The space L reduces P. Conditional on the history, the remaining projection is uniform on $L^\perp$ with the remaining rank. For the first step this is the definition. At any step with nonzero perpendicular input, let e be its unit direction, N the remaining dimension and d the remaining rank. For $0<d<N$ the image is
$$
 Pe=B e+\sqrt{B(1-B)}\,v,\qquad
 B\ \stackrel d=\ \frac{\chi_d^2}{\chi_d^2+\chi_{N-d}^2},
$$
where the two sums of squares are independent. This follows by rotating e uniformly, using a normalized Gaussian, and using $\|Pe\|^2=\langle e,Pe\rangle$. Conditional on B the unit vector v is uniform perpendicular to e in the remaining space by rotation invariance. The plane of e and v is now fixed, since $Pv=\sqrt{B(1-B)}e+(1-B)v$. Invariance under all rotations fixing that plane gives the uniform remaining projection, by uniqueness of invariant probability on a Grassmannian (average any bounded continuous test over the orthogonal group). These conditional laws also give a generative construction, avoiding conditioning on individual zero-probability events. For a zero perpendicular input no information is revealed. Only a bounded number of dimensions can be used, so the ranks are interior at large n.

At step j take a fresh vector $z^j$ of i.i.d. standard normals independent of the exposed history, and use its normalized projection onto $(L+\mathbb Re)^\perp$ as v. Draw B independently. Conditional on the revealed action the discarded Gaussian coordinates and length carry no information about the still uniform projection. Thus the construction may use those data in future queries. More formally the updated conditional law given **all** fresh randomness is taken uniform on the remaining complement, and integrating these fresh draws recovers the previous conditional law. In particular the final P has the required Haar marginal conditional on the marks.

Set $x_j=q_j(z^{<j},m)$ with these Gaussian vectors. Their empirical moments converge by independent sampling across sites. Inductively $Mx_l=z^l+o_{\Pr}(1)$ in normalized norm. The normalized Gram of the list $x_l,Mx_l$ tends to identity, because the q's are orthonormal and orthogonal to every Gaussian coordinate. The current $x_j$ has normalized norm tending to one and normalized inner products with the old list tending to zero. Hence $\|\Pi_L x_j\|_{(n)}=o_{\Pr}(1)$. This justifies using the nonzero perpendicular construction with high probability. The discarded part of $z^j$ has bounded expected squared norm, and $\|z^j\|_{(n)}\to1$. Since $B\to\delta$ in probability and $\|M\|=O_\delta(1)$, the image formula gives
$$
 \|Mx_j-z^j\|_{(n)}\to0\quad\text{in probability}.
$$
In fact the squared errors converge in mean by bounded higher normalized moments of $x_j,z^j$. This proves the desired comparison. It uses only convergence in normalized norm for old M-images, never their higher moments.

## 3.3 A common symbolic calculation

Consider any fixed finite computation using i.i.d. finite-dimensional site data of finite second moment independent of the projection, common coordinatewise globally Lipschitz maps of the data and previous outputs, and repeated multiplication by P. Maps, data law and depth are fixed independently of n. Position indices, observations of the individual matrix entries and dimension-dependent stopping rules are excluded.

First take finite site data. Track symbolic polynomials in the data types and independent standard normal variables, introducing a variable only for a genuinely new direction. Store the earlier queries $q_1,\ldots,q_j$ orthonormal and orthogonal to all Gaussian symbols. When asked to multiply a local polynomial p by M, in the limiting $L^2$ decompose
$$
 p=\sum_l a_l q_l+\sum_l b_l Z_l+r q_{j+1},\qquad r\ge0 .
$$
The two old lists are jointly orthonormal. Normalize the perpendicular residual if nonzero. If it vanishes omit the last term and create no symbol. The new query is polynomial and independent of the new Gaussian symbol and orthogonal to all old ones. The symbolic answer is
$$
 \sum_l a_l Z_l+\sum_l b_l(q_l+\kappa Z_l)+r Z_{j+1}. \tag{3.2}
$$
Indeed $Mq_l\simeq z^l$ and $Mz^l\simeq q_l+\kappa z^l$ in normalized norm by boundedness and the exact quadratic identity. Any polynomial equality only valid in limiting $L^2$ costs vanishing normalized error by empirical moment convergence. This handles singular query histories without inverses approaching singularity. Apply (3.2) by linearity to P. All choices of coefficients and the finite list of queries can be made before sampling.

At a Lipschitz operation approximate its value on previously stored symbolic polynomials in Gaussian-type $L^2$ by another polynomial to a prescribed tolerance. Polynomials are dense here. For instance a function orthogonal to all polynomials against a finite-dimensional Gaussian gives a signed measure with entire Laplace transform by Cauchy–Schwarz, all derivatives at zero zero, and hence zero Fourier transform. Apply this separately by type. For a fixed list the same error holds asymptotically on surrogate coordinates by empirical moments and continuity with polynomial growth. Compare to the actual computation by inserting the original Lipschitz map at the surrogate inputs. Only Lipschitz constants of the **original** local maps and bounded linear operator norms propagate earlier errors. At each step add just the chosen tolerance and a vanishing term. No exact iterate of an approximating polynomial is required.

For any tolerance this gives a common approximating law in the two ensembles, with joint empirical $W_2$ discrepancy at most a fixed multiple of the tolerance plus $o_{\Pr}(1)$, using the site pairing as a coupling. These deterministic approximating laws are Cauchy by triangle inequalities through the actual empirical laws (one may use just the Haar ensemble). Completeness yields a common limit. General marks follow by finite quantization in $L^2$, the empirical law of large numbers and the same Lipschitz propagation. This comparison proves existence and Haar identification with no random column signs introduced.

For uniform fixed row counts couple Bernoulli sampling by adding or removing the required number uniformly from the missing or present pool. Conditional on the original mask and marks the old query x is fixed. Orthogonality bounds $E[\|(P_{\rm new}-P_{\rm old})x\|_{(n)}^2\mid{\rm old}]$ by the changed fraction of the relevant pool times $\|x\|_{(n)}^2$. The fraction tends to zero and old normalized norms are tight. Conditional Markov on bounded events and insertion of the new projector on each old query give the assertion by induction. No operator-norm convergence of the projectors is used.

## 3.4 Converse and a calibrated specialization

For $v=U\mathbf1/\sqrt n$ the empirical mean of $P\mathbf1$ is $\sum_a R_{aa}v_a^2$. Haar gives limit δ by the chi-square calculation. For Bernoulli sampling its variance is $\delta(1-\delta)\sum v_a^4$. For m fixed rows it is
$$
 (m/n)(1-m/n)\frac{n\sum v_a^4-1}{n-1}
$$
by the two inclusion probabilities $m/n$ and $m(m-1)/(n(n-1))$. The statistic lies in $[0,1]$. Thus convergence in probability forces the variance to vanish, equivalent to $\max|v_a|\to0$ since $\sum v_a^2=1$. A single empirical mean detects necessity for the entire computation class.

We next give the calibrated recursion needed for recovery, including a deterministic exceptional sign mark. Use a bounded two-point standardized row law in M as in Chapter 2, or its negative. Suppose
$$
 z^t=M F_t(z^{t-1},s,w),\qquad
 E F_t(Z,s,W)^2=1,\qquad E_{Z,s} ZF_t(Z,s,w)=0
$$
at each w, with the first function ignoring the Gaussian argument. Here s is an independent Bernoulli support bit, W the limiting finite deterministic site mark, and Z standard normal independent of both. Functions are Lipschitz in the scalar argument separately at each type. Assume $\|U(E_{Z,s}F_t(Z,s,w_i))_i\|_\infty=o(\sqrt n)$. At each fixed horizon the limiting empirical trajectory is centered Gaussian independent of $(s,W)$, with unit variances and
$$
 E Z^t Z^u=E[F_t(Z^{t-1},s,W)F_u(Z^{u-1},s,W)]. \tag{3.3}
$$
Here the bit and mark are shared on the right. The Gram recursion extends positive semidefinitely by successive isometric embedding of the input span, preserving old vectors.

For polynomials, the symbolic inputs are orthogonal to **every** earlier Gaussian symbol at each w after averaging s, by Gaussian linear regression on the single previous standard normal. Orthogonalize the successive inputs against the old q's only. By induction each input and each normalized nonzero residual satisfies (3.1) by linearity. Its symbolic output is just the same linear combination of the independent Gaussian symbols. This gives (3.3) without the quadratic relation. For Lipschitz functions truncate the scalar Hermite expansion at degree at least one at each type, retaining constants and linear terms, then rescale by one common factor per time tending to one for the prescribed second moment. This preserves the tests. Compare to the resulting surrogate as in §3.3, always using the original Lipschitz maps to transport errors. Covariances converge by induction, Cauchy–Schwarz at the fixed normal marginals and continuity of Gaussian expectations of Lipschitz functions under covariance convergence, including singular limits (couple by the positive square root). There is no growing-depth assertion.

For exactly flat $U$, when $w_i=\sqrt n U_{0i}$ and all correlations except row 0 vanish uniformly, a two-valued array $a(w_i)$ is a linear combination of $\mathbf1,w$. Off row 0 its normalized transform is therefore small. At row 0 it tends to $E W a(W)$. Hence the mean test in this case reduces to $E W F_t=0$. One prescribed status of that row in a Bernoulli mask preserves all probability limits by division by its positive probability. This is used only after proving the empirical statement with the unconditioned mask.

**Remark. A two-step counterexample to averaging the derivative too soon.**

With deterministic site data, orthogonality of the query to the old Gaussian in the overall limiting law alone does not suffice.

Write $n=2^{2d}$, $i=(x,y)$ in two binary d-spaces, F for normalized Walsh, $v_i=(-1)^{x\cdot y}$ and $U=F\operatorname{diag}(v)$. Summing over y first gives $|(Fv)_a|=1$ for every a. In particular U is diffuse. Fix a nonzero binary frequency t and a deterministic mark $\chi_i=(-1)^{t\cdot i}$. Write $J=\operatorname{diag}(\chi)$ and L for frequency translation by t. Then $U J U^\top=L$.

Take $q_1=(1+\chi)/\sqrt2$, $q_2=\chi Z_1$. They are orthonormal and globally orthogonal to the output Gaussian symbols in the sense of Chapter 2. The mean tests hold since $Uq_1=(I+L)Fv/\sqrt2$ is bounded and the second mean vanishes. But the linear coefficient of the second query is χ, giving the matrix L of maximum entry one. For the same $M=U^\top\operatorname{diag}(\xi)U$ at each step the actual second vector is
$$
 MJ M q_1=U^\top\operatorname{diag}(\xi)L\operatorname{diag}(\xi)Uq_1 .
$$
In frequency coordinates the entries are $\xi_a\xi_{a+t}(Uq_1)_a$, invariant under translation by t. Thus this vector is exactly zero on every site with $\chi_i=-1$. This holds for **every** realization. The independent standard normal prediction would put second moment one on that half, and fails even weakly by a bounded continuous test on that type. For linear updates normalized errors propagate by bounded operators, so no surrogate with (2.2) and the predicted law can hide this discrepancy.

In the calibrated theorem the derivative vanishes separately after averaging the independent support bit at each deterministic mark. In the general computation theorem the site data are i.i.d. independent of the mask, and concentration controls the entire matrix of derivative coefficients. The counterexample violates precisely this safeguard. It is not a counterexample for the stated theorems.
