# Stage 1: independent reconstruction (Exam A)

Examiner: Claude Opus 5.5 (`claude-opus-5-5`), reasoning-effort setting 15 as configured by the harness. Run as a subagent spawned by a coordinator session. No other agents were used.

**Exposure (this Stage 1 is NOT cold).** Before BLIND.md, my context already held: (i) the user's pasted Codex update discussing this paper's cuts. It names a "general variance criterion (V)", a LASSO result that "leaves coefficient risk open", a "Haar witness argument already developed in Chapters 3 and 6", "strict-failure", the Amelunxen–Lotz–McCoy–Tropp citation for the Gaussian transition, and [a private assessment, redacted]. (ii) The pasted author handoff: the title "A row-correlation criterion for universality in compressed sensing", word counts, and "the qualitative induction closes independently of (2.6)". (iii) The user's memory index, including the line "Exam subagents are not fresh". No proof text, verdict or examiner report was in context. Below, "exposed" marks every point where that context could have steered me.

Rules followed: I read only BLIND.md and the handoff, ran no Python, no numerics, no Git, and wrote only in out/.

Notation. $u_a$ is row $a$ of $U$, and $\langle\cdot,\cdot\rangle$ is the Euclidean inner product. $E:=B-J$. Orthogonality gives $B\mathbf1=B^\top\mathbf1=\mathbf1$, so $EJ=JE=0$ and $BB^\top=J+EE^\top$, $B^\top B=J+E^\top E$.

---

## VI. DCT-II squared-entry operator (proved)

Take $H_{ai}=c_a\cos(\pi a(2i+1)/2n)$ with $c_0=n^{-1/2}$, $c_a=(2/n)^{1/2}$, and $a,i\in\{0,\dots,n-1\}$. Then $B_{0i}=1/n$, and for $a\ge1$ we have $B_{ai}=\frac1n\big(1+\cos(2\pi a(i+\tfrac12)/n)\big)$. So row 0 of $E$ vanishes and $E_{ai}=\frac1n\cos(2\pi a(i+\frac12)/n)$ for $a\ge1$.

Write $C_k:=\sum_{i=0}^{n-1}\cos(2\pi k(i+\frac12)/n)$. Then $C_k=\operatorname{Re}\big(e^{i\pi k/n}\sum_i e^{2\pi i ki/n}\big)$, which is $n\cos(\pi k/n)$ if $n\mid k$ and $0$ otherwise. For $1\le a,b\le n-1$ this gives
$$(EE^\top)_{ab}=\tfrac1{2n^2}(C_{a-b}+C_{a+b})=\tfrac1{2n}\big([a=b]-[a+b=n]\big).$$
So $EE^\top=\frac1{2n}(I-\Pi)$ on indices $1..n-1$, where $\Pi$ is the involution $a\mapsto n-a$. The operator $I-\Pi$ has eigenvalues $0$ (on $\Pi$-symmetric vectors and on $e_{n/2}$ when $n$ is even) and $2$ (on antisymmetric vectors $e_a-e_{n-a}$ with $a\ne n-a$). An antisymmetric vector exists iff $n\ge3$. Hence $\|E\|_{\rm op}^2=1/n$ for $n\ge3$, so $\|B-J\|_{\rm op}=1/\sqrt n$ exactly. For $n=2$ the only index is $a=1=n/2$, so $EE^\top=0$ and $B=J$ (entries are $\pm2^{-1/2}$). $n=1$ is trivial. **Both the bound and the equality hold.** The DCT-II satisfies (S) with $K=\sqrt2$ and $L=1$.

Also, row 0 is constant, so $(H\mathbf1)_0=\sqrt n$. **The all-ones sign pattern is not diffuse for DCT-II** ($\gamma_n=1$). Every other row is orthogonal to $\mathbf1$, so this is exactly one exceptional row with $r=1$.

---

## I. Repeated use of one mask under (S)

