# Statement-fidelity audit S-01 (cold)

*Copied into the release repository on 22 December 2026 from the coordinator's working folder, unchanged below this note. Paths in it refer to that folder and to development checkouts of this repository (statement commit d9fc4cd, lane commit cd4afaa).*

Object: frozen copy `frozen-S-d9fc4cd/lean/SamplingBP/*.lean`, statements and definitions only (proofs are `sorry`).
Authority: `hadamard-cosine-sampling-universality_release/paper/main.tex` — Thm A (l.79), §2 (l.156–182), §4.4 `sec:calibrated` (l.444–463), §7.1 (l.660), §7.4 (l.713–736), §9 "Sharpness for the class of strongly convex penalties" (l.969–979; this is the 7th subsection of §9, i.e. the §9.7 of the brief).
Method: hand reading and hand derivation. No Lean build, no Python, no numerics. Table written before reading any brief, plan or round file.

## Key derivations used below

**D1 (σ convention).** Φ(y) = diag(σ)y is a linear bijection with ‖Φy‖₁ = ‖y‖₁ when σᵢ² = 1, and U Φ(y) = H diag(σ)² y = H y. Φ maps `signedTarget σ a S` to the positive target a·1_S, maps H-feasible to U-feasible, and maps H-kernel to U-kernel, with `derivD σ S h` = D_S(Φh) of §7.1. So the Lean H-frame/signed-target formulation is equivalent to the paper's U-frame/positive-target formulation. (The paper's own §2 paragraph states the H-frame first and then passes to U.) Requires `IsSignVec σ`; carried by `TransformSeq.sign` and by every iff lemma.

**D2 (magnitude independence).** For x = σ·a on S with a > 0: |xᵢ+hᵢ| − |xᵢ| ≥ σᵢhᵢ on S, and = |hᵢ| off S, so D(h) ≤ ‖x+h‖₁ − ‖x‖₁; for 0 ≤ s < minₛ aᵢ/|hᵢ| equality holds linearly. Hence UniqueMin ⇔ D > 0 on nonzero kernel, StrictlyBeaten ⇔ ∃ kernel h with D(h) < 0, for each fixed admissible a. Consequently "success for all magnitudes" ⇔ "success for one magnitude", so the simultaneous-magnitude form of `Success` is not a stronger hypothesis than the paper's (3) under either reading.

**D3 (omitted row).** With uᵢ = s σᵢ H_{ai}, Σuᵢ ≥ c√n: D(−sHₐ) = −Σuᵢ + 2Σ_{i∉S} uᵢ⁺ ≤ −c√n + 2√(n−|S|)·‖Hₐ‖₂ = −c√n + 2√(n−|S|) (row norm 1 from HHᵀ = 1). Negative iff 4(n−|S|) < c²n. Matches §7.4 display.

**D4 (necessity at the explicit pair).** c ∈ (0,1] (|rowCorr| ≤ √n by Cauchy–Schwarz forces any persistent ε below 1). badRho = 1 − c²/8 ∈ [7/8,1) exceeds the §7.4 threshold 1 − c²/4. badDelta = (1+Δ)/2 ∈ [1/2,1) given 0 ≤ Δ(badRho) < 1. Fixed count: k/n → 1−c²/8 > 1−c²/4 so eventually every support qualifies; P(a ∈ R) = m/n → badDelta < (1+badDelta)/2, so P(strict failure) ≥ 1 − m/n ≥ (1−badDelta)/2 eventually on HasRowCorr indices. Bernoulli: Chebyshev on |S| ~ Bin(n, q_j) gives P(|S| ≤ n(1−c²/4)) = O(1/n). Both contrapositive targets are TRUE.

**D5 (diagnostic).** v = Hσ/√n, Σvₐ² = 1, M = Σ_{a∈R} vₐ² ∈ [0,1]. Bernoulli: EM = p, Var M = p(1−p)Q, Q = Σvₐ⁴ (polynomial identity, valid for every real p and every U). Fixed count: EM = m/n, Var M = r(1−r)(nQ−1)/(n−1), r = m/n (derived: E M² = rQ + r(m−1)/(n−1)·(1−Q)). Q ≤ max vₐ² = γ² and Q ≥ maxvₐ⁴ = γ⁴, and 0 ≤ (nQ−1)/(n−1) ≤ 2Q for n ≥ 2. ⇐ by Chebyshev; ⇒ since M bounded, convergence in probability gives E(M−d)² → 0, hence Var → 0 with r(1−r) → δ(1−δ) > 0. Both diagnostic iffs are TRUE, and use orthogonality only (no (S)).

