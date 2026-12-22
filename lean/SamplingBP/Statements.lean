module

public import SamplingBP.Variance

/-!
# Frozen target statements

Each target is a proposition with no free hypothesis.  `SamplingBP/Theorems.lean` states the theorems
with these types.  Nothing here assumes the entry bounds (S) of the paper, random signs, any property of
`Δ`, or a subsequence chosen in advance.
-/

@[expose] public noncomputable section

namespace SamplingBP

open Filter Topology

/-- The support density of the explicit bad pair attached to a persistent cosine `c`. -/
def badRho (c : ℝ) : ℝ := 1 - c ^ 2 / 8

/-- The row density of the explicit bad pair: halfway between the curve and `1`. -/
def badDelta (c : ℝ) : ℝ := (1 + Delta (badRho c)) / 2

/-- Theorem A, (3) ⇒ (1), fixed counts. -/
def NecessityFixedCount : Prop :=
  ∀ A : TransformSeq, A.FixedCountSucceedsAboveCurve → A.Diffuse

/-- Theorem A, (3) ⇒ (1), Bernoulli sampling at constant rates. -/
def NecessityBernoulli : Prop :=
  ∀ A : TransformSeq, A.BernoulliSucceedsAboveCurve → A.Diffuse

/-- Theorem A, (3) ⇒ (1), Bernoulli sampling with rates tending to the limits.  Its hypothesis is
stronger than that of `NecessityBernoulli`, so it is the weaker statement; it is listed separately
because the paper's sampling model allows varying rates. -/
def NecessityBernoulliRates : Prop :=
  ∀ A : TransformSeq, A.BernoulliRatesSucceedAboveCurve → A.Diffuse

/-- Contrapositive at fixed counts.  A sequence that is not diffuse has a cosine `c` that persists
infinitely often; the pair `(badRho c, badDelta c)` is interior and above the curve; and, for all
admissible sizes, at all large indices carrying that cosine the probability of strict failure is at
least `(1 - badDelta c) / 2`. -/
def FailureFixedCountOfNotDiffuse : Prop :=
  ∀ A : TransformSeq, ¬ A.Diffuse →
    ∃ c : ℝ, 0 < c ∧ c ≤ 1 ∧ (∃ᶠ j in atTop, A.HasRowCorr c j) ∧
      badRho c ∈ Set.Ioo (0 : ℝ) 1 ∧ badDelta c ∈ Set.Ioo (0 : ℝ) 1 ∧
      Delta (badRho c) < badDelta c ∧
      ∀ m k : ℕ → ℕ, A.SizesTendTo m (badDelta c) → A.SizesTendTo k (badRho c) →
        ∀ᶠ j in atTop, A.HasRowCorr c j →
          (1 - badDelta c) / 2 ≤ A.failureProbFixed j (m j) (k j)

/-- Contrapositive for Bernoulli sampling; constant rates are a special case. -/
def FailureBernoulliOfNotDiffuse : Prop :=
  ∀ A : TransformSeq, ¬ A.Diffuse →
    ∃ c : ℝ, 0 < c ∧ c ≤ 1 ∧ (∃ᶠ j in atTop, A.HasRowCorr c j) ∧
      badRho c ∈ Set.Ioo (0 : ℝ) 1 ∧ badDelta c ∈ Set.Ioo (0 : ℝ) 1 ∧
      Delta (badRho c) < badDelta c ∧
      ∀ p q : ℕ → ℝ, RatesTendTo p (badDelta c) → RatesTendTo q (badRho c) →
        ∀ᶠ j in atTop, A.HasRowCorr c j →
          (1 - badDelta c) / 2 ≤ A.failureProbBernoulli j (p j) (q j)

/-- The one-step statistic concentrates at `p` exactly when the sequence is diffuse, for each fixed
Bernoulli rate `p` in `(0, 1)`. -/
def DiagnosticIffDiffuseBernoulli : Prop :=
  ∀ A : TransformSeq, ∀ p : ℝ, p ∈ Set.Ioo (0 : ℝ) 1 →
    (A.DiagStatTendsToBernoulli p ↔ A.Diffuse)

/-- The same at fixed counts with limiting fraction `δ` in `(0, 1)`. -/
def DiagnosticIffDiffuseFixedCount : Prop :=
  ∀ A : TransformSeq, ∀ δ : ℝ, δ ∈ Set.Ioo (0 : ℝ) 1 → ∀ m : ℕ → ℕ, A.SizesTendTo m δ →
    (A.DiagStatTendsToFixedCount m δ ↔ A.Diffuse)

end SamplingBP

end
