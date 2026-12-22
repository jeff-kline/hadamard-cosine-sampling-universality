module

public import SamplingBP.DCT.Basic
public import SamplingBP.DCT.CosSum
public import SamplingBP.Hypothesis

/-!
# The DCT-II satisfies (S) at every order

§10.1 and Corollary `cor:dct` of the paper: row orthonormality, the row Gram of `B - J_n`, and the
two inequalities of (S) with `K = √2`, `L = 1`, also after arbitrary column signs.
-/

@[expose] public section

namespace SamplingBP

open Real

/-- The rows of the DCT-II are orthonormal. -/
theorem dct_mul_transpose (n : ℕ) : dct n * (dct n).transpose = 1 := by
  ext a c
  rw [Matrix.mul_apply, Matrix.one_apply]
  simp only [Matrix.transpose_apply]
  have hn : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.2 (by have := a.isLt; omega)
  have hzero : ∀ b : Fin n, (b : ℕ) ≠ 0 →
      ∑ i : Fin n, cos (π * (b : ℕ) * ((i : ℕ) + 1 / 2) / n) = 0 := fun b hb => by
    have hb' := b.isLt
    rw [← cosSum_natCast]
    exact cosSum_eq_zero (by omega) (by omega) (by omega)
  by_cases ha : (a : ℕ) = 0
  · by_cases hc : (c : ℕ) = 0
    · have hac : a = c := Fin.ext (by omega)
      have h : ∀ i : Fin n, dct n a i * dct n c i = 1 / (n : ℝ) := fun i => by
        rw [dct_of_eq_zero ha, dct_of_eq_zero hc, div_mul_div_comm, one_mul,
          mul_self_sqrt (Nat.cast_nonneg n)]
      rw [Finset.sum_congr rfl fun i _ => h i, ite_eq_left hac, Finset.sum_const, Finset.card_univ,
        Fintype.card_fin, nsmul_eq_mul, mul_one_div_cancel hn]
    · have hac : a ≠ c := fun h => hc (h ▸ ha)
      have h : ∀ i : Fin n, dct n a i * dct n c i
          = 1 / √(n : ℝ) * (√(2 / (n : ℝ)) * cos (π * (c : ℕ) * ((i : ℕ) + 1 / 2) / n)) :=
        fun i => by rw [dct_of_eq_zero ha, dct_of_ne_zero hc]
      rw [Finset.sum_congr rfl fun i _ => h i, ite_eq_right hac, ← Finset.mul_sum, ← Finset.mul_sum,
        hzero c hc, mul_zero, mul_zero]
  · by_cases hc : (c : ℕ) = 0
    · have hac : a ≠ c := fun h => ha (h ▸ hc)
      have h : ∀ i : Fin n, dct n a i * dct n c i
          = √(2 / (n : ℝ)) * cos (π * (a : ℕ) * ((i : ℕ) + 1 / 2) / n) * (1 / √(n : ℝ)) :=
        fun i => by rw [dct_of_ne_zero ha, dct_of_eq_zero hc]
      rw [Finset.sum_congr rfl fun i _ => h i, ite_eq_right hac, ← Finset.sum_mul, ← Finset.mul_sum,
        hzero a ha, mul_zero, zero_mul]
    · have h : ∀ i : Fin n, dct n a i * dct n c i
          = 2 / (n : ℝ) * (cos (π * (a : ℕ) * ((i : ℕ) + 1 / 2) / n)
            * cos (π * (c : ℕ) * ((i : ℕ) + 1 / 2) / n)) := fun i => by
        rw [dct_of_ne_zero ha, dct_of_ne_zero hc, mul_mul_mul_comm,
          mul_self_sqrt (by positivity)]
      have ha' := a.isLt
      have hc' := c.isLt
      have hplus : cosSum n ((a : ℕ) + (c : ℕ) : ℤ) = 0 :=
        cosSum_eq_zero (by omega) (by omega) (by omega)
      rw [Finset.sum_congr rfl fun i _ => h i, ← Finset.mul_sum, sum_cos_mul_cos, hplus, add_zero]
      by_cases hac : a = c
      · rw [ite_eq_left hac, hac, sub_self, cosSum_zero]
        calc 2 / (n : ℝ) * ((n : ℝ) / 2) = (n : ℝ) / n := by ring
          _ = 1 := div_self hn
      · have hval : (a : ℕ) ≠ (c : ℕ) := fun h => hac (Fin.ext h)
        have hminus : cosSum n ((a : ℕ) - (c : ℕ) : ℤ) = 0 :=
          cosSum_eq_zero (by omega) (by omega) (by omega)
        rw [ite_eq_right hac, hminus, zero_div, mul_zero]

