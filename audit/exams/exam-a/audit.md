# Stage 2 audit (Exam A: T = frozen/bp-trimmed-2026-12-21, Chapters 1–8 and 11)

Examiner: Claude Opus 5.5 (`claude-opus-5-5`), harness reasoning-effort setting 15. Single agent. Stage 1 was sealed before I opened REVIEW.md: `out/initial.md`, SHA-256 `467127c125c6b4989cc9f11c4016324c1da566ecc191a05592d524eef8a39788`. Stage 1 was not cold; see initial.md for the exposure list. I read frozen/prior/ only at step 9.

Classes used: **V** verified; **R** repairable with supplied details; **U** unresolved; **F** false.

## Strongest objection (stated first)

**I found no correctness defect in Chapters 1–8 or 11, and no counterexample to any stated claim.** The strongest remaining objection is concentration of risk. Every forward result (Ch. 3, 6, 7, 8 and the DCT corollary) rests on the single-family tensor engine of Ch. 1–2. I checked every displayed estimate of that engine, listed below. Three combinatorial steps are still written as compressed prose rather than enumerated cases:
- the lexicographic first-collision accounting for products in Ch. 1 "Deletion";
- the merge order in the pairing graph in Ch. 1 "Pairing";
- the inherited-collision bound for $e_a\otimes Y_a^j$ in (2.4).

I reconstructed each and found them correct (details below). Even so, this examination ran at low reasoning effort with prior exposure, so the engine has had one independent reading of this exact text. I classify these steps **V**, with the editorial note that writing them out would lower the risk.

Secondary scope points. These are not defects, because T states them.
- Necessity holds for the whole diagram, not at each sparsity (§6, README).
- (S) is used in full. Bounded entries alone do not suffice for Ch. 2, as my Stage 1 counterexample $H_m\otimes G_{\pi/8}$ shows. T does not claim the bounded-entry-only case; README defers "a class-wide variance criterion".

---

## 1. T/01-tensors.md and T/02-mask.md

**Ch. 1 algebra (V).**
- $\mathbb EI(A)I(B)=\langle\mathcal PA,\mathcal PB\rangle_*$.
- Adjointness of $D_a$ and $e_a\odot$. Check: $\langle e_a\odot Y,X\rangle_*=(d+1)!\langle Y,X(a,\cdot)\rangle=\langle Y,D_aX\rangle_*$.
- The identity $\sum_a\|D_aA\|_*^2=\sum_d d\,d!\|A_d\|^2$.

**Deletion (V).** The collision bound $\sum_a\|{\rm slice}_aA\|^2\|{\rm slice}_aB\|^2\le\max_a\|{\rm slice}_aA\|^2\|B\|^2$ is correct. So is the partition by first colliding slot pair, at most $\binom D2$ pairs. Symmetrization does not increase the discarded norm because $\mathcal P$ commutes with slot permutations. Group slices follow from the derivation rule.

**Replacement (V).** This is Lindeberg at third order using hypercontractivity of multilinear polynomials. $\sum_a\|G_a\|_2^2\le D\|F\|^2$ and $\max_a\|G_a\|\to0$, so $\sum_a\|G_a\|^3\to0$.

**Pairing (V).** Contracting a network without self-edges is bounded by the product of Hilbert norms. Merging two tensors along all their shared legs never creates a self-edge, and $\|AB\|_{HS}\le\|A\|_{\rm op}\|B\|_{HS}$. In a connected component with at least three vertices, two adjacent copies cannot exhaust each other, or they would form an isolated pair. So some merge uses a proper cut of norm $o(1)$. A degree-one copy is handled through the proper cut of its partner. The Hermite identity (1.1) via the generating function $\exp(\sum_{g<h}t_g\cdot t_h)$ is correct.

**(2.1) and the construction (V).** The third term of (2.1), $\|U{\rm diag}(d^{jl})U^\top\|_{\max}$, is a condition on the maximum entry. It is stronger than averaging and weaker than a zero coefficient at each mark. My Stage 1 counterexample (character marks, $W$ a permutation of maximum entry 1) violates it, so there is no conflict.

