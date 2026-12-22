module

public import SamplingBP.Basic

/-!
# The Gaussian curve, display (1) of the paper

`Δ(ρ) = inf_{τ ≥ 0} { ρ (1 + τ²) + (1 - ρ) E (|Z| - τ)₊² }` with `Z` standard normal.  The paper writes a
minimum; the infimum agrees with it whenever it is attained.
-/

@[expose] public noncomputable section

namespace SamplingBP

open MeasureTheory ProbabilityTheory

/-- `E (|Z| - τ)₊²` for a standard normal `Z`. -/
def gaussianTail (τ : ℝ) : ℝ :=
  ∫ x, (max (|x| - τ) 0) ^ 2 ∂(gaussianReal 0 1)

/-- The objective of display (1). -/
def curveObjective (ρ τ : ℝ) : ℝ :=
  ρ * (1 + τ ^ 2) + (1 - ρ) * gaussianTail τ

/-- The Gaussian curve `Δ`. -/
def Delta (ρ : ℝ) : ℝ := sInf (curveObjective ρ '' Set.Ici 0)

end SamplingBP

end
