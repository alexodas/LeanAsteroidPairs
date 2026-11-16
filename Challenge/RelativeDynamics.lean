module

public import Mathlib

public section

/-!
# Self-contained R053 Comparator support module

Mirror the R053 challenge's exact Cartesian coordinate and physical radius declarations.
Independent challenge-only hierarchy: no substantive proof imports.
The declarations below are verbatim copies from their source modules.

The separate module boundary preserves Lean's reducibility-height
metadata, which the independent Comparator compares as well as types.
-/

namespace AsteroidPairs

abbrev Vec3 := Fin 3 → ℝ

noncomputable def euclideanRadius (q : Vec3) : ℝ :=
  Real.sqrt (q (Fin.castSucc (Fin.castSucc (Fin.last 0))) ^ 2 +
    q (Fin.castSucc (Fin.last 1)) ^ 2 +
    q (Fin.last 2) ^ 2)

end AsteroidPairs
