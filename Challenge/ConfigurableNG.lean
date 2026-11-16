module

public import Challenge.FinitePointSourceTide

public section

/-!
# Self-contained R053 Comparator support module

Mirror the complete selected-and-omitted NG scenario data.
Independent challenge-only hierarchy: no substantive proof imports.
The declarations below are verbatim copies from their source modules.

The separate module boundary preserves Lean's reducibility-height
metadata, which the independent Comparator compares as well as types.
-/

namespace AsteroidPairs

structure NonGravitationalConfiguration where
  firstSelected : Option (ℝ → Vec3)
  secondSelected : Option (ℝ → Vec3)
  firstOmitted : ℝ → Vec3
  secondOmitted : ℝ → Vec3

end AsteroidPairs
