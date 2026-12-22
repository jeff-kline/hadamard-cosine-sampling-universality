module

public import SamplingBP.L4.Defs
public import SamplingBP.Lemmas

/-!
# The deterministic implications

The finite-dimensional steps of §6.4, §7.1 and §7.3 of the paper: a certificate gives success, the
spectral gap gives injectivity and bounded interpolation, an approximate witness is converted into an
exact certificate, a kernel witness gives strict failure, and independent row masks combine.
-/

@[expose] public noncomputable section

namespace SamplingBP

open Matrix

namespace L4

variable {n : ℕ}

/-- Rows of an orthogonal matrix are orthonormal. -/
theorem row_dotProduct_row {H : Matrix (Fin n) (Fin n) ℝ} (hH : IsOrthogonalMatrix H)
    (a b : Fin n) : H a ⬝ᵥ H b = if a = b then 1 else 0 := by
  have := congrFun (congrFun hH a) b
  simpa [Matrix.mul_apply, dotProduct, Matrix.one_apply] using this

/-- An orthogonal matrix preserves the sum of squares. -/
theorem sum_mulVec_sq {H : Matrix (Fin n) (Fin n) ℝ} (hH : IsOrthogonalMatrix H)
    (x : Fin n → ℝ) : ∑ a, (H *ᵥ x) a ^ 2 = ∑ i, x i ^ 2 := by
  have h1 : H.transpose * H = 1 := mul_eq_one_comm.mp hH
  have h2 : (H *ᵥ x) ⬝ᵥ (H *ᵥ x) = x ⬝ᵥ x := by
    rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, Matrix.mulVec_mulVec, h1,
      Matrix.one_mulVec]
  simpa [dotProduct, sq] using h2

/-- A row-space vector is orthogonal to every kernel direction. -/
theorem dotProduct_eq_zero_of_mem_rowSpan {H : Matrix (Fin n) (Fin n) ℝ} {R : Finset (Fin n)}
    {w h : Fin n → ℝ} (hw : w ∈ rowSpan H R) (hh : InKernel H R h) : w ⬝ᵥ h = 0 := by
  unfold rowSpan at hw
  induction hw using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨a, ha, rfl⟩ := hx
    exact hh a ha
  | zero => exact zero_dotProduct _
  | add x y _ _ hx hy => rw [add_dotProduct, hx, hy, add_zero]
  | smul c x _ hx => rw [smul_dotProduct, hx, smul_zero]

/-- The unmeasured row space lies in the kernel of the measured rows. -/
theorem inKernel_of_mem_rowSpan_compl {H : Matrix (Fin n) (Fin n) ℝ} (hH : IsOrthogonalMatrix H)
    {R : Finset (Fin n)} {h : Fin n → ℝ} (hh : h ∈ rowSpan H Rᶜ) : InKernel H R h := by
  intro a ha
  have hker : InKernel H Rᶜ (H a) := by
    intro b hb
    have hba : b ≠ a := by
      rintro rfl
      exact (Finset.mem_compl.mp hb) ha
    change H b ⬝ᵥ H a = 0
    rw [row_dotProduct_row hH, ite_eq_right hba]
  change H a ⬝ᵥ h = 0
  rw [dotProduct_comm]
  exact dotProduct_eq_zero_of_mem_rowSpan hh hker

/-- The weight of a subset `A` of `s` under independent selection at rate `p`. -/
def rateWeight {α : Type*} (s : Finset α) (p : ℝ) (A : Finset α) : ℝ :=
  p ^ A.card * (1 - p) ^ (s.card - A.card)

