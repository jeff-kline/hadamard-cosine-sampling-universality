# Lane M, round 02: statements (L3 remainder)

Equation numbers are those printed in `paper/main.pdf`. All files are in `SamplingBP/Mask/`; labels and
sites form a finite type `σ`.

## The paper's norm (section 3.1, unnumbered display before display (3))
> `⟨A, B⟩_* = ∑_d d! ⟨A_d, B_d⟩`, `A ⊙ B = Sym(A ⊗ B)`,

for symmetric real tensors `A_d` on ordered slots with the Hilbert norm; `D_a` takes `d` times the slice
fixing one slot to `a`; `P` erases entries with repeated labels. The dictionary below is `Tensor.lean`, with
`toPoly A = ∑_f A f X_{f 0} ⋯ X_{f (d-1)}`.

| Paper | Declaration |
|---|---|
| `⟨A, B⟩_*`, all degrees up to `D` | `bracket_sum_toPoly` |
| one degree; squared norm | `bracket_toPoly`, `energy_toPoly`, `bracket_toPoly_of_ne` |
| multiplicity identity `α! (p_A)_α = d! A_α` | `fact_mul_coeff_toPoly` |
| `⊗`, `Sym`, `e_a` | `toPoly_outer`, `toPoly_symmetrize`, `toPoly_unit` |
| `D_a` | `pderiv_toPoly` |
| display (3), one degree | `sum_energy_pderiv_toPoly` |
| `1 - P` | `badPart_toPoly` |

## Statements
| Paper | Declaration | Content |
|---|---|---|
| product norm bounds, section 3.1 | `energy_mul_le` | `E(pq) ≤ 2^D E p E q` if the total degrees add to at most `D` |
| formal chain rule, section 3.2 | `pderiv_update_eq_mixedDeriv` | `∂_b Y_a = ∑_l (B_ab Y_b + ∑_c X_c B_ac ∂_b Y_c)` for a polynomial update |
| last line of (8), pointwise | `energy_mixedDeriv_le` | `E F_ab ≤ 2h 2^D M² ∑_l (E Y^l_b + D ∑_c E ∂_b Y^l_c)` |
| last line of (8) | `sum_sup_energy_mixedDeriv_le` | `∑_b max_a E F_ab ≤ 2h 2^D M² (1+D²) ∑_l ∑_c E Y^l_c` |
| crossed term after (11) | `crossed_gram_le` | the bound of MASK.md section 4, for `U Uᵀ = 1` |
| case (c) after (9) | `energy_badPart_X_mul_le` | `E Bad(X_a Y) ≤ (D+1)(E Bad Y + E ∂_a Y)` |
| case (b) | `sum_energy_badPart_labels` | `∑_a E Bad(∑_i U_ai F_i) = ∑_i E Bad(F_i)` |
| case (d) | `sum_energy_badPart_sites`, `..._le` | Parseval over sites after deletion, and the summed bound |

Here `h = card ι`. The hypotheses of the derivative estimate are `E(B^l_ac) ≤ M²` and
`totalDegree B^l_ac + totalDegree Y^l_c ≤ D`. The bounds on `B` and on the energies of `Y` are inputs,
not proved here. Cases (a1), (a2) of the collision estimate are not in this round.

`Tests2.lean`: the collision values for `X_i²` and `X_i X_j`, and the two-index system with only
off-diagonal derivatives.
