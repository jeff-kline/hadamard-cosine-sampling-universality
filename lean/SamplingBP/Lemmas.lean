module

public import SamplingBP.Diagram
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
  sorry

/-- For a sufficiently small positive step the norm difference is exactly linear. -/
theorem exists_step_l1_eq {σ a : Fin n → ℝ} {S : Finset (Fin n)} (hσ : IsSignVec σ)
    (ha : Admissible a S) (h : Fin n → ℝ) :
    ∃ s₀ : ℝ, 0 < s₀ ∧ ∀ s ∈ Set.Icc 0 s₀,
      l1 (signedTarget σ a S + s • h) = l1 (signedTarget σ a S) + s * derivD σ S h := by
  sorry

/-- Uniqueness is strict positivity of the derivative on all nonzero kernel directions. -/
theorem uniqueMin_signedTarget_iff {H : Matrix (Fin n) (Fin n) ℝ} {R S : Finset (Fin n)}
    {σ a : Fin n → ℝ} (hσ : IsSignVec σ) (ha : Admissible a S) :
    UniqueMin H R (signedTarget σ a S) ↔ ∀ h, InKernel H R h → h ≠ 0 → 0 < derivD σ S h := by
  sorry

/-- Strict improvement is a kernel direction of negative derivative. -/
theorem strictlyBeaten_signedTarget_iff {H : Matrix (Fin n) (Fin n) ℝ} {R S : Finset (Fin n)}
    {σ a : Fin n → ℝ} (hσ : IsSignVec σ) (ha : Admissible a S) :
    StrictlyBeaten H R (signedTarget σ a S) ↔ ∃ h, InKernel H R h ∧ derivD σ S h < 0 := by
  sorry

/-- Success does not depend on the magnitudes. -/
theorem success_iff {H : Matrix (Fin n) (Fin n) ℝ} {R S : Finset (Fin n)} {σ : Fin n → ℝ}
    (hσ : IsSignVec σ) :
    Success H σ R S ↔ ∀ h, InKernel H R h → h ≠ 0 → 0 < derivD σ S h := by
  sorry

/-- Strict failure does not depend on the magnitudes. -/
theorem strictFailure_iff {H : Matrix (Fin n) (Fin n) ℝ} {R S : Finset (Fin n)} {σ : Fin n → ℝ}
    (hσ : IsSignVec σ) :
    StrictFailure H σ R S ↔ ∃ h, InKernel H R h ∧ derivD σ S h < 0 := by
  sorry

/-- Measuring every row of an orthogonal matrix always gives unique recovery. -/
theorem success_of_rows_univ {H : Matrix (Fin n) (Fin n) ℝ} (hH : IsOrthogonalMatrix H)
    (σ : Fin n → ℝ) (S : Finset (Fin n)) : Success H σ Finset.univ S := by
  sorry

/-! ## The omitted row (§7.4) -/

/-- A multiple of an omitted row is a kernel direction. -/
theorem inKernel_smul_row {H : Matrix (Fin n) (Fin n) ℝ} (hH : IsOrthogonalMatrix H)
    {R : Finset (Fin n)} {a : Fin n} (haR : a ∉ R) (t : ℝ) : InKernel H R (t • H a) := by
  sorry

/-- The bound `D(-u) ≤ -c √n + 2 √(n - |S|)`, where `u = s · (row a)` is the oriented row. -/
theorem derivD_neg_row_le {H : Matrix (Fin n) (Fin n) ℝ} (hH : IsOrthogonalMatrix H)
    {σ : Fin n → ℝ} (hσ : IsSignVec σ) (S : Finset (Fin n)) (a : Fin n) {s c : ℝ}
    (hs : s ^ 2 = 1) (hcorr : c * Real.sqrt n ≤ s * ∑ i, H a i * σ i) :
    derivD σ S (-(s • H a)) ≤ -c * Real.sqrt n + 2 * Real.sqrt ((n : ℝ) - S.card) := by
  sorry

/-- An omitted row aligned with the signs gives strict failure on every large support. -/
theorem strictFailure_of_omitted_row {H : Matrix (Fin n) (Fin n) ℝ} (hH : IsOrthogonalMatrix H)
    {σ : Fin n → ℝ} (hσ : IsSignVec σ) {R S : Finset (Fin n)} {a : Fin n} (haR : a ∉ R) {c : ℝ}
    (hc : 0 < c) (hcorr : c * Real.sqrt n ≤ |∑ i, H a i * σ i|)
    (hS : 4 * ((n : ℝ) - S.card) < c ^ 2 * n) : StrictFailure H σ R S := by
  sorry