/-- The union of two independent selections from `s` is a selection at the combined rate. -/
theorem sum_union_rateWeight {α : Type*} [DecidableEq α] (p q : ℝ) (s : Finset α)
    (f : Finset α → ℝ) :
    ∑ A ∈ s.powerset, ∑ B ∈ s.powerset, rateWeight s p A * rateWeight s q B * f (A ∪ B)
      = ∑ C ∈ s.powerset, rateWeight s (1 - (1 - p) * (1 - q)) C * f C := by
  induction s using Finset.induction_on generalizing f with
  | empty => simp [rateWeight]
  | insert a s ha ih =>
    have hW0 : ∀ (x : ℝ), ∀ A ∈ s.powerset,
        rateWeight (insert a s) x A = (1 - x) * rateWeight s x A := by
      intro x A hA
      have hle : A.card ≤ s.card := Finset.card_le_card (Finset.mem_powerset.mp hA)
      unfold rateWeight
      rw [Finset.card_insert_of_notMem ha, Nat.sub_add_comm hle, pow_succ]
      ring
    have hW1 : ∀ (x : ℝ), ∀ A ∈ s.powerset,
        rateWeight (insert a s) x (insert a A) = x * rateWeight s x A := by
      intro x A hA
      have haA : a ∉ A := fun h => ha (Finset.mem_powerset.mp hA h)
      unfold rateWeight
      rw [Finset.card_insert_of_notMem ha, Finset.card_insert_of_notMem haA,
        Nat.add_sub_add_right, pow_succ]
      ring
    simp only [Finset.sum_powerset_insert ha]
    have hL : ∑ A ∈ s.powerset,
          (∑ B ∈ s.powerset,
              rateWeight (insert a s) p A * rateWeight (insert a s) q B * f (A ∪ B)
            + ∑ B ∈ s.powerset,
              rateWeight (insert a s) p A * rateWeight (insert a s) q (insert a B)
                * f (A ∪ insert a B))
        + ∑ A ∈ s.powerset,
          (∑ B ∈ s.powerset,
              rateWeight (insert a s) p (insert a A) * rateWeight (insert a s) q B
                * f (insert a A ∪ B)
            + ∑ B ∈ s.powerset,
              rateWeight (insert a s) p (insert a A) * rateWeight (insert a s) q (insert a B)
                * f (insert a A ∪ insert a B))
        = (1 - p) * (1 - q) *
            (∑ A ∈ s.powerset, ∑ B ∈ s.powerset,
              rateWeight s p A * rateWeight s q B * f (A ∪ B))
          + (1 - (1 - p) * (1 - q)) *
            (∑ A ∈ s.powerset, ∑ B ∈ s.powerset,
              rateWeight s p A * rateWeight s q B * f (insert a (A ∪ B))) := by
      simp only [Finset.mul_sum, ← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun A hA => Finset.sum_congr rfl fun B hB => ?_
      rw [hW0 p A hA, hW1 p A hA, hW0 q B hB, hW1 q B hB]
      simp only [Finset.union_insert, Finset.insert_union, Finset.insert_idem]
      ring
    rw [hL, ih f, ih (fun C => f (insert a C))]
    simp only [Finset.mul_sum]
    congr 1
    · refine Finset.sum_congr rfl fun C hC => ?_
      rw [hW0 _ C hC]
      ring
    · refine Finset.sum_congr rfl fun C hC => ?_
      rw [hW1 _ C hC]
      ring

end L4

open L4

variable {n : ℕ} {H : Matrix (Fin n) (Fin n) ℝ} {σ : Fin n → ℝ} {R S : Finset (Fin n)}

/-- D1 (§7.1). A certificate with positive margin and injectivity on the support give success. -/
theorem success_of_cert (hσ : IsSignVec σ) {t : ℝ} (ht : 0 < t) {w : Fin n → ℝ}
    (hw : IsCert H σ R S t w)
    (hinj : ∀ h, InKernel H R h → (∀ i, i ∉ S → h i = 0) → h = 0) : Success H σ R S := by
  rw [success_iff hσ]
  intro h hk hne
  obtain ⟨hwR, hwS, hwc⟩ := hw
  have h0 : ∑ i, w i * h i = 0 := dotProduct_eq_zero_of_mem_rowSpan hwR hk
  rw [← Finset.sum_add_sum_compl S (fun i => w i * h i)] at h0
  have hS : ∑ i ∈ S, w i * h i = ∑ i ∈ S, σ i * h i :=
    Finset.sum_congr rfl fun i hi => by rw [hwS i hi]
  have hpos : 0 < ∑ i ∈ Sᶜ, (|h i| - w i * h i) := by
    have hterm : ∀ i ∈ Sᶜ, t * |h i| ≤ |h i| - w i * h i := by
      intro i hi
      have h1 : w i * h i ≤ (1 - t) * |h i| := by
        refine (le_abs_self _).trans ?_
        rw [abs_mul]
        exact mul_le_mul_of_nonneg_right (hwc i (Finset.mem_compl.mp hi)) (abs_nonneg _)
      linarith
    refine lt_of_lt_of_le ?_ (Finset.sum_le_sum hterm)
    have hex : ∃ i, i ∉ S ∧ h i ≠ 0 := by
      by_contra hcon
      refine hne (hinj h hk fun i hi => ?_)
      by_contra hi0
      exact hcon ⟨i, hi, hi0⟩
    obtain ⟨i, hiS, hi0⟩ := hex
    exact Finset.sum_pos' (fun j _ => mul_nonneg ht.le (abs_nonneg _))
      ⟨i, Finset.mem_compl.mpr hiS, mul_pos ht (abs_pos.mpr hi0)⟩
  rw [Finset.sum_sub_distrib] at hpos
  unfold derivD
  linarith

/-- D2 (§6.4). The spectral gap makes the measured rows injective on the support. -/
theorem injective_of_gap (hH : IsOrthogonalMatrix H) {c : ℝ} (hc : 0 < c)
    (hG : GapOn H R S c) :
    ∀ h, InKernel H R h → (∀ i, i ∉ S → h i = 0) → h = 0 := by
  intro h hk hs
  have h1 := hG h hs
  have h2 : ∑ a ∈ R, (H *ᵥ h) a ^ 2 = 0 :=
    Finset.sum_eq_zero fun a ha => by rw [hk a ha]; ring
  have h3 := Finset.sum_add_sum_compl R (fun a => (H *ᵥ h) a ^ 2)
  rw [h2, zero_add, sum_mulVec_sq hH] at h3
  rw [h3] at h1
  have h4 : 0 ≤ ∑ i, h i ^ 2 := Finset.sum_nonneg fun i _ => sq_nonneg _
  have h5 : ∑ i, h i ^ 2 = 0 := by nlinarith
  funext i
  have h6 := (Finset.sum_eq_zero_iff_of_nonneg fun i _ => sq_nonneg (h i)).mp h5 i
    (Finset.mem_univ _)
  exact pow_eq_zero_iff two_ne_zero |>.mp h6

/-- The gap persists when rows are added. -/
theorem gapOn_mono {R' : Finset (Fin n)} (hR : R ⊆ R') {c : ℝ} (hG : GapOn H R S c) :
    GapOn H R' S c := fun x hx =>
  (Finset.sum_le_sum_of_subset_of_nonneg (Finset.compl_subset_compl.mpr hR)
    fun _ _ _ => sq_nonneg _).trans (hG x hx)

/-- The kernel shrinks when rows are added. -/
theorem inKernel_mono {R' : Finset (Fin n)} (hR : R ⊆ R') {h : Fin n → ℝ}
    (hk : InKernel H R' h) : InKernel H R h := fun a ha => hk a (hR ha)

/-- D3 (§6.4). Bounded interpolation from the row space onto the support, with constant `1 / c`. -/
theorem exists_interp_of_gap (hH : IsOrthogonalMatrix H) {c : ℝ} (hc : 0 < c)
    (hG : GapOn H R S c) (g : Fin n → ℝ) :
    ∃ v ∈ rowSpan H R, (∀ i ∈ S, v i = g i) ∧ ∑ i, v i ^ 2 ≤ 1 / c * ∑ i ∈ S, g i ^ 2 := by
  let P : (Fin n → ℝ) →ₗ[ℝ] (Fin n → ℝ) :=
    ∑ a ∈ R, ((LinearMap.proj a).comp (Matrix.mulVecLin H)).smulRight (H a)
  have hPx : ∀ x, P x = ∑ a ∈ R, (H *ᵥ x) a • H a := by
    intro x
    simp [P, LinearMap.sum_apply]
  have hPmem : ∀ x, P x ∈ rowSpan H R := by
    intro x
    rw [hPx]
    exact Submodule.sum_mem _ fun a ha =>
      Submodule.smul_mem _ _ (Submodule.subset_span ⟨a, ha, rfl⟩)
  have hform : ∀ x y, P x ⬝ᵥ y = ∑ a ∈ R, (H *ᵥ x) a * (H *ᵥ y) a := by
    intro x y
    rw [hPx, sum_dotProduct]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [smul_dotProduct, smul_eq_mul]
    rfl
  have hrow : ∀ x, ∀ a ∈ R, (H *ᵥ (P x)) a = (H *ᵥ x) a := by
    intro x a ha
    change H a ⬝ᵥ P x = (H *ᵥ x) a
    rw [dotProduct_comm, hPx, sum_dotProduct]
    simp [smul_dotProduct, row_dotProduct_row hH, ha]
  have hlow : ∀ x : Fin n → ℝ, (∀ i, i ∉ S → x i = 0) → c * ∑ i, x i ^ 2 ≤ P x ⬝ᵥ x := by
    intro x hx
    have h1 := hG x hx
    have h3 := Finset.sum_add_sum_compl R (fun a => (H *ᵥ x) a ^ 2)
    rw [sum_mulVec_sq hH] at h3
    have h4 : P x ⬝ᵥ x = ∑ a ∈ R, (H *ᵥ x) a ^ 2 := by
      rw [hform]
      exact Finset.sum_congr rfl fun a _ => (sq _).symm
    linarith
  let M : (Fin n → ℝ) →ₗ[ℝ] (Fin n → ℝ) :=
    LinearMap.pi fun i => if i ∈ S then (LinearMap.proj i).comp P else LinearMap.proj i
  have hMS : ∀ x, ∀ i ∈ S, M x i = P x i := by
    intro x i hi
    simp [M, hi]
  have hMc : ∀ x, ∀ i, i ∉ S → M x i = x i := by
    intro x i hi
    simp [M, hi]
  have hinj : Function.Injective M := by
    refine (injective_iff_map_eq_zero M).mpr fun x hx => ?_
    have hxS : ∀ i, i ∉ S → x i = 0 := fun i hi => by
      rw [← hMc x i hi, hx, Pi.zero_apply]
    have hzero : P x ⬝ᵥ x = 0 := by
      refine Finset.sum_eq_zero fun i _ => ?_
      by_cases hi : i ∈ S
      · rw [← hMS x i hi, hx, Pi.zero_apply, zero_mul]
      · rw [hxS i hi, mul_zero]
    have h1 := hlow x hxS
    have h4 : 0 ≤ ∑ i, x i ^ 2 := Finset.sum_nonneg fun i _ => sq_nonneg _
    have h5 : ∑ i, x i ^ 2 = 0 := by nlinarith
    funext i
    have h6 := (Finset.sum_eq_zero_iff_of_nonneg fun i _ => sq_nonneg (x i)).mp h5 i
      (Finset.mem_univ _)
    exact pow_eq_zero_iff two_ne_zero |>.mp h6
  obtain ⟨x, hx⟩ := LinearMap.injective_iff_surjective.mp hinj
    (fun i => if i ∈ S then g i else 0)
  have hxS : ∀ i, i ∉ S → x i = 0 := by
    intro i hi
    rw [← hMc x i hi, hx]
    exact ite_eq_right hi
  have hPS : ∀ i ∈ S, P x i = g i := by
    intro i hi
    rw [← hMS x i hi, hx]
    exact ite_eq_left hi
  refine ⟨P x, hPmem x, hPS, ?_⟩
  have hE : ∑ i, P x i ^ 2 = P x ⬝ᵥ x := by
    have h1 : P x ⬝ᵥ P x = P x ⬝ᵥ x := by
      rw [hform, hform]
      exact Finset.sum_congr rfl fun a ha => by rw [hrow x a ha]
    rw [← h1]
    exact Finset.sum_congr rfl fun i _ => sq _
  have hQ : P x ⬝ᵥ x = ∑ i ∈ S, g i * x i := by
    have h1 : P x ⬝ᵥ x = ∑ i ∈ S, P x i * x i :=
      (Finset.sum_subset (Finset.subset_univ S) fun i _ hi => by
        rw [hxS i hi, mul_zero]).symm
    rw [h1]
    exact Finset.sum_congr rfl fun i hi => by rw [hPS i hi]
  rw [hE]
  have hlowx := hlow x hxS
  have hCS := Finset.sum_mul_sq_le_sq_mul_sq S g x
  rw [← hQ] at hCS
  have hsub : ∑ i ∈ S, x i ^ 2 ≤ ∑ i, x i ^ 2 :=
    Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ S) fun _ _ _ => sq_nonneg _
  have hG0 : 0 ≤ ∑ i ∈ S, g i ^ 2 := Finset.sum_nonneg fun _ _ => sq_nonneg _
  have hQ0 : 0 ≤ P x ⬝ᵥ x := by
    rw [← hE]
    exact Finset.sum_nonneg fun _ _ => sq_nonneg _
  rw [one_div, inv_mul_eq_div, le_div_iff₀ hc]
  rcases hQ0.eq_or_lt with h0 | h0
  · rw [← h0, zero_mul]
    exact hG0
  · have h1 : (P x ⬝ᵥ x) * ((P x ⬝ᵥ x) * c) ≤ (P x ⬝ᵥ x) * ∑ i ∈ S, g i ^ 2 := by
      have h2 := mul_le_mul_of_nonneg_left hsub hG0
      have h3 := mul_le_mul_of_nonneg_left hlowx hG0
      have h4 := mul_le_mul_of_nonneg_right (hCS.trans h2) hc.le
      nlinarith
    exact le_of_mul_le_mul_left h1 h0

/-- D4 (§6.4). An approximate witness in the base row space is corrected to interpolate exactly, and
any repair of the residual then yields a certificate. -/
theorem conversion {R₀ : Finset (Fin n)} {B τ η t C : ℝ} (hB : 0 < B) (hC : 0 ≤ C)
    (interp : ∀ g : Fin n → ℝ, ∃ v ∈ rowSpan H R₀, (∀ i ∈ S, v i = g i) ∧
      ∑ i, v i ^ 2 ≤ C * ∑ i ∈ S, g i ^ 2)
    {w : Fin n → ℝ} (hw : w ∈ rowSpan H R₀) (hshape : ApproxShape σ S B τ η w) :
    ∃ g w' : Fin n → ℝ, w' ∈ rowSpan H R₀ ∧ (∀ i ∈ S, w' i = B * σ i) ∧
      (∀ i ∈ S, g i - w' i = 0) ∧
      ∑ i, (g i - w' i) ^ 2 ≤ (1 + Real.sqrt C) ^ 2 * η ^ 2 * n ∧
      ∀ R₁ : Finset (Fin n), R₀ ⊆ R₁ → ∀ u ∈ rowSpan H R₁, (∀ i ∈ S, u i = 0) →
        (∀ i, |g i - w' i - u i| ≤ t) →
        IsCert H σ R₁ S (1 - (τ + t) / B) (fun i => (w' i + u i) / B) := by
  obtain ⟨g, hgS, hgc, hdist⟩ := hshape
  obtain ⟨v, hv, hvS, hvb⟩ := interp (fun i => g i - w i)
  have hw' : w + v ∈ rowSpan H R₀ := Submodule.add_mem _ hw hv
  have hS : ∀ i ∈ S, w i + v i = g i := by
    intro i hi
    rw [hvS i hi]
    ring
  refine ⟨g, fun i => w i + v i, hw', fun i hi => (hS i hi).trans (hgS i hi),
    fun i hi => sub_eq_zero.mpr (hS i hi).symm, ?_, ?_⟩
  · have hE0 : 0 ≤ ∑ i, (g i - w i) ^ 2 := Finset.sum_nonneg fun _ _ => sq_nonneg _
    have hV : ∑ i, v i ^ 2 ≤ C * ∑ i, (g i - w i) ^ 2 :=
      hvb.trans (mul_le_mul_of_nonneg_left
        (Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ S) fun _ _ _ => sq_nonneg _)
        hC)
    have hCS := Finset.sum_mul_sq_le_sq_mul_sq Finset.univ (fun i => g i - w i) v
    have hcross : |∑ i, (g i - w i) * v i| ≤ Real.sqrt C * ∑ i, (g i - w i) ^ 2 := by
      refine abs_le_of_sq_le_sq ?_ (mul_nonneg (Real.sqrt_nonneg _) hE0)
      rw [mul_pow, Real.sq_sqrt hC]
      refine hCS.trans ((mul_le_mul_of_nonneg_left hV hE0).trans_eq ?_)
      ring
    have hexp : ∑ i, (g i - (w i + v i)) ^ 2
        = ∑ i, (g i - w i) ^ 2 - 2 * ∑ i, (g i - w i) * v i + ∑ i, v i ^ 2 := by
      rw [Finset.mul_sum, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun i _ => by ring
    have hdist' : ∑ i, (g i - w i) ^ 2 ≤ η ^ 2 * n := by
      refine le_of_eq_of_le (Finset.sum_congr rfl fun i _ => ?_) hdist
      ring
    have hfin : ∑ i, (g i - (w i + v i)) ^ 2
        ≤ (1 + Real.sqrt C) ^ 2 * ∑ i, (g i - w i) ^ 2 := by
      have hsq := Real.sq_sqrt hC
      have h1 := neg_abs_le (∑ i, (g i - w i) * v i)
      rw [hexp, add_sq, one_pow, mul_one, hsq]
      linarith
    refine hfin.trans ?_
    rw [mul_assoc]
    exact mul_le_mul_of_nonneg_left hdist' (sq_nonneg _)
  · intro R₁ hR u hu huS hut
    have hmono : rowSpan H R₀ ≤ rowSpan H R₁ :=
      Submodule.span_mono (Set.image_mono (Finset.coe_subset.mpr hR))
    refine ⟨?_, ?_, ?_⟩
    · have h1 : (fun i => (w i + v i + u i) / B) = B⁻¹ • (w + v + u) := by
        funext i
        simp [div_eq_inv_mul]
      rw [h1]
      exact Submodule.smul_mem _ _ (Submodule.add_mem _ (hmono hw') hu)
    · intro i hi
      change (w i + v i + u i) / B = σ i
      rw [huS i hi, add_zero, hS i hi, hgS i hi, mul_div_cancel_left₀ _ hB.ne']
    · intro i hi
      change |(w i + v i + u i) / B| ≤ 1 - (1 - (τ + t) / B)
      rw [sub_sub_cancel, abs_div, abs_of_pos hB]
      refine div_le_div_of_nonneg_right ?_ hB.le
      have h1 : w i + v i + u i = g i - (g i - (w i + v i) - u i) := by ring
      rw [h1]
      exact (abs_sub _ _).trans (add_le_add (hgc i hi) (hut i))

/-- D5 (§7.3). A kernel vector close to a comparison with negative derivative gives strict failure.
The dimension must be positive: in dimension zero the hypotheses hold and failure does not. -/
theorem strictFailure_of_kernel_witness (hn : 0 < n) (hσ : IsSignVec σ)
    (hH : IsOrthogonalMatrix H) {h g : Fin n → ℝ} (hh : h ∈ rowSpan H Rᶜ) {κ η : ℝ}
    (hg : derivD σ S g ≤ -κ * n) (hd : ∑ i, (h i - g i) ^ 2 ≤ η ^ 2 * n) (hη : 0 ≤ η)
    (hηκ : η < κ) : StrictFailure H σ R S := by
  rw [strictFailure_iff hσ]
  refine ⟨h, inKernel_of_mem_rowSpan_compl hH hh, ?_⟩
  have hn' : (0 : ℝ) < n := Nat.cast_pos.mpr hn
  have hdiff : derivD σ S h - derivD σ S g ≤ ∑ i, |h i - g i| := by
    have h1 : ∑ i ∈ S, σ i * h i - ∑ i ∈ S, σ i * g i ≤ ∑ i ∈ S, |h i - g i| := by
      rw [← Finset.sum_sub_distrib]
      refine Finset.sum_le_sum fun i _ => ?_
      have hs : |σ i| = 1 := by
        rcases sq_eq_one_iff.mp (hσ i) with h | h <;> simp [h]
      rw [← mul_sub]
      refine (le_abs_self _).trans_eq ?_
      rw [abs_mul, hs, one_mul]
    have h2 : ∑ i ∈ Sᶜ, |h i| - ∑ i ∈ Sᶜ, |g i| ≤ ∑ i ∈ Sᶜ, |h i - g i| := by
      rw [← Finset.sum_sub_distrib]
      exact Finset.sum_le_sum fun i _ => abs_sub_abs_le_abs_sub _ _
    have h3 := Finset.sum_add_sum_compl S (fun i => |h i - g i|)
    unfold derivD
    linarith
  have hsum : ∑ i, |h i - g i| ≤ η * n := by
    have h1 := sq_sum_le_card_mul_sum_sq (s := Finset.univ) (f := fun i => |h i - g i|)
    simp only [sq_abs, Finset.card_univ, Fintype.card_fin] at h1
    have h2 := h1.trans (mul_le_mul_of_nonneg_left hd hn'.le)
    have h3 : (∑ i, |h i - g i|) ^ 2 ≤ (η * n) ^ 2 := h2.trans_eq (by ring)
    exact (le_abs_self _).trans (abs_le_of_sq_le_sq h3 (mul_nonneg hη hn'.le))
  have hlt : η * n < κ * n := mul_lt_mul_of_pos_right hηκ hn'
  linarith

/-- D6 (§7.3). The union of independent Bernoulli masks of rates `p` and `q` has rate
`1 - (1 - p) (1 - q)`. -/
theorem union_bernoulli (p q : ℝ) (E : Finset (Fin n) → Prop) :
    prob₂ (bernoulliWeight n p) (bernoulliWeight n q) (fun A B => E (A ∪ B))
      = prob (bernoulliWeight n (1 - (1 - p) * (1 - q))) E := by
  classical
  have h := sum_union_rateWeight p q (Finset.univ : Finset (Fin n))
    (fun C => if E C then (1 : ℝ) else 0)
  simp only [rateWeight, Finset.powerset_univ, Finset.card_univ, Fintype.card_fin, mul_ite,
    mul_one, mul_zero] at h
  unfold prob₂ prob bernoulliWeight
  convert h

/-- Success is preserved when rows are added. -/
theorem success_mono {R' : Finset (Fin n)} (hR : R ⊆ R') (hs : Success H σ R S) :
    Success H σ R' S :=
  fun a ha y hy hne => hs a ha y (fun b hb => hy b (hR hb)) hne

/-- The curve lies above the diagonal, so a row rate above the curve exceeds the support rate. -/
theorem Delta_ge {ρ : ℝ} (hρ : ρ ∈ Set.Icc (0 : ℝ) 1) : ρ ≤ Delta ρ := by
  refine le_csInf (curveObjective_image_nonempty ρ) ?_
  rintro _ ⟨τ, -, rfl⟩
  unfold curveObjective
  have h1 := mul_nonneg hρ.1 (sq_nonneg τ)
  have h2 := mul_nonneg (sub_nonneg.mpr hρ.2) (gaussianTail_nonneg τ)
  nlinarith

end SamplingBP

end