**(2.3) (V), line by line.**
- Synthesis of a product: factor through $x\mapsto\sum_ix_ie_i\otimes G_i$, then apply $S\otimes I$.
- $\max_a\|Y_a\|\le C\sqrt n\epsilon$. The scalar part comes from (2.1). The positive degrees use $\|U_{a\cdot}\|=1$ times synthesis.
- The synthesis of $T$ is $\sum_a(Ux)_ae_a\odot Y_a$, with norm at most $\max_a\|Y_a\|$.
- Degree-one coefficients: $U_{ai}Y_a^{(0)}\le K\epsilon\cdot C$.
- Cuts: as written.
- **Maximum before the derivative sum.** The chain rule $D_bY_a^j=\sum_l(B^{jl}_{ab}\odot Y_b^l+\sum_cB^{jl}_{ac}\odot e_c\odot D_bY^l_c)$ re-derives correctly from $D_bT_i^l=U_{bi}Y^l_b+\sum_cU_{ci}e_c\odot D_bY^l_c$. $\|B^{jl}_{ac}\|\le C\epsilon$ uses (2.1) for the scalar part and synthesis with weights $U_{ai}U_{ci}$, $\sum_iB_{ai}B_{ci}\le K^2/n$, for the positive part. The bound $C\epsilon^2(\|Y_b\|^2+\sum_c\|D_bY_c\|^2)$ does not depend on $a$. Summing over $b$ with the derivative identity gives $Cn\epsilon^2$. Correct, with no recursive maxima.

**(2.4), with an inherited-collision case written in full (V).** Take $j=2$, $F_i^2=T_i^1\odot T_i^1$, and $T^1_i=\sum_aU_{ai}Y^1_ae_a$ with $Y^1_a=(Ua^1)_a$.
- The internal deletion is $\Delta F^2_i=\sum_aB_{ai}(Y_a^1)^2e_a\otimes e_a$, with squared norm at most $\max_aB_{ai}(Y^1_a)^2\sum_aB_{ai}(Y^1_a)^2=O(\epsilon^2)$.
- In $T^2_i=\sum_bU_{bi}e_b\odot Y^2_b$, the bad entries of $e_b\otimes Y^2_b$ are (i) the inherited $\Delta Y^2_b$, whose energy over $b$ equals that of $\Delta F^2$ by Parseval, and (ii) the slice of $Y_b^2$ at $b$. That slice is $Y^2_b(b,\cdot)=Y^1_b\sum_c(\sum_iB_{bi}U_{ci})Y^1_ce_c$, and its energy over $b$ is at most $\max_c(Y^1_c)^2\sum_b(Y^1_b)^2\|B_{b\cdot}\|_2^2\le Cn\epsilon^2\cdot Cn\cdot K^2/n$.
- Orthogonality across $b$ in the first leg, together with $\sum_iU_{bi}^2=1$, gives $\frac1n\sum_i\|\Delta T_i^2\|^2=O(\epsilon^2)$.

This agrees with the general induction.

**(2.5) and the new (2.5a) (V).** I derived the leading-term bound myself in Stage 1 (initial.md §I) before reading it. Mine is $\frac{L}{n}\|UA_j\|_4\|UA_k\|_4$. T's (2.5a) uses $\|y\|_2\le\max_a\|Y^j_a\|(\sum_a\|Y^l_a\|^2)^{1/2}\le Cn\epsilon$ and $\bar y=n^{-1}\sum_a y_a=n^{-1}\sum_k\langle F^j_k,F^l_k\rangle$ (Parseval), so $\|B^\top y-\bar y\mathbf1\|_{2,n}=n^{-1/2}\|E^\top y\|\le CL\epsilon$. The two bounds have the same mechanism. Both need the spike-free row energy, and T's $\epsilon$ supplies it.
- (2.5) itself follows from adjointness applied twice.
- Crossed term: $\sum_i|\sum_{a,b}U_{ai}U_{bi}E_{ab}|\le\sum_a\|E_{a\cdot}\|_2$, then Cauchy–Schwarz with the last line of (2.3) gives $C\epsilon$ on average.
- Two-site Frobenius: $\|U^\top{\rm diag}(y)U\|_F^2=\|y\|^2$ and $\|E\|_F^2\le Cn^2\epsilon^2$.

