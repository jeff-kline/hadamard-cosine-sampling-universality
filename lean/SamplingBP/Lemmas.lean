module

public import SamplingBP.Diagram
public import SamplingBP.Helpers.Orthogonal
public import SamplingBP.Helpers.Prob
public import SamplingBP.Helpers.Sampling
public import SamplingBP.Helpers.Gaussian

/-!
# The finite obstruction and the analytic inputs of the converse

Sections 7.1 and 7.4 of the paper, the bound `Δ(ρ) < 1`, the two sampling laws, and small examples that
test the sign, constraint and tie conventions.
-/

@[expose] public noncomputable section

namespace SamplingBP

open Filter Topology MeasureTheory ProbabilityTheory

variable {n : ℕ}

/-! ## Finite-dimensional geometry (§7.1) -/

/-- The norm difference for a unit step is at least the derivative. -/
theorem derivD_le_l1_add_sub {σ a : Fin n → ℝ} {S : Finset (Fin n)} (hσ : IsSignVec σ)
    (ha : Admissible a S) (h : Fin n → ℝ) :
    derivD σ S h ≤ l1 (signedTarget σ a S + h) - l1 (signedTarget σ a S) := by
  unfold derivD l1
  rw [← Finset.sum_sub_distrib, ← Finset.sum_add_sum_compl S
    (fun i => |(signedTarget σ a S + h) i| - |signedTarget σ a S i|)]
  refine add_le_add (Finset.sum_le_sum fun i hi => ?_) (Finset.sum_le_sum fun i hi => ?_)
  · have hx : signedTarget σ a S i = σ i * a i := ite_eq_left hi
    have hσ1 := Obstruction.abs_eq_one_of_sq (hσ i)
    rw [Pi.add_apply, hx, abs_mul, hσ1, one_mul, abs_of_pos (ha i hi)]
    have h1 := le_abs_self (σ i * (σ i * a i + h i))
    rw [abs_mul, hσ1, one_mul] at h1
    have h2 : σ i * (σ i * a i + h i) = a i + σ i * h i := by
      linear_combination (a i) * hσ i
    linarith
  · have hx : signedTarget σ a S i = 0 := ite_eq_right (Finset.mem_compl.mp hi)
    simp [hx]

