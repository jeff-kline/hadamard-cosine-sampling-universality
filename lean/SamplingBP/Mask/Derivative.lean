module

public import SamplingBP.Mask.Product

/-!
# The derivative estimate for a reused mask

`mixedDeriv B Y a b = ∑ l, (B l a b * Y l b + ∑ c, X c * (B l a c * ∂_b (Y l c)))`.
The maximum over `a` is taken before the sum over `b`.
-/

@[expose] public section

namespace SamplingBP

open MvPolynomial Finset

/-- Chain rule for a substitution of polynomials. -/
theorem pderiv_aeval_eq_sum {σ τ : Type*} [Fintype τ] (b : σ) (g : τ → MvPolynomial σ ℝ)
    (f : MvPolynomial τ ℝ) :
    pderiv b (aeval g f) = ∑ l, aeval g (pderiv l f) * pderiv b (g l) := by
  classical
  induction f using MvPolynomial.induction_on with
  | C r => simp
  | add p q hp hq => simp only [map_add, hp, hq, add_mul, sum_add_distrib]
  | mul_X p n hp =>
    have hX : ∑ l, aeval g (p * pderiv l (X n)) * pderiv b (g l)
        = aeval g p * pderiv b (g n) := by
      rw [sum_eq_single n]
      · rw [pderiv_X_self, mul_one]
      · intro l _ hl
        rw [pderiv_X_of_ne hl.symm, mul_zero, map_zero, zero_mul]
      · intro h
        exact absurd (mem_univ n) h
    rw [map_mul, aeval_X, pderiv_mul, hp, sum_mul]
    simp_rw [pderiv_mul (f := p), map_add, add_mul, sum_add_distrib]
    rw [hX]
    congr 1
    refine sum_congr rfl fun l _ => ?_
    rw [map_mul, aeval_X]
    ring

variable {σ ι : Type*} [Fintype σ] [Fintype ι]

/-- The expression `F a b` built from given polynomials `B` and `Y`. -/
noncomputable def mixedDeriv (B : ι → σ → σ → MvPolynomial σ ℝ)
    (Y : ι → σ → MvPolynomial σ ℝ) (a b : σ) : MvPolynomial σ ℝ :=
  ∑ l, (B l a b * Y l b + ∑ c, X c * (B l a c * pderiv b (Y l c)))

/-- `mixedDeriv` is the derivative of the updated vector `∑ i, U a i • f i (T ·  i)`, where
`T l i = ∑ c, U c i • (X c * Y l c)`. -/
theorem pderiv_update_eq_mixedDeriv (U : Matrix σ σ ℝ) (f : σ → MvPolynomial ι ℝ)
    (Y : ι → σ → MvPolynomial σ ℝ) (a b : σ) :
    pderiv b (∑ i, U a i • aeval (fun l => ∑ c, U c i • (X c * Y l c)) (f i))
      = mixedDeriv (fun l a c => ∑ i, (U a i * U c i)
          • aeval (fun l' => ∑ c', U c' i • (X c' * Y l' c')) (pderiv l (f i))) Y a b := by
  classical
  have hT : ∀ (i : σ) (l : ι), pderiv b (∑ c, U c i • (X c * Y l c))
      = U b i • Y l b + ∑ c, U c i • (X c * pderiv b (Y l c)) := fun i l => by
    have hb : ∑ c, U c i • (pderiv b (X c) * Y l c) = U b i • Y l b := by
      rw [sum_eq_single b]
      · rw [pderiv_X_self, one_mul]
      · intro c _ hc
        rw [pderiv_X_of_ne hc, zero_mul, smul_zero]
      · intro h
        exact absurd (mem_univ b) h
    rw [map_sum]
    simp_rw [Derivation.map_smul, pderiv_mul, smul_add]
    rw [sum_add_distrib, hb]
  unfold mixedDeriv
  rw [map_sum]
  simp_rw [Derivation.map_smul, pderiv_aeval_eq_sum, hT, smul_sum]
  rw [sum_comm]
  refine sum_congr rfl fun l _ => ?_
  simp_rw [sum_mul, mul_sum]
  conv_rhs => arg 2; rw [sum_comm]
  rw [← sum_add_distrib]
  refine sum_congr rfl fun i _ => ?_
  rw [mul_add, smul_add, mul_sum, smul_sum]
  congr 1
  · rw [mul_smul_comm, smul_smul, smul_mul_assoc]
  · refine sum_congr rfl fun c _ => ?_
    rw [mul_smul_comm, smul_smul, smul_mul_assoc, mul_smul_comm, mul_left_comm]