**Selection lemma and the qualitative induction without (2.6) (V).** The selection lemma is correct (Markov on $e$, then a subsequence argument). The induction closes without any rate. The same-site Gram leading term is $\bar y+O(L\epsilon)$. $\bar y$ is a site average of $\langle F^j_k,F^l_k\rangle=E[q_jq_l\mid m_k]+o(1)$ at good sites, so its average tends to $Eq_jq_l=\delta_{jl}$. The crossed term is $O(\epsilon)$ and deletion is $O(\epsilon^2)$, so the enlarged list meets the hypotheses of the Evaluation lemma at typical sites. Pairs of sites have small cross Grams, so empirical averages concentrate. (2.2) follows from $\xi_aI(Y_a)-I(e_a\odot Y_a)$ having squared expectation $\le C\|D_aY_a\|^2$. No finite bound like (2.6) is used anywhere, which confirms CUTS.md.

**Coherent error from using one row twice (attempted; none under (2.1)).** The only coherent reuse channel is the first chain-rule term $B^{jl}_{ab}\odot Y^l_b$. Its scalar part is $(U{\rm diag}(d)U^\top)_{ab}$. A permutation-structured $U{\rm diag}(d)U^\top$ (Stage 1 and §3.4) makes $\|D_bY_a\|\asymp\|Y_b\|$ at $b=a\oplus u$, and it produces the exact zero at sites with $\chi_i=-1$. (2.1) forbids exactly this. Operator-norm size is irrelevant, because only the maximum entry enters. I found no other coherent channel.

## 2. T/11-variance.md

**§11.1 (V).** I proved it independently in Stage 1 (initial.md §VI): $EE^\top=(I-\Pi)/(2n)$ on indices $1..n-1$, so the norm is $1/\sqrt n$ for $n\ge3$ and $0$ for $n\le2$. T's sentence on cosine sums for $1\le l<2n$ and its aliasing remark agree. The corollary that a fair random sign prescription is almost surely diffuse is correct: Hoeffding gives $2n e^{-\epsilon^2n/2}$, which is summable. The DC row has $(H\mathbf1)_0=\sqrt n$.

**§11.2 table (V row by row).** I checked each row against its chapter.
- (2.1)/§3.1 weights $1/n$ and $K^2/n$: confirmed in §3.1.
- (2.3) energy, synthesis, degree one, cuts and reuse: confirmed, with $K$-dependence only.
- (2.4)/(2.2): only $\sum_iU_{ai}^2=1$ and Parseval.
- Crossed and two-site terms: only orthogonality and synthesis.
- Leading term: (S2) through (2.5a). This is the only use of $L$.
- Ch. 3: §3.2 (Haar), the §3.3 coupling and the §3.4 converse use only orthogonality. The exactly-flat paragraph of §3.4 is Hadamard-only and is labeled so.
- Ch. 4–5: entry bound only (confirmed below).
- Ch. 6: §6.4's first two paragraphs need only orthogonality, via $\|u^+\|_2\le1$.
- Ch. 7: Hadamard only.
- Ch. 8: the $3K^4$ reserve constant is confirmed. The Haar bounds of §3 are pure Haar.

One editorial point. The heading says constants depend on "fixed degrees, horizon, row law and $K$", but the leading-term row also uses $L$. **R** (wording only).

## 3. T/03-universality.md

**§3.1 (V).**
- Means: $Ua=\bar aU\mathbf1+U(a-\bar a)$, so D plus Hoeffding gives $O(\sqrt{\log n})$.
- Derivative entries: the mean is $E_md=0$ by global orthogonality. Weights $U_{ai}U_{ci}$ have squared sum at most $K^2/n$. A union bound over $n^2$ entries gives $O(\sqrt{\log n/n})$. Borel–Cantelli makes this almost sure.
- With deterministic marks, (3.1) implies (2.1) with high probability: the derivative array, once its average over $s$ is subtracted, is centered i.i.d. in $s$.

