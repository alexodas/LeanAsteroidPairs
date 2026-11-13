# LeanAsteroidPairs — Palomar readiness dossier (draft)

**Status:** research prototype and documentation for a *possible future* submission. No Palomar acceptance, novelty, scientific discovery, or peer-review claim is made.

## Executive summary, origin and intended audience

**Alessandro Odasso proposed and directs the research line**, motivated in part by testing LLM capabilities in scientific mathematics. **OpenAI GPT-6 conceived the current conditional exclusion arguments and produced their Lean 4 formalizations**, together with the initial CI/documentation, in response to that human research direction. The project's contribution history is AI-assisted; no unaudited claim about independent mathematical priority is made.

The goal is rigorous delimitation of the historical time windows in which a young asteroid pair may have undergone a small-separation, low-relative-speed convergence, while quantifying admissible observations, mutual masses and non-gravitational vector forces. Exclusion should be a universal statement about a set of histories, not merely evidence from finitely many simulated clones. A motivating observational case is (458271) 2010 UM26 / 2010 RN221, but it has **not** been certified here.

Potential readers include **celestial mechanicians and asteroid-pair researchers** (possible formation chronologies), **validated-numerics/dynamical-systems researchers** (rigorous reachability and uncertainty), **formal-methods/Lean researchers** (auditable ODE and inequality certificates), and **AI-for-science researchers** (a transparent human-directed, LLM-developed formalization workflow). Their possible interest does not establish scientific significance.

**Priority and relevance policy:** the project makes **no claim of novelty or research significance**. They may be examined by automated assessments, but any eventual novelty, originality, and relevance must be judged by the scientific community and independent experts, not by the model or by a successful kernel check.

## Mathematical scope and fidelity

The relative-acceleration equation modeled in R006 (and recast as a first-order phase-space system in R018) is:

```text
q'' = −G(m₁+m₂) q/‖q‖³ + f_tidal + a_NG
```

Here `a_NG` is a **vector** difference of non-gravitational accelerations. The model must eventually specify its admissible function class and the allowed mass and observational uncertainty sets.

The foundational statements R001–R003 are conditional algebraic and set-theoretic implications. The R004–R006 source defines a three-dimensional relative acceleration field and proves **pointwise central-force torque cancellation**; Lean 4.35 compilation passed, and independent Comparator kernels checked R004/R005 ([run 43270727533](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43270727533)). Those pointwise R004–R006 results alone do not derive time evolution; R007–R010 now establish the conditional derivative and finite-time torque-variation implications, and R011–R015 extend them to a **norm-consistent Euclidean physical exclusion theorem**. R016–R022 additionally establish conditional motion semantics and regularity; proposed R023 targets joint time/phase continuity from explicit tidal/NG assumptions, pending Lean verification. None of these results certifies observational/mass/NG envelopes or validates any historical encounter.

An observational covariance region is not automatically an absolute uncertainty enclosure. Non-exclusion does not imply existence. No simulation-driven or astrophysical claim follows from R001–R006 alone.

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

<!-- RESULT:R004 -->
**R004 — Exact cancellation of central Newtonian torque.**  
`AsteroidPairs.central_gravity_torque_zero` in [`AsteroidPairs/RelativeDynamics.lean`](AsteroidPairs/RelativeDynamics.lean) is an exact vector algebra identity with masses and a generic radial denominator. **Lean compiled and independently Comparator-verified in GitHub Actions run 43270727533**.

<!-- RESULT:R005 -->
**R005 — Relative torque splits into tidal and NG torques.**  
`AsteroidPairs.relative_torque_cancels_gravity` in [`AsteroidPairs/RelativeDynamics.lean`](AsteroidPairs/RelativeDynamics.lean) cancels central gravity and retains arbitrary differential vectors. **Lean compiled and independently Comparator-verified in GitHub Actions run 43270727533**.

