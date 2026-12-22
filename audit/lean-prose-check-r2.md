# Lean prose check, round 2: README table and bullets, paper "Formal verification", ADMISSION "Repository"

Cold, read-only re-check after the coordinator's rewrite. Every round-1 item was re-derived from the Lean source and the paper rather than taken from `audit/lean-prose-check-r1.md`. No Lean was built. Taken as given (CI on 88815ec): every module under `lean/SamplingBP` and `lean/SamplingBPAudit.lean` compiles, 0 `sorry`, 0 other warnings, axioms only `propext`, `Classical.choice`, `Quot.sound`.

## Reviewed files (at start)

```
52badf45a6998cdf497d4729c36e7b8ef1b10078561acfb801719e78d0fca184  README.md
164a6e3d41cc15d5fd30f2760f09430e18e1e5e0894e0402ce6772dad01b6674  paper/main.tex
18de4eb0f3dc3aa2b0a3692fa3ffe66802683d13a945e4184cace5ca25c3888f  ADMISSION.md
```

HEAD e184e86 (merge commit, parents 95da614 and 88815ec, dated 22 Dec 2026 07:22 −0600). The diff `git diff HEAD -- README.md paper/main.tex ADMISSION.md` was read line by line (README +20/−5, main.tex +33/−0, ADMISSION +1/−1). Printed numbers were taken from `build/main.aux` and `pdftotext -layout paper/main.pdf` (both 22 Dec 07:42; main.tex 07:41). Label numbers used below: `eq:derivenergy` = (3), `eq:collision` = (5), `eq:23` = (8), `eq:25` = (10), `eq:25a` = (11), `sec:conversion` = 6.4, `sec:geom` = 7.1, `sec:witness` = 7.2, `sec:calib` = 7.3, `sec:converse` = 7.4, `sec:slack` = 8.3, `app:construction` = A.4, `app:grams` = A.7, `app:threshold` = B.2, `tab:lean` = Table 2 (`tab:notation` = Table 1).

## 1. Round-1 items