**§3.2 direct Haar comparison (V).**
- $L={\rm span}\{x_l,Px_l\}$ is $P$-invariant, hence reducing.
- The conditional law is uniform on $L^\perp$ by conjugation invariance.
- $\langle e,Pe\rangle\sim{\rm Beta}(d/2,(N-d)/2)$, $v$ is uniform, and the fresh Gaussian construction is legitimate.
- Only global (site-averaged) Gram identities enter, so deterministic marks and globally orthogonal queries suffice.

**§3.3 (V).** The decomposition (3.2) uses $Mq_l\simeq z^l$ and $Mz^l\simeq q_l+\kappa z^l$ from $M^2=I+\kappa M$. Polynomial density uses entire Laplace transforms. Lipschitz errors propagate through the original maps. The Cauchy and completeness argument gives a common limit. Fixed counts: I verified the coupling $E\|(P_{\rm new}-P_{\rm old})x\|^2\le$ (changed fraction)$\cdot\|x\|^2$ independently in Stage 1.

**§3.4 converse (V).** Under Bernoulli sampling the variance is $\delta(1-\delta)\sum v_a^4$. Under fixed counts it is $(m/n)(1-m/n)(n\sum v^4-1)/(n-1)$. The statistic is bounded, so convergence forces the variance to vanish, which is equivalent to D. This matches my Stage 1 argument.

**§3.4 calibrated recursion (V).**
- Gaussian regression on the single previous normal gives orthogonality to every earlier symbol at each $w$.
- Orthogonalization preserves (3.1) by linearity.
- Hermite truncation at each type keeps the constant and linear terms, hence the tests.
- In the exactly-flat paragraph: $U(\alpha\mathbf1+\beta w)=\alpha U\mathbf1+\beta\sqrt ne_0$, and the row-0 limit is $\alpha r+\beta=EWa(W)$.

**§3.4 remark (V; it refutes only the averaged hypothesis).** I checked the identity $UJU^\top=L$, the mean tests ($|(Fv)_a|=1$), and the exact vanishing on $\{\chi=-1\}$: $Uz^2$ is $L$-invariant, so $Jz^2=z^2$. The queries satisfy global orthogonality but violate (2.1), whose maximum entry is 1, and violate (3.1), since $E[Z_1q_2\mid\chi]=\chi$. **It refutes only averaging over deterministic marks, as T says.** It independently matches my Stage 1 counterexample (initial.md §I variant).

## 4. T/04-gap.md (V)

- **Reduction.** On each Halmos plane $\det A=\det B=-1$ and ${\rm tr}(AB)=(\lambda-p-q+2pq)/\sqrt{pq(1-p)(1-q)}$. I re-derived both. The trace equals 2 at $\lambda=r_+$. A common range contributes $\sqrt{(1-p)(1-q)/(pq)}>1$ when $p+q<1$. Other invariant pieces contribute nonnegative even powers. Complex pairs contribute at least $-2$, so $n+{\rm Tr}\ge0$, and on the bad event it is at least $(1+c)^k$. Markov with $k=C\log n$ then gives (4.1) from (4.2).
- **Cumulants with unrestricted labels.** These are correct, because joint cumulants of independent families vanish unless the labels coincide. Singletons vanish and pairs equal 1. Blocks of size $d$ cost $(Cd)^{Cd}$, and the total excess is $2s$.
- **Normalization (4.3).** $n^{v-k}=n^{-s}$.
- **Every vertex-degree case.**
  - Degree 4 with multiplicities $(2,2)$ on two distinct neighbors: an unmarked chain vertex.
  - $(1,1,2)$, $(1,1,1,1)$, $(1,3)$: marked through a single edge.
  - $(4)$: marked, and adjacent to a high-degree vertex unless the graph is that one edge.
  - Degree 6 or more: high degree, with total degree at most $12s$.
- **Chains.**
  - Pass-through and reversal on both visits: a mixed pattern is impossible because a reversal uses one edge twice.
  - At most one reversal per chain: otherwise there is a closed sub-tour.
  - The encoding of size $(Ck)^{C(s+t+1)}$ is plausible and I accept it at reading level.
  - Chain averaging: $n\cdot(\text{product of doubly stochastic matrices})_{xy}\le K^2$.
