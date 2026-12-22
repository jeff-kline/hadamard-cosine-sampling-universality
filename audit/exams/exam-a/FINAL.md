# FINAL: Exam A (Chapters 1–8 and 11 of bp-trimmed-2026-12-21)

Examiner: Claude Opus 5.5 (`claude-opus-5-5`), harness reasoning-effort setting 15. Single agent, no subagents.

**Exposure.** Stage 1 was **not cold**. Before BLIND.md, my context held the user's pasted Codex and author notes on this paper: the "variance criterion (V)", the LASSO coefficient risk left open, the "Haar witness", the ALMT citation, [a private assessment, redacted], and word counts. It also held the memory index. No proof text or verdict was in context.

Stage 1 sealed: `out/initial.md`, SHA-256 `467127c125c6b4989cc9f11c4016324c1da566ecc191a05592d524eef8a39788`. Audit: `out/audit.md`.

## 1. Strongest theorems still standing

**Common setting.**
- $H_n$ is real orthogonal and satisfies (S): $\max|H_{ai}|\le K/\sqrt n$ and $\|B-J\|_{\rm op}\le L/\sqrt n$, with $K,L$ fixed.
- Signs $\sigma_n$ are fixed before sampling. $U=H{\rm diag}(\sigma)$.
- D is $\gamma_n=\|U\mathbf1\|_\infty/\sqrt n\to0$, with no rate.
- Rows are uniform of fixed count or Bernoulli, at limiting rate $\delta\in(0,1)$.
- The support is independent, uniform or Bernoulli, at $\rho\in(0,1)$.
- Ordinary real basis pursuit. Success means uniqueness for all positive magnitudes on the signed support.

### Normalized real Hadamard ($K=1$, $L=0$)

**(A) Recovery (Ch. 6). Verified.** The following are equivalent:
- D;
- at every fixed $(\rho,\delta)$ off $\Delta$: unique recovery with probability tending to 1 above the curve, and below it the target is **not a minimizer** with probability tending to 1;
- success with probability tending to 1 at every pair above $\Delta$.

The converse needs only orthogonality and uses the quantifier over densities: $\rho>1/(1+c)$, or $\rho>1-c/2$ for $\pm1$ rows. Necessity at a single sparsity is not claimed and not proved.

**(B) Computations (Ch. 3). Verified.** D holds if and only if every fixed finite computation has the Haar limiting joint empirical law in $W_2$, in probability. The class is: i.i.d. finite-second-moment site data, coordinatewise Lipschitz maps with memory, and multiplications by the same $P=U^\top RU$. The Haar identification is direct (§3.2). The single statistic $n^{-1}\mathbf1^\top P\mathbf1$ detects failure of D.

**(C) Regression (Ch. 8). Verified.** Under D:
- Strongly convex separable penalties: the Haar joint law of $(x,z,\hat u)$ and the Haar coefficient risk.
- Ordinary LASSO: the Haar value, the joint law of $(x,z,Px,Pz,P\hat u)$, the in-sample prediction error and $\|\hat u\|_1/n$. LASSO coefficient risk is not claimed.
- Converse: agreement over the strongly convex class (shifted ridge) forces D for every fixed input law.

**(D) One exceptional row (Ch. 7). Verified.**
- Hypotheses: $(U\mathbf1)_0/\sqrt n\to r\in[0,1]$ and all other correlations tend to 0 uniformly.
- Conditional thresholds: $d_+$ when row 0 is sampled, $d_-$ when it is omitted, with $d_-=1$ when $\rho r\ge1-\rho$.
- Ordering: $\rho<d_+<\Delta<d_-\le1$ for $r>0$.
- On $(d_+,d_-)$ the success event equals inclusion of row 0 up to $o(1)$, so its limiting probability is $\delta$.
- Failures are strict for $0\le r<1$ and in the omitted case.
- At $r=1$ with inclusion, failure is a tie exactly when the disagreement set misses the support. That probability is $\binom{n-|J_n|}k/\binom nk+o(1)$, which tends to 0 when $|J_n|\to\infty$.
- No claim is made at the thresholds.

