module

public import SamplingBP.Mask.Product

/-!
# The crossed Gram term

For `U` with `U * Uᵀ = 1` and `E a b = [A a b, C b a]`, the sum over sites `i` of the absolute
crossed term is controlled by the total energy of `A` and the column maxima of the energy of `C`.
-/

@[expose] public section

namespace SamplingBP

open MvPolynomial Finset

variable {σ : Type*} [Fintype σ]

theorem sum_abs_crossed_le [DecidableEq σ] (U : Matrix σ σ ℝ) (hU : U * U.transpose = 1)
    (E r : σ → σ → ℝ) (m : σ → ℝ) (hr : ∀ a b, 0 ≤ r a b) (hm : ∀ a, 0 ≤ m a)
    (hE : ∀ a b, E a b ^ 2 ≤ r a b * m a) :
    ∑ i, |∑ a, ∑ b, U a i * U b i * E a b| ≤ √(∑ a, ∑ b, r a b) * √(∑ a, m a) := by
  sorry

/-- Crossed Gram bound, with the maximum over `b` of `E (C b a)` for each `a`. -/
theorem crossed_gram_le [DecidableEq σ] [Nonempty σ] (U : Matrix σ σ ℝ)
    (hU : U * U.transpose = 1) (A C : σ → σ → MvPolynomial σ ℝ) :
    ∑ i, |∑ a, ∑ b, U a i * U b i * bracket (A a b) (C b a)|
      ≤ √(∑ a, ∑ b, energy (A a b))
        * √(∑ a, univ.sup' univ_nonempty fun b => energy (C b a)) := by
  sorry

end SamplingBP

end
