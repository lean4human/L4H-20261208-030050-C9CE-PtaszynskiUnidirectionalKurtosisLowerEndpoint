import Mathlib

open scoped BigOperators

noncomputable def inverseRatePowerSum {N : ℕ} (j : ℕ) (k : Fin N → ℝ) : ℝ :=
  ∑ i, ((k i)⁻¹) ^ j

noncomputable def windingCurrentKurtosis {N : ℕ} (k : Fin N → ℝ) : ℝ :=
  let R := fun j => inverseRatePowerSum j k
  15 * (R 2) ^ 2 / (R 1) ^ 4 - 20 * R 3 / (R 1) ^ 3
    + 6 * R 4 / ((R 1) ^ 2 * R 2)

noncomputable def kurtosisLowerEndpoint : ℝ := -(1 + Real.sqrt 5) / 10

def wishpool_target_prop : Prop :=
  (∀ (N : ℕ), 2 ≤ N → ∀ k : Fin N → ℝ, (∀ i, 0 < k i) →
    kurtosisLowerEndpoint < windingCurrentKurtosis k) ∧
  IsGLB {s : ℝ | ∃ N : ℕ, 2 ≤ N ∧ ∃ k : Fin N → ℝ,
    (∀ i, 0 < k i) ∧ s = windingCurrentKurtosis k} kurtosisLowerEndpoint
