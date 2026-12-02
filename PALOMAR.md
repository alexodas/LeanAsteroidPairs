# LeanAsteroidPairs — Palomar Registry notes

This orientation concerns **R059 alone**, the currently selected single-theorem Comparator target, not a completed observational application. Start with the [main theorem and figure](README.md#11-r059--newtonian-close-approach-exclusion); technical details are in [building and verification](docs/building-and-verification.md).

## Submission context

**Selected theorem:** `AsteroidPairs.RelativeModel.euclidean_excludes_close_of_newtonian_initial_certificate` in [`AsteroidPairs/NewtonianGuardedWindow.lean`](AsteroidPairs/NewtonianGuardedWindow.lean).

It conditionally excludes a close approach below radius `R` for an existing differentiable solution of the mutual Newtonian relative model with differential tidal and NG perturbations. Explicit Euclidean clearance, uniform time-dependent external-force and spatial Lipschitz certificates, a strict first-exit travel inequality and a strict angular-momentum gap are required. The mutual Newtonian central force contributes zero torque. No trajectory integration is assumed as an input to the two scalar inequalities, but existence of a differentiable trajectory over the entire interval remains a hypothesis.

**Verified mathematics:** R059's full substantive Lean proof compiled in [Action #328](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/46980285681). Its exact Mathlib-only Challenge and imported Solution passed the independent NanoDa/con-ron Comparator in [Action #339](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/46986101560) at commit `c5bf634ed4eb3b7a1ec4698afd8c546821d7b2f0`.

R058's previous independent checks in Actions #293/#299 remain valid **historical** results in the [cumulative catalogue](docs/results-catalogue.md), but R058 is no longer the selected Comparator target. The separate sharp Cartesian coefficient `C₃` has not been silently substituted for the Euclidean external Lipschitz hypothesis of R059.

No validated ephemerides, covariance-region certificate, common ODE continuation theorem for a selected full interval, past-window exclusion or observed asteroid-pair impact/exclusion are claimed. No Palomar submission or acceptance is claimed.

## Provenance and limits

**Provenance and review:** Alessandro Odasso conceived and directs the research; GPT-6 assisted with Lean proof development. Formal machine checking is not independent specialist peer review. The **scientific community** must evaluate novelty and usefulness. The registry metadata [`formalization.yaml`](formalization.yaml) covers R059 alone; the full history, WIP and roadmap are retained in separate docs and [`research-ledger.json`](research-ledger.json).
