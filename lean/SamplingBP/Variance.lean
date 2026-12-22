module

public import SamplingBP.Diagram

/-!
# The one-step diagnostic (§4.4 of the paper, the variance test for Theorem B(i))

For `v = U 1 / √n` with `U` orthogonal the empirical mean of the single query `P 1` is
`M = Σ_{a ∈ R} v_a²`.  With `U = H diag σ` one has `v = H σ / √n`.
-/

@[expose] public noncomputable section

namespace SamplingBP

open Filter Topology

variable {n : ℕ}

/-- The vector `v = U 1 / √n`. -/
def queryVec (U : Matrix (Fin n) (Fin n) ℝ) (a : Fin n) : ℝ :=
  (∑ i, U a i) / Real.sqrt n

/-- The statistic `M = Σ_{a ∈ R} v_a²`. -/
def diagStat (U : Matrix (Fin n) (Fin n) ℝ) (R : Finset (Fin n)) : ℝ :=
  ∑ a ∈ R, queryVec U a ^ 2

theorem sum_queryVec_sq (hn : 0 < n) {U : Matrix (Fin n) (Fin n) ℝ} (hU : IsOrthogonalMatrix U) :
    ∑ a, queryVec U a ^ 2 = 1 := by
  sorry

theorem expect_diagStat_bernoulli (hn : 0 < n) {U : Matrix (Fin n) (Fin n) ℝ}
    (hU : IsOrthogonalMatrix U) (p : ℝ) :
    expect (bernoulliWeight n p) (diagStat U) = p := by
  sorry

theorem variance_diagStat_bernoulli (U : Matrix (Fin n) (Fin n) ℝ) (p : ℝ) :
    variance (bernoulliWeight n p) (diagStat U)
      = p * (1 - p) * ∑ a, queryVec U a ^ 4 := by
  sorry

theorem expect_diagStat_fixedCount {m : ℕ} (hn : 0 < n) (hm : m ≤ n)
    {U : Matrix (Fin n) (Fin n) ℝ} (hU : IsOrthogonalMatrix U) :
    expect (fixedCountWeight n m) (diagStat U) = (m : ℝ) / n := by
  sorry

theorem variance_diagStat_fixedCount {m : ℕ} (hn : 2 ≤ n) (hm : m ≤ n)
    {U : Matrix (Fin n) (Fin n) ℝ} (hU : IsOrthogonalMatrix U) :
    variance (fixedCountWeight n m) (diagStat U)
      = (m : ℝ) / n * (1 - (m : ℝ) / n)
        * (((n : ℝ) * ∑ a, queryVec U a ^ 4 - 1) / ((n : ℝ) - 1)) := by
  sorry

/-- An orthogonal matrix for which `v` is a single coordinate. -/
theorem exists_queryVec_eq_single (hn : 0 < n) (a : Fin n) :
    ∃ U : Matrix (Fin n) (Fin n) ℝ, IsOrthogonalMatrix U ∧ queryVec U = Pi.single a 1 := by
  sorry

/-- In that case the Bernoulli variance does not decay with `n`. -/
theorem variance_diagStat_single {U : Matrix (Fin n) (Fin n) ℝ} {a : Fin n}
    (hv : queryVec U = Pi.single a 1) (p : ℝ) :
    variance (bernoulliWeight n p) (diagStat U) = p * (1 - p) := by
  sorry

namespace TransformSeq

variable (A : TransformSeq)

/-- The matrix `U = H diag σ`. -/
def signedMatrix (j : ℕ) : Matrix (Fin (A.n j)) (Fin (A.n j)) ℝ :=
  Matrix.of fun a i => A.H j a i * A.σ j i

/-- `M → d` in probability under Bernoulli row sampling at rate `p`. -/
def DiagStatTendsToBernoulli (p : ℝ) : Prop :=
  ∀ ε : ℝ, 0 < ε →
    Tendsto (fun j => prob (bernoulliWeight (A.n j) p)
      (fun R => ε ≤ |diagStat (A.signedMatrix j) R - p|)) atTop (𝓝 0)

/-- `M → d` in probability when `m j` rows are drawn uniformly. -/
def DiagStatTendsToFixedCount (m : ℕ → ℕ) (d : ℝ) : Prop :=
  ∀ ε : ℝ, 0 < ε →
    Tendsto (fun j => prob (fixedCountWeight (A.n j) (m j))
      (fun R => ε ≤ |diagStat (A.signedMatrix j) R - d|)) atTop (𝓝 0)

end TransformSeq

end SamplingBP

end