| Item | Status | Evidence (re-derived) |
|---|---|---|
| N1 failure quantifier | FIXED | README now: "if the sequence is not diffuse, they produce a cosine $c\in(0,1]$ that recurs infinitely often such that …". Matches `FailureFixedCountOfNotDiffuse` / `FailureBernoulliOfNotDiffuse` (`lean/SamplingBP/Statements.lean` 43–60: `¬ A.Diffuse → ∃ c, 0 < c ∧ c ≤ 1 ∧ (∃ᶠ j, HasRowCorr c j) ∧ …`). |
| N2 Lemma A.1 row | FIXED-BUT-NEW-ISSUE | Row and bullet added; `sum_abs_crossed_le` (`Mask/Crossed.lean` 20–23) is exactly the §A.7 displays (main.tex 1303–1311) with $U=B$, $E=R$, $r_{ac}=\mathsf P_{ac}^2$, $m_a=\max_c\mathsf Q_{ca}^2$; $B$ is orthogonal (main.tex 1115). New issue M1: the cell and "Nothing else … is formalized" omit the product bound and Parseval that Claim 1 of §A.4 uses, which Lean proves in the same polynomial form credited to Lemma 3.2. |
| N3 Lemma 3.2 row | FIXED | See claims T5, L4–L6 (coordinator note (c) checked there). |
| N4 Theorems C, D row | FIXED | Coordinator note (a) is right: the steps are in §8.3 (`sec:slack`, itemize main.tex 809–818: "permits exact interpolation by reserve repair" 810–811, "The exact kernel witness preserves the strict sign" 815, "Again use reserve repair" 816) and §B.2 (main.tex 1399: "Apply Section 6 …", "Divide by $a_*$ and use support injectivity", "preserve this strict sign for the exact kernel vector"). §8.2 ("Interior stationary pairs", unlabeled) contains none of them; round 1's "8.2" was wrong. |
| N5 Corollary 10.1 | FIXED | Cell and bullet now include the necessity half; checked under coordinator note (d) in claim D3. |
| N6 Theorem B cell | FIXED | "at fixed counts and at constant Bernoulli rates" matches `DiagnosticIffDiffuseBernoulli` (fixed `p ∈ (0,1)`) and `DiagnosticIffDiffuseFixedCount` (any `m` with `SizesTendTo m δ`), Statements.lean 64–71. |
| N7 collision cases | FIXED | README and paper: "(b), (c) and (d)"; README "collision case (a)". `sum_energy_badPart_labels` = (b), `energy_badPart_X_mul_le` = (c) (both (c1) and (c2)), `sum_energy_badPart_sites(_le)` = (d) (`Mask/Collision.lean` 54, 93, 103, 110). |
| N8 README paragraph scope | FIXED | "turn four probabilistic inputs into its statement (2) for Bernoulli sampling at constant rates" matches `sufficiency_of_inputs` / `failure_below_of_input` (`L4/Theorems.lean` 20–21, 130–132). |
| N9 "rest is probability" | FIXED | Both now "mostly probability and asymptotic analysis", with §9 and the Gaussian calibration listed (README). Residual omission of §4 in the README list: cosmetic K1. |
| N10 paper format | FIXED | Paragraph under Table 2 has three sentences; an itemize list follows with one item per `partial` row (Lemmas 3.2 and 3.3 share one). Combined item is less specific for Lemma 3.2: cosmetic K6. |
| C1 "explicit instance" | FIXED | README and paper both say "an explicit instance of the failure of Section 7.4". |
| C2 "energy calculus" | FIXED | Now "polynomial forms of the tensor energy estimates of Section 3". |
| C3 kernel-witness sections | FIXED | README input `WitnessBelow`: "(Sections 7.2–7.3)"; paper paragraph: "(Sections 7.2–7.3)". |
| C4 optional additions | NOT ADOPTED (optional) | No action needed. |
| C5 "every Lean file" | FIXED | Both say "every Lean file". `git ls-files lean` has 35 `.lean` files: 33 modules all imported by `lean/SamplingBP.lean`, plus `SamplingBP.lean` and `SamplingBPAudit.lean` (run by `.github/workflows/lean.yml` line 40). |
| C6 table floats after bibliography | FIXED | Table 2 is now printed inside "Formal verification" (pdftotext pages 52–53, before "References" at line 3123). `\inlinetable` sets `\@captype` locally inside `center`; numbering is intact (`tab:lean` = 2, `tab:notation` = 1). |
| C7 "every sequence of real orthogonal matrices $U$" | FIXED | README Theorem B bullet. |
| C8 ADMISSION "is developed on its lean branch" | FIXED | Now "was developed on its `lean` branch and merged into `main` on 22 December 2026 (branch tip 88815ec)"; true per e184e86. Standard asks for the merge commit too: cosmetic K8. |

## 2. Per-claim table (rewritten text, read as new)

Lean paths are under `lean/SamplingBP/` unless stated. "rule" = the owner's published Lean-cell rule.

### README table (lines 63–72) and paper Table 2 (identical cells)