### Reduction to the transform domain
$Uz^j=\sqrt\omega\,\xi\odot UA_j$ exactly, so $z^j_i=\sqrt\omega\sum_a U_{ai}\xi_a (UA_j)_a$. Then $P=U^\top RU=\delta I+\sqrt{\delta(1-\delta)}\,U^\top{\rm diag}(\xi)U$ with $\xi_a=(R_a-\delta)/\sqrt{\delta(1-\delta)}$ (bounded, centered, variance 1). This is why I feeds V and III.

### Where the second inequality of (S) enters (the leading same-site covariance)
The first-chaos (diagonal pairing) part of the same-site covariance is
$$\mathbb E_\xi[z^j_iz^k_i]\ \ni\ \omega\sum_a B_{ai}(UA_j)_a(UA_k)_a=\tfrac{\omega}{n}\langle A_j,A_k\rangle+\omega\big(E^\top v\big)_i,\qquad v=(UA_j)\odot(UA_k).$$
I used $\sum_a(UA_j)_a(UA_k)_a=\langle A_j,A_k\rangle$ (orthogonality). **My bound:**
$$\tfrac1n\|E^\top v\|_1\le\tfrac1{\sqrt n}\|E^\top v\|_2\le\tfrac{L}{n}\|UA_j\|_4\|UA_k\|_4\le L\Big(\tfrac{\|UA_j\|_\infty\|UA_k\|_\infty\|A_j\|_2\|A_k\|_2}{n^2}\Big)^{1/2}.$$
This is $o(1)$ iff $\|UA_j\|_\infty=o(\sqrt n)$, because $\|x\|_4^4=o(\|x\|_2^4)\iff\|x\|_\infty=o(\|x\|_2)$. Split $A_j=\bar\mu_j\mathbf1+(\text{centered part})$. The mean part contributes $\bar\mu_j U\mathbf1$, and D makes it $o(\sqrt n)$. Without marks, the $s$-dependence of the conditional mean is i.i.d. and centered, so it creates no spike. The fluctuation part must be shown to have no spike row. A leave-one-row-out linearization gives $(UA_j)_a=(UA_j^{(a)})_a+\sqrt\omega\xi_a(UA_{j-1})_a\sum_iB_{ai}\partial_zA_j(z_i)+\dots$, and the zero linear coefficient $\mathbb EZA_j=\mathbb E\partial A_j=0$ (Stein) kills the self-term. That is the role of $\mathbb EZA_j=0$. The second inequality also gives $\|BB^\top-J\|=\|EE^\top\|\le L^2/n$, which controls the 4-index contractions $T_{aabb}$ in the chaos expansion. **So (S2) enters exactly where $B$ multiplies a row-energy vector: same-site covariances, and diagonal contractions of the 4-tensor $T_{abcd}=\sum_iU_{ai}U_{bi}U_{ci}U_{di}$.** Off-diagonal contractions need only orthogonality, e.g. $\|T\|_{(ab),(cd)}=1$ and $\sum_bT_{abcb}=\delta_{ac}$.

### Counterexample: bounded entries without (S2) (verified on paper)
Let $H=H_m\otimes G$ with $n=2m$, $m=4^k$, $H_m$ the normalized Sylvester matrix, and $G=\begin{pmatrix}c&-s\\ s&c\end{pmatrix}$ with $\theta=\pi/8$. Take $\sigma=\tau\otimes(1,1)$ with $\tau$ bent, so $|(H_m\tau)_b|=1$. Then:
- **Bounded entries.** Entries are at most $\sqrt2\cos(\pi/8)/\sqrt n$.
- **(S2) fails.** $B=J_m\otimes B_G$, so $B-J=J_m\otimes\frac{\cos2\theta}2\begin{pmatrix}1&-1\\-1&1\end{pmatrix}$ has norm $\cos 2\theta=2^{-1/2}$.
- **D holds.** $U\mathbf1=(H_m\tau)\otimes G\mathbf1$, so $\|U\mathbf1\|_\infty\le\sqrt2$ and $\gamma_n\le\sqrt{2/n}$.