- **Induced matching.** At most 40 deletions per selected edge, so at least $(t-12s)_+/40$ edges are selected. Splitting chains prevents coupling through parallel paths. The kernel bound is $|n^{-2}\sum f(a)h_{ai}g(i)|\le n^{-1/2}\|f\|_\infty\|g\|_\infty$.
- **Exponent.** $\ge(s+t)/100$ in both cases. With $k=O(\log n)$ the sum is geometric.
- **Consistency check.** The bound $(Ck)^C$ rather than $O(n)$ agrees with freeness: alternating centered free products have trace zero.
- **Transfers.** Fixed counts and one prescribed bit are correct.

## 5. T/05-repair.md (V)

This closes my Stage 1 gap G-II.2.
- **(1) and $T$, $L$.** $\|SQS\|=\|(I-R)HS\|^2$. $ST=S$, $SL=0$, $Lr=r$ when $Sr=0$, and $\|T\|\le1/c$. The Neumann tail bound is $c^{-1}(1-c)^d$.
- **(3).** Reduce words to centered internal visits in the same-variable algebra. Each internal label must appear at least twice, giving at most $p(h-1)$ free labels, hence $n^{-p}$.
- **(4).**
  - The telescoping matrix is $B\,{\rm diag}(\pm z_s)$ with $\|B\|\le1$.
  - $\|y\|_2\le d+1$.
  - The Taylor bound is at most $n^{-3+9\zeta}$.
  - Efron–Stein applied twice gives $E(F-\mu)^4\le Cn^{-6+18\zeta}$.
  - The deviation probability is $n^{-2+18\zeta}$, and a union bound over $n\cdot D_n$ pairs works.
- **Batches.**
  - $u_j\in{\rm row}(R\cup R_j)$ and $Su_j=0$.
  - The fourth-moment step uses independent centered multipliers bounded by $\alpha_j^{-1}$, then Jensen to $\max_\ell\sum_iU_{i\ell}^4$, with no spread assumption on $Hx$.
  - The soft-threshold inequality $(|y|-t)_+^2\le y^4/t^2$ gives (5).
  - The schedule $v_j=v_0e^{-j^3}$, $d_j\asymp j^2$, $J=\lceil(3\log n)^{1/3}\rceil$ checks out. The quadratic term is $v_0\exp(-j^3+O(j^2\log j))$, and the terminal $\|r_J\|_2\le\sqrt{v_0}/n$.
  - The union of batches couples inside a Bernoulli($\beta$) reserve.
  - My Stage 1 worry was a $\sqrt{\log n}$ union-bound barrier. It is avoided because the residual energy itself is driven to $O(n^{-2})$.
- **§4 conversion.** $Sw'=Sg$, $\|g-w'\|\le(1+c^{-1})\eta\sqrt n$, and the off-support values stay at most $1-t$.
- **§5.**
  - Count conditioning: $o(n^{-1/2})$ failure divided by the probability of the count.
  - Empty support: $\max_j\sum_iH_{ji}^4\le K^2/n$.
  - **Swap counterexample (V).** Fixed coset size $l>(1-\rho)t^2/v_0$. The survival probability $[(1-b)(1-\beta)]^l$ is constant. $\langle u,y\rangle=\langle u,x\rangle=0$ forces $\sqrt{nv_0}\|y\|_2\le t\|y\|_1$, a contradiction. This is cleaner than my Stage 1 version with growing index; both are valid.

## 6. T/06-recovery.md

**§6.1 (V).** Standard.

**§6.2 (V).**
- From $EG'=EZG=\theta$ and $EG^2=\theta^2/(1-\lambda)$: $EZf=0$, $Ef^2=1/\omega$, $E(f')^2\le(1-\theta)/\theta$.
- Contraction factor $\omega(1-\theta)/\theta<1\iff1-\theta<\lambda$.
- Hermite: $1-c^l\le l(1-c)$ on $[-1,1]$.
- $y^j=\theta Af/\lambda=G(z^j)+\theta(z^{j+1}-z^j)$ exactly.

