module

public import SamplingBP.Masks

/-!
# Containment probabilities of the two sampling laws

The probability that a sampled set contains a given set `s`, for the fixed-count and Bernoulli laws.
-/

@[expose] public section

namespace SamplingBP

open Finset

variable {n : ℕ}

theorem filter_card_superset (s : Finset (Fin n)) (k : ℕ) :
    ((univ : Finset (Finset (Fin n))).filter fun T => T.card = k ∧ s ⊆ T)
      = ((univ : Finset (Fin n)).powersetCard k).filter (s ⊆ ·) := by
  ext T
  simp

theorem prob_fixedCount_eq_card (k : ℕ) (s : Finset (Fin n)) :
    prob (fixedCountWeight n k) (fun T => s ⊆ T)
      = ((((univ : Finset (Fin n)).powersetCard k).filter (s ⊆ ·)).card : ℝ)
        * ((n.choose k : ℕ) : ℝ)⁻¹ := by
  classical
  unfold prob fixedCountWeight
  rw [← filter_card_superset, ← nsmul_eq_mul, ← sum_const, sum_filter]
  refine sum_congr rfl fun T _ => ?_
  by_cases h1 : T.card = k <;> by_cases h2 : s ⊆ T <;> simp [h1, h2]

theorem prob_fixedCount_superset {k : ℕ} {s : Finset (Fin n)} (hs : s.card ≤ k) :
    prob (fixedCountWeight n k) (fun T => s ⊆ T)
      = (((n - s.card).choose (k - s.card) : ℕ) : ℝ) / ((n.choose k : ℕ) : ℝ) := by
  rw [prob_fixedCount_eq_card, card_filter_powersetCard_subset s univ k (subset_univ _) hs,
    card_univ, Fintype.card_fin, div_eq_mul_inv]

theorem prob_fixedCount_superset_of_lt {k : ℕ} {s : Finset (Fin n)} (hs : k < s.card) :
    prob (fixedCountWeight n k) (fun T => s ⊆ T) = 0 := by
  have h : ((univ : Finset (Fin n)).powersetCard k).filter (s ⊆ ·) = ∅ := by
    refine filter_eq_empty_iff.mpr fun T hT hsT => ?_
    have h1 := card_le_card hsT
    rw [(mem_powersetCard.mp hT).2] at h1
    omega
  rw [prob_fixedCount_eq_card, h]
  simp

theorem sum_bernoulli_superset (p : ℝ) (s : Finset (Fin n)) :
    ∑ T ∈ (univ : Finset (Finset (Fin n))).filter (s ⊆ ·), bernoulliWeight n p T
      = p ^ s.card := by
  have hcard : ((univ : Finset (Fin n)) \ s).card = n - s.card := by
    rw [card_sdiff_of_subset (subset_univ _), card_univ, Fintype.card_fin]
  have h : ∑ T ∈ (univ : Finset (Finset (Fin n))).filter (s ⊆ ·), bernoulliWeight n p T
      = ∑ U ∈ ((univ : Finset (Fin n)) \ s).powerset,
          p ^ s.card * (p ^ U.card * (1 - p) ^ (((univ : Finset (Fin n)) \ s).card - U.card)) := by
    refine sum_nbij' (fun T => T \ s) (fun U => U ∪ s) ?_ ?_ ?_ ?_ ?_
    · intro T _
      exact mem_powerset.mpr (sdiff_subset_sdiff (subset_univ _) Subset.rfl)
    · intro U _
      exact mem_filter.mpr ⟨mem_univ _, subset_union_right⟩
    · intro T hT
      exact sdiff_union_of_subset (mem_filter.mp hT).2
    · intro U hU
      exact union_sdiff_cancel_right
        (disjoint_of_subset_left (mem_powerset.mp hU) sdiff_disjoint)
    · intro T hT
      have hsT : s ⊆ T := (mem_filter.mp hT).2
      have h1 : (T \ s).card = T.card - s.card := card_sdiff_of_subset hsT
      have h2 : s.card ≤ T.card := card_le_card hsT
      have h3 : n - s.card - (T.card - s.card) = n - T.card := by omega
      have h4 : s.card + (T.card - s.card) = T.card := by omega
      unfold bernoulliWeight
      rw [hcard, h1, h3, ← mul_assoc, ← pow_add, h4]
  rw [h, ← mul_sum, sum_pow_mul_eq_add_pow, add_sub_cancel, one_pow, mul_one]

theorem prob_bernoulli_superset (p : ℝ) (s : Finset (Fin n)) :
    prob (bernoulliWeight n p) (fun T => s ⊆ T) = p ^ s.card := by
  classical
  rw [← sum_bernoulli_superset p s, sum_filter]
  unfold prob
  refine sum_congr rfl fun T _ => ?_
  by_cases h : s ⊆ T <;> simp [h]

/-- Expectation of an indicator is the probability of the event. -/
theorem sum_mul_indicator (w : Finset (Fin n) → ℝ) (E : Finset (Fin n) → Prop) [DecidablePred E] :
    ∑ T, w T * (if E T then 1 else 0) = prob w E := by
  classical
  unfold prob
  refine sum_congr rfl fun T _ => ?_
  by_cases h : E T <;> simp [h]

end SamplingBP

end
