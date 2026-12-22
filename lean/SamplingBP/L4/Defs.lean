module

public import SamplingBP.Diagram

/-!
# Conditional sufficiency: vocabulary

Certificates, the spectral gap, the approximate witness and quantified repair (§5, §6 and §7.1–§7.3 of
the paper).  All are finite-dimensional properties; no analytic statement is assumed here.
-/

@[expose] public noncomputable section

namespace SamplingBP

variable {n : ℕ}

/-- The row space of the measured rows. -/
def rowSpan (H : Matrix (Fin n) (Fin n) ℝ) (R : Finset (Fin n)) : Submodule ℝ (Fin n → ℝ) :=
  Submodule.span ℝ ((fun a => H a) '' (↑R : Set (Fin n)))

/-- A dual certificate with margin `t`: a row-space vector equal to the signs on the support and of
modulus at most `1 - t` elsewhere. -/
def IsCert (H : Matrix (Fin n) (Fin n) ℝ) (σ : Fin n → ℝ) (R S : Finset (Fin n)) (t : ℝ)
    (w : Fin n → ℝ) : Prop :=
  w ∈ rowSpan H R ∧ (∀ i ∈ S, w i = σ i) ∧ ∀ i, i ∉ S → |w i| ≤ 1 - t

/-- The spectral gap `‖S Q S‖ ≤ 1 - c`, with `Q` the projection off the measured rows: for every
vector supported on `S`, the unmeasured coefficients carry at most `1 - c` of its energy. -/
def GapOn (H : Matrix (Fin n) (Fin n) ℝ) (R S : Finset (Fin n)) (c : ℝ) : Prop :=
  ∀ x : Fin n → ℝ, (∀ i, i ∉ S → x i = 0) →
    ∑ a ∈ Rᶜ, (H.mulVec x a) ^ 2 ≤ (1 - c) * ∑ i, x i ^ 2

/-- `w` is within `η √n` in Euclidean norm of a vector equal to `B σ` on the support and of modulus at
most `τ` elsewhere. -/
def ApproxShape (σ : Fin n → ℝ) (S : Finset (Fin n)) (B τ η : ℝ) (w : Fin n → ℝ) : Prop :=
  ∃ g : Fin n → ℝ, (∀ i ∈ S, g i = B * σ i) ∧ (∀ i, i ∉ S → |g i| ≤ τ) ∧
    ∑ i, (w i - g i) ^ 2 ≤ η ^ 2 * n

/-- Quantified repair: each eligible residual `r`, fixed before the reserve, is repaired to within `t`
by most reserves drawn at rate `β`. -/
def RepairGood (H : Matrix (Fin n) (Fin n) ℝ) (R₀ S : Finset (Fin n)) (β v₀ t ε : ℝ) : Prop :=
  ∀ r : Fin n → ℝ, (∀ i ∈ S, r i = 0) → ∑ i, r i ^ 2 ≤ n * v₀ →
    1 - ε ≤ prob (bernoulliWeight n β) (fun Rr =>
      ∃ u ∈ rowSpan H (R₀ ∪ Rr), (∀ i ∈ S, u i = 0) ∧ ∀ i, |r i - u i| ≤ t)

end SamplingBP

end
