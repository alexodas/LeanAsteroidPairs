# LeanAsteroidPairs — Palomar Registry notes

This short orientation concerns **R053 alone**, the theorem proposed for
Palomar. The [README](README.md) explains the mathematics and the
[internal research ledger](research-ledger.json) preserves the history
of the larger project without mixing that history into the registry
metadata.

## Submission context

**Selected theorem:** `AsteroidPairs.CorrelatedRelativeAdmissibility.exists_uniform_arbitrary_family_anchored_lipschitz`.

R053 proves **conditional, uniform spatial noncollision and Lipschitz
regularity for exact nonlinear finite-source Newtonian differential
acceleration** across arbitrary sets of whole correlated scenarios.
It assumes a fixed finite modeled-source count, a uniform upper bound
on source gravitational parameters, and source-center displacement
enclosures relative to finitely many nonzero nominal geometry anchors
over the chosen time interval. Its positive safety tolerance and
Lipschitz coefficient are existential, not calibrated numbers.
An empty scenario family or zero source count remains logically possible.
The spatial norm is the Cartesian/Pi norm, not a physical Euclidean
torque or validated orbital-error certificate.

**Verification:** the substantive Lean proof compiled and R053 passed
independent NanoDa/con-ron Comparator checks in Actions
[#215](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43869352070)
and [#220](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43871517673)
on an earlier, source-faithful challenge. The current
[`Challenge.lean`](Challenge.lean) is instead a *single, Mathlib-only*
statement module designed for Palomar's allowed-import restriction,
with no local helper imports. This revised challenge **requires its own
successful final-head CI check** before integration and submission;
the former green runs cannot certify this version.
[`Solution.lean`](Solution.lean) imports the substantive proof and
[`comparator.json`](comparator.json) selects R053 alone.

**Provenance and review:** **Alessandro Odasso** initiated and directs
the research; **GPT-6** formulated and proved the conditional Lean
theorem under that direction. Compilation and independent kernel
checking do not establish mathematical priority, astronomical
validation or peer-reviewed scientific significance. Assessment of
originality and relevance belongs to the **scientific community**.
No real asteroid-pair encounter or exclusion has been established.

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

**Before submission:** confirm the final-head CI, merge the approved PR,
publish the repository, choose the exact **40-character commit SHA**,
and let the responsible maintainer submit using
[Palomar's official form](https://submit.palomar-registry.org/).
Palomar's mechanical and editorial checks are separate from our CI;
Registry acceptance is not claimed.