| ID | Claim (short) | Outcome | Evidence | Must-fix? |
|---|---|---|---|---|
| T1 | Theorem A: "partial: (3) ⇒ (1); statement (2) for Bernoulli sampling at constant rates, from four inputs that the paper derives from (1) and (S)" | CONFIRMED | `Statements.lean` 26–37; `L4/Theorems.lean` 20–21, 130–132; inputs `L4/Statements.lean` 23–50. Not `yes, assuming`: fixed counts and varying rates are not reached | no |
| T2 | Theorem B: "partial: the variance step of the converses in (i) and (ii), at fixed counts and at constant Bernoulli rates" | CONFIRMED | `Statements.lean` 64–71; `Variance.lean` 205–215; paper §4.4 (main.tex 450), §9.7 (979) | no |
| T3 | "Theorems C and D (stated in full as Theorems 8.1 and 11.1)": "partial: the deterministic certificate and kernel-witness steps shared with Theorem A" | CONFIRMED | Steps in §8.3 (809–818) and §B.2 (1399) are `conversion`, `success_of_cert`, `injective_of_gap`, `strictFailure_of_kernel_witness` (`L4/Deterministic.lean` 135, 167, 298, 366), stated for any orthogonal `H`, row set, support; no narrower case. Paper: "Theorem C is stated in full as Theorem 8.1", Theorem D "stated precisely in Section 11" (Theorem 11.1) | no |
| T4 | Corollary 10.1: "partial: its first sentence, the bounds (S) for the DCT-II, and the necessity half of its recovery criterion" | CONFIRMED | first sentence = (S) with $K=\sqrt2$, $L=1$ at every order: `dct_entryBounds` (`DCT/Bounds.lean` 265; `EntryBounds` `Hypothesis.lean` 20–25, both orientations); necessity: D3 below | no |
| T5 | Lemma 3.2: "partial: polynomial forms of the derivative energy identity and the product bound used in its proof" | CONFIRMED | L4 below | no |
| T6 | Lemma 3.3: "partial: polynomial forms of energy estimates used in its proof" | CONFIRMED | L1–L3 below | no |
| T7 | Lemma A.1: "partial: the Cauchy–Schwarz bound on the crossed Gram term" | UNDERCLAIM | Claim 1 of §A.4 (main.tex 1221): "The bounded product inequality gives the input bound …" and "Orthogonality of $B$ preserves the total squared norm". Appendix A uses the same starred norm and $\odot$ as §3.1 on labels $v=(a,\alpha)$ (main.tex 1153–1159), so `energy_mul_le` (`Mask/Product.lean` 78) and `sum_energy_sum_smul` (Product.lean 167, with $W=B$, $B^\top B=1$) apply through the same dictionary that earns Lemma 3.2 its cell. Same rule, same lemma, not credited here | yes (M1) |
| T8 | "Lemmas 3.1 and 6.1; Proposition 5.1: no" | CONFIRMED | 3.1: no flattening/merge bound in Lean. 5.1: `GapOn` is assumed (`GapInput`). 6.1: `RepairGood` assumed; `exists_interp_of_gap` (Deterministic.lean 195) is existential and does not state the bounded-norm properties of the specific maps $T$, $L$ (§6.1) that the proof of 6.1 uses | no |
| T9 | every numbered result has a row | CONFIRMED | 13 results: Thms A–D, Lemmas 3.1–3.3, Prop 5.1, Lemma 6.1, Thm 8.1, Cor 10.1, Thm 11.1, Lemma A.1 (environments `theoremx`/`theoremy`/`lemma`/`proposition*`/`corollaryy`); "Claim 1–4" of §A.4 are `\sub` headings, not numbered results | no |
| T10 | each README `partial` "(see below)" lands on a bullet naming its steps; paper itemize plays that role | CONFIRMED | README bullets for A, B, C+D, 10.1, 3.3, 3.2, A.1; paper items for A, B, C+D, 10.1, 3.2+3.3, A.1 | no |

### README paragraphs (lines 74, 76)

| ID | Claim | Outcome | Evidence | Must-fix? |
|---|---|---|---|---|
| P1 | "No result depends on a numerical computation." | unchanged from HEAD; not a Lean claim | — | no |
| P2 | "Lean checks the necessity half of Theorem A" | CONFIRMED | `necessity_*` (`Theorems.lean` 17, 35, 54) | no |
| P3 | "the deterministic steps that turn four probabilistic inputs into its statement (2) for Bernoulli sampling at constant rates" | CONFIRMED | `L4/Theorems.lean` 20, 130 | no |
| P4 | "the variance step behind the converses of Theorem B" | CONFIRMED | `Theorems.lean` 83, 116; `Variance.lean` 50–100 | no |
| P5 | "the DCT-II entry bounds" | CONFIRMED | `dct_entryBounds` | no |
| P6 | "polynomial forms of the tensor energy estimates of Section 3" | CONFIRMED | `Mask/*` | no |
| P7 | "The rest (the pairing lemma … the regression analysis of Section 9 and the threshold analysis of Sections 8, 11 and the appendices) is mostly probability and asymptotic analysis" | IMPRECISE | the parenthetical list reads as complete but omits Section 4 (fixed computations and the Haar comparison, the forward half of Theorem B(i)); the paper's range phrasing has no such gap | no (K1) |
| P8 | "formalizing it was outside the budget for this release" | CONFIRMED | owner-approved wording | no |
| P9 | "The formalization is in `lean/` (Lean 4 with Mathlib)" | CONFIRMED | `Basic.lean` imports Mathlib; `lakefile.toml` requires mathlib v4.36.0 | no |
| P10 | "The CI build compiles every Lean file in it" | CONFIRMED | 35 tracked `.lean` files; 33 imported by `SamplingBP.lean`; `scripts/build.sh SamplingBP`; audit file run at `lean.yml` line 40 | no |
| P11 | "contains no `sorry`" | CONFIRMED | given; `grep -rn sorry` on all `.lean` returns nothing | no |
| P12 | "axiom report shows only `propext`, `Classical.choice` and `Quot.sound`" | CONFIRMED | given | no |
| P13 | format: at most three sentences directly under the table | CONFIRMED for line 74 (three sentences). The standard then asks for one sentence on who checked the paper's proofs, then bullets; the README has a two-sentence location/CI paragraph and the bullets first, and the who-checked sentence (line 86) after the bullets | no (K4) |

