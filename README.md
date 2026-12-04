# LeanAsteroidPairs

**Lean 4 and Mathlib formalization of sufficient conditions excluding close encounters between two gravitating bodies under Newtonian gravity and external perturbations.**

Alessandro Odasso conceived and directs the research question of whether an encounter can be **excluded rigorously without first numerically integrating every candidate pair trajectory**. OpenAI ChatGPT (GPT-6) generated the theorem formulations, mathematical proof development and Lean code under his research direction. Lean and independent Comparator kernels check mathematical statements, not astronomical input data, novelty or usefulness; scientific assessment belongs to the **scientific community**.

The framework is intentionally general: the bodies can be **asteroid–asteroid** or **asteroid–planet**. The project is currently a conditional mathematics formalization; **no observed pair or real impact has been ruled out**.

## Table of contents

- [1. Research overview and main results](#1-research-overview-and-main-results)
  - [1.1. Main scientific results](#11-main-scientific-results)
    - [1.1.1. Newtonian close-approach exclusion on a guarded future window](#111-newtonian-close-approach-exclusion-on-a-guarded-future-window)
      - [1.1.1.1. Visual summary](#1111-visual-summary)
  - [1.2. Scientific details and supporting lemmas](docs/main-result-details.md#12-scientific-details-and-supporting-lemmas)
- [2. Work in progress](docs/work-in-progress.md#2-work-in-progress)
- [3. Scientific audience and possible relevance](docs/scientific-audience.md#3-scientific-audience-and-possible-relevance)
- [4. Building and verification](docs/building-and-verification.md#4-building-and-verification)
  - [4.1. Canonical Lean module catalogue](docs/building-and-verification.md#41-canonical-lean-module-catalogue)
  - [4.2. Lean toolchain and build commands](docs/building-and-verification.md#42-lean-toolchain-and-build-commands)
  - [4.3. Palomar and independent statement verification](docs/building-and-verification.md#43-palomar-and-independent-statement-verification)
    - [4.3.1. Newtonian close-approach exclusion on a guarded future window](docs/building-and-verification.md#431-newtonian-close-approach-exclusion-on-a-guarded-future-window)
    - [4.3.2. Historical verification record](docs/building-and-verification.md#432-historical-verification-record)
  - [4.4. Human direction and AI-generated mathematics](docs/building-and-verification.md#44-human-direction-and-ai-generated-mathematics)
  - [4.5. Running independent verification](docs/building-and-verification.md#45-running-independent-verification)
- [5. Research roadmap and open questions](docs/research-roadmap.md#5-research-roadmap-and-open-questions)
- [6. Research methodology and maintenance rules](docs/maintenance-rules.md#6-research-methodology-and-maintenance-rules)
- [7. References](#7-references)

## 1. Research overview and main results

[↑ Back to table of contents](#table-of-contents)

The research aims to produce a verifiable **Exclusion Certificate Demonstrated** for specified retrospective or prospective encounter windows and a declared physical model, using initial orbital states and rigorous analytic and numerical bounds. The intended scope includes distance-only and close-and-slow encounters. The current principal theorem addresses a future distance-only window; the broader dynamical and observational objectives remain open. A failed sufficient-condition test means **Not Established**, never proof that an encounter occurs.

The first consolidated principal result is a formally verified **Newtonian close-approach exclusion theorem**. The [roadmap](docs/research-roadmap.md) presents the outstanding scientific objectives.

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

The [exact Lean theorem and proof](AsteroidPairs/NewtonianGuardedWindow.lean) and [supporting mathematics in §1.2](docs/main-result-details.md#12-scientific-details-and-supporting-lemmas) provide the formal references. For the precise Newtonian coefficient estimates, their domains, individual-source bounds and norm distinctions, see [§1.2.6](docs/main-result-details.md#126-uniform-anchored-force-bounds-and-quantitative-newtonian-estimates). The scientific description above is identical to `project.description` in the [active Palomar metadata](palomar/r059-newtonian-exclusion-description-v2/formalization.yaml). This is an editorial revision of the same selected theorem, not a new proof, result or registered entry. Technical verification evidence is recorded in [Chapter 4](docs/building-and-verification.md#43-palomar-and-independent-statement-verification).

[↑ Back to table of contents](#table-of-contents)

##### 1.1.1.1. Visual summary

![Guarded Newtonian exclusion window](docs/figures/r059-exclusion-window.svg)

*Figure — Schematic geometry of the certified ball and the two sufficient inequalities. The figure is illustrative and does not depict a propagated physical orbit. See the [full theorem statement](AsteroidPairs/NewtonianGuardedWindow.lean), [supporting mathematical details](docs/main-result-details.md), and [technical verification](docs/building-and-verification.md).*

## 7. References

- [Lean proof source](AsteroidPairs/NewtonianGuardedWindow.lean) and [active Comparator configuration](palomar/r059-newtonian-exclusion-description-v2/comparator.json)
- [Mathematical description and Palomar metadata](palomar/r059-newtonian-exclusion-description-v2/formalization.yaml); no external acceptance is claimed
- [NewtonianLipschitzOptimality](https://github.com/alexodas/NewtonianLipschitzOptimality), a separate independently verified proof of the sharp Cartesian gravitational Lipschitz coefficient `C₃≈2.5775644212`; **not** a proved substitution for the theorem's Euclidean external `L`
- [Published observational study motivating asteroid-pair research](https://doi.org/10.1051/0004-6361/202244589)
- [Apache License 2.0](LICENSE)
