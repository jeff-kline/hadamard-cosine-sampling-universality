module

public import Mathlib

/-!
# Hypothesis (S)

The two entry bounds of eq. (S), §2 of the paper, for a real square matrix:
`|U a i| ≤ K / √n` and `‖B - J_n‖_op ≤ L / √n`, where `B a i = U a i ^ 2` and every entry of
`J_n` is `1 / n`. The operator norm is stated with explicit Euclidean sums of squares, in both
orientations, and the two orientations are proved equivalent.
-/

@[expose] public section

namespace SamplingBP

/-- Hypothesis (S) with constants `K` and `L`. -/
def EntryBounds {n : ℕ} (U : Matrix (Fin n) (Fin n) ℝ) (K L : ℝ) : Prop :=
  (∀ a i, |U a i| ≤ K / √(n : ℝ)) ∧
  (∀ x : Fin n → ℝ,
    ∑ a, (∑ i, (U a i ^ 2 - 1 / (n : ℝ)) * x i) ^ 2 ≤ L ^ 2 / (n : ℝ) * ∑ i, x i ^ 2) ∧
  (∀ x : Fin n → ℝ,
    ∑ i, (∑ a, (U a i ^ 2 - 1 / (n : ℝ)) * x a) ^ 2 ≤ L ^ 2 / (n : ℝ) * ∑ a, x a ^ 2)

/-- A bound `‖C x‖² ≤ c ‖x‖²` for every `x` implies `‖Cᵀ y‖² ≤ c ‖y‖²` for every `y`. -/
theorem sum_sq_transpose_le {ι κ : Type*} [Fintype ι] [Fintype κ] (C : ι → κ → ℝ) {c : ℝ}
    (hc : 0 ≤ c) (h : ∀ x : κ → ℝ, ∑ a, (∑ i, C a i * x i) ^ 2 ≤ c * ∑ i, x i ^ 2)
    (y : ι → ℝ) : ∑ i, (∑ a, C a i * y a) ^ 2 ≤ c * ∑ a, y a ^ 2 := by
  sorry

/-- (S) follows from the entry bound and the forward operator bound alone. -/
theorem entryBounds_iff_forward {n : ℕ} {U : Matrix (Fin n) (Fin n) ℝ} {K L : ℝ} :
    EntryBounds U K L ↔ (∀ a i, |U a i| ≤ K / √(n : ℝ)) ∧
      (∀ x : Fin n → ℝ,
        ∑ a, (∑ i, (U a i ^ 2 - 1 / (n : ℝ)) * x i) ^ 2 ≤ L ^ 2 / (n : ℝ) * ∑ i, x i ^ 2) := by
  sorry

/-- (S) follows from the entry bound and the transposed operator bound alone. -/
theorem entryBounds_iff_transpose {n : ℕ} {U : Matrix (Fin n) (Fin n) ℝ} {K L : ℝ} :
    EntryBounds U K L ↔ (∀ a i, |U a i| ≤ K / √(n : ℝ)) ∧
      (∀ x : Fin n → ℝ,
        ∑ i, (∑ a, (U a i ^ 2 - 1 / (n : ℝ)) * x a) ^ 2 ≤ L ^ 2 / (n : ℝ) * ∑ a, x a ^ 2) := by
  sorry

/-- Column sign changes preserve both bounds (§2, after eq. (S)). -/
theorem EntryBounds.mul_diagonal_signs {n : ℕ} {U : Matrix (Fin n) (Fin n) ℝ} {K L : ℝ}
    (h : EntryBounds U K L) {σ : Fin n → ℝ} (hσ : ∀ i, σ i ^ 2 = 1) :
    EntryBounds (U * Matrix.diagonal σ) K L := by
  sorry

end SamplingBP

end
