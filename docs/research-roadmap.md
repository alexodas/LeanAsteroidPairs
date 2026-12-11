## 5. Research roadmap and open questions

[↑ Back to table of contents](../README.md#table-of-contents)

This chapter contains **only unresolved scientific objectives**, their dependencies and criteria for success. The aim is to develop rigorous, useful exclusion certificates for gravitationally interacting pairs, without requiring numerical propagation of every candidate trajectory.

**Scientific direction.** Investigate a posteriori differential certificates that preserve the cancellation of common gravitational accelerations and their dynamical response, control nonlinear remainders and certify the existence of solutions over the entire connecting interval. Evaluate whether this structure allows longer exclusion windows or more efficient treatment of correlated uncertainty than existing rigorous orbital methods. Neither advantage is assumed.

**One physical theory.** Use the same equations, certificate semantics and verification interface for asteroid–asteroid and asteroid–planet systems. Choose reference trajectories and bounds according to the dynamical regime, not the type of pair. Support both retrospective and prospective windows. For a retrospective application, reverse the time argument of the force histories and the sign of the initial velocities consistently; verify the entire connecting interval, even when the target window is disjoint from the initial epoch.

**Current status.** The acquired multiscale enclosure theorem and supporting mathematics have been consolidated in Chapter 1. The end-to-end M006 programme, integrating M002 and M003, remains open. The project lead designated the first M007 theorem on 11 December 2026; its exact scope is recorded in [§2.1](work-in-progress.md#21-current-research-target). The remaining milestones stay open.

### Priorities and dependencies

| Milestone | Unresolved objective | Priority and dependency |
| --- | --- | --- |
| M006 | Uniform certification of correlated scenario families by adaptive geometric coverings | Open algorithm-centered programme; first test case Ammann–Beenker |
| M002 | Certified residuals, response operators and numerical bounds | Direct conditional bridge and force/torque envelopes are core components |
| M007 | Exact extremal geometry and dimension-reduced certification of Newtonian differential-acceleration errors | First theorem designated; sharp enclosing-ball geometry and exact collinear maxima; supplies M006 local predicates |
| M001 | Coupled physical model, weighted block certificate and whole-interval existence | Parallel foundation; whole-interval existence remains open |
| M003 | Nonvacuous end-to-end examples and a rigorous checker | Algorithm implementation and soundness interface; integrate M006 and M002, then M001 |
| M005 | Astronomical feasibility and comparative benchmarks | Start exploratory benchmarks early; rigorous conclusions require M003 |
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

**Open mathematical objective — Sharp Newtonian finite-difference bounds of arbitrary derivative order under common and relative positional uncertainty.**

Investigate a sharp four-point stability inequality for the Newtonian field and its derivatives, with no restriction to a fixed plane, no requirement that the two displacements have equal magnitudes or directions, and no source-clearance hypothesis along intervening segments. This is a proposed research result, not an acquired theorem, a designated research target or an established originality claim.

**Candidate statement.** Fix a gravitational source at the origin with gravitational parameter μ = GMₛ ≥ 0, where G is the gravitational constant and Mₛ is the source mass. Let g(x) = −μx/‖x‖³ for nonzero x in three-dimensional Euclidean space. Let m be any nonnegative integer, and write Dᵐg for the m-th Fréchet derivative, with D⁰g = g. Use the induced multilinear operator norm for m ≥ 1 and the Euclidean vector norm for m = 0.

Let A and B be the nominal Cartesian positions of the pair, and let C = A + δ₁ and D = B + δ₂ be the perturbed positions, where δ₁ and δ₂ are arbitrary three-dimensional displacement vectors. Assume d₀ > 0 and ‖A‖, ‖B‖, ‖C‖, ‖D‖ ≥ d₀. Define the nominal and perturbed separation lengths p = ‖B − A‖ and p′ = ‖D − C‖, the mean displacement magnitude ε̄ = (‖δ₁‖ + ‖δ₂‖)/2, and the relative-displacement magnitude η = ‖δ₂ − δ₁‖. Define the four-point residual tensor

    Rₘ = Dᵐg(D) − Dᵐg(C) − Dᵐg(B) + Dᵐg(A).

Prove or disprove the proposed inequality, simultaneously for every m ≥ 0:

    ‖Rₘ‖ ≤ (m + 3)! μ min(p, p′) ε̄ / d₀^(m + 4)
           + (m + 2)! μ η / d₀^(m + 3).

The first term exploits the cancellation associated with nearby pair configurations; the second controls a change in relative position that need not vanish for arbitrarily small nominal separation. For m = 0 the residual is the error in differential gravitational acceleration. When δ₁ = δ₂, η = 0 and p′ = p, recovering the sharp common-displacement coefficient 6 at order zero, but with a proposed weaker endpoint-only clearance assumption than the established theorem. At order two the candidate two-point derivative bound below would give a separation-dependent interpolation correction. Each term in the four-point inequality has units of acceleration divided by length to the power m.

**Candidate refinements — Four-point symmetry and finite-radius sharpness.** Keep the preceding universal inequality as the baseline. Write e₁ = ‖δ₁‖ and e₂ = ‖δ₂‖. The residual Rₘ is invariant under exchange of B and C, which interchanges the roles of the two pairs of opposite edges without changing η = ‖D − C − B + A‖. If the baseline holds for arbitrary quadruples, it therefore implies the stronger candidate with

    P = min{min(p, p′)(e₁ + e₂)/2, min(e₁, e₂)(p + p′)/2},

    ‖Rₘ‖ ≤ (m + 3)! μ P / d₀^(m + 4)
           + (m + 2)! μ η / d₀^(m + 3).

The minimum can be strictly smaller than the original geometric factor; it is unchanged for a parallelogram (equal displacements). This is a conditional algebraic refinement of the proposed theorem, not an independently established stability result.

For the two-point problem, set n = m + 1, r = ‖x‖ > 0, s = ‖y‖ > 0 and h = ‖y − x‖. Investigate the finite-radius candidate

    ‖Dᵐg(y) − Dᵐg(x)‖ ≤ n! μ h/(rs) · Σ_(j=0)^n [1/(r^(n−j) s^j)].

The proposed equality case is x and y on the same radial half-line. For equal radii the sum has n + 1 equal terms. Replacing both radii by d₀ would recover the universal two-point factorial coefficient. Investigate equality for nonradial configurations separately.

For equal displacements (δ₁ = δ₂ = δ), at order m = 0, write a = 1/‖A‖, b = 1/‖B‖, c = 1/‖C‖ and d = 1/‖D‖ (reciprocal lengths, distinct from the clearance d₀). Investigate the four-radius candidate

    K = (a + b + c + d)/2 · min{ad(b + c), bc(a + d)}
        + (ab + cd)(ac + bd)/2,

    ‖R₀‖ ≤ μ p ‖δ‖ K.

Here K has units of inverse length to the fourth power. This candidate is no larger than the universal coefficient 6/d₀⁴. Test equality for finite radial parallelograms on one half-line, and seek corresponding finite-radius bounds for arbitrary derivative order and unequal displacements. In the general four-point case, distinguish bounds using only the radii and edge lengths from ones that also use angular information; do not identify a tight example with a proof of optimality at every fixed geometry.

**Candidate proof mechanism.** With inversion I(x) = x/‖x‖², use the exact identity ‖I(x) − I(y)‖ = ‖x − y‖/(‖x‖‖y‖). Investigate quaternion inverse-difference identities in three dimensions and a Legendre integral representation of the directional derivatives of the scalar potential. For n ≥ 1 and a real-linear map ℓ from Euclidean three-space to the complex plane with operator norm at most one, the transformed scalar building block is fₙ(z) = ‖z‖ ℓ(z)^n. Establish the proposed bounds on a ball of radius ρ > 0:

    ‖Dfₙ(z)‖ ≤ (n + 1)ρ^n,
    ‖Dfₙ(z) − Dfₙ(w)‖ ≤ n(n + 1)ρ^(n−1) ‖z − w‖.

Here z and w lie in the closed ball centered at zero in the inverted space. For z ≠ 0 and a unit direction v, differentiation suggests a diagonal second-derivative bound with factor 1 − t² + 2nt + n(n − 1) ≤ n(n + 1), where t = |⟨z,v⟩|/‖z‖. Justify the passage to the full operator norm, including complex-valued outputs by real duality, the continuous extension of Dfₙ at zero, and integration across zero. Investigate how these estimates combine with the inverse-difference identities to produce n! (n + 1)(n + 2) = (m + 3)! and n! (n + 1) = (m + 2)! without imposing physical-segment clearance. For the finite-radius order-zero bound, investigate bilinear interpolation of the four inverted positions using the derivative estimates for f₁ (or the real-vector map z ↦ ‖z‖z).

**Candidate arbitrary-order four-radius refinement.** Use the same notation as above, including the reciprocal radii a, b, c and d, and let zₐ = I(A), zᵦ = I(B), z꜀ = I(C), zᴅ = I(D). Set n = m + 1 and Γ = ‖zᴅ − z꜀ − zᵦ + zₐ‖. For s,t in [0,1], let Z(s,t) be the bilinear interpolation of zₐ, zᵦ, z꜀, zᴅ with weights (1−s)(1−t), s(1−t), (1−s)t and st, respectively. Define the following nonnegative quantities (each has units of inverse length):

    ρ(s,t) = (1−s)(1−t)a + s(1−t)b + (1−s)tc + std,
    H(t) = (1−t)abp + tcdp′,
    V(s) = (1−s)ace₁ + sbde₂.

Investigate the integrated bound

    ‖Rₘ‖ ≤ n! μ ∫₀¹ ∫₀¹ [
        n(n+1)ρ(s,t)^(n−1) H(t)V(s)
        + (n+1)ρ(s,t)^n Γ ] ds dt.

The proposed mechanism is the mixed derivative of fₙ composed with Z; its two terms are the Hessian applied to the two first derivatives of Z, and the first derivative applied to the mixed derivative of Z. The bounds ‖Z‖ ≤ ρ, ‖∂ₛZ‖ ≤ H, ‖∂ₜZ‖ ≤ V and ‖∂ₛ∂ₜZ‖ = Γ exploit exact endpoint inversion distances. Establish the mixed fundamental theorem of calculus rigorously even when Z vanishes in the parameter square, for example via the Lipschitz first derivative of fₙ and almost-everywhere differentiation. The integrand is a polynomial for each integer n ≥ 1 and can be integrated exactly using rational coefficients. For arbitrary unequal displacements, seek edge-only alternatives to computing Γ; a candidate from the two quaternion inverse identities is

    Γ ≤ cdη + p min{ad(be₂ + ce₁), bc(ae₁ + de₂)}.

Check this bound also under exchanging the nominal and perturbed pairs and interchanging B and C; take the minimum of valid alternatives. The integral bound need not improve the universal bound in every case; intersect valid bounds rather than assume dominance. For equal displacements on one radial half-line, investigate the equality argument at every derivative order: the first derivatives of Z have fixed radial signs and its mixed derivative has the sign of their product. In that case the scalar radial contraction of the Newtonian derivative is a signed reciprocal power and the two terms in its mixed derivative have matching signs. Establish equality analytically and distinguish it from a claim of sharpness for every prescribed quadruple geometry.

**Criteria for mathematical success.**

- [ ] Derive the integrated four-radius inequality and the inverse mixed-difference bounds, including the finite radial equality case for arbitrary derivative order. Compare them with the universal symmetry refinement and determine when either is tighter.
- [ ] Verify the baseline and its symmetry refinement, the finite-radius two-point inequality and the four-radius order-zero candidate. Establish the claimed equality and sharpness regimes rigorously; seek counterexamples to stronger fixed-geometry claims and generalizations of the four-radius coefficient to higher orders and distinct displacements.
- [ ] Establish the exact statement, or identify counterexamples and revise its hypotheses transparently. Show that the two factorial coefficients are individually optimal among universal bounds of the displayed form, using suitable radial limiting configurations with μ > 0 and d₀ > 0. Individual optimality does not imply equality of the combined bound for arbitrary fixed configurations.
- [ ] Investigate an endpoint-only two-point inequality for the derivatives: for ‖x‖, ‖y‖ ≥ d₀, prove or disprove ‖Dᵐg(y) − Dᵐg(x)‖ ≤ (m + 2)! μ ‖y − x‖ / d₀^(m + 3). Seek refinements retaining both radii, and finite-separation equality cases.
- [ ] Investigate inversion x ↦ x/‖x‖², algebraic identities for inverse differences, the Legendre representation of directional potential derivatives and symmetric multilinear norms as a unified proof route. Justify regularity and derivative estimates in the inverted domain, including segments passing through its origin. These are proposed proof methods, not assumptions that their required bounds already hold.
- [ ] Derive consequences for correlated Newtonian Taylor remainders and multiscale enclosures, retaining a separation factor whenever justified. Distinguish the sharpness of a derivative estimate from the sharpness of the resulting enclosure of a maximum. Investigate three-dimensional uncertainty and unequal displacements without assuming that arbitrary correlated domains are products of independent regions.
- [ ] Compare the exact proposed inequalities and proof techniques against specialist literature on Newtonian and Coulomb kernel derivatives, finite differences, inversion and sharp norm inequalities under [§6.5](maintenance-rules.md#65-scientific-significance-and-mathematical-distinctiveness). Assess which consequences are mathematically distinctive and which are standard applications; no originality, numerical validation or computational advantage is assumed.

Coordinate this investigation with M006 where tighter residual estimates support certified coverings. Retain the established [common-displacement theorem](../README.md#112-sharp-common-displacement-stability-of-newtonian-differential-acceleration) and [multiscale theorem](../README.md#113-certified-multiscale-enclosure-of-newtonian-differential-acceleration-errors) unchanged. The project lead retains control of research designation under [§6.6](maintenance-rules.md#66-research-workflow).

**Core open component — Direct bridge between the two principal theorems.**

Investigate a conditional close-encounter exclusion certificate that explicitly incorporates the [sharp common-displacement stability theorem](../README.md#112-sharp-common-displacement-stability-of-newtonian-differential-acceleration) into the [guarded-window exclusion theorem](../README.md#111-newtonian-close-approach-exclusion-on-a-guarded-future-window).

Initially assume certified barycentric uncertainty bounds and source clearances over the entire connecting interval and the relevant relative-position domain, without requiring the complete coupled dynamical existence theory of M001. Derive uniform external acceleration and spatial Lipschitz bounds while preserving common-mode gravitational cancellation. In particular, bound the nominal differential acceleration at the fixed initial relative position uniformly in time, not only at the initial epoch. Extend the construction to multiple sources and distinguish common displacement uncertainty from relative-position uncertainty; include other force and parameter uncertainties explicitly.

Assess whether the resulting certificate provides strictly better exclusion margins than both independent-error estimates and direct tidal-acceleration bounds under comparable hypotheses. Seek a nonvacuous example in which the improved certificate succeeds while simpler alternatives are inconclusive. Record negative or inconclusive comparisons as well. This conditional bridge would not itself establish full-interval trajectory existence or validate observational inputs.

The original bridge remains an open component of the [previous designated scope](https://github.com/alexodas/LeanAsteroidPairs/blob/8c3ee284fb9847bce012880a9db125d343c9266f/docs/work-in-progress.md#21-current-research-target). Quantitative feasibility and further specialist-literature assessment under [§6.5](maintenance-rules.md#65-scientific-significance-and-mathematical-distinctiveness) remain part of the development.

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

**Open objective — Adaptive multiscale Newtonian close-encounter exclusion via self-similar geometric coverings.**

Investigate hierarchical geometric representations of correlated uncertainty, distinguishing common positional displacement from relative-position uncertainty, including Ammann–Beenker octagonal quasiperiodic tilings and their silver-ratio scaling. Study the applicability of B-plane coordinates to different encounter regimes, including slow and temporarily bound encounters, and establish the conditions under which common observational displacements cancel in a shared reference frame. Distinguish cancellation by relative subtraction from any additional benefit of the geometric covering.

Derive rigorous geometric error enclosures from hierarchical cell addresses, including boundary effects and the distinction between tile types and individual cells. A first difference in symbolic addresses does not in general imply a positive lower bound on distance; nearby points may lie on opposite sides of a boundary. Establish coverage and valid cell-diameter bounds for the chosen hierarchy.

Investigate whether directional and multiscale transition statistics can identify or constrain covariance matrices under explicit statistical and sampling assumptions. Account for unobservability of true positions, possible symmetry-induced ambiguities and the difference between statistical confidence regions and deterministic certified enclosures.

Explore direction-dependent gravitational sensitivity estimates that exploit anisotropic uncertainty while preserving the [sharp common-displacement stability theorem](../README.md#112-sharp-common-displacement-stability-of-newtonian-differential-acceleration). Do not assume tangential errors are harmless or discard covariance directions without a justified bound. Coordinate this investigation with M002 and distinguish projected relative-position uncertainty from three-dimensional common-displacement uncertainty.

Compare quasiperiodic coverings with conventional Cartesian grids, adaptive quadtrees, triangular or hexagonal coverings and direct ellipsoidal enclosures. Assess their mathematical distinctiveness, certification accuracy and computational cost under comparable assumptions; prioritize the abstract coverage checker and common cell interpolation before a large tiling-specific proof development. No improvement, covariance reconstruction theorem or astronomical exclusion is assumed.

**Algorithm development.** Establish the abstract soundness theorem for finite covers and sound local predicates; instantiate it with the Newtonian bridge and other proved tests. Specify a checkable refinement certificate, including closed boundaries, actual subset relations for inherited envelopes, and unresolved-cell semantics. The conditional triangular interpolation enclosure and exact width contraction are established; evaluate tighter correlated remainders only when useful. Develop an independently checkable or Lean-verified coverage certificate for the already constructed finite rhomb-triangle substitution templates, including general domain and boundary handling. Extend the existing same-domain equal-tolerance silver-ratio/dyadic comparison to nonsymmetric scenarios, certified coverage, total evaluation and checking cost, and negative outcomes; the existing symmetric benchmark showed no advantage in vertex evaluations. Analyze convergence and termination under explicit uniform-margin and regularity hypotheses. See [§1.2.10.4](multiscale-scientific-details.md#12104-cell-interpolation-self-similarity-and-a-first-adaptive-benchmark) for the analytical motivation and initial prototile experiment. The finite square dissection and radial-angular/triangular comparisons in [§1.2.10.5](multiscale-scientific-details.md#12105-local-radial-angular-bounds-and-a-silver-ratio-dissection) provide further analytical and exact-arithmetic motivation. Use the exact recursive rhomb-triangle coverage argument and checked substitution templates from [§1.2.10.7](multiscale-scientific-details.md#12107-recursive-prototile-coverage-and-a-quantitative-precision-comparison), as the basis of the coverage certificate; global matching rules are not necessary for the finite-cover theorem. Extend the Lean-compiled conditional continuous-domain precision bracket in [§1.2.10.6](multiscale-scientific-details.md#12106-towards-a-certified-multiscale-precision-theorem) and the finite-sample and tolerance development in [§1.2.10.8](multiscale-scientific-details.md#12108-finite-samples-target-precision-and-strict-improvement) to checked cell-local coverage, certified numerical widths and a possible higher-order correlated remainder. The established angle-parametric self-similar precision result in [§1.2.10.10](multiscale-scientific-details.md#121010-generalized-self-similar-precision-with-an-explicit-angle) generalizes the octagonal result to other supplied geometric covers. Remaining work concerns cover construction, certified finite-precision implementations, disk boundary treatment and computational performance. The finite recursive experiment checks exact geometric partitions, but is not a Lean-verified Ammann–Beenker generator. No claim of superiority, novelty or real-data exclusion is made.

<!-- ROADMAP:M007 -->
### M007 — Exact extremal geometry of Newtonian differential-acceleration errors

**Open mathematical direction.** Determine when the maximum error in a Newtonian differential acceleration can be characterized exactly or certified through a lower-dimensional extremal problem. Unlike M002, which investigates sharp derivative and finite-difference inequalities, the central question here is the location and value of the maximum over an admitted uncertainty set. Unlike M006, this objective is not an end-to-end dynamical exclusion algorithm. It can supply sharper local predicates to that programme. The first theorem below is now the designated target in [§2.1](work-in-progress.md#21-current-research-target); the broader extremal-geometry programme remains open.

Let g(x) = −μx/‖x‖³, with μ = GMₛ ≥ 0, and let x₁ and x₂ be nominal nonzero Cartesian positions. For a nonempty compact joint displacement set K in Euclidean six-space, assume xᵢ + δᵢ remains nonzero throughout K (i = 1,2). Define Aᵢ(δᵢ) = g(xᵢ + δᵢ) − g(xᵢ) and the target maximum

    S = max_((δ₁,δ₂) ∈ K) ‖A₂(δ₂) − A₁(δ₁)‖.

All norms are Euclidean. S has units of acceleration. A supplied compact domain must have a justified physical interpretation; statistical covariance alone does not establish a deterministic enclosure.

**Candidate reductions and exact cases.**

- [ ] Establish boundary reduction from harmonicity of the Newtonian field away from the source: the squared residual norm is subharmonic in the three common-displacement coordinates, and also in the six independent displacement coordinates. For the closure of a bounded open region without singularities on the closure, seek equality of the maximum over the region and its boundary. For a product of two full three-dimensional balls, apply the principle separately to each factor to reduce to a product of two spheres. For a full-dimensional correlated ellipsoid, investigate reduction to its five-dimensional boundary. Do not apply a full-space harmonic maximum principle automatically to planar or rank-deficient domains. Treat zero-radius factors separately. The underlying maximum principle is classical; investigate Newtonian-specific consequences.
- [ ] Classify extremizing displacement directions and exact maximum values for radial and symmetric tangential pairs under common spherical uncertainty. In particular, with x₁ = (−a,b,0), x₂ = (a,b,0), a,b > 0, and a common ball of radius ε < √(a²+b²), investigate when the inward radial displacement (0,−ε,0) attains S. The error at that displacement is 2μa |(a²+(b−ε)²)^(−3/2) − (a²+b²)^(−3/2)|; for ε < b the expression inside the absolute value is nonnegative. Determine explicit sufficient conditions, transitions to oblique extrema and counterexamples; do not assume that a small-uncertainty asymptotic direction gives the exact maximum at finite ε.
- [ ] Investigate spectral certificates for small general uncertainties. Use the nominal differential Jacobian and its singular directions to obtain a first analytic enclosure, and use M002 derivative bounds to control nonlinear corrections. Analyze the effect of singular-value multiplicity and spectral gaps before claiming higher-order enclosure widths; extend to full-rank and rank-deficient joint ellipsoids separately.
- [ ] For independent individual uncertainty regions, establish the exact support-function reduction below, its algebraic evaluation for balls and its certified outer angular enclosure. Preserve correlations in general joint regions; separability of support values requires a product domain and must not be inferred from marginal uncertainty regions.
- [ ] Compare exact special cases, algebraic support evaluations, derivative-based certificates and existing geometric multiscale enclosures on the same admitted domains. Investigate sharpness of the angular enclosure for Newtonian residual sets, not just its universal validity for arbitrary compact sets. Assess novelty against potential theory, support-function optimization, certified polynomial root isolation and validated numerics. The general identities alone are not originality claims.

**Candidate algebraic support evaluation.** For independent compact regions K₁ and K₂, define Hᵢ(u) = max_(δᵢ ∈ Kᵢ) ⟨u,Aᵢ(δᵢ)⟩ for a unit vector u. Investigate the exact identity

    S = max_(‖u‖=1) [H₂(u) + H₁(−u)].

This follows as a candidate by interchanging maxima over compact sets and using the Euclidean dual norm. For Kᵢ a ball of radius ε centered at zero with 0 < ε < r = ‖xᵢ‖, let c = ⟨u,xᵢ/r⟩, w = √(1−c²), and let t be the cosine of the angle between a boundary displacement and the nominal radial direction. Boundary reduction and optimization over the azimuth suggest

    Hᵢ(u) = μ max_(−1 ≤ t ≤ 1) [
        c/r² + (−c(r+εt) + εw√(1−t²)) /
               (r²+ε²+2rεt)^(3/2) ].

For −1 < t < 1, the candidate stationarity equation is

    c(2r²−ε²+rεt)√(1−t²)
        = w[(r²+ε²)t + 3rε − rεt²].

Squaring gives a polynomial of degree at most four. Establish a finite evaluation algorithm using the endpoints t = ±1 and the real roots in (−1,1) that satisfy the original unsquared equation. Handle vanishing transverse projection w, repeated roots, zero uncertainty, zero source mass and any degenerate polynomial explicitly. Validate root isolation and function evaluation with outward bounds, not only floating-point root estimates.

**Candidate planar reduction for independent spherical uncertainties.** For μ > 0 and independent balls of radii 0 < εᵢ < rᵢ = ‖xᵢ‖, investigate whether the outer support maximum can always be attained by a unit direction u in the plane spanned by x₁ and x₂. If the nominal radii are collinear, choose any plane containing their line. This would be a consequence of the optimization, not a physical assumption restricting the displacements. Seek also a maximizing pair of displacements in that plane by choosing the azimuth of each individual support maximizer there.

The proposed proof starts with a single body at nominal radius r, with a spherical displacement boundary of radius ε < r. Let R = ‖x + δ‖ be its perturbed radius. The squared individual acceleration error on that boundary is

    E²(R) = μ²[1/R⁴ + 1/r⁴ − (R² + r² − ε²)/(R³r³)],
    d(E²)/dR = μ²[R³ + 3(r²−ε²)R − 4r³]/(r³R⁵).

The numerator is strictly increasing for positive R. Thus no local maximum on the displacement sphere can occur at an interior radial value r−ε < R < r+ε: the only possible local maxima are at the radial poles. Justify separately that no nonzero local maximum occurs inside the displacement ball, using the invertibility of the Jacobian of g away from zero. The image of the displacement ball contains a neighborhood of zero in acceleration-error space when μ and ε are positive. If an individual support function has a local maximum at an output direction u, any supporting error vector must equal Hᵢ(u)u: variation of u on the unit sphere otherwise increases its projection. Such a vector must itself locally maximize the error norm (nearby nonzero error vectors define nearby directions). Therefore investigate the exclusion of nonaxial local maxima of the individual support as a function of its radial cosine. For noncollinear nominal radii, the map u ↦ (⟨u,x₁/r₁⟩,⟨u,x₂/r₂⟩) is locally open on each hemisphere off the nominal plane. At a local maximum of H₂(u)+H₁(−u) there, independent local variation of the two cosines would require two nonaxial individual local maxima, a contradiction. Handle collinearity by axial symmetry, and zero uncertainty or zero μ directly. Prove the compactness, local-maximality and azimuth arguments explicitly. For arbitrary correlated regions or anisotropic uncertainties this reduction is not asserted.

If established, the outer maximization becomes a single periodic angular problem. Choose an orthonormal basis v₁,v₂ of the nominal plane, set u(φ)=cos(φ)v₁+sin(φ)v₂, and maximize H₂(u(φ))+H₁(−u(φ)) for 0 ≤ φ ≤ 2π. The inner support evaluations remain the quartic candidate above. Investigate certified evaluation with N ≥ 3 uniformly spaced output directions: their in-plane angular covering radius is π/N, giving the candidate enclosure L ≤ S ≤ L/cos(π/N). For prescribed relative width τ > 0 relative to positive L, N ≥ max(3, ceil(π/arccos(1/(1+τ)))) suffices with exact support values. Distinguish this outer discretization guarantee from numerical errors in evaluating the inner support values.

**Candidate first theorem — Sharp minimum enclosing ball of the Newtonian acceleration image and exact collinear differential-error maxima.** This proposed theorem is the designated first formalization scope for M007; see [§2.1](work-in-progress.md#21-current-research-target). Its conclusions remain open until verified. Let μ > 0, x be a nonzero Euclidean three-vector, r = ‖x‖, n = x/r, and 0 < ε < r. Define G = {g(y) : ‖y−x‖ ≤ ε}, and k = r²−ε² > 0. Investigate the following exact geometric characterization:

    C = −[μ(r²+ε²)/k²] n,
    ρ = 2μεr/k²,
    G ⊆ closedBall(C, ρ).

Prove that the only contact points of G with the boundary of this ball are g((r−ε)n) and g((r+ε)n), which are C−ρn and C+ρn, respectively. Their distance is 2ρ. Consequently the diameter of G is exactly 2ρ, and closedBall(C,ρ) is its unique minimum-radius enclosing Euclidean ball: any other enclosing ball must contain both antipodal contact points, and the parallelogram identity proves uniqueness at the minimum radius. The zero-mass and zero-uncertainty cases reduce to singleton images and should be handled separately. No convexity or equality of G with the enclosing ball is asserted.

**Candidate elementary proof.** For y in the positional ball, put R = ‖y‖. The triangle and reverse-triangle inequalities give 0 < r−ε ≤ R ≤ r+ε. The squared positional distance gives 2⟨x,y⟩ ≥ R²+k. Expanding the squared acceleration distance and using this inner-product inequality yields

    r k² R⁴ (‖g(y)−C‖²−ρ²)/μ²
      ≤ r k² + r R⁴ − (r²+ε²)R(R²+k)
      = (r−ε−R)(r+ε−R)(rR²+kR+rk) ≤ 0.

The polynomial factorization is an algebraic identity. The last factor is strictly positive, so equality requires an endpoint radial value; characterize y at those endpoints using equality in the positional norm inequalities. This argument uses only Euclidean inner products and real algebra, not a discretization, a Taylor approximation or an assumed convex acceleration image. Investigate formalizing it on the existing PhysicalVec3 and physicalNewtonianAcceleration definitions, with a possible generalization to real inner-product spaces as supporting mathematics.

**Candidate two-body consequences.** For each nonzero nominal xᵢ with 0 < εᵢ < rᵢ = ‖xᵢ‖, let nᵢ = xᵢ/rᵢ, let ρᵢ be the preceding radius, and define the inward center shift magnitude

    bᵢ = μ εᵢ²(3rᵢ²−εᵢ²)/(rᵢ²(rᵢ²−εᵢ²)²).

Then Aᵢ(δᵢ) is enclosed by the ball with center −bᵢ nᵢ and radius ρᵢ, and the two radial contact errors are −(ρᵢ+bᵢ)nᵢ and (ρᵢ−bᵢ)nᵢ. For any nonempty compact K contained in the product of the two displacement balls, investigate the upper bound

    S ≤ U = ρ₁+ρ₂+‖b₁n₁−b₂n₂‖.

The upper bound does not require independent displacements. For the full independent product, investigate exact equality S = U if and only if the nominal radial unit vectors are collinear, assuming μ > 0 and both εᵢ > 0. In particular S = ρ₁+ρ₂+|b₁−b₂| for n₁ = n₂ and S = ρ₁+ρ₂+b₁+b₂ for n₁ = −n₂. For noncollinear nominal directions, compact attainment, the contact-point characterization and equality in the triangle inequality should imply S < U. For zero individual uncertainty or zero μ, handle the equality statement separately. No coplanarity of orbital trajectories is assumed: only the instantaneous Cartesian positions enter the result.

For the full product, let L be the maximum norm of the four differences of the two radial contact errors (two choices per body), so L ≤ S ≤ U. For θ = arccos⟨n₁,n₂⟩ in [0,π), define Q = ρ₁+ρ₂+|b₁−b₂|. Investigate the explicit near-alignment estimates

    L ≥ Q cos(θ/2),
    U ≤ Q + 2 min(b₁,b₂) sin(θ/2),
    U/L − 1 ≤ [1 + (2 min(b₁,b₂)/Q) sin(θ/2)]/cos(θ/2) − 1.

The lower bound uses the radial pole combination with magnitudes whose sum is Q and the identity for the norm of the sum of two vectors at angle θ. The upper bound follows by decomposing the difference of the center shifts and using ‖n₁−n₂‖ = 2 sin(θ/2). Since bᵢ/ρᵢ = εᵢ(3rᵢ²−εᵢ²)/(2rᵢ³), investigate the resulting joint small-angle and small-relative-uncertainty width estimates, without assuming that independent uncertainty represents a common displacement. For correlated domains, the four radial combinations may not be admitted, so the lower bound is not asserted unless admissibility is established.

**Assessment and verification plan.** Prioritize the single-image inclusion, the two contact points and the sharp minimum-radius property as elementary supporting results; then prove the two-body universal bound, exact collinear cases, strict noncollinear inequality and explicit four-evaluation near-alignment enclosure. Determine whether the full two-body statement with sharp geometry and a quantitative enclosure is a scientifically distinctive contribution; compare against the original independent-error triangle bound, linearized tidal estimates with rigorously controlled nonlinear errors, and validated support optimization. Investigate relevant literature on radial power maps, inversion, geometric range enclosures and gravitational uncertainty. A preliminary derivation or numerical experiment does not establish originality, a verified Lean theorem, or astronomical performance. Retain the planar support-reduction programme as a complementary higher-precision objective when the elementary enclosure is insufficient.

**Candidate exact independent-error benchmark.** For the same independent balls, define Mᵢ = μ[(rᵢ−εᵢ)^(−2)−rᵢ^(−2)], with Mᵢ = 0 if εᵢ = 0. Establish that each individual maximum error norm equals Mᵢ, using the radial inward displacement for equality and integration of the field Jacobian norm along a displacement for the upper bound. For μ > 0 and εᵢ > 0, investigate uniqueness of that inward maximizer by the strict reverse-triangle inequality along non-inward paths. Consequently S ≤ M₁+M₂, with equality for nominal unit radial directions that are opposite. For both radii of uncertainty positive and μ > 0, investigate the converse using compact attainment, uniqueness of the individual norm maxima and equality in the triangle inequality. If a body has zero uncertainty, the remaining individual maximum is exact for any nominal orientation. These finite-uncertainty cases provide benchmarks for the support solver, not claims about physical asteroid populations.

**Candidate angular certification.** For a finite nonempty set U of unit output directions with angular covering radius at most α < π/2 (α measured in radians), define L = max_(u ∈ U) [H₂(u) + H₁(−u)]. When the support values are exact, investigate

    L ≤ S ≤ L/cos(α).

For certified intervals for support values, replace the lower and upper occurrences of L by the respective maxima of their lower and upper endpoints. The multiplicative gap is controlled by the output angular resolution, rather than a volumetric six-dimensional mesh; the internal support computations must still be certified. For a correlated K, the corresponding joint support H(u) = max_((δ₁,δ₂) ∈ K) ⟨u,A₂(δ₂) − A₁(δ₁)⟩ can be used without separability; the same angular argument is a candidate, but it does not solve the inner joint optimization.

Background mathematical tools include the classical harmonic maximum principle and the support-function framework in [Closest Farthest Widest](https://pmc.ncbi.nlm.nih.gov/articles/PMC12393779/). Establish the precise Newtonian-specific contribution and its limitations before any claim of novelty or research-level significance.

<!-- ROADMAP:M004 -->
### M004 — Existential encounter witnesses

**Deferred, separate research direction.**

- [ ] Define and verify existential witnesses consisting of an admitted scenario, an actual solution and an event time in the specified window.
- [ ] Keep geometric close approach, modeled collision and close-and-slow events distinct. A certified close-and-slow event does not establish common ancestry without a justified physical formation model.
- [ ] Do not interpret non-exclusion, an inconclusive certificate or an unvalidated sampled clone as an existential witness.

The active roadmap is a plan, not a record of acquired results. The designated target and any verified intermediate results belong in [Chapter 2](work-in-progress.md#2-work-in-progress). Permanent scientific and verification records belong in Chapters 1 and 4. Earlier roadmap versions remain available through the [historical record](research-roadmap-history.md).
