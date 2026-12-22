module

public import Mathlib

/-!
# Half-step cosine sums

`cosSum n l = ∑_{i < n} cos(π l (i + 1/2) / n)` for an integer frequency `l` (§10.1). The sums are
evaluated by the real telescoping identity for sines; no complex numbers are used.
-/

@[expose] public section

namespace SamplingBP

open Real

/-- The half-step cosine sum of order `n` at frequency `l`. -/
noncomputable def cosSum (n : ℕ) (l : ℤ) : ℝ :=
  ∑ i : Fin n, cos (π * l * ((i : ℕ) + 1 / 2) / n)

theorem cosSum_zero (n : ℕ) : cosSum n 0 = n := by
  sorry

theorem cosSum_natCast (n m : ℕ) :
    cosSum n (m : ℤ) = ∑ i : Fin n, cos (π * (m : ℕ) * ((i : ℕ) + 1 / 2) / n) := by
  sorry

/-- The cosine sum vanishes at every frequency `0 < |l| < 2n`. -/
theorem cosSum_eq_zero {n : ℕ} {l : ℤ} (hl : l ≠ 0) (h1 : -(2 * (n : ℤ)) < l)
    (h2 : l < 2 * (n : ℤ)) : cosSum n l = 0 := by
  sorry

/-- At the alias frequency `2n` the half-step phase gives `-1` in every term. -/
theorem cosSum_two_mul (n : ℕ) : cosSum n (2 * (n : ℤ)) = -(n : ℝ) := by
  sorry

/-- A shift of the frequency by `2n` changes the sign. -/
theorem cosSum_add_two_mul (n : ℕ) (l : ℤ) : cosSum n (l + 2 * (n : ℤ)) = -cosSum n l := by
  sorry

/-- Product-to-sum formula for two half-step cosine rows. -/
theorem sum_cos_mul_cos (n a c : ℕ) :
    ∑ i : Fin n, cos (π * (a : ℕ) * ((i : ℕ) + 1 / 2) / n)
        * cos (π * (c : ℕ) * ((i : ℕ) + 1 / 2) / n)
      = (cosSum n ((a : ℤ) - c) + cosSum n ((a : ℤ) + c)) / 2 := by
  sorry

end SamplingBP

end