## Table

| ID | Lean declaration | paper sentence | outcome | evidence | must-fix? |
|---|---|---|---|---|---|
| M1 | `IsSignVec` | §2 "σ a prescribed sign vector"; Intro "σ∈{−1,1}ⁿ" | EQUAL | σᵢ² = 1 ⇔ σᵢ ∈ {±1} over ℝ | no |
| M2 | `IsOrthogonalMatrix` (H Hᵀ = 1) | §2 "deterministic real orthogonal matrix" | EQUAL | square real: HHᵀ=1 ⇔ HᵀH=1 | no |
| M3 | `SameMeasurements`, `InKernel` | §2 "agreement with the sampled measurements of x"; §7.1 "kernel direction" | EQUAL | rows of H in the H-frame; see D1 | no |
| M4 | `signedTarget`, `Admissible`, `admissible_nonempty` | §2 "target x has signs σ and arbitrary positive magnitudes on its random support S, and is zero elsewhere" | EQUAL | off-support magnitudes ignored; S = ∅ gives 0 (Success then holds trivially: ‖h‖₁ > 0) | no |
| M5 | σ convention (H-frame, signed target) vs paper U = H diag σ, positive target | §2 "A column change of signs lets us take x positive on S and the measurement rows from U" | EQUAL | D1 | no |
| B1 | `l1`, `UniqueMin` | Thm A(2) "the signal is the unique minimizer" | EQUAL | strict inequality for every feasible y ≠ x | no |
| B2 | `StrictlyBeaten` | Thm A(2) "a feasible vector of strictly smaller ℓ1 norm exists" | EQUAL | | no |
| B3 | `Success`, `StrictFailure` (∀ admissible a) | Thm A "conclusions in (2) hold simultaneously for all positive magnitudes" | EQUAL | competitor may depend on a, as in the paper; D2 makes ∀a ⇔ ∃a; ties are neither (checked by `example_two_*`) | no |
| B4 | `derivD` | §7.1 D_S(h) = Σ_{S} hᵢ + Σ_{∉S}|hᵢ| | EQUAL | σ-weighted H-frame form; D1 | no |
| K1 | `fixedCountWeight` | §2 "independent uniform subsets of rows and coordinates of sizes m, k" | EQUAL (for k ≤ n) | k > n gives the zero weight; excluded wherever used by `SizesTendTo` (m j ≤ n j) | no |
| K2 | `bernoulliWeight` | §2 "independent Bernoulli masks" | EQUAL (for p ∈ [0,1]) | p ∉ [0,1] gives signed weights summing to 1; excluded by `RatesTendTo` and by `Ioo 0 1` in the targets | no |
| K3 | `prob`, `prob₂`, `expect`, `variance` | §2 "independent" masks | EQUAL | product of row and support weights = independence; variance formula correct for weights summing to 1 | no |
| C1 | `gaussianTail` | eq. (1) E(|Z|−τ)₊² | EQUAL | `gaussianReal 0 1` = N(0,1); integrand integrable for every τ (Gaussian moments), so the Bochner integral is not the junk 0 | no |
| C2 | `curveObjective` | eq. (1) objective | EQUAL | ρ(1+τ²)+(1−ρ)·tail | no |
| C3 | `Delta` (sInf over τ ≥ 0) | eq. (1) "min_{τ≥0}" | EQUAL on [0,1] | set nonempty and bounded below by 0 for ρ ∈ [0,1] (proved in file), so sInf is the true infimum; paper asserts attainment, so inf = min. Outside [0,1] (ρ < 0) the set is unbounded below and sInf = 0 is junk, but Delta is only evaluated at ρ ∈ (0,1) (targets) and at badRho ∈ [7/8,1) | no |
| T1 | `TransformSeq` | Thm A "Let H_n be a sequence … real orthogonal matrices satisfying (S). Fix signs σ_n before sampling" | STRONGER (supported) | no (S); arbitrary dimension sequence n j → ∞ with repeats allowed. §7.4 "All real orthogonal transforms … This proves necessity without any entry bound"; §4.4 variance argument uses only Σvₐ² = 1. σ is data of the sequence, so fixed before any density/sample | no |
| T2 | `rowCorr`, `HasRowCorr` | Intro γ_n = ‖H_nσ‖∞/√n | EQUAL | rowCorr = (Hσ)ₐ = (U𝟙)ₐ | no |
| T3 | `Diffuse` | §2 "diffuse if γ_n → 0" | EQUAL | ε-form; `diffuse_iff_tendsto_gamma` states the equivalence (true, D5 not needed: γ ≥ 0, ≤ vs < immaterial) | no |
| T4 | `gamma` | Intro γ_n | EQUAL | sup' over nonempty `Fin (n j)` by `n_pos` | no |
| T5 | `successProbFixed`, `failureProbFixed`, `successProbBernoulli`, `failureProbBernoulli` | Thm A sampling model | EQUAL | argument order: rows first (count m / rate p), support second (k / q); call sites pass (δ, ρ) in that order — checked | no |
| T6 | `SizesTendTo`, `RatesTendTo` | Thm A "k/n→ρ and m/n→δ"; §2 "Bernoulli masks with these limiting rates" | EQUAL | m ≤ n and p ∈ [0,1] enforced; nonempty by `exists_sizesTendTo` (true: ⌊d·n_j⌋) | no |
| T7 | `FixedCountSucceedsAboveCurve` | Thm A(3) "At every fixed pair with δ>Δ(ρ) the success probability tends to one" | EQUAL | ∀ (ρ,δ) ∈ (0,1)² with Δ(ρ)<δ, ∀ admissible size sequences. Reading (3) as "for some sizes" would make the hypothesis weaker; the contrapositive F1 covers every size sequence, so nothing is lost overall. Satisfiable iff the paper's sufficiency holds for some sequence (e.g. Walsh with σᵢ = (−1)^{x·y} as in the two-step Remark of §4.4, γ = n^{−1/2}); Lean has no independent witness, see V1 | no |
| T8 | `BernoulliSucceedsAboveCurve` | Thm A "also holds for independent Bernoulli sampling" | EQUAL (constant rates) | row rate δ, support rate ρ | no |
| T9 | `BernoulliRatesSucceedAboveCurve` | §2 "Bernoulli masks with these limiting rates" | EQUAL | implies T8 (constant sequences satisfy `RatesTendTo` since δ,ρ ∈ (0,1)) | no |
| S1 | `badRho`, `badDelta` | §7.4 "Choose a fixed ρ > 1 − c²/4 and Δ(ρ) < δ < 1" | EQUAL (explicit choice) | 1 − c²/8 > 1 − c²/4; (1+Δ)/2 ∈ (Δ,1) | no |
| S2 | `NecessityFixedCount` | Thm A (3)⇒(1), fixed counts | STRONGER than Thm A as stated (no (S)); EQUAL to §7.4 | §7.4 "necessity without any entry bound"; true by D4 | no |
| S3 | `NecessityBernoulli` | Thm A (3)⇒(1), Bernoulli | STRONGER than Thm A (no (S); constant-rate hypothesis is the weakest hypothesis); EQUAL to §7.4 | §7.4 "a Bernoulli support with high probability"; true by D4 | no |
| S4 | `NecessityBernoulliRates` | Thm A (3)⇒(1), Bernoulli, limiting rates | EQUAL (and implied by S3) | docstring correctly says it is the weaker statement | no |
| S5 | `FailureFixedCountOfNotDiffuse` | §7.4 "If diffuseness fails, then c_n ≥ c > 0 on a subsequence … The omission probability tends to 1−δ>0" | STRONGER than Thm A (quantitative, all size sequences); EQUAL to §7.4 | explicit pair, bound (1−badDelta)/2 > 0 is not trivial (badDelta < 1 asserted); D4 | no |
| S6 | `FailureBernoulliOfNotDiffuse` | same, Bernoulli | STRONGER than Thm A; EQUAL to §7.4 | Chebyshev as in D4; covers varying rates | no |
| S7 | `DiagnosticIffDiffuseBernoulli` | §4.4 "For Bernoulli sampling its variance is δ(1−δ)Σvₐ⁴ … convergence in probability forces the variance to vanish, which is equivalent to maxₐ|vₐ|→0" | WEAKER than the paper's Bernoulli model; WEAKER than Thm B(i) converse | (a) constant rate p only; §2/Thm B allow Bernoulli rates with limiting fraction δ (the iff remains true for p_j → δ, same proof). (b) It is the one-step core of the B(i) converse and of §9.7, not B(i) itself: B(i) also needs that n⁻¹𝟙ᵀP𝟙 = M is a computation of the §4.3 class and that its Haar limit is δ ("chi-square calculation"); §9.7 also needs the ridge-risk identity. Name and docstring are honest about (b) | no (but any prose must not call this "Theorem B(i) converse formalized") |
| S8 | `DiagnosticIffDiffuseFixedCount` | §4.4 fixed-count variance (m/n)(1−m/n)(nΣvₐ⁴−1)/(n−1) | EQUAL to §4.4 diagnostic; WEAKER than Thm B(i) converse | as S7(b); true by D5 | no |
| G1 | `derivD_le_l1_add_sub` | §7.1 one-sided derivative | TRUE | D2; needs hσ (present) | no |
| G2 | `exists_step_l1_eq` | §7.1 "for a sufficiently small positive step the support signs do not change" | TRUE | s₀ = min over S of aᵢ/(|hᵢ|+1), or 1 if S = ∅ | no |
| G3 | `uniqueMin_signedTarget_iff` | §7.1 "strict positivity on all nonzero kernel directions gives uniqueness by convexity"; "zero derivative … precluding unique recovery" | TRUE | D2; n = 0 both sides true | no |
| G4 | `strictlyBeaten_signedTarget_iff` | §7.1 "A negative derivative certifies strict improvement" | TRUE | ⇒ by G1 with h = y − x; ⇐ by G2 | no |
| G5 | `success_iff`, `strictFailure_iff` | (magnitude independence, implicit in §7.1) | TRUE | D2 + `admissible_nonempty` | no |
| G6 | `success_of_rows_univ` | — (sanity) | TRUE | H h = 0 ⇒ h = HᵀHh = 0; holds for any σ, no hσ needed | no |
| G7 | `inKernel_smul_row` | §7.4 "On its omission, −u is an exact kernel direction" | TRUE | (H·tHₐ)_b = t(HHᵀ)_{ba} = 0 for b ∈ R, b ≠ a | no |
| G8 | `derivD_neg_row_le` | §7.4 display D_S(−u) ≤ −c_n√n + 2√(n−|S|) | TRUE | D3; holds for any real c | no |
| G9 | `strictFailure_of_omitted_row` | §7.4 "gives strict failure on omission" | TRUE | D3 + G4; c > 0 and hcorr force √n > 0 | no |
| G10 | `not_success_of_omitted_row` | §7.4 flat paragraph "equality suffices to preclude uniqueness" (general-orthogonal analogue) | TRUE | D3 gives D ≤ 0 on a unit-norm kernel vector; G3 | no |
| G11 | `one_sub_le_prob_strictFailure` | §7.4 union bound | TRUE | P(A)+P(B)−1 ≤ P(A)P(B) for the product event {a∉R}×{4(n−|S|)<c²n} | no |
| G12 | `prob_success_le` | §7.4 "P(unique recovery) ≤ δ_n + …" | TRUE | 1 − P(A)P(B) ≤ (1−P(A)) + (1−P(B)) | no |
| L1 | `fixedCountWeight_nonneg`, `bernoulliWeight_nonneg` | — | TRUE (proved) | | no |
| L2 | `sum_fixedCountWeight` (k ≤ n) | — | TRUE | hk necessary (k > n gives 0) and present | no |
| L3 | `sum_bernoulliWeight` (any real p) | — | TRUE | binomial theorem (p + (1−p))ⁿ = 1; n = 0 gives 1 | no |
| L4 | `prob_mem_fixedCount` | §4.4 "inclusion probabilities m/n" | TRUE | C(n−1,k−1)/C(n,k) = k/n; k = 0 gives 0 | no |
| L5 | `prob_mem_bernoulli` (any real p) | — | TRUE | p·1^{n−1}, polynomial identity | no |
| L6 | `prob_mem_mem_fixedCount` | §4.4 "m(m−1)/(n(n−1))" | TRUE | k = 0, 1 give 0 both sides; hn implied by a ≠ b | no |
| L7 | `prob_mem_mem_bernoulli` (any real p) | — | TRUE | polynomial identity | no |
| L8 | `prob_bernoulli_card_dev_le` | §7.4 Chebyshev | TRUE | Var = np(1−p); hp needed for nonnegative weights and present; n = 0 gives 0 ≤ 0 | no |
| L9 | `gaussianTail_nonneg`, `curveObjective_image_nonempty`, `bddBelow_curveObjective_image` | — | TRUE (proved) | | no |
| L10 | `integrable_gaussianTail` | — | TRUE | hypothesis 0 ≤ τ is unnecessary (true for all τ) but harmless | no |
| L11 | `Delta_nonneg` (ρ ∈ [0,1]) | — | TRUE | sInf of nonempty set bounded below by 0 | no |
| L12 | `Delta_lt_one` (ρ ∈ (0,1)) | §2 "negative right derivative at zero" | TRUE | objective at τ = 0 equals ρ + (1−ρ)EZ² = 1; right derivative −2(1−ρ)E|Z| < 0 | no; docstring "The only property of the curve that the converse uses" is IMPRECISE — badDelta ∈ (0,1) also needs Δ > −1 (`Delta_nonneg`) |
| L13 | `TransformSeq.exists_sizesTendTo` | — | TRUE | ⌊d·n_j⌋ ≤ n_j, ratio → d since n_j → ∞ | no (it is load-bearing: without it the ∀-sizes hypotheses could hold vacuously and S2 would be false) |
| L14 | `TransformSeq.diffuse_iff_tendsto_gamma` | §2 / Intro | TRUE | | no |
| E1 | `example_one_zero`, `example_one_full` | — | TRUE | no rows: 0 is the unique minimizer of ‖·‖₁; full support beaten by y = 0 | no |
| E2 | `H₂`, `isOrthogonal_H₂` | — | TRUE | rows (1,1)/√2, (1,−1)/√2 | no |
| E3 | `example_two_not_success`, `example_two_not_strictFailure` | §7.1 tie case | TRUE | kernel of row 1 is t(1,1); D = t + |t| ≥ 0, = 0 for t < 0 | no |
| E4 | `example_two_full`, `example_two_all_rows` | — | TRUE | D = 2t; full row set has zero kernel | no |
| Q1 | `queryVec`, `diagStat`, `signedMatrix` | §4.4 "v = U𝟙/√n … empirical mean of P𝟙 is Σ R_{aa}vₐ²" | EQUAL | n⁻¹𝟙ᵀUᵀRU𝟙 = Σ_{a∈R}vₐ²; signedMatrix = H diag σ | no |
| Q2 | `sum_queryVec_sq` | §4.4 "Σvₐ² = 1" | TRUE | hn needed (n = 0 gives 0) and present | no |
| Q3 | `expect_diagStat_bernoulli` | §4.4 | TRUE | D5 | no |
| Q4 | `variance_diagStat_bernoulli` (no hypotheses) | §4.4 "variance δ(1−δ)Σvₐ⁴" | TRUE | D5: identity holds for every U and every real p, without orthogonality; n = 0 gives 0 = 0 | no |
| Q5 | `expect_diagStat_fixedCount` | §4.4 | TRUE | D5 | no |
| Q6 | `variance_diagStat_fixedCount` | §4.4 fixed-count display | TRUE | D5 derivation; m = 0, n both 0 | no |
| Q7 | `exists_queryVec_eq_single` | — | TRUE | take row a = 𝟙ᵀ/√n, complete orthonormally | no |
| Q8 | `variance_diagStat_single` | — | TRUE | Q4 with Σvₐ⁴ = 1 | no |
| Q9 | `DiagStatTendsToBernoulli`, `DiagStatTendsToFixedCount` | §4.4 "convergence in probability" | EQUAL | ε-form of convergence in probability | no |
| X1 | `setup_check`; seven `Theorems.lean` statements | — | EQUAL | each theorem's type is exactly the corresponding `Statements.lean` proposition | no |