**§6.3 (V).**
- Stationarity, $EZg_B=a$, $Eg_\tau h_\tau=0$, $d=\Delta=1-a\in(\rho,1)$, and both second-moment formulas.
- Above the curve: $\rho(B^2-\tau^2)=a(\lambda-d)/(1-\lambda)$. Below: $d(d-\delta)/\delta$. Both are positive.
- The derivative below the curve is $-\rho(B-\tau)$.
- Certificate route: base rate $\lambda>d>\rho$, then reserve repair, then injectivity from (1).
- The quantifier order (tolerance, then normalized error, then fixed time, then $n$) is right.
- Monotone count transfers are correct; I verified them independently in Stage 1.

**§6.4 converse (V).**
- $D_S(-u)=-c_n\sqrt n+2\sum_{S^c}u^+_i\le-c_n\sqrt n+2\sqrt{n-|S|}$.
- The random-support range $\rho>1/(1+c)$ uses negative covariances. This matches Stage 1.
- The flat version $D_S(-w)=n-2|S\cap\{w=1\}|$ and its Chebyshev bound are correct.
- "Necessity at any one sparsity is not asserted" is accurate.

**§6.5 compressed (V).**
- The Gaussian row space is Haar.
- Strict failure for the Gaussian/Haar model: §3.2 applies to the Haar kernel projector with support bits as deterministic marks. The witness of §6.2 uses only globally orthogonal queries, which §3.2 permits. The local maps on the two support-bit branches are Lipschitz.
- Both branches are covered. ALMT gives only "succeeds with probability $\le\eta$", that is, non-uniqueness, so the Haar witness is needed for "not a minimizer". T provides it.
- **ALMT check against the source.** I read arXiv 1303.6672 pp. 8, 17 and 18 from the PDF.
  - Theorem II (p. 8) is the phase transition for $A$ with i.i.d. $N(0,1)$ entries: $m\le\delta(\mathcal D)-a_\eta\sqrt d$ gives success with probability at most $\eta$, and $m\ge\delta+a_\eta\sqrt d$ gives at least $1-\eta$, with $a_\eta=\sqrt{8\log(4/\eta)}$.
  - Proposition 4.5 (p. 17) gives $\psi(s/d)-2/\sqrt{sd}\le\delta(\mathcal D(\|\cdot\|_1,x))/d\le\psi(s/d)$.
  - $\psi$ is defined on p. 18, (4.5), as $\inf_{\tau\ge0}\{\rho(1+\tau^2)+(1-\rho)\int_\tau^\infty(u-\tau)^2\sqrt{2/\pi}e^{-u^2/2}du\}$, which equals $\Delta(\rho)$.
  - **The citation is accurate.** The `#page=17` link lands on the proposition, and the formula is on the next page.
- ALMT is **not load-bearing** for the structured theorem. §6.3 proves both sides directly. ALMT only identifies $\Delta$ as the Gaussian transition.

## 7. T/07-one-row.md (V)

