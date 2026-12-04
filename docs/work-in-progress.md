## 2. Work in progress

[↑ Back to table of contents](../README.md#table-of-contents)

### 2.1. Current research target

**Sharp differential stability bounds for Newtonian gravitational fields**

**Milestone:** [M002 — Certified gravitational bounds and dynamical response](research-roadmap.md#m002--certified-gravitational-bounds-and-dynamical-response).

**Status:** Designated by the project lead on 4 December 2026. The three main statements below remain proposed proof objectives. The first formally verified preparatory results are recorded in §2.2; no complete A–B–C theorem or numerical application has yet been verified.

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

#### 2.2.1. Twice differentiable Newtonian field and sharp diagonal geometry

The first verified development step for A separates the regularity of the actual field from the Euclidean algebra needed to estimate its second derivative. All four declarations below have compiled in Lean with the pinned Mathlib dependency. They are intermediate results for the current target, not independently selected Comparator statements.

**A.1 — Twice continuous differentiability.** For any real gravitational parameter μ and nonzero source-relative position r in physical three-dimensional Euclidean space, the actual field g₀(r) = (−μ/‖r‖₂³)r is C² at r (twice continuously differentiable). This follows from smoothness of the Euclidean norm away from zero, the nonvanishing denominator and scalar multiplication of the identity map. The regularity claim needs no sign restriction on μ; physical source parameters are nonnegative. It does not assert regularity at the singularity. For a source at z the relative position is r = x − z.

Formal declaration: `AsteroidPairs.physicalNewtonianAcceleration_contDiffAt_two` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**A.2 — Exact squared norm of the normalized diagonal candidate.** Let n be a unit radial vector, u any unit input vector, and a = ⟨n,u⟩ their real Euclidean inner product. Define the dimensionless vector expression

    H(n,u) = 2au + (1 − 5a²)n.

The verified identity is

    ‖H(n,u)‖₂² = 1 − 2a² + 5a⁴.

Expanding the squared norm by the Euclidean inner product reduces the claim to an exact scalar polynomial identity. No derivative identification is assumed.

Formal declaration: `AsteroidPairs.newtonianSecondDiagonal_norm_sq` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**A.3 — Uniform diagonal upper bound.** Under the same unit-vector hypotheses, the Cauchy–Schwarz inequality gives |a| ≤ 1. Consequently a² ≤ 1 and a²(1 − a²) ≥ 0; the polynomial in A.2 is at most 4. Lean verifies

    ‖H(n,u)‖₂ ≤ 2.

This is a physical Euclidean norm bound, not a Cartesian maximum-norm estimate.

Formal declaration: `AsteroidPairs.newtonianSecondDiagonal_norm_le_two` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**A.4 — Radial attainment.** Choosing u = n gives a = 1 and H(n,n) = −2n. For any unit n, the verified norm of 2n + (1 − 5)n is exactly 2. Together with A.2–A.3, this supplies a radial equality witness for the normalized diagonal bound.

Formal declaration: `AsteroidPairs.newtonianSecondDiagonal_norm_radial` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**Scope and remaining mathematical bridge.** The expected diagonal formula for the actual second derivative at a nonzero source-relative position r is D²g₀(r)[u,u] = (3μ/‖r‖₂⁴)H(n,u) for n = r/‖r‖₂ and unit u. This formula remains to be verified. The bound 2 and its radial witness would then give the candidate coefficient 6 on diagonal unit inputs for positive μ. To obtain the full operator norm in A, the actual derivative (now identified in §2.2.3) must be connected to the normalized diagonal formula, and the bound extended rigorously to two independently chosen unit inputs using symmetry, polarization and the parallelogram identity (or an equivalent norm-faithful argument). The present results do not prove A in full, B, C or any astronomical error certificate. Verification evidence is recorded in [§4.3.2](building-and-verification.md#432-historical-verification-record).

#### 2.2.2. Exact first Fréchet derivative in physical Euclidean space

The next verified step identifies the tidal derivative of the actual physical field, without a change of norm or an assumption equating it with a candidate tensor. Let r = x − z be the source-relative position vector, with r ≠ 0, let R = ‖r‖₂ be its positive length, and let u be an arbitrary vector in physical three-dimensional Euclidean space. Here R is a local radial-distance notation, not an encounter radius. The scalar μ is the source gravitational parameter (μ = μₛ in §2.1); the analytic identities hold for any real μ, including zero, though the physical parameter is nonnegative.

**A.5 — Derivative of the Euclidean norm.** Define N(r) = ‖r‖₂. At every nonzero r its Fréchet derivative is the continuous linear functional

    DN(r)[u] = ⟨r,u⟩ / R.

Here ⟨·,·⟩ denotes the real Euclidean inner product. The proof differentiates the squared norm and composes with the square-root derivative at the positive squared radius. This is a derivative in the physical Euclidean norm, not the Cartesian supremum norm.

Formal declaration: `AsteroidPairs.physicalNorm_hasFDerivAt` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**A.6 — Derivative of the inverse-cube radial coefficient.** Define c(r) = −μ/R³, the scalar coefficient multiplying the position in g₀(r) = c(r)r. The exact Fréchet derivative satisfies

    Dc(r)[u] = (3μ/R⁵)⟨r,u⟩.

This follows from A.5 and the scalar quotient and chain rules away from the zero radius.

Formal declaration: `AsteroidPairs.physicalNewtonianRadialCoefficient_fderiv` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**A.7 — Actual Newtonian tidal derivative.** Applying the scalar-vector product rule to g₀ gives, for every nonzero r and arbitrary u,

    Dg₀(r)[u] = −(μ/R³)u + (3μ/R⁵)⟨r,u⟩r.

Equivalently, writing n = r/R for the unit radial vector, the expression is (μ/R³)(3⟨n,u⟩n − u). This latter expression describes the radial and transverse structure of the same operator; the formal declaration establishes the preceding formula directly for the actual Fréchet derivative in physical Euclidean space. It supplies the analytic foundation for differentiating the tidal operator in A and for the global comparison of tidal operators in B. For a fixed source z, the derivative of the spatial translation x ↦ x − z is the identity; §2.1 retains the general source-centered statement.

Formal declaration: `AsteroidPairs.physicalNewtonianAcceleration_fderiv_full` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**Verification and limitations.** A.5–A.7 compiled successfully with the pinned Lean and Mathlib versions. Their compilation evidence is recorded in [§4.3.2](building-and-verification.md#432-historical-verification-record). These are not individually Comparator-selected results. The actual tidal operator has subsequently been differentiated on arbitrary inputs in §2.2.3. The next mathematical obligation is to identify its unit diagonal with A.2–A.4. The full second-derivative norm, its global two-point counterpart and the finite differential-displacement inequality remain open.

#### 2.2.3. Exact second Fréchet derivative in physical Euclidean space

The actual first derivative is now differentiated in its continuous-linear-operator space. Let r ≠ 0 be the source-relative position, R = ‖r‖₂ its positive length, μ the gravitational parameter, and u and v arbitrary physical Euclidean vectors. The notation D²g₀(r)[u,v] below means that the Jacobian is differentiated in direction v and the resulting linear map is evaluated at u. The analytic identities hold for any real μ.

**A.8 — Derivative of the inverse-fifth coefficient.** For b(r) = 3μ/R⁵, the actual Fréchet derivative is the continuous linear functional

    Db(r)[v] = −(15μ/R⁷)⟨r,v⟩.

The proof uses the Euclidean norm derivative A.5 and the scalar quotient and chain rules.

Formal declaration: `AsteroidPairs.physicalNewtonianInverseFifth_hasFDerivAt` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**A.9 — Differentiability of the tidal operator.** The function r ↦ Dg₀(r), with values in continuous linear maps from physical Euclidean space to itself, is differentiable at every r ≠ 0. This follows from the C² result A.1 by Mathlib's regularity theorem for the Fréchet derivative.

Formal declaration: `AsteroidPairs.physicalNewtonianAcceleration_fderiv_differentiableAt` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**A.10 — Evaluation commutes with differentiation at a fixed input.** For fixed u, differentiating r ↦ Dg₀(r)[u] in direction v gives the evaluation of the actual nested Fréchet derivative at v and u. The proof uses A.9 and the continuous-linear-map evaluation derivative, keeping u constant.

Formal declaration: `AsteroidPairs.physicalNewtonianAcceleration_secondFDeriv_eval` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**A.11 — Differentiation of the evaluated Jacobian.** On a neighborhood of each nonzero r the formula A.7 holds, since that neighborhood can be chosen to avoid the singularity. Differentiating its two terms with A.5, A.6, A.8 and the product rules gives the vector expression

    b(r)⟨r,v⟩u
      + (b(r)⟨r,u⟩v
      + (b(r)⟨u,v⟩ − (15μ/R⁷)⟨r,u⟩⟨r,v⟩)r).

The local agreement is used explicitly, rather than assuming a globally differentiable field at zero.

Formal declaration: `AsteroidPairs.physicalNewtonianAcceleration_fderiv_apply_fderiv` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**A.12 — Actual second derivative.** Combining A.10 and A.11 identifies the nested Fréchet derivative itself, on arbitrary independent inputs:

    D²g₀(r)[u,v] =
        (3μ/R⁵)(⟨r,v⟩u + ⟨r,u⟩v + ⟨u,v⟩r)
        − (15μ/R⁷)⟨r,u⟩⟨r,v⟩r.

The displayed grouped form is the algebraic rearrangement of the expression in A.11, which is the form of the Lean declaration. In particular it exhibits the symmetry in u and v. The derivative is taken with the physical Euclidean norm throughout, not a Cartesian maximum-norm representation.

Formal declaration: `AsteroidPairs.physicalNewtonianAcceleration_secondFDeriv_full` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**Remaining scope.** The second derivative has now been identified. For n = r/R and ‖u‖₂ = 1, the diagonal formula should reduce to (3μ/R⁴)H(n,u) from A.2. The remaining proof of A must formally connect these expressions, establish the symmetry needed for polarization (or use an equivalent bilinear argument), extend the sharp bound from the diagonal to arbitrary inputs and show radial attainment in the actual operator norm. A.8–A.12 have compiled in Lean, but are not individually Comparator-selected; see [§4.3.2](building-and-verification.md#432-historical-verification-record). No full operator norm equality, global tensor stability, differential-force stability or astronomical certificate is yet established.