/-- Row and column zero of the Gram matrix of `B - J_n` vanish. -/
theorem dct_gram_of_eq_zero {n : ℕ} {a c : Fin n} (h : (a : ℕ) = 0 ∨ (c : ℕ) = 0) :
    ∑ i : Fin n, (dct n a i ^ 2 - 1 / (n : ℝ)) * (dct n c i ^ 2 - 1 / (n : ℝ)) = 0 := by
  refine Finset.sum_eq_zero fun i _ => ?_
  rcases h with h | h
  · rw [dct_sq_sub_of_eq_zero h, zero_mul]
  · rw [dct_sq_sub_of_eq_zero h, mul_zero]

/-- On nonzero indices the Gram matrix of `B - J_n` is `(1_{a=c} - 1_{a+c=n}) / (2n)`. -/
theorem dct_gram {n : ℕ} {a c : Fin n} (ha : (a : ℕ) ≠ 0) (hc : (c : ℕ) ≠ 0) :
    ∑ i : Fin n, (dct n a i ^ 2 - 1 / (n : ℝ)) * (dct n c i ^ 2 - 1 / (n : ℝ))
      = ((if a = c then 1 else 0) - (if (a : ℕ) + c = n then 1 else 0)) / (2 * (n : ℝ)) := by
  have ha' := a.isLt
  have hc' := c.isLt
  have hn : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.2 (by omega)
  have hcos : ∀ (b : ℕ) (i : Fin n), cos (2 * (π * (b : ℕ) * ((i : ℕ) + 1 / 2) / n))
      = cos (π * ((2 * b : ℕ) : ℝ) * ((i : ℕ) + 1 / 2) / n) := fun b i => by
    congr 1
    push_cast
    ring
  have h : ∀ i : Fin n, (dct n a i ^ 2 - 1 / (n : ℝ)) * (dct n c i ^ 2 - 1 / (n : ℝ))
      = (1 / (n : ℝ)) ^ 2 * (cos (π * ((2 * (a : ℕ) : ℕ) : ℝ) * ((i : ℕ) + 1 / 2) / n)
        * cos (π * ((2 * (c : ℕ) : ℕ) : ℝ) * ((i : ℕ) + 1 / 2) / n)) := fun i => by
    rw [dct_sq_sub_of_ne_zero ha, dct_sq_sub_of_ne_zero hc, hcos, hcos]
    ring
  have hminus : cosSum n (((2 * (a : ℕ) : ℕ) : ℤ) - ((2 * (c : ℕ) : ℕ) : ℤ))
      = if a = c then (n : ℝ) else 0 := by
    split_ifs with hac
    · rw [hac, sub_self, cosSum_zero]
    · have hval : (a : ℕ) ≠ (c : ℕ) := fun h => hac (Fin.ext h)
      exact cosSum_eq_zero (by omega) (by omega) (by omega)
  have hplus : cosSum n (((2 * (a : ℕ) : ℕ) : ℤ) + ((2 * (c : ℕ) : ℕ) : ℤ))
      = if (a : ℕ) + c = n then -(n : ℝ) else 0 := by
    split_ifs with hac
    · have e : ((2 * (a : ℕ) : ℕ) : ℤ) + ((2 * (c : ℕ) : ℕ) : ℤ) = 2 * (n : ℤ) := by omega
      rw [e, cosSum_two_mul]
    · rcases Nat.lt_or_ge ((a : ℕ) + c) n with hlt | hge
      · exact cosSum_eq_zero (by omega) (by omega) (by omega)
      · have e : ((2 * (a : ℕ) : ℕ) : ℤ) + ((2 * (c : ℕ) : ℕ) : ℤ)
            = (2 * ((a : ℕ) : ℤ) + 2 * ((c : ℕ) : ℤ) - 2 * (n : ℤ)) + 2 * (n : ℤ) := by omega
        rw [e, cosSum_add_two_mul, cosSum_eq_zero (by omega) (by omega) (by omega), neg_zero]
  rw [Finset.sum_congr rfl fun i _ => h i, ← Finset.mul_sum, sum_cos_mul_cos, hminus, hplus]
  split_ifs <;> field_simp <;> ring

