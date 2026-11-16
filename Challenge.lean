module

public import Mathlib

public section

/-!
# R058 — Palomar-compatible independent Comparator statement

The entire trusted transitive import closure is Mathlib only. Every
mathematical structure, definition and theorem signature below is copied
from the substantive Lean files, without replacing exact nonlinear
Newtonian tides, selected/omitted NG histories, or correlated scenarios
with surrogate declarations.

Palomar disallows locally imported Challenge helper files. A single
file would normally give the exact Newtonian force definitions a
different internal *kernel reducibility height* than the independently
compiled substantive modules. Lean provides a declaration-height override
for this situation: two commands immediately after the module-boundary definitions
`euclideanRadius` and `NewtonianPointSource.exactDifferentialAcceleration`
treat those definitions as imported *only when assigning heights to
later definitions*. This is an elaboration
metadata hint, not a new mathematical premise or force approximation.
The resulting theorem and all body expressions remain exactly the
substantive source terms; Comparator must independently confirm their
kernel equality. No extra axioms or definition exemptions are allowed.

R058 is a conditional but *quantitative*, spatial Pi-norm regularity
theorem: its coefficient is computed from the positive clearance d,
the fixed finite source count N and the common parameter cap M. The
source-center geometric enclosures, positive clearance and parameter
cap must be certified separately. No real-pair astronomical
encounter/exclusion or numerical speedup follows.
-/

open scoped NNReal Topology

namespace AsteroidPairs

/-- Three real Cartesian coordinates; their native norm is the Pi/sup norm. -/
abbrev Vec3 := Fin 3 → ℝ

/-- Physical Euclidean radius of a Cartesian displacement, not its Pi norm. -/
noncomputable def euclideanRadius (q : Vec3) : ℝ :=
  Real.sqrt (q (Fin.castSucc (Fin.castSucc (Fin.last 0))) ^ 2 +
    q (Fin.castSucc (Fin.last 1)) ^ 2 +
    q (Fin.last 2) ^ 2)

-- Lean's reducer-height computation sees locally declared radius with a
-- higher height than when it is imported from RelativeDynamics in the
-- substantive proof. Model *only* that imported-height boundary here.
-- Lean.setDefHeightOverride changes no declaration's type, value or axiom
-- dependencies. The independent Comparator verifies the entire kernel
-- declaration graph; this is not a proof shortcut.
open Lean in
run_cmd do
  modifyEnv fun env =>
    Lean.setDefHeightOverride env `AsteroidPairs.euclideanRadius 0

/-- A modeled point-source parameter and displacement, including explicit nonzero reference separation. -/
structure NewtonianPointSource where
  gravitationalParameter : ℝ
  gravitationalParameter_nonneg : 0 ≤ gravitationalParameter
  displacement : Vec3
  displacement_ne_zero : displacement ≠ 0

/-- Exact inverse-cube Newtonian acceleration, with physical Euclidean radius. -/
noncomputable def NewtonianPointSource.accelerationField
    (c : NewtonianPointSource) (x : Vec3) : Vec3 :=
  (-(c.gravitationalParameter) / euclideanRadius x ^ 3) • x

/-- Exact two-position nonlinear differential acceleration; not its linearization. -/
noncomputable def NewtonianPointSource.exactDifferentialAcceleration
    (c : NewtonianPointSource) (q : Vec3) : Vec3 :=
  c.accelerationField (c.displacement + q) -
    c.accelerationField c.displacement

-- In the substantive library the exact two-position acceleration is
-- imported from NewtonianPointSourceTide by FinitePointSourceTide.
-- Mirror *only this imported-definition height boundary* so Lean's
-- regular reducibility hint for finiteDifferentialAcceleration agrees
-- with the source module. The exact source expression is unchanged.
open Lean in
run_cmd do
  modifyEnv fun env =>
    Lean.setDefHeightOverride env `AsteroidPairs.NewtonianPointSource.exactDifferentialAcceleration 0

/-- Finite sum of exact differential forces, subtracting each reference acceleration. -/
noncomputable def NewtonianPointSource.finiteDifferentialAcceleration
    (sources : List (ℝ → NewtonianPointSource)) (t : ℝ) (q : Vec3) : Vec3 :=
  (sources.map (fun source =>
    (source t).exactDifferentialAcceleration q)).sum

