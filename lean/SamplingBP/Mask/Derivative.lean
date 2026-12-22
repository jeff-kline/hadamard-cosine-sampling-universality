module

public import SamplingBP.Mask.Product

/-!
# The derivative estimate for a reused mask

`mixedDeriv B Y a b = ∑ l, (B l a b * Y l b + ∑ c, X c * (B l a c * ∂_b (Y l c)))`.
The maximum over `a` is taken before the sum over `b`.
-/

@[expose] public section

namespace SamplingBP

open MvPolynomial Finset

/-- Chain rule for a substitution of polynomials. -/
theorem pderiv_aeval_eq_sum {σ τ : Type*} [Fintype τ] (b : σ) (g : τ → MvPolynomial σ ℝ)
    (f : MvPolynomial τ ℝ) :
    pderiv b (aeval g f) = ∑ l, aeval g (pderiv l f) * pderiv b (g l) := by
  sorry

variable {σ ι : Type*} [Fintype σ] [Fintype ι]

/-- The expression `F a b` built from given polynomials `B` and `Y`. -/
noncomputable def mixedDeriv (B : ι → σ → σ → MvPolynomial σ ℝ)
    (Y : ι → σ → MvPolynomial σ ℝ) (a b : σ) : MvPolynomial σ ℝ :=
  ∑ l, (B l a b * Y l b + ∑ c, X c * (B l a c * pderiv b (Y l c)))

/-- `mixedDeriv` is the derivative of the updated vector `∑ i, U a i • f i (T ·  i)`, where
`T l i = ∑ c, U c i • (X c * Y l c)`. -/
theorem pderiv_update_eq_mixedDeriv (U : Matrix σ σ ℝ) (f : σ → MvPolynomial ι ℝ)
    (Y : ι → σ → MvPolynomial σ ℝ) (a b : σ) :
    pderiv b (∑ i, U a i • aeval (fun l => ∑ c, U c i • (X c * Y l c)) (f i))
      = mixedDeriv (fun l a c => ∑ i, (U a i * U c i)
          • aeval (fun l' => ∑ c', U c' i • (X c' * Y l' c')) (pderiv l (f i))) Y a b := by
  sorry

/-- Pointwise bound, with constant `2 h 2 ^ D` where `h = card ι`. -/
theorem energy_mixedDeriv_le (B : ι → σ → σ → MvPolynomial σ ℝ) (Y : ι → σ → MvPolynomial σ ℝ)
    (M : ℝ) (D : ℕ) (hB : ∀ l a c, energy (B l a c) ≤ M ^ 2)
    (hD : ∀ l a c, (B l a c).totalDegree + (Y l c).totalDegree ≤ D) (a b : σ) :
    energy (mixedDeriv B Y a b) ≤ 2 * Fintype.card ι * 2 ^ D * M ^ 2
      * ∑ l, (energy (Y l b) + D * ∑ c, energy (pderiv b (Y l c))) := by
  sorry

/-- Summed bound, the maximum over `a` taken before the sum over `b`. -/
theorem sum_sup_energy_mixedDeriv_le [Nonempty σ] (B : ι → σ → σ → MvPolynomial σ ℝ)
    (Y : ι → σ → MvPolynomial σ ℝ) (M : ℝ) (D : ℕ) (hB : ∀ l a c, energy (B l a c) ≤ M ^ 2)
    (hD : ∀ l a c, (B l a c).totalDegree + (Y l c).totalDegree ≤ D) :
    ∑ b, univ.sup' univ_nonempty (fun a => energy (mixedDeriv B Y a b))
      ≤ 2 * Fintype.card ι * 2 ^ D * M ^ 2 * (1 + (D : ℝ) ^ 2) * ∑ l, ∑ c, energy (Y l c) := by
  sorry

end SamplingBP

end