### README bullets (lines 78–84)

| ID | Claim | Outcome | Evidence | Must-fix? |
|---|---|---|---|---|
| A1 | `necessity_fixedCount`, `necessity_bernoulli`, `necessity_bernoulli_rates` "prove (3) ⇒ (1) for fixed counts and for Bernoulli sampling at constant rates or at rates tending to the limits" | CONFIRMED | `Statements.lean` 26–37; `Diagram.lean` 93–107 | no |
| A2 | "for every sequence of real orthogonal matrices; (S) is not assumed" | CONFIRMED | `TransformSeq` (`Diagram.lean` 22–36) has `orth`, no `EntryBounds`; paper §7.4 "necessity without any entry bound" | no |
| A3 | failure: "if the sequence is not diffuse, they produce a cosine $c\in(0,1]$ that recurs infinitely often" | CONFIRMED | `Statements.lean` 44–45, 54–55 | no |
| A4 | "at $\rho=1-c^2/8$ and $\delta=(1+\Delta(\rho))/2$, a pair above the curve" | CONFIRMED | `badRho`, `badDelta` (20, 23); `Delta (badRho c) < badDelta c`, both in (0,1) | no |
| A5 | "a feasible vector of strictly smaller $\ell_1$ norm exists with probability at least $(1-\delta)/2$ at all large orders carrying that cosine" | CONFIRMED | `StrictFailure` (`BP.lean` 35–36, every admissible magnitude); `∀ᶠ j, HasRowCorr c j → (1 − badDelta c)/2 ≤ …` for all admissible sizes/rates. "carrying that cosine" means some row with absolute cosine at least $c$ (`HasRowCorr`, `Diagram.lean` 46) | no (K9) |
| A6 | `sufficiency_of_inputs` "proves success with probability tending to one above the curve, for Bernoulli sampling at constant rates, from three inputs taken as hypotheses" | CONFIRMED | `L4/Theorems.lean` 20–21 | no |
| A7 | inputs: "approximate dual witness (Sections 7.2–7.3), a spectral gap on the support (Section 5) and the reserve repair of Lemma 6.1" | CONFIRMED | `L4/Statements.lean` 22–41; paper (51) from Prop 5.1; Lemma 6.1 statement (main.tex 571–578) matches `RepairGood` quantifier order | no |
| A8 | `failure_below_of_input` "proves strict failure with probability tending to one below the curve from a fourth input, an approximate kernel witness (Sections 7.2–7.3)" | CONFIRMED | `L4/Theorems.lean` 130–132; `WitnessBelow` 44–50 | no |
| A9 | "The inputs are `WitnessAbove`, `GapInput`, `RepairInput` and `WitnessBelow` in `lean/SamplingBP/L4/Statements.lean`" | CONFIRMED | lines 23, 30, 37, 44 | no |
| A10 | "Lean does not prove them, and it contains no example satisfying them" | CONFIRMED | the four names occur only in their definitions and as hypotheses of the two L4 theorems; no `TransformSeq` value is constructed | no |
| A11 | "the paper proves them for diffuse sequences satisfying (S)" | CONFIRMED | §5, §6, §7.2–7.3 | no |
| A12 | "Lean proves the deterministic steps between the inputs and the conclusions, including the dual-certificate criterion of Section 7.1 and the conversion of Section 6.4" | CONFIRMED | `success_of_cert` (Deterministic.lean 135), `conversion` (298), `exists_interp_of_gap`, `injective_of_gap`, `union_bernoulli`; `L4/Chain.lean` | no |
| A13 | "Not formalized: statement (2) at fixed counts or at varying Bernoulli rates, and the implication (2) ⇒ (3)" | IMPRECISE | true, but (2) ⇒ (3) is immediate (the first half of (2) is (3)), and where Lean reaches (2) its conclusion `BernoulliSucceedsAboveCurve` is literally (3); listing it as unformalized suggests a gap that is not there | no (K2) |
| B1 | the statistic $\sum_{a\in R}v_a^2$, $v=U\mathbf 1/\sqrt n$, "tends in probability to the sampling fraction if and only if $\|U\mathbf 1\|_\infty/\sqrt n\to0$" | CONFIRMED | `queryVec`, `diagStat` (`Variance.lean` 22–28); `DiagStatTendsTo*` (205–215) with `signedMatrix` $=H\,\mathrm{diag}(\sigma)$; `Diffuse` via `rowCorr` $=(H\sigma)_a=(U\mathbf 1)_a$ | no |
| B2 | "for fixed counts and for Bernoulli sampling at a constant rate, for every sequence of real orthogonal matrices $U$" | CONFIRMED | Statements.lean 64–71; $\sigma\equiv1$ allowed | no |
| B3 | "The converse of (i) in Section 4.4 and the ridge converse of (ii) in Section 9 end with this step" | CONFIRMED | main.tex 450 ("convergence in probability forces the variance to vanish …"); 979 ("Section 4.4 then forces diffuseness") | no |
| B4 | "Lean does not prove that the statistic equals $n^{-1}\mathbf 1^\top P\mathbf 1$, its rotated-projection limit, or the ridge risk identities" | CONFIRMED | no projection, Haar model or risk in Lean | no |
| C1 | "Their proofs end as that of Theorem A does, by turning an approximate witness into a dual certificate through reserve repair, or an approximate kernel witness into a strict decrease (Sections 8.3 and B.2)" | CONFIRMED | main.tex 809–818, 1399 | no |
| C2 | "Lean checks these steps for every real orthogonal matrix, row set and support" | CONFIRMED | statements of the four declarations; `ApproxShape` with $B=\tau+u$ (§8.3 included/omitted success) or $B=a_*$ (§B.2) | no |
| C3 | "`conversion`, `success_of_cert` and `injective_of_gap` (Sections 6.4 and 7.1)" | IMPRECISE | `injective_of_gap` is the §7.3 sentence "The base Gram gap (51) gives injectivity" (main.tex 710); §7.1 only assumes injectivity | no (K3) |
| C4 | "`strictFailure_of_kernel_witness` (Section 7.3)" | CONFIRMED | main.tex 708: "the exact kernel witness also gives a strict decrease"; Deterministic.lean 366 | no |
| C5 | "Nothing specific to one or two exceptional rows is formalized" | CONFIRMED | no exceptional-row, $d_\pm$ or channel content in Lean | no |
| D1 | "`dct_entryBounds` proves (S) with $K=\sqrt2$ and $L=1$ for the orthonormal DCT-II of every order" | CONFIRMED | `dct` (`DCT/Basic.lean` 19–22) = §10.1; Bounds.lean 265 | no |
| D2 | "`dct_entryBounds_signs` after any column sign changes" | CONFIRMED | Bounds.lean 271 | no |
| D3 | "`dct_mul_transpose` proves the DCT-II orthogonal, so `necessity_*` apply to it: success above the curve forces $\|H\sigma\|_\infty=o(\sqrt n)$" | CONFIRMED | coordinator note (d): `dct_mul_transpose` (Bounds.lean 21) is exactly `IsOrthogonalMatrix (dct n)` (`Model.lean` 24). `TransformSeq` takes any dimensions $n_j>0$ with $n_j\to\infty$ (monotone not required) and any sign vectors $\sigma_j$, fixed as data before any density: this covers "along arbitrary orders" and "any prescribed signs fixed before sampling". The corollary's "full Gaussian diagram" contains (3) at fixed counts and in the Bernoulli versions, which are the hypotheses of the three necessity theorems; the conclusion `Diffuse` is $\|H\sigma\|_\infty=o(\sqrt n)$. No declaration instantiates `TransformSeq` with `dct`; the standard's "states something more general that gives it at once" covers this one-line instance, and the bullet says "apply to it", not "a theorem states it" | no |
| D4 | "Sufficiency, and the computation and regression conclusions, are not formalized" | CONFIRMED | — | no |
| L1 | "`lean/SamplingBP/Mask/` model a symmetric tensor of degree at most $D$ as a polynomial, and `bracket_sum_toPoly` proves that their pairing is the starred inner product of Section 3.1" | CONFIRMED | `toPoly`, `IsSymmTensor` (`Mask/Tensor.lean` 25, 70); 183–186 | no |
| L2 | "On polynomials they prove the derivative energy identity of Section 3.1, the product bound, the bound on mixed derivatives with the maximum taken before the sum, the Cauchy–Schwarz bound on the crossed Gram term, and collision cases (b), (c) and (d)" | CONFIRMED | `sum_energy_pderiv` (Energy.lean 197), `sum_energy_pderiv_toPoly` (Tensor.lean 303), `energy_mul_le` (Product.lean 78), `sum_sup_energy_mixedDeriv_le` (Derivative.lean 134), `crossed_gram_le` (Crossed.lean 57; matches the crossed-term display main.tex 367–371 with $A_{ab}=D_bY_a^j$, $C_{ba}=D_aY_b^l$), Collision.lean 54/93/103/110 | no |
| L3 | "The estimates are not restated for tensors, and the first lines of (8), collision case (a), the Gram identity and the limit statements are not formalized" | CONFIRMED | no such declarations. The deterministic leading-term bound (11) is also unformalized and unlisted | no (K7) |
| L4 | Lemma 3.2: "Its deletion step uses the derivative energy identity (3) and the product bound" | CONFIRMED | coordinator note (c): main.tex 236 "Replace each copy by its own projection, which changes the product by $o(1)$ in star norm" (product bound for $\odot$, via telescoping) and 242–244 "each group has small maximum slice and bounded total squared slice mass by (3)". The groups are symmetric tensors of bounded degree on a finite label set, so the polynomial model is not a narrower case: `sum_energy_pderiv` gives $\sum_b E(\partial_bp)=\sum_\alpha|\alpha|\alpha!p_\alpha^2$, i.e. (3) via `pderiv_toPoly` and `energy_toPoly`; `energy_mul_le` gives $\|A\odot B\|_*^2\le 2^D\|A\|_*^2\|B\|_*^2$ via `toPoly_outer`/`toPoly_symmetrize` | no |
| L5 | names `sum_energy_pderiv`, `sum_energy_pderiv_toPoly`, `energy_mul_le`; "see Lemma 3.3" | CONFIRMED | all three in `SamplingBPAudit.lean`; the Lemma 3.3 bullet is the one above (bullet order is 3.3 then 3.2, table order 3.2 then 3.3) | no (K4) |
| L6 | "The collision bound (5), the replacement and pairing steps, and the statement are not formalized" | CONFIRMED | no two-factor collision lemma; no moment/Wick content | no |
| L7 | Lemma A.1: "`sum_abs_crossed_le`, a real inequality, is the Cauchy–Schwarz bound on the crossed Gram term in Section A.7, with the base matrix $B$ in place of $U$" | CONFIRMED | Crossed.lean 20–23 vs main.tex 1303–1311; $B$ orthogonal (1115) | no |
| L8 | "Nothing else in the proof of Lemma A.1 is formalized" | UNDERCLAIM | as T7: product bound and Parseval of Claim 1 (main.tex 1221) are proved in polynomial form (`energy_mul_le`, `sum_energy_sum_smul`) | yes (M1) |