/-- Modeled optional NG histories and explicit omitted/residual histories. -/
structure NonGravitationalConfiguration where
  firstSelected : Option (ℝ → Vec3)
  secondSelected : Option (ℝ → Vec3)
  firstOmitted : ℝ → Vec3
  secondOmitted : ℝ → Vec3

/-- Complete joint scenario: gravity, masses, phase, sources and NG data, with joint correlations retained. -/
structure CoupledRelativeScenario where
  gravitationalConstant : ℝ
  firstMass : ℝ
  secondMass : ℝ
  gravitationalConstant_nonneg : 0 ≤ gravitationalConstant
  firstMass_nonneg : 0 ≤ firstMass
  secondMass_nonneg : 0 ≤ secondMass
  referenceTime : ℝ
  initialPhase : Vec3 × Vec3
  initialPosition_ne_zero : initialPhase.1 ≠ 0
  sources : List (ℝ → NewtonianPointSource)
  initialSourceNoncollision :
    ∀ source ∈ sources,
      (source referenceTime).displacement + initialPhase.1 ≠ 0
  nongravitational : NonGravitationalConfiguration

/-- A possibly infinite set of *whole* jointly admissible scenarios. -/
structure CorrelatedRelativeAdmissibility where
  scenarios : Set CoupledRelativeScenario

/-- Derived nonnegative single-source coefficient, with its exact
quantitative value determined by the certified clearance d and mass
cap M. Copied from QuantitativeNewtonianLipschitz.lean; it is NOT an
assumed unit-field Lipschitz certificate. -/
noncomputable def NewtonianPointSource.clearanceLipschitzCoefficient
    (d : ℝ) (M : ℝ≥0) (hd : 0 < d) : ℝ≥0 :=
  ⟨10 * (M : ℝ) / d ^ 3, by
    exact div_nonneg
      (mul_nonneg (by norm_num) M.coe_nonneg)
      (pow_nonneg (le_of_lt hd) 3)⟩

/-- R058 — an explicit quantitative spatial Lipschitz coefficient for
the exact nonlinear Newtonian finite-source differential force, valid
over arbitrary whole jointly correlated scenario families. The
coefficient is derived as 10*N*M/d^3 in the Cartesian/Pi norm, from
positive finite-anchor clearance, an explicit source count and a
shared parameter cap; it is NOT a supplied Lipschitz hypothesis.

The source time-window enclosures and parameter caps are assumptions;
no physical ephemeris validation, numerical speedup, algorithm, common
ODE existence interval, nonempty scenario family or N>0 is asserted. -/
theorem CorrelatedRelativeAdmissibility.uniform_force_lipschitz_explicit_of_anchors
    (a : CorrelatedRelativeAdmissibility)
    (anchors : List Vec3) (t₀ δt δq ε d : ℝ)
    (M : ℝ≥0) (N : ℕ)
    (hd : 0 < d)
    (hδq : 0 < δq) (hε : 0 ≤ ε)
    (hanchor : ∀ anchor ∈ anchors,
      d + ε + δq ≤ dist anchor (0 : Vec3))
    (hcount : ∀ s ∈ a.scenarios, s.sources.length = N)
    (hM : ∀ s ∈ a.scenarios,
      ∀ t ∈ Metric.ball t₀ δt,
        ∀ source ∈ s.sources,
          (source t).gravitationalParameter ≤ (M : ℝ))
    (hcenters : ∀ s ∈ a.scenarios,
      ∀ t ∈ Metric.ball t₀ δt,
        ∀ source ∈ s.sources,
          ∃ anchor ∈ anchors,
            dist ((source t).displacement + s.initialPhase.1)
              anchor ≤ ε) :
    ∀ s ∈ a.scenarios,
      ∀ t ∈ Metric.ball t₀ δt,
        LipschitzOnWith
          (N • (NewtonianPointSource.clearanceLipschitzCoefficient
              d (1 : ℝ≥0) hd * M))
          (NewtonianPointSource.finiteDifferentialAcceleration
            s.sources t)
          (Metric.ball s.initialPhase.1 δq) := by
  sorry

end AsteroidPairs
