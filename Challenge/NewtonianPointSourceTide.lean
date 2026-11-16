module

public import Challenge.RelativeDynamics

public section

/-!
# Self-contained R053 Comparator support module

Mirror the physical Newtonian point-source data and exact nonlinear acceleration.
Independent challenge-only hierarchy: no substantive proof imports.
The declarations below are verbatim copies from their source modules.

The separate module boundary preserves Lean's reducibility-height
metadata, which the independent Comparator compares as well as types.
-/

namespace AsteroidPairs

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

end AsteroidPairs
