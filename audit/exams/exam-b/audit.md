# Exam B · Stage 2 audit (T = frozen/bp-trimmed-2026-12-21, Chapters 12–13)

Examiner: Claude Opus 5.5 (`claude-opus-5-5`), harness reasoning effort 15. Stage 1 is **not cold** (see out/initial.md header). Stage 1 was sealed before this file was started: out/INITIAL.sha256 = `18a45153…dc711c`.

Before reading §§13.4–13.6, I recorded my independent coefficient recomputation in out/coefficient.md, sealed as out/COEFF.sha256 = `e00b620f…bdc6e`.

Classification key:
- **V** verified (paper reading and recomputation where stated);
- **R** repairable with the supplied details;
- **U** unresolved;
- **F** false.

No F found.

---

## Strongest objection

**O1 (R). The split and mixed interfaces of Ch. 12 §9 invoke hypotheses from documents that are not in T.**

- 12-channels.md:295 is headed "Split, channels §3". It says "The channels hypotheses give the nonconstant normalized coefficients of $s\epsilon$ tending uniformly to zero. They also give $\max_{a,c}|(B\operatorname{diag}(s)B^\top)_{ac}-\rho\mathbf 1_{a=c}|=o(1)$."
- 12-channels.md:299 is headed "Mixed, scalar specialization of unified §3".
- Neither "channels §3" nor "unified §3" exists in T. CUTS.md says nothing about them; they are residue of an earlier multi-file source. So the split interface, as written, rests on undefined hypotheses.

**Repair (supplied; downstream rerun).** In the modulated frame the split prescription is: independent signs with constant channel means $(\alpha\pm\beta)/\rho$, and a uniform support independent of the signs. Both displayed facts then follow from the Hoeffding/sampling-without-replacement paragraph of §9 (12-channels.md:293):
- deviation probability $\le 2e^{-cmx^2}$;
- $x=C\sqrt{\log m/m}$;
- a union bound over $O(m^2)$ tests, which is summable for large $C$.

Concretely:
1. $\frac1m\sum_iB_{ai}B_{ci}(s_i-\rho)=O(\sqrt{\log m/m})$ uniformly in $a,c$.
2. $\frac1{\sqrt m}\sum_iB_{ai}(s_i\epsilon_i-\mathbb E s_i\epsilon_i)=O(\sqrt{\log m})$ uniformly.
3. In the modulated frame $\mathbb Es_i\epsilon_i$ is constant per channel, so it has no nonconstant coefficient.

§13.1 fixes the split signs first and transports them by the class-matching permutation. So the same Borel–Cantelli choice covers both prescriptions. With this text substituted, §9 and §13.3 go through unchanged.

**Second-ranked objection (density, not a defect).** The separation is exactly as strong as Ch. 12. Its §§2–3 (chaos evaluation, the collision bound, the Lindeberg replacement and the contraction/cut argument) and the §7 empirical-concentration step are written at proof-sketch density. I checked every displayed inequality and the logical order (below). I did not expand the §2 collision bound or the §3 cut-contraction step into a full write-up; these are standard Nualart–Peccati/Lindeberg-type steps.

---

## 1. Ch. 12 §§1–4

