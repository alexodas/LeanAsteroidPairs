# LeanAsteroidPairs — Palomar readiness dossier (draft)

**Status:** research prototype and documentation for a *possible future* submission. No Palomar acceptance, novelty, scientific discovery, or peer-review claim is made.

## Executive summary, origin and intended audience

**Alessandro Odasso proposed and directs the research line**, motivated in part by testing LLM capabilities in scientific mathematics. **OpenAI GPT-6 conceived the current conditional exclusion arguments and produced their Lean 4 formalizations**, together with the initial CI/documentation, in response to that human research direction. The project's contribution history is AI-assisted; no unaudited claim about independent mathematical priority is made.

The goal is rigorous delimitation of the historical time windows in which a young asteroid pair may have undergone a small-separation, low-relative-speed convergence, while quantifying admissible observations, mutual masses and non-gravitational vector forces. Exclusion should be a universal statement about a set of histories, not merely evidence from finitely many simulated clones. A motivating observational case is (458271) 2010 UM26 / 2010 RN221, but it has **not** been certified here.

Potential readers include **celestial mechanicians and asteroid-pair researchers** (possible formation chronologies), **validated-numerics/dynamical-systems researchers** (rigorous reachability and uncertainty), **formal-methods/Lean researchers** (auditable ODE and inequality certificates), and **AI-for-science researchers** (a transparent human-directed, LLM-developed formalization workflow). Their possible interest does not establish scientific significance.

**Priority and relevance policy:** the project makes **no claim of novelty or research significance**. They may be examined by automated assessments, but any eventual novelty, originality, and relevance must be judged by the scientific community and independent experts, not by the model or by a successful kernel check.

## Mathematical scope and fidelity

The intended future physical equation for relative displacement `q` is:

```text
q'' = −G(m₁+m₂) q/‖q‖³ + f_tidal + a_NG
```

Here `a_NG` is a **vector** difference of non-gravitational accelerations. The model must eventually specify its admissible function class and the allowed mass and observational uncertainty sets.

The current formalized statements only establish **conditional algebraic and set-theoretic implications**. In particular, Lean has **not** yet proved the relative-motion equation, its torque identity, bounds on the force/torque integral, admissibility of realistic masses and NG forces, a rigorous observational enclosure, or the existence/absence of any particular encounter in historical data.

An observational covariance region is not automatically an absolute uncertainty enclosure. Non-exclusion does not imply existence. No simulation-driven or astrophysical claim follows merely from R001–R003.

## Acquired results — cumulative audit ledger

These same stable result IDs appear in [`README.md`](README.md) and [`formalization.yaml`](formalization.yaml). Prior results must not be dropped during subsequent merges.

<!-- RESULT:R001 -->
**R001 — Conditional angular-momentum exclusion.**  
`AsteroidPairs.no_close_slow_from_angular_budget` in [`AsteroidPairs/AngularMomentum.lean`](AsteroidPairs/AngularMomentum.lean) proves exclusion of a close-and-slow event under explicit lower and upper bounds. Lean compiled; **Comparator-selected**, accepted by NanoDa and con-ron. These are hypotheses, not yet derived from asteroid dynamics.

<!-- RESULT:R002 -->
**R002 — Uniform exclusion for admissible models.**  
`AsteroidPairs.no_close_slow_for_all_models` in [`AsteroidPairs/AngularMomentum.lean`](AsteroidPairs/AngularMomentum.lean) quantifies R001 across an abstract family. Lean compiled; **Comparator-selected**, accepted by NanoDa and con-ron. No astrophysical model constraints have yet been instantiated.

<!-- RESULT:R003 -->
**R003 — Candidate-window containment.**  
`AsteroidPairs.event_times_subset_candidate_windows` in [`AsteroidPairs/Windows.lean`](AsteroidPairs/Windows.lean) is a set-theoretic implication from universal exclusion outside candidate windows. Lean compiled in the complete library build; **not Comparator-selected**. It does not establish existence inside the windows.

## Roadmap — open proof obligations

<!-- ROADMAP:M001 -->
**M001 — Relative-motion semantics.** Define 3D state spaces, mutual masses, Newtonian and tidal dynamics, and admissible vector NG accelerations with explicit existence/regularity hypotheses.

<!-- ROADMAP:M002 -->
**M002 — Dynamical bounds.** Prove torque cancellation for central mutual gravity; derive uniform angular-momentum budgets and verify their hypotheses for a parametrized family.

<!-- ROADMAP:M003 -->
**M003 — Universal exclusion windows.** Certify a genuinely nontrivial temporal interval, including rigorous bounds over every admissible history; avoid wrapping-driven false inconclusiveness.

<!-- ROADMAP:M004 -->
**M004 — Existential witnesses.** Prove a possible encounter in a remaining window using an actual rigorously validated witness or existence theorem, separately from non-exclusion.

<!-- ROADMAP:M005 -->
**M005 — Astronomical instantiation and review.** Compare a real pair against the current scientific literature and observational uncertainty; seek expert scrutiny before any novelty/relevance claim.

## Verification and submission packaging

- **Single CI job/workflow:** [`.github/workflows/comparator.yml`](.github/workflows/comparator.yml), Ubuntu 24.04.
- **Pinned toolchain:** Lean 4.35.0 and Mathlib as declared by `lean-toolchain`, `lakefile.toml` and `lake-manifest.json`.
- **Full-build gate:** `lake build AsteroidPairs Challenge Solution`, with the root `AsteroidPairs.lean` importing every substantive mathematical module.
- **Independent verification:** `lake comparator`, with NanoDa and con-ron, for R001/R002 using `Challenge.lean`, `Solution.lean`, `comparator.json`.
- **Observed verification:** GitHub Actions run [43262922843](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43262922843) passed full build, independent Comparator and static proof checks.
- **Permitted logical axioms:** `propext`, `Quot.sound`, `Classical.choice`. No `sorry`/`admit`/custom `axiom` in substantive proof sources; intentional `sorry` placeholders in standalone Challenge.
- **Review:** no independent mathematical peer review; Palomar submission readiness is provisional.

## Operational/documentation policy

The [README](README.md) documents current verified facts **and** selects the next research step. The roadmap may be revised by GPT-6 **in agreement with Alessandro Odasso**, with each revision recorded. Every merge that adds a result must preserve prior result IDs, update the README's Results and Roadmap, and align this dossier and `formalization.yaml` in the same PR. The CI documentation check enforces the shared registry and protects the cumulative ledger; scientific assessment remains a human responsibility.

## Sources and background

- [Extremely young asteroid pair (458271) 2010 UM26 / 2010 RN221](https://doi.org/10.1051/0004-6361/202244589)
- [Mathlib4](https://github.com/leanprover-community/mathlib4)
- [`spectral_geometry`](https://github.com/alexodas/spectral_geometry), read-only workflow reference
