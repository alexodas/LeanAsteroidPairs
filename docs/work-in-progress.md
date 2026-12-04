## 2. Work in progress

[↑ Back to table of contents](../README.md#table-of-contents)

### 2.1. Current research target

**Sharp differential stability bounds for Newtonian gravitational fields**

**Milestone:** [M002 — Certified gravitational bounds and dynamical response](research-roadmap.md#m002--certified-gravitational-bounds-and-dynamical-response).

**Status:** Designated by the project lead on 4 December 2026. Component A is verified in full (A.22 in §2.2.5), including the exact induced Euclidean norm for an arbitrary fixed source position and radial attainment in source-relative coordinates. Component B is verified in full (B.14 in §2.2.8 and B.19 in §2.2.9), including endpoint-only clearance and universal optimality for every positive source parameter and clearance. Statement C remains a proof objective; no complete A–B–C theorem or numerical application has yet been verified.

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

**Intended proof strategy.** Work in physical Euclidean coordinates, bridging to the existing Cartesian representation only through proved norm-faithful maps. For A, derive the actual second derivative and use its symmetry, diagonal estimates and polarization. For B, exploit the explicit radial and transverse structure of the first derivative. The verified development uses weighted radial reflections and a Gram inequality instead of explicit planar diagonalization, including collinear directions without a separate basis construction. Combine the resulting radial-angular bound with the Euclidean distance between the evaluation points. Use a one-sided radial limit for the sharp lower bound. For C, express each differential acceleration by integration of the tidal tensor along its own safe pair segment. Apply B pointwise to corresponding points on those two segments; their common displacement is δ. Use a radial mixed finite-difference limit for optimality. This is a prospective proof route and must be checked in Lean.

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

**Scope and remaining mathematical bridge.** The expected diagonal formula for the actual second derivative at a nonzero source-relative position r is D²g₀(r)[u,u] = (3μ/‖r‖₂⁴)H(n,u) for n = r/‖r‖₂ and unit u. The identification and extension to the full operator norm have subsequently been proved in §2.2.4, using symmetry, polarization and the parallelogram identity. These results do not by themselves establish B, C or an astronomical error certificate. Verification evidence is recorded in [§4.3.2](building-and-verification.md#432-historical-verification-record).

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

**Verification and limitations.** A.5–A.7 compiled successfully with the pinned Lean and Mathlib versions. Their compilation evidence is recorded in [§4.3.2](building-and-verification.md#432-historical-verification-record). These are not individually Comparator-selected results. The actual tidal operator has subsequently been differentiated on arbitrary inputs in §2.2.3. The unit-diagonal identification and full second-derivative norm are established in §2.2.4; the global two-point and finite differential-displacement estimates remain open.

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

**Remaining scope.** The second derivative has now been identified. For n = r/R and ‖u‖₂ = 1, the diagonal formula should reduce to (3μ/R⁴)H(n,u) from A.2. These steps have now been verified in §2.2.4, giving the full sharp operator norm in source-relative coordinates. A.8–A.12 have compiled in Lean, but are not individually Comparator-selected; see [§4.3.2](building-and-verification.md#432-historical-verification-record). The global tensor stability, differential-force stability and astronomical certification remain open.

#### 2.2.4. Exact induced Euclidean norm of the second derivative

Let r ≠ 0, R = ‖r‖₂, μ ≥ 0, and let B = D²g₀(r) denote the actual second Fréchet derivative, represented as a continuous linear map into continuous linear maps. Its nested operator norm is the induced bilinear norm on independently chosen unit inputs. The following declarations complete the sharp norm calculation in source-relative coordinates.

**A.13 — Unit radial direction.** The normalized vector n = r/R satisfies ‖n‖₂ = 1 for every nonzero r.

Formal declaration: `AsteroidPairs.physicalUnitDirection_norm` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**A.14 — Actual diagonal formula.** For a unit vector u and a = ⟨n,u⟩, substitution of A.12 gives

    B[u,u] = (3μ/R⁴)(2au + (1 − 5a²)n).

This identifies the dimensionless expression of A.2 with the actual derivative.

Formal declaration: `AsteroidPairs.physicalNewtonianAcceleration_secondFDeriv_diagonal` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**A.15 — Symmetry.** The actual second derivative satisfies B[u,v] = B[v,u] for arbitrary u and v, by the explicit formula A.12.

Formal declaration: `AsteroidPairs.physicalNewtonianAcceleration_secondFDeriv_symmetric` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**A.16 — Unit-diagonal bound.** Combining A.3 and A.14 yields ‖B[u,u]‖₂ ≤ 6μ/R⁴ whenever ‖u‖₂ = 1.

Formal declaration: `AsteroidPairs.physicalNewtonianAcceleration_secondFDeriv_diagonal_le` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**A.17 — From a diagonal bound to the full operator norm.** For any symmetric continuous bilinear map T from two physical Euclidean inputs to a physical Euclidean output, suppose C ≥ 0 bounds ‖T[u,u]‖₂ for every unit u. Homogeneity gives ‖T[w,w]‖₂ ≤ C‖w‖₂² for every w, including zero. Polarization gives

    4T[u,v] = T[u+v,u+v] − T[u−v,u−v].

For unit u and v, the Euclidean parallelogram identity gives ‖u+v‖₂² + ‖u−v‖₂² = 4. The triangle inequality and the homogeneous diagonal estimate therefore give ‖T[u,v]‖₂ ≤ C. Applying the continuous linear operator-norm bound to each input yields ‖T‖ₒₚ ≤ C. This argument introduces no additional numerical factor.

Formal declaration: `AsteroidPairs.physicalSymmetricBilinear_opNorm_le_of_diagonal` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**A.18 — Actual radial attainment.** For the unit radial vector n, A.14 gives B[n,n] = −(6μ/R⁴)n, so its Euclidean norm is exactly 6μ/R⁴. The Lean declaration verifies the norm equality, including μ = 0.

Formal declaration: `AsteroidPairs.physicalNewtonianAcceleration_secondFDeriv_radial_norm` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**A.19 — Exact operator norm.** A.15–A.17 imply the upper bound; A.18 supplies a unit-input lower bound of the same value. Thus

    ‖D²g₀(r)‖ₒₚ = 6μ/R⁴.

The norm here is that of the actual nested Fréchet derivative in three-dimensional real Euclidean space, not a norm of a separately defined tensor. This proves the sharp local norm calculation at every nonsingular source-relative position. The explicit spatial translation to an arbitrary source location is established in §2.2.5.

Formal declaration: `AsteroidPairs.physicalNewtonianAcceleration_secondFDeriv_opNorm` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

A.13–A.19 have been compiled with the pinned Lean and Mathlib versions; see [§4.3.2](building-and-verification.md#432-historical-verification-record). They have not been independently selected for Comparator. The local norm equality alone does not imply B by a straight-segment mean-value argument because the exterior domain is nonconvex. B and C require separate proofs.

#### 2.2.5. Exact local norm for an arbitrary fixed source

Let z be a fixed source position and g(x) = g₀(x − z). The following results transfer the actual derivatives of the source-relative field to physical observation coordinates.

**A.20 — Translation of the first derivative.** The derivative of the translated field is Dg(x) = Dg₀(x − z), because translation of its argument has identity derivative. The formal identity also holds for the totalized derivative at the singularity, without asserting differentiability there.

Formal declaration: `AsteroidPairs.physicalNewtonianAcceleration_translated_fderiv` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**A.21 — Translation of the second derivative.** Applying the same translation identity to the first-derivative function yields D²g(x) = D²g₀(x − z).

Formal declaration: `AsteroidPairs.physicalNewtonianAcceleration_translated_secondFDeriv` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**A.22 — Exact local norm at every nonsingular observation point.** For μ = GM ≥ 0 and x ≠ z, A.19 and A.21 give

    ‖D²g(x)‖ₒₚ = 6μ/‖x − z‖₂⁴.

Together with the radial witness in A.18 and translation identity A.21, this establishes component A of §2.1. The equality concerns the actual second Fréchet derivative, including the zero gravitational parameter case. No regularity is claimed at the source.

Formal declaration: `AsteroidPairs.physicalNewtonianAcceleration_translated_secondFDeriv_opNorm` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

#### 2.2.6. Endpoint geometry for global tidal stability

Let R and S be two radial distances and n and m the corresponding unit directions. The comparison of tidal tensors must use endpoint clearance, not a derivative bound along an assumed safe straight segment.

**B.1 — Radial-angular decomposition of squared distance.** For unit n and m and real scalars R and S,

    ‖Rn − Sm‖₂² = (R − S)² + RS‖n − m‖₂².

For positive radial distances this splits squared distance into nonnegative radial and angular terms, without any restriction on the angle.

Formal declaration: `AsteroidPairs.physicalRadialDistance_sq` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**B.2 — Angular comparison.** For unit n and m,

    1 − ⟨n,m⟩² ≤ ‖n − m‖₂².

The difference between the right and left sides is (1 − ⟨n,m⟩)². This covers parallel, antiparallel and intermediate directions.

Formal declaration: `AsteroidPairs.physicalAngularFactor_le_chord_sq` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**B.3 — Ordered radial coefficient comparison.** For μ ≥ 0 and 0 < d ≤ R ≤ S,

    μ/R³ − μ/S³ ≤ (3μ/d⁴)(S − R).

Factoring the difference gives (S − R) times the sum of μ/(R³S), μ/(R²S²) and μ/(RS³), each at most μ/d⁴. This is a purely endpoint-based scalar estimate.

Formal declaration: `AsteroidPairs.newtonianInverseCube_sub_le_of_le` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

A.20–A.22 and B.1–B.3 are Lean-compiled intermediate results; see [§4.3.2](building-and-verification.md#432-historical-verification-record). They have not been independently selected for Comparator. The remaining proof of B requires an operator estimate combining radial and angular changes without losing the coefficient 6, followed by its sharpness proof. C remains open.

#### 2.2.7. Weighted reflection estimates for the actual tidal tensor

Let n and m be unit radial directions, w a unit input, and a and b nonnegative scalar weights. Define the reflection in the radial line by Fₙ(w) = 2⟨n,w⟩n − w, and the normalized tidal action by Tₙ(w) = 3⟨n,w⟩n − w. These expressions are in physical Euclidean coordinates.

**B.4 — Actual normalized tidal derivative.** At r ≠ 0, with R = ‖r‖₂ and n = r/R, the actual derivative satisfies

    Dg₀(r)[w] = (μ/R³)Tₙ(w).

The identity holds for any input w and real μ.

Formal declaration: `AsteroidPairs.physicalNewtonianAcceleration_fderiv_unitRadial` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**B.5 — Unit-vector Gram inequality.** With c = ⟨n,m⟩, p = ⟨n,w⟩ and q = ⟨m,w⟩, Lean verifies

    p² + q² − 2cpq ≤ 1 − c².

Apply Cauchy–Schwarz to m − cn and w − pn: (q − cp)² ≤ (1 − c²)(1 − p²). Expansion gives the stated result, with no division by the angle factor. Parallel and antiparallel directions are included.

Formal declaration: `AsteroidPairs.physicalUnitGram_le` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**B.6 — Exact reflection difference on a unit input.** Expanding the Euclidean squared norm yields

    ‖aFₙ(w) − bFₘ(w)‖₂² = (a − b)² + 4ab(p² + q² − 2cpq).

The identity itself holds for arbitrary real weights.

Formal declaration: `AsteroidPairs.physicalWeightedReflection_norm_sq` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**B.7 — Reflection difference bound.** For nonnegative weights, B.5 and B.6 imply

    ‖aFₙ(w) − bFₘ(w)‖₂² ≤ (a − b)² + 4ab(1 − c²).

This is a simultaneous radial and angular bound, not a separate sum of two independent spatial error estimates.

Formal declaration: `AsteroidPairs.physicalWeightedReflection_norm_sq_le` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**B.8 — Decomposition of the weighted tidal difference.** For arbitrary inputs and weights,

    aTₙ(w) − bTₘ(w) = (3/2)(aFₙ(w) − bFₘ(w)) + ((a − b)/2)w.

This follows from scalar-vector algebra. Together with B.7 it gives a route to the sharp coefficient without introducing eigenvector existence or an orthonormal basis of the radial plane.

Formal declaration: `AsteroidPairs.physicalWeightedTidal_sub_eq` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

B.4–B.8 are Lean-compiled intermediate results, not individually Comparator-selected; see [§4.3.2](building-and-verification.md#432-historical-verification-record). The combination with B.1–B.3 and passage to the actual operator norm are established in §2.2.8. The universal optimality proof remains open.

#### 2.2.8. Global upper bound for the actual tidal operator

Let μ ≥ 0, let d > 0 be a clearance, and let R,S ≥ d. For unit radial directions n,m and a unit input w, use the reflection and tidal expressions Fₙ,Tₙ defined in §2.2.7. Set a = μ/R³, b = μ/S³, k = μ/d⁴ and L = ‖Rn − Sm‖₂.

**B.9 — Absolute radial coefficient difference.** Applying B.3 in the appropriate order gives

    |a − b| ≤ 3k|R − S|.

This no longer assumes an ordering of R and S.

Formal declaration: `AsteroidPairs.newtonianInverseCube_abs_sub_le` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**B.10 — Radius-weighted coefficient bound.** For R ≥ d, μ/R³ ≤ kR, by monotonicity of the positive denominator R⁴. In particular ab ≤ k²RS.

Formal declaration: `AsteroidPairs.newtonianInverseCube_le_radius_mul` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**B.11 — Global reflection bound.** Combining B.7 with B.9–B.10 and B.2 gives

    ‖aFₙ(w) − bFₘ(w)‖₂²
        ≤ 9k²(R − S)² + 4k²RS‖n − m‖₂²
        ≤ 9k²L².

The final step uses B.1 and nonnegativity. The formal declaration proves the resulting norm inequality ‖aFₙ(w) − bFₘ(w)‖₂ ≤ 3kL.

Formal declaration: `AsteroidPairs.newtonianWeightedReflection_le` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**B.12 — Global tidal action bound.** The reverse triangle inequality gives |R − S| ≤ L. Combining B.8, B.9 and B.11 yields

    ‖aTₙ(w) − bTₘ(w)‖₂ ≤ (3/2)(3kL) + (1/2)(3kL) = 6kL.

The input w is any Euclidean unit vector.

Formal declaration: `AsteroidPairs.newtonianWeightedTidal_le` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**B.13 — Actual tidal operator in source-relative coordinates.** For vectors x,y with ‖x‖₂, ‖y‖₂ ≥ d, A.13 and B.4 identify the unit radial directions and actual first derivatives. Applying B.12 to every unit input and taking the induced operator norm gives

    ‖Dg₀(x) − Dg₀(y)‖ₒₚ ≤ (6μ/d⁴)‖x − y‖₂.

No condition is imposed on the segment joining x and y.

Formal declaration: `AsteroidPairs.physicalNewtonianAcceleration_fderiv_sub_opNorm_le` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**B.14 — Arbitrary fixed source location.** Using A.20, for g(x) = g₀(x − z) and ‖x − z‖₂, ‖y − z‖₂ ≥ d,

    ‖Dg(x) − Dg(y)‖ₒₚ ≤ (6μ/d⁴)‖x − y‖₂.

This is the global upper-bound statement of B, with exactly the proposed endpoint-only hypotheses. Even a connecting segment through the source is permitted. The proof is algebraic; no differentiability or clearance on that segment is used.

Formal declaration: `AsteroidPairs.physicalNewtonianAcceleration_translated_fderiv_sub_opNorm_le` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

B.9–B.14 compiled successfully in Lean; see [§4.3.2](building-and-verification.md#432-historical-verification-record). They have not been independently selected for Comparator. The optimality of the constant is established in §2.2.9. Statement C remains open.

#### 2.2.9. Universal optimality of the global tidal coefficient

Let μ > 0 and d > 0. Radial points alone suffice to disprove every proposed coefficient C < 6. The proof uses a lower bound for the radial divided difference and continuity, without requiring an operator-valued limit theorem.

**B.15 — Actual radial tidal action.** For a Euclidean unit vector n and R > 0,

    Dg₀(Rn)[n] = (2μ/R³)n.

Formal declaration: `AsteroidPairs.physicalNewtonianAcceleration_fderiv_radial` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**B.16 — Radial operator lower bound.** For 0 < R ≤ S and μ ≥ 0,

    ‖Dg₀(Rn) − Dg₀(Sn)‖ₒₚ ≥ 2μ/R³ − 2μ/S³.

The norm of the difference applied to n is the nonnegative scalar on the right.

Formal declaration: `AsteroidPairs.physicalNewtonianAcceleration_radial_fderiv_sub_opNorm_ge` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**B.17 — Radial scalar lower bound.** Under the same scalar hypotheses,

    2μ/R³ − 2μ/S³ ≥ (6μ/S⁴)(S − R).

After factoring S − R, each of the three positive denominator products is at most S⁴. Combined with B.3, this squeezes the divided difference to 6μ/R⁴ as S decreases to R.

Formal declaration: `AsteroidPairs.newtonianInverseCube_sub_ge_of_le` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**B.18 — Strict gap outside the boundary.** For any real C < 6, continuity of S ↦ 6μ/S⁴ at d gives an S > d with

    Cμ/d⁴ < 6μ/S⁴.

The argument selects a positive increment within a continuity neighborhood; it does not depend on floating-point approximations.

Formal declaration: `AsteroidPairs.newtonianInverseFourth_exists_radius` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

**B.19 — Universal optimality at any fixed source.** For every μ > 0, d > 0, C < 6 and fixed z, there are distinct points x,y at distances at least d from z such that

    (Cμ/d⁴)‖x − y‖₂ < ‖Dg(x) − Dg(y)‖ₒₚ.

Use x = z + dn and y = z + Sn, with S chosen by B.18. The separation is S − d > 0. B.16 and B.17 give the strict counterexample. Together B.14 and B.19 establish the least universal coefficient 6 for the stated endpoint-only domain. When μ = 0 the field is identically zero, so positive μ is required for the nontrivial optimality assertion.

Formal declaration: `AsteroidPairs.physicalNewtonianAcceleration_translated_fderiv_sub_opNorm_sharp` · [source](../AsteroidPairs/NewtonianSecondDerivative.lean).

B.15–B.19 compiled successfully in Lean; see [§4.3.2](building-and-verification.md#432-historical-verification-record). They have not been independently selected for Comparator. A and B are now fully verified as intermediate statements; the common-displacement estimate C and its optimality remain open.