/-- For a sufficiently small positive step the norm difference is exactly linear. -/
theorem exists_step_l1_eq {σ a : Fin n → ℝ} {S : Finset (Fin n)} (hσ : IsSignVec σ)
    (ha : Admissible a S) (h : Fin n → ℝ) :
    ∃ s₀ : ℝ, 0 < s₀ ∧ ∀ s ∈ Set.Icc 0 s₀,
      l1 (signedTarget σ a S + s • h) = l1 (signedTarget σ a S) + s * derivD σ S h := by
  have hr : ∀ i ∈ S, 0 ≤ |h i| / a i := fun i hi => div_nonneg (abs_nonneg _) (ha i hi).le
  have hsum : 0 ≤ ∑ i ∈ S, |h i| / a i := Finset.sum_nonneg hr
  have hpos : 0 < 1 + ∑ i ∈ S, |h i| / a i := by linarith
  refine ⟨(1 + ∑ i ∈ S, |h i| / a i)⁻¹, inv_pos.mpr hpos, fun s hs => ?_⟩
  have hs0 : 0 ≤ s := hs.1
  have hsmall : ∀ i ∈ S, s * |h i| ≤ a i := by
    intro i hi
    have h1 : |h i| / a i ≤ 1 + ∑ i ∈ S, |h i| / a i := by
      have := Finset.single_le_sum hr hi
      linarith
    have h2 : s * (|h i| / a i) ≤ 1 :=
      calc s * (|h i| / a i)
          ≤ (1 + ∑ i ∈ S, |h i| / a i)⁻¹ * (1 + ∑ i ∈ S, |h i| / a i) :=
            mul_le_mul hs.2 h1 (hr i hi) (inv_nonneg.mpr hpos.le)
        _ = 1 := inv_mul_cancel₀ hpos.ne'
    have h3 : s * (|h i| / a i) * a i = s * |h i| := by
      rw [mul_assoc, div_mul_cancel₀ _ (ha i hi).ne']
    have h4 := mul_le_mul_of_nonneg_right h2 (ha i hi).le
    linarith
  have hon : ∀ i ∈ S, |(signedTarget σ a S + s • h) i| = a i + s * (σ i * h i) := by
    intro i hi
    have hx : signedTarget σ a S i = σ i * a i := ite_eq_left hi
    have hσ1 := Obstruction.abs_eq_one_of_sq (hσ i)
    have h1 : σ i * a i + s * h i = σ i * (a i + s * (σ i * h i)) := by
      linear_combination (-(s * h i)) * hσ i
    have h2 : |s * (σ i * h i)| = s * |h i| := by
      rw [abs_mul, abs_mul, hσ1, one_mul, abs_of_nonneg hs0]
    have h3 : 0 ≤ a i + s * (σ i * h i) := by
      have := neg_abs_le (s * (σ i * h i))
      have := hsmall i hi
      linarith
    rw [Pi.add_apply, Pi.smul_apply, smul_eq_mul, hx, h1, abs_mul, hσ1, one_mul, abs_of_nonneg h3]
  have hoff : ∀ i ∈ Sᶜ, |(signedTarget σ a S + s • h) i| = s * |h i| := by
    intro i hi
    have hx : signedTarget σ a S i = 0 := ite_eq_right (Finset.mem_compl.mp hi)
    rw [Pi.add_apply, Pi.smul_apply, smul_eq_mul, hx, zero_add, abs_mul, abs_of_nonneg hs0]
  have hxon : ∀ i ∈ S, |signedTarget σ a S i| = a i := by
    intro i hi
    have hx : signedTarget σ a S i = σ i * a i := ite_eq_left hi
    rw [hx, abs_mul, Obstruction.abs_eq_one_of_sq (hσ i), one_mul, abs_of_pos (ha i hi)]
  have hxoff : ∀ i ∈ Sᶜ, |signedTarget σ a S i| = 0 := by
    intro i hi
    have hx : signedTarget σ a S i = 0 := ite_eq_right (Finset.mem_compl.mp hi)
    rw [hx, abs_zero]
  unfold l1 derivD
  rw [← Finset.sum_add_sum_compl S (fun i => |(signedTarget σ a S + s • h) i|),
    ← Finset.sum_add_sum_compl S (fun i => |signedTarget σ a S i|),
    Finset.sum_congr rfl hon, Finset.sum_congr rfl hoff, Finset.sum_congr rfl hxon,
    Finset.sum_congr rfl hxoff, Finset.sum_add_distrib, Finset.sum_const_zero, add_zero,
    ← Finset.mul_sum, ← Finset.mul_sum]
  ring

/-- Uniqueness is strict positivity of the derivative on all nonzero kernel directions. -/
theorem uniqueMin_signedTarget_iff {H : Matrix (Fin n) (Fin n) ℝ} {R S : Finset (Fin n)}
    {σ a : Fin n → ℝ} (hσ : IsSignVec σ) (ha : Admissible a S) :
    UniqueMin H R (signedTarget σ a S) ↔ ∀ h, InKernel H R h → h ≠ 0 → 0 < derivD σ S h := by
  constructor
  · intro hu h hk hne
    refine not_le.mp fun hD => ?_
    obtain ⟨s₀, hs₀, hstep⟩ := exists_step_l1_eq hσ ha h
    have hm : SameMeasurements H R (signedTarget σ a S) (signedTarget σ a S + s₀ • h) := by
      intro b hb
      rw [Matrix.mulVec_add, Matrix.mulVec_smul, Pi.add_apply, Pi.smul_apply, hk b hb, smul_zero,
        add_zero]
    have hdiff : signedTarget σ a S + s₀ • h ≠ signedTarget σ a S := by
      intro he
      exact smul_ne_zero hs₀.ne' hne (add_eq_left.mp he)
    have h1 := hu _ hm hdiff
    rw [hstep s₀ ⟨hs₀.le, le_rfl⟩] at h1
    have h2 := mul_nonpos_of_nonneg_of_nonpos hs₀.le hD
    linarith
  · intro hpos y hy hne
    have hk : InKernel H R (y - signedTarget σ a S) := by
      intro b hb
      rw [Matrix.mulVec_sub, Pi.sub_apply, hy b hb, sub_self]
    have h1 := hpos _ hk (sub_ne_zero.mpr hne)
    have h2 := derivD_le_l1_add_sub hσ ha (y - signedTarget σ a S)
    rw [add_sub_cancel] at h2
    linarith

/-- Strict improvement is a kernel direction of negative derivative. -/
theorem strictlyBeaten_signedTarget_iff {H : Matrix (Fin n) (Fin n) ℝ} {R S : Finset (Fin n)}
    {σ a : Fin n → ℝ} (hσ : IsSignVec σ) (ha : Admissible a S) :
    StrictlyBeaten H R (signedTarget σ a S) ↔ ∃ h, InKernel H R h ∧ derivD σ S h < 0 := by
  constructor
  · rintro ⟨y, hy, hlt⟩
    refine ⟨y - signedTarget σ a S, ?_, ?_⟩
    · intro b hb
      rw [Matrix.mulVec_sub, Pi.sub_apply, hy b hb, sub_self]
    · have h2 := derivD_le_l1_add_sub hσ ha (y - signedTarget σ a S)
      rw [add_sub_cancel] at h2
      linarith
  · rintro ⟨h, hk, hD⟩
    obtain ⟨s₀, hs₀, hstep⟩ := exists_step_l1_eq hσ ha h
    refine ⟨signedTarget σ a S + s₀ • h, ?_, ?_⟩
    · intro b hb
      rw [Matrix.mulVec_add, Matrix.mulVec_smul, Pi.add_apply, Pi.smul_apply, hk b hb, smul_zero,
        add_zero]
    · rw [hstep s₀ ⟨hs₀.le, le_rfl⟩]
      have h2 := mul_neg_of_pos_of_neg hs₀ hD
      linarith

/-- Success does not depend on the magnitudes. -/
theorem success_iff {H : Matrix (Fin n) (Fin n) ℝ} {R S : Finset (Fin n)} {σ : Fin n → ℝ}
    (hσ : IsSignVec σ) :
    Success H σ R S ↔ ∀ h, InKernel H R h → h ≠ 0 → 0 < derivD σ S h := by
  obtain ⟨a, ha⟩ := admissible_nonempty S
  constructor
  · intro h
    exact (uniqueMin_signedTarget_iff hσ ha).mp (h a ha)
  · intro h b hb
    exact (uniqueMin_signedTarget_iff hσ hb).mpr h

/-- Strict failure does not depend on the magnitudes. -/
theorem strictFailure_iff {H : Matrix (Fin n) (Fin n) ℝ} {R S : Finset (Fin n)} {σ : Fin n → ℝ}
    (hσ : IsSignVec σ) :
    StrictFailure H σ R S ↔ ∃ h, InKernel H R h ∧ derivD σ S h < 0 := by
  obtain ⟨a, ha⟩ := admissible_nonempty S
  constructor
  · intro h
    exact (strictlyBeaten_signedTarget_iff hσ ha).mp (h a ha)
  · intro h b hb
    exact (strictlyBeaten_signedTarget_iff hσ hb).mpr h

/-- Measuring every row of an orthogonal matrix always gives unique recovery. -/
theorem success_of_rows_univ {H : Matrix (Fin n) (Fin n) ℝ} (hH : IsOrthogonalMatrix H)
    (σ : Fin n → ℝ) (S : Finset (Fin n)) : Success H σ Finset.univ S := by
  intro a _ y hy hne
  exact absurd (Obstruction.eq_of_mulVec_eq hH (funext fun b => hy b (Finset.mem_univ b))) hne

/-! ## The omitted row (§7.4) -/

/-- A multiple of an omitted row is a kernel direction. -/
theorem inKernel_smul_row {H : Matrix (Fin n) (Fin n) ℝ} (hH : IsOrthogonalMatrix H)
    {R : Finset (Fin n)} {a : Fin n} (haR : a ∉ R) (t : ℝ) : InKernel H R (t • H a) := by
  intro b hb
  have hab : b ≠ a := fun h => haR (h ▸ hb)
  rw [Matrix.mulVec_smul, Pi.smul_apply, Obstruction.mulVec_row hH, Matrix.one_apply_ne hab,
    smul_zero]

/-- The bound `D(-u) ≤ -c √n + 2 √(n - |S|)`, where `u = s · (row a)` is the oriented row. -/
theorem derivD_neg_row_le {H : Matrix (Fin n) (Fin n) ℝ} (hH : IsOrthogonalMatrix H)
    {σ : Fin n → ℝ} (hσ : IsSignVec σ) (S : Finset (Fin n)) (a : Fin n) {s c : ℝ}
    (hs : s ^ 2 = 1) (hcorr : c * Real.sqrt n ≤ s * ∑ i, H a i * σ i) :
    derivD σ S (-(s • H a)) ≤ -c * Real.sqrt n + 2 * Real.sqrt ((n : ℝ) - S.card) := by
  have habs := Obstruction.abs_eq_one_of_sq hs
  have e1 : ∑ i ∈ S, σ i * (-(s • H a)) i = -(s * ∑ i ∈ S, H a i * σ i) := by
    rw [Finset.mul_sum, ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Pi.neg_apply, Pi.smul_apply, smul_eq_mul]
    ring
  have e2 : ∑ i ∈ Sᶜ, |(-(s • H a)) i| = ∑ i ∈ Sᶜ, |H a i| := by
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Pi.neg_apply, Pi.smul_apply, smul_eq_mul, abs_neg, abs_mul, habs, one_mul]
  have h1 : derivD σ S (-(s • H a))
      = -(s * ∑ i, H a i * σ i) + ∑ i ∈ Sᶜ, (|H a i| + s * (H a i * σ i)) := by
    unfold derivD
    rw [e1, e2, ← Finset.sum_add_sum_compl S (fun i => H a i * σ i), Finset.sum_add_distrib,
      ← Finset.mul_sum]
    ring
  have h2 : ∑ i ∈ Sᶜ, (|H a i| + s * (H a i * σ i)) ≤ 2 * ∑ i ∈ Sᶜ, |H a i| := by
    rw [Finset.mul_sum]
    refine Finset.sum_le_sum fun i _ => ?_
    have h := le_abs_self (s * (H a i * σ i))
    rw [abs_mul, abs_mul, habs, Obstruction.abs_eq_one_of_sq (hσ i), one_mul, mul_one] at h
    linarith
  have hcard : (Sᶜ.card : ℝ) = (n : ℝ) - S.card := by
    rw [Finset.card_compl, Fintype.card_fin, Nat.cast_sub]
    simpa using S.card_le_univ
  have h3 : ∑ i ∈ Sᶜ, |H a i| ≤ Real.sqrt ((n : ℝ) - S.card) := by
    refine Real.le_sqrt_of_sq_le ?_
    have hcs := Finset.sum_mul_sq_le_sq_mul_sq Sᶜ (fun _ => (1 : ℝ)) (fun i => |H a i|)
    simp only [one_mul, one_pow, Finset.sum_const, nsmul_eq_mul, mul_one, sq_abs] at hcs
    have hle : ∑ i ∈ Sᶜ, H a i ^ 2 ≤ 1 := by
      rw [← Obstruction.sum_row_sq hH a]
      exact Finset.sum_le_univ_sum_of_nonneg fun i => sq_nonneg _
    rw [← hcard]
    exact le_trans hcs (mul_le_of_le_one_right (Nat.cast_nonneg _) hle)
  rw [h1]
  linarith

