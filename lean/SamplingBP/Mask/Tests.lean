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
  sorry

theorem energy_monomial (α : σ →₀ ℕ) (r : ℝ) : energy (monomial α r) = fact α * r ^ 2 := by
  sorry

theorem energy_X_sq (i : σ) : energy (X i ^ 2 : MvPolynomial σ ℝ) = 2 := by
  sorry

theorem energy_X (i : σ) : energy (X i : MvPolynomial σ ℝ) = 1 := by
  sorry

theorem energy_X_mul_X (i j : σ) (h : i ≠ j) : energy (X i * X j : MvPolynomial σ ℝ) = 1 := by
  sorry

theorem sum_energy_pderiv_X_sq (i : σ) :
    ∑ b, energy (pderiv b (X i ^ 2 : MvPolynomial σ ℝ)) = 4 := by
  sorry

theorem energy_one : energy (1 : MvPolynomial σ ℝ) = 1 := by
  sorry

theorem energy_X_add_X (i j : σ) (h : i ≠ j) : energy (X i + X j : MvPolynomial σ ℝ) = 2 := by
  sorry

end SamplingBP

end
