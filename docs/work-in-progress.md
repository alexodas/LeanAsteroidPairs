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

No new intermediate results since consolidation.
