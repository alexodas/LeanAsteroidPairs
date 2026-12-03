## 4. Building and verification

[↑ Back to table of contents](../README.md#table-of-contents)

### 4.1. Canonical Lean module catalogue

The canonical module is [`AsteroidPairs.lean`](../AsteroidPairs.lean), which imports all substantive sources. Below are the **45 canonical/root Lean files** (the root import module, 42 `AsteroidPairs/` sources, plus the active Challenge and Solution). The two additional **byte-identical Palomar package snapshots** listed after them make **47 tracked Lean files** in total. The two copied Palomar Lean files are package snapshots, not additional mathematical modules or independently selected proofs.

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

### 4.2. Lean toolchain and build commands

[↑ Back to table of contents](../README.md#table-of-contents)

The pinned Lean version is **4.35.0**, specified by [`lean-toolchain`](../lean-toolchain); the exact Mathlib dependency revisions are recorded in [`lake-manifest.json`](../lake-manifest.json). The root [`AsteroidPairs.lean`](../AsteroidPairs.lean) imports the substantive source library, while `Challenge` and `Solution` are the selected theorem's separate Comparator inputs.

From the repository root with `lake`, Lean and Python 3 available:

```bash
lake exe cache get
python3 scripts/check-repository.py
python3 scripts/check-documentation.py
python3 scripts/check-no-proof-holes.py
lake build AsteroidPairs Challenge Solution
```

The cache command is an **optional speed-up** for acquiring the pinned Mathlib compiled objects. `lake build` is the authoritative full Lean compilation step, not replaced by a cached success. Do **not** run `lake update` during routine verification; altering the toolchain or dependency lockfile is a separate, proof-relevant change requiring a new build and independent comparison.

[`Challenge.lean`](../Challenge.lean) intentionally contains **one statement placeholder** (`sorry`) and imports Mathlib only; it is **not** presented as a completed substantive proof. [`Solution.lean`](../Solution.lean) imports the real proved theorem from the substantive library. [`scripts/check-no-proof-holes.py`](../scripts/check-no-proof-holes.py) forbids proof holes and extra axioms in substantive source files, whereas the deliberate Challenge placeholder is checked as part of the selected Comparator package. The other repository checks validate metadata, source closure and package integrity.

### 4.3. Palomar and independent statement verification

[↑ Back to table of contents](../README.md#table-of-contents)

One theorem is selected for independent statement comparison. The [root `comparator.json`](../comparator.json) names its exact Lean declaration and permitted axioms. The selected `Challenge.lean` and substantive `Solution.lean` are compared through the verification framework, including the independent **NanoDa** and **con-ron** checkers. This verifies the selected statement and supporting definitions under the specified trust boundaries; it is not an observational validation, human peer review or Palomar Registry registration.

The complete candidate is kept in [`palomar/r059-newtonian-exclusion/`](../palomar/r059-newtonian-exclusion/formalization.yaml). All **four** root files, `Challenge.lean`, `Solution.lean`, `comparator.json`, and `formalization.yaml`, have byte-identical copies there. CI checks the equality; the active build uses the **root** copies, and the package copies do not define additional independently selected statements. The v0.4 [`formalization.yaml`](../formalization.yaml) presents the same complete scientific summary as the Main Result, with a one-entry `alignment` pointing to the chosen Lean theorem. The consolidated supporting mathematics belongs to the [scientific detail chapter](main-result-details.md#12-scientific-details-and-supporting-lemmas); historical verification and stable result mappings remain in the machine-readable [ledger](../research-ledger.json), not in the public submission abstract. The ledger is an input to the repository and documentation validators, not a separate scientific narrative.

#### 4.3.1. Newtonian close-approach exclusion on a guarded future window

[Selected candidate metadata](../palomar/r059-newtonian-exclusion/formalization.yaml) · [Lean theorem](../AsteroidPairs/NewtonianGuardedWindow.lean) · [Scientific details](main-result-details.md#12-scientific-details-and-supporting-lemmas)

**Exact selected declaration:** `AsteroidPairs.RelativeModel.euclidean_excludes_close_of_newtonian_initial_certificate` (`AsteroidPairs.NewtonianGuardedWindow`).

**Formal verification record:** the substantive Lean source and the whole library compiled in [Action #328](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/46980285681); the exact selected Mathlib-only Challenge and imported Solution passed **NanoDa and con-ron** comparison in [Action #339](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/46986101560), commit `c5bf634ed4eb3b7a1ec4698afd8c546821d7b2f0`. These are **historically completed checks**, not proof that the current PR head has already finished its fresh verification.

The conditional theorem assumes a full-interval differentiable Newtonian relative solution, time-uniform *Euclidean* external force and spatial Lipschitz bounds, and geometric clearance. Two strict sufficient inequalities yield a guarded first-exit window and an angular-momentum exclusion of every separation at or below the selected radius. Mutual central Newtonian gravity contributes no torque. No specific observed asteroid pair, fully certified ephemeris or speed advantage follows automatically. The candidate is **formally proved and independently compared, but not accepted or registered by Palomar**, and no independent human scientific review is claimed.

### 4.4. Human direction and AI-generated mathematics

[↑ Back to table of contents](../README.md#table-of-contents)

**Human research direction and AI-generated formal mathematics are distinct.** Alessandro Odasso conceived and directs the scientific questions, objectives and research programme, and is the responsible repository maintainer. According to the documented workflow, **OpenAI ChatGPT generated the theorem formulations, formal mathematical proof development and Lean code under his direction**. This is more precise than saying only that the work was “AI-assisted”; it does **not** imply that the maintainer independently authored or mathematically verified the Lean proofs.

The substantive Lean/Mathlib proofs have been machine-checked, and the selected statement has independently passed the NanoDa and con-ron Comparator checks. These are formal verification processes, not independent human specialist peer review. They do not establish mathematical priority, scientific relevance, observational validity, effectiveness of the proposed certificate as software, or Palomar Registry acceptance. Authorship, direction, automation and the absence of independent human review are documented separately in [`formalization.yaml`](../formalization.yaml) under `project`, `sources`, `automation`, `review` and `acknowledgements`.

### 4.5. Running independent verification

[↑ Back to table of contents](../README.md#table-of-contents)

After obtaining a **successful full Lean build** under §4.2, run the independent statement comparison on a supported Linux environment with a correctly configured **Bubblewrap sandbox** and the pinned Lean toolchain's Comparator binaries:

```bash
bash scripts/verify-comparator.sh
```

[`scripts/verify-comparator.sh`](../scripts/verify-comparator.sh) checks that `bwrap`, `lake`, `lean`, `leanexport`, `leanchecker`, `nanoda_bin` and `con-ron` are available. It then generates a **temporary Comparator configuration**, adding the external NanoDa and con-ron checkers without editing the tracked `comparator.json`, and invokes `lake comparator`. An exported-declaration diagnostic is printed if comparison fails; **a failure is not a successful verification**, irrespective of whether the substantive Lean code compiles.

The [GitHub Actions workflow](../.github/workflows/comparator.yml) performs the three static repository/documentation/proof-hole checks on **every PR run**. It compares the PR head to its merge base with `main`; if **any** proof-relevant input changes in the full PR (including Lean files, metadata, scripts or workflow), it compiles `AsteroidPairs`, `Challenge` and `Solution`, installs the sandbox and runs the independent Comparator. Documentation-only PRs may perform only static checks. A manual workflow run can request the complete build and optionally omit the independent comparison; such a manual omission must not be reported as a Comparator pass.

The workflow restores cached **pinned** Lake/Mathlib artifacts when available and otherwise fetches the official Mathlib cache. Reuse of compiled dependency files reduces repeated downloads but does **not replace** the requested source build, the checked source closure, or the independent statement comparison. The current head's completed [GitHub Actions results](https://github.com/alexodas/LeanAsteroidPairs/actions) and the [technical research ledger](../research-ledger.json) are the appropriate evidence for specific claims, not the general existence of a green badge on an unrelated commit.

The main research statement, complete mathematical hypotheses and scientific limitations remain in [Chapter 1](../README.md#1-research-overview-and-main-result) and its [scientific detail chapter](main-result-details.md). **Verification establishes correctness of the conditional implication, not that any real pair has been excluded.**