<!-- RESULT:R006 -->
**R006 — Typed 3D relative acceleration model.**  
`AsteroidPairs.RelativeModel.acceleration_torque` in [`AsteroidPairs/RelativeDynamics.lean`](AsteroidPairs/RelativeDynamics.lean) instantiates the torque identity in a model with nonzero relative separation, nonnegative masses and gravitational constant, Euclidean radius, time-/position-dependent tidal force and two time-dependent vector NG accelerations. **Lean 4.35 build verified in run 43270727533; not Comparator-selected**. R006 itself is an acceleration-field identity; the derivative of angular momentum along a solution was proved separately in R008/R016, and R018 now gives local solution existence *under explicit Picard–Lindelöf hypotheses*.

<!-- RESULT:R007 -->
**R007 — Differentiation of cross products of 3D trajectories.**  
`AsteroidPairs.hasDerivAt_crossProduct` in [`AsteroidPairs/AngularMomentumEvolution.lean`](AsteroidPairs/AngularMomentumEvolution.lean) proves the ordinary product rule using coordinatewise differentiation. **Lean and independent Comparator (NanoDa/con-ron) verified in run 43274767399**.

<!-- RESULT:R008 -->
**R008 — Relative angular-momentum derivative under the ODE at a time.**  
`AsteroidPairs.RelativeModel.relativeAngularMomentum_hasDerivAt` in [`AsteroidPairs/AngularMomentumEvolution.lean`](AsteroidPairs/AngularMomentumEvolution.lean) derives external-only tidal and differential NG torque from the trajectory's position and velocity derivative hypotheses. **Lean 4.35 compilation verified in run 43274767399; not Comparator-selected**. No global trajectory, time-integral budget, or astronomical event is certified.

<!-- RESULT:R009 -->
**R009 — Norm variation bound from bounded vector derivative.**  
`AsteroidPairs.norm_variation_le_of_bounded_derivative` in [`AsteroidPairs/AngularMomentumBudget.lean`](AsteroidPairs/AngularMomentumBudget.lean) establishes a Lipschitz variation estimate on a convex time interval via the mean-value theorem. **Lean and independent Comparator verified in run 43276150203**.

<!-- RESULT:R010 -->
**R010 — Relative angular-momentum variation from a torque bound.**  
`AsteroidPairs.RelativeModel.relativeAngularMomentum_variation_le` in [`AsteroidPairs/AngularMomentumBudget.lean`](AsteroidPairs/AngularMomentumBudget.lean) connects differentiable relative-motion trajectories, external tidal/differential NG torque and a uniform torque bound to a finite-time variation certificate. **Lean 4.35 compiled in run 43276150203; not Comparator-selected**. The force/torque upper bound is an explicit hypothesis; no numerical real-pair certificate is claimed.

<!-- RESULT:R011 -->
**R011 — Sharp Euclidean cross-product bound.**  
`AsteroidPairs.euclidean_cross_norm_le` in [`AsteroidPairs/EuclideanGeometry.lean`](AsteroidPairs/EuclideanGeometry.lean). Unit constant in the physically natural Euclidean norm; L²-vector conversion is explicit. **Lean 4.35 and independent Comparator NanoDa/con-ron verified in [run 43282656741](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43282656741)**.

<!-- RESULT:R012 -->
**R012 — Euclidean close-and-slow exclusion without an assumed cross bound.**  
`AsteroidPairs.euclidean_no_close_slow_from_angular_budget` in [`AsteroidPairs/EuclideanGeometry.lean`](AsteroidPairs/EuclideanGeometry.lean). R001 cross-product inequality is now proved in Euclidean norm rather than assumed; momentum variation still requires a bound. **Lean 4.35 compilation verified in [run 43282656741](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43282656741); not Comparator-selected**.