Take $A_1\equiv\omega^{-1/2}$. It is Lipschitz with $\mathbb EA_1^2=1/\omega$. Then $z^1_i=\sum_aU_{ai}\xi_a(U\mathbf1)_a$. The Lindeberg weights are at most $K\gamma_n\to0$, so $z^1_i\approx N(0,c_i)$ with $c_{(j,\beta)}=\sum_\alpha G_{\alpha\beta}^2(G\mathbf1)_\alpha^2=1\mp\frac12\sin4\theta\in\{\frac12,\frac32\}$. The average squared off-site covariance is $n^{-2}\|U\mathbf1\|_4^4\le\gamma_n^2\to0$, so the empirical law concentrates. The empirical law tends to $\frac12N(0,\frac12)+\frac12N(0,\frac32)$, not to $N(0,1)$. **So the conclusion fails with bounded entries alone, even at horizon 1 and under D.** The failure comes from the mean: with centered $A_1$, step 1 would survive.

### Main claim under (S)+D
Status: **plausible, not proved by me.** Route: polynomial approximation of the $A_j$, then a moment/graph expansion in $\xi$ (tensor chaos). Show that every non-tree contraction is $o(1)$, using the orthogonality contractions above, $\|EE^\top\|\le L^2/n$, the entry bound, and the no-spike property propagated by induction. Show that tree contractions reproduce the Gaussian recursion. A Gaussian replacement of $\xi$ does not by itself help, because $U^\top{\rm diag}(g)U$ is not rotationally invariant either. Gaps:
- (G-I.1) the induction proving $\|U(A_j-\mu_j)\|_\infty=o(\sqrt n)$;
- (G-I.2) control of higher-chaos same-site terms where one $\xi_a$ repeats with fourth-cumulant weight;
- (G-I.3) Lipschitz (non-smooth) $A_j$ in the Stein step.

### Variant with deterministic marks
- **Averaging the linear coefficient over marks does NOT suffice (counterexample, verified on paper).** Take Sylvester $H$ (so $B=J$ and (S) holds with $L=0$), any $\sigma$, and $w_i=(-1)^{u\cdot i}$ with $u\ne0$. Then $W:=U{\rm diag}(w)U^\top$ is the permutation $a\mapsto a\oplus u$, and $U_{ai}U_{a\oplus u,i}=w_i/n$. Let $A_1(s,w)=\sqrt{2/\omega}\,\mathbf1[w=1]\,\epsilon(s)$ with $\epsilon(s)=(s-\rho)/\sqrt{\rho(1-\rho)}$. Let $A_2(z,s,w)=\omega^{-1/2}wz$. Then all means are zero (so $U\mu^j=0$), $\mathbb EA_j^2=1/\omega$, and $\mathbb E[ZA_2\mid w]=\omega^{-1/2}w\ne0$, but its average over $W$ (uniform $\pm1$) is $0$. We get $z^2=\omega^{1/2}U^\top{\rm diag}(\xi)W{\rm diag}(\xi)UA_1$, a pure off-diagonal second chaos because $W_{aa}=0$. Its exact conditional variance is $\omega\cdot\frac1n\sum_k(1+w_iw_k)A_k^2$: the second pairing equals $\frac{w_i}{n}\langle A,{\rm diag}(w)A\rangle$. This tends to $2$ on sites with $w_i=+1$ and is exactly $0$ on sites with $w_i=-1$. A homogeneous chaos with zero variance vanishes, so $z^2_i\equiv0$ there. The predicted law is $N(0,1)$ for every mark, but half the empirical mass sits at $0$. The $n=2$ case checks this directly: $M{\rm diag}(w)M$ is diagonal and $z^2_2=0$. The mechanism is that deterministic marks can align with the transform's group structure. Random i.i.d. bits cannot: for random $s$ the off-diagonal $W_{ab}$ is $O(n^{-1/2})$ and the cross pairing is $O(1/n)$. That is why averaging over $s$ is enough in the main claim.
- **With per-mark zero coefficients and $\|U\mu^j\|_\infty=o(\sqrt n)$:** plausible under (S), same route as the main claim. The structured mark contribution $U^\top{\rm diag}(Ew)U$ has operator norm at most $L$ but acts on vectors with no spike. Not proved.

