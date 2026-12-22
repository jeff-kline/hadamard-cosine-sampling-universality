module

public import SamplingBP.Mask.Product

/-!
# Collision loss

`badPart p` keeps the monomials of `p` in which some label is repeated.
-/

@[expose] public section

namespace SamplingBP

open MvPolynomial Finset

variable {σ : Type*} [Fintype σ]

/-- The part of `p` on non-squarefree monomials. -/
noncomputable def badPart (p : MvPolynomial σ ℝ) : MvPolynomial σ ℝ := by
  classical
  exact AddMonoidAlgebra.ofCoeff (p.coeff.filter fun α => ¬ ∀ i, α i ≤ 1)

theorem coeff_badPart (p : MvPolynomial σ ℝ) (α : σ →₀ ℕ) :
    (badPart p).coeff α = if ∀ i, α i ≤ 1 then 0 else p.coeff α := by
  classical
  unfold badPart
  rw [AddMonoidAlgebra.coeff_ofCoeff, Finsupp.filter_apply, ite_not]

theorem energy_badPart (p : MvPolynomial σ ℝ) :
    energy (badPart p)
      = ∑ α ∈ p.support, if ∀ i, α i ≤ 1 then 0 else fact α * p.coeff α ^ 2 := by
  have hsub : (badPart p).support ⊆ p.support := fun α h => by
    rw [mem_support_iff, coeff_badPart] at h
    rw [mem_support_iff]
    intro hz
    exact h (by rw [hz, ite_self])
  rw [energy_eq_sum (badPart p) p.support hsub]
  refine sum_congr rfl fun α _ => ?_
  rw [coeff_badPart]
  split_ifs
  · ring
  · rfl

theorem badPart_sum_smul {τ : Type*} (s : Finset τ) (w : τ → ℝ) (p : τ → MvPolynomial σ ℝ) :
    badPart (∑ y ∈ s, w y • p y) = ∑ y ∈ s, w y • badPart (p y) := by
  refine MvPolynomial.ext _ _ fun α => ?_
  simp only [coeff_badPart, coeff_sum, MvPolynomial.coeff_smul]
  split_ifs
  · simp
  · rfl

/-- Collision loss of one creation: `E (Bad (X a * Y)) ≤ (D + 1) (E (Bad Y) + E (∂_a Y))`. -/
theorem energy_badPart_X_mul_le (a : σ) (Y : MvPolynomial σ ℝ) (D : ℕ) (hD : Y.totalDegree ≤ D) :
    energy (badPart (X a * Y)) ≤ (D + 1) * (energy (badPart Y) + energy (pderiv a Y)) := by
  classical
  rw [energy_badPart, support_X_mul, sum_map, energy_badPart, energy_pderiv, ← sum_add_distrib,
    mul_sum]
  refine sum_le_sum fun α hα => ?_
  rw [addLeftEmbedding_apply, coeff_X_mul, fact_single_add]
  have hdeg : ∑ i, α i ≤ D := by
    rw [← Finsupp.sum_fintype α (fun _ e => e) fun _ => rfl]
    exact (le_totalDegree hα).trans hD
  have haD : α a ≤ D := (single_le_sum (fun i _ => Nat.zero_le _) (mem_univ a)).trans hdeg
  have ht : 0 ≤ fact α * Y.coeff α ^ 2 := mul_nonneg (fact_pos α).le (sq_nonneg _)
  have haR : (α a : ℝ) ≤ D := by exact_mod_cast haD
  have ha0 : (0 : ℝ) ≤ α a := Nat.cast_nonneg _
  have hD0 : (0 : ℝ) ≤ D := Nat.cast_nonneg _
  by_cases hnew : ∀ i, (Finsupp.single a 1 + α : σ →₀ ℕ) i ≤ 1
  · rw [ite_eq_left hnew]
    refine mul_nonneg (by positivity) (add_nonneg ?_ (mul_nonneg ha0 ht))
    split_ifs
    · exact le_rfl
    · exact ht
  rw [ite_eq_right hnew, mul_assoc]
  by_cases hold : ∀ i, α i ≤ 1
  · have h1 : α a = 1 := by
      refine le_antisymm (hold a) (Nat.one_le_iff_ne_zero.mpr fun h0 => hnew fun i => ?_)
      rw [Finsupp.add_apply, Finsupp.single_apply]
      split_ifs with h
      · subst h
        omega
      · rw [zero_add]
        exact hold i
    have hD1 : (1 : ℝ) ≤ D := by exact_mod_cast h1 ▸ haD
    rw [ite_eq_left hold, h1, Nat.cast_one, zero_add, one_mul]
    exact mul_le_mul_of_nonneg_right (by linarith) ht
  · rw [ite_eq_right hold]
    refine mul_le_mul (by linarith) ?_ ht (by positivity)
    exact le_add_of_nonneg_right (mul_nonneg ha0 ht)

/-- Parseval over sites after deletion, for `T i = ∑ a, U a i • (X a * Y a)`. -/
theorem sum_energy_badPart_sites [DecidableEq σ] (U : Matrix σ σ ℝ) (hU : U * U.transpose = 1)
    (Y : σ → MvPolynomial σ ℝ) :
    ∑ i, energy (badPart (∑ a, U a i • (X a * Y a)))
      = ∑ a, energy (badPart (X a * Y a)) := by
  simp_rw [badPart_sum_smul]
  refine sum_energy_sum_smul U.transpose ?_ fun a => badPart (X a * Y a)
  rw [Matrix.transpose_transpose]
  exact hU

/-- Deletion commutes with the orthogonal change `Y a = ∑ i, U a i • F i`. -/
theorem sum_energy_badPart_labels [DecidableEq σ] (U : Matrix σ σ ℝ) (hU : U * U.transpose = 1)
    (F : σ → MvPolynomial σ ℝ) :
    ∑ a, energy (badPart (∑ i, U a i • F i)) = ∑ i, energy (badPart (F i)) := by
  simp_rw [badPart_sum_smul]
  exact sum_energy_sum_smul U (mul_eq_one_comm.mp hU) fun i => badPart (F i)

/-- The collision loss of all sites together. -/
theorem sum_energy_badPart_sites_le [DecidableEq σ] (U : Matrix σ σ ℝ)
    (hU : U * U.transpose = 1) (Y : σ → MvPolynomial σ ℝ) (D : ℕ)
    (hD : ∀ a, (Y a).totalDegree ≤ D) :
    ∑ i, energy (badPart (∑ a, U a i • (X a * Y a)))
      ≤ (D + 1) * ∑ a, (energy (badPart (Y a)) + energy (pderiv a (Y a))) := by
  rw [sum_energy_badPart_sites U hU, mul_sum]
  exact sum_le_sum fun a _ => energy_badPart_X_mul_le a (Y a) D (hD a)

end SamplingBP

end
