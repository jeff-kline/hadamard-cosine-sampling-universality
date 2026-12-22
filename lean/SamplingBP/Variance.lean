module

public import SamplingBP.Diagram
public import SamplingBP.Lemmas
public import SamplingBP.Helpers.Variance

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
  have h : U.transpose * U = 1 := mul_eq_one_comm.mp hU
  have hcol : ∀ i k, ∑ a, U a i * U a k = if i = k then 1 else 0 := by
    intro i k
    have := congrFun (congrFun h i) k
    simpa only [Matrix.mul_apply, Matrix.transpose_apply, Matrix.one_apply] using this
  have hrow : ∀ i, ∑ a, ∑ k, U a i * U a k = 1 := by
    intro i
    rw [Finset.sum_comm]
    simp only [hcol, Finset.sum_ite_eq, Finset.mem_univ, ite_true]
  have hsum : ∑ a, (∑ i, U a i) ^ 2 = (n : ℝ) := by
    simp only [sq, Finset.sum_mul_sum]
    rw [Finset.sum_comm]
    simp only [hrow, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, mul_one]
  unfold queryVec
  simp only [div_pow]
  rw [← Finset.sum_div, hsum, Real.sq_sqrt (Nat.cast_nonneg n), div_self]
  exact_mod_cast hn.ne'

theorem expect_diagStat_bernoulli (hn : 0 < n) {U : Matrix (Fin n) (Fin n) ℝ}
    (hU : IsOrthogonalMatrix U) (p : ℝ) :
    expect (bernoulliWeight n p) (diagStat U) = p := by
  have hf : diagStat U = fun T => ∑ a ∈ T, queryVec U a ^ 2 := rfl
  rw [hf, expect_sum_mem _ (fun a => queryVec U a ^ 2)]
  simp only [prob_mem_bernoulli]
  rw [← Finset.sum_mul, sum_queryVec_sq hn hU, one_mul]

theorem variance_diagStat_bernoulli (U : Matrix (Fin n) (Fin n) ℝ) (p : ℝ) :
    variance (bernoulliWeight n p) (diagStat U)
      = p * (1 - p) * ∑ a, queryVec U a ^ 4 := by
  have hf : diagStat U = fun T => ∑ a ∈ T, queryVec U a ^ 2 := rfl
  have h₁ : ∀ a : Fin n, prob (bernoulliWeight n p) (fun T => a ∈ T ∧ a ∈ T) = p := by
    intro a
    simp only [and_self]
    exact prob_mem_bernoulli p a
  have h4 : ∀ a, (queryVec U a ^ 2) ^ 2 = queryVec U a ^ 4 := fun a => by ring
  rw [variance_eq_expect_sq_sub _ (sum_bernoulliWeight p), hf,
    expect_sq_sum_mem _ (fun a => queryVec U a ^ 2),
    expect_sum_mem _ (fun a => queryVec U a ^ 2),
    sum_sum_mul_pair _ _ p (p ^ 2) h₁ (fun a b hab => prob_mem_mem_bernoulli p hab)]
  simp only [prob_mem_bernoulli, h4]
  rw [← Finset.sum_mul]
  ring

theorem expect_diagStat_fixedCount {m : ℕ} (hn : 0 < n) (hm : m ≤ n)
    {U : Matrix (Fin n) (Fin n) ℝ} (hU : IsOrthogonalMatrix U) :
    expect (fixedCountWeight n m) (diagStat U) = (m : ℝ) / n := by
  have hf : diagStat U = fun T => ∑ a ∈ T, queryVec U a ^ 2 := rfl
  rw [hf, expect_sum_mem _ (fun a => queryVec U a ^ 2)]
  simp only [prob_mem_fixedCount hm]
  rw [← Finset.sum_mul, sum_queryVec_sq hn hU, one_mul]

