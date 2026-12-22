module

public import SamplingBP.Basic

/-!
# The finite model

Signals are functions `Fin n → ℝ`, transforms are real square matrices, and a set of measured rows is a
`Finset (Fin n)`.  This file formalizes the "Sampling and basis pursuit" paragraph of Section 2 of the
paper, apart from the optimization problem itself (`SamplingBP/BP.lean`) and the two sampling laws
(`SamplingBP/Masks.lean`).
-/

@[expose] public noncomputable section

namespace SamplingBP

variable {n : ℕ}

/-- A prescribed sign vector: every entry is `1` or `-1`, written as `σ i ^ 2 = 1`. -/
def IsSignVec (σ : Fin n → ℝ) : Prop := ∀ i, σ i ^ 2 = 1

/-- A real orthogonal matrix, stated as row orthonormality `H Hᵀ = 1`. -/
def IsOrthogonalMatrix (H : Matrix (Fin n) (Fin n) ℝ) : Prop := H * H.transpose = 1

/-- `y` agrees with `x` on every measured row of `H`. -/
def SameMeasurements (H : Matrix (Fin n) (Fin n) ℝ) (R : Finset (Fin n))
    (x y : Fin n → ℝ) : Prop :=
  ∀ a ∈ R, H.mulVec y a = H.mulVec x a

/-- `h` is a kernel direction of the measured rows. -/
def InKernel (H : Matrix (Fin n) (Fin n) ℝ) (R : Finset (Fin n)) (h : Fin n → ℝ) : Prop :=
  ∀ a ∈ R, H.mulVec h a = 0

/-- The signal with signs `σ` and magnitudes `a` on the support `S`, and zero elsewhere. -/
def signedTarget (σ a : Fin n → ℝ) (S : Finset (Fin n)) : Fin n → ℝ :=
  fun i => if i ∈ S then σ i * a i else 0

/-- Admissible magnitudes: positive on the support.  Values off the support are irrelevant. -/
def Admissible (a : Fin n → ℝ) (S : Finset (Fin n)) : Prop := ∀ i ∈ S, 0 < a i

/-- The class of admissible magnitudes is nonempty, so no event below is vacuous. -/
theorem admissible_nonempty (S : Finset (Fin n)) : ∃ a : Fin n → ℝ, Admissible a S :=
  ⟨fun _ => 1, fun _ _ => one_pos⟩

end SamplingBP

end
