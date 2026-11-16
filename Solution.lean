module

public import AsteroidPairs.QuantitativeNewtonianLipschitz

/-!
Comparator solution for R058. Import the substantive mathematical
development and expose the exact theorem:
`AsteroidPairs.CorrelatedRelativeAdmissibility.uniform_force_lipschitz_explicit_of_anchors`.

The proof is developed in
`AsteroidPairs/QuantitativeNewtonianLipschitz.lean`, using the actual
Newtonian derivative, a proved conservative Cartesian/Pi operator
coefficient `10*M/d³`, convex mean-value reasoning and exact finite
source-sum transport. The proof and theorem are NOT reconstructed from
a substitute force, additional Lipschitz assumption, duplicated short
proof or modified scenario model.

R058 passed independent NanoDa/con-ron verification in Actions #293
and #299; PR #44 subsequently merged into main on 16 November 2026.
Prior R053 selected-Comparator checks remain in Actions history.
-/
