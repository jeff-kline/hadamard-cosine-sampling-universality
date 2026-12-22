# Lean prose check, round 3

Cold, read-only check of every sentence and table cell that describes the Lean formalization, in the README, the paper and the admission record. The current text was judged against the Lean source and the paper. The round 1 and round 2 reports were not relied on.

## Inputs

`shasum -a 256` at start:

```
fd3284a1342ff18824d362c99e1e61a2d195c10ae22ca29b4c90879fc0d48752  README.md
b059971d84ac8d6a4898450e9cb01a750db7ea2889b2ba3db32bd276ec7d8ac5  paper/main.tex
59d832eab638db0f0926c2b3540fd9804aeec12bf578c7278a671e81fbe32686  ADMISSION.md
```

- Diff read: `git diff HEAD -- README.md paper/main.tex ADMISSION.md`, with HEAD = e184e86. It has 53 insertions and 5 deletions. Every added and removed line was read.
- Lean source: `git diff 88815ec -- lean` shows only the `lakefile.toml` version string, so the checked source is the CI-built source.
- Label numbers come from `build/main.aux`. Printed text comes from `pdftotext paper/main.pdf`: the PDF (07:54) is newer than `main.tex` (07:53), its text matches the TeX, and it has no `??`.
- CI facts were taken as given (see the task). Checked independently:
  - `SamplingBP.lean` imports all 33 files under `lean/SamplingBP/`.
  - The only other Lean files in `lean/` are `SamplingBP.lean` and `SamplingBPAudit.lean`.
  - `grep -w` for `axiom|sorry|admit|native_decide|implemented_by|extern|opaque` in the source finds only two docstring words.
  - All 22 declarations named in the README appear in `SamplingBPAudit.lean` (163 `#print axioms` lines).

## Numbered results (from build/main.aux)

Theorems A, B, C and D. Lemmas 3.1, 3.2 and 3.3. Proposition 5.1. Lemma 6.1. Theorem 8.1 (= C in full). Corollary 10.1. Theorem 11.1 (= D in full). Lemma A.1. Remarks 3.4 and 4.1 are numbered remarks, not results; the pre-merge table also left them out. All 13 results have a row in both tables.

## Declaration map (what justifies each cell)