/-- In the equality case uniqueness is still precluded. -/
theorem not_success_of_omitted_row {H : Matrix (Fin n) (Fin n) ℝ} (hH : IsOrthogonalMatrix H)
    {σ : Fin n → ℝ} (hσ : IsSignVec σ) {R S : Finset (Fin n)} {a : Fin n} (haR : a ∉ R) {c : ℝ}
    (hc : 0 < c) (hcorr : c * Real.sqrt n ≤ |∑ i, H a i * σ i|)
    (hS : 4 * ((n : ℝ) - S.card) ≤ c ^ 2 * n) : ¬ Success H σ R S := by
  sorry

/-- Union bound: strict failure has probability at least `1 - q - b`, where `q` is the inclusion
probability of the aligned row and `b` the probability of a small support. -/
theorem one_sub_le_prob_strictFailure {H : Matrix (Fin n) (Fin n) ℝ} (hH : IsOrthogonalMatrix H)
    {σ : Fin n → ℝ} (hσ : IsSignVec σ) {wR wS : Finset (Fin n) → ℝ} (hR0 : ∀ T, 0 ≤ wR T)
    (hS0 : ∀ T, 0 ≤ wS T) (hR1 : ∑ T, wR T = 1) (hS1 : ∑ T, wS T = 1) (a : Fin n) {c : ℝ}
    (hc : 0 < c) (hcorr : c * Real.sqrt n ≤ |∑ i, H a i * σ i|) :
    1 - prob wR (fun R => a ∈ R) - prob wS (fun S => c ^ 2 * n ≤ 4 * ((n : ℝ) - S.card))
      ≤ prob₂ wR wS (fun R S => StrictFailure H σ R S) := by
  sorry

/-- Union bound for unique recovery. -/
theorem prob_success_le {H : Matrix (Fin n) (Fin n) ℝ} (hH : IsOrthogonalMatrix H)
    {σ : Fin n → ℝ} (hσ : IsSignVec σ) {wR wS : Finset (Fin n) → ℝ} (hR0 : ∀ T, 0 ≤ wR T)
    (hS0 : ∀ T, 0 ≤ wS T) (hR1 : ∑ T, wR T = 1) (hS1 : ∑ T, wS T = 1) (a : Fin n) {c : ℝ}
    (hc : 0 < c) (hcorr : c * Real.sqrt n ≤ |∑ i, H a i * σ i|) :
    prob₂ wR wS (fun R S => Success H σ R S)
      ≤ prob wR (fun R => a ∈ R) + prob wS (fun S => c ^ 2 * n ≤ 4 * ((n : ℝ) - S.card)) := by
  sorry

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
  sorry

/-- Order one, no rows and full support: strict failure. -/
theorem example_one_full :
    StrictFailure (1 : Matrix (Fin 1) (Fin 1) ℝ) (fun _ => 1) ∅ Finset.univ := by
  sorry

/-- The normalized Hadamard matrix of order two.  Row `0` is the constant row. -/
def H₂ : Matrix (Fin 2) (Fin 2) ℝ :=
  Matrix.of fun a i => (if a = 1 ∧ i = 1 then -1 else 1) / Real.sqrt 2

theorem isOrthogonal_H₂ : IsOrthogonalMatrix H₂ := by
  sorry

/-- Measuring only the non-constant row with a positive singleton target is a tie: not unique ... -/
theorem example_two_not_success : ¬ Success H₂ (fun _ => 1) {1} {0} := by
  sorry

/-- ... and not a strict failure. -/
theorem example_two_not_strictFailure : ¬ StrictFailure H₂ (fun _ => 1) {1} {0} := by
  sorry

/-- With full positive support the same direction strictly improves. -/
theorem example_two_full : StrictFailure H₂ (fun _ => 1) {1} Finset.univ := by
  sorry

/-- Measuring every row gives uniqueness. -/
theorem example_two_all_rows (S : Finset (Fin 2)) : Success H₂ (fun _ => 1) Finset.univ S := by
  sorry

end SamplingBP

end
