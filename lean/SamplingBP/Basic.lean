module

public import Mathlib

/-!
# Shared imports for the formalization of
"A geometric criterion for universality in Hadamard and cosine sampling".

Every file of the project is a module: it starts with `module`, imports with `public import`, and wraps its
declarations in `@[expose] public section` … `end`, so that statements and definitions are visible to the
importing files and to the axiom report.
-/

@[expose] public section

namespace SamplingBP

/-- Setup check: a trivial statement so the axiom report has an entry. -/
theorem setup_check : (1 : ℝ) + 1 = 2 := by norm_num

end SamplingBP

end
