module

public import SamplingBP.Diagram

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
  sorry

theorem bernoulliWeight_nonneg {p : ℝ} (hp : p ∈ Set.Icc (0 : ℝ) 1) (T : Finset (Fin n)) :
    0 ≤ bernoulliWeight n p T :=
  mul_nonneg (pow_nonneg hp.1 _) (pow_nonneg (sub_nonneg.mpr hp.2) _)

theorem sum_bernoulliWeight (p : ℝ) : ∑ T, bernoulliWeight n p T = 1 := by
  sorry

theorem prob_mem_fixedCount {k : ℕ} (hk : k ≤ n) (a : Fin n) :
    prob (fixedCountWeight n k) (fun T => a ∈ T) = (k : ℝ) / n := by
  sorry

theorem prob_mem_bernoulli (p : ℝ) (a : Fin n) :
    prob (bernoulliWeight n p) (fun T => a ∈ T) = p := by
  sorry

/-- Two-point inclusion probability at a fixed count. -/
theorem prob_mem_mem_fixedCount {k : ℕ} (hn : 2 ≤ n) (hk : k ≤ n) {a b : Fin n} (hab : a ≠ b) :
    prob (fixedCountWeight n k) (fun T => a ∈ T ∧ b ∈ T)
      = (k : ℝ) * ((k : ℝ) - 1) / ((n : ℝ) * ((n : ℝ) - 1)) := by
  sorry

/-- Two-point inclusion probability for Bernoulli sampling. -/
theorem prob_mem_mem_bernoulli (p : ℝ) {a b : Fin n} (hab : a ≠ b) :
    prob (bernoulliWeight n p) (fun T => a ∈ T ∧ b ∈ T) = p ^ 2 := by
  sorry

/-- Chebyshev bound for the size of a Bernoulli set. -/
theorem prob_bernoulli_card_dev_le {p t : ℝ} (hp : p ∈ Set.Icc (0 : ℝ) 1) (ht : 0 < t) :
    prob (bernoulliWeight n p) (fun T => t ≤ |(T.card : ℝ) - n * p|)
      ≤ n * p * (1 - p) / t ^ 2 := by
  sorry

/-! ## The Gaussian input -/

theorem gaussianTail_nonneg (τ : ℝ) : 0 ≤ gaussianTail τ :=
  integral_nonneg fun _ => sq_nonneg _

/-- The integrand of `gaussianTail` is integrable, so the integral is not a default value. -/
theorem integrable_gaussianTail {τ : ℝ} (hτ : 0 ≤ τ) :
    Integrable (fun x : ℝ => (max (|x| - τ) 0) ^ 2) (gaussianReal 0 1) := by
  sorry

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
  sorry

/-- The only property of the curve that the converse uses. -/
theorem Delta_lt_one {ρ : ℝ} (hρ : ρ ∈ Set.Ioo (0 : ℝ) 1) : Delta ρ < 1 := by
  sorry

/-! ## Diffuseness -/

/-- Admissible size sequences exist at every density in `[0, 1]`, so the success hypotheses of the
targets are not vacuous. -/
theorem TransformSeq.exists_sizesTendTo (A : TransformSeq) {d : ℝ} (hd : d ∈ Set.Icc (0 : ℝ) 1) :
    ∃ m : ℕ → ℕ, A.SizesTendTo m d := by
  sorry

/-- The `ε` formulation of diffuseness is `γ_n → 0`. -/
theorem TransformSeq.diffuse_iff_tendsto_gamma (A : TransformSeq) :
    A.Diffuse ↔ Tendsto A.gamma atTop (𝓝 0) := by
  sorry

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
