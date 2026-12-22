module

public import SamplingBP.L4.Statements

/-!
# The conditional theorems

Success above the curve from three inputs, and strict failure below it from one, for Bernoulli sampling
at constant rates.
-/

@[expose] public noncomputable section

namespace SamplingBP

open Filter Topology

/-- Success above the curve, assuming the witness, the spectral gap and quantified repair. -/
theorem sufficiency_of_inputs (A : TransformSeq) (hW : A.WitnessAbove) (hG : A.GapInput)
    (hR : A.RepairInput) : A.BernoulliSucceedsAboveCurve := by
  sorry

/-- Strict failure below the curve, assuming the kernel witness alone. -/
theorem failure_below_of_input (A : TransformSeq) (hW : A.WitnessBelow) :
    ∀ ρ δ : ℝ, ρ ∈ Set.Ioo (0 : ℝ) 1 → δ ∈ Set.Ioo (0 : ℝ) 1 → δ < Delta ρ →
      Tendsto (fun j => A.failureProbBernoulli j δ ρ) atTop (𝓝 1) := by
  sorry

end SamplingBP

end
