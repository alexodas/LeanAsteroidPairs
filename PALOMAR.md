# LeanAsteroidPairs — Palomar Registry notes

This short orientation concerns **R053 alone**, the theorem proposed for
Palomar. The [README](README.md) explains the mathematics and the
[internal research ledger](research-ledger.json) preserves the history
of the larger project without mixing that history into the
[registry metadata](formalization.yaml).

## Submission context

**Selected theorem:** `AsteroidPairs.CorrelatedRelativeAdmissibility.exists_uniform_arbitrary_family_anchored_lipschitz`.

R053 is a **conditional existence theorem** for uniform spatial
noncollision and Lipschitz regularity of exact nonlinear finite-source
Newtonian differential acceleration over arbitrary sets of whole,
jointly correlated scenarios (including infinite sets). Instead of a
finite cover of *complete scenarios*, it assumes a fixed finite source
count, a common gravitational-parameter bound and time-window proximity
to finitely many nonzero geometric anchors. These anchors provide finite
**geometric** control; they do not eliminate the need for geometric
enclosures or compactness arguments in general. The theorem says that
common constants `ρ > 0` and `L ≥ 0` **exist** and gives the **symbolic**
coefficient `N • (L * M)`; it does not calculate certified numerical
values of `ρ` or `L`.
An empty scenario family or zero source count remains logically possible.
The spatial norm is the Cartesian/Pi norm, not a physical Euclidean
torque or validated orbital-error certificate.

**Provenance and review:** **Alessandro Odasso** initiated and directs
the research; **GPT-6** formulated and proved the conditional Lean
theorem under that direction. Compilation and independent kernel
checking do not establish mathematical priority, astronomical
validation or peer-reviewed scientific significance. Assessment of
originality and relevance belongs to the **scientific community**.
No real asteroid-pair encounter or exclusion has been established.
An advantage for interval arithmetic or validated celestial mechanics is
**plausible, not demonstrated**: no explicit certified constants,
executable interval enclosure, complexity analysis or measured runtime
saving is provided. Finite-anchor uniformity may follow from familiar
local C¹ regularity away from singularities; mathematical novelty and
publication relevance remain for independent specialists to assess.

