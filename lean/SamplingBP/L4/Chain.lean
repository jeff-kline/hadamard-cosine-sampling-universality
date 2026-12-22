module

public import SamplingBP.L4.Deterministic
public import SamplingBP.Helpers.Prob

/-!
# Elementary facts on the weighted sums used by the conditional theorems

Monotonicity, the intersection bound, conditioning on the base masks, padding of the row rate, and the
passage from eventual lower bounds to a limit.
-/

@[expose] public section

namespace SamplingBP.L4

open Filter Topology

variable {n : ℕ} {wR wS : Finset (Fin n) → ℝ}

theorem prob₂_mono (hR0 : ∀ T, 0 ≤ wR T) (hS0 : ∀ T, 0 ≤ wS T)
    {E F : Finset (Fin n) → Finset (Fin n) → Prop} (h : ∀ R S, E R S → F R S) :
    prob₂ wR wS E ≤ prob₂ wR wS F := by
  classical
  unfold prob₂
  refine Finset.sum_le_sum fun R _ => Finset.sum_le_sum fun S _ => ?_
  have hw : 0 ≤ wR R * wS S := mul_nonneg (hR0 R) (hS0 S)
  by_cases hE : E R S
  · rw [ite_eq_left hE, ite_eq_left (h R S hE)]
  · rw [ite_eq_right hE]
    split_ifs
    exacts [hw, le_rfl]

theorem sum_sum_weight (hR1 : ∑ T, wR T = 1) (hS1 : ∑ T, wS T = 1) :
    ∑ R, ∑ S, wR R * wS S = 1 := by
  rw [← Finset.sum_mul_sum, hR1, hS1, one_mul]

theorem prob₂_le_one (hR0 : ∀ T, 0 ≤ wR T) (hS0 : ∀ T, 0 ≤ wS T) (hR1 : ∑ T, wR T = 1)
    (hS1 : ∑ T, wS T = 1) (E : Finset (Fin n) → Finset (Fin n) → Prop) :
    prob₂ wR wS E ≤ 1 := by
  classical
  rw [← sum_sum_weight hR1 hS1]
  unfold prob₂
  refine Finset.sum_le_sum fun R _ => Finset.sum_le_sum fun S _ => ?_
  split_ifs
  exacts [le_rfl, mul_nonneg (hR0 R) (hS0 S)]

