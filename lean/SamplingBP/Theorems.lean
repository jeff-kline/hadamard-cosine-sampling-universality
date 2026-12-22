module

public import SamplingBP.Lemmas
public import SamplingBP.Statements

/-!
# Headline theorems

Each theorem has as its type one of the propositions of `SamplingBP/Statements.lean`.
-/

@[expose] public noncomputable section

namespace SamplingBP

theorem necessity_fixedCount : NecessityFixedCount := by
  sorry

theorem necessity_bernoulli : NecessityBernoulli := by
  sorry

theorem necessity_bernoulli_rates : NecessityBernoulliRates := by
  sorry

theorem failure_fixedCount_of_not_diffuse : FailureFixedCountOfNotDiffuse := by
  sorry

theorem failure_bernoulli_of_not_diffuse : FailureBernoulliOfNotDiffuse := by
  sorry

theorem diagnostic_iff_diffuse_bernoulli : DiagnosticIffDiffuseBernoulli := by
  intro A p hp
  have hp' : p ∈ Set.Icc (0 : ℝ) 1 := ⟨hp.1.le, hp.2.le⟩
  have hpq : 0 < p * (1 - p) := mul_pos hp.1 (sub_pos.2 hp.2)
  have hU : ∀ j, IsOrthogonalMatrix (A.signedMatrix j) := fun j =>
    isOrthogonalMatrix_mul_signs (A.orth j) (A.sign j)
  have hv : ∀ j, ∑ a, (A.rowCorr j a / Real.sqrt (A.n j)) ^ 2 = 1 := fun j =>
    sum_queryVec_sq (A.n_pos j) (hU j)
  have hf : ∀ j (R : Finset (Fin (A.n j))), (diagStat (A.signedMatrix j) R - p) ^ 2 ≤ 1 :=
    fun j R => sq_sub_le_one_of_mem_Icc
      (sum_mem_Icc_of_sum_eq_one _ (fun a => sq_nonneg (queryVec (A.signedMatrix j) a))
        (sum_queryVec_sq (A.n_pos j) (hU j)) R) hp'
  have hm : ∀ j, expect (bernoulliWeight (A.n j) p)
        (fun R => (diagStat (A.signedMatrix j) R - p) ^ 2)
      = p * (1 - p) * ∑ a, (A.rowCorr j a / Real.sqrt (A.n j)) ^ 4 := by
    intro j
    rw [expect_sq_dev _ (sum_bernoulliWeight p), expect_diagStat_bernoulli (A.n_pos j) (hU j),
      sub_self, zero_pow two_ne_zero, add_zero, variance_diagStat_bernoulli]
    rfl
  unfold TransformSeq.DiagStatTendsToBernoulli
  refine (tendsto_prob_iff_tendsto_expect_sq (fun j => bernoulliWeight (A.n j) p)
    (fun j => diagStat (A.signedMatrix j)) p (fun j T => bernoulliWeight_nonneg hp' T)
    (fun _ => sum_bernoulliWeight p) hf).trans ((Filter.tendsto_congr hm).trans ?_)
  rw [A.diffuse_iff_tendsto_fourth hv]
  constructor
  · intro h
    have := h.const_mul (p * (1 - p))⁻¹
    rw [mul_zero] at this
    exact this.congr fun j => inv_mul_cancel_left₀ hpq.ne' _
  · intro h
    have := h.const_mul (p * (1 - p))
    rwa [mul_zero] at this

theorem diagnostic_iff_diffuse_fixedCount : DiagnosticIffDiffuseFixedCount := by
  intro A δ hδ m hm
  obtain ⟨hle, hlim⟩ := hm
  have hδ' : δ ∈ Set.Icc (0 : ℝ) 1 := ⟨hδ.1.le, hδ.2.le⟩
  have hU : ∀ j, IsOrthogonalMatrix (A.signedMatrix j) := fun j =>
    isOrthogonalMatrix_mul_signs (A.orth j) (A.sign j)
  have hv : ∀ j, ∑ a, (A.rowCorr j a / Real.sqrt (A.n j)) ^ 2 = 1 := fun j =>
    sum_queryVec_sq (A.n_pos j) (hU j)
  have hf : ∀ j (R : Finset (Fin (A.n j))), (diagStat (A.signedMatrix j) R - δ) ^ 2 ≤ 1 :=
    fun j R => sq_sub_le_one_of_mem_Icc
      (sum_mem_Icc_of_sum_eq_one _ (fun a => sq_nonneg (queryVec (A.signedMatrix j) a))
        (sum_queryVec_sq (A.n_pos j) (hU j)) R) hδ'
  unfold TransformSeq.DiagStatTendsToFixedCount
  refine (tendsto_prob_iff_tendsto_expect_sq (fun j => fixedCountWeight (A.n j) (m j))
    (fun j => diagStat (A.signedMatrix j)) δ (fun j T => fixedCountWeight_nonneg (m j) T)
    (fun j => sum_fixedCountWeight (hle j)) hf).trans ?_
  rw [A.diffuse_iff_tendsto_fourth hv]
  refine tendsto_fixedCount_msq_iff A.n A.n_tendsto (fun j => (m j : ℝ) / (A.n j : ℝ))
    (fun j => ∑ a, (A.rowCorr j a / Real.sqrt (A.n j)) ^ 4) _ hδ hlim ?_ ?_ ?_ ?_
  · intro j
    exact ⟨div_nonneg (Nat.cast_nonneg _) (Nat.cast_nonneg _),
      div_le_one_of_le₀ (Nat.cast_le.2 (hle j)) (Nat.cast_nonneg _)⟩
  · intro j
    exact Finset.sum_nonneg fun a _ => Even.pow_nonneg ⟨2, rfl⟩ _
  · intro j
    exact one_le_card_mul_sum_pow_four _ (hv j)
  · intro j hj
    rw [expect_sq_dev _ (sum_fixedCountWeight (hle j)),
      expect_diagStat_fixedCount (A.n_pos j) (hle j) (hU j),
      variance_diagStat_fixedCount hj (hle j) (hU j)]
    rfl

end SamplingBP

end