theorem variance_diagStat_fixedCount {m : ℕ} (hn : 2 ≤ n) (hm : m ≤ n)
    {U : Matrix (Fin n) (Fin n) ℝ} (hU : IsOrthogonalMatrix U) :
    variance (fixedCountWeight n m) (diagStat U)
      = (m : ℝ) / n * (1 - (m : ℝ) / n)
        * (((n : ℝ) * ∑ a, queryVec U a ^ 4 - 1) / ((n : ℝ) - 1)) := by
  have hf : diagStat U = fun T => ∑ a ∈ T, queryVec U a ^ 2 := rfl
  have h₁ : ∀ a : Fin n, prob (fixedCountWeight n m) (fun T => a ∈ T ∧ a ∈ T) = (m : ℝ) / n := by
    intro a
    simp only [and_self]
    exact prob_mem_fixedCount hm a
  have h4 : ∀ a, (queryVec U a ^ 2) ^ 2 = queryVec U a ^ 4 := fun a => by ring
  rw [variance_eq_expect_sq_sub _ (sum_fixedCountWeight hm), hf,
    expect_sq_sum_mem _ (fun a => queryVec U a ^ 2),
    expect_sum_mem _ (fun a => queryVec U a ^ 2),
    sum_sum_mul_pair _ _ ((m : ℝ) / n) ((m : ℝ) * ((m : ℝ) - 1) / ((n : ℝ) * ((n : ℝ) - 1))) h₁
      (fun a b hab => prob_mem_mem_fixedCount hn hm hab)]
  simp only [prob_mem_fixedCount hm, h4]
  rw [← Finset.sum_mul, sum_queryVec_sq (by omega) hU]
  have h2 : (2 : ℝ) ≤ n := by exact_mod_cast hn
  have hn0 : (n : ℝ) ≠ 0 := by linarith
  have hn1 : (n : ℝ) - 1 ≠ 0 := by linarith
  field_simp
  ring

