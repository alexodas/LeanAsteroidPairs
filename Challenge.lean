module

public import Mathlib

public section

/-!
# R053 — Independent Comparator challenge (proposed; pending CI)

All declarations below are copied verbatim from their substantive
Lean source files. No type is replaced with an axiom or surrogate.
The challenge imports only Mathlib and cannot access the R053 proof.

The declaration dependencies are Vec3 and the true Euclidean radius;
the Newtonian source and exact nonlinear differential force; the finite
sum of such forces; the complete selected/omitted NG configuration; and
the full coupled scenario and correlated-family structures.

The sole proof hole is deliberately in the challenge, not in the
substantive library. Solution imports the real R053 proof.

This theorem remains conditional on common source-parameter and
all-times geometric enclosures, not validated observed ephemerides.
-/

open scoped NNReal Topology

namespace AsteroidPairs

abbrev Vec3 := Fin 3 → ℝ

noncomputable def euclideanRadius (q : Vec3) : ℝ :=
  Real.sqrt (q (Fin.castSucc (Fin.castSucc (Fin.last 0))) ^ 2 +
    q (Fin.castSucc (Fin.last 1)) ^ 2 +
    q (Fin.last 2) ^ 2)

structure NewtonianPointSource where
  gravitationalParameter : ℝ
  gravitationalParameter_nonneg : 0 ≤ gravitationalParameter
  displacement : Vec3
  displacement_ne_zero : displacement ≠ 0

noncomputable def NewtonianPointSource.accelerationField
    (c : NewtonianPointSource) (x : Vec3) : Vec3 :=
  (-(c.gravitationalParameter) / euclideanRadius x ^ 3) • x

noncomputable def NewtonianPointSource.exactDifferentialAcceleration
    (c : NewtonianPointSource) (q : Vec3) : Vec3 :=
  c.accelerationField (c.displacement + q) -
    c.accelerationField c.displacement

noncomputable def NewtonianPointSource.finiteDifferentialAcceleration
    (sources : List (ℝ → NewtonianPointSource)) (t : ℝ) (q : Vec3) : Vec3 :=
  (sources.map (fun source =>
    (source t).exactDifferentialAcceleration q)).sum

structure NonGravitationalConfiguration where
  firstSelected : Option (ℝ → Vec3)
  secondSelected : Option (ℝ → Vec3)
  firstOmitted : ℝ → Vec3
  secondOmitted : ℝ → Vec3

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

structure CorrelatedRelativeAdmissibility where
  scenarios : Set CoupledRelativeScenario

/-- Comparator-selected candidate: statement copied exactly from R053.
The formal hypotheses are not weakened or strengthened. -/
theorem CorrelatedRelativeAdmissibility.exists_uniform_arbitrary_family_anchored_lipschitz
    (anchors : List Vec3)
    (hanchors : ∀ anchor ∈ anchors, anchor ≠ 0)
    (M : ℝ≥0) (N : ℕ) :
    ∃ (ρ : ℝ) (L : ℝ≥0), 0 < ρ ∧
      ∀ (a : CorrelatedRelativeAdmissibility)
        (t₀ δt δq ε : ℝ),
        0 < δt → 0 < δq → 0 ≤ ε → ε + δq ≤ ρ →
        (∀ s ∈ a.scenarios, s.sources.length = N) →
        (∀ s ∈ a.scenarios,
          ∀ t ∈ Metric.ball t₀ δt,
            ∀ source ∈ s.sources,
              (source t).gravitationalParameter ≤ (M : ℝ)) →
        (∀ s ∈ a.scenarios,
          ∀ t ∈ Metric.ball t₀ δt,
            ∀ source ∈ s.sources,
              ∃ anchor ∈ anchors,
                dist ((source t).displacement + s.initialPhase.1)
                  anchor ≤ ε) →
        ∀ s ∈ a.scenarios,
          ∀ t ∈ Metric.ball t₀ δt,
            (∀ q ∈ Metric.ball s.initialPhase.1 δq,
              ∀ source ∈ s.sources,
                (source t).displacement + q ≠ 0) ∧
            LipschitzOnWith (N • (L * M))
              (NewtonianPointSource.finiteDifferentialAcceleration s.sources t)
              (Metric.ball s.initialPhase.1 δq) := by
  sorry

end AsteroidPairs
