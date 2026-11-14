module

public import AsteroidPairs.AngularMomentum
public import AsteroidPairs.RelativeDynamics
public import AsteroidPairs.AngularMomentumEvolution
public import AsteroidPairs.AngularMomentumBudget
public import AsteroidPairs.EuclideanGeometry

/-! The substantive proof library spans the AsteroidPairs modules imported above; the Comparator-selected theorems are re-exported here without new proof holes. -/

/- Temporary diagnostic for exact Comparator declaration equality.
   This will be removed before verification/promotion. -/
open Lean Elab Command in
run_cmd do
  let some (.defnInfo ci) := (← getEnv).find? `AsteroidPairs.toPhysicalVec3
    | throwError "missing toPhysicalVec3 probe target"
  logInfo m!"R015_TO_PHYSICAL_PROBE type: {repr ci.type}"
  logInfo m!"R015_TO_PHYSICAL_PROBE value: {repr ci.value}"