---

## II. Spectral bound and exact correction (bounded entries only)

### II.1 $\|EHF\|^2\le r_++\epsilon$ with probability $1-O(n^{-L'})$
Here $E,F$ are the Bernoulli selectors of II (not $B-J$). Note $r_+=\sin^2(\alpha+\beta)$ with $p=\sin^2\alpha$, $q=\sin^2\beta$, so $r_+<1\iff p+q<1$ (checked).

Route: the trace method on $\mathbb E\,{\rm tr}(EHFH^\top)^k$ with $k\asymp\log n$. Write $E=pI+\tilde E$ and $F=qI+\tilde F$, and expand the centered parts by the moment–cumulant formula. Blocks have size at least 2, and blocks are free relative to each other. Indices carrying $p$ or $q$ are unrestricted, and orthogonality contracts them.

- **Hardest piece I could reconstruct: fixed-$k$ universality.** For $k=2$ the moment is exactly $p^2q^2+p(1-p)q^2+p^2q(1-q)+O(K^2/n)$, using only row and column norms and $\sum H_{ai}^4\le K^2$. Non-crossing terms reduce by orthogonality to products of unit row norms. The basic crossing term is $\frac1n\sum_{a,b,i,j}B_{ai}B_{bi}B_{aj}B_{bj}=\frac1n\|BB^\top\|_F^2\le K^4/n$ by the entry bound alone. So fixed-$k$ moments match the free (Wachter/Jacobi) law, and (S2) is not needed for II.1.
- **Gap (G-II.1).** The combinatorial count uniform in $k\asymp\log n$, which is needed for the $n^{-L'}$ tail. I did not reconstruct it.
- **Obstruction checked.** In Sylvester $H$, the coset blocks $(c\oplus V^\perp)\times V$ are rank-one with norm 1 when fully selected, but that has probability about $(pq)^{\sqrt n}$. A typical selection gives norm $\sqrt{pq}<r_+$. No counterexample found.
- **Fixed counts (proved).** $\|E'HF\|\le\|EHF\|$ when $E'\le E$. Couple a uniform $m$-subset inside a Bernoulli($p'$) set with $p'>m/n$: conditioned on $|S|\ge m$, a uniform $m$-subset of $S$ is uniform on $[n]$. The failure probability $\Pr(|S|<m)$ is exponentially small. Then use continuity of $r_+$ and slack in $p'+q'<1$.

### II.2 Reserve correction
- **Reduction (proved).** Let $V=\{u\in{\rm row}(A):u_S=0\}$. By duality,
$$\operatorname{dist}_\infty(r,V)=\sup\{\langle r,x_{S^c}\rangle:\ x\in\ker A,\ \|x_{S^c}\|_1\le1\},$$
since $V^\perp=\ker A+\mathbb R^S$ and $r_S=0$. II.1 at rates $(1-b',\rho+o(1))$, with $\rho<b'$, gives a lower bound on $\sigma_{\min}$ of $A$ restricted to the columns $S\cup T$, for any small $T$. So exact matching on a small set of large entries is always possible with the rows $R$ alone. The difficulty is purely the sup norm off the support.
- **Hardest estimate.** For fixed $r$, the reserve randomness makes each off-support correction entry sub-Gaussian (Hoeffding) with variance proxy at most $K^2\|y\|^2/n$. A single correction step therefore leaves sup error of order $\sqrt{v_0\log n}$, which is unbounded for fixed $v_0$. A union bound in one step cannot give the claim. A multi-stage truncate-and-correct scheme with independent sub-reserves reduces the residual energy super-exponentially ($v\mapsto v\,e^{-t^2/2v}$ heuristically). Reaching $v\lesssim t^2/\log(n/\epsilon)$ seems to need about $\log^*n$ stages. **Gap (G-II.2):** I cannot close II.2 with $v_0$ independent of $n$. The claim is unverified by me.
- **Quantifier swap: REFUTED (Sylvester Hadamard, which satisfies (S)).** Fix $V$ of index $m=\lceil c\log n\rceil$ and $c=1/(2\ln\frac1{1-b'})$, with $b'=b+\beta-b\beta<1$. The $n/m$ disjoint cosets of $V^\perp$ each avoid $R\cup{\rm Res}$ independently with probability $n^{-1/2}$, so whp some coset $c_0\oplus V^\perp$ avoids it. Then $x=\chi_{c_0}\mathbf1_V\in\ker A$, since $Hx$ is supported on $c_0\oplus V^\perp$. After the reserve, choose $r=\alpha\,x_{S^c}$. Then $\|r\|^2\approx\alpha^2(1-\rho)n/m\le nv_0$ allows $\alpha\asymp\sqrt{v_0\log n}$, and the duality bound gives $\operatorname{dist}_\infty\ge\alpha\to\infty>t$. This holds for every fixed $t,v_0$. The same attack with constant $m$ is consistent with the stated (unswapped) order: an adversary who knows only $R$ succeeds with probability $(1-\beta)^m$, which is less than $\epsilon$ once $v_0\ll t^2/\log(1/\epsilon)$.

---

## III. Basis pursuit equivalence

Recovery of $x$ depends only on (support, signs). In $H$-coordinates the sign pattern is $\sigma$ on the support. $\Delta(\rho)$ is the normalized statistical dimension of the $\ell_1$ descent cone, the Donoho–Tanner/ALMT transition (exposed: the citation was in context).

- **(b)⇒(c):** trivial.
- **(c)⇒(a), proved, using only orthogonality but with the quantifier over densities.** Suppose $\limsup\gamma_n=c>0$, with row $a_0$ satisfying $\langle\mathbf1,u_{a_0}\rangle\ge c\sqrt n$ along a subsequence (flip $h$ if the sign is negative). If $a_0$ is not selected (probability $1-\delta$, independent of everything else), then $u_{a_0}\in\ker A$. The directional derivative of $\|\cdot\|_1$ at $x$ along $-u_{a_0}$ is $-\langle\mathbf1_T,u_{a_0}\rangle+\|u_{a_0,T^c}\|_1\le\sqrt n\,((1-\rho)-\rho c)+O_p(1)$. This uses Cauchy–Schwarz $\|u\|_1\le\sqrt n$ and $O(1)$ variances under uniform or Bernoulli $T$. If $\rho>1/(1+c)$ this is negative, so $x$ is strictly not a minimizer. Choose any $\delta\in(\Delta(\rho),1)$: the failure probability is at least $1-\delta-o(1)$, contradicting (c). (S) is not used.
- **Individual sparsity.** The argument needs $\rho>1/(1+c)$, so it uses the quantifier over all densities. At a given $\rho$, necessity would follow for Hadamard from IV ($d_->\Delta$ for $r>0$, proved below) if exactly one row is exceptional. In general D can fail through up to $c^{-2}$ rows, so a multi-row version is needed. Not established at each individual $\rho$.
- **(a)⇒(b): main theorem, route only.**
  - *Above the curve:* a V-type computation produces $\tilde w=P\tilde w$ that matches the Haar dual certificate in empirical law. Correct $\tilde w_T$ to $\mathbf1$ by least squares (II.1 injectivity, $\rho<b$). Then the off-support excess $r$ satisfies $r_S=0$, has small $\ell^2$ norm, and is fixed before the reserve, so it is repaired in $\ell^\infty$ by II.2. This works because measurements split into $R$ (rate $b<\delta$, still above the curve) plus a reserve. Uniqueness also needs injectivity on $T$, which comes from II.1.
  - *Below the curve, strict failure:* produce $h=(I-P)v$ from a fixed-horizon computation. Then $f(h)=\sum_Th_i+\|h_{T^c}\|_1$ is a Lipschitz, linear-growth functional of the empirical law. If the Haar version has $f/n\to-c<0$, so does the structured version. This is a "Haar witness" (exposed: the term was in context).
  - Dependencies: V (and therefore I) and II.1 and II.2, plus the external input that for Haar $P$ a finite-horizon computation reaches the $\Delta$ transition, which comes from ALMT plus Gaussian AMP theory.
- **Bernoulli vs uniform: same conclusions (proved by monotonicity).** Success is monotone increasing in the row set and decreasing in the support. For subsets $T'\subset T$ with the same signs, the null-space condition is inherited. Strict failure is monotone the other way. Sandwich with rates $\delta\pm\epsilon$ and $\rho\pm\epsilon$, using slack off the curve and continuity of $\Delta$. The necessity proof works verbatim for Bernoulli sampling.
- **DCT-II with all-ones signs: not diffuse** (VI).

---

## IV. One exceptional row (Hadamard)

- **Derivation of the formulas (Haar-conic heuristic, verified algebraically).**
  - *Row included:* $\ker A\subset u_0^\perp$, and failure means meeting $C\cap u_0^\perp$. The polar inside $u_0^\perp$ is $\Pi(C^\circ)$. Minimizing $\|g-\tau(s_T+w)-c\sqrt n\,u_0\|^2/n$ coordinatewise, using $u_{0i}=\epsilon_i/\sqrt n$ and mean of $\epsilon$ on $T$ equal to $r$, gives $\rho(1+\tau^2-2rc\tau+c^2)+(1-\rho)T(\tau,c)$. This is exactly $d_+$.
  - *Row omitted:* $\ker A=\mathbb Ru_0\oplus N'$, and failure means $N'$ meets $\Pi C$. The polar is $C^\circ\cap u_0^\perp$, and the Lagrangian in $c$ gives exactly $d_-$.
- **Properties (proved).**
  - $d_+\le\Delta\le d_-$: take $c=0$.
  - Strict inequalities for $r>0$ and $\rho\in(0,1)$. $\partial_c$ at $c=0$ is $\mp2\rho r\tau$, because $T$ is even in $c$, and $\tau^*>0$. For $d_-$, use pointwise strictness plus coercivity in $\tau$; at $\tau=0$ the value is $1$.
  - $d_-=1$ when $\rho r\ge1-\rho$. As $c\to\infty$, the objective is $1+\tau^2+2c\tau(\rho r-(1-\rho))+o(1)$. If $\rho r>1-\rho$, the sup is infinite for $\tau>0$, and $\tau=0$ gives exactly $1$. At equality, the sup is at least $1+\tau^2$, and $d_-\le1$ via $\tau=0$.
  - The unconditional limit on $(d_+,d_-)$ equals $\Pr(\text{row }0\text{ selected})=\delta$, given the two conditional limits.
- **Structured-matrix claim: route only.** Condition on inclusion of row 0. Treat $\epsilon$ as a deterministic mark (I-variant), with row 0 removed from the mask, because $U\epsilon=\sqrt n e_0$ is a spike. The remaining rows satisfy D by hypothesis. Then repeat III's certificate and witness argument with the extra multiplier $c$. Gap (G-IV): everything in III, plus the mark variant of I.
- **$r=1$ with $m_n\to\infty$, $m_n=o(n)$ disagreements.** For $\rho>\frac12$ the failure is strict through $-u_0$, since $f(-u_0)=((1-2\rho)n+2|T\cap{\rm Dis}|)/\sqrt n<0$. At $\rho=\frac12$ with fixed count, zero disagreements give the tie $f(-u_0)=0$. With $m_n\to\infty$, $f(-u_0)=2|T\cap{\rm Dis}|/\sqrt n>0$, so $u_0$ alone does not fail. Perturb instead: $h=-u_0-\eta n^{-1/2}P_{N'}s'$ with $s'=\mathbf1_T-\mathbf1_{T^c}$. Heuristically, with delocalized entries for $P_{N'}s'$, this gives $f(h)\le o(\sqrt n)-\eta(1-\delta)\sqrt n+\sqrt n\,e^{-c/\eta^2}<0$. **My answer: the failures are strict, not ties.** This is conditional on the empirical law of $P_{N'}s'$, which is a V-type computation. Unverified.

---

## V. Computations and regression under (S)

- **Sufficiency of D (route).** $P$ is $\delta I$ plus a scaled mask (I). Reduce a general computation to the divergence-free form by Onsager orthogonalization. Gap (G-V.1): I did not reconstruct that reduction.
- **Bernoulli→uniform for computations (proved sketch).** Couple so that $R,R'$ differ on $O_p(\sqrt n)$ rows, chosen uniformly given $R'$ and independent of the $R'$-computation. Then $\mathbb E\|(P-P')v\|^2\le\frac{O(\sqrt n)}{|R'|}\|v\|^2=O(\sqrt n)$. The error propagates through Lipschitz steps and $\|P\|\le1$, and an $o(n)$ squared-$\ell^2$ perturbation does not move the W2 empirical law.
- **Necessity: a single computation suffices (proved, orthogonality only).** Apply the constant map to the marks to get $\mathbf1$, then compute $P\mathbf1$. Its empirical mean is $\langle\mathbf1,P\mathbf1\rangle/n=\frac1n\sum_aR_a(U\mathbf1)_a^2$. Its variance is at least $\delta(1-\delta)(c^2n-1)^2/n^2\cdot(1-o(1))$ along a subsequence where $\gamma_n\ge c$, for both Bernoulli and fixed-count sampling. So the empirical law cannot converge in probability, whereas Haar gives $N(\delta,\delta(1-\delta))$.
- **Direct Haar identification.** The route is Bolthausen conditioning or the Gaussian representation $P=G(G^\top G)^{-1}G^\top$ (classical external Haar AMP theory). The I proof does not apply verbatim to Haar $O$, whose entries are only $O(\sqrt{\log n/n})$. Gap (G-V.2).
- **Strongly convex $J$.** Proximal gradient is a V-computation that contracts uniformly in $n$, so the joint law and risk follow from V (route sound, given V).
- **The strongly convex class forces D for every fixed input law (proved).** Take $J(u)=\kappa(u-b)^2/2$. Using $(P+\kappa)^{-1}=\frac{P}{1+\kappa}+\frac{I-P}{\kappa}$, the empirical mean of $\hat u$ is $b+\frac{\langle\mathbf1,P\mathbf1\rangle}{n}\cdot\frac{m_x-b}{1+\kappa}+o_p(1)$. With $b\ne m_x$ this mean stays random when D fails. Plain ridge already works when $m_x\neq0$. For centered inputs ridge does not detect the failure, so the shift is needed.
- **LASSO.** $P\hat u=A^\top A\hat u$ is unique even when $\hat u$ is not. Route: approximate by $J_\epsilon=\lambda|\cdot|+\epsilon u^2/2$, then let $\epsilon\to0$, using strong convexity in $Au$. Gap (G-V.3): a whp LASSO solution with $\|\hat u\|^2/n=O(1)$. The $\ell_1$ bound alone gives only $\|\hat u\|_2^2=O(n^2)$. Coefficient risk is open, as stated.

---

## Dependencies, satisfiability and the list of unverified inputs

- **Dependencies.** VI feeds (S) for DCT. I feeds V, which feeds III (certificate and witness), IV and regression. II.1 feeds II.2 and III (injectivity). II.2 feeds III above the curve. III's (c)⇒(a) and V's necessity are standalone (orthogonality only).
- **Joint satisfiability (checked).**
  - Sylvester $n=4^k$ with bent $\sigma$ gives $\gamma_n=n^{-1/2}$.
  - Any Hadamard or DCT order: Hoeffding plus a union bound gives a fixed $\sigma$ with $\gamma_n\le\sqrt{4\log(2n)/n}$.
  - For I, take $A_j(z,s)=(|z|-\mathbb E|Z|)/\sqrt{\omega\operatorname{Var}|Z|}$: Lipschitz and even, hence $\mathbb EZA_j=0$.
  - The densities are fixed, and $\Delta(\rho)\in(0,1)$.
- **Unverified inputs.** G-I.1–3, G-II.1 (uniform-$k$ count), G-II.2 (sup-norm repair with $n$-free $v_0$), G-IV, G-V.1–3. External: ALMT (the Gaussian/Haar transition) and Haar/Gaussian AMP theory (Bolthausen conditioning).
