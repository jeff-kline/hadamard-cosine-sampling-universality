module

public import SamplingBP.Mask.Product

/-!
# The crossed Gram term

For `U` with `U * Uᵀ = 1` and `E a b = [A a b, C b a]`, the sum over sites `i` of the absolute
crossed term is controlled by the total energy of `A` and the column maxima of the energy of `C`.
-/

@[expose] public section

namespace SamplingBP

open MvPolynomial Finset

variable {σ : Type*} [Fintype σ]

theorem sum_abs_crossed_le [DecidableEq σ] (U : Matrix σ σ ℝ) (hU : U * U.transpose = 1)
    (E r : σ → σ → ℝ) (m : σ → ℝ) (hr : ∀ a b, 0 ≤ r a b) (hm : ∀ a, 0 ≤ m a)
    (hE : ∀ a b, E a b ^ 2 ≤ r a b * m a) :
    ∑ i, |∑ a, ∑ b, U a i * U b i * E a b| ≤ √(∑ a, ∑ b, r a b) * √(∑ a, m a) := by
  have horth : ∀ b b', ∑ i, U b i * U b' i = if b = b' then 1 else 0 := fun b b' => by
    have h := congrFun (congrFun hU b) b'
    rwa [Matrix.mul_apply, Matrix.one_apply] at h
  have hpars : ∀ v : σ → ℝ, ∑ i, (∑ b, U b i * v b) ^ 2 = ∑ b, v b ^ 2 := fun v => by
    have hexp : ∀ i, (∑ b, U b i * v b) ^ 2
        = ∑ b, ∑ b', (U b i * U b' i) * (v b * v b') := fun i => by
      rw [sq, sum_mul_sum]
      exact sum_congr rfl fun b _ => sum_congr rfl fun b' _ => by ring
    simp_rw [hexp]
    rw [sum_comm]
    refine sum_congr rfl fun b _ => ?_
    rw [sum_comm]
    simp_rw [← sum_mul, horth, ite_mul, one_mul, zero_mul]
    rw [sum_ite_eq univ b, ite_eq_left (mem_univ b), sq]
  have hcol : ∀ a, ∑ i, |U a i| ^ 2 = 1 := fun a => by
    simp_rw [sq_abs, sq]
    rw [horth, ite_eq_left rfl]
  have hrow : ∀ a, ∑ i, |U a i| * |∑ b, U b i * E a b| ≤ √(∑ b, r a b) * √(m a) := fun a => by
    refine (Real.sum_mul_le_sqrt_mul_sqrt univ _ _).trans ?_
    simp_rw [hcol a, sq_abs]
    rw [Real.sqrt_one, one_mul, hpars, ← Real.sqrt_mul (sum_nonneg fun b _ => hr a b), sum_mul]
    exact Real.sqrt_le_sqrt (sum_le_sum fun b _ => hE a b)
  have htri : ∀ i, |∑ a, ∑ b, U a i * U b i * E a b|
      ≤ ∑ a, |U a i| * |∑ b, U b i * E a b| := fun i => by
    refine (abs_sum_le_sum_abs _ _).trans (le_of_eq (sum_congr rfl fun a _ => ?_))
    rw [← abs_mul, mul_sum]
    exact congrArg _ (sum_congr rfl fun b _ => by ring)
  refine (sum_le_sum fun i _ => htri i).trans ?_
  rw [sum_comm]
  refine (sum_le_sum fun a _ => hrow a).trans ?_
  exact Real.sum_sqrt_mul_sqrt_le univ (fun a => sum_nonneg fun b _ => hr a b) hm

/-- Crossed Gram bound, with the maximum over `b` of `E (C b a)` for each `a`. -/
theorem crossed_gram_le [DecidableEq σ] [Nonempty σ] (U : Matrix σ σ ℝ)
    (hU : U * U.transpose = 1) (A C : σ → σ → MvPolynomial σ ℝ) :
    ∑ i, |∑ a, ∑ b, U a i * U b i * bracket (A a b) (C b a)|
      ≤ √(∑ a, ∑ b, energy (A a b))
        * √(∑ a, univ.sup' univ_nonempty fun b => energy (C b a)) := by
  have hle : ∀ a b, energy (C b a) ≤ univ.sup' univ_nonempty fun b => energy (C b a) :=
    fun a b => le_sup' (fun b => energy (C b a)) (mem_univ b)
  refine sum_abs_crossed_le U hU _ (fun a b => energy (A a b)) _ (fun a b => energy_nonneg _)
    (fun a => ?_) fun a b => ?_
  · exact (energy_nonneg _).trans (hle a (Classical.arbitrary σ))
  · exact (bracket_sq_le _ _).trans (mul_le_mul_of_nonneg_left (hle a b) (energy_nonneg _))

end SamplingBP

end
