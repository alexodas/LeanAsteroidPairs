## 4. Building and verification

[↑ Back to table of contents](../README.md#table-of-contents)

### 4.1. Canonical Lean module catalogue

The canonical module is [`AsteroidPairs.lean`](../AsteroidPairs.lean), which imports all substantive sources. Below are the **45 canonical/root Lean files** (the root import module, 42 `AsteroidPairs/` sources, plus the active Challenge and Solution). The two additional **byte-identical Palomar package snapshots** listed after them make **47 tracked Lean files** in total. The 45 canonical/source files are not moved, renamed, deleted or edited.

- [`AsteroidPairs.lean`](../AsteroidPairs.lean) — canonical substantive import root
- [`AsteroidPairs/AdmissibleMotion.lean`](../AsteroidPairs/AdmissibleMotion.lean)
- [`AsteroidPairs/AffineTidalBenchmark.lean`](../AsteroidPairs/AffineTidalBenchmark.lean)
- [`AsteroidPairs/AngularMomentum.lean`](../AsteroidPairs/AngularMomentum.lean)
- [`AsteroidPairs/AngularMomentumBudget.lean`](../AsteroidPairs/AngularMomentumBudget.lean)
- [`AsteroidPairs/AngularMomentumEvolution.lean`](../AsteroidPairs/AngularMomentumEvolution.lean)
- [`AsteroidPairs/AngularSpeedWindow.lean`](../AsteroidPairs/AngularSpeedWindow.lean)
- [`AsteroidPairs/CartesianRegularity.lean`](../AsteroidPairs/CartesianRegularity.lean)
- [`AsteroidPairs/CertifiedForceWindow.lean`](../AsteroidPairs/CertifiedForceWindow.lean)
- [`AsteroidPairs/CertifiedInitialWindow.lean`](../AsteroidPairs/CertifiedInitialWindow.lean)
- [`AsteroidPairs/CertifiedSourceLipschitz.lean`](../AsteroidPairs/CertifiedSourceLipschitz.lean)
- [`AsteroidPairs/ComposedRelativeRegularity.lean`](../AsteroidPairs/ComposedRelativeRegularity.lean)
- [`AsteroidPairs/ConfigurableNG.lean`](../AsteroidPairs/ConfigurableNG.lean)
- [`AsteroidPairs/CorrelatedAdmissibility.lean`](../AsteroidPairs/CorrelatedAdmissibility.lean)
- [`AsteroidPairs/EffectivePotentialGuard.lean`](../AsteroidPairs/EffectivePotentialGuard.lean)
- [`AsteroidPairs/EuclideanGeometry.lean`](../AsteroidPairs/EuclideanGeometry.lean)
- [`AsteroidPairs/ExclusionWindowPrelude.lean`](../AsteroidPairs/ExclusionWindowPrelude.lean)
- [`AsteroidPairs/FinitePointSourceTide.lean`](../AsteroidPairs/FinitePointSourceTide.lean)
- [`AsteroidPairs/ForceRegularityExistence.lean`](../AsteroidPairs/ForceRegularityExistence.lean)
- [`AsteroidPairs/GuardedFirstExit.lean`](../AsteroidPairs/GuardedFirstExit.lean)
- [`AsteroidPairs/JointRegularity.lean`](../AsteroidPairs/JointRegularity.lean)
- [`AsteroidPairs/LocalBoundedness.lean`](../AsteroidPairs/LocalBoundedness.lean)
- [`AsteroidPairs/LocalCylinder.lean`](../AsteroidPairs/LocalCylinder.lean)
- [`AsteroidPairs/LocalExistence.lean`](../AsteroidPairs/LocalExistence.lean)
- [`AsteroidPairs/LocalMotionBridge.lean`](../AsteroidPairs/LocalMotionBridge.lean)
- [`AsteroidPairs/LocalUniqueness.lean`](../AsteroidPairs/LocalUniqueness.lean)
- [`AsteroidPairs/NewtonianGuardedWindow.lean`](../AsteroidPairs/NewtonianGuardedWindow.lean) — R059 substantive proof
- [`AsteroidPairs/NewtonianPointSourceTide.lean`](../AsteroidPairs/NewtonianPointSourceTide.lean)
- [`AsteroidPairs/NewtonianRegularity.lean`](../AsteroidPairs/NewtonianRegularity.lean)
- [`AsteroidPairs/Noncollision.lean`](../AsteroidPairs/Noncollision.lean)
- [`AsteroidPairs/PhaseRegularity.lean`](../AsteroidPairs/PhaseRegularity.lean)
- [`AsteroidPairs/PicardLindelof.lean`](../AsteroidPairs/PicardLindelof.lean)
- [`AsteroidPairs/QuantitativeAnchors.lean`](../AsteroidPairs/QuantitativeAnchors.lean)
- [`AsteroidPairs/QuantitativeNewtonianDerivative.lean`](../AsteroidPairs/QuantitativeNewtonianDerivative.lean)
- [`AsteroidPairs/QuantitativeNewtonianLipschitz.lean`](../AsteroidPairs/QuantitativeNewtonianLipschitz.lean)
- [`AsteroidPairs/RelativeDynamics.lean`](../AsteroidPairs/RelativeDynamics.lean)
- [`AsteroidPairs/ScenarioLocalMotion.lean`](../AsteroidPairs/ScenarioLocalMotion.lean)
- [`AsteroidPairs/SymmetricTraceFreeTide.lean`](../AsteroidPairs/SymmetricTraceFreeTide.lean)
- [`AsteroidPairs/TemporalRegularity.lean`](../AsteroidPairs/TemporalRegularity.lean)
- [`AsteroidPairs/TimeDependentLinearTide.lean`](../AsteroidPairs/TimeDependentLinearTide.lean)
- [`AsteroidPairs/UniformAnchoredFamily.lean`](../AsteroidPairs/UniformAnchoredFamily.lean)
- [`AsteroidPairs/UniformCorrelatedCylinders.lean`](../AsteroidPairs/UniformCorrelatedCylinders.lean)
- [`AsteroidPairs/Windows.lean`](../AsteroidPairs/Windows.lean)
- [`Challenge.lean`](../Challenge.lean) — Mathlib-only R059 Challenge
- [`Solution.lean`](../Solution.lean) — R059 Solution import
- [`palomar/r059-newtonian-exclusion/Challenge.lean`](../palomar/r059-newtonian-exclusion/Challenge.lean) — exact archive copy of root Challenge
- [`palomar/r059-newtonian-exclusion/Solution.lean`](../palomar/r059-newtonian-exclusion/Solution.lean) — exact archive copy of root Solution

### 4.2. Lean toolchain and build

The Lean version is pinned in [`lean-toolchain`](../lean-toolchain), and Mathlib dependencies in [`lake-manifest.json`](../lake-manifest.json).

```bash
python3 scripts/check-repository.py
python3 scripts/check-documentation.py
python3 scripts/check-no-proof-holes.py
lake build AsteroidPairs Challenge Solution
bash scripts/verify-comparator.sh
```

### 4.3. Workflows and independent statement verification

The [Comparator workflow](../.github/workflows/comparator.yml) now performs static repository and documentation checks on every pull request. On source, proof-package, metadata or workflow changes it additionally compiles all Lean modules and runs NanoDa/con-ron comparison. A complete `.lake` cache, keyed to the pinned toolchain/dependencies and substantive source, avoids repeated Mathlib downloads when available; the official Mathlib cache remains the cold-cache fallback. A pull request whose **entire diff against its base is documentation-only** can omit a repeated kernel comparison. This mixed proof-and-documentation pull request still requires full Lean and Comparator checks, including after later documentation edits; changes to scripts or metadata are also treated as verification-relevant. The existing job name and full independent verification of proof-relevant changes are preserved.

The sole target in [`comparator.json`](../comparator.json) is `AsteroidPairs.RelativeModel.euclidean_excludes_close_of_newtonian_initial_certificate` (**R059**). [`Challenge.lean`](../Challenge.lean) imports Mathlib only and faithfully declares the theorem with its expected single placeholder; [`Solution.lean`](../Solution.lean) imports its [substantive proof](../AsteroidPairs/NewtonianGuardedWindow.lean). The substantive source contains no proof holes.

- **R059 substantive source:** [Action #328](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/46980285681), full Lean compile passed.
- **R059 independent Comparator:** [Action #339](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/46986101560), NanoDa and con-ron passed on exact commit `c5bf634ed4eb3b7a1ec4698afd8c546821d7b2f0`.

An independently checked theorem establishes only its mathematical conclusion **under its explicitly stated premises**; it does not certify real ephemerides, an observed asteroid exclusion, mathematical novelty or Palomar registration.

### 4.4. Provenance and Palomar packaging

[`formalization.yaml`](../formalization.yaml) contains the detailed R059 mathematical description, assumptions and scientific scope. Its byte-identical copy is [`palomar/r059-newtonian-exclusion/formalization.yaml`](../palomar/r059-newtonian-exclusion/formalization.yaml); the active [`comparator.json`](../comparator.json) has a byte-identical [submission copy](../palomar/r059-newtonian-exclusion/comparator.json). **The same directory also includes complete byte-identical Challenge.lean and Solution.lean copies.** The root four files remain authoritative for the active workflow; CI rejects any drift. The archived package files are not substituted for or built instead of the canonical root modules. Full historical results and verification records remain in [Appendix A](results-catalogue.md) and [`research-ledger.json`](../research-ledger.json).

The research is directed by Alessandro Odasso; GPT-6 assisted with the Lean formalization. Verification, originality, scientific utility and observation-grounded conclusions are different claims.
