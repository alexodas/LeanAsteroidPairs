module

public import Mathlib

public section

/-!
# R059 — actual Newtonian exclusion on an initial-data window

Standalone Mathlib-only Challenge of the EXACT substantive R059 theorem.
Each physical definition below is copied verbatim from the corresponding
AsteroidPairs source module; no surrogate force, weakened hypotheses or
extra axioms are permitted. The unique sorry is only the expected
Comparator challenge placeholder, not a proof hole in the Solution.

The theorem assumes an existing differentiable solution and genuine
external-force anchor and Lipschitz certificates; it derives tube
containment and excludes a close approach. It does NOT prove a common
ODE lifetime, astronomical inputs or optimality of the supplied L.
The Euclidean sharp Newtonian constant 2 is not asserted or assumed
by this standalone theorem.
-/

open Matrix WithLp InnerProductGeometry
open scoped RealInnerProductSpace NNReal

namespace AsteroidPairs

abbrev Vec3 := Fin 3 → ℝ

structure RelativeModel where
  gravitationalConstant : ℝ
  firstMass : ℝ
  secondMass : ℝ
  gravitationalConstant_nonneg : 0 ≤ gravitationalConstant
  firstMass_nonneg : 0 ≤ firstMass
  secondMass_nonneg : 0 ≤ secondMass
  tidal : ℝ → Vec3 → Vec3
  ngFirst : ℝ → Vec3
  ngSecond : ℝ → Vec3

abbrev PhysicalVec3 := EuclideanSpace ℝ (Fin 3)

def toPhysicalVec3 (q : Vec3) : PhysicalVec3 := WithLp.toLp ((2 : ℕ) : ENNReal) q

-- This definition is imported, not local, when the substantive
-- Newtonian field is compiled. Mirror only that module-boundary
-- reducer height for declarations that follow, as in historical R058.
-- This changes no theorem, definition body, type or allowed axiom.
open Lean in
run_cmd do
  modifyEnv fun env =>
    Lean.setDefHeightOverride env `AsteroidPairs.toPhysicalVec3 0

noncomputable def physicalNewtonianAcceleration
    (μ : ℝ) (q : PhysicalVec3) : PhysicalVec3 :=
  (-(μ) / ‖q‖ ^ 3) • q

-- The substantive Cartesian field similarly imports this exact physical
-- Newtonian definition. A local one-file Challenge must model that
-- imported-height boundary when computing the next definition's height.
open Lean in
run_cmd do
  modifyEnv fun env =>
    Lean.setDefHeightOverride env `AsteroidPairs.physicalNewtonianAcceleration 0

noncomputable def RelativeModel.cartesianNewtonianField
    (p : RelativeModel) (q : Vec3) : Vec3 :=
  WithLp.ofLp <|
    physicalNewtonianAcceleration
      (p.gravitationalConstant * (p.firstMass + p.secondMass))
      (toPhysicalVec3 q)

theorem RelativeModel.euclidean_excludes_close_of_newtonian_initial_certificate
    (p : RelativeModel)
    (q v a : ℝ → Vec3)
    (target : Set ℝ)
    (t₀ t₁ R D ρ A₀ : ℝ) (L : NNReal)
    (htimes : t₀ ≤ t₁)
    (hR : 0 ≤ R) (hD : 0 ≤ D) (hρ : 0 < ρ)
    (hA₀ : 0 ≤ A₀)
    (hgeom : ρ + D ≤ ‖toPhysicalVec3 (q t₀)‖)
    (hcont : Continuous (fun t => toPhysicalVec3 (q t)))
    (hq : ∀ t ∈ Set.Icc t₀ t₁, HasDerivAt q (v t) t)
    (hv : ∀ t ∈ Set.Icc t₀ t₁, HasDerivAt v (a t) t)
    (hmodel : ∀ t ∈ Set.Icc t₀ t₁,
      a t = p.cartesianNewtonianField (q t) +
        (p.tidal t (q t) + (p.ngSecond t - p.ngFirst t)))
    (hanchor : ∀ t ∈ Set.Icc t₀ t₁,
      ‖toPhysicalVec3
        (p.tidal t (q t₀) + (p.ngSecond t - p.ngFirst t))‖ ≤ A₀)
    (hL : ∀ t ∈ Set.Icc t₀ t₁,
      LipschitzOnWith L
        (fun x : PhysicalVec3 => toPhysicalVec3
          (p.tidal t (WithLp.ofLp x) + (p.ngSecond t - p.ngFirst t)))
        (Metric.closedBall (toPhysicalVec3 (q t₀)) D))
    (htarget : target ⊆ Set.Icc t₀ t₁)
    (htubeGap :
      (‖toPhysicalVec3 (v t₀)‖ +
          ((p.gravitationalConstant * (p.firstMass + p.secondMass)) /
            ρ ^ 2 + A₀ + (L : ℝ) * D) * (t₁ - t₀)) *
        (t₁ - t₀) < D)
    (hangularGap :
      R * (‖toPhysicalVec3 (v t₀)‖ +
          ((p.gravitationalConstant * (p.firstMass + p.secondMass)) /
            ρ ^ 2 + A₀ + (L : ℝ) * D) * (t₁ - t₀)) +
        ((‖toPhysicalVec3 (q t₀)‖ + D) *
          (A₀ + (L : ℝ) * D)) * (t₁ - t₀) <
        ‖toPhysicalVec3 (q t₀ ⨯₃ v t₀)‖) :
    ∀ t ∈ target, R < ‖toPhysicalVec3 (q t)‖ := by
  sorry

end AsteroidPairs
