## 2. Work in progress

[↑ Back to table of contents](../README.md#table-of-contents)

### 2.1. Current research target

**Designated target — Adaptive multiscale Newtonian close-encounter exclusion via self-similar geometric coverings (M006, integrating M002 and M003).**

**Designation and continuity.** On 10 December 2026 the project lead explicitly approved extending the previous direct conditional bridge to an algorithm-centered research target. The original M002 scope remains an open mathematical component of this programme; its full original formulation is preserved in [the previous WIP snapshot](https://github.com/alexodas/LeanAsteroidPairs/blob/e84338b60bd6e041215441b1d655034d727db246/docs/work-in-progress.md#21-current-research-target). All acquired declarations, intermediate comparisons and limitations remain in the scientific record. This change is neither consolidation into Chapter 1 nor designation of a new Palomar candidate.

**Scientific question.** Can a hierarchy of certified geometric coverings of correlated scenario sets, combined with rigorous Newtonian force and torque estimates and inexpensive sufficient exclusion tests, exclude whole regions of uncertainty while avoiding unnecessary trajectory propagations? Use the Ammann–Beenker square and 45-degree rhombus geometry as the first concrete self-similar test case, with inflation factor λ = 1 + √2. Neither aperiodicity nor superiority over alternative coverings is a required premise. Investigate when the additional geometry and interpolation pay for their cost.

**Conditional model.** Begin with the forward distance-only window of the existing guarded Newtonian theorem, fixed positive pair mass, fixed nonnegative external-source gravitational parameters and fixed actual initial relative state q₀, v₀. A scenario is a complete assignment of barycenter and source histories, other-force histories and any other admitted data; use a supplied nonempty parameter set U with a map to such scenarios that preserves joint dependencies. Assume an existing differentiable solution on the whole connecting interval for each scenario, or separately certify existence. In the first geometric experiment only a two-dimensional parameter of common source-relative barycentric displacement varies; the missing spatial component and other uncertainties are fixed or independently enclosed. A planar projected observational region alone is not a three-dimensional trajectory enclosure.

For each cell C of a finite certified covering of U, construct nonnegative time-uniform force anchor A₀(C), spatial Lipschitz L(C), and, where useful, a torque envelope K(C) on a fixed guarded relative-position domain. Use actual and reference pair-segment clearances for the sharp common-displacement bound, endpoint clearances for the Euclidean first-order field estimate, and explicitly cover all remaining forces. Preserve reference cancellation across sources before taking norms when justified. All bounds apply throughout the connecting interval, not merely at time samples. With T = t₁ − t₀, mutual parameter μ, positive mutual clearance ρ, ball radius D, initial speed V₀ and angular momentum H₀, define E = A₀ + LD, B = μ/ρ² + E and Q = ‖q₀‖₂ + D as in the original bridge. The original test requires (V₀ + BT)T < D and R(V₀ + BT) + QET < H₀ for nonnegative encounter radius R. Alternative torque and quadratic kinematic tests may be used only after their premises and sufficiency are established.

**Algorithm and intended theorem.** Start with a finite covering of U. Evaluate cheap admissible bounds first; accept a cell only if a verified sufficient exclusion test holds uniformly for all its admitted scenarios. Replace an inconclusive cell by a verified finite covering of its intersection with U, or retain it as unresolved if the budget is exhausted. Boundaries must remain covered, and inherited estimates may be reused only on subsets of the original validity domain. A certificate generator may use floating-point heuristics; the trusted checker must verify the geometry, all enclosure premises and strict margins. Return Exclusion Certificate Demonstrated only when the accepted cells cover U and every required existence and physical premise is justified. Otherwise return Not Established, not an encounter witness. The intended Lean theorem is soundness for an arbitrary finite verified cover and sound local exclusion predicates, instantiated by the Newtonian bounds and guarded-window result. The subsequent algorithm should produce checkable evidence for this theorem, rather than make the entire search engine trusted.

**Development and assessment.** Develop the direct force bridge, cell interpolation with established first and second derivative estimates, a small numerical prototype, and a certified covering/refinement interface in parallel. Investigate higher derivatives only when their tighter correlated bounds are quantitatively useful. Verify the actual Ammann–Beenker substitution geometry, including partial tiles or boundary coverage where required, before identifying it with nested cells. Compare with dyadic quadtrees, rotated boxes, directional/ellipsoidal enclosures, direct geometry and validated propagation on identical domains and accuracy targets. Count distinct force evaluations, reference-generation costs, cell visits, unresolved coverage, verification costs and wall time. Seek soundness first, then convergence of bound overestimates and conditional termination under a uniform positive margin, shrinking cells and uniformly consistent estimators. Do not equate termination of these sufficient tests with completeness for all safe trajectories. M001 whole-interval existence and M005 astronomical validation remain separate unresolved prerequisites for physical end-to-end applications; M004 remains independent.

**Status.** Designated research objective. The four endpoint-field declarations are Lean-compiled, and the analytical findings below are retained. The complete bridge, interpolation formalization, actual Ammann–Beenker covering, algorithm soundness and quantitative advantage remain open.

### 2.2. Intermediate results

#### 2.2.1. Analytical feasibility and comparison of force budgets

**Status.** The following are analytical deductions and a controlled mathematical benchmark, not newly Lean-verified declarations. The arithmetic signs in the benchmark have been checked with exact rational arithmetic. The original conditional bridge remains a component of the designated multiscale objective.

**Barycentric reconstruction.** At a fixed time, write b = c − z and b̄ = c̄ − z̄ for the actual and reference barycenter positions relative to one source. Let g(x) = −μₛx/‖x‖₂³ be the source-centered Newtonian field with gravitational parameter μₛ ≥ 0. For fixed mass fractions α, β ≥ 0 with α + β = 1, define the exact tide

    F(b,q) = g(b + βq) − g(b − αq).

At fixed q, both reconstructed body positions change by δ = b − b̄. Their separation is q, since α + β = 1. Thus the already proved common-displacement upper bound gives

    ‖F(b,q₀) − F(b̄,q₀)‖₂ ≤ (6μₛ/d⁴) ‖q₀‖₂ ε,

provided both pair segments at q₀ have clearance d > 0 and ‖δ‖₂ ≤ ε. The triangle inequality gives an anchor-force bound Ā + (6μₛ/d⁴)‖q₀‖₂ ε for any nonnegative bound Ā on the reference tide norm. Neither ε nor d is an uncertainty in relative separation.

**Endpoint-only first-order estimate.** A useful simpler comparison and a candidate first formal lemma follow from the same radial geometry used for the acquired tidal-tensor bound. For two source-relative positions x = r n and y = s m, let r = ‖x‖₂, s = ‖y‖₂, with r,s ≥ d > 0 and unit directions n,m. The exact squared acceleration difference is

    ‖g(x) − g(y)‖₂² =
        (μₛ/r² − μₛ/s²)² + (μₛ²/(r²s²)) ‖n − m‖₂².

Factoring the radial difference gives |μₛ/r² − μₛ/s²| ≤ (2μₛ/d³)|r − s|. Also μₛ²/(r²s²) ≤ (μₛ²/d⁶)rs. Comparing with the radial-angular identity for ‖x − y‖₂² yields

    ‖g(x) − g(y)‖₂ ≤ (2μₛ/d³) ‖x − y‖₂.

This argument needs only endpoint clearance, even when the joining segment is unsafe. The coefficient 2 is optimal for μₛ > 0 by the radial secant from d to d+h as h decreases to zero. This elementary estimate is not asserted to be new in the literature. The upper bound is now Lean-compiled in the new endpoint-field module described in §2.2.3; its sharpness argument here remains analytical. It can reuse [`physicalRadialDistance_sq` and `physicalNewtonianAcceleration_radial`](../AsteroidPairs/NewtonianSecondDerivative.lean).

Applied separately to the two affine body positions at q and q′, it gives

    ‖F(b,q) − F(b,q′)‖₂
        ≤ (2μₛ/d³)(α + β) ‖q − q′‖₂
        = (2μₛ/d³) ‖q − q′‖₂,

when the actual body endpoints at both relative positions have clearance d. The classical convex-ball mean-value argument in §2.1 gives the same coefficient. The endpoint argument relaxes its geometric premises but does not remove the two pair-segment hypotheses needed for the sharp common-displacement result. If the respective bounds hold for every time and every required relative position, finite summation gives the proposed A₀ and L in §2.1, with the remaining external-force budgets added separately. The bridge to the actual Cartesian relative model and its physical Euclidean norm still needs formalization.

**Comparison of the three anchor budgets.** For one source, write p = ‖q₀‖₂ > 0 and suppose μₛ > 0. With the same reference bound, displacement envelope and clearance, the common-displacement, independent-error and direct estimates are respectively

    A_corr = Ā + 6μₛpε/d⁴,
    A_ind  = Ā + 4μₛε/d³,
    A_dir  = 2μₛp/d³.

The direct estimate does not need a reference. The ratio of the two error terms, when ε > 0, is 3p/(2d), so A_corr < A_ind exactly when p/d < 2/3. The common-displacement estimate is strictly smaller than the direct estimate exactly when

    Ā/(2μₛp/d³) + 3ε/d < 1.

In particular, ε ≥ d/3 prevents a strict gain over the direct estimate. A small p/d alone is not sufficient. A minimum of individually justified bounds can be used source by source, with the same physical model and time domain. In a finite-source sum, other forces may dominate any improvement.

For a fixed L and guarded ball, write S = V₀ + BT for the speed budget, m_D = D − ST for the displacement margin (length units), and m_H = H₀ − RS − QET for the angular margin (length squared per time). Reducing A₀ by a nonnegative amount ΔA increases these margins by T²ΔA and (R+Q)TΔA, respectively. If either initial margin is already decisively positive or negative, the improvement may not change the outcome.

#### 2.2.2. A nonvacuous controlled comparison and a simpler competing test

Use consistent scaled length, mass and time units. Consider two equal positive masses with mutual gravitational parameter μ = 8, and a single prescribed Newtonian source with μₛ = 1000. Let e₁,e₂,e₃ be orthonormal coordinate vectors. Take q₀ = 2e₁ and initial relative velocity v₀ = 20e₂, so V₀ = 20 and H₀ = 40. Let the actual source-relative barycenter be b = 10e₃, and the reference b̄ = 10.1e₃, constant throughout the window. The common displacement bound is ε = 0.1. The source position is allowed to be a prescribed time history; its own dynamical equation is not imposed. The two NG histories and other forces are zero in this model.

Choose t₀ = 0, T = 0.01, target [0,T], D = 0.25, ρ = 1.75, d = 9.9 and R = 1.9915. The mutual geometric premise is ρ + D = ‖q₀‖₂ = 2. The two anchor pair segments have distance at least 10 and 10.1 from their respective source, respectively. The individual common-displacement segments are also safe. Each actual body at the anchor has distance √101 from the source; changing q within the closed ball changes its position by at most D/2 = 0.125. Since √101 − 0.125 > 9.9, the entire reconstructed body-position domain has clearance d. These checks are independent of trajectory containment.

The reference tide at q₀ is −(1000/(103.01)^(3/2))q₀, with constant norm 2000/(103.01)^(3/2) ≤ 1.913. The last inequality follows by squaring positive quantities, so Ā = 1.913 is a rational upper bound, not a rounded-down evaluation. Take the same L = 2000/9.9³ and use the three anchor budgets from §2.2.1.

| Anchor estimate | A₀ (approx.) | m_D (approx.) | m_H (approx.) | R059 inequalities |
| --- | ---: | ---: | ---: | --- |
| Common displacement | 2.037922 | 0.049483 | 0.009682 | Both strict |
| Independent errors | 2.325244 | 0.049455 | −0.002505 | Inconclusive |
| Direct tide | 4.122441 | 0.049275 | −0.078733 | Inconclusive |

All constants used to compute these margins are rational, and their signs were checked exactly. The decimals only display the values. The test is not vacuous solely because of an assumed impossible trajectory: on the plane spanned by e₁ and e₂ the modeled equation is

    q″ = −[8/‖q‖₂³ + 1000/(100 + ‖q‖₂²/4)^(3/2)]q.

It has a classical local solution for the specified nonzero initial separation by smooth ODE theory. The central force preserves angular momentum H₀ = 40 and the specific energy (speed squared divided by two plus potential)

    U(r) = −8/r − 4000/√(100 + r²/4),   r = ‖q‖₂ > 0.

The energy is bounded below by H₀²/(2r²) − 8/r − 400, which diverges as r decreases to zero. Thus a positive lower separation follows from the fixed finite energy. The potential is then bounded below, which bounds speed; finite-time positions stay bounded as well. Classical ODE continuation on this nonsingular domain gives existence throughout the connecting interval. One can reconstruct an actual barycenter c by integrating its common external acceleration −10000 e₃/(100+‖q‖₂²/4)^(3/2) twice and define the prescribed source history z = c − 10e₃. The equal-mass reconstructed positions then satisfy the individual mutual and external Newtonian force equations. This is a controlled existence argument, not a formal coupled existence theorem or an independent ephemeris.

**Negative comparison.** The simpler separation-versus-speed bound 2 − ST does not exclude R for any of the three estimates. However, the direct-tide budget already proves a stronger elementary test. With the guarded acceleration bound B and the initial velocity, the displacement from the unaccelerated line q₀ + tv₀ is at most B T² (the sharper B T²/2 also holds). Since q₀ and v₀ are perpendicular, the line has distance at least 2 from zero, and

    ‖q(t)‖₂ ≥ 2 − B T² > 1.9915

even using the direct-tide budget. Its conservative strict margin is approximately 0.007775, with exact positive sign. Therefore the example distinguishes the two force-bound baselines inside R059, but does not establish that the bridge is indispensable, superior to all simpler certificates, or faster. The reference history in this benchmark is constructed from the actual barycenter and is not an independently available astronomical enclosure.

**Formal dependencies and research implications.** The existing declarations [`physicalNewtonianAcceleration_commonDisplacement_le`](../AsteroidPairs/NewtonianSecondDerivative.lean) (R104, with R105/R109 for the translated and optimal statements), [`euclidean_excludes_close_of_newtonian_initial_certificate`](../AsteroidPairs/NewtonianGuardedWindow.lean) (R059, in namespace `AsteroidPairs.RelativeModel`), and [`euclidean_separation_lower_bound`](../AsteroidPairs/Noncollision.lean) support the intended bridge and comparison. No new declaration is yet claimed or independently compared. The first formal step, the endpoint-only Euclidean field upper bound, is now compiled (see §2.2.3). The barycentric anchor and Lipschitz composition still needs to be formalized without duplicating the established common-displacement proof. Keep the direct and kinematic bounds available as baselines, not as competing designated objectives.

**Further literature assessment.** [Harms (2019), Terrestrial gravity fluctuations](https://link.springer.com/article/10.1007/s41114-019-0022-2), §2.1.1, treats exact differential gravity and its first-order tidal approximation. [Rigorous computation of orbital conjunctions (2012)](https://www.sciencedirect.com/science/article/pii/S0273117712003213) uses Taylor models for rigorous conjunction range enclosures; [A high order method for orbital conjunctions analysis: Sensitivity to initial uncertainties](https://www.sciencedirect.com/science/article/pii/S0273117713007412) also investigates reuse of one integration for an uncertain initial-state family. [The 2018 differential-algebra importance sampling study](https://academic.oup.com/mnras/article/479/4/5474/5054063) addresses resonant-return impact probabilities, a different target from deterministic exclusion. These comparisons show why avoiding propagation of every candidate is not in itself a new contribution. The more specific question is whether the sharp finite common-displacement estimate improves a conditional, norm-consistent analytic filter at reasonable enclosure cost. The present analysis and accessible literature summaries do not establish priority, an algorithmic advantage or independent scientific assessment. Further specialist comparison and more discriminating examples remain necessary.

#### 2.2.3. Adaptive force and exclusion budgets

**Analytical development; not yet formally verified.** A tighter force bound is not necessarily a better exclusion test. The two stages should be separated: first construct admissible force and torque envelopes on the fixed spatial domain, then choose among sufficient dynamical tests. Each envelope and each test must independently justify its hypotheses.

**Retain vector cancellation across sources.** At the anchor q₀, let Fᵢ and F̄ᵢ be the actual and reference tides of source i. If the norm of the sum of reference tides is bounded uniformly in time by A_ref, then the triangle inequality and R104 give the total bound A_ref + Σᵢ 6μᵢ‖q₀‖₂εᵢ/dᵢ⁴, plus the justified other-force bound. A_ref can be strictly smaller than the sum of individual reference norm bounds, but no cancellation between unrelated errors is assumed. Take the minimum of this aggregate-reference estimate, the sum of sourcewise minimum admissible bounds, and any independently justified direct envelope. For sourcewise comparison, use individual clearances if they are available and do not require a reference if the direct bound already passes the test.

**Exact geometric torque.** For one source, at a fixed time let b be its relative barycenter position, q the relative separation, α, β ≥ 0 the fixed fractions with α + β = 1, and r₁ = ‖b − αq‖₂, r₂ = ‖b + βq‖₂. If r₁,r₂ ≥ d > 0, direct expansion of the exact tide gives

    F(b,q) = −μₛ[(β/r₂³ + α/r₁³)q + (1/r₂³ − 1/r₁³)b],
    q × F(b,q) = −μₛ(1/r₂³ − 1/r₁³)(q × b).

Here × is the Euclidean vector cross product. The term parallel to q contributes no torque, even though its magnitude contributes to the acceleration budget. Moreover

    r₂² − r₁² = 2⟨b,q⟩ + (β−α)‖q‖₂²,

where ⟨·,·⟩ denotes the Euclidean inner product. The scalar derivative of u ↦ u^(−3/2) for u ≥ d² has magnitude at most 3/(2d⁵). Hence

    ‖q × F(b,q)‖₂ ≤
        (3μₛ/(2d⁵)) |2⟨b,q⟩ + (β−α)‖q‖₂²| ‖q × b‖₂.

The expression has units of specific torque (length squared per time squared). Its bound can be much smaller than ‖q‖₂ times a force norm, for instance near equal source distances or nearly parallel b and q. With unequal masses, perpendicular b and q alone does not ensure zero torque. For equal masses and perpendicular b and q, the exact torque is zero. For a finite source list, sum justified torque envelopes and include other-force torques. Taking the minimum with Q E cannot weaken the existing angular test. Establish the geometric bounds on the full fixed domain and uniformly in time, not only along a nominal path. This identity is classical algebra, not a novelty claim. A new guarded-window corollary can use the existing [`euclidean_tube_invariant_of_guarded_acceleration`](../AsteroidPairs/GuardedFirstExit.lean) and [`euclidean_excludes_close_from_acceleration_and_torque`](../AsteroidPairs/AngularSpeedWindow.lean) with a separate torque envelope K in place of Q E, without changing R059.

**Second-order kinematic test.** Let q₀ and v₀ be the actual initial position and velocity in physical Euclidean coordinates, with V₀ = ‖v₀‖₂. Assume an existing differentiable solution as in R059 and a uniform acceleration bound B on the fixed ball of radius D, for times from t₀ to t₁. For elapsed time τ ≥ 0 before first contact with the ball boundary, the velocity difference has norm at most Bτ. The first-order Taylor remainder of position is therefore bounded by Bτ²/2. This follows by applying the scalar derivative comparison to each unit projection of the vector remainder (or integrating if acceleration regularity permits it). A sharper guard is V₀T + BT²/2 < D, where T = t₁ − t₀. By first contact, this implies containment. On the full interval,

    ‖q(t₀+τ)‖₂ ≥ ‖q₀+τv₀‖₂ − Bτ²/2.

For a nonempty target W, any certified lower bound ℓ on the norm of the unaccelerated line over W gives the sufficient condition ℓ − BT²/2 > R. The squared norm of the line is a quadratic; for an interval its minimum is at the clamped stationary time, or an endpoint, with the zero-velocity case treated separately. The bound can also be evaluated on smaller time subintervals. This is a separate conditional test, not a replacement for the designated R059 bridge. Unlike an angular test it need not assume nonzero initial angular momentum. A rigorous proof in Lean remains open.

**Quantitative comparison.** Retain the data and the three acceleration budgets of §2.2.2. On the whole guarded ball, |⟨b,q⟩| ≤ 10D = 2.5 and ‖q × b‖₂ ≤ 10Q = 22.5. Equal mass fractions give a uniform geometric torque bound K = 3·1000·5·22.5/(2·9.9⁵), approximately 1.774467. With the original encounter radius R = 1.9915, the direct-tide budget and this K give angular margin H₀ − R(V₀+BT) − KT ≈ 0.007872 > 0, whereas the direct-tide Q E bound failed. This additional negative comparison shows that preserving torque geometry can be as decisive as improving the acceleration budget.

Now change only the encounter radius to R = 1.999735. Because the initial position and velocity are perpendicular, the unaccelerated line has minimum norm 2 over the full interval. The sharper quadratic guard succeeds for all three budgets. The kinematic exclusion margin 2 − BT²/2 − R is positive only with the common-displacement bound:

| Anchor estimate | Kinematic margin (approx.) |
| --- | ---: |
| Common displacement | +0.000006726379 |
| Independent errors | −0.000007639702 |
| Direct tide | −0.000097499529 |

The signs in these comparisons were checked with exact rational arithmetic. The example uses an existing controlled Newtonian solution from §2.2.2, not an observed pair. It shows a strict gain within a second sufficient test as well as within R059, at different thresholds; it does not show dominance over a direction-specific force estimate, an energy test or a better optimized domain. The direct exact source geometry in this specially symmetric model can itself improve the force bound.

**A quantitative selection rule.** For fixed D, Q, T > 0, V₀, H₀, positive mutual clearance ρ, nonnegative R and mutual gravitational parameter μ, write C = μ/ρ² and B = C+E. Using the original R059 guard and torque envelope Q E, both inequalities hold precisely if the nonnegative external-force budget E is strictly below both thresholds

    E_guard = (D − V₀T)/T² − C,
    E_angle = (H₀ − R(V₀+CT))/((R+Q)T).

Here Q > 0 follows from the mutual-clearance premise. For the quadratic guard and kinematic test the analogous thresholds are

    E_quad = 2(D − V₀T)/T² − C,
    E_line = 2(ℓ − R)/T² − C.

All thresholds have acceleration units. If a relevant threshold is nonpositive, no nonnegative E can make that strict test pass at those fixed parameters. First try inexpensive direct force bounds and geometric clearance or line-distance tests. Escalate to a reference-based correlated bound when the direct budget fails but the threshold permits improvement and the reference and displacement enclosures are justified. For an angular test near its threshold, try an independently justified geometric torque budget K rather than forcing K = Q E. When neither route succeeds, improve the domain, use directional bounds, subdivide time with certified handoff or use validated propagation. These are sufficient-test decisions, not a complete decision procedure for encounter existence.

**Directional refinement (analytical candidate).** The difference of tidal Jacobians at the two reference endpoints is a linear map J acting on common displacement δ. If every point of the two individual displacement segments stays at least d > 0 from the source, the classical Taylor remainder and R078/R081 imply that the differential-force residual after subtracting Jδ has norm at most 6μₛ‖δ‖₂²/d⁴ (two remainders, each with half the second-derivative bound). For an ellipsoid δ = P u with ‖u‖₂ ≤ 1 and a supplied linear map P, one can bound the linear part by the Euclidean operator norm ‖JP‖, rather than ‖J‖ times a spherical displacement radius. This bound can be compared with R104; unlike R104 it requires safe displacement segments and can be worse when ε is not small relative to the pair separation. For a family of correlated source errors, combine the linear maps before taking norms when they share the same underlying uncertainty vector. Higher-order, direction-sensitive estimates are only worth formalizing if they produce a measurable improvement over the sharp isotropic estimate. No new uncertainty propagation or covariance validation is asserted.

**Formal progress.** The new source [NewtonianEndpointBounds.lean](../AsteroidPairs/NewtonianEndpointBounds.lean) implements the first endpoint-only estimate from §2.2.1 using the existing radial geometry: `newtonianInverseSquare_sub_le_of_le`, `newtonianInverseSquare_abs_sub_le`, `newtonianInverseSquare_le_radius_mul`, and `physicalNewtonianAcceleration_endpoint_le` in namespace `AsteroidPairs`. The latter proves the coefficient-2 Euclidean field inequality with safe endpoints, using the exact squared radial-angular distance and nonnegative scalar weights. All four declarations have compiled successfully in the full Lean build; see the verification record in Chapter 4. They are not individually Comparator-selected; the independent comparison concerns the existing selected R109 statement. Barycentric composition, finite-source sums, torque and quadratic-guard developments remain separate proof obligations.

#### 2.2.4. Cell interpolation, self-similarity and a first adaptive benchmark

**Status.** The following geometric estimates and prototype are analytical and reproducible computational developments, not newly Lean-verified declarations or a completed Ammann–Beenker certificate.

**Earlier analytical assessment of octagonal geometry.** In two dimensions, four unoriented unit directions at angles 0°, 45°, 90° and 135° provide an inexpensive outer approximation of a circular norm test: for every planar vector w, maxⱼ|⟨uⱼ,w⟩| ≤ ‖w‖₂ ≤ sec(π/8) maxⱼ|⟨uⱼ,w⟩|, with a sharp factor approximately 1.0824. A square stencil of two perpendicular axes instead has factor √2. This follows by choosing the nearest axis, at angle at most π/8. For a supplied uncertainty set, directional projection bounds can be combined with this inequality after applying a linear tidal sensitivity map; a separate bound is required for the out-of-plane component. A rotated rectangular frame or exact ellipsoidal operator bound may be cheaper or better. The eight-direction result is independent of quasiperiodicity and does not by itself justify an Ammann–Beenker tiling.

For a covering of a compact planar uncertainty set by closed square and 45° rhombic cells of side h, their center-to-vertex radii are h/√2 and h cos(π/8), respectively. A cell of center a and covering radius r gives the explicit bound max(0, ‖a−z‖₂−r) on its distance from a fixed point z. For two covered positions with cell centers a,b and radii r₁,r₂, the guaranteed lower distance is max(0, ‖a−b‖₂−r₁−r₂). These formulas handle adjacent cells and shared boundaries without asserting a positive distance from symbolic addresses. In an inflation/deflation construction with scale λ = 1+√2, the cell diameter bound shrinks as λ^(−k) with refinement level k. A certified covering or actual nested refinement relation must still be constructed; an inflation rule by itself is not a proof of coverage. At equal side length the rhombus has larger covering radius than a square, so the isotropic radius alone gives no advantage.

Newtonian homogeneity provides a possible reusable dimensionless library: scaling all source-relative lengths by a positive factor s scales acceleration as s^(−2), its first derivative as s^(−3) and its second derivative as s^(−4) at fixed gravitational parameter. The scale choice need not be the silver ratio. A reference cell can therefore carry certified dimensionless geometric bounds reused at other scales and orientations, provided translations relative to sources, mass factors, coordinate changes and actual enclosure coverage are handled explicitly. A rigorous finite covering could refine only cells whose sufficient-test margin is inconclusive, using the same joint scenario variables for common and relative errors. In a bounded two-dimensional region, uniform resolution h generally requires order h^(−2) cells; changing the inflation factor changes level count, not that area scaling. Compare equal accuracy and computational cost against quadtrees, rotated rectangular boxes, zonotopes and ellipsoids. A two-dimensional B-plane covering does not certify three-dimensional motion unless the missing coordinate and projection validity are controlled.

Relevant background: [Jagannathan and Duneau, Properties of the Ammann–Beenker tiling and its square approximants](https://arxiv.org/abs/2308.07701) for cut-and-project geometry and silver-mean inflation; [Reachability analysis of linear systems using support functions](https://www.sciencedirect.com/science/article/abs/pii/S1751570X09000387) and [Comparison of recent advances in set-membership techniques](https://www.sciencedirect.com/science/article/pii/S0947358024002218) for established uncertainty representations and alternatives. The elementary directional and cell-radius bounds motivate a controlled comparison, not a claim of novelty or superiority. This preliminary assessment preceded the approved designation in §2.1.

**A common interpolation bound for both prototiles.** Let C be a closed parallelogram of the form a + se + tf, where s,t ∈ [0,1] and e,f are linearly independent vectors of length h in physical Euclidean space. This includes a square and a rhombus with angle 45 degrees. Let v₀₀ = a, v₁₀ = a+e, v₀₁ = a+f, v₁₁ = a+e+f. At b = a+se+tf, use the four nonnegative weights w₀₀ = (1−s)(1−t), w₁₀ = s(1−t), w₀₁ = (1−s)t and w₁₁ = st. They sum to one and their weighted vertex mean equals b. Expanding the squared distances gives the exact identity

    Σⱼ wⱼ ‖vⱼ−b‖₂² = h²[s(1−s)+t(1−t)] ≤ h²/2.

The cross term vanishes by the product weights, not by orthogonality. For a twice continuously differentiable vector-valued map G on a neighborhood of C with second derivative operator norm bounded by M on C, Taylor's theorem on each segment from b to vⱼ gives a remainder of norm at most M‖vⱼ−b‖₂²/2. Weighted summation cancels the first-order term. Consequently

    ‖G(b) − Σⱼ wⱼ G(vⱼ)‖₂ ≤ Mh²/4,
    sup_{b∈C} ‖G(b)‖₂ ≤ maxⱼ ‖G(vⱼ)‖₂ + Mh²/4.

For G(b) = F(b,q₀), with fixed mass fractions and separation, if both reconstructed body positions have clearance d > 0 throughout C, the established second-derivative bound for the Newtonian field implies M ≤ 12μₛ/d⁴. Here μₛ is the fixed source parameter. This gives a uniform anchor bound

    maxⱼ ‖F(vⱼ,q₀)‖₂ + 3μₛh²/d⁴.

The correction has acceleration units and does not require the pair segment to be safe, only the two body-position images of C. By contrast the center-based R104 estimate requires safe pair segments throughout the cell. For fixed clearance, halving h divides the interpolation correction by four; reducing h by the Ammann–Beenker factor λ = 1+√2 divides it by λ². This describes the remainder, not necessarily total envelope overestimation, number of cells or runtime. The same argument applies to a combined vector-valued tide from several sources with justified summed Hessian bounds. The interpolated vector hull can also support separate projections or torque bounds. The geometric identity and interpolation proof are analytical deductions, pending Lean formalization.

**Candidate third derivative refinement.** For g(x) = −μₛx/‖x‖₂³ at x ≠ 0, write r = ‖x‖₂, n = x/r and a = ⟨n,u⟩ for a unit vector u. Direct differentiation gives

    D³g(x)[u,u,u] = (μₛ/r⁵)[(9−45a²)u + (105a³−45a)n].

The squared dimensionless norm equals P(z) = 81+405z−1485z²+1575z³, where z = a² ∈ [0,1]. Since 576−P(z) = (1−z)(1575z²+90z+495), the diagonal norm is at most 24, attained radially. The classical Banach diagonal-norm theorem for symmetric scalar multilinear forms on Hilbert space, applied to each unit scalar projection of the vector-valued derivative, gives the analytical candidate exact operator norm 24μₛ/r⁵. See [Carando and Rodríguez, Symmetric multilinear forms on Hilbert spaces](https://arxiv.org/abs/1810.09373). Neither this derivative identity nor its norm theorem has been formalized in this project. With clearance d on every pair segment in C, the mean-value estimate for the difference of the two second derivatives would then give M ≤ 24μₛ‖q₀‖₂/d⁵, and the interpolation correction becomes 6μₛ‖q₀‖₂h²/d⁵. It is smaller than the preceding correction exactly when ‖q₀‖₂ < d/2 for positive μₛ and h. This is a candidate refinement, not used in the benchmark below. No mathematical priority is asserted.

**First reproducible adaptive experiment.** The standalone standard-library Python program [multiscale_force_benchmark.py](../experiments/multiscale_force_benchmark.py) uses rational arithmetic and integer-square-root lower bounds to enclose force magnitudes. Use equal masses, μₛ = 1000, q₀ = (0,0,2), barycenter b in the xy plane, cell center (10,0,0), and side h = 1/4. The square has edge directions (1,0,0),(0,1,0); the rhombus has (1,0,0),(1/√2,1/√2,0). The exact tide magnitude is 2000/(‖b‖₂²+1)^(3/2). Both root cells and the guarded relative-position ball with D = 1/4 satisfy a common clearance d = 193/20, by the lower bound on the x coordinate minus D/2. Fix the anchor threshold 52/25. For the conditional R059 interpretation use T = 1/100, V₀ = 20, H₀ = 40, ρ = 7/4, μ = 8, Q = 9/4, and L = 2μₛ/d³. Choose R = (H₀−QET)/(V₀+BT) at E = 52/25 + LD, giving R ≈ 1.991806904. The original guard is strict at that threshold. Therefore any strictly smaller admissible anchor satisfies both R059 inequalities, conditional on the other original hypotheses, including trajectory existence and the constant b history.

Compare center evaluation plus the correlated Lipschitz correction with four-vertex interpolation using the established second derivative bound, and a special direct geometric bound that uses the minimum x coordinate and ignores the nonnegative y². Each inconclusive cell is replaced by four closed half-side parallelograms in its affine coordinates; stop at depth five. Children cover their parent exactly. Cache identical sample coordinates and retain the minimum of the parent and child upper bounds. The arithmetic comparison uses strict inequalities; accepted area is the sum of disjoint-interior leaf areas divided by the root area, not a probability.

| Root shape | Method | Cells visited | Distinct point-force evaluations | Accepted leaves | Unresolved leaves | Accepted area fraction |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| Square | Center | 29 | 29 | 22 | 0 | 1 |
| Square | Vertices | 1 | 4 | 1 | 0 | 1 |
| Square | Direct geometry | 1 | 0 | 1 | 0 | 1 |
| Rhombus | Center | 113 | 113 | 58 | 27 | 997/1024 |
| Rhombus | Vertices | 49 | 56 | 19 | 18 | 503/512 |
| Rhombus | Direct geometry | 49 | 0 | 19 | 18 | 503/512 |

These are reproduced exact-rational decisions, conditional on the analytical bounds, not machine-checked proof objects or complete physical certificates. The geometric baseline computes one bound per visited cell and does not evaluate the force at sample points; zero point evaluations does not mean zero work. Vertex interpolation reduces visits and point evaluations on both shapes, while the center test accepts a slightly larger fraction of the rhombus at this finite depth. In this symmetric model direct geometry is at least as decisive as interpolation with fewer point evaluations. The root domains differ; no comparison of the two shapes as coverings of the same region is implied. The refinement is dyadic within each prototile, NOT actual silver-ratio Ammann–Beenker substitution. Thus this experiment motivates testing the algorithm components, not any superiority of the aperiodic tiling. The next comparison needs the same scenario domain for a verified Ammann–Beenker covering and competing grids, a nonsymmetric force model and comparable enclosure cost.

**Abstract soundness and limitations.** If the union of an initial finite family of cells covers U, and replacing any cell preserves coverage of its intersection with U, induction on the finite replacement history proves that accepted plus unresolved cells cover U. If each accepted cell has a sound uniform exclusion predicate and no unresolved portion of U remains, universal exclusion follows. This argument requires no particular tiling and admits overlapping closed cells. It is a useful prospective Lean interface; its formalization and any conditional termination theorem remain open. A uniform positive margin for the chosen test and uniformly convergent local enclosures, together with shrinking diameters and a fair finite-branching refinement, can justify termination on a compact domain, but no such conditions have yet been established for the physical scenario family. Time-varying input enclosures, uncertainty in q₀ and v₀, and solution existence require separate treatment. For actual Ammann–Beenker geometry consult the [Tilings Encyclopedia substitution rules](https://tilings.math.uni-bielefeld.de/substitution/ammann-beenker/) and the [square-approximants study](https://doi.org/10.1002/ijch.202300119); in particular, verify any split-tile and boundary handling rather than treating an inflation picture as a proof of nested coverage.

#### 2.2.5. Local radial-angular bounds and a silver-ratio dissection

**Status and motivation.** R109 is universally sharp; its coefficient must not be reduced under the same hypotheses. The aim here is to avoid unnecessary conservatism by retaining additional geometry. The analytical and exact-arithmetic developments below compare upper bounds on the same common-displacement force residual, not different physical observables. The four local-geometry declarations have compiled successfully; see Chapter 4. No new principal result, independent comparison, or astronomical exclusion is asserted.

**Local radial-angular sensitivity.** For the field g(x) = −μₛx/‖x‖₂³ with source parameter μₛ ≥ 0, let x,y be two nonzero source-relative positions. Set r₁ = ‖x‖₂, r₂ = ‖y‖₂, unit vectors n = x/r₁, m = y/r₂, coefficients a = μₛ/r₁³ and b = μₛ/r₂³, and θ the angle between n and m. The existing radial derivative identity writes Dg(x) as a(3nnᵀ−I), where I is the identity operator. Reusing the already proved weighted-reflection geometry, for any unit vector w the squared norm of the weighted reflection difference is at most (a−b)² + 4ab(1−⟨n,m⟩²). The exact decomposition of the tidal difference into 3/2 times that reflection difference and (a−b)/2 times the identity therefore gives

    ‖Dg(x) − Dg(y)‖ ≤ (|a−b| + 3√((a−b)² + 4ab sin²θ))/2.

The norm here is the induced Euclidean operator norm. The bound preserves the two distinct radial coefficients and angular information before any universal clearance estimate is made. It is an upper bound derived from the existing geometry; no separate optimality theorem is claimed here.

For fixed pair separation q, mass fractions α,β ≥ 0 with α+β=1 and barycenter b_c relative to a source, set x = b_c−αq, y = b_c+βq, p = ‖q‖₂ and F(b_c,q) = g(y)−g(x). Let C be a convex closed cell on which both reconstructed body positions have clearance d>0. Choose W ≥ sup_{b_c∈C}|2⟨b_c,q⟩+(β−α)p²| and X ≥ sup_{b_c∈C}‖b_c×q‖₂. Here × denotes the vector cross product. The identities

    r₂²−r₁² = 2⟨b_c,q⟩+(β−α)p²,
    r₁r₂ sin θ = ‖b_c×q‖₂

and the derivative bound 3/(2d⁵) for u ↦ u^(−3/2), u ≥ d², give |a−b| ≤ A = 3μₛW/(2d⁵) and 4ab sin²θ ≤ Z = 4μₛ²X²/d¹⁰. Thus a uniform local Lipschitz bound for the tide as a function of barycenter is

    K_C = (A + 3√(A²+Z))/2.

The units of K_C are inverse time squared. For b₀,b_c∈C, the segment connecting them stays in C, so the mean-value bound gives ‖F(b_c,q)−F(b₀,q)‖₂ ≤ K_C‖b_c−b₀‖₂. Both W and X can be bounded using only the cell vertices when C is a convex polygon: the absolute affine expression and norm of a linear map are convex. Clearance must be proved on the entire cell, not merely at its vertices. The same construction gives a path-specific estimate even when the pair segment itself is unsafe, provided the two individual displacement paths are safe. When the original R109 hypotheses also hold, take the minimum with 6μₛp/d⁴ times the displacement bound. The two routes have different geometric premises.

For small transverse pairs with nearly equal source distances, the radial term is small while the angular term is of order 3μₛp/d⁴ rather than 6μₛp/d⁴. For radial pairs this gain need not occur. A complementary direction-sensitive alternative at the cell center b₀ follows from J = D_b F(b₀,q): if the cell covering radius about b₀ is r_C, the ordinary second-derivative estimate yields

    sup_{b_c∈C} ‖F(b_c,q)−F(b₀,q)‖₂
        ≤ max_j ‖J(v_j−b₀)‖₂ + 6μₛr_C²/d⁴,

where v_j are the vertices. Convexity of the norm of the linear map and Taylor's remainder give this bound. This uses the established field Hessian estimate, not the candidate third derivative. It keeps directional information in the linear part, and can be evaluated together with the local radial-angular and interpolation bounds.

**Triangular interpolation and the short rhombus diagonal.** Let G be twice continuously differentiable on a neighborhood of a convex triangle with vertices v_j (j=1,2,3), and let M bound its second derivative norm throughout the triangle. For barycentric weights w_j ≥ 0, Σ_j w_j = 1 and b_c = Σ_j w_j v_j, and for any center c, the variance identity is

    Σ_j w_j ‖v_j−b_c‖₂² = Σ_j w_j ‖v_j−c‖₂² − ‖b_c−c‖₂².

If the three vertices have common circumradius r about c, the right side is at most r². The same Taylor argument as §2.2.4 gives ‖G(b_c)−Σ_j w_j G(v_j)‖₂ ≤ Mr²/2. For a square of side h split into two right isosceles triangles, r² = h²/2, reproducing Mh²/4. For a 45-degree rhombus of side h split along its short diagonal, the two triangles have equal sides h, included angle 45 degrees and circumradius r = h/(2 cos(π/8)). Thus r² = h²/(2+√2), giving the improved residual

    Mh²/[2(2+√2)].

Its ratio to the bilinear residual Mh²/4 is 2/(2+√2) = 2−√2, approximately 0.585786: the correction is smaller by approximately 41.42 percent with the same four sampled vertices. This comparison concerns the correction, not the entire upper bound. The improvement is lost if one uses the long diagonal. Half-square triangles occurring at substitution boundaries also have a valid bound with the same side convention. For G(b_c) = F(b_c,q)−F(b₀,q), M ≤ 12μₛ/d⁴ from the established second derivative theorem. The triangle bound therefore has correction 6μₛh²/[(2+√2)d⁴] for the rhombus; if the higher-order correlated bound from §2.2.4 is subsequently established, replace M accordingly. Under a scale reduction by 1/λ, λ=1+√2, a fixed-shape correction shrinks by λ^(−2) at fixed M. The actual residual still contains its sampled vertex contribution.

**Exact-rational nonsymmetric comparison.** The reproducible [local_tidal_bounds.py](../experiments/local_tidal_bounds.py) uses closed rational intervals and integer-square-root bounds (scale 10²⁰). Set μₛ=1000, α=1/3, β=2/3, q=(2,0,0), and reference barycenter b₀=(1,10,2). The planar square has edge directions (1,0,0),(0,1,0); the 45-degree rhombus has (1,0,0),(1/√2,1/√2,0). Both are centered at b₀. At level k use side h=λ^(−k); these are nested centered test cells, not by themselves a tiling cover. On each cell all pair segments have a common clearance at least d=√(y_min²+4), where y_min is the minimum second Cartesian coordinate, positive on the cell. The implementation uses a rational lower bound on d and upper bounds on all other relevant quantities. The radius r_C is bounded from the four vertex displacements. The R109 column is 6μₛp r_C/d⁴; the other columns bound exactly the same residual sup_{b_c∈C} ‖F(b_c,q)−F(b₀,q)‖₂. The following values are rounded for display only:

| Shape | k | R109 | Local radial-angular | Directional Taylor | Bilinear | Triangular |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Square | 0 | 0.955220272 | 0.588070338 | 0.730081613 | 0.768301889 | 0.768301889 |
| Square | 1 | 0.352170521 | 0.201277182 | 0.214095114 | 0.220521221 | 0.220521221 |
| Square | 2 | 0.139134450 | 0.077104769 | 0.075758295 | 0.076850841 | 0.076850841 |
| Square | 3 | 0.056522026 | 0.030925202 | 0.029304372 | 0.029491096 | 0.029491096 |
| Rhombus | 0 | 1.176983353 | 0.725002364 | 1.002420456 | 0.824868478 | 0.692945849 |
| Rhombus | 1 | 0.449348100 | 0.256755736 | 0.275989170 | 0.248507966 | 0.227645953 |
| Rhombus | 2 | 0.180027755 | 0.099746951 | 0.092973114 | 0.088452460 | 0.084990381 |
| Rhombus | 3 | 0.073553735 | 0.040239795 | 0.035015284 | 0.034252996 | 0.033667092 |

Every strict comparison of the local radial-angular bound with R109 and of the two interpolation corrections was checked with rational arithmetic, conditional on the analytical formulas. The preferred method changes with geometry and scale. The smallest displayed upper bound is not asserted to be the exact maximum. Comparing the square and rhombus columns directly would compare different domains. There is no trajectory or ephemeris in this force-only benchmark.

**A verified finite silver-ratio dissection on the same domain.** The local square substitution geometry is described in the literature (see [Tilings Encyclopedia](https://tilings.math.uni-bielefeld.de/substitution/ammann-beenker/) and [Strip method to construct a two-dimensional quasilattice with eight-fold symmetry](https://doi.org/10.1088/1674-1056/ad51f2)). We construct a finite geometric version with split boundary squares, not a fully decorated matching-rule tiling. In coordinates where a child side is one, set L=1+√2 and u=√2/2. The inflated parent is [0,L]². Take the triangle with vertices (0,0),(2u,0),(u,u), the rhombus with vertices (2u,0),(L,0),(L−u,u),(u,u), and their three quarter-turn images about the parent center. The remaining central square is [u,u+1]². Scale coordinates by 1/L to obtain one square, four 45-degree rhombi and four half-square triangles within the unit parent. The code checks side and diagonal lengths, convexity, containment, separating axes for pairwise disjoint interiors, and exact area sum in the ordered quadratic field ℚ(√2). Since the finite union is closed and contained in the parent and has its full area, any omitted point would have a neighborhood intersecting the parent in positive area; hence the entire parent, including boundaries, is covered. This is an exact-arithmetic geometric check with an analytical coverage argument, not yet a Lean-checked tiling theorem. No global decorations, matching rules, rhombus substitution or recursive half-triangle substitution are assumed.

Use the same unit square uncertainty region and the same fixed reference b₀ as in the nonsymmetric experiment above. Compare a single cell, one dyadic split, this silver-ratio split, and two dyadic splits. Use the same triangular interpolation method, local clearance of each cell, and cache distinct vertex coordinates. Count only distinct vertex force evaluations (the one common reference evaluation is additional in every row). The whole-domain upper bound is the maximum of the cell upper bounds, always for the residual relative to the original b₀:

| Cover | Cells | Vertex evaluations | Whole-domain bound (approx.) |
| --- | ---: | ---: | ---: |
| Root | 1 | 4 | 0.768301889 |
| Dyadic, one level | 4 | 9 | 0.515010864 |
| Silver ratio, one level | 9 | 12 | 0.488524349 |
| Dyadic, two levels | 16 | 25 | 0.451688108 |

The same-domain R109 bound before any refinement is 0.955220272. The silver-ratio split gives a smaller bound than the first dyadic split with three more vertex evaluations, while the finer dyadic split gives a better bound with thirteen more evaluations. Thus for an illustrative residual threshold of 0.5 the silver-ratio split succeeds with twelve vertex evaluations, whereas the first dyadic split is inconclusive; the two-level uniform dyadic split also succeeds. This does not show lower cost than an optimized adaptive dyadic or other covering, or superiority of Ammann–Beenker: the levels have different resolutions, only one model is tested, and total arithmetic/checking cost is not measured. The next comparison should use actual recursive certified coverings of the same domain with adaptive stopping at the same tolerance and report the full cost. The previous benchmark remains valid within its stated assumptions.

**Formal progress.** [NewtonianLocalTidalBounds.lean](../AsteroidPairs/NewtonianLocalTidalBounds.lean) adds proposed declarations `physicalWeightedTidal_le_of_local_bounds`, `physicalNewtonianAcceleration_fderiv_sub_opNorm_le_of_local_bounds`, `physicalNewtonianAcceleration_commonDisplacement_le_of_path_opNorm`, and `physicalTriangle_weighted_sq_le_of_radius`. The first two use the existing weighted-reflection and derivative identities, the third transfers a supplied uniform operator bound along safe common-displacement paths, and the fourth is the variance inequality for three vertices relative to a common center. The radial-angular cell envelopes, circumradius constants, Taylor remainder and dissection checks remain to be composed/formalized. All four declarations have compiled successfully and are not individually Comparator-selected; see Chapter 4. The previous four endpoint-field declarations and R109 are unchanged.

#### 2.2.6. Towards a certified multiscale precision theorem

**Selected intermediate mathematical objective.** The project lead approved developing a relatively autonomous spatial theorem within the designated multiscale programme: certified upper and lower bounds for the maximum common-displacement residual over a continuous uncertainty domain, with a quadratic precision guarantee on verified self-similar covers. This is not a new Palomar selection or consolidation. First use the established derivative bounds; a third-derivative refinement retaining the pair-separation factor can be considered separately.

Let the first reference body be at source-relative position a and the second at a+q. For common displacement v, write the vector-valued residual G(v) = [g(a+q+v)−g(a+v)]−[g(a+q)−g(a)], where g is the Newtonian point-source acceleration and μₛ is its gravitational parameter. The quantity to enclose is S = sup_{v∈U} ‖G(v)‖₂ for a nonempty admitted uncertainty set U. A finite sample set V contained in U has an attained maximum L = max_{v∈V} ‖G(v)‖₂. The containment V ⊆ U is essential: a vertex outside U from an outer covering cannot automatically contribute to a lower bound. If U is compact and both body images avoid the source, S is attained by continuity; the first theorem only needs the supremum.

**Quadratic field remainder using the existing endpoint theorem.** Assume μₛ ≥ 0, d > 0 and d ≤ ‖x+t w‖₂ for every t ∈ [0,1]. Here x is a source-relative position and w is a displacement. R109's supporting global derivative bound gives

    ‖Dg(x+tw)−Dg(x)‖ₒₚ ≤ (6μₛ/d⁴)t‖w‖₂.

The derivative of the first-order Taylor residual along the segment is this operator applied to w. Comparison with the scalar quadratic (3μₛ/d⁴)t²‖w‖₂², starting with zero remainder, gives

    ‖g(x+w)−g(x)−Dg(x)w‖₂ ≤ (3μₛ/d⁴)‖w‖₂².

This uses a one-dimensional derivative fencing inequality; no higher derivative or unvalidated numerical integration is needed. Apply it separately to the two safe endpoint paths from displacement p to v. With J(p)=Dg(a+q+p)−Dg(a+p), the differential residual satisfies

    ‖G(v)−G(p)−J(p)(v−p)‖₂ ≤ (6μₛ/d⁴)‖v−p‖₂².

The bound preserves a common linear term for interpolation, although this second-order correction does not yet retain the factor ‖q‖₂. Its hypotheses are distinct from the original pair-segment clearance in R109.

**Geometry and bracket.** Suppose each point p of U can be expressed as a convex combination of three sampled vertices x,y,z in V, with nonnegative weights summing to one. Suppose there is a center c (not necessarily in the triangle) such that each squared vertex distance from c is at most R₂. The weighted squared distance from p is at most R₂ by the variance identity in §2.2.5. Weighted summation of the three Taylor identities cancels J(p) exactly. Triangle inequality therefore gives the uniform bound

    ‖G(p)‖₂ ≤ L + (6μₛ/d⁴)R₂,
    L ≤ S ≤ L + (6μₛ/d⁴)R₂.

The lower bound follows from an attained sample maximum in U; the upper bound follows from coverage. This argument also works with overlapping closed triangles, provided the actual sample and coverage conditions hold. The first proposed Lean version assumes both endpoint displacement paths are safe for every p∈U and v∈V, a stronger premise than necessary. It suffices for a convex U with certified endpoint clearance. Later versions should localize the requirement to the three vertices of a covering triangle. With inexact samples, use outward-rounded lower and upper sample bounds and add their certified width to the geometric error; the exact-sample theorem alone does not certify floating-point evaluations.

The exact squared circumradius of the triangle with vertices 0,e,f, equal squared leg lengths H and inner product ⟨e,f⟩=c₀H, with 1+c₀>0, is H/[2(1+c₀)] for the supplied circumcenter (e+f)/[2(1+c₀)]. In particular the 45-degree rhombus has short-diagonal triangle correction radius squared h²/(2+√2), strictly less than h²/2 for nonzero h. These formulas are independent of cell orientation and position (use translation). A right isosceles half-square has c₀=0. Thus a verified square/rhombus/half-square cover at scale hₖ=h₀/(1+√2)^k admits the proposed bracket

    Lₖ ≤ S ≤ Lₖ + (3μₛ/d⁴)hₖ².

The gap between its upper endpoint and lower endpoint is guaranteed to shrink as (1+√2)^(−2k) at fixed d and μₛ; after six scale reductions the factor is approximately 39,202. This concerns the maximum possible bracket width, not the ratio of upper bounds on a generally nonzero S or the cost of constructing the cover. The rhombic cells permit the smaller local correction above. The scale-specialized theorem is conditional on a supplied cover; it does not yet prove repeated Ammann–Beenker substitution, or convergence with changing numerical sample errors.

**Comparison with independent-error bounds.** Where the additional clearance hypotheses hold, the independent-error budget 4μₛε/d³ and R109 budget 6μₛ‖q‖₂ε/d⁴ have ratio 2d/(3‖q‖₂). A factor 25,000 is a particular separation-to-clearance ratio, not a universal improvement. The multiscale bracket controls the additional overestimate of the exact supremum, which can remain nonzero. Its refinement factor must not be multiplied by 25,000 and reported as an unconditional improvement in the force bound. A stronger actual-bound improvement requires a verified favorable configuration or directional cancellation. The existing numerical comparisons remain restricted to their own domains and hypotheses.

**Formal progress.** [NewtonianMultiscaleBounds.lean](../AsteroidPairs/NewtonianMultiscaleBounds.lean) contains proposed declarations `physicalNewtonianAcceleration_taylor_remainder_le`, `physicalCommonDisplacementResidual`, `physicalCommonDisplacementResidual_taylor_le`, `physicalTriangle_weighted_sq_le_of_center`, `physicalTriangle_norm_le_of_taylor`, `physicalEqualLegTriangle_circumradius_sq`, `physicalRhombusShortTriangle_circumradius_sq`, `physicalRhombus_radius_sq_lt_square`, `physicalCommonDisplacementResidual_sSup_bracket_of_triangles`, and `physicalCommonDisplacementResidual_sSup_bracket_silver`. They connect the actual Newtonian field and fixed-separation residual to a circumradius-controlled bracket, reusing the endpoint tidal bound and triangular variance already compiled in the library. All these declarations have compiled successfully, together with the compact candidate below; see the verification record in Chapter 4. They are not yet a new selected theorem. The exact recursive geometry, localized clearance, optional rounding and third-derivative refinement remain open. No new individual independent comparison or claim of mathematical priority is made.

**Compact candidate for an autonomous result.** The next statement, `physicalCommonDisplacementResidual_octagonal_precision`, makes the prototype geometry explicit instead of assuming a circumradius bound. Let U be a convex uncertainty domain with uniform positive endpoint clearance d for a+v and a+q+v at every v in U. Let V ⊆ U contain the sampled vertices, and let L be an attained maximum of the residual norm over V. For a fixed scale hₖ=h₀/(1+√2)^k with h₀>0 and nonnegative integer k, assume each p∈U lies in a triangle with vertices x,x+e,x+f in V, where ‖e‖₂=‖f‖₂=hₖ and ⟨e,f⟩=c hₖ², with c either 0 or √2/2. Supply any common nonnegative lower bound κ≤c for these triangle cosines. The two cases represent half-squares and the short-diagonal halves of the 45-degree rhombi, respectively; rotations and translations need not be specified separately. Then the proposed theorem states

    L ≤ S ≤ L + (3μₛ/d⁴) hₖ²/(1+κ),

where S is the supremum of the exact common-displacement residual norm over U. In particular κ=0 is valid for a mixed octagonal cover and κ=√2/2 for an all-rhombic-triangle cover. Convexity ensures the two individual displacement paths used for Taylor's theorem remain in the safe domain. No pair-segment clearance or third derivative is required in this version. The circumradius formula of the existing geometric lemma gives the two constants, and the general bracket supplies the conclusion. Convexity is a deliberate simplifying restriction; a later version can replace it by certified cell-local path clearance, allowing nonconvex covered domains. Sample attainment is explicit rather than assumed for arbitrary sets. The result is a precision guarantee on a supplied cover, not an existence theorem for a tiling, a proof of computational superiority, or an improvement of the universal R109 coefficient.

This is the preferred compact candidate for further scientific review. An independent statement needs only the physical Euclidean space, the exact point-source field, the residual definition and the single theorem above, using ordinary Mathlib concepts. The [Palomar submission guide](https://palomar-registry.org/how-to-submit) currently recommends a Challenge within 300 lines and 32 KiB, with hard limits of 1,000 lines and 100 KiB. No new Challenge, candidate package, external submission, or Comparator selection has been created. The compact declaration has compiled successfully; see Chapter 4. The classical interpolation and global maximization components must be distinguished from the specific Newtonian and octagonal specialization; mathematical priority remains unestablished.

#### 2.2.7. Recursive prototile coverage and a quantitative precision comparison

**Status.** The compact octagonal precision declaration and its supporting proofs are Lean-compiled. The new computational experiment below checks exact finite geometry and outward-rounded force evaluations, conditional on the mathematical coverage argument. It is not a Lean formalization of the entire substitution system. No new Palomar selection has been made.

**Actual recursive coverage.** The self-similar [Ammann–Beenker rhomb-triangle system](https://tilings.math.uni-bielefeld.de/substitution/ammann-beenker-rhomb-triangle/) has three oriented prototile types: the 45-degree rhombus and two orientations/decorations of the right isosceles half-square. The new standalone program [recursive_octagonal_precision.py](../experiments/recursive_octagonal_precision.py) uses the geometric placement data in [Stampfli's description of the substitution](https://geometricolor.wordpress.com/2022/05/01/generating-quasiperiodic-tilings-and-fractals-vi-the-ammann-beenker-tiling/). The two triangle types have the same closed polygon and distinct substitution rules. Each rhombus produces three rhombi and four half-squares; each half-square produces two rhombi and three half-squares, all with side multiplied by √2−1. The eight unit directions are represented in the ordered quadratic field ℚ(√2), with no floating-point comparison in the geometric checks. For each of the three inflated parent types, the program checks positivity of oriented area, strict convexity of each child, containment of every child in the parent, separation of all pairs of child interiors by a supporting edge, and exact equality of total child area and parent area. It checks the initial two-half-square decomposition of the unit square in the same way. All these assertions pass.

The closed child union equals its convex parent: otherwise a missing point of the parent has a relatively open neighborhood disjoint from the finite closed union, with positive planar area, contradicting area equality. All subsequent tiles are obtained by translations, rotations in multiples of π/4 and positive scalings, which transport these checks. Induction therefore gives a finite exact geometric covering of the same unit square at each level, with the prescribed side hₖ=(√2−1)^k. Split a rhombus along its short diagonal only when applying the interpolation theorem; retain the full rhombus for recursive substitution. This is a geometric subdivision result and an analytical coverage argument checked on exact arithmetic templates, not a proof of infinite tiling matching rules, global aperiodicity or a Lean-checked substitution theorem. T-junctions do not invalidate coverage or the vertex bracket.

**A controlled comparison at the 25,000 ratio.** Take equal masses, μₛ=1, q=(1,0,0), d=37,500, reference barycenter b=(0,d+1/2,0), and U consisting of common displacements δ=(0,x−1/2,y−1/2) for (x,y)∈[0,1]². All reconstructed body paths and all original and displaced pair segments have clearance d, since their second coordinate is at least d. The displacement radius is ε=1/√2. The R109 budget is B=6ε/d⁴; the independent budget I=4ε/d³ is exactly 25,000 B. The exact differential acceleration is always parallel to −q, with magnitude [(d+x)²+(y−1/2)²+1/4]^(−3/2). Its difference from the reference magnitude is the absolute residual. The exact maximum residual S occurs at either the minimum squared radius (x,y)=(0,1/2) or the maximum squared radius (1,0) or (1,1), by monotonicity. This gives an independent analytic expression for the true maximum of the force-only model.

The program bounds all square roots outward with rational intervals of scale 10³⁰, computes vertex residual intervals, and uses the appropriate squared circumradius correction for each prototile. At every level the lower endpoint is the largest certified lower sample bound seen so far, and the upper endpoint is the smallest of the R109 budget (rounded upward) and all preceding whole-cover upper bounds. The latter are computed as the maximum of the cell bounds. Vertex evaluations are cached by exact algebraic coordinates. The count shown is the number of distinct vertices at that level, not the cumulative number of evaluations or total computational cost. The analytical S enclosure is used only for validation, not to choose the interpolation upper bound.

| Level | Cells | Distinct vertices at level | Lower endpoint / B (approx.) | Upper endpoint / B (approx.) | I / upper endpoint (approx.) |
| --- | ---: | ---: | ---: | ---: | ---: |
| 0 | 2 | 4 | 0.353541606 | 1.000000000 | 25,000.0 |
| 1 | 10 | 12 | 0.353543893 | 0.474864237 | 52,646.6 |
| 2 | 58 | 52 | 0.353543893 | 0.374359173 | 66,780.8 |
| 3 | 338 | 264 | 0.353543961 | 0.357115298 | 70,005.4 |
| 4 | 1,970 | 1,452 | 0.353543961 | 0.354156705 | 70,590.2 |

The independently enclosed S/B is approximately 0.3535439625552383. The level-four upper endpoint exceeds S by approximately 0.1734 percent. The improvement over the independent bound is about 70,590, compared with 25,000 for the universal R109 budget, in precisely this same scenario. This result is not a guarantee of comparable improvement in other geometries; it is a controlled symmetric example, for which the analytic expression is in fact cheaper than repeated sampling. The point is to demonstrate nonvacuity of repeated exact coverage, correct lower/upper enclosure, and the distinction between improvement of the actual upper bound and shrinkage of its uncertainty. All numbers printed by the program are rounded displays of rational comparisons. No speed or tiling-superiority claim is made.

**Safe use of the bracket.** The existing octagonal precision theorem provides L≤S≤L+E for the exact attained vertex maximum L and geometric correction E. When the original R109 hypotheses also hold, use B=6μₛ‖q‖₂ε/d⁴, so S≤min(B,L+E). With certified numerical sample maximum bounds ℓ≤L≤u, the resulting interval is [ℓ,min(B,u+E)], of width at most u−ℓ+E. The midpoint estimates S with absolute error at most half the resulting interval width; exclusion tests must instead use the upper endpoint. Intersecting with intervals from previous covers retains soundness even if the vertex sets themselves are not nested. The two added declarations `physicalCommonDisplacementResidual_sSup_le_R109` and `certifiedPrecision_intersect_and_midpoint` in [NewtonianMultiscaleBounds.lean](../AsteroidPairs/NewtonianMultiscaleBounds.lean) provide proposed formal versions of the optional universal upper bound and the interval arithmetic. Both declarations have compiled successfully; see Chapter 4. The compact octagonal precision theorem remains unchanged, and the recursive coverage and numerical calculation are not claimed to be formal Lean certificates.

#### 2.2.8. Finite samples, target precision and strict improvement

**Status.** The compact octagonal precision theorem and both interval corollaries in §2.2.7 have compiled successfully. The following additions have compiled successfully; see Chapter 4. The original compact candidate is preserved.

Define the geometric correction Eₖ = (3μₛ/d⁴)(h₀/(1+√2)^k)²/(1+κ), under μₛ≥0, d>0 and κ≥0. For fixed parameters, Eₖ₊₁ = Eₖ/(1+√2)². Given any positive tolerance τ, the Archimedean growth of (1+√2)^(2k) gives a finite k with Eₖ<τ. This concerns the correction alone. It does not construct an octagonal cover of an arbitrary domain.

For a finite nonempty vertex set V contained in the admitted domain U, the sampled residual norm attains its maximum at some v∈V. A new finite-sample formulation eliminates the need to supply an independent attainment hypothesis: the maximum and corresponding lower and upper bounds follow from the finite vertex set and the previous octagonal coverage hypotheses.

Suppose suitable covers and exact sample maxima Lₖ are provided at every level, with the same U, μₛ,d,h₀,κ, and S = sup_{v∈U} ‖G(v)‖₂. Then Lₖ ≤ S ≤ Lₖ+Eₖ for each level. If B is any separately certified upper bound on S, the interval [Lₖ, min(B,Lₖ+Eₖ)] has width at most Eₖ. For every τ>0 there exists a level whose width is strictly below τ and whose midpoint has absolute error below τ/2. With outward numerical sample enclosures, the sample interval width must also be controlled to guarantee a prescribed total tolerance. No assumption of nested vertex sets is required for the exact-sample statement.

There is also a guarantee of actual improvement of a strictly conservative upper bound: if S<B, choosing Eₖ<B−S gives

    S ≤ Lₖ+Eₖ ≤ S+Eₖ < B.

This is a strict reduction of the upper bound itself, not merely a reduction of the enclosure width. It is conditional on availability of covers at all scales. The true gap B−S is not generally known; in a numerical implementation the stopping test is the directly certified inequality uₖ+Eₖ<B, where uₖ encloses the sample maximum from above. In particular, if R109 is sharp on the admitted configuration, no strict improvement is guaranteed. If S>0 and a prescribed relative error r>0 is desired, the same argument with tolerance rS gives a mathematical existence result; a positive certified sample lower bound can replace the unknown S in an implementable stopping criterion.

**Formal progress.** [NewtonianMultiscaleBounds.lean](../AsteroidPairs/NewtonianMultiscaleBounds.lean) adds the definition `octagonalPrecisionCorrection` and proposed theorems `octagonalPrecisionCorrection_succ`, `octagonalPrecisionCorrection_exists_lt`, `physicalCommonDisplacementResidual_octagonal_precision_finite`, `octagonalPrecision_exists_certified_interval`, and `octagonalPrecision_eventually_improves_bound`. The finite-sample specialization uses the previously compiled Newtonian theorem; the remaining interval results use the per-level bracket and elementary power inequalities. No new candidate package or independent comparison is requested. The compact statement at §2.2.6 remains suitable for a Mathlib-only Challenge, with the convergence and strict-improvement properties as short supporting corollaries. Full formalization of recursive substitution and scientific priority assessment remain separate tasks.

#### 2.2.9. Equal-tolerance adaptive comparison

The exact recursive covering and force-enclosure example in §2.2.7 was rerun from the tracked Python source, reproducing all five reported rows. A new experiment [compare_octagonal_dyadic.py](../experiments/compare_octagonal_dyadic.py) uses the identical admitted square, physical field, reference configuration, clearance d, interval arithmetic, R109 bound B, and analytic validation supremum. Both adaptive methods maintain a closed covering of the same domain and refine the cell with greatest certified upper bound, using cached exact-coordinate vertex evaluations. The child inherits the minimum of its parent's certified bound and its own newly computed bound. The global lower endpoint is the largest certified lower sample bound seen so far; the global upper endpoint is the largest active cell upper bound. The dyadic method starts from the square and splits into four half-side squares. The silver-ratio method starts with two half-squares and uses the exact rhomb-triangle substitution of §2.2.7. Both use the circumradius correction appropriate to each cell; a square has radius squared h²/2. Stop once the interval width is at most a specified fraction of B, using a downward rational bound for B in the stopping test.

| Target width/B | Silver: refinements | Silver: cumulative vertices evaluated | Silver: max depth | Dyadic: refinements | Dyadic: cumulative vertices evaluated | Dyadic: max depth |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 0.01 | 30 | 140 | 3 | 29 | 125 | 4 |
| 0.001 | 78 | 360 | 4 | 61 | 255 | 5 |
| 0.0001 | 247 | 1,129 | 6 | 253 | 1,027 | 7 |
| 0.00001 | 704 | 3,204 | 7 | 659 | 2,654 | 9 |

Both methods pass the independent analytical-supremum enclosure assertion at every tolerance. The runs are incremental, reusing all previously computed vertices. At the final tolerance, the silver and dyadic upper endpoints normalized by B are approximately 0.353553962 and 0.353553943, respectively; the actual interval widths divided by B are approximately 9.99944691×10⁻⁶ and 9.98037373×10⁻⁶. The silver method uses fewer refinement levels but more distinct vertex evaluations at each of these four targets. The equal-tolerance comparison therefore does not demonstrate a computational advantage for the octagonal method; refinement level alone is an inadequate cost measure. No runtime comparison is claimed. The adaptive methods are much less expensive than refining every silver cell to the deepest reached scale, but that is not evidence that silver-ratio geometry is universally more efficient. In this symmetric test an analytic expression for S is cheaper than either numerical method.

**Scientific interpretation.** The compact theorem's defensible contribution is the explicit field-specific certified enclosure with a quadratic geometric correction, including the smaller correction for a 45-degree rhombus and an explicit silver-ratio scale. This correction is applicable to supplied covers, whether uniform or adaptive (use a separate valid bound on each cell). The convergence and strict-improvement corollaries developed in §2.2.8 are conditional on arbitrarily fine suitable covers. Dyadic subdivision also enjoys quadratic accuracy by the same variance/Taylor argument. No exclusive convergence rate, universal computational superiority, proof of global Ammann–Beenker matching, or scientific priority is asserted. The numerical comparison is an exact-arithmetic experiment outside Lean, not a new selected result.

The new tolerance proofs encountered a reserved-token parsing failure in Lean; the source was corrected without changing their statements. Compilation of the corrected versions has succeeded; see Chapter 4. The core theorem and previous interval corollaries remain unchanged and have their existing successful verification records.

#### 2.2.10. Generalized self-similar precision with an explicit angle

**Scientific candidate.** Following the project lead's decision, generalize the octagonal result to a supplied triangular covering with arbitrary scale factor λ>1 and an explicit upper apex-angle bound θ_max, rather than a fixed silver ratio and auxiliary cosine parameter. This preserves the earlier octagonal declarations. Use μₛ=GMₛ for the external source gravitational parameter, x₁,x₂ for source-relative reference positions, δ for the common displacement, D for the admitted uncertainty region, and Vₖ for its finite sampled vertices. Define the actual acceleration difference F(δ)=g(x₂+δ)−g(x₁+δ), with g(x)=−μₛx/‖x‖₂³. Define E(δ)=‖F(δ)−F(0)‖₂, Lₖ=max_{δ∈Vₖ} E(δ), and S=sup_{δ∈D} E(δ). The upper endpoint is

    Uₖ = Lₖ + 3μₛ h₀²/[d⁴(1+cos θ_max) λ^(2k)].

The proposed conclusion is Lₖ≤S≤Uₖ. Lₖ is the actual maximum of a finite nonempty set of exact evaluations, not a separately supplied numerical bound. The formal statement uses the supremum of the finite image, which equals its attained maximum. The reference positions and every displaced position have positive clearance d; the admitted region is convex and Vₖ⊆D. For each δ∈D, there is a containing triangle with vertices x,x+e,x+f in Vₖ, equal leg lengths hₖ=h₀/λ^k, and apex angle θ with 0≤θ≤θ_max≤π/2. The inner product specifies the angle via ⟨e,f⟩=cos θ hₖ², and nonnegative barycentric weights summing to one specify containment. Angles in Lean are in radians. A degenerate zero-angle triangle is harmless to the bound; nondegenerate tiling applications use positive angles. The reference clearance is explicitly included to ensure the physical F(0) is evaluated off the singularity. For a compact D the supremum is attained by continuity.

**Proof.** Cosine is nonincreasing on [0,π], so cos θ≥cos θ_max≥0. The squared circumradius budget is hₖ²/[2(1+cos θ_max)]. The previously compiled differential-residual Taylor remainder and triangle variance give the upper bound; membership of the sampled vertices gives the lower bound. Convexity ensures the displacement paths used for the Taylor estimate satisfy clearance. No third derivative, infinite tiling theorem or unproved geometric existence assertion is used. At fixed physical and geometric parameters, the guaranteed width contracts by λ⁻² per scale reduction. The previously compiled silver-ratio convergence result is a special case of the same elementary power argument. An arbitrarily narrow bracket on a fixed domain requires suitable covers at arbitrarily fine scales, and numerical sample enclosures require their own error budget.

**Geometric examples.** The dyadic square case has θ_max=π/2, λ=2. The mixed square/rhombus Ammann–Beenker case has θ_max=π/2, λ=1+√2. The Penrose rhombus case has acute apex angles π/5 and 2π/5 after splitting along each short diagonal, so θ_max=2π/5 and λ=(1+√5)/2 if a covering at that scale with the stated vertices and equal legs is supplied. This is a conditional specialization; it does not assert that a finite rhomb-only substitution preserves every fixed domain at each level, nor that Penrose is computationally superior. The angle factor at fixed side is independent of the scale factor; a fair computational comparison must also account for cell area, sample counts, boundary treatment and cost.

**Formal progress.** [NewtonianMultiscaleBounds.lean](../AsteroidPairs/NewtonianMultiscaleBounds.lean) adds `physicalCommonDisplacementResidual_selfSimilar_cos_precision`, the definition `physicalDifferentialAcceleration`, and the compact proposed theorem `physicalDifferentialAcceleration_selfSimilar_precision`. The latter defines F, E, L_k, S and U_k in the statement, with the external mass parameter μ_s and explicit cosine. Both new theorems have compiled successfully; see Chapter 4. The previous core, interval and convergence results remain unchanged. No new Palomar package, independent Comparator selection, principal result ID or submission has been created. Scientific novelty relative to classical interpolation and global optimization remains to be assessed.

#### 2.2.11. Contraction of the interval and the circular uncertainty model

The intended physical application is a common vector displacement δ in a fixed plane of three-dimensional source-relative space. A scalar uncertainty radius ε defines the closed planar disk D_disk={δ in the plane: ‖δ‖₂≤ε}. This is a restriction on uncertainty, not on the dimension of Newtonian accelerations or the two reference positions. A common vector is a stronger assumption than merely assigning equal scalar uncertainty radii to independent asteroid positions.

For a fixed convex polygonal region D and a supplied sequence of finite triangular covers of that same region, the theorem in §2.2.10 yields Lₖ≤S≤Uₖ at every level. Let Wₖ=Uₖ−Lₖ and C=3μₛh₀²/[d⁴(1+cos θ_max)]. Then Wₖ=C/λ^(2k), Wₖ₊₁=Wₖ/λ². If μₛ>0 the width decreases strictly; if μₛ=0 it is identically zero. Since λ>1, for any τ>0 some finite k satisfies Wₖ<τ. Both endpoints converge to S, without requiring the raw intervals to be nested. Intersecting certified intervals from levels 0 through k gives a nested sequence with no larger width. The proposed declaration `physicalDifferentialAcceleration_selfSimilar_contraction` proves the per-level enclosure, exact contraction identity and arbitrary positive tolerance for a supplied family of covers. Its proof has compiled successfully; see Chapter 4. This remains conditional on coverage at each level, not a proof of a substitution generator.

**Circular boundary qualification.** A positive-radius Euclidean disk cannot equal a finite union of straight triangles with all vertices in the disk. In particular, applying the polygonal theorem to a circumscribed region P certifies S_P, not automatically a two-sided bracket for S_disk: outer sample vertices need not belong to D_disk. An inscribed region yields a valid lower bound, but does not by itself control unsampled points of the disk. One rigorous next extension is to use an inscribed polygon P with a certified distance η from every disk point to P. Under the original safe pair-segment assumptions uniformly on the disk, the existing common-displacement stability theorem gives |E(δ)−E(p)|≤6μₛ‖x₂−x₁‖₂‖δ−p‖₂/d⁴. Consequently, if the polygon theorem gives Lₖ≤S_P≤Uₖ, then Lₖ≤S_disk≤Uₖ+6μₛ‖x₂−x₁‖₂η/d⁴. For an inscribed regular n-gon of radius ε, the maximal distance to the polygon is ε(1−cos(π/n)); the polygon boundary and mesh must both be refined to obtain arbitrary accuracy on the disk. This extension is an analytical observation, not a newly compiled Lean theorem. In the compact principal candidate the domain is a supplied polygonal cover (more generally, a region satisfying the explicit cover hypotheses), with the circular model and boundary error as a possible application or subsequent theorem. No assertion of an exact finite disk tessellation is made.

#### 2.2.12. Plain-English description of the unified theorem candidate

**Working title: Certified multiscale enclosure of Newtonian differential acceleration errors on self-similar geometric coverings.**

**Physical situation.** Consider two asteroids subject to the Newtonian gravitational attraction of an external point source, such as the Sun. Their relative separation vector is assumed to be known, while their common position relative to the gravitational source is uncertain. We model this uncertainty by a displacement vector shared by the two asteroids; translating them by that same vector leaves their separation unchanged. In the intended planar application, the possible displacement vectors lie in a fixed plane, with a circular region of prescribed radius representing the positional uncertainty. The gravitational accelerations themselves are still three-dimensional.

**Scientific objective.** We seek to characterize the largest possible error in the differential gravitational acceleration acting on the two asteroids due to this common positional uncertainty. The differential acceleration is the difference of the two source-induced accelerations, and the error is the Euclidean norm of its change relative to the undisplaced reference configuration. The quantity to enclose is the supremum of that error over the admitted displacement region, not the acceleration of either asteroid separately and not an error accumulated along a trajectory.

**Method.** The admitted region is represented by suitable triangular geometric coverings refined at a prescribed self-similarity scale. At each refinement level, the differential acceleration error is evaluated at the finitely many sampled vertices. The largest sampled value provides a lower bound for the worst-case error. An explicit analytical correction, derived from the Newtonian field's second-derivative bound and the geometry of the triangles, provides a certified upper bound. The correction depends on the gravitational parameter of the source, the guaranteed source clearance, the initial equal-leg length, the maximum permitted apex angle, the scale factor and the refinement level.

**Mathematical result.** The theorem establishes an interval containing the true worst-case error at every refinement level and proves that its width is multiplied by the inverse square of the scale factor at each iteration. Consequently, if suitable covers of the same region are available at all levels, the width can be made smaller than any prescribed positive tolerance. The result is a two-sided enclosure of the supremum; it does not assert that every individual displacement has error at least the sampled maximum. The raw intervals need not be nested.

**Scope and limitations.** Both reference and displaced positions must satisfy positive clearance from the source; the admitted region is convex, and each supplied finite triangular cover must satisfy the stated angle, side-length, containment and sample-membership hypotheses. A circular disk motivates the physical model, but cannot be exactly covered by finitely many straight triangles contained in it. The theorem applies directly to the admitted polygonal domain satisfying its hypotheses; certification of the complete circular domain requires a separate boundary enclosure as discussed in §2.2.11. The theorem neither constructs the tiling nor proves computational superiority of a particular geometry, astronomical validity of the shared-displacement assumption, or trajectory-level encounter exclusion. The exact-sample statement also requires outward numerical error control when implemented with finite-precision arithmetic.

**Formal status.** The unified declaration `physicalDifferentialAcceleration_selfSimilar_contraction` in [NewtonianMultiscaleBounds.lean](../AsteroidPairs/NewtonianMultiscaleBounds.lean) extends the previously compiled per-level enclosure by the exact contraction identity and arbitrary positive tolerance. The first compilation attempt exposed a multiplication-order mismatch in the final tolerance proof; the factors were commuted without changing the theorem statement. The corrected proof has compiled successfully; see Chapter 4. The plain-English description above is retained for the scientific assessment and possible future challenge documentation. No new principal result or independent comparison is selected. At the project lead's subsequent request, the four-file [prepared candidate](../palomar/multiscale-differential-acceleration-enclosure/formalization.yaml) was added under its own directory. The project lead subsequently authorized independent verification of this exact theorem before deciding scientific consolidation. Its metadata expands the plain-English account with exact notation, hypotheses, conclusion and scope.

#### 2.2.13. Selected intermediate candidate for independent verification

The project lead has explicitly authorized selection and independent comparison of `AsteroidPairs.physicalDifferentialAcceleration_selfSimilar_contraction` in [NewtonianMultiscaleBounds.lean](../AsteroidPairs/NewtonianMultiscaleBounds.lean), without promotion into Chapter 1. The authoritative package is [the revised multiscale candidate](../palomar/multiscale-differential-acceleration-enclosure-v2/formalization.yaml). The initial candidate remains preserved; the revision mirrors the imported Newtonian definition height in the standalone Challenge, without changing its mathematical definitions or statement. The following is its exact scientific description. The first comparison failed on a declaration mismatch; the revised comparison outcome is not yet established; the Chapter 1 result IDs and previous descriptions remain unchanged.

<!-- INTERMEDIATE_CANDIDATE_DESCRIPTION_BEGIN:AsteroidPairs.physicalDifferentialAcceleration_selfSimilar_contraction -->
**Physical situation.** Consider two asteroids subject to the Newtonian gravitational attraction of an external point source, such as the Sun. Their relative separation vector is assumed known, while their common position relative to the source is uncertain. We model this uncertainty by the same displacement vector δ for both asteroids; their relative separation is unchanged. The intended planar application has a circular uncertainty region of radius ε, where ε is a nonnegative bound on the Euclidean length of the common displacement. The gravitational field and the reference positions themselves remain three-dimensional. A finite straight-sided covering of an exact disk requires separate boundary treatment; the theorem below concerns an admitted region satisfying explicit covering hypotheses.

**Scientific objective.** We seek to characterize the largest possible error in the differential gravitational acceleration due to this common positional uncertainty, rather than the errors in the two individual accelerations or a propagated error along a trajectory.

**Physical quantities.** Place the origin at the fixed point source. Let μₛ = GMₛ ≥ 0 be its gravitational parameter, with G the gravitational constant and Mₛ its mass. Let x₁ and x₂ be the source-relative reference positions in real Euclidean three-space, and write ‖·‖₂ for Euclidean length. The point-source acceleration at a nonzero position x is

    g(x) = −μₛ x / ‖x‖₂³.

For any admissible common displacement δ, define the differential acceleration and its error magnitude by

    F(δ) = g(x₂ + δ) − g(x₁ + δ),
    E(δ) = ‖F(δ) − F(0)‖₂.

Let D be the admitted convex region of displacements. The quantity to enclose is

    S = sup_{δ∈D} E(δ).

Assume a positive source clearance d: both ‖x₁‖₂ and ‖x₂‖₂, and both ‖x₁ + δ‖₂ and ‖x₂ + δ‖₂ for every δ∈D, are at least d. This excludes the singularity. For compact D the supremum is a maximum by continuity.

**Geometric method.** Let h₀ > 0 be the initial equal-leg length, λ > 1 a dimensionless scale factor, θ_max an upper apex-angle bound in [0, π/2], and k a nonnegative integer refinement level. All angles are in radians. At each level assume a nonempty finite vertex set Vₖ ⊆ D. Every δ∈D must be a convex combination of three vertices x, x+e and x+f in Vₖ, with equal leg lengths ‖e‖₂ = ‖f‖₂ = h₀/λ^k and inner product ⟨e,f⟩ = cos(θ)(h₀/λ^k)² for some 0 ≤ θ ≤ θ_max. This is a supplied covering condition, allowing harmless zero-angle degeneracy. No particular substitution generator, disjointness or infinite tiling is assumed. The same D and physical parameters are used at every level.

Evaluate E exactly at the sampled vertices and let

    Lₖ = max_{δ∈Vₖ} E(δ),
    Uₖ = Lₖ + 3μₛh₀²/[d⁴(1+cos θ_max) λ^(2k)].

The finite sample maximum is defined in Lean as the supremum of its finite nonempty image. The correction has units of acceleration.

**Selected theorem.** Under these assumptions, for every k,

    Lₖ ≤ S ≤ Uₖ.

The interval width Wₖ = Uₖ − Lₖ satisfies

    Wₖ₊₁ = Wₖ/λ².

For every positive tolerance τ there exists a finite k with Wₖ < τ. Thus both endpoints converge to S; the width decreases strictly for μₛ > 0 and is zero for μₛ = 0. The raw intervals need not be nested, but their successive intersections remain certified and are nested. The interval encloses the worst-case error S, not all individual values E(δ) from below.

**Proof idea.** The established Newtonian tidal derivative bound gives a quadratic Taylor remainder for the difference of the two shifted accelerations. Convexity ensures the required displacement paths preserve clearance. For a point in an equal-leg triangle, barycentric weights cancel the linear Taylor term; the weighted squared distances to the vertices are bounded by the squared circumradius. For apex angle θ that radius squared is hₖ²/[2(1+cos θ)], where hₖ = h₀/λ^k. Cosine monotonicity on [0, π/2] bounds this quantity uniformly using θ_max. Combining it with the two-field remainder gives the upper correction, and sampled membership gives the lower bound. Elementary power inequalities give contraction and arbitrary tolerance.

**Examples and limitations.** A dyadic square cover split into right isosceles triangles uses λ=2 and θ_max=π/2. Ammann–Beenker square and rhombus coverings use the silver ratio 1+√2 and the same maximum angle. Short-diagonal halves of Penrose rhombi motivate the golden ratio (1+√5)/2 and θ_max=2π/5. These are conditional choices of parameters: suitable covers of the same region must actually exist at every level. In particular, a finite union of straight triangles with all vertices in a positive-radius disk cannot equal the disk, and certification of the full circular domain needs an additional boundary argument. Finite-precision evaluations also need certified outward error bounds. No claim is made of computational superiority, mathematical priority, observational validation, or encounter exclusion. The substantive theorem has compiled in Lean/Mathlib; independent statement comparison and scientific assessment are separate steps.
<!-- INTERMEDIATE_CANDIDATE_DESCRIPTION_END:AsteroidPairs.physicalDifferentialAcceleration_selfSimilar_contraction -->
