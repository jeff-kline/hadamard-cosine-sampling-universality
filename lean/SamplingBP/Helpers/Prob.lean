module

public import SamplingBP.Masks

/-!
# Monotonicity and union bounds for the finite weighted sums
-/

@[expose] public section

namespace SamplingBP.Obstruction

variable {n : ℕ} {wR wS : Finset (Fin n) → ℝ}

theorem prob_mono {w : Finset (Fin n) → ℝ} (hw : ∀ T, 0 ≤ w T) {E F : Finset (Fin n) → Prop}
    (h : ∀ T, E T → F T) : prob w E ≤ prob w F := by
  classical
  unfold prob
  refine Finset.sum_le_sum fun T _ => ?_
  by_cases hE : E T
  · rw [ite_eq_left hE, ite_eq_left (h T hE)]
  · rw [ite_eq_right hE]
    split_ifs
    exacts [hw T, le_rfl]

theorem one_sub_le_prob₂ (hR0 : ∀ T, 0 ≤ wR T) (hS0 : ∀ T, 0 ≤ wS T) (hR1 : ∑ T, wR T = 1)
    (hS1 : ∑ T, wS T = 1) {A B : Finset (Fin n) → Prop}
    {E : Finset (Fin n) → Finset (Fin n) → Prop} (h : ∀ R S, ¬ A R → ¬ B S → E R S) :
    1 - prob wR A - prob wS B ≤ prob₂ wR wS E := by
  classical
  unfold prob prob₂
  have key : ∑ R, ∑ S, (wR R * wS S - (if A R then wR R else 0) * wS S
        - wR R * (if B S then wS S else 0))
      = 1 - (∑ R, if A R then wR R else 0) - ∑ S, if B S then wS S else 0 := by
    simp only [Finset.sum_sub_distrib, ← Finset.sum_mul_sum, hR1, hS1, one_mul, mul_one]
  rw [← key]
  refine Finset.sum_le_sum fun R _ => Finset.sum_le_sum fun S _ => ?_
  have hw : 0 ≤ wR R * wS S := mul_nonneg (hR0 R) (hS0 S)
  by_cases hA : A R
  · by_cases hB : B S <;> by_cases hE : E R S <;> simp [hA, hB, hE, hw]
  · by_cases hB : B S
    · by_cases hE : E R S <;> simp [hA, hB, hE, hw]
    · simp [hA, hB, h R S hA hB]

theorem prob₂_le_add (hR0 : ∀ T, 0 ≤ wR T) (hS0 : ∀ T, 0 ≤ wS T) (hR1 : ∑ T, wR T = 1)
    (hS1 : ∑ T, wS T = 1) {A B : Finset (Fin n) → Prop}
    {E : Finset (Fin n) → Finset (Fin n) → Prop} (h : ∀ R S, E R S → A R ∨ B S) :
    prob₂ wR wS E ≤ prob wR A + prob wS B := by
  classical
  unfold prob prob₂
  have key : ∑ R, ∑ S, ((if A R then wR R else 0) * wS S + wR R * (if B S then wS S else 0))
      = (∑ R, if A R then wR R else 0) + ∑ S, if B S then wS S else 0 := by
    simp only [Finset.sum_add_distrib, ← Finset.sum_mul_sum, hR1, hS1, one_mul, mul_one]
  rw [← key]
  refine Finset.sum_le_sum fun R _ => Finset.sum_le_sum fun S _ => ?_
  have hw : 0 ≤ wR R * wS S := mul_nonneg (hR0 R) (hS0 S)
  by_cases hE : E R S
  · rcases h R S hE with hA | hB
    · by_cases hB : B S <;> simp [hA, hB, hE, hw]
    · by_cases hA : A R <;> simp [hA, hB, hE, hw]
  · by_cases hA : A R <;> by_cases hB : B S <;> simp [hA, hB, hE, hw]

theorem prob₂_add_le_one (hR0 : ∀ T, 0 ≤ wR T) (hS0 : ∀ T, 0 ≤ wS T) (hR1 : ∑ T, wR T = 1)
    (hS1 : ∑ T, wS T = 1) {E F : Finset (Fin n) → Finset (Fin n) → Prop}
    (h : ∀ R S, E R S → ¬ F R S) : prob₂ wR wS E + prob₂ wR wS F ≤ 1 := by
  classical
  unfold prob₂
  have key : ∑ R, ∑ S, wR R * wS S = 1 := by
    rw [← Finset.sum_mul_sum, hR1, hS1, one_mul]
  rw [← key, ← Finset.sum_add_distrib]
  refine Finset.sum_le_sum fun R _ => ?_
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_le_sum fun S _ => ?_
  have hw : 0 ≤ wR R * wS S := mul_nonneg (hR0 R) (hS0 S)
  by_cases hE : E R S
  · simp [hE, h R S hE]
  · by_cases hF : F R S <;> simp [hE, hF, hw]

end SamplingBP.Obstruction

end
