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

The Euclidean estimate above requires certified segment clearance; the registered Cartesian estimate requires certified endpoint clearance in its own norm.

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

For the actual relative Newtonian/NG model, use the physical Euclidean notation of [§1.1.1](../README.md#111-newtonian-close-approach-exclusion-on-a-guarded-future-window): `q₀=q(t₀)`, `v₀=v(t₀)`, `t₀,t₁` are the initial/final epochs, `G` is the gravitational constant, `m₁,m₂` are the two masses, `R` is the encounter radius and `D` the closed certification-ball radius. All bounds below use consistent units. Put `T=t₁−t₀`, `V₀=‖v₀‖₂`, `H₀=‖q₀×v₀‖₂`, `E=A₀+LD`, `B=μ/ρ²+E`, and `K=(‖q₀‖₂+D)E`, where `μ=G(m₁+m₂)`. Here `T` is elapsed time, `V₀` initial speed, `H₀` initial specific angular-momentum magnitude, `E` the uniform external-acceleration budget, `B` the total-acceleration budget, and `K` the specific external-torque budget. A positive clearance `ρ` (a lower bound on distance from zero relative separation, not the R053 anchor tolerance) and `ρ+D≤‖q₀‖₂` certify the entire ball. The full external force is bounded by `A₀` at the fixed initial position at **every** time in the connecting interval, and has common Euclidean spatial Lipschitz coefficient `L` on the closed ball at every such time. Thus for any two positions `x,y` satisfying `‖x−q₀‖₂≤D` and `‖y−q₀‖₂≤D`, the full external acceleration field `F_ext(t,x)=Tidal(t,x)+NG₂(t)−NG₁(t)` obeys `‖F_ext(t,x)−F_ext(t,y)‖₂≤L‖x−y‖₂`. Here `Tidal` is differential external gravitational acceleration, `NG₁,NG₂` the selected time-only histories, `A₀` the uniform bound at the initial position and `L` a physical Euclidean spatial Lipschitz bound (inverse time squared). The first strict inequality

    (V₀+BT)T < D

proves containment by first exit. Before a possible first exit, the modeled relative acceleration q″ has norm at most B; the speed is at most V₀ + BT, and the displacement at most (V₀ + BT)T. The strict condition contradicts the displacement D needed at first exit. It therefore makes these acceleration and speed bounds valid throughout the interval. Writing h(t) = q(t) × v(t) for the specific relative angular momentum, its derivative is h′(t) = q(t) × q″(t). Central gravity is included in B but cancels exactly from the torque because it is parallel to q(t). Hence ‖h′(t)‖₂ ≤ K and ‖h(t)‖₂ ≥ H₀ − KT. An encounter would imply ‖h(t)‖₂ ≤ R(V₀ + BT) by the Euclidean cross-product inequality. The second strict inequality

    R(V₀+BT)+KT < H₀

excludes `‖q(t)‖₂≤R` for all times in the target subset `W⊆[t₀,t₁]`. No separate relative-speed predicate or a priori trajectory containment is required. The exact theorem still assumes an existing twice-differentiable-in-the-stated-sense solution (the Lean hypotheses `HasDerivAt q (v t) t` and `HasDerivAt v (a t) t`, meaning position and velocity have time derivatives `v(t)` and `a(t)`, respectively, with `a` the relative acceleration function) satisfying the totalized Cartesian ODE throughout the forward connecting interval, nonnegative gravitational constant and masses, and global continuity of its physical position function; the proved containment ensures the central field is used away from its singularity. The target need not be nonempty, and the force certificates are premises. Whole-window continuation, validated ephemerides, omitted physical effects, correlated observational uniformity, actual pair exclusions and a sharp Euclidean external coefficient remain unproved. A failed sufficient test is **Not Established**, not an event certificate. See the [main theorem description](../README.md#111-newtonian-close-approach-exclusion-on-a-guarded-future-window) for the full scientific scope.

**Formal reference:**

<!-- RESULT:R059 -->
- **R059 — Newtonian initial-state exclusion window with first-exit bootstrap and central torque cancellation:** `AsteroidPairs.RelativeModel.euclidean_excludes_close_of_newtonian_initial_certificate` · [source](../AsteroidPairs/NewtonianGuardedWindow.lean).

### 1.2.8. Mathematical conclusion and physical application

All 59 indexed results have recorded Lean compilation. Several have also passed individual independent statement comparisons; these historical checks and the currently selected result are distinct. See [Chapter 4](building-and-verification.md#43-palomar-and-independent-statement-verification) for the evidence and exact selection. Proof checking establishes conditional mathematical implications, not observational truth, mathematical novelty, human peer review, Palomar acceptance or a measured speed advantage. A physical application must justify the actual model, a solution on the whole connecting interval, nonempty target, source/NG force enclosures and the numerical strict margins. The [roadmap](research-roadmap.md#5-research-roadmap-and-open-questions) keeps outstanding work separate; [Chapter 2](work-in-progress.md#2-work-in-progress) is reserved for an explicitly designated research target and verified intermediate work.
