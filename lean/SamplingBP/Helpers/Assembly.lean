module

public import SamplingBP.Diagram
public import SamplingBP.Helpers.Prob

/-!
# From the finite obstruction to the phase diagram (§7.4)

The sampling facts, the bounds on `Δ` and the finite omitted-row bound enter as hypotheses, so this file
depends only on the definitions.  `SamplingBP/Theorems.lean` supplies them.
-/

@[expose] public section

namespace SamplingBP.Obstruction

open Filter Topology

/-- Success and strict failure are disjoint events. -/
theorem not_strictFailure_of_success {n : ℕ} {H : Matrix (Fin n) (Fin n) ℝ} {σ : Fin n → ℝ}
    {R S : Finset (Fin n)} (hs : Success H σ R S) : ¬ StrictFailure H σ R S := by
  intro hf
  obtain ⟨a, ha⟩ := admissible_nonempty S
  obtain ⟨y, hy, hlt⟩ := hf a ha
  have hne : y ≠ signedTarget σ a S := by
    rintro rfl
    exact lt_irrefl _ hlt
  exact lt_asymm hlt (hs a ha y hy hne)

/-- The finite omitted-row bound, as a property of a sequence. -/
def OmittedRowBound (A : TransformSeq) : Prop :=
  ∀ (j : ℕ) (wR wS : Finset (Fin (A.n j)) → ℝ), (∀ T, 0 ≤ wR T) → (∀ T, 0 ≤ wS T) →
    ∑ T, wR T = 1 → ∑ T, wS T = 1 → ∀ (a : Fin (A.n j)) (c : ℝ), 0 < c →
    c * Real.sqrt (A.n j) ≤ |∑ i, A.H j a i * A.σ j i| →
    1 - prob wR (fun R => a ∈ R)
        - prob wS (fun S => c ^ 2 * (A.n j) ≤ 4 * ((A.n j : ℝ) - S.card))
      ≤ prob₂ wR wS (fun R S => StrictFailure (A.H j) (A.σ j) R S)

/-- A sequence which is not diffuse has a cosine that persists infinitely often. -/
theorem exists_persistent (A : TransformSeq) (hA : ¬ A.Diffuse) :
    ∃ c : ℝ, 0 < c ∧ c ≤ 1 ∧ ∃ᶠ j in atTop, A.HasRowCorr c j := by
  unfold TransformSeq.Diffuse at hA
  obtain ⟨ε, hε⟩ := not_forall.mp hA
  obtain ⟨hε0, hev⟩ := Classical.not_imp.mp hε
  refine ⟨min ε 1, lt_min hε0 one_pos, min_le_right _ _, ?_⟩
  refine (not_eventually.mp hev).mono fun j hj => ?_
  obtain ⟨a, ha⟩ := not_forall.mp hj
  exact ⟨a, le_trans (mul_le_mul_of_nonneg_right (min_le_left _ _) (Real.sqrt_nonneg _))
    (not_le.mp ha).le⟩

