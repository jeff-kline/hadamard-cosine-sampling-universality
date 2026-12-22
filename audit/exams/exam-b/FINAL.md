# FINAL · Exam B (channel lemma and two-row separation), 21 December 2026

Examiner: Claude Opus 5.5 (`claude-opus-5-5`), harness reasoning effort 15, single agent with no delegation. Stage 1 is **not cold**. My context held memory-index lines and pasted Codex and handoff notes about this paper ([a private assessment, redacted], cut plan, "Haar witness"), but no verdict on the Exam B assertions.

Sealed files:
- out/initial.md (`18a45153…dc711c`)
- out/coefficient.md (`e00b620f…bdc6e`), sealed before reading §§13.4–13.6
- out/audit.md

No claim was found false.

## 1. Strongest separation theorem still standing

This is T §13.1 as stated, with one presentation repair (O1).

**Setup.**
- $B$ is normalized Paley of order $m=p+1$, with $p\equiv3\pmod4$ prime.
- $H=B\otimes W_2$, $n=2m$, $z=(1,-1)$.
- $f\neq g$ are nonconstant rows of $B$.
- Split pair $(f,fz)$; mixed pair $(f,g)$, in the same $H$.

**Order of quantifiers.**
1. Fix $0<\rho<1$ and a ray with $\alpha,\beta>0$. ($\alpha>\beta$ is not needed; only $\alpha\beta\neq0$ is.)
2. Fix $r=\alpha+\beta<r_0(\rho,\text{ray})$.
3. Fix independent signs with conditional means $(\alpha h_1+\beta h_2)/\rho$, coupled exactly by a class-matching column permutation. Fix a sequence of realizations satisfying the summable $C\sqrt{\log m/m}$ tests.
4. Draw a uniform support of density $\rho$ and a common uniform (or Bernoulli) row mask of density $\delta$.
5. Let $m\to\infty$ along such primes.

**Conclusions** (real basis pursuit, unique recovery):
- The exceptional correlations, signed-support masses and pattern frequencies agree **exactly** at every $m$.
- Conditional on both distinguished rows being measured, the limiting thresholds satisfy
  $$b_W-b_P=-\frac{\kappa^3(b_0+\kappa/2)}{128A_0^2t_0^8}\Big(\frac{4\alpha\beta}{b_0^2}\Big)^4+O(r^{10})<0.$$
- For fixed $\delta\in(b_W,b_P)$ the success probabilities tend to $\delta^2$ (split) and $0$ (mixed). Conditional on $f,fz,g$ all measured, they tend to $1$ and $0$.
- No finite-size estimate is claimed, and no claim is made for biases that vanish with $m$.

**Dependence on inputs.**
- Ch. 12, examined here: verified at careful proof-sketch level.
- Ch. 5, random-support repair with fixed counts and prescribed row bits: a given input.
- Ch. 6, the identity $G(t_0)=t_0^2A(t_0)$ at the Gaussian base point: a given input.
- The Weil bound: classical.

Not used:
- Ch. 3 Haar transfer (input I1 of BLIND);
- any deterministic-support repair.

## 2. Recomputed coefficient

$$b_W-b_P=-16\,\alpha^4\beta^4\,\frac{\psi^3\,(t_*J+\psi)}{t_*^{12}J^{10}\theta^2}+O(r^{10})$$

Here $\psi=(1-\rho)\varphi_N(1/t_*)$, $J=b_0$, $\theta=1-b_0$. With $\kappa=2\psi/t_*$ and $A_0=b_0(1-b_0)$, this is **identical to the boxed formula**.

I derived it from (13.1) by a different route:
- the exact realizability identities give a cubic defect $w_0/w_1=1-2\varepsilon^3/P^2$;
- I then verified $\varphi'+\gamma'/t^2=0$ directly.

T instead uses the envelope identity $\partial_{\log t}d=-2e$. The intermediate quantities ($3Ah^2$, $2Ah^3$, $Ah^3e_1$, the leading values of $h$ and $e_1$) all match.

## 3. Most serious remaining objection

**O1 (repairable).** Ch. 12 §9's split interface rests on "the channels hypotheses" ("channels §3"), and the mixed interface is headed "unified §3". Neither document is in T. The missing facts are:
- $B\operatorname{diag}(s)B^\top\approx\rho I$ uniformly;
- vanishing nonconstant coefficients of $s\epsilon$.

Both follow from the Hoeffding/union-bound paragraph of §9 and the construction of §13.1. Substituting them changes nothing downstream.

**Second objection (density, not a defect).** The result is exactly as strong as Ch. 12. Its §2 collision bound, the §3 cut-contraction step and the §7 moment-determinacy step are asserted in compressed standard form. I checked every display and the logical order, but did not expand those three steps.

## 4. External inputs and status

| Input | Where | Status |
|---|---|---|
| Ch. 12 channel lemma, with the allowance | §13.3 | Examined: **V**; §9 split interface **R** (O1) |
| Ch. 5 repair (uniform/fixed-count support, prescribed row bits, $\rho<b$) | §13.3 | Given input (Exam A); its hypotheses are checked to hold here |
| Ch. 4 gap via Ch. 5 (1) | through Ch. 5 | Given input |
| Ch. 6, $G(t_0)=t_0^2A(t_0)$ (Gaussian base point) | §13.5 | Given input |
| Weil bound for quadratic characters, degree $\le4$ | Ch. 12 §9 | Classical; correctly stated; not reproved |
| Paley orthogonality; infinitely many $p\equiv3\bmod4$ | §13.1 | Verified |
| Hoeffding / sampling without replacement | Ch. 12 §9, §13.1 | Standard |

## 5. Prioritized corrections

**Correctness and rigor (presentation level; no false step found).**
1. Ch. 12 §9: replace "channels §3", "the channels hypotheses" and "unified §3" with the explicit concentration statements (O1).
2. Ch. 12 §2: write out the collision bound with its leg-pair sum.
3. Ch. 12 §3: write out the cut-contraction step.

**Wording.**
4. §13.1: state that $\alpha\beta\neq0$ is what is needed. Either drop "$\alpha>\beta$" or say it is a normalization; the leading term is $\propto\alpha^4\beta^4$ and symmetric.
5. Ch. 12 line 3 still says "two scalar separation constructions"; T contains one.
6. Rename the remaining overloaded symbols: $s$, $h$, $A$, $G$, $D$, $F$ (audit §5).

**Optional generalizations (not defects).**
- A Weil-free base.
- Explicit $r_0$.
- Necessity of the off-diagonal derivative test. Stage 1 A.4 gives counterexamples only for dropping the mean test or the diagonal (average-derivative) part.

## 6. Not examined

- Ch. 1–8 and 11 as proofs (given). Ch. 5 was read only for its statement, §4 and §5.
- The detailed proof behind the Ch. 12 §2 collision bound and the §3 component-contraction lemma, beyond the logical structure.
- The Weil proof.
- README/REVIEW of T as evidence.
- Priority, novelty and importance.