/-- Pointwise bound, with constant `2 h 2 ^ D` where `h = card ι`. -/
theorem energy_mixedDeriv_le (B : ι → σ → σ → MvPolynomial σ ℝ) (Y : ι → σ → MvPolynomial σ ℝ)
    (M : ℝ) (D : ℕ) (hB : ∀ l a c, energy (B l a c) ≤ M ^ 2)
    (hD : ∀ l a c, (B l a c).totalDegree + (Y l c).totalDegree ≤ D) (a b : σ) :
    energy (mixedDeriv B Y a b) ≤ 2 * Fintype.card ι * 2 ^ D * M ^ 2
      * ∑ l, (energy (Y l b) + D * ∑ c, energy (pderiv b (Y l c))) := by
  have hprod : ∀ (l : ι) (c : σ) (q : MvPolynomial σ ℝ),
      (B l a c).totalDegree + q.totalDegree ≤ D →
      energy (B l a c * q) ≤ 2 ^ D * M ^ 2 * energy q := fun l c q hq =>
    (energy_mul_le _ _ D hq).trans (mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_left (hB l a c) (by positivity)) (energy_nonneg _))
  have hterm : ∀ l, energy (B l a b * Y l b + ∑ c, X c * (B l a c * pderiv b (Y l c)))
      ≤ 2 * (2 ^ D * M ^ 2 * (energy (Y l b) + D * ∑ c, energy (pderiv b (Y l c)))) := by
    intro l
    have h1 := hprod l b (Y l b) (hD l a b)
    have hdeg : (∑ c, X c * (B l a c * pderiv b (Y l c))).totalDegree ≤ D := by
      refine totalDegree_finsetSum_le fun c _ => ?_
      by_cases h0 : pderiv b (Y l c) = 0
      · rw [h0, mul_zero, mul_zero, totalDegree_zero]
        exact Nat.zero_le _
      have hpos := one_le_totalDegree_of_pderiv_ne_zero b (Y l c) h0
      have hle := totalDegree_pderiv_le b (Y l c)
      have hm1 := totalDegree_mul (X c) (B l a c * pderiv b (Y l c))
      have hm2 := totalDegree_mul (B l a c) (pderiv b (Y l c))
      rw [totalDegree_X] at hm1
      have := hD l a c
      omega
    have h2 : energy (∑ c, X c * (B l a c * pderiv b (Y l c)))
        ≤ 2 ^ D * M ^ 2 * (D * ∑ c, energy (pderiv b (Y l c))) := by
      refine (energy_creation_le _ D hdeg).trans ?_
      rw [mul_left_comm]
      refine mul_le_mul_of_nonneg_left ?_ (Nat.cast_nonneg _)
      rw [mul_sum]
      refine sum_le_sum fun c _ => hprod l c _ ?_
      have hle := totalDegree_pderiv_le b (Y l c)
      have := hD l a c
      omega
    refine (energy_add_le _ _).trans (mul_le_mul_of_nonneg_left ?_ zero_le_two)
    rw [mul_add]
    exact add_le_add h1 h2
  unfold mixedDeriv
  refine (energy_sum_le univ _).trans ?_
  rw [card_univ]
  refine (mul_le_mul_of_nonneg_left (sum_le_sum fun l _ => hterm l) (Nat.cast_nonneg _)).trans
    (le_of_eq ?_)
  rw [← mul_sum, ← mul_sum]
  ring

/-- Summed bound, the maximum over `a` taken before the sum over `b`. -/
theorem sum_sup_energy_mixedDeriv_le [Nonempty σ] (B : ι → σ → σ → MvPolynomial σ ℝ)
    (Y : ι → σ → MvPolynomial σ ℝ) (M : ℝ) (D : ℕ) (hB : ∀ l a c, energy (B l a c) ≤ M ^ 2)
    (hD : ∀ l a c, (B l a c).totalDegree + (Y l c).totalDegree ≤ D) :
    ∑ b, univ.sup' univ_nonempty (fun a => energy (mixedDeriv B Y a b))
      ≤ 2 * Fintype.card ι * 2 ^ D * M ^ 2 * (1 + (D : ℝ) ^ 2) * ∑ l, ∑ c, energy (Y l c) := by
  set K : ℝ := 2 * Fintype.card ι * 2 ^ D * M ^ 2 with hK
  have hK0 : 0 ≤ K := by positivity
  have h1 : ∑ b, univ.sup' univ_nonempty (fun a => energy (mixedDeriv B Y a b))
      ≤ ∑ b, K * ∑ l, (energy (Y l b) + D * ∑ c, energy (pderiv b (Y l c))) :=
    sum_le_sum fun b _ => sup'_le _ _ fun a _ => energy_mixedDeriv_le B Y M D hB hD a b
  have hder : ∀ l, ∑ b, ∑ c, energy (pderiv b (Y l c)) ≤ D * ∑ c, energy (Y l c) := fun l => by
    rw [sum_comm, mul_sum]
    refine sum_le_sum fun c _ => sum_energy_pderiv_le _ D ?_
    exact le_trans (Nat.le_add_left _ _) (hD l c c)
  have h2 : ∑ b, ∑ l, (energy (Y l b) + D * ∑ c, energy (pderiv b (Y l c)))
      ≤ (1 + (D : ℝ) ^ 2) * ∑ l, ∑ c, energy (Y l c) := by
    rw [sum_comm, mul_sum]
    refine sum_le_sum fun l _ => ?_
    rw [sum_add_distrib, ← mul_sum, add_mul, one_mul, sq, mul_assoc]
    exact add_le_add le_rfl (mul_le_mul_of_nonneg_left (hder l) (Nat.cast_nonneg _))
  refine h1.trans ?_
  rw [← mul_sum, mul_assoc K]
  exact mul_le_mul_of_nonneg_left h2 hK0

end SamplingBP

end