<!-- RESULT:R013 -->
**R013 — HasDerivAt transport from Cartesian to Euclidean vector.**  
`AsteroidPairs.hasDerivAt_toPhysicalVec3` in [`AsteroidPairs/EuclideanGeometry.lean`](AsteroidPairs/EuclideanGeometry.lean). Conversion is linear and continuous: differentiation and torque norms are transported without a factor-2 sup-norm penalty. **Lean 4.35 compilation verified in [run 43282656741](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43282656741); not Comparator-selected**.

<!-- RESULT:R014 -->
**R014 — Euclidean torque-to-momentum variation.**  
`AsteroidPairs.RelativeModel.euclideanAngularMomentum_variation_le` in [`AsteroidPairs/EuclideanGeometry.lean`](AsteroidPairs/EuclideanGeometry.lean). Uniform L² torque bound yields L² angular-momentum variation on convex time windows for solutions satisfying the stated derivative hypotheses. **Lean 4.35 compilation verified in [run 43282656741](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43282656741); not Comparator-selected**.

<!-- RESULT:R015 -->
**R015 — Norm-consistent physical model conditional exclusion.**  
`AsteroidPairs.RelativeModel.euclidean_excludes_close_slow` in [`AsteroidPairs/EuclideanGeometry.lean`](AsteroidPairs/EuclideanGeometry.lean). Combines Euclidean geometric cross-product bound, ODE torque evolution and bounded time horizon into a single conditional exclusion. No data-specific K or hmin certified. **Lean 4.35 compilation verified in [run 43282656741](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43282656741); not Comparator-selected**.

<!-- RESULT:R016 -->
**R016 — State-consistent noncolliding relative-motion torque derivative.**  
`AsteroidPairs.RelativeMotion.angularMomentum_hasDerivAt` in [`AsteroidPairs/AdmissibleMotion.lean`](AsteroidPairs/AdmissibleMotion.lean). A typed `RelativeMotion` carries matching position/velocity, both relative ODE derivatives and separation nonzero throughout its time window. The independent physical-model uncertainty input `RelativeAdmissibility` captures admissible masses, gravitational constants, initial states and force families. **Lean 4.35 full build passed in [run 43286682798](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43286682798); not Comparator-selected**. R016 by itself proves neither trajectory existence, force regularity, nonempty uncertainty families nor observational fidelity. R018 later establishes local existence when the model satisfies explicit Picard–Lindelöf conditions, but those conditions remain unverified for real physical uncertainty sets.

