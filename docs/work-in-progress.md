## 2. Work in progress

[↑ Back to table of contents](../README.md#table-of-contents)

### 2.1. Current research target

**Designated 11 December 2026 by the project lead — [M007](research-roadmap.md#m007--exact-extremal-geometry-of-newtonian-differential-acceleration-errors).**

**Proposed theorem: Sharp Minimum Enclosing Balls for Newtonian Acceleration Images and Exact Collinear Differential-Error Maxima.**

**Scientific question.** Can the nonlinear image of a spherical positional uncertainty region under Newtonian gravity be enclosed by an explicit, provably minimum-radius Euclidean ball, and can this exact geometry yield sharp differential-acceleration error bounds, exact maxima for collinear nominal configurations and a quantitative enclosure for nearby nominal directions? The intended contribution is the combination of exact geometry, equality characterization and finite-uncertainty two-body consequences, not the use of a general enclosing-ball inequality alone.

**Model and hypotheses.** Use the existing `PhysicalVec3` and `physicalNewtonianAcceleration` definitions, with the point source at the origin and gravitational parameter μ = GMₛ > 0. Write g(y) = −μ y/‖y‖³ for nonzero y. For a nominal position x ≠ 0, define r = ‖x‖, n = x/r and choose 0 < ε < r. All norms are physical Euclidean norms. The positional region is the entire closed three-dimensional ball ‖y−x‖ ≤ ε; no orbital coplanarity or restriction of displacement direction is assumed.

**Proposed single-body geometric theorem.** Set k = r²−ε² and define the acceleration image G and candidate enclosing ball by

    G = {g(y) : ‖y−x‖ ≤ ε},
    C = −μ(r²+ε²)n/k²,
    ρ = 2μεr/k².

Prove G ⊆ closedBall(C,ρ), with equality in ‖g(y)−C‖ ≤ ρ precisely at y = (r−ε)n or y = (r+ε)n. The corresponding acceleration vectors are C−ρn and C+ρn. Prove that the diameter of G is exactly 2ρ and that every enclosing Euclidean ball has radius at least ρ, with center necessarily C when the radius is ρ. Do not assert that G itself is a ball or is convex.

**Proposed two-body theorem.** Take two nominal positions xᵢ ≠ 0 with rᵢ = ‖xᵢ‖, nᵢ = xᵢ/rᵢ and individual radii 0 < εᵢ < rᵢ, for i = 1,2. Define ρᵢ as above and

    bᵢ = μεᵢ²(3rᵢ²−εᵢ²)/(rᵢ²(rᵢ²−εᵢ²)²),
    Aᵢ(δᵢ) = g(xᵢ+δᵢ) − g(xᵢ),
    U = ρ₁+ρ₂+‖b₁n₁−b₂n₂‖.

For all ‖δᵢ‖ ≤ εᵢ, prove ‖A₂(δ₂)−A₁(δ₁)‖ ≤ U. In particular this upper bound applies to any correlated subset of the product of the two balls. For the full independent product, define

    S = max_(‖δ₁‖≤ε₁, ‖δ₂‖≤ε₂) ‖A₂(δ₂)−A₁(δ₁)‖.

Establish attainment of S and prove S = U if and only if n₁ = n₂ or n₁ = −n₂. Thus the intended exact maxima in the two collinear cases are respectively ρ₁+ρ₂+|b₁−b₂| and ρ₁+ρ₂+b₁+b₂; for noncollinear nominal directions prove S < U. Collinearity here refers only to the instantaneous nominal source-relative positions, not the orbital planes. For zero μ or zero individual uncertainty, handle the degenerate cases separately rather than assert the same equality characterization.

**Proposed quantitative enclosure.** The individual radial contact errors are −(ρᵢ+bᵢ)nᵢ and (ρᵢ−bᵢ)nᵢ. For the full independent product let L be the largest norm among the four differences of these contact errors. Prove L ≤ S ≤ U. With Q = ρ₁+ρ₂+|b₁−b₂| and θ = arccos⟨n₁,n₂⟩ in [0,π), prove

    L ≥ Q cos(θ/2),
    U ≤ Q + 2 min(b₁,b₂) sin(θ/2),
    (U−L)/L ≤ [1 + (2 min(b₁,b₂)/Q) sin(θ/2)]/cos(θ/2) − 1.

Justify L > 0 on this angular domain and the exact ratio bᵢ/ρᵢ = εᵢ(3rᵢ²−εᵢ²)/(2rᵢ³). This enclosure is intended to quantify the approach to exactness as the nominal radial directions approach alignment. The lower bound based on all four contacts is not asserted for correlated domains unless the relevant displacements are admitted.

**Development and verification sequence.** First establish the scalar polynomial inequality and the Euclidean inner-product expansion supporting the single-body inclusion. Next establish exact contact positions, diameter, minimum radius and center uniqueness. Then derive the two-body pointwise bound, prove compact attainment and the collinear equality characterization, and finally establish the four-contact enclosure and the explicit angle-dependent relative-width estimate. Reuse the existing model, isolate reusable elementary geometry as needed, and verify each intermediate theorem in Lean before recording it in §2.2. The candidate elementary derivation and broader M007 questions remain in [Chapter 5](research-roadmap.md#m007--exact-extremal-geometry-of-newtonian-differential-acceleration-errors).

**Scientific assessment and scope limits.** Compare against the independent-error triangle bound, rigorously bounded linearized tidal estimates and validated support optimization. Investigate specialist literature on radial power maps, inversion, geometric range enclosures and gravitational uncertainty under [§6.5](maintenance-rules.md#65-scientific-significance-and-mathematical-distinctiveness). Originality, research significance and quantitative performance remain to be established. The result concerns instantaneous Newtonian acceleration uncertainty from one source; it does not itself certify an orbital trajectory, close-encounter exclusion, common-mode cancellation for correlated displacements, or observational uncertainty coverage. The broader planar support reduction, general correlated extremal optimization, arbitrary-order bounds in M002 and end-to-end dynamical certification in M006 remain open outside this first designated scope.

The [previous designated research scope](https://github.com/alexodas/LeanAsteroidPairs/blob/8c3ee284fb9847bce012880a9db125d343c9266f/docs/work-in-progress.md#21-current-research-target) remains preserved in version history.

**Proposed four-statement independent comparison.** The project lead authorized a trial of a single multi-declaration Comparator package. The following joint scientific description is the exact candidate metadata account, not a claim that the new wrapper or independent comparison has already passed. The half-chord formulation is selected; an explicit formal trigonometric bridge remains outside this comparison.

<!-- M007_CANDIDATE_DESCRIPTION_BEGIN -->
**Scientific question and model.** Consider the instantaneous Newtonian acceleration g(y) = −μ y/‖y‖³ from a point source at the origin, with gravitational parameter μ = GMₛ, in real three-dimensional Euclidean space. For a nominal position x = rn, where ‖n‖ = 1 and r > ε ≥ 0, the entire positional uncertainty ball is ‖y−x‖ ≤ ε. The source is outside the ball. No restriction on orbital planes or displacement directions is imposed.

**Theorem 1 — Sharp minimum enclosing ball and diameter.** For μ ≥ 0, put k = r²−ε² and define

    C = −μ(r²+ε²)n/k²,
    ρ = 2μεr/k².

Every acceleration g(y) from the positional ball satisfies ‖g(y)−C‖ ≤ ρ. If another ball of center Z and radius s contains all these accelerations, then s² ≥ ρ²+‖C−Z‖², ρ ≤ s, and s = ρ implies Z = C. Thus the enclosing ball has minimum radius and unique center, including singleton cases. The diameter of the image is exactly 2ρ: every pair of accelerations has distance at most 2ρ and an admissible pair attains equality. The image itself is not asserted to be a ball or convex.

**Theorem 2 — Exact contact characterization.** For μ > 0 and r > ε ≥ 0, an admissible y satisfies ‖g(y)−C‖ = ρ if and only if y = (r−ε)n or y = (r+ε)n. The two positions coincide when ε = 0. The elementary proof uses the radial source distance R = ‖y‖ and k above; the scaled squared-distance remainder is bounded by a positive factor times (r−ε−R)(r+ε−R)(rR²+kR+rk), strictly negative for intermediate R. The endpoint geometry then forces the nominal unit direction. The actual radial accelerations at the two endpoints are C−ρn and C+ρn, which also explain the sharp diameter and center penalty.

**Theorem 3 — Attained differential-error maximum and exact collinear equality.** For i = 1,2 take nominal xᵢ = rᵢnᵢ with unit nᵢ, μ > 0 and 0 < εᵢ < rᵢ. The actual positions yᵢ range independently over their full closed positional balls; the error vectors are Aᵢ = g(yᵢ)−g(xᵢ). Use each individual ρᵢ as above and define

    bᵢ = μεᵢ²(3rᵢ²−εᵢ²)/(rᵢ²(rᵢ²−εᵢ²)²),
    U = ρ₁+ρ₂+‖b₁n₁−b₂n₂‖.

The theorem supplies an admissible pair attaining the maximum S of ‖A₂−A₁‖ over the entire product. It proves S ≤ U and S = U if and only if n₂ = n₁ or n₂ = −n₁, with S < U otherwise. In the two collinear cases substitution into U yields respectively ρ₁+ρ₂+|b₁−b₂| and ρ₁+ρ₂+b₁+b₂. The maximum exists by continuity on the compact product. Translation of each acceleration-image ball gives ‖Aᵢ+bᵢnᵢ‖ ≤ ρᵢ; equality in the resulting triangle inequalities requires both centered errors to be radial contacts and their directions to be opposite. Conversely appropriate radial endpoint choices attain U in the collinear cases. Collinearity refers to instantaneous nominal source-relative directions, not orbital planes.

**Theorem 4 — Four-contact enclosure and explicit relative precision.** Retain the nondegenerate parameters of Theorem 3 and let S be the value at any admissible maximizing pair, whose existence is supplied by Theorem 3. Define L as the greatest of the four norms of differences of the radial errors −(ρᵢ+bᵢ)nᵢ and (ρᵢ−bᵢ)nᵢ. Define

    Q = ρ₁+ρ₂+|b₁−b₂|,
    c = ‖n₁+n₂‖/2,
    d = min(b₁,b₂)‖n₁−n₂‖.

The theorem proves L ≤ S ≤ U, Q > 0, L ≥ Qc and U ≤ Q+d. If n₁+n₂ ≠ 0, then L > 0 and

    (U−L)/L ≤ (1+d/Q)/c − 1.

The proof uses the mixed radial contacts and an exact weighted squared-distance identity for two unit directions, and decomposes the center difference using the smaller shift. The chord expression avoids trigonometric assumptions: as the directions approach alignment with fixed positive radial parameters, c approaches one and d approaches zero. All bounds L,S,U,Q,d are acceleration magnitudes; c and the relative width are dimensionless.

**Scope and evidence.** The pointwise upper bound remains valid on correlated subsets of the product, but independent admissibility of the endpoint pairs is needed for the sharpness and four-contact lower bound. Degenerate parameters are not included in the two-body equality characterization. This is a finite-uncertainty geometric result for one Newtonian source, not a trajectory or encounter certificate, observational uncertainty model, or proof of mathematical priority. The component proofs have passed the pinned Lean build; the four-declaration package is prepared for independent comparison, which is not yet claimed successful. Scientific distinctiveness and external assessment remain open.
<!-- M007_CANDIDATE_DESCRIPTION_END -->

### 2.2. Intermediate results

The single-body geometric block has compiled successfully with the pinned Lean and Mathlib versions, including exact contact characterization, minimum radius, unique center and diameter. The pointwise two-body upper bound and the individual radial error vectors have also compiled successfully. The necessary collinearity condition and constructive attainment in collinear configurations have also compiled successfully. The general maximum exists, its equality classification is complete, and both collinear formulas have compiled successfully. The quantitative four-contact enclosure in half-chord form has also compiled successfully. The selected single-body wrapper and all four selected statements have now passed independent comparison, as recorded below. An explicit formal trigonometric bridge remains outside the verified four-statement selection.

#### 2.2.1. Scalar certificate and inclusion of the entire acceleration image

**A.1 — Scalar polynomial certificate.** Let r be the positive nominal source distance, ε a nonnegative positional uncertainty radius with ε < r, R the perturbed source distance and t a real inner-product value (units of length squared). Assume r−ε ≤ R ≤ r+ε and R² + r² − ε² ≤ 2t. Then, setting k = r²−ε² > 0,

    r k² + r R⁴ − 2(r²+ε²)Rt ≤ 0.

The proof bounds the expression by r k² + r R⁴ − (r²+ε²)R(R²+k), which factors exactly as (r−ε−R)(r+ε−R)(rR²+kR+rk). The first factor is nonpositive, the second is nonnegative and the third is positive. The result is a scalar algebraic inequality, independent of any orbit or numerical approximation.

Formal reference: `AsteroidPairs.newtonianAccelerationBall_polynomial_le` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

**A.2 — Inclusion in the explicit acceleration ball.** Let μ ≥ 0 be the gravitational parameter, x the nominal physical Euclidean position, r = ‖x‖ and 0 ≤ ε < r. Define the center C and radius ρ by

    C = −[μ(r²+ε²)/(r k²)]x,
    ρ = 2μεr/k².

For every physical position y with ‖y−x‖ ≤ ε, the triangle and reverse-triangle inequalities give r−ε ≤ R = ‖y‖ ≤ r+ε, so R > 0. Expansion of the squared positional distance gives R²+k ≤ 2⟨y,x⟩. Here ⟨·,·⟩ is the real Euclidean inner product. The actual field g(y)=−μy/R³ satisfies the exact scaled squared-distance identity

    r k² R⁴ (‖g(y)−C‖²−ρ²)
       = μ²[r k² + r R⁴ − 2(r²+ε²)R⟨y,x⟩].

The scalar certificate A.1 makes the right side nonpositive. The positive scaling factor and nonnegative radius imply ‖g(y)−C‖ ≤ ρ. Both C and ρ have acceleration units. This includes zero mass and zero uncertainty, and imposes no planar restriction.

Formal reference: `AsteroidPairs.physicalNewtonianAcceleration_enclosingBall_le` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean). The center and radius are defined by `newtonianAccelerationBallCenter` and `newtonianAccelerationBallRadius` in the same namespace.

**Verification and limitations.** Both statements compiled successfully; see [§4.3.2](building-and-verification.md#432-historical-verification-record). They have not been individually selected for independent comparison. Inclusion alone does not establish optimality or characterize contact points; these remain the next steps. No astronomical uncertainty or trajectory has been certified.

#### 2.2.2. Strict inequality and radial contact geometry

**A.3 — Strict scalar and field inequalities.** Retain r, R, ε, k, μ, x, y, C and ρ from §2.2.1. In addition to the non-strict inequalities, if r−ε < R < r+ε, the product (r−ε−R)(r+ε−R)(rR²+kR+rk) is strictly negative. For μ > 0, the positive factor μ² in the scaled squared-distance identity therefore gives ‖g(y)−C‖ < ρ. No contact with the acceleration sphere can occur at an intermediate perturbed source distance. The original non-strict statements are retained as projections of the strengthened statements.

Formal references: `AsteroidPairs.newtonianAccelerationBall_polynomial_bounds` and `AsteroidPairs.physicalNewtonianAcceleration_enclosingBall_bounds` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

**A.4 — Radial geometry at either endpoint.** Let n and m be unit physical Euclidean vectors in the nominal and perturbed directions, respectively, and write x = rn, y = Rm with r,R > 0. Assume ε ≥ 0, ‖y−x‖ ≤ ε and R = r−ε or R = r+ε. The acquired radial-angular identity (R082) gives

    ‖Rm−rn‖² = (R−r)² + Rr‖m−n‖².

At either radial endpoint the first term is ε². The other term is nonnegative, and its coefficient Rr is positive. Thus the chord norm must vanish and m = n. In particular, reaching an extreme source radius forces a radial displacement, although the positional domain itself is three-dimensional.

Formal reference: `AsteroidPairs.physicalNewtonianAccelerationBall_radial_of_endpoint` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

**A.5 — Exact antipodal accelerations at the radial endpoints.** For a unit n, r > ε ≥ 0 and any real μ, let x = rn and define C and ρ as in A.2. The two positions y₋ = (r−ε)n and y₊ = (r+ε)n have distance ε from x. Reusing the actual radial Newtonian field identity (R106) and simplifying the scalar rational expressions gives

    g(y₋) = C−ρn,
    g(y₊) = C+ρn.

For μ ≥ 0, the radius ρ is nonnegative, and these two acceleration vectors are antipodal in the enclosing ball; they coincide in the singleton cases μ = 0 or ε = 0. The Lean declaration proves the two positional norm equalities and both vector identities simultaneously.

Formal reference: `AsteroidPairs.physicalNewtonianAccelerationBall_radial_contacts` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

**Verification and limitations.** All four new declarations in A.3–A.5 compiled successfully in the pinned full Lean build. The independent Comparator was skipped under the explicitly authorized M007 draft policy. See [§4.3.2](building-and-verification.md#432-historical-verification-record). The combined contact characterization, exact diameter and minimality/uniqueness are the next proof obligations, not yet recorded as verified conclusions.

#### 2.2.3. Exact contact characterization, diameter and minimum enclosing ball

**A.6 — Complete contact characterization.** Retain the single-body notation of A.1–A.5 with μ > 0, r > ε ≥ 0, x = rn, ‖n‖ = 1 and ‖y−x‖ ≤ ε. The strict field inequality A.3 excludes all intermediate perturbed source radii from contact with the acceleration sphere; the radial geometry A.4 identifies the endpoint positions, and A.5 proves that both endpoints attain contact. Consequently,

    ‖g(y)−C‖ = ρ  if and only if  y = (r−ε)n or y = (r+ε)n.

If ε = 0 the two positions coincide. Positive μ is necessary for the stated characterization when ε > 0: a zero field sends every position to the same acceleration. The supporting radius nonnegativity theorem applies to all μ, ε ≥ 0.

Formal references: `AsteroidPairs.newtonianAccelerationBallRadius_nonneg` and `AsteroidPairs.physicalNewtonianAccelerationBall_contact_iff` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

**A.7 — Minimum radius, unique center and quantitative center penalty.** Suppose a second ball with center Z and radius s contains the entire Newtonian image of the positional ball. For μ ≥ 0 and r > ε ≥ 0 its two antipodal contact accelerations P₋ = C−ρn and P₊ = C+ρn from A.5 must both belong to that second ball. Squaring their distances to Z and using the real Euclidean parallelogram identity yields

    ρ² + ‖C−Z‖² ≤ s².

In particular ρ ≤ s, and if s = ρ then Z = C. Together with A.2 this proves that the explicit enclosing ball has minimum radius and unique center, including the zero-mass and zero-uncertainty cases. The quantitative squared-center penalty is stronger than the bare optimality assertion; it has squared acceleration units. It is a necessary bound, not a sufficient test for an arbitrary alternative center.

Formal references: `AsteroidPairs.physicalAntipodalBall_center_penalty` (general Euclidean lemma) and `AsteroidPairs.physicalNewtonianAccelerationBall_minimal` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

**A.8 — Exact diameter of the acceleration image.** For μ ≥ 0, r > ε ≥ 0 and the same nominal unit direction, every two positions y,z in the positional ball satisfy

    ‖g(y)−g(z)‖ ≤ 2ρ.

This follows from A.2 and the triangle inequality about C. The two admissible radial endpoints attain equality by A.5, so the diameter is exactly 2ρ. The formal theorem expresses the universal upper bound together with existence of two positions attaining it, rather than relying on any assumed supremum attainment or convexity of the image.

Formal reference: `AsteroidPairs.physicalNewtonianAccelerationBall_diameter` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

**Verification and limitations.** All five new declarations in A.6–A.8 compiled successfully in the full pinned Lean build; see [§4.3.2](building-and-verification.md#432-historical-verification-record). Independent comparison was skipped under the authorized draft-development policy. The single-body geometry is now established in Lean, not individually Comparator-selected or consolidated into Chapter 1. No convexity, orbital exclusion or observational validity follows. The next development transfers the optimal balls to differential-acceleration errors.

#### 2.2.4. Translated error balls and the differential upper bound

**B.1 — Explicit inward shift of the error-ball center.** For nominal x = rn, ‖n‖ = 1, r > ε ≥ 0 and gravitational parameter μ ≥ 0, define the acceleration magnitude

    b = με²(3r²−ε²)/(r²(r²−ε²)²).

It is nonnegative, and strictly positive when μ and ε are positive. Subtracting the nominal field g(x) from the enclosing center of A.2 gives exactly C−g(x) = −bn, by the radial field identity and scalar algebra.

Formal references: `AsteroidPairs.newtonianAccelerationErrorBallShift_sign` and `AsteroidPairs.physicalNewtonianAccelerationBall_errorCenter` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

**B.2 — Individual acceleration-error enclosure and attainable radial errors.** For any y with ‖y−x‖ ≤ ε write A = g(y)−g(x). Translating A.2 by −g(x) gives ‖A+bn‖ ≤ ρ, with ρ from A.2. The two admissible radial endpoints of A.5 give A₋ = −(ρ+b)n and A₊ = (ρ−b)n exactly. This does not claim that every point of the enclosing error ball is attained.

Formal references: `AsteroidPairs.physicalNewtonianAcceleration_errorBall_le` and `AsteroidPairs.physicalNewtonianAcceleration_errorBall_radial_contacts` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

**B.3 — Geometry-dependent two-body upper bound.** For i = 1,2 let xᵢ = rᵢnᵢ with unit nᵢ, rᵢ > εᵢ ≥ 0, and let yᵢ be any actual position with ‖yᵢ−xᵢ‖ ≤ εᵢ. Use the same μ ≥ 0 for one source, and define Aᵢ = g(yᵢ)−g(xᵢ), ρᵢ and bᵢ by A.2 and B.1 for each body. Since A₂−A₁ = (A₂+b₂n₂)−(A₁+b₁n₁)+(b₁n₁−b₂n₂), the triangle inequality and B.2 give

    ‖A₂−A₁‖ ≤ U = ρ₁+ρ₂+‖b₁n₁−b₂n₂‖.

All terms have acceleration units. The inequality is pointwise for arbitrary three-dimensional actual positions in their respective balls; it therefore holds for any admitted correlated subset as well as the full independent product. The common-displacement case is not asserted to be sharp. The formula retains the relative direction of the nominal source radii. It supplies a universal upper bound on the maximum if that maximum is taken over an admitted compact domain; its attainment and strictness still require separate arguments.

Formal reference: `AsteroidPairs.physicalIndependentDifferentialAccelerationError_le` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean). The definition `physicalIndependentDifferentialAccelerationError` takes the nominal and actual positions separately; its value is the exact difference of individual acceleration errors, irrespective of statistical independence.

**Verification and limitations.** All five new theorems in B.1–B.3 compiled successfully in the full pinned Lean build; see [§4.3.2](building-and-verification.md#432-historical-verification-record). Independent comparison was skipped under the authorized M007 draft policy. Neither the equality classification nor a quantitative two-sided enclosure is yet recorded as verified. No statistical coverage or dynamical exclusion is established.

#### 2.2.5. Pointwise equality classification and constructive collinear attainment

**B.4 — Positive radius and centered contact directions.** Under μ > 0 and 0 < ε < r = ‖x‖ the explicit enclosing radius ρ is strictly positive. For μ > 0, r > ε ≥ 0, x = rn, ‖n‖ = 1, and an admissible y, put A = g(y)−g(x), with b from B.1. If ‖A+bn‖ = ρ, A.6 and A.5 imply A+bn = ρm for some m = n or m = −n. Thus all centered error contacts have radial directions, without assuming that other errors are radial.

Formal references: `AsteroidPairs.newtonianAccelerationBallRadius_pos` and `AsteroidPairs.physicalNewtonianAcceleration_errorBall_contact_direction` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

**B.5 — Equality in a scaled radial distance.** For positive real a,b and unit physical vectors n,m, if ‖an−bm‖ = a+b then n = −m. Indeed R082 gives (a+b)² = (a−b)² + ab‖n−m‖², hence ‖n−m‖² = 4 and the Euclidean parallelogram identity gives ‖n+m‖² = 0. This elementary lemma isolates the exact equality condition needed for the differential error.

Formal reference: `AsteroidPairs.physicalPositiveRadial_sub_norm_eq_imp_neg` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

**B.6 — Necessity of nominal collinearity for upper-bound attainment.** Retain B.3 with μ > 0 and both εᵢ > 0. Put vᵢ = Aᵢ+bᵢnᵢ and D = b₁n₁−b₂n₂. If an admissible pair satisfies ‖A₂−A₁‖ = U, equality must hold in the chain

    ‖(v₂−v₁)+D‖ ≤ ‖v₂−v₁‖+‖D‖
       ≤ ‖v₂‖+‖v₁‖+‖D‖ ≤ ρ₁+ρ₂+‖D‖.

Thus ‖vᵢ‖ = ρᵢ and ‖v₂−v₁‖ = ρ₂+ρ₁. By B.4 each vᵢ = ρᵢmᵢ with mᵢ = ±nᵢ, and B.5 gives m₂ = −m₁. Therefore n₂ = n₁ or n₂ = −n₁. This is a pointwise necessary condition even on correlated subsets; it does not yet invoke compact attainment.

Formal reference: `AsteroidPairs.physicalIndependentDifferentialAccelerationError_eq_imp_collinear` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

**B.7 — Constructive sufficiency of nominal collinearity.** Under B.3 (allowing μ = 0 or εᵢ = 0), if n₂ = n₁ or n₂ = −n₁, the full independent product contains an explicit pair of radial endpoints attaining U. When n₂ = n₁ and b₁ ≤ b₂ choose y₁ = (r₁+ε₁)n₁ and y₂ = (r₂−ε₂)n₂; when b₂ ≤ b₁ reverse the inward/outward choices. When n₂ = −n₁ choose both inward endpoints. The exact vector identities in B.2 and nonnegativity of the radii and shifts give equality in each case. With B.3 this proves the collinear maximum is attained and equals U; the same-ray scalar expression is ρ₁+ρ₂+|b₁−b₂| and the opposite-ray expression is ρ₁+ρ₂+b₁+b₂. The construction does not assert that the endpoint pair belongs to a smaller correlated domain.

Formal reference: `AsteroidPairs.physicalIndependentDifferentialAccelerationError_collinear_attains` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

**Verification and limitations.** All five new declarations in B.4–B.7 compiled successfully in the full pinned Lean build; see [§4.3.2](building-and-verification.md#432-historical-verification-record). Independent comparison was skipped under the authorized M007 draft policy. The remaining general compact attainment argument is needed to conclude strictness of the maximum in noncollinear configurations. The quantitative four-contact enclosure is still open.

#### 2.2.6. Attained maximum and exact collinear classification

**B.8 — Compactness and continuity on the independent product.** For nominal positions xᵢ with 0 ≤ εᵢ < ‖xᵢ‖, each positional ball Kᵢ = {y : ‖y−xᵢ‖ ≤ εᵢ} is nonempty (it contains xᵢ), compact in finite-dimensional physical Euclidean space and avoids zero. In fact y = 0 would imply ‖xᵢ‖ ≤ εᵢ. The actual field g is continuous on Kᵢ by the acquired nonsingular Newtonian regularity theorem. More generally, for a continuous field on each of two compact sets, the norm of the difference of two translated field values is continuous on their product. The proof explicitly composes the two field restrictions with the product projections, subtracts constant vectors, and takes the norm. The extreme-value theorem then supplies an attained maximum on the nonempty compact product. The abstract product-continuity and maximum lemmas work for any topological domain and normed additive commutative target group, independently of the physical Euclidean representation.

Formal references: `AsteroidPairs.physicalNewtonianAccelerationBall_ne_zero`, `AsteroidPairs.physicalNewtonianAccelerationBall_isCompact`, `AsteroidPairs.physicalNewtonianAccelerationBall_continuousOn`, `AsteroidPairs.physicalNewtonianAccelerationBall_mem_iff`, `AsteroidPairs.continuousOn_differentialResidual_norm`, `AsteroidPairs.compact_differentialResidual_norm_exists_max`, and `AsteroidPairs.physicalIndependentDifferentialAccelerationError_exists_max` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

**B.9 — Exact equality classification for the attained maximum.** Retain B.3 with μ > 0 and 0 < εᵢ < rᵢ. Let S be the attained maximum of ‖A₂−A₁‖ over K₁ × K₂, whose existence follows from B.8, and let U be the explicit geometry-dependent bound of B.3. Then

    S ≤ U,
    S = U if and only if n₂ = n₁ or n₂ = −n₁,
    S < U if n₂ ≠ n₁ and n₂ ≠ −n₁.

Necessity follows by applying B.6 to an actual maximizer. Sufficiency follows from the constructive pair in B.7 and the universal bound in B.3. Attainment is essential to deduce a strict inequality for the maximum rather than only at every individual point. The Lean statement constructs an admissible maximizing pair and proves all of these conclusions simultaneously; no maximizer is assumed in the hypotheses.

Formal reference: `AsteroidPairs.physicalIndependentDifferentialAccelerationError_max_classification` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

**B.10 — Closed formulas for collinear maxima.** With the same notation, when n₂ = n₁ the center-difference norm is |b₁−b₂|; when n₂ = −n₁ it is b₁+b₂ because both shifts are nonnegative. Hence the exact maxima are respectively

    S = ρ₁+ρ₂+|b₁−b₂|,
    S = ρ₁+ρ₂+b₁+b₂.

The upper-expression identities hold also for μ ≥ 0 and nonnegative εᵢ < rᵢ; B.7 supplies attainment in those collinear cases. The iff classification in B.9 does not extend to degenerate parameters without a separate argument.

Formal references: `AsteroidPairs.newtonianDifferentialErrorUpper_collinear_forms`, together with B.7 and B.9; the explicit upper expression is defined by `newtonianDifferentialErrorUpper` · [source](../AsteroidPairs/NewtonianEnclosingBall.lean).

**Verification and limitations.** All nine new theorem declarations in B.8–B.10 compiled in the full pinned Lean build; see [§4.3.2](building-and-verification.md#432-historical-verification-record). Two earlier attempts exhausted the elaboration budget; decomposing the proof into abstract topology and physical specialization resolved the obstruction without changing the target. Independent comparison was skipped under the authorized M007 draft policy. Only the full product is asserted to contain the constructive maximizers; instantaneous collinearity does not imply coplanar orbits. The quantitative four-contact enclosure remains the next task. Scientific novelty and observational applicability remain separate questions.

#### 2.2.7. Four-contact enclosure and half-chord relative precision

**B.11 — Shift-to-radius ratio.** For μ > 0 and 0 < ε < r, the exact ratio b/ρ = ε(3r²−ε²)/(2r³) is dimensionless and strictly below one, since 2r³−ε(3r²−ε²) = (r−ε)²(2r+ε) > 0. Thus the outward contact magnitude ρ−b is positive. Formal references: `AsteroidPairs.newtonianAccelerationErrorBallShift_div_radius` and `AsteroidPairs.newtonianAccelerationErrorBallShift_lt_radius`.

**B.12 — Weighted chord geometry.** For nonnegative a,b and unit n,m, 4‖an+bm‖²−(a+b)²‖n+m‖² = (a−b)²‖n−m‖² ≥ 0. Hence ‖an+bm‖ ≥ (a+b)‖n+m‖/2. For nonnegative shifts b₁,b₂, decomposing their vector difference by the smaller shift gives ‖b₁n₁−b₂n₂‖ ≤ |b₁−b₂|+min(b₁,b₂)‖n₁−n₂‖. Formal references: `AsteroidPairs.physicalWeightedRadial_sum_lower` and `AsteroidPairs.physicalRadialShift_sub_norm_le`.

**B.13 — Four-contact enclosure.** Let L be the largest of the four radial-contact differences from B.2, Q = ρ₁+ρ₂+|b₁−b₂|, c = ‖n₁+n₂‖/2 and d = min(b₁,b₂)‖n₁−n₂‖. For the full independent product, L is at most every universal bound, including its attained maximum S. B.12 applied to the mixed contact pair with greater sum gives L ≥ Qc; B.3 and B.12 give U ≤ Q+d. With positive parameters and n₁+n₂ ≠ 0 the resulting relative-width bound is

    L ≤ S ≤ U,   Q > 0,   L ≥ Qc,   U ≤ Q+d,
    L > 0,   (U−L)/L ≤ (1+d/Q)/c−1.

The first line holds also for opposite nominal directions; the second line is stated under n₁+n₂ ≠ 0. The formal theorem applies to any maximizing pair; B.9 proves such a pair exists. Formal references: `AsteroidPairs.radialContactLower_ge_aligned_mul_halfChord`, `AsteroidPairs.newtonianDifferentialErrorLower_le_of_forall`, `AsteroidPairs.differentialEnclosure_relative_width_le` and `AsteroidPairs.physicalIndependentDifferentialAccelerationError_fourContact_enclosure` · [source for B.11–B.13](../AsteroidPairs/NewtonianEnclosingBall.lean).

**Verification and limitations.** All eight declarations compiled successfully in the full pinned Lean build, recorded in [§4.3.2](building-and-verification.md#432-historical-verification-record). Independent comparison was skipped under the authorized draft policy. The explicit half-chord statement has been proved; the formal trigonometric bridge and independent comparison of the selected group are not yet established. No numerical or observational certificate is claimed.

#### 2.2.8. Four-statement independent comparison and explanatory figures

The complete selected single-body theorem `AsteroidPairs.physicalNewtonianAccelerationBall_sharp` combines inclusion, the quantitative center penalty, unique minimum-radius center and exact attained diameter. Together with the already compiled contact characterization, maximum classification and four-contact enclosure, it passed independent Comparator verification in the [M007 v2 candidate](../palomar/newtonian-enclosing-balls-and-differential-maxima-v2/formalization.yaml). All four statements and their supporting definitions were accepted by NanoDa, con-ron and the Lean default kernel in [Action run 48887322987](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/48887322987). See [Chapter 4](building-and-verification.md#432-historical-verification-record) for the exact revision and scope of this check. The candidate description above remains verbatim preparation-time metadata; the completed result is recorded here rather than rewriting the immutable package.

The [explanatory figure companion](m007-explanatory-figures.md) contains seven vector figures with plain-English captions and exact definitions: the actual acceleration image and its enclosing sphere, the minimum-radius center penalty, the strict gap at intermediate radial distances, the three equality-classification configurations, the four radial contact pairs, the chord enclosure geometry, and a formula-based relative-width plot. The numerical figures are illustrative rather than interval-certified; no image treats the actual acceleration region as identical to its enclosing ball. The four results remain in Chapter 2 pending explicit scientific consolidation.

All results from the preceding cycle remain consolidated: the [third principal result](../README.md#113-certified-multiscale-enclosure-of-newtonian-differential-acceleration-errors) and [supporting mathematics](multiscale-scientific-details.md#1210-multiscale-newtonian-force-bounds-and-certified-precision) preserve the acquired scientific statements, experiments and limitations. The [full former Chapter 2](https://github.com/alexodas/LeanAsteroidPairs/blob/8c3ee284fb9847bce012880a9db125d343c9266f/docs/work-in-progress.md) preserves the exact earlier narrative, including every intermediate stage. Verification evidence is in [Chapter 4](building-and-verification.md#43-palomar-and-independent-statement-verification).
