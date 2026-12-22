# Lane M, round 01: statements of the polynomial pilot

Files: `SamplingBP/Mask/Energy.lean`, `SamplingBP/Mask/Tests.lean`. Labels form a finite type `σ`;
polynomials are `MvPolynomial σ ℝ`. This is a self-contained polynomial lemma set: no link with the
definitions of the paper is claimed.

Definitions: `fact α = ∏ i, (α i)!`, `bracket p q = ∑ α ∈ p.support ∪ q.support, fact α * p_α * q_α`,
`energy p = bracket p p`.

| Declaration | Statement |
|---|---|
| `bracket_eq_sum` | the bracket is the sum over any finset containing both supports |
| `bracket_comm`, `bracket_add_left/right`, `bracket_smul_left/right` | symmetry and bilinearity |
| `energy_nonneg`, `energy_eq_zero_iff` | `E p ≥ 0`, `E p = 0 ↔ p = 0` |
| `bracket_sq_le` | `[p,q]² ≤ E p · E q` |
| `bracket_X_mul` | `[X_b p, q] = [p, ∂_b q]` |
| `sum_energy_pderiv` | `∑_b E(∂_b p) = ∑_α |α| α! p_α²` |
| `sum_energy_pderiv_le` | `∑_b E(∂_b p) ≤ D · E p` if `totalDegree p ≤ D` |
| `energy_creation_le` | `E(∑_c X_c V_c) ≤ D · ∑_c E(V_c)` if the sum has total degree at most `D` |
| `energy_X_sq`, `energy_X`, `energy_X_mul_X`, `sum_energy_pderiv_X_sq`, `energy_one`, `energy_zero`, `energy_X_add_X` | values 2, 1, 1, 4, 1, 0, 2 |

The creation bound has one variable per summation label, as in the brief. The zero-energy case is
handled inside the proof, so the statement carries no extra hypothesis.
