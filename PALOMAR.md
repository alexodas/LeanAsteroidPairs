# LeanAsteroidPairs — Palomar Registry notes

This orientation concerns **R058 alone**, the next proposed Palomar
submission target. The [README](README.md) explains the mathematics;
the [internal research ledger](research-ledger.json) preserves earlier
results, including the previously selected and independently verified
R053, without mixing its claim into the sole-active R058 metadata
[`formalization.yaml`](formalization.yaml).

## Submission context

**Selected theorem (new, independent Comparator check pending):**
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
derivative/norm lemmas, compiled in
[Action #272](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43932517629)
on commit `caea5bf6984e75304b675e50d190895109629523`.
**The independent Comparator in that Action still selected R053.**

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

**R058 independent NanoDa/con-ron checking is pending.**
PR #44 must remain in draft; do **not merge or submit** unless the
exact latest head passes all jobs and all steps, including independent
R058 kernel comparison and metadata checks. A green R053-only
Comparator, by itself, does not fulfill this requirement.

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
