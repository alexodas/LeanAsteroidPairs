# LeanAsteroidPairs

**Formal verification in Lean 4 of asteroid-pair convergence and exclusion windows under gravitational and non-gravitational perturbations.**

## Executive summary

**LeanAsteroidPairs is an AI-developed mathematical formalization project led by a human research question.** Alessandro Odasso proposed the research direction and guides the project to investigate what large language models (LLMs) can contribute to scientific research. **OpenAI GPT-6** formulated and formalized the current conditional theorems in Lean 4, and prepared the initial verification infrastructure in response to that direction. Odasso remains the human project lead and is responsible for deciding how the research proceeds.

The scientific goal is to make **rigorous, explicitly model-conditional
decisions about asteroid-pair encounters** on specified past or future
time windows, including windows disjoint from the common observational
epoch `t₀`. The following table distinguishes the **event being
tested** from the two possible *positive certificates*. Each statement
is relative to a specified physical model and its admitted scenarios:

| Window / event | Event to test at some time in the window | **Exclusion certified** | **Existence certified** |
| --- | --- | --- | --- |
| **Past — close and slow** | Separation `‖q‖₂ ≤ R_enc` **and** relative speed `‖v‖₂ ≤ V` | No admitted scenario has such an encounter in that window; this rules out **only** a common-origin hypothesis requiring that event there | At least one admitted scenario has a close-and-slow encounter; **common ancestry is not proved** |
| **Future — close encounter** | Separation `‖q‖₂ ≤ R_enc`, at **any** speed | Every admitted scenario stays farther than `R_enc` throughout that window | At least one admitted scenario approaches within `R_enc`; occurrence in the real system is **not guaranteed** |
| **Future — collision** | Separation `‖q‖₂ ≤ R_coll`, at **any** speed, for a specified geometric body model | Every admitted scenario avoids geometric collision throughout that window | At least one admitted scenario reaches the modeled collision condition; this is **not a certain real-world impact** |

Here `q` and `v` are relative position and velocity measured with
the physical Euclidean norm; `R_enc` is a caller-chosen encounter
threshold. For spherical bodies, `R_coll` can be the sum of their
physical radii; non-spherical bodies require a more accurate geometric
model. If `R_enc ≥ R_coll`, excluding close encounters implies
collision exclusion, **not conversely**. Either kind of event can also
be studied in the opposite time direction.

**Three possible answers:** An **exclusion** is universal over
*every* admitted scenario and *every* time in the window.
An **existence certificate** proves an event for *at least one*
admitted scenario at *some* time in the window and needs a separate
existence theorem. **Indeterminate** means neither claim has been
certified; failure of an exclusion test is **not** evidence of
existence. A modeled past close-and-slow encounter is compatible with
but never by itself proves a common progenitor.