### Paper "Formal verification" (main.tex 1513–1543; PDF pp. 52–53)

| ID | Claim | Outcome | Evidence | Must-fix? |
|---|---|---|---|---|
| Q1 | "a Lean 4 formalization with Mathlib (directory lean/)" | CONFIRMED | — | no |
| Q2 | "Its build compiles every Lean file in it, contains no unproved statement, and every formal proof uses only Lean's standard axioms" | CONFIRMED | as P10–P12 | no |
| Q3 | "Table 2 lists its coverage; the repository's README names the formal declarations" | CONFIRMED | printed "Table 2"; README bullets name them | no |
| Q4 | Table 2 cells | as T1–T8 (identical text) | — | yes for the Lemma A.1 cell (M1) |
| Q5 | paragraph s1: necessity half, deterministic steps to (2) at constant Bernoulli rates, variance step, DCT-II entry bounds, polynomial forms of the energy estimates of Section 3 | CONFIRMED | as P2–P6 | no |
| Q6 | s2: the four inputs and their sections; "the paper derives them from (1) and (S), and they are not formalized" | CONFIRMED | as A7–A11 | no |
| Q7 | s3: "The rest, from the pairing lemma and the limit laws for tensor evaluations to the regression and threshold analysis, is mostly probability and asymptotic analysis; formalizing it was outside the budget for this release." | CONFIRMED | range phrasing, no completeness implied | no |
| Q8 | item Theorem A, s1: (3) ⇒ (1) "for fixed counts and for Bernoulli sampling at constant rates or at rates tending to the limits, for every sequence of real orthogonal matrices, without (S), together with an explicit instance of the failure of Section 7.4" | CONFIRMED | as A1–A5 | no |
| Q9 | item Theorem A, s2: (2) at constant Bernoulli rates "derived from the four inputs through the dual-certificate criterion of Section 7.1 and the conversion of Section 6.4; no formal example satisfies the inputs" | CONFIRMED | as A6–A12 | no |
| Q10 | item Theorem A, s3: "(2) ⇒ (3), are not formalized" | IMPRECISE | as A13 | no (K2) |
| Q11 | item Theorem B | CONFIRMED | as B1–B4 | no |
| Q12 | item Theorems C and D | CONFIRMED | as C1, C2, C5 | no |
| Q13 | item Corollary 10.1: "with its orthogonality, the necessity results of Theorem A apply to it" | CONFIRMED | as D3; the item does not say the orthogonality is itself proved in Lean | no (K5) |
| Q14 | item Lemmas 3.2 and 3.3 | CONFIRMED | as L1–L3, L6. It does not say which listed items are steps of Lemma 3.2, and does not say that 3.2's replacement and pairing steps are unformalized ("the limit statements" partly covers it) | no (K6) |
| Q15 | item Lemma A.1: "proved as a real inequality. Nothing else in its proof is formalized." | UNDERCLAIM | as L8 | yes (M1) |
| Q16 | format: ≤ 3 sentences under the table; item list; table inside the section | CONFIRMED | three sentences; Table 2 printed before References | no |
| Q17 | `\inlinetable` does not break numbering | CONFIRMED | `tab:lean` = 2; `tab:notation` = 1; no other float counters affected | no |

