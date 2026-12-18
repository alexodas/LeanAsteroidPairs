# LeanAsteroidPairs

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24868757.svg)](https://doi.org/10.5281/zenodo.24868757)

**Lean 4 and Mathlib formalization of sufficient conditions excluding close encounters between two gravitating bodies under Newtonian gravity and external perturbations.**

Alessandro Odasso conceived and directs the research question of whether an encounter can be **excluded rigorously without first numerically integrating every candidate pair trajectory**. OpenAI ChatGPT (GPT-6) generated the theorem formulations, mathematical proof development and Lean code under his research direction. Lean and independent Comparator kernels check mathematical statements, not astronomical input data, novelty or usefulness; scientific assessment belongs to the **scientific community**.

The framework is intentionally general: the bodies can be **asteroid–asteroid** or **asteroid–planet**. The project is currently a conditional mathematics formalization; **no observed pair or real impact has been ruled out**.

## Table of contents

- [1. Research overview and main results](#1-research-overview-and-main-results)
  - [1.1. Main scientific results](#11-main-scientific-results)
    - [1.1.1. Newtonian close-approach exclusion on a guarded future window](#111-newtonian-close-approach-exclusion-on-a-guarded-future-window)
      - [1.1.1.1. Visual summary](#1111-visual-summary)
    - [1.1.2. Sharp common-displacement stability of Newtonian differential acceleration](#112-sharp-common-displacement-stability-of-newtonian-differential-acceleration)
    - [1.1.3. Certified multiscale enclosure of Newtonian differential-acceleration errors](#113-certified-multiscale-enclosure-of-newtonian-differential-acceleration-errors)
    - [1.1.4. Sharp minimum enclosing balls for Newtonian acceleration images and exact collinear differential-error maxima](#114-sharp-minimum-enclosing-balls-for-newtonian-acceleration-images-and-exact-collinear-differential-error-maxima)
      - [1.1.4.1. Physical model and notation](#1141-physical-model-and-notation)
      - [1.1.4.2. Theorem 1 — The exact minimum enclosing ball](#1142-theorem-1--the-exact-minimum-enclosing-ball)
      - [1.1.4.3. Theorem 2 — Exactly which points touch the enclosing sphere?](#1143-theorem-2--exactly-which-points-touch-the-enclosing-sphere)
      - [1.1.4.4. Theorem 3 — An attained differential maximum and exact collinear cases](#1144-theorem-3--an-attained-differential-maximum-and-exact-collinear-cases)
      - [1.1.4.5. Theorem 4 — A four-contact enclosure and explicit precision](#1145-theorem-4--a-four-contact-enclosure-and-explicit-precision)
      - [1.1.4.6. Scope, interpretation and formal evidence](#1146-scope-interpretation-and-formal-evidence)
  - [1.2. Scientific details and supporting lemmas](docs/main-result-details.md#12-scientific-details-and-supporting-lemmas)
    - [1.2.11. Exact Newtonian acceleration image geometry and independent differential errors](docs/main-result-details.md#1211-exact-newtonian-acceleration-image-geometry-and-independent-differential-errors)
- [2. Work in progress](docs/work-in-progress.md#2-work-in-progress)
- [3. Scientific audience and possible relevance](docs/scientific-audience.md#3-scientific-audience-and-possible-relevance)
- [4. Building and verification](docs/building-and-verification.md#4-building-and-verification)
  - [4.1. Canonical Lean module catalogue](docs/building-and-verification.md#41-canonical-lean-module-catalogue)
  - [4.2. Lean toolchain and build commands](docs/building-and-verification.md#42-lean-toolchain-and-build-commands)
  - [4.3. Palomar and independent statement verification](docs/building-and-verification.md#43-palomar-and-independent-statement-verification)
    - [4.3.1. Newtonian close-approach exclusion on a guarded future window](docs/building-and-verification.md#431-newtonian-close-approach-exclusion-on-a-guarded-future-window)
    - [4.3.2. Historical verification record](docs/building-and-verification.md#432-historical-verification-record)
    - [4.3.3. Sharp common-displacement stability of Newtonian differential acceleration](docs/building-and-verification.md#433-sharp-common-displacement-stability-of-newtonian-differential-acceleration)
    - [4.3.4. Certified multiscale enclosure of Newtonian differential-acceleration errors](docs/building-and-verification.md#434-certified-multiscale-enclosure-of-newtonian-differential-acceleration-errors)
    - [4.3.5. Sharp enclosing balls and exact collinear differential-error maxima](docs/building-and-verification.md#435-sharp-enclosing-balls-and-exact-collinear-differential-error-maxima)
  - [4.4. Human direction and AI-generated mathematics](docs/building-and-verification.md#44-human-direction-and-ai-generated-mathematics)
  - [4.5. Running independent verification](docs/building-and-verification.md#45-running-independent-verification)
- [5. Research roadmap and open questions](docs/research-roadmap.md#5-research-roadmap-and-open-questions)
- [6. Research methodology and maintenance rules](docs/maintenance-rules.md#6-research-methodology-and-maintenance-rules)
- [7. References](#7-references)

## 1. Research overview and main results

[↑ Back to table of contents](#table-of-contents)

The research aims to produce a verifiable **Exclusion Certificate Demonstrated** for specified retrospective or prospective encounter windows and a declared physical model, using initial orbital states and rigorous analytic and numerical bounds. The intended scope includes distance-only and close-and-slow encounters. The first principal theorem is a conditional exclusion certificate for a future distance-only window. The second principal theorem provides sharp spatial differential-force estimates that may improve later certificates. The third principal theorem provides an arbitrarily accurate certified enclosure of the maximum spatial differential-acceleration error for supplied self-similar covers. The fourth principal result determines the exact minimum enclosing ball of a Newtonian acceleration image, its contacts, exact collinear differential-error maxima and a four-contact enclosure for independent positional uncertainty. None supplies validated inputs or excludes a real astronomical encounter; the broader dynamical and observational objectives remain open. A failed sufficient-condition test means **Not Established**, never proof that an encounter occurs.

The first consolidated principal result is a formally verified **Newtonian close-approach exclusion theorem**; the second is a sharp common-displacement stability theorem; the third is a certified multiscale enclosure and contraction theorem; the fourth is a four-statement result on sharp Newtonian image geometry and independent differential errors. The second and fourth principal results are registered in the Palomar Registry; their versioned records are linked in §§1.1.2 and 1.1.4. The [roadmap](docs/research-roadmap.md) presents the outstanding scientific objectives.

### 1.1. Main scientific results

This section is cumulative: each formally established result promoted by the project lead has its own permanent numbered subsection; the four complementary Newtonian geometry statements are presented together in §1.1.4 with individually identified formal references. The selection of a theorem for independent Comparator checking or a Palomar candidate does not replace earlier principal results. Supporting mathematics remains in [§1.2](docs/main-result-details.md#12-scientific-details-and-supporting-lemmas).

#### 1.1.1. Newtonian close-approach exclusion on a guarded future window

<!-- MAIN_RESULT_DESCRIPTION_BEGIN:AsteroidPairs.RelativeModel.euclidean_excludes_close_of_newtonian_initial_certificate -->
Can we exclude a close approach between two gravitating bodies over a future time window from their initial relative state and rigorous force bounds, without numerically propagating every candidate orbit? This theorem provides a conditional certificate for asteroid–asteroid and asteroid–planet systems.

**The relative motion.** Let t₀ and t₁ be the initial and final epochs, with t₁ ≥ t₀; T = t₁ − t₀ is the elapsed time. The target set W lies within this connecting interval. At time t, the relative position q(t) is the position of body 2 minus that of body 1, in three-dimensional real space. Its first time derivative v(t) = q′(t) is the relative velocity; its second derivative q″(t) is the relative acceleration. The initial position is q₀ = q(t₀), the initial velocity v₀ = v(t₀), and the initial speed V₀ = ‖v₀‖₂, where ‖·‖₂ denotes the Euclidean norm (square root of the sum of squared coordinates).

Let G be the nonnegative gravitational constant and m₁, m₂ the nonnegative masses. Their mutual gravitational parameter is μ = G(m₁ + m₂). Write Tidal(t, q) for the external differential gravitational acceleration and NG₁(t), NG₂(t) for the two separately selected non-gravitational acceleration histories. The full external relative acceleration is

    A_ext(t, q) = Tidal(t, q) + NG₂(t) − NG₁(t).

An existing differentiable solution must obey the modeled relative equation. Away from zero separation it is

    q″(t) = −μ q(t) / ‖q(t)‖₂³ + A_ext(t, q(t)).

Mutual gravity is parallel to q(t); the external acceleration need not be.

**Bounding the relative acceleration.** Choose a closed Euclidean ball of radius D ≥ 0 centered at q₀, and a positive clearance ρ with ρ + D ≤ ‖q₀‖₂. Every position in the ball is at least ρ from zero separation. This does not assume the orbit stays inside the ball.

Let A₀ ≥ 0 bound the external acceleration at the fixed initial position, and L ≥ 0 be a common spatial Lipschitz bound on the ball. At every time in the connecting interval and for any two positions x and y inside the closed ball, require

    ‖A_ext(t, q₀)‖₂ ≤ A₀,
    ‖A_ext(t, x) − A_ext(t, y)‖₂ ≤ L · ‖x − y‖₂.

The time-only NG histories contribute to A₀ but cancel from the spatial difference, so they add no spatial variation to L. The external acceleration everywhere in the ball is bounded by E = A₀ + LD. The mutual gravitational acceleration is bounded by μ / ρ² there. Hence the total acceleration bound is B = μ / ρ² + E, and while the trajectory is inside the ball, ‖q″(t)‖₂ ≤ B.

**First inequality: the trajectory cannot leave the ball.** Starting at speed V₀, the acceleration bound gives speed at most V₀ + BT and displacement from q₀ at most (V₀ + BT)T before a possible first exit. To exit the ball, the continuous trajectory would have to reach its boundary at distance D. This is impossible if

    (V₀ + BT)T < D.

Therefore the trajectory remains inside the ball and the acceleration and speed bounds hold throughout the connecting interval.

**Second inequality: angular momentum forbids a close approach.** Define the specific relative angular momentum h(t) = q(t) × v(t), where × denotes the vector cross product. Its initial magnitude is H₀ = ‖q₀ × v₀‖₂. Its time derivative h′(t) is the specific torque:

    h′(t) = q(t) × q″(t) = q(t) × A_ext(t, q(t)).

Mutual gravity contributes zero torque because it is parallel to q(t). Since Q = ‖q₀‖₂ + D bounds the separation, the specific torque has magnitude at most K = QE. Over time T, the angular momentum magnitude can decrease by at most KT. Thus ‖h(t)‖₂ ≥ H₀ − KT.

Choose a nonnegative encounter radius R. An encounter at a target time would imply ‖q(t)‖₂ ≤ R and, by the Euclidean cross-product inequality, ‖h(t)‖₂ ≤ R(V₀ + BT). This contradicts the guaranteed lower bound if

    R(V₀ + BT) + KT < H₀.

**Conclusion.** Under the stated hypotheses and both strict inequalities, ‖q(t)‖₂ > R for every t in W. No separate speed threshold is needed. A justified physical collision radius can be used as R to exclude modeled geometric collision. The certificate uses rigorous acceleration bounds rather than evaluating q″(t) along a propagated relative orbit.

**Obtaining L.** For N Newtonian external point sources, let M bound each source gravitational parameter (G times source mass), and d > 0 be a certified minimum source clearance in the relevant norm. An admissible bound has the form L = C · N M / d³, where C is dimensionless and L has units of inverse time squared. The classical Euclidean coefficient is 2 with certified segment clearance. The sharp Cartesian maximum-norm coefficient C₃ ≈ 2.5775644212 is separately formalized for Cartesian endpoint clearance, even when the joining segment is unsafe ([Palomar entry](https://palomar-registry.org/entry?id=PALOMAR-2026-11-19-000007&version=1)). These are source-field estimates, not a proof of the required uniform Euclidean L for this theorem. The formal bridge and actual clearance certificates remain open.

**Intended scientific audience.** The result may be a conservative screening method for celestial-mechanics and asteroid-pair researchers, validated-numerics specialists and formal-methods researchers. No speedup is established.

**Limits and verification.** The theorem assumes a full-interval differentiable solution of the totalized Cartesian ODE, with globally continuous physical position. It does not construct that solution, derive observational force or mass enclosures, prove W nonempty, cover a correlated uncertainty family, or certify an actual pair. Choosing NG₁(t) = NG₂(t) = 0 is a nominal model assumption, not proof of absent physical NG forces. Backward-time extension remains open. Failure of a sufficient test means Not Established, not an encounter. Lean/Mathlib compiled the proof; the selected statement passed independent NanoDa and con-ron comparison. Neither mathematical novelty, independent human peer review, observational fidelity nor Palomar acceptance is established.
<!-- MAIN_RESULT_DESCRIPTION_END:AsteroidPairs.RelativeModel.euclidean_excludes_close_of_newtonian_initial_certificate -->

![Proof flow: relative acceleration, first-exit guard, angular-momentum gap, and conditional exclusion](docs/figures/r059-proof-flow.svg)

*Figure — Logical structure of the exclusion proof. The first inequality establishes ball containment, so the acceleration and torque bounds become valid over the whole connecting interval. The second inequality then excludes a close approach at every target time.*

The [exact Lean theorem and proof](AsteroidPairs/NewtonianGuardedWindow.lean) and [supporting mathematics in §1.2](docs/main-result-details.md#12-scientific-details-and-supporting-lemmas) provide the formal references. For the precise Newtonian coefficient estimates, their domains, individual-source bounds and norm distinctions, see [§1.2.6](docs/main-result-details.md#126-uniform-anchored-force-bounds-and-quantitative-newtonian-estimates). The scientific description above is identical to `project.description` in the [preserved Palomar metadata](palomar/r059-newtonian-exclusion-description-v2/formalization.yaml). This is an editorial revision of the same selected theorem, not a new proof, result or registered entry. Technical verification evidence is recorded in [Chapter 4](docs/building-and-verification.md#43-palomar-and-independent-statement-verification).

[↑ Back to table of contents](#table-of-contents)

##### 1.1.1.1. Visual summary

![Guarded Newtonian exclusion window](docs/figures/r059-exclusion-window.svg)

*Figure — Schematic geometry of the certified ball and the two sufficient inequalities. The figure is illustrative and does not depict a propagated physical orbit. See the [full theorem statement](AsteroidPairs/NewtonianGuardedWindow.lean), [supporting mathematical details](docs/main-result-details.md), and [technical verification](docs/building-and-verification.md).*

#### 1.1.2. Sharp common-displacement stability of Newtonian differential acceleration

<!-- MAIN_RESULT_DESCRIPTION_BEGIN:AsteroidPairs.physicalNewtonianAcceleration_translated_commonDisplacement_optimal -->
**The question.** Two nearby bodies may experience almost the same gravitational acceleration from a distant source, such as the Sun. If both positions have a common error relative to that source, how much can their differential acceleration change? Relative motion depends on the difference of the two accelerations. Bounding the errors independently can lose an important cancellation.

**The physical field.** Work in three-dimensional real Euclidean space. Let z be a fixed point source, G the gravitational constant, M its mass and μₛ = GM ≥ 0 its gravitational parameter, with units of length cubed divided by time squared. For x ≠ z, define

    g(x) = −μₛ (x − z) / ‖x − z‖₂³.

Here ‖·‖₂ is Euclidean length. Gravity points towards z. The first spatial derivative Dg(x), the tidal tensor, is a linear map describing infinitesimal acceleration changes. Its derivative D²g(x) is a bilinear map. Write ‖·‖ₒₚ for the induced Euclidean operator norm: the supremum of output lengths over inputs of length at most one, independently for each input of a multilinear map.

**A — Exact local sensitivity.** At every x ≠ z, writing r = ‖x − z‖₂, the actual second Fréchet derivative has exactly the norm

    ‖D²g(x)‖ₒₚ = 6μₛ/r⁴.

Two unit radial inputs attain this norm. The proof differentiates the actual field, uses symmetry and the Euclidean polarization identity to control arbitrary input directions, and obtains equality on radial inputs. The fourth power shows how rapidly this sensitivity decreases with distance.

**B — Global tidal stability with only endpoint clearance.** Let d > 0 be a guaranteed minimum distance from the source. For any x and y with ‖x − z‖₂ ≥ d and ‖y − z‖₂ ≥ d,

    ‖Dg(x) − Dg(y)‖ₒₚ ≤ (6μₛ/d⁴) ‖x − y‖₂.

The joining segment may cross the excluded ball or even pass through z. A local derivative bound alone is insufficient on this nonconvex domain. Instead, the proof compares radial and angular parts of the two exact tidal tensors, using Euclidean geometry and inverse-power inequalities. For every fixed z, μₛ > 0 and d > 0, any coefficient below 6 fails for some admissible distinct points. Radially aligned points approaching the boundary give the counterexamples.

**C — The selected common-displacement theorem.** Let x₁ and x₂ be the body positions and q = x₂ − x₁ their separation vector. Let δ be a common displacement relative to the source. Their separation does not change. Before and after the displacement the exact differential accelerations are

    A = g(x₂) − g(x₁),
    Aδ = g(x₂ + δ) − g(x₁ + δ).

Assume that every point of the original straight pair segment from x₁ to x₂ and every point of the displaced straight pair segment from x₁ + δ to x₂ + δ is at distance at least d > 0 from z. No clearance is required on the segments joining corresponding points of the two configurations or on the region swept between them. The theorem proves

    ‖Aδ − A‖₂ ≤ (6μₛ/d⁴) ‖q‖₂ ‖δ‖₂.

Compare the force curves along the two safe segments at the same parameter t from 0 to 1. Corresponding points differ by δ. The derivative of the difference of the curves is the difference of their tidal tensors applied to q. Result B bounds its norm by (6μₛ/d⁴)‖q‖₂‖δ‖₂. The scalar-parameter mean-value inequality proves the result without evaluating the force on unsafe displacement paths.

**Optimality of C.** For every fixed z, μₛ > 0, d > 0 and real C < 6, there are admissible positions with q ≠ 0 and δ ≠ 0 for which

    ‖Aδ − A‖₂ > (Cμₛ/d⁴) ‖q‖₂ ‖δ‖₂.

Take a radial pair at distances d and d+h and shift both bodies outward by h > 0. Both segments are safe and both lengths equal h. The norm of the differential change is the positive inverse-square second difference, bounded below by 6μₛh²/(d+2h)⁴. Choosing h sufficiently small makes this greater than Cμₛh²/d⁴. Thus 6 is the least universal coefficient, not necessarily attained by a nonzero finite displacement. When μₛ = 0 only the upper bound is asserted.

**Why this is useful.** Both the pair separation and the common displacement appear as factors. A close pair far from a source can therefore have a much smaller guaranteed differential-acceleration error than separate acceleration estimates suggest. A common shift of the source is equivalent to an opposite shift of both bodies. If Q bounds the separation and ε bounds the common displacement, the certified acceleration-error budget is 6μₛQε/d⁴.

For comparison, if each individual displacement segment also maintains clearance d, the classical first-derivative bound 2μₛ/d³ gives an independent-error budget of 4μₛε/d³. Where both sets of assumptions hold and μₛε > 0, the ratio of the two budgets is 3Q/(2d). For Q/d = 0.0001, the differential budget is about 6,667 times smaller. This compares upper bounds, not measured errors or computing times. Preserving cancellation may improve rigorous residual estimates for asteroid pairs, asteroid–planet systems and other problems involving correlated gravitational uncertainty.

**Scope and limits.** A has an exact norm; B and C have universally optimal coefficients. The selected theorem combines both conclusions of C; A and B are supporting results, not individually selected for independent comparison. All are spatial results for an exact point-source field in the Euclidean norm. They do not construct trajectories, certify whole-interval existence, bound propagated orbital errors, exclude observed encounters or establish novelty or speed advantage. Lean/Mathlib has compiled the substantive proofs. Independent comparison of the complete selected statement is a separate step; external registration and specialist scientific assessment are not established.
<!-- MAIN_RESULT_DESCRIPTION_END:AsteroidPairs.physicalNewtonianAcceleration_translated_commonDisplacement_optimal -->

**Verification and registry record.** The preserved description above records its preparation-time status; the complete selected statement subsequently passed independent comparison. This theorem has been registered in the Palomar Registry: [https://palomar-registry.org/entry.html?id=PALOMAR-2026-12-05-000030&version=1](https://palomar-registry.org/entry.html?id=PALOMAR-2026-12-05-000030&version=1).

![Endpoint-only tidal stability](docs/figures/newtonian-endpoint-clearance.svg)

*Figure — The endpoint-only tensor bound applies even when the joining segment crosses the excluded region.*

![Common displacement of a pair](docs/figures/newtonian-common-displacement.svg)

*Figure — Both pair segments are safe; the paths between corresponding positions need not be safe. The separation q is unchanged.*

[Exact Lean proof](AsteroidPairs/NewtonianSecondDerivative.lean) · [Supporting mathematics](docs/main-result-details.md#129-newtonian-second-derivative-and-differential-stability) · [Historical candidate metadata](palomar/r109-sharp-common-displacement-stability-v2/formalization.yaml).

[↑ Back to table of contents](#table-of-contents)

#### 1.1.3. Certified multiscale enclosure of Newtonian differential-acceleration errors

**Physical model and positional uncertainty.** We start from known nominal Cartesian positions x₁ and x₂ in three-dimensional space, with the gravitational source at the origin. We model the unknown positional error through the following assumptions (Figure 1).

1. **Common displacement.** The same unknown vector δ is added to both reference positions, giving x₁ + δ and x₂ + δ.
2. **Preserved relative geometry.** As a consequence, the pair undergoes a rigid translation: (x₂ + δ) − (x₁ + δ) = q = x₂ − x₁. Both the Euclidean separation ‖q‖₂ and the direction of the separation vector (when nonzero) remain unchanged.
3. **Planar approximation.** We assume the common displacement lies in a fixed, known two-dimensional linear plane Π in three-space. Its orientation is specified by the physical uncertainty model, but is unrestricted by the theorem. This approximation must be justified for the intended application; any neglected out-of-plane uncertainty requires separate control.
4. **Bounded displacement.** We assume ‖δ‖₂ ≤ ε. The admissible displacement vectors therefore form a disk of radius ε in Π. The actual δ is unknown in both magnitude and direction.

**From the displacement disk to a tessellation.** The disk's center 0 denotes no displacement, not the gravitational source or either asteroid. Each point represents a complete hypothetical pair configuration (x₁ + δ, x₂ + δ). For a known orthonormal basis p₁, p₂ of Π, a sampled point with planar coordinates (a,b) specifies the full three-dimensional vector δ = a p₁ + b p₂. Its magnitude is √(a² + b²); its direction is also known for a nonzero sample. We can thus evaluate the Newtonian differential-acceleration error at sampled configurations without knowing the actual displacement.

**Our methodological choice is to tessellate displacement space, not the segment joining the asteroids.** We divide a straight-sided representation of the uncertainty region into cells with no gaps or overlapping interiors, investigating patterns with self-similar refinement. Each cell represents a family of translated pairs. Suitable triangles let us bound the continuous maximum using vertex evaluations and a rigorous size- and shape-dependent correction. Squares and rhombi can be split into suitable triangles; refinement reduces the correction quadratically while the physical uncertainty remains fixed.

A finite straight-sided tessellation cannot reproduce an exact disk: a circumscribed polygon gives an upper enclosure, while an inscribed polygon requires a separate bound for the omitted boundary region. The theorem generalizes the method to supplied triangular covers, without requiring disjoint interiors, a particular substitution rule or aperiodicity. Figure 3 shows the finite octagonal-inspired example.

<!-- MAIN_RESULT_DESCRIPTION_BEGIN:AsteroidPairs.physicalDifferentialAcceleration_selfSimilar_contraction -->
**Physical motivation.** Consider two asteroids subject to the Newtonian attraction of a point source, such as the Sun. Their nominal Cartesian positions are known, but their common position relative to the source is uncertain. We model this uncertainty by the same unknown displacement vector δ added to both bodies, preserving the length and direction of their relative separation vector. If the admissible displacements lie in a known plane and have Euclidean length at most ε ≥ 0, they form a disk in displacement space. Its center represents zero displacement. Each point specifies an entire translated pair, not a point between the asteroids. We choose to investigate tessellations of a straight-sided representation of this region that permit self-similar refinement. Planarity is a possible physical approximation; the theorem does not impose a particular plane or its orientation.

**Mathematical formulation.** Let x₁ and x₂ be the nominal positions in real Euclidean three-space, with the source at the origin. Let μₛ = GMₛ ≥ 0 be its gravitational parameter, where G is the gravitational constant and Mₛ is the source mass. Write ‖·‖₂ for Euclidean length. The acceleration at a nonzero position x is

    g(x) = −μₛx/‖x‖₂³.

Define the differential acceleration and its error under a common displacement by

    F(δ) = g(x₂ + δ) − g(x₁ + δ),
    E(δ) = ‖F(δ) − F(0)‖₂.

The objective is to enclose the worst-case error S = sup_{δ∈D} E(δ), where D is a fixed convex domain of displacement vectors and sup denotes the least upper bound. Assume that both reference positions and both displaced positions for every δ in D have distance at least d > 0 from the source.

**Geometric assumptions.** For every nonnegative integer refinement level k, assume a nonempty finite set Vₖ of sampled vertices contained in D and a covering of D by triangles with vertices in Vₖ. Each triangle has two equal legs of length hₖ = h₀/λ^k, where h₀ > 0 is the initial leg length and λ > 1 is the dimensionless refinement scale factor. The angle θ between these legs satisfies 0 ≤ θ ≤ θ_max ≤ π/2 (radians), where θ_max is fixed. Every point of D is a convex combination of the three vertices of a covering triangle. Equivalently, for some apex x and leg vectors e,f, the vertices x, x+e, x+f belong to Vₖ, ‖e‖₂² = ‖f‖₂² = hₖ², and their Euclidean inner product is ⟨e,f⟩ = hₖ² cos θ. The point equals s x + t(x+e) + u(x+f), with nonnegative weights s,t,u summing to one. Zero-angle degeneracy is permitted. The same D and physical parameters are used at every level.

**The theorem.** Define the maximum sampled error and corresponding upper bound by

    Lₖ = max_{δ∈Vₖ} E(δ),
    Uₖ = Lₖ + 3μₛh₀²/[d⁴(1 + cos θ_max) λ^(2k)].

The finite sample maximum is expressed as a supremum in Lean. The theorem proves, for every k,

    Lₖ ≤ S ≤ Uₖ.

The interval width Wₖ = Uₖ − Lₖ satisfies

    Wₖ₊₁ = Wₖ/λ².

For every positive absolute tolerance τ there exists a finite k with Wₖ < τ. Thus both endpoints converge to S. The interval encloses the worst-case error, not every individual error from below. All error values, interval endpoints, widths and tolerances have acceleration units.

**Proof principle.** An unsampled interior point may have a larger error than all three vertices. Barycentric cancellation removes the linear terms in the vector acceleration-error expansion about that point, bounding the possible excess rather than excluding it. The Newtonian acceleration scales as inverse distance squared, its first derivative as inverse distance cubed, and its second derivative as inverse distance to the fourth power. Convexity preserves clearance along the displacement paths. For a nondegenerate equal-leg triangle the squared circumradius is r² = hₖ²/[2(1 + cos θ)]. The formal geometric identity bounds the weighted squared distances (also in the permitted degenerate case). Multiplying by the Newtonian two-field quadratic-remainder coefficient 6μₛ/d⁴ gives the certified correction 3μₛhₖ²/[d⁴(1 + cos θ)]. The common angle bound gives the global correction; finite sample membership gives the lower bound. Geometric contraction follows from the length scaling.

**Scientific significance and limitations.** The preceding sharp common-displacement stability theorem gives a universal upper bound with no directional restriction, under its own pair-segment clearance assumptions. The present theorem exploits supplied geometric covers to obtain arbitrarily precise, configuration-specific enclosures. When both apply to the same domain and the true maximum is strictly below the universal bound, sufficiently fine refinement guarantees a tighter upper estimate. No particular substitution generator, disjointness or infinite tiling is assumed. The theorem does not construct covers; an exact circular boundary requires separate treatment, and finite-precision implementations require certified rounding-error bounds. The physical common-displacement and planar assumptions require justification in applications. No claim of mathematical priority, observational validation, encounter exclusion, or computational superiority is made.
<!-- MAIN_RESULT_DESCRIPTION_END:AsteroidPairs.physicalDifferentialAcceleration_selfSimilar_contraction -->

**Why sampling the vertices gives a certified bound (Figure 2).** The error at an unsampled point δ inside a triangle may exceed the largest error at its three vertices x, x+e and x+f. Barycentric cancellation does not rule out such an interior maximum. Instead, every point δ is a weighted average of the vertices, with weights chosen for that point. These weights cancel the linear terms in the vector acceleration-error expansion about δ. Only the quadratic remainder needs to be bounded.

The Newtonian acceleration scales as the inverse square of source distance, its first derivative as the inverse cube, and its second derivative as the inverse fourth power. Barycentric cancellation removes the first-order terms, so the remaining bound is quadratic in the triangle size and governed by the second derivative. This explains the dependence hₖ²/d⁴ rather than a first-order estimate proportional to hₖ/d³. Multiplying the geometric squared circumradius r² by the Newtonian quadratic-remainder coefficient 6μₛ/d⁴ converts a squared-distance bound into an acceleration-error bound. Their product bounds the possible excess over the sampled maximum:

    r² = hₖ² / [2(1 + cos θ)],
    (6μₛ/d⁴) r² = 3μₛhₖ² / [d⁴(1 + cos θ)],
    E(δ) ≤ max{E(x), E(x+e), E(x+f)} + 3μₛhₖ² / [d⁴(1 + cos θ)].

Thus the factor 2 in the first formula comes from triangle geometry, while d⁴ comes from the Newtonian field bound. The circumcircle is a local geometric tool, not the physical uncertainty disk. Applying this bound throughout the cover and replacing θ by the common upper bound θ_max gives the theorem's global correction.

**The theorem at a glance.** Under the clearance, convexity and covering hypotheses stated above, the following table gives the complete enclosure and explains the symbols used in its formulas. All vector quantities are expressed in the same three-dimensional Cartesian frame.

| Quantity | Formula | Meaning of the symbols |
| --- | --- | --- |
| Newtonian acceleration | g(x) = −μₛx/‖x‖₂³ | x ≠ 0: position relative to the source; μₛ = GMₛ ≥ 0: gravitational parameter; G: gravitational constant; Mₛ: source mass; ‖·‖₂: Euclidean norm. |
| Differential acceleration | F(δ) = g(x₂ + δ) − g(x₁ + δ) | x₁, x₂: nominal positions of the two bodies; δ: common displacement vector; F: difference of their accelerations. |
| Error at a displacement | E(δ) = ‖F(δ) − F(0)‖₂ | F(0): differential acceleration at zero displacement (reference configuration); E: magnitude of the change in differential acceleration. |
| Worst-case error | S = sup_{δ∈D} E(δ) | D: fixed admitted convex domain of displacement vectors; S: least upper bound (supremum) of E over D; ∈ denotes set membership. |
| **Sample lower bound** | **Lₖ = max_{δ∈Vₖ} E(δ)** | k = 0, 1, 2, …: refinement level; Vₖ: nonempty finite set of vertices in D at level k; max: largest sampled value. |
| Refinement geometry | hₖ = h₀/λ^k | h₀ > 0: initial equal-leg length of the covering triangles; hₖ: equal-leg length at level k; λ > 1: dimensionless refinement scale factor. |
| Upper bound | Uₖ = Lₖ + 3μₛh₀²/[d⁴(1 + cos θ_max) λ^(2k)] | Uₖ: certified upper bound; d > 0: guaranteed minimum distance of both nominal and all admitted displaced positions from the source; θ_max: maximum allowed angle between the equal legs, in [0, π/2] radians; cos: cosine; π: circle constant. |
| **Certified interval** | **Lₖ ≤ S ≤ Uₖ**, or S ∈ [Lₖ, Uₖ] | The unknown supremum S belongs to the closed interval with lower endpoint Lₖ and upper endpoint Uₖ. |
| Interval width | Wₖ = Uₖ − Lₖ = 3μₛh₀²/[d⁴(1 + cos θ_max) λ^(2k)] | Wₖ: width of the certified interval, in acceleration units, as are S, Lₖ and Uₖ. |
| Contraction | Wₖ₊₁ = Wₖ/λ² | Wₖ₊₁: width at the next refinement level; λ² determines the reduction factor. |
| Arbitrary accuracy | For every τ > 0 there is a finite k with Wₖ < τ. | τ: any prescribed positive absolute tolerance, in acceleration units. |

**Notation.** All positions, displacement vectors and accelerations belong to real Euclidean three-space; the uncertainty region may lie in a plane. The subscript k identifies a refinement level, and the subscripts 1 and 2 identify the bodies.

| Symbol | Meaning |
| --- | --- |
| x, x₁, x₂ | Source-relative position; reference positions of bodies 1 and 2 |
| q | Fixed pair separation vector x₂ − x₁, unchanged by a common displacement |
| δ, 0, ε | Common displacement, zero displacement (reference pair), and radius of the motivating disk |
| Π | Known two-dimensional linear displacement plane; arbitrary orientation in three-space (planar application) |
| p₁, p₂; a, b | Known orthonormal basis vectors of Π and planar coordinates of a sample; δ = a p₁ + b p₂ |
| G, Mₛ, μₛ | Gravitational constant, source mass, and gravitational parameter μₛ = GMₛ ≥ 0 (length³/time²) |
| g(x) | Newtonian acceleration −μₛx/‖x‖₂³ at a nonzero x |
| F(δ), F(0) | Differential acceleration after displacement and at the reference configuration |
| E(δ) | Euclidean magnitude of the change in differential acceleration |
| D | Fixed admitted convex region in displacement space; each point represents a translated pair |
| d | Positive guaranteed minimum source clearance for both reference and all admitted displaced positions (length) |
| Vₖ | Nonempty finite set of sampled vertices contained in D at level k |
| x, e, f | In displacement space: triangle apex and equal-length leg vectors; vertices x, x+e, x+f |
| s, t, u | Nonnegative barycentric weights summing to one, with δ = sx + t(x+e) + u(x+f) |
| h₀, hₖ | Initial and level-k equal-leg lengths, hₖ = h₀/λ^k (length) |
| θ, θ_max | Triangle apex angle and its fixed upper bound: 0 ≤ θ ≤ θ_max ≤ π/2 (radians) |
| c, r | Circumcenter and circumradius of a nondegenerate covering triangle in Figure 2; r² = hₖ²/[2(1 + cos θ)] (length²) |
| λ, k | Dimensionless scale factor λ > 1 and nonnegative integer refinement level |
| S, Lₖ, Uₖ | True worst-case error, sampled lower bound, and certified upper bound (acceleration) |
| B | Universal upper bound from the preceding stability theorem, when applicable to the same domain (acceleration) |
| Wₖ, τ | Width of the certified interval and prescribed positive absolute tolerance (acceleration) |
| ‖·‖₂, ⟨·,·⟩ | Euclidean norm and inner product |
| cos, π | Cosine function and the circle constant |
| sup, max, ∈, ≤ | Least upper bound, attained maximum, set membership, and less than or equal to |

The numerical meaning is simple: evaluate E at every sampled vertex, keep the largest value Lₖ, then add Wₖ to obtain Uₖ. Refine until the width meets the required tolerance. Both endpoints converge to S without a separate optimization step; the midpoint estimates S with error at most Wₖ/2. For safety decisions use Uₖ. Intersections of successive certified intervals can enforce nesting even when the raw intervals are not nested. Finite-precision implementations must also account for outward evaluation errors.

**Illustrative example.** For two asteroids 10,000 km apart, at a midpoint distance of 2.5 AU, assume a common planar uncertainty of radius 1,000 km. In this example only, the pair is tangential and the displacement plane perpendicular to the separation vector. A square of side 2,000 km encloses the disk. With λ = 1 + √2 and θ_max = π/2, the geometric width shrinks as follows:

| Level k | Wₖ (m/s², approximate) | Width relative to S |
| ---: | ---: | ---: |
| 0 | 8.14021 × 10⁻¹⁴ | 40.0% |
| 1 | 1.39664 × 10⁻¹⁴ | 6.86% |
| 2 | 2.39626 × 10⁻¹⁵ | 1.18% |
| 3 | 4.11132 × 10⁻¹⁶ | 0.202% |
| 4 | 7.05392 × 10⁻¹⁷ | 0.0347% |

The earlier sharp stability bound for the disk is approximately 4.07011 × 10⁻¹³ m/s²; the analytic maximum in this special geometry is approximately 2.03504 × 10⁻¹³ m/s². At level four the square upper bound is approximately 2.03575 × 10⁻¹³ m/s². These are illustrative estimates, not outward-rounded numerical certificates or observations. The square's upper bound also applies to the disk, but its sample lower bound does not generally do so. The [full calculation and assumptions](docs/multiscale-scientific-details.md#121013-illustrative-solar-system-scale-calculation) are retained separately.

**Complementarity of the two theorems.** The [preceding stability theorem (§1.1.2)](#112-sharp-common-displacement-stability-of-newtonian-differential-acceleration) provides a sharp universal upper bound under its pair-segment clearance assumptions, without restricting the direction of the common displacement in three-dimensional space. The present multiscale theorem exploits additional knowledge of the geometry of the admitted uncertainty region. In particular, when common displacements can be modelled in a single known plane, tessellation and self-similar refinement provide a configuration-specific enclosure with arbitrarily small width under the stated covering hypotheses.

Let B denote the preceding stability bound for the same admitted domain D. Whenever both theorems apply, Lₖ ≤ S ≤ min(Uₖ, B). If S < B, sufficiently fine refinement guarantees Uₖ < B. The two results are thus complementary: the former has greater geometric generality, while the latter can provide greater precision. A planar approximation alone does not guarantee improvement, and for an exact circular region the separate boundary treatment remains essential.

**Physical relevance and limitations.** Orbit determination uses covariance information to describe direction-dependent uncertainties. This motivates investigating cases in which the common positional uncertainty of a pair is concentrated near a known plane. A planar model is appropriate only when the common-displacement assumption and the neglected normal component are justified or separately bounded. Neither covariance information for individual asteroids nor a statistical confidence region by itself establishes a deterministic common-displacement bound. See the [orbital-modelling discussion](docs/multiscale-scientific-details.md#121014-physical-relevance-of-planar-common-uncertainty). The method improves our estimate, not the physical uncertainty; observational validation and complete orbit-family certification remain separate tasks.

[Exact Lean theorem and proof](AsteroidPairs/NewtonianMultiscaleBounds.lean) · [Full mathematical details and supporting results](docs/multiscale-scientific-details.md#1210-multiscale-newtonian-force-bounds-and-certified-precision) · [Preserved editorial candidate metadata](palomar/multiscale-differential-acceleration-enclosure-v3/formalization.yaml) · [Independent verification in §4.3.4](docs/building-and-verification.md#434-certified-multiscale-enclosure-of-newtonian-differential-acceleration-errors).

The canonical description above is identical to the preserved editorial metadata. The unchanged selected theorem passed Lean and independent NanoDa and con-ron in both the preserved preceding candidate and the editorial v3 candidate; see the exact verification records in §4.3.4. No external submission, registry acceptance, scientific priority, independent specialist review or computational superiority is claimed.

![Physical configuration and displacement space](docs/figures/multiscale-configuration.svg)

*Figure 1 — Left: a common rigid translation of the reference pair in three-dimensional physical space. Right: the disk of possible displacement vectors in a known plane Π of arbitrary orientation. The orthonormal basis p₁, p₂ maps planar sample coordinates (a,b) to the three-dimensional vector δ. The center 0 means no displacement; it is not the gravitational source or a body. The actual displacement is unknown. The exact disk motivates the method but requires separate boundary control.*

![Local triangular enclosure](docs/figures/multiscale-triangle.svg)

*Figure 2 — The vertices are sampled pair configurations; the interior point δ is not necessarily sampled and its error may exceed all three sampled errors. Barycentric cancellation removes the linear terms, and the squared circumradius r² bounds the weighted squared distances. Multiplication by the Newtonian remainder coefficient 6μₛ/d⁴ gives the certified correction. The result bounds the possible excess at every point of the triangle, without assuming that the maximum occurs at a vertex. The circumcircle is not the physical uncertainty disk.*

![Self-similar finite covers](docs/figures/multiscale-refinement.svg)

*Figure 3 — The same square displacement domain D is refined at three levels (2, 10 and 58 prototiles), with each rhombus split along its short diagonal. The dashed circle illustrates a disk inscribed in the square, not an exactly tessellated disk. Each cell represents a family of translated pairs; the square upper bound also bounds the disk, but its sampled lower bound need not. No asteroid segment or orbit is tessellated, and no infinite matching rule or aperiodicity is proved.*

![Certified convergence of the worst-case error](docs/figures/multiscale-convergence.svg)

*Figure 4 — S is the fixed but unknown supremum of the differential-acceleration error over the admitted displacement domain D. The narrowing intervals estimate this one quantity, not the asteroid positions or the radius of uncertainty. The raw intervals are drawn schematically for an illustrative λ = √2, not the silver-ratio calculation. Their widths shrink by λ⁻² at each step even when they are not nested; both endpoints converge to S. Intersections of successive certified intervals can enforce nesting, with width no greater than the current raw width.*

[↑ Back to table of contents](#table-of-contents)


#### 1.1.4. Sharp minimum enclosing balls for Newtonian acceleration images and exact collinear differential-error maxima

[↑ Back to table of contents](#table-of-contents)

**Four complementary theorems, one exact geometric construction.** The problem is to bound the acceleration error caused by finite uncertainty in the positions of two bodies, rather than by a common translation of both bodies as in §1.1.2 and §1.1.3. We first determine the smallest possible ball containing the acceleration image of a single positional ball. Its exact geometry then gives an explicit upper bound on the differential error. We characterize precisely when that bound is attained and obtain a lower bound from only four radial configurations. The proofs use the exact Newtonian field, not a linearization.

All four statements were compiled in Lean/Mathlib and checked together by the independent NanoDa and con-ron kernels. The [full scientific derivations and supporting results](docs/newtonian-enclosing-balls-scientific-details.md#1211-exact-newtonian-acceleration-image-geometry-and-independent-differential-errors) provide the details of the 39 declarations in this block; the [verification record](docs/building-and-verification.md#435-sharp-enclosing-balls-and-exact-collinear-differential-error-maxima) identifies the exact revision and limits of the checks.

##### 1.1.4.1. Physical model and notation

Let the source be at the origin O of three-dimensional Euclidean space and let μ = GMₛ be its gravitational parameter, with G the gravitational constant and Mₛ the source mass. For a nonzero source-relative position y, the acceleration is

    g(y) = −μ y/‖y‖³.

The norm is the usual Euclidean norm. For μ > 0 the acceleration points toward O; its magnitude is μ/‖y‖² for μ ≥ 0. For μ = 0 the acceleration is zero. No particular orbit, inclination, time evolution or planar motion is assumed. The position and acceleration vectors have units of length and acceleration respectively.

For a nominal position x, write r = ‖x‖ > 0 and n = x/r, so ‖n‖ = 1 and x = rn. A deterministic positional uncertainty of radius ε means that the actual position y belongs to the entire closed ball B(x,ε) = {y : ‖y−x‖ ≤ ε}. Require 0 ≤ ε < r. This strict clearance condition excludes the source from the uncertainty ball and gives r−ε ≤ ‖y‖ ≤ r+ε. Nothing is assumed about the probability of positions in this ball. The result covers all possible positions allowed by the stated deterministic model.

Define k = r²−ε² > 0. The image of B(x,ε) under g is the set of all possible acceleration vectors, denoted Gₓ. An enclosing ball of Gₓ is a Euclidean ball in acceleration space, not in physical position space. A position-space ball has a radius measured in length; an acceleration-space ball has a radius measured in acceleration.

##### 1.1.4.2. Theorem 1 — The exact minimum enclosing ball

**Statement.** For μ ≥ 0 and the positional ball above, define an acceleration vector C and an acceleration magnitude ρ by

    C = −μ(r²+ε²)n/k²,
    ρ = 2μεr/k².

Every acceleration in Gₓ satisfies ‖g(y)−C‖ ≤ ρ. Moreover, if any ball of center Z and radius s contains Gₓ, then

    s² ≥ ρ²+‖C−Z‖²,
    s ≥ ρ,
    s = ρ  implies  Z = C.

Thus B(C,ρ) has the smallest possible radius among all enclosing balls of Gₓ, with a unique center. The image has diameter exactly 2ρ: every two admissible positions have acceleration distance at most 2ρ, and two admissible positions attain it. The theorem does not assert that the acceleration image itself is a ball, or that it is convex.

![Actual Newtonian image and its minimum enclosing ball](docs/figures/m007/theorem1-acceleration-image.svg)

*Figure 1 — The teal meridional section of the image is generally not a disk. The dashed blue circle is a section of the enclosing sphere. The inward and outward radial positions give the two antipodal contact accelerations. Position and acceleration panels have separate scales.*


**Why this is exact.** The radial endpoints y₋=(r−ε)n and y₊=(r+ε)n have accelerations −μn/(r−ε)² and −μn/(r+ε)². Their midpoint is exactly C and their half-distance is ρ. Therefore any enclosing ball must have radius at least ρ. This alone does not establish that the ball with center C actually contains every oblique displacement. That is the important inclusion step.

Write R=‖y‖ and t=⟨x,y⟩, the real Euclidean inner product. Expanding ‖y−x‖² ≤ ε² gives 2t ≥ R²+k. Expanding the squared distance to C in acceleration space and using that inequality gives, for μ>0,

    r k² R⁴ (‖g(y)−C‖²−ρ²)/μ²
      ≤ (r−ε−R)(r+ε−R)(rR²+kR+rk) ≤ 0.

The first factor is nonpositive, the second is nonnegative, and the third is positive. All factors used to multiply the squared-distance difference are positive. Hence the claimed containment holds. The zero-field case μ=0 is a singleton. This argument is algebraic and covers the entire positional ball, not merely its surface or finitely many samples.

**Uniqueness and diameter.** The two contact accelerations are a₋=C−ρn and a₊=C+ρn. If they lie in another ball B(Z,s), the average of their squared distances to Z is at most s². The cross terms cancel exactly, leaving

    (‖a₋−Z‖²+‖a₊−Z‖²)/2 = ρ²+‖C−Z‖².

This is the stated center penalty, and forces Z=C when s=ρ. It is a necessary bound for a competing ball, not a sufficient test that the competing ball contains Gₓ. The triangle inequality around C gives the diameter upper bound; the two radial contacts attain it. If ε=0 or μ=0 then ρ=0, the image is a singleton, and the center is still unique.

![Antipodal contact constraints and center penalty](docs/figures/m007/theorem1-center-penalty.svg)

*Figure 2 — Any enclosing ball must contain both attained contacts. The orange ball illustrates the necessary contact constraint at an offset center; it is not asserted to contain the entire image. The general squared-center penalty holds for every Z.*


**Scientific meaning.** This is an exact finite-uncertainty enclosure, with no Taylor remainder or numerical optimization. Its sharpness concerns the smallest enclosing Euclidean ball and the image diameter, not every directional support value.

Formal statement: [`AsteroidPairs.physicalNewtonianAccelerationBall_sharp`](AsteroidPairs/NewtonianEnclosingBall.lean).

##### 1.1.4.3. Theorem 2 — Exactly which points touch the enclosing sphere?

**Statement.** Assume μ>0 and r>ε≥0. For every admissible position y,

    ‖g(y)−C‖ = ρ
      if and only if y = (r−ε)n or y = (r+ε)n.

In particular, for positive ε there are exactly two contact positions, both radial. Their accelerations are C−ρn and C+ρn, respectively. If ε=0 there is one position, since the endpoints coincide. For μ=0 every position maps to zero, so the positive-mass contact characterization must not be used in that case.

The strict inequality in the proof of Theorem 1 is the key. If r−ε<R<r+ε, the product of the first two factors in the polynomial expression is strictly negative. Consequently ‖g(y)−C‖<ρ. Equality is possible only at the two endpoint source distances. At either endpoint, write y=Rm for a unit vector m. The exact radial distance identity is

    ‖Rm−rn‖² = (R−r)² + Rr‖m−n‖².

Since (R−r)²=ε² and the total squared distance is at most ε², the last nonnegative term must vanish. With Rr>0, m=n. Conversely, direct evaluation of the radial accelerations shows that each endpoint gives equality. These arguments prove necessity and sufficiency, not just the existence of two contact points.

![Strictly positive squared gap at intermediate source distances](docs/figures/m007/theorem2-contact-gap.svg)

*Figure 3 — At each fixed R the plotted curve gives the smallest normalized squared gap to the enclosing sphere for the illustrative parameters. The exact algebraic inequality proves strict positivity in the interior, not the numerical sampling of the curve.*


**Why the characterization matters.** The enclosing ball is a relaxation of the true image: most points on its boundary are unattainable. Knowing exactly which contacts are attainable makes it possible to decide when the upper bound obtained by comparing two enclosing balls can actually be sharp.

Formal statement: [`AsteroidPairs.physicalNewtonianAccelerationBall_contact_iff`](AsteroidPairs/NewtonianEnclosingBall.lean).

##### 1.1.4.4. Theorem 3 — An attained differential maximum and exact collinear cases

Consider two nominal positions xᵢ=rᵢnᵢ (i=1,2), with unit directions nᵢ, and actual positions yᵢ satisfying ‖yᵢ−xᵢ‖≤εᵢ<rᵢ. Use the same μ ≥ 0 for the point source and the single-body quantities Cᵢ and ρᵢ for each body. The individual errors are

    Aᵢ = g(yᵢ)−g(xᵢ).

The error in the differential acceleration of body 2 relative to body 1 is A₂−A₁. In contrast to a common displacement, the two position changes yᵢ−xᵢ can have different magnitudes and directions. For the maximum below, independent uncertainty means that every combination of positions in the two balls is admitted. It does not mean a probabilistic independence assumption.

Subtracting the nominal acceleration translates the enclosing ball. Its center becomes −bᵢnᵢ, where

    bᵢ = μεᵢ²(3rᵢ²−εᵢ²)/(rᵢ²(rᵢ²−εᵢ²)²),
    ‖Aᵢ+bᵢnᵢ‖ ≤ ρᵢ.

The nonnegative scalar bᵢ is the inward shift of the error-ball center, not a position shift. For positive μ and εᵢ it is positive and less than ρᵢ. The radial contact errors are

    Aᵢ⁻ = −(ρᵢ+bᵢ)nᵢ,
    Aᵢ⁺ = (ρᵢ−bᵢ)nᵢ.

The superscripts refer to inward and outward positions respectively. The individual errors are not assumed to be radial except at these contacts.

**Universal upper bound.** For any admitted pair, including any pair in a correlated subset of the product, one has

    ‖A₂−A₁‖ ≤ U = ρ₁+ρ₂+‖b₁n₁−b₂n₂‖.

Indeed, put vᵢ=Aᵢ+bᵢnᵢ. Then ‖vᵢ‖≤ρᵢ, and A₂−A₁=v₂−v₁+b₁n₁−b₂n₂. The triangle inequality gives U. This bound retains the difference of the two center vectors rather than replacing it by the sum of their magnitudes. It also permits μ=0 and zero individual uncertainty.

**Attainment and exact equality classification.** Assume now μ>0 and 0<εᵢ<rᵢ for both bodies. Let S be the greatest value of ‖A₂−A₁‖ over the entire product of the two positional balls. Each ball is nonempty, compact and separated from the source. The error norm is continuous on the product, hence a maximizing pair exists. The theorem proves

    S ≤ U,
    S = U if and only if n₂=n₁ or n₂=−n₁,
    S < U otherwise.

The collinearity condition concerns the instantaneous source-relative directions, not the two orbital planes. In the two collinear cases the exact maximum is particularly simple:

| Nominal geometry | Exact maximum |
| --- | --- |
| Same ray, n₂=n₁ | ρ₁+ρ₂+\|b₁−b₂\| |
| Opposite rays, n₂=−n₁ | ρ₁+ρ₂+b₁+b₂ |

![Actual acceleration-error images in same-ray, opposite-ray and noncollinear cases](docs/figures/m007/theorem3-collinear-classification.svg)

*Figure 4 — Filled regions are actual meridional error-image sections. Dashed circles enclose them. The outer-ball extremizers (green segment) are attainable in the two collinear cases; in the noncollinear example the extremal endpoints of the outer balls are not radial contacts of the actual images.*


**Why only collinearity permits equality.** If the bound U is attained, all inequalities in the chain

    ‖(v₂−v₁)+(b₁n₁−b₂n₂)‖
      ≤ ‖v₂−v₁‖+‖b₁n₁−b₂n₂‖
      ≤ ‖v₂‖+‖v₁‖+‖b₁n₁−b₂n₂‖
      ≤ U

must be equalities. Thus each centered error vᵢ has magnitude ρᵢ. By Theorem 2 it must point along nᵢ or −nᵢ. Equality in the middle triangle inequality, with both radii positive, forces the two centered error vectors to point in opposite directions. That requires n₂=±n₁. Compact attainment is what converts impossibility of equality at any pair into the strict inequality S<U.

Conversely, the required radial positions exist explicitly. For the same ray and b₁≤b₂, choose body 1 outward and body 2 inward; if b₂≤b₁, reverse the choices. For opposite rays, choose both inward. In each case the error difference has exactly the stated norm U. These configurations need not be allowed on a smaller correlated domain. Consequently the equality classification for S is a theorem for the full independent product, whereas the upper bound is universal within the respective individual balls.

**Relation to the independent triangle bound.** For each body the largest possible individual error magnitude is Mᵢ=ρᵢ+bᵢ, since the translated ball bounds it and the inward contact attains it. Thus the usual sum bound M₁+M₂ is always at least U. The improvement is exactly b₁+b₂−‖b₁n₁−b₂n₂‖. This follows directly from the proved formulas; it is not a separate independently selected statement. With both shifts positive it is strictly positive except on opposite rays. This comparison does not imply a computational speedup in a real orbit problem.

Formal statement: [`AsteroidPairs.physicalIndependentDifferentialAccelerationError_max_classification`](AsteroidPairs/NewtonianEnclosingBall.lean). The closed scalar collinear formulas and pointwise bound are also proved in the supporting declarations.

##### 1.1.4.5. Theorem 4 — A four-contact enclosure and explicit precision

Retain the positive parameters and full independent product of Theorem 3. We do not generally know the exact S in a noncollinear configuration. However, the four pairs formed by choosing either radial endpoint for each body are admissible. Define

    L = max(‖A₂⁻−A₁⁻‖, ‖A₂⁺−A₁⁻‖,
            ‖A₂⁻−A₁⁺‖, ‖A₂⁺−A₁⁺‖).

Then L≤S≤U. This needs just four differences of explicit radial errors and the closed upper expression. There is no assumption that the maximizing pair is radial at a general angle; L is a lower bound, not an asserted exact maximum.

![Four radial endpoint combinations defining L](docs/figures/m007/theorem4-four-contact-pairs.svg)

*Figure 5 — Each arrow is one possible A₂−A₁. The green panel gives the largest of the four norms in this illustrative configuration. All four pairs are admitted only when the relevant endpoint combinations belong to the joint domain.*


**The relative-width certificate.** Let

    Q = ρ₁+ρ₂+|b₁−b₂|,
    c = ‖n₁+n₂‖/2,
    t = ‖n₁−n₂‖/2,
    d = 2 min(b₁,b₂)t.

The two half-chords c and t are dimensionless and between zero and one. Q and d have acceleration units. The theorem establishes

    Q > 0,   Qc ≤ L ≤ S ≤ U ≤ Q+d.

If the directions are not opposite (n₁+n₂≠0), then c>0, L>0 and

    (U−L)/L ≤ (1+d/Q)/c − 1.

The left side is the relative width of a mathematically certified enclosure, normalized by its positive lower endpoint. It also bounds (S−L)/L and (U−S)/L. It is not a statistical confidence interval. If a desired relative width is τ>0 and the right side is at most τ, the enclosure has met that tolerance under the stated hypotheses.

![Half-chords and ordered enclosure of the unknown maximum](docs/figures/m007/theorem4-chords-and-enclosure.svg)

*Figure 6 — The vector sum and difference measure alignment without selecting an orbital plane. The interval is schematic: only its ordering is known, and no numerical location of S between L and U is assumed.*


The lower chord estimate follows by considering the two mixed radial pairs. Their norms are those of sums of nonnegative multiples of n₁ and n₂. For nonnegative real a,b and unit n,m,

    4‖an+bm‖²−(a+b)²‖n+m‖²
      = (a−b)²‖n−m‖² ≥ 0.

Hence ‖an+bm‖≥(a+b)‖n+m‖/2. Of the two mixed pairs, one has coefficient sum Q, because 0≤bᵢ<ρᵢ. Its norm is therefore at least Qc. For the upper chord estimate, split the center difference using the smaller shift. For example, if b₁≥b₂,

    b₁n₁−b₂n₂ = (b₁−b₂)n₁ + b₂(n₁−n₂).

The triangle inequality gives the desired bound by |b₁−b₂|+d; the other order of shifts is symmetric. Combining these estimates and dividing by positive Qc proves the relative-width certificate.

At alignment, c=1 and d=0, so L=S=U=Q. For fixed positive radial parameters and directions approaching alignment, c tends to one and d to zero; hence the bound tends to zero. At opposite directions c=0, the displayed relative-width bound is not asserted, but the explicit inward pair gives L=S=U by Theorem 3. No monotonic dependence of the width on angle is claimed for arbitrary parameters.

The exact dimensionless ratio

    bᵢ/ρᵢ = εᵢ(3rᵢ²−εᵢ²)/(2rᵢ³)

also shows that the shift is small compared with the radius when εᵢ/rᵢ is small. This is a finite-uncertainty identity, not an approximation; the formal inequality bᵢ<ρᵢ follows because (rᵢ−εᵢ)²(2rᵢ+εᵢ)>0.

**Illustrative numerical example.** Choose consistent scaled units with μ=1, r₁=r₂=3, ε₁=1 and ε₂=0.65. Keep the two uncertainty radii fixed and vary the instantaneous angle between n₁ and n₂. The table evaluates L and U from the formulas (rounded); the relative-width ceiling is the analytic expression above evaluated numerically.

| Angle | L | U | Relative width (U−L)/L | Analytic ceiling |
| ---: | ---: | ---: | ---: | ---: |
| 0° | 0.1749390 | 0.1749390 | 0.0000% | 0.0000% |
| 5° | 0.1748301 | 0.1750422 | 0.1213% | 0.9417% |
| 20° | 0.1732043 | 0.1765321 | 1.9213% | 4.9612% |
| 40° | 0.1681096 | 0.1807042 | 7.4919% | 13.4742% |
| 90° | 0.1555166 | 0.1949775 | 25.3741% | 60.8088% |
| 180° | 0.2088552 | 0.2088552 | 0.0000% | not stated |

![Illustrative computed enclosure widths and analytic ceiling](docs/figures/m007/theorem4-relative-width.svg)

*Figure 7 — The solid curve is the computed enclosure width divided by L; the dashed curve evaluates the analytic ceiling. Both vanish at alignment in this example. The plot is not a numerical maximization of S and does not establish monotonicity.*


The example illustrates an inexpensive enclosure with controlled precision near alignment. The displayed decimal values are floating-point illustrations, not outward-rounded interval endpoints. For a physical certificate the input uncertainties must first be justified and the formulas evaluated with rigorous arithmetic. No claim is made about a particular observed asteroid pair.

Formal statement: [`AsteroidPairs.physicalIndependentDifferentialAccelerationError_fourContact_enclosure`](AsteroidPairs/NewtonianEnclosingBall.lean). In Lean this statement takes an admissible maximizing pair as input; Theorem 3 supplies its existence, and the enclosure holds for every such pair.

##### 1.1.4.6. Scope, interpretation and formal evidence

The four results concern one instantaneous, exact point-source Newtonian field. They permit three-dimensional individual positional balls with different radii and nominal distances. They are complementary to the common-displacement and multiscale results, not replacements for them. The upper bound U remains valid for correlated subsets; the full-product maximum, equality classification and four-contact lower bound must not automatically be transferred to those subsets. In particular a common displacement may exclude the chosen mixed radial pairs. Neither a probability model, an actual orbit, a collision exclusion, a coupled solution over a time interval, nor scientific priority follows from these theorems.

The selected statements are the sharp enclosing-ball theorem, contact characterization, attained maximum classification and quantitative four-contact enclosure. The Lean proof uses half-chords; interpreting them through half-angle sine and cosine is standard Euclidean geometry, but a separate explicit trigonometric bridge is not part of this verified selection. Degenerate two-body parameters are covered by the pointwise bound and the supporting collinear attainment theorem; the positive-parameter iff statement must not be extended to them without separate reasoning.

The [complete mathematical detail](docs/newtonian-enclosing-balls-scientific-details.md#1211-exact-newtonian-acceleration-image-geometry-and-independent-differential-errors) contains the algebra, topology, proof dependencies, boundary cases and exact formal references. The [figure companion](docs/m007-explanatory-figures.md) explains every diagram. The [editorial candidate package](palomar/newtonian-enclosing-balls-and-differential-maxima-v3/formalization.yaml) contains the current joint scientific description and preserves the verified mathematical inputs; the [completed verification](docs/building-and-verification.md#435-sharp-enclosing-balls-and-exact-collinear-differential-error-maxima) establishes the successful comparison at the recorded revision.

**Palomar Registry record.** The four selected statements were registered together on 18 December 2026 as [PALOMAR-2026-12-18-000170 (version 1)](https://palomar-registry.org/entry.html?id=PALOMAR-2026-12-18-000170&version=1). The public record identifies the pinned formalization, successful mechanical verification by Lean, con-ron and NanoDa, and the automated review of the statement’s correspondence to the informal description. Registration is not independent human specialist peer review, proof of mathematical priority, observational validation or evidence of comparative performance. See [§4.3.5](docs/building-and-verification.md#435-sharp-enclosing-balls-and-exact-collinear-differential-error-maxima) for the exact registered revision.

<details>
<summary>Joint scientific description (verbatim active Palomar metadata)</summary>

The following self-contained abstract is identical to the registered editorial v3 metadata. Its final sentence records the pre-registration status; the current registration is documented above. The previous exact description remains preserved in the immutable v2 package.

<!-- MAIN_RESULT_GROUP:AsteroidPairs.physicalNewtonianAccelerationBall_sharp,AsteroidPairs.physicalNewtonianAccelerationBall_contact_iff,AsteroidPairs.physicalIndependentDifferentialAccelerationError_max_classification,AsteroidPairs.physicalIndependentDifferentialAccelerationError_fourContact_enclosure -->
<!-- MAIN_RESULT_DESCRIPTION_BEGIN:AsteroidPairs.physicalNewtonianAccelerationBall_sharp -->
**Question and physical model.** How tightly can we bound finite positional uncertainty in Newtonian acceleration, and when is the resulting differential-error bound exact? In real three-dimensional Euclidean space, a point source at the origin has gravitational parameter μ = GMₛ, where G is the gravitational constant and Mₛ is the source mass. Its acceleration at y ≠ 0 is g(y) = −μ y/‖y‖³. Let x = rn be a nominal position, with ‖n‖ = 1, r > 0 and positional uncertainty radius 0 ≤ ε < r. Every actual position y satisfies ‖y−x‖ ≤ ε. The source is outside this closed ball. The uncertainty is deterministic; no orbital plane, probability distribution or linearized field is assumed.

**Theorem 1 — Sharp minimum enclosing ball and attained diameter.** For μ ≥ 0, write k = r²−ε² and define the acceleration-space center and radius

    C = −μ(r²+ε²)n/k²,
    ρ = 2μεr/k².

Every acceleration from the positional ball satisfies ‖g(y)−C‖ ≤ ρ. If another ball of center Z and radius s contains the entire image, then

    s² ≥ ρ²+‖C−Z‖²,   s ≥ ρ,
    s = ρ implies Z = C.

Thus the minimum enclosing ball has a unique center, including singleton cases. Every pair of admissible accelerations has distance at most 2ρ, and a pair attains that distance. The image is not asserted to be a ball or convex. The two radial endpoints have accelerations C−ρn and C+ρn; their squared distances to Z average to ρ²+‖C−Z‖². This gives the quantitative center penalty once inclusion is established.

**Theorem 2 — Exact characterization of contacts.** For μ > 0, an admissible position y satisfies

    ‖g(y)−C‖ = ρ
      if and only if y = (r−ε)n or y = (r+ε)n.

The positions coincide when ε = 0. To prove inclusion and strictness, put R = ‖y‖ and t = ⟨x,y⟩ (the Euclidean inner product). Admissibility gives 0 < r−ε ≤ R ≤ r+ε and 2t ≥ R²+k. Expanding the squared acceleration distance gives

    r k² R⁴ (‖g(y)−C‖²−ρ²)/μ²
      ≤ (r−ε−R)(r+ε−R)(rR²+kR+rk) ≤ 0.

The last factor is positive; the product is strictly negative at intermediate radii. At either endpoint radius the positional distance identity forces y to have direction n. Direct evaluation gives both contacts. The zero-field case gives a singleton, not the positive-mass contact characterization.

**Theorem 3 — Attained differential-error maximum and exact collinear equality.** For i = 1,2 let xᵢ = rᵢnᵢ with unit nᵢ, μ > 0 and 0 < εᵢ < rᵢ. Admit every pair of actual positions yᵢ in their respective positional balls, independently of one another. Define Aᵢ = g(yᵢ)−g(xᵢ) and S as the greatest norm ‖A₂−A₁‖ over this full product. Use the individual radii ρᵢ from Theorem 1 and define

    bᵢ = μεᵢ²(3rᵢ²−εᵢ²)/(rᵢ²(rᵢ²−εᵢ²)²),
    U = ρ₁+ρ₂+‖b₁n₁−b₂n₂‖.

The error-image balls have centers −bᵢnᵢ and radii ρᵢ. The theorem supplies an admissible maximizing pair, proves S ≤ U, and shows that S = U if and only if n₂ = n₁ or n₂ = −n₁. Otherwise S < U. The exact maxima for the same and opposite radial directions are respectively ρ₁+ρ₂+|b₁−b₂| and ρ₁+ρ₂+b₁+b₂. Compactness and continuity give attainment. Equality in the triangle inequalities for the two centered error vectors requires radial contacts pointing oppositely. Conversely, for the same direction, choose inward for the body with the larger shift bᵢ and outward for the other; for opposite directions choose both inward. These choices attain U. Collinearity concerns instantaneous source-relative directions, not orbital planes.

**Theorem 4 — Four-contact enclosure and relative precision.** Retain the positive parameters and full independent product. The individual radial contact errors are

    Aᵢ⁻ = −(ρᵢ+bᵢ)nᵢ,   Aᵢ⁺ = (ρᵢ−bᵢ)nᵢ.

Let L be the largest of the four norms ‖A₂ˢ−A₁ᵗ‖, where each sign s,t is independently chosen from − and +. Define

    Q = ρ₁+ρ₂+|b₁−b₂|,
    c = ‖n₁+n₂‖/2,
    d = min(b₁,b₂)‖n₁−n₂‖.

For any admissible maximizing pair, whose existence follows from Theorem 3, the theorem gives Q > 0 and

    Qc ≤ L ≤ S ≤ U ≤ Q+d.

If n₁+n₂ ≠ 0, then L > 0 and

    (U−L)/L ≤ (1+d/Q)/c − 1.

The lower estimate uses a mixed radial pair and the weighted Euclidean norm identity for two unit directions. The upper estimate decomposes the center difference using the smaller shift. The chord expression needs no angle functions: for fixed positive radial parameters, c tends to one and d to zero as the directions approach alignment. The width is zero at alignment. The supporting identity bᵢ/ρᵢ = εᵢ(3rᵢ²−εᵢ²)/(2rᵢ³) lies strictly between zero and one. L,S,U,Q,d have acceleration units; c, the shift-to-radius ratio and relative width are dimensionless.

**Meaning and limitations.** By the single-body enclosure and inward contact, the individual worst-case norm is ρᵢ+bᵢ. The usual sum of these individual maxima exceeds or equals U; the difference is b₁+b₂−‖b₁n₁−b₂n₂‖. This follows directly from the proved formulas, without assuming the general noncollinear maximum is radial. U bounds any correlated subset of the product, but attaining U and using the four-contact lower bound require the appropriate pairs to be admitted. Zero mass and zero individual uncertainty are excluded from the positive-parameter equality classification. The results are instantaneous one-source geometric statements, not an orbit-family exclusion certificate or observational uncertainty model. All four selected statements and their supporting definitions have passed Lean and independent NanoDa and con-ron comparison together. No mathematical priority, specialist peer review, numerical performance advantage or Registry acceptance is claimed.
<!-- MAIN_RESULT_DESCRIPTION_END:AsteroidPairs.physicalNewtonianAccelerationBall_sharp -->

</details>

[↑ Back to table of contents](#table-of-contents)

## 7. References

- [Lean proof source](AsteroidPairs/NewtonianGuardedWindow.lean) and [historical Comparator configuration](palomar/r059-newtonian-exclusion-description-v2/comparator.json)
- [Mathematical description and Palomar metadata](palomar/r059-newtonian-exclusion-description-v2/formalization.yaml); no external acceptance is claimed
- [NewtonianLipschitzOptimality](https://github.com/alexodas/NewtonianLipschitzOptimality), a separate independently verified proof of the sharp Cartesian gravitational Lipschitz coefficient `C₃≈2.5775644212`; **not** a proved substitution for the theorem's Euclidean external `L`
- [Published observational study motivating asteroid-pair research](https://doi.org/10.1051/0004-6361/202244589)
- [Differential-stability proof](AsteroidPairs/NewtonianSecondDerivative.lean) and [selected Comparator configuration](palomar/r109-sharp-common-displacement-stability-v2/comparator.json)
- Stefano Casotto, Elena Fantino, [Gravitational gradients by tensor analysis with application to spherical coordinates](https://doi.org/10.1007/s00190-008-0276-z) — classical gravitational-gradient background, not a proof of the new selected bound.
- Pavel Novák, Martin Pitoňák, Michal Šprlák, Robert Tenzer, [Higher-order gravitational potential gradients for geoscientific applications](https://doi.org/10.1016/j.earscirev.2019.102937) — classical gravitational-gradient background, not a proof of the new selected bound.
- [Multiscale enclosure proof](AsteroidPairs/NewtonianMultiscaleBounds.lean) and [preserved candidate configuration](palomar/multiscale-differential-acceleration-enclosure-v3/comparator.json)
- [Apache License 2.0](LICENSE)

- [Exact Newtonian acceleration-image geometry and independent differential errors](AsteroidPairs/NewtonianEnclosingBall.lean) · [four-statement registered metadata](palomar/newtonian-enclosing-balls-and-differential-maxima-v3/formalization.yaml) · [full scientific detail](docs/newtonian-enclosing-balls-scientific-details.md#1211-exact-newtonian-acceleration-image-geometry-and-independent-differential-errors) · Palomar Registry: [PALOMAR-2026-12-18-000170 (version 1)](https://palomar-registry.org/entry.html?id=PALOMAR-2026-12-18-000170&version=1), registered 18 December 2026.
