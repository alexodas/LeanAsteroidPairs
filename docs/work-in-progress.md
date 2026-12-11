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

### 2.2. Intermediate results

No new intermediate result has been verified for this designated M007 target. The statements in §2.1 are proposed conclusions, not acquired Lean theorems. Formal development and verification have not yet started.

All results from the preceding cycle remain consolidated: the [third principal result](../README.md#113-certified-multiscale-enclosure-of-newtonian-differential-acceleration-errors) and [supporting mathematics](multiscale-scientific-details.md#1210-multiscale-newtonian-force-bounds-and-certified-precision) preserve the acquired scientific statements, experiments and limitations. The [full former Chapter 2](https://github.com/alexodas/LeanAsteroidPairs/blob/8c3ee284fb9847bce012880a9db125d343c9266f/docs/work-in-progress.md) preserves the exact earlier narrative, including every intermediate stage. Verification evidence is in [Chapter 4](building-and-verification.md#43-palomar-and-independent-statement-verification).