### ADMISSION.md and the diff

| ID | Claim | Outcome | Evidence | Must-fix? |
|---|---|---|---|---|
| AD1 | "the Lean formalization was developed on its `lean` branch and merged into `main` on 22 December 2026 (branch tip 88815ec)" | CONFIRMED | e184e86 has parents 95da614, 88815ec; dated 22 Dec 2026. The standard (lean-formalization §5) asks to record the merge commit and the tip separately; only the tip is named | no (K8) |
| X1 | every removed line of the diff | CONFIRMED | README: three old `no` rows and "No result depends on a numerical computation, and there is no Lean formalization." (first clause kept verbatim, line 74). ADMISSION: "is developed on its `lean` branch" (replaced, AD1). main.tex: additions only (`\inlinetable` macro line 15, section 1513–1543). Nothing true was lost | no |

## 3. Must-fix and replacement wording

**M1 (Lemma A.1 underclaim; README cell and bullet, paper cell and item).** Appendix A uses the starred norm and $\odot$ of Section 3.1 on labels $(a,\alpha)$ (main.tex 1153–1159). Claim 1 of Section A.4 (main.tex 1221) uses "the bounded product inequality" and "Orthogonality of $B$ preserves the total squared norm". Lean proves both in polynomial form (`energy_mul_le`, `sum_energy_sum_smul` with $W=B$), through the same dictionary that gives Lemma 3.2 its `partial`. So the A.1 cell leaves out steps the rule counts, and "Nothing else … is formalized" is false. Round 1's reading (the Mask lemmas are "not otherwise steps of A.1's proof") missed Claim 1.

