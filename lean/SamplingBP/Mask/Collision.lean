module

public import SamplingBP.Mask.Product

/-!
# Collision loss

`badPart p` keeps the monomials of `p` in which some label is repeated.
-/

@[expose] public section

namespace SamplingBP

open MvPolynomial Finset

variable {σ : Type*} [Fintype σ]

/-- The part of `p` on non-squarefree monomials. -/
noncomputable def badPart (p : MvPolynomial σ ℝ) : MvPolynomial σ ℝ := by
  classical
  exact AddMonoidAlgebra.ofCoeff (p.coeff.filter fun α => ¬ ∀ i, α i ≤ 1)

theorem coeff_badPart (p : MvPolynomial σ ℝ) (α : σ →₀ ℕ) :
    (badPart p).coeff α = if ∀ i, α i ≤ 1 then 0 else p.coeff α := by
  sorry

theorem energy_badPart (p : MvPolynomial σ ℝ) :
    energy (badPart p)
      = ∑ α ∈ p.support, if ∀ i, α i ≤ 1 then 0 else fact α * p.coeff α ^ 2 := by
  sorry

theorem badPart_sum_smul {τ : Type*} (s : Finset τ) (w : τ → ℝ) (p : τ → MvPolynomial σ ℝ) :
    badPart (∑ y ∈ s, w y • p y) = ∑ y ∈ s, w y • badPart (p y) := by
  sorry

/-- Collision loss of one creation: `E (Bad (X a * Y)) ≤ (D + 1) (E (Bad Y) + E (∂_a Y))`. -/
theorem energy_badPart_X_mul_le (a : σ) (Y : MvPolynomial σ ℝ) (D : ℕ) (hD : Y.totalDegree ≤ D) :
    energy (badPart (X a * Y)) ≤ (D + 1) * (energy (badPart Y) + energy (pderiv a Y)) := by
  sorry

/-- Parseval over sites after deletion, for `T i = ∑ a, U a i • (X a * Y a)`. -/
theorem sum_energy_badPart_sites [DecidableEq σ] (U : Matrix σ σ ℝ) (hU : U * U.transpose = 1)
    (Y : σ → MvPolynomial σ ℝ) :
    ∑ i, energy (badPart (∑ a, U a i • (X a * Y a)))
      = ∑ a, energy (badPart (X a * Y a)) := by
  sorry

/-- Deletion commutes with the orthogonal change `Y a = ∑ i, U a i • F i`. -/
theorem sum_energy_badPart_labels [DecidableEq σ] (U : Matrix σ σ ℝ) (hU : U * U.transpose = 1)
    (F : σ → MvPolynomial σ ℝ) :
    ∑ a, energy (badPart (∑ i, U a i • F i)) = ∑ i, energy (badPart (F i)) := by
  sorry

/-- The collision loss of all sites together. -/
theorem sum_energy_badPart_sites_le [DecidableEq σ] (U : Matrix σ σ ℝ)
    (hU : U * U.transpose = 1) (Y : σ → MvPolynomial σ ℝ) (D : ℕ)
    (hD : ∀ a, (Y a).totalDegree ≤ D) :
    ∑ i, energy (badPart (∑ a, U a i • (X a * Y a)))
      ≤ (D + 1) * ∑ a, (energy (badPart (Y a)) + energy (pderiv a (Y a))) := by
  sorry

end SamplingBP

end