The motivating real-world pair is
[(458271) 2010 UM26 / 2010 RN221](https://doi.org/10.1051/0004-6361/202244589).
The research seeks analytic sufficient conditions from nominal orbital
states at a common epoch and, where possible, rigorous correlated
uncertainty regions informed by full observational covariance.
A later evaluator may apply the same criteria to orbital clones
without numerical orbit-by-orbit integration **when the required
dynamical and force bounds can be certified**; passing a finite
sample of clones is not universal certification of a continuous
uncertainty family. The statistical meaning of covariance and any
posterior probability of common ancestry require separately
justified observational and probabilistic assumptions.

**Current status:** The R001–R058 results supply formal conditional
dynamical foundations, including exclusion and Lipschitz tools,
but **no actual asteroid-pair encounter, collision, common progenitor
or nontrivial time-window exclusion has yet been certified from
observations**. **The first research priority is Exclusion Windows:** seek certified
conditions ruling out a required close-and-slow common-origin encounter
within a specified past window, or ruling out any close approach below
a specified separation threshold within a future window, regardless
of speed. A past-window exclusion is incompatible only with a
common-origin hypothesis that actually requires such an encounter
inside that window; it is not a global proof of unrelated origins.
Whether the criteria will decide many real windows remains an
open empirical and mathematical question. Begin with nominal data,
then seek covariance-aware guarantees and a reusable evaluator.
See the [roadmap](#roadmap--next-research-theorems-and-applications-not-yet-demonstrated)
for the separate proof obligations and open physical inputs.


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

This section catalogs all 58 Lean-compiled results (R001–R058), with their exact theorem names, source files and relevant verification status. Earlier detailed run histories are retained where recorded here, in `research-ledger.json` and in GitHub Actions; the list is **not** a complete per-theorem CI chronology. **Keep prior entries when adding future results**, distinguishing a conditional mathematical implication, a compiled lemma, an individually Comparator-checked statement and an observationally instantiated certificate.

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

A sufficient initial separation margin combined with a uniform Euclidean speed bound excludes **coincidence of the asteroid centers** on any convex time window containing `t₀` and satisfying the stated time-radius bound. The estimate uses `|t - t₀|`, so it applies to the **past, future, or both**.

**Why useful:** R017 supplies an existing conditional, bidirectional separation tool. Its preparatory theorem `euclidean_separation_lower_bound` also supports a future close-approach threshold `R_enc > 0`, but R017's selected theorem itself proves only `q(t) ≠ 0`. **Limit:** A valid speed envelope over the complete connecting interval, a trajectory meeting the derivative hypotheses and an initial margin remain assumptions; no bound is extracted from observed orbital elements or covariance, and no physical-radius collision exclusion follows from `q(t) ≠ 0` alone.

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

**Why useful:** First explicit scalar derivative component. **Limit:** This result covers only the radial direction; the full scalar derivative is established later in R042.

**Lean:** `AsteroidPairs.NewtonianPointSource.radialCoefficient_fderiv_self` · **Source:** [`AsteroidPairs/NewtonianPointSourceTide.lean`](AsteroidPairs/NewtonianPointSourceTide.lean).

<!-- RESULT:R040 -->
### R040 — Radial-direction Fréchet derivative of exact Newtonian point-source acceleration

Computes the vector acceleration derivative in the radial direction.

**Why useful:** Links scaling to real acceleration. **Limit:** This result covers only the radial direction; the full vector derivative and Jacobian identification follow in R043–R044.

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

**Why useful:** Supports exact nonlinear linearization. **Limit:** R043 alone does not establish a finite first-order error estimate; the subsequent local epsilon–delta error bound is R045.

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

**Why useful:** Provides a common safe region for further analysis. **Limit:** R047 itself establishes joint continuity, not a spatial Lipschitz estimate; the local time-uniform single-source estimate is proved subsequently in R048.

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

## Roadmap — next research theorems and applications (not yet demonstrated)

**Research direction, updated 20 November 2026:** Retain the six existing
milestones M001–M006 and the full R001–R058 result history. The **primary
research priority is Exclusion Windows (M002–M003)**: proof-based
decisions on specified past or future time windows from orbital data at a
reference epoch. Positive existential encounter certificates (M004)
remain a distinct, subsequent line of research. The aim is to obtain
mathematically checkable sufficient conditions without integrating
large ensembles of numerical trajectories.
This is a research objective, not an achieved simulation-free asteroid
certificate. Some windows will inevitably remain undecided; rigorous
force bounds or verified computations may still be necessary.

### Immediate target — windows disjoint from the reference epoch

For a common reference epoch `t₀` and `0 < T₂ < T₁`, study either

- **Past:** `W₋ = [t₀ - T₁, t₀ - T₂]`, for candidate historical encounters;
- **Future:** `W₊ = [t₀ + T₂, t₀ + T₁]`, for possible future encounters.

Allow ordinary intervals containing `t₀` as special cases, but **do not
restrict the theory to such intervals**. A bound at times in a disjoint
window must be derived from the initial epoch across the **connecting
time interval**, not postulated solely within the remote window.
The relevant dynamical solutions must exist on that connecting
interval, or the theorem must explicitly assume an appropriate
existence and safety certificate. Noncollision and valid force
enclosures are not consequences of choosing `T₁,T₂`.

### Exclusion/encounter certificate matrix

The following matrix states the distinct future proof obligations
for a window `W` and the whole admitted scenario set `S`. Write
`q_s(t)` for relative position and `v_s(t)` for relative velocity.
All norms below are physical Euclidean norms.

| Priority / direction | Event `E(s,t)` | **Universal exclusion** to establish first | **Existential event certificate** (later M004) |
| --- | --- | --- | --- |
| **1. Past: close-and-slow** | `‖q_s(t)‖₂ ≤ R_enc ∧ ‖v_s(t)‖₂ ≤ V` | `∀ s ∈ S, ∀ t ∈ W₋, ¬E(s,t)` | `∃ s ∈ S, ∃ t ∈ W₋, E(s,t)` |
| **2. Future: close encounter** | `‖q_s(t)‖₂ ≤ R_enc` (no speed limit) | `∀ s ∈ S, ∀ t ∈ W₊, ¬E(s,t)` | `∃ s ∈ S, ∃ t ∈ W₊, E(s,t)` |
| **3. Future: collision** | `‖q_s(t)‖₂ ≤ R_coll` (geometry-dependent) | `∀ s ∈ S, ∀ t ∈ W₊, ¬E(s,t)` | `∃ s ∈ S, ∃ t ∈ W₊, E(s,t)` |

The **third output is indeterminate**, whenever neither column has
a valid proof. A single nominal state or a sampled clone is a
singleton scenario case; all-pass finite clones do not prove
universal exclusion over an unsampled continuous uncertainty set.
When the modeled source family is empty, universal statements may
be vacuous: useful exclusion certificates must include
non-vacuity/observational admissibility checks.

**Past interpretation:** Excluding close-and-slow encounters in
`W₋` refutes a *specified* common-origin hypothesis only when
that hypothesis requires such an encounter in `W₋`. An existential
close-and-slow certificate does not prove fragmentation or
actual shared ancestry. **Future interpretation:** Close encounter
and collision are different event predicates. With
`R_enc ≥ R_coll`, close-encounter exclusion is stronger than
collision exclusion. For spherical bodies the geometric collision
threshold may be their summed radii; physical impact claims for
irregular bodies or more detailed physics need a suitable model.
Both tests may also be formulated with the opposite time direction.

These are **proposed research targets, not currently proved
end-to-end certificates**. Priority is on the two Exclusion
Windows tests, with collision as the more specific future
threshold and positive existential results deferred to M004.
The connecting interval from `t₀` to a disjoint `W` must
have justified trajectory existence, safety and force bounds.
An insufficient bound yields `indeterminate`, not an event.

### Data and proof strategy — from nominal to correlated uncertainty

Design reusable theorems around an **abstract admissible set of complete
initial states and physical scenarios**. A single nominal orbit is the
singleton case. Seek, in increasing order of difficulty:

- **Nominal epoch data:** common-epoch, common-frame orbital elements
  converted into relative Cartesian position and velocity, with units,
  gravitational parameters, chosen physical model and event thresholds.
- **Certified initial-state sets:** prove conclusions uniformly over
  a supplied set, preserving joint correlations with source masses,
  orbital parameters, planet models and NG assumptions (R051).
- **Covariance-aware sets:** when available, use full covariance,
  preferably joint across the two objects. A relative Cartesian
  position–velocity covariance or a rigorously transformed orbital-
  element region may define an ellipsoid or other enclosure. Do **not**
  treat a statistical confidence ellipsoid as guaranteed truth, infer
  missing cross-object correlations, or use an uncertified linearized
  orbital-to-Cartesian covariance transformation as an exact enclosure.
- **Finite clones:** reuse the *same* nominal-state checker on every
  selected clone. A passing result certifies that clone under its
  stated physical hypotheses; even an all-pass finite sample does
  **not** certify every state in a continuous covariance region without
  an independent rigorous covering argument.

Future mathematical statements should retain the relevant Newtonian
unit-field Lipschitz constant **as an abstract `L` with an explicit
domain-specific certificate**, as in R055. A specific value is selected
only if a later quantitative threshold requires checking it. R058
supplies a conservative internal bound; the separate Palomar-registered
sharp coefficient `C₃` is an optional external instantiation, with
precise provenance and verification boundaries explained above. No
future result should require `C₃` merely because it is available.

**Cross-cutting physical-model requirement (retained from 15 November
2026):** Modularly handle initial-state, planetary ephemeris/mass and
NG-force uncertainties, including correlations and separately stated
omitted-force bounds. Setting selected `NG = 0` or using nominal
planetary trajectories is a **conditional model choice**, not evidence
that the omitted real forces vanish. The objective is transparent,
non-vacuous hypotheses and certified margins, not an unqualified
guarantee for the actual Solar System.

<!-- ROADMAP:M001 -->
### M001 — Formalize the physical relative-motion model

**In progress; substantial mathematical infrastructure exists.**
R006–R049 develop relative dynamics, torque identities, Euclidean
geometry, local ODE analysis and exact Newtonian tidal differentiation.
In particular, **R017** already proves a conditional, bidirectional
center-noncoincidence test from a Euclidean speed bound, but it does
not derive the speed bound from orbital data;
R050–R057 develop configurable/omitted NG forces, jointly correlated
scenarios, safe geometric domains, generic Lipschitz transfer and
per-scenario local solutions. **R058** derives the explicit
`10*N*M/d³` Cartesian/Pi spatial bound and passed independent
NanoDa/con-ron checks (Actions #293 and #299, merged via PR #44).
The exact result statements and verification records are retained
in the cumulative Results section and the Palomar submission focus.

**Next modeling work:** Specify a common-epoch Cartesian state
interface, window-direction semantics and event definitions for the
new exclusion and existence theorems. Identify exactly which
solution-existence, source-clearance and force-regularity hypotheses
are needed over the whole time interval linking `t₀` to the target
window. A scenario-independent nonlinear ODE lifespan, observational
input enclosures and validated omitted-force bounds remain open.
Do not reproduce the external proof of `C₃` or hard-code it into
general new theorems; retain the R055-style abstract `L` interface.

<!-- ROADMAP:M002 -->
### M002 — Derive uniform angular-momentum budgets

**Immediate mathematical priority.** Use the R001–R015 torque and
Euclidean momenta framework to turn initial data and quantified force
hypotheses into reusable bounds for a specified window. In particular,
seek a certified uniform lower bound `H_min` for initial
`‖q₀ × v₀‖₂` over the chosen nominal or uncertain initial states,
and a rigorous bound `B_W` for the total change in angular momentum
between `t₀` and any time in the target window. The candidate
exclusion condition is `H_min > R*V + B_W`, conditional on all its
dynamical premises.

First investigate analytic `H_min` bounds for a nominal state;
then attempt a theorem for covariance-described ellipsoids that
retains position–velocity correlations. The hard unresolved part is
a useful `B_W` derived from physical data/analytic comparison bounds
**without trajectory-by-trajectory numerical integration**.
An abstract assumed torque envelope is a valid *conditional* theorem
but not yet an observationally evaluable certificate. The bridge
from `t₀` to a disjoint window and the possible singularity of
mutual gravity must be accounted for. Where available, R050 supplies
conditional omitted-NG bounds; missing planetary/NG effects are not zero.

<!-- ROADMAP:M003 -->
### M003 — Certify nontrivial excluded windows

**Highest-priority downstream objective: Exclusion Windows.** Develop
two complementary, non-vacuous and checkable sufficient criteria
from common-epoch nominal data, later generalized to correlated
initial-state families. **Reuse existing conditional tools:** R001/R002
and R015 for close-and-slow exclusion; R017 and its
`euclidean_separation_lower_bound` lemma for a basic past/future
distance estimate. The new work must supply *usable* certified
initial-data/force/speed margins, not rebrand those assumptions as
derived observational results.

- **Past:** exclude every close-and-slow event (`‖q‖₂ ≤ R` and
  `‖v‖₂ ≤ V`) during the chosen past window. Interpret this as
  incompatible with a common-origin model **only if that model
  requires the specified encounter during that window**. The
  R001/R002 exclusion chain plus M002's initial `H_min` and
  angular-momentum variation `B_W` provide a starting point.
- **Future:** exclude any close approach (`‖q‖₂ ≤ R_enc`)
  during the chosen future window, **without a speed restriction**.
  A collision exclusion uses a separate modeled geometric threshold
  `R_coll`, possibly smaller than `R_enc`; both are specializations
  of a distance-only event, not of the close-and-slow test.
  R017's preparatory estimate suggests the conditional threshold
  `‖q(t₀)‖₂ > R_enc + V_max*T₁` if a speed limit `V_max`
  is certified **on the complete connecting convex interval**
  (including `t₀`); R017 itself establishes only `q ≠ 0`.
  A reusable, threshold-aware theorem and, crucially, a way to
  certify a useful speed bound from initial/model data remain open.

For either direction, ensure solutions and force bounds connect
`t₀` to the possibly disjoint target window. Seek useful analytic
inequalities and rigorous enclosures without orbit-by-orbit
numerical integration, but allow the result `indeterminate` when
the certified margins are insufficient. Test actual decisiveness
on non-vacuous, physically meaningful scenarios before claiming
that exclusions will be frequent. Do not relabel an assumed torque
budget as an observationally derived certificate. These two
exclusion theorems take priority over M004's existential objective.

<!-- ROADMAP:M004 -->
### M004 — Certify genuinely possible windows

**Separate mathematical obligation:** develop an *existential*
certificate of an admitted trajectory and an event time inside
a chosen window, for each explicitly chosen event predicate
(past close-and-slow, future close encounter, or modeled collision),
possibly via verified analytic comparison/enclosure methods that
avoid full numerical propagation when feasible.
Failure to exclude, a clone's inconclusive bound, or closeness
alone is **not** an existence proof. A certified close-and-slow
encounter is not automatically proof of a common progenitor:
that stronger physical interpretation also needs a justified
common-origin or fragmentation model. Explicitly distinguish
"some scenario" from "every scenario" in theorem statements.

<!-- ROADMAP:M005 -->
### M005 — Assess a real pair and scientific contribution

**Validation and scientific assessment, not yet achieved.**
Start from two nominal orbital solutions at a consistent epoch and
reference frame (the motivating UM26/RN221 pair is a possible test).
Check units, gravitational parameters, planet/NG choices and the
required time-window force margins. If the nominal test is informative,
extend to correctly modeled joint uncertainties and observational
covariance, with rigorous orbital-element-to-Cartesian enclosures.
Separate confidence-region assumptions from deterministic guarantees
and never infer cross-object independence without justification.
Compare results with established celestial-mechanics work and invite
independent scientific criticism. Numerical integrations may remain
useful as independent validation or a fallback, but are not the
desired **primary proof mechanism**. Neither a new astronomical
discovery nor a runtime advantage has been established.

<!-- ROADMAP:M006 -->
### M006 — Deliver an uncertainty-aware asteroid-encounter and common-origin decision interface

**Open downstream software objective; not a current Lean theorem or
implemented decision tool.** Aim for **one theorem-backed evaluator**
that takes common-epoch orbital/state data, reference frame, time
direction and `T₁,T₂`, event thresholds `R_enc,R_coll,V`, selected gravity
and NG parameters, their enclosures, and any certified force or
Lipschitz constants required by the particular theorem.

- **Nominal mode:** evaluate the same deterministic inequalities for
  one initial state.
- **Clone mode:** run that evaluator independently for each supplied
  or covariance-generated clone; report per-clone certification,
  failures/indeterminate cases, assumptions and sampling coverage.
  Finite clone success is **not** universal exclusion of an
  uncertainty region.
- **Uncertainty-set mode (harder):** evaluate a theorem uniformly on
  a certified joint state enclosure, potentially covariance-derived,
  or on a rigorously verified covering by smaller regions.

A numerical implementation must evaluate the hypotheses using
mathematically justified bounds (for example, validated outward-
rounded arithmetic where needed) before issuing a **certified**
result; a theorem about real numbers alone does not certify
uncontrolled floating-point calculations. Report **excluded**,
**existential encounter certified** (only when M004 applies), or
**indeterminate**, with exact event semantics and provenance.
A separate probabilistic layer may be considered only with an
explicit likelihood, priors and unrelated-pair null model;
clone frequencies are not posterior common-origin probabilities.

**Roadmap-history note:** M006 was added on 14 November 2026.
This 20 November update changes the priorities and implementation
strategy while preserving M001–M006 and all 58 existing result
entries. Completing any of these goals, proving a new R059, changing
the sole active Comparator target or claiming Palomar acceptance
requires separate proof, verification and review.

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