README cell (line 71):
`| Lemma A.1 | yes | partial: polynomial forms of the product bound and of Parseval for the base matrix, and the Cauchy–Schwarz bound on the crossed Gram term (see below) |`

README bullet (line 84):
"- **Lemma A.1.** Appendix A uses the starred norm of Section 3.1 on labels $(a,\alpha)$, so the polynomial model of Lemma 3.3 applies. Claim 1 of Section A.4 uses the product bound and Parseval for the orthogonal base matrix $B$, which Lean proves for polynomials (`energy_mul_le`, `sum_energy_sum_smul`). `sum_abs_crossed_le`, a real inequality, is the Cauchy–Schwarz bound on the crossed Gram term in Section A.7, with $B$ in place of $U$. The rest of the proof, including the collision, reused-frequency and Gram estimates, is not formalized."

Paper cell:
`Lemma~\ref{lem:channel} & yes & partial: polynomial forms of the product bound and of Parseval for the base matrix, and the Cauchy--Schwarz bound on the crossed Gram term\\`

Paper item:
"\item \emph{Lemma~\ref{lem:channel}.} The product bound and Parseval for the base matrix used in Claim~1 of Section~\ref{app:construction} are proved for polynomials, and the Cauchy--Schwarz bound on the crossed Gram term in Section~\ref{app:grams} is proved as a real inequality. The rest of its proof is not formalized."

