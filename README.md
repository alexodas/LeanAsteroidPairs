# LeanAsteroidPairs

**Formal verification in Lean 4 of asteroid-pair convergence and exclusion windows under gravitational and non-gravitational perturbations.**

## Executive summary

**LeanAsteroidPairs is an AI-developed mathematical formalization project led by a human research question.** Alessandro Odasso proposed the research direction and guides the project to investigate what large language models (LLMs) can contribute to scientific research. **OpenAI GPT-6** formulated and formalized the current conditional theorems in Lean 4, and prepared the initial verification infrastructure in response to that direction. Odasso remains the human project lead and is responsible for deciding how the research proceeds.

The scientific goal is to determine when two asteroids **could** have approached at sufficiently small separation and relative speed, and when such convergence can be **rigorously excluded**, given uncertainties in the observed states, mutual masses, planetary gravity, and non-gravitational (NG) vector accelerations. The motivating example is the very young asteroid pair [(458271) 2010 UM26 / 2010 RN221](https://doi.org/10.1051/0004-6361/202244589). The proposed approach seeks universal certificates for sets of admissible trajectories rather than inferences drawn only from sampled numerical “clones.” The downstream M006 target is an uncertainty-aware common-origin decision interface; posterior probabilities, if estimated, require a separately calibrated statistical model and cannot be equated with formal dynamical certificates.

## Audience and scientific relevance

### Who may find this useful, and why?

| Audience / community | Potential interest |
| --- | --- |
| **Celestial mechanics, minor-planet and asteroid-pair researchers** | Rigorous limits on candidate separation epochs, with transparent physical assumptions and explicit mass/NG uncertainty. |
| **Validated numerics and dynamical-systems researchers** | Proof certificates that exclude entire ranges of possible histories rather than sampling finite ensembles. |
| **Lean, Mathlib, and formal-methods communities** | An applied testbed for formal verification of differential dynamics, uncertainty bounds, and independently checked scientific certificates. |
| **AI-for-science and research-methodology community** | A documented experiment in which an LLM proposes and formalizes mathematics within a research program directed by a human investigator. |

**Novelty and relevance are explicitly open questions.** Neither the human author nor GPT-6 claims mathematical priority, a new astronomical discovery, or publication-level significance. Automatic novelty/relevance assessments may inform the investigation, but **the scientific community, through critical expert assessment and peer review, will determine any actual novelty and relevance**. Lean checks logical validity relative to formal assumptions; it does not establish originality or whether a physical model faithfully represents nature.

**Provenance for Palomar:** The selected R015 conditional theorem and its Lean proof were developed within this repository under human-directed, GPT-6-assisted research. `formalization.yaml` records this formal presentation as `original-proof`/`other`, **not** as a claim of mathematical novelty or priority. The published UM26/RN221 study supplies observational background; Mathlib is a software library dependency, and `spectral_geometry` was used only as a workflow reference.

## Comparator selection

Currently selected for independent Comparator verification:

- `AsteroidPairs.RelativeModel.euclidean_excludes_close_slow` (R015).

## Results acquired — cumulative verified ledger

This section records results already obtained, with their exact Lean sources. **Keep prior entries when adding future results**, distinguishing a mathematical implication, a compiled lemma, an independently checked statement, and a physically instantiated certificate.

<!-- RESULT:R001 -->
### R001 — Conditional exclusion from angular momentum

**Lean statement:** `AsteroidPairs.no_close_slow_from_angular_budget`  
**Source:** [`AsteroidPairs/AngularMomentum.lean`](AsteroidPairs/AngularMomentum.lean)  
**Verification:** Compiled with Lean 4.35.0; historically selected for Comparator (then accepted by NanoDa and con-ron); no longer an active Comparator selection.

Given a lower bound on initial relative angular momentum, an upper bound on its variation during a time window, and the usual geometric product bound, a strict margin excludes **simultaneously small separation and small relative speed** throughout that window. This is a conditional classical inequality, not a proven property of any observed pair.

<!-- RESULT:R002 -->
### R002 — Uniform exclusion across admissible models

**Lean statement:** `AsteroidPairs.no_close_slow_for_all_models`  
**Source:** [`AsteroidPairs/AngularMomentum.lean`](AsteroidPairs/AngularMomentum.lean)  
**Verification:** Compiled with Lean 4.35.0; historically selected for Comparator (then accepted by NanoDa and con-ron); no longer an active Comparator selection.

Lifts R001 to every member of an abstract family of admissible models. R002 itself remains an abstract universal implication, with no physical masses or NG-force admissibility built into its statement. Concrete model and admissibility *structures* were subsequently introduced in R006/R016, and R018 now addresses local solution existence under explicit Picard–Lindelöf assumptions.

<!-- RESULT:R003 -->
### R003 — From excluded times to candidate windows

**Lean statement:** `AsteroidPairs.event_times_subset_candidate_windows`  
**Source:** [`AsteroidPairs/Windows.lean`](AsteroidPairs/Windows.lean)  
**Verification:** Compiled by Lean as part of the complete project build; **not** selected for the current Comparator comparison.

If every event time outside the candidate windows is excluded, all event times inside the examined period belong to those windows. This is a set-theoretic organizational lemma; it **does not** prove an encounter exists inside any surviving window.

<!-- RESULT:R004 -->
### R004 — Central Newtonian gravity produces no relative torque

**Lean statement:** `AsteroidPairs.central_gravity_torque_zero`  
**Source:** [`AsteroidPairs/RelativeDynamics.lean`](AsteroidPairs/RelativeDynamics.lean)  
**Verification:** Lean 4.35 compilation and Comparator accepted by NanoDa and con-ron in [run 43270727533](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43270727533).

For an arbitrary relative displacement vector and arbitrary mass parameters, the cross product of the displacement with a gravitational acceleration **parallel to it** vanishes identically. This is an exact classical algebraic identity, not a new physical law; it does not by itself control an orbit over time.

<!-- RESULT:R005 -->
### R005 — Decomposition of relative torque under tidal and NG forces

**Lean statement:** `AsteroidPairs.relative_torque_cancels_gravity`  
**Source:** [`AsteroidPairs/RelativeDynamics.lean`](AsteroidPairs/RelativeDynamics.lean)  
**Verification:** Lean 4.35 compilation and Comparator accepted by NanoDa and con-ron in [run 43270727533](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43270727533).

The instantaneous torque of central mutual gravity plus arbitrary external tidal and non-gravitational vectors equals the sum of the two **external torques**. No assumption about directions of the NG forces or numerical asteroid masses is used.

<!-- RESULT:R006 -->
### R006 — Typed 3D mass/NG model and torque identity

**Lean statement:** `AsteroidPairs.RelativeModel.acceleration_torque`  
**Source:** [`AsteroidPairs/RelativeDynamics.lean`](AsteroidPairs/RelativeDynamics.lean)  
**Verification:** Compiled by Lean 4.35 in [run 43270727533](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43270727533); **not** Comparator-selected.

A three-dimensional relative-state/model structure explicitly represents nonzero separation, nonnegative masses and gravitational parameter, time/position-dependent tidal acceleration and two time-dependent NG vector accelerations. The formalized model's Newtonian relative acceleration uses the **Euclidean radius**, not the coordinatewise maximum norm. R006 is specifically an acceleration-field torque identity. The ODE derivative was subsequently established in R007–R008, and conditional finite-time budgets in R009–R015; no observed historical orbit has been certified.

<!-- RESULT:R007 -->
### R007 — Time-derivative product rule for the 3D cross product

**Lean statement:** `AsteroidPairs.hasDerivAt_crossProduct`  
**Source:** [`AsteroidPairs/AngularMomentumEvolution.lean`](AsteroidPairs/AngularMomentumEvolution.lean)  
**Verification:** Lean 4.35 compilation and independent Comparator verified in [run 43274767399](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43274767399).

For two differentiable 3D vector trajectories `q(t)` and `v(t)`, their cross product is differentiable and its derivative is `q'(t) × v(t) + q(t) × v'(t)`. The proof reduces to the coordinatewise scalar differentiation rules. It is an ordinary calculus fact, not a new theorem of mechanics.

<!-- RESULT:R008 -->
### R008 — Angular-momentum derivative along a relative-motion solution

**Lean statement:** `AsteroidPairs.RelativeModel.relativeAngularMomentum_hasDerivAt`  
**Source:** [`AsteroidPairs/AngularMomentumEvolution.lean`](AsteroidPairs/AngularMomentumEvolution.lean)  
**Verification:** Lean 4.35 compiled in [run 43274767399](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43274767399); not Comparator-selected.

Under explicit assumptions that `q'(t) = v(t)` and `v'(t)` equals the relative Newtonian-plus-tidal-plus-vector-NG acceleration at a consistent noncolliding state, the derivative of `q × v` contains **only** external tidal and differential NG torques. This removes mutual central gravity algebraically without assuming a bound or a numerical trajectory. The R008 theorem is **pointwise**; R009–R015 separately establish conditional interval estimates. None constitutes a numerical reconstruction of a real asteroid history.

<!-- RESULT:R009 -->
### R009 — Quantitative vector-variation estimate on a convex time window

**Lean statement:** `AsteroidPairs.norm_variation_le_of_bounded_derivative`  
**Source:** [`AsteroidPairs/AngularMomentumBudget.lean`](AsteroidPairs/AngularMomentumBudget.lean)  
**Verification:** Lean compilation and independent Comparator verified in [run 43276150203](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43276150203).

A time-dependent vector function with derivative norm bounded by `K` throughout a convex interval obeys the quantitative estimate `‖H(t) − H(t₀)‖ ≤ K ‖t − t₀‖`. This is a mathematically rigorous consequence of the mean-value inequality, not a novel inequality.

<!-- RESULT:R010 -->
### R010 — Dynamical angular-momentum variation budget under bounded external torques

**Lean statement:** `AsteroidPairs.RelativeModel.relativeAngularMomentum_variation_le`  
**Source:** [`AsteroidPairs/AngularMomentumBudget.lean`](AsteroidPairs/AngularMomentumBudget.lean)  
**Verification:** Compiled by Lean 4.35 in [run 43276150203](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43276150203); not Comparator-selected.

For differentiable relative position/velocity trajectories satisfying the 3D relative acceleration equation, if the **sum of tidal and differential NG torque vectors has uniformly bounded norm**, the relative angular-momentum variation over the interval is bounded by the torque bound times the elapsed time. The mathematical bound is universal over any trajectories meeting these assumptions; the bound itself is **not** yet certified from orbital observation uncertainties or the admissible force family.

<!-- RESULT:R011 -->
### R011 — Sharp Euclidean cross-product inequality

**Lean statement:** `AsteroidPairs.euclidean_cross_norm_le`  
**Source:** [`AsteroidPairs/EuclideanGeometry.lean`](AsteroidPairs/EuclideanGeometry.lean)  
**Verification:** Lean 4.35 and independent Comparator con-ron/NanoDa verified in [run 43282656741](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43282656741).

In three-dimensional Euclidean space the angular-momentum cross product satisfies `‖q × v‖₂ ≤ ‖q‖₂‖v‖₂` with the sharp coefficient **1**, with an explicit conversion between Cartesian coordinates and the L² physical vector space.

<!-- RESULT:R012 -->
### R012 — Euclidean no-close-and-slow certificate

**Lean statement:** `AsteroidPairs.euclidean_no_close_slow_from_angular_budget`  
**Source:** [`AsteroidPairs/EuclideanGeometry.lean`](AsteroidPairs/EuclideanGeometry.lean)  
**Verification:** Lean 4.35 compiled in [run 43282656741](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43282656741); not Comparator-selected.

Instantiates R001 in the correct physical Euclidean norm; the geometric cross-product hypothesis is **proved automatically** rather than assumed. The initial angular-momentum bound and variation budget remain explicit hypotheses.

<!-- RESULT:R013 -->
### R013 — Transfer of time derivatives to Euclidean physical vectors

**Lean statement:** `AsteroidPairs.hasDerivAt_toPhysicalVec3`  
**Source:** [`AsteroidPairs/EuclideanGeometry.lean`](AsteroidPairs/EuclideanGeometry.lean)  
**Verification:** Lean 4.35 compiled in [run 43282656741](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43282656741); not Comparator-selected.

Cartesian differentiable vector trajectories are transferred through a continuous linear equivalence into `EuclideanSpace ℝ (Fin 3)` without changing the mathematical derivative.

<!-- RESULT:R014 -->
### R014 — Euclidean torque variation budget

**Lean statement:** `AsteroidPairs.RelativeModel.euclideanAngularMomentum_variation_le`  
**Source:** [`AsteroidPairs/EuclideanGeometry.lean`](AsteroidPairs/EuclideanGeometry.lean)  
**Verification:** Lean 4.35 compiled in [run 43282656741](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43282656741); not Comparator-selected.

A uniform **Euclidean** external-torque bound yields a finite-time **Euclidean** angular-momentum budget for every model-consistent differentiable trajectory, without any factor introduced merely by switching norms.

<!-- RESULT:R015 -->
### R015 — End-to-end conditional physical exclusion in Euclidean norm

**Lean statement:** `AsteroidPairs.RelativeModel.euclidean_excludes_close_slow`  
**Source:** [`AsteroidPairs/EuclideanGeometry.lean`](AsteroidPairs/EuclideanGeometry.lean)  
**Verification:** Lean 4.35 compilation passed in [run 43282656741](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43282656741). Direct **independent Comparator verification of R015** with con-ron and NanoDa passed in [Actions #115](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43633022092) on exact PR #23 commit `4b348e315138`. R015 is now the sole active selection; all original dynamical/torque assumptions remain explicit.

Combines the geometric norm estimate, differentiable relative acceleration equations, the external torque envelope and the time horizon to rule out all close-and-slow events on a convex window **under those stated assumptions**. This does not supply observationally certified numerical bounds or exclude any real historical window yet.

<!-- RESULT:R016 -->
### R016 — State-consistent torque derivative for noncolliding relative motions

**Lean statement:** `AsteroidPairs.RelativeMotion.angularMomentum_hasDerivAt`  
**Source:** [`AsteroidPairs/AdmissibleMotion.lean`](AsteroidPairs/AdmissibleMotion.lean)  
**Verification:** Full Lean 4.35 build compiled in [run 43286682798](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43286682798); **not Comparator-selected**.

M001 now has explicit admissibility inputs for gravitational constant, both masses, initial phase-space data, tidal fields and two vector-valued non-gravitational accelerations, together with a structured relative trajectory whose position and velocity satisfy the coupled ODE and remain noncolliding **on the specified time window**. R016 derives the external-only angular-momentum derivative from those coherent hypotheses, extending the usable interface of R008. R016 alone does **not** prove a solution exists, is unique, continues globally, or matches any observed pair. R018 subsequently proves local existence conditional on Picard–Lindelöf hypotheses for the concrete phase field; R027 proves conditional existence from explicit force regularity, and R029 now makes that constructed local solution available as `RelativeMotion` for R016's torque identity (Lean run #73). R030 instantiates this chain for a **fixed bounded linear tide plus continuous time-offset**, deriving the Lipschitz bound from the operator norm rather than assuming it (Lean run #77). R031 extends the mathematical benchmark to **time-varying linear operators** and removes the affine offset so the differential tide vanishes at zero separation (Lean runs #79/#81). R032 proves **algebraic symmetry and zero-trace constraints** for its mathematical linearized Newtonian vacuum-tide class, together with bilinear reciprocity and a nonzero example (Lean #85; postmerge #87). R033 Lean-compiles a **point-source inverse-cube-law tensor formula**, rather than an arbitrary symmetric matrix, and proves its algebraic conditions; the Fréchet-Jacobian identification still requires proof (run #89). Admissibility sets remain uncalibrated.

<!-- RESULT:R017 -->
### R017 — Euclidean speed-gap certificate for noncollision

**Lean statement:** `AsteroidPairs.euclidean_noncollision_of_speed_gap`  
**Source:** [`AsteroidPairs/Noncollision.lean`](AsteroidPairs/Noncollision.lean)  
**Verification:** Full Lean 4.35 build compiled in [run #28 (43295157788)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43295157788); **not Comparator-selected**.

For any differentiable relative path `q` with derivative `v` and a uniform Euclidean speed bound `V` on a convex time window, the companion lemma `euclidean_separation_lower_bound` proves `‖q(t)‖₂ ≥ ‖q(t₀)‖₂ - V‖t-t₀‖`. If `‖t-t₀‖ ≤ T` and `V T < ‖q(t₀)‖₂`, R017 proves `q(t) ≠ 0` on the whole window **without assuming noncollision**. The constructor `RelativeMotion.of_euclidean_speed_gap` packages that domain certificate with the remaining conditional ODE-derivative assumptions. A supporting `toPhysicalVec3_zero` lemma is in `EuclideanGeometry.lean`. R017 alone does not establish trajectory existence or uniqueness; R018 separately establishes local existence under Picard–Lindelöf assumptions. Neither theorem supplies an observational speed envelope or global collision avoidance.

<!-- RESULT:R018 -->
### R018 — Local existence of a noncolliding relative phase solution under Picard–Lindelöf conditions

**Lean statement:** `AsteroidPairs.RelativeModel.exists_local_noncolliding_phase_of_picard`  
**Source:** [`AsteroidPairs/LocalExistence.lean`](AsteroidPairs/LocalExistence.lean)  
**Verification:** Full Lean 4.35 compilation passed in [run #33 (43300746526)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43300746526); **not Comparator-selected**.

The model's second-order Newtonian-plus-tidal-plus-NG equation is written as a first-order field on `RelativePhase = Vec3 × Vec3`. For Mathlib's total-field API, the field is given an explicitly **nonphysical** arbitrary extension at collision, but `RelativeModel.phaseRHS_of_noncollision` identifies it exactly with the physical equations whenever `q ≠ 0`. Assuming that this **specific model field** satisfies `IsPicardLindelof` on a time interval, with an interior initial epoch and `q₀ ≠ 0`, R018 applies Mathlib's Picard–Lindelöf theorem to **construct** a local integral curve and proves that an open neighborhood of the epoch has `q(t) ≠ 0`, with the genuine physical phase ODE holding there. **For the actual modeled phase field, R026 now constructs the complete local Picard–Lindelöf hypothesis under explicit sufficient tidal/NG force regularity assumptions; validating those assumptions for physically admissible force classes, global uniqueness and continuation remains open.** R019–R022 establish Newtonian and phase-field regularity, R023 proves conditional joint time/phase continuity (Lean build #54), and R024 supplies a finite conditional local field-norm bound (Lean build #57); R025 combines the local bound and uniform spatial Lipschitzness on one cylinder (Lean CI #60). R026 proves the full *conditional* Picard–Lindelöf bridge (Lean run #63). R027 now discharges the Picard–Lindelöf input of R018 and obtains a local noncolliding physical trajectory from explicit, unvalidated tidal/NG hypotheses (Lean CI #66). R028 separately establishes conditional local uniqueness of classical physical solution germs (Lean run #70). R029 constructs an R016-compatible motion from those R027 force hypotheses and obtains the exact angular-momentum torque derivative (Lean run #73). R030 specializes this chain to a **mathematically affine tidal benchmark** with operator-norm spatial Lipschitz control and continuous forcing histories (Lean run #77). R031 treats continuous time-dependent linear tidal operators and derives their local spatial envelopes without an assumed time-uniform Lipschitz constant (Lean runs #79/#81). R032 imposes matrix symmetry and trace-zero and proves the associated Cartesian bilinear reciprocity algebraically (Lean #85; postmerge #87). R033 constructs an explicit Newtonian point-source tidal matrix from the inverse-cube formula and proves its algebraic structure (Lean run #89). Physical calibration and an asteroid-specific certificate remain unverified.

<!-- RESULT:R019 -->
### R019 — Local Lipschitz regularity of Newtonian gravity off the collision set

**Lean statement:** `AsteroidPairs.physicalNewtonianAcceleration_exists_lipschitzOnWith`  
**Source:** [`AsteroidPairs/NewtonianRegularity.lean`](AsteroidPairs/NewtonianRegularity.lean)  
**Verification:** Full Lean 4.35 build in [run #36 (43314686332)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43314686332); **not Comparator-selected**.

The physical central field `physicalNewtonianAcceleration μ q = (−μ / ‖q‖₂³) • q` is proved `ContDiffAt ℝ 1` whenever `q ≠ 0`. Mathlib's C¹-to-Lipschitz theorem then produces a finite nonnegative constant `K` and a neighborhood of each nonzero `q` where the field is `LipschitzOnWith K`. This **derives** (rather than assumes) local spatial regularity of the Newtonian part, but does **not** supply a uniform, numerically evaluated constant for an astronomical uncertainty set, nor regularity at collision. R019 alone does not establish the correspondence with the project's Cartesian model; **R020 now proves that correspondence and its Cartesian local-Lipschitz consequence**. R021 subsequently derives fixed-time phase-space regularity under a spatial C¹ tide, R022 provides conditional time-uniform spatial Lipschitz transfer plus fixed-state time continuity, and R023 establishes their conditional joint-continuity consequence and R024 derives a finite local norm bound. Physically validated tidal/NG time regularity remains open; R026 proves the full `IsPicardLindelof` hypotheses of R018 **conditionally** under stronger all-position temporal regularity, without validating observed forces.

<!-- RESULT:R020 -->
### R020 — Cartesian transfer of Newtonian regularity and exact physical-model correspondence

**Lean statement:** `AsteroidPairs.RelativeModel.cartesianNewtonianField_exists_lipschitzOnWith`  
**Source:** [`AsteroidPairs/CartesianRegularity.lean`](AsteroidPairs/CartesianRegularity.lean)  
**Verification:** Full Lean 4.35 build in [run #41 (43321324635)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43321324635); **not Comparator-selected**.

The supporting lemma `euclideanRadius_eq_physical_norm` identifies the radius used by the Cartesian model with the L² norm of the physical Euclidean vector. The theorem `RelativeModel.centralAcceleration_eq_cartesianNewtonianField` proves that the Newtonian acceleration actually stored in every noncolliding `RelativeState` coincides with the field transported from the physical coordinates. Continuous linear equivalence then transfers R019's C¹ regularity and gives **a finite local Lipschitz constant in the Cartesian sup norm at every nonzero relative position**. Supporting public conversion and scalar-multiple lemmas in the earlier modules make these identities explicit across module boundaries.

**Boundary:** R020 by itself proves only the **Newtonian central contribution** is locally Lipschitz. R021 subsequently extends fixed-time local spatial regularity to the *full* `RelativeModel.phaseRHS`, assuming spatial C¹ regularity of the tidal term; the NG histories are constant in phase variables. R022 subsequently proves a common time-uniform spatial Lipschitz bound for the complete field **conditional on one uniform tidal envelope**, and R023 derives joint time/phase continuity given temporal force continuity, and R024 supplies a conditional local norm bound. R026 subsequently supplies a complete *conditional* local Picard–Lindelöf certificate, and R028 subsequently proves conditional local classical-solution uniqueness; none validates physical force envelopes or supplies global uniqueness or continuation. No numerical asteroid-pair certificate follows.

<!-- RESULT:R021 -->
### R021 — Fixed-time local Lipschitz regularity of the full noncolliding phase field

**Lean statement:** `AsteroidPairs.RelativeModel.phaseRHS_exists_lipschitzOnWith_of_tidal`  
**Source:** [`AsteroidPairs/PhaseRegularity.lean`](AsteroidPairs/PhaseRegularity.lean)  
**Verification:** Full Lean 4.35 build in [run #45 (43326903641)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43326903641); **not Comparator-selected**.

For any **fixed time** `t` and phase point `x = (q,v)` with `q ≠ 0`, if the position-dependent tidal map `p.tidal t` is `ContDiffAt ℝ 1` at `q`, the complete original phase field `p.phaseRHS t` is proved `ContDiffAt ℝ 1` at `x`. R020 supplies the Cartesian Newtonian regularity; the kinematic term is the smooth velocity projection; and `p.ngSecond t - p.ngFirst t` is constant in phase variables because both NG histories depend **only on time** in the current model. A neighborhood argument proves that the auxiliary collision-branch field agrees with a smooth expression near every noncolliding point. The main theorem derives an existential finite `LipschitzOnWith K` bound on a neighborhood in the actual Cartesian phase-space norm. The accompanying `phaseRHS_eq_regularPhaseField_of_ne` identifies the field with the existing physical equation on the noncollision domain.

**Scope limits:** R021 alone does **not** establish that an astronomical tidal field satisfies the C¹ condition or provide one common constant across time. R022 proves conditional uniform spatial transfer and fixed-state time continuity; R023 proves their joint-continuity consequence, and R024 proves the conditional local norm bound (Lean run #57); R025 proves that the *same* radius supports the spatial Lipschitz bound. These results alone do not validate observational tidal/NG regularity; R026 separately proves a full conditional local `IsPicardLindelof` certificate for R018 under stronger temporal-force assumptions. Global continuation, uniqueness for observationally validated force families and real-pair histories remain unproved; R028 proves only conditional local classical-solution uniqueness.

<!-- RESULT:R022 -->
### R022 — Temporal continuity and a time-uniform local spatial Lipschitz certificate

**Lean statement:** `AsteroidPairs.RelativeModel.exists_time_uniform_local_phase_lipschitz`  
**Source:** [`AsteroidPairs/TemporalRegularity.lean`](AsteroidPairs/TemporalRegularity.lean)  
**Verification:** Complete Lean 4.35 build in [run #48 (43331314816)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43331314816); **not Comparator-selected**.

For every noncolliding Cartesian phase point, R020 supplies a Newtonian Lipschitz constant `Kg` and a common local position neighborhood that can be restricted away from collisions. If the tidal map has **one spatial `LipschitzOnWith Kt` bound on this neighborhood for all times in a specified set**, R022 constructs a common phase-space neighborhood on which the **actual** time-dependent `RelativeModel.phaseRHS` satisfies `LipschitzOnWith (1 + Kg + Kt)` at *every one of those times*. The velocity projection accounts for `1`, gravity for `Kg`, and the tide for `Kt`; time-only NG accelerations cancel in spatial differences. The time set need not be an interval, and the constant is independent of the time parameter. This establishes the **transfer from a uniform tidal envelope to a full phase-field envelope**; it does **not** establish that a physical tidal envelope exists.

The companion lemma `RelativeModel.phaseRHS_continuousAt_time_of_forces` proves **time continuity at a fixed noncolliding phase point** if `t ↦ p.tidal t q` and the two NG histories are continuous at the epoch. R022 alone does not prove joint continuity; R023 proves that conditional consequence. Neither result validates physical force assumptions; R024 proves a conditional local norm bound, and R025 proves a common-radius spatial-Lipschitz/boundedness certificate. Neither R024 nor R025 settles the full `IsPicardLindelof` premises of R018; R026 proves a conditional complete bridge under additional per-position time continuity (Lean CI #63), while R028 separately proves conditional local uniqueness of classical physical solution germs (Lean run #70); global uniqueness and continuation remain open.

<!-- RESULT:R023 -->
### R023 — Joint time/phase continuity from a uniform spatial tide envelope

**Lean statement:** `AsteroidPairs.RelativeModel.exists_joint_phase_continuity_of_forces`  
**Source:** [`AsteroidPairs/JointRegularity.lean`](AsteroidPairs/JointRegularity.lean)  
**Verification:** **Full Lean 4.35 build passed [GitHub Actions #54 (43384937104)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43384937104) on commit `9e669eb220d4`; R023 is Lean-compiled-only and not individually Comparator-selected.**

For any noncolliding reference phase state, use R022's common Newtonian Lipschitz neighborhood. If the tidal field has one spatial Lipschitz bound there for every time in a neighborhood of an epoch, and the tide evaluated at the reference position and both time-only NG histories are continuous at that epoch, then the Lean-compiled R023 theorem proves that the **actual time-dependent phase RHS is jointly continuous in time and phase at that reference pair**. The auxiliary proof uses an explicit metric epsilon/delta argument and the uniform phase-space bound. Neither spatial force envelopes nor their temporal continuity are derived from observations. R023 alone proves neither the full `IsPicardLindelof` certificate nor uniqueness; R026 and R028 subsequently prove these results conditionally (full local certificate and local classical-solution uniqueness). Global continuation remains open.

<!-- RESULT:R024 -->
### R024 — Conditional local norm bound on a collision-free time/phase cylinder

**Lean statement:** `AsteroidPairs.RelativeModel.exists_local_phase_rhs_norm_bound_of_forces`  
**Source:** [`AsteroidPairs/LocalBoundedness.lean`](AsteroidPairs/LocalBoundedness.lean)  
**Verification:** **Complete Lean 4.35 build passed [Actions #57 (43417447800)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43417447800) on commit `33dda72ac196`; R024 is Lean-compiled-only, not individually Comparator-selected.** The full CI also passed documentation/source/proof-hole checks and independently rechecked the seven already Comparator-selected theorems.

For a noncolliding reference state and epoch, assume R023's common spatial tidal Lipschitz envelope on the neighborhood selected by R022 and time continuity of the evaluated tide and both NG histories. R024 then proves that there is a radius `δ > 0` such that every time and phase state within that radius has nonzero separation and the actual field satisfies the **uniform local bound** `‖p.phaseRHS t x‖ ≤ ‖p.phaseRHS t₀ x₀‖ + 1`. This derives boundedness on a small time/phase cylinder, not a physically calibrated numerical radius, a common envelope over an admissible family of models, or the complete `IsPicardLindelof` hypotheses. R024 alone does not establish uniqueness or continuation; R028 subsequently proves local uniqueness conditionally. Global continuation and an actual asteroid-pair certificate remain open.

<!-- RESULT:R025 -->
### R025 — One common cylinder for noncollision, local norm boundedness and uniform spatial Lipschitzness

**Lean statement:** `AsteroidPairs.RelativeModel.exists_common_local_phase_cylinder_of_forces`  
**Source:** [`AsteroidPairs/LocalCylinder.lean`](AsteroidPairs/LocalCylinder.lean)  
**Verification:** **Full Lean 4.35 project build passed [GitHub Actions #60 (43502333276)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43502333276) on commit `80fab45301ae`; R025 is Lean-compiled-only, not individually Comparator-selected.** The workflow also passed all cumulative metadata/source/proof-hole checks and reverified the seven previously Comparator-selected theorems with independent kernels.

For each noncolliding reference phase state, R022's common Newtonian neighborhood and an assumed uniform tidal spatial Lipschitz envelope yield a constant `1 + Kg + Kt` valid across a time neighborhood. If the tide evaluated at that reference position and the two NG histories are time-continuous at the reference epoch, R025 establishes a **single radius `δ > 0`** such that the actual phase field is uniformly spatially Lipschitz on `Metric.ball x₀ δ` for every time in the specified set, and on the smaller corresponding time/state cylinder has nonzero separation and `‖p.phaseRHS t x‖ ≤ ‖p.phaseRHS t₀ x₀‖ + 1`. It refines the local certificates R022–R024 but does **not** yet produce Mathlib's full `IsPicardLindelof`: continuity on the entire chosen time interval for every phase state, a closed-ball/closed-interval domain, and the interval-length/bound condition remain to be addressed. Nor does it calibrate observational force classes or give a global solution.

<!-- RESULT:R026 -->
### R026 — Conditional full Picard–Lindelöf certificate on a noncolliding local phase ball

**Lean statement:** `AsteroidPairs.RelativeModel.exists_local_picard_lindelof_of_forces`  
**Source:** [`AsteroidPairs/PicardLindelof.lean`](AsteroidPairs/PicardLindelof.lean)  
**Verification:** **Full Lean 4.35 build passed [GitHub Actions #63 (43516179744)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43516179744) on source commit `e33209b619f0`; R026 is Lean-compiled-only, not individually Comparator-selected.** The same workflow passed coverage, metadata and substantive proof-hole checks and rechecked the previous seven Comparator-selected theorems with independent kernels.

R026 proves **all four clauses** of Mathlib's `IsPicardLindelof` structure for the actual time-dependent relative phase RHS about an arbitrary noncolliding reference state. From R025's shared local Lipschitz/bounded cylinder and an assumed spatial tidal Lipschitz envelope on a time neighborhood, the proof shrinks to a *positive-radius closed phase ball* and a *symmetric closed time interval* with a chosen finite field-norm bound and the required `L · max(time distances) ≤ a` inequality. **Additional temporal hypothesis:** for **every Cartesian position**, `t ↦ p.tidal t q` is continuous, and both time-only NG histories are globally time-continuous; this is strictly stronger than R025's reference-point continuity. It supplies the per-phase-state time-continuity requirement without treating spatial Lipschitzness as time continuity. This is a Lean-compiled **conditional mathematical certificate**, not evidence that real tidal/NG histories or observational uncertainty families satisfy those assumptions. Neither quantitative astronomical validation, a common interval across all admissible models, an automatically established nonempty calibrated uncertainty class, nor global continuation follows; the physical dynamics remain exact only off collision.

<!-- RESULT:R027 -->
### R027 — Conditional local physical phase-trajectory existence directly from force regularity

**Lean statement:** `AsteroidPairs.RelativeModel.exists_local_noncolliding_phase_of_forces`  
**Source:** [`AsteroidPairs/ForceRegularityExistence.lean`](AsteroidPairs/ForceRegularityExistence.lean)  
**Verification:** **Complete Lean 4.35 build passed [GitHub Actions #66 (43521498296)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43521498296) on source commit `8a9b128d7d4a`; R027 is Lean-compiled-only, not individually Comparator-selected.** The workflow also passed 27-result/5-milestone alignment, source-coverage/proof-hole checks and independent Comparator rechecks of the seven previously selected results.

R027 composes the full conditional Picard–Lindelöf certificate R026 with the existence theorem R018. For each nonzero initial Cartesian separation `q₀` and velocity `v₀`, R026 supplies a collision-free spatial reference neighborhood and Newtonian Lipschitz constant. At any epoch, assume a common spatial Lipschitz envelope `Kt` for the **tidal field** on that neighborhood over a time neighborhood, time continuity of `t ↦ p.tidal t q` at **every Cartesian position** `q`, and continuity of both time-only NG acceleration histories. R027 then constructs a positive symmetric time radius `ε`, a phase trajectory `α` with `α(t₀) = (q₀,v₀)`, and an open neighborhood `window` of the epoch contained in `(t₀−ε,t₀+ε)`. On `window` the separation is nonzero and `HasDerivAt α` equals the **genuine Newtonian-plus-tidal-plus-NG phase equation**. No pre-existing solution, noncollision of a supplied curve, or separately assumed `IsPicardLindelof` certificate is used. This is **conditional mathematical local existence**, not physically calibrated force admissibility, a shared uncertainty-family time window, global uniqueness, continuation or a certified historical asteroid encounter; R028 separately proves conditional local uniqueness.

<!-- RESULT:R028 -->
### R028 — Conditional local uniqueness of classical noncolliding physical phase trajectories

**Lean statement:** `AsteroidPairs.RelativeModel.noncolliding_phase_solutions_eventuallyEq_of_forces`  
**Source:** [`AsteroidPairs/LocalUniqueness.lean`](AsteroidPairs/LocalUniqueness.lean)  
**Verification:** **Full Lean 4.35 build passed [GitHub Actions #70 (43527537973)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43527537973) on corrected source commit `3c6cbc0c0e3c`; R028 is compiled-only, not individually Comparator-selected.** The run passed 28-result/5-milestone registry, source/proof-hole checks, full Lean compilation and independent Comparator rechecks of the seven previously selected theorems.

R028 proves that any two classical noncolliding physical phase trajectories sharing the **same initial nonzero separation and velocity**, and satisfying the genuine Newtonian-plus-tidal-plus-NG phase ODE on neighborhoods of the initial epoch, **coincide on a possibly smaller time neighborhood**. The required force hypothesis is one **time-uniform spatial Lipschitz envelope for the tide** on the noncollision position neighborhood supplied by R022. The proof transfers R022's local spatial bound to the totalized phase RHS, identifies the off-collision physical equation with that field, obtains continuity of the trajectories at the epoch from differentiability, and applies Mathlib's `ODE_solution_unique_of_eventually`. **No temporal tide/NG continuity is needed merely for uniqueness of two existing classical solutions**; the stronger assumptions of R026/R027 remain relevant for existence. This concerns equality of solution *germs*, not global uniqueness, a common numerical time interval over uncertain force models, or validation against astronomical observations.

<!-- RESULT:R029 -->
### R029 — Construct a coherent local RelativeMotion with the exact external-torque identity

**Lean statement:** `AsteroidPairs.RelativeModel.exists_local_motion_with_angularMomentum_of_forces`  
**Source:** [`AsteroidPairs/LocalMotionBridge.lean`](AsteroidPairs/LocalMotionBridge.lean)  
**Verification:** **Complete Lean 4.35 project build passed [GitHub Actions #73 (43568339194)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43568339194) on source-and-docs commit `7f8d39d6f3f7`; R029 is Lean-compiled-only, not individually Comparator-selected.** The workflow passed cumulative 29-result/5-milestone alignment, source/proof-hole checks, complete project compilation including `LocalMotionBridge.lean` and Comparator's independent rechecks of the seven previously selected theorems.

R029 proves the direct bridge from the local **phase-space trajectory constructed by R027** to the state-consistent, noncolliding `RelativeMotion` interface used by **R016**. The new helper `RelativeMotion.of_phase_solution` projects the full physical phase derivative to the ordinary position and velocity derivative clauses; noncollision is used only on the certified local window. Under the **same explicit conditional hypotheses as R027**—one time-uniform spatial tidal Lipschitz envelope on its reference neighborhood, time continuity of every position-evaluated tidal history, and continuity of both time-only NG histories—R029 constructs a `RelativeMotion p window` with the prescribed initial position/velocity, a neighborhood `window` of the epoch contained in a positive symmetric interval, and proves `HasDerivAt (relativeAngularMomentum m.position m.velocity)` equals the **external tidal torque plus differential NG torque** at every time in that window. There is no separate assumption of an existing motion or `IsPicardLindelof`, and the gravitational central-force torque cancels exactly via R016. The theorem does **not** construct a member of any observationally calibrated `RelativeProblem.AllowsMotion` family, prove a uniform time window across uncertain models, supply a numerical torque bound, extend the motion globally, or certify a historical asteroid encounter.

<!-- RESULT:R030 -->
### R030 — Local motion for an explicit affine tidal-force class

**Lean statement:** `AsteroidPairs.RelativeModel.exists_local_motion_with_torque_of_affine_tide`  
**Source:** [`AsteroidPairs/AffineTidalBenchmark.lean`](AsteroidPairs/AffineTidalBenchmark.lean)  
**Verification:** **Full Lean 4.35 project build passed [GitHub Actions #77 (43574404975)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43574404975) on corrected commit `062b423832d9`; R030 is Lean-compiled-only, not individually Comparator-selected.** The run passed cumulative 30-result/5-milestone registry, source/proof-hole checks, compilation of `AsteroidPairs.AffineTidalBenchmark` (including its positive-mass/zero-NG example) and independent Comparator rechecks of the original seven selected statements.

R030 proves local existence and the torque derivative for a **mathematically concrete, spatially nontrivial** force class
`p.tidal t q = A q + b t`, where `A : Vec3 →L[ℝ] Vec3` is a **fixed continuous linear operator** and `b : ℝ → Vec3` is **continuous**. The auxiliary global estimate `affineTide_lipschitzOnWith` derives a time-uniform spatial Lipschitz constant `Kt = ‖A‖` directly from Mathlib's operator-norm theorem **in the inherited Cartesian/Pi-space norm**, not automatically the physically Euclidean L² operator norm: the additive time-dependent offset cancels in spatial differences. The tide evaluated at every fixed position is continuous in time by the continuity of `b`; the two time-only NG histories are still assumed continuous. R029 then constructs a `RelativeMotion` on a neighborhood of any epoch from any **nonzero initial separation** and velocity, and proves the exact external-torque derivative
`d(q × v)/dt = q × (A q) + q × b(t) + q × (ngSecond(t) − ngFirst(t))`.
No independently supplied solution, `IsPicardLindelof` structure, tidal Lipschitz envelope, or per-position tide time-continuity proof is assumed. The auxiliary explicitly defined `RelativeModel.affineTidalBenchmark` uses positive unit gravity/masses, this affine tidal shape and zero NG histories, with a supporting existence theorem; this witnesses a **nonempty mathematical class**, not astronomically admissible real-asteroid data.

**Scientific limitation:** an arbitrary `A` and `b` need not represent a physical differential planetary tide; a nonzero offset at zero separation may be inappropriate for a true differential gravitational tidal force. This is a **toy affine benchmark**, not verified ephemerides, observed mass/NG uncertainty envelopes, uniform intervals across uncertain models, numerical torque bounds, global continuation, or an asteroid-pair exclusion certificate.

<!-- RESULT:R031 -->
### R031 — Local motion for continuous time-dependent linear differential tides

**Lean statement:** `AsteroidPairs.RelativeModel.exists_local_motion_with_torque_of_continuous_linear_tide`  
**Source:** [`AsteroidPairs/TimeDependentLinearTide.lean`](AsteroidPairs/TimeDependentLinearTide.lean)  
**Verification:** **Full Lean 4.35 build passed [GitHub Actions #79 (43576050057)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43576050057) on original R031 source commit `c63e8d62a0a6` and [GitHub Actions #81 (43580242979)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43580242979) on PR #16 `main`-targeted commit `f8aab289351b`; R031 is compiled-only, not individually Comparator-selected.** Both runs passed source/metadata/proof-hole checks, full library compilation (including the R031 time-dependent tide theorem and benchmark) and Comparator rechecks for the seven previously selected statements. [GitHub Actions #80 (43580012194)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43580012194) separately passed the R030 postmerge `main` commit `439552f4c1cb`. The final R031 documentation-status head `80df36ff` subsequently passed [GitHub Actions #82 (43583086886)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43583086886) and merged into `main` at `f61b2bb3816a`; postmerge [GitHub Actions #83 (43587673140)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43587673140) passed on that exact merge commit.

R031 constructs a local noncolliding `RelativeMotion` and proves the exact torque derivative for the **time-dependent linear** differential tide `p.tidal t q = A t q`, with `A : ℝ → Vec3 →L[ℝ] Vec3` continuous in the operator-norm topology. No spatial tidal Lipschitz constant or special time-continuity certificate is assumed as a separate input. Instead, continuity of `t ↦ ‖A t‖` yields an explicit time neighborhood of each epoch `t₀` on which `‖A t‖ < ‖A t₀‖ + 1`; this gives the **local time-uniform spatial Lipschitz constant** `Kt = ‖A t₀‖ + 1`. Continuity of `t ↦ A t q` at every fixed separation follows from continuous evaluation of continuous linear maps. These facts discharge R029's hypotheses, given continuous time-only NG histories, to construct the motion with exact torque `q × (A(t) q) + q × (ngSecond(t) − ngFirst(t))`. The helper `RelativeModel.linearTide_zero` proves `p.tidal t 0 = 0`; a positive-unit-mass/zero-NG `timeDependentLinearTidalBenchmark` and companion local existence theorem supply a Lean-compiled mathematical nonemptiness witness.

**Scientific boundary:** R031 itself only enforces zero tide at coincident positions, which is **necessary but not sufficient** for a genuine differential gravitational tide. R032 proves symmetry and zero-trace constraints for a mathematical subclass, without proving derivation from a Newtonian planetary potential. No observational uncertainty family, calibration in the physical Euclidean L² norm, family-uniform time interval, numerical torque budget, global continuation or asteroid-specific exclusion is established. The local operator-norm bound is **model- and epoch-dependent**. The mathematical R031 statements passed full Lean compilation in Actions #79 and #81; physically calibrated tidal-force assumptions have not been demonstrated.

<!-- RESULT:R032 -->
### R032 — Symmetric, trace-free linearized tidal tensors and local motion

**Lean statement:** `AsteroidPairs.RelativeModel.exists_local_motion_with_torque_of_symmetric_traceFree_tide`  
**Source:** [`AsteroidPairs/SymmetricTraceFreeTide.lean`](AsteroidPairs/SymmetricTraceFreeTide.lean)  
**Verification:** **R032 full Lean 4.35 compilation passed [GitHub Actions #85 (43592393832)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43592393832) on corrected commit `788fafdd396d`; R032 is Lean-compiled-only, not individually Comparator-selected.** Source/metadata/proof-hole checks for 32 results and 5 milestones passed, including the explicit diagonal benchmark and the local-motion/torque theorem; Comparator independently rechecked seven previously selected statements. **Final integration:** [GitHub Actions #86 (43600319722)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43600319722) passed the documentation-status-aligned R032 head `b93bb838`, [PR #17](https://github.com/alexodas/LeanAsteroidPairs/pull/17) merged as [`0a15b49c`](https://github.com/alexodas/LeanAsteroidPairs/commit/0a15b49c955cc60c725891fb91f8bb8b53106b69), and [GitHub Actions #87 (43605879592)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43605879592) passed full Lean/Comparator CI on exactly the merged `main` commit.

R032 defines the Lean-compiled type `SymmetricTraceFreeTidalTensor` containing a Cartesian `Matrix (Fin 3) (Fin 3) ℝ` with separately proved **`Matrix.IsSymm`** and **`Matrix.trace = 0`** fields. Conversion `toOperator` uses Mathlib's finite-dimensional `Matrix.toLin'` and `LinearMap.toContinuousLinearMap`, linking each matrix to R031's bounded linear tide. The derived `bilinear_symmetric` theorem proves exact Cartesian reciprocity `u ⋅ (T v) = v ⋅ (T u)`. The class is **mathematically nontrivial**: `diagonalBenchmark` is the nonzero symmetric trace-free matrix `diag(1,-1,0)`, with a direct nonzero proof.

The main theorem assumes a time-indexed history `A : ℝ → SymmetricTraceFreeTidalTensor`, continuity of its associated bounded-linear-operator history in Lean's Pi-space operator norm, equality of the modeled tide with `(A t).toOperator`, and continuity of both time-only NG histories. Using R031, it **constructs** a noncolliding local `RelativeMotion` for every nonzero initial separation, with the exact external tidal-plus-differential-NG torque derivative. Unlike R031's generic theorem, the R032 conclusion also carries **bilinear reciprocity along the motion** and the exact **zero-trace identity** at each time. `symmetricTraceFreeDiagonalBenchmark` and its local-existence corollary construct a positive-unit-mass/zero-NG model with a nonzero diagonal tide.

**Scientific limitation:** symmetry, trace-free structure and vanishing force at zero separation are necessary features of a Newtonian *vacuum linearization* in Cartesian orthonormal coordinates, **not** a proof of a planetary potential or ephemeris realization. This is not a Poisson/Laplace or Newtonian tidal-Jacobian derivation, nor a physically Euclidean L² norm certificate. The continuity assumption is on the operator-valued history, not derived from astronomical data; the local existence interval remains model/epoch-dependent. No calibrated perturbation family, quantitative force/torque envelope, global continuation, observational nonemptiness, or asteroid-specific historical encounter/exclusion follows. R032 passed full Lean compilation in Actions #85; no observational force model is thereby verified.

<!-- RESULT:R033 -->
### R033 — Newtonian point-source inverse-cube tidal matrix and local motion

**Lean statement:** `AsteroidPairs.RelativeModel.exists_local_motion_with_torque_of_pointSource_linearization`  
**Source:** [`AsteroidPairs/NewtonianPointSourceTide.lean`](AsteroidPairs/NewtonianPointSourceTide.lean)  
**Verification:** **Full Lean 4.35 build passed [GitHub Actions #89 (43609218051)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43609218051) on corrected R033 commit `28e102facaf7`; R033 is compiled-only, not individually Comparator-selected.** Source, metadata and proof-hole checks verified 33 results / 5 milestones; complete library compilation included the matrix symmetry, Euclidean-radius-square, trace-zero, nonzero source and local-motion/torque proofs; Comparator independently rechecked only the seven previously selected results. **Final integration:** The documentation-aligned commit `4c87318855d1` subsequently passed [GitHub Actions #90 (43611749449)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43611749449) (full Lean build, all source/metadata/proof-hole checks, and seven Comparator-selected rechecks); [PR #18](https://github.com/alexodas/LeanAsteroidPairs/pull/18) merged into `main` at [`2ace1775`](https://github.com/alexodas/LeanAsteroidPairs/commit/2ace17752534e530381bd54c246755f24d94e46f). R033 remains compiled-only, not individually Comparator-selected.

R033 defines `NewtonianPointSource` with a nonnegative source gravitational parameter `μ` and a nonzero source/reference displacement `R : Vec3`. It makes the **exact nonlinear Newtonian acceleration** `g_μ(x)=-(μ/‖x‖₂³)x` explicit using the physical Euclidean radius, and separately defines the exact two-position differential acceleration `g_μ(R+q)-g_μ(R)`, proving it vanishes at `q=0`.

The main new algebraic object is the **candidate point-source tidal Jacobian formula**

\[
J_μ(R)=\frac{μ}{‖R‖_2^5}\left(3RR^{\mathsf T}-‖R‖_2^2 I_3\right).
\]

The module **proves directly from this explicit inverse-cube-law formula**, rather than postulating, matrix symmetry and trace zero. Its trace proof uses `tr(R Rᵀ)=R⋅R`, `tr(I₃)=3`, and R020's exact identity `R⋅R=‖R‖₂²`. The resulting tensor is packaged as R032's `SymmetricTraceFreeTidalTensor`, with a **nonzero, positive-parameter unit-axis source**. The main R033 theorem then invokes R032: an operator-norm-continuous history of the corresponding linear tensor, an exact model-tide equality and continuous time-only NG histories imply construction of a noncolliding local `RelativeMotion` with the exact external tidal/NG torque derivative, bilinear reciprocity and trace zero. A unit-mass, zero-NG mathematical model and existence corollary are included.

**Historical R033-stage analytical gap (since closed by R044):** R033 originally established only the algebraic candidate matrix; it did **not itself prove** `fderiv g_μ R = J_μ(R)`. R044 subsequently proved that identity in full source [Actions #152](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43733359787). R033's operator-history continuity premise is still not derived from observed ephemerides, and no numerical uncertainty-family, calibrated mass/NG admissibility, family-uniform time interval, global continuation, quantitative Taylor remainder, observed planetary tide or asteroid-specific encounter/exclusion follows. The radius is Euclidean; the continuous linear operator retains the native Cartesian/Pi-space norm.

<!-- RESULT:R034 -->
### R034 — C¹ regularity of the exact nonlinear point-source differential acceleration

**Lean statement:** `AsteroidPairs.NewtonianPointSource.exactDifferentialAcceleration_contDiffAt`  
**Source:** [`AsteroidPairs/NewtonianPointSourceTide.lean`](AsteroidPairs/NewtonianPointSourceTide.lean)  
**Verification:** **Full Lean 4.35 build passed [GitHub Actions #92 (43614671372)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43614671372) on PR #19 head `34dacfc9c6c3`; R034 is compiled-only, not individually Comparator-selected.** Checks covered 34 cumulative results and five milestones, the complete `AsteroidPairs Challenge Solution` build and independent Comparator rechecks of the seven previously selected statements. The postmerge R033 `main` head `2ace17752534` separately passed [GitHub Actions #91 (43613877430)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43613877430). **Final documentation status passed [GitHub Actions #93](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43615762477) on `b3c06ca4f1ae`, and [PR #19](https://github.com/alexodas/LeanAsteroidPairs/pull/19) merged as `2d0549cd33d9`. R034 remains Lean-compiled-only, not individually Comparator-selected.**

The Lean-compiled proof identifies `NewtonianPointSource.accelerationField` in Cartesian coordinates with the existing physical Newtonian field via the exact `toPhysicalVec3` conversion and Euclidean radius (R019/R020). It then transports the established Euclidean C¹ regularity to the *actual nonlinear* source acceleration at every nonzero separation. For any relative offset `q` with `R + q ≠ 0`, composition with translation and subtraction of a constant give `ContDiffAt ℝ 1` of the **exact differential acceleration** `gμ(R+q)−gμ(R)` at `q`. In particular, it is C¹ at `q=0` because R033 assumes `R ≠ 0`, and the source separation stays nonzero locally.

**Historical R034-stage boundary:** R034 itself establishes C¹ regularity only; it did not evaluate the derivative or prove the R033 matrix equality, which R043 and R044 subsequently established. R034 does not quantify a Taylor remainder, identify a physically calibrated operator norm, verify planetary ephemerides or establish a real asteroid encounter.

<!-- RESULT:R035 -->
### R035 — Fréchet derivative translation of the exact nonlinear point-source tide

**Lean statement:** `AsteroidPairs.NewtonianPointSource.exactDifferentialAcceleration_fderiv`  
**Source:** [`AsteroidPairs/NewtonianPointSourceTide.lean`](AsteroidPairs/NewtonianPointSourceTide.lean)  
**Verification:** **Full Lean 4.35 build passed [GitHub Actions #96 (43617829173)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43617829173) on corrected R035 PR #20 head `9429a6e53dec`.** Source/metadata/no-proof-hole checks validated **35 results and five milestones**, and Comparator independently rechecked **only the seven previously selected theorems**. R035 is **Lean-compiled-only**, not individually Comparator-selected. **Final integration:** The documentation-aligned HEAD passed [Actions #97](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43618617100), and [PR #20](https://github.com/alexodas/LeanAsteroidPairs/pull/20) merged as `cc9727fc4e32`. R035 remains compiled-only, not individually Comparator-selected. The cumulative status is **35 Lean-compiled results: seven Comparator-selected and 28 compiled-only**, with five milestones.

The Lean-compiled R035 proof uses R034's C¹ regularity, the Fréchet chain rule for translation `q ↦ R+q`, and subtraction of the constant `gμ(R)` to establish `fderiv ℝ (q ↦ gμ(R+q)−gμ(R)) q = fderiv ℝ gμ (R+q)` when `R+q ≠ 0`. The zero-offset case follows from `R ≠ 0`. This is a transport identity for the **actual derivative**, not yet an evaluation of its entries, equality with R033's explicit tensor `Jμ(R)`, a numerical Taylor remainder, or any calibrated astronomical conclusion.

<!-- RESULT:R036 -->
### R036 — Scalar-vector product-rule decomposition of the actual Newtonian derivative

**Lean statement:** `AsteroidPairs.NewtonianPointSource.accelerationField_fderiv_product`  
**Source:** [`AsteroidPairs/NewtonianPointSourceTide.lean`](AsteroidPairs/NewtonianPointSourceTide.lean)  
**Verification:** **Full Lean 4.35 compilation passed [GitHub Actions #99 (43620346875)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43620346875) on PR #21 source SHA `22f2325aaeaf`.** Full source/metadata/proof-hole checks validated **36 cumulative results and five milestones**; Comparator independently rechecked the **seven previously selected results**. R036 is **compiled-only**, not individually Comparator-selected. **Historical R036-stage snapshot:** 36 Lean-compiled results, seven then-active Comparator selections and 29 compiled-only results. At the R036 stage, radial differentiability was still an explicit assumption; R037 subsequently discharged it off collision. **The final documentation-aligned head passed [Actions #100](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43621371838) on `c143b288969c`, and [PR #21](https://github.com/alexodas/LeanAsteroidPairs/pull/21) merged as `fdd8213986d7`. R036 remains compiled-only, not individually Comparator-selected.**

The Lean-compiled theorem factors the *actual* Newtonian acceleration `gμ(x)=aμ(x)•x` using the scalar Euclidean radial coefficient `aμ(x)=−μ/‖x‖₂³`. Under an **explicit `DifferentiableAt ℝ aμ x` assumption** it derives the Fréchet product rule `fderiv ℝ gμ x = aμ(x)•id + (fderiv ℝ aμ x).smulRight x`. A corollary combines this with R035 at zero relative offset. R036 does **not** prove the radial prefactor differentiable at nonzero points, compute its derivative, establish R033's candidate tidal matrix as the true Jacobian, quantify a Taylor remainder or calibrate a real-pair force history.

<!-- RESULT:R037 -->
### R037 — Off-collision C¹ regularity of the Newtonian radial coefficient (Lean-compiled)

**Lean statement:** `AsteroidPairs.NewtonianPointSource.radialCoefficient_differentiableAt_of_ne_zero`  
**Source:** [`AsteroidPairs/NewtonianPointSourceTide.lean`](AsteroidPairs/NewtonianPointSourceTide.lean)  
**Verification:** Corrected R037 source `c8071904e2e7` passed complete Lean 4.35 compilation, metadata checks and the then-selected Comparator rechecks in [Actions #103](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43624451515); R037 itself is **compiled-only**. R037 was integrated into `main` by [PR #22](https://github.com/alexodas/LeanAsteroidPairs/pull/22). **Historical R037-stage total:** 37 compiled results, one active Comparator selection (R015), seven historically independent supporting checks and 29 compiled-only results; six milestones. R038 subsequently increased the compiled-only total by one.

The Lean-compiled proof transfers the physical Euclidean norm's known C¹ regularity at each nonzero point through the existing Cartesian-to-physical linear equivalence, composes with the cube and division by a nonvanishing factor, and thereby proves `DifferentiableAt ℝ c.radialCoefficient x` from **`x ≠ 0`** rather than supplying it as an assumption. Corollaries then discharge the R036 scalar-product rule's differentiability premise off collision, including at the R033 reference displacement in the exact R035 nonlinear force-difference derivative. At the R037 stage, no explicit Fréchet-derivative evaluation was available; R039 later proves its radial-direction value. R042 subsequently established the full scalar operator; R044 now establishes R033's 3×3 matrix identity, while Taylor bounds and real-pair calibration remain open.

<!-- RESULT:R038 -->
### R038 — Positive-ray inverse-cube scaling laws (Lean-compiled)

**Lean statement:** `AsteroidPairs.NewtonianPointSource.accelerationField_smul_pos`  
**Source:** [`AsteroidPairs/NewtonianPointSourceTide.lean`](AsteroidPairs/NewtonianPointSourceTide.lean)  
**Verification:** **Full Lean 4.35 compilation and source/metadata/proof-hole checks PASSED** in [corrected R038 Actions 43659971507](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43659971507) on exact R038 source SHA `e6923937aa80`; con-ron/NanoDa rechecked **R015**, the sole selected Comparator theorem, and passed. **R038 is compiled-only, not individually Comparator-selected.**

This verified supporting step establishes Euclidean-radius scaling and the exact Newtonian inverse-cube radial factor (`s⁻³`) and acceleration (`s⁻²`) on positive noncolliding rays. R039 subsequently derives the scalar Fréchet derivative **evaluated in the radial direction** from this scaling; R042 subsequently establishes the full scalar derivative on arbitrary directions; R044 has since established the R033 candidate Jacobian equality. **Historical R038-stage count:** 38 Lean-compiled results (R001–R038), comprising R015 as the sole active Comparator selection, seven historically Comparator-verified results and 30 compiled-only results; six roadmap milestones. R038 was integrated by [PR #24](https://github.com/alexodas/LeanAsteroidPairs/pull/24), with final branch CI [43661364238](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43661364238) and subsequent `main` CI [43678406928](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43678406928) both passing. That R038-stage count is a historical snapshot; the current verified total including R042 is reported below. No asteroid-specific physical certificate follows.

<!-- RESULT:R039 -->
### R039 — Exact inverse-cube radial Fréchet-derivative component (Lean-compiled)

**Lean statement:** `AsteroidPairs.NewtonianPointSource.radialCoefficient_fderiv_self`  
**Source:** [`AsteroidPairs/NewtonianPointSourceTide.lean`](AsteroidPairs/NewtonianPointSourceTide.lean)  
**Verification:** **Full Lean 4.35 compilation, source/metadata checks and independent con-ron/NanoDa Comparator recheck of the active R015 theorem PASSED** in [Actions #127 (43682839119)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43682839119) on exact source commit `78b44d26bb66d90d993376550a45d09350ea2189`. **R039 is Lean-compiled-only, not individually Comparator-selected.**

The theorem proves the **actual evaluated Fréchet derivative** `(fderiv ℝ c.radialCoefficient x) x = -3 * c.radialCoefficient x` for every `x ≠ 0`. It differentiates R038's positive-ray homogeneity at scale one and uses R037's off-collision differentiability and the chain rule to identify the directional derivative. It **does not** compute the full Fréchet derivative on arbitrary directions, prove that R033's matrix equals the Newtonian Jacobian, bound Taylor remainders or calibrate astronomical observations. **Historical R039-stage verification:** 39 Lean-compiled results R001–R039: one active Comparator selection (R015), seven historically Comparator-verified earlier theorems and 31 compiled-only results; six milestones M001–M006. R040 subsequently passed CI #135, increasing the historical total to 40; R041 and R042 have since been verified as compiled-only.

<!-- RESULT:R040 -->
### R040 — Radial derivative of the exact Newtonian acceleration field (Lean-compiled)

**Lean statement:** `AsteroidPairs.NewtonianPointSource.accelerationField_fderiv_self`  
**Source:** [`AsteroidPairs/NewtonianPointSourceTide.lean`](AsteroidPairs/NewtonianPointSourceTide.lean)  
**Verification:** Complete Lean 4.35 build, source/metadata/proof-hole checks and the independent con-ron/NanoDa recheck of active Comparator theorem R015 **PASSED in [Actions #135 (43697873320)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43697873320)** on exact R040 source SHA `d86c797da8ee6d0573ccabba34bfc4ae03cedb85`. **R040 is Lean-compiled-only, not individually Comparator-selected.**

The Lean-compiled statement evaluates the **actual vector-valued Fréchet derivative** of Newtonian point-source acceleration on its nonzero radial vector: `(fderiv ℝ c.accelerationField x) x = (-2 : ℝ) • c.accelerationField x`. It differentiates R038's positive-ray degree-minus-two homogeneity at scale one and uses R034's off-collision differentiability. A supporting corollary applies R035 to the exact nonlinear *differential* acceleration at zero relative offset: `NewtonianPointSource.exactDifferentialAcceleration_fderiv_zero_self`. This proves neither the complete derivative on arbitrary directions nor equality with R033's candidate 3×3 tidal matrix. No quantitative Taylor remainder or asteroid-specific conclusion follows.

<!-- RESULT:R041 -->
### R041 — Exact nonlinear differential-force radial derivative at arbitrary offset (Lean-compiled)

**Lean statement:** `AsteroidPairs.NewtonianPointSource.exactDifferentialAcceleration_fderiv_shift_self`  
**Source:** [`AsteroidPairs/NewtonianPointSourceTide.lean`](AsteroidPairs/NewtonianPointSourceTide.lean)  
**Verification:** **Full Lean 4.35 compilation, source/metadata/proof-hole checks and independent con-ron/NanoDa recheck of the sole active Comparator theorem R015 PASSED in [Actions #136 (43699860518)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43699860518)** on exact source SHA `b787788398035f3d6694a2a56fc1c2d91e0385ef`. **R041 is Lean-compiled-only, not individually Comparator-selected.**

R041 proves, for any Cartesian relative displacement `q` with `c.displacement + q ≠ 0`, the exact identity `(fderiv ℝ c.exactDifferentialAcceleration q) (c.displacement + q) = (-2 : ℝ) • c.accelerationField (c.displacement + q)`. It combines R035's derivative-translation theorem with the now Lean-compiled R040 radial acceleration derivative. The direction is the **shifted source-radial vector** `R+q`, not an arbitrary direction; the formula generalizes R040's zero-offset corollary without identifying the full Jacobian or R033's candidate tidal matrix, bounding Taylor errors, or certifying observations.

<!-- RESULT:R042 -->
### R042 — Full scalar inverse-cube Fréchet derivative in arbitrary directions (Lean-compiled)

**Lean statement:** `AsteroidPairs.NewtonianPointSource.radialCoefficient_fderiv_full`  
**Source:** [`AsteroidPairs/NewtonianPointSourceTide.lean`](AsteroidPairs/NewtonianPointSourceTide.lean)  
**Verification:** **Full Lean 4.35.0 compilation, source/metadata/proof-hole checks and independent con-ron/NanoDa recheck of R015 PASSED in [GitHub Actions #146 (43722267263)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43722267263)** on the exact source commit `620e8d2dcac34c1f471689c8de15675c331af953`. **R042 is Lean-compiled-only, not itself independently Comparator-selected.** Earlier source Actions #139–#145 failed during parsing, elaboration or final proof normalization; the corrected proof passed #146.

For each nonzero source separation `x` and **arbitrary** tangent vector `h`, R042 proves the actual physical-Euclidean formula `(fderiv ℝ c.radialCoefficient x) h = (3 * c.gravitationalParameter / euclideanRadius x ^ 5) * ⟪toPhysicalVec3 x, toPhysicalVec3 h⟫_ℝ`. The proof differentiates the Euclidean norm-square and square root through the Cartesian-to-physical continuous linear equivalence, then applies the inverse-cube chain rule. This closes the full **scalar** coefficient derivative, but does **not** compute the full vector-valued Newtonian acceleration Jacobian, identify it with the R033 candidate matrix, prove a Taylor remainder bound, or calibrate an asteroid-specific physical certificate.

<!-- RESULT:R043 -->
### R043 — Full vector Newtonian acceleration Fréchet derivative in arbitrary directions (Lean-compiled)

**Lean statement:** `AsteroidPairs.NewtonianPointSource.accelerationField_fderiv_full`  
**Source:** [`AsteroidPairs/NewtonianPointSourceTide.lean`](AsteroidPairs/NewtonianPointSourceTide.lean)  
**Verification:** **Full Lean 4.35.0 compilation, source/metadata/proof-hole checks and independent con-ron/NanoDa recheck of the sole Comparator selection R015 PASSED in [Actions #149 (43729128830)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43729128830) on exact source commit `aa174f8697f2a14db4c68c5d5697f28bef94770f`.** **R043 is Lean-compiled-only, not individually Comparator-selected.** The supporting corollary `AsteroidPairs.NewtonianPointSource.exactDifferentialAcceleration_fderiv_full` compiled in the same run.

Combining R036's true scalar-vector derivative product rule with R042's full scalar derivative, the compiled theorem identifies `(fderiv ℝ c.accelerationField x) h` for any `x ≠ 0` and arbitrary `h` as `(-μ/‖x‖₂³) • h + (3μ ⟪x,h⟫₂ / ‖x‖₂⁵) • x`. Its compiled corollary uses R035 to transfer the full directional formula to the **actual nonlinear two-position differential force** at every noncolliding relative offset. This identifies the full **vector** Fréchet derivative, and it did not itself prove R033's candidate-matrix identity; R044 has since closed that identity. Quantitative Taylor remainder bounds and an asteroid-specific physical certificate remain open.

<!-- RESULT:R044 -->
### R044 — R033 tidal matrix equals the actual Newtonian Jacobian (Lean-compiled)

**Lean statement:** `AsteroidPairs.NewtonianPointSource.accelerationField_fderiv_eq_tidalMatrix`  
**Source:** [`AsteroidPairs/NewtonianPointSourceTide.lean`](AsteroidPairs/NewtonianPointSourceTide.lean)  
**Verification:** **Complete Lean 4.35.0 compilation, source/metadata/proof-hole checks and independent con-ron/NanoDa Comparator recheck of the sole active theorem R015 PASSED in [Actions #152 (43733359787)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43733359787) on exact R044 source commit `461b0bdc660257a9376c89bf81d8dddda49b3633`.** **R044 is Lean-compiled-only, not individually Comparator-selected.** The supporting theorem `AsteroidPairs.NewtonianPointSource.exactDifferentialAcceleration_fderiv_zero_eq_tidalMatrix` passed in the same run.

The compiled theorem identifies the **actual** acceleration Fréchet derivative at the nonzero source/reference displacement with `c.toTensor.toOperator`, the continuous linear map of R033's explicit Cartesian symmetric and trace-free tidal matrix. The proof combines R043's actual full vector derivative, an exact physical Euclidean L² inner-product/Cartesian dot-product conversion, and a nonzero-radius matrix-vector calculation. A separately compiled corollary identifies the same operator as the derivative of the **exact two-position nonlinear differential force at zero relative offset**, via R035. **Still open:** quantitative Taylor remainders, calibrated ephemeris/mass/NG-force uncertainty families, robust physical bounds and asteroid-specific certificates. The identity holds for the defined mathematical point-source field, not independently validated planetary ephemerides.

<!-- RESULT:R045 -->
### R045 — Local first-order error of the exact Newtonian differential tide (Lean-compiled)

**Lean statement:** `AsteroidPairs.NewtonianPointSource.exactDifferentialAcceleration_linearization_bound`  
**Source:** [`AsteroidPairs/NewtonianPointSourceTide.lean`](AsteroidPairs/NewtonianPointSourceTide.lean)  
**Verification:** **Full Lean 4.35.0 compilation, source/metadata/proof-hole checks and independent con-ron/NanoDa recheck of the sole active Comparator selection R015 PASSED in [Actions #156 (43749026778)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43749026778) on exact corrected R045 source SHA `eba4b1569566b2f5ce3d83b5f25ad886e685cd0f`.** **R045 is Lean-compiled-only, not individually Comparator-selected.** Initial source Actions #155 (43746627858) failed on two Lean proof-elaboration issues (normalization before rewriting and a missing namespace qualifier); corrected source passed #156. Both the little-o theorem and epsilon/delta noncollision bound compiled.

Using the actual R044 matrix/Jacobian equality, R035's true differential-force derivative and R034's off-collision regularity, R045 establishes a Lean-compiled *first-order* local approximation guarantee: for every tolerance `ε > 0` there exists `δ > 0` such that `‖gμ(R+q) - gμ(R) - Jμ(R)q‖ ≤ ε ‖q‖` whenever the Cartesian/Pi-space norm of `q` is smaller than `δ`. The same neighborhood formally guarantees `R+q ≠ 0`. A separately compiled supporting theorem records the corresponding `o(‖q‖)` remainder. **The norm here is the native Cartesian/Pi-space norm, not a claimed physical Euclidean L² bound.** The radius `δ` depends on `ε` and the source; this is **not** the stronger quadratic `C‖q‖²` Taylor bound, not uniform over uncertain physical source families, and not an observational or asteroid-specific certificate.

<!-- RESULT:R046 -->
### R046 — Time-continuity of the exact differential force from a moving Newtonian point source (Lean-compiled)

**Lean statement:** `AsteroidPairs.NewtonianPointSource.exactDifferentialAcceleration_continuousAt_time`  
**Source:** [`AsteroidPairs/NewtonianPointSourceTide.lean`](AsteroidPairs/NewtonianPointSourceTide.lean)  
**Verification:** **Full Lean 4.35.0 compilation, source/metadata/proof-hole checks and independent con-ron/NanoDa Comparator recheck of the sole selected theorem R015 PASSED in [Actions #160 (43755754633)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43755754633) on exact corrected source SHA `154a7f993ae063a30836f19548ead3347a621ec0`.** Initial Actions #159 (43753086210) failed during Lean compilation on a single `ContinuousAt.comp` argument mismatch; the one-line proof correction passed #160 with all substantive theorem statements unchanged. **R046 is Lean-compiled-only, NOT independently Comparator-selected.**

For a mathematical moving Newtonian point source with time-dependent gravitational parameter `μ(t)` and source/reference displacement `R(t)`, R046 proves a *derived* temporal continuity result for the actual nonlinear two-position differential force `g_{μ(t)}(R(t)+q)-g_{μ(t)}(R(t))` at any fixed offset `q` where `R(t₀)+q ≠ 0`. Only continuity of `μ` and `R` at that epoch is assumed, and the source itself remains noncolliding by its structure. A companion compiled theorem establishes an eventual time-neighborhood noncollision guard; another establishes a continuous force history for a fixed offset noncolliding at all epochs. The physical Euclidean L² radius is kept distinct from the inherited Cartesian/Pi-space operator norm.

**M001 scope:** this does **not** yet establish the full spatially uniform Lipschitz envelope or all-position temporal continuity of R026/R029 (the exact point-source force is singular when `R(t)+q=0`), and it does not supply observed ephemerides, calibrated NG-force histories, a common domain across uncertain models or physical asteroid-pair certificates. M001 remains **in progress**.

<!-- RESULT:R047 -->
### R047 — Common noncollision time-space cylinder and joint continuity of exact moving Newtonian tide (Lean-compiled)

**Lean statement:** `AsteroidPairs.NewtonianPointSource.exists_safe_spacetime_cylinder`  
**Source:** [`AsteroidPairs/NewtonianPointSourceTide.lean`](AsteroidPairs/NewtonianPointSourceTide.lean)  
**Verification:** **Full Lean 4.35.0 compilation, source/metadata/proof-hole validation and independent con-ron/NanoDa Comparator recheck of R015 PASSED in [Actions #164](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43762148277) on exact corrected source commit `d306a3bbd92e7902c9542f2c3d9e79099f7f7da6`; initial Actions #163 (43759986387) failed on three time-projection Lean type-inference errors, which were fixed by proof-only explicit composition types. R047 itself was not independently Comparator-selected.** The source-verified ledger now contains **47 results R001–R047** (R015 only active Comparator selection, seven historically independently checked, 39 further compiled-only).

R047 proves that a continuous moving point-source reference displacement `R(t)` which satisfies `R(t₀)+q₀ ≠ 0` has **two positive radii `δt,δq`** such that `R(t)+q ≠ 0` for every `t` in the open time ball and `q` in the open Cartesian/Pi-space offset ball. Companion Lean-compiled theorems establish **joint continuity in (t,q)** of the **actual nonlinear** force `g_{μ(t)}(R(t)+q)-g_{μ(t)}(R(t))` at safe pairs and `ContinuousOn` over its whole mathematical source-noncollision domain when `μ(t)` and `R(t)` are continuous.

This is a local topological safety and continuity result, **not** a time-uniform spatial Lipschitz estimate, a radius uniform across uncertain source families, or validation of observed ephemerides, masses, NG forces or asteroid-pair histories. **M001 remains in progress.**


<!-- RESULT:R048 -->
### R048 — Time-uniform local spatial Lipschitz bound for the exact moving Newtonian tide (proposed; CI pending)

**Lean statement:** `AsteroidPairs.NewtonianPointSource.exists_time_uniform_spatial_lipschitz_safe_cylinder`  
**Source:** [`AsteroidPairs/NewtonianPointSourceTide.lean`](AsteroidPairs/NewtonianPointSourceTide.lean)  
**Verification:** **Proposed; initial [Actions #167](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43765716245) failed in Lean compilation**, on a missing filter-lemma qualifier and an ambiguous pair-membership witness. Source/metadata checks passed; Comparator was skipped. Two proof-only corrections have been submitted for a new complete Lean 4.35/source/metadata/proof-hole and independent R015 Comparator check, whose result is **pending**. R048 is **not** among the 47 already source-verified results R001–R047.

R048 proposes a strictly stronger local *mathematical* regularity certificate than R047: if the gravitational parameter `μ(t)` and source/reference displacement `R(t)` are continuous at `t₀`, and `R(t₀)+q₀≠0`, then **a single finite Lipschitz constant `K : ℝ≥0`** and two positive radii `δt,δq` simultaneously guarantee (i) no collision at any time-offset point in their product cylinder and (ii) `LipschitzOnWith K` in `q` for the **exact nonlinear** two-position differential force, **for every time** in the same time ball. Unlike the conditional R021–R026 spatial regularity premise, the candidate proof attempts to derive `K` from R034's local C¹ point-source force and a local bound on `μ(t)`; no externally supplied tidal Lipschitz constant is assumed.

The estimate uses the native Cartesian/Pi-space distance for the mathematical phase model; the physical force uses its genuine Euclidean L² radius. The theorem does **not** produce a calibrated numerical constant or shared bound over uncertain source histories, prove observed ephemeris/NG-force admissibility or close M001. **M001 remains in progress.**

### Verification status and reproducibility

**Current verified source status (15 November 2026):** **47 Lean-compiled results R001–R047**, including R015 as the sole currently selected independent Comparator theorem, seven other historically independently verified theorems, and **39 further compiled-only** results; six unchanged milestones M001–M006. R042 source Actions #146, R043 #149, R044 #152, R045 corrected source #156 and R046 corrected source #160 passed. R047's initial [Actions #163](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43759986387) failed during Lean compilation on three type-inference errors in continuous time-projection compositions; the corrected exact source `d306a3bbd92e7902c9542f2c3d9e79099f7f7da6` **PASSED full Lean 4.35/source/metadata/proof-hole and independent R015 Comparator checks in [Actions #164](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43762148277)**. R047 is Lean-compiled-only, **not individually Comparator-selected**. R045 PR #30 merged with green postmerge Actions #158; R046 final Actions #161 passed, [PR #31](https://github.com/alexodas/LeanAsteroidPairs/pull/31) merged as `b7390fc77d9ef4d3fe55beed9e3945fd2e9fdbe8` and exact postmerge [Actions #162](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43757548567) passed. R047 final [Actions #165](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43763400686) PASSED, [PR #32](https://github.com/alexodas/LeanAsteroidPairs/pull/32) merged as `63eefdd15810f71e62c189f9e58df1f127966d71`, and exact postmerge [Actions #166](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43764128617) PASSED. R048 is a separate proposed initial-CI-pending time-uniform spatial Lipschitz certificate; the verified ledger remains 47. R047 proves a safe local time-space cylinder and joint time-offset continuity of the exact nonlinear moving point-source force; a time-uniform spatial Lipschitz envelope, observed ephemeris and NG-force calibration, family-uniform domain and asteroid-specific physical certification are not established. **M001 remains in progress.**

**Historical verification (previous stages):** The R015 Comparator selection passed in [Actions #115](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43633022092), and R037 passed corrected source CI in [Actions #103](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43624451515). [PR #23](https://github.com/alexodas/LeanAsteroidPairs/pull/23) merged as `e081ae1499a0633f053b4b12823bbc6dfcbf87df`, after [integrated-head Actions 43657198928](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43657198928) and followed by green [`main` Actions 43658501277](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43658501277). R038 later passed corrected [source Actions 43659971507](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43659971507) and final [PR Actions 43661364238](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43661364238).

## Euclidean norm consistency for physical certificates

**R011–R015 (verified in [run 43282656741](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43282656741))** correct the previously identified mismatch without modifying the existing verified abstract theorems. The internal `Vec3 = Fin 3 → ℝ` remains an algebraic coordinate representation (with the supremum norm), but `toPhysicalVec3` explicitly maps it into `EuclideanSpace ℝ (Fin 3)`, whose norm is **Euclidean**. Physical separation, speed, angular momentum, torque and time-window bounds in the new certificates all use this L² norm. R011 proves the coefficient-one cross-product inequality; R013 transfers derivatives exactly; R014 and R015 apply the same norm to dynamics and exclusion.

**Outstanding physical work:** establish admissible observational state/mass/NG-force sets and produce a certified, non-vacuous numerical upper bound for the Euclidean torque and a positive initial angular-momentum margin. Nothing here establishes a specific historical encounter or a new astronomical result.

## Roadmap — results **not yet demonstrated**

These are research objectives, not results. Their order and mathematical approach may change after new evidence or discussion with the project lead.

**Modular perturbations and uncertainties (cross-cutting requirement, agreed 15 November 2026):** Make asteroid initial-state uncertainties, planetary ephemeris/mass uncertainties and optional non-gravitational (NG) forces and their uncertainties independently configurable. Allow either all modeled planets or a justified selection. **NG = 0 and nominal planets are explicit conditional model assumptions**, not evidence that their omitted real effects vanish. Where warranted, rigorously bound omitted planetary/NG contributions and their propagation throughout the time window; otherwise label results model-conditional or indeterminate. Preserve known correlations. M001 defines composable forces; M002–M003 derive uncertainty and omitted-force budgets; M005 validates physical assumptions; M006 exposes options and provenance. This is a design requirement, **not an implemented tool or proved theorem**.

<!-- ROADMAP:M001 -->
### M001 — Formalize the physical relative-motion model

**In progress:** R006 defines the 3D Newtonian-plus-tidal-plus-NG relative acceleration with Euclidean radius. R016 supplies admissibility structures and coherent noncolliding relative-motion semantics; R017 provides a finite-window noncollision criterion for a differentiable path; R018 derives a nonsingular local solution under explicit Picard–Lindelöf assumptions. R019 proves off-collision Euclidean Newtonian spatial regularity; R020 transfers it exactly to the Cartesian model. R021 establishes conditional fixed-time local phase-field spatial Lipschitz regularity under spatial C¹ tidal forcing; R022 derives a common spatial Lipschitz estimate over a time set given a uniform tidal envelope and proves fixed-state time continuity from explicit temporal force hypotheses. **R023 proves conditional joint time/phase continuity (Lean run #54), R024 establishes a local norm bound (run #57), and R025 combines noncollision, boundedness and a time-uniform spatial Lipschitz estimate on one cylinder (run #60). R026 constructs the complete conditional `IsPicardLindelof` structure under stronger continuity-in-time assumptions for the tide at every position and both NG histories (Lean run #63). R027 applies this certificate to R018 for **actual local noncolliding phase-trajectory existence without a supplied Picard–Lindelöf premise** (Lean run #66). R028 complements it with local uniqueness of classical physical solution germs under the common spatial tidal envelope (Lean run #70), and R029 connects the R027 solution to R016's `RelativeMotion` and obtains the exact external-torque angular-momentum derivative (Lean run #73). R030 proves these **force-regularity premises** for the illustrative affine class `T(t,q)=Aq+b(t)` with continuous histories, without requiring an assumed tidal Lipschitz envelope (Lean run #77). R031 extends the benchmark to **continuous time-varying linear differential tides** `A(t)q`, deriving a local shared Lipschitz bound and proving zero tide at zero separation (Lean runs #79/#81; postmerge #83). R032 proves exact symmetry, vanishing trace and bilinear reciprocity for a restricted linear-tide class (Lean #85; postmerge #87). R033 historically Lean-compiled the candidate point-source matrix's algebraic symmetry/trace and local-motion/torque identities (source #89; final PR #90) without proving a Jacobian identity; R044 now proves that equality, but not an observed planetary ephemeris force. R034 is **Lean-compiled** (source Actions #92, final #93, merged PR #19); it proves C¹ regularity of the exact nonlinear differential force without identifying its derivative matrix. R035 **Lean-compiles** the exact derivative-translation identity (source #96, final #97, merged PR #20). R036 **Lean-compiles** the conditional scalar-product derivative factorization (source #99, final #100, merged PR #21). R037 now proves the radial coefficient's C¹/differentiability off collision (source CI #103); R038 **Lean-compiles positive-ray scaling laws** (source CI 43659971507). R039 **Lean-compiles** the evaluated radial scalar Fréchet-derivative identity (source CI #127; merged-main CI #134). **R040 Lean-compiles** the vector-valued radial derivative for exact acceleration (source Actions #135) and **R041 Lean-compiles** its extension to the exact nonlinear two-position differential force at every noncolliding relative offset (source Actions #136). R042 now **Lean-compiles the full scalar inverse-cube coefficient Fréchet derivative in arbitrary directions** (source Actions #146); R043 now **Lean-compiles the full vector Newtonian acceleration Fréchet derivative in arbitrary directions** (source Actions #149), including a corollary for the exact nonlinear two-position differential force; R044 now **Lean-compiles the exact identification with R033's candidate tidal matrix** (source Actions #152), including the zero-offset exact nonlinear force derivative corollary. **R045 now Lean-compiles a local first-order epsilon/delta remainder and noncollision estimate (source Actions #156); R046 now Lean-compiles temporal continuity of the exact nonlinear moving point-source tide at fixed noncolliding offsets (corrected source Actions #160). Quadratic Taylor bounds and common physical-family error envelopes remain open**.** **R048 now proposes a time-uniform-in-t local spatial Lipschitz bound for the exact nonlinear moving Newtonian tide on a common noncollision cylinder, pending CI. Still open:** validating tidal C¹ and time-uniform Lipschitz envelopes for physical force classes; proving temporal regularity and numerically useful bounds uniform over physically admissible tidal/NG histories; validating R026's **stronger temporal force hypotheses** and common spatial envelopes for real admissible astronomical histories, and obtaining robust family-uniform physically calibrated local domains; establishing global uniqueness and calibrated family-uniform uniqueness domains, certified continuation, quantitative collision-domain/speed envelopes and nonempty calibrated admissibility sets. NG histories in the current model depend only on time and need no separate spatial NG Lipschitz condition. No asteroid-specific physical certificate follows. M001 remains the agreed priority before further M002 quantitative work.

<!-- ROADMAP:M002 -->
### M002 — Derive uniform angular-momentum budgets

**Formal proof chain established:** R004–R006 cancel the gravitational torque, R007–R008 differentiate the relative angular momentum along trajectories satisfying the ODE, R009–R010 bound the variation over intervals, and R011–R015 do so using physically appropriate Euclidean norms and link the result to R001. **Still open:** computable, robust torque envelopes and initial angular-momentum lower bounds over certified observational, mass and NG uncertainty sets. No asteroid-specific exclusion has been obtained.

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

## Methodology: a living research and operations document

This README is **both project documentation and an operational document for deciding the next research step**. It distinguishes what the Lean kernel has accepted from what remains open, so later work can proceed without confusing objectives with achievements.

GPT-6 may propose changing the roadmap, ordering, or method **in agreement with Alessandro Odasso**, based on failed approaches, new theorems, better validation methods, or scientific feedback. The human project lead directs decisions; no plan is immutable.

**Merge protocol:** when adding mathematical results, append to this cumulative Results section **without deleting or renumbering earlier results**, update the Roadmap when milestones change, and synchronize descriptions, scope, verification status and theorem references in `PALOMAR.md` and `formalization.yaml` **in the same pull request before merging**. Never label a theorem Lean-compiled or Comparator-verified until the corresponding CI run succeeds; do not merge a failed mathematical result.

**Mandatory documentation freshness review:** for every result-changing PR, and again before merging, reread the **entire** README, `PALOMAR.md`, `formalization.yaml`, and relevant Lean source comments. Correct *all* statements made obsolete by new results: executive summaries, “still open” assertions, current status, totals, recent-run wording, roadmap priorities and cross-references—not just the newly appended result entry. Preserve every earlier mathematical result, retain links to successful verification runs, and label older count snapshots as historical. Report current unverified or pending work accurately; unsuccessful CI attempts are visible in GitHub Actions and do not need a chronology in the README. Static checks protect the cumulative ledger but do not replace semantic editorial review or scientific assessment.

The build-and-Comparator workflow design was adapted, in read-only reference, from [`alexodas/spectral_geometry`](https://github.com/alexodas/spectral_geometry); that repository is independent and has not been modified for this project.

## License

LeanAsteroidPairs is distributed under the [Apache License, Version 2.0](LICENSE) (`Apache-2.0`). See [`LICENSE`](LICENSE) for the full license terms.
