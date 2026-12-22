module

public import Mathlib

/-!
# The orthonormal DCT-II

§10.1 of the paper: `H 0 i = 1/√n` and `H a i = √(2/n) cos(π a (i + 1/2) / n)` for `a > 0`,
at every order `n`.
-/

@[expose] public section

namespace SamplingBP

open Real

/-- The real orthonormal DCT-II of order `n`. -/
noncomputable def dct (n : ℕ) : Matrix (Fin n) (Fin n) ℝ :=
  Matrix.of fun a i =>
    if (a : ℕ) = 0 then 1 / √(n : ℝ)
    else √(2 / (n : ℝ)) * cos (π * (a : ℕ) * ((i : ℕ) + 1 / 2) / n)

theorem dct_of_eq_zero {n : ℕ} {a : Fin n} (ha : (a : ℕ) = 0) (i : Fin n) :
    dct n a i = 1 / √(n : ℝ) := by
  simp only [dct, Matrix.of_apply, ite_eq_left ha]

theorem dct_of_ne_zero {n : ℕ} {a : Fin n} (ha : (a : ℕ) ≠ 0) (i : Fin n) :
    dct n a i = √(2 / (n : ℝ)) * cos (π * (a : ℕ) * ((i : ℕ) + 1 / 2) / n) := by
  simp only [dct, Matrix.of_apply, ite_eq_right ha]

/-- The first inequality of (S) for the DCT-II, with `K = √2`. -/
theorem abs_dct_le (n : ℕ) (a i : Fin n) : |dct n a i| ≤ √2 / √(n : ℝ) := by
  by_cases ha : (a : ℕ) = 0
  · rw [dct_of_eq_zero ha, abs_of_nonneg (by positivity)]
    exact div_le_div_of_nonneg_right (Real.one_le_sqrt.2 one_le_two) (sqrt_nonneg _)
  · rw [dct_of_ne_zero ha, abs_mul, abs_of_nonneg (sqrt_nonneg _), sqrt_div zero_le_two]
    exact mul_le_of_le_one_right (by positivity) (abs_cos_le_one _)

/-- Row zero of `B - J_n` vanishes. -/
theorem dct_sq_sub_of_eq_zero {n : ℕ} {a : Fin n} (ha : (a : ℕ) = 0) (i : Fin n) :
    dct n a i ^ 2 - 1 / (n : ℝ) = 0 := by
  rw [dct_of_eq_zero ha, div_pow, one_pow, sq_sqrt (Nat.cast_nonneg n), sub_self]

/-- The other entries of `B - J_n` are `cos(2π a (i + 1/2) / n) / n`. -/
theorem dct_sq_sub_of_ne_zero {n : ℕ} {a : Fin n} (ha : (a : ℕ) ≠ 0) (i : Fin n) :
    dct n a i ^ 2 - 1 / (n : ℝ) =
      1 / (n : ℝ) * cos (2 * (π * (a : ℕ) * ((i : ℕ) + 1 / 2) / n)) := by
  rw [dct_of_ne_zero ha, mul_pow, sq_sqrt (by positivity), cos_two_mul]
  ring

end SamplingBP

end
