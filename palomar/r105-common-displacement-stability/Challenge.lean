module

public import Mathlib

public section

namespace AsteroidPairs

abbrev PhysicalVec3 := EuclideanSpace ℝ (Fin 3)

noncomputable def physicalNewtonianAcceleration
    (μ : ℝ) (q : PhysicalVec3) : PhysicalVec3 :=
  (-(μ) / ‖q‖ ^ 3) • q

theorem physicalNewtonianAcceleration_translated_commonDisplacement_le
    (μ d : ℝ) (z x₁ x₂ δ : PhysicalVec3) (hμ : 0 ≤ μ) (hd : 0 < d)
    (hclear : ∀ t ∈ Set.Icc (0 : ℝ) 1,
      d ≤ ‖x₁ + t • (x₂ - x₁) - z‖)
    (hclearδ : ∀ t ∈ Set.Icc (0 : ℝ) 1,
      d ≤ ‖x₁ + δ + t • (x₂ - x₁) - z‖) :
    ‖(physicalNewtonianAcceleration μ (x₂ + δ - z) -
        physicalNewtonianAcceleration μ (x₁ + δ - z)) -
      (physicalNewtonianAcceleration μ (x₂ - z) -
        physicalNewtonianAcceleration μ (x₁ - z))‖ ≤
      (6 * μ / d ^ 4) * ‖x₂ - x₁‖ * ‖δ‖ := by
  sorry

end AsteroidPairs