## Vacuity (item 3)

- V1. Hypotheses T7–T9 are not vacuous for the right reason only if the paper's sufficiency (Thm A (1)⇒(3)) is true; the Lean files contain no independent witness. Their non-trivial *falsity* for a junk Δ is excluded: Δ is a genuine infimum (C1, C3), so the hypotheses do not collapse to "success at every δ > 0" (which would be unsatisfiable, since m < k leaves a kernel vector supported on S and then D(±h) ≤ 0 for one sign, making S2–S4 trivially true).
- V2. The size/rate quantifiers range over nonempty sets (`exists_sizesTendTo`; constant rates for `RatesTendTo`), so the hypotheses are not vacuously true. This matters: were the sets empty, S2 would claim every sequence diffuse.
- V3. No conclusion is true by a junk value: `Diffuse` fails for σ = a row of a Hadamard matrix (γ = 1); the failure bounds are positive constants; M ∈ [0,1] and its limits are genuine.

## Paper requirements the targets omit (item 5)

1. Thm B(i) converse proper: identification of the Haar limit δ of n⁻¹𝟙ᵀP𝟙 (chi-square), membership of this mean in the §4.3 computation class, and the step "W₂ empirical-law convergence ⇒ convergence of the empirical mean". The targets stop at "M → δ ⇔ diffuse".
2. §9.7: the ridge-risk identities (single example; second difference ½(R₁+R₋₁)−R₀ = a²m + α⁻²(1−m)) that turn risk matching into m → δ. Not stated.
3. Bernoulli diagnostic at varying rates (S7a). One extra `DiagStatTendsToBernoulliRates`-style target would mirror `NecessityBernoulliRates`.
4. Optional sharper §7.4 forms (random-support ρ > 1/(1+c); flat ρ > 1 − c/2) are not targets. Thm A does not need them.
5. No lemma "M ∈ [0,1]" (used in the ⇒ direction of S7/S8). Proof-side gap only.

