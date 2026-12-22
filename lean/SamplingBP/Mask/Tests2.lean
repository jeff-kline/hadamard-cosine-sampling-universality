module

public import SamplingBP.Mask.Crossed
public import SamplingBP.Mask.Collision

/-!
# Small instances for the crossed term and for collision deletion
-/

@[expose] public section

namespace SamplingBP

open MvPolynomial Finset

theorem badPart_X_sq_energy {σ : Type*} [Fintype σ] (i : σ) :
    energy (badPart (X i ^ 2 : MvPolynomial σ ℝ)) = 2 := by
  sorry

theorem badPart_X_mul_X {σ : Type*} [Fintype σ] (i j : σ) (h : i ≠ j) :
    badPart (X i * X j : MvPolynomial σ ℝ) = 0 := by
  sorry

/-- Two indices with `Y 0 = X 1`, `Y 1 = X 0`: only off-diagonal derivatives are nonzero. The
diagonal energies vanish while the column maxima add up to `2`. -/
theorem crossed_two_index_energies :
    ∑ a : Fin 2, energy (pderiv a (![X 1, X 0] a : MvPolynomial (Fin 2) ℝ)) = 0 ∧
      ∑ a : Fin 2, univ.sup' univ_nonempty
        (fun b => energy (pderiv a (![X 1, X 0] b : MvPolynomial (Fin 2) ℝ))) = 2 := by
  sorry

end SamplingBP

end
