module

public import SamplingBP.Mask.Collision
public import SamplingBP.Mask.Tests

/-!
# Dictionary between tensors on ordered slots and polynomials

For `A : (Fin d → σ) → ℝ` set `toPoly A = ∑ f, A f * X (f 0) * ⋯ * X (f (d-1))`. For symmetric
tensors the energy of `toPoly A` is `d!` times the sum of `A f ^ 2` over ordered tuples.
-/

@[expose] public section

namespace SamplingBP

open MvPolynomial Finset

variable {σ : Type*} {d e : ℕ}

/-- The multiplicity vector of an ordered tuple of labels. -/
noncomputable def tupleCount (f : Fin d → σ) : σ →₀ ℕ := ∑ k, Finsupp.single (f k) 1

/-- A tensor on ordered slots is symmetric when it is invariant under permuting the slots. -/
def IsSymmTensor (A : (Fin d → σ) → ℝ) : Prop :=
  ∀ (π : Equiv.Perm (Fin d)) (f : Fin d → σ), A (f ∘ π) = A f

theorem tupleCount_comp (f : Fin d → σ) (π : Equiv.Perm (Fin d)) :
    tupleCount (f ∘ π) = tupleCount f := by
  unfold tupleCount
  exact Equiv.sum_comp π fun k => Finsupp.single (f k) 1

theorem tupleCount_cons (a : σ) (f : Fin d → σ) :
    tupleCount (Fin.cons a f : Fin (d + 1) → σ) = Finsupp.single a 1 + tupleCount f := by
  unfold tupleCount
  rw [Fin.sum_univ_succ, Fin.cons_zero]
  simp only [Fin.cons_succ]

theorem tupleCount_append (f : Fin d → σ) (g : Fin e → σ) :
    tupleCount (Fin.append f g) = tupleCount f + tupleCount g := by
  unfold tupleCount
  rw [Fin.sum_univ_add]
  simp only [Fin.append_left, Fin.append_right]

theorem tupleCount_apply [DecidableEq σ] (f : Fin d → σ) (s : σ) :
    tupleCount f s = (univ.filter fun k => f k = s).card := by
  unfold tupleCount
  rw [Finsupp.finsetSum_apply, card_filter]
  exact sum_congr rfl fun k _ => by rw [Finsupp.single_apply]

