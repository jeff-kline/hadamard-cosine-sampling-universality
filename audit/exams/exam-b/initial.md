# Exam B · Stage 1 initial report (channel lemma and two-row separation)

Examiner: Claude Opus 5.5 (`claude-opus-5-5`), harness reasoning effort 15 (low). Single agent; no delegation.

**Not cold.** Before opening BLIND.md my context contained: memory-index lines (e.g. [a private assessment, redacted], "Exam subagents are not fresh"); a pasted Codex note recommending cuts to this paper, giving [a private assessment, redacted], saying "our strict-failure conclusion can be retained directly through the Haar witness argument", and that "Exam A and Exam B" should stay independent; a pasted handoff naming the paper "A row-correlation criterion for universality in compressed sensing" with word counts and "§6.5 retains the Haar transfer and strict-failure argument". No verdict on the Exam B assertions themselves was in context. I have not opened anything under frozen/ or REVIEW.md.

Hashes: BRIEF.sha256 and FROZEN.sha256 digests matched the prompt; 2 + 17 OK lines.

Conventions. Inputs from the prompt: (I1) Haar-projector limits for iterations with $U^\top RU$, $U$ exactly flat with $\|U\mathbf1\|_\infty/\sqrt n\to0$; (I2) support repair for uniform random supports; (I3) BP threshold $=\Delta(\rho)$ (Gaussian curve). I write $y^h_a=(BF^h)_{a,\cdot}\in\mathbb R^q$, $K^{(k)}=B\operatorname{diag}(d_{\cdot k})B^\top$.

---

## A. Channel lemma

### A.1 — proved (interpretation stated)

Interpretation: $P_a$ is the orthogonal projection of $\mathbb R^q$ onto the row space of $S_aWD$, where $S_a$ selects the sampled Walsh rows. So $P_a$ is symmetric and idempotent. (If "scaled by $D$" meant something non-idempotent such as $D^{1/2}\Pi D^{1/2}$, the sum identity below fails and must be re-derived.)

*Symmetry.* Let $w_t$ be Walsh row $t$ as a $\pm1$ vector on $\mathbb Z_2^k$ and $Z_t=\operatorname{diag}(w_t)$. Then $WZ_t=\Pi_tW$, where $\Pi_t$ permutes rows by $\ell\mapsto\ell\oplus t$, and $Z_t$ commutes with $D$. Hence $\operatorname{row}(S WDZ_t)=\operatorname{row}(S_{\oplus t}WD)$ and $Z_tP(S)Z_t=P(S\oplus t)$. Because the bits are i.i.d., $S\oplus t\overset d=S$. So $Z_tP Z_t\overset d=P$ for every $t$.

- $J_{jk}=w_t(j)w_t(k)J_{jk}$ for all $t$. When $j\ne k$, some character separates them, so $J_{jk}=0$. $J$ is diagonal.
- $\mathbb E[P_{jk}P_{jl}]$ picks up the factor $w_t(k)w_t(l)$, so it vanishes for $k\ne l$. Since $J$ is diagonal, $\mathbb E L_{jk}L_{jl}=\mathbf 1_{k=l}T_{jk}$ with $T_{jk}=\mathbb E P_{jk}^2-\mathbf1_{j=k}J_j^2$.
- $\sum_kT_{jk}=\mathbb E(P^2)_{jj}-J_j^2=\mathbb EP_{jj}-J_j^2=J_j(1-J_j)$, using $P^2=P=P^\top$.
- Positivity needs $0<b<1$. With probability $>0$ exactly one row $\ell$ is selected. Then $P=vv^\top/|v|^2$ with $v=D w_\ell$, so $P_{jk}\neq0$ for every $j,k$, which gives $T_{jk}>0$ for $j\ne k$. With probability $(1-b)^q>0$ nothing is selected and $P_{jj}=0$, so $P_{jj}$ is non-constant and $T_{jj}=\operatorname{Var}P_{jj}>0$. At $b\in\{0,1\}$, $T\equiv0$; this degenerate case must be excluded.
- Example, $q=2$, $D=\operatorname{diag}(d_0,d_1)$, $\omega=d_0^2/(d_0^2+d_1^2)$: $J_0=b^2+2b(1-b)\omega$, $J_1=b^2+2b(1-b)(1-\omega)$, $T_{01}=2b(1-b)\omega(1-\omega)$ (the same holds for $T_{10}$). At $D=I$: $J_j=b$ and $T_{jk}=b(1-b)/2$ for all $j,k$.

