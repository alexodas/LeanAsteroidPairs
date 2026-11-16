# LeanAsteroidPairs — Palomar Registry notes

This orientation concerns **R058 alone**, the currently selected theorem for a possible future Palomar submission. The [README](README.md) explains the mathematics;
the [internal research ledger](research-ledger.json) preserves earlier
results, including the previously selected and independently verified
R053, without mixing its claim into the sole-active R058 metadata
[`formalization.yaml`](formalization.yaml).

## Submission context

**Selected theorem (independently checked by NanoDa and con-ron in Action #293):**
`AsteroidPairs.CorrelatedRelativeAdmissibility.uniform_force_lipschitz_explicit_of_anchors`.

R058 is a **quantitative but conditional** spatial Lipschitz result for
the **exact nonlinear Newtonian differential force** summed over a
finite list of modeled point sources. It is uniform over arbitrary
sets of complete, *jointly correlated* source/mass/phase/NG scenarios,
including infinite scenario families. It provides one **derived**
coefficient, with real value `10 * N * M / d³`, in the actual
Cartesian/Pi norm. Here `d > 0` is a supplied, certified
separation margin implied by finitely many nominal geometric anchors
and a time-window source-center enclosure; `N` is the fixed
number of modeled sources, and `M` is a common nonnegative
gravitational-parameter upper bound.

**Why this uniformity matters:** Provided the same certified anchor
geometry, source-center enclosures, source count and gravitational
parameter cap hold throughout an admissible family, **one numerical
formula controls the spatial variation of the exact differential
force for every admitted scenario and time**. Its coefficient does
not depend on how many correlated scenarios are included, even for
an infinite family; no scenario-specific Lipschitz constant need
be selected. Positive `d`, `N` and `M` alone do not establish the
required enclosure hypotheses. The factor 10 favors a proved,
explicit uniform bound over optimal sharpness.

Unlike R053, this is **not merely the existence** of a Lipschitz
constant. Unlike R055, it **does not assume** a unit-field Lipschitz
certificate: it derives an explicit inverse-cube derivative bound,
controls the Cartesian norm, applies the convex mean-value estimate
on safe anchor balls, and uses the exact finite-source addition
lemma. The factor 10 is conservative and is not asserted sharp.

The source-center enclosures, gravity caps and admissible correlated
scenarios are **assumptions**, not verified observations, interval
arithmetic data or computed ephemerides. The scenario family may
be empty, `N` may be zero, and the stated time ball is not
assumed nonempty. The result does **not** prove a common nonlinear
ODE solution time interval, full solar-system force/NG uncertainty
estimate, trajectory propagation, real-pair encounter or exclusion.

## Independent checking and merge gate

The substantive R058 library theorem, including eleven preparatory
derivative/norm lemmas, first compiled in
[Action #272](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43932517629)
on commit `caea5bf6984e75304b675e50d190895109629523`.
**The independent Comparator in that earlier Action selected R053; Action #293 later verified R058 itself.**

The new Palomar-compatible one-file
[`Challenge.lean`](Challenge.lean) imports only Mathlib and declares
the exact nonlinear model definitions, the nonnegative *derived*
coefficient constructor, and the precise R058 theorem statement.
[`Solution.lean`](Solution.lean) imports the substantive proof;
[`comparator.json`](comparator.json) selects **R058 alone**.
The challenge's `sorry` is the expected target placeholder for
independent checking: it is **not** a `sorry` in the substantive
solution theorem. The `Lean.setDefHeightOverride` annotations
model the same module-boundary definition heights already used for
R053; they do not change mathematical definitions or the theorem.

**R058 independently checked:** The complete R058-only
Mathlib-rooted Challenge/Solution passed both **NanoDa and con-ron**
in [Action #293](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43942971651)
(run `43942971651`), exact commit
`60cc27d3e07f5b73004755742c862b14562bd9ee`.
The full Lean compilation and metadata/source coverage steps passed
in the same Action. Unlike earlier R053-only runs, Action #293
selected and checked R058 itself.

**Merge and verification status:** The final PR #44 head, commit
`565776b00487cb7b746df7a7d722c529542a83c6`, passed all steps,
including independent NanoDa and con-ron checks, in
[Action #299](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43946359990).
PR #44 merged into `main` on 16 November 2026 at 20:19 UTC
(merge commit `22d12dd902cfb1fabefcc09a3eb52f9481e4998b`).
The workflow runs on PR heads, not automatically on merge pushes; this
is not a separate post-merge kernel run. No external Palomar submission
or acceptance has occurred. Subsequent documentation corrections belong
in a separately reviewed PR, without altering the verified mathematics.

## Provenance and limits

**Provenance and review:** **Alessandro Odasso** proposed and directs
the research; **GPT-6** formalized this conditional R058 result under
that direction. Neither Lean compilation nor independent kernel
comparison establishes mathematical novelty, numerical efficiency,
priority or scientific publication relevance. The estimate may follow
familiar smoothness and mean-value bounds away from collision
singularities; originality and eventual relevance must be assessed
by the **scientific community** through independent specialist review.
A validated astronomical input or practical computational improvement
has not been demonstrated.