/-- An omitted row aligned with the signs gives strict failure on every large support. -/
theorem strictFailure_of_omitted_row {H : Matrix (Fin n) (Fin n) ℝ} (hH : IsOrthogonalMatrix H)
    {σ : Fin n → ℝ} (hσ : IsSignVec σ) {R S : Finset (Fin n)} {a : Fin n} (haR : a ∉ R) {c : ℝ}
    (hc : 0 < c) (hcorr : c * Real.sqrt n ≤ |∑ i, H a i * σ i|)
    (hS : 4 * ((n : ℝ) - S.card) < c ^ 2 * n) : StrictFailure H σ R S := by
  obtain ⟨s, hs, hsc⟩ : ∃ s : ℝ, s ^ 2 = 1 ∧ c * Real.sqrt n ≤ s * ∑ i, H a i * σ i := by
    rcases le_total 0 (∑ i, H a i * σ i) with h | h
    · exact ⟨1, by norm_num, by rwa [one_mul, ← abs_of_nonneg h]⟩
    · exact ⟨-1, by norm_num, by rwa [neg_one_mul, ← abs_of_nonpos h]⟩
  refine (strictFailure_iff hσ).mpr ⟨-(s • H a), ?_, ?_⟩
  · have h := inKernel_smul_row hH haR (-s)
    rwa [neg_smul] at h
  · have hD := derivD_neg_row_le hH hσ S a hs hsc
    have hcard : (S.card : ℝ) ≤ n := by
      exact_mod_cast (by simpa using S.card_le_univ : S.card ≤ n)
    have hx : 0 ≤ (n : ℝ) - S.card := by linarith
    have hlt : 2 * Real.sqrt ((n : ℝ) - S.card) < c * Real.sqrt n := by
      refine not_le.mp fun hle => ?_
      have h := mul_self_le_mul_self (mul_nonneg hc.le (Real.sqrt_nonneg _)) hle
      have e1 := Real.mul_self_sqrt hx
      have e2 := Real.mul_self_sqrt (Nat.cast_nonneg (α := ℝ) n)
      have e3 : c * Real.sqrt n * (c * Real.sqrt n) = c ^ 2 * n := by
        linear_combination c ^ 2 * e2
      have e4 : 2 * Real.sqrt ((n : ℝ) - S.card) * (2 * Real.sqrt ((n : ℝ) - S.card))
          = 4 * ((n : ℝ) - S.card) := by
        linear_combination 4 * e1
      linarith
    linarith

