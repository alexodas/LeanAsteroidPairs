## 1.2. Scientific details and supporting lemmas

[↑ Back to table of contents](../README.md#table-of-contents)

This chapter preserves **established mathematical components and proof architecture** that are too detailed for the [Main Result](../README.md#11-newtonian-close-approach-exclusion-on-a-guarded-future-window). It is a permanent scientific explanation, not a diary of past Actions, a list of future objectives, or an observational certificate. The exact Lean source remains authoritative when an informal summary is abbreviated.

### 1.2.1. Newtonian relative dynamics and torque cancellation

The actual relative model separates mutual central gravity, the **differential external tidal field**, and two separately selected time-dependent non-gravitational (NG) acceleration histories, `ngFirst` and `ngSecond`. Its relative acceleration uses **`ngSecond t − ngFirst t`** in addition to the tidal term. These NG vectors depend on time alone in the present model. Thus they can change the total external acceleration and torque, while adding no spatial variation to the external Lipschitz constant. In [`AsteroidPairs/RelativeDynamics.lean`](../AsteroidPairs/RelativeDynamics.lean), the established `RelativeModel.acceleration_torque` identity expresses angular-momentum torque, while `central_gravity_torque_zero` proves that a force parallel to relative position contributes no torque.

This distinction is essential: mutual gravity remains in the **total acceleration** estimate, but contributes **nothing to the external torque budget**. For a **first nominal model** both selected histories may be set to zero on the whole connecting interval, `ngFirst = 0` and `ngSecond = 0`. The same theorem then applies with only the external tidal acceleration; the zero setting does **not** establish that the real physical NG accelerations vanish. The already-established [`ConfigurableNG.lean`](../AsteroidPairs/ConfigurableNG.lean) separately represents selected and omitted histories, but a rigorous bound on omitted NG effects remains an independent application requirement.

### 1.2.2. Physical Euclidean norms and angular momentum

The formal Cartesian coordinate type and physical Euclidean `L²` vectors are related explicitly by `toPhysicalVec3` in [`AsteroidPairs/EuclideanGeometry.lean`](../AsteroidPairs/EuclideanGeometry.lean). This module also contains `physicalCross_norm_le`, Euclidean variation estimates and `RelativeModel.euclidean_excludes_close_slow`, an **earlier conditional close-and-slow exclusion criterion**.

The principal guarded-window result is different: its final exclusion has **no velocity-threshold predicate**. These Euclidean geometric lemmas illuminate the conservation and torque mechanism; the earlier close-and-slow statement is not interchangeable with the selected distance-only theorem.

### 1.2.3. First contact and certified tube containment

[`AsteroidPairs/GuardedFirstExit.lean`](../AsteroidPairs/GuardedFirstExit.lean) contains `first_contact_of_continuous` and `euclidean_tube_invariant_of_guarded_acceleration`. Their purpose is to turn a **conditional** acceleration bound valid while the solution remains inside a ball into a rigorous statement that it **cannot first exit** that ball, provided the initial-velocity/acceleration displacement budget is strictly smaller than its radius.

This bootstrap is why the main theorem does **not** assume from the outset that the complete orbit is inside the certified ball. It nevertheless assumes a continuous/differentiable solution over the full connecting interval; the first-exit argument does not construct that solution.

### 1.2.4. From fixed-anchor force bounds to an exclusion criterion

[`AsteroidPairs/CertifiedInitialWindow.lean`](../AsteroidPairs/CertifiedInitialWindow.lean) proves `euclidean_excludes_close_of_initial_force_certificate`, an abstract Euclidean criterion for a time-dependent modeled force `F`. It uses a force cap **at the fixed initial position** and a uniform Lipschitz certificate on the whole closed ball, not a force estimate at only the initial time.

[`AsteroidPairs/CartesianRegularity.lean`](../AsteroidPairs/CartesianRegularity.lean) identifies the Cartesian Newtonian field with the physical central-force formula away from zero separation. [`AsteroidPairs/NewtonianGuardedWindow.lean`](../AsteroidPairs/NewtonianGuardedWindow.lean) specializes the abstract argument to the **actual relative Newtonian model**. It combines geometric clearance, total acceleration and external-only torque bounds into two strict quantitative inequalities.

With `T=t₁−t₀`, `V₀=‖v₀‖₂`, `H₀=‖q₀×v₀‖₂`, `E=A₀+LD`, `B=μ/ρ²+E`, and `K=(‖q₀‖₂+D)E`, these are

    (V₀+BT)T < D
    R(V₀+BT)+KT < H₀.

Under its complete Lean hypotheses, the theorem concludes `‖q(t)‖₂>R` for every time in the specified target subset of `[t₀,t₁]`. The exact statement, including the derivative, model, ball and time-domain hypotheses, is in the linked Lean declaration. A target subset is **not assumed nonempty**.

### 1.2.5. Further established infrastructure, with distinct scopes

The following results are useful mathematical background for eventual **physical instantiation**. They are **not automatically discharged premises** of the selected theorem and should not be confused with a completed observational application.

| Established component | Lean reference | Scope and essential limitation |
| --- | --- | --- |
| Configurable modeled and omitted non-gravitational forces | [`omitted_relative_and_torque_bounds`](../AsteroidPairs/ConfigurableNG.lean) | Converts **assumed** omitted-force envelopes into relative-acceleration and torque bounds; does not measure omitted forces |
| Jointly correlated scenario semantics | [`universal_on_joint_iff`](../AsteroidPairs/CorrelatedAdmissibility.lean) | Preserves coupled physical parameters/initial states; does not turn a statistical covariance region into a guaranteed enclosure |
| Anchored source-field Lipschitz transfer | [`uniform_force_lipschitz_of_certified_unit_anchors`](../AsteroidPairs/CertifiedSourceLipschitz.lean) | Uses a **supplied** unit-field Lipschitz certificate on its stated domain; its Cartesian norm must not be silently substituted for the physical Euclidean external `L` |
| Local selected-model solutions | [`exists_selected_local_motion_per_scenario`](../AsteroidPairs/ScenarioLocalMotion.lean) | Gives a local trajectory **per admitted scenario** under regularity assumptions, not a single existence interval covering a prescribed future window or all scenarios uniformly |

### 1.2.6. Mathematical conclusion versus physical application

A Lean proof verifies an implication **conditional on the stated model, force certificates and full-interval trajectory existence**. Neither its auxiliary lemmas nor the independent Comparator construct the required astronomical ephemeris bounds, certify measured orbital covariance, establish a real-pair exclusion, or prove that analytic evaluation is faster than validated numerical integration.

A failed sufficient inequality establishes **nothing about the existence of an encounter**. Numerical or observational applications must first justify every physical premise and any interval arithmetic used to check the strict inequalities. The [roadmap](research-roadmap.md#5-research-roadmap-and-open-questions) keeps these future obligations separate; [Work in progress](work-in-progress.md#2-work-in-progress) remains empty until the project lead designates a new target.
