module

public import Challenge.ConfigurableNG

public section

/-!
# Self-contained R053 Comparator support module

Mirror the full joint scenario and correlated-family data structures.
Independent challenge-only hierarchy: no substantive proof imports.
The declarations below are verbatim copies from their source modules.

The separate module boundary preserves Lean's reducibility-height
metadata, which the independent Comparator compares as well as types.
-/

namespace AsteroidPairs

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

end AsteroidPairs