## Coverage

103 / 103 declarations checked (Basic 1, Model 7, BP 6, Masks 6, Curve 3, Diagram 14, Variance 12, Statements 9, Lemmas 38, Theorems 7). 46 `sorry` (Lemmas 32, Variance 7, Theorems 7): every sorry'd statement was judged TRUE as stated by hand derivation, including the degenerate values n = 0, n = 1, k = 0, k = n, p ∉ [0,1].

## Verdict

**CLEAN** for the stated scope (Thm A (3)⇒(1) both sampling laws, the §7.4 explicit contrapositive, and the §4.4 one-step diagnostic).

- No false sorry'd lemma found. No WRONG or VACUOUS item.
- STRONGER items (no (S); arbitrary dimension sequence; explicit quantitative failure) are supported by §7.4 "necessity without any entry bound" and by §4.4 using only Σvₐ² = 1.
- WEAKER items, non-blocking: S7/S8 are the diagnostic, not Thm B(i)/§9.7 converses (scope must be stated that way in any prose); S7 covers constant Bernoulli rates only.
- Optional polish: L12 docstring (Δ ≥ 0 is also used); drop the unnecessary `0 ≤ τ` in L10; consider adding the varying-rate Bernoulli diagnostic.

## Comparison with the lane's own departure list (`lean/rounds/S-01.md`, read after the table above)

Agreed (the lane lists these itself): no (S) anywhere; diagnostic is one statistic, not the B(i) computation class; Thm A(2) and (2)⇒(3) not stated; Δ is an infimum and attainment is not stated; one explicit pair instead of all ρ > 1 − c²/4; §9 ridge risks not stated; `prob_success_le` uses the non-strict event.

Found here and not in the lane's list:
1. Bernoulli diagnostic is at constant rate p only (S7a), although the lane's failure statements and `NecessityBernoulliRates` cover varying rates. Non-blocking.
2. `TransformSeq` allows non-monotone dimension sequences with repeated orders (T1). Harmless generalization; worth one line in the departure list.
3. `Delta_lt_one` docstring "the only property of the curve that the converse uses" omits Δ ≥ 0 (needed for badDelta > 0). Cosmetic.
4. `integrable_gaussianTail` carries an unnecessary `0 ≤ τ`. Cosmetic.
5. No lemma `diagStat ∈ [0,1]`, needed for the ⇒ direction of the diagnostics. Proof-side.

The lane's sorry count (46) and the six proved lemmas match the files.
