module

public import SamplingBP.BP
public import SamplingBP.Masks
public import SamplingBP.Curve

/-!
# Sequences of transforms, diffuseness and the phase diagram

A sequence has dimensions `n j → ∞`, a real orthogonal matrix `H j` and a sign vector `σ j` of each order.
The transforms and the signs are data of the sequence, so they are fixed before any density is chosen.
-/

@[expose] public noncomputable section

namespace SamplingBP

open Filter Topology

/-- A sequence of real orthogonal transforms with prescribed signs, along dimensions tending to
infinity. -/
structure TransformSeq where
  /-- The dimensions. -/
  n : ℕ → ℕ
  /-- Every dimension is positive. -/
  n_pos : ∀ j, 0 < n j
  /-- The dimensions tend to infinity. -/
  n_tendsto : Tendsto n atTop atTop
  /-- The transforms. -/
  H : ∀ j, Matrix (Fin (n j)) (Fin (n j)) ℝ
  /-- Each transform is orthogonal. -/
  orth : ∀ j, IsOrthogonalMatrix (H j)
  /-- The prescribed signs. -/
  σ : ∀ j, Fin (n j) → ℝ
  /-- They are signs. -/
  sign : ∀ j, IsSignVec (σ j)

namespace TransformSeq

variable (A : TransformSeq)

/-- The unnormalized correlation `(H σ)_a` of the signs with row `a`. -/
def rowCorr (j : ℕ) (a : Fin (A.n j)) : ℝ := ∑ i, A.H j a i * A.σ j i

/-- Some row of the `j`-th transform has absolute cosine at least `c` with the signs. -/
def HasRowCorr (c : ℝ) (j : ℕ) : Prop := ∃ a, c * Real.sqrt (A.n j) ≤ |A.rowCorr j a|

/-- Diffuseness: all row cosines are eventually uniformly small. -/
def Diffuse : Prop :=
  ∀ ε : ℝ, 0 < ε → ∀ᶠ j in atTop, ∀ a, |A.rowCorr j a| ≤ ε * Real.sqrt (A.n j)

/-- The largest absolute row cosine `γ_n = ‖H σ‖_∞ / √n`. -/
def gamma (j : ℕ) : ℝ :=
  Finset.univ.sup' ⟨⟨0, A.n_pos j⟩, Finset.mem_univ _⟩ (fun a => |A.rowCorr j a|)
    / Real.sqrt (A.n j)

/-- Probability of success when `m` rows and a support of size `k` are drawn uniformly. -/
def successProbFixed (j m k : ℕ) : ℝ :=
  prob₂ (fixedCountWeight (A.n j) m) (fixedCountWeight (A.n j) k)
    (fun R S => Success (A.H j) (A.σ j) R S)

/-- Probability of strict failure when `m` rows and a support of size `k` are drawn uniformly. -/
def failureProbFixed (j m k : ℕ) : ℝ :=
  prob₂ (fixedCountWeight (A.n j) m) (fixedCountWeight (A.n j) k)
    (fun R S => StrictFailure (A.H j) (A.σ j) R S)

/-- Probability of success for Bernoulli row rate `p` and Bernoulli support rate `q`. -/
def successProbBernoulli (j : ℕ) (p q : ℝ) : ℝ :=
  prob₂ (bernoulliWeight (A.n j) p) (bernoulliWeight (A.n j) q)
    (fun R S => Success (A.H j) (A.σ j) R S)

/-- Probability of strict failure for Bernoulli row rate `p` and Bernoulli support rate `q`. -/
def failureProbBernoulli (j : ℕ) (p q : ℝ) : ℝ :=
  prob₂ (bernoulliWeight (A.n j) p) (bernoulliWeight (A.n j) q)
    (fun R S => StrictFailure (A.H j) (A.σ j) R S)

/-- Admissible sample sizes with limiting density `d`. -/
def SizesTendTo (m : ℕ → ℕ) (d : ℝ) : Prop :=
  (∀ j, m j ≤ A.n j) ∧ Tendsto (fun j => (m j : ℝ) / (A.n j : ℝ)) atTop (𝓝 d)

end TransformSeq

/-- Admissible Bernoulli rates with limit `d`. -/
def RatesTendTo (p : ℕ → ℝ) (d : ℝ) : Prop :=
  (∀ j, p j ∈ Set.Icc (0 : ℝ) 1) ∧ Tendsto p atTop (𝓝 d)

namespace TransformSeq

variable (A : TransformSeq)

/-- Statement (3) of Theorem A for fixed counts: success at every interior density pair above the
curve, along all admissible sizes. -/
def FixedCountSucceedsAboveCurve : Prop :=
  ∀ ρ δ : ℝ, ρ ∈ Set.Ioo (0 : ℝ) 1 → δ ∈ Set.Ioo (0 : ℝ) 1 → Delta ρ < δ →
    ∀ m k : ℕ → ℕ, A.SizesTendTo m δ → A.SizesTendTo k ρ →
      Tendsto (fun j => A.successProbFixed j (m j) (k j)) atTop (𝓝 1)

/-- Statement (3) of Theorem A for Bernoulli sampling at constant rates. -/
def BernoulliSucceedsAboveCurve : Prop :=
  ∀ ρ δ : ℝ, ρ ∈ Set.Ioo (0 : ℝ) 1 → δ ∈ Set.Ioo (0 : ℝ) 1 → Delta ρ < δ →
    Tendsto (fun j => A.successProbBernoulli j δ ρ) atTop (𝓝 1)

/-- Statement (3) of Theorem A for Bernoulli sampling at all rates with the given limits. -/
def BernoulliRatesSucceedAboveCurve : Prop :=
  ∀ ρ δ : ℝ, ρ ∈ Set.Ioo (0 : ℝ) 1 → δ ∈ Set.Ioo (0 : ℝ) 1 → Delta ρ < δ →
    ∀ p q : ℕ → ℝ, RatesTendTo p δ → RatesTendTo q ρ →
      Tendsto (fun j => A.successProbBernoulli j (p j) (q j)) atTop (𝓝 1)

end TransformSeq

end SamplingBP

end
