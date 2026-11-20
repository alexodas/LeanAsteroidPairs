# LeanAsteroidPairs

**Formal verification in Lean 4 of asteroid-pair convergence and exclusion windows under gravitational and non-gravitational perturbations.**

## Executive summary

**LeanAsteroidPairs is an AI-developed mathematical formalization project led by a human research question.** Alessandro Odasso proposed the research direction and guides the project to investigate what large language models (LLMs) can contribute to scientific research. **OpenAI GPT-6** formulated and formalized the current conditional theorems in Lean 4, and prepared the initial verification infrastructure in response to that direction. Odasso remains the human project lead and is responsible for deciding how the research proceeds.

The scientific goal is to determine when two asteroids **could** have approached at sufficiently small separation and relative speed, and when such convergence can be **rigorously excluded**, given uncertainties in the observed states, mutual masses, planetary gravity, and non-gravitational (NG) vector accelerations. The motivating example is the very young asteroid pair [(458271) 2010 UM26 / 2010 RN221](https://doi.org/10.1051/0004-6361/202244589). The proposed approach seeks universal certificates for sets of admissible trajectories rather than inferences drawn only from sampled numerical “clones.” The downstream M006 target is an uncertainty-aware common-origin decision interface; posterior probabilities, if estimated, require a separately calibrated statistical model and cannot be equated with formal dynamical certificates.


## Palomar submission focus — R058 (independently verified)

The **single theorem currently selected for a future Palomar submission**, merged through PR #44, is
`AsteroidPairs.CorrelatedRelativeAdmissibility.uniform_force_lipschitz_explicit_of_anchors`
(**R058**), proved in [`AsteroidPairs/QuantitativeNewtonianLipschitz.lean`](AsteroidPairs/QuantitativeNewtonianLipschitz.lean).
The substantive proof compiled in [Action #272](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43932517629).
**The R058-selected single-file Challenge/Solution passed both independent NanoDa and con-ron kernel checks in [Action #293](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43942971651)**, on exact commit
`60cc27d3e07f5b73004755742c862b14562bd9ee`.
All Action #293 jobs/steps, including full Lean build, source/metadata checks and the Comparator, succeeded. The final PR #44 head (commit `565776b00487cb7b746df7a7d722c529542a83c6`) also passed every step of [Action #299](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43946359990), including both independent kernels, before PR #44 merged into `main` on 16 November 2026 at 20:19 UTC.

**Mathematical claim.** For an arbitrary set of complete jointly correlated
physical scenarios, with fixed finite modeled source count `N`,
a shared nonnegative gravitational parameter cap `M`, a caller-supplied
certified positive geometric clearance `d`, and assumed all-times
source-center enclosures near finitely many nominal anchors,
the exact nonlinear Newtonian *differential* source-force sum has
one **explicit** spatial Lipschitz coefficient `10*N*M/d³`
in the Cartesian/Pi norm. This bound follows from the actual
inverse-cube field derivative, Cauchy–Schwarz, a conservative
three-dimensional norm conversion, convex-domain mean-value
control and exact finite-source summation. It does **not assume**
a supplied unit-field Lipschitz constant.

**Why uniformity matters.** Once the stated common source-clearance,
finite-anchor enclosure, fixed-source-count and gravitational-parameter
bounds are certified for a family, the **same** explicit coefficient
controls spatial variations of the exact differential force at every
admitted time and for every admitted scenario on its specified position
ball. The bound depends on `d`, `N` and `M`, **not on the number of
scenarios**: even an infinite correlated family needs no separate
scenario-by-scenario choice of a Lipschitz constant. Conversely,
`d`, `N` and `M` alone are not sufficient to invoke the theorem:
the shared anchor and all-times enclosure hypotheses must also hold.
The factor 10 is a conservative, formally verified upper bound, not
an optimal coefficient or a claim of numerical efficiency.

**Limits.** The gravitational parameter cap, finite-anchor
separation certificate, source count and time-dependent enclosures
are hypotheses, not numerically validated ephemerides. Empty
scenario families, zero source count and empty time balls are
allowed. The theorem proves neither a common ODE solution
lifespan nor complete omitted-source/NG perturbation budgets,
a real asteroid-pair convergence/exclusion, an efficient
numerical algorithm or scientific novelty. The factor 10 is
conservative, not claimed optimal. Astronomical calibration
and independent scientific assessment remain open.

**Provenance.** Alessandro Odasso initiated and directs the
research; GPT-6 developed this formal theorem and Lean proof.
The Action #293 independent-kernel result checks consistency
of the formal proof against its exact one-file Challenge,
not originality, peer-review acceptance or physical applicability.
**PR #44 was merged into `main` on 16 November 2026 (20:19 UTC), after the successful exact-head Action #299. No external Palomar submission or Registry acceptance is claimed.** This documentation-only follow-up does not alter the selected theorem, its hypotheses, or the proof.

## Audience and scientific relevance

### Who may find this useful, and why?

| Audience / community | Potential interest |
| --- | --- |
| **Celestial mechanics, minor-planet and asteroid-pair researchers** | Rigorous limits on candidate separation epochs, with transparent physical assumptions and explicit mass/NG uncertainty. |
| **Validated numerics and dynamical-systems researchers** | Proof certificates that exclude entire ranges of possible histories rather than sampling finite ensembles. |
| **Lean, Mathlib, and formal-methods communities** | An applied testbed for formal verification of differential dynamics, uncertainty bounds, and independently checked scientific certificates. |
| **AI-for-science and research-methodology community** | A documented experiment in which an LLM proposes and formalizes mathematics within a research program directed by a human investigator. |

**Novelty and relevance are explicitly open questions.** Neither the human author nor GPT-6 claims mathematical priority, a new astronomical discovery, or publication-level significance. Automatic novelty/relevance assessments may inform the investigation, but **the scientific community, through critical expert assessment and peer review, will determine any actual novelty and relevance**. Lean checks logical validity relative to formal assumptions; it does not establish originality or whether a physical model faithfully represents nature.

**Provenance for Palomar:** `formalization.yaml` focuses exclusively on the selected **R058** theorem merged via PR #44 (independently verified in Actions #293 and #299) and identifies its original Lean proof development as `original-proof`/`other`, **not** as a claim of mathematical novelty or priority. Other Lean results and their historical verification remain documented in the README and `research-ledger.json`, not in the registry abstract. The published UM26/RN221 study supplies observational background; Mathlib is a software dependency, and `spectral_geometry` was used only as a workflow reference.

## Comparator selection

**Sole active target: R058**, selected in [`comparator.json`](comparator.json):
`AsteroidPairs.CorrelatedRelativeAdmissibility.uniform_force_lipschitz_explicit_of_anchors`.
[`Challenge.lean`](Challenge.lean) is a Mathlib-only single file
with the actual Newtonian inverse-cube force, finite differential-force
sum, correlated physical scenario structures, explicitly defined
clearance coefficient and exact theorem statement. The only Challenge
`sorry` is the target placeholder. [`Solution.lean`](Solution.lean)
imports the substantive R058 theorem proof with no proof holes.
Two previously validated Lean reducibility-height annotations mirror
import boundaries without changing the physical definitions,
the theorem or the permitted axioms.

**R058 passed individual NanoDa and con-ron Comparator checking
in [Action #293](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43942971651)**
(run `43942971651`), commit `60cc27d3e07f5b73004755742c862b14562bd9ee`.
The same run passed all full library, Challenge/Solution,
source-coverage and metadata checks.

**R053 remains historical:** The earlier selected theorem
`AsteroidPairs.CorrelatedRelativeAdmissibility.exists_uniform_arbitrary_family_anchored_lipschitz`
passed independent checks in Actions #215/#220 and the previous one-file
Mathlib-only challenge in [Action #241](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43879553122).
Its proof is preserved. R015 and other earlier individually checked
theorems retain their historical verification records;
Action #293 independently selected **R058 alone**.

This formal verification does not validate observed asteroid-pair
inputs, establish mathematical novelty or constitute Palomar acceptance.

## Results acquired and under verification — cumulative research ledger

This section preserves all 58 compiled results, their exact Lean sources and individual verification histories. **Keep prior entries when adding future results**, distinguishing a mathematical implication, a compiled lemma, an independently checked statement, and a physically instantiated certificate.

<!-- RESULT:R001 -->
### R001 — Conditional angular-momentum exclusion

An initial angular-momentum margin and a bound on its variation exclude an encounter that is both close and slow.

**Why useful:** Core test for excluding encounter windows. **Limit:** Conditional: no observational input yet.

**Lean:** `AsteroidPairs.no_close_slow_from_angular_budget` · **Source:** [`AsteroidPairs/AngularMomentum.lean`](AsteroidPairs/AngularMomentum.lean).

<!-- RESULT:R002 -->
### R002 — Uniform exclusion across admissible models

Extends R001 to every member of an abstract admissible family.

**Why useful:** Supports conclusions valid across uncertain models. **Limit:** The modeled family needs physical justification.

**Lean:** `AsteroidPairs.no_close_slow_for_all_models` · **Source:** [`AsteroidPairs/AngularMomentum.lean`](AsteroidPairs/AngularMomentum.lean).

<!-- RESULT:R003 -->
### R003 — Containment of event times in candidate windows

Every non-excluded event time must belong to a remaining candidate window.

**Why useful:** Organizes window searches. **Limit:** Does not prove an event exists there.

**Lean:** `AsteroidPairs.event_times_subset_candidate_windows` · **Source:** [`AsteroidPairs/Windows.lean`](AsteroidPairs/Windows.lean).

<!-- RESULT:R004 -->
### R004 — Central Newtonian gravity contributes zero relative torque

Mutual central gravity contributes exactly zero relative torque.

**Why useful:** Isolates the perturbations that can change angular momentum. **Limit:** Algebraic law, not an orbital prediction.

**Lean:** `AsteroidPairs.central_gravity_torque_zero` · **Source:** [`AsteroidPairs/RelativeDynamics.lean`](AsteroidPairs/RelativeDynamics.lean).

<!-- RESULT:R005 -->
### R005 — External tidal and NG torque decomposition

Relative torque separates into external tidal and non-gravitational (NG) terms.

**Why useful:** Enables force-by-force estimates. **Limit:** No force bound is supplied.

**Lean:** `AsteroidPairs.relative_torque_cancels_gravity` · **Source:** [`AsteroidPairs/RelativeDynamics.lean`](AsteroidPairs/RelativeDynamics.lean).

<!-- RESULT:R006 -->
### R006 — Typed 3D relative Newtonian acceleration and torque identity

Defines a 3D model with masses, Newtonian gravity, tides and vector NG terms.

**Why useful:** Places torque identities in explicit modeled dynamics. **Limit:** Parameters and forces are not calibrated from observations.

**Lean:** `AsteroidPairs.RelativeModel.acceleration_torque` · **Source:** [`AsteroidPairs/RelativeDynamics.lean`](AsteroidPairs/RelativeDynamics.lean).

<!-- RESULT:R007 -->
### R007 — 3D cross-product derivative

Establishes the usual derivative rule for the cross product of two vector trajectories.

**Why useful:** Supports angular-momentum differentiation. **Limit:** Standard calculus.

**Lean:** `AsteroidPairs.hasDerivAt_crossProduct` · **Source:** [`AsteroidPairs/AngularMomentumEvolution.lean`](AsteroidPairs/AngularMomentumEvolution.lean).

<!-- RESULT:R008 -->
### R008 — Relative angular momentum derivative under instantaneous dynamics

Along a modeled noncolliding motion, only tidal and NG torques enter the angular-momentum derivative.

**Why useful:** Connects perturbations with motion. **Limit:** Pointwise, conditional on the ODE.

**Lean:** `AsteroidPairs.RelativeModel.relativeAngularMomentum_hasDerivAt` · **Source:** [`AsteroidPairs/AngularMomentumEvolution.lean`](AsteroidPairs/AngularMomentumEvolution.lean).

<!-- RESULT:R009 -->
### R009 — Vector variation estimate on convex intervals

A bounded vector derivative limits total variation over a convex time interval.

**Why useful:** Converts torque bounds into time-window estimates. **Limit:** The derivative bound is an input.

**Lean:** `AsteroidPairs.norm_variation_le_of_bounded_derivative` · **Source:** [`AsteroidPairs/AngularMomentumBudget.lean`](AsteroidPairs/AngularMomentumBudget.lean).

<!-- RESULT:R010 -->
### R010 — Finite-time relative angular momentum budget from bounded torque

A uniform torque bound controls angular-momentum variation over a finite interval.

**Why useful:** Supplies the quantitative margin for exclusion. **Limit:** No astronomical bound yet.

**Lean:** `AsteroidPairs.RelativeModel.relativeAngularMomentum_variation_le` · **Source:** [`AsteroidPairs/AngularMomentumBudget.lean`](AsteroidPairs/AngularMomentumBudget.lean).

<!-- RESULT:R011 -->
### R011 — Sharp Euclidean cross-product bound

Proves the sharp cross-product inequality in the Euclidean physical norm.

**Why useful:** Keeps length, speed and torque units consistent. **Limit:** Geometry, not a numerical certificate.

**Lean:** `AsteroidPairs.euclidean_cross_norm_le` · **Source:** [`AsteroidPairs/EuclideanGeometry.lean`](AsteroidPairs/EuclideanGeometry.lean).

<!-- RESULT:R012 -->
### R012 — Euclidean close-and-slow exclusion without an assumed cross bound

Derives close-and-slow exclusion using the Euclidean cross-product bound.

**Why useful:** Removes a previously abstract norm hypothesis. **Limit:** Still needs physical parameter bounds.

**Lean:** `AsteroidPairs.euclidean_no_close_slow_from_angular_budget` · **Source:** [`AsteroidPairs/EuclideanGeometry.lean`](AsteroidPairs/EuclideanGeometry.lean).

<!-- RESULT:R013 -->
### R013 — HasDerivAt transport from Cartesian to Euclidean vector

Transfers derivatives from raw coordinates into physical Euclidean vectors.

**Why useful:** Bridges the formal model and physical norms. **Limit:** Not a propagation procedure.

**Lean:** `AsteroidPairs.hasDerivAt_toPhysicalVec3` · **Source:** [`AsteroidPairs/EuclideanGeometry.lean`](AsteroidPairs/EuclideanGeometry.lean).

<!-- RESULT:R014 -->
### R014 — Euclidean torque-to-momentum variation

Bounds angular-momentum variation using Euclidean external torque.

**Why useful:** Builds a physically norm-consistent budget. **Limit:** Requires a proven torque envelope.

**Lean:** `AsteroidPairs.RelativeModel.euclideanAngularMomentum_variation_le` · **Source:** [`AsteroidPairs/EuclideanGeometry.lean`](AsteroidPairs/EuclideanGeometry.lean).

<!-- RESULT:R015 -->
### R015 — Norm-consistent physical model conditional exclusion

Combines physical Euclidean inequalities and an angular-momentum margin to exclude close-and-slow events conditionally.

**Why useful:** Fundamental conditional Euclidean close-and-slow exclusion theorem; independently Comparator-verified historically (through Actions #202). **Limit:** No real-pair exclusion without verified inputs. R053 was the previous active Comparator target; R058 has since passed independent NanoDa/con-ron verification in Actions #293 and #299. The R015 proof remains historically Comparator-verified.

**Lean:** `AsteroidPairs.RelativeModel.euclidean_excludes_close_slow` · **Source:** [`AsteroidPairs/EuclideanGeometry.lean`](AsteroidPairs/EuclideanGeometry.lean).

<!-- RESULT:R016 -->
### R016 — State-consistent torque derivative on a noncolliding relative motion

Establishes coherent angular-momentum differentiation for a noncolliding relative motion.

**Why useful:** Aligns modeled states and force equations. **Limit:** Assumes a trajectory satisfying the model.

**Lean:** `AsteroidPairs.RelativeMotion.angularMomentum_hasDerivAt` · **Source:** [`AsteroidPairs/AdmissibleMotion.lean`](AsteroidPairs/AdmissibleMotion.lean).

<!-- RESULT:R017 -->
### R017 — Euclidean finite-window noncollision from a speed/separation gap

Sufficient separation relative to a speed bound guarantees short-window noncollision.

**Why useful:** Creates a practical mathematical safety condition. **Limit:** Speed bound must be justified.

**Lean:** `AsteroidPairs.euclidean_noncollision_of_speed_gap` · **Source:** [`AsteroidPairs/Noncollision.lean`](AsteroidPairs/Noncollision.lean).

<!-- RESULT:R018 -->
### R018 — Local noncolliding relative phase solution under Picard–Lindelöf hypotheses

Picard–Lindelöf hypotheses yield a local noncolliding solution.

**Why useful:** Grounds the relative-motion initial-value problem. **Limit:** Force regularity is assumed.

**Lean:** `AsteroidPairs.RelativeModel.exists_local_noncolliding_phase_of_picard` · **Source:** [`AsteroidPairs/LocalExistence.lean`](AsteroidPairs/LocalExistence.lean).

<!-- RESULT:R019 -->
### R019 — Local spatial Lipschitz regularity of Euclidean Newtonian central gravity away from collision

Newtonian attraction is locally Lipschitz away from zero separation.

**Why useful:** Provides essential ODE regularity. **Limit:** Singular at collision.

**Lean:** `AsteroidPairs.physicalNewtonianAcceleration_exists_lipschitzOnWith` · **Source:** [`AsteroidPairs/NewtonianRegularity.lean`](AsteroidPairs/NewtonianRegularity.lean).

<!-- RESULT:R020 -->
### R020 — Cartesian Newtonian local Lipschitz regularity via exact Euclidean norm and acceleration transfer

Transfers Newtonian regularity into Cartesian coordinates while retaining Euclidean gravitational distance.

**Why useful:** Connects analysis with the typed model. **Limit:** External forces remain to be handled.

**Lean:** `AsteroidPairs.RelativeModel.cartesianNewtonianField_exists_lipschitzOnWith` · **Source:** [`AsteroidPairs/CartesianRegularity.lean`](AsteroidPairs/CartesianRegularity.lean).

<!-- RESULT:R021 -->
### R021 — Local phase-space Lipschitz regularity at fixed time under C¹ spatial tidal forcing

Gives fixed-time spatial Lipschitz regularity of the phase field under tidal regularity assumptions.

**Why useful:** Supports local existence and uniqueness. **Limit:** Tidal regularity is conditional.

**Lean:** `AsteroidPairs.RelativeModel.phaseRHS_exists_lipschitzOnWith_of_tidal` · **Source:** [`AsteroidPairs/PhaseRegularity.lean`](AsteroidPairs/PhaseRegularity.lean).

<!-- RESULT:R022 -->
### R022 — Time-uniform local spatial Lipschitz transfer for the full phase field

Derives shared spatial phase bounds and temporal continuity from explicit tidal/NG assumptions.

**Why useful:** Moves toward Picard–Lindelöf. **Limit:** Still assumes a common tide envelope.

**Lean:** `AsteroidPairs.RelativeModel.exists_time_uniform_local_phase_lipschitz` · **Source:** [`AsteroidPairs/TemporalRegularity.lean`](AsteroidPairs/TemporalRegularity.lean).

<!-- RESULT:R023 -->
### R023 — Joint time-phase continuity of the modeled field under common spatial tide and temporal force regularity

Combines time and state regularity into joint continuity.

**Why useful:** Supplies a local ODE hypothesis. **Limit:** Not validated for real ephemerides.

**Lean:** `AsteroidPairs.RelativeModel.exists_joint_phase_continuity_of_forces` · **Source:** [`AsteroidPairs/JointRegularity.lean`](AsteroidPairs/JointRegularity.lean).

<!-- RESULT:R024 -->
### R024 — Collision-free local phase-field norm bound from conditional joint temporal-spatial continuity

Obtains a finite local phase-field norm bound inside a collision-free cylinder.

**Why useful:** Controls local field magnitude. **Limit:** Relies on conditional regularity.

**Lean:** `AsteroidPairs.RelativeModel.exists_local_phase_rhs_norm_bound_of_forces` · **Source:** [`AsteroidPairs/LocalBoundedness.lean`](AsteroidPairs/LocalBoundedness.lean).

<!-- RESULT:R025 -->
### R025 — A common collision-free local cylinder with uniform spatial Lipschitzness and finite phase-field norm bound

Puts safety, boundedness and time-uniform spatial Lipschitzness on one cylinder.

**Why useful:** Packages useful ODE conditions. **Limit:** Force assumptions remain conditional.

**Lean:** `AsteroidPairs.RelativeModel.exists_common_local_phase_cylinder_of_forces` · **Source:** [`AsteroidPairs/LocalCylinder.lean`](AsteroidPairs/LocalCylinder.lean).

<!-- RESULT:R026 -->
### R026 — Full local Picard–Lindelöf certificate for the modeled phase RHS under uniform tidal spatial regularity and global pointwise temporal force continuity

Builds a full local Picard–Lindelöf certificate for the phase equation.

**Why useful:** Makes standard local-existence theory applicable. **Limit:** Requires tidal and NG regularity assumptions.

**Lean:** `AsteroidPairs.RelativeModel.exists_local_picard_lindelof_of_forces` · **Source:** [`AsteroidPairs/PicardLindelof.lean`](AsteroidPairs/PicardLindelof.lean).

<!-- RESULT:R027 -->
### R027 — Local noncolliding physical phase-trajectory existence from explicit conditional tidal/NG force regularity

Constructs a local noncolliding trajectory from those force conditions.

**Why useful:** Turns a conditional theorem into model-level existence. **Limit:** No long-term or calibrated propagation.

**Lean:** `AsteroidPairs.RelativeModel.exists_local_noncolliding_phase_of_forces` · **Source:** [`AsteroidPairs/ForceRegularityExistence.lean`](AsteroidPairs/ForceRegularityExistence.lean).

<!-- RESULT:R028 -->
### R028 — Local uniqueness of classical noncolliding physical phase solution germs under a uniform spatial tidal envelope

Shows local uniqueness of classical motions with identical initial data.

**Why useful:** Gives deterministic local model semantics. **Limit:** Not global or uncertainty-uniform.

**Lean:** `AsteroidPairs.RelativeModel.noncolliding_phase_solutions_eventuallyEq_of_forces` · **Source:** [`AsteroidPairs/LocalUniqueness.lean`](AsteroidPairs/LocalUniqueness.lean).

<!-- RESULT:R029 -->
### R029 — Construct a coherent local RelativeMotion and its external-torque angular-momentum derivative from conditional force regularity

Packages local motion and proves its external-torque identity.

**Why useful:** Connects the ODE model to exclusion budgets. **Limit:** Requires force hypotheses and numerical bounds.

**Lean:** `AsteroidPairs.RelativeModel.exists_local_motion_with_angularMomentum_of_forces` · **Source:** [`AsteroidPairs/LocalMotionBridge.lean`](AsteroidPairs/LocalMotionBridge.lean).

<!-- RESULT:R030 -->
### R030 — Local physical motions and exact external torque for an explicit bounded-linear affine tidal benchmark

Constructs local motion for an explicit affine tidal benchmark.

**Why useful:** Demonstrates that the abstract hypotheses can be satisfied. **Limit:** Not a validated planetary tide.

**Lean:** `AsteroidPairs.RelativeModel.exists_local_motion_with_torque_of_affine_tide` · **Source:** [`AsteroidPairs/AffineTidalBenchmark.lean`](AsteroidPairs/AffineTidalBenchmark.lean).

<!-- RESULT:R031 -->
### R031 — Local coherent motion and external-torque derivative for continuous time-dependent linear differential tides

Derives a common local bound for continuous time-dependent linear tides.

**Why useful:** Generalizes the benchmark to moving linear forcing. **Limit:** Still linear and uncalibrated.

**Lean:** `AsteroidPairs.RelativeModel.exists_local_motion_with_torque_of_continuous_linear_tide` · **Source:** [`AsteroidPairs/TimeDependentLinearTide.lean`](AsteroidPairs/TimeDependentLinearTide.lean).

<!-- RESULT:R032 -->
### R032 — Symmetric trace-free 3D linearized vacuum-tide benchmark with bilinear reciprocity and local motion

Proves symmetry, zero trace and reciprocity for a restricted linear tidal model.

**Why useful:** Matches structural properties of Newtonian tides. **Limit:** A linearized benchmark.

**Lean:** `AsteroidPairs.RelativeModel.exists_local_motion_with_torque_of_symmetric_traceFree_tide` · **Source:** [`AsteroidPairs/SymmetricTraceFreeTide.lean`](AsteroidPairs/SymmetricTraceFreeTide.lean).

<!-- RESULT:R033 -->
### R033 — Newtonian inverse-cube point-source candidate tidal Jacobian with algebraic symmetry/trace and local torque-bearing motion

Defines the Newtonian point-source tidal matrix and proves its algebraic properties.

**Why useful:** Supplies the matrix later identified with the true derivative. **Limit:** Jacobian equality is established separately in R044.

**Lean:** `AsteroidPairs.RelativeModel.exists_local_motion_with_torque_of_pointSource_linearization` · **Source:** [`AsteroidPairs/NewtonianPointSourceTide.lean`](AsteroidPairs/NewtonianPointSourceTide.lean).

<!-- RESULT:R034 -->
### R034 — C¹ regularity of exact nonlinear point-source differential acceleration away from source collision

Proves C¹ regularity of the exact nonlinear differential force away from source collision.

**Why useful:** Supports regularity without replacing the force by a linear tide. **Limit:** Local; singular on collision.

**Lean:** `AsteroidPairs.NewtonianPointSource.exactDifferentialAcceleration_contDiffAt` · **Source:** [`AsteroidPairs/NewtonianPointSourceTide.lean`](AsteroidPairs/NewtonianPointSourceTide.lean).

<!-- RESULT:R035 -->
### R035 — Exact Fréchet-derivative translation for the nonlinear Newtonian point-source differential tide

Relates the derivative of a two-position force difference to the acceleration derivative at the shifted point.

**Why useful:** Simplifies exact nonlinear differentiation. **Limit:** Does not give an error estimate.

**Lean:** `AsteroidPairs.NewtonianPointSource.exactDifferentialAcceleration_fderiv` · **Source:** [`AsteroidPairs/NewtonianPointSourceTide.lean`](AsteroidPairs/NewtonianPointSourceTide.lean).

<!-- RESULT:R036 -->
### R036 — Conditional scalar-product rule for the actual Newtonian point-source Fréchet derivative

Applies the scalar-vector product rule to Newtonian acceleration.

**Why useful:** Decomposes the Jacobian calculation. **Limit:** Needs a scalar radial derivative.

**Lean:** `AsteroidPairs.NewtonianPointSource.accelerationField_fderiv_product` · **Source:** [`AsteroidPairs/NewtonianPointSourceTide.lean`](AsteroidPairs/NewtonianPointSourceTide.lean).

<!-- RESULT:R037 -->
### R037 — Off-collision C¹ and Fréchet differentiability of Newtonian scalar Euclidean radial prefactor

Proves smooth first-order regularity of the inverse-cube scalar factor away from collision.

**Why useful:** Justifies later explicit derivatives. **Limit:** No result at the singularity.

**Lean:** `AsteroidPairs.NewtonianPointSource.radialCoefficient_differentiableAt_of_ne_zero` · **Source:** [`AsteroidPairs/NewtonianPointSourceTide.lean`](AsteroidPairs/NewtonianPointSourceTide.lean).

<!-- RESULT:R038 -->
### R038 — Positive-ray homogeneity of exact Newtonian radial coefficient and acceleration

Proves positive-distance scaling laws of Newtonian acceleration.

**Why useful:** Supplies exact homogeneity identities. **Limit:** Only safe positive scalings.

**Lean:** `AsteroidPairs.NewtonianPointSource.accelerationField_smul_pos` · **Source:** [`AsteroidPairs/NewtonianPointSourceTide.lean`](AsteroidPairs/NewtonianPointSourceTide.lean).

<!-- RESULT:R039 -->
### R039 — Radial-direction evaluation of the exact Newtonian scalar Fréchet derivative

Computes the scalar radial factor's derivative along its radial direction.

**Why useful:** First explicit scalar derivative component. **Limit:** Not yet the full derivative.

**Lean:** `AsteroidPairs.NewtonianPointSource.radialCoefficient_fderiv_self` · **Source:** [`AsteroidPairs/NewtonianPointSourceTide.lean`](AsteroidPairs/NewtonianPointSourceTide.lean).

<!-- RESULT:R040 -->
### R040 — Radial-direction Fréchet derivative of exact Newtonian point-source acceleration

Computes the vector acceleration derivative in the radial direction.

**Why useful:** Links scaling to real acceleration. **Limit:** Not yet the full Jacobian.

**Lean:** `AsteroidPairs.NewtonianPointSource.accelerationField_fderiv_self` · **Source:** [`AsteroidPairs/NewtonianPointSourceTide.lean`](AsteroidPairs/NewtonianPointSourceTide.lean).

<!-- RESULT:R041 -->
### R041 — Radial derivative of exact nonlinear differential force at arbitrary relative offset

Transfers radial differentiation to the exact differential force at any safe offset.

**Why useful:** Handles shifted positions. **Limit:** Only the radial direction.

**Lean:** `AsteroidPairs.NewtonianPointSource.exactDifferentialAcceleration_fderiv_shift_self` · **Source:** [`AsteroidPairs/NewtonianPointSourceTide.lean`](AsteroidPairs/NewtonianPointSourceTide.lean).

<!-- RESULT:R042 -->
### R042 — Full arbitrary-direction Fréchet derivative of the Newtonian inverse-cube scalar radial coefficient

Computes the inverse-cube scalar derivative in any direction.

**Why useful:** Completes the scalar step for the Jacobian. **Limit:** Excludes collision.

**Lean:** `AsteroidPairs.NewtonianPointSource.radialCoefficient_fderiv_full` · **Source:** [`AsteroidPairs/NewtonianPointSourceTide.lean`](AsteroidPairs/NewtonianPointSourceTide.lean).

<!-- RESULT:R043 -->
### R043 — Full Newtonian vector acceleration Fréchet derivative in arbitrary directions

Computes the full vector acceleration derivative and its differential-force counterpart.

**Why useful:** Supports exact nonlinear linearization. **Limit:** No finite error bound yet.

**Lean:** `AsteroidPairs.NewtonianPointSource.accelerationField_fderiv_full` · **Source:** [`AsteroidPairs/NewtonianPointSourceTide.lean`](AsteroidPairs/NewtonianPointSourceTide.lean).

<!-- RESULT:R044 -->
### R044 — Actual Newtonian point-source acceleration Jacobian equals the R033 candidate tidal matrix

Identifies the real Newtonian Jacobian with the earlier symmetric trace-free tidal matrix.

**Why useful:** Justifies the linearized tidal operator. **Limit:** Not a numerical planetary model.

**Lean:** `AsteroidPairs.NewtonianPointSource.accelerationField_fderiv_eq_tidalMatrix` · **Source:** [`AsteroidPairs/NewtonianPointSourceTide.lean`](AsteroidPairs/NewtonianPointSourceTide.lean).

<!-- RESULT:R045 -->
### R045 — Local first-order epsilon-delta error bound for exact nonlinear Newtonian differential tide

Bounds the first-order local error of replacing the nonlinear tide with its Jacobian.

**Why useful:** Controls the mathematical approximation near a safe point. **Limit:** Not a quadratic or family-uniform bound.

**Lean:** `AsteroidPairs.NewtonianPointSource.exactDifferentialAcceleration_linearization_bound` · **Source:** [`AsteroidPairs/NewtonianPointSourceTide.lean`](AsteroidPairs/NewtonianPointSourceTide.lean).

<!-- RESULT:R046 -->
### R046 — Time-continuity of the exact differential Newtonian point-source force for a moving noncolliding source

Proves time continuity of the exact differential force from a moving source at a fixed safe offset.

**Why useful:** Treats moving perturbations. **Limit:** Only fixed-offset time continuity.

**Lean:** `AsteroidPairs.NewtonianPointSource.exactDifferentialAcceleration_continuousAt_time` · **Source:** [`AsteroidPairs/NewtonianPointSourceTide.lean`](AsteroidPairs/NewtonianPointSourceTide.lean).

<!-- RESULT:R047 -->
### R047 — Common safe time-space cylinder and joint continuity of a moving Newtonian point-source differential force

Obtains a shared collision-free time–space neighborhood and joint force continuity.

**Why useful:** Provides a common safe region for further analysis. **Limit:** No uniform spatial Lipschitz bound yet.

**Lean:** `AsteroidPairs.NewtonianPointSource.exists_safe_spacetime_cylinder` · **Source:** [`AsteroidPairs/NewtonianPointSourceTide.lean`](AsteroidPairs/NewtonianPointSourceTide.lean).

<!-- RESULT:R048 -->
### R048 — Time-uniform local spatial Lipschitz bound for the nonlinear moving Newtonian point-source tide

Obtains one spatial Lipschitz constant valid at every time in a small safe cylinder for the exact nonlinear moving-source tide.

**Why useful:** Discharges a previously assumed spatial force regularity condition for this class. **Limit:** Local to a single source history; no measured or uncertain-family certificate.

**Lean:** `AsteroidPairs.NewtonianPointSource.exists_time_uniform_spatial_lipschitz_safe_cylinder` · **Source:** [`AsteroidPairs/NewtonianPointSourceTide.lean`](AsteroidPairs/NewtonianPointSourceTide.lean).

<!-- RESULT:R049 -->
### R049 — Common time-uniform local spatial Lipschitz bound for a finite sum of moving Newtonian point-source tides

For any **fixed finite list** of continuous moving Newtonian point-source histories, with every source noncolliding at the chosen epoch and offset, a common positive time/space cylinder exists on which all source separations stay nonzero and the **sum of exact nonlinear differential accelerations** has one spatial Lipschitz constant valid for every time in the cylinder. The construction includes the empty source list.

**Why useful:** Extends R048 to finite multisource gravitational perturbations without linearizing the forces; a step toward compositional M001 physics. **Limit:** This is for a fixed finite set of source histories, not a uniform estimate over uncertain ephemeris/mass families, not calibrated to observed planets, and not a real-pair certificate. **Verification:** Lean-compiled in [Actions #177](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43781856252); not individually Comparator-selected. The same run independently rechecked the selected R015 theorem.

**Lean:** `AsteroidPairs.NewtonianPointSource.exists_finite_time_uniform_spatial_lipschitz_safe_cylinder` · **Source:** [`AsteroidPairs/FinitePointSourceTide.lean`](AsteroidPairs/FinitePointSourceTide.lean).

<!-- RESULT:R050 -->
### R050 — Configurable non-gravitational acceleration and explicit omitted-force torque bounds

Provides **independent optional vector NG histories for both asteroids**, with `none` meaning zero *selected/modelled* NG acceleration and separate explicit residual/omitted histories. The exact full-minus-selected relative acceleration is the difference of omitted histories. Given assumed Euclidean per-body omitted-acceleration envelopes `Efirst` and `Esecond`, their relative acceleration error is at most `Efirst + Esecond` and the Euclidean omitted angular-momentum torque is bounded by physical relative separation times that sum. Continuity of enabled and omitted histories also implies continuity of the full NG components.

**Why useful:** Introduces transparent NG toggles, separates selected from excluded model terms, and makes an explicit physical-norm omission bound available for later M001/M002 reasoning. **Limit:** `NG = 0` as a modeling selection does **not** establish that the real NG force vanishes. Bounds and continuity are assumptions, not measurements, observationally justified uncertainty sets, family-uniform force budgets, or propagated orbit error estimates. **Verification:** Lean-compiled in [Actions #183](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43824533967); the same run independently rechecked R015. R050 itself is not individually Comparator-selected.

**Lean:** `AsteroidPairs.NonGravitationalConfiguration.omitted_relative_and_torque_bounds` · **Source:** [`AsteroidPairs/ConfigurableNG.lean`](AsteroidPairs/ConfigurableNG.lean).

<!-- RESULT:R051 -->
### R051 — Exact joint admissibility for correlated physical scenarios

Represents each admissible **whole scenario** as one coupled assignment of mutual gravity/masses, initial relative position and velocity at a reference epoch, a selected finite list of exact moving Newtonian point-source histories, and both asteroids' selected/omitted NG histories. Initial asteroid noncollision and source/asteroid noncollision are explicit scenario premises. The selected and full relative models are constructed consistently from these coupled inputs.

The main theorem states that a universal property over the **exact joint model/initial-state relation** holds if and only if it holds for every admissible whole scenario. A separate one-way projection maps scenarios into the earlier `RelativeAdmissibility` component sets; a counterexample shows why independently recombining projected components can produce combinations excluded by the original correlations. The module also inherits R050's exact selected-versus-omitted acceleration identity and includes a purely mathematical inhabited benchmark.

**Why useful:** Prevents silent loss of correlations when choosing physical parameters, planetary source histories, initial states and NG configurations, and prepares an exact relational interface for M001/M002. **Limit:** The family is supplied as an abstract set of joint scenarios: the code does **not** parse covariance matrices, prove a statistical confidence region is a guaranteed admissible enclosure, certify observational uncertainty correlations, derive family-uniform force/Lipschitz bounds or ODE existence windows, or validate an actual asteroid pair. **Verification:** Lean-compiled in [Actions #187](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43829253086); the same run independently rechecked R015. R051 is not individually Comparator-selected.

**Lean:** `AsteroidPairs.CorrelatedRelativeAdmissibility.universal_on_joint_iff` · **Source:** [`AsteroidPairs/CorrelatedAdmissibility.lean`](AsteroidPairs/CorrelatedAdmissibility.lean).

<!-- RESULT:R052 -->
### R052 — Common noncollision cylinder and spatial Lipschitz bound for finitely covered correlated scenarios

For a correlated admissibility family **covered by an explicit finite list of whole scenarios**, provided all listed scenarios share a reference epoch and their selected Newtonian point-source mass/displacement histories are continuous at that epoch, the theorem derives a single positive **time radius**, positive **spatial radius**, and **spatial Lipschitz coefficient** for every admitted scenario. The exact nonlinear finite-source differential force remains well-defined without source collision throughout the resulting cylinders. Spatial balls are centered at each scenario's own initial relative position; the time neighborhood and radii are shared across scenarios.

**Why useful:** Combines R049's point-source regularity with R051's correlation-preserving joint-scenario semantics. The shared constants are constructed by finite minimum/maximum operations rather than assumed as family-wide Lipschitz inputs. **Limit:** Only a *finitely covered family of complete scenarios* is handled, not a genuinely continuous/uncountable observational uncertainty set. Epoch-wise source continuity and initial noncollision remain assumptions. The Lipschitz norm is the Cartesian/Pi norm; no numerical astronomical bounds, NG-family uniformity, common ODE lifetime, orbit stability, or real asteroid-pair exclusion follows. **Verification:** Lean-compiled in [Actions #192](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43838830748); the same run independently rechecked R015. R052 is not individually Comparator-selected.

**Lean:** `AsteroidPairs.CorrelatedRelativeAdmissibility.exists_uniform_finite_cover_safe_lipschitz_cylinder` · **Source:** [`AsteroidPairs/UniformCorrelatedCylinders.lean`](AsteroidPairs/UniformCorrelatedCylinders.lean).

<!-- RESULT:R053 -->
### R053 — Uniform exact Newtonian tide regularity over arbitrary correlated scenario sets under geometric anchors

Unlike R052's finite cover of complete scenarios, R053 admits an **arbitrary set of whole correlated scenarios**, potentially infinite or uncountable. Its common hypotheses specify a **fixed modeled source count** `N`, a shared upper bound `M` on each source's nonnegative gravitational parameter, and a **finite list of nonzero nominal source/asteroid displacement anchors**. Each source-center displacement, evaluated at the scenario's own initial position, must lie within a uniform error `ε` of some nominal anchor at **all times in the chosen time window**. Source histories, masses, selected/omitted NG configurations and initial states may still vary across the family, retaining R051's joint correlations.

From C¹ regularity of the unit Newtonian inverse-cube field at those nominal anchors, the theorem **constructs** a positive safe geometry tolerance `ρ` and a local unit-field Lipschitz coefficient `L`. If `ε + δq ≤ ρ`, all source separations stay nonzero on each scenario's spatial ball of radius `δq`, and the **exact nonlinear finite sum** of modeled Newtonian point-source differential accelerations is spatially Lipschitz with the shared coefficient `N • (L*M)`, at every time in the specified window.

**Why useful:** Replaces a finite cover of complete correlated scenarios with shared **finite-anchor geometric assumptions**, which may be easier to check in interval-based workflows. The geometric anchors still constitute a finite enclosure; this does not establish a novel way to avoid compactness arguments generally. Any computational advantage is hypothetical until tested with explicit numerical constants and a certified example. This is a potentially useful mathematical component of a later auditable submission. **Limit:** The time-window enclosure and `M` are **hypotheses**, not observations or validated computed bounds; the model still has a fixed finite number of selected sources and finite nominal anchor sites. `ρ` and `L` are existential, not calibrated numerical constants. The bound uses the Cartesian/Pi-space norm and does **not** provide NG-family regularity, omitted-body bounds, a uniform nonlinear ODE lifespan, physical Euclidean torque certification, a historical encounter, or independently established mathematical novelty. **Verification:** Lean-compiled in [Action #199](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43846698556), which independently rechecked R015; **R053 passed individual con-ron/NanoDa Comparator verification in [Action #215](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43869352070)** using an exact six-file challenge. The **single-file Mathlib-only Challenge passed individual NanoDa/con-ron Comparator verification in [Action #241](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43879553122)** and was merged via PR #41.

**Lean:** `AsteroidPairs.CorrelatedRelativeAdmissibility.exists_uniform_arbitrary_family_anchored_lipschitz` · **Source:** [`AsteroidPairs/UniformAnchoredFamily.lean`](AsteroidPairs/UniformAnchoredFamily.lean).


<!-- RESULT:R054 -->
### R054 — Explicit positive source separation from finite geometry anchors

Given a caller-supplied clearance `d > 0`, a finite list of anchors with
`dist(anchor, 0) ≥ d + ε + δq`, and time-window source-center enclosures
of error at most `ε`, proves **distance at least `d` from collision**
at every position in each scenario-centered spatial ball of radius `δq`.
The same statement proves actual source noncollision. This is a
triangle-inequality certificate that can accept numerical premises
but **does not compute or observationally certify `d`**.

**Verification:** **Lean-compiled in [Action #259](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43899057095)** and merged via PR #43. **Not individually NanoDa/con-ron Comparator-verified**; only the selected R053 statement was checked by those kernels in the same CI run.

**Lean:** `AsteroidPairs.CorrelatedRelativeAdmissibility.uniform_positive_source_separation_of_anchors` · **Source:** [`AsteroidPairs/QuantitativeAnchors.lean`](AsteroidPairs/QuantitativeAnchors.lean).

<!-- RESULT:R055 -->
### R055 — Quantitative finite-source coefficient from supplied unit-field certificates

Accepts a **specific** positive anchor radius `ρ` and nonnegative
unit-field Lipschitz factor `L`, together with a proof of that bound
on every specified geometric anchor ball. Under common parameter cap
`M`, fixed source count `N` and the same source-center enclosures,
it derives the exact nonlinear finite-source coefficient
`N • (L*M)` for every correlated scenario and time.

**Important limit:** This does **not** derive a closed numerical
formula such as `C*N*M/d³` from R054's clearance `d`. Providing a
**validated** unit-field `L` remains an independent analytic/numerical
obligation; merely declaring it as a hypothesis is not a validated
numerical certificate. The result is an input-ready transfer lemma,
not itself the fully explicit inverse-cube derivative estimate; that
later result is proved separately in R058.

**Verification:** **Lean-compiled in [Action #259](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43899057095)** and merged via PR #43. **Not individually NanoDa/con-ron Comparator-verified**; only the selected R053 statement was checked by those kernels in the same CI run.

**Lean:** `AsteroidPairs.CorrelatedRelativeAdmissibility.uniform_force_lipschitz_of_certified_unit_anchors` · **Source:** [`AsteroidPairs/CertifiedSourceLipschitz.lean`](AsteroidPairs/CertifiedSourceLipschitz.lean).

<!-- RESULT:R056 -->
### R056 — Full selected relative acceleration from component Lipschitz bounds

On a collision-free Cartesian position domain, the full selected
relative acceleration combines mutual central Newtonian gravity,
exact external Newtonian differential tides and two independently
selected, **time-only** NG histories. If the central and tidal
components have coefficients `Kcentral` and `Kexternal`, proves
the complete acceleration has coefficient `Kcentral + Kexternal`.
The time-only NG difference is constant with respect to position,
so contributes zero to the *spatial* Lipschitz coefficient.

**Limit:** The component certificates are assumptions, not derived
uniformly across all scenarios; temporal NG regularity, omitted forces,
observational calibration and trajectory existence are separate.

**Verification:** **Lean-compiled in [Action #259](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43899057095)** and merged via PR #43. **Not individually NanoDa/con-ron Comparator-verified**; only the selected R053 statement was checked by those kernels in the same CI run.

**Lean:** `AsteroidPairs.CoupledRelativeScenario.selected_acceleration_spatial_lipschitz` · **Source:** [`AsteroidPairs/ComposedRelativeRegularity.lean`](AsteroidPairs/ComposedRelativeRegularity.lean).

<!-- RESULT:R057 -->
### R057 — Actual selected relative-motion trajectories scenario by scenario

For each whole correlated scenario, specializes the existing
Picard–Lindelöf force-regularity theorem to the scenario's *actual*
selected Newtonian and NG model and its noncolliding initial position
and velocity. Under stated spatial tide and temporal force/NG
continuity hypotheses, constructs an actual noncolliding phase curve
satisfying the physical relative acceleration equation on a local
time neighborhood. The curve need not be supplied in advance.

**Quantifier distinction:** This proves, conditionally,
`∀ s ∈ scenarios, ∃ ε_s > 0, ∃ solution_s`.
It **does not prove**
`∃ ε > 0, ∀ s ∈ scenarios, ∃ solution_s on a common time window`.
The uniform common-interval R057 originally envisioned is therefore
**still open**. A mathematically nonempty observed family is also
not established.

**Verification:** **Lean-compiled in [Action #259](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43899057095)** and merged via PR #43. **Not individually NanoDa/con-ron Comparator-verified**; only the selected R053 statement was checked by those kernels in the same CI run.

**Lean:** `AsteroidPairs.CorrelatedRelativeAdmissibility.exists_selected_local_motion_per_scenario` · **Source:** [`AsteroidPairs/ScenarioLocalMotion.lean`](AsteroidPairs/ScenarioLocalMotion.lean).

<!-- RESULT:R058 -->
### R058 — Explicit Newtonian force Lipschitz constant from certified separation

R058 supplies one **proved, quantitative** spatial Lipschitz
coefficient for the exact nonlinear finite-source Newtonian
differential acceleration, *uniformly across arbitrary sets of
whole correlated scenarios*. The real coefficient is
`10*N*M/d³`: `N` is the fixed number of modeled point sources,
`M` bounds each nonnegative gravitational parameter, and
`d > 0` is an assumed certified common source-clearance margin.

**Why useful:** Under those *shared* anchor, enclosure and parameter
premises, **one and the same** `10*N*M/d³` bound holds throughout
every admitted scenario's stated time and spatial domains, even if
the correlated scenario set is infinite. No separate constant needs
to be chosen for each scenario, and the coefficient is independent
of the number of scenarios. This is the advantage of a uniform
certificate; the conservative factor 10 is not an optimality or
mathematical-novelty claim. A positive `d` and caps `N`, `M`
without the other geometric hypotheses do not suffice.

**Proof mechanism:** A true inverse-cube Fréchet derivative estimate
and Cauchy--Schwarz, conservative conversion from Cartesian/Pi to
physical Euclidean norms, a mean-value bound on convex safe anchor
balls, and exact summation of independently derived unit-source
certificates by R055. The Lipschitz coefficient itself is *not* an
additional premise. Whole correlated scenario members, and
time-varying source-center enclosures, are preserved.

**Important limits:** The finite-anchor geometry, positive clearance,
all-times enclosures, fixed finite source count and gravitational caps
are *input hypotheses*, not numerical ephemeris certificates. Empty
scenario/time families and zero modeled sources remain possible; no
common ODE lifespan, omitted perturbation/NG bound, asteroid encounter,
computational speedup or novelty follows. The numerical factor 10 is
conservative, not sharp.

**Verification:** Substantive Lean proof compiled in
[Action #272](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43932517629);
the exact R058 one-file Mathlib-only Challenge/Solution passed both
**NanoDa and con-ron independent Comparator checks in
[Action #293](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43942971651)**
on commit `60cc27d3e07f5b73004755742c862b14562bd9ee`.
This is formal verification, not observational certification or peer review.

**Lean:** `AsteroidPairs.CorrelatedRelativeAdmissibility.uniform_force_lipschitz_explicit_of_anchors` ·
**Source:** [`AsteroidPairs/QuantitativeNewtonianLipschitz.lean`](AsteroidPairs/QuantitativeNewtonianLipschitz.lean).

### Parametric continuation — optional sharp coefficient from Palomar (documentation only)

**Design for future theorems:** Use an **abstract parameter `L`** for
the unit Newtonian field's spatial Lipschitz coefficient in future
asteroid-dynamics results, without selecting a numerical value in
advance. State the required Lipschitz property explicitly on the
relevant domain, with the same norm and hypotheses as the downstream
statement. Concrete coefficients and their provenance are discussed
below as possible later instantiations. The existing
**R055** theorem already provides this interface: it accepts a
nonnegative coefficient `L` **and** a `LipschitzOnWith L` certificate
for the unit field on each designated anchor ball. Subject to R055's
remaining scenario and geometric premises, it yields the finite-source
differential-acceleration bound `N*(L*M)`, where `M` caps the
nonnegative source gravitational parameter (already including `G`).

**Existence first; thresholds only if needed:** A future theorem may
assume that *some* such `L` and its domain-specific certificate exist,
and prove a consequence without choosing its numerical value.
A bare existence claim without the associated Lipschitz property is
not sufficient. If a later conclusion requires a quantitative
restriction (for example `L < L_critical`), state that restriction
separately and then test whether an available certified coefficient
meets it. Neither existence alone nor the optimality of an external
constant implies that every future threshold will be satisfied.

**Two available mathematical sources, not two mandatory dependencies:**

- **Internal R058:** Independently kernel-checked in this repository,
  it derives the conservative unit-field coefficient `L = 10/d³`
  from its certified clearance and anchor hypotheses. The original
  R058 statement and proof remain unchanged.
- **External sharp theorem:**
  [NewtonianLipschitzOptimality](https://github.com/alexodas/NewtonianLipschitzOptimality)
  ([mathematical account](https://github.com/alexodas/NewtonianLipschitzOptimality/blob/main/PALOMAR.md);
  [Palomar Registry, PALOMAR-2026-11-19-000007 v1](https://palomar-registry.org/entry?id=PALOMAR-2026-11-19-000007&version=1))
  formally proves the sharp **universal** dimensionless coefficient
  `C₃ ≈ 2.5775644212` for the exact Newtonian field, with Euclidean
  source radii and Cartesian maximum-norm clearance/variation.
  The exact constant is mathematically defined by a proved scalar
  maximum; the decimal is only an approximation. Where the domains,
  norms, translated source positions and clearance assumptions match,
  the external result can supply the candidate unit-field certificate
  `L = C₃/d³`. This is an **optional later instantiation**, not a
  required premise in general new asteroid-dynamics theorems.
  Universal optimality does not imply that this is the best bound
  for each fixed multi-source configuration.

**Formal verification boundary:** Future Lean and Comparator targets
should carry the generic coefficient and the exact certificate as
**explicit theorem hypotheses**, not introduce a global `axiom`
asserting `C₃`. Lean/Comparator can then check the *conditional
consequence* without importing or reproving the external sharp
theorem; they do not thereby certify the external premise. An
unconditional use of `C₃/d³` inside this repository would require a
separate verified bridge matching definitions and hypotheses.
This section announces no new compiled result or R059, changes no
existing Comparator selection and claims no observational or
numerical asteroid certificate.

### Verification status and reproducibility

**58 substantive Lean-compiled results (R001–R058).** The
quantitative R058 theorem passed the full library build in
[Action #272](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43932517629)
and **R058 alone passed independent NanoDa/con-ron Comparator checking**
in [Action #293](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43942971651)
(run `43942971651`), on exact commit
`60cc27d3e07f5b73004755742c862b14562bd9ee`.
All jobs and steps, including source coverage, metadata and the
one-file Mathlib-only Challenge, succeeded.
R053 is now a historically independently checked theorem, as are
R015 and seven earlier results; other previous results retain
their recorded compiled-only statuses, not invented Comparator passes.
For exact SHA/run/failure history see
[GitHub Actions](https://github.com/alexodas/LeanAsteroidPairs/actions)
and [pull requests](https://github.com/alexodas/LeanAsteroidPairs/pulls).

These results are conditional formal mathematical statements,
**not** numerical real-asteroid encounter or exclusion certificates.
M001 remains in progress: astronomical input enclosures,
fully controlled physical perturbations and practical common
scenario time intervals have not been derived.

**Palomar sequence:** PRs #41–#43 merged after their respective checks. PR #44, which selected R058 in the one-file Challenge, Solution, Comparator and Palomar metadata, **merged into `main` on 16 November 2026 (20:19 UTC)**. Action #293 established independent R058 verification on commit `60cc27d3e07f5b73004755742c862b14562bd9ee`; the updated final PR head `565776b00487cb7b746df7a7d722c529542a83c6` passed the full workflow, including both independent kernels, in [Action #299](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43946359990) before merge. The workflow is PR-triggered and does not automatically rerun on a merge push to `main`. Any external Palomar submission and its own mechanical/editorial acceptance remain separate future decisions. No acceptance, mathematical priority or efficiency gain is asserted.

## Euclidean norm consistency for physical certificates

**R011–R015 (verified in [run 43282656741](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43282656741))** correct the previously identified mismatch without modifying the existing verified abstract theorems. The internal `Vec3 = Fin 3 → ℝ` remains an algebraic coordinate representation (with the supremum norm), but `toPhysicalVec3` explicitly maps it into `EuclideanSpace ℝ (Fin 3)`, whose norm is **Euclidean**. Physical separation, speed, angular momentum, torque and time-window bounds in the new certificates all use this L² norm. R011 proves the coefficient-one cross-product inequality; R013 transfers derivatives exactly; R014 and R015 apply the same norm to dynamics and exclusion.

**Outstanding physical work:** establish admissible observational state/mass/NG-force sets and produce a certified, non-vacuous numerical upper bound for the Euclidean torque and a positive initial angular-momentum margin. Nothing here establishes a specific historical encounter or a new astronomical result.

## Roadmap — results **not yet demonstrated**

These are research objectives, not results. Their order and mathematical approach may change after new evidence or discussion with the project lead.

**Modular perturbations and uncertainties (cross-cutting requirement, agreed 15 November 2026):** Make asteroid initial-state uncertainties, planetary ephemeris/mass uncertainties and optional non-gravitational (NG) forces and their uncertainties independently configurable. Allow either all modeled planets or a justified selection. **NG = 0 and nominal planets are explicit conditional model assumptions**, not evidence that their omitted real effects vanish. Where warranted, rigorously bound omitted planetary/NG contributions and their propagation throughout the time window; otherwise label results model-conditional or indeterminate. Preserve known correlations. M001 defines composable forces; M002–M003 derive uncertainty and omitted-force budgets; M005 validates physical assumptions; M006 exposes options and provenance. R050 proves a **partial NG-selection and omitted-force formalization** (Lean-compiled in Actions #183); **R051 is Lean-compiled (Actions #187)** as a coupled scenario-set interface preserving joint input correlations without independent parameter recombination. **R052 is Lean-compiled (Actions #192)** for a uniform safe Lipschitz cylinder over finitely covered correlated scenarios. **R053 was historically individually Comparator-verified in Action #241** for exact tidal regularity over arbitrary correlated scenario sets with fixed modeled source count and shared finite-anchor geometry envelopes. **R054–R057 are Lean-compiled in Action #259** and address respectively an explicit input separation margin, transport of a supplied unit-field coefficient, full selected-force spatial composition, and per-scenario local ODE trajectories. R058 has since established a closed-form d⁻³ spatial Lipschitz coefficient in the substantive Lean library (Action #272); a common scenario-independent ODE solution interval remains open; the R058 Comparator transition passed Actions #293 and #299 and was merged through PR #44. Covariance ingestion, observationally validated correlations, certified numerical enclosures, general uncertainty-family regularity without geometric bounds, common ODE dynamics and a numerical decision tool remain open.

<!-- ROADMAP:M001 -->
### M001 — Formalize the physical relative-motion model

**In progress:** R006–R029 prove conditional 3D motion, local existence/uniqueness, safe domains and torque identities; R030–R032 provide linear tidal benchmarks. R033–R048 establish exact Newtonian point-source differentiation, the justified linear tidal matrix, first-order approximation error, moving-source continuity and a **single spatial Lipschitz constant across nearby times**. **R049 (Lean-compiled in [Actions #177](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43781856252))** establishes a common local cylinder and spatial Lipschitz constant for a fixed finite list of exact moving-source differential forces. **R050 (Lean-compiled in [Actions #183](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43824533967))** provides per-body selectable NG histories, explicit omitted histories and conditional Euclidean residual-force/torque bounds. **R051 (Lean-compiled in [Actions #187](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43829253086))** establishes correlated sets of jointly assigned mass/state/source/NG inputs, the exact joint model/initial-state relation and a one-way bridge to the older product envelope. **R052 (Lean-compiled in [Actions #192](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43838830748))** establishes common noncollision and exact tidal-force Lipschitz cylinders across finitely covered correlated scenarios, with scenario-dependent centers but shared positive radii and a single bound. **R053 (Lean-compiled in [Actions #199](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43846698556))** shows that under shared nominal geometry anchors, parameter caps and time-window center-error envelopes, one spatial regularity coefficient covers even infinite correlated scenario sets. **R054–R057 Lean-compiled in Action #259, merged via PR #43:** clearance from finite anchors; a supplied unit-field Lipschitz certificate transported to the exact finite force; combination of central, tidal and selected NG spatial regularity; and conditional local trajectories for each complete scenario. R058 now proves the desired closed-form inverse-cube spatial Lipschitz coefficient in Lean (Action #272), but the **common uniform ODE lifespan** remains open. Still open: deriving these enclosures from calibrated observations; continuous uncertainty families without the explicit anchor hypotheses; NG-family bounds; a uniform nonlinear existence/stability interval; physically effective torque budgets; and real-pair validation. The cross-milestone modularity requirement remains a design goal, not an implemented numerical tool.

**M001 quantitative milestone — R058 both Lean-proved and independently Comparator-verified.**
R058 derives the explicit `10*N*M/d³` Cartesian/Pi spatial
Lipschitz bound from certified positive source clearance for exact
nonlinear Newtonian differential force across all admitted correlated
scenario families. The formal proof and eleven preliminary derivative/
geometry/norm lemmas compiled; R058 then passed both independent
NanoDa and con-ron kernels in Action #293.
Future results may instead keep the unit-field coefficient `L`
abstract via R055, without fixing a numerical value in advance.
The separately proved sharp universal constant `C₃` is an optional
later instantiation, as documented in the parametric-continuation
section above; it does not change R058's verified factor 10.

**Palomar integration:** The one-file Mathlib-only R058 Challenge, Solution, sole-target Comparator, R058-only metadata, PALOMAR notes, README and 58-result historical ledger were incorporated by merged PR #44. The R058 theorem passed independent checks at commit `60cc27d3e07f5b73004755742c862b14562bd9ee` in Action #293, and its final PR head `565776b00487cb7b746df7a7d722c529542a83c6` passed the complete workflow in Action #299, before merging on 16 November 2026 at 20:19 UTC. R053's separate independent verification remains historical.

**Post-merge status:** A passing PR-head check is not a post-merge `main` check; the workflow does not run automatically on merge pushes. The present documentation-only correction is proposed separately and must pass CI before its own merge. Any external Palomar submission requires an independent human decision.

**Beyond R058:** validating observed ephemeris enclosures,
complete gravitational and NG perturbation budgets,
a nonempty real astrophysical scenario/time family,
a shared nonlinear ODE propagation interval and an actual
excluded or witnessed common-origin epoch remain open.
No demonstrated runtime advantage, validated real-asteroid
application or peer-reviewed mathematical novelty is implied.

<!-- ROADMAP:M002 -->
### M002 — Derive uniform angular-momentum budgets

**Formal proof chain established:** R004–R006 cancel the gravitational torque, R007–R008 differentiate the relative angular momentum along trajectories satisfying the ODE, R009–R010 bound the variation over intervals, and R011–R015 do so using physically appropriate Euclidean norms and link the result to R001. **Still open:** computable, robust torque envelopes and initial angular-momentum lower bounds over certified observational, mass and NG uncertainty sets. The Lean-compiled R050 NG omission inequality supplies a conditional algebraic component, not a measured or numerically validated torque envelope. No asteroid-specific exclusion has been obtained.

<!-- ROADMAP:M003 -->
### M003 — Certify nontrivial excluded windows

Develop checkable certificates for a whole time interval, including the bounds needed to apply R001/R002; address interval overestimation and difficult close-encounter histories. Demonstrate at least one nontrivial excluded window before claiming an astronomical advance.

<!-- ROADMAP:M004 -->
### M004 — Certify genuinely possible windows

Develop separate **existential** certificates of encounter (a validated witness or other rigorous existence argument). “Not excluded” must never be reported as “possible, proved.”

<!-- ROADMAP:M005 -->
### M005 — Assess a real pair and scientific contribution

Use published orbital data, mass/NG assumptions and dynamical models to test candidate windows (initial motivating case: UM26/RN221); compare with prior validated-orbit literature, invite expert criticism, and document unresolved assumptions. A scientific significance claim requires independent assessment.

<!-- ROADMAP:M006 -->
### M006 — Deliver an uncertainty-aware common-origin decision interface

**Open: downstream application target, not an implemented tool or verified theorem.** Input two sets of osculating elements at a common epoch and coordinate frame, their complete observational covariance matrices, admissible mass and non-gravitational-force uncertainties, and a specified time window. Convert observations to well-defined Cartesian initial-state and force families, explicitly distinguishing statistical confidence regions from guaranteed admissibility enclosures. Return **certifiably excluded / existential convergence witnessed / indeterminate** together with candidate separation epochs, assumptions, coverage and failure/abstention diagnostics. Rigorous universal exclusion depends on M001–M003 and a validated witness or existence theorem on M004: not excluded does not mean demonstrated possible.

An optional **probabilistic layer** may estimate posterior common-origin odds, but only with an explicit observation likelihood, priors and unrelated-pair population/null model. A clone-convergence frequency alone is **not** a posterior probability of common origin. Guard against uncalibrated NG dynamics, chaotic information loss and chance orbital coincidences; abstain when warranted. Reproducible real-pair validation and scientific review belong to M005. None of this interface or its statistical calibration is yet implemented.

**Roadmap decision, 14 November 2026 (project-lead authorized):** append M006; retain M001/M002 because formal work exists, and retain still-open M003/M004/M005 because universal exclusion, existential evidence and real-pair/review obligations are separate, necessary gates.

## License

LeanAsteroidPairs is distributed under the [Apache License, Version 2.0](LICENSE) (`Apache-2.0`). See [`LICENSE`](LICENSE) for the full license terms.

## Methodology — research workflow and Palomar Registry compatibility

This README is **both project documentation and an operational document for deciding the next research step**. It distinguishes what the Lean kernel has accepted from what remains open, so later work can proceed without confusing objectives with achievements.

GPT-6 may propose changing the roadmap, ordering, or method **in agreement with Alessandro Odasso**, based on failed approaches, new theorems, better validation methods, or scientific feedback. The human project lead directs decisions; no plan is immutable.

**Merge protocol:** when adding mathematical results, append to this cumulative Results section **without deleting or renumbering earlier results**, update the Roadmap when milestones change, and synchronize exact theorem/source references and verification categories with `research-ledger.json`. Maintain `formalization.yaml` as standards-compliant Palomar metadata and `PALOMAR.md` as a short orientation, updating their scientific scope when needed. Never label a theorem Lean-compiled or Comparator-verified until the corresponding CI run succeeds; do not merge a failed mathematical result.

**Mandatory documentation freshness review:** for every result-changing PR, and again before merging, reread the **entire** README and relevant Lean source comments, and audit `research-ledger.json` and any materially affected scientific scope in `formalization.yaml` and `PALOMAR.md`. Correct *all* statements made obsolete by new results: executive summaries, “still open” assertions, current status, totals, recent-run wording, roadmap priorities and cross-references—not just the newly appended result entry. Preserve every earlier mathematical result, retain links to successful verification runs, and label older count snapshots as historical. Report current unverified or pending work accurately; unsuccessful CI attempts are visible in GitHub Actions and do not need a chronology in the README. Static checks protect the cumulative internal ledger but do not replace semantic editorial review or scientific assessment.

The build-and-Comparator workflow design was adapted, in read-only reference, from [`alexodas/spectral_geometry`](https://github.com/alexodas/spectral_geometry); that repository is independent and has not been modified for this project.

**Palomar Registry compatibility.** [`formalization.yaml`](formalization.yaml) and [`PALOMAR.md`](PALOMAR.md) must follow the official [Palomar Registry submission instructions](https://palomar-registry.org/how-to-submit) and the [formalization.yaml standard (v0.4)](https://github.com/mathlib-initiative/formalization.yaml). Do not invent metadata sections or duplicate commit/build history, which belongs to GitHub. Include only standard metadata fields, with optional fields only when useful for accurate provenance, authorship, automation, sources, fidelity, scope or scientific review. A Lean build is not a peer-reviewed astronomical result.

`PALOMAR.md` must remain a short submission-oriented introduction, **pointing to this README rather than copying the cumulative results or roadmap**. The registry-facing `formalization.yaml`, merged via PR #44, describes **only R058**, independently Comparator-verified in Actions #293 and #299; cumulative R001–R058 and M001–M006 history belongs in the separate internal [`research-ledger.json`](research-ledger.json), used by CI but **not** part of the Palomar metadata schema. Preserve every proof's identity and the distinction between compilation, individual independent Comparator checks, conditional physical assumptions and validated astronomical applications.