| Paper item | Lean declarations (file:line) | What is proved |
|---|---|---|
| Thm A (3)⇒(1) | `necessity_fixedCount`, `necessity_bernoulli`, `necessity_bernoulli_rates` (SamplingBP/Theorems.lean:17,35,54); statements SamplingBP/Statements.lean:26–40; hypotheses SamplingBP/Diagram.lean:93–108 | For every `TransformSeq` (orthogonal `H j`, signs `σ j`, `n j → ∞`, no (S)), success → 1 at every interior pair above Δ implies `Diffuse` (SamplingBP/Diagram.lean:49 = γ_n → 0). Covers fixed counts along all admissible sizes, constant Bernoulli rates, and Bernoulli rates tending to the limits. |
| Thm A failure instance (§7.4) | `failure_fixedCount_of_not_diffuse`, `failure_bernoulli_of_not_diffuse` (SamplingBP/Theorems.lean:60,71; SamplingBP/Statements.lean:43–62) | If not diffuse, there is c ∈ (0,1] that recurs infinitely often (`∃ᶠ HasRowCorr c`). At ρ = 1 − c²/8 and δ = (1+Δ(ρ))/2, with both interior and Δ(ρ) < δ, and for all sizes or rates tending to (δ, ρ), the strict-failure probability is eventually ≥ (1−δ)/2 at indices with `HasRowCorr c`. ρ = 1 − c²/8 > 1 − c²/4, so this is an instance of §7.4. |
| Thm A (2), Bernoulli constant rates | `sufficiency_of_inputs` (SamplingBP/L4/Theorems.lean:20); `failure_below_of_input` (SamplingBP/L4/Theorems.lean:130); inputs `WitnessAbove`, `GapInput`, `RepairInput`, `WitnessBelow` (SamplingBP/L4/Statements.lean:23,30,37,44) | Three inputs ⇒ `BernoulliSucceedsAboveCurve`. `WitnessBelow` ⇒ failure probability → 1 below Δ at fixed (δ, ρ). Diffuseness is not a hypothesis. No declaration proves or instantiates any input (grep). The proof calls `conversion`, `exists_interp_of_gap`, `success_of_cert`, `injective_of_gap` and `sum_reserve_le_prob₂` (SamplingBP/L4/Theorems.lean:97–117 region). |
| Deterministic steps (A, C, D) | `success_of_cert` (SamplingBP/L4/Deterministic.lean:135, §7.1), `injective_of_gap` (:167; the gap-to-injectivity sentence of §7.3), `exists_interp_of_gap` (:195), `conversion` (:298, §6.4, with interpolation and repair as hypotheses), `strictFailure_of_kernel_witness` (:366, the last sentence of §7.3's failure paragraph) | Stated for arbitrary `H`, `R`, `S` (orthogonality only where needed). They match the final steps of §8.3 (comparison τ+u on S, \|C\| ≤ τ off S, then repair; kernel witness shifted by a multiple of the omitted row) and §B.2 (repair, divide by a_*, injectivity; strict sign kept by the exact kernel vector). |
| Thm B variance step | `diagnostic_iff_diffuse_fixedCount`, `diagnostic_iff_diffuse_bernoulli` (SamplingBP/Theorems.lean:116,83); `queryVec`, `diagStat`, `DiagStatTendsTo*` (SamplingBP/Variance.lean:23,27,205,211) | For U = H diag σ (any orthogonal U), `diagStat` = Σ_{a∈R} v_a² → (sampling fraction) in probability ⇔ diffuse. Covers fixed counts with m/n → δ ∈ (0,1) and constant Bernoulli p ∈ (0,1). This is the last step of §4.4 and of the ridge converse in §9 ("Sharpness"). |
| Cor 10.1 | `dct_entryBounds` (SamplingBP/DCT/Bounds.lean:265), `dct_entryBounds_signs` (:271), `dct_mul_transpose` (:21); `EntryBounds` (SamplingBP/Hypothesis.lean:20) encodes both norms of (S) | (S) with K=√2, L=1 at every n, also after column sign changes; DCT-II orthogonal. There is no DCT-specific necessity theorem, but building a `TransformSeq` from `dct` takes one line. |
| Lemmas 3.2/3.3 dictionary | `bracket_sum_toPoly` (SamplingBP/Mask/Tensor.lean:183), `energy_toPoly` (:166), `toPoly_outer` (:218), `pderiv_toPoly` (:245), `badPart_toPoly` (:318) | Polynomial bracket = Σ_d d!⟨A_d,B_d⟩; ⊗ → product; D_a → ∂_a; 1−𝒫 → `badPart`. |
| (3) | `sum_energy_pderiv` (SamplingBP/Mask/Energy.lean:197), `sum_energy_pderiv_toPoly` (SamplingBP/Mask/Tensor.lean:303) | Σ_b E(∂_b p) = Σ_α \|α\| α! p_α². |
| Product bound | `energy_mul_le` (SamplingBP/Mask/Product.lean:78) | E(pq) ≤ 2^D E(p)E(q). |
| Parseval | `sum_energy_sum_smul` (SamplingBP/Mask/Product.lean:167) | Σ_x E(Σ_y W_xy p_y) = Σ_y E(p_y) when WᵀW = 1. |
| Mixed derivatives, max before sum | `pderiv_update_eq_mixedDeriv` (SamplingBP/Mask/Derivative.lean:52), `sum_sup_energy_mixedDeriv_le` (:134) | The chain rule D_bY_a = Σ_l(B_ab Y_b + Σ_c X_c B_ac ∂_bY_c), and Σ_b max_a E ≤ C M²(1+D²) Σ E(Y), given E(B) ≤ M². |
| Crossed Gram | `sum_abs_crossed_le` (SamplingBP/Mask/Crossed.lean:20), `crossed_gram_le` (:57) | Σ_i\|Σ_{a,b}U_ai U_bi E_ab\| ≤ √(Σr)√(Σm) when E_ab² ≤ r_ab m_a. This is the full chain of §3.2 "Crossed term" and of §A.7 (r = 𝖯², m_a = max_c 𝖰²_{ca}, U = B). |
| Collision (b),(c),(d) | `sum_energy_badPart_labels` (SamplingBP/Mask/Collision.lean:103), `energy_badPart_X_mul_le` (:54), `sum_energy_badPart_sites` (:93), `sum_energy_badPart_sites_le` (:110) | Polynomial forms of the bounds in cases (b), (c) and (d). |
| Not found anywhere in Lean | — | Lemma 3.1 (HS/operator merges); (5); collision (a); the Gram identity (10); (11); Prop 5.1; Lemma 6.1 as stated. `union_bernoulli` covers two masks, but Lemma 6.1 needs J ≈ (log n)^{1/3} batches, which is narrower than the proof needs, so it does not count. `exists_interp_of_gap` is an existence statement and does not give the linear L and L_d used in §6.2–6.3. |

## Per-claim table

README line numbers are for the current file. Paper line numbers are for `paper/main.tex`.

| ID | Claim (quoted, short) | Outcome | Evidence | Must-fix? |
|---|---|---|---|---|
| R-T1 | table rows cover all numbered results | CONFIRMED | 13/13 results from aux; README:63–73 | no |
| R-T2 | Thm A: "partial: the implication (3) ⇒ (1); statement (2) for Bernoulli sampling at constant rates, from four inputs that the paper derives from (1) and (S)" | CONFIRMED | Theorems.lean:17–58; L4/Theorems.lean:20,130; the inputs need no diffuseness in Lean; (2) at fixed counts is absent, so `partial` is right | no |
| R-T3 | Thm B: "the variance step of the converses in (i) and (ii), at fixed counts and at constant Bernoulli rates" | CONFIRMED | Theorems.lean:83,116; paper §4.4 l.446–450, §9 l.971–978 | no |
| R-T4 | C and D: "deterministic certificate and kernel-witness steps shared with Theorem A" | CONFIRMED | Deterministic.lean:135,167,298,366; §8.3 bullets l.810–815; §B.2 l.1398–1399 | no |
| R-T5 | Cor 10.1: "its first sentence, the bounds (S) for the DCT-II, and the necessity half of its recovery criterion" | CONFIRMED (wording, see K3) | Bounds.lean:21,265,271; the necessity follows by a one-line instantiation | no |
| R-T6 | Lemma 3.2: "polynomial forms of the derivative energy identity and the product bound used in its proof" | CONFIRMED | Energy.lean:197, Product.lean:78; §3.1 deletion step l.240–242 uses (3) and products | no |
| R-T7 | Lemma 3.3: "polynomial forms of energy estimates used in its proof" | CONFIRMED | Derivative.lean:134, Crossed.lean:57, Collision.lean:54,93,103 | no |
| R-T8 | Lemma A.1: "product bound and of Parseval for the base matrix, and the Cauchy–Schwarz bound on the crossed Gram term" | CONFIRMED | Product.lean:78,167; Crossed.lean:20; §A.4 Claim 1 l.1219; §A.7 l.1305–1310 | no |
| R-T9 | "Lemmas 3.1 and 6.1; Proposition 5.1 \| yes \| no" | CONFIRMED | No HS/operator-merge, walk-count or repair-iteration declarations. `union_bernoulli` (two masks) and `exists_interp_of_gap` (existence only) are narrower than §6 needs | no |
| R-P1 | "No result depends on a numerical computation." | CONFIRMED (not a Lean claim; unchanged) | — | no |
| R-P2 | "Lean checks the necessity half of Theorem A, the deterministic steps …, the variance step …, the DCT-II entry bounds and polynomial forms of the tensor energy estimates of Section 3." | CONFIRMED | as R-T2–T8 | no |
| R-P3 | "The rest (the pairing lemma …, the Haar comparison of Section 4, …, the reserve repair of Section 6, …) is mostly probability and asymptotic analysis; … outside the budget" | CONFIRMED | "mostly" covers the formalized §4.4, §6.4 and §7.1 steps named in R-P2 | no |
| R-W | who-checked sentence directly after the paragraph | CONFIRMED (format, see K1) | README:76 | no |
| R-F1 | "The formalization is in `lean/` (Lean 4 with Mathlib)." | CONFIRMED | lakefile.toml requires mathlib | no |
| R-F2 | "The CI build compiles every Lean file in it, contains no `sorry`, and its axiom report shows only `propext`, `Classical.choice` and `Quot.sound`." | CONFIRMED | 33/33 imported; .github/workflows strict grep; CI facts given | no |
| A1 | necessity decls "prove (3) ⇒ (1) for fixed counts and for Bernoulli sampling at constant rates or at rates tending to the limits, for every sequence of real orthogonal matrices; (S) is not assumed" | CONFIRMED | Statements.lean:26–40; Diagram.lean:22–34 (no (S) field) | no |
| A2 | failure decls: "a cosine c∈(0,1] that recurs infinitely often … ρ=1−c²/8 and δ=(1+Δ(ρ))/2, a pair above the curve … probability at least (1−δ)/2 at all large orders at which some row has absolute cosine at least c" | CONFIRMED | Statements.lean:20–62 | no |
| A3 | "`sufficiency_of_inputs` proves success with probability tending to one above the curve, for Bernoulli sampling at constant rates, from three inputs …: an approximate dual witness (Sections 7.2–7.3), a spectral gap on the support (Section 5) and the reserve repair of Lemma 6.1" | CONFIRMED | L4/Theorems.lean:20–21; L4/Statements.lean:23–42 | no |
| A4 | "`failure_below_of_input` proves strict failure with probability tending to one below the curve from a fourth input, an approximate kernel witness (Sections 7.2–7.3)" | CONFIRMED | L4/Theorems.lean:130–132; L4/Statements.lean:44 | no |
| A5 | "The inputs are `WitnessAbove`, `GapInput`, `RepairInput` and `WitnessBelow` in `lean/SamplingBP/L4/Statements.lean`." | CONFIRMED | L4/Statements.lean:23,30,37,44 (namespace `TransformSeq`) | no |
| A6 | "Lean does not prove them, and it contains no example satisfying them; the paper proves them for diffuse sequences satisfying (S)." | CONFIRMED | grep: used only as hypotheses; paper §5, Lemma 6.1, §7.2–7.3 | no |
| A7 | "Lean proves the deterministic steps between the inputs and the conclusions, including the dual-certificate criterion of Section 7.1 and the conversion of Section 6.4." | CONFIRMED | L4/Theorems.lean uses `conversion`, `success_of_cert`, `injective_of_gap`, `sum_reserve_le_prob₂`; failure uses `strictFailure_of_kernel_witness` | no |
| A8 | "Not formalized: statement (2) at fixed counts or at varying Bernoulli rates." | CONFIRMED | no fixed-count or varying-rate sufficiency/failure theorem | no |
| B1 | diagnostic decls prove "Σ_{a∈R} v_a² of Section 4.4, with v=U1/√n …, tends in probability to the sampling fraction iff ‖U1‖∞/√n→0, for fixed counts and for Bernoulli sampling at a constant rate, for every sequence of real orthogonal matrices U" | CONFIRMED | Statements.lean:64–73; Variance.lean:23–29,201–215 | no |
| B2 | "The converse of (i) in Section 4.4 and the ridge converse of (ii) in Section 9 end with this step." | CONFIRMED | l.450; l.973, l.978 | no |
| B3 | "Lean does not prove that the statistic equals n⁻¹1ᵀP1, its rotated-projection limit, or the ridge risk identities." | CONFIRMED | no such declarations | no |
| CD1 | "Their proofs end as that of Theorem A does … (Sections 8.3 and B.2)." | CONFIRMED | l.810–818; l.1398–1399 | no |
| CD2 | "Lean checks these steps for every real orthogonal matrix, row set and support: `conversion`, `success_of_cert` and `injective_of_gap` (Sections 6.4, 7.1 and 7.3) and `strictFailure_of_kernel_witness` (Section 7.3)." | CONFIRMED | Deterministic.lean:135,167,298,366. The Lean docstring tags `injective_of_gap` "§6.4", but §7.3 l.711 ("The base Gram gap … gives injectivity") is also correct | no |
| CD3 | "Nothing specific to one or two exceptional rows is formalized." | CONFIRMED | no such declarations | no |
| K1 | "`dct_entryBounds` proves (S) with K=√2 and L=1 for the orthonormal DCT-II of every order" | CONFIRMED | Bounds.lean:265; Hypothesis.lean:20 | no |
| K2 | "`dct_entryBounds_signs` after any column sign changes" | CONFIRMED | Bounds.lean:271 | no |
| K3 | "`dct_mul_transpose` proves the DCT-II orthogonal, so `necessity_*` apply to it: success above the curve forces ‖Hσ‖∞=o(√n)" | CONFIRMED | Bounds.lean:21 matches `IsOrthogonalMatrix` exactly; "apply to it" correctly says this is an inference | no |
| K4 | "Sufficiency, and the computation and regression conclusions, are not formalized." | CONFIRMED | — | no |
| L1 | Mask files "model a symmetric tensor of degree at most D as a polynomial, and `bracket_sum_toPoly` proves that their pairing is the starred inner product of Section 3.1" | CONFIRMED | Tensor.lean:183 | no |
| L2 | "On polynomials they prove the derivative energy identity of Section 3.1, the product bound, the bound on mixed derivatives with the maximum taken before the sum, the Cauchy–Schwarz bound on the crossed Gram term, and collision cases (b), (c) and (d) of the proof of Lemma 3.3." | CONFIRMED | Energy.lean:197; Product.lean:78; Derivative.lean:52,134; Crossed.lean:57; Collision.lean:54,93,103,110 | no |
| L3 | "The estimates are not restated for tensors, and the first lines of the display of deterministic estimates in that proof, collision case (a), the Gram identity, the leading-term bound (11) and the limit statements are not formalized." | CONFIRMED | eq:25a = (11); display = (8); nothing for (a) or (10) | no |
| M1 | Lemma 3.2: "Its deletion step uses the derivative energy identity (3) and the product bound, which Lean proves for polynomials (`sum_energy_pderiv`, `sum_energy_pderiv_toPoly`, `energy_mul_le`; see Lemma 3.3)." | CONFIRMED | eq:derivenergy = (3); l.240–242 | no |
| M2 | "The collision bound (5), the replacement and pairing steps, and the statement are not formalized." | CONFIRMED | eq:collision = (5) | no |
| N1 | "Appendix A uses the starred norm of Section 3.1 on labels (a,α), so the polynomial model of Lemma 3.3 applies." | CONFIRMED | §A.2 l.1155–1160; Mask files generic in a `Fintype` label type | no |
| N2 | "Claim 1 of Section A.4 uses the product bound and Parseval for the orthogonal base matrix B, which Lean proves for polynomials (`energy_mul_le`, `sum_energy_sum_smul`)." | CONFIRMED | l.1219; Product.lean:78,167 | no |
| N3 | "`sum_abs_crossed_le`, a real inequality, is the Cauchy–Schwarz bound on the crossed Gram term in Section A.7, with B in place of U." | CONFIRMED | Crossed.lean:20 with E=R, r=𝖯², m_a=max_c 𝖰²_{ca}; l.1305–1310 | no |
| N4 | "The rest of the proof, including the collision, reused-frequency and Gram estimates, is not formalized." | CONFIRMED | the §A.2 frequency deletion Π ≠ `badPart`; nothing for §A.5 or (A.12)–(A.15) | no |
| AD1 | ADMISSION: "developed on its `lean` branch and merged into `main` on 22 December 2026 in merge commit e184e86 (branch tip 88815ec)" | CONFIRMED | `git log`: e184e86 parents 95da614, 88815ec, 2026-12-22; `origin/lean` = 88815ec | no |
| P0a | "a Lean 4 formalization with Mathlib (directory lean/)" | CONFIRMED | — | no |
| P0b | "Its build compiles every Lean file in it, contains no unproved statement, and every formal proof uses only Lean's standard axioms." | CONFIRMED | as R-F2; no `axiom` declarations in the source | no |
| P0c | "Table 2 lists its coverage; the repository's README names the formal declarations." | CONFIRMED | aux tab:lean = 2; README:80–86 | no |
| PT1–PT8 | eight table cells (l.1522–1529) | CONFIRMED | same content as R-T2–T9; printed numbers match aux (8.1, 11.1, 10.1, 3.2, 3.3, A.1, 3.1, 6.1, 5.1) | no |
| PP1 | "The formal proofs check the necessity half of Theorem A, …, the entry bounds of the DCT-II and polynomial forms of the tensor energy estimates of Section 3." | CONFIRMED | as R-P2 | no |
| PP2 | "The inputs are an approximate dual witness and an approximate kernel witness (Sections 7.2–7.3), a spectral gap on the support (Section 5) and the reserve repair of Lemma 6.1; the paper derives them from (1) and (S), and they are not formalized." | CONFIRMED | as A3–A6 | no |
| PP3 | "The rest, from the pairing lemma … to the regression and threshold analysis, is mostly probability and asymptotic analysis; formalizing it was outside the budget" | CONFIRMED | — | no |
| PW | who-checked sentence between paragraph and itemize | IMPRECISE (format, see K2) | absent in this section; "Role of AI" (l.1545–1546) follows the itemize directly | no |
| PA-a | "(3)⇒(1) is proved for fixed counts and for Bernoulli … constant rates or … tending to the limits, for every sequence of real orthogonal matrices, without (S), together with an explicit instance of the failure of Section 7.4" | CONFIRMED | as A1, A2 | no |
| PA-b | "Statement (2) … is derived from the four inputs through the dual-certificate criterion of Section 7.1 and the conversion of Section 6.4; no formal example satisfies the inputs." | IMPRECISE (see K4) | "no formal example satisfies the inputs" can be read as saying the inputs are unsatisfiable; the README says "contains no example satisfying them" | no |
| PA-c | "Statement (2) at fixed counts or varying rates is not formalized." | CONFIRMED | as A8 | no |
| PB-a | statistic ⇔ diffuse, "for fixed counts and for Bernoulli sampling at a constant rate; the converses of (i) and (ii) end with this step" | CONFIRMED | as B1, B2 | no |
| PB-b | "Its identification with n⁻¹1ᵀP1, its rotated-projection limit and the ridge risk identities are not formalized." | CONFIRMED | as B3 | no |
| PCD-a | "Their proofs end … (Sections 8.3 and B.2); these steps are proved for every real orthogonal matrix, row set and support." | CONFIRMED | as CD1, CD2 | no |
| PCD-b | "Nothing specific to one or two exceptional rows is formalized." | CONFIRMED | — | no |
| PK-a | "(S) with K=√2 and L=1 … every order and after any column sign changes; with its orthogonality, also proved, the necessity results of Theorem A apply to it." | CONFIRMED | as K1–K3 | no |
| PK-b | "Sufficiency, and the computation and regression conclusions, are not formalized." | CONFIRMED | — | no |
| PL-a | "Symmetric tensors of bounded degree are modelled as polynomials, with a proof that the polynomial pairing is the starred inner product." | CONFIRMED | as L1 | no |
| PL-b | "(3) and the product bound, which the deletion step of Lemma 3.2 uses, and the mixed-derivative bound, the crossed Gram bound and collision cases (b), (c) and (d) … are proved for polynomials." | CONFIRMED | as L2, M1 | no |
| PL-c | "(5) and the replacement and pairing steps of Lemma 3.2, and the first lines of (8), collision case (a), the Gram identity, (11) and the limit statements in Lemma 3.3, are not formalized." | CONFIRMED | printed (3), (5), (8), (11) match aux | no |
| PN-a | "The product bound and Parseval for the base matrix used in Claim 1 of Section A.4 are proved for polynomials, and the Cauchy–Schwarz bound on the crossed Gram term in Section A.7 is proved as a real inequality." | CONFIRMED | as N2, N3 | no |
| PN-b | "The rest of its proof is not formalized." | CONFIRMED | as N4 | no |
| PC | caption "Coverage of the Lean formalization." | CONFIRMED | — | no |
| PF | float order in the PDF | IMPRECISE (see K5) | Table 2 (Lean) prints on p. 53, before Table 1 (notation), which floats to p. 56 | no |
| D1 | removed: old README rows that said every result was `no` | CONFIRMED removal | replaced by R-T2–T9 | no |
| D2 | removed: "and there is no Lean formalization" | CONFIRMED removal | replaced by R-P2–P3 | no |
| D3 | removed: ADMISSION "is developed on its `lean` branch" | CONFIRMED removal | replaced by AD1 | no |
| PDF | the printed Formal verification section matches the TeX | CONFIRMED | pdftotext p. 52–54; no `??` | no |

## Must-fix items

None. No sentence or cell overclaims or underclaims what Lean proves, and every number, name, section and declaration checked out.

## Cosmetic items (optional)

- **K1 (README format).** The two-sentence paragraph "The formalization is in `lean/` … `Quot.sound`." (quoted without its link; coordinator edit so the link check passes) sits between the who-checked sentence and the bullets. The standard reads: paragraph, then the who-checked sentence, then the bullets. Option: move those two sentences above the table, as the paper does with its opening paragraph.
- **K2 (paper format).** The Formal verification section has no who-checked sentence between the paragraph and the itemize. The adjacent "Role of AI" section supplies it, so a reader is not misled. Option: before `\begin{itemize}`, add "Process-separated AI reviews checked the paper's proofs; no independent human expert has examined them."
- **K3 (Corollary 10.1 cell, README and paper).** "its first sentence, the bounds (S) for the DCT-II, and the necessity half of its recovery criterion" reads as three items, but the first two are the same thing. Suggested: "partial: its first sentence (the bounds (S) for the DCT-II) and the necessity half of its recovery criterion".
- **K4 (paper, Theorem A item).** "no formal example satisfies the inputs" → "the formalization contains no example satisfying the inputs".
- **K5 (paper layout).** The notation table (Table 1) floats to p. 56, so Table 2 is printed first. Option: place the notation float with `[!ht]` or `\FloatBarrier` near Appendix A, or accept as is.

Not counted: Lean also proves facts that no numbered result needs: the exact value of ‖B−J_n‖ for the DCT-II (`dct_sum_sq_transpose_eq_zero`, `dct_sum_sq_transpose_attained`, §10.1 text) and sign invariance of (S) (§2). Leaving them out of the table follows the standard.

```
MUST-FIX: 0
COSMETIC: 5
COVERAGE: 77/77
VERDICT: CLEAN
```
