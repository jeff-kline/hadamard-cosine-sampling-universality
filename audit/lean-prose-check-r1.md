# Lean prose check: README table and paper "Formal verification" section

Cold, read-only review of every sentence and table cell about Lean in `README.md` (table under "## Paper", the paragraph and bullets after it) and `paper/main.tex` (unnumbered section "Formal verification", table `tab:lean`), against the Lean source in `lean/SamplingBP/**`, `lean/SamplingBP.lean`, `lean/SamplingBPAudit.lean`, and against the paper. No Lean was built; CI facts (commit 88815ec: 0 `sorry`, 0 warnings, axioms only `propext`, `Classical.choice`, `Quot.sound`) were taken as given.

## Reviewed files

```
c154e713982b40846d362b5f05d2780968e6d16c60de41bbad53f84ad57fecb0  README.md
dfbda7e1f31d72433c1b677469b7d9ac014bafcdcbfd03748b616229fb537cb9  paper/main.tex
```

Working tree at HEAD e184e86 (merge of `lean`, tip 88815ec) with uncommitted changes to `README.md`, `paper/main.tex`, `paper/main.pdf` and `lean/lakefile.toml` (version string `1.1.0` → `1.0.0`; see cosmetic C8). Printed numbers were checked with `pdftotext -layout paper/main.pdf`; the PDF and the TeX have the same timestamp and the PDF text of the section matches the TeX.

## 1. Numbered results (from the PDF)

Confirmed, 13 results: Theorems A, B, C, D (intro, `theoremx`); Lemma 3.1 (Pairing merges), Lemma 3.2 (Evaluation), Lemma 3.3 (Orthogonal queries); Proposition 5.1; Lemma 6.1 (Repair); Theorem 8.1; Corollary 10.1; Theorem 11.1; Lemma A.1 (Channel lemma). Remarks (`remarkx`, e.g. Remark 3.4, 4.1) and definitions are excluded. Theorem C = Theorem 8.1 in full, Theorem D = Theorem 11.1. Both tables list all 13 (old README table listed them too).

Printed section numbers used in the prose all match the PDF: 3.1 Tensors and evaluation; 4.4 Converse and a calibrated specialization; 5 spectral bound; 6.4 Conversion to exact interpolation; 7.1 Finite-dimensional geometry; 7.2 witness lemma; 7.3 Diffuse calibration; 7.4 A finite converse; 9 (9.7 Sharpness); 10.1 entry bounds.

Equation numbers below are the printed ones: (3) = `eq:derivenergy`, (5) = `eq:collision`, (8) = the display of deterministic estimates in the proof of Lemma 3.3 (`eq:23`), (9) = collision errors (`eq:24`), (10) = Gram identity (`eq:25`), (11) = leading-term bound (`eq:25a`).

## 2. Declaration map (every declaration in `lean/SamplingBPAudit.lean`)

Rows group declarations with the same role; every audited name appears once. "Step of X" means the declaration states a step that the paper's proof of X performs, in the generality that proof needs (checked against the paper text cited).