/-- In the equality case uniqueness is still precluded. -/
theorem not_success_of_omitted_row {H : Matrix (Fin n) (Fin n) ℝ} (hH : IsOrthogonalMatrix H)
    {σ : Fin n → ℝ} (hσ : IsSignVec σ) {R S : Finset (Fin n)} {a : Fin n} (haR : a ∉ R) {c : ℝ}
    (hc : 0 < c) (hcorr : c * Real.sqrt n ≤ |∑ i, H a i * σ i|)
    (hS : 4 * ((n : ℝ) - S.card) ≤ c ^ 2 * n) : ¬ Success H σ R S := by
  obtain ⟨s, hs, hsc⟩ : ∃ s : ℝ, s ^ 2 = 1 ∧ c * Real.sqrt n ≤ s * ∑ i, H a i * σ i := by
    rcases le_total 0 (∑ i, H a i * σ i) with h | h
    · exact ⟨1, by norm_num, by rwa [one_mul, ← abs_of_nonneg h]⟩
    · exact ⟨-1, by norm_num, by rwa [neg_one_mul, ← abs_of_nonpos h]⟩
  intro hsucc
  have hker : InKernel H R (-(s • H a)) := by
    have h := inKernel_smul_row hH haR (-s)
    rwa [neg_smul] at h
  have hs0 : s ≠ 0 := by
    rintro rfl
    norm_num at hs
  have hne : -(s • H a) ≠ 0 := by
    intro h0
    have hrow : H a = 0 := (smul_eq_zero.mp (neg_eq_zero.mp h0)).resolve_left hs0
    have h1 := Obstruction.sum_row_sq hH a
    simp [hrow] at h1
  have hpos := (success_iff hσ).mp hsucc _ hker hne
  have hD := derivD_neg_row_le hH hσ S a hs hsc
  have hcard : (S.card : ℝ) ≤ n := by
    exact_mod_cast (by simpa using S.card_le_univ : S.card ≤ n)
  have hx : 0 ≤ (n : ℝ) - S.card := by linarith
  have hle : 2 * Real.sqrt ((n : ℝ) - S.card) ≤ c * Real.sqrt n := by
    refine not_lt.mp fun hlt => ?_
    have h := mul_self_lt_mul_self (mul_nonneg hc.le (Real.sqrt_nonneg _)) hlt
    have e1 := Real.mul_self_sqrt hx
    have e2 := Real.mul_self_sqrt (Nat.cast_nonneg (α := ℝ) n)
    have e3 : c * Real.sqrt n * (c * Real.sqrt n) = c ^ 2 * n := by
      linear_combination c ^ 2 * e2
    have e4 : 2 * Real.sqrt ((n : ℝ) - S.card) * (2 * Real.sqrt ((n : ℝ) - S.card))
        = 4 * ((n : ℝ) - S.card) := by
      linear_combination 4 * e1
    linarith
  linarith

/-- Union bound: strict failure has probability at least `1 - q - b`, where `q` is the inclusion
probability of the aligned row and `b` the probability of a small support. -/
theorem one_sub_le_prob_strictFailure {H : Matrix (Fin n) (Fin n) ℝ} (hH : IsOrthogonalMatrix H)
    {σ : Fin n → ℝ} (hσ : IsSignVec σ) {wR wS : Finset (Fin n) → ℝ} (hR0 : ∀ T, 0 ≤ wR T)
    (hS0 : ∀ T, 0 ≤ wS T) (hR1 : ∑ T, wR T = 1) (hS1 : ∑ T, wS T = 1) (a : Fin n) {c : ℝ}
    (hc : 0 < c) (hcorr : c * Real.sqrt n ≤ |∑ i, H a i * σ i|) :
    1 - prob wR (fun R => a ∈ R) - prob wS (fun S => c ^ 2 * n ≤ 4 * ((n : ℝ) - S.card))
      ≤ prob₂ wR wS (fun R S => StrictFailure H σ R S) := by
  refine Obstruction.one_sub_le_prob₂ hR0 hS0 hR1 hS1 fun R S haR hS => ?_
  exact strictFailure_of_omitted_row hH hσ haR hc hcorr (not_le.mp hS)

/-- Union bound for unique recovery. -/
theorem prob_success_le {H : Matrix (Fin n) (Fin n) ℝ} (hH : IsOrthogonalMatrix H)
    {σ : Fin n → ℝ} (hσ : IsSignVec σ) {wR wS : Finset (Fin n) → ℝ} (hR0 : ∀ T, 0 ≤ wR T)
    (hS0 : ∀ T, 0 ≤ wS T) (hR1 : ∑ T, wR T = 1) (hS1 : ∑ T, wS T = 1) (a : Fin n) {c : ℝ}
    (hc : 0 < c) (hcorr : c * Real.sqrt n ≤ |∑ i, H a i * σ i|) :
    prob₂ wR wS (fun R S => Success H σ R S)
      ≤ prob wR (fun R => a ∈ R) + prob wS (fun S => c ^ 2 * n ≤ 4 * ((n : ℝ) - S.card)) := by
  refine Obstruction.prob₂_le_add hR0 hS0 hR1 hS1 fun R S hsucc => ?_
  by_cases haR : a ∈ R
  · exact Or.inl haR
  · refine Or.inr (le_of_lt (not_le.mp fun h => ?_))
    exact not_success_of_omitted_row hH hσ haR hc hcorr h hsucc

/-! ## The sampling laws -/

theorem fixedCountWeight_nonneg (k : ℕ) (T : Finset (Fin n)) : 0 ≤ fixedCountWeight n k T := by
  unfold fixedCountWeight
  split_ifs
  · exact inv_nonneg.mpr (Nat.cast_nonneg _)
  · exact le_rfl