**(E) Spectral gap and repair (Ch. 4–5). Verified.**
- These need only the entry bound $K/\sqrt n$.
- For independent Bernoulli selectors with $p+q<1$: $\Pr\{\|EHF\|^2>r_++\epsilon\}=O(n^{-L'})$ for every $L'$. The same holds with fixed counts and with one prescribed bit.
- Reserve repair with $v_0=v_0(t,\epsilon)$ holds for every $r$ chosen before the reserve.
- Swapping the quantifier order is false (Walsh cosets).

### Orthonormal DCT-II ($K=\sqrt2$; $L=1$, since $\|B-J\|=1/\sqrt n$ exactly for $n\ge3$ and $0$ for $n\le2$, as verified in two independent proofs)

**(A), (B), (C) and (E) hold as stated above, along arbitrary orders.** All are verified.
- The all-ones prescription is **not** diffuse ($(H\mathbf1)_0=\sqrt n$), so the full Gaussian diagram fails for it (§6.4).
- An independent fair random prescription is almost surely diffuse.
- **There is no one-row law (D) for DCT-II.** None is claimed.

## 2. Most serious remaining objection

**No correctness defect was found.** The main objection is concentration of risk.
- Every forward result for both transforms rests on the Ch. 1–2 tensor engine. I verified its displayed estimates: the maximum taken before the derivative sum in (2.3), (2.4), (2.5), (2.5a), the selection lemma, and the rate-free induction.
- Three steps remain compressed prose: the product-deletion accounting, the merge order in the pairing graph, and the inherited-collision enumeration in (2.4). I reconstructed each, and wrote out one (2.4) case in the audit.
- This reading was at low effort with prior exposure.

On scope, (S2) is essential to Ch. 2. Bounded entries alone fail: my Stage 1 counterexample $H_m\otimes G_{\pi/8}$ gives the empirical law $\frac12N(0,\frac12)+\frac12N(0,\frac32)$. T does not claim that case.

## 3. External inputs

| Input | Use | Status |
|---|---|---|
| ALMT arXiv 1303.6672, Thm II (p. 8), Prop 4.5 (p. 17), $\psi$ in (4.5) (p. 18) | Identifies $\Delta$ as the Gaussian transition (§6.5) | **Checked against the PDF.** $\psi=\Delta$. Accurate. Not load-bearing for the structured theorem. |
| Jiang, farrell-fourier-minors Thm 1.1 (pinned commit) | Credit for the exactly flat edge (Ch. 4) | **Checked**: exactly flat unitary, almost sure edge $r_+$. Ch. 4 does not depend on it. |
| Jiang–Xu Thm 4.1 | Credit for the chain/matching method | Not opened. Credit only. |
| Chen–Zhang–Ji–Dong–Liu 2612.01557 | Credit for batches and clipping (Ch. 5) | Not opened. Credit only. |
| Dudeja–Sen–Lu 2208.02753 (Thm 1, §6, Thm 3, p. 9 norm); Gorini et al. 2604.11729; Donoho–Tanner; survey 2605.05076v2 p. 30 | Motivation, alternatives, the "addresses part of" remark | Not opened. Not load-bearing. |
| Kline strong-freeness Cor. 3 | Alternative gap | Not used by T's proof. Not opened. |
| Hoeffding, Efron–Stein, hypercontractivity, Lindeberg, Wick, Beta law of projections, Grassmannian invariance, Gaussian nets, Hermite/Stein identities | Throughout | Standard. |

## 4. Prioritized corrections

**Correctness: none required.**

**Presentation, which lowers risk:**
1. Ch. 2 (2.4): enumerate the inherited-collision types (an internal collision of an old copy, an old leg equal to the inserted label) with one worked case, such as $F^2=T^1\odot T^1$ (audit §1).
2. Ch. 1 "Pairing": state as a lemma that merging along all shared legs creates no self-edges, so the contraction is bounded by the product of Hilbert norms.
3. §11.2: the heading should say the constants depend on $L$ as well as $K$ (the leading-term row).
4. Ch. 7 §1 Claim: also state that omitted-case failures are strict at $r=1$, which §4 proves. As written, the Claim says "strict" only for $0<r<1$.

**Optional generalizations:**
5. Necessity at each individual sparsity (open; a multi-row version of Ch. 7 for Hadamard).
6. A repeated-mask law for bounded-entry transforms without (S2). The limit statement must change, because site variances differ.
7. Ordinary LASSO coefficient risk.

## 5. Not examined

- Chapters 12–13, and the README row on two exceptional correlations.
- The combinatorial encoding count in Ch. 4, accepted at reading level.
- The cited sources marked "not opened" above.
- Priority, novelty and importance.
- No numerics, no builds, no Python, no Git.
