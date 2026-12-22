module

public import SamplingBP.Lemmas
public import SamplingBP.Statements
public import SamplingBP.Helpers.Assembly

/-!
# Headline theorems

Each theorem has as its type one of the propositions of `SamplingBP/Statements.lean`.
-/

@[expose] public noncomputable section

namespace SamplingBP

theorem necessity_fixedCount : NecessityFixedCount := by
  intro A hsucc
  by_contra hA
  obtain ⟨c, hc0, hc1, hfreq⟩ := Obstruction.exists_persistent A hA
  obtain ⟨hρ, hδ, hlt⟩ := Obstruction.bad_pair hc0 hc1
    (fun ρ h => Delta_nonneg (Set.Ioo_subset_Icc_self h)) (fun ρ h => Delta_lt_one h)
  obtain ⟨m, hm⟩ := A.exists_sizesTendTo (Set.Ioo_subset_Icc_self hδ)
  obtain ⟨k, hk⟩ := A.exists_sizesTendTo (Set.Ioo_subset_Icc_self hρ)
  have hf := Obstruction.failure_fixed_eventually A (fun j _ _ h0 h0' h1 h1' a _ hc hcorr =>
      one_sub_le_prob_strictFailure (A.orth j) (A.sign j) h0 h0' h1 h1' a hc hcorr)
    (fun _ k T => fixedCountWeight_nonneg k T) (fun _ _ h => sum_fixedCountWeight h)
    (fun _ _ h a => prob_mem_fixedCount h a) hc0 hδ.2 m k hm hk
  refine Obstruction.false_of_tendsto_one (by linarith [hδ.2])
    (hsucc _ _ hρ hδ hlt m k hm hk) hfreq hf fun j => ?_
  exact Obstruction.prob₂_add_le_one (fun T => fixedCountWeight_nonneg _ T)
    (fun T => fixedCountWeight_nonneg _ T) (sum_fixedCountWeight (hm.1 j))
    (sum_fixedCountWeight (hk.1 j)) fun R S => Obstruction.not_strictFailure_of_success

theorem necessity_bernoulli : NecessityBernoulli := by
  intro A hsucc
  by_contra hA
  obtain ⟨c, hc0, hc1, hfreq⟩ := Obstruction.exists_persistent A hA
  obtain ⟨hρ, hδ, hlt⟩ := Obstruction.bad_pair hc0 hc1
    (fun ρ h => Delta_nonneg (Set.Ioo_subset_Icc_self h)) (fun ρ h => Delta_lt_one h)
  have hf := Obstruction.failure_bernoulli_eventually A (fun j _ _ h0 h0' h1 h1' a _ hc hcorr =>
      one_sub_le_prob_strictFailure (A.orth j) (A.sign j) h0 h0' h1 h1' a hc hcorr)
    (fun _ _ h T => bernoulliWeight_nonneg h T) (fun _ p => sum_bernoulliWeight p)
    (fun _ p a => prob_mem_bernoulli p a) (fun _ _ _ h ht => prob_bernoulli_card_dev_le h ht)
    hc0 hδ.2 _ _ ⟨fun _ => Set.Ioo_subset_Icc_self hδ, tendsto_const_nhds⟩
    ⟨fun _ => Set.Ioo_subset_Icc_self hρ, tendsto_const_nhds⟩
  refine Obstruction.false_of_tendsto_one (by linarith [hδ.2]) (hsucc _ _ hρ hδ hlt) hfreq hf
    fun j => ?_
  exact Obstruction.prob₂_add_le_one
    (fun T => bernoulliWeight_nonneg (Set.Ioo_subset_Icc_self hδ) T)
    (fun T => bernoulliWeight_nonneg (Set.Ioo_subset_Icc_self hρ) T) (sum_bernoulliWeight _)
    (sum_bernoulliWeight _) fun R S => Obstruction.not_strictFailure_of_success

theorem necessity_bernoulli_rates : NecessityBernoulliRates := by
  intro A hsucc
  refine necessity_bernoulli A fun ρ δ hρ hδ hlt => ?_
  exact hsucc ρ δ hρ hδ hlt _ _ ⟨fun _ => Set.Ioo_subset_Icc_self hδ, tendsto_const_nhds⟩
    ⟨fun _ => Set.Ioo_subset_Icc_self hρ, tendsto_const_nhds⟩

theorem failure_fixedCount_of_not_diffuse : FailureFixedCountOfNotDiffuse := by
  intro A hA
  obtain ⟨c, hc0, hc1, hfreq⟩ := Obstruction.exists_persistent A hA
  obtain ⟨hρ, hδ, hlt⟩ := Obstruction.bad_pair hc0 hc1
    (fun ρ h => Delta_nonneg (Set.Ioo_subset_Icc_self h)) (fun ρ h => Delta_lt_one h)
  refine ⟨c, hc0, hc1, hfreq, hρ, hδ, hlt, fun m k hm hk => ?_⟩
  exact Obstruction.failure_fixed_eventually A (fun j _ _ h0 h0' h1 h1' a _ hc hcorr =>
      one_sub_le_prob_strictFailure (A.orth j) (A.sign j) h0 h0' h1 h1' a hc hcorr)
    (fun _ k T => fixedCountWeight_nonneg k T) (fun _ _ h => sum_fixedCountWeight h)
    (fun _ _ h a => prob_mem_fixedCount h a) hc0 hδ.2 m k hm hk

theorem failure_bernoulli_of_not_diffuse : FailureBernoulliOfNotDiffuse := by
  intro A hA
  obtain ⟨c, hc0, hc1, hfreq⟩ := Obstruction.exists_persistent A hA
  obtain ⟨hρ, hδ, hlt⟩ := Obstruction.bad_pair hc0 hc1
    (fun ρ h => Delta_nonneg (Set.Ioo_subset_Icc_self h)) (fun ρ h => Delta_lt_one h)
  refine ⟨c, hc0, hc1, hfreq, hρ, hδ, hlt, fun p q hp hq => ?_⟩
  exact Obstruction.failure_bernoulli_eventually A (fun j _ _ h0 h0' h1 h1' a _ hc hcorr =>
      one_sub_le_prob_strictFailure (A.orth j) (A.sign j) h0 h0' h1 h1' a hc hcorr)
    (fun _ _ h T => bernoulliWeight_nonneg h T) (fun _ p => sum_bernoulliWeight p)
    (fun _ p a => prob_mem_bernoulli p a) (fun _ _ _ h ht => prob_bernoulli_card_dev_le h ht)
    hc0 hδ.2 p q hp hq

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
