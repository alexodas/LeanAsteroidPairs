# LeanAsteroidPairs — Palomar Registry notes

This short orientation concerns **R053 alone**, the theorem proposed for
Palomar. The [README](README.md) explains the mathematics and the
[internal research ledger](research-ledger.json) preserves the history
of the larger project without mixing that history into the registry
metadata.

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

**Verification:** the substantive Lean proof and the *single-file,
Mathlib-only* [`Challenge.lean`](Challenge.lean) passed full Lean
compilation and independent NanoDa/con-ron Comparator checks in
[Action #241](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43879553122)
before [PR #41](https://github.com/alexodas/LeanAsteroidPairs/pull/41)
was merged into `main`. This establishes the formal theorem relative to
its premises, not a numerical method or its performance.
[`Solution.lean`](Solution.lean) imports the substantive proof and
[`comparator.json`](comparator.json) selects R053 alone.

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

## Where information belongs

- [`formalization.yaml`](formalization.yaml): the Palomar v0.4
  metadata focused **exclusively on R053**, its provenance, the AI role,
  assumptions, source and fidelity limitations.
- [`README.md`](README.md): detailed mathematical explanation,
  reproducibility, background and full research history.
- [`research-ledger.json`](research-ledger.json): append-only internal
  theorem and milestone tracking, **not** an extension of the Palomar
  metadata schema.
- [GitHub Actions](https://github.com/alexodas/LeanAsteroidPairs/actions):
  exact source commits and their independent verification outcomes.

**Before submission:** confirm the final-head CI of the current
documentation-only PR, merge it if successful, publish the repository,
choose the exact **40-character commit SHA**,
and let the responsible maintainer submit using
[Palomar's official form](https://submit.palomar-registry.org/).
Palomar's mechanical and editorial checks are separate from our CI;
Registry acceptance is not claimed.
