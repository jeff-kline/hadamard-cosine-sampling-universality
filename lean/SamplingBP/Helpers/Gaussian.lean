module

public import SamplingBP.Curve

/-!
# Moments of the standard normal law used by the Gaussian curve
-/

@[expose] public section

namespace SamplingBP

open MeasureTheory ProbabilityTheory

theorem integrable_abs_stdGaussian : Integrable (fun x : ℝ => |x|) (gaussianReal 0 1) :=
  (memLp_one_iff_integrable.mp (memLp_id_gaussianReal' 1 (by simp))).abs

theorem integrable_sq_stdGaussian : Integrable (fun x : ℝ => x ^ 2) (gaussianReal 0 1) :=
  (memLp_id_gaussianReal' 2 (by simp)).integrable_sq

theorem integral_sq_stdGaussian : ∫ x : ℝ, x ^ 2 ∂(gaussianReal 0 1) = 1 := by
  have h := variance_of_integral_eq_zero (X := fun x : ℝ => x) (μ := gaussianReal 0 1)
    measurable_id'.aemeasurable integral_id_gaussianReal
  rw [variance_fun_id_gaussianReal] at h
  simpa using h.symm

theorem integral_abs_stdGaussian_pos : 0 < ∫ x : ℝ, |x| ∂(gaussianReal 0 1) := by
  refine lt_of_le_of_ne (integral_nonneg fun x => abs_nonneg x) fun h => ?_
  have h0 := (integral_eq_zero_iff_of_nonneg (fun x : ℝ => abs_nonneg x)
    integrable_abs_stdGaussian).mp h.symm
  have h2 : ∫ x : ℝ, x ^ 2 ∂(gaussianReal 0 1) = 0 := by
    refine integral_eq_zero_of_ae ?_
    filter_upwards [h0] with x hx
    have hx0 : x = 0 := abs_eq_zero.mp hx
    simp [hx0]
  rw [integral_sq_stdGaussian] at h2
  exact one_ne_zero h2

theorem integral_abs_sub_sq_stdGaussian (τ : ℝ) :
    Integrable (fun x : ℝ => (|x| - τ) ^ 2) (gaussianReal 0 1) ∧
      ∫ x : ℝ, (|x| - τ) ^ 2 ∂(gaussianReal 0 1)
        = 1 - 2 * τ * (∫ x : ℝ, |x| ∂(gaussianReal 0 1)) + τ ^ 2 := by
  have h : (fun x : ℝ => (|x| - τ) ^ 2) = fun x : ℝ => x ^ 2 - 2 * τ * |x| + τ ^ 2 := by
    funext x
    rw [← sq_abs x]
    ring
  have h1 : Integrable (fun x : ℝ => x ^ 2 - 2 * τ * |x|) (gaussianReal 0 1) :=
    integrable_sq_stdGaussian.sub (integrable_abs_stdGaussian.const_mul _)
  rw [h]
  refine ⟨h1.add (integrable_const _), ?_⟩
  rw [integral_add h1 (integrable_const _),
    integral_sub integrable_sq_stdGaussian (integrable_abs_stdGaussian.const_mul _),
    integral_const_mul, integral_sq_stdGaussian]
  simp

end SamplingBP

end
