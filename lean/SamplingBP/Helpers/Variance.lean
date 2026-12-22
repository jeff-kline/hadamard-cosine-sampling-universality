module

public import SamplingBP.Diagram

/-!
# Helpers for the one-step variance diagnostic

Finite identities for weighted sums over masks, a Chebyshev equivalence for statistics with bounded
deviation, and the two real-sequence facts used by the diagnostic.
-/

@[expose] public noncomputable section

namespace SamplingBP

open Filter Topology

/-! ## Moments of a sum over a random mask -/

theorem expect_sum_mem {n : ℕ} (w : Finset (Fin n) → ℝ) (g : Fin n → ℝ) :
    expect w (fun T => ∑ a ∈ T, g a) = ∑ a, g a * prob w (fun T => a ∈ T) := by
  unfold expect prob
  have h : ∀ T : Finset (Fin n),
      w T * ∑ a ∈ T, g a = ∑ a, if a ∈ T then w T * g a else 0 := by
    intro T
    rw [Finset.mul_sum, Finset.sum_ite_mem, Finset.univ_inter]
  rw [Finset.sum_congr rfl fun T _ => h T]
  simp only [Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun T _ => ?_
  split_ifs <;> ring

theorem expect_sq_sum_mem {n : ℕ} (w : Finset (Fin n) → ℝ) (g : Fin n → ℝ) :
    expect w (fun T => (∑ a ∈ T, g a) ^ 2)
      = ∑ a, ∑ b, g a * g b * prob w (fun T => a ∈ T ∧ b ∈ T) := by
  unfold expect prob
  have h : ∀ T : Finset (Fin n),
      w T * (∑ a ∈ T, g a) ^ 2
        = ∑ a, ∑ b, if a ∈ T ∧ b ∈ T then w T * (g a * g b) else 0 := by
    intro T
    simp only [ite_and, Finset.sum_ite_irrel, Finset.sum_const_zero, Finset.sum_ite_mem,
      Finset.univ_inter]
    rw [sq, Finset.sum_mul_sum, Finset.mul_sum]
    simp only [Finset.mul_sum]
  rw [Finset.sum_congr rfl fun T _ => h T]
  simp only [Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun b _ => Finset.sum_congr rfl fun T _ => ?_
  split_ifs <;> ring

/-- A pair sum whose kernel is constant on the diagonal and constant off it. -/
theorem sum_sum_mul_pair {n : ℕ} (g : Fin n → ℝ) (P : Fin n → Fin n → ℝ) (q r : ℝ)
    (h₁ : ∀ a, P a a = q) (h₂ : ∀ a b, a ≠ b → P a b = r) :
    ∑ a, ∑ b, g a * g b * P a b = r * (∑ a, g a) ^ 2 + (q - r) * ∑ a, g a ^ 2 := by
  have h : ∀ a b, g a * g b * P a b
      = r * (g a * g b) + if a = b then (q - r) * (g a * g b) else 0 := by
    intro a b
    split_ifs with hab
    · subst hab
      rw [h₁]
      ring
    · rw [h₂ a b hab]
      ring
  simp only [h, Finset.sum_add_distrib, Finset.sum_ite_eq, Finset.mem_univ, if_true]
  rw [sq, Finset.sum_mul_sum]
  simp only [Finset.mul_sum, sq]

/-! ## Mean squared deviation -/

theorem expect_sq_dev {n : ℕ} (w : Finset (Fin n) → ℝ) (hw : ∑ T, w T = 1)
    (f : Finset (Fin n) → ℝ) (d : ℝ) :
    expect w (fun T => (f T - d) ^ 2) = variance w f + (expect w f - d) ^ 2 := by
  unfold variance
  generalize hμ : expect w f = μ
  unfold expect at hμ ⊢
  have h : ∀ T, w T * (f T - d) ^ 2
      = w T * (f T - μ) ^ 2 + (2 * (μ - d)) * (w T * f T)
        + ((μ - d) ^ 2 - 2 * (μ - d) * μ) * w T := fun T => by ring
  simp only [h, Finset.sum_add_distrib, ← Finset.mul_sum, hμ, hw]
  ring

theorem variance_eq_expect_sq_sub {n : ℕ} (w : Finset (Fin n) → ℝ) (hw : ∑ T, w T = 1)
    (f : Finset (Fin n) → ℝ) :
    variance w f = expect w (fun T => f T ^ 2) - expect w f ^ 2 := by
  have h := expect_sq_dev w hw f 0
  simp only [sub_zero] at h
  rw [h]
  ring

/-! ## Convergence in probability against mean square -/

theorem sq_mul_prob_le_expect_sq_dev {n : ℕ} (w : Finset (Fin n) → ℝ) (hw : ∀ T, 0 ≤ w T)
    (f : Finset (Fin n) → ℝ) (d : ℝ) {ε : ℝ} (hε : 0 < ε) :
    ε ^ 2 * prob w (fun T => ε ≤ |f T - d|) ≤ expect w (fun T => (f T - d) ^ 2) := by
  unfold prob expect
  rw [Finset.mul_sum]
  refine Finset.sum_le_sum fun T _ => ?_
  split_ifs with h
  · have h2 : ε ^ 2 ≤ (f T - d) ^ 2 := by
      rw [← sq_abs (f T - d)]
      exact pow_le_pow_left₀ hε.le h 2
    rw [mul_comm]
    exact mul_le_mul_of_nonneg_left h2 (hw T)
  · rw [mul_zero]
    exact mul_nonneg (hw T) (sq_nonneg _)

theorem expect_sq_dev_le {n : ℕ} (w : Finset (Fin n) → ℝ) (hw : ∀ T, 0 ≤ w T)
    (hw1 : ∑ T, w T = 1) (f : Finset (Fin n) → ℝ) (d : ℝ) (hf : ∀ T, (f T - d) ^ 2 ≤ 1)
    {ε : ℝ} (hε : 0 < ε) :
    expect w (fun T => (f T - d) ^ 2) ≤ ε ^ 2 + prob w (fun T => ε ≤ |f T - d|) := by
  have hsum : ε ^ 2 = ∑ T, ε ^ 2 * w T := by rw [← Finset.mul_sum, hw1, mul_one]
  rw [hsum]
  unfold prob expect
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_le_sum fun T _ => ?_
  split_ifs with h
  · have h1 : w T * (f T - d) ^ 2 ≤ w T * 1 := mul_le_mul_of_nonneg_left (hf T) (hw T)
    have h2 : 0 ≤ ε ^ 2 * w T := mul_nonneg (sq_nonneg _) (hw T)
    linarith
  · have h1 : (f T - d) ^ 2 ≤ ε ^ 2 := by
      rw [← sq_abs (f T - d)]
      exact pow_le_pow_left₀ (abs_nonneg _) (not_le.mp h).le 2
    rw [add_zero, mul_comm (ε ^ 2)]
    exact mul_le_mul_of_nonneg_left h1 (hw T)

theorem tendsto_prob_iff_tendsto_expect_sq {n : ℕ → ℕ} (w f : ∀ j, Finset (Fin (n j)) → ℝ)
    (d : ℝ) (hw : ∀ j T, 0 ≤ w j T) (hw1 : ∀ j, ∑ T, w j T = 1)
    (hf : ∀ j T, (f j T - d) ^ 2 ≤ 1) :
    (∀ ε : ℝ, 0 < ε →
        Tendsto (fun j => prob (w j) (fun T => ε ≤ |f j T - d|)) atTop (𝓝 0))
      ↔ Tendsto (fun j => expect (w j) (fun T => (f j T - d) ^ 2)) atTop (𝓝 0) := by
  have hprob : ∀ (ε : ℝ) j, 0 ≤ prob (w j) (fun T => ε ≤ |f j T - d|) := by
    intro ε j
    unfold prob
    refine Finset.sum_nonneg fun T _ => ?_
    split_ifs
    · exact hw j T
    · exact le_rfl
  have hsq : ∀ j, 0 ≤ expect (w j) (fun T => (f j T - d) ^ 2) := fun j =>
    Finset.sum_nonneg fun T _ => mul_nonneg (hw j T) (sq_nonneg _)
  constructor
  · intro h
    refine tendsto_order.2 ⟨fun a ha => Eventually.of_forall fun j => ha.trans_le (hsq j), ?_⟩
    intro η hη
    have hε : 0 < min 1 (η / 4) := lt_min one_pos (by linarith)
    have hε2 : min 1 (η / 4) ^ 2 ≤ η / 4 := by
      have h1 : min 1 (η / 4) ^ 2 ≤ min 1 (η / 4) := by
        rw [sq]
        exact mul_le_of_le_one_left hε.le (min_le_left _ _)
      exact h1.trans (min_le_right _ _)
    have hev := (tendsto_order.1 (h _ hε)).2 (η / 4) (by linarith)
    filter_upwards [hev] with j hj
    have := expect_sq_dev_le (w j) (hw j) (hw1 j) (f j) d (hf j) hε
    linarith
  · intro h ε hε
    have hb : ∀ j, prob (w j) (fun T => ε ≤ |f j T - d|)
        ≤ expect (w j) (fun T => (f j T - d) ^ 2) / ε ^ 2 := by
      intro j
      rw [le_div_iff₀ (pow_pos hε 2), mul_comm]
      exact sq_mul_prob_le_expect_sq_dev (w j) (hw j) (f j) d hε
    have h0 := h.div_const (ε ^ 2)
    rw [zero_div] at h0
    exact squeeze_zero (hprob ε) hb h0

/-! ## Signs, vectors on the unit sphere and diffuseness -/

theorem isOrthogonalMatrix_mul_signs {n : ℕ} {H : Matrix (Fin n) (Fin n) ℝ}
    (hH : IsOrthogonalMatrix H) {σ : Fin n → ℝ} (hσ : IsSignVec σ) :
    IsOrthogonalMatrix (Matrix.of fun a i => H a i * σ i) := by
  unfold IsOrthogonalMatrix
  have h : (Matrix.of fun a i => H a i * σ i) = H * Matrix.diagonal σ := by
    ext a i
    rw [Matrix.of_apply, Matrix.mul_diagonal]
  have hd : (fun i => σ i * σ i) = fun _ => (1 : ℝ) := funext fun i => by
    rw [← sq]
    exact hσ i
  rw [h, Matrix.transpose_mul, Matrix.diagonal_transpose, Matrix.mul_assoc,
    ← Matrix.mul_assoc (Matrix.diagonal σ), Matrix.diagonal_mul_diagonal, hd, Matrix.diagonal_one,
    Matrix.one_mul]
  exact hH

theorem sum_mem_Icc_of_sum_eq_one {n : ℕ} (g : Fin n → ℝ) (hg : ∀ a, 0 ≤ g a) (h : ∑ a, g a = 1)
    (R : Finset (Fin n)) : ∑ a ∈ R, g a ∈ Set.Icc (0 : ℝ) 1 := by
  refine ⟨Finset.sum_nonneg fun a _ => hg a, ?_⟩
  rw [← h]
  exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ R) fun a _ _ => hg a

theorem sq_sub_le_one_of_mem_Icc {x d : ℝ} (hx : x ∈ Set.Icc (0 : ℝ) 1)
    (hd : d ∈ Set.Icc (0 : ℝ) 1) : (x - d) ^ 2 ≤ 1 := by
  have h : |x - d| ≤ 1 := abs_le.2 ⟨by linarith [hx.1, hd.2], by linarith [hx.2, hd.1]⟩
  rw [← sq_abs]
  exact pow_le_one₀ (abs_nonneg _) h

theorem one_le_card_mul_sum_pow_four {n : ℕ} (v : Fin n → ℝ) (hv : ∑ a, v a ^ 2 = 1) :
    1 ≤ (n : ℝ) * ∑ a, v a ^ 4 := by
  have h := sq_sum_le_card_mul_sum_sq (s := Finset.univ) (f := fun a => v a ^ 2)
  have h4 : ∀ a, (v a ^ 2) ^ 2 = v a ^ 4 := fun a => by ring
  simpa only [hv, one_pow, h4, Finset.card_univ, Fintype.card_fin] using h

/-- For unit vectors `H σ / √n`, diffuseness is the vanishing of the sum of fourth powers. -/
theorem TransformSeq.diffuse_iff_tendsto_fourth (A : TransformSeq)
    (hv : ∀ j, ∑ a, (A.rowCorr j a / Real.sqrt (A.n j)) ^ 2 = 1) :
    A.Diffuse
      ↔ Tendsto (fun j => ∑ a, (A.rowCorr j a / Real.sqrt (A.n j)) ^ 4) atTop (𝓝 0) := by
  have hs : ∀ j, 0 < Real.sqrt (A.n j) := fun j =>
    Real.sqrt_pos.2 (Nat.cast_pos.2 (A.n_pos j))
  have habs : ∀ j a, |A.rowCorr j a / Real.sqrt (A.n j)|
      = |A.rowCorr j a| / Real.sqrt (A.n j) := fun j a => by
    rw [abs_div, abs_of_pos (hs j)]
  have h4 : ∀ x : ℝ, x ^ 4 = |x| ^ 4 := fun x => (Even.pow_abs ⟨2, rfl⟩ x).symm
  constructor
  · intro h
    refine tendsto_order.2 ⟨fun a ha => Eventually.of_forall fun j =>
      ha.trans_le (Finset.sum_nonneg fun b _ => ?_), ?_⟩
    · rw [h4]
      positivity
    intro η hη
    have hε : 0 < min 1 (η / 2) := lt_min one_pos (by linarith)
    have hε2 : min 1 (η / 2) ^ 2 < η := by
      have h1 : min 1 (η / 2) ^ 2 ≤ min 1 (η / 2) := by
        rw [sq]
        exact mul_le_of_le_one_left hε.le (min_le_left _ _)
      have h2 : min 1 (η / 2) ≤ η / 2 := min_le_right _ _
      linarith
    filter_upwards [h _ hε] with j hj
    have hb : ∀ a, (A.rowCorr j a / Real.sqrt (A.n j)) ^ 4
        ≤ min 1 (η / 2) ^ 2 * (A.rowCorr j a / Real.sqrt (A.n j)) ^ 2 := by
      intro a
      have h1 : |A.rowCorr j a / Real.sqrt (A.n j)| ≤ min 1 (η / 2) := by
        rw [habs, div_le_iff₀ (hs j)]
        exact hj a
      have h2 : (A.rowCorr j a / Real.sqrt (A.n j)) ^ 2 ≤ min 1 (η / 2) ^ 2 := by
        rw [← sq_abs]
        exact pow_le_pow_left₀ (abs_nonneg _) h1 2
      calc (A.rowCorr j a / Real.sqrt (A.n j)) ^ 4
          = (A.rowCorr j a / Real.sqrt (A.n j)) ^ 2
              * (A.rowCorr j a / Real.sqrt (A.n j)) ^ 2 := by ring
        _ ≤ min 1 (η / 2) ^ 2 * (A.rowCorr j a / Real.sqrt (A.n j)) ^ 2 :=
          mul_le_mul_of_nonneg_right h2 (sq_nonneg _)
    have := Finset.sum_le_sum (s := Finset.univ) fun a _ => hb a
    rw [← Finset.mul_sum, hv j, mul_one] at this
    exact this.trans_lt hε2
  · intro h ε hε
    filter_upwards [(tendsto_order.1 h).2 (ε ^ 4) (pow_pos hε 4)] with j hj
    intro a
    rw [← div_le_iff₀ (hs j), ← habs]
    by_contra hc
    have h1 : ε ^ 4 ≤ (A.rowCorr j a / Real.sqrt (A.n j)) ^ 4 := by
      rw [h4 (A.rowCorr j a / Real.sqrt (A.n j))]
      exact pow_le_pow_left₀ hε.le (not_le.mp hc).le 4
    have h2 : (A.rowCorr j a / Real.sqrt (A.n j)) ^ 4
        ≤ ∑ b, (A.rowCorr j b / Real.sqrt (A.n j)) ^ 4 :=
      Finset.single_le_sum (f := fun b => (A.rowCorr j b / Real.sqrt (A.n j)) ^ 4)
        (fun b _ => by
          rw [h4]
          positivity) (Finset.mem_univ a)
    linarith

/-! ## The fixed-count variance as a sequence -/

/-- The fixed-count mean squared deviation vanishes exactly when the sum of fourth powers does. -/
theorem tendsto_fixedCount_msq_iff (n : ℕ → ℕ) (hn : Tendsto n atTop atTop) (q s e : ℕ → ℝ)
    {δ : ℝ} (hδ : δ ∈ Set.Ioo (0 : ℝ) 1) (hq : Tendsto q atTop (𝓝 δ))
    (hq01 : ∀ j, q j ∈ Set.Icc (0 : ℝ) 1) (hs : ∀ j, 0 ≤ s j) (hns : ∀ j, 1 ≤ (n j : ℝ) * s j)
    (he : ∀ j, 2 ≤ n j →
      e j = q j * (1 - q j) * (((n j : ℝ) * s j - 1) / ((n j : ℝ) - 1)) + (q j - δ) ^ 2) :
    Tendsto e atTop (𝓝 0) ↔ Tendsto s atTop (𝓝 0) := by
  have h2 : ∀ᶠ j in atTop, 2 ≤ n j := hn.eventually_ge_atTop 2
  have hsq : Tendsto (fun j => (q j - δ) ^ 2) atTop (𝓝 0) := by
    have := (hq.sub_const δ).pow 2
    simpa using this
  have hpq : Tendsto (fun j => q j * (1 - q j)) atTop (𝓝 (δ * (1 - δ))) :=
    hq.mul (hq.const_sub 1)
  have hpos : 0 < δ * (1 - δ) := mul_pos hδ.1 (sub_pos.2 hδ.2)
  have hinv : Tendsto (fun j => ((n j : ℝ))⁻¹) atTop (𝓝 0) :=
    (tendsto_natCast_atTop_atTop.comp hn).inv_tendsto_atTop
  have hN : ∀ j, 2 ≤ n j → (2 : ℝ) ≤ n j := fun j hj => by exact_mod_cast hj
  have hq0 : ∀ j, 0 ≤ q j * (1 - q j) := fun j =>
    mul_nonneg (hq01 j).1 (sub_nonneg.2 (hq01 j).2)
  constructor
  · intro h
    have hV : Tendsto (fun j => (e j - (q j - δ) ^ 2) / (q j * (1 - q j)) + ((n j : ℝ))⁻¹)
        atTop (𝓝 0) := by
      have := ((h.sub hsq).div hpq hpos.ne').add hinv
      simpa using this
    refine squeeze_zero' (Eventually.of_forall hs) ?_ hV
    filter_upwards [h2, (tendsto_order.1 hpq).1 0 hpos] with j hj hj0
    have hNj := hN j hj
    have hnum : 0 ≤ (n j : ℝ) * s j - 1 := sub_nonneg.2 (hns j)
    have h1 : ((n j : ℝ) * s j - 1) / (n j : ℝ)
        ≤ ((n j : ℝ) * s j - 1) / ((n j : ℝ) - 1) :=
      div_le_div_of_nonneg_left hnum (by linarith) (by linarith)
    have h3 : ((n j : ℝ) * s j - 1) / (n j : ℝ) = s j - ((n j : ℝ))⁻¹ := by
      have hne : (n j : ℝ) ≠ 0 := by linarith
      rw [sub_div, mul_div_cancel_left₀ _ hne, one_div]
    rw [he j hj, add_sub_cancel_right, mul_div_cancel_left₀ _ hj0.ne']
    linarith
  · intro h
    have hV : Tendsto (fun j => q j * (1 - q j) * (((n j : ℝ) * s j - 1) / ((n j : ℝ) - 1)))
        atTop (𝓝 0) := by
      have h2s : Tendsto (fun j => 2 * s j) atTop (𝓝 0) := by
        have := h.const_mul (2 : ℝ)
        simpa using this
      refine squeeze_zero' ?_ ?_ h2s
      · filter_upwards [h2] with j hj
        have hNj := hN j hj
        exact mul_nonneg (hq0 j) (div_nonneg (sub_nonneg.2 (hns j)) (by linarith))
      · filter_upwards [h2] with j hj
        have hNj := hN j hj
        have h1 : ((n j : ℝ) * s j - 1) / ((n j : ℝ) - 1) ≤ 2 * s j := by
          rw [div_le_iff₀ (by linarith)]
          have := mul_nonneg (hs j) (sub_nonneg.2 hNj)
          nlinarith
        have h3 : q j * (1 - q j) ≤ 1 :=
          mul_le_one₀ (hq01 j).2 (sub_nonneg.2 (hq01 j).2) (by linarith [(hq01 j).1])
        have h4 : 0 ≤ ((n j : ℝ) * s j - 1) / ((n j : ℝ) - 1) :=
          div_nonneg (sub_nonneg.2 (hns j)) (by linarith)
        exact (mul_le_of_le_one_left h4 h3).trans h1
    have hsum := hV.add hsq
    rw [add_zero] at hsum
    refine hsum.congr' ?_
    filter_upwards [h2] with j hj
    exact (he j hj).symm

end SamplingBP

end
