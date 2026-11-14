module

public import Mathlib

public section

/-!
# R015 — Independent Comparator statement

Exact model definitions are reproduced below with Mathlib-only imports.
They are not axioms, uninterpreted surrogates or weakened stand-ins.
The theorem is conditional: the physical ODE, a bounded external torque,
a finite window and a strict initial angular-momentum gap are hypotheses.
No observational force bounds or real-pair exclusion are established.
-/

open Matrix WithLp InnerProductGeometry
open scoped RealInnerProductSpace

namespace AsteroidPairs

/-- Three Cartesian coordinates, represented as real functions on Fin 3. -/
abbrev Vec3 := Fin 3 → ℝ

/-- The Euclidean radius of a displacement vector (NOT the Pi/sup norm). -/
noncomputable def euclideanRadius (q : Vec3) : ℝ :=
  Real.sqrt (q 0 ^ 2 + q 1 ^ 2 + q 2 ^ 2)

/-- A noncolliding relative state, with relative position and velocity. -/
structure RelativeState where
  separation : Vec3
  velocity : Vec3
  separation_ne_zero : separation ≠ 0

/-- Physical parameters and external differential accelerations.
The tidal field can depend on time and relative position.
The NG terms are arbitrary time-dependent vectors at this stage. -/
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

/-- Mutual Newtonian relative acceleration, in the nonsingular
domain used by RelativeState. -/
noncomputable def RelativeModel.centralAcceleration
    (p : RelativeModel) (s : RelativeState) : Vec3 :=
  (-(p.gravitationalConstant * (p.firstMass + p.secondMass)) /
      (euclideanRadius s.separation) ^ 3) • s.separation

/-- Relative equation's right-hand side:
central mutual gravity + external differential gravity + differential NG force. -/
noncomputable def RelativeModel.acceleration
    (p : RelativeModel) (t : ℝ) (s : RelativeState) : Vec3 :=
  p.centralAcceleration s + p.tidal t s.separation +
    (p.ngSecond t - p.ngFirst t)

/-- A genuine L² / Euclidean physical 3-vector. -/
abbrev PhysicalVec3 := EuclideanSpace ℝ (Fin 3)

/-- Interpret Cartesian coordinates as a Euclidean-normed physical vector. -/
def toPhysicalVec3 (q : Vec3) : PhysicalVec3 := WithLp.toLp 2 q

/-- Conditional end-to-end Euclidean exclusion of close-and-slow events
for relative Newtonian, tidal and vector-NG dynamics. -/
theorem RelativeModel.euclidean_excludes_close_slow
    (p : RelativeModel)
    (q v : ℝ → Vec3) (states : ℝ → RelativeState)
    (window : Set ℝ) (t₀ : ℝ)
    (d speedLimit hmin K T : ℝ)
    (hd : 0 ≤ d) (hspeed : 0 ≤ speedLimit) (hK : 0 ≤ K)
    (ht₀ : t₀ ∈ window)
    (hconvex : Convex ℝ window)
    (hsep : ∀ t ∈ window, (states t).separation = q t)
    (hq : ∀ t ∈ window, HasDerivAt q (v t) t)
    (hv : ∀ t ∈ window, HasDerivAt v (p.acceleration t (states t)) t)
    (hbound : ∀ t ∈ window,
      ‖toPhysicalVec3 (q t ⨯₃ p.tidal t (q t) +
          q t ⨯₃ (p.ngSecond t - p.ngFirst t))‖ ≤ K)
    (htime : ∀ t ∈ window, ‖t - t₀‖ ≤ T)
    (hinit : hmin ≤ ‖toPhysicalVec3 (q t₀ ⨯₃ v t₀)‖)
    (hgap : d * speedLimit + K * T < hmin) :
    ∀ t ∈ window,
      ¬(‖toPhysicalVec3 (q t)‖ ≤ d ∧
        ‖toPhysicalVec3 (v t)‖ ≤ speedLimit)
 := by
  sorry

end AsteroidPairs

/- Temporary diagnostic for exact Comparator declaration equality.
   This will be removed before verification/promotion. -/
open Lean Elab Command in
run_cmd do
  let some (.defnInfo ci) := (← getEnv).find? `AsteroidPairs.toPhysicalVec3
    | throwError "missing toPhysicalVec3 probe target"
  logInfo m!"R015_TO_PHYSICAL_PROBE type: {repr ci.type}"
  logInfo m!"R015_TO_PHYSICAL_PROBE value: {repr ci.value}"

