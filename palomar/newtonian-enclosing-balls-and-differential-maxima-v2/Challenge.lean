module

public import Mathlib

public section

open scoped InnerProductSpace

namespace AsteroidPairs

abbrev PhysicalVec3 := EuclideanSpace ℝ (Fin 3)

noncomputable def physicalNewtonianAcceleration
    (μ : ℝ) (q : PhysicalVec3) : PhysicalVec3 :=
  (-(μ) / ‖q‖ ^ 3) • q

-- Mirror the imported-definition reducer-height boundary of the physical field.
-- This changes only reducer metadata for subsequent definitions.
open Lean in
run_cmd do
  modifyEnv fun env =>
    Lean.setDefHeightOverride env `AsteroidPairs.physicalNewtonianAcceleration 0

noncomputable def newtonianAccelerationBallCenter
    (μ ε : ℝ) (x : PhysicalVec3) : PhysicalVec3 :=
  (-(μ * (‖x‖ ^ 2 + ε ^ 2) /
    (‖x‖ * (‖x‖ ^ 2 - ε ^ 2) ^ 2))) • x

noncomputable def newtonianAccelerationBallRadius
    (μ ε : ℝ) (x : PhysicalVec3) : ℝ :=
  (Nat.cast (2 : ℕ) : ℝ) * μ * ‖x‖ * ε / (‖x‖ ^ 2 - ε ^ 2) ^ 2

noncomputable def newtonianAccelerationErrorBallShift
    (μ r ε : ℝ) : ℝ :=
  μ * ε ^ 2 * ((Nat.cast (3 : ℕ) : ℝ) * r ^ 2 - ε ^ 2) /
    (r ^ 2 * (r ^ 2 - ε ^ 2) ^ 2)

noncomputable def physicalIndependentDifferentialAccelerationError
    (μ : ℝ) (x₁ x₂ y₁ y₂ : PhysicalVec3) : PhysicalVec3 :=
  (physicalNewtonianAcceleration μ y₂ - physicalNewtonianAcceleration μ x₂) -
    (physicalNewtonianAcceleration μ y₁ - physicalNewtonianAcceleration μ x₁)

noncomputable def newtonianDifferentialErrorUpper
    (μ r₁ r₂ ε₁ ε₂ : ℝ) (n₁ n₂ : PhysicalVec3) : ℝ :=
  newtonianAccelerationBallRadius μ ε₁ (r₁ • n₁) +
    newtonianAccelerationBallRadius μ ε₂ (r₂ • n₂) +
    ‖newtonianAccelerationErrorBallShift μ r₁ ε₁ • n₁ -
      newtonianAccelerationErrorBallShift μ r₂ ε₂ • n₂‖

noncomputable def radialContactLower
    (ρ₁ ρ₂ b₁ b₂ : ℝ) (n₁ n₂ : PhysicalVec3) : ℝ :=
  max (max ‖(ρ₁ + b₁) • n₁ - (ρ₂ + b₂) • n₂‖
           ‖(ρ₁ + b₁) • n₁ + (ρ₂ - b₂) • n₂‖)
      (max ‖(ρ₁ - b₁) • n₁ + (ρ₂ + b₂) • n₂‖
           ‖(ρ₂ - b₂) • n₂ - (ρ₁ - b₁) • n₁‖)

noncomputable def newtonianDifferentialErrorLower
    (μ r₁ r₂ ε₁ ε₂ : ℝ) (n₁ n₂ : PhysicalVec3) : ℝ :=
  radialContactLower
    (newtonianAccelerationBallRadius μ ε₁ (r₁ • n₁))
    (newtonianAccelerationBallRadius μ ε₂ (r₂ • n₂))
    (newtonianAccelerationErrorBallShift μ r₁ ε₁)
    (newtonianAccelerationErrorBallShift μ r₂ ε₂) n₁ n₂

theorem physicalNewtonianAccelerationBall_sharp
    (μ r ε : ℝ) (n : PhysicalVec3)
    (hμ : 0 ≤ μ) (hε : 0 ≤ ε) (her : ε < r) (hn : ‖n‖ = 1) :
    let x := r • n
    let C := newtonianAccelerationBallCenter μ ε x
    let ρ := newtonianAccelerationBallRadius μ ε x
    (∀ y : PhysicalVec3, ‖y - x‖ ≤ ε →
      ‖physicalNewtonianAcceleration μ y - C‖ ≤ ρ) ∧
    (∀ Z : PhysicalVec3, ∀ s : ℝ,
      (∀ y : PhysicalVec3, ‖y - x‖ ≤ ε →
        ‖physicalNewtonianAcceleration μ y - Z‖ ≤ s) →
      ρ ^ 2 + ‖C - Z‖ ^ 2 ≤ s ^ 2 ∧ ρ ≤ s ∧ (s = ρ → Z = C)) ∧
    (∀ y z : PhysicalVec3, ‖y - x‖ ≤ ε → ‖z - x‖ ≤ ε →
      ‖physicalNewtonianAcceleration μ y -
        physicalNewtonianAcceleration μ z‖ ≤ 2 * ρ) ∧
    (∃ y z : PhysicalVec3, ‖y - x‖ ≤ ε ∧ ‖z - x‖ ≤ ε ∧
      ‖physicalNewtonianAcceleration μ y -
        physicalNewtonianAcceleration μ z‖ = 2 * ρ) := by
  sorry

theorem physicalNewtonianAccelerationBall_contact_iff
    (μ r ε : ℝ) (n y : PhysicalVec3)
    (hμ : 0 < μ) (hε : 0 ≤ ε) (her : ε < r) (hn : ‖n‖ = 1)
    (hy : ‖y - r • n‖ ≤ ε) :
    ‖physicalNewtonianAcceleration μ y -
      newtonianAccelerationBallCenter μ ε (r • n)‖ =
      newtonianAccelerationBallRadius μ ε (r • n) ↔
      y = (r - ε) • n ∨ y = (r + ε) • n := by
  sorry

theorem physicalIndependentDifferentialAccelerationError_max_classification
    (μ r₁ r₂ ε₁ ε₂ : ℝ) (n₁ n₂ : PhysicalVec3)
    (hμ : 0 < μ) (he₁ : 0 < ε₁) (he₂ : 0 < ε₂)
    (hr₁ : ε₁ < r₁) (hr₂ : ε₂ < r₂)
    (hn₁ : ‖n₁‖ = 1) (hn₂ : ‖n₂‖ = 1) :
    let U := newtonianDifferentialErrorUpper μ r₁ r₂ ε₁ ε₂ n₁ n₂
    ∃ y₁ y₂ : PhysicalVec3, ‖y₁ - r₁ • n₁‖ ≤ ε₁ ∧
      ‖y₂ - r₂ • n₂‖ ≤ ε₂ ∧
      let S := ‖physicalIndependentDifferentialAccelerationError μ
        (r₁ • n₁) (r₂ • n₂) y₁ y₂‖
      (∀ z₁ z₂ : PhysicalVec3, ‖z₁ - r₁ • n₁‖ ≤ ε₁ →
        ‖z₂ - r₂ • n₂‖ ≤ ε₂ →
        ‖physicalIndependentDifferentialAccelerationError μ
          (r₁ • n₁) (r₂ • n₂) z₁ z₂‖ ≤ S) ∧
      S ≤ U ∧
      (S = U ↔ n₂ = n₁ ∨ n₂ = -n₁) ∧
      (n₂ ≠ n₁ → n₂ ≠ -n₁ → S < U) := by
  sorry

theorem physicalIndependentDifferentialAccelerationError_fourContact_enclosure
    (μ r₁ r₂ ε₁ ε₂ : ℝ) (n₁ n₂ y₁ y₂ : PhysicalVec3)
    (hμ : 0 < μ) (he₁ : 0 < ε₁) (he₂ : 0 < ε₂)
    (hr₁ : ε₁ < r₁) (hr₂ : ε₂ < r₂) (hn₁ : ‖n₁‖ = 1) (hn₂ : ‖n₂‖ = 1)
    (hy₁ : ‖y₁ - r₁ • n₁‖ ≤ ε₁) (hy₂ : ‖y₂ - r₂ • n₂‖ ≤ ε₂)
    (hmax : ∀ z₁ z₂ : PhysicalVec3, ‖z₁ - r₁ • n₁‖ ≤ ε₁ →
      ‖z₂ - r₂ • n₂‖ ≤ ε₂ →
      ‖physicalIndependentDifferentialAccelerationError μ
        (r₁ • n₁) (r₂ • n₂) z₁ z₂‖ ≤
      ‖physicalIndependentDifferentialAccelerationError μ
        (r₁ • n₁) (r₂ • n₂) y₁ y₂‖) :
    let S := ‖physicalIndependentDifferentialAccelerationError μ (r₁ • n₁) (r₂ • n₂) y₁ y₂‖
    let L := newtonianDifferentialErrorLower μ r₁ r₂ ε₁ ε₂ n₁ n₂
    let U := newtonianDifferentialErrorUpper μ r₁ r₂ ε₁ ε₂ n₁ n₂
    let b₁ := newtonianAccelerationErrorBallShift μ r₁ ε₁
    let b₂ := newtonianAccelerationErrorBallShift μ r₂ ε₂
    let Q := newtonianAccelerationBallRadius μ ε₁ (r₁ • n₁) +
      newtonianAccelerationBallRadius μ ε₂ (r₂ • n₂) + |b₁ - b₂|
    let c := ‖n₁ + n₂‖ / 2
    let d := min b₁ b₂ * ‖n₁ - n₂‖
    L ≤ S ∧ S ≤ U ∧ 0 < Q ∧ Q * c ≤ L ∧ U ≤ Q + d ∧
      (n₁ + n₂ ≠ 0 → 0 < L ∧ (U - L) / L ≤ (1 + d / Q) / c - 1) := by
  sorry

end AsteroidPairs
