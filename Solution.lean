module

public import AsteroidPairs.AngularMomentum
public import AsteroidPairs.RelativeDynamics
public import AsteroidPairs.AngularMomentumEvolution
public import AsteroidPairs.AngularMomentumBudget
public import AsteroidPairs.EuclideanGeometry

/-! The substantive proof library spans the AsteroidPairs modules imported above; the Comparator-selected theorems are re-exported here without new proof holes. -/

/- Temporary diagnostic: expose fully elaborated declarations for the two
   independently compiled modules. Remove before any final CI. -/
set_option pp.all true in
#print AsteroidPairs.toPhysicalVec3
set_option pp.all true in
#print AsteroidPairs.PhysicalVec3
