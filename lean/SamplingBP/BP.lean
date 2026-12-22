module

public import SamplingBP.Model

/-!
# Basis pursuit: unique recovery and strict failure

Ordinary real basis pursuit minimizes the `ℓ¹` norm subject to agreement with the measured rows.  No
solver is implemented: the two events are properties of the optimization problem.
-/

@[expose] public noncomputable section

namespace SamplingBP

variable {n : ℕ}

/-- The `ℓ¹` norm. -/
def l1 (x : Fin n → ℝ) : ℝ := ∑ i, |x i|

/-- `x` is the unique minimizer: every other feasible real vector has strictly larger norm. -/
def UniqueMin (H : Matrix (Fin n) (Fin n) ℝ) (R : Finset (Fin n)) (x : Fin n → ℝ) : Prop :=
  ∀ y, SameMeasurements H R x y → y ≠ x → l1 x < l1 y

/-- Some feasible real vector has strictly smaller norm than `x`. -/
def StrictlyBeaten (H : Matrix (Fin n) (Fin n) ℝ) (R : Finset (Fin n)) (x : Fin n → ℝ) : Prop :=
  ∃ y, SameMeasurements H R x y ∧ l1 y < l1 x

/-- Success on the signed support `(σ, S)`: unique recovery for all admissible magnitudes. -/
def Success (H : Matrix (Fin n) (Fin n) ℝ) (σ : Fin n → ℝ) (R S : Finset (Fin n)) : Prop :=
  ∀ a, Admissible a S → UniqueMin H R (signedTarget σ a S)

/-- Strict failure on the signed support `(σ, S)`: for all admissible magnitudes there is a feasible
vector of strictly smaller norm.  The competitor may depend on the magnitudes. -/
def StrictFailure (H : Matrix (Fin n) (Fin n) ℝ) (σ : Fin n → ℝ) (R S : Finset (Fin n)) : Prop :=
  ∀ a, Admissible a S → StrictlyBeaten H R (signedTarget σ a S)

/-- The signed derivative `D(h) = Σ_{i ∈ S} σ_i h_i + Σ_{i ∉ S} |h_i|`. -/
def derivD (σ : Fin n → ℝ) (S : Finset (Fin n)) (h : Fin n → ℝ) : ℝ :=
  ∑ i ∈ S, σ i * h i + ∑ i ∈ Sᶜ, |h i|

end SamplingBP

end
