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
  sorry

theorem tupleCount_cons (a : σ) (f : Fin d → σ) :
    tupleCount (Fin.cons a f : Fin (d + 1) → σ) = Finsupp.single a 1 + tupleCount f := by
  sorry

theorem tupleCount_append (f : Fin d → σ) (g : Fin e → σ) :
    tupleCount (Fin.append f g) = tupleCount f + tupleCount g := by
  sorry

theorem tupleCount_apply [DecidableEq σ] (f : Fin d → σ) (s : σ) :
    tupleCount f s = (univ.filter fun k => f k = s).card := by
  sorry

theorem exists_perm_of_tupleCount_eq (f g : Fin d → σ) (h : tupleCount f = tupleCount g) :
    ∃ π : Equiv.Perm (Fin d), g = f ∘ π := by
  sorry

variable [Fintype σ]

theorem sum_tupleCount (f : Fin d → σ) : ∑ s, tupleCount f s = d := by
  sorry

/-- The polynomial of a tensor on ordered slots. -/
noncomputable def toPoly (A : (Fin d → σ) → ℝ) : MvPolynomial σ ℝ :=
  ∑ f, monomial (tupleCount f) (A f)

/-- `toPoly A` is the sum of `A f * ∏ k, X (f k)` over ordered tuples. -/
theorem toPoly_eq_sum_prod [DecidableEq σ] (A : (Fin d → σ) → ℝ) :
    toPoly A = ∑ f, C (A f) * ∏ k, X (f k) := by
  sorry

theorem coeff_toPoly [DecidableEq σ] (A : (Fin d → σ) → ℝ) (α : σ →₀ ℕ) :
    (toPoly A).coeff α = ∑ f, if tupleCount f = α then A f else 0 := by
  sorry

/-- Multinomial count: `α!` times the coefficient of `(∑ a, X a) ^ d` at `α` is `d!`. -/
theorem fact_mul_coeff_sum_X_pow [DecidableEq σ] (d : ℕ) (α : σ →₀ ℕ) :
    fact α * ((∑ a, X a : MvPolynomial σ ℝ) ^ d).coeff α
      = if ∑ s, α s = d then (d.factorial : ℝ) else 0 := by
  sorry

/-- The number of ordered tuples with the multiplicities of `f`, times `α!`, is `d!`. -/
theorem card_tupleCount_mul_fact [DecidableEq σ] (f : Fin d → σ) :
    ((univ.filter fun g : Fin d → σ => tupleCount g = tupleCount f).card : ℝ)
      * fact (tupleCount f) = d.factorial := by
  sorry

/-- Multiplicity identity: `α! (p_A)_α = d! A_α`. -/
theorem fact_mul_coeff_toPoly [DecidableEq σ] (A : (Fin d → σ) → ℝ) (hA : IsSymmTensor A)
    (f : Fin d → σ) :
    fact (tupleCount f) * (toPoly A).coeff (tupleCount f) = d.factorial * A f := by
  sorry

theorem bracket_toPoly [DecidableEq σ] (A B : (Fin d → σ) → ℝ) (hB : IsSymmTensor B) :
    bracket (toPoly A) (toPoly B) = d.factorial * ∑ f, A f * B f := by
  sorry

/-- The energy of `toPoly A` is the squared starred norm of a symmetric tensor of degree `d`. -/
theorem energy_toPoly [DecidableEq σ] (A : (Fin d → σ) → ℝ) (hA : IsSymmTensor A) :
    energy (toPoly A) = d.factorial * ∑ f, A f ^ 2 := by
  sorry

theorem bracket_toPoly_of_ne [DecidableEq σ] (A : (Fin d → σ) → ℝ) (B : (Fin e → σ) → ℝ)
    (h : d ≠ e) : bracket (toPoly A) (toPoly B) = 0 := by
  sorry

/-- The starred inner product `∑ d, d! ⟨A d, B d⟩` of inhomogeneous symmetric tensors. -/
theorem bracket_sum_toPoly [DecidableEq σ] (A B : (n : ℕ) → (Fin n → σ) → ℝ)
    (hB : ∀ n, IsSymmTensor (B n)) (D : ℕ) :
    bracket (∑ n ∈ range (D + 1), toPoly (A n)) (∑ n ∈ range (D + 1), toPoly (B n))
      = ∑ n ∈ range (D + 1), (n.factorial : ℝ) * ∑ f, A n f * B n f := by
  sorry

theorem toPoly_comp_perm (A : (Fin d → σ) → ℝ) (π : Equiv.Perm (Fin d)) :
    toPoly (fun f => A (f ∘ π)) = toPoly A := by
  sorry

/-- Symmetrization by averaging does not change the polynomial. -/
theorem toPoly_symmetrize (A : (Fin d → σ) → ℝ) :
    toPoly (fun f => (d.factorial : ℝ)⁻¹ * ∑ π : Equiv.Perm (Fin d), A (f ∘ π)) = toPoly A := by
  sorry

/-- The tensor product on ordered slots becomes the product of polynomials. -/
theorem toPoly_outer (A : (Fin d → σ) → ℝ) (B : (Fin e → σ) → ℝ) :
    toPoly (fun f : Fin (d + e) → σ =>
      A (fun k => f (Fin.castAdd e k)) * B (fun k => f (Fin.natAdd d k)))
      = toPoly A * toPoly B := by
  sorry

/-- The unit tensor `e_a` becomes the variable `X a`. -/
theorem toPoly_unit [DecidableEq σ] (a : σ) :
    toPoly (fun f : Fin 1 → σ => if f 0 = a then (1 : ℝ) else 0) = X a := by
  sorry

/-- The derivative `D_a` of the paper (`d + 1` times a slice) becomes `∂_a`. -/
theorem pderiv_toPoly [DecidableEq σ] (A : (Fin (d + 1) → σ) → ℝ) (hA : IsSymmTensor A) (a : σ) :
    pderiv a (toPoly A) = toPoly fun f : Fin d → σ => (d + 1) * A (Fin.cons a f) := by
  sorry

/-- Display (3) of the paper for one degree, read on polynomials. -/
theorem sum_energy_pderiv_toPoly (A : (Fin d → σ) → ℝ) :
    ∑ a, energy (pderiv a (toPoly A)) = d * energy (toPoly A) := by
  sorry

/-- Deletion of repeated labels `1 - P` becomes `badPart`. -/
theorem badPart_toPoly [DecidableEq σ] (A : (Fin d → σ) → ℝ) :
    badPart (toPoly A) = toPoly fun f => if Function.Injective f then 0 else A f := by
  sorry

end SamplingBP

end