/-- The reflection `a ↦ n - a` of the nonzero indices; it fixes `0`. -/
def reflect {n : ℕ} (a : Fin n) : Fin n :=
  if h : (a : ℕ) = 0 then a else ⟨n - a, by omega⟩

theorem val_reflect {n : ℕ} (a : Fin n) :
    (reflect a : ℕ) = if (a : ℕ) = 0 then 0 else n - a := by
  unfold reflect
  split_ifs with h
  exacts [h, rfl]

theorem reflect_involutive (n : ℕ) : Function.Involutive (reflect (n := n)) := by
  intro a
  apply Fin.ext
  have := a.isLt
  rw [val_reflect, val_reflect]
  split_ifs <;> omega

/-- The quadratic form of `(B - J_n)(B - J_n)ᵀ` in terms of the reflection `a ↦ n - a`;
`y` is `x` with the entry at index zero removed. The exactness results below are stated in this
transposed orientation, which suffices because a matrix and its transpose have the same norm. -/
theorem dct_sum_sq_transpose_eq {n : ℕ} {x y : Fin n → ℝ}
    (hy : y = fun a : Fin n => if (a : ℕ) = 0 then 0 else x a) :
    ∑ i, (∑ a, (dct n a i ^ 2 - 1 / (n : ℝ)) * x a) ^ 2
      = (∑ a, (y a ^ 2 - y a * y (reflect a))) / (2 * (n : ℝ)) := by
  have hexp : ∑ i, (∑ a, (dct n a i ^ 2 - 1 / (n : ℝ)) * x a) ^ 2
      = ∑ a, ∑ c, x a * x c
          * ∑ i, (dct n a i ^ 2 - 1 / (n : ℝ)) * (dct n c i ^ 2 - 1 / (n : ℝ)) := by
    calc ∑ i, (∑ a, (dct n a i ^ 2 - 1 / (n : ℝ)) * x a) ^ 2
        = ∑ i, ∑ a, ∑ c, x a * x c
            * ((dct n a i ^ 2 - 1 / (n : ℝ)) * (dct n c i ^ 2 - 1 / (n : ℝ))) := by
          refine Finset.sum_congr rfl fun i _ => ?_
          rw [sq, Finset.sum_mul_sum]
          exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun c _ => by ring
      _ = ∑ a, ∑ c, ∑ i, x a * x c
            * ((dct n a i ^ 2 - 1 / (n : ℝ)) * (dct n c i ^ 2 - 1 / (n : ℝ))) := by
          rw [Finset.sum_comm]
          exact Finset.sum_congr rfl fun a _ => Finset.sum_comm
      _ = _ := by simp only [← Finset.mul_sum]
  have hrow : ∀ a : Fin n, ∑ c, x a * x c
        * ∑ i, (dct n a i ^ 2 - 1 / (n : ℝ)) * (dct n c i ^ 2 - 1 / (n : ℝ))
      = (y a ^ 2 - y a * y (reflect a)) / (2 * (n : ℝ)) := fun a => by
    by_cases ha : (a : ℕ) = 0
    · have hya : y a = 0 := by
        rw [hy]
        exact ite_eq_left ha
      rw [hya, Finset.sum_eq_zero fun c _ => by rw [dct_gram_of_eq_zero (Or.inl ha), mul_zero]]
      ring
    · have hya : y a = x a := by
        rw [hy]
        exact ite_eq_right ha
      have hterm : ∀ c : Fin n, x a * x c
            * ∑ i, (dct n a i ^ 2 - 1 / (n : ℝ)) * (dct n c i ^ 2 - 1 / (n : ℝ))
          = (y a * (if a = c then y c else 0) - y a * (if c = reflect a then y c else 0))
              / (2 * (n : ℝ)) := fun c => by
        by_cases hc : (c : ℕ) = 0
        · have hyc : y c = 0 := by
            rw [hy]
            exact ite_eq_left hc
          rw [dct_gram_of_eq_zero (Or.inr hc), hyc]
          simp
        · have hyc : y c = x c := by
            rw [hy]
            exact ite_eq_right hc
          have hiff : (a : ℕ) + c = n ↔ c = reflect a := by
            have := a.isLt
            rw [Fin.ext_iff, val_reflect, ite_eq_right ha]
            omega
          rw [dct_gram ha hc, hya, hyc]
          simp only [hiff]
          split_ifs <;> ring
      rw [Finset.sum_congr rfl fun c _ => hterm c, ← Finset.sum_div, Finset.sum_sub_distrib,
        ← Finset.mul_sum, ← Finset.mul_sum, Finset.sum_ite_eq, Finset.sum_ite_eq',
        ite_eq_left (Finset.mem_univ _), ite_eq_left (Finset.mem_univ _), sq]
  rw [hexp, Finset.sum_congr rfl fun a _ => hrow a, ← Finset.sum_div]

