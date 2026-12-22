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
  sorry

theorem diagnostic_iff_diffuse_fixedCount : DiagnosticIffDiffuseFixedCount := by
  sorry

end SamplingBP

end