/-- An orthogonal matrix for which `v` is a single coordinate. -/
theorem exists_queryVec_eq_single (hn : 0 < n) (a : Fin n) :
    ∃ U : Matrix (Fin n) (Fin n) ℝ, IsOrthogonalMatrix U ∧ queryVec U = Pi.single a 1 := by
  obtain ⟨s, hs⟩ : ∃ s : ℝ, s = Real.sqrt n := ⟨_, rfl⟩
  have hs0 : 0 < s := by
    rw [hs]
    exact Real.sqrt_pos.2 (Nat.cast_pos.2 hn)
  have hss : s * s = (n : ℝ) := by
    rw [hs]
    exact Real.mul_self_sqrt (Nat.cast_nonneg n)
  obtain ⟨c, hc⟩ : ∃ c : ℝ, c = 1 - 1 / s := ⟨_, rfl⟩
  obtain ⟨w, hw⟩ : ∃ w : Fin n → ℝ, w = fun b => 1 / s - (if b = a then 1 else 0) := ⟨_, rfl⟩
  have hwb : ∀ b, w b = 1 / s - (if b = a then 1 else 0) := fun b => congrFun hw b
  have hw1 : ∑ b, w b = s * c := by
    have h1 : (n : ℝ) * (1 / s) = s := by
      rw [← hss, mul_assoc, mul_one_div_cancel hs0.ne', mul_one]
    simp only [hwb, Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
      nsmul_eq_mul, Finset.sum_ite_eq', Finset.mem_univ, ite_true]
    rw [h1, hc, mul_sub, mul_one, mul_one_div_cancel hs0.ne']
  have hw2 : ∑ b, w b ^ 2 = 2 * c := by
    have h1 : (n : ℝ) * (1 / s) ^ 2 = 1 := by
      rw [← hss, sq, mul_mul_mul_comm, mul_one_div_cancel hs0.ne', one_mul]
    have h2 : ∀ b, w b ^ 2 = (1 / s) ^ 2 + (if b = a then 1 - 2 * (1 / s) else 0) := by
      intro b
      rw [hwb]
      split_ifs <;> ring
    simp only [h2, Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
      nsmul_eq_mul, Finset.sum_ite_eq', Finset.mem_univ, ite_true]
    rw [h1, hc]
    ring
  have hδ : ∀ (b : Fin n) (X : Fin n → ℝ), ∑ k, (if b = k then (1 : ℝ) else 0) * X k = X b := by
    intro b X
    simp only [ite_mul, one_mul, zero_mul, Finset.sum_ite_eq, Finset.mem_univ, ite_true]
  refine ⟨Matrix.of fun b i => (if b = i then 1 else 0) - w b * w i / c, ?_, ?_⟩
  · unfold IsOrthogonalMatrix
    ext b i
    rw [Matrix.mul_apply, Matrix.one_apply]
    simp only [Matrix.transpose_apply, Matrix.of_apply]
    have key : ∀ k, ((if b = k then (1 : ℝ) else 0) - w b * w k / c)
          * ((if i = k then (1 : ℝ) else 0) - w i * w k / c)
        = (if b = k then (1 : ℝ) else 0) * (if i = k then (1 : ℝ) else 0)
          - (if b = k then (1 : ℝ) else 0) * (w i * w k / c)
          - (if i = k then (1 : ℝ) else 0) * (w b * w k / c)
          + w b * w i / c ^ 2 * w k ^ 2 := fun k => by ring
    rw [Finset.sum_congr rfl fun k _ => key k, Finset.sum_add_distrib, Finset.sum_sub_distrib,
      Finset.sum_sub_distrib, ← Finset.mul_sum, hw2]
    simp only [hδ]
    have hcomm : (if i = b then (1 : ℝ) else 0) = if b = i then 1 else 0 := by
      simp only [eq_comm]
    rw [hcomm]
    by_cases hc0 : c = 0
    · simp [hc0]
    · have h3 : w b * w i / c ^ 2 * (2 * c) = 2 * (w b * w i / c) := by
        rw [sq, ← div_div, mul_left_comm, div_mul_cancel₀ _ hc0]
      rw [h3]
      ring
  · funext b
    rw [Pi.single_apply]
    unfold queryVec
    rw [← hs]
    have hsum : ∑ i, (Matrix.of fun b i => (if b = i then 1 else 0) - w b * w i / c) b i
        = 1 - w b / c * (s * c) := by
      have h1 : ∀ i, w b * w i / c = w b / c * w i := fun i => by ring
      simp only [Matrix.of_apply, Finset.sum_sub_distrib, Finset.sum_ite_eq, Finset.mem_univ,
        ite_true, h1]
      rw [← Finset.mul_sum, hw1]
    rw [hsum]
    by_cases hc0 : c = 0
    · have h1 : 1 / s = 1 := by linarith
      have hs1 : s = 1 := ((div_eq_one_iff_eq hs0.ne').mp h1).symm
      have hn1 : n = 1 := by
        have : (n : ℝ) = 1 := by rw [← hss, hs1, one_mul]
        exact_mod_cast this
      have hab : b = a := by
        have := a.isLt
        have := b.isLt
        exact Fin.ext (by omega)
      simp [hc0, hab, hs1]
    · rw [mul_left_comm, div_mul_cancel₀ _ hc0, hwb, mul_sub, mul_one_div_cancel hs0.ne',
        sub_sub_cancel, mul_div_cancel_left₀ _ hs0.ne']

/-- In that case the Bernoulli variance does not decay with `n`. -/
theorem variance_diagStat_single {U : Matrix (Fin n) (Fin n) ℝ} {a : Fin n}
    (hv : queryVec U = Pi.single a 1) (p : ℝ) :
    variance (bernoulliWeight n p) (diagStat U) = p * (1 - p) := by
  have h4 : ∑ b, (Pi.single a (1 : ℝ) : Fin n → ℝ) b ^ 4 = 1 := by
    simp [Pi.single_apply, ite_pow]
  rw [variance_diagStat_bernoulli, hv, h4, mul_one]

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
