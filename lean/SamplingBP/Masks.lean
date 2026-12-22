module

public import SamplingBP.Basic

/-!
# The two sampling laws

A law on subsets of `Fin n` is a weight function on `Finset (Fin n)`, and probabilities and expectations
are finite weighted sums.  The row mask and the support mask are independent: the joint law is the product
of the two weights.  No measure on sequences of masks is used.
-/

@[expose] public noncomputable section

namespace SamplingBP

variable {n : ℕ}

/-- Uniform law on the subsets of size `k`.  It is a probability law only when `k ≤ n`
(for `k > n` all weights vanish). -/
def fixedCountWeight (n k : ℕ) (T : Finset (Fin n)) : ℝ :=
  if T.card = k then ((n.choose k : ℕ) : ℝ)⁻¹ else 0

/-- Independent Bernoulli law with rate `p`. -/
def bernoulliWeight (n : ℕ) (p : ℝ) (T : Finset (Fin n)) : ℝ :=
  p ^ T.card * (1 - p) ^ (n - T.card)

open Classical in
/-- Probability of the event `E` under the weight `w`. -/
def prob (w : Finset (Fin n) → ℝ) (E : Finset (Fin n) → Prop) : ℝ :=
  ∑ T, if E T then w T else 0

open Classical in
/-- Probability of the event `E` under the product of the row weight and the support weight. -/
def prob₂ (wR wS : Finset (Fin n) → ℝ)
    (E : Finset (Fin n) → Finset (Fin n) → Prop) : ℝ :=
  ∑ R, ∑ S, if E R S then wR R * wS S else 0

/-- Expectation of `f` under the weight `w`. -/
def expect (w : Finset (Fin n) → ℝ) (f : Finset (Fin n) → ℝ) : ℝ := ∑ T, w T * f T

/-- Variance of `f` under the weight `w`. -/
def variance (w : Finset (Fin n) → ℝ) (f : Finset (Fin n) → ℝ) : ℝ :=
  expect w (fun T => (f T - expect w f) ^ 2)

end SamplingBP

end