I re-derived each item.
- **Formulas.** $Eh_0^2$ equals both objectives in (1): with $W\in\{\pm1\}$ and $EW=r$, the support term is $1+\tau^2-2rc\tau+c^2$; for omission, subtract $c^2$.
- **Included stationary pair.** $EWh_0=0$, $E[sh_0+(1-s)|h_0|]=0$, $Ch_0=\tau|h_0|$ off the support, and $E[g_0'\mid W]=(1-\rho)\Pr(|Z+c|<\tau)$ by symmetry. That is, the zero linear coefficient holds **at each mark**. Also $c\le r\tau$.
- **Omitted stationary pair.** $\partial_cJ=2EWg_0$ decreases strictly from $2\tau(\rho r+1-\rho)$ to $2\tau(\rho r-1+\rho)$. The value at the maximizer is $E(Z-g_0)^2$. The $\tau$-stationarity times $\tau$ gives $Eg_0(Z-cW-g_0)=0$. Strictly above $\Delta$.
- **Strict slack.** $EWb=0$ in both cases. The increments of $Eg^2$ and $Eh^2$ match because $EZb=0$. $Eg_0b=\rho(\tau-cr)>0$ and $\rho\tau(1+\nu r^2)>0$. $I(u)$ is positive exactly on the right side of $d$.
- **The four sign tests.**
  - Included success: off-support $|C|\le\tau<\tau+u$.
  - Included failure: $-u\rho(1-r)(1+\rho r)<0$; the expansion checks.
  - Omitted success: $\tau+u\nu r<\tau+u$ iff $\rho r<1-\rho$.
  - Omitted failure: $-u\rho(1+\nu r^2)<0$.
- **Endpoints.**
  - The saturation limit $T(\tau,c)=1+(c-\tau)^2+o(1)$ gives $d_-=1$; the continuity lemma is correct.
  - At $r=1$, the one-sided $d_+$ holds via $t=\tau-c$, $v=\tau+c\to\infty$. Inclusion is not attained, which is harmless.
  - At $r=1$: $Eg_0=0$, $Eg_0h_0=0$, $Eg_0b=\nu\tau$, $Eb^2=\nu$.
- **Ties versus strict improvement at $r=1$.**
  - Included failure: the kernel has zero sum because the constant row is measured, and $y>0$ off $S$ and on $J_n\cap S$. So $D(y)=-2\sum_{J_n\cap S}y_i$. **Ties occur exactly when $J_n\cap S=\emptyset$.** The probability is $\binom{n-|J_n|}k/\binom nk+o(1)$, which tends to 0 when $|J_n|\to\infty$.
  - Omitted failure is strict throughout. At $\rho=\frac12$ (saturation) it is strict through the support-enlargement coupling.
  - This answers the BLIND IV question. My Stage 1 "strict" answer was for omission. I had not considered the included tie, and T's account is correct.
- **Included success with disagreements.** Truncate at $-L$, shift by $L$, and flip on $J_n\cap S$ at cost $o(1)$. The repair constants do not depend on $L$. Correct.
- **§5 geometry (V).** The polars $K+{\rm span}\,w$ and $(K\cap L)+L^\perp$ are right. The correction $\langle z,w\rangle^2/n^2$ is $\chi^2_1/n$. The multiplier representation of the constrained distance is correct. This is a benchmark only, as T says.

## 8. T/08-regression.md (V)

- **§2.** The prox map is a $1/(1+\alpha)$ contraction, and its iterates are §3.3 computations.
- **§3 Haar bounds.** The net argument gives $\|v\|\le C_1(\|Pv\|+\|v\|_1/\sqrt n)$. Together with $\|P\hat u\|\le2\|z\|$ and $\lambda\|\hat u\|_1\le\|z\|^2/2$, it gives $\|\hat u_\alpha\|\le C\sqrt n$ uniformly in $\alpha\ge0$. This closes my Stage 1 gap G-V.3. Then $0\le v_\alpha-v_0\le C^2\alpha/2$. The continuity coupling for $v_0(b)$ is correct.
- **§4 reserve.** The fourth moment is at most $3\gamma^{-4}(\sum h_a^2)^2$ with $\sum h_a^2\le K^2\|r\|^2/n$. The failure sum and the norm sum $C_\beta h$ check out.
- **§5 dual.** $D(p)$ lower-bounds the primal. $D(P(z-\hat u_\alpha))=V_\alpha+\alpha\|\hat u_\alpha\|^2/2n$ checks out. Feasibility repair: $p'=(1-\gamma)\lambda s+(r-u)$, with $\|p'\|_\infty\le\lambda$. The order of limits is right.
- **§6.** $F_0(\hat u_\alpha)-F_0(\hat u_0)\ge\frac12\|P(\hat u_\alpha-\hat u_0)\|^2$, and the in-sample error is $\|P(\hat u-x)\|^2/n$. Correct. There is no coefficient-risk claim.
- **§7.**
  - Ridge risk: $1-(2a-a^2)m+a^2\sigma^2\delta$.
  - Shifted penalties $J_l=\alpha t^2/2-lt$: the second difference is $\|A_\alpha\mathbf1\|^2/n=a^2m+\alpha^{-2}(1-m)$ with distinct slopes, so $m\to\delta$, so D. This holds for any fixed input law. It matches my Stage 1 converse $J=\kappa(u-b)^2/2$.

## 9. README and prior reports

**README claims (V)**, all consistent with the chapters:
- the main equivalence;
- the Bernoulli version;
- the honest quantifier remarks;
- (S) and the DCT values;
- the role of (2.5a);
- the table rows for Ch. 3, 7 and 8;
- the dependency table;
- the remark that Ch. 4–5 need only the entry bound.

I did not audit the Chapter 13 row (Exam B).

**Attribution.**
- **Jiang Theorem 1.1.** I fetched the raw file at the pinned commit. It is an exactly flat ($|U_{ij}|=N^{-1/2}$) unitary restriction theorem with Bernoulli and fixed-size selections. It gives almost sure convergence of $s_1^2$ to $e_+=r_+$ when $\alpha+\beta\le1$. So "credit Jiang for exactly flat restriction theorem" is accurate.
- **Chapter 4 does not depend logically on Jiang or Jiang–Xu.** It imports no lemma. It reproves the upper edge with a polynomial tail under bounded entries $K/\sqrt n$, which is more general than exact flatness. The chain and matching technique is credited to Jiang–Xu. I did not open that source (unverified credit).
- **DSL** (2208.02753: Theorem 1, §6, Theorem 3, the p. 9 norm), **Gorini–Jones–Kunisky–Pesenti**, **Chen–Zhang–Ji–Dong–Liu** (2612.01557), **Donoho–Tanner** and the **survey** 2605.05076v2 p. 30: not opened. All are attribution or motivation only and none is load-bearing.

**frozen/prior/v4-gate1b-FINAL.md corrections**
1. Typical-site selection lemma: **addressed** (Ch. 2 Selection lemma). Inherited collisions of (2.4) "in full": **partly addressed**, since the two bad-entry types are named but not enumerated. My §1 above writes one case out.
2. Ch. 1 deletion union bound and group-slice claim: **addressed** (lexicographic first pair, symmetrization, derivative identity).
3. Ch. 7 §4 continuity lemma, and the omitted $r=1$, $\rho<\frac12$ construction with vanishing $w=-1$ type: **addressed**.
4. Exactly-flat scope visible: **superseded/addressed**. Ch. 1–3 now assume (S), and README displays (S).
5. DSL matrix-norm definition: **addressed** in the README Attribution with a p. 9 pointer (not verified by me). §10.1 has been removed.
6. Optional class converse for every input law: **addressed** (Ch. 8 §7).
7. Several persistent correlations: **not addressed in Exam A scope**. Ch. 13 (Exam B) gives one example. Open.
8. Repeated mask for $K$-flat $U$: **partly addressed**. It is proved under (S); bounded entries alone are deferred. My Stage 1 example shows the plain statement fails there.

**frozen/prior/v5-dct-FINAL.md corrections**
1. Explicit bounded-entry transfer table: **addressed** by the §11.2 table, which I checked row by row. One wording note: the constants also depend on $L$. The criterion (V) has been removed, so the transfer is now to (S).
2. A class-wide (V) statement: **moot**. (V) and §§11.3–6 have been removed, and the README defers the class-wide criterion.
3. DCT wording "row 0 of $B-J$ vanishes", and recording equality: **addressed**.
4. Notation clash: **moot** (section removed).
5. One-line no-rate condition $\max|nH^2-1|\to0$: **not addressed / moot** (section removed).
6. §6.4 random-support range for bounded entries: **addressed**, by the Cauchy–Schwarz version for all orthogonal transforms.

## Comparison with Stage 1

**Agreements**
- (S2) is necessary for the repeated-mask law (Stage 1 counterexample; T does not claim otherwise).
- Averaging over deterministic marks fails (same mechanism as §3.4).
- Converses use orthogonality only, with the density quantifier.
- Single-statistic necessity through $P\mathbf1$.
- Shifted-ridge class converse.
- DCT equality.
- The swap counterexample.
- Bernoulli and count transfers by monotonicity.
- The derivation of $d_\pm$ and their ordering.

**Where Stage 1 was incomplete and T closes the gap**
- G-II.1: the uniform-in-$k$ walk count.
- G-II.2: fourth-moment batches.
- G-V.3: the Haar net bound plus the elastic-net transfer.
- G-V.1: the §3.3 orthogonalization.
- G-I.1–3: Ch. 2.
- The included $r=1$ tie criterion.

Stage 1 contains no claim that conflicts with T.
