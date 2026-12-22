module

public import Mathlib

/-!
# Factorial-weighted coefficient bracket on multivariate polynomials

A self-contained pilot for the reused-mask estimate. For polynomials `p`, `q` over a finite set of
labels we set `[p, q] = ∑ α, α! * p_α * q_α` and `E p = [p, p]`. No link with the definitions of
the paper is claimed here.
-/

@[expose] public section

namespace SamplingBP

open MvPolynomial Finset

/-- The Euler identity in one variable: `X b * ∂_b` multiplies the coefficient at `α` by `α b`. -/
theorem coeff_X_mul_pderiv {σ : Type*} (b : σ) (p : MvPolynomial σ ℝ) (α : σ →₀ ℕ) :
    (X b * pderiv b p).coeff α = (α b : ℝ) * p.coeff α := by
  sorry

variable {σ : Type*} [Fintype σ]

/-- The factorial `α! = ∏ i, (α i)!` of a multiplicity vector, as a real number. -/
noncomputable def fact (α : σ →₀ ℕ) : ℝ := ∏ i, ((α i).factorial : ℝ)

/-- The bracket `[p, q] = ∑ α, α! * p_α * q_α`, summed over the union of the supports. -/
noncomputable def bracket (p q : MvPolynomial σ ℝ) : ℝ := by
  classical
  exact ∑ α ∈ p.support ∪ q.support, fact α * p.coeff α * q.coeff α

/-- The energy `E p = [p, p]`. -/
noncomputable def energy (p : MvPolynomial σ ℝ) : ℝ := bracket p p

theorem fact_pos (α : σ →₀ ℕ) : 0 < fact α := by
  sorry

theorem fact_zero : fact (0 : σ →₀ ℕ) = 1 := by
  sorry

theorem fact_single (i : σ) (n : ℕ) : fact (Finsupp.single i n) = (n.factorial : ℝ) := by
  sorry

theorem fact_single_add (b : σ) (α : σ →₀ ℕ) :
    fact (Finsupp.single b 1 + α) = ((α b : ℝ) + 1) * fact α := by
  sorry

/-- The bracket is the sum over any finset containing both supports. -/
theorem bracket_eq_sum (p q : MvPolynomial σ ℝ) (s : Finset (σ →₀ ℕ)) (hp : p.support ⊆ s)
    (hq : q.support ⊆ s) : bracket p q = ∑ α ∈ s, fact α * p.coeff α * q.coeff α := by
  sorry

/-- It is enough that the finset contain the support of the first argument. -/
theorem bracket_eq_sum_of_left (p q : MvPolynomial σ ℝ) (s : Finset (σ →₀ ℕ))
    (hp : p.support ⊆ s) : bracket p q = ∑ α ∈ s, fact α * p.coeff α * q.coeff α := by
  sorry

theorem bracket_comm (p q : MvPolynomial σ ℝ) : bracket p q = bracket q p := by
  sorry

theorem bracket_add_left (p q r : MvPolynomial σ ℝ) :
    bracket (p + q) r = bracket p r + bracket q r := by
  sorry

theorem bracket_add_right (p q r : MvPolynomial σ ℝ) :
    bracket p (q + r) = bracket p q + bracket p r := by
  sorry

theorem bracket_smul_left (c : ℝ) (p q : MvPolynomial σ ℝ) :
    bracket (c • p) q = c * bracket p q := by
  sorry

theorem bracket_smul_right (c : ℝ) (p q : MvPolynomial σ ℝ) :
    bracket p (c • q) = c * bracket p q := by
  sorry

theorem bracket_zero_left (q : MvPolynomial σ ℝ) : bracket 0 q = 0 := by
  sorry

theorem bracket_zero_right (p : MvPolynomial σ ℝ) : bracket p 0 = 0 := by
  sorry

theorem bracket_sum_left {ι : Type*} (s : Finset ι) (f : ι → MvPolynomial σ ℝ)
    (q : MvPolynomial σ ℝ) : bracket (∑ i ∈ s, f i) q = ∑ i ∈ s, bracket (f i) q := by
  sorry

theorem energy_eq_sum (p : MvPolynomial σ ℝ) (s : Finset (σ →₀ ℕ)) (hp : p.support ⊆ s) :
    energy p = ∑ α ∈ s, fact α * p.coeff α ^ 2 := by
  sorry

theorem energy_nonneg (p : MvPolynomial σ ℝ) : 0 ≤ energy p := by
  sorry

theorem energy_zero : energy (0 : MvPolynomial σ ℝ) = 0 := by
  sorry

theorem energy_eq_zero_iff (p : MvPolynomial σ ℝ) : energy p = 0 ↔ p = 0 := by
  sorry

/-- Cauchy–Schwarz for the bracket. -/
theorem bracket_sq_le (p q : MvPolynomial σ ℝ) : bracket p q ^ 2 ≤ energy p * energy q := by
  sorry

/-- Multiplication by `X b` is adjoint to the partial derivative in `b`. -/
theorem bracket_X_mul (b : σ) (p q : MvPolynomial σ ℝ) :
    bracket (X b * p) q = bracket p (pderiv b q) := by
  sorry

theorem energy_pderiv (b : σ) (p : MvPolynomial σ ℝ) :
    energy (pderiv b p) = ∑ α ∈ p.support, (α b : ℝ) * (fact α * p.coeff α ^ 2) := by
  sorry

/-- Total derivative energy: `∑ b, E (∂_b p) = ∑ α, |α| * α! * p_α ^ 2`. -/
theorem sum_energy_pderiv (p : MvPolynomial σ ℝ) :
    ∑ b, energy (pderiv b p)
      = ∑ α ∈ p.support, (∑ i, (α i : ℝ)) * (fact α * p.coeff α ^ 2) := by
  sorry

/-- The total derivative energy is at most the degree cap times the energy. -/
theorem sum_energy_pderiv_le (p : MvPolynomial σ ℝ) (D : ℕ) (hD : p.totalDegree ≤ D) :
    ∑ b, energy (pderiv b p) ≤ D * energy p := by
  sorry

/-- Creation bound: if `W = ∑ c, X c * V c` has degree at most `D`, then
`E W ≤ D * ∑ c, E (V c)`. The constant does not depend on the number of labels. -/
theorem energy_creation_le (V : σ → MvPolynomial σ ℝ) (D : ℕ)
    (hD : (∑ c, X c * V c).totalDegree ≤ D) :
    energy (∑ c, X c * V c) ≤ D * ∑ c, energy (V c) := by
  sorry

end SamplingBP

end