Where cross-channel information sits: $\mathbb EL_{jk}L_{lk'}$ survives whenever $j\oplus k=l\oplus k'$, so the full fourth-order tensor is not diagonal. This is why only within-channel laws are claimed.

### A.2 — proof route; first step proved; general step reduced to a diagram estimate I did not complete

Write $X^h_{i\cdot}=\sum_aB_{ai}L_ay^h_a$.

**Step $h=1$ (proved).** $F^1$ is deterministic, a function of type. The $X^1_{i\cdot}$ are sums of $m$ independent, centered, bounded blocks.
- Variance: $\operatorname{Var}X^1_{ij}=\sum_aB_{ai}^2\sum_kT_{jk}(y_{ak})^2=\frac1m\sum_kT_{jk}\|F^1_{\cdot k}\|^2$, by A.1 (the cross terms $k\ne l$ vanish). By **flatness** ($B_{ai}^2=1/m$) this is the same for every site $i$. That is exactly why the limit is independent of the type.
- Lindeberg: needs $\max_a|y_a|^2=o(m)$. This is the **mean test** at $h=1$, where $F^1=\mu$.
- Empirical-law convergence: $\sum_{i,i'}\operatorname{Cov}(X_{ij},X_{i'j})^2=\sum_av_a^2\le C\max_a|y_a|^2\sum_a|y_a|^2=o(m)\,O(m)$, with $v_a=\sum_kT_{jk}y_{ak}^2$. So the average pair covariance tends to 0 and Chebyshev applies to test functions. For a type class, average only over that class; the same bound holds.

**Steps $h\ge2$.** Split $f^h=\mu+d\,x+f^\perp$ (Hermite).
- Exact identity: $\mathbb E[M\operatorname{diag}(d)M]=\operatorname{diag}_j\big(\sum_kT_{kj}\bar d_k\big)\otimes I_m$, where $\bar d_k=\frac1m\sum_id_{ik}$. Proof: block independence across $a$; $\sum_sB_{as}^2=1$; $\mathbb EL_{jk}L_{kl}=\delta_{jl}T_{kj}$; $\sum_aB_{ai}B_{ai'}=\delta_{ii'}$. This is the lag-one Onsager term. It vanishes iff $\bar d_k=o(1)$. Note $\bar d_k=K^{(k)}_{aa}$ for **every** $a$, again by flatness. So the diagonal of the derivative test is exactly "no Onsager correction". The off-diagonal entries $K^{(k)}_{ac}$ are the Fourier couplings that a Haar $B$ makes $O(m^{-1/2})$ automatically and a structured $B$ need not.
- Route: replace Lipschitz maps by polynomials (standard approximation at a fixed horizon). Expand empirical moments as sums over frequency labels. Each $L_a$ must occur at least twice. Tree-like pairings give the Gaussian with covariance $\sum_kT_{jk}\mathbb EF^h_kF^r_k$. Every non-tree pairing carries a factor $(B\mu)_a/\sqrt m$, $\bar d$, or $K_{ac}$ ($a\neq c$), or else it is suppressed by a power of $m^{-1/2}$ from flatness. Concentration follows from second moments, as at $h=1$.
- **Hardest estimate (not completed):** uniform control of crossing diagrams when one only knows $\max_{a\ne c}|K_{ac}|=o(1)$ and $\sum_cK_{ac}^2=\overline{d^2}=O(1)$. Example: $\sum_c|K_{ac}|^3\le\max|K|\cdot O(1)=o(1)$ works, but chains with only two $K$ factors are $O(1)$, and I did not show that every such chain is either paired to zero or Onsager-type. **Gap.**
- **Input I1 does not apply directly**, for two reasons. (i) $\|H\mathbf1\|_\infty=\sqrt n$, because the constant row 0 of $B$ and Walsh row 0 give $H\mathbf1=\sqrt n\,e_{(0,0)}$. So the hypothesis of I1 fails, and the mean test is what replaces it. (ii) $M=H^\top\operatorname{diag}_a(WL_aW^\top)H$, and $WL_aW^\top$ is diagonal only when $D=I$ (then it equals $S_a-bI$). For $D\ne I$ the middle factor is block-diagonal, outside the $U^\top RU$ form. Also, I1 is stated for maps that do not depend on the site, whereas here maps depend on finite types. Sign types reduce to I1 via $U=H\operatorname{diag}(\sigma)$; general types do not. So A.2 is a genuine extension of I1, not a corollary.
- Hypotheses jointly satisfiable: yes. Example: $F^1=$ a typical $\pm1$ type sequence with $\max_a|(BF^1)_a|=O(\sqrt{\log m})$, and odd $f^h$ with zero mean derivative.