/-- Intersection bound. -/
theorem prob₂_and (hR0 : ∀ T, 0 ≤ wR T) (hS0 : ∀ T, 0 ≤ wS T) (hR1 : ∑ T, wR T = 1)
    (hS1 : ∑ T, wS T = 1) (E F : Finset (Fin n) → Finset (Fin n) → Prop) :
    prob₂ wR wS E + prob₂ wR wS F - 1 ≤ prob₂ wR wS (fun R S => E R S ∧ F R S) := by
  classical
  rw [← sum_sum_weight hR1 hS1]
  unfold prob₂
  rw [← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
  refine Finset.sum_le_sum fun R _ => ?_
  rw [← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
  refine Finset.sum_le_sum fun S _ => ?_
  have hw : 0 ≤ wR R * wS S := mul_nonneg (hR0 R) (hS0 S)
  split_ifs <;> first | linarith | tauto

theorem prob₂_eq_sum_left (E : Finset (Fin n) → Finset (Fin n) → Prop) :
    prob₂ wR wS E = ∑ R, wR R * prob wS (fun S => E R S) := by
  classical
  unfold prob₂ prob
  refine Finset.sum_congr rfl fun R _ => ?_
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun S _ => ?_
  split_ifs <;> ring

theorem prob₂_eq_sum_right (E : Finset (Fin n) → Finset (Fin n) → Prop) :
    prob₂ wR wS E = ∑ S, wS S * prob wR (fun R => E R S) := by
  classical
  unfold prob₂ prob
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun S _ => ?_
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun R _ => ?_
  split_ifs <;> ring

/-- A lower bound on a good event bounds the average from below. -/
theorem mul_prob₂_le_sum (hR0 : ∀ T, 0 ≤ wR T) (hS0 : ∀ T, 0 ≤ wS T) {a : ℝ}
    {f : Finset (Fin n) → Finset (Fin n) → ℝ} {G : Finset (Fin n) → Finset (Fin n) → Prop}
    (hf : ∀ R S, 0 ≤ f R S) (h : ∀ R S, G R S → a ≤ f R S) :
    a * prob₂ wR wS G ≤ ∑ R, ∑ S, wR R * wS S * f R S := by
  classical
  unfold prob₂
  rw [Finset.mul_sum]
  refine Finset.sum_le_sum fun R _ => ?_
  rw [Finset.mul_sum]
  refine Finset.sum_le_sum fun S _ => ?_
  have hw : 0 ≤ wR R * wS S := mul_nonneg (hR0 R) (hS0 S)
  split_ifs with hG
  · rw [mul_comm a]
    exact mul_le_mul_of_nonneg_left (h R S hG) hw
  · rw [mul_zero]
    exact mul_nonneg hw (hf R S)

/-- Adding independent rows does not decrease the probability of an increasing event. -/
theorem prob_bernoulli_le_pad {b q : ℝ} (hb : b ∈ Set.Icc (0 : ℝ) 1) (hq : q ∈ Set.Icc (0 : ℝ) 1)
    {E : Finset (Fin n) → Prop} (hE : ∀ A B, E A → E (A ∪ B)) :
    prob (bernoulliWeight n b) E ≤ prob (bernoulliWeight n (1 - (1 - b) * (1 - q))) E := by
  have h1 : prob (bernoulliWeight n b) E
      = prob₂ (bernoulliWeight n b) (bernoulliWeight n q) (fun A _ => E A) := by
    classical
    rw [prob₂_eq_sum_left]
    unfold prob
    refine Finset.sum_congr rfl fun A _ => ?_
    split_ifs
    · rw [sum_bernoulliWeight, mul_one]
    · rw [Finset.sum_const_zero, mul_zero]
  rw [h1, ← union_bernoulli b q E]
  exact prob₂_mono (bernoulliWeight_nonneg hb) (bernoulliWeight_nonneg hq) fun A B h => hE A B h

/-- Success at rate `δ` is at least the average, over the base masks, of the probability of success
over the reserve. -/
theorem sum_reserve_le_prob₂ {H : Matrix (Fin n) (Fin n) ℝ} {σ : Fin n → ℝ} {lam β q ρ : ℝ}
    (hlam : lam ∈ Set.Icc (0 : ℝ) 1) (hβ : β ∈ Set.Icc (0 : ℝ) 1) (hq : q ∈ Set.Icc (0 : ℝ) 1)
    (hρ : ρ ∈ Set.Icc (0 : ℝ) 1) :
    ∑ R₀, ∑ S, bernoulliWeight n lam R₀ * bernoulliWeight n ρ S
        * prob (bernoulliWeight n β) (fun Rr => Success H σ (R₀ ∪ Rr) S)
      ≤ prob₂ (bernoulliWeight n (1 - (1 - (1 - (1 - lam) * (1 - β))) * (1 - q)))
          (bernoulliWeight n ρ) (fun R S => Success H σ R S) := by
  have hb : 1 - (1 - lam) * (1 - β) ∈ Set.Icc (0 : ℝ) 1 := by
    have h1 := mul_nonneg (sub_nonneg.mpr hlam.2) (sub_nonneg.mpr hβ.2)
    have h2 : (1 - lam) * (1 - β) ≤ 1 :=
      (mul_le_of_le_one_left (sub_nonneg.mpr hβ.2) (sub_le_self 1 hlam.1)).trans (sub_le_self 1 hβ.1)
    exact ⟨by linarith, by linarith⟩
  rw [Finset.sum_comm, prob₂_eq_sum_right]
  refine Finset.sum_le_sum fun S _ => ?_
  refine le_trans (le_of_eq ?_) (mul_le_mul_of_nonneg_left
    (prob_bernoulli_le_pad hb hq fun A B h => success_mono Finset.subset_union_left h)
    (bernoulliWeight_nonneg hρ S))
  rw [← union_bernoulli lam β, prob₂_eq_sum_left, Finset.mul_sum]
  exact Finset.sum_congr rfl fun R₀ _ => by ring

/-- Values at most `1` that are eventually at least `1 - 4 ε` for every small `ε` tend to `1`. -/
theorem tendsto_one_of_eventually {f : ℕ → ℝ} (hle : ∀ j, f j ≤ 1)
    (h : ∀ ε : ℝ, 0 < ε → ε < 1 → ∀ᶠ j in atTop, 1 - 4 * ε ≤ f j) :
    Tendsto f atTop (𝓝 1) := by
  refine tendsto_order.mpr ⟨fun a ha => ?_, fun b hb =>
    Eventually.of_forall fun j => (hle j).trans_lt hb⟩
  have h0 : 0 < min ((1 - a) / 5) (1 / 2) := lt_min (by linarith) (by norm_num)
  have h1 : min ((1 - a) / 5) (1 / 2) < 1 := (min_le_right _ _).trans_lt (by norm_num)
  refine (h _ h0 h1).mono fun j hj => ?_
  have h2 := min_le_left ((1 - a) / 5) (1 / 2 : ℝ)
  linarith

end SamplingBP.L4

end
