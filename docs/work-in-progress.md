## 2. Work in progress

[↑ Back to table of contents](../README.md#table-of-contents)

### 2.1. Current research target

**Sharp differential stability bounds for Newtonian gravitational fields**

**Milestone:** [M002 — Certified gravitational bounds and dynamical response](research-roadmap.md#m002--certified-gravitational-bounds-and-dynamical-response).

**Status:** Designated by the project lead on 4 December 2026. All statements in this section are proposed proof objectives, not acquired formal results. No new proof or numerical application has yet been verified.

**Scientific question.** How strongly can a common displacement of two bodies relative to a gravitational source change their exact differential acceleration, and what is the least universal dimensionless coefficient for such a bound? Can the sharp spatial variation of the tidal tensor be controlled by clearance at the two evaluation points alone, even when their connecting segment passes through an excluded region?

The aim is to preserve the cancellation of common gravitational accelerations in rigorous error bounds for both asteroid–asteroid and asteroid–planet systems. This is a self-contained spatial theorem about an exact point-source field, not a dynamical encounter-exclusion theorem.

**Definitions.** Work in three-dimensional real Euclidean space. Write ‖·‖₂ for the Euclidean vector norm. Let z be a source position, G ≥ 0 the gravitational constant, M ≥ 0 the source mass and μₛ = GM its gravitational parameter (length cubed per time squared). Away from z, define the gravitational acceleration field

    g(x) = −μₛ (x − z) / ‖x − z‖₂³.

Write Dg(x) for its first Fréchet derivative, a linear map (the tidal tensor), and D²g(x) for its second Fréchet derivative, a symmetric bilinear map. The notation ‖·‖ₒₚ denotes the induced Euclidean operator norm, taking the supremum of the output norm over input vectors of norm at most one, independently for each input of a multilinear map. The first derivative has units of inverse time squared; the second has units of inverse length times inverse time squared.

**A — Exact local second-derivative norm.** For every x ≠ z, prove, with r = ‖x − z‖₂,

    ‖D²g(x)‖ₒₚ = 6μₛ/r⁴.

For μₛ > 0, establish equality by radial input directions. This should control the actual Fréchet derivative, not only a separately defined candidate tensor.

**B — Sharp global tidal-tensor stability.** For each clearance d > 0 and all x and y with ‖x − z‖₂ ≥ d and ‖y − z‖₂ ≥ d, prove

    ‖Dg(x) − Dg(y)‖ₒₚ ≤ (6μₛ/d⁴) ‖x − y‖₂.

The straight segment between x and y need not maintain clearance d and may pass through z. This is a global estimate on a nonconvex exterior domain. Prove that for each positive μₛ and d, no smaller dimensionless coefficient works for all such points. Radially aligned points approaching the boundary are the intended sharpness witness. No mean-value argument through the excluded region is permitted.

**C — Sharp stability of the exact differential acceleration under common displacement.** Let x₁ and x₂ be the two body positions, q = x₂ − x₁ their separation vector, and δ a common displacement relative to the source. Define the differential acceleration before and after the displacement by

    A = g(x₂) − g(x₁),
    Aδ = g(x₂ + δ) − g(x₁ + δ).

Assume that every point on each of the two straight segments joining x₁ to x₂ and x₁ + δ to x₂ + δ is at distance at least d > 0 from z. No clearance is required on the segments joining corresponding points of the two configurations or on the swept region between the pair segments. Prove

    ‖Aδ − A‖₂ ≤ (6μₛ/d⁴) ‖q‖₂ ‖δ‖₂.

Prove that 6 is the least universal coefficient over all admissible configurations for each positive μₛ and d, using nonzero radial pair separations and common displacements tending to zero. A common shift of the source is equivalent to an opposite shift of both evaluation points relative to it. If Q ≥ ‖q‖₂ and ε ≥ ‖δ‖₂ are nonnegative length bounds, the resulting estimate is 6μₛQε/d⁴, an acceleration. Optimality is asserted for the bound with the actual two lengths, not for each arbitrary choice of loose upper bounds Q and ε.

**Intended proof strategy.** Work in physical Euclidean coordinates, bridging to the existing Cartesian representation only through proved norm-faithful maps. For A, derive the actual second derivative and use its symmetry, diagonal estimates and polarization. For B, exploit the explicit radial and transverse structure of the first derivative, reducing its difference to a symmetric operator on the plane spanned by the two radial directions (with separate treatment of collinear directions). Compare its eigenvalue bounds with the Euclidean distance between the evaluation points. Use a one-sided radial limit for the sharp lower bound. For C, express each differential acceleration by integration of the tidal tensor along its own safe pair segment. Apply B pointwise to corresponding points on those two segments; their common displacement is δ. Use a radial mixed finite-difference limit for optimality. This is a prospective proof route and must be checked in Lean.

**Scientific context and assessment.** Gravitational gradient tensors and higher derivatives of the Newtonian potential are classical; for relevant background see [Gravitational gradients by tensor analysis with application to spherical coordinates](https://research.unipd.it/handle/11577/2265960) and [Higher-order gravitational potential gradients for geoscientific applications](https://www.sciencedirect.com/science/article/pii/S0012825219301709). The proposed mathematical contribution is the combination of exact Euclidean sharpness, endpoint-only global tensor stability, and its finite differential consequence preserving the separation factor. Prior-work assessment is preliminary; no claim of novelty or publication relevance is established. The previously registered sharp Cartesian acceleration-field coefficient in the [separate Palomar entry](https://palomar-registry.org/entry?id=PALOMAR-2026-11-19-000007&version=1) concerns a different derivative order and norm. It is not a premise or substitute for this result.

**Relevance to the research programme.** The factor ‖q‖₂ in C is important for nearby bodies affected by a distant common source. After verifying the theorem, investigate source-by-source sums and a rigorous comparison with independent acceleration-error bounds, using scales motivated by UM26–RN221 and a complementary asteroid–planet configuration. These illustrative comparisons must not be interpreted as measured ephemeris uncertainties or certified astronomical encounters. The theorem supplies a spatial ingredient for later barycentric–relative residual and response bounds, not whole-interval existence, observational input certification, or an end-to-end exclusion. NG histories are not part of this point-source theorem and must be handled separately in the dynamical model. A subsequent selection for independent comparison or external submission requires separate assessment and decision.

### 2.2. Intermediate results

No intermediate results for this research target have yet been formally verified.
