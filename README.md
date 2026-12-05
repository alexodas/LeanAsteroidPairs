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
  - [1.2. Scientific details and supporting lemmas](docs/main-result-details.md#12-scientific-details-and-supporting-lemmas)
- [2. Work in progress](docs/work-in-progress.md#2-work-in-progress)
- [3. Scientific audience and possible relevance](docs/scientific-audience.md#3-scientific-audience-and-possible-relevance)
- [4. Building and verification](docs/building-and-verification.md#4-building-and-verification)
  - [4.1. Canonical Lean module catalogue](docs/building-and-verification.md#41-canonical-lean-module-catalogue)
  - [4.2. Lean toolchain and build commands](docs/building-and-verification.md#42-lean-toolchain-and-build-commands)
  - [4.3. Palomar and independent statement verification](docs/building-and-verification.md#43-palomar-and-independent-statement-verification)
    - [4.3.1. Newtonian close-approach exclusion on a guarded future window](docs/building-and-verification.md#431-newtonian-close-approach-exclusion-on-a-guarded-future-window)
    - [4.3.2. Historical verification record](docs/building-and-verification.md#432-historical-verification-record)
    - [4.3.3. Sharp common-displacement stability of Newtonian differential acceleration](docs/building-and-verification.md#433-sharp-common-displacement-stability-of-newtonian-differential-acceleration)
  - [4.4. Human direction and AI-generated mathematics](docs/building-and-verification.md#44-human-direction-and-ai-generated-mathematics)
  - [4.5. Running independent verification](docs/building-and-verification.md#45-running-independent-verification)
- [5. Research roadmap and open questions](docs/research-roadmap.md#5-research-roadmap-and-open-questions)
- [6. Research methodology and maintenance rules](docs/maintenance-rules.md#6-research-methodology-and-maintenance-rules)
- [7. References](#7-references)

## 1. Research overview and main results

[↑ Back to table of contents](#table-of-contents)

The research aims to produce a verifiable **Exclusion Certificate Demonstrated** for specified retrospective or prospective encounter windows and a declared physical model, using initial orbital states and rigorous analytic and numerical bounds. The intended scope includes distance-only and close-and-slow encounters. The first principal theorem is a conditional exclusion certificate for a future distance-only window. The second principal theorem provides sharp spatial differential-force estimates that may improve later certificates. Neither supplies validated inputs or excludes a real astronomical encounter; the broader dynamical and observational objectives remain open. A failed sufficient-condition test means **Not Established**, never proof that an encounter occurs.

The first consolidated principal result is a formally verified **Newtonian close-approach exclusion theorem**; the second is a sharp common-displacement stability theorem. The [roadmap](docs/research-roadmap.md) presents the outstanding scientific objectives.

### 1.1. Main scientific results

This section is cumulative: each formally established result promoted by the project lead has its own permanent numbered subsection. The selection of a theorem for independent Comparator checking or a Palomar candidate does not replace earlier principal results. Supporting mathematics remains in [§1.2](docs/main-result-details.md#12-scientific-details-and-supporting-lemmas).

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

**Registry record.** This theorem has been registered in the Palomar Registry: [https://palomar-registry.org/entry.html?id=PALOMAR-2026-12-05-000030&version=1](https://palomar-registry.org/entry.html?id=PALOMAR-2026-12-05-000030&version=1).

![Endpoint-only tidal stability](docs/figures/newtonian-endpoint-clearance.svg)

*Figure — The endpoint-only tensor bound applies even when the joining segment crosses the excluded region.*

![Common displacement of a pair](docs/figures/newtonian-common-displacement.svg)

*Figure — Both pair segments are safe; the paths between corresponding positions need not be safe. The separation q is unchanged.*

[Exact Lean proof](AsteroidPairs/NewtonianSecondDerivative.lean) · [Supporting mathematics](docs/main-result-details.md#129-newtonian-second-derivative-and-differential-stability) · [Selected candidate metadata](palomar/r109-sharp-common-displacement-stability-v2/formalization.yaml).

[↑ Back to table of contents](#table-of-contents)

## 7. References

- [Lean proof source](AsteroidPairs/NewtonianGuardedWindow.lean) and [historical Comparator configuration](palomar/r059-newtonian-exclusion-description-v2/comparator.json)
- [Mathematical description and Palomar metadata](palomar/r059-newtonian-exclusion-description-v2/formalization.yaml); no external acceptance is claimed
- [NewtonianLipschitzOptimality](https://github.com/alexodas/NewtonianLipschitzOptimality), a separate independently verified proof of the sharp Cartesian gravitational Lipschitz coefficient `C₃≈2.5775644212`; **not** a proved substitution for the theorem's Euclidean external `L`
- [Published observational study motivating asteroid-pair research](https://doi.org/10.1051/0004-6361/202244589)
- [Differential-stability proof](AsteroidPairs/NewtonianSecondDerivative.lean) and [selected Comparator configuration](palomar/r109-sharp-common-displacement-stability-v2/comparator.json)
- Stefano Casotto, Elena Fantino, [Gravitational gradients by tensor analysis with application to spherical coordinates](https://doi.org/10.1007/s00190-008-0276-z) — classical gravitational-gradient background, not a proof of the new selected bound.
- Pavel Novák, Martin Pitoňák, Michal Šprlák, Robert Tenzer, [Higher-order gravitational potential gradients for geoscientific applications](https://doi.org/10.1016/j.earscirev.2019.102937) — classical gravitational-gradient background, not a proof of the new selected bound.
- [Apache License 2.0](LICENSE)