theorem sum_fixedCountWeight {k : ℕ} (hk : k ≤ n) : ∑ T, fixedCountWeight n k T = 1 := by
  unfold fixedCountWeight
  rw [← Finset.sum_filter, Finset.univ_filter_card_eq, Finset.sum_const, Finset.card_powersetCard,
    Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  exact mul_inv_cancel₀ (Nat.cast_ne_zero.mpr (Nat.choose_pos hk).ne')

theorem bernoulliWeight_nonneg {p : ℝ} (hp : p ∈ Set.Icc (0 : ℝ) 1) (T : Finset (Fin n)) :
    0 ≤ bernoulliWeight n p T :=
  mul_nonneg (pow_nonneg hp.1 _) (pow_nonneg (sub_nonneg.mpr hp.2) _)

theorem sum_bernoulliWeight (p : ℝ) : ∑ T, bernoulliWeight n p T = 1 := by
  unfold bernoulliWeight
  rw [Fin.sum_pow_mul_eq_add_pow, add_sub_cancel, one_pow]

theorem prob_mem_fixedCount {k : ℕ} (hk : k ≤ n) (a : Fin n) :
    prob (fixedCountWeight n k) (fun T => a ∈ T) = (k : ℝ) / n := by
  have he : (fun T : Finset (Fin n) => a ∈ T) = fun T => {a} ⊆ T := by
    funext T
    simp
  rw [he]
  rcases Nat.eq_zero_or_pos k with h0 | h0
  · rw [prob_fixedCount_superset_of_lt (by simp [h0])]
    simp [h0]
  · rw [prob_fixedCount_superset (by simp; omega), Finset.card_singleton]
    have hn : 0 < n := Fin.pos a
    obtain ⟨n', rfl⟩ : ∃ n', n = n' + 1 := ⟨n - 1, by omega⟩
    obtain ⟨k', rfl⟩ : ∃ k', k = k' + 1 := ⟨k - 1, by omega⟩
    have h1 : ((n' : ℝ) + 1) * (n'.choose k' : ℝ)
        = ((n' + 1).choose (k' + 1) : ℝ) * ((k' : ℝ) + 1) := by
      exact_mod_cast Nat.add_one_mul_choose_eq n' k'
    have hC : (((n' + 1).choose (k' + 1) : ℕ) : ℝ) ≠ 0 :=
      Nat.cast_ne_zero.mpr (Nat.choose_pos hk).ne'
    have hN : (n' : ℝ) + 1 ≠ 0 := by positivity
    simp only [Nat.add_sub_cancel]
    push_cast
    rw [div_eq_div_iff hC hN]
    linear_combination h1

theorem prob_mem_bernoulli (p : ℝ) (a : Fin n) :
    prob (bernoulliWeight n p) (fun T => a ∈ T) = p := by
  have he : (fun T : Finset (Fin n) => a ∈ T) = fun T => {a} ⊆ T := by
    funext T
    simp
  rw [he, prob_bernoulli_superset, Finset.card_singleton, pow_one]

/-- Two-point inclusion probability at a fixed count. -/
theorem prob_mem_mem_fixedCount {k : ℕ} (hn : 2 ≤ n) (hk : k ≤ n) {a b : Fin n} (hab : a ≠ b) :
    prob (fixedCountWeight n k) (fun T => a ∈ T ∧ b ∈ T)
      = (k : ℝ) * ((k : ℝ) - 1) / ((n : ℝ) * ((n : ℝ) - 1)) := by
  have he : (fun T : Finset (Fin n) => a ∈ T ∧ b ∈ T) = fun T => {a, b} ⊆ T := by
    funext T
    simp [Finset.insert_subset_iff]
  have hc : ({a, b} : Finset (Fin n)).card = 2 := Finset.card_pair hab
  rw [he]
  rcases lt_or_ge k 2 with h0 | h0
  · rw [prob_fixedCount_superset_of_lt (by omega)]
    obtain rfl | rfl : k = 0 ∨ k = 1 := by omega
    · simp
    · simp
  · rw [prob_fixedCount_superset (by omega), hc]
    obtain ⟨n', rfl⟩ : ∃ n', n = n' + 2 := ⟨n - 2, by omega⟩
    obtain ⟨k', rfl⟩ : ∃ k', k = k' + 2 := ⟨k - 2, by omega⟩
    have h1 : ((n' : ℝ) + 1) * (n'.choose k' : ℝ)
        = ((n' + 1).choose (k' + 1) : ℝ) * ((k' : ℝ) + 1) := by
      exact_mod_cast Nat.add_one_mul_choose_eq n' k'
    have h2 : ((n' : ℝ) + 2) * ((n' + 1).choose (k' + 1) : ℝ)
        = ((n' + 2).choose (k' + 2) : ℝ) * ((k' : ℝ) + 2) := by
      have h := Nat.add_one_mul_choose_eq (n' + 1) (k' + 1)
      exact_mod_cast h
    have hC : (((n' + 2).choose (k' + 2) : ℕ) : ℝ) ≠ 0 :=
      Nat.cast_ne_zero.mpr (Nat.choose_pos hk).ne'
    have hN : ((n' : ℝ) + 2) * ((n' : ℝ) + 2 - 1) ≠ 0 := by
      have h3 : (0 : ℝ) < (n' : ℝ) + 2 - 1 := by
        have : (0 : ℝ) ≤ (n' : ℝ) := Nat.cast_nonneg _
        linarith
      exact mul_ne_zero (by positivity) h3.ne'
    simp only [Nat.add_sub_cancel]
    push_cast
    rw [div_eq_div_iff hC hN]
    linear_combination ((n' : ℝ) + 2) * h1 + ((k' : ℝ) + 1) * h2

/-- Two-point inclusion probability for Bernoulli sampling. -/
theorem prob_mem_mem_bernoulli (p : ℝ) {a b : Fin n} (hab : a ≠ b) :
    prob (bernoulliWeight n p) (fun T => a ∈ T ∧ b ∈ T) = p ^ 2 := by
  have he : (fun T : Finset (Fin n) => a ∈ T ∧ b ∈ T) = fun T => {a, b} ⊆ T := by
    funext T
    simp [Finset.insert_subset_iff]
  rw [he, prob_bernoulli_superset, Finset.card_pair hab]

/-- Chebyshev bound for the size of a Bernoulli set. -/
theorem prob_bernoulli_card_dev_le {p t : ℝ} (hp : p ∈ Set.Icc (0 : ℝ) 1) (ht : 0 < t) :
    prob (bernoulliWeight n p) (fun T => t ≤ |(T.card : ℝ) - n * p|)
      ≤ n * p * (1 - p) / t ^ 2 := by
  classical
  set w : Finset (Fin n) → ℝ := bernoulliWeight n p with hw
  have hw0 : ∀ T, 0 ≤ w T := fun T => bernoulliWeight_nonneg hp T
  have hw1 : ∑ T, w T = 1 := sum_bernoulliWeight p
  have hcard : ∀ T : Finset (Fin n), (T.card : ℝ) = ∑ i, if i ∈ T then (1 : ℝ) else 0 := by
    intro T
    rw [Finset.sum_boole, Finset.filter_univ_mem]
  have hm1 : ∑ T, w T * (T.card : ℝ) = n * p := by
    calc ∑ T, w T * (T.card : ℝ) = ∑ T, ∑ i, w T * (if i ∈ T then (1 : ℝ) else 0) := by
          refine Finset.sum_congr rfl fun T _ => ?_
          rw [hcard T, Finset.mul_sum]
      _ = ∑ i : Fin n, p := by
          rw [Finset.sum_comm]
          refine Finset.sum_congr rfl fun i _ => ?_
          rw [sum_mul_indicator, hw, prob_mem_bernoulli]
      _ = n * p := by simp
  have hpair : ∀ i j : Fin n, prob w (fun T => i ∈ T ∧ j ∈ T)
      = p ^ 2 + if i = j then p - p ^ 2 else 0 := by
    intro i j
    by_cases h : i = j
    · have he : (fun T : Finset (Fin n) => i ∈ T ∧ j ∈ T) = fun T => i ∈ T := by
        funext T
        simp [h]
      rw [he, hw, prob_mem_bernoulli]
      simp [h]
    · rw [hw, prob_mem_mem_bernoulli p h]
      simp [h]
  have hm2 : ∑ T, w T * (T.card : ℝ) ^ 2 = n * (n * p ^ 2 + (p - p ^ 2)) := by
    calc ∑ T, w T * (T.card : ℝ) ^ 2
        = ∑ T, ∑ i, ∑ j, w T * (if i ∈ T ∧ j ∈ T then (1 : ℝ) else 0) := by
          refine Finset.sum_congr rfl fun T _ => ?_
          rw [sq, hcard T, Finset.sum_mul_sum, Finset.mul_sum]
          refine Finset.sum_congr rfl fun i _ => ?_
          rw [Finset.mul_sum]
          refine Finset.sum_congr rfl fun j _ => ?_
          by_cases hi : i ∈ T <;> by_cases hj : j ∈ T <;> simp [hi, hj]
      _ = ∑ i : Fin n, ∑ j : Fin n, (p ^ 2 + if i = j then p - p ^ 2 else 0) := by
          rw [Finset.sum_comm]
          refine Finset.sum_congr rfl fun i _ => ?_
          rw [Finset.sum_comm]
          refine Finset.sum_congr rfl fun j _ => ?_
          rw [sum_mul_indicator, hpair]
      _ = n * (n * p ^ 2 + (p - p ^ 2)) := by
          have hrow : ∀ i : Fin n, ∑ j : Fin n, (p ^ 2 + if i = j then p - p ^ 2 else 0)
              = n * p ^ 2 + (p - p ^ 2) := fun i => by
            simp [Finset.sum_add_distrib]
          rw [Finset.sum_congr rfl fun i _ => hrow i]
          simp
          ring
  have hvar : ∑ T, w T * ((T.card : ℝ) - n * p) ^ 2 = n * p * (1 - p) := by
    have hexp : ∀ T : Finset (Fin n), w T * ((T.card : ℝ) - n * p) ^ 2
        = w T * (T.card : ℝ) ^ 2 - 2 * (n * p) * (w T * (T.card : ℝ)) + (n * p) ^ 2 * w T :=
      fun T => by ring
    simp_rw [hexp]
    rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.mul_sum,
      hm1, hm2, hw1]
    ring
  have ht2 : 0 < t ^ 2 := by positivity
  rw [← hvar, Finset.sum_div]
  unfold prob
  refine Finset.sum_le_sum fun T _ => ?_
  split_ifs with h
  · rw [le_div_iff₀ ht2]
    refine mul_le_mul_of_nonneg_left ?_ (hw0 T)
    rw [← sq_abs ((T.card : ℝ) - n * p)]
    exact pow_le_pow_left₀ ht.le h 2
  · exact div_nonneg (mul_nonneg (hw0 T) (sq_nonneg _)) ht2.le

/-! ## The Gaussian input -/

theorem gaussianTail_nonneg (τ : ℝ) : 0 ≤ gaussianTail τ :=
  integral_nonneg fun _ => sq_nonneg _

/-- The integrand of `gaussianTail` is integrable, so the integral is not a default value. -/
theorem integrable_gaussianTail {τ : ℝ} (hτ : 0 ≤ τ) :
    Integrable (fun x : ℝ => (max (|x| - τ) 0) ^ 2) (gaussianReal 0 1) := by
  refine integrable_sq_stdGaussian.mono' (by fun_prop) (Filter.Eventually.of_forall fun x => ?_)
  rw [Real.norm_of_nonneg (sq_nonneg _), ← sq_abs x]
  exact pow_le_pow_left₀ (le_max_right _ _) (max_le (by linarith) (abs_nonneg x)) 2

/-- The set of objective values is nonempty. -/
theorem curveObjective_image_nonempty (ρ : ℝ) : (curveObjective ρ '' Set.Ici 0).Nonempty :=
  Set.Nonempty.image _ Set.nonempty_Ici

/-- The set of objective values is bounded below, so `sInf` is not a default value. -/
theorem bddBelow_curveObjective_image {ρ : ℝ} (hρ : ρ ∈ Set.Icc (0 : ℝ) 1) :
    BddBelow (curveObjective ρ '' Set.Ici 0) := by
  refine ⟨0, ?_⟩
  rintro _ ⟨τ, -, rfl⟩
  exact add_nonneg (mul_nonneg hρ.1 (by positivity))
    (mul_nonneg (sub_nonneg.mpr hρ.2) (gaussianTail_nonneg τ))

theorem Delta_nonneg {ρ : ℝ} (hρ : ρ ∈ Set.Icc (0 : ℝ) 1) : 0 ≤ Delta ρ := by
  refine le_csInf (curveObjective_image_nonempty ρ) ?_
  rintro _ ⟨τ, -, rfl⟩
  exact add_nonneg (mul_nonneg hρ.1 (by positivity))
    (mul_nonneg (sub_nonneg.mpr hρ.2) (gaussianTail_nonneg τ))

/-- The only property of the curve that the converse uses. -/
theorem Delta_lt_one {ρ : ℝ} (hρ : ρ ∈ Set.Ioo (0 : ℝ) 1) : Delta ρ < 1 := by
  set a : ℝ := ∫ x : ℝ, |x| ∂(gaussianReal 0 1) with ha
  have ha0 : 0 < a := integral_abs_stdGaussian_pos
  have h1ρ : 0 < 1 - ρ := sub_pos.mpr hρ.2
  set τ : ℝ := (1 - ρ) * a with hτ
  have hτ0 : 0 < τ := mul_pos h1ρ ha0
  have htail : gaussianTail τ ≤ 1 - 2 * τ * a + τ ^ 2 := by
    obtain ⟨hint, hval⟩ := integral_abs_sub_sq_stdGaussian τ
    rw [ha, ← hval]
    refine integral_mono (integrable_gaussianTail hτ0.le) hint fun x => ?_
    rcases le_total (|x| - τ) 0 with h | h
    · simp only [max_eq_right h]
      nlinarith [sq_nonneg (|x| - τ)]
    · simp only [max_eq_left h]
      exact le_rfl
  have hle : Delta ρ ≤ curveObjective ρ τ :=
    csInf_le (bddBelow_curveObjective_image ⟨hρ.1.le, hρ.2.le⟩) ⟨τ, hτ0.le, rfl⟩
  have hobj : curveObjective ρ τ ≤ 1 - τ ^ 2 := by
    have h := mul_le_mul_of_nonneg_left htail h1ρ.le
    have he : ρ * (1 + τ ^ 2) + (1 - ρ) * (1 - 2 * τ * a + τ ^ 2) = 1 - τ ^ 2 := by
      rw [hτ]
      ring
    unfold curveObjective
    linarith
  have hsq : 0 < τ ^ 2 := by positivity
  linarith

/-! ## Diffuseness -/

/-- Admissible size sequences exist at every density in `[0, 1]`, so the success hypotheses of the
targets are not vacuous. -/
theorem TransformSeq.exists_sizesTendTo (A : TransformSeq) {d : ℝ} (hd : d ∈ Set.Icc (0 : ℝ) 1) :
    ∃ m : ℕ → ℕ, A.SizesTendTo m d := by
  refine ⟨fun j => ⌊d * (A.n j : ℝ)⌋₊, fun j => ?_, ?_⟩
  · exact Nat.floor_le_of_le (mul_le_of_le_one_left (Nat.cast_nonneg _) hd.2)
  · exact (tendsto_nat_floor_mul_div_atTop hd.1).comp
      (tendsto_natCast_atTop_atTop.comp A.n_tendsto)

/-- The `ε` formulation of diffuseness is `γ_n → 0`. -/
theorem TransformSeq.diffuse_iff_tendsto_gamma (A : TransformSeq) :
    A.Diffuse ↔ Tendsto A.gamma atTop (𝓝 0) := by
  have hsqrt : ∀ j, 0 < Real.sqrt (A.n j) := fun j =>
    Real.sqrt_pos.mpr (Nat.cast_pos.mpr (A.n_pos j))
  have hg : ∀ j (ε : ℝ), A.gamma j ≤ ε ↔ ∀ a, |A.rowCorr j a| ≤ ε * Real.sqrt (A.n j) := by
    intro j ε
    unfold TransformSeq.gamma
    rw [div_le_iff₀ (hsqrt j)]
    refine (Finset.sup'_le_iff _ _).trans ?_
    simp
  have hg0 : ∀ j, 0 ≤ A.gamma j := by
    intro j
    refine div_nonneg ?_ (Real.sqrt_nonneg _)
    exact (abs_nonneg (A.rowCorr j ⟨0, A.n_pos j⟩)).trans
      (Finset.le_sup' (fun a => |A.rowCorr j a|) (Finset.mem_univ _))
  have hdist : ∀ j, dist (A.gamma j) 0 = A.gamma j := fun j => by
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (hg0 j)]
  rw [Metric.tendsto_nhds]
  constructor
  · intro h ε hε
    filter_upwards [h (ε / 2) (half_pos hε)] with j hj
    rw [hdist]
    exact lt_of_le_of_lt ((hg j _).mpr hj) (half_lt_self hε)
  · intro h ε hε
    filter_upwards [h ε hε] with j hj
    rw [hdist] at hj
    exact (hg j ε).mp hj.le

/-! ## Checkpoint examples of order one and two -/

/-- Order one, no rows and empty support: the zero signal is uniquely recovered. -/
theorem example_one_zero :
    Success (1 : Matrix (Fin 1) (Fin 1) ℝ) (fun _ => 1) ∅ ∅ := by
  intro a _ y _ hne
  have ht : signedTarget (fun _ : Fin 1 => (1 : ℝ)) a ∅ = 0 := by
    funext i
    simp [signedTarget]
  rw [ht] at hne ⊢
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hne
  have h0 : l1 (0 : Fin 1 → ℝ) = 0 := by simp [l1]
  rw [h0]
  exact Finset.sum_pos' (fun _ _ => abs_nonneg _) ⟨i, Finset.mem_univ _, abs_pos.mpr hi⟩

/-- Order one, no rows and full support: strict failure. -/
theorem example_one_full :
    StrictFailure (1 : Matrix (Fin 1) (Fin 1) ℝ) (fun _ => 1) ∅ Finset.univ := by
  intro a ha
  refine ⟨0, fun b hb => absurd hb (Finset.notMem_empty b), ?_⟩
  have h0 : l1 (0 : Fin 1 → ℝ) = 0 := by simp [l1]
  rw [h0]
  have h1 := ha 0 (Finset.mem_univ _)
  refine Finset.sum_pos' (fun _ _ => abs_nonneg _) ⟨0, Finset.mem_univ _, abs_pos.mpr ?_⟩
  simpa [signedTarget] using h1.ne'

/-- The normalized Hadamard matrix of order two.  Row `0` is the constant row. -/
def H₂ : Matrix (Fin 2) (Fin 2) ℝ :=
  Matrix.of fun a i => (if a = 1 ∧ i = 1 then -1 else 1) / Real.sqrt 2

theorem isOrthogonal_H₂ : IsOrthogonalMatrix H₂ := by
  have h00 : H₂ 0 0 = (Real.sqrt 2)⁻¹ := by simp [H₂]
  have h01 : H₂ 0 1 = (Real.sqrt 2)⁻¹ := by simp [H₂]
  have h10 : H₂ 1 0 = (Real.sqrt 2)⁻¹ := by simp [H₂]
  have h11 : H₂ 1 1 = -(Real.sqrt 2)⁻¹ := by simp [H₂, neg_div]
  have hr : (Real.sqrt 2)⁻¹ * (Real.sqrt 2)⁻¹ = 1 / 2 := by
    rw [← mul_inv, Real.mul_self_sqrt (by norm_num : (0 : ℝ) ≤ 2), one_div]
  generalize (Real.sqrt 2)⁻¹ = r at h00 h01 h10 h11 hr
  change H₂ * H₂.transpose = 1
  ext i j
  rw [Matrix.mul_apply, Fin.sum_univ_two]
  fin_cases i <;> fin_cases j <;> simp [h00, h01, h10, h11] <;> linarith

/-- Measuring only the non-constant row with a positive singleton target is a tie: not unique ... -/
theorem example_two_not_success : ¬ Success H₂ (fun _ => 1) {1} {0} := by
  intro hsucc
  have hσ : IsSignVec (fun _ : Fin 2 => (1 : ℝ)) := fun _ => one_pow 2
  have h10 : H₂ 1 0 = (Real.sqrt 2)⁻¹ := by simp [H₂]
  have h11 : H₂ 1 1 = -(Real.sqrt 2)⁻¹ := by simp [H₂, neg_div]
  have hk : InKernel H₂ {1} (fun _ => -1) := by
    intro b hb
    rw [Finset.mem_singleton] at hb
    subst hb
    change ∑ i, H₂ 1 i * (-1 : ℝ) = 0
    rw [Fin.sum_univ_two, h10, h11]
    ring
  have hne : (fun _ : Fin 2 => (-1 : ℝ)) ≠ 0 := by
    intro h
    have h0 := congrFun h 0
    norm_num at h0
  have hpos := (success_iff hσ).mp hsucc _ hk hne
  have hc : ({0} : Finset (Fin 2))ᶜ = {1} := by decide
  simp [derivD, hc] at hpos

/-- ... and not a strict failure. -/
theorem example_two_not_strictFailure : ¬ StrictFailure H₂ (fun _ => 1) {1} {0} := by
  intro hfail
  have hσ : IsSignVec (fun _ : Fin 2 => (1 : ℝ)) := fun _ => one_pow 2
  have h10 : H₂ 1 0 = (Real.sqrt 2)⁻¹ := by simp [H₂]
  have h11 : H₂ 1 1 = -(Real.sqrt 2)⁻¹ := by simp [H₂, neg_div]
  obtain ⟨h, hk, hD⟩ := (strictFailure_iff hσ).mp hfail
  have h1 : ∑ i, H₂ 1 i * h i = 0 := hk 1 (Finset.mem_singleton_self 1)
  rw [Fin.sum_univ_two, h10, h11] at h1
  have hr : (Real.sqrt 2)⁻¹ ≠ 0 := inv_ne_zero (Real.sqrt_ne_zero'.mpr two_pos)
  have he : h 0 = h 1 := by
    have h2 : (Real.sqrt 2)⁻¹ * (h 0 - h 1) = 0 := by linear_combination h1
    exact sub_eq_zero.mp ((mul_eq_zero.mp h2).resolve_left hr)
  have hc : ({0} : Finset (Fin 2))ᶜ = {1} := by decide
  have hD' : derivD (fun _ => 1) {0} h = h 0 + |h 1| := by simp [derivD, hc]
  rw [hD', he] at hD
  have := neg_abs_le (h 1)
  linarith

/-- With full positive support the same direction strictly improves. -/
theorem example_two_full : StrictFailure H₂ (fun _ => 1) {1} Finset.univ := by
  have hσ : IsSignVec (fun _ : Fin 2 => (1 : ℝ)) := fun _ => one_pow 2
  have h10 : H₂ 1 0 = (Real.sqrt 2)⁻¹ := by simp [H₂]
  have h11 : H₂ 1 1 = -(Real.sqrt 2)⁻¹ := by simp [H₂, neg_div]
  refine (strictFailure_iff hσ).mpr ⟨fun _ => -1, ?_, ?_⟩
  · intro b hb
    rw [Finset.mem_singleton] at hb
    subst hb
    change ∑ i, H₂ 1 i * (-1 : ℝ) = 0
    rw [Fin.sum_univ_two, h10, h11]
    ring
  · simp [derivD]

/-- Measuring every row gives uniqueness. -/
theorem example_two_all_rows (S : Finset (Fin 2)) : Success H₂ (fun _ => 1) Finset.univ S := by
  exact success_of_rows_univ isOrthogonal_H₂ _ S

end SamplingBP

end