<!-- RESULT:R017 -->
**R017 — Euclidean speed-gap noncollision window.**  
`AsteroidPairs.euclidean_noncollision_of_speed_gap` in [`AsteroidPairs/Noncollision.lean`](AsteroidPairs/Noncollision.lean). A convex-window differentiable path with uniform Euclidean speed bound `V`, time horizon `T`, and strict initial separation margin `‖q(t₀)‖₂ > V T` cannot collide on the window: `q(t) ≠ 0`, **not assumed as an input**. Companion lower-bound lemma and constructor `RelativeMotion.of_euclidean_speed_gap` are included. Supporting `toPhysicalVec3_zero` is in `EuclideanGeometry.lean`. **Full Lean 4.35 build passed in [run #28 (43295157788)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43295157788); not Comparator-selected**. R017 alone does not prove existence. R018 separately provides local existence under Picard–Lindelöf conditions, while deriving those conditions from observed force classes, uniqueness, calibrated speed bounds and global continuation remain open.

<!-- RESULT:R018 -->
**R018 — Local noncolliding phase-space solution under model-specific Picard–Lindelöf hypotheses.**  
`AsteroidPairs.RelativeModel.exists_local_noncolliding_phase_of_picard` in [`AsteroidPairs/LocalExistence.lean`](AsteroidPairs/LocalExistence.lean). Writes the actual time-dependent Newtonian-plus-tidal-plus-NG acceleration as a first-order `RelativePhase` ODE; uses a formally defined extension at the collision point **only to totalize the field**, not as a physical collision model. Assuming `IsPicardLindelof` for that field on a local time window, an interior initial epoch and nonzero initial separation, constructs an **actual local solution** and proves a neighborhood where separation stays nonzero and the *unextended* physical equations hold. **Lean 4.35 full build verified in [run #33 (43300746526)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43300746526); not Comparator-selected**. The full Picard–Lindelöf regularity/Lipschitz/boundedness conditions have **not** been derived for admissible physical perturbations. R019/R020 subsequently establish Euclidean/Cartesian central-gravity regularity, R021 supplies conditional fixed-time regularity of the full field, and R022 transfers a uniform spatial tidal envelope to a common phase-space bound over time. R023 further combines these conditional bounds to obtain joint time/phase continuity at noncolliding states. These do not verify complete physical-force Picard–Lindelöf assumptions. No uniqueness, observational calibration or global continuation is certified.

<!-- RESULT:R019 -->
**R019 — Local spatial Lipschitz regularity of Euclidean Newtonian gravity off collision.**  
`AsteroidPairs.physicalNewtonianAcceleration_exists_lipschitzOnWith` in [`AsteroidPairs/NewtonianRegularity.lean`](AsteroidPairs/NewtonianRegularity.lean), supported by `physicalNewtonianAcceleration_contDiffAt`. Proves the inverse-cube Newtonian acceleration `q ↦ (−μ / ‖q‖₂³) • q` is `C¹` at each `q ≠ 0`, and uses Mathlib's theorem to obtain a finite local spatial Lipschitz constant and a neighborhood around that position. **Lean 4.35 full build passed in [run #36 (43314686332)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43314686332); not Comparator-selected**. This is Euclidean central-force regularity, **not** a proof that the stored Cartesian `RelativeModel.phaseRHS` satisfies the complete Picard–Lindelöf conditions; R020 now establishes the norm/coordinate bridge and Cartesian central-force local Lipschitz property; physical tidal spatial envelopes, tide/NG temporal regularity and complete Picard–Lindelöf conditions remain to be validated for real forces; R022 supplies a conditional time-uniform spatial transfer, and R023 proposes its joint-continuity consequence. No global Lipschitz claim or astrophysical bound is made.

<!-- RESULT:R020 -->
**R020 — Cartesian Newtonian-force regularity and exact L² physical-model transfer.**  
`AsteroidPairs.RelativeModel.cartesianNewtonianField_exists_lipschitzOnWith` in [`AsteroidPairs/CartesianRegularity.lean`](AsteroidPairs/CartesianRegularity.lean), supported by `euclideanRadius_eq_physical_norm`, `RelativeModel.centralAcceleration_eq_cartesianNewtonianField`, and `RelativeModel.cartesianNewtonianField_contDiffAt`. Proves that the Cartesian model's stored Euclidean radius equals the physical L² norm, that its central acceleration is the transported Newtonian field and that this actual Cartesian field is C¹ and locally Lipschitz at every `q ≠ 0`. **Lean 4.35 full build passed in [run #41 (43321324635)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43321324635); not Comparator-selected**. R020 alone supplies no global/uniform Lipschitz constant or external-force regularity. R021 subsequently proves conditional **fixed-time** local regularity for the full phase field under a C¹ tidal hypothesis; complete time-uniform Picard–Lindelöf conditions, uniqueness and observational certification remain open.

<!-- RESULT:R021 -->
**R021 — Fixed-time local phase-space Lipschitz regularity under C¹ tidal forcing.**  
`AsteroidPairs.RelativeModel.phaseRHS_exists_lipschitzOnWith_of_tidal` in [`AsteroidPairs/PhaseRegularity.lean`](AsteroidPairs/PhaseRegularity.lean). For any fixed `t` and noncolliding Cartesian phase point, if the position-dependent tide `p.tidal t` is C¹ in position at that point, proves the actual phase vector field `p.phaseRHS t` is C¹ and admits a finite local phase-space Lipschitz constant. The original nonsingular ODE agrees locally with a smooth expression by an explicit noncollision-neighborhood theorem. Newtonian regularity comes from R020; NG histories depend on time only and introduce no phase-space dependence. **Full Lean 4.35 build passed [run #45 (43326903641)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43326903641); not Comparator-selected.** R021 alone gives no time-uniform bound; R022 subsequently proves one conditional on a common tidal spatial envelope and gives a separate fixed-state time-continuity lemma; proposed R023 combines these conditions. Validated tidal/NG force hypotheses, complete R018 Picard–Lindelöf assumptions, uniqueness and global continuation remain open.

<!-- RESULT:R022 -->
**R022 — Time-uniform spatial Lipschitz transfer and temporal continuity of the phase field.**  
`AsteroidPairs.RelativeModel.exists_time_uniform_local_phase_lipschitz` in [`AsteroidPairs/TemporalRegularity.lean`](AsteroidPairs/TemporalRegularity.lean). At every noncolliding Cartesian phase point R020 supplies a local Newtonian bound `Kg`. If the tidal force has a **single spatial bound `Kt` on the common position neighborhood for all times in a specified time set**, then the actual phase field has one **time-independent** `LipschitzOnWith (1 + Kg + Kt)` constant on a common collision-free phase neighborhood. This bound is **conditional on the tidal envelope**. The companion lemma `phaseRHS_continuousAt_time_of_forces` derives time continuity at each fixed noncolliding phase state if the evaluated tide and both NG histories are time-continuous. **Full Lean 4.35 build passed [run #48 (43331314816)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43331314816); not Comparator-selected.** R022 itself does not certify real force envelopes or joint time-state continuity; R023 proposes to derive the latter conditionally. Full `IsPicardLindelof` of R018, uniqueness, global continuation and asteroid-specific exclusion remain open.

<!-- RESULT:R023 -->
**R023 — Joint time/phase continuity from uniform spatial and fixed-state temporal regularity.**  
`AsteroidPairs.RelativeModel.exists_joint_phase_continuity_of_forces` in [`AsteroidPairs/JointRegularity.lean`](AsteroidPairs/JointRegularity.lean). Given a noncolliding reference phase state, the spatial Lipschitz neighborhood from R022, a common spatial tidal envelope over a time neighborhood and continuity of the evaluated tide and time-only NG histories at its reference epoch, is intended to establish joint time/state continuity of the *actual* phase RHS. The proposed proof uses a local metric epsilon/delta estimate; no physical force-history validation follows. **Not yet Lean-compiled or Comparator-selected: run #51 failed on a syntax error; run #52 failed with a summand-order type mismatch in a Lipschitz inequality. Both errors have proposed corrections; new CI is required.** The full `IsPicardLindelof` conditions, quantified time/space force envelopes, uniqueness, global continuation and astronomical calibration remain open.

## Roadmap — open proof obligations

<!-- ROADMAP:M001 -->
**M001 — Relative-motion semantics (in progress).** R006 defines physical acceleration. R016 adds formal uncertainty input sets (`RelativeAdmissibility`), a reference-time problem and a state-consistent noncolliding relative trajectory (`RelativeMotion`), and compiles the external-torque angular momentum derivative for any trajectory satisfying its hypotheses. **Still required:** observationally calibrated nonempty mass/state/force admissibility sets; validation of the spatial C¹ tidal hypothesis for physical perturbations; physically justified common spatial tidal Lipschitz envelopes on a time interval and time continuity/boundedness of real tidal/NG histories (R023 proposes conditional joint time-state regularity, but the physical assumptions remain unvalidated); full Picard–Lindelöf assumptions, uniqueness, and certified collision-domain continuation. The current NG model requires no spatial NG Lipschitz hypothesis because its acceleration depends only on time. R020 now closes the Euclidean-to-Cartesian Newtonian regularity bridge. R017 gives a conditional finite-window noncollision guard from Euclidean speed and separation; R018 adds local existence and a noncollision neighborhood **under Picard–Lindelöf assumptions on the concrete phase field**. R019 proves Euclidean Newtonian regularity, and R020 proves its exact transfer to the Cartesian central acceleration used in the relative model. R021 gives the full field a conditional fixed-time spatial Lipschitz bound; **R022 now transfers a uniform tidal spatial envelope into a single Lipschitz constant for the whole phase field across time**, plus a separate fixed-state time-continuity implication. R023 proposes conditional joint time/phase continuity from these spatial and temporal assumptions, pending Lean verification. NG histories need temporal, not spatial, regularity; quantitative local boundedness, full Picard–Lindelöf and real-force calibration remain open. None of these results calibrates the hypotheses to observations. This is the currently agreed priority before further M002 torque estimates.

<!-- ROADMAP:M002 -->
**M002 — Dynamical bounds (analytical and Euclidean proof chain verified, numerical uncertainty bounds still open).** R004–R006 cancel central-gravity torque; R007–R008 derive the angular-momentum derivative under ODE hypotheses; R009–R010 derive finite-time variation inequalities; R011–R015 use the sharp Euclidean cross inequality, derivative transport and a single L² norm in the exclusion criterion. Still required: certified finite-time envelopes for *all* admissible mass/state/NG histories, positive initial momentum bounds and a numerically usable gap.

<!-- ROADMAP:M003 -->
**M003 — Universal exclusion windows.** Certify a genuinely nontrivial temporal interval, including rigorous bounds over every admissible history; avoid wrapping-driven false inconclusiveness.

<!-- ROADMAP:M004 -->
**M004 — Existential witnesses.** Prove a possible encounter in a remaining window using an actual rigorously validated witness or existence theorem, separately from non-exclusion.

<!-- ROADMAP:M005 -->
**M005 — Astronomical instantiation and review.** Compare a real pair against the current scientific literature and observational uncertainty; seek expert scrutiny before any novelty/relevance claim.

## Euclidean norm consistency for physical thresholds

**R011–R015 (verified in [run 43282656741](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43282656741))** define a physically Euclidean vector representation `PhysicalVec3 = EuclideanSpace ℝ (Fin 3)` and an explicit conversion from the raw Cartesian coordinate type `Vec3`. Unlike the coefficient-one inequality in R001, which was only a hypothesis for arbitrary norms, the L² cross-product inequality is proved outright with coefficient one. Derivative transport, torque bound and exclusion use the same Euclidean norm. Existing R001–R010 are preserved, not silently reinterpreted.

Outstanding scientific and formalization obligations now center on proving full Picard–Lindelöf assumptions for admissible external force classes and the combined phase field (the Newtonian coordinate bridge was resolved by R020), certifying observational/mass/NG uncertainty envelopes and deriving usable numerical force/torque bounds. The earlier choice-of-norm ambiguity has been resolved. The new theorems remain *conditional* and are not a validated real-pair certificate.

## Verification and submission packaging

- **Single CI job/workflow:** [`.github/workflows/comparator.yml`](.github/workflows/comparator.yml), Ubuntu 24.04.
- **Pinned toolchain:** Lean 4.35.0 and Mathlib as declared by `lean-toolchain`, `lakefile.toml` and `lake-manifest.json`.
- **Full-build gate:** `lake build AsteroidPairs Challenge Solution`, with the root `AsteroidPairs.lean` importing every substantive mathematical module.
- **Independent verification:** `lake comparator`, with NanoDa and con-ron, for R001/R002/R004/R005/R007/R009/R011 using `Challenge.lean`, `Solution.lean`, `comparator.json`.
- **Observed verification:** GitHub Actions run [43274767399](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43274767399) passed the full Lean build, including R008, and Comparator for R001, R002, R004, R005 and R007; R003 and R006 are Lean-compiled only. R009 was independently Comparator-verified and R010 compiled in [run 43276150203](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43276150203). Run [43282656741](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43282656741) also Comparator-verified R011 and Lean-compiled R012–R015, preserving all earlier results. Subsequent [run #18 (43283893004)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43283893004) passed full Lean compilation, source/metadata checks and independent Comparator on commit `abcc6014` (documentation/metadata-only changes since #17). As of the successful R022 run #48, there were **7 Comparator-verified and 15 Lean-compiled-only** results; proposed R023 remains unverified; [run 43286682798](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43286682798) successfully compiled the new M001 module and R016, while revalidating the previously selected Comparator theorems. R016 was not Comparator-selected. The subsequent [run #23 (43288162897)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43288162897) passed the aligned cumulative-documentation checks (**16 results / 5 roadmap items**), full Lean 4.35 compilation including R016, and independent Comparator rechecks for the original seven selected theorems. That historical run predates the subsequent successful R017–R022 runs; R016 is compiled-only. The subsequent [run #28 (43295157788)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43295157788) compiled R017 and the supporting zero-preservation lemma, and independently rechecked the seven earlier Comparator-selected theorems. R017 remains compiled-only. [Run #33 (43300746526)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43300746526) additionally Lean-compiled R018 and independently rechecked the seven previously selected Comparator statements; R018 is **compiled-only**. [Run #36 (43314686332)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43314686332) additionally Lean-compiled R019 and independently rechecked the seven existing Comparator-selected statements; R019 is **compiled-only**, not Comparator-selected. [Run #41 (43321324635)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43321324635) also compiled R020 and the supporting public conversion lemmas while independently rechecking the seven selected Comparator statements. R020 is **compiled-only**. [Run #45 (43326903641)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43326903641) compiled R021 and independently rechecked the seven already selected Comparator statements; R021 remains **compiled-only**, not Comparator-selected. [Run #48 (43331314816)](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43331314816) additionally Lean-compiled R022 and the fixed-state time-continuity lemma, while independently rechecking the seven earlier Comparator-selected statements. R022 is **compiled-only**. Later [R023 run #51](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43335881123) passed metadata/source/proof-hole checks but failed Lean compilation in `JointRegularity.lean` due to a syntax error. [Run #52](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43337453060) passed the same static checks but failed Lean at line 115, where the addition inequality had the wrong summand order. The proof is corrected in this branch, but no R023 compilation is claimed until a subsequent run passes.
- **Permitted logical axioms:** `propext`, `Quot.sound`, `Classical.choice`. No `sorry`/`admit`/custom `axiom` in substantive proof sources; intentional `sorry` placeholders in standalone Challenge.
- **Review:** no independent mathematical peer review; Palomar submission readiness is provisional.

## Operational/documentation policy

The [README](README.md) documents verified facts **and** selects the next research step. The roadmap may be revised by GPT-6 **in agreement with Alessandro Odasso**, with each revision recorded. Every merge adding a result must preserve all prior result IDs and update the README, this dossier and `formalization.yaml` consistently in the same PR. Never describe a pending or failed proof as compiled or independently verified; do not merge failed mathematical results.

**Mandatory stale-statement audit:** at each result-changing PR and again before merge, reread **all sections** of the three documents. Correct old present-tense summaries, “still open” claims, totals, run labels, research priorities and cross-references invalidated by new results. Preserve accurate historical claims and citations, explicitly labeling them as historical. Record CI failures and pending corrections accurately. The CI alignment checker cannot detect every semantically outdated sentence; scientific assessment remains a human responsibility.

## Sources and background

- [Extremely young asteroid pair (458271) 2010 UM26 / 2010 RN221](https://doi.org/10.1051/0004-6361/202244589)
- [Mathlib4](https://github.com/leanprover-community/mathlib4)
- [`spectral_geometry`](https://github.com/alexodas/spectral_geometry), read-only workflow reference
