module

public import Mathlib

/-!
# Factorial-weighted coefficient bracket on multivariate polynomials

A self-contained pilot for the reused-mask estimate. For polynomials `p`, `q` over a finite set of
labels we set `[p, q] = ∑ α, α! * p_α * q_α` and `E p = [p, p]`. The link with the paper's starred
norm on symmetric tensors is proved in `SamplingBP/Mask/Tensor.lean` (`bracket_sum_toPoly`).
-/

@[expose] public section

namespace SamplingBP

open MvPolynomial Finset

/-- The Euler identity in one variable: `X b * ∂_b` multiplies the coefficient at `α` by `α b`. -/
theorem coeff_X_mul_pderiv {σ : Type*} (b : σ) (p : MvPolynomial σ ℝ) (α : σ →₀ ℕ) :
    (X b * pderiv b p).coeff α = (α b : ℝ) * p.coeff α := by
  classical
  induction p using MvPolynomial.induction_on' with
  | monomial m r =>
    rw [X_mul_pderiv_monomial, MvPolynomial.coeff_smul, coeff_monomial]
    split_ifs with h
    · rw [h, nsmul_eq_mul]
    · rw [smul_zero, mul_zero]
  | add p q hp hq =>
    rw [map_add, mul_add, AddMonoidAlgebra.coeff_add, Finsupp.add_apply, hp, hq,
      AddMonoidAlgebra.coeff_add, Finsupp.add_apply, mul_add]

variable {σ : Type*} [Fintype σ]

/-- The factorial `α! = ∏ i, (α i)!` of a multiplicity vector, as a real number. -/
noncomputable def fact (α : σ →₀ ℕ) : ℝ := ∏ i, ((α i).factorial : ℝ)

/-- The bracket `[p, q] = ∑ α, α! * p_α * q_α`, summed over the union of the supports. -/
noncomputable def bracket (p q : MvPolynomial σ ℝ) : ℝ := by
  classical
  exact ∑ α ∈ p.support ∪ q.support, fact α * p.coeff α * q.coeff α

/-- The energy `E p = [p, p]`. -/
noncomputable def energy (p : MvPolynomial σ ℝ) : ℝ := bracket p p

theorem fact_pos (α : σ →₀ ℕ) : 0 < fact α := by
  unfold fact
  exact prod_pos fun i _ => Nat.cast_pos.mpr (Nat.factorial_pos _)

theorem fact_zero : fact (0 : σ →₀ ℕ) = 1 := by
  simp [fact]

theorem fact_single (i : σ) (n : ℕ) : fact (Finsupp.single i n) = (n.factorial : ℝ) := by
  unfold fact
  rw [prod_eq_single i]
  · rw [Finsupp.single_eq_same]
  · intro j _ hj
    rw [Finsupp.single_eq_of_ne hj, Nat.factorial_zero, Nat.cast_one]
  · intro h
    exact absurd (mem_univ i) h

theorem fact_single_add (b : σ) (α : σ →₀ ℕ) :
    fact (Finsupp.single b 1 + α) = ((α b : ℝ) + 1) * fact α := by
  classical
  unfold fact
  rw [← mul_prod_erase univ _ (mem_univ b),
    ← mul_prod_erase univ (fun i => ((α i).factorial : ℝ)) (mem_univ b)]
  have hb : (Finsupp.single b 1 + α : σ →₀ ℕ) b = α b + 1 := by
    rw [Finsupp.add_apply, Finsupp.single_eq_same, add_comm]
  have hrest : ∏ i ∈ univ.erase b, (((Finsupp.single b 1 + α : σ →₀ ℕ) i).factorial : ℝ)
      = ∏ i ∈ univ.erase b, ((α i).factorial : ℝ) := by
    refine prod_congr rfl fun i hi => ?_
    rw [Finsupp.add_apply, Finsupp.single_eq_of_ne (ne_of_mem_erase hi), zero_add]
  rw [hb, hrest, Nat.factorial_succ]
  push_cast
  ring

/-- The bracket is the sum over any finset containing both supports. -/
theorem bracket_eq_sum (p q : MvPolynomial σ ℝ) (s : Finset (σ →₀ ℕ)) (hp : p.support ⊆ s)
    (hq : q.support ⊆ s) : bracket p q = ∑ α ∈ s, fact α * p.coeff α * q.coeff α := by
  classical
  unfold bracket
  refine sum_subset (union_subset hp hq) fun α _ h => ?_
  rw [mem_union, not_or] at h
  rw [notMem_support_iff.mp h.1, mul_zero, zero_mul]

/-- It is enough that the finset contain the support of the first argument. -/
theorem bracket_eq_sum_of_left (p q : MvPolynomial σ ℝ) (s : Finset (σ →₀ ℕ))
    (hp : p.support ⊆ s) : bracket p q = ∑ α ∈ s, fact α * p.coeff α * q.coeff α := by
  classical
  rw [bracket_eq_sum p q (s ∪ q.support) (hp.trans subset_union_left) subset_union_right]
  symm
  refine sum_subset subset_union_left fun α _ h => ?_
  rw [notMem_support_iff.mp fun h' => h (hp h'), mul_zero, zero_mul]

