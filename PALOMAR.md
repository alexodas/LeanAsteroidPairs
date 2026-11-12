# LeanAsteroidPairs — Palomar readiness dossier (draft)

**Status:** research/verification scaffold. This branch is not yet a
Palomar submission and makes no original astronomical claim.

## Research question
Can one formally certify *excluded* and *possible* temporal windows for a
close-and-slow encounter of a young asteroid pair, simultaneously for all
admissible observation states, mutual masses and non-gravitational vector
acceleration histories?

The intended future physical model is the relative equation

```text
q'' = −G(m₁+m₂) q/‖q‖³ + f_tidal + a_NG
```

Mutual Newtonian gravity is central; therefore it contributes no torque
to relative angular momentum h = q × q'. Proving the torque identity and
deriving a numerical, uniform budget from this equation is **future work**.

## Selected Comparator statements
- `AsteroidPairs.no_close_slow_from_angular_budget` is conditional on an
  initial lower bound, variation upper bound and cross-norm upper bound.
- `AsteroidPairs.no_close_slow_for_all_models` applies the same implication
  to a family indexed by an abstract `Model`.
- `AsteroidPairs.event_times_subset_candidate_windows` is an additional
  set-theoretic lemma, NOT selected for this initial Comparator.

A positive Comparator result checks the stated *conditional* lemmas. It
does **not** prove that any real asteroid satisfies their hypotheses.

## Verification architecture
Exactly one workflow: `.github/workflows/comparator.yml`.
It runs on Ubuntu, installs the pinned Lean 4 and Mathlib, checks policy,
compiles `AsteroidPairs Challenge Solution`, and then runs
`lake comparator` with the bundled NanoDa and con-ron kernels.
The `AsteroidPairs` library root directly imports every substantive module.
Independent Challenge contains intentional `sorry` placeholders only.

## Fidelity and limitations
- No Newtonian ODE, force bound, observation covariance enclosure,
  asteroid-specific epoch, time-dependent force regularity class, or witness
  existence proof is included in the current statements.
- A statistical observational covariance region is not automatically an
  absolute-confidence set.
- The angular-momentum inequality is classical; originality is unverified.
- Strict exclusion outside selected windows does not establish the existence
  of an encounter inside them.
- Permitted axioms: `propext`, `Quot.sound`, `Classical.choice`.
- Scientific peer review: none so far.

## Milestones
1. Formalize relative 3D motion, mutual gravitational force, and vector NG
   accelerations under explicit regularity and noncollision assumptions.
2. Prove the torque identity and obtain uniform interval budgets.
3. Apply certified budgets to a nontrivial excluded temporal window.
4. Separate existential *possibility* witnesses from universal *exclusions*.
5. Compare the astronomical result with prior work before claiming priority.

## Sources
- Young pair (458271) 2010 UM26 / 2010 RN221:
  https://doi.org/10.1051/0004-6361/202244589
- Mathlib: https://github.com/leanprover-community/mathlib4
- Workflow pattern, read-only:
  https://github.com/alexodas/spectral_geometry