/-- The second inequality of (S) for the DCT-II, `‖(B - J_n)ᵀ x‖² ≤ ‖x‖² / n`. -/
theorem dct_sum_sq_transpose_le (n : ℕ) (x : Fin n → ℝ) :
    ∑ i, (∑ a, (dct n a i ^ 2 - 1 / (n : ℝ)) * x a) ^ 2 ≤ 1 / (n : ℝ) * ∑ a, x a ^ 2 := by
  obtain ⟨y, hy⟩ : ∃ y : Fin n → ℝ, y = fun a : Fin n => if (a : ℕ) = 0 then 0 else x a :=
    ⟨_, rfl⟩
  have hswap : ∑ a, y (reflect a) ^ 2 = ∑ a, y a ^ 2 :=
    Equiv.sum_comp (Function.Involutive.toPerm reflect (reflect_involutive n)) (fun a => y a ^ 2)
  have hbound : ∑ a, (y a ^ 2 - y a * y (reflect a)) ≤ 2 * ∑ a, y a ^ 2 := by
    calc ∑ a, (y a ^ 2 - y a * y (reflect a))
        ≤ ∑ a, (y a ^ 2 + (y a ^ 2 + y (reflect a) ^ 2) / 2) :=
          Finset.sum_le_sum fun a _ => by nlinarith [sq_nonneg (y a + y (reflect a))]
      _ = 2 * ∑ a, y a ^ 2 := by
          rw [Finset.sum_add_distrib, ← Finset.sum_div, Finset.sum_add_distrib, hswap]
          ring
  have hyx : ∑ a, y a ^ 2 ≤ ∑ a, x a ^ 2 := by
    refine Finset.sum_le_sum fun a _ => ?_
    simp only [hy]
    split_ifs
    · rw [zero_pow two_ne_zero]
      exact sq_nonneg _
    · exact le_rfl
  rw [dct_sum_sq_transpose_eq hy]
  calc (∑ a, (y a ^ 2 - y a * y (reflect a))) / (2 * (n : ℝ))
      ≤ (2 * ∑ a, x a ^ 2) / (2 * (n : ℝ)) :=
        div_le_div_of_nonneg_right (by linarith) (by positivity)
    _ = 1 / (n : ℝ) * ∑ a, x a ^ 2 := by ring

