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