| Declaration(s) | File | Paper result(s) | Role |
|---|---|---|---|
| `setup_check` | Basic.lean | none | infrastructure |
| `sum_sq_transpose_le`, `entryBounds_iff_forward`, `entryBounds_iff_transpose` | Hypothesis.lean | (S) of §2 (definition) | infrastructure for `EntryBounds`; used by `dct_entryBounds` |
| `EntryBounds.mul_diagonal_signs` | Hypothesis.lean | §2 "Column sign changes preserve both bounds" (unnumbered) | used by `dct_entryBounds_signs` |
| `abs_dct_le` | DCT/Basic.lean | Corollary 10.1, first sentence (the K part) | statement part |
| `cosSum_eq_zero`, `cosSum_two_mul`, `cosSum_add_two_mul` | DCT/CosSum.lean | §10.1 cosine sums | steps toward Corollary 10.1, first sentence |
| `dct_mul_transpose` | DCT/Bounds.lean | §10.1 orthogonality | step of Cor. 10.1 first sentence; also makes the DCT-II a `TransformSeq`, so the Theorem A necessity declarations give the necessity half of Cor. 10.1's recovery criterion (see N5) |
| `dct_gram_of_eq_zero`, `dct_gram`, `reflect_involutive`, `dct_sum_sq_transpose_eq`, `dct_sum_sq_transpose_le` | DCT/Bounds.lean | §10.1 row Gram `(1_{a=c} − 1_{a+c=n})/(2n)` and the bound `‖B−J_n‖ ≤ 1/√n` | steps of Cor. 10.1 first sentence |
| `dct_sum_sq_transpose_eq_zero`, `dct_sum_sq_transpose_attained` | DCT/Bounds.lean | §2 and §10.1: second norm exactly 0 for n ≤ 2 and exactly 1/√n for n ≥ 3 (unnumbered) | exactness (not needed for Cor. 10.1) |
| `dct_entryBounds` | DCT/Bounds.lean | Corollary 10.1, first sentence | states it exactly (K=√2, L=1, every order) |
| `dct_entryBounds_signs` | DCT/Bounds.lean | Cor. 10.1, "signed coordinates U = H diag(σ)" | (S) for U |
| `coeff_X_mul_pderiv`, `fact_pos`, `fact_zero`, `fact_single`, `fact_single_add`, `bracket_eq_sum`, `bracket_eq_sum_of_left`, `bracket_comm`, `bracket_add_left`, `bracket_add_right`, `bracket_smul_left`, `bracket_smul_right`, `bracket_zero_left`, `bracket_zero_right`, `bracket_sum_left`, `energy_eq_sum`, `energy_nonneg`, `energy_zero`, `energy_eq_zero_iff` | Mask/Energy.lean | §3.1 starred inner product (definition) | infrastructure |
| `bracket_sq_le` | Mask/Energy.lean | Cauchy–Schwarz for ⟨·,·⟩\_* | used for crossed-term bounds (Lemma 3.3; App. A.7 "|R\_ac| ≤ P\_ac Q\_ca") |
| `bracket_X_mul` | Mask/Energy.lean | §3.1 "D\_a … is adjoint to e\_a⊙" | ingredient of the Gram identity (10) (Lemma 3.3) and (A12) (Lemma A.1); the identities themselves are not stated |
| `energy_pderiv`, `sum_energy_pderiv`, `sum_energy_pderiv_le` | Mask/Energy.lean | display (3) `eq:derivenergy` of §3.1 | polynomial form of (3); (3) is used in the proof of Lemma 3.2 (Deletion: "bounded total squared slice mass by (3)") and of Lemma 3.3 (last line of (8)) |
| `energy_creation_le` | Mask/Energy.lean | Lemma 3.3 proof, (8) line 1 ingredient ("squared norm … ≤ C Σ\_a U\_ai²‖Y\_a‖²") | ingredient only |
| `totalDegree_pderiv_le`, `one_le_totalDegree_of_pderiv_ne_zero`, `sum_antidiagonal_fact_div`, `energy_sum_le`, `energy_add_le`, `bracket_sum_right` | Mask/Product.lean | none | infrastructure |
| `energy_mul_le` | Mask/Product.lean | §3.1 "All product norm bounds lose only constants depending on the … degrees" | polynomial product bound; used in proofs of Lemma 3.2 (Deletion: "Replace each copy by its own projection, which changes the product by o(1) in star norm") and Lemma 3.3 ((8) line 1, (a1)/(a2)) |
| `sum_energy_sum_smul` | Mask/Product.lean | Parseval: Lemma 3.3 proof, (8) "Orthogonality gives the total energy", case (b) | ingredient (the total-energy bound itself needs sup‖F‖ ≤ C, not formalized) |
| `pderiv_aeval_eq_sum` | Mask/Derivative.lean | chain rule | infrastructure |
| `pderiv_update_eq_mixedDeriv` | Mask/Derivative.lean | Lemma 3.3 proof, "The formal chain rule gives D\_bY\_a = …" with B\_ac = Σ\_i U\_ai U\_ci G\_i | step of Lemma 3.3 |
| `energy_mixedDeriv_le`, `sum_sup_energy_mixedDeriv_le` | Mask/Derivative.lean | Lemma 3.3 proof, last line of (8): Σ\_b max\_a ‖D\_bY\_a‖² ≤ Cnε² | step of Lemma 3.3, with ‖B\_ac‖² ≤ M² and the total energy taken as hypotheses (as the paper does at that point) |
| `sum_abs_crossed_le` | Mask/Crossed.lean | Lemma 3.3 proof, crossed term; **Lemma A.1 proof, §A.7 crossed term** | generic real inequality Σ\_i\|Σ\_{a,b}U\_ai U\_bi E\_ab\| ≤ √(ΣΣ r)·√(Σ m) given E\_ab² ≤ r\_ab m\_a, UUᵀ=1. In §A.7 take U = B (orthogonal, \|B\_ai\| = m^{-1/2}), E = R, r\_ac = P\_ac², m\_a = max\_c Q\_ca²: this is exactly the display "m⁻¹Σ\_i\|(BᵀRB)\_ii\| ≤ … ≤ m⁻¹(Σ P²)^{1/2}(Σ\_a max\_c Q²)^{1/2}". Step of Lemma A.1 in the needed generality |
| `crossed_gram_le` | Mask/Crossed.lean | Lemma 3.3 proof, crossed-term display | step of Lemma 3.3 (polynomial form) |
| `coeff_badPart`, `energy_badPart`, `badPart_sum_smul` | Mask/Collision.lean | 1 − 𝒫 of §3.1 | infrastructure |
| `energy_badPart_X_mul_le` | Mask/Collision.lean | Lemma 3.3 proof, case (c): ‖Δ(e\_a⊗Y\_a)‖² ≤ C(‖ΔY\_a‖² + ‖D\_aY\_a‖²) | covers (c) as a whole, i.e. (c1) via E(Bad Y) and (c2) via E(∂\_a Y), after symmetrization |
| `sum_energy_badPart_labels` | Mask/Collision.lean | case (b) | step of Lemma 3.3 |
| `sum_energy_badPart_sites`, `sum_energy_badPart_sites_le` | Mask/Collision.lean | case (d): orthogonality in the first leg and the display n⁻¹Σ\_i‖ΔT\_i‖² ≤ Cn⁻¹Σ\_a(‖ΔY\_a‖²+‖D\_aY\_a‖²) | step of Lemma 3.3 |
| `tupleCount_comp`, `tupleCount_cons`, `tupleCount_append`, `tupleCount_apply`, `exists_perm_of_tupleCount_eq`, `sum_tupleCount`, `toPoly_eq_sum_prod`, `coeff_toPoly`, `fact_mul_coeff_sum_X_pow`, `card_tupleCount_mul_fact`, `fact_mul_coeff_toPoly` | Mask/Tensor.lean | tensor ↔ polynomial dictionary | infrastructure |
| `bracket_toPoly`, `energy_toPoly`, `bracket_toPoly_of_ne`, `bracket_sum_toPoly` | Mask/Tensor.lean | §3.1 ⟨A,B⟩\_* = Σ\_d d!⟨A\_d,B\_d⟩ | identification of the pairing (B symmetric) |
| `toPoly_comp_perm`, `toPoly_symmetrize`, `toPoly_outer`, `toPoly_unit`, `pderiv_toPoly`, `badPart_toPoly` | Mask/Tensor.lean | §3.1: A⊙B = Sym(A⊗B), e\_a, D\_a = d·slice, 𝒫 | dictionary |
| `sum_energy_pderiv_toPoly` | Mask/Tensor.lean | (3), one degree | polynomial form of (3) |
| `bracket_monomial_left`, `energy_monomial`, `energy_X_sq`, `energy_X`, `energy_X_mul_X`, `sum_energy_pderiv_X_sq`, `energy_one`, `energy_X_add_X` | Mask/Tests.lean | none | sanity values |
| `badPart_X_sq_energy`, `badPart_X_mul_X` | Mask/Tests2.lean | none | sanity values |
| `crossed_two_index_energies` | Mask/Tests2.lean | Lemma 3.3 proof remark "estimating only D\_aY\_a would be insufficient" | illustration |
| `admissible_nonempty` | Model.lean | none | non-vacuity |
| `derivD_le_l1_add_sub`, `exists_step_l1_eq`, `uniqueMin_signedTarget_iff`, `strictlyBeaten_signedTarget_iff`, `success_iff`, `strictFailure_iff` | Lemmas.lean | §7.1 derivative criterion (and magnitude independence) | step of Theorem A; the proofs of Theorems 8.1 and 11.1 use the same criterion by reference |
| `success_of_rows_univ` | Lemmas.lean | none | sanity |
| `inKernel_smul_row`, `derivD_neg_row_le`, `strictFailure_of_omitted_row`, `not_success_of_omitted_row`, `one_sub_le_prob_strictFailure`, `prob_success_le` | Lemmas.lean | §7.4 first paragraph ("All real orthogonal transforms") | steps of Theorem A, (3) ⇒ (1) |
| `fixedCountWeight_nonneg`, `bernoulliWeight_nonneg`, `sum_fixedCountWeight`, `sum_bernoulliWeight`, `prob_mem_fixedCount`, `prob_mem_bernoulli`, `prob_mem_mem_fixedCount`, `prob_mem_mem_bernoulli` | Lemmas.lean | §2 sampling laws; §4.4 "two inclusion probabilities m/n and m(m−1)/(n(n−1))" | infrastructure (the pair probabilities are steps of the §4.4 variance identity) |
| `prob_bernoulli_card_dev_le` | Lemmas.lean | §7.4 "a Bernoulli support with high probability" (Chebyshev) | step of Theorem A necessity |
| `gaussianTail_nonneg`, `integrable_gaussianTail`, `curveObjective_image_nonempty`, `bddBelow_curveObjective_image`, `Delta_nonneg`, `Delta_lt_one` | Lemmas.lean | §2 curve Δ (display (1)) | facts about Δ used for the bad pair; strict convexity and the minimizer of §2 are not formalized |
| `TransformSeq.exists_sizesTendTo` | Lemmas.lean | none | non-vacuity of the size hypotheses |
| `TransformSeq.diffuse_iff_tendsto_gamma` | Lemmas.lean | statement (1) of Theorem A: `Diffuse` ⇔ γ\_n → 0 | links the ε-definition to γ\_n |
| `example_one_zero`, `example_one_full`, `isOrthogonal_H₂`, `example_two_not_success`, `example_two_not_strictFailure`, `example_two_full`, `example_two_all_rows` | Lemmas.lean | none | sanity examples (orders 1, 2) |
| `necessity_fixedCount`, `necessity_bernoulli`, `necessity_bernoulli_rates` | Theorems.lean | Theorem A (3) ⇒ (1), fixed counts / Bernoulli constant / Bernoulli limiting rates, without (S); Cor. 10.1 necessity half (via `dct_mul_transpose`) | statement part (more general) |
| `failure_fixedCount_of_not_diffuse`, `failure_bernoulli_of_not_diffuse` | Theorems.lean | §7.4 explicit failure (one instance) | step of Theorem A |
| `diagnostic_iff_diffuse_bernoulli`, `diagnostic_iff_diffuse_fixedCount` | Theorems.lean | §4.4 converse step of Theorem B(i); §9.7 ends with it | step of Theorem B (fixed counts in full; Bernoulli at constant rate only) |
| `sum_queryVec_sq`, `expect_diagStat_bernoulli`, `variance_diagStat_bernoulli`, `expect_diagStat_fixedCount`, `variance_diagStat_fixedCount` | Variance.lean | §4.4 mean and variance identities | steps of Theorem B |
| `exists_queryVec_eq_single`, `variance_diagStat_single` | Variance.lean | none | non-triviality check |
| `success_of_cert` | L4/Deterministic.lean | §7.1 dual-certificate criterion | step of Theorem A; also the last step of the success sides of Theorems 8.1 (§8.2 "permits exact interpolation by reserve repair") and 11.1 (§B.2 "Divide by a\_* and use support injectivity") |
| `injective_of_gap`, `gapOn_mono` | L4/Deterministic.lean | §7.3 "The base Gram gap (51) gives injectivity" | step of Theorem A (and 8.1/11.1 success sides) |
| `inKernel_mono`, `success_mono` | L4/Deterministic.lean | §7.3 "Adding measurements shrinks the kernel" | monotonicity |
| `exists_interp_of_gap` | L4/Deterministic.lean | §6.1 setup (T bounded on (51)); input to §6.4 | step of the conversion (not a step of Lemma 6.1's proof, which uses the specific T, L, L\_d of §6.1–6.3) |
| `conversion` | L4/Deterministic.lean | §6.4 (constant (1+c^{-1/2}) in place of the paper's (1+c^{-1}); sharper, consistent) | step of Theorem A (and of 8.1/11.1 success sides, which call reserve repair the same way) |
| `strictFailure_of_kernel_witness` | L4/Deterministic.lean | §7.3 "the exact kernel witness also gives a strict decrease" | step of Theorem A; same step in §8.2 ("The exact kernel witness preserves the strict sign") and §B.2 |
| `union_bernoulli`, `L4.sum_union_rateWeight` | L4/Deterministic.lean | §7.3 reserve ∪ base ∪ padding = Bernoulli rate δ | step of Theorem A |
| `Delta_ge` | L4/Deterministic.lean | §7.3 "ρ < d" (Lean: ρ ≤ Δ(ρ)) | step of Theorem A |
| `sufficiency_of_inputs`, `failure_below_of_input` | L4/Theorems.lean | Theorem A (1) ⇒ (2), Bernoulli constant rates, conditional on four inputs | conditional statement part |

Names used by the prose but not in `SamplingBPAudit.lean`: `WitnessAbove`, `GapInput`, `RepairInput`, `WitnessBelow` (definitions of `Prop`s in `lean/SamplingBP/L4/Statements.lean`; nothing to axiom-check, no action). Every theorem the prose names is in the audit file.

### Coverage decisions asked for

- **Lemma 3.1**: no declaration (no merge/flattening/contraction bound). Cell `no` correct.
- **Lemma 3.2**: its proof uses display (3) ("Thus each group has small maximum slice and bounded total squared slice mass by (3)") and product norm bounds ("Replace each copy by its own projection, which changes the product by o(1) in star norm"). Lean proves both in the same polynomial form it is credited with for Lemma 3.3 (`sum_energy_pderiv`, `sum_energy_pderiv_toPoly`, `energy_mul_le`, with the dictionary). `eq:collision` (Σ\_a‖slice\_aA‖²‖slice\_aB‖² ≤ max\_a‖slice\_aA‖²‖B‖²) is **not** covered: no declaration bounds a collision between two different factors (this is also why (a2) is open). By the same standard used for the Lemma 3.3 row, Lemma 3.2 is `partial`. → N3.
- **Lemma A.1**: `sum_abs_crossed_le` is exactly the §A.7 crossed-term bound, in full generality (a real inequality; no polynomial model involved). The Mask/ polynomial lemmas are not otherwise steps of A.1's proof (its collision, reused-frequency and Gram estimates are over frequency-indexed tensors with B⊗I\_q structure and are not formalized). Lemma A.1 is `partial`. → N2.
- **Proposition 5.1**: `GapOn` is the conclusion form of (51) and is assumed (`GapInput`); nothing of the walk-counting proof. `no` correct.
- **Lemma 6.1**: `RepairGood` is its conclusion form, assumed (`RepairInput`). `exists_interp_of_gap` gives an existential interpolant with ‖v‖² ≤ c⁻¹‖Sg‖²; the proof of 6.1 needs the specific maps T, L, L\_d and their fourth-moment estimates, so this is not a step of 6.1's proof. `no` correct.
- **Theorem C / 8.1 and Theorem D / 11.1**: their proofs end with the deterministic steps Lean checks for Theorem A, for arbitrary orthogonal H, row set and support: §8.2 "The strict bound |C| ≤ τ permits exact interpolation by reserve repair" (comparison τ+u on S, |C| ≤ τ off S: exactly `ApproxShape` with B = τ+u, then `conversion`, `success_of_cert`, `injective_of_gap`), "The exact kernel witness preserves the strict sign" (`strictFailure_of_kernel_witness`); §B.2 "Divide by a\_* and use support injectivity", "preserve this strict sign for the exact kernel vector". These are named steps in the needed generality. Under the rule both rows are `partial`. → N4. (This is a rule reading, not a finding about mathematics; if the owner regards shared generic final steps as not "steps of the result's proof", the `no` stands. I recommend `partial` because the same lemmas earn Theorem A its `partial`.)
- **eq:collision in Lemma 3.2**: not covered (above).
- **Mask/ lemmas in Lemma A.1**: only `sum_abs_crossed_le` (and `bracket_sq_le` for |R\_ac| ≤ P\_ac Q\_ca, in polynomial form) apply.

## 3. Correct cell for every row (derived from the map) vs. the two tables

| Row | README / paper cell | Correct cell under the rule | Verdict |
|---|---|---|---|
| Theorem A | partial: (3) ⇒ (1); (2) at constant Bernoulli rates from four inputs | same. (3) ⇒ (1) is proved in more generality (no (S)) for both sampling models; (1) ⇒ (2) only through the deterministic steps, conditionally, at constant Bernoulli rates; fixed counts, varying rates and the unconditional inputs are missing, so neither `yes, except` nor `yes, assuming` fits | CONFIRMED |
| Theorem B | partial: the variance step of the converses in (i) and (ii) | partial, but the step is checked only at fixed counts and at a **constant** Bernoulli rate; Theorem B's Bernoulli model allows rates with limit δ (§2 "independent Bernoulli masks with these limiting rates"). The fixed-count case is checked in full, so `partial` stands; the cell must carry the restriction (the bullet does, the cell does not). Ruling: stays `partial`, qualified | N6 |
| Corollary 10.1 | partial: its first sentence | partial: first sentence **and** the necessity half of the recovery criterion (Theorem A necessity applies to every orthogonal sequence; `dct_mul_transpose` makes the DCT-II one) | N5 (underclaim) |
| Lemma 3.3 | partial: polynomial forms of energy estimates | same. Ruling on "narrower case": the polynomial model is not a narrower case. `bracket_sum_toPoly`, `energy_toPoly`, `pderiv_toPoly`, `toPoly_outer`/`toPoly_unit`/`toPoly_symmetrize` and `badPart_toPoly` identify pairing, ⊙, e\_a, D\_a and 𝒫 on symmetric tensors, and the proof applies each estimate to symmetric tensors (unsymmetrized intermediates are symmetrized first; the paper notes symmetrization does not increase norms or deletion errors). Stays `partial` | CONFIRMED |
| Theorems C and D | no | partial (deterministic certificate and kernel-witness steps; see §2) | N4 (underclaim, rule reading) |
| Lemma 3.1 | no | no | CONFIRMED |
| Lemma 3.2 | no | partial (polynomial forms of (3) and of the product bound, used in its Deletion step) | N3 (underclaim) |
| Lemma 6.1 | no | no | CONFIRMED |
| Lemma A.1 | no | partial (`sum_abs_crossed_le` = §A.7 crossed-term bound) | N2 (underclaim) |
| Proposition 5.1 | no | no | CONFIRMED |

## 4. Per-claim table

Lean line numbers are in the named file under `lean/SamplingBP/`.

| ID | Claim (short, quoted) | Outcome | Evidence | Must-fix? |
|---|---|---|---|---|
| T1 | README/paper table, Theorem A: "partial: (3) ⇒ (1); statement (2) for Bernoulli sampling at constant rates, from four inputs that the paper derives from (1) and (S)" | CONFIRMED | Statements.lean 26–39; L4/Theorems.lean 20, 130; §3 above | no |
| T2 | Table, Theorem B: "partial: the variance step of the converses in (i) and (ii)" | IMPRECISE | Statements.lean 64–75: constant Bernoulli rate `p` only; Thm B / §2 allow rates with a limit | yes (N6) |
| T3 | Table, Cor. 10.1: "partial: its first sentence, the bounds (S) for the DCT-II" | UNDERCLAIM | `necessity_*` (Theorems.lean 17–55) hold for every `TransformSeq`; `dct_mul_transpose` (DCT/Bounds.lean 21) gives orthogonality; together: success above the curve for the DCT-II forces ‖Hσ‖∞ = o(√n), the "only if" of Cor. 10.1's second sentence | yes (N5) |
| T4 | Table, Lemma 3.3: "partial: polynomial forms of energy estimates used in its proof" | CONFIRMED | Mask/*; §3 ruling | no |
| T5 | Table, Theorems C and D: "no" | UNDERCLAIM (rule reading) | `conversion` (L4/Deterministic.lean 298), `success_of_cert` (135), `injective_of_gap` (167), `strictFailure_of_kernel_witness` (366) are the final steps named in §8.2 bullets and §B.2 | yes (N4) |
| T6 | Table, "Lemmas 3.1, 3.2, 6.1 and A.1; Proposition 5.1: no" | UNDERCLAIM for 3.2 and A.1; CONFIRMED for 3.1, 6.1, 5.1 | 3.2: Energy.lean 197–206, Tensor.lean 303, Product.lean 78 vs. proof of 3.2 ("by (3)", "changes the product by o(1) in star norm"); A.1: Crossed.lean `sum_abs_crossed_le` vs. §A.7 display | yes (N2, N3) |
| T7 | Every numbered result has a row | CONFIRMED | §1 | no |
| P2 | README: "Lean checks the necessity half of Theorem A" | CONFIRMED | Theorems.lean 17–55 | no |
| P3 | README: "the deterministic steps that turn the probabilistic inputs into its other conclusions" | OVERCLAIM | only statement (2) at constant Bernoulli rates (L4/Theorems.lean 20–21, 130–132); fixed counts and varying rates not reached | yes (N8) |
| P4 | README: "the variance identities behind the converses of Theorem B" | CONFIRMED | Variance.lean 50–100 | no |
| P5 | README: "the DCT-II entry bounds" | CONFIRMED | DCT/Bounds.lean 265 | no |
| P6 | README: "an energy calculus for the tensors of Section 3" | IMPRECISE | the calculus is on polynomials; tensors enter only through the dictionary; the bullet itself says "not restated for tensors" | no (C2) |
| P7 | README: "The rest of the paper is probability: limit laws for tensor evaluations, the random-matrix spectral bound of Section 5, the reserve repair of Section 6 and the threshold analysis of Sections 8, 11 and the appendices" | IMPRECISE | not all of the rest is probability: Lemma 3.1 is deterministic linear algebra; the first lines of (8), case (a), the Gram identity (10) and the leading-term bound (11) are deterministic; the properties of Δ (§2) and of d± (Thm 8.1) are real analysis. The list also omits §9 (regression and LASSO, Theorem B(ii)) and the Gaussian calibration of §7.2–7.3 | yes (N9) |
| P8 | README: "formalizing it was outside the budget for this release" | CONFIRMED (stated reason; nothing contradicts it) | — | no |
| P9 | README: "The formalization is in `lean/` (Lean 4 with Mathlib)" | CONFIRMED | Basic.lean 3 `public import Mathlib` | no |
| P10 | README: "The CI build compiles every file in it" | CONFIRMED (given CI facts) | all modules imported by SamplingBP.lean; `lean/` also holds `rounds/*.md`, so "every Lean file" is more exact | no (C5) |
| P11 | README: "contains no `sorry`" | CONFIRMED | given; `grep -rn sorry` finds none | no |
| P12 | README: "axiom report shows only `propext`, `Classical.choice` and `Quot.sound`" | CONFIRMED | given | no |
| A1 | "`necessity_fixedCount`, `necessity_bernoulli` and `necessity_bernoulli_rates` prove (3) ⇒ (1) for fixed counts and for Bernoulli sampling at constant rates or at rates tending to the limits" | CONFIRMED | Statements.lean 26–39; Diagram.lean 93–107 (`FixedCountSucceedsAboveCurve` over all admissible sizes, `BernoulliSucceedsAboveCurve`, `BernoulliRatesSucceedAboveCurve`) | no |
| A2 | "for every sequence of real orthogonal matrices; (S) is not assumed" | CONFIRMED | `TransformSeq` (Diagram.lean 22–37) has no `EntryBounds`; §7.4 "necessity without any entry bound" | no |
| A3 | "give the explicit failure of Section 7.4" | IMPRECISE | §7.4 takes any ρ > 1 − c²/4 and any Δ(ρ) < δ < 1, with probability → 1 − δ; Lean fixes ρ = 1 − c²/8, δ = (1+Δ(ρ))/2 and proves ≥ (1 − δ)/2: one explicit instance | no (C1) |
| A4 | "if a cosine c > 0 recurs, then at ρ = 1 − c²/8 …" | OVERCLAIM (quantifier) | Statements.lean 43–51: `¬ A.Diffuse → ∃ c, 0 < c ∧ c ≤ 1 ∧ (∃ᶠ j, HasRowCorr c j) ∧ …`. The declarations produce one recurring c (Assembly.lean 40–50 picks min(ε,1)); they do not state the bound for every recurring c, although `Obstruction.failure_fixed_eventually` (not in the audit file) would give it | yes (N1) |
| A5 | "ρ = 1 − c²/8 and δ = (1+Δ(ρ))/2, a pair above the curve" | CONFIRMED | `badRho`, `badDelta` (Statements.lean 20–23); `Delta (badRho c) < badDelta c`, both in (0,1) | no |
| A6 | "a feasible vector of strictly smaller ℓ1 norm exists with probability at least (1 − δ)/2 at all large orders carrying that cosine" | CONFIRMED | `StrictFailure` (BP.lean 35–36, every positive magnitude); `∀ᶠ j, HasRowCorr c j → (1 − badDelta c)/2 ≤ failureProb…`, for all admissible sizes / rates with these limits | no |
| A7 | "`sufficiency_of_inputs` proves success with probability tending to one above the curve, for Bernoulli sampling at constant rates, from three inputs" | CONFIRMED | L4/Theorems.lean 20–21: `WitnessAbove → GapInput → RepairInput → BernoulliSucceedsAboveCurve`; `Success` is for all positive magnitudes | no |
| A8 | Input attribution: "approximate dual witness (Sections 7.2–7.3), spectral gap on the support (Section 5), reserve repair of Lemma 6.1" | CONFIRMED | L4/Statements.lean docstrings 22, 29, 35, 43; §5 Prop. 5.1 → (51); Lemma 6.1 statement matches `RepairGood` order of quantifiers | no |
| A9 | "`failure_below_of_input` proves strict failure with probability tending to one below the curve from a fourth input, an approximate kernel witness (Section 7.3)" | CONFIRMED | L4/Theorems.lean 130–132; paper paragraph cites 7.2–7.3 for the same input | no (C3) |
| A10 | "The inputs are `WitnessAbove`, `GapInput`, `RepairInput` and `WitnessBelow` in `lean/SamplingBP/L4/Statements.lean`" | CONFIRMED | L4/Statements.lean 23, 30, 37, 44 | no |
| A11 | "Lean does not prove them, and it contains no example satisfying them" | CONFIRMED | grep: the four names occur only in their definitions and as hypotheses of the two L4 theorems; no `TransformSeq` value is constructed anywhere | no |
| A12 | "the paper proves them for diffuse sequences satisfying (S)" | CONFIRMED | §5, §6.1, §7.2–7.3; Gap and Repair need only the entry bound, the witnesses use diffuseness; earlier fidelity audit found the four definitions faithful | no |
| A13 | "Lean proves the deterministic steps between the inputs and the conclusions, including the dual-certificate criterion of Section 7.1 and the conversion of Section 6.4" | CONFIRMED | `success_of_cert`, `success_iff`, `strictFailure_iff`, `conversion`, `exists_interp_of_gap`, `injective_of_gap`, `union_bernoulli`, `sum_reserve_le_prob₂` (L4/Chain.lean) | no |
| A14 | "Not formalized: statement (2) at fixed counts or at varying Bernoulli rates, and the implication (2) ⇒ (3)" | CONFIRMED | no such declarations | no |
| A15 | Statement (2) "simultaneously for all positive magnitudes" is what Lean's events mean | CONFIRMED | `Success`, `StrictFailure` quantify over all admissible magnitudes (BP.lean 30–36); `success_iff`/`strictFailure_iff` show magnitude independence | no |
| B1 | "the statistic Σ\_{a∈R} v\_a² of Section 4.4, with v = U1/√n and R the sampled rows, tends in probability to the sampling fraction if and only if ‖U1‖∞/√n → 0" | CONFIRMED | `queryVec`, `diagStat` (Variance.lean 23–28); `DiagStatTendsTo*` (205–215) target p resp. δ; `Diffuse` uses `rowCorr` = (Hσ)\_a = (U1)\_a with U = `signedMatrix` | no |
| B2 | "for fixed counts and for Bernoulli sampling at a constant rate" | CONFIRMED | Statements.lean 64–75 | no |
| B3 | "for every real orthogonal U" | CONFIRMED (loose) | U = H diag(σ), σ arbitrary (σ ≡ 1 allowed); the statement is about sequences with n → ∞ | no (C7) |
| B4 | "The converse of (i) in Section 4.4 and the ridge converse of (ii) in Section 9 end with this step" | CONFIRMED | §4.4 "convergence in probability forces the variance to vanish, which is equivalent to max\_a\|v\_a\|→0"; §9.7 "forces m → δ … Section 4.4 then forces diffuseness" | no |
| B5 | "Lean does not prove that the statistic equals n⁻¹1ᵀP1, its rotated-projection limit, or the ridge risk identities" | CONFIRMED | no projection P, no Haar model, no risk in Lean | no |
| C1 | "`dct_entryBounds` proves (S) with K = √2 and L = 1 for the orthonormal DCT-II of every order" | CONFIRMED | `dct` (DCT/Basic.lean 19–22) = §10.1 (H\_0i = 1/√n; H\_ai = √(2/n) cos(πa(i+½)/n)); `EntryBounds` (Hypothesis.lean 20–25) = (S): \|U\_ai\| ≤ K/√n and ‖(B − J\_n)x‖² ≤ (L²/n)‖x‖² in both orientations, L = 1 ≥ 0; orthogonality separately in `dct_mul_transpose` | no |
| C2 | "`dct_entryBounds_signs` after any column sign changes" | CONFIRMED | DCT/Bounds.lean 271 | no |
| C3 | "The recovery, computation and regression conclusions of the corollary are not formalized" | WRONG (in part) | the necessity half of the recovery criterion follows at once from the Theorem A declarations (T3) | yes (N5) |
| L1 | "model a symmetric tensor of degree at most D as a polynomial" | CONFIRMED | Mask/Tensor.lean 70 `toPoly`, `IsSymmTensor` | no |
| L2 | "`bracket_sum_toPoly` proves that their pairing is the starred inner product of Section 3.1" | CONFIRMED | Tensor.lean 183–186: Σ\_{d≤D} d!·Σ\_f A\_d f·B\_d f, B symmetric | no |
| L3 | "the derivative energy identity of Section 3.1" | CONFIRMED | Energy.lean 197 `sum_energy_pderiv` (Σ\_α \|α\| α! p\_α²), Tensor.lean 303 | no |
| L4 | "the product bound" | CONFIRMED | Product.lean 78 `energy_mul_le` | no |
| L5 | "the bound on mixed derivatives with the maximum taken before the sum" | CONFIRMED | Derivative.lean 134 `sum_sup_energy_mixedDeriv_le` | no |
| L6 | "the Cauchy–Schwarz bound on the crossed Gram term" | CONFIRMED | Crossed.lean `crossed_gram_le` | no |
| L7 | "and collision cases (b) and (c2) of the proof of Lemma 3.3" | UNDERCLAIM | Collision.lean 54 `energy_badPart_X_mul_le` is the conclusion of case (c) (both (c1) and (c2)); 93, 110 `sum_energy_badPart_sites(_le)` are case (d); 103 is (b). (c1) and (d) are in neither list | yes (N7) |
| L8 | "The estimates are not restated for tensors" | CONFIRMED | no tensor-level restatements | no |
| L9 | "the first lines of the display of deterministic estimates in that proof … are not formalized" | CONFIRMED | only ingredients (`energy_creation_le`, `sum_energy_sum_smul`) | no |
| L10 | "collision cases (a1) and (a2) … are not formalized" | CONFIRMED | no product-collision lemma | no |
| L11 | "the Gram identity … not formalized" | CONFIRMED | identity (10) absent; the adjointness `bracket_X_mul` it rests on is formalized (not mentioned) | no (C4) |
| L12 | "the limit statements are not formalized" | CONFIRMED | — | no |
| L13 | Implicit: these steps count under the rule (not "a narrower case") | CONFIRMED | §3 ruling | no |
| Q1 | Paper: "a Lean 4 formalization with Mathlib (directory lean/)" | CONFIRMED | — | no |
| Q2 | Paper: "Its build compiles every file, contains no unproved statement, and every formal proof uses only Lean's standard axioms" | CONFIRMED | given CI facts | no |
| Q3 | Paper: "Table lists its coverage; the repository's README names the formal declarations" | CONFIRMED | README bullets name them | no |
| Q4 | Paper Table 2 cells | as T1–T6 (identical text, without "(see below)") | — | yes (N2–N6) |
| Q5 | Paper: "(3) ⇒ (1) is proved for fixed counts and for Bernoulli sampling, for every sequence of real orthogonal matrices, together with the explicit failure of Section 7.4" | CONFIRMED (see A3) | — | no (C1) |
| Q6 | Paper: "Statement (2), for Bernoulli sampling at constant rates, is derived from four inputs … which the paper derives from (1) and (S): … (Sections 7.2–7.3), … (Section 5) and the reserve repair of Lemma 6.1" | CONFIRMED | as A7–A12 | no |
| Q7 | Paper: "The formal proof checks the deterministic steps … including the dual-certificate criterion of Section 7.1 and the conversion of Section 6.4; the inputs themselves are not formalized, and no formal example satisfies them" | CONFIRMED | as A11, A13 | no |
| Q8 | Paper: Theorem B sentence | CONFIRMED | as B1–B4 | no |
| Q9 | Paper: "… collision cases (b) and (c2) are proved for polynomials" | UNDERCLAIM | as L7 | yes (N7) |
| Q10 | Paper: "The rest of the paper is probability, from limit laws for tensor evaluations to the threshold analysis" | IMPRECISE | as P7 | yes (N9) |
| Q11 | Paper: structure of the section vs. the rule (≤ 3 plain sentences under the table; each `partial` lands on text naming its steps) | IMPRECISE (format) | the paragraph under Table 2 has 7 sentences; the cells carry no "(see below)"; Corollary 10.1's cell has no corresponding text | yes (N10) |
| Q12 | Paper: Table 2 placement | IMPRECISE (layout) | in the PDF the table floats after the bibliography (pdftotext order: references begin before Table 2) | no (C6) |
| Q13 | Paper paragraph vs README | CONFIRMED (consistent), except the kernel-witness section (README "Section 7.3", paper "Sections 7.2–7.3") and the paper's silence on Corollary 10.1 | — | no (C3) |
| O1 | No other README sentence about Lean contradicts the section | CONFIRMED | only lines 63–79 mention Lean; line 81 concerns AI review of the proofs. Outside README: `ADMISSION.md` line 61 still says the Lean formalization "is developed on its `lean` branch" (now merged) | no (C8) |
| O2 | Removed lines of `git diff HEAD -- README.md paper/main.tex` | CONFIRMED | removed: the three old `no` rows and "No result depends on a numerical computation, and there is no Lean formalization."; the first clause is kept verbatim; `paper/main.tex` has additions only. Nothing else lost | no |
| O3 | Every declaration the prose names exists and is in `SamplingBPAudit.lean` | CONFIRMED | all theorems named are audited; the four inputs are `Prop` definitions | no |

## 5. Must-fix items and proposed wording

**N1 (A4, README Theorem A bullet; quantifier).** Replace
"`failure_fixedCount_of_not_diffuse` and `failure_bernoulli_of_not_diffuse` give the explicit failure of Section 7.4: if a cosine $c>0$ recurs, then at $\rho=1-c^2/8$ and $\delta=(1+\Delta(\rho))/2$, a pair above the curve, a feasible vector of strictly smaller $\ell_1$ norm exists with probability at least $(1-\delta)/2$ at all large orders carrying that cosine."
with
"`failure_fixedCount_of_not_diffuse` and `failure_bernoulli_of_not_diffuse` give an explicit instance of the failure of Section 7.4: if the sequence is not diffuse, they produce a cosine $c\in(0,1]$ that recurs infinitely often such that, at $\rho=1-c^2/8$ and $\delta=(1+\Delta(\rho))/2$, a pair above the curve, a feasible vector of strictly smaller $\ell_1$ norm exists with probability at least $(1-\delta)/2$ at all large orders carrying that cosine."
(This also settles C1 for the README.)

**N2 (Lemma A.1 row, both tables; underclaim).** Give Lemma A.1 its own row:
README: `| Lemma A.1 | yes | partial: the Cauchy–Schwarz bound on the crossed Gram term (see below) |`
paper: `Lemma~\ref{lem:channel} & yes & partial: the Cauchy--Schwarz bound on the crossed Gram term\\`
New README bullet: "- **Lemma A.1.** `sum_abs_crossed_le`, a real inequality, is the Cauchy–Schwarz bound on the crossed Gram term in Section A.7, with the base matrix $B$ in place of $U$. Nothing else in the proof of Lemma A.1 is formalized."

**N3 (Lemma 3.2 row, both tables; underclaim).** Give Lemma 3.2 its own row:
README: `| Lemma 3.2 | yes | partial: polynomial forms of the derivative energy identity and the product bound used in its proof (see below) |`
paper: `Lemma~\ref{lem:eval} & yes & partial: polynomial forms of the derivative energy identity and the product bound used in its proof\\`
New README bullet: "- **Lemma 3.2.** Its deletion step uses the derivative energy identity (3) and the product bound, which Lean proves for polynomials (`sum_energy_pderiv`, `sum_energy_pderiv_toPoly`, `energy_mul_le`; see Lemma 3.3). The collision bound (5), the replacement and pairing steps, and the statement are not formalized."
The remaining `no` row becomes: README `| Lemmas 3.1 and 6.1; Proposition 5.1 | yes | no |`; paper `Lemmas~\ref{lem:merge} and~\ref{lem:repair}; Proposition~\ref{prop:gap} & yes & no\\`.

**N4 (Theorems C and D row, both tables; underclaim under the rule).**
README: `| Theorems C and D (stated in full as Theorems 8.1 and 11.1) | yes | partial: the deterministic certificate and kernel-witness steps shared with Theorem A (see below) |`
paper: `Theorems~\ref{thm:C} and~\ref{thm:D} (Theorems~\ref{thm:onerow} and~\ref{thm:tworows}) & yes & partial: the deterministic certificate and kernel-witness steps shared with Theorem~\ref{thm:A}\\`
New README bullet: "- **Theorems C and D.** Their proofs end as that of Theorem A does, by turning an approximate witness into a dual certificate (Sections 8.2 and B.2, through reserve repair) or into a strict decrease. Lean checks these steps for every real orthogonal matrix, row set and support: `conversion`, `success_of_cert` and `injective_of_gap` (Sections 6.4 and 7.1) and `strictFailure_of_kernel_witness` (Section 7.3). Nothing specific to one or two exceptional rows is formalized."
If the owner reads the rule as excluding shared generic final steps, keep `no`; but then the same reading would weaken the Theorem A cell's second clause, so I recommend `partial`.

**N5 (Corollary 10.1 cell and bullet, both; underclaim / wrong sentence).**
README cell: `partial: its first sentence, the bounds (S) for the DCT-II, and the necessity half of its recovery criterion (see below)`; paper cell: `partial: its first sentence, the bounds~\eqref{eq:S} for the DCT-II, and the necessity half of its recovery criterion`.
README bullet, replace "The recovery, computation and regression conclusions of the corollary are not formalized." with: "`dct_mul_transpose` proves the DCT-II orthogonal, so `necessity_fixedCount`, `necessity_bernoulli` and `necessity_bernoulli_rates` apply to it: success above the curve forces $\|H\sigma\|_\infty=o(\sqrt n)$. Sufficiency, and the computation and regression conclusions, are not formalized."

**N6 (Theorem B cell, both tables).**
README: `partial: the variance step of the converses in (i) and (ii), at fixed counts and at constant Bernoulli rates (see below)`; paper: `partial: the variance step of the converses in (i) and (ii), at fixed counts and at constant Bernoulli rates`.

**N7 (collision cases; README Lemma 3.3 bullet and paper paragraph; underclaim).**
README: replace "and collision cases (b) and (c2) of the proof of Lemma 3.3" with "and collision cases (b), (c) and (d) of the proof of Lemma 3.3"; replace "collision cases (a1) and (a2)" with "collision case (a)".
Paper: replace "and collision cases (b) and (c2) are proved for polynomials" with "and collision cases (b), (c) and (d) are proved for polynomials".

**N8 (README paragraph, sentence 2; overclaim).** Replace "the deterministic steps that turn the probabilistic inputs into its other conclusions" with "the deterministic steps that turn four probabilistic inputs into its statement (2) for Bernoulli sampling at constant rates".

**N9 ("The rest of the paper is probability"; README and paper).**
README, replace the third sentence with: "The rest — the pairing lemma and the limit laws for tensor evaluations, the random-matrix spectral bound of Section 5, the reserve repair of Section 6, the Gaussian calibration of Section 7, the regression analysis of Section 9 and the threshold analysis of Sections 8, 11 and the appendices — is mostly probability and asymptotic analysis; formalizing it was outside the budget for this release."
Paper, replace the last sentence with: "The rest, from the pairing lemma and the limit laws for tensor evaluations to the regression and threshold analysis, is mostly probability and asymptotic analysis; formalizing it was outside the budget for this release."

**N10 (paper section format vs. the rule).** The paragraph under Table 2 has 7 sentences (rule: at most three), and the `partial` cells have no landing text for Corollary 10.1 (and, after N2–N4, for Lemmas 3.2, A.1 and Theorems C, D). Proposed structure: keep the opening paragraph; after the table, one paragraph of at most three sentences, for example "The formal proofs check the necessity half of Theorem A and the deterministic steps that turn four probabilistic inputs into its statement (2) for Bernoulli sampling at constant rates, the variance step behind the converses of Theorem B, the entry bounds of the DCT-II, and polynomial forms of the energy estimates of Section 3. The inputs are an approximate dual witness and an approximate kernel witness (Sections 7.2–7.3), a spectral gap on the support (Section 5) and the reserve repair of Lemma 6.1; the paper derives them from (1) and (S), and they are not formalized. The rest, … [N9 sentence]." Then put the per-result detail in an `itemize` list mirroring the README bullets, one item per `partial` row. If the owner exempts the paper from the three-sentence limit because it has no bullets, this item drops to cosmetic.

## 6. Cosmetic items

- **C1.** "the explicit failure of Section 7.4" (README, paper): Lean proves one explicit instance (ρ = 1 − c²/8, δ midpoint, bound (1 − δ)/2) of §7.4's range (ρ > 1 − c²/4, any δ, limit 1 − δ). Say "an explicit instance of the failure of Section 7.4" (done in N1 for the README; paper: "together with an explicit instance of the failure of Section~\ref{sec:converse}").
- **C2.** README paragraph "an energy calculus for the tensors of Section 3" → "polynomial forms of the tensor energy estimates of Section 3".
- **C3.** Kernel-witness attribution differs: README "(Section 7.3)", paper "(Sections 7.2–7.3)". Harmonize to "Sections 7.2–7.3" (the witness lemma of 7.2 is applied to the unmeasured pool).
- **C4.** Optional additions the README could name: the §7.1 derivative criterion and magnitude independence (`success_iff`, `strictFailure_iff`), adjointness (`bracket_X_mul`), the chain-rule display (`pderiv_update_eq_mixedDeriv`), and the exact value of the DCT second norm (`dct_sum_sq_transpose_eq_zero`, `dct_sum_sq_transpose_attained`).
- **C5.** "The CI build compiles every file in it" → "every Lean file in it" (`lean/` also holds `rounds/*.md` and the lakefile).
- **C6.** Table 2 floats after the bibliography in the PDF; consider `[!ht]`, `\FloatBarrier` or placing it in the section's text flow.
- **C7.** Theorem B bullet "for every real orthogonal $U$" → "for every sequence of real orthogonal matrices $U$".
- **C8.** Outside the reviewed text: the uncommitted `lean/lakefile.toml` version change (1.1.0 → 1.0.0) means the working tree differs from the CI-built 88815ec in metadata only; commit it with the prose or revert it. `ADMISSION.md` line 61 still says the formalization "is developed on its `lean` branch"; it is now merged into main.

## 7. Notes on the specific questions

- (3) ⇒ (1) without (S), for fixed counts and Bernoulli at constant and varying rates, for every sequence of real orthogonal matrices: yes (A1, A2). `IsOrthogonalMatrix` is `H Hᵀ = 1` for square H, i.e. orthogonal.
- Explicit failure: constants and event match (A5, A6); the README overstates the quantifier (N1); "explicit failure of Section 7.4" is an instance, not the section's statement (C1).
- "statement (2) … from four inputs": accurate, including both halves of (2) and "simultaneously for all positive magnitudes" (A15). Section attributions correct (A8, A9). "the paper derives them from (1) and (S)": fair; Gap and Repair need only the entry bound. "dual-certificate criterion of Section 7.1 and conversion of Section 6.4": accurate (A13).
- Theorem B: diagnostic correctly described; both converses end with this step (B4). Ruling: `partial` stays, qualified to fixed counts and constant Bernoulli rates (N6).
- Corollary 10.1: `dct` and `EntryBounds` match §10.1 and (S) exactly (C1); cell underclaims (N5).
- Lemma 3.3: each named estimate corresponds to a step of the proof; `bracket_sum_toPoly` is the starred inner product; the polynomial form is not a narrower case; `partial` stays. The collision list underclaims (N7).
- The "rest is probability" sentence is inaccurate and omits §9 (N9).
- README and paper agree with each other apart from C3 and the paper's silence on Corollary 10.1 (N10).

## 8. Summary

```
MUST-FIX: 10
COSMETIC: 8
COVERAGE: 70/70
VERDICT: FIXES-NEEDED
```

N1, N5 (bullet sentence), N8 and N9 make the prose say more or less than Lean proves; N2–N4, N5 (cell) and N6 are table cells that the owner's rule assigns differently; N7 is an underclaim in a list of named cases; N10 is format. No claim states that Lean proves something it does not, apart from N1 (quantifier), N6 (cell without the constant-rate qualifier) and N8 (scope of "its other conclusions").
