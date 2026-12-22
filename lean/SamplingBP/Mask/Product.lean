module

public import SamplingBP.Mask.Energy

/-!
# Product bound, bounds for sums, and degrees of derivatives

`E (p * q) ≤ 2 ^ D * E p * E q` when the total degrees of `p` and `q` add up to at most `D`.
-/

@[expose] public section

namespace SamplingBP

open MvPolynomial Finset

theorem totalDegree_pderiv_le {σ : Type*} (b : σ) (q : MvPolynomial σ ℝ) :
    (pderiv b q).totalDegree ≤ q.totalDegree - 1 := by
  refine Finset.sup_le fun α hα => ?_
  rw [mem_support_iff, coeff_pderiv] at hα
  have h := le_totalDegree (mem_support_iff.mpr (left_ne_zero_of_mul hα))
  rw [Finsupp.sum_add_index' (fun _ => rfl) (fun _ _ _ => rfl), Finsupp.sum_single_index rfl] at h
  exact Nat.le_sub_one_of_lt h

theorem one_le_totalDegree_of_pderiv_ne_zero {σ : Type*} (b : σ) (q : MvPolynomial σ ℝ)
    (h : pderiv b q ≠ 0) : 1 ≤ q.totalDegree := by
  obtain ⟨α, hα⟩ := ne_zero_iff.mp h
  rw [coeff_pderiv] at hα
  have hle := le_totalDegree (mem_support_iff.mpr (left_ne_zero_of_mul hα))
  rw [Finsupp.sum_add_index' (fun _ => rfl) (fun _ _ _ => rfl), Finsupp.sum_single_index rfl] at hle
  exact le_trans (Nat.le_add_left 1 _) hle

variable {σ : Type*} [Fintype σ]

/-- The weights `γ! / (α! β!)` over `α + β = γ` add up to `2 ^ |γ|`. -/
theorem sum_antidiagonal_fact_div [DecidableEq σ] (γ : σ →₀ ℕ) :
    ∑ x ∈ antidiagonal γ, fact γ / (fact x.1 * fact x.2) = (2 : ℝ) ^ (∑ i, γ i) := by
  have hsum : ∑ x ∈ antidiagonal γ, fact γ / (fact x.1 * fact x.2)
      = ∑ g ∈ Fintype.piFinset fun i => range (γ i + 1), ∏ i, ((γ i).choose (g i) : ℝ) := by
    refine sum_nbij' (fun x => ⇑x.1)
      (fun g => (Finsupp.equivFunOnFinite.symm g, γ - Finsupp.equivFunOnFinite.symm g))
      ?_ ?_ ?_ ?_ ?_
    · intro x hx
      rw [HasAntidiagonal.mem_antidiagonal] at hx
      rw [Fintype.mem_piFinset]
      intro i
      rw [mem_range, ← hx, Finsupp.add_apply]
      omega
    · intro g hg
      rw [Fintype.mem_piFinset] at hg
      have hle : Finsupp.equivFunOnFinite.symm g ≤ γ := fun i => by
        have := mem_range.mp (hg i)
        exact Nat.le_of_lt_succ this
      rw [HasAntidiagonal.mem_antidiagonal]
      exact add_tsub_cancel_of_le hle
    · intro x hx
      rw [HasAntidiagonal.mem_antidiagonal] at hx
      have h1 : Finsupp.equivFunOnFinite.symm ⇑x.1 = x.1 := Finsupp.equivFunOnFinite_symm_coe x.1
      refine Prod.ext h1 ?_
      change γ - Finsupp.equivFunOnFinite.symm ⇑x.1 = x.2
      rw [h1, ← hx, add_tsub_cancel_left]
    · intro g _
      rfl
    · intro x hx
      rw [HasAntidiagonal.mem_antidiagonal] at hx
      unfold fact
      rw [← prod_mul_distrib, ← prod_div_distrib]
      refine prod_congr rfl fun i _ => ?_
      have hi : x.1 i + x.2 i = γ i := by rw [← hx, Finsupp.add_apply]
      have h2 : x.2 i = γ i - x.1 i := by omega
      rw [h2, Nat.cast_choose ℝ (by omega : x.1 i ≤ γ i)]
  rw [hsum, ← prod_univ_sum (fun i => range (γ i + 1)) (fun i k => ((γ i).choose k : ℝ)),
    ← prod_pow_eq_pow_sum]
  refine prod_congr rfl fun i _ => ?_
  rw [← Nat.cast_sum, Nat.sum_range_choose, Nat.cast_pow, Nat.cast_ofNat]

/-- Product bound with constant `2 ^ D`. -/
theorem energy_mul_le (p q : MvPolynomial σ ℝ) (D : ℕ) (hD : p.totalDegree + q.totalDegree ≤ D) :
    energy (p * q) ≤ 2 ^ D * energy p * energy q := by
  classical
  set P := p.support ×ˢ q.support with hP
  set S := P.image fun x => x.1 + x.2 with hS
  set g : (σ →₀ ℕ) × (σ →₀ ℕ) → ℝ :=
    fun x => (fact x.1 * p.coeff x.1 ^ 2) * (fact x.2 * q.coeff x.2 ^ 2) with hg
  have hg0 : ∀ x, 0 ≤ g x := fun x =>
    mul_nonneg (mul_nonneg (fact_pos _).le (sq_nonneg _))
      (mul_nonneg (fact_pos _).le (sq_nonneg _))
  have hsupp : (p * q).support ⊆ S := by
    refine (support_mul p q).trans fun γ hγ => ?_
    obtain ⟨a, ha, b, hb, rfl⟩ := Finset.mem_add.mp hγ
    exact mem_image.mpr ⟨(a, b), mem_product.mpr ⟨ha, hb⟩, rfl⟩
  have key : ∀ γ ∈ S, fact γ * (p * q).coeff γ ^ 2
      ≤ 2 ^ D * ∑ x ∈ P with x.1 + x.2 = γ, g x := by
    intro γ hγ
    have hdeg : ∑ i, γ i ≤ D := by
      obtain ⟨x, hx, rfl⟩ := mem_image.mp hγ
      rw [hP, mem_product] at hx
      have h1 := le_totalDegree hx.1
      have h2 := le_totalDegree hx.2
      rw [Finsupp.sum_fintype _ _ fun _ => rfl] at h1 h2
      simp only [Finsupp.add_apply, sum_add_distrib]
      exact le_trans (add_le_add h1 h2) hD
    have hsub : (P.filter fun x => x.1 + x.2 = γ) ⊆ antidiagonal γ := fun x hx =>
      HasAntidiagonal.mem_antidiagonal.mpr (mem_filter.mp hx).2
    have hcoeff : (p * q).coeff γ = ∑ x ∈ P with x.1 + x.2 = γ, p.coeff x.1 * q.coeff x.2 := by
      rw [coeff_mul]
      symm
      refine sum_subset hsub fun x hx hnot => ?_
      by_contra h
      refine hnot (mem_filter.mpr ⟨?_, HasAntidiagonal.mem_antidiagonal.mp hx⟩)
      exact mem_product.mpr ⟨mem_support_iff.mpr (left_ne_zero_of_mul h),
        mem_support_iff.mpr (right_ne_zero_of_mul h)⟩
    have hw0 : ∀ x : (σ →₀ ℕ) × (σ →₀ ℕ), 0 ≤ fact γ / (fact x.1 * fact x.2) := fun x =>
      div_nonneg (fact_pos _).le (mul_nonneg (fact_pos _).le (fact_pos _).le)
    have hCS : (p * q).coeff γ ^ 2
        ≤ (∑ x ∈ P with x.1 + x.2 = γ, fact γ / (fact x.1 * fact x.2))
          * ∑ x ∈ P with x.1 + x.2 = γ, g x / fact γ := by
      rw [hcoeff]
      refine sum_sq_le_sum_mul_sum_of_sq_le_mul _ (fun x _ => hw0 x)
        (fun x _ => div_nonneg (hg0 x) (fact_pos γ).le) fun x _ => le_of_eq ?_
      have h : fact x.1 * fact x.2 * fact γ ≠ 0 :=
        mul_ne_zero (mul_ne_zero (fact_pos x.1).ne' (fact_pos x.2).ne') (fact_pos γ).ne'
      rw [hg, div_mul_div_comm, eq_div_iff h]
      ring
    have hW : ∑ x ∈ P with x.1 + x.2 = γ, fact γ / (fact x.1 * fact x.2) ≤ 2 ^ D := by
      refine (sum_le_sum_of_subset_of_nonneg hsub fun x _ _ => hw0 x).trans ?_
      rw [sum_antidiagonal_fact_div]
      exact pow_le_pow_right₀ one_le_two hdeg
    have hG : 0 ≤ ∑ x ∈ P with x.1 + x.2 = γ, g x / fact γ :=
      sum_nonneg fun x _ => div_nonneg (hg0 x) (fact_pos γ).le
    calc fact γ * (p * q).coeff γ ^ 2
        ≤ fact γ * (2 ^ D * ∑ x ∈ P with x.1 + x.2 = γ, g x / fact γ) :=
          mul_le_mul_of_nonneg_left (hCS.trans (mul_le_mul_of_nonneg_right hW hG))
            (fact_pos γ).le
      _ = 2 ^ D * ∑ x ∈ P with x.1 + x.2 = γ, g x := by
          rw [← sum_div, mul_left_comm, mul_div_cancel₀ _ (fact_pos γ).ne']
  rw [energy_eq_sum (p * q) S hsupp]
  refine (sum_le_sum key).trans (le_of_eq ?_)
  rw [← mul_sum, sum_fiberwise_of_maps_to (fun x hx => mem_image_of_mem _ hx), mul_assoc,
    energy_eq_sum p p.support Subset.rfl, energy_eq_sum q q.support Subset.rfl, sum_mul_sum, hP,
    sum_product]

theorem energy_sum_le {ι : Type*} (s : Finset ι) (p : ι → MvPolynomial σ ℝ) :
    energy (∑ k ∈ s, p k) ≤ s.card * ∑ k ∈ s, energy (p k) := by
  classical
  set t := s.biUnion fun k => (p k).support with ht
  have hsub : ∀ k ∈ s, (p k).support ⊆ t := fun k hk =>
    subset_biUnion_of_mem (fun k => (p k).support) hk
  have hR : ∑ k ∈ s, energy (p k) = ∑ α ∈ t, ∑ k ∈ s, fact α * (p k).coeff α ^ 2 := by
    rw [sum_comm]
    exact sum_congr rfl fun k hk => energy_eq_sum (p k) t (hsub k hk)
  rw [energy_eq_sum _ t support_sum, hR, mul_sum]
  refine sum_le_sum fun α _ => ?_
  rw [coeff_sum, ← mul_sum, mul_left_comm]
  exact mul_le_mul_of_nonneg_left sq_sum_le_card_mul_sum_sq (fact_pos α).le

theorem energy_add_le (p q : MvPolynomial σ ℝ) : energy (p + q) ≤ 2 * (energy p + energy q) := by
  have h := energy_sum_le (univ : Finset (Fin 2)) ![p, q]
  simpa [Fin.sum_univ_two] using h

theorem bracket_sum_right {ι : Type*} (s : Finset ι) (p : MvPolynomial σ ℝ)
    (f : ι → MvPolynomial σ ℝ) : bracket p (∑ i ∈ s, f i) = ∑ i ∈ s, bracket p (f i) := by
  rw [bracket_comm, bracket_sum_left]
  exact sum_congr rfl fun i _ => bracket_comm _ _

/-- Parseval for a family of polynomials and a matrix with orthonormal columns. -/
theorem sum_energy_sum_smul {τ : Type*} [Fintype τ] [DecidableEq τ] (W : Matrix τ τ ℝ)
    (hW : W.transpose * W = 1) (p : τ → MvPolynomial σ ℝ) :
    ∑ x, energy (∑ y, W x y • p y) = ∑ y, energy (p y) := by
  have horth : ∀ y y', ∑ x, W x y * W x y' = if y = y' then 1 else 0 := fun y y' => by
    have h := congrFun (congrFun hW y) y'
    rwa [Matrix.mul_apply, Matrix.one_apply] at h
  have hexp : ∀ x, energy (∑ y, W x y • p y)
      = ∑ y, ∑ y', (W x y * W x y') * bracket (p y) (p y') := fun x => by
    unfold energy
    rw [bracket_sum_left]
    refine sum_congr rfl fun y _ => ?_
    rw [bracket_smul_left, bracket_sum_right, mul_sum]
    refine sum_congr rfl fun y' _ => ?_
    rw [bracket_smul_right, mul_assoc]
  simp_rw [hexp]
  rw [sum_comm]
  refine sum_congr rfl fun y _ => ?_
  rw [sum_comm]
  simp_rw [← sum_mul, horth, ite_mul, one_mul, zero_mul]
  rw [sum_ite_eq univ y, ite_eq_left (mem_univ y), energy]

end SamplingBP

end
