module

public import SamplingBP.DCT.Basic
public import SamplingBP.DCT.CosSum
public import SamplingBP.Hypothesis

/-!
# The DCT-II satisfies (S) at every order

§10.1 and Corollary `cor:dct` of the paper: row orthonormality, the row Gram of `B - J_n`, and the
two inequalities of (S) with `K = √2`, `L = 1`, also after arbitrary column signs.
-/

@[expose] public section

namespace SamplingBP

open Real

/-- The rows of the DCT-II are orthonormal. -/
theorem dct_mul_transpose (n : ℕ) : dct n * (dct n).transpose = 1 := by
  sorry

/-- Row and column zero of the Gram matrix of `B - J_n` vanish. -/
theorem dct_gram_of_eq_zero {n : ℕ} {a c : Fin n} (h : (a : ℕ) = 0 ∨ (c : ℕ) = 0) :
    ∑ i : Fin n, (dct n a i ^ 2 - 1 / (n : ℝ)) * (dct n c i ^ 2 - 1 / (n : ℝ)) = 0 := by
  sorry

/-- On nonzero indices the Gram matrix of `B - J_n` is `(1_{a=c} - 1_{a+c=n}) / (2n)`. -/
theorem dct_gram {n : ℕ} {a c : Fin n} (ha : (a : ℕ) ≠ 0) (hc : (c : ℕ) ≠ 0) :
    ∑ i : Fin n, (dct n a i ^ 2 - 1 / (n : ℝ)) * (dct n c i ^ 2 - 1 / (n : ℝ))
      = ((if a = c then 1 else 0) - (if (a : ℕ) + c = n then 1 else 0)) / (2 * (n : ℝ)) := by
  sorry

/-- The reflection `a ↦ n - a` of the nonzero indices; it fixes `0`. -/
def reflect {n : ℕ} (a : Fin n) : Fin n :=
  if h : (a : ℕ) = 0 then a else ⟨n - a, by omega⟩

theorem val_reflect {n : ℕ} (a : Fin n) :
    (reflect a : ℕ) = if (a : ℕ) = 0 then 0 else n - a := by
  sorry

theorem reflect_involutive (n : ℕ) : Function.Involutive (reflect (n := n)) := by
  sorry

/-- The second inequality of (S) for the DCT-II, `‖(B - J_n)ᵀ x‖² ≤ ‖x‖² / n`. -/
theorem dct_sum_sq_transpose_le (n : ℕ) (x : Fin n → ℝ) :
    ∑ i, (∑ a, (dct n a i ^ 2 - 1 / (n : ℝ)) * x a) ^ 2 ≤ 1 / (n : ℝ) * ∑ a, x a ^ 2 := by
  sorry

/-- **The DCT-II satisfies (S)** with `K = √2`, `L = 1` at every order. -/
theorem dct_entryBounds (n : ℕ) : EntryBounds (dct n) (√2) 1 := by
  sorry

/-- (S) for the DCT-II in the signed coordinates `U = H diag(σ)` of Corollary `cor:dct`. -/
theorem dct_entryBounds_signs (n : ℕ) {σ : Fin n → ℝ} (hσ : ∀ i, σ i ^ 2 = 1) :
    EntryBounds (dct n * Matrix.diagonal σ) (√2) 1 := by
  sorry

end SamplingBP

end