/-- The explicit pair is interior and above the curve. -/
theorem bad_pair {c : ℝ} (hc0 : 0 < c) (hc1 : c ≤ 1)
    (hD0 : ∀ ρ ∈ Set.Ioo (0 : ℝ) 1, 0 ≤ Delta ρ) (hD1 : ∀ ρ ∈ Set.Ioo (0 : ℝ) 1, Delta ρ < 1) :
    1 - c ^ 2 / 8 ∈ Set.Ioo (0 : ℝ) 1 ∧ (1 + Delta (1 - c ^ 2 / 8)) / 2 ∈ Set.Ioo (0 : ℝ) 1 ∧
      Delta (1 - c ^ 2 / 8) < (1 + Delta (1 - c ^ 2 / 8)) / 2 := by
  have h2 : 0 < c ^ 2 := pow_pos hc0 2
  have h3 : c ^ 2 ≤ 1 := pow_le_one₀ hc0.le hc1
  have hρ : 1 - c ^ 2 / 8 ∈ Set.Ioo (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
  have h0 := hD0 _ hρ
  have h1 := hD1 _ hρ
  exact ⟨hρ, ⟨by linarith, by linarith⟩, by linarith⟩

/-- The strict failure bound at fixed counts. -/
theorem failure_fixed_eventually (A : TransformSeq) (hbound : OmittedRowBound A)
    (hw0 : ∀ (n k : ℕ) (T : Finset (Fin n)), 0 ≤ fixedCountWeight n k T)
    (hw1 : ∀ n k : ℕ, k ≤ n → ∑ T : Finset (Fin n), fixedCountWeight n k T = 1)
    (hmarg : ∀ (n k : ℕ), k ≤ n → ∀ a : Fin n,
      prob (fixedCountWeight n k) (fun T => a ∈ T) = (k : ℝ) / n)
    {c δ : ℝ} (hc0 : 0 < c) (hδ : δ < 1) (m k : ℕ → ℕ) (hm : A.SizesTendTo m δ)
    (hk : A.SizesTendTo k (1 - c ^ 2 / 8)) :
    ∀ᶠ j in atTop, A.HasRowCorr c j → (1 - δ) / 2 ≤ A.failureProbFixed j (m j) (k j) := by
  have h2 : 0 < c ^ 2 := pow_pos hc0 2
  have hkev := hk.2.eventually_const_lt (show 1 - c ^ 2 / 4 < 1 - c ^ 2 / 8 by linarith)
  have hmev := hm.2.eventually_lt_const (show δ < (1 + δ) / 2 by linarith)
  filter_upwards [hkev, hmev] with j hkj hmj
  rintro ⟨a, ha⟩
  have hn : (0 : ℝ) < A.n j := Nat.cast_pos.mpr (A.n_pos j)
  have hkj' : (1 - c ^ 2 / 4) * A.n j < k j := (lt_div_iff₀ hn).mp hkj
  have hb : prob (fixedCountWeight (A.n j) (k j))
      (fun S => c ^ 2 * (A.n j) ≤ 4 * ((A.n j : ℝ) - S.card)) = 0 := by
    classical
    unfold prob
    refine Finset.sum_eq_zero fun T _ => ?_
    split_ifs with h
    · unfold fixedCountWeight
      refine ite_eq_right fun hT => ?_
      change c ^ 2 * (A.n j) ≤ 4 * ((A.n j : ℝ) - T.card) at h
      rw [hT] at h
      linarith
    · rfl
  have h := hbound j _ _ (hw0 _ (m j)) (hw0 _ (k j)) (hw1 _ _ (hm.1 j)) (hw1 _ _ (hk.1 j))
    a c hc0 ha
  rw [hb, hmarg _ _ (hm.1 j) a] at h
  unfold TransformSeq.failureProbFixed
  linarith

/-- The strict failure bound for Bernoulli sampling. -/
theorem failure_bernoulli_eventually (A : TransformSeq) (hbound : OmittedRowBound A)
    (hw0 : ∀ (n : ℕ) (p : ℝ), p ∈ Set.Icc (0 : ℝ) 1 → ∀ T : Finset (Fin n),
      0 ≤ bernoulliWeight n p T)
    (hw1 : ∀ (n : ℕ) (p : ℝ), ∑ T : Finset (Fin n), bernoulliWeight n p T = 1)
    (hmarg : ∀ (n : ℕ) (p : ℝ) (a : Fin n), prob (bernoulliWeight n p) (fun T => a ∈ T) = p)
    (hcheb : ∀ (n : ℕ) (p t : ℝ), p ∈ Set.Icc (0 : ℝ) 1 → 0 < t →
      prob (bernoulliWeight n p) (fun T => t ≤ |(T.card : ℝ) - n * p|) ≤ n * p * (1 - p) / t ^ 2)
    {c δ : ℝ} (hc0 : 0 < c) (hδ : δ < 1) (p q : ℕ → ℝ) (hp : RatesTendTo p δ)
    (hq : RatesTendTo q (1 - c ^ 2 / 8)) :
    ∀ᶠ j in atTop, A.HasRowCorr c j → (1 - δ) / 2 ≤ A.failureProbBernoulli j (p j) (q j) := by
  have h2 : 0 < c ^ 2 := pow_pos hc0 2
  have hqev := hq.2.eventually_const_lt (show 1 - c ^ 2 / 6 < 1 - c ^ 2 / 8 by linarith)
  have hpev := hp.2.eventually_lt_const (show δ < δ + (1 - δ) / 4 by linarith)
  have hlim : Tendsto (fun j => 144 / (c ^ 2) ^ 2 / (A.n j : ℝ)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop (tendsto_natCast_atTop_atTop.comp A.n_tendsto)
  have hbev := hlim.eventually_lt_const (show (0 : ℝ) < (1 - δ) / 4 by linarith)
  filter_upwards [hqev, hpev, hbev] with j hqj hpj hbj
  rintro ⟨a, ha⟩
  have hn : (0 : ℝ) < A.n j := Nat.cast_pos.mpr (A.n_pos j)
  have hqI := hq.1 j
  have ht : 0 < (A.n j : ℝ) * c ^ 2 / 12 := by positivity
  have hb : prob (bernoulliWeight (A.n j) (q j))
      (fun S => c ^ 2 * (A.n j) ≤ 4 * ((A.n j : ℝ) - S.card))
      ≤ 144 / (c ^ 2) ^ 2 / (A.n j : ℝ) := by
    refine le_trans (prob_mono (hw0 _ _ hqI)
      (F := fun T => (A.n j : ℝ) * c ^ 2 / 12 ≤ |(T.card : ℝ) - (A.n j) * q j|)
      fun T hT => ?_) (le_trans (hcheb _ _ _ hqI ht) ?_)
    · have h1 : (A.n j : ℝ) * (1 - q j) ≤ (A.n j) * (c ^ 2 / 6) :=
        mul_le_mul_of_nonneg_left (by linarith) hn.le
      change c ^ 2 * (A.n j) ≤ 4 * ((A.n j : ℝ) - T.card) at hT
      change (A.n j : ℝ) * c ^ 2 / 12 ≤ |(T.card : ℝ) - (A.n j) * q j|
      rw [abs_sub_comm]
      refine le_trans ?_ (le_abs_self _)
      linarith
    · have hqq : q j * (1 - q j) ≤ 1 := by
        nlinarith [hqI.1, hqI.2]
      have h1 : (A.n j : ℝ) * q j * (1 - q j) ≤ A.n j := by
        rw [mul_assoc]
        exact mul_le_of_le_one_right hn.le hqq
      refine le_trans (div_le_div_of_nonneg_right h1 (sq_nonneg _)) (le_of_eq ?_)
      have hc' : c ≠ 0 := hc0.ne'
      have hn' : (A.n j : ℝ) ≠ 0 := hn.ne'
      field_simp
      ring
  have h := hbound j _ _ (hw0 _ _ (hp.1 j)) (hw0 _ _ hqI) (hw1 _ _) (hw1 _ _) a c hc0 ha
  rw [hmarg] at h
  unfold TransformSeq.failureProbBernoulli
  linarith

/-- Success tending to one is incompatible with strict failure bounded below infinitely often. -/
theorem false_of_tendsto_one {s f : ℕ → ℝ} {C : ℕ → Prop} {η : ℝ} (hη : 0 < η)
    (hs : Tendsto s atTop (𝓝 1)) (hfreq : ∃ᶠ j in atTop, C j)
    (hf : ∀ᶠ j in atTop, C j → η ≤ f j) (hsum : ∀ j, s j + f j ≤ 1) : False := by
  have hsev := hs.eventually_const_lt (show 1 - η < 1 by linarith)
  obtain ⟨j, hC, hfj, hsj⟩ := (hfreq.and_eventually (hf.and hsev)).exists
  have := hfj hC
  have := hsum j
  linarith

end SamplingBP.Obstruction

end
