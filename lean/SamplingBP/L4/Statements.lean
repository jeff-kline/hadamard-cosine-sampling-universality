module

public import SamplingBP.L4.Defs

/-!
# The named inputs of the conditional theorems

These are definitions of propositions.  They are used as hypotheses of ordinary theorems in
`SamplingBP/L4/Theorems.lean`; none is asserted here.
-/

@[expose] public noncomputable section

namespace SamplingBP

open Filter Topology

namespace TransformSeq

variable (A : TransformSeq)

/-- Approximate witness above the curve (§7.2–§7.3). -/
def WitnessAbove : Prop :=
  ∀ ρ ∈ Set.Ioo (0 : ℝ) 1, ∃ τ : ℝ, 0 < τ ∧ ∀ lam ∈ Set.Ioo (Delta ρ) 1, ∃ B : ℝ, τ < B ∧
    ∀ η : ℝ, 0 < η → ∀ ε : ℝ, 0 < ε → ∀ᶠ j in atTop,
      1 - ε ≤ prob₂ (bernoulliWeight (A.n j) lam) (bernoulliWeight (A.n j) ρ)
        (fun R₀ S => ∃ w ∈ rowSpan (A.H j) R₀, ApproxShape (A.σ j) S B τ η w)

/-- Spectral gap on the support at the base rate (§5). -/
def GapInput : Prop :=
  ∀ ρ lam : ℝ, 0 < ρ → ρ < lam → lam < 1 → ∃ c : ℝ, 0 < c ∧ ∀ ε : ℝ, 0 < ε → ∀ᶠ j in atTop,
    1 - ε ≤ prob₂ (bernoulliWeight (A.n j) lam) (bernoulliWeight (A.n j) ρ)
      (fun R₀ S => GapOn (A.H j) R₀ S c)

/-- Quantified repair by an independent reserve (Lemma 6.1).  As in the paper the support rate is
below the base row rate. -/
def RepairInput : Prop :=
  ∀ ρ lam β : ℝ, 0 < ρ → ρ < lam → lam < 1 → β ∈ Set.Ioo (0 : ℝ) 1 → ∀ t : ℝ, 0 < t →
    ∀ ε : ℝ, 0 < ε → ∃ v₀ : ℝ, 0 < v₀ ∧ ∀ᶠ j in atTop,
      1 - ε ≤ prob₂ (bernoulliWeight (A.n j) lam) (bernoulliWeight (A.n j) ρ)
        (fun R₀ S => RepairGood (A.H j) R₀ S β v₀ t ε)

/-- Approximate kernel witness below the curve (§7.3). -/
def WitnessBelow : Prop :=
  ∀ ρ ∈ Set.Ioo (0 : ℝ) 1, ∀ δ ∈ Set.Ioo (0 : ℝ) (Delta ρ), ∃ κ : ℝ, 0 < κ ∧
    ∀ η : ℝ, 0 < η → ∀ ε : ℝ, 0 < ε → ∀ᶠ j in atTop,
      1 - ε ≤ prob₂ (bernoulliWeight (A.n j) δ) (bernoulliWeight (A.n j) ρ)
        (fun R S => ∃ h ∈ rowSpan (A.H j) Rᶜ, ∃ g : Fin (A.n j) → ℝ,
          derivD (A.σ j) S g ≤ -κ * (A.n j : ℝ) ∧
          ∑ i, (h i - g i) ^ 2 ≤ η ^ 2 * (A.n j : ℝ))

end TransformSeq

end SamplingBP

end
