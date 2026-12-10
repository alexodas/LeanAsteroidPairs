## 4. Building and verification

[↑ Back to table of contents](../README.md#table-of-contents)

### 4.1. Canonical Lean module catalogue

The canonical module is [`AsteroidPairs.lean`](../AsteroidPairs.lean), which imports all substantive sources. The **47 substantive Lean files** (the root import module and 46 `AsteroidPairs/` sources) and ten Palomar modules (two active, six historical, two in the prepared candidate) listed below make **57 tracked Lean files** in total. The active Challenge and Solution are maintained only in the selected candidate directory; the previous packages are preserved unchanged.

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
- [`AsteroidPairs/NewtonianEndpointBounds.lean`](../AsteroidPairs/NewtonianEndpointBounds.lean) — M002 endpoint-only Euclidean force bounds (Lean-compiled)
- [`AsteroidPairs/NewtonianLocalTidalBounds.lean`](../AsteroidPairs/NewtonianLocalTidalBounds.lean) — Local radial-angular tidal envelopes and triangular variance (Lean-compiled)
- [`AsteroidPairs/NewtonianMultiscaleBounds.lean`](../AsteroidPairs/NewtonianMultiscaleBounds.lean) — Taylor remainders, triangular interpolation and conditional multiscale precision bracket, angle-parametric enclosure and general contraction (Lean-compiled)
- [`AsteroidPairs/NewtonianGuardedWindow.lean`](../AsteroidPairs/NewtonianGuardedWindow.lean) — R059 substantive proof
- [`AsteroidPairs/NewtonianPointSourceTide.lean`](../AsteroidPairs/NewtonianPointSourceTide.lean)
- [`AsteroidPairs/NewtonianRegularity.lean`](../AsteroidPairs/NewtonianRegularity.lean)
- [`AsteroidPairs/NewtonianSecondDerivative.lean`](../AsteroidPairs/NewtonianSecondDerivative.lean) — consolidated second-derivative and differential-stability proofs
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
- [`palomar/r059-newtonian-exclusion-description-v2/Challenge.lean`](../palomar/r059-newtonian-exclusion-description-v2/Challenge.lean) — historical Mathlib-only R059 Challenge
- [`palomar/r059-newtonian-exclusion-description-v2/Solution.lean`](../palomar/r059-newtonian-exclusion-description-v2/Solution.lean) — historical R059 Solution import

- [`palomar/r105-common-displacement-stability/Challenge.lean`](../palomar/r105-common-displacement-stability/Challenge.lean) — historical upper-bound Challenge
- [`palomar/r105-common-displacement-stability/Solution.lean`](../palomar/r105-common-displacement-stability/Solution.lean) — historical upper-bound Solution
- [`palomar/r109-sharp-common-displacement-stability/Challenge.lean`](../palomar/r109-sharp-common-displacement-stability/Challenge.lean) — historical independently compared optimality Challenge
- [`palomar/r109-sharp-common-displacement-stability/Solution.lean`](../palomar/r109-sharp-common-displacement-stability/Solution.lean) — historical optimality Solution
- [`palomar/r109-sharp-common-displacement-stability-v2/Challenge.lean`](../palomar/r109-sharp-common-displacement-stability-v2/Challenge.lean) — active Mathlib-only common-displacement Challenge
- [`palomar/r109-sharp-common-displacement-stability-v2/Solution.lean`](../palomar/r109-sharp-common-displacement-stability-v2/Solution.lean) — active substantive Solution import
- [`palomar/multiscale-differential-acceleration-enclosure/Challenge.lean`](../palomar/multiscale-differential-acceleration-enclosure/Challenge.lean) — prepared Mathlib-only unified multiscale Challenge (not active)
- [`palomar/multiscale-differential-acceleration-enclosure/Solution.lean`](../palomar/multiscale-differential-acceleration-enclosure/Solution.lean) — prepared substantive Solution import (not active)

### 4.2. Lean toolchain and build commands

[↑ Back to table of contents](../README.md#table-of-contents)

The pinned Lean version is **4.35.0**, specified by [`lean-toolchain`](../lean-toolchain); the exact Mathlib dependency revisions are recorded in [`lake-manifest.json`](../lake-manifest.json). The root [`AsteroidPairs.lean`](../AsteroidPairs.lean) imports the substantive source library, while `Challenge` and `Solution` are the selected theorem's separate Comparator inputs.

From the repository root with `lake`, Lean and Python 3.11 or later available:

```bash
lake exe cache get
python3 scripts/check-repository.py
python3 scripts/check-documentation.py
python3 scripts/test-documentation.py
python3 scripts/test-package-history.py
python3 scripts/check-no-proof-holes.py
lake build AsteroidPairs Challenge Solution
```

The cache command is an **optional speed-up** for acquiring the pinned Mathlib compiled objects. `lake build` is the authoritative full Lean compilation step, not replaced by a cached success. Do **not** run `lake update` during routine verification; altering the toolchain or dependency lockfile is a separate, proof-relevant change requiring a new build and independent comparison.

[`Challenge.lean`](../palomar/r109-sharp-common-displacement-stability-v2/Challenge.lean) intentionally contains **one statement placeholder** (`sorry`) and imports Mathlib only; it is **not** presented as a completed substantive proof. [`Solution.lean`](../palomar/r109-sharp-common-displacement-stability-v2/Solution.lean) imports the real proved theorem from the substantive library. [`scripts/check-no-proof-holes.py`](../scripts/check-no-proof-holes.py) forbids proof holes and extra axioms in substantive source files, whereas the deliberate Challenge placeholder is checked as part of the selected Comparator package. The other repository checks validate metadata, source closure and package integrity.

### 4.3. Palomar and independent statement verification

[↑ Back to table of contents](../README.md#table-of-contents)

One theorem is selected for independent statement comparison. The [active `comparator.json`](../palomar/r109-sharp-common-displacement-stability-v2/comparator.json) names its exact Lean declaration and permitted axioms. The selected `Challenge.lean` and substantive `Solution.lean` are compared through the verification framework, including the independent **NanoDa** and **con-ron** checkers. This verifies the selected statement and supporting definitions under the specified trust boundaries; it is not an observational validation, human peer review or Palomar Registry registration.

The active candidate is kept in [`palomar/r109-sharp-common-displacement-stability-v2/`](../palomar/r109-sharp-common-displacement-stability-v2/formalization.yaml). Its four files — `Challenge.lean`, `Solution.lean`, `comparator.json`, and `formalization.yaml` — are the only authoritative active inputs. There are no tracked or generated root copies. The root [`lakefile.toml`](../lakefile.toml) sets the same library `srcDir` for the Challenge and Solution modules. The Python validators and verification script resolve the active directory from that configuration, so the Lean build and independent Comparator use exactly the selected package. Changing candidates requires updating both Lake library source-directory settings together. Python 3.11 or later is required for its standard TOML parser. Each retained finalized candidate directory, including additional artifacts, is immutable across accepted repository revisions. A new or revised candidate must use a new directory with all required artifacts. The package-history validator compares all tracked paths, modes and contents with the previous Git revision, rejects unauthorized removal, modification or additions, and checks completeness, consistent Lake selection and absence of duplicate root files. With explicit project-lead approval, a superseded draft that was never submitted or registered may be retired in full; authorization is limited to its exact previous file inventory and Git blob identities. The obsolete unpublished description package was retired on that basis; its [previous contents remain recoverable in Git history](https://github.com/alexodas/LeanAsteroidPairs/tree/16f8709f81f13b4201c0abf2a574d4cfddcf2d3c/palomar/r059-newtonian-exclusion). Earlier verification records remain unchanged. It does not assert that historical packages have been freshly recompiled. The selected candidate's additional statement-specific trust-boundary checks remain necessary and must be reviewed when changing the selection. The active v0.4 [`formalization.yaml`](../palomar/r109-sharp-common-displacement-stability-v2/formalization.yaml) presents the same complete scientific summary as the corresponding selected §1.1 subsection, with a one-entry `alignment` pointing to the chosen Lean theorem. The consolidated supporting mathematics belongs to the [scientific detail chapter](main-result-details.md#12-scientific-details-and-supporting-lemmas); historical verification is recorded in §4.3.2 and GitHub Actions, not in the public submission abstract. The validators read the existing scientific references directly, and the sole selected theorem is checked against the Palomar metadata and Comparator configuration.

**Palomar submission paths.** The Lake project remains at the repository root. In the [Palomar submission form](https://submit.palomar-registry.org/), use the root project directory (leave that field blank), the repository-relative Comparator configuration `palomar/r109-sharp-common-displacement-stability-v2/comparator.json`, and metadata path `palomar/r109-sharp-common-displacement-stability-v2/formalization.yaml`. The [official submission guidelines](https://palomar-registry.org/how-to-submit) allow non-default configuration and metadata paths and resolve the selected Lean modules through Lake. Reconfirm these paths and current requirements at submission time. No submission is claimed here.

**Documentation conventions for this repository.** §1.2 uses one `RESULT:Rxxx` HTML comment marker per indexed result, immediately followed by its bold ID and title, backticked exact Lean declaration and relative source link. Chapter 5 uses `ROADMAP:Mxxx` comment markers immediately before the corresponding milestone headings. Each principal §1.1 subsection uses matching `MAIN_RESULT_DESCRIPTION_BEGIN:<exact Lean declaration>` and `MAIN_RESULT_DESCRIPTION_END:<exact Lean declaration>` comment delimiters around its current scientific description. A revision of the selected description is allowed only if its preceding exact description for the same theorem remains in an unchanged candidate archive or the Git history of an explicitly authorized retired draft, with the principal result number unchanged and an active snapshot matching the revised metadata. Unpreserved or unselected description changes remain rejected. The cumulative individually Comparator-checked ID line in §4.3.2 and Actions run links record completed checks; these and all earlier result mappings are checked against Git history. These are repository-specific conventions implementing the general Chapter 6 methodology, not a separate registry.

#### 4.3.1. Newtonian close-approach exclusion on a guarded future window

[Preserved candidate metadata](../palomar/r059-newtonian-exclusion-description-v2/formalization.yaml) · [Lean theorem](../AsteroidPairs/NewtonianGuardedWindow.lean) · [Scientific details](main-result-details.md#12-scientific-details-and-supporting-lemmas)

**Exact historical declaration:** `AsteroidPairs.RelativeModel.euclidean_excludes_close_of_newtonian_initial_certificate` (`AsteroidPairs.NewtonianGuardedWindow`).

**Formal verification record:** the substantive Lean source and the whole library compiled in [Action #328](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/46980285681); the exact selected Mathlib-only Challenge and imported Solution passed **NanoDa and con-ron** comparison in [Action #339](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/46986101560), commit `c5bf634ed4eb3b7a1ec4698afd8c546821d7b2f0`. These are **historically completed checks**, not proof that the current PR head has already finished its fresh verification.

The conditional theorem assumes a full-interval differentiable Newtonian relative solution, time-uniform *Euclidean* external force and spatial Lipschitz bounds, and geometric clearance. Two strict sufficient inequalities yield a guarded first-exit window and an angular-momentum exclusion of every separation at or below the selected radius. Mutual central Newtonian gravity contributes no torque. No specific observed asteroid pair, fully certified ephemeris or speed advantage follows automatically. The candidate is **formally proved and independently compared, but not accepted or registered by Palomar**, and no independent human scientific review is claimed.

#### 4.3.2. Historical verification record

The cumulative scientific references in §1.2 are the canonical result-to-source mappings. At the present consolidation all R001–R109 have recorded Lean compilation. The independently checked statements are distinguished from results with compilation records only. R059, R105 and R109 are independently checked selections. R109 remains the active theorem in the revised editorial candidate; its full build and independent comparison succeeded in [Action #411](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/47454731510) at commit `558839af0876ba6903ac4e4eaa20e35eb65bf4a9`. Historical checks do not imply a fresh pass on the current head.

**Endpoint-force intermediate declarations.** The four declarations in [NewtonianEndpointBounds.lean](../AsteroidPairs/NewtonianEndpointBounds.lean) compiled in the full Lean build in [Action #417](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/48531901756), commit `e84338b60bd6e041215441b1d655034d727db246`. Static checks and independent NanoDa and con-ron comparison of the unchanged selected R109 statement also succeeded. These new declarations have not individually been Comparator-selected or consolidated into Chapter 1.

**Local-geometry intermediate declarations.** The four declarations in [NewtonianLocalTidalBounds.lean](../AsteroidPairs/NewtonianLocalTidalBounds.lean) compiled in [Action #419](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/48541876215), commit `b1b580d3da78b49d0c3683d0391c1722fe412978`. The static checks and independent comparison of the unchanged selected R109 statement succeeded. The four new declarations were not individually Comparator-selected.

**Multiscale precision intermediate theorem.** All supporting declarations and `physicalCommonDisplacementResidual_octagonal_precision` in [NewtonianMultiscaleBounds.lean](../AsteroidPairs/NewtonianMultiscaleBounds.lean) compiled in [Action #422](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/48556615131), commit `99767529965fe680ed8927578d5f070e7f9c5dd0`. Static checks passed. The independent Comparator was deliberately skipped under the approved draft-development policy; this run is not an independent comparison. No new principal result or candidate package was selected.

**Intersection and midpoint corollaries.** The declarations `physicalCommonDisplacementResidual_sSup_le_R109` and `certifiedPrecision_intersect_and_midpoint` compiled in [Action #423](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/48560270132), commit `c2134b430acf4363cba41c0933600e4ad0c2b4d9`. Static checks passed; the Comparator was skipped in draft-development mode. The experiment is a separate exact-arithmetic calculation, not part of the Lean proof.

**Finite-sample and tolerance corollaries.** The finite-sample octagonal theorem and the four contraction, tolerance, interval and improvement lemmas from §2.2.8 compiled in [Action #426](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/48566660719), commit `54657204af8f0f80aa3751a4a9c52d58ace3d30e`. Static checks passed; the Comparator was skipped in draft-development mode. The equal-tolerance numerical comparison is not part of the Lean proof.

**Angle-parametric self-similar precision.** The declarations `physicalCommonDisplacementResidual_selfSimilar_cos_precision` and `physicalDifferentialAcceleration_selfSimilar_precision` compiled in [Action #428](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/48570937311), commit `e82c72e9a5191d4b8cf19b2e91735757f15b6de6`. Static checks passed; the Comparator was skipped in draft-development mode. The circular boundary extension is not part of these verified statements.

**Unified enclosure and contraction.** The declaration `physicalDifferentialAcceleration_selfSimilar_contraction` compiled in [Action #430](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/48575235644), commit `e0b44eeb38b2802ca64100dfe353030254e6eb80`. Static checks passed, the full Lean build succeeded, and the independent Comparator was skipped in draft-development mode. The project lead requested preparation of a separate four-file candidate package at [`palomar/multiscale-differential-acceleration-enclosure/`](../palomar/multiscale-differential-acceleration-enclosure/formalization.yaml). The Challenge reproduces the exact two field definitions and unified theorem signature, with only the required statement placeholder; the Solution imports the substantive module. The package is prepared but not selected in Lake, and has not been independently compared. The registered R109 package remains active and unchanged. Activation, statement-specific trust-boundary review, independent verification and scientific consolidation are separate steps.

**Individually Comparator-checked results (cumulative):** R001, R002, R004, R005, R007, R009, R011, R015, R053, R058, R059, R105, R109.

At this consolidation the remaining 96 indexed results have compilation records but were not individually selected for Comparator. The cumulative list records completed individual checks only; update it only after successful verification.

- R011–R015: Euclidean norm-consistency build [run 43282656741](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43282656741); R015 individually compared through Action #202.
- R049–R052: Lean compilation in [Action #177](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43781856252), [#183](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43824533967), [#187](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43829253086) and [#192](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43838830748), respectively; the same runs rechecked R015 rather than individually selecting those four results.
- R053: Lean compilation in [Action #199](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43846698556); independent NanoDa/con-ron comparison in [#215](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43869352070) and the Mathlib-only Challenge in [#241](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43879553122) before PR #41 merged.
- R054–R057: Lean compilation in [Action #259](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43899057095); only R053 was independently compared in that run.
- R058: Lean compilation in [Action #272](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43932517629), independent NanoDa/con-ron checks in [#293](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43942971651) and [#299](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43946359990) before PR #44 merged. R058 is now historical.
- R059: see §4.3.1 for Actions #328 and #339.

**Historical development of A:** A.1–A.4 in [§2.2.1](https://github.com/alexodas/LeanAsteroidPairs/blob/d4f4476ccc09bb36d75d5bb2d265f713a2ccb49d/docs/work-in-progress.md#221-twice-differentiable-newtonian-field-and-sharp-diagonal-geometry) compiled successfully in [run 47380736858](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/47380736858), commit `e2dfc33554075edcc2b3e39542bef03912ab6f37`, with 9,095 build jobs. The same run passed the repository, documentation, package-history and proof-hole checks and the independent NanoDa and con-ron comparison of the existing selected R059 statement (con-ron accepted 22,503 declarations). The four new preparatory declarations were kernel-checked by the Lean build, not individually selected for Comparator. At that historical stage they remained in Chapter 2. They have now been consolidated; the cumulative independently compared list is unchanged.

**Actual physical first derivative:** A.5–A.7 in [§2.2.2](https://github.com/alexodas/LeanAsteroidPairs/blob/d4f4476ccc09bb36d75d5bb2d265f713a2ccb49d/docs/work-in-progress.md#222-exact-first-fréchet-derivative-in-physical-euclidean-space) compiled successfully in [run 47412255465](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/47412255465), commit `8343584295af228fd1a6ada95407f0277834b6c4` (9,095 build jobs). Static repository and documentation checks passed, and the unchanged selected R059 statement was accepted by con-ron (22,503 declarations), NanoDa and the default Lean kernel. A.5–A.7 are compiled intermediate results only; the cumulative independently compared list is unchanged. The new module emitted non-blocking Lean linter/deprecation warnings; these are not proof failures. No consolidation or new Comparator selection has taken place.

**Actual physical second derivative:** A.8–A.12 in [§2.2.3](https://github.com/alexodas/LeanAsteroidPairs/blob/d4f4476ccc09bb36d75d5bb2d265f713a2ccb49d/docs/work-in-progress.md#223-exact-second-fréchet-derivative-in-physical-euclidean-space) compiled successfully in [run 47415725953](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/47415725953), commit `9955078cec42baacd5b7747737d7c73a7987ef37` (9,095 build jobs). Repository, documentation, package-history and proof-hole checks passed. The existing R059 selection was accepted by con-ron (22,503 declarations), NanoDa and the default Lean kernel. The new declarations were compiled by Lean, not individually Comparator-selected. Non-blocking warnings remain. The full sharp operator-norm theorem is still in development; no new result IDs or Comparator selection have been consolidated.

**Sharp physical second-derivative norm:** A.13–A.19 in [§2.2.4](https://github.com/alexodas/LeanAsteroidPairs/blob/d4f4476ccc09bb36d75d5bb2d265f713a2ccb49d/docs/work-in-progress.md#224-exact-induced-euclidean-norm-of-the-second-derivative) compiled successfully in [run 47430436090](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/47430436090), commit `35ce9f41520ad4a0ac79ca31b7d05e9e1d40d9cb` (9,095 build jobs). Static checks and the unchanged R059 Comparator selection passed (con-ron accepted 22,503 declarations, NanoDa and the default Lean kernel also accepted the solution). The workflow's disk-space reclamation step succeeded, preserving all verification steps. New declarations are Lean-compiled intermediate results, not individually Comparator-selected. Non-blocking warnings remain. The 59 consolidated result IDs are unchanged.

**Completion of A and endpoint geometry for B:** A.20–A.22 and B.1–B.3 in [§2.2.5](https://github.com/alexodas/LeanAsteroidPairs/blob/d4f4476ccc09bb36d75d5bb2d265f713a2ccb49d/docs/work-in-progress.md#225-exact-local-norm-for-an-arbitrary-fixed-source) and [§2.2.6](https://github.com/alexodas/LeanAsteroidPairs/blob/d4f4476ccc09bb36d75d5bb2d265f713a2ccb49d/docs/work-in-progress.md#226-endpoint-geometry-for-global-tidal-stability) compiled successfully in [run 47435363558](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/47435363558), commit `2c69fc9e6b08f79aed1d1394fdc92f597b89d50d` (9,095 build jobs). Static checks and the unchanged R059 Comparator selection passed (con-ron accepted 22,503 declarations, NanoDa and the default Lean kernel accepted the solution). Non-blocking warnings remain. These new declarations have not been individually Comparator-selected, and no new result IDs have been consolidated.

**Weighted reflection geometry for B:** B.4–B.8 in [§2.2.7](https://github.com/alexodas/LeanAsteroidPairs/blob/d4f4476ccc09bb36d75d5bb2d265f713a2ccb49d/docs/work-in-progress.md#227-weighted-reflection-estimates-for-the-actual-tidal-tensor) compiled successfully in [run 47438416102](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/47438416102), commit `f6717a2d4c0d50d09a8b4159d79c40b460cb217d` (9,095 build jobs). Static checks and the unchanged R059 Comparator selection passed (con-ron accepted 22,503 declarations, NanoDa and the default Lean kernel accepted the solution). Non-blocking warnings remain. These new declarations have not been individually Comparator-selected, and no new result IDs have been consolidated.

**Global endpoint-only tidal bound:** B.9–B.14 in [§2.2.8](https://github.com/alexodas/LeanAsteroidPairs/blob/d4f4476ccc09bb36d75d5bb2d265f713a2ccb49d/docs/work-in-progress.md#228-global-upper-bound-for-the-actual-tidal-operator) compiled successfully in [run 47442442157](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/47442442157), commit `4363eca5c95b60b200095c94ccdb9ad224961636` (9,095 build jobs). Static checks and the unchanged R059 Comparator selection passed (con-ron accepted 22,503 declarations, NanoDa and the default Lean kernel accepted the solution). Non-blocking warnings remain. These new declarations have not been individually Comparator-selected, and no new result IDs have been consolidated.

**Optimality of the global tidal coefficient:** B.15–B.19 in [§2.2.9](https://github.com/alexodas/LeanAsteroidPairs/blob/d4f4476ccc09bb36d75d5bb2d265f713a2ccb49d/docs/work-in-progress.md#229-universal-optimality-of-the-global-tidal-coefficient) compiled successfully in [run 47444035378](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/47444035378), commit `8739d6307ec2f23735cb5e3fb3f4f796e0e5500b` (9,095 build jobs). Static checks and the unchanged R059 Comparator selection passed (con-ron accepted 22,503 declarations, NanoDa and the default Lean kernel accepted the solution). Non-blocking warnings remain. These new declarations have not been individually Comparator-selected, and no new result IDs have been consolidated.

The [pre-migration technical record](https://github.com/alexodas/LeanAsteroidPairs/blob/d5b968c72f5989dba6b1fed8c5bd1bbd6f76eec7/research-ledger.json) remains available at its immutable Git commit, preserving the original per-result verification qualifications, exact run/commit history and milestone metadata without a duplicate active ledger. For new results, record specific evidence here and in GitHub Actions; a compiled lemma is not automatically an independently compared theorem. The documentation validator preserves prior result mappings, individually Comparator-checked IDs and recorded Actions run links by comparison with Git history; its regression tests deliberately remove or alter such entries to check that the validator detects the loss. These are consistency checks, not new kernel verification.

#### 4.3.3. Sharp common-displacement stability of Newtonian differential acceleration

**Exact selected declaration:** `AsteroidPairs.physicalNewtonianAcceleration_translated_commonDisplacement_optimal` (`AsteroidPairs.NewtonianSecondDerivative`). The 46 new declarations R060–R105 compiled in [Action #407](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/47446889542), commit `d4f4476ccc09bb36d75d5bb2d265f713a2ccb49d`, which independently compared R059. [Action #409](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/47450906382), commit `bcb36c69f360ef6e09e700f2991cc83a091f731d`, compiled all substantive proofs, including R106–R109 (radial acceleration, scalar second difference, counterexample, and combined theorem), and passed NanoDa and con-ron for the previous R105 selection. Both prior packages remain unchanged. The Mathlib-only Challenge copies the exact field and combined theorem signature; the Solution imports the substantive proof. [Action #410](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/47453162639), commit `4b84e01b3618287b8b265ad41d665c57db30c78c`, passed the full Lean build and independent NanoDa and con-ron comparison of R109 (con-ron accepted 30,331 declarations). The [verified candidate](../palomar/r109-sharp-common-displacement-stability/formalization.yaml) is retained unchanged. The new editorial candidate has identical mathematical statements, definitions and Comparator configuration, with additional Challenge documentation and corrected metadata classifications and bibliography. Fresh verification of that editorial candidate succeeded in [Action #411](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/47454731510), commit `558839af0876ba6903ac4e4eaa20e35eb65bf4a9`, with the full Lean build and independent NanoDa and con-ron steps completed. The selected statement is registered as [PALOMAR-2026-12-05-000030 (version 1)](https://palomar-registry.org/entry.html?id=PALOMAR-2026-12-05-000030&version=1), as recorded in the README. Registration is distinct from specialist assessment.

**Pre-merge audit corrections.** The original draft displayed 40 newly introduced result identifiers without the leading zero. The canonical spellings are R060–R099; the same declarations, source links and ordering are retained. The validator now rejects malformed result markers, with regression tests. No existing accepted result was renumbered. The new package retains the previously compared statement and archives the verified candidate unchanged.

**Authorized pre-merge completion.** The project lead authorized completing the same research cycle and replacing the provisional upper-bound-only principal statement in §1.1.2 with the stronger combined theorem before merging PR #50. The section number, all previously indexed declarations (including R105), and the previous exact description in [the archived candidate](../palomar/r105-common-displacement-stability/formalization.yaml) are preserved. This is not a general exception allowing removal of accepted principal results.

### 4.4. Human direction and AI-generated mathematics

[↑ Back to table of contents](../README.md#table-of-contents)

**Human research direction and AI-generated formal mathematics are distinct.** Alessandro Odasso conceived and directs the scientific questions, objectives and research programme, and is the responsible repository maintainer. According to the documented workflow, **OpenAI ChatGPT generated the theorem formulations, formal mathematical proof development and Lean code under his direction**. This is more precise than saying only that the work was “AI-assisted”; it does **not** imply that the maintainer independently authored or mathematically verified the Lean proofs.

The substantive Lean/Mathlib proofs have been machine-checked. The selected complete statement and the earlier selections have passed NanoDa and con-ron. The revised editorial candidate passed the full build and independent comparison in Action #411, as recorded in §4.3.3. These are formal verification processes, not independent human specialist peer review. They do not establish mathematical priority, scientific relevance, observational validity, effectiveness of the proposed certificate as software, or Palomar Registry acceptance. Authorship, direction, automation and the absence of independent human review are documented separately in [`formalization.yaml`](../palomar/r109-sharp-common-displacement-stability-v2/formalization.yaml) under `project`, `sources`, `automation`, `review` and `acknowledgements`.

### 4.5. Running independent verification

[↑ Back to table of contents](../README.md#table-of-contents)

After obtaining a **successful full Lean build** under §4.2, run the independent statement comparison on a supported Linux environment with a correctly configured **Bubblewrap sandbox** and the pinned Lean toolchain's Comparator binaries:

```bash
bash scripts/verify-comparator.sh
```

[`scripts/verify-comparator.sh`](../scripts/verify-comparator.sh) checks that `bwrap`, `lake`, `lean`, `leanexport`, `leanchecker`, `nanoda_bin` and `con-ron` are available. It then generates a **temporary Comparator configuration**, adding the external NanoDa and con-ron checkers without editing the tracked `comparator.json`, and invokes `lake comparator`. An exported-declaration diagnostic is printed if comparison fails; **a failure is not a successful verification**, irrespective of whether the substantive Lean code compiles.

The [GitHub Actions workflow](../.github/workflows/comparator.yml) performs the static repository/documentation/proof-hole checks and documentation and package-history regression tests on **every PR run**. It compares the PR head to its merge base with `main`; if **any** proof-relevant input changes in the full PR (including Lean files, metadata, scripts or workflow), it compiles `AsteroidPairs`, `Challenge` and `Solution`. The normal verification mode installs the sandbox and runs the independent Comparator. During the explicitly authorized draft development of the multiscale theorem on `roadmap-direct-theorem-bridge`, independent comparison of the unchanged selected candidate is omitted while all static checks and the full Lean build remain mandatory. This exception is limited to that draft branch and does not apply when Palomar packages, pinned dependencies, metadata, scripts or other workflow files change. Transition to ready for review triggers a fresh full build and independent comparison, even if the draft's Lean checks passed. A manual workflow run can request the complete build and optionally omit the independent comparison. No omitted comparison is a pass, and full independent verification of the finalized selected theorem remains required before promotion or merge. Documentation-only PRs may perform only static checks.

The workflow restores cached **pinned** Lake/Mathlib artifacts when available and otherwise fetches the official Mathlib cache. Reuse of compiled dependency files reduces repeated downloads but does **not replace** the requested source build, the checked source closure, or the independent statement comparison. The current head's completed [GitHub Actions results](https://github.com/alexodas/LeanAsteroidPairs/actions) and the historical verification record in §4.3.2 are the appropriate evidence for specific claims, not the general existence of a green badge on an unrelated commit.

The cumulative principal research statements, complete mathematical hypotheses and scientific limitations remain in [Chapter 1](../README.md#1-research-overview-and-main-results) and its [scientific detail chapter](main-result-details.md). **Verification establishes correctness of the conditional implication, not that any real pair has been excluded.**