/-- For `n ≤ 2` the matrix `B - J_n` is zero: the second norm in (S) vanishes. -/
theorem dct_sum_sq_transpose_eq_zero {n : ℕ} (hn : n ≤ 2) (x : Fin n → ℝ) :
    ∑ i, (∑ a, (dct n a i ^ 2 - 1 / (n : ℝ)) * x a) ^ 2 = 0 := by
  obtain ⟨y, hy⟩ : ∃ y : Fin n → ℝ, y = fun a : Fin n => if (a : ℕ) = 0 then 0 else x a :=
    ⟨_, rfl⟩
  have hfix : ∀ a : Fin n, reflect a = a := fun a => by
    have := a.isLt
    apply Fin.ext
    rw [val_reflect]
    split_ifs <;> omega
  rw [dct_sum_sq_transpose_eq hy,
    Finset.sum_eq_zero fun a _ => by rw [hfix, sq, sub_self], zero_div]

/-- For `n ≥ 3` the bound `1 / n` is attained, by `e_1 - e_{n-1}`: the second norm in (S) is
exactly `1 / √n`. -/
theorem dct_sum_sq_transpose_attained {n : ℕ} (hn : 3 ≤ n) :
    ∃ x : Fin n → ℝ, 0 < ∑ a, x a ^ 2 ∧
      ∑ i, (∑ a, (dct n a i ^ 2 - 1 / (n : ℝ)) * x a) ^ 2 = 1 / (n : ℝ) * ∑ a, x a ^ 2 := by
  obtain ⟨x, hx⟩ : ∃ x : Fin n → ℝ, x = fun a : Fin n =>
      if (a : ℕ) = 1 then 1 else if (a : ℕ) = n - 1 then -1 else 0 := ⟨_, rfl⟩
  have hx0 : x = fun a : Fin n => if (a : ℕ) = 0 then 0 else x a := by
    funext a
    split_ifs with h
    · rw [hx]
      simp only
      rw [ite_eq_right (by omega), ite_eq_right (by omega)]
    · rfl
  have hodd : ∀ a : Fin n, x (reflect a) = -x a := fun a => by
    have := a.isLt
    simp only [hx, val_reflect]
    split_ifs <;> first | contradiction | (exfalso; omega) | norm_num
  have hpos : 0 < ∑ a, x a ^ 2 := by
    have h1 : x ⟨1, by omega⟩ ^ 2 = 1 := by
      rw [hx]
      simp
    have h2 := Finset.single_le_sum (f := fun a => x a ^ 2) (fun _ _ => sq_nonneg _)
      (Finset.mem_univ (⟨1, by omega⟩ : Fin n))
    linarith
  refine ⟨x, hpos, ?_⟩
  have h2 : ∑ a, (x a ^ 2 - x a * x (reflect a)) = 2 * ∑ a, x a ^ 2 := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun a _ => by
      rw [hodd]
      ring
  rw [dct_sum_sq_transpose_eq hx0, h2]
  ring

/-- **The DCT-II satisfies (S)** with `K = √2`, `L = 1` at every order. -/
theorem dct_entryBounds (n : ℕ) : EntryBounds (dct n) (√2) 1 := by
  refine entryBounds_iff_transpose.2 ⟨abs_dct_le n, fun x => ?_⟩
  rw [one_pow]
  exact dct_sum_sq_transpose_le n x

/-- (S) for the DCT-II in the signed coordinates `U = H diag(σ)` of Corollary `cor:dct`. -/
theorem dct_entryBounds_signs (n : ℕ) {σ : Fin n → ℝ} (hσ : ∀ i, σ i ^ 2 = 1) :
    EntryBounds (dct n * Matrix.diagonal σ) (√2) 1 := by
  exact (dct_entryBounds n).mul_diagonal_signs hσ

end SamplingBP

end