If the owner would rather not credit generic lemmas here, the consistent alternative is to drop the product bound from Lemma 3.2 as well. That would go against the rule's "generic lemmas count; no cutoff for elementary steps", so I recommend the wording above.

## 4. Cosmetic items

- **K1.** README line 74, "The rest (…)": the list omits Section 4 (fixed computations and the Haar comparison). Add "the Haar comparison of Section 4," after "the limit laws for tensor evaluations,".
- **K2.** "(2) ⇒ (3)" listed as not formalized (README Theorem A bullet; paper Theorem A item). It is immediate, since the first half of (2) is (3). Delete it: README "Not formalized: statement (2) at fixed counts or at varying Bernoulli rates."; paper "Statement (2) at fixed counts or varying rates is not formalized."
- **K3.** README Theorems C and D bullet, "(Sections 6.4 and 7.1)": `injective_of_gap` is the §7.3 step "The base Gram gap (51) gives injectivity". Use "(Sections 6.4, 7.1 and 7.3)", or "(Section 7.3)" after `injective_of_gap` alone.
- **K4.** README structure against the standard. The standard puts one sentence on who checked the paper's proofs, then the bullets, directly after the ≤ 3-sentence paragraph. The README has a location/CI paragraph and the bullets first, and the who-checked sentence (line 86) last. The bullets also run 3.3 before 3.2, against table order; this is defensible because 3.2's bullet points back to 3.3's.
- **K5.** Paper Corollary 10.1 item: "with its orthogonality, also proved, the necessity results of Theorem~\ref{thm:A} apply to it".
- **K6.** Paper Lemmas 3.2 and 3.3 item: for parity with the README, add "Of these, the derivative energy identity and the product bound are the steps of the deletion argument of Lemma~\ref{lem:eval}; its replacement and pairing steps are not formalized."
- **K7.** Lemma 3.3 not-formalized lists (README, paper): the deterministic leading-term bound (11) is missing. Optional: add "the leading-term bound (11)".
- **K8.** ADMISSION "Repository": the standard records merge commit and branch tip separately. Write "merged into `main` in e184e86 on 22 December 2026 (branch tip 88815ec)", or the final merge hash if the merge commit is rewritten before push.
- **K9.** README Theorem A bullet, "at all large orders carrying that cosine": more exact is "at all large orders at which some row has absolute cosine at least $c$".

## 5. Notes on the coordinator's points

- (a) Confirmed: §8.3 (`sec:slack`, itemize main.tex 809–818) holds the reserve-repair and kernel-witness steps; §8.2 holds none of them. "Sections 8.3 and B.2" is correct.
- (b) Theorems C/D, Lemma 3.2 and Lemma A.1 as `partial`: agreed for all four. Each listed step is checked in the generality the proof needs. Lemma A.1's `partial` should name more steps (M1).
- (c) Lemma 3.2's bullet is accurate: the deletion step uses the product bound (main.tex 236) and (3) (main.tex 242–244), and the three named declarations state their polynomial forms (L4).
- (d) The Corollary 10.1 necessity clause holds: `TransformSeq` accepts any DCT sequence with $n_j\to\infty$ and any signs, and `dct_mul_transpose` is exactly its orthogonality field. No Lean declaration states the DCT instance; the bullet's "apply to it" claims no more than that (D3).
- (e) `\inlinetable` leaves numbering intact (Q17).
- Out of scope, noticed: `VERIFICATION.md` has no Lean section. The standard (§5) asks for the `make lean` output and the `#print axioms` lines in the verification record.

## 6. Summary

```
MUST-FIX: 1
COSMETIC: 9
COVERAGE: 76/76
VERDICT: FIXES-NEEDED
```

All ten round-1 must-fix items and seven of the eight cosmetic items are fixed. C4 was optional and not adopted. The coordinator's section correction (8.3, not round 1's 8.2) is right. No sentence says Lean proves something it does not. The one must-fix is an underclaim: Lemma A.1's cell and "Nothing else … is formalized" leave out the product bound and Parseval in Claim 1 of §A.4. Lean proves both in the polynomial form that earns Lemma 3.2 its `partial`.