| Item | Ref | Status | Note |
|---|---|---|---|
| $J$ diagonal, (1), $T_{jk}>0$, $\sum_kT_{jk}=J_j\theta_j$ | §1, (1) | V | Same argument as my Stage 1 A.1 (Walsh character conjugation). $\|M\|\le1$ holds because $\|L_a\|\le1$. |
| Statement (2)–(3) and allowance | §1 | V | (3) is per channel. The diagonal equals $m^{-1}\sum d_i$, so "zero average derivative per channel" is stated explicitly (v3 item 3). |
| Evaluation identity (5) | §2 | V | Independence, centering and orthonormality give exactly $p!$ orderings. |
| Collision bound | §2 last para | R | Asserted with $C_d\max_as_a(A)^2\sum_as_a(C)^2$. The form is correct (one shared frequency costs one max-slice and one summed-slice factor). Not expanded here. |
| Moment bound | §3 | V | Even-$p$ binomial domination; conditional application frequency by frequency. Valid for mixtures of $\Phi$ and Gaussian vectors. |
| Replacement, Hölder exponents | §3 | V | For $k\ge3$ changed factors: $|\mathbb E\prod_k\Phi_{\alpha}(a)|\le C$ (Hölder, exponent $k$, independence of the coefficients), times $\prod$ of $p$ factors at exponent $p$, each $\le Cu_a$ or $C$ by the moment bound. Total $\le C\max_au_a\sum_au_a^2=o(1)$ because $\sum_au_a^2=O(1)$ by (4). Orders 0–2 match because $\Phi(a)$ and the Gaussian vector share mean 0 and covariance $I_s$. Dependence among the components of one mark is allowed, which is what A requires because $L_a$'s entries are dependent. |
| Gaussian calculation, $\Pi$ removal, cuts | §3 | V/R | The telescoping identity for $\Pi$ removal is displayed and correct. The rule that three or more copies form a component containing a proper cut is the standard contraction argument. It needs small cuts of individual copies only (Claim 3). |
| (7), Claims 1–4 | §4 | V | Claim 1: $B_{ai}^2=1/m$ plus orthogonality in the new leg. Claim 2: the factorization through $\sum_ix_ie_i\otimes C_i$ is correct, and (8) combines it with the mean test for the scalar part (scalar of $\mathcal F$ is $\mu$ because $\mathcal U$ has zero scalar). Claim 3: (9) and the product flattening. Claim 4 from (8) and (4). |

## 2. Ch. 12 §§5–9

| Item | Ref | Status | Note |
|---|---|---|---|
| Derivative identity | §5 display after (10) | V | Re-derived. $D_v(e_w\odot G)=\delta_{vw}G+e_w\odot D_vG$, chain rule on $\mathcal F$, and the $i$-sum factorizes into $A^k_{ac}$. |
| $\eta_m=o(1)$ | §5 | V | Scalar part $=(B\operatorname{diag}(d)B^\top)_{ac}/\sigma$, because only $l=1$ contributes. Positive part: synthesis with weights $B_{ai}B_{ci}$ of norm $m^{-1/2}$, times $o(\sqrt m)$. |
| (10) for $a\notin E_m$ | §5 | V | The bound is uniform in $a$, so the max passes inside. The parenthesis summed over $b',\beta,k$ is $O(m)$ by Claim 1 and (4) applied to $G^{h-1}$. No induction on (10) itself is needed. |
| (10) on $E_m\times E_m$ (allowance) | §5 | V | $\sum_{b'}\max_{a\in E_m}\|D_{b'}Y_a\|^2\le\sum_{a\in E_m}C\|Y_a\|_*^2\le C|E_m|\,o(m)$ by (4) and (8). This is exactly the extra estimate my Stage 1 A.3 named ($\max_{a\in E_m}\|Y_a\|=o(\sqrt m)$). (8) supplies it from the mean test on all frequencies plus Claim 2, with no derivative test. Stage 1 gap A.3 is closed. |
| Deletion | §5 | V | New-leg collisions are $\le Cm^{-1}\sum_{a}\|D_{a\cdot}G_a\|^2=o(1)$ by (10). |
| Multiplication by the actual mark, (11) | §6 | V | $\sum_\alpha\phi_\alpha(a)I(G_\alpha)=\sum_kL_{a,jk}I(Y_{ak})$. The split of $\Pi G_\alpha$ into the parts avoiding and containing $a$ is exact. $\mathbb E|\mathcal E_{aj}|^2\le C\sum\|D_{a\beta}G_{a\alpha}\|^2$. Parseval in $B$, then (10), gives (11). No orthogonality of $\phi_\alpha\phi_\beta$ is used. |
| Grams (12)–(13) and crossed term | §7 | V | Re-derived (12) from adjointness. (13) uses (1), and its first term is site-independent by flatness, which matches my Stage 1 $h=1$ computation. The crossed bound $m^{-1}\sum_a\|R_{a\cdot}\|\le m^{-1}(\sum P^2)^{1/2}(\sum_a\max_cQ_{ca}^2)^{1/2}=m^{-1}O(\sqrt m)o(\sqrt m)$ is correct. |
| Good-site selection | §7 | V | Explicit: remove sites with $a_{mi}>\sqrt{b_m}+1/m$; the removed fraction is $\le\sqrt{b_m}$; a subsequence argument with constant type contradicts (6). Addresses v7 item 2. |
| Empirical concentration | §7 | V/R | $\|S_h^*S_u\|_{HS}^2\le\|S_h\|^2\|S_u\|_{HS}^2=o(m)O(m)$. Pairs then go through the same selection. The moment-determinacy and $W_2$ steps are standard. |
| Lipschitz comparison, rescaled truncations | §8 | V | Variance-preserving rescaling keeps (2) exact, and the zero-variance case is handled. The error recursion $e_h\le Le_{h-1}+\dots$ uses (15). |
| Conditioning on bit patterns | §8 | V | Dividing by a fixed positive pattern probability is valid for any bounded number of prescribed frequencies. The centering $J$ is unchanged. |
| Split interface | §9 | **R (O1)** | Content correct once the dangling hypotheses are replaced by the Hoeffding facts. The derivative array is $\operatorname{span}(1,s)$ (offset constant per channel), so the off-diagonal test reduces to $B\operatorname{diag}(s)B^\top\approx\rho I$. |
| Mixed interface | §9 | V (heading R) | The mean array is odd, a combination of $f,g$ plus Hoeffding noise. The derivative array lies in $\operatorname{span}(1,s,fg,s\,fg)$. The off-diagonal entries are $m^{-1}\sum h_ah_c\cdot\{1,f,g,fg\}$: these are zero by orthogonality, $O(m^{-1/2})$ by Weil when $\le4$ distinct linear factors survive, or the exceptional entry $(f,g)$, which is covered by the allowance. Weil: $|\sum_x\chi(P(x))|\le(d-1)\sqrt p$ for squarefree $P$ of degree $d$ is the correct classical statement. It is named as an external input (v7 item 5). The diagonal exceptions and the border column contribute $O(1)$. The union bound $m^{2-cC^2}$ is summable. |

