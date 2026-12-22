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
  sorry

theorem diagnostic_iff_diffuse_fixedCount : DiagnosticIffDiffuseFixedCount := by
  sorry

end SamplingBP

end
