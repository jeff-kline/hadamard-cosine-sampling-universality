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
  simp [cosSum]

theorem cosSum_natCast (n m : ℕ) :
    cosSum n (m : ℤ) = ∑ i : Fin n, cos (π * (m : ℕ) * ((i : ℕ) + 1 / 2) / n) := by
  simp only [cosSum, Int.cast_natCast]

/-- The cosine sum vanishes at every frequency `0 < |l| < 2n`. -/
theorem cosSum_eq_zero {n : ℕ} {l : ℤ} (hl : l ≠ 0) (h1 : -(2 * (n : ℤ)) < l)
    (h2 : l < 2 * (n : ℤ)) : cosSum n l = 0 := by
  have hn : (0 : ℝ) < n := by exact_mod_cast (show 0 < n by omega)
  obtain ⟨x, hx⟩ : ∃ x : ℝ, x = π * l / n := ⟨_, rfl⟩
  have hterm : ∀ i : ℕ, cos (π * l * ((i : ℝ) + 1 / 2) / n) = cos (((i : ℝ) + 1 / 2) * x) :=
    fun i => by
      rw [hx]
      ring_nf
  have step : ∀ i : ℕ, 2 * sin (x / 2) * cos (((i : ℝ) + 1 / 2) * x)
      = sin (((i + 1 : ℕ) : ℝ) * x) - sin ((i : ℝ) * x) := fun i => by
    rw [sin_sub_sin]
    push_cast
    ring_nf
  have htel : 2 * sin (x / 2) * cosSum n l = sin ((n : ℝ) * x) := by
    unfold cosSum
    rw [Fin.sum_univ_eq_sum_range (fun i : ℕ => cos (π * l * ((i : ℝ) + 1 / 2) / n)) n,
      Finset.mul_sum]
    simp only [hterm, step]
    rw [Finset.sum_range_sub (fun i : ℕ => sin ((i : ℝ) * x)) n]
    simp
  have hnx : (n : ℝ) * x = l * π := by
    rw [hx, mul_div_cancel₀ _ hn.ne', mul_comm]
  rw [hnx, sin_int_mul_pi] at htel
  have hsin : sin (x / 2) ≠ 0 := by
    have hl1 : -(2 * (n : ℝ)) < l := by exact_mod_cast h1
    have hl2 : (l : ℝ) < 2 * n := by exact_mod_cast h2
    have h2n : (0 : ℝ) < 2 * n := by positivity
    have hx2 : x / 2 = π * (l / (2 * n)) := by
      rw [hx]
      ring
    have hlt : (l : ℝ) / (2 * n) < 1 := by
      rw [div_lt_one h2n]
      exact hl2
    have hgt : -1 < (l : ℝ) / (2 * n) := by
      rw [lt_div_iff₀ h2n]
      linarith
    have hlow : -π < x / 2 := by
      rw [hx2]
      nlinarith [mul_pos pi_pos (show (0 : ℝ) < 1 + l / (2 * n) by linarith)]
    have hup : x / 2 < π := by
      rw [hx2]
      nlinarith [mul_pos pi_pos (show (0 : ℝ) < 1 - l / (2 * n) by linarith)]
    rw [Ne, sin_eq_zero_iff_of_lt_of_lt hlow hup, hx2]
    exact mul_ne_zero pi_ne_zero (div_ne_zero (by exact_mod_cast hl) h2n.ne')
  exact (mul_eq_zero.1 htel).resolve_left (mul_ne_zero two_ne_zero hsin)

/-- At the alias frequency `2n` the half-step phase gives `-1` in every term. -/
theorem cosSum_two_mul (n : ℕ) : cosSum n (2 * (n : ℤ)) = -(n : ℝ) := by
  have h : ∀ i : Fin n,
      cos (π * ((2 * (n : ℤ) : ℤ) : ℝ) * (((i : ℕ) : ℝ) + 1 / 2) / n) = -1 := fun i => by
    have hn : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.2 (by have := i.isLt; omega)
    have h1 : (n : ℝ) / n = 1 := div_self hn
    have key : π * ((2 * (n : ℤ) : ℤ) : ℝ) * (((i : ℕ) : ℝ) + 1 / 2) / n
        = ((i : ℕ) : ℝ) * (2 * π) + π := by
      push_cast
      linear_combination (π * (2 * ((i : ℕ) : ℝ) + 1)) * h1
    rw [key, cos_nat_mul_two_pi_add_pi]
  unfold cosSum
  rw [Finset.sum_congr rfl fun i _ => h i]
  simp

/-- A shift of the frequency by `2n` changes the sign. -/
theorem cosSum_add_two_mul (n : ℕ) (l : ℤ) : cosSum n (l + 2 * (n : ℤ)) = -cosSum n l := by
  unfold cosSum
  rw [← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  have hn : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.2 (by have := i.isLt; omega)
  have h1 : (n : ℝ) / n = 1 := div_self hn
  have key : π * ((l + 2 * (n : ℤ) : ℤ) : ℝ) * (((i : ℕ) : ℝ) + 1 / 2) / n
      = π * l * (((i : ℕ) : ℝ) + 1 / 2) / n + π + ((i : ℕ) : ℝ) * (2 * π) := by
    push_cast
    linear_combination (π * (2 * ((i : ℕ) : ℝ) + 1)) * h1
  rw [key, cos_add_nat_mul_two_pi, cos_add_pi]

/-- Product-to-sum formula for two half-step cosine rows. -/
theorem sum_cos_mul_cos (n a c : ℕ) :
    ∑ i : Fin n, cos (π * (a : ℕ) * ((i : ℕ) + 1 / 2) / n)
        * cos (π * (c : ℕ) * ((i : ℕ) + 1 / 2) / n)
      = (cosSum n ((a : ℤ) - c) + cosSum n ((a : ℤ) + c)) / 2 := by
  unfold cosSum
  rw [← Finset.sum_add_distrib, Finset.sum_div]
  refine Finset.sum_congr rfl fun i _ => ?_
  have h1 : π * (((a : ℤ) - c : ℤ) : ℝ) * (((i : ℕ) : ℝ) + 1 / 2) / n
      = π * (a : ℕ) * (((i : ℕ) : ℝ) + 1 / 2) / n
        - π * (c : ℕ) * (((i : ℕ) : ℝ) + 1 / 2) / n := by
    push_cast
    ring
  have h2 : π * (((a : ℤ) + c : ℤ) : ℝ) * (((i : ℕ) : ℝ) + 1 / 2) / n
      = π * (a : ℕ) * (((i : ℕ) : ℝ) + 1 / 2) / n
        + π * (c : ℕ) * (((i : ℕ) : ℝ) + 1 / 2) / n := by
    push_cast
    ring
  rw [h1, h2, cos_sub, cos_add]
  ring

end SamplingBP

end