### A.3 — Allowance: survives, given one extra estimate (not counterexampled)

- Omitting the test on $E_m\times E_m$ can only drop off-diagonal pairs. The diagonal $K_{aa}=\bar d$ is the same for all $a$, so it is still forced by any $a\notin E_m$ (and $|E_m|<m$).
- Frequencies in $E_m$ contribute $\sum_{a\in E_m}B_{ai}L_a(\cdot)$ to each site. The total site energy of this contribution is $\le C\sum_{a\in E_m}|y^h_a|^2$, plus bias terms of the form $\mathrm{bias}_a\,y_a$, also supported on $E_m$. With $|E_m|$ bounded, this is $o(m)$, and so negligible in $W_2$, **iff** $\max_{a\in E_m}|y^h_a|=o(\sqrt m)$ at every $h$.
- **Extra estimate needed:** $\max_{a\in E_m}|(BF^h)_a|=o_P(\sqrt m)$ for every $h\le$ horizon. The $\mu$ part is the mean test, which the prompt keeps on all frequencies. The $d\,x$ and $f^\perp$ parts need delocalization of the centered iterates along the fixed rows $B_a$, $a\in E_m$. Because $|E_m|$ is bounded, a Chebyshev bound on $\frac1m\sum_{i,i'}B_{ai}B_{ai'}\operatorname{Cov}(F_i,F_{i'})$ suffices. I expect this to follow inductively from the decorrelation in A.2, but I have not written the induction. **Gap.**
- I found no counterexample. Removing boundedness of $E_m$ breaks the argument (energy $\sum_{a\in E_m}|y_a|^2$ need not be $o(m)$).

### A.4 — Dropping tests; $q=1$

- **Mean test dropped — counterexample (meets every other hypothesis).** Take $q=1$, a nonconstant row $e$, types $\tau_i=\sqrt mB_{ei}\in\{\pm1\}$ (balanced, because row $e\perp$ the constant row), and $F^1=c\tau$. Then $(BF^1)_e=c\sqrt m$ and $X^1_i=c\,\tau_i(s_e-b)$. The empirical law is $\pm c(1-b)$ or $\pm cb$, random and two-point, not $N(0,b(1-b)c^2)$. The derivative test is vacuous at $h=1$.
- **Derivative test dropped — counterexample.** Take $q=1$, $F^1=\sigma$ (a typical $\pm1$ type sequence passing the mean test), and $f^2(x)=x$, so $d\equiv1$ and $\bar d=1$. Since $(s-b)^2=b(1-b)+(1-2b)(s-b)$, $M^2=b(1-b)I+(1-2b)M$ exactly. So $X^2=b(1-b)\sigma+(1-2b)X^1$. The conditional law given the type is shifted by $\pm b(1-b)$. The claim (a centered law independent of type, variance $b^2(1-b)^2$) fails. This kills the diagonal part. For the off-diagonal part alone (with $\bar d=0$, $K_{ac}=O(1)$), I tried $d=\sqrt m B_e$ on a Sylvester $B$. The resulting covariances matched the claim at $h\le3$. **Necessity of the off-diagonal test is unresolved.**
- **$q=1$:** $P_a\in\{0,1\}$ regardless of $D$, $J=b$, $T=b(1-b)$, and $M=B^\top\operatorname{diag}(s-b)B$, one mask $s$ reused at every step. The covariance is $b(1-b)\mathbb EF^hF^r$. This recovers the single-channel divergence-free iteration (I1 when the types are signs and the mean condition holds).

---

## B. Two-row separation

Notation: rows of $H$ are $(a,\ell)$; as $\pm1$ vectors on columns $(i,j)$ they are $B_a(i)w_\ell(j)$. Split: $h_1=(a_f,0)$, $h_2=(a_f,1)$, and $h_1h_2=z=$ row $(0,1)$. Mixed: $h_1=(a_f,0)$, $h_2=(a_g,0)$, and $h_1h_2=fg$ is **not** a row.

### B.1 — proved

- Correlations: $c_h=\frac1n\sum_{c\in S}\sigma_ch(c)$ has mean $\rho\,\mathbb E\sigma h=\alpha\langle h_1,h\rangle+\beta\langle h_2,h\rangle$ (normalized inner products). By orthogonality of the rows of $H$ this is $\alpha,\beta$ at $h_1,h_2$ and $0$ elsewhere, including row $(0,0)$. Hoeffding plus a union bound over $n$ rows makes all fluctuations $O(\sqrt{\log n/n})$ for a typical realization, uniformly. This needs $|\alpha|+|\beta|\le\rho$ so that the conditional means are legal; that holds for small $r$.
- Pattern frequencies: in split, the pattern on channel $j$ is $(f,z_jf)$, and $f$ is balanced. In mixed it is $(f,g)$ on both channels; distinct nonconstant Hadamard rows give exactly $m/4$ sites per pattern. So each of the four patterns holds exactly $n/4$ columns in both experiments, and the law of $(\sigma,1_S)$ given the pattern is identical. Exact agreement.
- **Coupling: yes.** Any column permutation $\pi$ that maps split pattern cells bijectively onto mixed pattern cells transports the prescription exactly. The exceptional correlations then agree exactly at every finite size, and so does the whole law. But $\pi$ does not preserve the row space of $H$. So whatever separates the experiments is the interaction of the pattern with the rest of the row space, not the marginal data.

### B.2 — partial: mechanism identified; sign and order not established; coefficient not computed

**Reduction to the channel lemma.** Fix a typical $(\sigma,S)$, so types are $\lambda=(u,v,\sigma,1_S)$. Under the global symmetry $(\sigma,u,v,x)\mapsto-(\sigma,u,v,x)$ the law is invariant, and so are certificate-type maps (assuming the iteration is odd, which is true for residual and soft-threshold maps). Then the means are $\mu=c_1u+c_2v$, with no constant and no $uv$ term, and the derivatives are $d=d_0+d_3uv$. Sampling fluctuations of $(\sigma,S)$ add $O(\sqrt{\log m})$ to every $(B\cdot)_a$ (Hoeffding plus a union bound).

- Split: on channel $j$, $\mu_{\cdot j}=(c_1+c_2z_j)f$, so there are spikes at $a_f$ on both Walsh rows, which are exactly $h_1,h_2$. $d_{\cdot j}=d_0+d_3z_j$ is constant per channel, so $K$ is diagonal and the off-diagonal test is trivial. The diagonal test requires per-channel zero mean derivative; with the channel-dependent $D$ of A this is plausibly arranged per channel.
- Mixed: $\mu=c_1f+c_2g$ on both channels, i.e. Walsh row 0 at $a_f,a_g$, exactly $h_1,h_2$. $K=d_0I+d_3B\operatorname{diag}(fg)B^\top$, with $K_{a_fa_g}=d_3$ of order one. This is precisely the **A.3 allowance** with $E_m=\{a_f,a_g\}$. All other off-diagonal entries are $\frac1m\sum_ifgh_ah_c$, four-fold Paley character sums, $O(m^{-1/2})$ by Weil. If the maps are *not* odd, a $uv$ mean term appears. In split it lands on the row $(0,1)$ and the constant on $(0,0)$ (this would explain the role of "0" in the claim). In mixed it lands on $fg$, spread over all frequencies with coefficients $O(1)$ by triple-sum Weil bounds.

**What distinguishes the experiments (answer to the last bullet).** In Walsh coordinates the sampled row space is $R=V_0\otimes w_0\oplus V_1\otimes w_1$, where $V_\ell=\operatorname{span}\{B_a:(a,\ell)\text{ sampled}\}$, $\dim V_\ell\approx bm$, $\dim(V_0\cap V_1)\approx b^2m$. These are positively coupled, jointly $O(m)$-invariant in the Haar model, and *not* $O(2m)$-isotropic.
- Split: the bias is $\alpha f$ in the $w_0$ component and $\beta f$ in the $w_1$ component. Equivalently, the position channels carry heterogeneous one-row problems of strengths $s_0=\alpha+\beta$, $s_1=\alpha-\beta$, and the Walsh mask couples them through $T$ (A.1).
- Mixed: the bias is the two-row $\alpha f+\beta g$, entirely in the $w_0$ component, with identical channels.
- The Gaussian-pooled functional is identical for both. With $e(\tau,\theta;s)=\rho(1+\tau^2+\theta^2)+2s\tau\theta+(1-\rho)\Phi(\theta,\tau)$ and $\Phi(\theta,\tau)=\mathbb E(|g-\theta|-\tau)_+^2$, and with offsets $t_1h_1+t_2h_2$ allowed because the rows are sampled, the isotropic (statistical-dimension) threshold is
  $$b_{\rm pool}=\min_\tau\tfrac12\big[e^*(\tau;s_0)+e^*(\tau;s_1)\big],\qquad e^*(\tau;s)=\min_\theta e(\tau,\theta;s),$$
  because $(t_1,t_2)\leftrightarrow(\theta_0,\theta_1)=(t_1\pm t_2)$ is a bijection. I expect $b_P=b_{\rm pool}$ (Haar-like mixed, with Weil making $fg$ invisible). This is an **inference**: it needs A.2 plus the allowance plus Haar transfer.
- Split can only differ through the non-isotropic Walsh coupling. With $D=I$, $T_{jk}=b(1-b)/2$ uniform, so the channel lemma variance is pooled. A difference therefore requires $D\neq I$, i.e. reallocating the rank-one half-sampled frequencies between channels ($\omega\neq\tfrac12$). I infer $b_W\le b_P$: split has an extra degree of freedom and no loss. I did not prove that the oblique ($D\ne I$) analysis gives the exact BP threshold.

**Order (proved by symmetry).** $\Delta b:=b_W-b_P$ is invariant under $\alpha\leftrightarrow\beta$ (column sign flip by $z$ permutes Walsh rows; masks are i.i.d.) and under each sign change (global $\sigma$ flip combined with channel swap). It vanishes when $\alpha\beta=0$ (both reduce to the same one-row problem). Analytic in $(\alpha,\beta)$ ⇒ $\Delta b=\alpha^2\beta^2\,G(\alpha^2,\beta^2)$, so **the first possible order is $r^4$**.
- A naive "free per-channel $\tau$" model gives $\tfrac12[b_1(s_0)+b_1(s_1)]-b_{\rm pool}\asymp(\partial_\tau\text{-mismatch})^2\asymp(\alpha\beta)^2$, i.e. order $r^4$. So an exact order $r^8$ needs the $r^4$ and $r^6$ coefficients to cancel. That depends on how much reallocation the Walsh coupling actually permits, which I could not derive.
- *If* $\Delta b=O(r^8)$ *and* $\Delta b$ vanishes on $\alpha=\beta$ to that order, then the degree-8 invariants $\{\alpha^2\beta^2(\alpha^4+\beta^4),\alpha^4\beta^4\}$ force the leading term $K(\rho)\,\alpha^2\beta^2(\alpha^2-\beta^2)^2$. This would explain the ray condition $\alpha>\beta$. Conditional only.

**Coefficient: computation stops** at deriving the split threshold equation, i.e. the fixed-point and stability condition of the two-channel state evolution with $J(\omega),T(\omega)$ optimized over $D$, and its equivalence to BP success. I cannot compute the leading coefficient in Stage 1. The one-row Gaussian quantities that would enter: $\tau_0$, the curvatures $\Phi_{\theta\theta},\Phi_{\tau\tau},\Phi_{\theta\theta\tau}$ at $(0,\tau_0)$, and the expansion $e^*(\tau;s)=e^*(\tau;0)-\frac{\tau^2s^2}{\rho+(1-\rho)\Phi_{\theta\theta}/2}+O(s^4)$.

**Success probabilities.** For $\delta\in(b_W,b_P)$: split succeeds iff $h_1,h_2$ are both sampled. An unsampled exceptional row leaves an unmatched correlation of order $r$, and I expect this to raise the threshold by order $r^2\gg r^8$ (inference; it needs the one-row strict-failure input). By oddness, $(0,0)$ and $(0,1)$ are irrelevant, which is consistent with $\delta^2$ rather than $\delta^3$. Mixed fails even with all rows sampled, giving $0$. Conditional versions $1$ and $0$ follow. These hold **only if** $b_W<b_P$ and the window is non-empty, which is unproved here.

### B.3 — consistent

For $U=H\operatorname{diag}(\sigma)$, $(U\mathbf1)_{h}=\langle h,\sigma\rangle$, so $\|U\mathbf1\|_\infty/\sqrt n\to\max(\alpha,\beta)/\rho\cdot\sqrt{\cdot}$. More precisely, the entries at $h_1,h_2$ are $\approx\sqrt n\,\alpha/\rho,\sqrt n\,\beta/\rho$, so the ratio tends to $\alpha/\rho\neq0$. The criterion predicts disagreement with $\Delta(\rho)$ in both experiments, and indeed both thresholds move by order $r^2$. No contradiction: the criterion is an iff for *agreement* only. The example's content is sharper. Two prescriptions with identical correlation profiles, identical up to $o(1)$ and exactly couplable, have different thresholds. So no threshold formula can be a function of the row-correlation data alone.

### B.4 — inputs

- **Repair:** the support is uniform and independent of the signs, so the uniform-random-support version suffices. This needs the repair input to allow (i) deterministic typed sign patterns and (ii) masks conditioned on a bounded set of rows ($h_1,h_2$, possibly $0$) being sampled. If I2 is stated only for unconditioned uniform masks, that is a gap. A deterministic-support version is not needed for this example.
- **Character sums:** B.1 needs none (Hadamard orthogonality gives exact balance). Mixed needs Weil bounds for Paley quartic sums $\sum_x\chi\big((x-a)(x-b)(x-c)(x-e)\big)$ with non-pairing shifts, $O(\sqrt p)$, in the off-diagonal **derivative test**. If the maps are not odd, it also needs cubic sums ($fg\cdot h_a$) for the **mean test**. Border-column terms are $O(1)$. Split needs no character sums (all structure is Walsh).

### Dependencies and missing steps (summary)

1. A.2 general step: crossing-diagram estimate (gap). A.2 is not a corollary of I1 (the $\|H\mathbf1\|$ hypothesis fails, $D\ne I$, typed maps).
2. A.3: delocalization along $E_m$ (gap). This is needed by mixed.
3. A.4: off-diagonal derivative test necessity (open).
4. B.2: split threshold equation with optimal $D$; exact order $r^8$; nonzero coefficient; strict sign. **All unverified by me.** Symmetry gives first possible order $r^4$.
5. B.2 bullets depend on 4 and on the one-row strict-failure input (§I3 / repair).
