# Fidelity audit DML-01 — Hypothesis/DCT, Mask, L4 (statements only)

*Copied into the release repository on 22 December 2026 from the coordinator's working folder, unchanged below this note. Paths in it refer to that folder and to development checkouts of this repository (statement commit d9fc4cd, lane commit cd4afaa).*

Auditor: cold statement-fidelity pass (no build, no Python, no private/, rounds files read only after table).
Lean tree: hadamard-cosine-sampling-universality-lean-setup/lean @ cd4afaa (branch lean-setup merge of lean-mask).
Paper: hadamard-cosine-sampling-universality_release/paper/main.tex (+ main.pdf for printed numbers).

Printed equation numbers (from main.pdf): (3)=eq:derivenergy, (4)=eq:11, (5)=eq:collision, (6)=eq:21,
(7)=eq:22, (8)=eq:23, (9)=eq:24, (10)=eq:25, (11)=eq:25a, (15)=eq:41, (18)=eq:51. Remark 3.4 = rem:worked,
Lemma 6.1 = lem:repair, Corollary 10.1 = cor:dct.

STATUS: complete. Tables were written before reading lean/rounds/*; comparison appended in §4.

## 1. Hypothesis (S) and the DCT-II (Hypothesis.lean, DCT/*.lean; 30 declarations)

| ID (Lean name) | paper anchor | outcome | evidence | must-fix? |
|---|---|---|---|---|
| `EntryBounds U K L` | eq. (S), §2 | IMPRECISE | Entry bound `|U a i| ≤ K/√n` is exact. Operator bound is written as `∑_a (∑_i (U_ai²−1/n) x_i)² ≤ L²/n ∑ x_i²` (and the transposed form), i.e. `‖B−J_n‖_op ≤ |L|/√n`. `B_ai = U_ai²`, `J_n` entries `1/n`, rows = index `a` (measured rows): orientation matches; both orientations given and proved equivalent, so orientation is immaterial. Only difference: squaring makes a negative `L` act as `|L|` (paper's (S) with `L<0` is unsatisfiable, Lean's is not). All uses have `L ≥ 0` (`L=1` for DCT). n=0: vacuous (Fin 0), consistent. Orthogonality of `U` is not part of the predicate (paper assumes it separately) — fine. | cosmetic (could add `0 ≤ L` or write `L/√n` with the op norm) |
| `sum_sq_transpose_le` | standard `‖Cᵀ‖=‖C‖` | CONFIRMED | Hypothesis `0 ≤ c` present; true for rectangular index types. | no |
| `entryBounds_iff_forward` | (S) | CONFIRMED | Redundancy of the transposed clause. | no |
| `entryBounds_iff_transpose` | (S) | CONFIRMED | Same. | no |
| `EntryBounds.mul_diagonal_signs` | §2 "Column sign changes preserve both bounds" | CONFIRMED | `U * diagonal σ` = column scaling by ±1; `σ i² = 1`. | no |
| `dct n` | §10.1 display | CONFIRMED | `H 0 i = 1/√n`, `H a i = √(2/n) cos(π a (i+1/2)/n)`, rows `a`, columns `i`, indices from 0. The `1/2` elaborates in ℝ (binop tree with `π`); independently confirmed by `dct_mul_transpose` and `cosSum_two_mul`, both false for integer `1/2=0`. Orthonormal DCT-II. | no |
| `dct_of_eq_zero`, `dct_of_ne_zero` | §10.1 | CONFIRMED | unfolding lemmas | no |
| `abs_dct_le` | (S) first bound, `K=√2` | CONFIRMED | `|dct n a i| ≤ √2/√n`, all n (n=0 vacuous). | no |
| `dct_sq_sub_of_eq_zero` | §10.1 "row zero of B−J_n vanishes" | CONFIRMED | | no |
| `dct_sq_sub_of_ne_zero` | §10.1 "other entries n⁻¹cos(2πa(i+1/2)/n)" | CONFIRMED | exact match | no |
| `cosSum`, `cosSum_zero`, `cosSum_natCast` | §10.1 cosine sums | CONFIRMED | | no |
| `cosSum_eq_zero` | §10.1 "vanish for 1 ≤ l < 2n" | CONFIRMED | stated for `0<|l|<2n`, symmetric extension; n=0 vacuous. | no |
| `cosSum_two_mul` | §10.1 "at the alias frequency … −1" | CONFIRMED | `cosSum n (2n) = −n`. Paper's "alias frequency n" is in units of `a+c` (frequency `2a+2c = 2n`); Lean's unit is the cosSum frequency. | cosmetic wording only |
| `cosSum_add_two_mul` | (aliasing) | CONFIRMED | `cos(θ+π+2πi) = −cos θ`. | no |
| `sum_cos_mul_cos` | §10.1 product-to-sum | CONFIRMED | | no |
| `dct_mul_transpose` | §10.1 "orthogonality" | CONFIRMED | `H Hᵀ = 1` all n. | no |
| `dct_gram_of_eq_zero` | §10.1 | CONFIRMED | row/col 0 of the Gram vanish | no |
| `dct_gram` | §10.1 display `[(B−J)(B−J)ᵀ]_{ac} = (1_{a=c} − 1_{a+c=n})/(2n)` | CONFIRMED | exact match, `a,c ≠ 0` | no |
| `reflect`, `val_reflect`, `reflect_involutive` | §10.1 permutation `a ↦ n−a` | CONFIRMED | fixes 0, as in paper ("on nonzero indices") | no |
| `dct_sum_sq_transpose_eq` | §10.1 `(I−R)/(2n)` on nonzero indices | CONFIRMED | quadratic form `∑(y_a² − y_a y_{Ra})/(2n)`, `y` = x with index 0 removed; fixed point `a=n/2` contributes 0, as in paper. | no |
| `dct_sum_sq_transpose_le` | `‖B−J_n‖_op ≤ 1/√n` | CONFIRMED | transposed orientation; same op norm. | no |
| `dct_sum_sq_transpose_eq_zero` | "zero for n=1,2" | CONFIRMED | `n ≤ 2` (n=0 included, vacuous). | no |
| `dct_sum_sq_transpose_attained` | "exactly 1/√n for n≥3" | CONFIRMED | witness `e_1 − e_{n−1}` (distinct iff n≥3). Together with `_le` this gives the exact value of `‖(B−J)ᵀ‖_op`; exactness in the forward orientation follows from `‖M‖=‖Mᵀ‖` but is not separately stated. | cosmetic |
| `dct_entryBounds` | Cor. 10.1 first sentence | CONFIRMED | `EntryBounds (dct n) (√2) 1` at every `n`. | no |
| `dct_entryBounds_signs` | Cor. 10.1 "signed coordinates `U = H diag(σ)`" | CONFIRMED | | no |
| (no Lean decl) | Cor. 10.1 remainder (BP diagram iff `‖Hσ‖_∞ = o(√n)`, Bernoulli, LASSO) ; §2 "Hadamard: K=1, L=0" | GAP | Only the (S) part of Cor. 10.1 is formalized. Not claimed otherwise in these files. | no (scope) |

Answer to Q1: `EntryBounds` is (S) exactly up to `L ↦ |L|`; both norms, normalization `K/√n`, `L/√n`, `J_n = 11ᵀ/n`; orientation correct (and irrelevant). `dct n` is the orthonormal DCT-II. The exactness claim (0 for n≤2, exactly `1/√n` for n≥3) is fully covered in the transposed orientation.

## 2. The reused-mask energy calculus (Mask/*.lean; 87 declarations)

Dictionary check (done by hand, then matched against the proved Lean statements). For a symmetric degree-`d`
tensor `A` with multiplicity class `α` (|α| = d), `toPoly A` has coefficient `p_α = (d!/α!) A_α`. Hence
`energy (toPoly A) = ∑_α α! p_α² = ∑_α (d!)²/α! · A_α² = d! · ∑_{ordered f} A_f² = d!‖A_d‖²`, the paper's
starred norm. The multiplicity factor `α!` in `bracket` is exactly what turns the polynomial coefficient
pairing into `d!⟨A,B⟩` on ordered slots; on squarefree monomials `α! = 1`, matching `E I(A)I(B) = ⟨PA,PB⟩_*`
for multilinear evaluations. `⊙ = Sym(⊗)` ↦ polynomial product (`toPoly_outer` + `toPoly_symmetrize`),
`e_a` ↦ `X a`, `D_a` (= d × slice) ↦ `∂_a` (`pderiv_toPoly`), `e_a⊙` adjoint to `D_a` ↦ `bracket_X_mul`,
`1−P` ↦ `badPart`. Spot values: `energy(X_i²)=2 = 2!·1`, `energy(X_iX_j)=1 = 2!·(¼+¼)`, `∑_b energy(∂_b X_i²) = 4 = d·d!‖A‖²`. All consistent.

| ID (Lean name) | paper anchor | outcome | evidence | must-fix? |
|---|---|---|---|---|
| `fact`, `bracket`, `energy` | §3.1 `⟨A,B⟩_* = ∑_d d!⟨A_d,B_d⟩` | CONFIRMED | Defined on polynomials as `∑_α α! p_α q_α`; equal to the starred product via `bracket_toPoly`/`energy_toPoly`/`bracket_sum_toPoly` (symmetric `B`). Energy.lean's docstring says "no link claimed here" — the link is supplied in Tensor.lean. | no |
| Energy algebra: `coeff_X_mul_pderiv`, `fact_pos`, `fact_zero`, `fact_single`, `fact_single_add`, `bracket_eq_sum`, `bracket_eq_sum_of_left`, `bracket_comm`, `bracket_add_left/right`, `bracket_smul_left/right`, `bracket_zero_left/right`, `bracket_sum_left`, `energy_eq_sum`, `energy_nonneg`, `energy_zero`, `energy_eq_zero_iff`, `bracket_sq_le` (21) | inner-product axioms, Cauchy–Schwarz | CONFIRMED | standard; no hidden hypotheses | no |
| `bracket_X_mul` | §3.1 "`D_a` … is adjoint to `e_a⊙`" | CONFIRMED | `[X_b p, q] = [p, ∂_b q]` | no |
| `energy_pderiv`, `sum_energy_pderiv` | (3) `∑_a‖D_aA‖²_* = ∑_d d·d!‖A_d‖²` | CONFIRMED | inhomogeneous polynomial form `∑_α |α| α! p_α²`, which is (3) under the dictionary | no |
| `sum_energy_pderiv_le` | consequence of (3) | CONFIRMED | `≤ D·energy` for degree ≤ D | no |
| `energy_creation_le` | (8) line 1 ingredient: "site output squared norm ≤ C ∑_a U_ai²‖Y_a‖²_*" | CONFIRMED | `E(∑_c X_c V_c) ≤ D ∑_c E(V_c)`, constant D only (independent of label count); tight at `V_c = X_c`. | no |
| `totalDegree_pderiv_le`, `one_le_totalDegree_of_pderiv_ne_zero`, `sum_antidiagonal_fact_div` | helpers | CONFIRMED | | no |
| `energy_mul_le` | §3.1 "product norm bounds lose only constants depending on the degrees" | CONFIRMED | `E(pq) ≤ 2^D E(p)E(q)` for `deg p + deg q ≤ D` | no |
| `energy_sum_le`, `energy_add_le`, `bracket_sum_right` | helpers | CONFIRMED | | no |
| `sum_energy_sum_smul` | (8) line 1 "Orthogonality gives the total energy"; (9)(b) Parseval | CONFIRMED | `Wᵀ W = 1` ⇒ `∑_x E(∑_y W_xy p_y) = ∑_y E(p_y)` | no |
| `pderiv_aeval_eq_sum` | chain rule | CONFIRMED | | no |
| `mixedDeriv` | §3.2 "reused-label estimate" display `D_bY_a^j = ∑_{l<j}(B^{jl}_{ab}⊙Y^l_b + ∑_c B^{jl}_{ac}⊙e_c⊙D_bY^l_c)` | CONFIRMED | `∑_l (B l a b · Y l b + ∑_c X_c · (B l a c · ∂_b Y l c))` — term-for-term under the dictionary; `ι` indexes the earlier times. | no |
| `pderiv_update_eq_mixedDeriv` | same display + `B^{jl}_{ac} = ∑_i U_ai U_ci G_i^{jl}`, `T_i^l = ∑_a U_ai e_a⊙Y_a^l` | CONFIRMED | `∂_b ∑_i U_ai F_i(T_{·i}) = mixedDeriv` with `B l a c = ∑_i U_ai U_ci (∂_l f_i)(T)` — the formal chain rule of the paper. | no |
| `energy_mixedDeriv_le` | "squared norm … ≤ Cε²∑_c‖D_bY_c^l‖²_* … first term Cε²‖Y_b^l‖²_*; uniform in a before summing over b" | CONFIRMED | Hypothesis `energy(B l a c) ≤ M²` for all `l,a,c` (paper: `‖B^{jl}_{ac}‖_* ≤ Cε`); constant `2·|ι|·2^D·M²` depends only on list size, degree, M — not on n. | no |
| `sum_sup_energy_mixedDeriv_le` | (8) last line `∑_b max_a ‖D_bY_a^j‖²_* ≤ Cnε²` | CONFIRMED (conditional) | `∑_b sup'_a E(mixedDeriv a b) ≤ C(1+D²) ∑_l∑_c E(Y l c)`: max over `a` inside, sum over `b` outside — the paper's order. Uses (3) once, no recursion on maxima, as the paper says. Feeding `M² = Cε²` and `∑_c‖Y_c^l‖² ≤ Cn` gives (8) last line; those two inputs are not formalized (see GAP rows). | no |
| `badPart`, `coeff_badPart`, `energy_badPart`, `badPart_sum_smul` | §3.1 `P` erases repeated labels; `1−P` | CONFIRMED | keeps non-squarefree monomials; linear | no |
| `energy_badPart_X_mul_le` | (9)(c): `‖Δ(e_a⊗Y_a)‖²_* ≤ C(‖ΔY_a‖²_* + ‖D_aY_a‖²_*)`, (c2) factor `d+1` | CONFIRMED | `E(Bad(X_a Y)) ≤ (D+1)(E(Bad Y) + E(∂_a Y))`. Paper's (c2) constant recomputed: `(d+1)!·d‖slice‖² = (d+1)·‖D_aY_d‖²_*` ✓. Lean uses the symmetrized product (paper: symmetrization does not increase deletion error). Tight at `Y = X_a`. | no |
| `sum_energy_badPart_sites` | (9)(d) | CONFIRMED | equality via row orthonormality `UUᵀ=1` (paper proves an inequality via unit rows + first-leg orthogonality; Lean's equality is stronger and true) | no |
| `sum_energy_badPart_labels` | (9)(b) `∑_a‖ΔY_a‖² = ∑_i‖ΔF_i‖²` | CONFIRMED | | no |
| `sum_energy_badPart_sites_le` | (9)(c)+(d) combined | CONFIRMED | `∑_i E(Bad T_i) ≤ (D+1)∑_a(E(Bad Y_a) + E(∂_a Y_a))` = paper's (d) display (times n) | no |
| `sum_abs_crossed_le` | crossed-term display, first inequality (Cauchy–Schwarz over sites + row orthogonality) | CONFIRMED | abstract form with `E_ab² ≤ r_ab m_a` | no |
| `crossed_gram_le` | crossed-term display `n⁻¹∑_i|∑_{a,b}U_aiU_biE_ab| ≤ n⁻¹(∑_{a,b}‖D_bY^j_a‖²)^{1/2}(∑_a max_b‖D_aY^l_b‖²)^{1/2}` | CONFIRMED | With `A a b = D_bY_a^j`, `C b a = D_aY_b^l`: right side `√(∑_{a,b}E(A a b))·√(∑_a sup'_b E(C b a))` — max over `b` inside, sum over `a` outside, exactly the paper's; the `n⁻¹` is on both sides. The middle expression `n⁻¹∑_a(∑_bE_ab²)^{1/2}` is used in the proof, not stated. Final `≤ Cε` needs (8), not formalized. | no |
| `tupleCount`, `IsSymmTensor`, `tupleCount_comp/cons/append/apply`, `exists_perm_of_tupleCount_eq`, `sum_tupleCount`, `toPoly`, `toPoly_eq_sum_prod`, `coeff_toPoly`, `fact_mul_coeff_sum_X_pow`, `card_tupleCount_mul_fact`, `fact_mul_coeff_toPoly` (14) | polynomial/tensor dictionary | CONFIRMED | `fact_mul_coeff_toPoly`: `α!(p_A)_α = d!A_α` — the multiplicity identity behind the `d!` normalization | no |
| `bracket_toPoly`, `energy_toPoly`, `bracket_toPoly_of_ne`, `bracket_sum_toPoly` | §3.1 starred product, `d!` normalization, degrees orthogonal | CONFIRMED | `energy (toPoly A) = d!·∑_f A f²` for symmetric `A` | no |
| `toPoly_comp_perm`, `toPoly_symmetrize`, `toPoly_outer`, `toPoly_unit` | `A⊙B = Sym(A⊗B)` (averaging), `e_a` | CONFIRMED | | no |
| `pderiv_toPoly` | "`D_a` of a degree-d tensor takes d times the slice" | CONFIRMED | degree `d+1` ↦ `(d+1)·A(cons a ·)` | no |
| `sum_energy_pderiv_toPoly` | (3), one degree | CONFIRMED | docstring's "Display (3)" matches the printed number | no |
| `badPart_toPoly` | `1−P` on tensors | CONFIRMED | entries with non-injective label tuple | no |
| Tests: `bracket_monomial_left`, `energy_monomial`, `energy_X_sq`, `energy_X`, `energy_X_mul_X`, `sum_energy_pderiv_X_sq`, `energy_one`, `energy_X_add_X` (8) | sanity values | CONFIRMED | values agree with `d!‖A‖²` (checked by hand above) | no |
| Tests2: `badPart_X_sq_energy`, `badPart_X_mul_X` | collision sanity | CONFIRMED | | no |
| Tests2: `crossed_two_index_energies` | §3.2 "This is where estimating only `D_aY_a` would be insufficient" | CONFIRMED | diagonal energies 0, column maxima sum 2 — a correct illustration | no |
| (no Lean decl) | `E I(A)I(B) = ⟨PA,PB⟩_*`; Lemma 3.1 (pairing merges); Lemma 3.2 and (4); (5) collision display; (6)/(7) Lemma 3.3 | GAP | probabilistic/contraction layer not formalized | no (scope; must not be claimed) |
| (no Lean decl) | (8) lines 1–3: `sup_i(‖T_i‖_*+‖F_i‖_*) ≤ C`, `max_a‖Y_a‖_* ≤ C√nε`, synthesis norm `≤ C√nε`, proper cuts / degree-one coefficients `≤ Cε`; the bound `‖B^{jl}_{ac}‖_* ≤ Cε` | GAP | only the Parseval identity and the creation bound (ingredients) are present | no (scope) |
| (no Lean decl) | (9)(a): (a1)/(a2) and `‖ΔF_i^j‖² ≤ C(ε² + ∑_l‖ΔT_i^l‖²)`; the induction closing (9) | GAP | (b),(c),(d) covered; (a) and the induction are not | no (scope) |
| (no Lean decl) | Remark 3.4 (worked case `F_i² = T_i¹⊙T_i¹`) | GAP | `badPart_X_sq_energy` is a toy relative, not the remark's computation (no `U`, `Y`, `ε`) | no |
| (no Lean decl) | (10) exact Gram identity `⟨T_i^j,T_i^l⟩_* = ∑_a B_ai⟨Y_a^j,Y_a^l⟩_* + ∑_{a,b}U_aiU_biE_ab` | GAP | not stated; `crossed_gram_le` bounds the second term for arbitrary `A,C` but the identity linking it to `T` is absent | no (scope), but it is the natural next statement |
| (no Lean decl) | (11) leading term `‖Bᵀy − ȳ1‖_{2,n} ≤ (L/n)‖y‖₂ ≤ CLε` | GAP | the only place (S)'s second norm enters; `EntryBounds` is not used anywhere in Mask/ | no (scope) |
| (no Lean decl) | two-site cross Gram `≤ Cn²ε²` | GAP | | no |

Answer to Q2: `energy`/`bracket` are the paper's starred norm/inner product (α! multiplicity factor ↔ d! on
ordered slots, proved in `energy_toPoly`/`bracket_toPoly`). Creation, product, mixed-derivative, crossed-Gram
and collision statements match the paper's displays, with the max/sum order right (`∑_b max_a` for (8) last
line; `∑_a max_b` for the crossed term), and every constant depends only on D, the list size `|ι|`, and the
assumed bound M — never on n. Covered: (3) fully; (8) last line conditionally on `‖B‖_* ≤ M` (and the
total-energy input); the reused-label display; (9)(b),(c),(d); the crossed-term display (first and second
inequalities). Not covered: (4), (5), (6), (7), (8) lines 1–3, (9)(a) and its induction, (10) identity,
(11), Remark 3.4, the two-site bound, Lemmas 3.1–3.3.

## 3. Conditional sufficiency interface (L4/*.lean; 27 declarations)

Coordinate convention. Lean keeps `H` and the signs `σ` separate (target `σ_i a_i` on `S`); the paper works
with `U = H diag(σ)` and a positive target. The map `v ↦ σ∘v` carries every paper object to the Lean one:
`rowSpan(U,R) = σ∘rowSpan(H,R)`; certificate `w_U = 1` on `S` ↔ `w_H = σ` on `S`; comparison `g_U = B` on `S`
↔ `g_H = Bσ` on `S`; `D_S(h_U) = derivD σ S (σ∘h_U)`; `‖SQ_US‖ = ‖SQ_HS‖` since `S` commutes with `diag σ`.
Euclidean norms and sup norms are invariant. So stating everything for `H` is faithful.

| ID (Lean name) | paper anchor | outcome | evidence | must-fix? |
|---|---|---|---|---|
| `rowSpan H R` | §6.1 "row space", §7.1 "measured span" | CONFIRMED | span of rows `H a`, `a ∈ R` | no |
| `IsCert H σ R S t w` | §7.1 certificate: row vector = one on S (U-coords), modulus ≤ 1−t elsewhere | CONFIRMED | `w ∈ rowSpan`, `w = σ` on S, `|w| ≤ 1−t` off S; `t>0` imposed where used (`success_of_cert`) | no |
| `GapOn H R S c` | (18) `‖SQS‖ ≤ 1−c`, `Q = I − HᵀRH` | CONFIRMED | `SQS ⪰ 0` and `⟨x,SQSx⟩ = ‖(I−R)HSx‖² = ∑_{a∉R}(Hx)_a²`, so `‖SQS‖ ≤ 1−c` ⇔ `∀x` supported on S, `∑_{a∈Rᶜ}(Hx)_a² ≤ (1−c)‖x‖²` — exactly the Lean form. Degenerate: S=∅ true; c≤0 true (orthogonality); c>0 forces measured rows injective on S. | no |
| `ApproxShape σ S B τ η w` | §7.3 `g_B = sB + (1−s)clip_τ(Z)`; §7.2 "distance in ‖·‖_n below tolerance" | CONFIRMED | `∃g`, `g = Bσ` on S, `|g| ≤ τ` off S, `‖w−g‖₂² ≤ η²n` (= `‖w−g‖_n ≤ η`). Shape of `g_B` is exact for every realization of `z^j`. τ=0 and B≤τ are allowed by the definition but excluded where it is used (`WitnessAbove` has `0<τ<B`). | no |
| `RepairGood H R₀ S β v₀ t ε` | Lemma 6.1 conclusion | CONFIRMED | `∀ r` (vanishing on S, `‖r‖² ≤ nv₀`) **then** `P_{Rr∼Bern(β)}(∃u ∈ rowSpan(R₀∪Rr), u|_S = 0, ‖r−u‖_∞ ≤ t) ≥ 1−ε`. This is the paper's order ("for any fixed r … with conditional probability at least 1−ε over the reserve"), not the strictly stronger swapped order that §6.5 refutes with the Walsh coset example. `r` may depend on `R₀,S,σ` — allowed by the paper. | no |
| `WitnessAbove` | §7.2–7.3 (above d) | CONFIRMED | `∀ρ∈(0,1) ∃τ>0 ∀λ∈(Δ(ρ),1) ∃B>τ ∀η>0 ∀ε>0`, eventually `P_{R₀∼Bern(λ),S∼Bern(ρ)}(∃w ∈ rowSpan R₀, ApproxShape σ S B τ η w) ≥ 1−ε`. Matches: τ is the minimizer of (1) (depends on ρ only); B solves `ρ(B²−τ²) = a²/(1−λ) − a`, positive iff `λ > 1−a = Δ`, so `B>τ` exactly on `λ∈(Δ,1)`; base rows are the *measured* rows at rate λ; quantifier order ε → η → fixed time → n is the paper's ("First choose … tolerance …, then the required normalized error, and then the fixed time"). Not trivially satisfiable: `w=0` fails since `‖g‖² ≥ B²|S| ≈ B²ρn`. Scale-invariant in (τ,B,η), so `∃τ` is no loophole. This is the input that carries diffuseness: it must fail for non-diffuse sequences, else the theorem would contradict the converse of §7.4 (GapInput and RepairInput hold under the entry bound alone). | no |
| `GapInput` | Prop. 5.1 (`prop:gap`, (15)) applied as in (18) | CONFIRMED | `∀ 0<ρ<λ<1 ∃c>0 ∀ε>0`, eventually `P(GapOn H R₀ S c) ≥ 1−ε`. Paper: `E = I−R` Bernoulli(p=1−λ), `F = S` Bernoulli(q=ρ), `p+q<1 ⇔ ρ<λ`, `c = (1−r_+)/2 > 0`, failure `O(n^{-L})`. True consequence under the entry bound. | no |
| `RepairInput` | Lemma 6.1 (`lem:repair`) | CONFIRMED | `∀ 0<ρ<λ<1, β∈(0,1), t>0, ε>0 ∃v₀>0`, eventually `P_{R₀,S}(RepairGood … β v₀ t ε) ≥ 1−ε`. Paper: v₀ independent of n, outer events of probability → 1; using the same ε for the outer probability is a weakening, so the input is implied by Lemma 6.1. Hypotheses `0<ρ<b<1`, `β>0` match. | no |
| `WitnessBelow` | §7.3 (below d), §7.2 witness in the unmeasured pool | CONFIRMED | `∀ρ∈(0,1) ∀δ∈(0,Δ(ρ)) ∃κ>0 ∀η>0 ∀ε>0`, eventually `P_{R∼Bern(δ),S∼Bern(ρ)}(∃h ∈ rowSpan(Rᶜ) ∃g, derivD σ S g ≤ −κn ∧ ‖h−g‖² ≤ η²n) ≥ 1−ε`. Paper: pool = unmeasured rows at rate `1−δ` (`Rᶜ`), comparison `h_B` with limiting normalized derivative `−ρ(B−τ) < 0` (so κ = ρ(B−τ)/2 works w.h.p.), witness within η in `‖·‖_n`. True consequence. Note: by D5 with η=κ/2 it implies strict failure directly, so `failure_below_of_input` is a thin wrapper; but it is quantitatively stronger than the conclusion (uniform margin −κn vs. `<0`), so not circular. | no (see note) |
| `sufficiency_of_inputs` (sorry) | Thm A sufficiency ((2) success / (3)), Bernoulli, constant rates; §7.3 assembly | CONFIRMED (statement); proof is `sorry` | Conclusion `BernoulliSucceedsAboveCurve`: `∀ρ,δ∈(0,1), Δ(ρ)<δ`, `successProbBernoulli j δ ρ → 1`, with `Success` = unique recovery for all positive magnitudes (the paper's "simultaneously"). Feasibility of the proof from the inputs (by hand, quantifier by quantifier): ρ → τ; pick λ∈(Δ,δ) (then ρ ≤ Δ < λ by `Delta_ge`) → B; c from GapInput(ρ,λ); β with `1−(1−λ)(1−β) < δ`; t' = (B−τ)/2; ε; v₀ from RepairInput(ρ,λ,β,t',ε); η with `(1+c^{-1/2})²η² ≤ v₀`; WitnessAbove(η,ε). Then D3 (`exists_interp_of_gap`, C = 1/c) + D4 (`conversion`) give residual `r = g − w'` with `r|_S = 0`, `‖r‖² ≤ nv₀`, determined by (R₀,S) before the reserve; RepairGood gives u; certificate margin `1−(τ+t')/B > 0`; `gapOn_mono` + D2 give injectivity on `R₀∪Rr`; D1 gives success; `success_mono` + D6 pad to rate δ. No input alone implies success. Scope: constant Bernoulli rates only — fixed counts and varying rates (`FixedCountSucceedsAboveCurve`, `BernoulliRatesSucceedAboveCurve` exist in Diagram.lean) are not concluded; docstring says so. | no (scope note) |
| `failure_below_of_input` (sorry) | Thm A (2) strict failure, Bernoulli constant rates | CONFIRMED (statement); proof `sorry` | `∀ρ,δ∈(0,1), δ<Δ(ρ)`, `failureProbBernoulli j δ ρ → 1`; `StrictFailure` = for all positive magnitudes a feasible vector of strictly smaller ℓ¹ norm (paper's "strictly smaller", competitor may depend on magnitudes). Provable from `WitnessBelow` + D5 + `n_pos`/`orth`/`sign` + probabilities ≤ 1. | no |
| `row_dotProduct_row`, `sum_mulVec_sq`, `dotProduct_eq_zero_of_mem_rowSpan`, `inKernel_of_mem_rowSpan_compl` | §7.1 geometry (`⟨w,h⟩=0`; unmeasured span ⊆ kernel) | CONFIRMED | | no |
| `rateWeight`, `sum_union_rateWeight` | §7.3 "union with the base … Bernoulli set" | CONFIRMED | per-element check: out `(1−p)(1−q)`, in `p+q−pq`; polynomial identity, true for all real p,q | no |
| `success_of_cert` (D1) | §7.1 last two sentences | CONFIRMED | cert with margin t>0 + injectivity on S ⇒ `Success` (all magnitudes). n=0: Success holds trivially, consistent. | no |
| `injective_of_gap` (D2) | §6.1/§7.3 "base Gram gap gives injectivity" | CONFIRMED | c>0 needed and present | no |
| `gapOn_mono`, `inKernel_mono`, `success_mono` | §7.3 "adding measurements shrinks the kernel" | CONFIRMED | | no |
| `exists_interp_of_gap` (D3) | §6.1 `T = PS(SPS)^{-1}S`, "bounded norms depending only on c" | CONFIRMED | `‖v‖² ≤ (1/c)‖g|_S‖²`; checked: `‖Tg‖² = ⟨Sg,(SPS)^{-1}Sg⟩ ≤ ‖Sg‖²/c` since `SPS ⪰ c` on S. | no |
| `conversion` (D4) | §6.4 | CONFIRMED | `w' = w + T(g−w)` exact on S, `‖g−w'‖ ≤ (1+√C)η√n` (paper writes the cruder `(1+c^{-1})`; Lean's is sharper and consistent with D3). Implication to `IsCert … (1−(τ+t)/B) ((w'+u)/B)` for any `R₁ ⊇ R₀`, `u ∈ rowSpan R₁`, `u|_S=0`, `‖g−w'−u‖_∞ ≤ t` — the paper's rescaled conclusion. The existential `g` exports no off-S bound, but the bound is consumed inside the implication, so nothing is lost. B≤τ+t gives a nonpositive margin; statement still true, just useless. | no |
| `strictFailure_of_kernel_witness` (D5) | §7.3 "`|D_S(y)−D_S(G)|/n ≤ ‖y−G‖_n` … strict decrease" | CONFIRMED | needs `0<n`, `0≤η<κ`; `derivD h ≤ −κn + ‖h−g‖₁ ≤ −(κ−η)n < 0`. Docstring correctly notes failure is false at n=0. | no |
| `union_bernoulli` (D6) | §7.3 padding / reserve union | CONFIRMED | | no |
| `Delta_ge` | §2 `ρ < d` (Lean: `ρ ≤ Δ(ρ)`) | CONFIRMED | weaker than the paper's strict inequality, sufficient for its use | no |

Answers to Q3.
(a) All four inputs are true consequences of the paper's arguments (GapInput ← Prop. 5.1; RepairInput ←
Lemma 6.1, with the paper's "∀ residual, then most reserves" order; WitnessAbove/WitnessBelow ← §7.2
witness lemma + §7.3 calibration, for diffuse sequences satisfying (S)). GapOn is exactly `‖SQS‖ ≤ 1−c` with
`Q` the projection off the measured rows.
(b) No circularity in `sufficiency_of_inputs`: each input is one ingredient, and GapInput+RepairInput alone
cannot imply the conclusion (they hold for non-diffuse sequences under the entry bound, where the converse
says success fails somewhere above the curve). `failure_below_of_input` is a one-step consequence of
WitnessBelow via D5: legitimate as an interface, but all analytic content sits in the hypothesis; the
report or README should not describe it as more than that.
(c) Satisfiability: every input is "eventually in j", so n=1,2 cannot refute them. Dimension counts are
consistent: GapOn needs `|S| ≤ |R₀|` (ρ<λ); RepairGood needs `dim rowSpan(R₀∪Rr) − |S| > 0` (ρ<λ);
WitnessAbove needs λ > Δ ≥ ρ; WitnessBelow needs kernel rate `1−δ > 1−Δ`. No refutation found.
(d) WitnessAbove matches `g_B` (=Bσ on S in H-coordinates, `|g| ≤ τ` off S, `B > τ`), witness in the
measured base rows. WitnessBelow is the complementary witness in the span of the unmeasured rows with
derivative ≤ −κn.
(e) Conclusions are Theorem A's sufficiency and strict failure for Bernoulli constant rates, for all
positive magnitudes simultaneously. Both proofs are `sorry` (as the run intends); fixed-count and
varying-rate versions are not concluded here.

## 4. Comparison with the lanes' own statement files (read after the tables above)

- D-01-statements.md: same mapping for all 30 declarations; it reads the alias sentence the same way
  ("frequency 2n in the doubled variable") and says the recovery part of Cor. 10.1 is not stated. It does
  not mention that squaring `L` lets a negative `L` act as `|L|`; that is the one extra item here (cosmetic).
- M-02-statements.md: same anchors ("crossed term after (11)", "last line of (8)", cases (b), (c), (d)),
  and it says the bounds on `B` and the energies of `Y` are inputs and that (a1)/(a2) are absent — both
  agree with this audit. This audit adds missing items it does not list: the exact Gram identity (10), the
  leading-term bound (11) (the only use of (S)'s second norm), (8) lines 1–3, Remark 3.4, the two-site bound.
- L-01-statements.md: same anchors. Its note that `RepairInput` adds `ρ < λ` (paper's `ρ < b`) and would
  fail without it matches the dimension count in §3 above. It does not note that `failure_below_of_input`
  is a one-step consequence of `WitnessBelow` (via D5); this audit records that as a scope note, not a defect.
- No disagreement on any outcome.

## Cosmetic items (none must-fix)

1. `EntryBounds`: the `L²/n` form means `‖B−J_n‖_op ≤ |L|/√n`; add `0 ≤ L` or note it in the docstring.
2. DCT exactness is stated in the transposed orientation only; fine because `‖M‖ = ‖Mᵀ‖`, but worth a
   one-line docstring remark (or derive the forward attainment).
3. `failure_below_of_input`: say in the docstring/README that it is the D5 wrapper around `WitnessBelow`,
   so the strict-failure analytic content is entirely in the hypothesis.
4. Energy.lean header says "No link with the definitions of the paper is claimed here"; point to Tensor.lean,
   which proves the link.
5. Scope: `sufficiency_of_inputs`/`failure_below_of_input` cover constant Bernoulli rates only; the
   fixed-count and varying-rate forms in Diagram.lean are not concluded. Docstrings already say this.

## Verdict

```
VERDICT: CLEAN
Declarations in scope: 144 (Hypothesis 5, DCT 25, Mask 87, L4 27); checked: 144 (100%)
By outcome (declarations): CONFIRMED 143, IMPRECISE 1 (EntryBounds, cosmetic),
  OVERCLAIM 0, WRONG 0, VACUOUS 0, CIRCULAR 0
Coverage GAP rows (paper items with no Lean declaration, not claimed by the files): 8
  (Cor. 10.1 recovery part + Hadamard K=1,L=0; Mask: probabilistic layer (4)-(7) & Lemmas 3.1-3.3;
   (8) lines 1-3 & ‖B‖≤Cε; (9)(a) & induction; Remark 3.4; (10) identity; (11); two-site bound)
Must-fix: 0.  Cosmetic: 5.
sorry: 2 (sufficiency_of_inputs, failure_below_of_input) — statements faithful; inputs true, mutually
  consistent and non-circular; the proof is feasible from the inputs and D1–D6 (quantifier order checked).
```
