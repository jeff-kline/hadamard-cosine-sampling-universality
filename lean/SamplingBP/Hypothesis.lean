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

/-- Hypothesis (S) with constants `K` and `L`. The operator bound is stated in squared form, so a
negative `L` acts as `|L|`; every use takes `L ≥ 0`. -/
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
  obtain ⟨z, hz⟩ : ∃ z : κ → ℝ, z = fun i => ∑ a, C a i * y a := ⟨_, rfl⟩
  have hzi : ∀ i, ∑ a, C a i * y a = z i := fun i => by rw [hz]
  simp only [hzi]
  have hswap : ∑ i, z i ^ 2 = ∑ a, y a * ∑ i, C a i * z i := by
    calc ∑ i, z i ^ 2 = ∑ i, ∑ a, y a * (C a i * z i) := by
          refine Finset.sum_congr rfl fun i _ => ?_
          have h1 : z i ^ 2 = (∑ a, C a i * y a) * z i := by rw [hzi, sq]
          rw [h1, Finset.sum_mul]
          exact Finset.sum_congr rfl fun a _ => by ring
      _ = ∑ a, ∑ i, y a * (C a i * z i) := Finset.sum_comm
      _ = ∑ a, y a * ∑ i, C a i * z i :=
          Finset.sum_congr rfl fun a _ => (Finset.mul_sum _ _ _).symm
  have hY : 0 ≤ ∑ a, y a ^ 2 := Finset.sum_nonneg fun _ _ => sq_nonneg _
  have hZ : 0 ≤ ∑ i, z i ^ 2 := Finset.sum_nonneg fun _ _ => sq_nonneg _
  have key : (∑ i, z i ^ 2) ^ 2 ≤ (c * ∑ a, y a ^ 2) * ∑ i, z i ^ 2 := by
    calc (∑ i, z i ^ 2) ^ 2 = (∑ a, y a * ∑ i, C a i * z i) ^ 2 := by rw [← hswap]
      _ ≤ (∑ a, y a ^ 2) * ∑ a, (∑ i, C a i * z i) ^ 2 :=
          Finset.sum_mul_sq_le_sq_mul_sq _ _ _
      _ ≤ (∑ a, y a ^ 2) * (c * ∑ i, z i ^ 2) := mul_le_mul_of_nonneg_left (h z) hY
      _ = (c * ∑ a, y a ^ 2) * ∑ i, z i ^ 2 := by ring
  rcases hZ.eq_or_lt with h0 | hpos
  · rw [← h0]
    exact mul_nonneg hc hY
  · rw [sq] at key
    exact le_of_mul_le_mul_right key hpos

/-- (S) follows from the entry bound and the forward operator bound alone. -/
theorem entryBounds_iff_forward {n : ℕ} {U : Matrix (Fin n) (Fin n) ℝ} {K L : ℝ} :
    EntryBounds U K L ↔ (∀ a i, |U a i| ≤ K / √(n : ℝ)) ∧
      (∀ x : Fin n → ℝ,
        ∑ a, (∑ i, (U a i ^ 2 - 1 / (n : ℝ)) * x i) ^ 2 ≤ L ^ 2 / (n : ℝ) * ∑ i, x i ^ 2) := by
  refine ⟨fun h => ⟨h.1, h.2.1⟩, fun h => ⟨h.1, h.2, fun y => ?_⟩⟩
  exact sum_sq_transpose_le (fun a i => U a i ^ 2 - 1 / (n : ℝ)) (by positivity) h.2 y

/-- (S) follows from the entry bound and the transposed operator bound alone. -/
theorem entryBounds_iff_transpose {n : ℕ} {U : Matrix (Fin n) (Fin n) ℝ} {K L : ℝ} :
    EntryBounds U K L ↔ (∀ a i, |U a i| ≤ K / √(n : ℝ)) ∧
      (∀ x : Fin n → ℝ,
        ∑ i, (∑ a, (U a i ^ 2 - 1 / (n : ℝ)) * x a) ^ 2 ≤ L ^ 2 / (n : ℝ) * ∑ a, x a ^ 2) := by
  refine ⟨fun h => ⟨h.1, h.2.2⟩, fun h => ⟨h.1, fun y => ?_, h.2⟩⟩
  exact sum_sq_transpose_le (fun i a => U a i ^ 2 - 1 / (n : ℝ)) (by positivity) h.2 y

/-- Column sign changes preserve both bounds (§2, after eq. (S)). -/
theorem EntryBounds.mul_diagonal_signs {n : ℕ} {U : Matrix (Fin n) (Fin n) ℝ} {K L : ℝ}
    (h : EntryBounds U K L) {σ : Fin n → ℝ} (hσ : ∀ i, σ i ^ 2 = 1) :
    EntryBounds (U * Matrix.diagonal σ) K L := by
  have hsq : ∀ a i, (U * Matrix.diagonal σ) a i ^ 2 = U a i ^ 2 := fun a i => by
    rw [Matrix.mul_diagonal, mul_pow, hσ, mul_one]
  refine ⟨fun a i => ?_, ?_, ?_⟩
  · exact ((sq_eq_sq_iff_abs_eq_abs _ _).1 (hsq a i)).le.trans (h.1 a i)
  · simp only [hsq]
    exact h.2.1
  · simp only [hsq]
    exact h.2.2

end SamplingBP

end
