module

public import SamplingBP.Model

/-!
# Facts about a real orthogonal matrix and about signs
-/

@[expose] public section

namespace SamplingBP.Obstruction

variable {n : ℕ} {H : Matrix (Fin n) (Fin n) ℝ}

theorem abs_eq_one_of_sq {s : ℝ} (hs : s ^ 2 = 1) : |s| = 1 := by
  rcases sq_eq_one_iff.mp hs with h | h <;> simp [h]

/-- For a square matrix, row orthonormality implies column orthonormality. -/
theorem transpose_mul_self (hH : IsOrthogonalMatrix H) : H.transpose * H = 1 :=
  mul_eq_one_comm.mp hH

/-- A matrix with orthonormal rows is injective. -/
theorem eq_of_mulVec_eq (hH : IsOrthogonalMatrix H) {x y : Fin n → ℝ}
    (h : H.mulVec x = H.mulVec y) : x = y := by
  have h' := congrArg H.transpose.mulVec h
  rwa [Matrix.mulVec_mulVec, Matrix.mulVec_mulVec, transpose_mul_self hH, Matrix.one_mulVec,
    Matrix.one_mulVec] at h'

/-- Applying `H` to one of its rows gives the corresponding column of the identity. -/
theorem mulVec_row (hH : IsOrthogonalMatrix H) (a b : Fin n) :
    H.mulVec (H a) b = (1 : Matrix (Fin n) (Fin n) ℝ) b a := by
  have h : H * H.transpose = 1 := hH
  rw [← h]
  rfl

/-- Every row has unit Euclidean norm. -/
theorem sum_row_sq (hH : IsOrthogonalMatrix H) (a : Fin n) : ∑ i, H a i ^ 2 = 1 := by
  have h := mulVec_row hH a a
  rw [Matrix.one_apply_eq] at h
  rw [← h]
  exact Finset.sum_congr rfl fun i _ => sq (H a i)

end SamplingBP.Obstruction

end