theorem exists_perm_of_tupleCount_eq (f g : Fin d → σ) (h : tupleCount f = tupleCount g) :
    ∃ π : Equiv.Perm (Fin d), g = f ∘ π := by
  classical
  have hcard : ∀ s, Fintype.card {k // g k = s} = Fintype.card {k // f k = s} := fun s => by
    have hs := DFunLike.congr_fun h s
    rw [tupleCount_apply, tupleCount_apply] at hs
    rw [Fintype.card_subtype, Fintype.card_subtype]
    exact hs.symm
  refine ⟨Equiv.ofFiberEquiv fun s => Fintype.equivOfCardEq (hcard s), funext fun k => ?_⟩
  exact (Equiv.ofFiberEquiv_map (fun s => Fintype.equivOfCardEq (hcard s)) k).symm

variable [Fintype σ]

theorem sum_tupleCount (f : Fin d → σ) : ∑ s, tupleCount f s = d := by
  classical
  simp_rw [tupleCount_apply]
  rw [← card_eq_sum_card_fiberwise fun k _ => mem_univ (f k), card_univ, Fintype.card_fin]

/-- The polynomial of a tensor on ordered slots. -/
noncomputable def toPoly (A : (Fin d → σ) → ℝ) : MvPolynomial σ ℝ :=
  ∑ f, monomial (tupleCount f) (A f)

/-- `toPoly A` is the sum of `A f * ∏ k, X (f k)` over ordered tuples. -/
theorem toPoly_eq_sum_prod [DecidableEq σ] (A : (Fin d → σ) → ℝ) :
    toPoly A = ∑ f, C (A f) * ∏ k, X (f k) := by
  unfold toPoly tupleCount
  refine sum_congr rfl fun f _ => ?_
  simp only [X]
  rw [← monomial_sum_one, C_mul_monomial, mul_one]

theorem coeff_toPoly [DecidableEq σ] (A : (Fin d → σ) → ℝ) (α : σ →₀ ℕ) :
    (toPoly A).coeff α = ∑ f, if tupleCount f = α then A f else 0 := by
  unfold toPoly
  rw [coeff_sum]
  exact sum_congr rfl fun f _ => by rw [coeff_monomial]

/-- Multinomial count: `α!` times the coefficient of `(∑ a, X a) ^ d` at `α` is `d!`. -/
theorem fact_mul_coeff_sum_X_pow [DecidableEq σ] (d : ℕ) (α : σ →₀ ℕ) :
    fact α * ((∑ a, X a : MvPolynomial σ ℝ) ^ d).coeff α
      = if ∑ s, α s = d then (d.factorial : ℝ) else 0 := by
  induction d generalizing α with
  | zero =>
    rw [pow_zero, coeff_one]
    by_cases h : (0 : σ →₀ ℕ) = α
    · subst h
      simp [fact_zero]
    · have hne : ¬ ∑ s, α s = 0 := fun h0 => h (Finsupp.ext fun s => by
        rw [Finsupp.zero_apply]
        exact (sum_eq_zero_iff.mp h0 s (mem_univ s)).symm)
      rw [ite_eq_right h, ite_eq_right hne, mul_zero]
  | succ d ih =>
    have hstep : ∀ a, fact α * (X a * (∑ a, X a : MvPolynomial σ ℝ) ^ d).coeff α
        = (α a : ℝ) * (if ∑ s, α s = d + 1 then (d.factorial : ℝ) else 0) := by
      intro a
      rw [coeff_X_mul']
      by_cases ha : a ∈ α.support
      · rw [ite_eq_left ha]
        have hpos : 1 ≤ α a := Nat.one_le_iff_ne_zero.mpr (Finsupp.mem_support_iff.mp ha)
        obtain ⟨β, rfl⟩ : ∃ β, α = Finsupp.single a 1 + β :=
          ⟨α - Finsupp.single a 1,
            (add_tsub_cancel_of_le (Finsupp.single_le_iff.mpr hpos)).symm⟩
        have hsum : ∑ s, (Finsupp.single a 1 + β : σ →₀ ℕ) s = (∑ s, β s) + 1 := by
          simp only [Finsupp.add_apply, sum_add_distrib, Finsupp.single_apply, sum_ite_eq,
            mem_univ, ite_true]
          rw [add_comm]
        have hval : (Finsupp.single a 1 + β : σ →₀ ℕ) a = β a + 1 := by
          rw [Finsupp.add_apply, Finsupp.single_eq_same, add_comm]
        rw [add_tsub_cancel_left, fact_single_add, mul_assoc, ih, hsum, hval]
        simp only [Nat.add_right_cancel_iff]
        push_cast
        rfl
      · rw [ite_eq_right ha, Finsupp.notMem_support_iff.mp ha, Nat.cast_zero, zero_mul, mul_zero]
    rw [pow_succ', sum_mul, coeff_sum, mul_sum]
    simp_rw [hstep]
    rw [← sum_mul, ← Nat.cast_sum]
    split_ifs with h
    · rw [h, Nat.factorial_succ]
      push_cast
      rfl
    · rw [mul_zero]

/-- The number of ordered tuples with the multiplicities of `f`, times `α!`, is `d!`. -/
theorem card_tupleCount_mul_fact [DecidableEq σ] (f : Fin d → σ) :
    ((univ.filter fun g : Fin d → σ => tupleCount g = tupleCount f).card : ℝ)
      * fact (tupleCount f) = d.factorial := by
  have hpow : (∑ a, X a : MvPolynomial σ ℝ) ^ d = toPoly fun _ : Fin d → σ => (1 : ℝ) := by
    rw [Fintype.sum_pow, toPoly_eq_sum_prod]
    exact sum_congr rfl fun g _ => by rw [C_1, one_mul]
  have h := fact_mul_coeff_sum_X_pow d (tupleCount f)
  rw [ite_eq_left (sum_tupleCount f), hpow, coeff_toPoly, sum_boole] at h
  rw [mul_comm]
  exact h

/-- Multiplicity identity: `α! (p_A)_α = d! A_α`. -/
theorem fact_mul_coeff_toPoly [DecidableEq σ] (A : (Fin d → σ) → ℝ) (hA : IsSymmTensor A)
    (f : Fin d → σ) :
    fact (tupleCount f) * (toPoly A).coeff (tupleCount f) = d.factorial * A f := by
  have hcoeff : (toPoly A).coeff (tupleCount f)
      = ((univ.filter fun g : Fin d → σ => tupleCount g = tupleCount f).card : ℝ) * A f := by
    rw [coeff_toPoly, ← sum_filter, ← nsmul_eq_mul, ← sum_const]
    refine sum_congr rfl fun g hg => ?_
    obtain ⟨π, rfl⟩ := exists_perm_of_tupleCount_eq f g (mem_filter.mp hg).2.symm
    exact hA π f
  rw [hcoeff, ← card_tupleCount_mul_fact f]
  ring

theorem bracket_toPoly [DecidableEq σ] (A B : (Fin d → σ) → ℝ) (hB : IsSymmTensor B) :
    bracket (toPoly A) (toPoly B) = d.factorial * ∑ f, A f * B f := by
  conv_lhs => arg 1; unfold toPoly
  rw [bracket_sum_left, mul_sum]
  refine sum_congr rfl fun f _ => ?_
  rw [bracket_monomial_left, mul_right_comm, fact_mul_coeff_toPoly B hB]
  ring

/-- The energy of `toPoly A` is the squared starred norm of a symmetric tensor of degree `d`. -/
theorem energy_toPoly [DecidableEq σ] (A : (Fin d → σ) → ℝ) (hA : IsSymmTensor A) :
    energy (toPoly A) = d.factorial * ∑ f, A f ^ 2 := by
  rw [energy, bracket_toPoly A A hA]
  simp_rw [sq]

theorem bracket_toPoly_of_ne [DecidableEq σ] (A : (Fin d → σ) → ℝ) (B : (Fin e → σ) → ℝ)
    (h : d ≠ e) : bracket (toPoly A) (toPoly B) = 0 := by
  conv_lhs => arg 1; unfold toPoly
  rw [bracket_sum_left]
  refine sum_eq_zero fun f _ => ?_
  have h0 : (toPoly B).coeff (tupleCount f) = 0 := by
    rw [coeff_toPoly]
    refine sum_eq_zero fun g _ => ite_eq_right fun hg => h ?_
    rw [← sum_tupleCount f, ← sum_tupleCount g, hg]
  rw [bracket_monomial_left, h0, mul_zero]

/-- The starred inner product `∑ d, d! ⟨A d, B d⟩` of inhomogeneous symmetric tensors. -/
theorem bracket_sum_toPoly [DecidableEq σ] (A B : (n : ℕ) → (Fin n → σ) → ℝ)
    (hB : ∀ n, IsSymmTensor (B n)) (D : ℕ) :
    bracket (∑ n ∈ range (D + 1), toPoly (A n)) (∑ n ∈ range (D + 1), toPoly (B n))
      = ∑ n ∈ range (D + 1), (n.factorial : ℝ) * ∑ f, A n f * B n f := by
  rw [bracket_sum_left]
  refine sum_congr rfl fun n hn => ?_
  rw [bracket_sum_right, sum_eq_single n]
  · exact bracket_toPoly _ _ (hB n)
  · exact fun m _ hm => bracket_toPoly_of_ne _ _ hm.symm
  · exact fun h => absurd hn h

theorem toPoly_comp_perm (A : (Fin d → σ) → ℝ) (π : Equiv.Perm (Fin d)) :
    toPoly (fun f => A (f ∘ π)) = toPoly A := by
  classical
  unfold toPoly
  refine Fintype.sum_equiv (Equiv.arrowCongr π.symm (Equiv.refl σ)) _ _ fun f => ?_
  have h : Equiv.arrowCongr π.symm (Equiv.refl σ) f = f ∘ π := rfl
  rw [h, tupleCount_comp]

/-- Symmetrization by averaging does not change the polynomial. -/
theorem toPoly_symmetrize (A : (Fin d → σ) → ℝ) :
    toPoly (fun f => (d.factorial : ℝ)⁻¹ * ∑ π : Equiv.Perm (Fin d), A (f ∘ π)) = toPoly A := by
  have hlin : toPoly (fun f => (d.factorial : ℝ)⁻¹ * ∑ π : Equiv.Perm (Fin d), A (f ∘ π))
      = (d.factorial : ℝ)⁻¹ • ∑ π : Equiv.Perm (Fin d), toPoly fun f => A (f ∘ π) := by
    unfold toPoly
    rw [sum_comm, smul_sum]
    refine sum_congr rfl fun f _ => ?_
    rw [← map_sum, smul_monomial, smul_eq_mul]
  rw [hlin]
  simp_rw [toPoly_comp_perm]
  rw [sum_const, card_univ, Fintype.card_perm, Fintype.card_fin,
    ← Nat.cast_smul_eq_nsmul ℝ, inv_smul_smul₀]
  exact_mod_cast d.factorial_ne_zero

/-- The tensor product on ordered slots becomes the product of polynomials. -/
theorem toPoly_outer (A : (Fin d → σ) → ℝ) (B : (Fin e → σ) → ℝ) :
    toPoly (fun f : Fin (d + e) → σ =>
      A (fun k => f (Fin.castAdd e k)) * B (fun k => f (Fin.natAdd d k)))
      = toPoly A * toPoly B := by
  classical
  unfold toPoly
  rw [sum_mul_sum, ← Fintype.sum_prod_type']
  symm
  refine Fintype.sum_equiv (Fin.appendEquiv d e) _ _ fun x => ?_
  have h : Fin.appendEquiv d e x = Fin.append x.1 x.2 := rfl
  rw [monomial_mul_monomial, h, tupleCount_append]
  simp only [Fin.append_left, Fin.append_right]

/-- The unit tensor `e_a` becomes the variable `X a`. -/
theorem toPoly_unit [DecidableEq σ] (a : σ) :
    toPoly (fun f : Fin 1 → σ => if f 0 = a then (1 : ℝ) else 0) = X a := by
  unfold toPoly
  rw [sum_eq_single fun _ => a]
  · dsimp only
    rw [ite_eq_left rfl, X, tupleCount, Fin.sum_univ_one]
  · intro f _ hf
    have h0 : f 0 ≠ a := fun h => hf (funext fun k => by rw [Subsingleton.elim k 0, h])
    dsimp only
    rw [ite_eq_right h0, monomial_zero]
  · exact fun h => absurd (mem_univ _) h

/-- The derivative `D_a` of the paper (`d + 1` times a slice) becomes `∂_a`. -/
theorem pderiv_toPoly [DecidableEq σ] (A : (Fin (d + 1) → σ) → ℝ) (hA : IsSymmTensor A) (a : σ) :
    pderiv a (toPoly A) = toPoly fun f : Fin d → σ => (d + 1) * A (Fin.cons a f) := by
  refine MvPolynomial.ext _ _ fun α => ?_
  rw [coeff_pderiv, coeff_toPoly, coeff_toPoly]
  by_cases h : ∃ f0 : Fin d → σ, tupleCount f0 = α
  · obtain ⟨f0, rfl⟩ := h
    set g0 : Fin (d + 1) → σ := Fin.cons a f0 with hg0
    have hcount : tupleCount f0 + Finsupp.single a 1 = tupleCount g0 := by
      rw [hg0, tupleCount_cons, add_comm]
    have hL := fact_mul_coeff_toPoly A hA g0
    rw [coeff_toPoly] at hL
    have hR := fact_mul_coeff_toPoly (fun f : Fin d → σ => A (Fin.cons a f))
      (fun π f => by
        have hcf : tupleCount (Fin.cons a (f ∘ π) : Fin (d + 1) → σ)
            = tupleCount (Fin.cons a f : Fin (d + 1) → σ) := by
          rw [tupleCount_cons, tupleCount_cons, tupleCount_comp]
        obtain ⟨ρ, hρ⟩ := exists_perm_of_tupleCount_eq _ _ hcf.symm
        change A (Fin.cons a (f ∘ π)) = A (Fin.cons a f)
        rw [hρ]
        exact hA ρ _) f0
    rw [coeff_toPoly] at hR
    have hfact : fact (tupleCount g0) = ((tupleCount f0 a : ℝ) + 1) * fact (tupleCount f0) := by
      rw [hg0, tupleCount_cons, fact_single_add]
    have hscale : (∑ f : Fin d → σ, if tupleCount f = tupleCount f0
          then ((d : ℝ) + 1) * A (Fin.cons a f) else 0)
        = ((d : ℝ) + 1) * ∑ f : Fin d → σ, if tupleCount f = tupleCount f0
          then A (Fin.cons a f) else 0 := by
      rw [mul_sum]
      exact sum_congr rfl fun f _ => by rw [mul_ite, mul_zero]
    rw [hcount, hscale]
    refine mul_left_cancel₀ (fact_pos (tupleCount f0)).ne' ?_
    rw [Nat.factorial_succ, Nat.cast_mul, Nat.cast_add, Nat.cast_one, hfact] at hL
    dsimp only at hR
    rw [← hg0] at hR
    linear_combination hL - ((d : ℝ) + 1) * hR
  · have hR : (∑ f : Fin d → σ, if tupleCount f = α
        then ((d : ℝ) + 1) * A (Fin.cons a f) else 0) = 0 :=
      sum_eq_zero fun f _ => ite_eq_right fun hf => h ⟨f, hf⟩
    have hL : (∑ g : Fin (d + 1) → σ, if tupleCount g = α + Finsupp.single a 1
        then A g else 0) = 0 := by
      refine sum_eq_zero fun g _ => ite_eq_right fun hg => h ?_
      have ha : tupleCount g a ≠ 0 := by
        rw [hg, Finsupp.add_apply, Finsupp.single_eq_same]
        omega
      rw [tupleCount_apply] at ha
      obtain ⟨k, hk⟩ := card_ne_zero.mp ha
      have hka : g k = a := (mem_filter.mp hk).2
      set g' := g ∘ Equiv.swap 0 k with hg'
      have h0 : g' 0 = a := by rw [hg', Function.comp_apply, Equiv.swap_apply_left, hka]
      have hcons : (Fin.cons a (Fin.tail g') : Fin (d + 1) → σ) = g' := by
        rw [← h0, Fin.cons_self_tail]
      refine ⟨Fin.tail g', ?_⟩
      have h1 : tupleCount g' = α + Finsupp.single a 1 := by
        rw [hg', tupleCount_comp, hg]
      rw [← hcons, tupleCount_cons, add_comm α] at h1
      exact add_left_cancel h1
    rw [hL, hR, zero_mul]

/-- Display (3) of the paper for one degree, read on polynomials. -/
theorem sum_energy_pderiv_toPoly (A : (Fin d → σ) → ℝ) :
    ∑ a, energy (pderiv a (toPoly A)) = d * energy (toPoly A) := by
  classical
  rw [sum_energy_pderiv, energy_eq_sum (toPoly A) (toPoly A).support Subset.rfl, mul_sum]
  refine sum_congr rfl fun α hα => ?_
  have h : ∑ i, α i = d := by
    rw [mem_support_iff, coeff_toPoly] at hα
    obtain ⟨f, -, hf⟩ := exists_ne_zero_of_sum_ne_zero hα
    have hfa : tupleCount f = α := by
      by_contra hne
      exact hf (ite_eq_right hne)
    rw [← hfa, sum_tupleCount]
  rw [← Nat.cast_sum, h]

/-- Deletion of repeated labels `1 - P` becomes `badPart`. -/
theorem badPart_toPoly [DecidableEq σ] (A : (Fin d → σ) → ℝ) :
    badPart (toPoly A) = toPoly fun f => if Function.Injective f then 0 else A f := by
  have hinj : ∀ f : Fin d → σ, Function.Injective f ↔ ∀ s, tupleCount f s ≤ 1 := fun f => by
    simp_rw [tupleCount_apply, card_le_one, mem_filter, mem_univ, true_and]
    constructor
    · intro hf s x hx y hy
      exact hf (hx.trans hy.symm)
    · intro hf x y hxy
      exact hf (f y) x hxy y rfl
  refine MvPolynomial.ext _ _ fun α => ?_
  rw [coeff_badPart, coeff_toPoly, coeff_toPoly]
  split_ifs with h
  · symm
    refine sum_eq_zero fun f _ => ?_
    split_ifs with h1 h2
    · rfl
    · exact absurd ((hinj f).mpr (h1 ▸ h)) h2
    · rfl
  · refine sum_congr rfl fun f _ => ?_
    split_ifs with h1 h2
    · exact absurd (h1 ▸ (hinj f).mp h2) h
    · rfl
    · rfl

end SamplingBP

end
