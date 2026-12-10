## 2. Work in progress

[↑ Back to table of contents](../README.md#table-of-contents)

### 2.1. Current research target

**Designated target — Direct bridge: correlated-uncertainty Newtonian close-encounter exclusion certificate (M002).**

**Scientific question.** Can the sharp spatial stability theorem be used to construct the uniform external-force bounds required by the guarded-window exclusion theorem, so that a common uncertainty in absolute position does not unnecessarily inflate the certificate of relative non-encounter? The goal is to connect the two [principal mathematical results](../README.md#11-main-scientific-results) in one conditional Lean theorem, rather than to establish complete orbital propagation or a real-data exclusion at this stage.

**Proposed model and hypotheses.** Use real three-dimensional Euclidean space and the forward connecting interval [t₀, t₁] of the existing exclusion theorem. Let c(t) be the actual barycenter of the pair, c̄(t) a supplied reference barycenter and q its relative position. For positive total pair mass, let α and β be the nonnegative mass fractions defined in M001, with α + β = 1, so that the reconstructed positions are c − αq and c + βq. For each of a finite collection of external point sources, indexed by i, let μᵢ ≥ 0 be its gravitational parameter, zᵢ(t) its position and z̄ᵢ(t) its reference position. Define the actual and reference differential acceleration by evaluating the same exact Newtonian field at the reconstructed pair positions relative to the actual and reference source, respectively. In the first version keep μᵢ and the mass fractions fixed within each scenario; additional parameter uncertainty requires explicitly justified bounds.

Assume a supplied uniform bound εᵢ on the norm of the relative common displacement (c(t) − zᵢ(t)) − (c̄(t) − z̄ᵢ(t)). Let q₀ be the actual initial relative position, D ≥ 0 the guarded-ball radius, and dᵢ > 0 a uniform source clearance. Require both the actual and reference pair segments at q₀ to remain at least dᵢ from the corresponding source at every time. For the spatial Lipschitz estimate, require sufficient clearance of the actual reconstructed body positions for every q in the guarded relative-position ball of radius D centered at q₀. Convexity of that ball is intended to provide clearance along each body-position segment used in the mean-value argument. Source clearance dᵢ and mutual pair clearance ρ in the exclusion theorem are distinct quantities. Keep all other hypotheses of the guarded-window theorem, including an existing full-interval differentiable solution of the modeled relative equation.

**Proposed force-bound construction (not yet formalized).** Let Āᵢ ≥ 0 uniformly bound the norm of the reference differential acceleration at the fixed separation q₀ for every time in the interval. Use the sharp common-displacement theorem for the actual/reference comparison at q₀, and the classical Euclidean derivative bound for changes of q at fixed c(t). With A_other and L_other nonnegative justified uniform bounds at q₀ and on spatial variation of the remaining external acceleration, respectively, investigate the admissible choices

    A₀ = Σᵢ (Āᵢ + 6μᵢ ‖q₀‖₂ εᵢ / dᵢ⁴) + A_other,
    L = Σᵢ 2μᵢ / dᵢ³ + L_other.

Here ‖·‖₂ denotes the Euclidean norm and Σᵢ denotes the finite sum over external sources. A₀ has acceleration units and L has units of inverse time squared. The coefficient 6 is used for common displacement at unchanged separation, not for arbitrary independent position errors. The candidate L uses α + β = 1 and segment clearance, not a Cartesian endpoint-only constant. The reference force bound must be uniform in time, not just an evaluation at t₀. Non-gravitational, omitted-force and parameter errors must be covered or explicitly excluded by the model assumptions.

**Intended conclusion.** With T = t₁ − t₀, mutual gravitational parameter μ, positive mutual clearance ρ, initial relative speed V₀ and initial specific angular momentum magnitude H₀, set E = A₀ + LD, B = μ/ρ² + E and Q = ‖q₀‖₂ + D. Under the original geometric premises and for a nonnegative encounter radius R, the proposed bridge should allow the original strict conditions

    (V₀ + BT)T < D,
    R(V₀ + BT) + QET < H₀

to imply ‖q(t)‖₂ > R at every target time of the connecting interval. The target is a formally proved sufficient implication; an inconclusive test is not evidence of an encounter. This initial version is conditional on the supplied uniform geometric and force bounds and on trajectory existence. It neither constructs barycentric enclosures nor propagates observational uncertainty, and it does not yet establish a uniform certificate for arbitrary uncertain initial relative states.

**Development and assessment.** First assess the feasibility of the proposed bounds and compare the two certificate margins against independent-error bounds and a direct tidal bound using the same clearance information. In particular, retain the direct estimate 2μᵢ ‖q₀‖₂ / dᵢ³ as a baseline under pair-segment clearance; the sharp common-displacement estimate need not improve on it in every case. Seek a nonvacuous controlled example in which the bridge succeeds while simpler certificates are inconclusive; report negative results as well. Then develop the barycentric reconstruction and clearance lemmas, the finite-source uniform bounds and their composition with the existing guarded-window result. The bridge should be reusable for both asteroid–asteroid and asteroid–planet systems. Full coupled existence and validated astronomical inputs remain separate objectives in M001 and M003; the exploratory multiscale uncertainty proposal in M006 is not designated.

**Scientific context.** Existing work on [Newtonian tidal acceleration](https://link.springer.com/article/10.1007/s41114-019-0022-2), [rigorous orbital conjunction computation with Taylor models](https://www.sciencedirect.com/science/article/pii/S0273117712003213) and [differential-algebra-based asteroid uncertainty propagation](https://academic.oup.com/mnras/article/479/4/5474/5054063) provides relevant comparison methods. The proposed contribution is the specific composition of a sharp finite common-displacement estimate with an already verified sufficient exclusion test. This preliminary literature assessment does not establish mathematical priority, practical advantage or scientific novelty; further comparison is required under §6.5.

**Status.** Designated research objective; the proposed bridge and its quantitative advantage have not been proved.

### 2.2. Intermediate results

#### 2.2.1. Analytical feasibility and comparison of force budgets

**Status.** The following are analytical deductions and a controlled mathematical benchmark, not newly Lean-verified declarations. The arithmetic signs in the benchmark have been checked with exact rational arithmetic. The designated conditional bridge remains unchanged.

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

This argument needs only endpoint clearance, even when the joining segment is unsafe. The coefficient 2 is optimal for μₛ > 0 by the radial secant from d to d+h as h decreases to zero. This elementary estimate is not asserted to be new in the literature. It is not yet a Lean theorem in this repository. It can reuse [`physicalRadialDistance_sq` and `physicalNewtonianAcceleration_radial`](../AsteroidPairs/NewtonianSecondDerivative.lean).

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

**Formal dependencies and research implications.** The existing declarations [`physicalNewtonianAcceleration_commonDisplacement_le`](../AsteroidPairs/NewtonianSecondDerivative.lean) (R104, with R105/R109 for the translated and optimal statements), [`euclidean_excludes_close_of_newtonian_initial_certificate`](../AsteroidPairs/NewtonianGuardedWindow.lean) (R059, in namespace `AsteroidPairs.RelativeModel`), and [`euclidean_separation_lower_bound`](../AsteroidPairs/Noncollision.lean) support the intended bridge and comparison. No new declaration is yet claimed or independently compared. The first proposed formal step is to prove the endpoint-only Euclidean field estimate using the existing radial geometry, then obtain the barycentric anchor and Lipschitz bounds without duplicating the established common-displacement proof. Keep the direct and kinematic bounds available as baselines, not as competing designated objectives.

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

**Formal progress.** The new source [NewtonianEndpointBounds.lean](../AsteroidPairs/NewtonianEndpointBounds.lean) implements the first endpoint-only estimate from §2.2.1 using the existing radial geometry: `newtonianInverseSquare_sub_le_of_le`, `newtonianInverseSquare_abs_sub_le`, `newtonianInverseSquare_le_radius_mul`, and `physicalNewtonianAcceleration_endpoint_le` in namespace `AsteroidPairs`. The latter proves the coefficient-2 Euclidean field inequality with safe endpoints, using the exact squared radial-angular distance and nonnegative scalar weights. These are submitted proof sources pending full Lean verification; they are not individually Comparator-selected. Barycentric composition, finite-source sums, torque and quadratic-guard developments remain separate proof obligations.
