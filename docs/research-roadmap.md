## 5. Research roadmap and open questions

[↑ Back to table of contents](../README.md#table-of-contents)

This chapter contains **only unresolved scientific objectives**, their dependencies and criteria for success. The aim is to develop rigorous, useful exclusion certificates for gravitationally interacting pairs, without requiring numerical propagation of every candidate trajectory.

**Scientific direction.** Investigate a posteriori differential certificates that preserve the cancellation of common gravitational accelerations and their dynamical response, control nonlinear remainders and certify the existence of solutions over the entire connecting interval. Evaluate whether this structure allows longer exclusion windows or more efficient treatment of correlated uncertainty than existing rigorous orbital methods. Neither advantage is assumed.

**One physical theory.** Use the same equations, certificate semantics and verification interface for asteroid–asteroid and asteroid–planet systems. Choose reference trajectories and bounds according to the dynamical regime, not the type of pair. Support both retrospective and prospective windows. For a retrospective application, reverse the time argument of the force histories and the sign of the initial velocities consistently; verify the entire connecting interval, even when the target window is disjoint from the initial epoch.

**Current status.** The direct conditional bridge between the two principal theorems under M002 is the designated research target. Its proposed statement and scope are recorded in [Chapter 2](work-in-progress.md#21-current-research-target). Other open objectives remain undesignated.

### Priorities and dependencies

| Milestone | Unresolved objective | Priority and dependency |
| --- | --- | --- |
| M002 | Certified residuals, response operators and numerical bounds | Direct conditional bridge designated; further work alongside M001 |
| M001 | Coupled physical model, weighted block certificate and whole-interval existence | Parallel foundation; whole-interval existence remains open |
| M003 | Nonvacuous end-to-end examples and a rigorous checker | Incrementally integrate M001–M002 |
| M005 | Astronomical feasibility and comparative benchmarks | Start exploratory benchmarks early; rigorous conclusions require M003 |
| M006 | Uniform certification of correlated scenario families | Design the mathematics for families from the outset; validate the implementation progressively |
| M004 | Existential encounter witnesses | Deferred, logically independent |

The priorities are not a fixed execution schedule. Test decisive quantitative assumptions early, before committing to extensive formalization. If an approach fails to provide useful margins or a meaningful advantage over prior work, reassess it under [§6.5](maintenance-rules.md#65-scientific-significance-and-mathematical-distinctiveness). Retain alternative analytic certificates when they provide a cheaper or stronger check; do not require a more elaborate certificate merely because it is available.

<!-- ROADMAP:M001 -->
### M001 — Coupled physical model and whole-interval certificate

**Open mathematical foundation.** Develop one coupled model for the absolute and relative motion of the pair. For positive body masses m₁ and m₂, use the mass fractions α = m₂/(m₁ + m₂) and β = m₁/(m₁ + m₂), the barycenter c and the relative position q = x₂ − x₁, where x₁ and x₂ are the two Cartesian positions. The intended reconstruction is x₁ = c − αq and x₂ = c + βq. Handle any massless limiting model explicitly rather than dividing by zero.

- [ ] Define the common-epoch, common-frame initial state, gravitational parameters, external source histories, selected and omitted non-gravitational (NG) forces, and exact coupled Newtonian equations. Exclude both pair members from the external source list. Start with continuous time-dependent NG histories; treat state-dependent laws only with suitable additional hypotheses.
- [ ] Define nonempty connecting and target time domains, including backward and forward motion and target windows disjoint from the reference epoch. Use physical Euclidean norms and consistent units. Define modeled collision, distance-only encounters and close-and-slow encounters separately.
- [ ] Establish a weighted block fixed-point certificate in a complete space of continuous position-error functions on the entire connecting interval. Derive a contraction criterion and its mathematical consequences, rather than assuming an existing full-interval trajectory.
- [ ] Establish the correspondence between the integral error operator and the original differential equations, including initial position and velocity, kernel regularity and normalization, differentiation under the integral, and continuity at interval endpoints. Obtain existence, confinement and uniqueness within the certified domain; state separately what is needed for uniqueness among other physical solutions.
- [ ] Derive velocity-error bounds and geometric or close-and-slow exclusion as consequences. For the latter, certify at every target time that either the separation exceeds the chosen radius or the relative speed exceeds the chosen speed threshold.
- [ ] Investigate a first-exit/continuation alternative if the contraction condition is unnecessarily restrictive. Require positive mutual and source clearance, a bounded phase state and appropriate local ODE regularity. Do not equate local existence with existence throughout a distant target window.

**Candidate mathematical core (not yet proved).** For a chosen pair of twice differentiable reference positions, let the two error components describe barycentric and relative position. Let D be the two positive tube radii (lengths), I the two bounds on the homogeneous response to initial errors (lengths), M the two uniform residual-acceleration bounds, and N the two uniform bounds on the remaining acceleration error inside the tube. Let B be a nonnegative two-by-two matrix of integrated response-operator bounds (units of time squared). Its row identifies the affected error component and its column the input acceleration component. Let Lₙ be a nonnegative two-by-two matrix of spatial Lipschitz bounds for the remaining acceleration error (units of inverse time squared).

Investigate the sufficient conditions

    I + B(M + N) < D,
    BLₙD < D.

Here products are ordinary matrix-vector products and the strict inequalities hold componentwise. The first condition is intended to establish that the integral operator maps the closed tube into its interior; the second is intended to give a contraction in the maximum of the two uniform position-error norms scaled by the corresponding tube radii. All uniform estimates must hold over the entire connecting interval and admissible tube. The response kernel must be certified for the chosen linear reference dynamics. If those dynamics are not the exact linearization, include their discrepancy in N and Lₙ. These conditions are proposed proof obligations, not an already established theorem or a numerical certificate.

<!-- ROADMAP:M002 -->
### M002 — Certified gravitational bounds and dynamical response

**Open quantitative foundation.** Develop the residual and response estimates needed for the coupled dynamical certificate. Preserve common-mode cancellation in both acceleration and propagation. Develop only the accuracy needed to obtain useful exclusion margins.

- [ ] Derive finite-source and mixed barycentric/relative residual estimates from the sharp bounds, retaining the pair-separation factor where justified. Investigate rigorous second-order Taylor remainders for the subsequent certificate; higher orders are secondary unless quantitative need is demonstrated.
- [ ] Derive source-specific bounds for the Sun, planets and other selected perturbing bodies, including uncertainty in their positions and masses. Keep omitted forces and NG errors explicit. Zero NG in a nominal model is not a claim that real NG forces vanish.
- [ ] Develop the response-block estimates for reference dynamics: common-to-common, relative-to-common, common-to-relative and relative-to-relative. Preserve cancellation before taking norms, and preserve time correlations of physical perturbations where this improves the certificate.
- [ ] Investigate analytic Keplerian references, independent heliocentric references, perturbatively corrected references and validated numerical references within the same mathematical interface. Do not assume a Keplerian-relative reference is appropriate when external gravity dominates. For approximate response operators, certify their differential defect, initial normalization and resulting operator error. Do not use sampled matrix norms as uniform bounds.
- [ ] Obtain rigorous reference residuals, tube clearances, velocity bounds and initial-response bounds over continuous time, including between numerical grid points. Use validated interpolation, interval or other outward-rounded arithmetic and explicit integration errors. Include the difference between the reference dynamics and full selected dynamics.
- [ ] Compare the proposed differential certificate with cheaper kinetic, angular-momentum, energy and eccentricity-based tests. Develop only those additional estimates justified by the quantitative need. Keep fixed-ball acceleration and Lipschitz certificates available as an alternative route; prove the applicable norm and domain bridge before importing any external sharp constant.
- [ ] Investigate longer intervals through suitable reference dynamics, certified local concatenation or adaptive subdivisions. Treat excessively conservative error growth and inconclusive bounds as limitations, not evidence of an encounter.

**Designated objective — Direct bridge between the two principal theorems.**

Investigate a conditional close-encounter exclusion certificate that explicitly incorporates the [sharp common-displacement stability theorem](../README.md#112-sharp-common-displacement-stability-of-newtonian-differential-acceleration) into the [guarded-window exclusion theorem](../README.md#111-newtonian-close-approach-exclusion-on-a-guarded-future-window).

Initially assume certified barycentric uncertainty bounds and source clearances over the entire connecting interval and the relevant relative-position domain, without requiring the complete coupled dynamical existence theory of M001. Derive uniform external acceleration and spatial Lipschitz bounds while preserving common-mode gravitational cancellation. In particular, bound the nominal differential acceleration at the fixed initial relative position uniformly in time, not only at the initial epoch. Extend the construction to multiple sources and distinguish common displacement uncertainty from relative-position uncertainty; include other force and parameter uncertainties explicitly.

Assess whether the resulting certificate provides strictly better exclusion margins than both independent-error estimates and direct tidal-acceleration bounds under comparable hypotheses. Seek a nonvacuous example in which the improved certificate succeeds while simpler alternatives are inconclusive. Record negative or inconclusive comparisons as well. This conditional bridge would not itself establish full-interval trajectory existence or validate observational inputs.

The precise designated scope is in [§2.1](work-in-progress.md#21-current-research-target). Quantitative feasibility and further specialist-literature assessment under [§6.5](maintenance-rules.md#65-scientific-significance-and-mathematical-distinctiveness) remain part of the development.

<!-- ROADMAP:M003 -->
### M003 — End-to-end certification and reproducible evaluator

**Open integration objective.** The checker should establish every premise of a selected theorem; a generator's numerical success is not a proof.

- [ ] Construct a nonvacuous Lean-checked example with genuine Newtonian motion, nonempty target, positive clearance and strict certified margins. Prefer an example for which a simpler available certificate is insufficient, and explain the comparison. Include a close-and-slow example and a distance-only example in appropriate regimes.
- [ ] Separate the untrusted generator of approximate references, residuals and numerical bounds from the trusted mathematical checker. Decide an explicit certificate data format and what is verified in Lean, in a rigorously justified numerical component, or retained as an explicit physical assumption. A theorem conditional on supplied bounds is not an end-to-end certificate until those bounds are justified.
- [ ] Implement a common evaluator for both pair types, with reproducible data provenance, units, frame, epoch, event definitions, physical hypotheses, numerical enclosures, strict margins and diagnostic reasons for inconclusive checks. A nominal numerical integration may generate a reference; the aim is to avoid propagation of every candidate orbit, not to prohibit all numerical integration.
- [ ] Return **Exclusion Certificate Demonstrated** only when all required hypotheses are certified for the declared model and scenario set. Otherwise return **Not Established**. Do not treat an insufficient bound as a collision, an encounter or an absence of an encounter.
- [ ] Verify backward-time and forward-time applications of the same interface, including velocity reversal and time-dependent source and NG histories. Check the entire connecting interval, not just sampled times or the target window.
- [ ] Test numerical stability, nonvacuity, failure cases and the cost of certificate generation and checking. Establish when a simpler test or validated propagation is preferable.

<!-- ROADMAP:M005 -->
### M005 — Astronomical feasibility, benchmarks and scientific assessment

**Parallel exploratory priority; rigorous conclusions remain downstream of validated mathematics and inputs.** Choose benchmarks that can reveal failure as well as success. Do not infer mathematical novelty or scientific usefulness merely from a verified conditional theorem.

- [ ] Use **(458271) 2010 UM26 and 2010 RN221** as the motivating asteroid-pair benchmark. Study the physical assumptions, initial epoch, orbital elements, mass estimates, covariance treatment, encounter thresholds, close-and-slow criteria, gravitational focusing and temporary quasi-satellite configurations of [Vokrouhlický et al., Extremely young asteroid pair (458271) 2010 UM26 and 2010 RN221](https://doi.org/10.1051/0004-6361/202244589). Do not assume that convergence in 2003 uniquely establishes the epoch of separation.
- [ ] Begin with short retrospective windows using traceable nominal data from the published study. Examine longer windows incrementally, including a candidate five-year interval before the 2014 reference epoch and later the epochs near the reported convergence. Treat these durations as benchmark candidates, not achieved exclusions. Distinguish the Sun-only experiment, planetary model, additional massive asteroids, mass uncertainty and NG uncertainty. Acquire appropriate ephemeris and orbital-input enclosures before claiming a real-input certificate.
- [ ] Use **(99942) Apophis and Earth** around the April 2029 flyby as a complementary asteroid–planet benchmark. Choose meaningful geometric thresholds and a consistent force model, including lunar and other source effects where relevant. Test the same mathematical certificate and evaluator without presuming the degree of common-mode cancellation of a close asteroid pair.
- [ ] Evaluate decisiveness, conservatism and total computation time (including reference generation, enclosure, checking and any subdivision) against simpler analytic bounds and established validated orbit-propagation or conjunction methods. Measure reuse across families, not just time for one nominal trajectory. Report negative or inconclusive outcomes, and distinguish unvalidated numerical exploration from certified results.
- [ ] Compare the exact proposed contribution with relevant work on orbital state-transition matrices, validated integration, Taylor models, reachability and uncertainty propagation. Seek independent mathematical and astronomical assessment before claiming originality, physical validity, publication relevance or computational advantage.

<!-- ROADMAP:M006 -->
### M006 — Correlated uncertainty and shared-reference certification

**Open cross-cutting objective.** Develop the mathematics for arbitrary sets of complete scenarios, preserving joint dependencies, while validating the software in increasing order of complexity.

- [ ] Establish whole-interval existence and universal exclusion for every member of a nonempty admitted scenario set, with uniform or rigorously covered certificates. Preserve correlations between initial positions and velocities, masses, source histories and NG histories. Allow common references or scenario-dependent references with uniformly certified bounds.
- [ ] Incorporate initial uncertainty through the homogeneous response and physical uncertainty through residual and remainder bounds. Investigate directional and temporally correlated histories, with isotropic bounds as a fallback. Avoid replacing a constant uncertain physical parameter by independently varying parameters at every time.
- [ ] Support nominal, finite-clone and continuous-region modes through one interface. Finite-clone success certifies only the selected clones. A covariance ellipsoid is a statistical region, not automatically a guaranteed physical enclosure; rigorously transform it to the required Cartesian coordinates and state its coverage assumptions. Do not invent missing cross-object correlations.
- [ ] Investigate verified adaptive covering of correlated domains, with explicit coverage and strict margins for each cell. Analyze termination only relative to the chosen sufficient tests and convergent bound construction, not as completeness for all physically safe trajectories.
- [ ] Quantify the reuse of reference trajectories and response operators across the family. Compare computational cost and exclusion coverage with validated propagation and report when subdivision or direct rigorous propagation is necessary.
- [ ] Consider probabilistic common-origin inference only with a justified likelihood, prior and unrelated-pair null model. Clone frequencies alone are not posterior probabilities.

**Candidate objective — Multiscale geometric certification of anisotropic uncertainty (exploratory, not designated).**

Investigate hierarchical geometric representations of correlated relative-position uncertainty, including Ammann–Beenker octagonal quasiperiodic tilings and their silver-ratio scaling. Study the applicability of B-plane coordinates to different encounter regimes, including slow and temporarily bound encounters, and establish the conditions under which common observational displacements cancel in a shared reference frame. Distinguish cancellation by relative subtraction from any additional benefit of the geometric covering.

Derive rigorous geometric error enclosures from hierarchical cell addresses, including boundary effects and the distinction between tile types and individual cells. A first difference in symbolic addresses does not in general imply a positive lower bound on distance; nearby points may lie on opposite sides of a boundary. Establish coverage and valid cell-diameter bounds for the chosen hierarchy.

Investigate whether directional and multiscale transition statistics can identify or constrain covariance matrices under explicit statistical and sampling assumptions. Account for unobservability of true positions, possible symmetry-induced ambiguities and the difference between statistical confidence regions and deterministic certified enclosures.

Explore direction-dependent gravitational sensitivity estimates that exploit anisotropic uncertainty while preserving the [sharp common-displacement stability theorem](../README.md#112-sharp-common-displacement-stability-of-newtonian-differential-acceleration). Do not assume tangential errors are harmless or discard covariance directions without a justified bound. Coordinate this investigation with M002 and distinguish projected relative-position uncertainty from three-dimensional common-displacement uncertainty.

Compare quasiperiodic coverings with conventional Cartesian grids, adaptive quadtrees, triangular or hexagonal coverings and direct ellipsoidal enclosures. Assess their mathematical distinctiveness, certification accuracy and computational cost under comparable assumptions before selecting a formalization target. No improvement, covariance reconstruction theorem or astronomical exclusion is assumed.

**Exploratory assessment of octagonal geometry (not a designation).** In two dimensions, four unoriented unit directions at angles 0°, 45°, 90° and 135° provide an inexpensive outer approximation of a circular norm test: for every planar vector w, maxⱼ|⟨uⱼ,w⟩| ≤ ‖w‖₂ ≤ sec(π/8) maxⱼ|⟨uⱼ,w⟩|, with a sharp factor approximately 1.0824. A square stencil of two perpendicular axes instead has factor √2. This follows by choosing the nearest axis, at angle at most π/8. For a supplied uncertainty set, directional projection bounds can be combined with this inequality after applying a linear tidal sensitivity map; a separate bound is required for the out-of-plane component. A rotated rectangular frame or exact ellipsoidal operator bound may be cheaper or better. The eight-direction result is independent of quasiperiodicity and does not by itself justify an Ammann–Beenker tiling.

For a covering of a compact planar uncertainty set by closed square and 45° rhombic cells of side h, their center-to-vertex radii are h/√2 and h cos(π/8), respectively. A cell of center a and covering radius r gives the explicit bound max(0, ‖a−z‖₂−r) on its distance from a fixed point z. For two covered positions with cell centers a,b and radii r₁,r₂, the guaranteed lower distance is max(0, ‖a−b‖₂−r₁−r₂). These formulas handle adjacent cells and shared boundaries without asserting a positive distance from symbolic addresses. In an inflation/deflation construction with scale λ = 1+√2, the cell diameter bound shrinks as λ^(−k) with refinement level k. A certified covering or actual nested refinement relation must still be constructed; an inflation rule by itself is not a proof of coverage. At equal side length the rhombus has larger covering radius than a square, so the isotropic radius alone gives no advantage.

Newtonian homogeneity provides a possible reusable dimensionless library: scaling all source-relative lengths by a positive factor s scales acceleration as s^(−2), its first derivative as s^(−3) and its second derivative as s^(−4) at fixed gravitational parameter. The scale choice need not be the silver ratio. A reference cell can therefore carry certified dimensionless geometric bounds reused at other scales and orientations, provided translations relative to sources, mass factors, coordinate changes and actual enclosure coverage are handled explicitly. A rigorous finite covering could refine only cells whose sufficient-test margin is inconclusive, using the same joint scenario variables for common and relative errors. In a bounded two-dimensional region, uniform resolution h generally requires order h^(−2) cells; changing the inflation factor changes level count, not that area scaling. Compare equal accuracy and computational cost against quadtrees, rotated rectangular boxes, zonotopes and ellipsoids. A two-dimensional B-plane covering does not certify three-dimensional motion unless the missing coordinate and projection validity are controlled.

Relevant background: [Jagannathan and Duneau, Properties of the Ammann–Beenker tiling and its square approximants](https://arxiv.org/abs/2308.07701) for cut-and-project geometry and silver-mean inflation; [Reachability analysis of linear systems using support functions](https://www.sciencedirect.com/science/article/abs/pii/S1751570X09000387) and [Comparison of recent advances in set-membership techniques](https://www.sciencedirect.com/science/article/pii/S0947358024002218) for established uncertainty representations and alternatives. The elementary directional and cell-radius bounds motivate a controlled comparison, not a claim of novelty or superiority. No proof development programme for M006 is designated by this assessment.

<!-- ROADMAP:M004 -->
### M004 — Existential encounter witnesses

**Deferred, separate research direction.**

- [ ] Define and verify existential witnesses consisting of an admitted scenario, an actual solution and an event time in the specified window.
- [ ] Keep geometric close approach, modeled collision and close-and-slow events distinct. A certified close-and-slow event does not establish common ancestry without a justified physical formation model.
- [ ] Do not interpret non-exclusion, an inconclusive certificate or an unvalidated sampled clone as an existential witness.

The active roadmap is a plan, not a record of acquired results. The designated target and any verified intermediate results belong in [Chapter 2](work-in-progress.md#2-work-in-progress). Permanent scientific and verification records belong in Chapters 1 and 4. Earlier roadmap versions remain available through the [historical record](research-roadmap-history.md).