## 3. Ch. 13 §§13.1–13.3

| Item | Ref | Status | Note |
|---|---|---|---|
| Paley construction and infinitely many primes | §13.1 | V | $Q-I$ bordered. Row inner products are $1+(QQ^\top)_{xx'}-Q_{xx'}-Q_{x'x}=0$ by skew-symmetry for $p\equiv3\bmod4$. The $4\prod-1$ argument is correct. |
| Exact coupling | §13.1 | V | Each of the four pattern classes has exactly $n/4$ columns in both experiments, by balance and orthogonality. The class-matching permutation transports independent signs with the correct conditional means, and transports the uniform support. The exceptional correlations and signed-support masses agree exactly at every $m$. This matches Stage 1 B.1. |
| (13.1) and the pairing identity | §13.2 | V | Re-derived. $\mathbb E[gZ]=t\theta$, $\mathbb EXY=0$, $k=w(tZ-g)$, and $\sum_j\mathbb E g_jk_j=\sum_jw_j(\theta_jt_j^2-\mathbb Eg_j^2)=0$, using the column sums of $T$. Off support $C(k+v)=w(|tZ+c|-1)_+\ge0$. Also $J_j>\rho$, so $b>\rho$, as Ch. 5 requires. |
| Why the equations give a threshold | §13.3 | V | (a) The contraction $e^{h+1}_j=\sum_kT_{jk}\mathbb E(\Delta Y_k)^2$ follows from (2). The equal-variance Hermite bound $\mathbb E(\Delta Y)^2\le\mathbb E(\partial Y)^2e$, with $\mathbb E(\partial_XY)^2=1/(J\theta)$, is strict through nonlinear clipping mass. Column sums give strict decrease of $\sum_je_j$. (b) $D^{-1}\mathcal PY+u\in$ row space exactly, and $-D(I-\mathcal P)Y+v\in$ kernel exactly; the errors are $D^{\mp1}(X^{h+1}-X^h)$. (c) Above threshold: Ch. 5 §4 "arbitrary prescribed values on $S$ and a fixed absolute error off $S$" with off-support tolerance $<a_*-1$, then divide by $a_*$. (d) Below threshold: $\sum_S\epsilon\kappa+\sum_{S^c}|\kappa|\approx(1-1/a_*)\sum_{S^c}|k+v|<0$ with a fixed gap. (e) Only continuity of $b(a_*)$ is needed, and the IFT branch supplies it. |
| Use of the channel lemma: $\mathcal P$, $M=\mathcal P-J$ | §13.3 | V | $P_a$ projects onto $\operatorname{span}\{Dw_\ell\}$, so $\operatorname{ran}\mathcal P=D\cdot$(measured), and its complement is $D^{-1}\cdot$kernel. The iteration has the lemma's form, with Lipschitz typed maps and an auxiliary-sign start. |
| Conditioning on bit patterns | §13.3, §12.8 | V | Parameters are fixed per pattern; the invocation is unconditional and then divided by the pattern probability. The mean test at the marked frequencies is enforced by $g\perp E$. |
| Measured versus unmeasured Walsh directions | §13.2 | V | $E=R\oplus K$ per pattern. Split: both Walsh rows at $a_f$ are measured, so $K=0$, $v=0$. Mixed: channel symmetry forces zero $u,v$ components along $f\otimes w_1,g\otimes w_1$ and along the constant row. So $b_P$ is independent of the four other bits (§13.4 verification paragraph checked: $\mathbb EY_j^2=(1-b)t^2/b$). |
| Repair input | §13.3 → Ch. 5 | given | Ch. 5 needs flat $H$, independent Bernoulli row and support masks with $\rho<b$, and a residual chosen without the reserve. All hold. The Walsh marks are i.i.d. Bernoulli on the rows of $H$. A prescribed row bit costs a bounded factor (Ch. 5 §5). Uniform-support repair suffices; no deterministic-support version is used. This answers Stage 1 B.4. |

## 4. Coefficient: recomputation versus §§13.4–13.6

**My result (out/coefficient.md, sealed before reading §§13.4–13.6):**
$$b_W-b_P=\frac{h^4\varphi^3\gamma}{t^2P^2}=-16\alpha^4\beta^4\frac{\psi^3(tJ+\psi)}{t^{12}J^{10}\theta^2}+O(r^{10}),\qquad\psi=(1-\rho)\varphi_N(1/t_*).$$

**Comparison, term by term (translate $\kappa=2\psi/t$, $A_0=J\theta$, T's $h=2\omega-1=-\varepsilon/P$, T's $e_i=-\Delta_i/t^2$):**

- **Separate scales and exact identities.** T's $x_1e_1+x_2e_2=0$ is my (E3). T's $T_{12}(x_1-x_2)=x_1e_1\{1-T_{12}(1/a_1+1/a_2)\}$ is my (E4).
- **Cancellation 1.** $1-T_{12}(\cdot)=3Ah^2$ agrees with my bracket $6\varepsilon^2/P$ (i.e. $3Ph_T^2$).
- **Cancellation 2.** $\log(w_1/w_2)=2Ah^3$ agrees with my $w_0/w_1=1-2\varepsilon^3/P^2$. I also verified T's exact arctanh form.
- **Envelope cancellation.** T's $\partial_{\log t}d_i=-2e_i$, i.e. $d=J+e$ with envelope identity. This is equivalent to my identity $\varphi'+\gamma'/t^2=0$ together with $F'/G'=-1/t^2$. Both kill the dependence on the scale split $\log(t_1/t_2)$. T's route makes the cancellation structural; mine verified it by direct differentiation.
- **Structural formula.** T's $b_W-b_P=Ah^3e_1+O(r^{12})$ agrees with mine: $\varepsilon^3g_P/(t^2P^2)=P h_T^3e_1$.
- **Leading values.** T's $h=\kappa F/(4A_0t_0^2)$ equals my $2\alpha\beta\psi/(PJ^2t^3)$. T's $e_1=-(b_0+\kappa/2)F/(2t_0^2)$ equals my $-2\alpha\beta(J+\psi/t)/(J^2t^2)$.
- **Boxed formula.** $-\kappa^3(b_0+\kappa/2)(4\alpha\beta/b_0^2)^4/(128A_0^2t_0^8)$. Substituting gives exactly my $-16\alpha^4\beta^4\psi^3(tJ+\psi)/(t^{12}J^{10}\theta^2)$. **Agreement; no discrepancy.**
- **$\sqrt2$ normalization (§13.5, §13.6 end).** Channel-sum metric: Walsh coordinates $\sqrt2\alpha,\sqrt2\beta$. Then $b=b_0-(\alpha^2+\beta^2)/(t_0^2b_0)$ for both-in. This agrees with my one-row curvature $-l^2/(Jt^2)$ averaged over $l=\alpha\pm\beta$.
- **Local existence and quadratic gaps (§13.5).** Checked: the null differential ($dJ_j=db+2b_0\theta_0d_j$), $c=l_R/b_0-l_K/\theta_0$, and the elimination giving $b-b_0=-\overline{lc}/t_0^2$. Patterns missing a distinguished row lie above by $\ge c\,r^2\gg r^8$; this needs $\alpha\beta\ne0$ on the ray.
- **Order bookkeeping (§13.6).** $h,e_i=O(r^2)$ by sign-reversal parity, $L=O(r^6)$, $z^2=O(r^{12})$, $e_1+e_2=O(r^8)$. Consistent.

**Stage 1 corrections.**
- My Stage 1 conditional guess $\propto\alpha^2\beta^2(\alpha^2-\beta^2)^2$ was wrong. Its premise, vanishing at $\alpha=\beta$, is false: the leading term is $\propto\alpha^4\beta^4$.
- The hypothesis $\alpha>\beta$ is therefore not needed by the formula. It is harmless (WLOG by the $\alpha\leftrightarrow\beta$ symmetry noted in Stage 1), apart from excluding $\alpha=\beta$, which is not needed either.
- Stage 1 B.3 contains a typo ("$\max(\alpha,\beta)/\rho\cdot\sqrt{\cdot}$"). The next sentence gives the intended ratio $\alpha/\rho$.

## 5. Corrections listed in frozen/prior/

**v3-gate2-FINAL.md**

| # | Correction | Status in T |
|---|---|---|
| obj. 3 | Iteration lemma written as diffs to K/iteration; cross-directory provenance | **Addressed.** Ch. 12 is self-contained. 13 links only 12-channels.md and 05-repair.md. |
| 1 | Write out the induction with frequency labels | **Addressed** (§4 Claims 1–4, §6). |
| 2 | Cross-directory links in K/iteration, A/hermite | **Addressed** as links. **Partly**: the §9 headings still cite "channels §3" and "unified §3" (O1). |
| 3 | State per-channel zero average derivative | **Addressed** (§1 after (3)). |
| 4 | Point uniform support at random-support repair | **Addressed** (13 → 05-repair.md, fixed-count §5). |
| 5 | "Simultaneously typical a.s." | **Addressed** (summable failure probabilities, §13.1). |
| 6 | Mean at $\bar t$ is $O(r^8)$, not $O(r^6)$ | **Addressed** (§13.6 "common-scale mean is $O(r^8)$"). |
| 7 | "Sufficiently near $b_W$" unnecessary | **Addressed** (phrase absent). |
| v3 conclusion | Conditioning on rows $0,h_1,h_2$ | T now conditions on $f,fz,g$. Both versions are valid by the bounded-factor argument. |

**v7-lemma-FINAL.md**

| # | Correction | Status in T |
|---|---|---|
| 1 | Hölder exponents; $\Pi$ telescoping (§3) | **Addressed.** |
| 2 | Good sites along explicit sequences (§7) | **Addressed.** |
| 3 | Unbalanced delimiter around $R_{aj}$ (§6) | **Addressed** ($\mathcal E_{aj}$; delimiters balanced in source). |
| 4 | Overloaded symbols | **Partly addressed.** $\epsilon_m\to\eta_m$ and $R$ are fixed. Remaining overloads: $s$ (basis size, slice size $s_a$, support bit); $h$ (time vs §13.6 $D$-asymmetry); $A$ (§13.5 $A(t)$ vs §13.6 $b(1-b)$, flagged in text); $G$ ($G(t)$ vs tensors); $D$ (diagonal vs $D_v$); $F$ (§13.6 vs $\mathcal F$). |
| 5 | Name Weil as an external input in the lemma | **Addressed** (§9). |
