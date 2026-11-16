module

public import Challenge.NewtonianPointSourceTide

public section

/-!
# Self-contained R053 Comparator support module

Mirror the nonlinear finite-source acceleration with the original independent module boundary.
Independent challenge-only hierarchy: no substantive proof imports.
The declarations below are verbatim copies from their source modules.

The separate module boundary preserves Lean's reducibility-height
metadata, which the independent Comparator compares as well as types.
-/

namespace AsteroidPairs

noncomputable def NewtonianPointSource.finiteDifferentialAcceleration
    (sources : List (ℝ → NewtonianPointSource)) (t : ℝ) (q : Vec3) : Vec3 :=
  (sources.map (fun source =>
    (source t).exactDifferentialAcceleration q)).sum

end AsteroidPairs
