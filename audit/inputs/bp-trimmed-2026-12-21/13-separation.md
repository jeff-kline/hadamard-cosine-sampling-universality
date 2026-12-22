# 13. The exceptional coefficients do not determine the thresholds

This detachable supplement concerns ordinary real basis pursuit. It uses the [channel lemma](12-channels.md) and [random-support repair](05-repair.md). All results in Chapters 1–11 stand without it.

## 13.1 Statement and experiment

Fix $0<\rho<1$, then a ray $\alpha:\beta$ with $\alpha>\beta>0$, then $r=\alpha+\beta$ sufficiently small depending on the ray and $\rho$. Keep both masses fixed as the order increases. Write $W$ for the normalized two-by-two Walsh matrix. For primes $p\equiv3\bmod4$ take a normalized Paley base $B$ of order $m=p+1$, constant first row and distinct finite sign rows $f,g$ (sign rows always have their normalization removed). Set $H=B\otimes W$, $n=2m$, and let $z=(1,-1)$ on the two channels. Compare two marked row pairs in this **one matrix**,
$$
 (h_1,h_2)=(f,fz)\quad\text{and}\quad (h_1,h_2)=(f,g).
$$
Call these the split and mixed cases respectively. Here $f,g$ are repeated on both channels. For completeness one may take the bordered matrix with first row and column all ones and finite block $Q-I$, $Q_{xy}=\chi(x-y)$ for the quadratic character with $\chi(0)=0$. Indeed $Q^\top=-Q$, $Q\mathbf1=0$ and $QQ^\top=pI-\mathbf1\mathbf1^\top$ by summing $\chi((x-y)/(x'-y))$ over $y\ne x'$ for distinct $x,x'$. This proves orthogonality after normalization. There are infinitely many such primes since a number four times the product of any finite list of them minus one has a new prime divisor congruent to three modulo four.

The pairs have exactly uniform sign-pattern frequencies by balance and orthogonality. At each size fix a matching permutation of the four classes. Generate independent signs of means $(\alpha h_1+\beta h_2)/\rho$ for the first pair, and permute for the second. By the concentration and character checks in §9 of the channel lemma, fix a sequence of these prescriptions with the required simultaneous deviations tending uniformly to zero. Indeed the signs in each marginal are independent, and the sum of the two failure probabilities at tolerance $C\sqrt{\log m/m}$ is summable for large $C$. Now draw a uniform independent support at limiting density $\rho$, permuted for the second experiment. Use a common independent uniform row mask at limiting density $\delta$, or the Bernoulli version. The two exceptional prescription correlations match exactly between experiments at each size, and the corresponding signed support masses match exactly. The latter converge to $\alpha,\beta$. Other normalized prescription correlations vanish uniformly, and other signed support correlations vanish uniformly in probability.

**Conclusion.** Conditional on measuring both distinguished rows the split and mixed thresholds $b_W,b_P$ have the difference in §13.6, strictly negative of order $r^8$ on the fixed ray. For any fixed $b_W<\delta<b_P$, limiting success probabilities are $\delta^2$ and zero. Even conditional on observing all three named rows $f,fz,g$, the limits are one and zero. There is no finite-size estimate and no claim for biases tending to zero with the dimension. The tests and limits refer to each prescribed sequence constructed above.

## 13.2 Scalar equations

In the split case modulate columns by $f$ and multiply the signal by those signs. This preserves the optimization problem. The base now has a constant row at the old label of $f$. Use only this exceptional base frequency. In the mixed case keep the base unchanged and mark the three base frequencies $0,f,g$. For either case let $E$ span the marked base sign rows separately in each channel, with inner product given by the site average and channel **sum**. Coefficients in this basis have the Euclidean metric. For each prescribed pattern of the actual bits at these frequencies, write $E=R\oplus K$ for the measured and unmeasured Walsh directions. These are exact row and kernel directions at every size.

All site expectations in a channel use the limiting type law, retaining the marked base signs, support bit $s$ and sign $\epsilon$ in the current coordinates. Support probability conditional on each pattern is $\rho$. Let $l$ be the orthogonal projection of the signed-support means onto $E$. Its coordinates are the limiting site averages of each marked sign times $s\epsilon$ in each channel. At candidate base rate $b$ use the diagonal $D>0$ with $\det D=1$, and the means $J_j$, complements $\theta_j$ and covariances $T_{jk}$ of §1 of the channel lemma. These averages are taken **before** conditioning on the exceptional bits.

For a support weight $a_*$ near one seek $t_j>0$, $u\in R$, $v\in K$, $b,D$ satisfying the following equations. Suppress $j$ in scalar site formulas, take $Z$ standard normal independent of the types, and set
$$
 w=\theta D^2/J,\quad c=u+v/w,\quad X=\theta DtZ,\quad
 C=a_*s\epsilon+(1-s)\operatorname{clip}_1(tZ+c),\quad g=C-u,\quad Y=(Dg-X)/J .
$$
Require
$$
 g\perp E,\qquad
 \Pr(s=0,\ |tZ+c|<1)=\theta_j,\qquad
 (\theta_jD_jt_j)^2=\sum_k T_{jk}\mathbb E Y_k^2 .\tag{13.1}
$$
The first equation is on means. Let $k=D(X-\theta Y)=w(tZ-g)$. Then $k+v=w(tZ+c-C)$, $k\perp E$ in expectation, and $\mathbb E XY=0$ in each channel by the derivative equation. Thus
$$
 \sum_j\mathbb E[g_j k_j]
 =\sum_j\mathbb E[(J_jY_j+X_j)(X_j-\theta_jY_j)]=0
$$
by the variance equation and $\sum_j T_{jk}=J_k\theta_k$. Orthogonality gives $\sum_j\mathbb E[C_j(k_j+v_j)]=0$. Off support the product equals $|k+v|$ by clipping. Also $J_j>\rho$, so $b=\tfrac12\sum J_j>\rho$ by expected projection rank.

## 13.3 Why these equations give a threshold

Use the local solution proved below. At each base frequency project onto the span of the selected Walsh rows scaled by $D$ and conjugate back along $B$. Call the resulting projection $\mathcal P$. Its range is the measured space multiplied by $D$ in channel coordinates. The channel lemma applies to $M=\mathcal P-J$ and $X^{h+1}=M Y(X^h)$ with the initialization of its §9. In the mixed case retain the finite exceptional square of its §5. All limits here condition on a prescribed bit pattern of fixed positive probability, with the parameters fixed for that pattern before the unconditioned invocation.

The limiting second moments of successive differences $e_j^h=\mathbb E(X_j^h-X_j^{h-1})^2$ satisfy $e_j^{h+1}=\sum_kT_{jk}\mathbb E(Y_k^h-Y_k^{h-1})^2$. Since $\partial_XY=(\mathbf1_{\{s=0, |tZ+c|<1\}}/\theta-1)/J$, its mean square is $1/(J\theta)$. Conditional Hermite expansion at the common scale bounds the squared input difference by $e_j^h/(J_j\theta_j)$, strictly whenever $e_j^h>0$. Indeed $1-x^d<d(1-x)$ for $d\ge2$, $-1\le x<1$, and clipping has nonlinear mass on the positive off-support fraction. Summing and using the column sums of $T$ gives strict decrease of $\sum_j e_j^h$ away from zero. The loss is continuous in the two correlations and has a positive minimum on each compact set with sum bounded away from zero. Hence the sum tends to zero after the dimension limit.

For a sufficiently late fixed step, the exact measured-space and kernel vectors
$$
 D^{-1}\mathcal P Y+u,\qquad -D(I-\mathcal P)Y+v
$$
approximate $C,k+v$ respectively to arbitrarily small fixed normalized Euclidean error with high probability. Indeed substitute $\mathcal P Y=JY+X^{h+1}$ and replace $X^{h+1}$ by $X^h$ at that cost. The orthogonal complement of the scaled measured space is the inverse scaling of the original kernel.

Above the rate at $a_*=1$ use $a_*>1$ close enough that the base rate is still below $\delta$. Apply Chapter 5 to the first comparison, correcting on the support and leaving off-support error less than $a_*-1$. The residual is chosen before the independent reserve. Divide by $a_*$ and use support injectivity. Below threshold choose $a_*<1$ with base rate above $\delta$. The expected off-support term is strictly positive by the Gaussian tails, so the signed support term is strictly negative by §13.2. Raising its weight back to one makes the derivative strictly negative. The empirical limit and the normalized Euclidean comparison preserve this strict sign for the exact kernel vector.

Use the fixed-support-count version of Chapter 5 and the joint law of the base mask and support for repair. Successive choices are the rate slack, reserve rate, arbitrary reserve failure tolerance, normalized error tolerance and finally the finite iteration count. Exclude exceptional bits from the reserve at bounded probability cost. On the ordinary rows couple to the desired count by uniform padding above or thinning below, with overshoot probability tending to zero by the fixed rate slack. The ordinary rows outside the exceptional set remain exchangeable. Monotonicity in measurements preserves the witnesses. This proves the conditional thresholds at all strict inequalities.

## 13.4 Common and separate scales

Condition on observing the two distinguished rows in each experiment. Put $l_1=\alpha+\beta,\ l_2=\alpha-\beta$. In a scalar type of signed support mass $l_i$, define at $t>0$
$$
 C=s\epsilon+(1-s)\operatorname{clip}_1(tZ+c),\quad E C=c,\quad g=C-c,
 \qquad \theta=(1-\rho)\Pr(|tZ+c|<1),\quad J=1-\theta,
$$
$$
 e_i(t)=E g^2/t^2-\theta,\qquad d_i(t)=E(tZ-g)^2/t^2=J+e_i(t).
$$
The equation for $c$ is a contraction of factor at most $1-\rho$. It is stationarity of the squared distance in translation, strictly convex from the support term. Write the loss in reciprocal scale and translation $c/t$ as the mean square distance from $Z+c/t$ to the support point $\epsilon/t$ or off-support interval $[-1/t,1/t]$. Differentiation at the optimizing translation and $E(tZ-g)=0$ give
$$
 \partial_{\log t}d_i=-2e_i,\qquad
 -t^2e_i=E[(tZ-g)C]=l_i c-\rho+(1-\rho)E(|tZ+c|-1)_+ .
$$
For the first equality use $E[Zg]=t\theta$ and the distance derivative in reciprocal scale. In the second, the off-support product is the magnitude of the residual.

In the split case the two types are the physical channels and $v=0$, so the equations apply at the two possibly different scales $t_i$ of (13.1), with $b_W=(J_1+J_2)/2$.

In the mixed case the types are the two values of $fg$ after multiplying the local scalar variables by $f$. This is a change of variables inside the expectation. Each physical channel sees both types equally. Put
$$
 b_P=\min_{t>0}\tfrac12(d_1(t)+d_2(t)).
$$
For small biases the minimum is near $t_0$, the reciprocal of the unique Gaussian minimizer. Indeed as $1/t\to\infty$ the support sign variance, uniformly positive at small bias, gives coercivity even after translation. As $1/t\to0$ the value tends uniformly to one since $|c|\le1$ and $|g|\le2$. Use compact convergence between these ends. The curvature in log scale at zero bias is $2\kappa>0$ by the derivatives in §13.5. At the minimum the mean of the two $e_i$ is zero. Thus $b_P$ is the mean of the two $J$ values.

To verify that this scalar answer solves the mixed system, take $D=I$, both physical scales equal to that $t$, $v=0$, and in both physical channels $u=f c_{fg}$, using the two optimizing shifts. It is a linear combination of $f,g$ in the common channel, so lies in $R$ regardless of the four remaining bits. The conditional mean of $C-u$ vanishes in every pattern. The derivative equation holds since its probability is the average over the two types. In each physical channel $E g^2=(1-b_P)t^2$ by zero mean of the $e_i$. With $b=b_P$, $J_j=b$, $\theta_j=1-b$, $T_{jk}=b(1-b)/2$ and $E[Zg]=t(1-b)$ this gives $E Y_j^2=(1-b)t^2/b$, proving (13.1). The local uniqueness below identifies this solution and allows perturbation of the support weight.

## 13.5 Appendix to the comparison. Existence and the quadratic gaps

Fix one bit pattern. In (13.1) the means projected onto $E$ involve the signs only through $l$. In the second moments the support term involving a sign to the first power pairs it with $u$, which lies in $E$, and the squared sign is one. The pattern proportions and conditional support probabilities are fixed. Thus the system depends smoothly on the small masses and weight near $a_*=1$ by Gaussian integration at positive scales. The number of equations equals the number of parameters, namely $\dim E$ mean equations and four scalar derivative and variance equations for $u,v,b,\log D_1=-\log D_2,t_1,t_2$.

Put $p_0=1-\rho$, $A(t)=p_0\Pr(|tZ|<1)$, $B_2(t)=p_0E[Z^2\mathbf1_{|tZ|<1}]$ and $G(t)=\rho+p_0 E\operatorname{clip}_1(tZ)^2$. The base solution is $D=I$, $u=v=0$, $t_j=t_0$, $b=b_0=\Delta(\rho)$ and $\theta_0=1-b_0=A(t_0)$. Chapter 6 gives $G(t_0)=t_0^2 A(t_0)$. The log-scale derivatives are $A'=B_2-A$ and $G'=2t^2 B_2$. In particular
$$
 \kappa=A(t_0)-B_2(t_0)=2p_0\phi(1/t_0)/t_0>0
$$
for standard normal density $\phi$. At zero bias $e_i=G/t^2-A$ has derivative $-\kappa$ at $t_0$, giving the stated curvature.

Check the null differential at fixed data. The mean equation gives $-b_0\,du+b_0\,dv=0$ in $E$, hence both vanish by orthogonality. Write $d_j=d\log D_j$, $z_j=d\log t_j$, with $\sum_j d_j=0$. Enumerating the two singleton projections onto $(D_1,\pm D_2)$ together with the full and empty projections gives
$$
 dJ_j=db+2b_0\theta_0 d_j,\qquad dJ_j=\kappa z_j
$$
where the second identity comes from the derivative equation. Project the logarithmic variance differential onto the zero-average channels, denoted by $\perp$. At the base all entries of $T$ are identical, so variation of the input second moments has no such component. The remaining variation on the right is the logarithmic derivative of the row sum $J_j\theta_j$. This gives
$$
 2(d_j+z_j^\perp-dJ_j^\perp/\theta_0)
 =(1/b_0-1/\theta_0)dJ_j^\perp .
$$
Substitution gives $z_j^\perp=d_j=0$. For the common differential $D=I$ to first order and $1-b=A(t)$. Directly $E Y^2=(G(t)-A(t)^2t^2)/b^2$ along this branch at zero bias. Thus the common variance equation reduces, up to a nonzero factor, to $G(t)-t^2A(t)=0$. Its log-scale derivative is $-\kappa t_0^2$, so the common differential and $db$ vanish. The implicit function theorem gives a unique smooth branch near the base for each of the finitely many patterns, including both weight perturbations.

At $a_*=1$ simultaneous sign reversal of the masses negates $u,v$ and preserves the other parameters. In the coefficient metric the linear mean equation $l-b_0u+b_0v=0$ yields
$$
 c=l_R/b_0-l_K/\theta_0+O(\|l\|^3).
$$
Let bars denote averages over channels and their site patterns, $z_j=\log(t_j/t_0)$ now denote deviations, and identify $l$ with its function in $E$. The zero pairing of §13.2 reads
$$
 0=\sum_j w_j\left[E(s\epsilon c)-\rho+p_0E(|t_j Z+c|-1)_+\right].
$$
Here the last expectation averages the shifts over patterns and the normal, using conditional support probability $\rho$. Each bracket vanishes at the base and starts at second order. The log-scale and second shift derivatives of the tail term there are $t_0^2\kappa,\kappa$. For $1-p_0\Pr(|tZ+c|<1)$ they are $\kappa,\kappa/t_0^2$, by differentiation of the normal distribution. Hence
$$
 0=\overline{lc}+t_0^2\kappa\bar z+\tfrac12\kappa\overline{c^2}+O(\|l\|^4),\qquad
 b-b_0=\kappa\bar z+\frac{\kappa}{2t_0^2}\overline{c^2}+O(\|l\|^4).
$$
Eliminating the scale gives
$$
 b=b_0+\frac1{2t_0^2}\left(\frac{\|l_K\|^2}{\theta_0}-\frac{\|l_R\|^2}{b_0}\right)+O(\|l\|^4).
$$
In either experiment the two nonzero Walsh coordinates in this metric are $\sqrt2\alpha,\sqrt2\beta$. Any pattern missing at least one of them therefore raises the threshold by at least a fixed positive multiple of $r^2$ relative to the both-in threshold for small $r$ on the fixed ray.

## 13.6 An exact identity and the first nonzero difference

For the split solution, reuse $A$ below for $b(1-b)$ and abbreviate $e_i=e_i(t_i)$.
Write $A=b(1-b)$, $h=(D_1^2-D_2^2)/(D_1^2+D_2^2)$, $a_i=J_i\theta_i$, $x_i=w_i t_i^2$. Enumerating empty, single and double selection gives
$$
 J_1=b+Ah,\quad J_2=b-Ah,\quad T_{12}=A(1-h^2)/2,\quad
 T_{ii}=a_i-T_{12}.
$$
Indeed each single selection projects onto a vector proportional to $(D_1,\pm D_2)$. The left sides of the variance equations are $a_i x_i$. Integration by parts gives $E Y_i^2=x_i(1+e_i/a_i)$. Sum the equations and then take the first to get
$$
 x_1 e_1+x_2 e_2=0,\qquad
 T_{12}(x_1-x_2)=x_1 e_1\{1-T_{12}(1/a_1+1/a_2)\}.
$$
Two useful cancellations are
$$
 1-T_{12}(1/a_1+1/a_2)=3A h^2+O(h^4),\qquad
 \log(w_1/w_2)=2[\operatorname{arctanh}h-\operatorname{arctanh}(bh)
                    -\operatorname{arctanh}((1-b)h)]=2Ah^3+O(h^5).
$$
For the first use $a_{1,2}=A[1\pm(1-2b)h-Ah^2]$. Both estimates are uniform near the interior base point.

**Expansion.**

Let $r=\alpha+\beta$. Smoothness and parity give $h,e_i=O(r^2)$. Hence $L=\log(x_1/x_2)=O(r^6)$ and
$$
 \log(t_1/t_2)=L/2-Ah^3+O(r^{10}).
$$
Put $\bar t=\sqrt{t_1t_2}$ and $z=\frac12\log(t_1/t_2)$. The weighted identity gives $e_1(t_1)+e_2(t_2)=(1-\exp L)e_1(t_1)=O(r^8)$. At a common log scale $y=\log\bar t$ the two derivatives of $e$ in $y$ differ by $O(r^2)$ since the one-channel function is smooth and even in its own signed mass. Thus shifting the arguments by $z,-z$ changes the sum by $O(r^2|z|+z^2)=O(r^8)$. The common-scale mean is $O(r^8)$ too. The envelope identity and curvature bounded above and away from zero imply a log-scale error $O(r^8)$ and an objective excess $O(r^{16})$ at $\bar t$. Expand both objectives to first order in the opposite shifts, with remainder $O(z^2)=O(r^{12})$. Using the envelope identity and $e_2(t_2)=-e_1(t_1)+O(r^8)$ gives
$$
 \tfrac12[d_1(t_1)+d_2(t_2)]=b_P-e_1\log(t_1/t_2)+O(r^{12}).
$$
But this left side equals $b_W+(1-\exp L)e_1/2$. Consequently
$$
 b_W-b_P=A h^3 e_1+O(r^{12}).
$$
For the sign set $b_0=\Delta$, $A_0=b_0(1-b_0)$, and $F=(l_1^2-l_2^2)/b_0^2=4\alpha\beta/b_0^2$. Since $c_i=l_i/b_0+O(r^3)$ and the log scales differ by $O(r^6)$, the shift derivatives computed in §13.5 give
$$
 h=\frac{\kappa F}{4A_0 t_0^2}+O(r^4),\qquad
 e_1=-\frac{(b_0+\kappa/2)F}{2t_0^2}+O(r^4).
$$
In the second formula subtract the two identities for $-t_i^2 e_i$, then use $e_1+e_2=O(r^8)$. Thus
$$
 \boxed{b_W-b_P=-\frac{\kappa^3(b_0+\kappa/2)}{128 A_0^2 t_0^8}
       \left(\frac{4\alpha\beta}{b_0^2}\right)^4+O(r^{10})<0}
$$
for fixed sufficiently small biases on the stated ray. First fix these constants, then take the dimension limit. No claim of observability at modest orders is intended.

By §13.5 every other split threshold is above $b_P$ for sufficiently small fixed masses, since the quadratic gaps dominate this eighth-order width. The mixed both-in threshold is independent of the four other bits, and omission only raises it. Thus throughout the specified open interval the split experiment succeeds precisely on the both-in event up to vanishing error probability, while the mixed experiment fails with probability tending to one. The probability of including both tends to $\delta^2$ for either row model. Conditioning on any further fixed statuses costs only a bounded factor.

The numbers $\alpha,\beta$ in the coefficient are whole-matrix averages. For instance after split modulation $W(l_1,l_2)^\top=\sqrt2(\alpha,\beta)^\top$, which accounts for the factor $1/2$ in §13.5 versus the whole-matrix normalization.

The product of the split pair is $z$, whose multiplication permutes the Walsh channel rows. The product of the mixed pair is $fg$. Multiplying a base sign row outside $0,f,g$ by $fg$ gives correlations $O(m^{-1/2})$ with every base row by the character-sum calculation in §9 of the channel lemma (the equal-row case is zero). This exhibits a difference invisible in the two exceptional correlations and their joint pattern frequencies. The example leaves a general classification of multiplication operators open.
