module

public import Mathlib

public section

namespace AsteroidPairs

/-- Real Euclidean three-dimensional space, with the physical Euclidean norm. -/
abbrev PhysicalVec3 := EuclideanSpace ℝ (Fin 3)

/-- Exact point-source acceleration at a source-relative position. The theorem
uses this field only on configurations with positive source clearance. -/
noncomputable def physicalNewtonianAcceleration
    (μ : ℝ) (q : PhysicalVec3) : PhysicalVec3 :=
  (-(μ) / ‖q‖ ^ 3) • q

/-- The coefficient six bounds the change in differential acceleration under
common displacement, assuming clearance on both pair segments. Every smaller
real coefficient fails when the source parameter is positive. -/
theorem physicalNewtonianAcceleration_translated_commonDisplacement_optimal
    (μ d : ℝ) (z : PhysicalVec3) (hμ : 0 ≤ μ) (hd : 0 < d) :
    (∀ x₁ x₂ δ : PhysicalVec3,
      (∀ t ∈ Set.Icc (0 : ℝ) 1, d ≤ ‖x₁ + t • (x₂ - x₁) - z‖) →
      (∀ t ∈ Set.Icc (0 : ℝ) 1, d ≤ ‖x₁ + δ + t • (x₂ - x₁) - z‖) →
      ‖(physicalNewtonianAcceleration μ (x₂ + δ - z) -
          physicalNewtonianAcceleration μ (x₁ + δ - z)) -
        (physicalNewtonianAcceleration μ (x₂ - z) -
          physicalNewtonianAcceleration μ (x₁ - z))‖ ≤
        (6 * μ / d ^ 4) * ‖x₂ - x₁‖ * ‖δ‖) ∧
    (0 < μ → ∀ C : ℝ, C < 6 →
      ∃ x₁ x₂ δ : PhysicalVec3, x₁ ≠ x₂ ∧ δ ≠ 0 ∧
        (∀ t ∈ Set.Icc (0 : ℝ) 1, d ≤ ‖x₁ + t • (x₂ - x₁) - z‖) ∧
        (∀ t ∈ Set.Icc (0 : ℝ) 1, d ≤ ‖x₁ + δ + t • (x₂ - x₁) - z‖) ∧
        (C * μ / d ^ 4) * ‖x₂ - x₁‖ * ‖δ‖ <
          ‖(physicalNewtonianAcceleration μ (x₂ + δ - z) -
              physicalNewtonianAcceleration μ (x₁ + δ - z)) -
            (physicalNewtonianAcceleration μ (x₂ - z) -
              physicalNewtonianAcceleration μ (x₁ - z))‖) := by
  sorry

end AsteroidPairs