theorem bracket_comm (p q : MvPolynomial σ ℝ) : bracket p q = bracket q p := by
  classical
  rw [bracket_eq_sum p q (p.support ∪ q.support) subset_union_left subset_union_right,
    bracket_eq_sum q p (p.support ∪ q.support) subset_union_right subset_union_left]
  exact sum_congr rfl fun α _ => by ring

theorem bracket_add_left (p q r : MvPolynomial σ ℝ) :
    bracket (p + q) r = bracket p r + bracket q r := by
  classical
  rw [bracket_eq_sum_of_left (p + q) r (p.support ∪ q.support) support_add,
    bracket_eq_sum_of_left p r (p.support ∪ q.support) subset_union_left,
    bracket_eq_sum_of_left q r (p.support ∪ q.support) subset_union_right, ← sum_add_distrib]
  refine sum_congr rfl fun α _ => ?_
  rw [AddMonoidAlgebra.coeff_add, Finsupp.add_apply]
  ring

theorem bracket_add_right (p q r : MvPolynomial σ ℝ) :
    bracket p (q + r) = bracket p q + bracket p r := by
  rw [bracket_comm, bracket_add_left, bracket_comm q, bracket_comm r]

theorem bracket_smul_left (c : ℝ) (p q : MvPolynomial σ ℝ) :
    bracket (c • p) q = c * bracket p q := by
  rw [bracket_eq_sum_of_left (c • p) q p.support support_smul,
    bracket_eq_sum_of_left p q p.support Subset.rfl, mul_sum]
  refine sum_congr rfl fun α _ => ?_
  rw [MvPolynomial.coeff_smul, smul_eq_mul]
  ring

theorem bracket_smul_right (c : ℝ) (p q : MvPolynomial σ ℝ) :
    bracket p (c • q) = c * bracket p q := by
  rw [bracket_comm, bracket_smul_left, bracket_comm q]

theorem bracket_zero_left (q : MvPolynomial σ ℝ) : bracket 0 q = 0 := by
  rw [bracket_eq_sum_of_left 0 q ∅ (by rw [support_zero]), sum_empty]

theorem bracket_zero_right (p : MvPolynomial σ ℝ) : bracket p 0 = 0 := by
  rw [bracket_comm, bracket_zero_left]

theorem bracket_sum_left {ι : Type*} (s : Finset ι) (f : ι → MvPolynomial σ ℝ)
    (q : MvPolynomial σ ℝ) : bracket (∑ i ∈ s, f i) q = ∑ i ∈ s, bracket (f i) q := by
  classical
  induction s using Finset.induction_on with
  | empty => rw [sum_empty, sum_empty, bracket_zero_left]
  | insert a s ha ih => rw [sum_insert ha, sum_insert ha, bracket_add_left, ih]

theorem energy_eq_sum (p : MvPolynomial σ ℝ) (s : Finset (σ →₀ ℕ)) (hp : p.support ⊆ s) :
    energy p = ∑ α ∈ s, fact α * p.coeff α ^ 2 := by
  unfold energy
  rw [bracket_eq_sum p p s hp hp]
  exact sum_congr rfl fun α _ => by ring

theorem energy_nonneg (p : MvPolynomial σ ℝ) : 0 ≤ energy p := by
  rw [energy_eq_sum p p.support Subset.rfl]
  exact sum_nonneg fun α _ => mul_nonneg (fact_pos α).le (sq_nonneg _)

theorem energy_zero : energy (0 : MvPolynomial σ ℝ) = 0 := by
  unfold energy
  rw [bracket_zero_left]

