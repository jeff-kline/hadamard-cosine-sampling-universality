module

public import SamplingBP.Mask.Energy

/-!
# Small instances of the factorial-weighted energy
-/

@[expose] public section

namespace SamplingBP

open MvPolynomial Finset

variable {σ : Type*} [Fintype σ]

theorem bracket_monomial_left (α : σ →₀ ℕ) (r : ℝ) (q : MvPolynomial σ ℝ) :
    bracket (monomial α r) q = fact α * r * q.coeff α := by
  classical
  rw [bracket_eq_sum_of_left (monomial α r) q {α} support_monomial_subset, sum_singleton,
    coeff_monomial, ite_eq_left rfl]

theorem energy_monomial (α : σ →₀ ℕ) (r : ℝ) : energy (monomial α r) = fact α * r ^ 2 := by
  classical
  rw [energy, bracket_monomial_left, coeff_monomial, ite_eq_left rfl, sq, mul_assoc]

theorem energy_X_sq (i : σ) : energy (X i ^ 2 : MvPolynomial σ ℝ) = 2 := by
  rw [X_pow_eq_monomial, energy_monomial, fact_single, Nat.factorial_two]
  norm_num

theorem energy_X (i : σ) : energy (X i : MvPolynomial σ ℝ) = 1 := by
  rw [X, energy_monomial, fact_single, Nat.factorial_one]
  norm_num

theorem energy_X_mul_X (i j : σ) (h : i ≠ j) : energy (X i * X j : MvPolynomial σ ℝ) = 1 := by
  have hm : (X i * X j : MvPolynomial σ ℝ)
      = monomial (Finsupp.single i 1 + Finsupp.single j 1) 1 := by
    rw [X, X, monomial_mul_monomial, one_mul]
  rw [hm, energy_monomial, fact_single_add, fact_single, Finsupp.single_eq_of_ne h,
    Nat.factorial_one]
  norm_num

theorem sum_energy_pderiv_X_sq (i : σ) :
    ∑ b, energy (pderiv b (X i ^ 2 : MvPolynomial σ ℝ)) = 4 := by
  classical
  rw [sum_energy_pderiv, X_pow_eq_monomial, support_monomial, ite_eq_right one_ne_zero,
    sum_singleton, coeff_monomial, ite_eq_left rfl, fact_single, Nat.factorial_two]
  have h : ∑ j, ((Finsupp.single i 2 : σ →₀ ℕ) j : ℝ) = 2 := by
    rw [sum_eq_single i]
    · rw [Finsupp.single_eq_same, Nat.cast_ofNat]
    · intro j _ hj
      rw [Finsupp.single_eq_of_ne hj, Nat.cast_zero]
    · intro hi
      exact absurd (mem_univ i) hi
  rw [h]
  norm_num

theorem energy_one : energy (1 : MvPolynomial σ ℝ) = 1 := by
  rw [← C_1, C_apply, energy_monomial, fact_zero]
  norm_num

theorem energy_X_add_X (i j : σ) (h : i ≠ j) : energy (X i + X j : MvPolynomial σ ℝ) = 2 := by
  classical
  have hcross : bracket (X i : MvPolynomial σ ℝ) (X j) = 0 := by
    have hne : (Finsupp.single j 1 : σ →₀ ℕ) ≠ Finsupp.single i 1 :=
      (Finsupp.single_left_injective one_ne_zero).ne h.symm
    rw [X, X, bracket_monomial_left, coeff_monomial, ite_eq_right hne, mul_zero]
  have hexp : energy (X i + X j : MvPolynomial σ ℝ)
      = energy (X i : MvPolynomial σ ℝ) + energy (X j : MvPolynomial σ ℝ)
        + 2 * bracket (X i : MvPolynomial σ ℝ) (X j) := by
    unfold energy
    rw [bracket_add_left, bracket_add_right, bracket_add_right,
      bracket_comm (X j : MvPolynomial σ ℝ) (X i)]
    ring
  rw [hexp, hcross, energy_X, energy_X]
  norm_num

end SamplingBP

end
