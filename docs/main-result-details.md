## 1.2. Scientific details and supporting lemmas

[↑ Back to table of contents](../README.md#table-of-contents)

This permanent chapter integrates the consolidated mathematical results by scientific topic and dependency, including results not promoted to the principal scientific results in §1.1. It is the single scientific account of the supporting mathematics: statements, meaning, hypotheses, limitations and exact Lean references. The `Rxxx` identifiers preserve stable traceability without creating a separate scientific appendix. The exact Lean source remains authoritative when an informal description is abbreviated. Symbols are defined in the scientific context in which they are used. In particular, clearance radii and Lipschitz coefficients in different results need not have the same values or use the same norm. The [notation of the principal theorem](../README.md#111-newtonian-close-approach-exclusion-on-a-guarded-future-window) supplies the physical quantities used again in §1.2.7. Verification evidence belongs to [Chapter 4](building-and-verification.md#43-palomar-and-independent-statement-verification). The [pre-reorganization record](https://github.com/alexodas/LeanAsteroidPairs/blob/d5b968c72f5989dba6b1fed8c5bd1bbd6f76eec7/docs/results-catalogue.md) remains available at its immutable Git commit, preserving the original catalogue prose and verification history.

### 1.2.1. Relative dynamics, Euclidean geometry and angular-momentum exclusion

Write `t` for time, `t₀` for the reference epoch, `q=q(t)` for relative position (body 2 minus body 1), and `v=q'` for relative velocity. A prime is a time derivative and `q''` is relative acceleration. The symbol `×` denotes the three-dimensional vector cross product; `q × v` is specific relative angular momentum, and `q × q''` is specific torque. NG abbreviates non-gravitational acceleration. In the selected Newtonian model the acceleration consists of mutual central gravity, a generic time- and position-dependent differential external tidal field `RelativeModel.tidal` and the difference of two separately selected time-only NG histories, `ngSecond t − ngFirst t`. Mutual gravity is parallel to `q` and therefore contributes exactly zero to the torque `q × q''`. The derivative of the angular momentum `q × v` is the external torque, as follows from the cross-product derivative and `v × v = 0`. A uniform bound on the derivative on a convex interval controls its variation from the initial epoch. The generic `RelativeModel` does not itself require that its tidal field be a sum of Newtonian point sources; §§1.2.3–1.2.6 develop specific benchmark and exact nonlinear source models and their additional hypotheses.

The original angular-budget criterion excludes an event that is simultaneously close and slow when the lower angular-momentum bound exceeds the product of the encounter radius and the speed threshold. Its universal-family version applies to all admitted models; the residual candidate-window result only locates non-excluded event times and does not prove that an event exists. These early results are conditional on a supplied torque budget and physically justified models.

The internal Cartesian coordinates `Vec3 = Fin 3 → ℝ` are triples of real numbers indexed by the three elements of `Fin 3`; they carry the Cartesian supremum norm `‖u‖∞ = max(|u₁|, |u₂|, |u₃|)`. Here `u=(u₁,u₂,u₃)` is any real three-vector, `|·|` is real absolute value, and `max` selects the largest argument. The physical Euclidean norm is `‖u‖₂ = sqrt(u₁²+u₂²+u₃²)`. These norms agree neither in general nor for all operator bounds. The explicit map `toPhysicalVec3` into `EuclideanSpace ℝ (Fin 3)` transports derivatives and permits the sharp coefficient-one Euclidean cross-product estimate, also exported as `physicalCross_norm_le` in [EuclideanGeometry.lean](../AsteroidPairs/EuclideanGeometry.lean): `‖physicalCross q v‖₂ ≤ ‖q‖₂ ‖v‖₂`, where `q,v` in this inequality are the physical Euclidean representations of the position and velocity and `physicalCross` is their cross product. R011–R015 thus establish norm-consistent physical angular-momentum variation and the close-and-slow criterion without an assumed cross-product bound. R016 packages coherent relative motion and its torque derivative. R017 separately gives a lower separation estimate from an initial separation and an assumed uniform Euclidean speed bound on a convex connecting interval; the indexed theorem proves center noncoincidence, in either time direction via `|t − t₀|`, not exclusion at a positive physical collision radius. None of these results supplies astronomical force or speed envelopes. The distance-only, speed-threshold-free result in §1.2.7 is stronger in its conclusion but has different hypotheses.

**Formal references for these components:**

<!-- RESULT:R001 -->
- **R001 — Conditional angular-momentum exclusion:** `AsteroidPairs.no_close_slow_from_angular_budget` · [source](../AsteroidPairs/AngularMomentum.lean).
<!-- RESULT:R002 -->
- **R002 — Uniform exclusion across admissible models:** `AsteroidPairs.no_close_slow_for_all_models` · [source](../AsteroidPairs/AngularMomentum.lean).
<!-- RESULT:R003 -->
- **R003 — Containment of event times in candidate windows:** `AsteroidPairs.event_times_subset_candidate_windows` · [source](../AsteroidPairs/Windows.lean).
<!-- RESULT:R004 -->
- **R004 — Central Newtonian gravity contributes zero relative torque:** `AsteroidPairs.central_gravity_torque_zero` · [source](../AsteroidPairs/RelativeDynamics.lean).
<!-- RESULT:R005 -->
- **R005 — External tidal and NG torque decomposition:** `AsteroidPairs.relative_torque_cancels_gravity` · [source](../AsteroidPairs/RelativeDynamics.lean).
<!-- RESULT:R006 -->
- **R006 — Typed 3D relative Newtonian acceleration and torque identity:** `AsteroidPairs.RelativeModel.acceleration_torque` · [source](../AsteroidPairs/RelativeDynamics.lean).
<!-- RESULT:R007 -->
- **R007 — 3D cross-product derivative:** `AsteroidPairs.hasDerivAt_crossProduct` · [source](../AsteroidPairs/AngularMomentumEvolution.lean).
<!-- RESULT:R008 -->
- **R008 — Relative angular momentum derivative under instantaneous dynamics:** `AsteroidPairs.RelativeModel.relativeAngularMomentum_hasDerivAt` · [source](../AsteroidPairs/AngularMomentumEvolution.lean).
<!-- RESULT:R009 -->
- **R009 — Vector variation estimate on convex intervals:** `AsteroidPairs.norm_variation_le_of_bounded_derivative` · [source](../AsteroidPairs/AngularMomentumBudget.lean).
<!-- RESULT:R010 -->
- **R010 — Finite-time relative angular momentum budget from bounded torque:** `AsteroidPairs.RelativeModel.relativeAngularMomentum_variation_le` · [source](../AsteroidPairs/AngularMomentumBudget.lean).
<!-- RESULT:R011 -->
- **R011 — Sharp Euclidean cross-product bound:** `AsteroidPairs.euclidean_cross_norm_le` · [source](../AsteroidPairs/EuclideanGeometry.lean).
<!-- RESULT:R012 -->
- **R012 — Euclidean close-and-slow exclusion without an assumed cross bound:** `AsteroidPairs.euclidean_no_close_slow_from_angular_budget` · [source](../AsteroidPairs/EuclideanGeometry.lean).
<!-- RESULT:R013 -->
- **R013 — HasDerivAt transport from Cartesian to Euclidean vector:** `AsteroidPairs.hasDerivAt_toPhysicalVec3` · [source](../AsteroidPairs/EuclideanGeometry.lean).
<!-- RESULT:R014 -->
- **R014 — Euclidean torque-to-momentum variation:** `AsteroidPairs.RelativeModel.euclideanAngularMomentum_variation_le` · [source](../AsteroidPairs/EuclideanGeometry.lean).
<!-- RESULT:R015 -->
- **R015 — Norm-consistent physical model conditional exclusion:** `AsteroidPairs.RelativeModel.euclidean_excludes_close_slow` · [source](../AsteroidPairs/EuclideanGeometry.lean).
<!-- RESULT:R016 -->
- **R016 — State-consistent torque derivative on a noncolliding relative motion:** `AsteroidPairs.RelativeMotion.angularMomentum_hasDerivAt` · [source](../AsteroidPairs/AdmissibleMotion.lean).
<!-- RESULT:R017 -->
- **R017 — Euclidean finite-window noncollision from a speed/separation gap:** `AsteroidPairs.euclidean_noncollision_of_speed_gap` · [source](../AsteroidPairs/Noncollision.lean).

### 1.2.2. Collision-free local existence and uniqueness

The relative equation is written as a first-order phase-space system with state consisting of relative position and velocity (both three-dimensional). Away from zero separation, the Euclidean central Newtonian force is locally Lipschitz; the Cartesian model transports that regularity while retaining the physical Euclidean radial distance. Under spatial tidal regularity, the phase field is locally Lipschitz at fixed time. A common spatial tide envelope and pointwise temporal continuity of the forces yield time-uniform spatial regularity and joint time–phase continuity. On a sufficiently small collision-free phase cylinder the field is bounded and shares a uniform Lipschitz bound, permitting the Picard–Lindelöf construction of a local noncolliding trajectory.

The local uniqueness result identifies classical noncolliding solution germs with the same initial conditions under a uniform spatial tidal envelope. The motion bridge packages the resulting local phase trajectory as a coherent `RelativeMotion` and establishes its external-torque derivative. These results discharge local ODE obligations conditionally on the stated force regularity. Neither the local cylinder nor uniqueness supplies a prescribed full connecting interval, a family-uniform existence time, or validated physical data.

**Formal references:**

<!-- RESULT:R018 -->
- **R018 — Local noncolliding relative phase solution under Picard–Lindelöf hypotheses:** `AsteroidPairs.RelativeModel.exists_local_noncolliding_phase_of_picard` · [source](../AsteroidPairs/LocalExistence.lean).
<!-- RESULT:R019 -->
- **R019 — Local spatial Lipschitz regularity of Euclidean Newtonian central gravity away from collision:** `AsteroidPairs.physicalNewtonianAcceleration_exists_lipschitzOnWith` · [source](../AsteroidPairs/NewtonianRegularity.lean).
<!-- RESULT:R020 -->
- **R020 — Cartesian Newtonian local Lipschitz regularity via exact Euclidean norm and acceleration transfer:** `AsteroidPairs.RelativeModel.cartesianNewtonianField_exists_lipschitzOnWith` · [source](../AsteroidPairs/CartesianRegularity.lean).
<!-- RESULT:R021 -->
- **R021 — Local phase-space Lipschitz regularity at fixed time under C¹ spatial tidal forcing:** `AsteroidPairs.RelativeModel.phaseRHS_exists_lipschitzOnWith_of_tidal` · [source](../AsteroidPairs/PhaseRegularity.lean).
<!-- RESULT:R022 -->
- **R022 — Time-uniform local spatial Lipschitz transfer for the full phase field:** `AsteroidPairs.RelativeModel.exists_time_uniform_local_phase_lipschitz` · [source](../AsteroidPairs/TemporalRegularity.lean).
<!-- RESULT:R023 -->
- **R023 — Joint time-phase continuity of the modeled field under common spatial tide and temporal force regularity:** `AsteroidPairs.RelativeModel.exists_joint_phase_continuity_of_forces` · [source](../AsteroidPairs/JointRegularity.lean).
<!-- RESULT:R024 -->
- **R024 — Collision-free local phase-field norm bound from conditional joint temporal-spatial continuity:** `AsteroidPairs.RelativeModel.exists_local_phase_rhs_norm_bound_of_forces` · [source](../AsteroidPairs/LocalBoundedness.lean).
<!-- RESULT:R025 -->
- **R025 — A common collision-free local cylinder with uniform spatial Lipschitzness and finite phase-field norm bound:** `AsteroidPairs.RelativeModel.exists_common_local_phase_cylinder_of_forces` · [source](../AsteroidPairs/LocalCylinder.lean).
<!-- RESULT:R026 -->
- **R026 — Full local Picard–Lindelöf certificate for the modeled phase RHS under uniform tidal spatial regularity and global pointwise temporal force continuity:** `AsteroidPairs.RelativeModel.exists_local_picard_lindelof_of_forces` · [source](../AsteroidPairs/PicardLindelof.lean).
<!-- RESULT:R027 -->
- **R027 — Local noncolliding physical phase-trajectory existence from explicit conditional tidal/NG force regularity:** `AsteroidPairs.RelativeModel.exists_local_noncolliding_phase_of_forces` · [source](../AsteroidPairs/ForceRegularityExistence.lean).
<!-- RESULT:R028 -->
- **R028 — Local uniqueness of classical noncolliding physical phase solution germs under a uniform spatial tidal envelope:** `AsteroidPairs.RelativeModel.noncolliding_phase_solutions_eventuallyEq_of_forces` · [source](../AsteroidPairs/LocalUniqueness.lean).
<!-- RESULT:R029 -->
- **R029 — Construct a coherent local RelativeMotion and its external-torque angular-momentum derivative from conditional force regularity:** `AsteroidPairs.RelativeModel.exists_local_motion_with_angularMomentum_of_forces` · [source](../AsteroidPairs/LocalMotionBridge.lean).

### 1.2.3. Tidal benchmarks and Newtonian linearization

Affine bounded-linear tides and continuous time-dependent linear tides furnish explicit benchmark classes for the local-motion and torque theorems. A symmetric trace-free linear vacuum tide additionally satisfies bilinear reciprocity. The inverse-cube point-source candidate tidal matrix shares these algebraic properties; it is identified with the actual Newtonian Jacobian only by the subsequent exact differentiation result R044. These benchmarks establish mathematical model classes, not calibrated planetary ephemerides or a global approximation to the exact tide.

**Formal references:**

<!-- RESULT:R030 -->
- **R030 — Local physical motions and exact external torque for an explicit bounded-linear affine tidal benchmark:** `AsteroidPairs.RelativeModel.exists_local_motion_with_torque_of_affine_tide` · [source](../AsteroidPairs/AffineTidalBenchmark.lean).
<!-- RESULT:R031 -->
- **R031 — Local coherent motion and external-torque derivative for continuous time-dependent linear differential tides:** `AsteroidPairs.RelativeModel.exists_local_motion_with_torque_of_continuous_linear_tide` · [source](../AsteroidPairs/TimeDependentLinearTide.lean).
<!-- RESULT:R032 -->
- **R032 — Symmetric trace-free 3D linearized vacuum-tide benchmark with bilinear reciprocity and local motion:** `AsteroidPairs.RelativeModel.exists_local_motion_with_torque_of_symmetric_traceFree_tide` · [source](../AsteroidPairs/SymmetricTraceFreeTide.lean).
<!-- RESULT:R033 -->
- **R033 — Newtonian inverse-cube point-source candidate tidal Jacobian with algebraic symmetry/trace and local torque-bearing motion:** `AsteroidPairs.RelativeModel.exists_local_motion_with_torque_of_pointSource_linearization` · [source](../AsteroidPairs/NewtonianPointSourceTide.lean).

### 1.2.4. Exact nonlinear point-source and finite-source tidal regularity

For a point source the exact differential acceleration is a difference of Newtonian fields at two positions, not an imposed linear approximation. Away from source coincidence it is C¹, meaning continuously differentiable with respect to the spatial variable. Its Fréchet derivative is the shifted acceleration derivative; the product rule separates the inverse-cube scalar radial prefactor from the vector position. Positive-ray homogeneity and radial-direction derivatives provide intermediate identities. Full arbitrary-direction scalar and vector derivatives then yield the actual symmetric trace-free tidal Jacobian. The resulting local first-order epsilon–delta linearization error estimate (arbitrarily prescribed positive error coefficient and a sufficiently small positive neighborhood radius) is not a quadratic or family-uniform remainder bound.

For moving point sources, time continuity at a fixed safe offset extends to a common safe time-space cylinder with joint continuity. A subsequent theorem obtains a single spatial Lipschitz coefficient throughout a sufficiently small cylinder for one continuous source history. The finite-source theorem gives a common positive time and spatial radius and a uniform spatial coefficient for a fixed finite list of continuous moving sources whose initial offsets are noncolliding; it also permits an empty list. These results keep the exact nonlinear forces. They are local and do not provide calibrated source clearance, a family-uniform observational enclosure, or a numerical coefficient for a specified future window.

**Formal references:**

<!-- RESULT:R034 -->
- **R034 — C¹ regularity of exact nonlinear point-source differential acceleration away from source collision:** `AsteroidPairs.NewtonianPointSource.exactDifferentialAcceleration_contDiffAt` · [source](../AsteroidPairs/NewtonianPointSourceTide.lean).
<!-- RESULT:R035 -->
- **R035 — Exact Fréchet-derivative translation for the nonlinear Newtonian point-source differential tide:** `AsteroidPairs.NewtonianPointSource.exactDifferentialAcceleration_fderiv` · [source](../AsteroidPairs/NewtonianPointSourceTide.lean).
<!-- RESULT:R036 -->
- **R036 — Conditional scalar-product rule for the actual Newtonian point-source Fréchet derivative:** `AsteroidPairs.NewtonianPointSource.accelerationField_fderiv_product` · [source](../AsteroidPairs/NewtonianPointSourceTide.lean).
<!-- RESULT:R037 -->
- **R037 — Off-collision C¹ and Fréchet differentiability of Newtonian scalar Euclidean radial prefactor:** `AsteroidPairs.NewtonianPointSource.radialCoefficient_differentiableAt_of_ne_zero` · [source](../AsteroidPairs/NewtonianPointSourceTide.lean).
<!-- RESULT:R038 -->
- **R038 — Positive-ray homogeneity of exact Newtonian radial coefficient and acceleration:** `AsteroidPairs.NewtonianPointSource.accelerationField_smul_pos` · [source](../AsteroidPairs/NewtonianPointSourceTide.lean).
<!-- RESULT:R039 -->
- **R039 — Radial-direction evaluation of the exact Newtonian scalar Fréchet derivative:** `AsteroidPairs.NewtonianPointSource.radialCoefficient_fderiv_self` · [source](../AsteroidPairs/NewtonianPointSourceTide.lean).
<!-- RESULT:R040 -->
- **R040 — Radial-direction Fréchet derivative of exact Newtonian point-source acceleration:** `AsteroidPairs.NewtonianPointSource.accelerationField_fderiv_self` · [source](../AsteroidPairs/NewtonianPointSourceTide.lean).
<!-- RESULT:R041 -->
- **R041 — Radial derivative of exact nonlinear differential force at arbitrary relative offset:** `AsteroidPairs.NewtonianPointSource.exactDifferentialAcceleration_fderiv_shift_self` · [source](../AsteroidPairs/NewtonianPointSourceTide.lean).
<!-- RESULT:R042 -->
- **R042 — Full arbitrary-direction Fréchet derivative of the Newtonian inverse-cube scalar radial coefficient:** `AsteroidPairs.NewtonianPointSource.radialCoefficient_fderiv_full` · [source](../AsteroidPairs/NewtonianPointSourceTide.lean).
<!-- RESULT:R043 -->
- **R043 — Full Newtonian vector acceleration Fréchet derivative in arbitrary directions:** `AsteroidPairs.NewtonianPointSource.accelerationField_fderiv_full` · [source](../AsteroidPairs/NewtonianPointSourceTide.lean).
<!-- RESULT:R044 -->
- **R044 — Actual Newtonian point-source acceleration Jacobian equals the R033 candidate tidal matrix:** `AsteroidPairs.NewtonianPointSource.accelerationField_fderiv_eq_tidalMatrix` · [source](../AsteroidPairs/NewtonianPointSourceTide.lean).
<!-- RESULT:R045 -->
- **R045 — Local first-order epsilon-delta error bound for exact nonlinear Newtonian differential tide:** `AsteroidPairs.NewtonianPointSource.exactDifferentialAcceleration_linearization_bound` · [source](../AsteroidPairs/NewtonianPointSourceTide.lean).
<!-- RESULT:R046 -->
- **R046 — Time-continuity of the exact differential Newtonian point-source force for a moving noncolliding source:** `AsteroidPairs.NewtonianPointSource.exactDifferentialAcceleration_continuousAt_time` · [source](../AsteroidPairs/NewtonianPointSourceTide.lean).
<!-- RESULT:R047 -->
- **R047 — Common safe time-space cylinder and joint continuity of a moving Newtonian point-source differential force:** `AsteroidPairs.NewtonianPointSource.exists_safe_spacetime_cylinder` · [source](../AsteroidPairs/NewtonianPointSourceTide.lean).
<!-- RESULT:R048 -->
- **R048 — Time-uniform local spatial Lipschitz bound for the nonlinear moving Newtonian point-source tide:** `AsteroidPairs.NewtonianPointSource.exists_time_uniform_spatial_lipschitz_safe_cylinder` · [source](../AsteroidPairs/NewtonianPointSourceTide.lean).
<!-- RESULT:R049 -->
- **R049 — Common time-uniform spatial Lipschitz bound for a finite sum of exact moving Newtonian point-source tides:** `AsteroidPairs.NewtonianPointSource.exists_finite_time_uniform_spatial_lipschitz_safe_cylinder` · [source](../AsteroidPairs/FinitePointSourceTide.lean).

### 1.2.5. Non-gravitational effects and correlated physical scenarios

The two selected NG histories are independently configurable. An omitted history is distinct from a selected zero history. The full-minus-selected relative acceleration equals the difference of the omitted histories; under assumed Euclidean per-body omission bounds `Efirst` and `Esecond` (nonnegative upper bounds on the magnitudes of the first and second body's omitted acceleration, respectively, in acceleration units), its norm is at most `Efirst + Esecond`, and the omitted torque is at most that sum times the relative separation. Time-only selected NG changes the force and torque budgets but contributes no spatial variation. Neither setting both selected histories to zero nor specifying residual envelopes measures the real omitted acceleration or bounds the propagated orbit error.

A whole correlated scenario couples the masses and gravitational parameter, initial position/velocity at a reference epoch, a finite selected list of exact point-source histories, and both selected/omitted NG histories, with explicit initial relative/source noncollision. The selected and full models are defined consistently. Universal quantification over the exact joint model/state relation is equivalent to quantification over admitted whole scenarios. Componentwise projection overapproximates this relation: independent recombination can break correlations, as shown by a counterexample. An inhabited mathematical benchmark does not establish an observed admissible family or a guaranteed covariance enclosure.

For a family covered by an explicit finite list of whole scenarios with a common reference epoch and both the selected source gravitational parameters and displacements continuous there, common positive time and spatial radii and a Cartesian/Pi spatial Lipschitz constant can be constructed by finite minima/maxima. The spatial balls have each scenario's own initial relative position as center. This does not cover an arbitrary continuous uncertainty family or yield a common ODE lifetime.

**Formal references:**

<!-- RESULT:R050 -->
- **R050 — Configurable non-gravitational acceleration with explicit omitted-force and Euclidean torque bounds:** `AsteroidPairs.NonGravitationalConfiguration.omitted_relative_and_torque_bounds` · [source](../AsteroidPairs/ConfigurableNG.lean).
<!-- RESULT:R051 -->
- **R051 — Exact joint correlated admissibility of coupled physical models and initial states:** `AsteroidPairs.CorrelatedRelativeAdmissibility.universal_on_joint_iff` · [source](../AsteroidPairs/CorrelatedAdmissibility.lean).
<!-- RESULT:R052 -->
- **R052 — Common noncollision and spatial Lipschitz cylinder for finitely covered correlated source scenarios:** `AsteroidPairs.CorrelatedRelativeAdmissibility.exists_uniform_finite_cover_safe_lipschitz_cylinder` · [source](../AsteroidPairs/UniformCorrelatedCylinders.lean).

### 1.2.6. Uniform anchored force bounds and quantitative Newtonian estimates

The finite-scenario restriction can be relaxed to an arbitrary set of whole correlated scenarios, including uncountable sets, by imposing a finite collection of nonzero nominal displacement anchors, a fixed finite modeled source count `N`, a common cap `M` on each nonnegative source gravitational parameter (including the gravitational constant `G`), and time-uniform source-center enclosure error `ε`. In R053, C¹ regularity (continuous spatial differentiability) at the anchors yields a positive safe tolerance `ρ` (a geometric radius controlling the combined enclosure and position variation) and a nonnegative Lipschitz coefficient `L` for the field of a source of unit gravitational parameter, independently of the admitted scenario set. Here `N` is a nonnegative integer count; `M` has the units of a gravitational parameter, not mass; `ε` is the maximum source-center displacement enclosure error, measured in the Cartesian supremum norm. The product `N*(L*M)` sums the scaled unit-source coefficient over at most the fixed `N` contributions. For positive time radius `δt` and spatial radius `δq`, nonnegative `ε`, and `ε + δq ≤ ρ`, each source displacement plus the scenario's initial relative position must stay within `ε` of an anchor at every time in the open time ball `Metric.ball t₀ δt`, namely `|t−t₀| < δt`, where `t₀` is the reference epoch and `δt` the positive time radius. The spatial radius `δq` is a positive length. Under these hypotheses and the source count and parameter caps, each open spatial ball `Metric.ball s.initialPhase.1 δq` (where `s` is an admitted whole correlated scenario and `s.initialPhase.1` its initial relative position, the first component of its initial phase state) avoids source collision, and the sum of exact differential forces is Lipschitz with coefficient `N*(L*M)`. The spatial metric, clearance and coefficients in these anchor-ball results R053–R055 and R058 are Cartesian/Pi (supremum norm), not the physical Euclidean metric of R059; these balls are open, not the closed Euclidean certification ball used there. R056 also uses the Cartesian norm, but allows a general collision-free position domain. Neither the anchor tolerance `ρ` nor the unit-field coefficient `L` in this paragraph denotes the identically named physical Euclidean quantities of R059. This uniform result is independent of the number of admitted scenarios, but its constants are initially existential and its geometry is a supplied enclosure.

The next geometric lemma makes clearance explicit: `d` is a supplied common lower bound on Cartesian distance to source coincidence, in length units. If `d > 0`, `δq > 0`, `ε ≥ 0` and each anchor's Cartesian distance from zero is at least `d + ε + δq`, every relevant source separation on the scenario-centered balls is at least `d`. The transfer lemma accepts a specified positive anchor radius and a genuine unit-field Lipschitz certificate on every anchor ball, and derives the finite-source coefficient `N*(L*M)`; it does not itself derive `L` from `d`. On a collision-free Cartesian domain, the central and external coefficients add to bound the complete selected acceleration, because the time-only selected NG difference has no spatial variation.

R057 applies the local-motion construction to each admitted scenario's actual selected Newtonian and NG model under the spatial and temporal force regularity hypotheses. Its quantifier order is `∀ s, ∃ ε_s > 0, ∃ solution_s`, not `∃ ε > 0, ∀ s, ∃ solution_s` on a common interval. Here `s` ranges over admitted scenarios; `ε_s` is a scenario-dependent positive local time radius (distinct from the spatial enclosure error `ε` in R053–R055 and R058), `solution_s` is that scenario's local solution, and the second formula's `ε` would be a common positive time radius. The symbols `∀` and `∃` mean “for every” and “there exists”, respectively. The originally intended common lifetime remains open.

R058 then derives the explicit conservative **Cartesian/Pi-norm** coefficient `10*N*M/d³` on the open scenario-centered spatial balls at every time in the open time ball, under the shared finite-anchor geometry, all-times enclosure, positive clearance, finite source count and parameter cap. The proof uses the true inverse-cube Fréchet derivative, Cauchy–Schwarz, norm conversion, convex-domain mean-value estimates and finite-source summation. The coefficient is not an extra assumption, but the geometric inputs still are; empty scenario/time families and zero sources are permitted. Neither a common ODE lifespan, omitted-force bounds, a real-pair exclusion, optimality nor a computational advantage follows. In particular this Cartesian coefficient is not automatically a valid physical Euclidean external coefficient for the main theorem.

**Comparison of the sharp Newtonian coefficients in the two norms**

The dimensionless coefficient 10 used in R058 is conservative. The exact physical Newtonian acceleration due to one point source at position a, evaluated at an observation position x, is

**gₐ(x) = −μₛ (x − a) / ‖x − a‖₂³.**

Here x and a are three-dimensional real vectors, x ≠ a, and μₛ = G mₛ is the gravitational parameter of a source of nonnegative mass mₛ. G is the nonnegative gravitational constant. The denominator always uses the physical Euclidean distance, even when sensitivity is measured in the Cartesian maximum norm. Both norms are defined in §1.2.1.

**Euclidean coefficient: 2**

Let r = x − a be the nonzero source separation vector. The spatial derivative of the Newtonian acceleration is the linear map with matrix

    Dgₐ(x) = (μₛ / ‖r‖₂³) · [3 rrᵀ / ‖r‖₂² − I].

The notation Dgₐ means the spatial derivative, not the certification-ball radius D. The column vector r has transpose rᵀ; rrᵀ is their outer-product matrix, and I is the three-dimensional identity matrix.

The radial eigenvalue is 2 μₛ / ‖r‖₂³. Both tangential eigenvalues are −μₛ / ‖r‖₂³. The derivative is symmetric, so its Euclidean operator norm is exactly 2 μₛ / ‖r‖₂³.

Choose a positive Euclidean clearance d. For observation points x and y whose entire joining segment remains at Euclidean distance at least d from a, the mean-value estimate gives

**‖gₐ(x) − gₐ(y)‖₂ ≤ (2 μₛ / d³) · ‖x − y‖₂.**

This includes convex domains with the required clearance. The dimensionless coefficient 2 is universally sharp: radial secants of a positive unit source approaching the clearance boundary approach this bound. This is the classical analytic estimate, not a new Lean theorem claimed by this project.

**Cartesian coefficient: C₃ ≈ 2.5775644212**

The separate [Palomar Registry entry PALOMAR-2026-11-19-000007 (version 1)](https://palomar-registry.org/entry?id=PALOMAR-2026-11-19-000007&version=1) and its [mathematical account](https://github.com/alexodas/NewtonianLipschitzOptimality/blob/main/PALOMAR.md) establish the exact sharp universal coefficient.

Its algebraic definition is as follows. Let u be a dimensionless real parameter between 0 and 1, and define

    f(u) = (2 + 6u − 2u²) / (1 + 2u²)^(5/2).

The function attains its maximum at u*, the unique root of

    2u³ − 8u² − 4u + 1 = 0

in the interval from 9/50 to 1/5. The exact coefficient is C₃ = f(u*). The displayed decimal is an approximation, not a Lean-certified decimal enclosure.

For n point sources, indexed by i = 1, …, n, write aᵢ for the center of source i and mᵢ for its nonnegative mass. Let M_mass be a common mass cap, so 0 ≤ mᵢ ≤ M_mass. The total acceleration g is the sum of the individual source fields gₐᵢ, each with gravitational parameter μᵢ = G mᵢ.

Choose a Cartesian clearance d > 0. For two observation points x and y, assume that their Cartesian distances from each source are at least d:

    ‖x − aᵢ‖∞ ≥ d   and   ‖y − aᵢ‖∞ ≥ d   for every i.

The registered global estimate is

**‖g(x) − g(y)‖∞ ≤ (n G M_mass C₃ / d³) · ‖x − y‖∞.**

The connecting segment may cross an excluded safety cube. No smaller dimensionless coefficient is universally valid, even for one unit source. Optimality is not asserted for each fixed multisource arrangement.

**From dimensionless coefficients to usable force bounds**

In R053–R058, N denotes the source count and M denotes a common upper bound on the gravitational parameter of each source, already including G. Let d > 0 be the certified source clearance in the norm of the estimate. The dimensional Lipschitz upper bound has the common form

**L = C · N M / d³.**

The number C is the dimensionless coefficient. The physical and geometric factor N M / d³ carries units of inverse time squared.

| Norm | Coefficient C | Admissible spatial Lipschitz bound L |
| --- | --- | --- |
| Euclidean | 2 | 2 N M / d³ |
| Cartesian | C₃ ≈ 2.5775644212 | C₃ N M / d³ |

For one source with gravitational parameter μₛ, this reduces to L = C · μₛ / d³. When individual source parameters μᵢ = G mᵢ and certified positive clearances dᵢ are available, adding the individual upper bounds gives the potentially tighter bound

**L = C · Σᵢ (μᵢ / dᵢ³).**

Here i ranges over all sources, Σᵢ denotes their finite sum, and each clearance must satisfy the hypotheses for the same selected norm. The common-cap formula follows from μᵢ ≤ M and dᵢ ≥ d for every i. These are admissible choices of L, not necessarily the optimal dimensional bound for each fixed configuration.

The classical mean-value derivation above requires certified segment clearance; the later Lean-compiled endpoint-only Euclidean coefficient-2 result (R113, §1.2.10) removes that segment premise for the field inequality. The registered Cartesian estimate requires certified endpoint clearance in its own norm.

For a differential tide, a source-field term evaluated at a position fixed with respect to the spatial variable cancels from the difference. Selected time-only NG histories likewise cancel. Applying either estimate still requires the correct source geometry, uniform bounds at every relevant time, and matching model, norm and domain. The external registered Cartesian theorem does not automatically supply the physical Euclidean L of R059. The current Lean proof assumes that full external Lipschitz premise; a verified bridge or a separate Euclidean certificate remains to be established. Retain the general abstract nonnegative L with its explicit Lipschitz property, not an unconditional axiom for a numerical constant.

**Formal references:**

<!-- RESULT:R053 -->
- **R053 — Uniform exact Newtonian tide spatial Lipschitz bound for arbitrary correlated scenario families under finite safe geometry anchors:** `AsteroidPairs.CorrelatedRelativeAdmissibility.exists_uniform_arbitrary_family_anchored_lipschitz` · [source](../AsteroidPairs/UniformAnchoredFamily.lean).
<!-- RESULT:R054 -->
- **R054 — Uniform positive Newtonian source separation from an explicitly supplied finite-anchor clearance:** `AsteroidPairs.CorrelatedRelativeAdmissibility.uniform_positive_source_separation_of_anchors` · [source](../AsteroidPairs/QuantitativeAnchors.lean).
<!-- RESULT:R055 -->
- **R055 — Fixed symbolic exact Newtonian finite-source Lipschitz coefficient from supplied unit-field certificates:** `AsteroidPairs.CorrelatedRelativeAdmissibility.uniform_force_lipschitz_of_certified_unit_anchors` · [source](../AsteroidPairs/CertifiedSourceLipschitz.lean).
<!-- RESULT:R056 -->
- **R056 — Compositional spatial Lipschitz regularity for full selected relative acceleration:** `AsteroidPairs.CoupledRelativeScenario.selected_acceleration_spatial_lipschitz` · [source](../AsteroidPairs/ComposedRelativeRegularity.lean).
<!-- RESULT:R057 -->
- **R057 — Genuine local selected-model trajectory existence for each admitted correlated scenario:** `AsteroidPairs.CorrelatedRelativeAdmissibility.exists_selected_local_motion_per_scenario` · [source](../AsteroidPairs/ScenarioLocalMotion.lean).
<!-- RESULT:R058 -->
- **R058 — Explicit clearance-derived Newtonian Lipschitz coefficient for arbitrary correlated scenario families:** `AsteroidPairs.CorrelatedRelativeAdmissibility.uniform_force_lipschitz_explicit_of_anchors` · [source](../AsteroidPairs/QuantitativeNewtonianLipschitz.lean).

### 1.2.7. Guarded initial-state distance-only exclusion

The main result combines the preceding geometric and torque mechanisms with a first-exit bootstrap, rather than assuming a speed bound or a trajectory already confined to a ball. In [GuardedFirstExit.lean](../AsteroidPairs/GuardedFirstExit.lean), `first_contact_of_continuous` and `euclidean_tube_invariant_of_guarded_acceleration` show that a guarded acceleration bound suffices to prevent first exit if the initial-state displacement budget is strictly smaller than the radius. The abstract criterion `euclidean_excludes_close_of_initial_force_certificate` in [CertifiedInitialWindow.lean](../AsteroidPairs/CertifiedInitialWindow.lean) transfers a time-uniform force-at-fixed-anchor bound and a spatial Lipschitz certificate on the whole closed ball to an exclusion criterion. [CartesianRegularity.lean](../AsteroidPairs/CartesianRegularity.lean) identifies the physical central-force formula with the Cartesian field away from zero.

The [principal result in §1.1.1](../README.md#111-newtonian-close-approach-exclusion-on-a-guarded-future-window) introduces the notation in the order of the proof and illustrates its logic in a diagram. The exact Lean proof combines the following mathematical steps.

First, the fixed-anchor force bound A₀ and common spatial Euclidean Lipschitz bound L on the closed ball of radius D imply the uniform external acceleration bound E = A₀ + LD. The geometric clearance ρ gives a total acceleration bound B = μ / ρ² + E, where μ is the mutual gravitational parameter. All of these bounds are initially conditional on the position remaining inside the ball.

The first strict inequality, (V₀ + BT)T &lt; D, uses the initial speed V₀ and elapsed time T to rule out first exit. It makes the acceleration and speed bounds valid throughout the connecting interval without requiring an a priori orbit enclosure.

For the second step, define the specific angular momentum h(t) = q(t) × v(t). The symbol × is the Euclidean cross product. Its derivative is h′(t) = q(t) × q″(t), with q″ the relative acceleration. The central force cancels from the torque. With Q = ‖q₀‖₂ + D, the external specific torque bound is K = QE. Therefore the magnitude of h is at least H₀ − KT, where H₀ is the initial magnitude of h. An encounter within radius R would imply an upper bound R(V₀ + BT). The strict inequality R(V₀ + BT) + KT &lt; H₀ makes those two bounds incompatible.

The resulting distance-only exclusion holds on every target time W within the forward connecting interval. The target set may be empty; the exact theorem does not impose nonemptiness. The Lean derivative hypotheses are `HasDerivAt q (v t) t` and `HasDerivAt v (a t) t`, meaning that position and velocity have derivatives v(t) and a(t), respectively, with a the relative acceleration function. They hold at every time of the connecting interval, where the model's totalized Cartesian ODE is required. Global continuity of the physical position function and nonnegative gravitational constant and masses are also assumed. The first-exit proof ensures that the central field is used away from its singularity.

The force certificates and full-interval trajectory existence remain premises. Validated ephemerides, omitted physical effects, correlated observational uniformity, actual pair exclusions and a certified Euclidean external coefficient remain open. The [roadmap](research-roadmap.md#5-research-roadmap-and-open-questions) identifies these application obligations. A failed sufficient test is **Not Established**, not an event certificate.

**Formal reference:**

<!-- RESULT:R059 -->
- **R059 — Newtonian initial-state exclusion window with first-exit bootstrap and central torque cancellation:** `AsteroidPairs.RelativeModel.euclidean_excludes_close_of_newtonian_initial_certificate` · [source](../AsteroidPairs/NewtonianGuardedWindow.lean).

### 1.2.8. Mathematical conclusion and physical application

All 59 results in §§1.2.1–1.2.8 have recorded Lean compilation. The additional results are consolidated in §§1.2.9–1.2.11. Several have also passed individual independent statement comparisons; these historical checks and the currently selected result are distinct. See [Chapter 4](building-and-verification.md#43-palomar-and-independent-statement-verification) for the evidence and exact selection. Proof checking establishes conditional mathematical implications, not observational truth, mathematical novelty, human peer review, Palomar acceptance or a measured speed advantage. A physical application must justify the actual model, a solution on the whole connecting interval, nonempty target, source/NG force enclosures and the numerical strict margins. The [roadmap](research-roadmap.md#5-research-roadmap-and-open-questions) keeps outstanding work separate; [Chapter 2](work-in-progress.md#2-work-in-progress) is reserved for an explicitly designated research target and verified intermediate work.

### 1.2.9. Newtonian second derivative and differential stability

A establishes the exact second-derivative norm; B establishes the global endpoint-only tensor bound and its universal optimality; C establishes the common-displacement upper bound and its universal optimality. The former progressive account is preserved at [the verified development revision](https://github.com/alexodas/LeanAsteroidPairs/blob/d4f4476ccc09bb36d75d5bb2d265f713a2ccb49d/docs/work-in-progress.md). The initial 46 declarations and the four additional optimality declarations have compiled; the combined theorem has also passed independent comparison. See [Chapter 4](building-and-verification.md#433-sharp-common-displacement-stability-of-newtonian-differential-acceleration) for verification.

#### 1.2.9.1. Twice differentiable Newtonian field and sharp diagonal geometry

The first verified development step for A separates the regularity of the actual field from the Euclidean algebra needed to estimate its second derivative. All four declarations below have compiled in Lean with the pinned Mathlib dependency. They are consolidated supporting results, not individually selected Comparator statements.

**A.1 — Twice continuous differentiability.** For any real gravitational parameter μ and nonzero source-relative position r in physical three-dimensional Euclidean space, the actual field g₀(r) = (−μ/‖r‖₂³)r is C² at r (twice continuously differentiable). This follows from smoothness of the Euclidean norm away from zero, the nonvanishing denominator and scalar multiplication of the identity map. The regularity claim needs no sign restriction on μ; physical source parameters are nonnegative. It does not assert regularity at the singularity. For a source at z the relative position is r = x − z.

<!-- RESULT:R060 -->
- **R060 — Twice continuous differentiability:** `AsteroidPairs.physicalNewtonianAcceleration_contDiffAt_two` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**A.2 — Exact squared norm of the normalized diagonal candidate.** Let n be a unit radial vector, u any unit input vector, and a = ⟨n,u⟩ their real Euclidean inner product. Define the dimensionless vector expression

    H(n,u) = 2au + (1 − 5a²)n.

The verified identity is

    ‖H(n,u)‖₂² = 1 − 2a² + 5a⁴.

Expanding the squared norm by the Euclidean inner product reduces the claim to an exact scalar polynomial identity. No derivative identification is assumed.

<!-- RESULT:R061 -->
- **R061 — Exact squared norm of the normalized diagonal candidate:** `AsteroidPairs.newtonianSecondDiagonal_norm_sq` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**A.3 — Uniform diagonal upper bound.** Under the same unit-vector hypotheses, the Cauchy–Schwarz inequality gives |a| ≤ 1. Consequently a² ≤ 1 and a²(1 − a²) ≥ 0; the polynomial in A.2 is at most 4. Lean verifies

    ‖H(n,u)‖₂ ≤ 2.

This is a physical Euclidean norm bound, not a Cartesian maximum-norm estimate.

<!-- RESULT:R062 -->
- **R062 — Uniform diagonal upper bound:** `AsteroidPairs.newtonianSecondDiagonal_norm_le_two` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**A.4 — Radial attainment.** Choosing u = n gives a = 1 and H(n,n) = −2n. For any unit n, the verified norm of 2n + (1 − 5)n is exactly 2. Together with A.2–A.3, this supplies a radial equality witness for the normalized diagonal bound.

<!-- RESULT:R063 -->
- **R063 — Radial attainment:** `AsteroidPairs.newtonianSecondDiagonal_norm_radial` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**Scope and mathematical bridge.** The diagonal formula for the actual second derivative at a nonzero source-relative position r is D²g₀(r)[u,u] = (3μ/‖r‖₂⁴)H(n,u) for n = r/‖r‖₂ and unit u. The identification and extension to the full operator norm have subsequently been proved in §1.2.9.4, using symmetry, polarization and the parallelogram identity. These results do not by themselves establish B, C or an astronomical error certificate. Verification evidence is recorded in [§4.3.2](building-and-verification.md#432-historical-verification-record).

#### 1.2.9.2. Exact first Fréchet derivative in physical Euclidean space

The next verified step identifies the tidal derivative of the actual physical field, without a change of norm or an assumption equating it with a candidate tensor. Let r = x − z be the source-relative position vector, with r ≠ 0, let R = ‖r‖₂ be its positive length, and let u be an arbitrary vector in physical three-dimensional Euclidean space. Here R is a local radial-distance notation, not an encounter radius. The scalar μ is the source gravitational parameter (μ = μₛ in the original research target); the analytic identities hold for any real μ, including zero, though the physical parameter is nonnegative.

**A.5 — Derivative of the Euclidean norm.** Define N(r) = ‖r‖₂. At every nonzero r its Fréchet derivative is the continuous linear functional

    DN(r)[u] = ⟨r,u⟩ / R.

Here ⟨·,·⟩ denotes the real Euclidean inner product. The proof differentiates the squared norm and composes with the square-root derivative at the positive squared radius. This is a derivative in the physical Euclidean norm, not the Cartesian supremum norm.

<!-- RESULT:R064 -->
- **R064 — Derivative of the Euclidean norm:** `AsteroidPairs.physicalNorm_hasFDerivAt` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**A.6 — Derivative of the inverse-cube radial coefficient.** Define c(r) = −μ/R³, the scalar coefficient multiplying the position in g₀(r) = c(r)r. The exact Fréchet derivative satisfies

    Dc(r)[u] = (3μ/R⁵)⟨r,u⟩.

This follows from A.5 and the scalar quotient and chain rules away from the zero radius.

<!-- RESULT:R065 -->
- **R065 — Derivative of the inverse-cube radial coefficient:** `AsteroidPairs.physicalNewtonianRadialCoefficient_fderiv` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**A.7 — Actual Newtonian tidal derivative.** Applying the scalar-vector product rule to g₀ gives, for every nonzero r and arbitrary u,

    Dg₀(r)[u] = −(μ/R³)u + (3μ/R⁵)⟨r,u⟩r.

Equivalently, writing n = r/R for the unit radial vector, the expression is (μ/R³)(3⟨n,u⟩n − u). This latter expression describes the radial and transverse structure of the same operator; the formal declaration establishes the preceding formula directly for the actual Fréchet derivative in physical Euclidean space. It supplies the analytic foundation for differentiating the tidal operator in A and for the global comparison of tidal operators in B. For a fixed source z, the derivative of the spatial translation x ↦ x − z is the identity; the original research target retains the general source-centered statement.

<!-- RESULT:R066 -->
- **R066 — Actual Newtonian tidal derivative:** `AsteroidPairs.physicalNewtonianAcceleration_fderiv_full` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**Verification and limitations.** A.5–A.7 compiled successfully with the pinned Lean and Mathlib versions. Their compilation evidence is recorded in [§4.3.2](building-and-verification.md#432-historical-verification-record). These are not individually Comparator-selected results. The actual tidal operator has subsequently been differentiated on arbitrary inputs in §1.2.9.3. The unit-diagonal identification and full second-derivative norm are established in §1.2.9.4; the global two-point estimate and its optimality are established in §§1.2.9.8–1.2.9.9, and the finite differential-displacement estimate and its optimality in §§1.2.9.10–1.2.9.11.

#### 1.2.9.3. Exact second Fréchet derivative in physical Euclidean space

The actual first derivative is now differentiated in its continuous-linear-operator space. Let r ≠ 0 be the source-relative position, R = ‖r‖₂ its positive length, μ the gravitational parameter, and u and v arbitrary physical Euclidean vectors. The notation D²g₀(r)[u,v] below means that the Jacobian is differentiated in direction v and the resulting linear map is evaluated at u. The analytic identities hold for any real μ.

**A.8 — Derivative of the inverse-fifth coefficient.** For b(r) = 3μ/R⁵, the actual Fréchet derivative is the continuous linear functional

    Db(r)[v] = −(15μ/R⁷)⟨r,v⟩.

The proof uses the Euclidean norm derivative A.5 and the scalar quotient and chain rules.

<!-- RESULT:R067 -->
- **R067 — Derivative of the inverse-fifth coefficient:** `AsteroidPairs.physicalNewtonianInverseFifth_hasFDerivAt` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**A.9 — Differentiability of the tidal operator.** The function r ↦ Dg₀(r), with values in continuous linear maps from physical Euclidean space to itself, is differentiable at every r ≠ 0. This follows from the C² result A.1 by Mathlib's regularity theorem for the Fréchet derivative.

<!-- RESULT:R068 -->
- **R068 — Differentiability of the tidal operator:** `AsteroidPairs.physicalNewtonianAcceleration_fderiv_differentiableAt` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**A.10 — Evaluation commutes with differentiation at a fixed input.** For fixed u, differentiating r ↦ Dg₀(r)[u] in direction v gives the evaluation of the actual nested Fréchet derivative at v and u. The proof uses A.9 and the continuous-linear-map evaluation derivative, keeping u constant.

<!-- RESULT:R069 -->
- **R069 — Evaluation commutes with differentiation at a fixed input:** `AsteroidPairs.physicalNewtonianAcceleration_secondFDeriv_eval` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**A.11 — Differentiation of the evaluated Jacobian.** On a neighborhood of each nonzero r the formula A.7 holds, since that neighborhood can be chosen to avoid the singularity. Differentiating its two terms with A.5, A.6, A.8 and the product rules gives the vector expression

    b(r)⟨r,v⟩u
      + (b(r)⟨r,u⟩v
      + (b(r)⟨u,v⟩ − (15μ/R⁷)⟨r,u⟩⟨r,v⟩)r).

The local agreement is used explicitly, rather than assuming a globally differentiable field at zero.

<!-- RESULT:R070 -->
- **R070 — Differentiation of the evaluated Jacobian:** `AsteroidPairs.physicalNewtonianAcceleration_fderiv_apply_fderiv` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**A.12 — Actual second derivative.** Combining A.10 and A.11 identifies the nested Fréchet derivative itself, on arbitrary independent inputs:

    D²g₀(r)[u,v] =
        (3μ/R⁵)(⟨r,v⟩u + ⟨r,u⟩v + ⟨u,v⟩r)
        − (15μ/R⁷)⟨r,u⟩⟨r,v⟩r.

The displayed grouped form is the algebraic rearrangement of the expression in A.11, which is the form of the Lean declaration. In particular it exhibits the symmetry in u and v. The derivative is taken with the physical Euclidean norm throughout, not a Cartesian maximum-norm representation.

<!-- RESULT:R071 -->
- **R071 — Actual second derivative:** `AsteroidPairs.physicalNewtonianAcceleration_secondFDeriv_full` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

#### 1.2.9.4. Exact induced Euclidean norm of the second derivative

Let r ≠ 0, R = ‖r‖₂, μ ≥ 0, and let B = D²g₀(r) denote the actual second Fréchet derivative, represented as a continuous linear map into continuous linear maps. Its nested operator norm is the induced bilinear norm on independently chosen unit inputs. The following declarations complete the sharp norm calculation in source-relative coordinates.

**A.13 — Unit radial direction.** The normalized vector n = r/R satisfies ‖n‖₂ = 1 for every nonzero r.

<!-- RESULT:R072 -->
- **R072 — Unit radial direction:** `AsteroidPairs.physicalUnitDirection_norm` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**A.14 — Actual diagonal formula.** For a unit vector u and a = ⟨n,u⟩, substitution of A.12 gives

    B[u,u] = (3μ/R⁴)(2au + (1 − 5a²)n).

This identifies the dimensionless expression of A.2 with the actual derivative.

<!-- RESULT:R073 -->
- **R073 — Actual diagonal formula:** `AsteroidPairs.physicalNewtonianAcceleration_secondFDeriv_diagonal` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**A.15 — Symmetry.** The actual second derivative satisfies B[u,v] = B[v,u] for arbitrary u and v, by the explicit formula A.12.

<!-- RESULT:R074 -->
- **R074 — Symmetry:** `AsteroidPairs.physicalNewtonianAcceleration_secondFDeriv_symmetric` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**A.16 — Unit-diagonal bound.** Combining A.3 and A.14 yields ‖B[u,u]‖₂ ≤ 6μ/R⁴ whenever ‖u‖₂ = 1.

<!-- RESULT:R075 -->
- **R075 — Unit-diagonal bound:** `AsteroidPairs.physicalNewtonianAcceleration_secondFDeriv_diagonal_le` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**A.17 — From a diagonal bound to the full operator norm.** For any symmetric continuous bilinear map T from two physical Euclidean inputs to a physical Euclidean output, suppose C ≥ 0 bounds ‖T[u,u]‖₂ for every unit u. Homogeneity gives ‖T[w,w]‖₂ ≤ C‖w‖₂² for every w, including zero. Polarization gives

    4T[u,v] = T[u+v,u+v] − T[u−v,u−v].

For unit u and v, the Euclidean parallelogram identity gives ‖u+v‖₂² + ‖u−v‖₂² = 4. The triangle inequality and the homogeneous diagonal estimate therefore give ‖T[u,v]‖₂ ≤ C. Applying the continuous linear operator-norm bound to each input yields ‖T‖ₒₚ ≤ C. This argument introduces no additional numerical factor.

<!-- RESULT:R076 -->
- **R076 — From a diagonal bound to the full operator norm:** `AsteroidPairs.physicalSymmetricBilinear_opNorm_le_of_diagonal` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**A.18 — Actual radial attainment.** For the unit radial vector n, A.14 gives B[n,n] = −(6μ/R⁴)n, so its Euclidean norm is exactly 6μ/R⁴. The Lean declaration verifies the norm equality, including μ = 0.

<!-- RESULT:R077 -->
- **R077 — Actual radial attainment:** `AsteroidPairs.physicalNewtonianAcceleration_secondFDeriv_radial_norm` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**A.19 — Exact operator norm.** A.15–A.17 imply the upper bound; A.18 supplies a unit-input lower bound of the same value. Thus

    ‖D²g₀(r)‖ₒₚ = 6μ/R⁴.

The norm here is that of the actual nested Fréchet derivative in three-dimensional real Euclidean space, not a norm of a separately defined tensor. This proves the sharp local norm calculation at every nonsingular source-relative position. The explicit spatial translation to an arbitrary source location is established in §1.2.9.5.

<!-- RESULT:R078 -->
- **R078 — Exact operator norm:** `AsteroidPairs.physicalNewtonianAcceleration_secondFDeriv_opNorm` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

#### 1.2.9.5. Exact local norm for an arbitrary fixed source

Let z be a fixed source position and g(x) = g₀(x − z). The following results transfer the actual derivatives of the source-relative field to physical observation coordinates.

**A.20 — Translation of the first derivative.** The derivative of the translated field is Dg(x) = Dg₀(x − z), because translation of its argument has identity derivative. The formal identity also holds for the totalized derivative at the singularity, without asserting differentiability there.

<!-- RESULT:R079 -->
- **R079 — Translation of the first derivative:** `AsteroidPairs.physicalNewtonianAcceleration_translated_fderiv` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**A.21 — Translation of the second derivative.** Applying the same translation identity to the first-derivative function yields D²g(x) = D²g₀(x − z).

<!-- RESULT:R080 -->
- **R080 — Translation of the second derivative:** `AsteroidPairs.physicalNewtonianAcceleration_translated_secondFDeriv` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**A.22 — Exact local norm at every nonsingular observation point.** For μ = GM ≥ 0 and x ≠ z, A.19 and A.21 give

    ‖D²g(x)‖ₒₚ = 6μ/‖x − z‖₂⁴.

Together with the radial witness in A.18 and translation identity A.21, this establishes component A of the original research target. The equality concerns the actual second Fréchet derivative, including the zero gravitational parameter case. No regularity is claimed at the source.

<!-- RESULT:R081 -->
- **R081 — Exact local norm at every nonsingular observation point:** `AsteroidPairs.physicalNewtonianAcceleration_translated_secondFDeriv_opNorm` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

#### 1.2.9.6. Endpoint geometry for global tidal stability

Let R and S be two radial distances and n and m the corresponding unit directions. The comparison of tidal tensors must use endpoint clearance, not a derivative bound along an assumed safe straight segment.

**B.1 — Radial-angular decomposition of squared distance.** For unit n and m and real scalars R and S,

    ‖Rn − Sm‖₂² = (R − S)² + RS‖n − m‖₂².

For positive radial distances this splits squared distance into nonnegative radial and angular terms, without any restriction on the angle.

<!-- RESULT:R082 -->
- **R082 — Radial-angular decomposition of squared distance:** `AsteroidPairs.physicalRadialDistance_sq` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**B.2 — Angular comparison.** For unit n and m,

    1 − ⟨n,m⟩² ≤ ‖n − m‖₂².

The difference between the right and left sides is (1 − ⟨n,m⟩)². This covers parallel, antiparallel and intermediate directions.

<!-- RESULT:R083 -->
- **R083 — Angular comparison:** `AsteroidPairs.physicalAngularFactor_le_chord_sq` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**B.3 — Ordered radial coefficient comparison.** For μ ≥ 0 and 0 < d ≤ R ≤ S,

    μ/R³ − μ/S³ ≤ (3μ/d⁴)(S − R).

Factoring the difference gives (S − R) times the sum of μ/(R³S), μ/(R²S²) and μ/(RS³), each at most μ/d⁴. This is a purely endpoint-based scalar estimate.

<!-- RESULT:R084 -->
- **R084 — Ordered radial coefficient comparison:** `AsteroidPairs.newtonianInverseCube_sub_le_of_le` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

#### 1.2.9.7. Weighted reflection estimates for the actual tidal tensor

Let n and m be unit radial directions, w a unit input, and a and b nonnegative scalar weights. Define the reflection in the radial line by Fₙ(w) = 2⟨n,w⟩n − w, and the normalized tidal action by Tₙ(w) = 3⟨n,w⟩n − w. These expressions are in physical Euclidean coordinates.

**B.4 — Actual normalized tidal derivative.** At r ≠ 0, with R = ‖r‖₂ and n = r/R, the actual derivative satisfies

    Dg₀(r)[w] = (μ/R³)Tₙ(w).

The identity holds for any input w and real μ.

<!-- RESULT:R085 -->
- **R085 — Actual normalized tidal derivative:** `AsteroidPairs.physicalNewtonianAcceleration_fderiv_unitRadial` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**B.5 — Unit-vector Gram inequality.** With c = ⟨n,m⟩, p = ⟨n,w⟩ and q = ⟨m,w⟩, Lean verifies

    p² + q² − 2cpq ≤ 1 − c².

Apply Cauchy–Schwarz to m − cn and w − pn: (q − cp)² ≤ (1 − c²)(1 − p²). Expansion gives the stated result, with no division by the angle factor. Parallel and antiparallel directions are included.

<!-- RESULT:R086 -->
- **R086 — Unit-vector Gram inequality:** `AsteroidPairs.physicalUnitGram_le` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**B.6 — Exact reflection difference on a unit input.** Expanding the Euclidean squared norm yields

    ‖aFₙ(w) − bFₘ(w)‖₂² = (a − b)² + 4ab(p² + q² − 2cpq).

The identity itself holds for arbitrary real weights.

<!-- RESULT:R087 -->
- **R087 — Exact reflection difference on a unit input:** `AsteroidPairs.physicalWeightedReflection_norm_sq` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**B.7 — Reflection difference bound.** For nonnegative weights, B.5 and B.6 imply

    ‖aFₙ(w) − bFₘ(w)‖₂² ≤ (a − b)² + 4ab(1 − c²).

This is a simultaneous radial and angular bound, not a separate sum of two independent spatial error estimates.

<!-- RESULT:R088 -->
- **R088 — Reflection difference bound:** `AsteroidPairs.physicalWeightedReflection_norm_sq_le` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**B.8 — Decomposition of the weighted tidal difference.** For arbitrary inputs and weights,

    aTₙ(w) − bTₘ(w) = (3/2)(aFₙ(w) − bFₘ(w)) + ((a − b)/2)w.

This follows from scalar-vector algebra. Together with B.7 it gives a route to the sharp coefficient without introducing eigenvector existence or an orthonormal basis of the radial plane.

<!-- RESULT:R089 -->
- **R089 — Decomposition of the weighted tidal difference:** `AsteroidPairs.physicalWeightedTidal_sub_eq` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

#### 1.2.9.8. Global upper bound for the actual tidal operator

Let μ ≥ 0, let d > 0 be a clearance, and let R,S ≥ d. For unit radial directions n,m and a unit input w, use the reflection and tidal expressions Fₙ,Tₙ defined in §1.2.9.7. Set a = μ/R³, b = μ/S³, k = μ/d⁴ and L = ‖Rn − Sm‖₂.

**B.9 — Absolute radial coefficient difference.** Applying B.3 in the appropriate order gives

    |a − b| ≤ 3k|R − S|.

This no longer assumes an ordering of R and S.

<!-- RESULT:R090 -->
- **R090 — Absolute radial coefficient difference:** `AsteroidPairs.newtonianInverseCube_abs_sub_le` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**B.10 — Radius-weighted coefficient bound.** For R ≥ d, μ/R³ ≤ kR, by monotonicity of the positive denominator R⁴. In particular ab ≤ k²RS.

<!-- RESULT:R091 -->
- **R091 — Radius-weighted coefficient bound:** `AsteroidPairs.newtonianInverseCube_le_radius_mul` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**B.11 — Global reflection bound.** Combining B.7 with B.9–B.10 and B.2 gives

    ‖aFₙ(w) − bFₘ(w)‖₂²
        ≤ 9k²(R − S)² + 4k²RS‖n − m‖₂²
        ≤ 9k²L².

The final step uses B.1 and nonnegativity. The formal declaration proves the resulting norm inequality ‖aFₙ(w) − bFₘ(w)‖₂ ≤ 3kL.

<!-- RESULT:R092 -->
- **R092 — Global reflection bound:** `AsteroidPairs.newtonianWeightedReflection_le` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**B.12 — Global tidal action bound.** The reverse triangle inequality gives |R − S| ≤ L. Combining B.8, B.9 and B.11 yields

    ‖aTₙ(w) − bTₘ(w)‖₂ ≤ (3/2)(3kL) + (1/2)(3kL) = 6kL.

The input w is any Euclidean unit vector.

<!-- RESULT:R093 -->
- **R093 — Global tidal action bound:** `AsteroidPairs.newtonianWeightedTidal_le` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**B.13 — Actual tidal operator in source-relative coordinates.** For vectors x,y with ‖x‖₂, ‖y‖₂ ≥ d, A.13 and B.4 identify the unit radial directions and actual first derivatives. Applying B.12 to every unit input and taking the induced operator norm gives

    ‖Dg₀(x) − Dg₀(y)‖ₒₚ ≤ (6μ/d⁴)‖x − y‖₂.

No condition is imposed on the segment joining x and y.

<!-- RESULT:R094 -->
- **R094 — Actual tidal operator in source-relative coordinates:** `AsteroidPairs.physicalNewtonianAcceleration_fderiv_sub_opNorm_le` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**B.14 — Arbitrary fixed source location.** Using A.20, for g(x) = g₀(x − z) and ‖x − z‖₂, ‖y − z‖₂ ≥ d,

    ‖Dg(x) − Dg(y)‖ₒₚ ≤ (6μ/d⁴)‖x − y‖₂.

This is the global upper-bound statement of B, with exactly the proposed endpoint-only hypotheses. Even a connecting segment through the source is permitted. The proof is algebraic; no differentiability or clearance on that segment is used.

<!-- RESULT:R095 -->
- **R095 — Arbitrary fixed source location:** `AsteroidPairs.physicalNewtonianAcceleration_translated_fderiv_sub_opNorm_le` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

#### 1.2.9.9. Universal optimality of the global tidal coefficient

Let μ > 0 and d > 0. Radial points alone suffice to disprove every proposed coefficient C < 6. The proof uses a lower bound for the radial divided difference and continuity, without requiring an operator-valued limit theorem.

**B.15 — Actual radial tidal action.** For a Euclidean unit vector n and R > 0,

    Dg₀(Rn)[n] = (2μ/R³)n.

<!-- RESULT:R096 -->
- **R096 — Actual radial tidal action:** `AsteroidPairs.physicalNewtonianAcceleration_fderiv_radial` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**B.16 — Radial operator lower bound.** For 0 < R ≤ S and μ ≥ 0,

    ‖Dg₀(Rn) − Dg₀(Sn)‖ₒₚ ≥ 2μ/R³ − 2μ/S³.

The norm of the difference applied to n is the nonnegative scalar on the right.

<!-- RESULT:R097 -->
- **R097 — Radial operator lower bound:** `AsteroidPairs.physicalNewtonianAcceleration_radial_fderiv_sub_opNorm_ge` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**B.17 — Radial scalar lower bound.** Under the same scalar hypotheses,

    2μ/R³ − 2μ/S³ ≥ (6μ/S⁴)(S − R).

After factoring S − R, each of the three positive denominator products is at most S⁴. Combined with B.3, this squeezes the divided difference to 6μ/R⁴ as S decreases to R.

<!-- RESULT:R098 -->
- **R098 — Radial scalar lower bound:** `AsteroidPairs.newtonianInverseCube_sub_ge_of_le` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**B.18 — Strict gap outside the boundary.** For any real C < 6, continuity of S ↦ 6μ/S⁴ at d gives an S > d with

    Cμ/d⁴ < 6μ/S⁴.

The argument selects a positive increment within a continuity neighborhood; it does not depend on floating-point approximations.

<!-- RESULT:R099 -->
- **R099 — Strict gap outside the boundary:** `AsteroidPairs.newtonianInverseFourth_exists_radius` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**B.19 — Universal optimality at any fixed source.** For every μ > 0, d > 0, C < 6 and fixed z, there are distinct points x,y at distances at least d from z such that

    (Cμ/d⁴)‖x − y‖₂ < ‖Dg(x) − Dg(y)‖ₒₚ.

Use x = z + dn and y = z + Sn, with S chosen by B.18. The separation is S − d > 0. B.16 and B.17 give the strict counterexample. Together B.14 and B.19 establish the least universal coefficient 6 for the stated endpoint-only domain. When μ = 0 the field is identically zero, so positive μ is required for the nontrivial optimality assertion.

<!-- RESULT:R100 -->
- **R100 — Universal optimality at any fixed source:** `AsteroidPairs.physicalNewtonianAcceleration_translated_fderiv_sub_opNorm_sharp` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

#### 1.2.9.10. Common displacement of two bodies

Here μ ≥ 0 is the gravitational parameter, d > 0 is clearance, a is a source-relative initial position, q is the pair separation, δ is the common displacement, t is the scalar segment parameter, and g₀ is the Newtonian field centered at zero. All norms are physical Euclidean norms.

**C.1 — Derivative of the actual force along an affine segment.** At each nonsingular point a + t q, the actual force along the line has derivative Dg₀(a + t q)[q].

<!-- RESULT:R101 -->
- **R101 — Derivative of the actual force along an affine segment:** `AsteroidPairs.physicalNewtonianAcceleration_segment_hasDerivAt` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**C.2 — Derivative of the shifted-segment force difference.** Differentiating the difference of the shifted and original force curves gives the difference of their actual tidal maps applied to q.

<!-- RESULT:R102 -->
- **R102 — Derivative of the shifted-segment force difference:** `AsteroidPairs.physicalNewtonianAcceleration_shiftedSegment_hasDerivAt` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**C.3 — Pointwise bound on the derivative of the two-curve difference.** When both corresponding points have Euclidean clearance d > 0, the global tensor bound implies a derivative norm at most (6μ/d⁴)‖q‖₂‖δ‖₂.

<!-- RESULT:R103 -->
- **R103 — Pointwise bound on the derivative of the two-curve difference:** `AsteroidPairs.physicalNewtonianAcceleration_shiftedSegment_derivative_le` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**C.4 — Common-displacement bound in source-relative coordinates.** Apply the scalar-parameter mean-value inequality on [0,1] to the difference of force curves. Both pair segments have clearance d; the joining displacement segments need not have clearance. The norm of the differential-acceleration change is at most (6μ/d⁴)‖q‖₂‖δ‖₂.

<!-- RESULT:R104 -->
- **R104 — Common-displacement bound in source-relative coordinates:** `AsteroidPairs.physicalNewtonianAcceleration_commonDisplacement_le` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**C.5 — Common-displacement bound for an arbitrary fixed source.** Translate the source-relative bound to any fixed source z and body positions x₁,x₂. The two pair segments alone require clearance. The bound is (6μ/d⁴)‖x₂−x₁‖₂‖δ‖₂. Universal optimality is proved in C.8–C.9.

<!-- RESULT:R105 -->
- **R105 — Common-displacement bound for an arbitrary fixed source:** `AsteroidPairs.physicalNewtonianAcceleration_translated_commonDisplacement_le` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

#### 1.2.9.11. Universal optimality under common displacement

**C.6 — Actual radial acceleration.** For a unit vector n and radius R > 0, the actual source-relative acceleration at Rn is −(μ/R²)n. This follows directly from the radial field definition and the Euclidean norm.

<!-- RESULT:R106 -->
- **R106 — Actual radial acceleration:** `AsteroidPairs.physicalNewtonianAcceleration_radial` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**C.7 — Algebraic lower bound on the inverse-square second difference.** For μ ≥ 0, d > 0 and h > 0, the exact scalar difference μ/d² − 2μ/(d+h)² + μ/(d+2h)² is at least 6μh²/(d+2h)⁴. Factor out h², compare positive denominators and retain the nonnegative remainder. No limit theorem or numerical approximation is required.

<!-- RESULT:R107 -->
- **R107 — Algebraic lower bound on the inverse-square second difference:** `AsteroidPairs.newtonianInverseSquare_secondDifference_ge` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**C.8 — Universal optimality of the common-displacement coefficient.** For any fixed source z, μ > 0, d > 0 and real C < 6, choose a unit direction n and h > 0 with Cμ/d⁴ < 6μ/(d+2h)⁴, using continuity of the inverse fourth power. Set x₁ = z+dn, x₂ = z+(d+h)n and δ = hn. Both pair segments satisfy clearance d, and both separation and displacement have length h > 0. C.6–C.7 imply that the exact differential-acceleration change exceeds (Cμ/d⁴)‖x₂−x₁‖₂‖δ‖₂. Thus no smaller universal coefficient works.

<!-- RESULT:R108 -->
- **R108 — Universal optimality of the common-displacement coefficient:** `AsteroidPairs.physicalNewtonianAcceleration_translated_commonDisplacement_sharp` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**C.9 — Combined upper bound and universal optimality.** For every μ ≥ 0, d > 0 and fixed source z, combine the upper bound of C.5 for every admissible configuration with the counterexample of C.8 for every C < 6 when μ > 0. This single theorem was the independently compared and subsequently registered selection of that research cycle. The two pair-segment clearance assumptions are unchanged.

<!-- RESULT:R109 -->
- **R109 — Combined upper bound and universal optimality:** `AsteroidPairs.physicalNewtonianAcceleration_translated_commonDisplacement_optimal` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

### 1.2.10. Multiscale Newtonian force bounds and certified precision

The full [scientific detail chapter](multiscale-scientific-details.md#1210-multiscale-newtonian-force-bounds-and-certified-precision) explains the conditional force bridge, endpoint and local tidal estimates, triangle interpolation, exact recursive geometry, numerical experiments, interval operations and the unified contraction result. The following stable references index its established Lean theorems; no experimental observation or unproved geometric construction is assigned a formal theorem ID. The principal result is developed in [§1.1.3](../README.md#113-certified-multiscale-enclosure-of-newtonian-differential-acceleration-errors).

<!-- RESULT:R110 -->
- **R110 — Ordered inverse-square difference:** `AsteroidPairs.newtonianInverseSquare_sub_le_of_le` · [source](../AsteroidPairs/NewtonianEndpointBounds.lean).

<!-- RESULT:R111 -->
- **R111 — Absolute inverse-square difference:** `AsteroidPairs.newtonianInverseSquare_abs_sub_le` · [source](../AsteroidPairs/NewtonianEndpointBounds.lean).

<!-- RESULT:R112 -->
- **R112 — Inverse-square radial factor:** `AsteroidPairs.newtonianInverseSquare_le_radius_mul` · [source](../AsteroidPairs/NewtonianEndpointBounds.lean).

<!-- RESULT:R113 -->
- **R113 — Endpoint-only Euclidean acceleration stability:** `AsteroidPairs.physicalNewtonianAcceleration_endpoint_le` · [source](../AsteroidPairs/NewtonianEndpointBounds.lean).

<!-- RESULT:R114 -->
- **R114 — Weighted tidal map from local bounds:** `AsteroidPairs.physicalWeightedTidal_le_of_local_bounds` · [source](../AsteroidPairs/NewtonianLocalTidalBounds.lean).

<!-- RESULT:R115 -->
- **R115 — Local radial-angular tidal operator bound:** `AsteroidPairs.physicalNewtonianAcceleration_fderiv_sub_opNorm_le_of_local_bounds` · [source](../AsteroidPairs/NewtonianLocalTidalBounds.lean).

<!-- RESULT:R116 -->
- **R116 — Common-displacement bound from path operator norm:** `AsteroidPairs.physicalNewtonianAcceleration_commonDisplacement_le_of_path_opNorm` · [source](../AsteroidPairs/NewtonianLocalTidalBounds.lean).

<!-- RESULT:R117 -->
- **R117 — Triangle variance bound from vertex radius:** `AsteroidPairs.physicalTriangle_weighted_sq_le_of_radius` · [source](../AsteroidPairs/NewtonianLocalTidalBounds.lean).

<!-- RESULT:R118 -->
- **R118 — Single-field quadratic remainder:** `AsteroidPairs.physicalNewtonianAcceleration_taylor_remainder_le` · [source](../AsteroidPairs/NewtonianMultiscaleBounds.lean).

<!-- RESULT:R119 -->
- **R119 — Common-displacement residual remainder:** `AsteroidPairs.physicalCommonDisplacementResidual_taylor_le` · [source](../AsteroidPairs/NewtonianMultiscaleBounds.lean).

<!-- RESULT:R120 -->
- **R120 — Weighted squared triangle distance:** `AsteroidPairs.physicalTriangle_weighted_sq_le_of_center` · [source](../AsteroidPairs/NewtonianMultiscaleBounds.lean).

<!-- RESULT:R121 -->
- **R121 — Triangle norm interpolation bound:** `AsteroidPairs.physicalTriangle_norm_le_of_taylor` · [source](../AsteroidPairs/NewtonianMultiscaleBounds.lean).

<!-- RESULT:R122 -->
- **R122 — Equal-leg triangle circumradius:** `AsteroidPairs.physicalEqualLegTriangle_circumradius_sq` · [source](../AsteroidPairs/NewtonianMultiscaleBounds.lean).

<!-- RESULT:R123 -->
- **R123 — Short-diagonal rhombus circumradius:** `AsteroidPairs.physicalRhombusShortTriangle_circumradius_sq` · [source](../AsteroidPairs/NewtonianMultiscaleBounds.lean).

<!-- RESULT:R124 -->
- **R124 — Strict rhombus correction improvement:** `AsteroidPairs.physicalRhombus_radius_sq_lt_square` · [source](../AsteroidPairs/NewtonianMultiscaleBounds.lean).

<!-- RESULT:R125 -->
- **R125 — Continuous-domain triangle enclosure:** `AsteroidPairs.physicalCommonDisplacementResidual_sSup_bracket_of_triangles` · [source](../AsteroidPairs/NewtonianMultiscaleBounds.lean).

<!-- RESULT:R126 -->
- **R126 — Silver-ratio enclosure:** `AsteroidPairs.physicalCommonDisplacementResidual_sSup_bracket_silver` · [source](../AsteroidPairs/NewtonianMultiscaleBounds.lean).

<!-- RESULT:R127 -->
- **R127 — Octagonal per-level precision:** `AsteroidPairs.physicalCommonDisplacementResidual_octagonal_precision` · [source](../AsteroidPairs/NewtonianMultiscaleBounds.lean).

<!-- RESULT:R128 -->
- **R128 — Universal residual bound from R109:** `AsteroidPairs.physicalCommonDisplacementResidual_sSup_le_R109` · [source](../AsteroidPairs/NewtonianMultiscaleBounds.lean).

<!-- RESULT:R129 -->
- **R129 — Intersection and midpoint precision:** `AsteroidPairs.certifiedPrecision_intersect_and_midpoint` · [source](../AsteroidPairs/NewtonianMultiscaleBounds.lean).

<!-- RESULT:R130 -->
- **R130 — Octagonal width contraction:** `AsteroidPairs.octagonalPrecisionCorrection_succ` · [source](../AsteroidPairs/NewtonianMultiscaleBounds.lean).

<!-- RESULT:R131 -->
- **R131 — Octagonal arbitrary positive tolerance:** `AsteroidPairs.octagonalPrecisionCorrection_exists_lt` · [source](../AsteroidPairs/NewtonianMultiscaleBounds.lean).

<!-- RESULT:R132 -->
- **R132 — Finite-sample octagonal enclosure:** `AsteroidPairs.physicalCommonDisplacementResidual_octagonal_precision_finite` · [source](../AsteroidPairs/NewtonianMultiscaleBounds.lean).

<!-- RESULT:R133 -->
- **R133 — Existence of certified interval:** `AsteroidPairs.octagonalPrecision_exists_certified_interval` · [source](../AsteroidPairs/NewtonianMultiscaleBounds.lean).

<!-- RESULT:R134 -->
- **R134 — Eventual improvement over a strict bound:** `AsteroidPairs.octagonalPrecision_eventually_improves_bound` · [source](../AsteroidPairs/NewtonianMultiscaleBounds.lean).

<!-- RESULT:R135 -->
- **R135 — Angle-parametric self-similar precision:** `AsteroidPairs.physicalCommonDisplacementResidual_selfSimilar_cos_precision` · [source](../AsteroidPairs/NewtonianMultiscaleBounds.lean).

<!-- RESULT:R136 -->
- **R136 — Differential-acceleration per-level precision:** `AsteroidPairs.physicalDifferentialAcceleration_selfSimilar_precision` · [source](../AsteroidPairs/NewtonianMultiscaleBounds.lean).

<!-- RESULT:R137 -->
- **R137 — Unified multiscale enclosure and contraction:** `AsteroidPairs.physicalDifferentialAcceleration_selfSimilar_contraction` · [source](../AsteroidPairs/NewtonianMultiscaleBounds.lean).


### 1.2.11. Exact Newtonian acceleration image geometry and independent differential errors

The [four-statement principal result](../README.md#114-sharp-minimum-enclosing-balls-for-newtonian-acceleration-images-and-exact-collinear-differential-error-maxima) establishes the sharp geometry of a Newtonian acceleration image and its consequences for independent two-body positional uncertainty. The full [scientific detail chapter](newtonian-enclosing-balls-scientific-details.md#1211-exact-newtonian-acceleration-image-geometry-and-independent-differential-errors) explains the polynomial certificate, contact geometry, optimal enclosing ball, translated errors, compactness, exact equality cases, relative-width estimates, numerical illustration and scope limitations. The [seven explanatory figures](m007-explanatory-figures.md) distinguish the actual nonlinear image from its enclosing ball. All 39 theorem declarations in this block have recorded Lean compilation; the four selected statements have passed independent comparison together and are registered as [PALOMAR-2026-12-18-000170 (version 1)](https://palomar-registry.org/entry.html?id=PALOMAR-2026-12-18-000170&version=1) (see [§4.3.5](building-and-verification.md#435-sharp-enclosing-balls-and-exact-collinear-differential-error-maxima)). The index below includes every theorem declaration, not just those selected. Definitions and experiments are not assigned theorem IDs.

<!-- RESULT:R138 -->
- **R138 — Scalar polynomial certificate including strictness:** `AsteroidPairs.newtonianAccelerationBall_polynomial_bounds` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

<!-- RESULT:R139 -->
- **R139 — Non-strict polynomial certificate:** `AsteroidPairs.newtonianAccelerationBall_polynomial_le` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

<!-- RESULT:R140 -->
- **R140 — Whole-image enclosure and interior strictness:** `AsteroidPairs.physicalNewtonianAcceleration_enclosingBall_bounds` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

<!-- RESULT:R141 -->
- **R141 — Whole-image enclosure:** `AsteroidPairs.physicalNewtonianAcceleration_enclosingBall_le` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

<!-- RESULT:R142 -->
- **R142 — Radial direction at extremal radius:** `AsteroidPairs.physicalNewtonianAccelerationBall_radial_of_endpoint` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

<!-- RESULT:R143 -->
- **R143 — Exact antipodal radial accelerations:** `AsteroidPairs.physicalNewtonianAccelerationBall_radial_contacts` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

<!-- RESULT:R144 -->
- **R144 — Nonnegative enclosing radius:** `AsteroidPairs.newtonianAccelerationBallRadius_nonneg` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

<!-- RESULT:R145 -->
- **R145 — Exact characterization of contacts:** `AsteroidPairs.physicalNewtonianAccelerationBall_contact_iff` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

<!-- RESULT:R146 -->
- **R146 — Antipodal center penalty:** `AsteroidPairs.physicalAntipodalBall_center_penalty` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

<!-- RESULT:R147 -->
- **R147 — Minimal radius and unique center:** `AsteroidPairs.physicalNewtonianAccelerationBall_minimal` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

<!-- RESULT:R148 -->
- **R148 — Attained image diameter:** `AsteroidPairs.physicalNewtonianAccelerationBall_diameter` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

<!-- RESULT:R149 -->
- **R149 — Sign of the inward shift:** `AsteroidPairs.newtonianAccelerationErrorBallShift_sign` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

<!-- RESULT:R150 -->
- **R150 — Explicit translated center:** `AsteroidPairs.physicalNewtonianAccelerationBall_errorCenter` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

<!-- RESULT:R151 -->
- **R151 — Individual error enclosure:** `AsteroidPairs.physicalNewtonianAcceleration_errorBall_le` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

<!-- RESULT:R152 -->
- **R152 — Attainable radial error vectors:** `AsteroidPairs.physicalNewtonianAcceleration_errorBall_radial_contacts` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

<!-- RESULT:R153 -->
- **R153 — Pointwise differential upper bound:** `AsteroidPairs.physicalIndependentDifferentialAccelerationError_le` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

<!-- RESULT:R154 -->
- **R154 — Positive enclosing radius:** `AsteroidPairs.newtonianAccelerationBallRadius_pos` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

<!-- RESULT:R155 -->
- **R155 — Centered contact directions:** `AsteroidPairs.physicalNewtonianAcceleration_errorBall_contact_direction` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

<!-- RESULT:R156 -->
- **R156 — Equality in a positive scaled radial distance:** `AsteroidPairs.physicalPositiveRadial_sub_norm_eq_imp_neg` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

<!-- RESULT:R157 -->
- **R157 — Necessity of collinearity for equality:** `AsteroidPairs.physicalIndependentDifferentialAccelerationError_eq_imp_collinear` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

<!-- RESULT:R158 -->
- **R158 — Constructive collinear attainment:** `AsteroidPairs.physicalIndependentDifferentialAccelerationError_collinear_attains` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

<!-- RESULT:R159 -->
- **R159 — Exclusion of the source:** `AsteroidPairs.physicalNewtonianAccelerationBall_ne_zero` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

<!-- RESULT:R160 -->
- **R160 — Compact Euclidean closed ball:** `AsteroidPairs.physicalNewtonianAccelerationBall_isCompact` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

<!-- RESULT:R161 -->
- **R161 — Continuity away from the source:** `AsteroidPairs.physicalNewtonianAccelerationBall_continuousOn` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

<!-- RESULT:R162 -->
- **R162 — Abstract continuity of differential residual norm:** `AsteroidPairs.continuousOn_differentialResidual_norm` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

<!-- RESULT:R163 -->
- **R163 — Abstract compact-product maximum:** `AsteroidPairs.compact_differentialResidual_norm_exists_max` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

<!-- RESULT:R164 -->
- **R164 — Metric ball membership equivalence:** `AsteroidPairs.physicalNewtonianAccelerationBall_mem_iff` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

<!-- RESULT:R165 -->
- **R165 — Existence of the physical maximum:** `AsteroidPairs.physicalIndependentDifferentialAccelerationError_exists_max` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

<!-- RESULT:R166 -->
- **R166 — Attained maximum and exact collinear classification:** `AsteroidPairs.physicalIndependentDifferentialAccelerationError_max_classification` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

<!-- RESULT:R167 -->
- **R167 — Closed collinear upper expressions:** `AsteroidPairs.newtonianDifferentialErrorUpper_collinear_forms` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

<!-- RESULT:R168 -->
- **R168 — Exact shift-to-radius ratio:** `AsteroidPairs.newtonianAccelerationErrorBallShift_div_radius` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

<!-- RESULT:R169 -->
- **R169 — Shift strictly smaller than radius:** `AsteroidPairs.newtonianAccelerationErrorBallShift_lt_radius` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

<!-- RESULT:R170 -->
- **R170 — Weighted sum lower bound:** `AsteroidPairs.physicalWeightedRadial_sum_lower` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

<!-- RESULT:R171 -->
- **R171 — Difference of two radial shifts:** `AsteroidPairs.physicalRadialShift_sub_norm_le` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

<!-- RESULT:R172 -->
- **R172 — Four-contact lower chord bound:** `AsteroidPairs.radialContactLower_ge_aligned_mul_halfChord` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

<!-- RESULT:R173 -->
- **R173 — Four-contact values below a universal bound:** `AsteroidPairs.newtonianDifferentialErrorLower_le_of_forall` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

<!-- RESULT:R174 -->
- **R174 — Abstract relative-width algebra:** `AsteroidPairs.differentialEnclosure_relative_width_le` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

<!-- RESULT:R175 -->
- **R175 — Four-contact enclosure and relative precision:** `AsteroidPairs.physicalIndependentDifferentialAccelerationError_fourContact_enclosure` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

<!-- RESULT:R176 -->
- **R176 — Unified sharp single-image theorem:** `AsteroidPairs.physicalNewtonianAccelerationBall_sharp` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

[↑ Back to table of contents](../README.md#table-of-contents)
