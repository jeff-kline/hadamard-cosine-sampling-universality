module

public import SamplingBP.L4.Statements
public import SamplingBP.L4.Chain

/-!
# The conditional theorems

Success above the curve from three inputs, and strict failure below it from one, for Bernoulli sampling
at constant rates.
-/

@[expose] public noncomputable section

namespace SamplingBP

open Filter Topology L4

/-- Success above the curve, assuming the witness, the spectral gap and quantified repair. -/
theorem sufficiency_of_inputs (A : TransformSeq) (hW : A.WitnessAbove) (hG : A.GapInput)
    (hR : A.RepairInput) : A.BernoulliSucceedsAboveCurve := by
  intro ρ δ hρ hδ hΔ
  have hρI : ρ ∈ Set.Icc (0 : ℝ) 1 := ⟨hρ.1.le, hρ.2.le⟩
  obtain ⟨τ, hτ, hWτ⟩ := hW ρ hρ
  -- the base rate, strictly between the curve and the target rate
  obtain ⟨lam, hlamΔ, hlamδ⟩ := exists_between hΔ
  have hρlam : ρ < lam := (Delta_ge hρI).trans_lt hlamΔ
  have hlam0 : 0 < lam := hρ.1.trans hρlam
  have hlam1 : lam < 1 := hlamδ.trans hδ.2
  have h1lam : 0 < 1 - lam := sub_pos.mpr hlam1
  obtain ⟨B, hτB, hWB⟩ := hWτ lam ⟨hlamΔ, hlam1⟩
  have hB : 0 < B := hτ.trans hτB
  obtain ⟨c, hc, hGc⟩ := hG ρ lam hρ.1 hρlam hlam1
  -- the reserve rate and the padding rate
  set β : ℝ := (δ - lam) / (2 * (1 - lam)) with hβdef
  have hβ0 : 0 < β := div_pos (sub_pos.mpr hlamδ) (mul_pos two_pos h1lam)
  have hβ1 : β < 1 := by
    rw [hβdef, div_lt_one (mul_pos two_pos h1lam)]
    linarith [hδ.2]
  have hb : 1 - (1 - lam) * (1 - β) = (lam + δ) / 2 := by
    have h1 : (1 - lam) * β = (δ - lam) / 2 := by
      rw [hβdef]
      have h2 : (1 - lam) ≠ 0 := h1lam.ne'
      field_simp
    linear_combination h1
  have h1b : 0 < 1 - (lam + δ) / 2 := by linarith [hδ.2]
  set q : ℝ := 1 - (1 - δ) / (1 - (lam + δ) / 2) with hqdef
  have hq : q ∈ Set.Icc (0 : ℝ) 1 := by
    have h1 : (1 - δ) / (1 - (lam + δ) / 2) ≤ 1 := by
      rw [div_le_one h1b]
      linarith
    have h2 : 0 ≤ (1 - δ) / (1 - (lam + δ) / 2) := div_nonneg (sub_nonneg.mpr hδ.2.le) h1b.le
    rw [hqdef]
    exact ⟨by linarith, by linarith⟩
  have hrate : 1 - (1 - (1 - (1 - lam) * (1 - β))) * (1 - q) = δ := by
    have h1 : (1 - (lam + δ) / 2) * (1 - q) = 1 - δ := by
      rw [hqdef, sub_sub_cancel, mul_div_cancel₀ _ h1b.ne']
    rw [hb, h1, sub_sub_cancel]
  -- the repair tolerance
  set t : ℝ := (B - τ) / 2 with htdef
  have ht : 0 < t := half_pos (sub_pos.mpr hτB)
  have hmargin : 0 < 1 - (τ + t) / B := by
    rw [sub_pos, div_lt_one hB, htdef]
    linarith
  have hlamI : lam ∈ Set.Icc (0 : ℝ) 1 := ⟨hlam0.le, hlam1.le⟩
  have hβI : β ∈ Set.Icc (0 : ℝ) 1 := ⟨hβ0.le, hβ1.le⟩
  have hδI : δ ∈ Set.Icc (0 : ℝ) 1 := ⟨hδ.1.le, hδ.2.le⟩
  refine tendsto_one_of_eventually (fun j => ?_) (fun ε hε hε1 => ?_)
  · exact prob₂_le_one (bernoulliWeight_nonneg hδI) (bernoulliWeight_nonneg hρI)
      (sum_bernoulliWeight _) (sum_bernoulliWeight _) _
  obtain ⟨v₀, hv₀, hRv⟩ := hR ρ lam β hρ.1 hρlam hlam1 ⟨hβ0, hβ1⟩ t ht ε hε
  have hK : 0 < 1 + Real.sqrt (1 / c) := add_pos_of_pos_of_nonneg one_pos (Real.sqrt_nonneg _)
  set η : ℝ := Real.sqrt v₀ / (1 + Real.sqrt (1 / c)) with hηdef
  have hη : 0 < η := div_pos (Real.sqrt_pos.mpr hv₀) hK
  have hKη : (1 + Real.sqrt (1 / c)) ^ 2 * η ^ 2 = v₀ := by
    rw [← mul_pow, hηdef, mul_div_cancel₀ _ hK.ne', Real.sq_sqrt hv₀.le]
  filter_upwards [hWB η hη ε hε, hGc ε hε, hRv] with j h1 h2 h3
  have hw0 := bernoulliWeight_nonneg (n := A.n j) hlamI
  have hs0 := bernoulliWeight_nonneg (n := A.n j) hρI
  have hw1 := sum_bernoulliWeight (n := A.n j) lam
  have hs1 := sum_bernoulliWeight (n := A.n j) ρ
  have h12 := prob₂_and hw0 hs0 hw1 hs1
    (fun R₀ S => ∃ w ∈ rowSpan (A.H j) R₀, ApproxShape (A.σ j) S B τ η w)
    (fun R₀ S => GapOn (A.H j) R₀ S c)
  have h123 := prob₂_and hw0 hs0 hw1 hs1
    (fun R₀ S => (∃ w ∈ rowSpan (A.H j) R₀, ApproxShape (A.σ j) S B τ η w) ∧
      GapOn (A.H j) R₀ S c)
    (fun R₀ S => RepairGood (A.H j) R₀ S β v₀ t ε)
  -- on the intersection of the three events most reserves give success
  have hgood : ∀ R₀ S : Finset (Fin (A.n j)),
      ((∃ w ∈ rowSpan (A.H j) R₀, ApproxShape (A.σ j) S B τ η w) ∧ GapOn (A.H j) R₀ S c) ∧
        RepairGood (A.H j) R₀ S β v₀ t ε →
      1 - ε ≤ prob (bernoulliWeight (A.n j) β)
        (fun Rr => Success (A.H j) (A.σ j) (R₀ ∪ Rr) S) := by
    rintro R₀ S ⟨⟨⟨w, hw, hshape⟩, hgap⟩, hrep⟩
    obtain ⟨g, w', hw', hw'S, hrS, hrn, hcert⟩ :=
      conversion (t := t) hB (one_div_nonneg.mpr hc.le)
        (exists_interp_of_gap (A.orth j) hc hgap) hw hshape
    have hr : ∑ i, (g i - w' i) ^ 2 ≤ (A.n j : ℝ) * v₀ := by
      rwa [hKη, mul_comm] at hrn
    refine (hrep (fun i => g i - w' i) hrS hr).trans
      (Obstruction.prob_mono (bernoulliWeight_nonneg hβI) fun Rr hu => ?_)
    obtain ⟨u, hu, huS, hut⟩ := hu
    exact success_of_cert (A.sign j) hmargin
      (hcert (R₀ ∪ Rr) Finset.subset_union_left u hu huS hut)
      (injective_of_gap (A.orth j) hc (gapOn_mono Finset.subset_union_left hgap))
  have hsum := mul_prob₂_le_sum hw0 hs0
    (f := fun R₀ S => prob (bernoulliWeight (A.n j) β)
      (fun Rr => Success (A.H j) (A.σ j) (R₀ ∪ Rr) S))
    (fun R₀ S => by
      classical
      refine Finset.sum_nonneg fun T _ => ?_
      split_ifs
      exacts [bernoulliWeight_nonneg hβI T, le_rfl])
    hgood
  have hpad := sum_reserve_le_prob₂ (H := A.H j) (σ := A.σ j) hlamI hβI hq hρI
  rw [hrate] at hpad
  have h3ε := mul_le_mul_of_nonneg_left
    (show 1 - 3 * ε ≤ prob₂ (bernoulliWeight (A.n j) lam) (bernoulliWeight (A.n j) ρ)
      (fun R₀ S => ((∃ w ∈ rowSpan (A.H j) R₀, ApproxShape (A.σ j) S B τ η w) ∧
        GapOn (A.H j) R₀ S c) ∧ RepairGood (A.H j) R₀ S β v₀ t ε) by linarith)
    (sub_nonneg.mpr hε1.le)
  change 1 - 4 * ε ≤ prob₂ (bernoulliWeight (A.n j) δ) (bernoulliWeight (A.n j) ρ)
    (fun R S => Success (A.H j) (A.σ j) R S)
  nlinarith [sq_nonneg ε]

/-- Strict failure below the curve, assuming the kernel witness alone. This is a thin wrapper:
`strictFailure_of_kernel_witness` (with `η = κ / 2`) applied to the input `WitnessBelow`, which
carries all of the analytic content. -/
theorem failure_below_of_input (A : TransformSeq) (hW : A.WitnessBelow) :
    ∀ ρ δ : ℝ, ρ ∈ Set.Ioo (0 : ℝ) 1 → δ ∈ Set.Ioo (0 : ℝ) 1 → δ < Delta ρ →
      Tendsto (fun j => A.failureProbBernoulli j δ ρ) atTop (𝓝 1) := by
  intro ρ δ hρ hδ hΔ
  have hρI : ρ ∈ Set.Icc (0 : ℝ) 1 := ⟨hρ.1.le, hρ.2.le⟩
  have hδI : δ ∈ Set.Icc (0 : ℝ) 1 := ⟨hδ.1.le, hδ.2.le⟩
  obtain ⟨κ, hκ, hWκ⟩ := hW ρ hρ δ ⟨hδ.1, hΔ⟩
  refine tendsto_one_of_eventually (fun j => ?_) (fun ε hε _ => ?_)
  · exact prob₂_le_one (bernoulliWeight_nonneg hδI) (bernoulliWeight_nonneg hρI)
      (sum_bernoulliWeight _) (sum_bernoulliWeight _) _
  filter_upwards [hWκ (κ / 2) (half_pos hκ) ε hε] with j hj
  have h1 : 1 - 4 * ε ≤ 1 - ε := by linarith
  refine h1.trans (hj.trans (prob₂_mono (bernoulliWeight_nonneg hδI) (bernoulliWeight_nonneg hρI)
    fun R S hRS => ?_))
  obtain ⟨h, hh, g, hg, hd⟩ := hRS
  exact strictFailure_of_kernel_witness (A.n_pos j) (A.sign j) (A.orth j) hh hg hd
    (half_pos hκ).le (half_lt_self hκ)

end SamplingBP

end