theorem energy_eq_zero_iff (p : MvPolynomial σ ℝ) : energy p = 0 ↔ p = 0 := by
  constructor
  · intro h
    rw [energy_eq_sum p p.support Subset.rfl,
      sum_eq_zero_iff_of_nonneg fun α _ => mul_nonneg (fact_pos α).le (sq_nonneg _)] at h
    refine eq_zero_iff.mpr fun α => ?_
    by_cases hα : α ∈ p.support
    · exact sq_eq_zero_iff.mp ((mul_eq_zero.mp (h α hα)).resolve_left (fact_pos α).ne')
    · exact notMem_support_iff.mp hα
  · rintro rfl
    exact energy_zero

/-- Cauchy–Schwarz for the bracket. -/
theorem bracket_sq_le (p q : MvPolynomial σ ℝ) : bracket p q ^ 2 ≤ energy p * energy q := by
  classical
  rw [bracket_eq_sum p q (p.support ∪ q.support) subset_union_left subset_union_right,
    energy_eq_sum p (p.support ∪ q.support) subset_union_left,
    energy_eq_sum q (p.support ∪ q.support) subset_union_right]
  refine sum_sq_le_sum_mul_sum_of_sq_le_mul _
    (fun α _ => mul_nonneg (fact_pos α).le (sq_nonneg _))
    (fun α _ => mul_nonneg (fact_pos α).le (sq_nonneg _)) fun α _ => le_of_eq (by ring)

/-- Multiplication by `X b` is adjoint to the partial derivative in `b`. -/
theorem bracket_X_mul (b : σ) (p q : MvPolynomial σ ℝ) :
    bracket (X b * p) q = bracket p (pderiv b q) := by
  rw [bracket_eq_sum_of_left (X b * p) q (p.support.map (addLeftEmbedding (Finsupp.single b 1)))
      (by rw [support_X_mul]), sum_map,
    bracket_eq_sum_of_left p (pderiv b q) p.support Subset.rfl]
  refine sum_congr rfl fun α _ => ?_
  rw [addLeftEmbedding_apply, coeff_X_mul, fact_single_add, coeff_pderiv,
    add_comm α (Finsupp.single b 1)]
  ring

theorem energy_pderiv (b : σ) (p : MvPolynomial σ ℝ) :
    energy (pderiv b p) = ∑ α ∈ p.support, (α b : ℝ) * (fact α * p.coeff α ^ 2) := by
  unfold energy
  rw [← bracket_X_mul, bracket_comm, bracket_eq_sum_of_left p _ p.support Subset.rfl]
  refine sum_congr rfl fun α _ => ?_
  rw [coeff_X_mul_pderiv]
  ring

/-- Total derivative energy: `∑ b, E (∂_b p) = ∑ α, |α| * α! * p_α ^ 2`. -/
theorem sum_energy_pderiv (p : MvPolynomial σ ℝ) :
    ∑ b, energy (pderiv b p)
      = ∑ α ∈ p.support, (∑ i, (α i : ℝ)) * (fact α * p.coeff α ^ 2) := by
  simp_rw [energy_pderiv]
  rw [sum_comm]
  exact sum_congr rfl fun α _ => by rw [sum_mul]

/-- The total derivative energy is at most the degree cap times the energy. -/
theorem sum_energy_pderiv_le (p : MvPolynomial σ ℝ) (D : ℕ) (hD : p.totalDegree ≤ D) :
    ∑ b, energy (pderiv b p) ≤ D * energy p := by
  rw [sum_energy_pderiv, energy_eq_sum p p.support Subset.rfl, mul_sum]
  refine sum_le_sum fun α hα => ?_
  refine mul_le_mul_of_nonneg_right ?_ (mul_nonneg (fact_pos α).le (sq_nonneg _))
  have h : ∑ i, α i ≤ D := by
    rw [← Finsupp.sum_fintype α (fun _ e => e) fun _ => rfl]
    exact (le_totalDegree hα).trans hD
  exact_mod_cast h

/-- Creation bound: if `W = ∑ c, X c * V c` has degree at most `D`, then
`E W ≤ D * ∑ c, E (V c)`. The constant does not depend on the number of labels. -/
theorem energy_creation_le (V : σ → MvPolynomial σ ℝ) (D : ℕ)
    (hD : (∑ c, X c * V c).totalDegree ≤ D) :
    energy (∑ c, X c * V c) ≤ D * ∑ c, energy (V c) := by
  generalize hW : ∑ c, X c * V c = W at hD ⊢
  have hS : 0 ≤ ∑ c, energy (V c) := sum_nonneg fun c _ => energy_nonneg _
  rcases (energy_nonneg W).eq_or_lt with h0 | hpos
  · rw [← h0]
    exact mul_nonneg (Nat.cast_nonneg _) hS
  have hadj : energy W = ∑ c, bracket (V c) (pderiv c W) := by
    calc energy W = bracket (∑ c, X c * V c) W := by rw [hW, energy]
      _ = ∑ c, bracket (V c) (pderiv c W) := by
          rw [bracket_sum_left]
          exact sum_congr rfl fun c _ => bracket_X_mul c (V c) W
  have hCS : (∑ c, bracket (V c) (pderiv c W)) ^ 2
      ≤ (∑ c, energy (V c)) * ∑ c, energy (pderiv c W) :=
    sum_sq_le_sum_mul_sum_of_sq_le_mul _ (fun c _ => energy_nonneg _)
      (fun c _ => energy_nonneg _) fun c _ => bracket_sq_le _ _
  refine le_of_mul_le_mul_right ?_ hpos
  calc energy W * energy W = (∑ c, bracket (V c) (pderiv c W)) ^ 2 := by rw [← hadj, sq]
    _ ≤ (∑ c, energy (V c)) * ∑ c, energy (pderiv c W) := hCS
    _ ≤ (∑ c, energy (V c)) * (D * energy W) :=
        mul_le_mul_of_nonneg_left (sum_energy_pderiv_le W D hD) hS
    _ = D * (∑ c, energy (V c)) * energy W := by ring

end SamplingBP

end
