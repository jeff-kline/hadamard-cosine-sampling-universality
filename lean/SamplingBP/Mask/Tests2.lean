module

public import SamplingBP.Mask.Crossed
public import SamplingBP.Mask.Collision
public import SamplingBP.Mask.Tests

/-!
# Small instances for the crossed term and for collision deletion
-/

@[expose] public section

namespace SamplingBP

open MvPolynomial Finset

theorem badPart_X_sq_energy {σ : Type*} [Fintype σ] (i : σ) :
    energy (badPart (X i ^ 2 : MvPolynomial σ ℝ)) = 2 := by
  classical
  have hn : ¬ ∀ j, (Finsupp.single i 2 : σ →₀ ℕ) j ≤ 1 := fun h => by
    have := h i
    rw [Finsupp.single_eq_same] at this
    omega
  rw [energy_badPart, X_pow_eq_monomial, support_monomial, ite_eq_right one_ne_zero,
    sum_singleton, ite_eq_right hn, coeff_monomial, ite_eq_left rfl, fact_single,
    Nat.factorial_two]
  norm_num

theorem badPart_X_mul_X {σ : Type*} [Fintype σ] (i j : σ) (h : i ≠ j) :
    badPart (X i * X j : MvPolynomial σ ℝ) = 0 := by
  classical
  have hm : (X i * X j : MvPolynomial σ ℝ)
      = monomial (Finsupp.single i 1 + Finsupp.single j 1) 1 := by
    rw [X, X, monomial_mul_monomial, one_mul]
  have hsq : ∀ s, (Finsupp.single i 1 + Finsupp.single j 1 : σ →₀ ℕ) s ≤ 1 := fun s => by
    rw [Finsupp.add_apply, Finsupp.single_apply, Finsupp.single_apply]
    split_ifs with h1 h2
    · exact absurd (h1.trans h2.symm) h
    · omega
    · omega
    · omega
  refine MvPolynomial.ext _ _ fun α => ?_
  rw [coeff_badPart, hm, coeff_monomial, AddMonoidAlgebra.coeff_zero, Finsupp.zero_apply]
  split_ifs with h1 h2
  · rfl
  · exact absurd (h2 ▸ hsq) h1
  · rfl

/-- Two indices with `Y 0 = X 1`, `Y 1 = X 0`: only off-diagonal derivatives are nonzero. The
diagonal energies vanish while the column maxima add up to `2`. -/
theorem crossed_two_index_energies :
    ∑ a : Fin 2, energy (pderiv a (![X 1, X 0] a : MvPolynomial (Fin 2) ℝ)) = 0 ∧
      ∑ a : Fin 2, univ.sup' univ_nonempty
        (fun b => energy (pderiv a (![X 1, X 0] b : MvPolynomial (Fin 2) ℝ))) = 2 := by
  have h01 : pderiv (0 : Fin 2) (X 1 : MvPolynomial (Fin 2) ℝ) = 0 := pderiv_X_of_ne (by decide)
  have h10 : pderiv (1 : Fin 2) (X 0 : MvPolynomial (Fin 2) ℝ) = 0 := pderiv_X_of_ne (by decide)
  have huniv : (univ : Finset (Fin 2)) = {0, 1} := by decide
  constructor
  · simp [Fin.sum_univ_two, h01, h10, energy_zero]
  · have hsup : ∀ a : Fin 2, univ.sup' univ_nonempty
        (fun b => energy (pderiv a (![X 1, X 0] b : MvPolynomial (Fin 2) ℝ))) = 1 := by
      intro a
      refine le_antisymm (sup'_le _ _ fun b _ => ?_) ?_
      · fin_cases a <;> fin_cases b <;> simp [h01, h10, energy_zero, energy_one]
      · fin_cases a
        · refine le_trans (le_of_eq ?_) (le_sup' _ (mem_univ (1 : Fin 2)))
          simp [energy_one]
        · refine le_trans (le_of_eq ?_) (le_sup' _ (mem_univ (0 : Fin 2)))
          simp [energy_one]
    simp only [hsup, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul, mul_one,
      Nat.cast_ofNat]

end SamplingBP

end
