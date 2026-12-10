module

public import Mathlib

public section

open scoped InnerProductSpace

namespace AsteroidPairs

/-- Physical three-dimensional real Euclidean space. -/
abbrev PhysicalVec3 := EuclideanSpace ℝ (Fin 3)

/-- Newtonian point-source acceleration at a source-relative position. -/
noncomputable def physicalNewtonianAcceleration
    (μ : ℝ) (q : PhysicalVec3) : PhysicalVec3 :=
  (-(μ) / ‖q‖ ^ 3) • q

-- Mirror the imported-definition reducer-height boundary in the substantive
-- module. This affects only the height computed for subsequent definitions,
-- not the field body, theorem statement or permitted axioms.
open Lean in
run_cmd do
  modifyEnv fun env =>
    Lean.setDefHeightOverride env `AsteroidPairs.physicalNewtonianAcceleration 0

/-- Difference of the two source-induced accelerations under a common
displacement. The source is at the coordinate origin. -/
noncomputable def physicalDifferentialAcceleration
    (μ_s : ℝ) (x₁ x₂ δ : PhysicalVec3) : PhysicalVec3 :=
  physicalNewtonianAcceleration μ_s (x₂ + δ) -
    physicalNewtonianAcceleration μ_s (x₁ + δ)

/-- Enclosure of the worst-case differential-acceleration error at every
supplied refinement level, with exact width contraction and arbitrary
positive tolerance. Angles are in radians. -/
theorem physicalDifferentialAcceleration_selfSimilar_contraction
    (μ_s d h0 θmax scale : ℝ) (x₁ x₂ : PhysicalVec3)
    (D : Set PhysicalVec3) (V : ℕ → Finset PhysicalVec3)
    (hμ : 0 ≤ μ_s) (hd : 0 < d) (hh0 : 0 < h0)
    (hθmax : 0 ≤ θmax) (hθupper : θmax ≤ Real.pi / 2)
    (hscale : 1 < scale)
    (hconv : Convex ℝ D)
    (hV : ∀ k, (V k : Set PhysicalVec3) ⊆ D)
    (hne : ∀ k, (V k).Nonempty)
    (href : d ≤ ‖x₁‖ ∧ d ≤ ‖x₂‖)
    (hclear : ∀ δ ∈ D, d ≤ ‖x₁+δ‖ ∧ d ≤ ‖x₂+δ‖)
    (hcover : ∀ k : ℕ, ∀ δ ∈ D, ∃ (x e f : PhysicalVec3) (θ s t u : ℝ),
      x ∈ V k ∧ x+e ∈ V k ∧ x+f ∈ V k ∧
      0 ≤ θ ∧ θ ≤ θmax ∧
      ‖e‖ ^ 2 = (h0 / scale ^ k) ^ 2 ∧
      ‖f‖ ^ 2 = (h0 / scale ^ k) ^ 2 ∧
      ⟪e, f⟫_ℝ = Real.cos θ * (h0 / scale ^ k) ^ 2 ∧
      0 ≤ s ∧ 0 ≤ t ∧ 0 ≤ u ∧ s+t+u = 1 ∧
      s • x + t • (x+e) + u • (x+f) = δ) :
    let F := physicalDifferentialAcceleration μ_s x₁ x₂
    let E := fun δ : PhysicalVec3 => ‖F δ - F 0‖
    let L := fun k : ℕ => sSup (E '' (V k : Set PhysicalVec3))
    let S := sSup (E '' D)
    let U := fun k : ℕ => L k + 3*μ_s*h0^2/(d^4*(1+Real.cos θmax)*scale^(2*k))
    (∀ k, L k ≤ S ∧ S ≤ U k) ∧
    (∀ k : ℕ, U (k+1)-L (k+1) = (U k-L k)/scale^2) ∧
    (∀ τ : ℝ, 0 < τ → ∃ k : ℕ, U k-L k < τ) := by
  sorry

end AsteroidPairs
