module

public import SamplingBP.Mask.Energy

/-!
# Product bound, bounds for sums, and degrees of derivatives

`E (p * q) ≤ 2 ^ D * E p * E q` when the total degrees of `p` and `q` add up to at most `D`.
-/

@[expose] public section

namespace SamplingBP

open MvPolynomial Finset

theorem totalDegree_pderiv_le {σ : Type*} (b : σ) (q : MvPolynomial σ ℝ) :
    (pderiv b q).totalDegree ≤ q.totalDegree - 1 := by
  sorry

theorem one_le_totalDegree_of_pderiv_ne_zero {σ : Type*} (b : σ) (q : MvPolynomial σ ℝ)
    (h : pderiv b q ≠ 0) : 1 ≤ q.totalDegree := by
  sorry

variable {σ : Type*} [Fintype σ]

/-- The weights `γ! / (α! β!)` over `α + β = γ` add up to `2 ^ |γ|`. -/
theorem sum_antidiagonal_fact_div [DecidableEq σ] (γ : σ →₀ ℕ) :
    ∑ x ∈ antidiagonal γ, fact γ / (fact x.1 * fact x.2) = (2 : ℝ) ^ (∑ i, γ i) := by
  sorry

/-- Product bound with constant `2 ^ D`. -/
theorem energy_mul_le (p q : MvPolynomial σ ℝ) (D : ℕ) (hD : p.totalDegree + q.totalDegree ≤ D) :
    energy (p * q) ≤ 2 ^ D * energy p * energy q := by
  sorry

theorem energy_sum_le {ι : Type*} (s : Finset ι) (p : ι → MvPolynomial σ ℝ) :
    energy (∑ k ∈ s, p k) ≤ s.card * ∑ k ∈ s, energy (p k) := by
  sorry

theorem energy_add_le (p q : MvPolynomial σ ℝ) : energy (p + q) ≤ 2 * (energy p + energy q) := by
  sorry

theorem bracket_sum_right {ι : Type*} (s : Finset ι) (p : MvPolynomial σ ℝ)
    (f : ι → MvPolynomial σ ℝ) : bracket p (∑ i ∈ s, f i) = ∑ i ∈ s, bracket p (f i) := by
  sorry

/-- Parseval for a family of polynomials and a matrix with orthonormal columns. -/
theorem sum_energy_sum_smul {τ : Type*} [Fintype τ] [DecidableEq τ] (W : Matrix τ τ ℝ)
    (hW : W.transpose * W = 1) (p : τ → MvPolynomial σ ℝ) :
    ∑ x, energy (∑ y, W x y • p y) = ∑ y, energy (p y) := by
  sorry

end SamplingBP

end
