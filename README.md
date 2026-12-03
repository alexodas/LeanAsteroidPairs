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

The research aims to produce a verifiable **Exclusion Certificate Demonstrated** for a specified future window, distance threshold and physical model, using initial orbital states and rigorous analytic force estimates. A failed sufficient-condition test means **Not Established**, never proof that an encounter occurs.

The first consolidated principal result is a formally verified **Newtonian close-approach exclusion theorem**. The [roadmap](docs/research-roadmap.md) presents the outstanding scientific objectives.

### 1.1. Main scientific results

This section is cumulative: each formally established result promoted by the project lead has its own permanent numbered subsection. The selection of a theorem for independent Comparator checking or a Palomar candidate does not replace earlier principal results. Supporting mathematics remains in [§1.2](docs/main-result-details.md#12-scientific-details-and-supporting-lemmas).

#### 1.1.1. Newtonian close-approach exclusion on a guarded future window

Can we exclude a close approach between two gravitating bodies over a future time window, using only their initial relative state and rigorous bounds on the modeled forces, without numerically propagating every candidate orbit?

The theorem answers this question conditionally, for both asteroid–asteroid and asteroid–planet systems. It assumes that a modeled solution exists over the entire connecting interval and establishes two sufficient inequalities that guarantee exclusion.

**The relative motion**

Let t₀ be the initial epoch and t₁ the final epoch, with t₁ ≥ t₀. Write T = t₁ − t₀ for the elapsed time. The target set W contains the times at which an encounter is to be excluded; it must lie within the connecting interval from t₀ to t₁.

At time t, let q(t) be the relative position, defined as the position of body 2 minus that of body 1 in a common frame. The first time derivative q′(t), denoted by v(t), is the relative velocity. The second derivative q″(t) is the relative acceleration, the difference between the two bodies' accelerations.

The initial position is q₀ = q(t₀) and the initial velocity is v₀ = v(t₀). We use the Euclidean norm ‖·‖₂, the square root of the sum of squared coordinates, to measure physical lengths and speeds. The initial speed is V₀ = ‖v₀‖₂.

The relative acceleration has two components: mutual Newtonian gravity and all modeled external accelerations. Write G for the nonnegative universal gravitational constant, m₁ and m₂ for the nonnegative masses, and μ = G(m₁ + m₂) for their mutual gravitational parameter.

The external relative acceleration F_ext(t, q) includes the external differential gravitational field Tidal(t, q) and two separately selected non-gravitational acceleration histories, NG₁(t) and NG₂(t), for the first and second body. Thus

    F_ext(t, q) = Tidal(t, q) + NG₂(t) − NG₁(t).

In this model the selected NG histories depend only on time. The equation of relative motion away from zero separation is

    q″(t) = −μ q(t) / ‖q(t)‖₂³ + F_ext(t, q(t)).

The first term always points along the line of relative separation; the external term need not. The exact Lean statement uses a totalized Cartesian force field and requires the position and velocity derivatives throughout the connecting interval. The certified region below keeps the trajectory away from zero separation, so the Newtonian expression is valid there.

**Bounding the relative acceleration**

Choose a closed certification ball of radius D ≥ 0 centered at the initial relative position q₀. Choose a positive clearance ρ from zero separation such that

    ρ + D ≤ ‖q₀‖₂.

Every point inside this ball is at least ρ from zero separation. This is a geometric property of the ball; it is not an assumption that the orbit remains inside it.

To bound the external acceleration, introduce two nonnegative quantities. The first, A₀, bounds its magnitude at the fixed initial position at every time:

    ‖F_ext(t, q₀)‖₂ ≤ A₀.

The second, L, is a common spatial Lipschitz bound: it limits how much the external acceleration can change with relative position. For any two relative positions x and y inside the closed ball, at every time from t₀ to t₁, require

    ‖F_ext(t, x) − F_ext(t, y)‖₂ ≤ L · ‖x − y‖₂.

These premises concern the full external field, including the selected NG contributions. The time-only NG terms affect A₀, but cancel from the spatial difference and add nothing to L.

Since every point in the ball is at most D from q₀, the entire external acceleration is bounded there by E, defined as

    E = A₀ + LD.

Mutual gravity has magnitude μ / ‖q(t)‖₂², which is at most μ / ρ² whenever the trajectory stays inside the ball. Adding both contributions gives a total acceleration bound B:

    B = μ / ρ² + E.

Consequently, as long as the trajectory is inside the ball,

    ‖q″(t)‖₂ ≤ B.

All quantities use consistent units. For example, in SI, q₀, D and ρ are in metres, T is in seconds, V₀ is in metres per second, G is in m³/(kg·s²), the masses are in kilograms, μ is in m³/s², A₀, E and B are in m/s², and L is in s⁻². No particular system of units is imposed by the theorem.

**First inequality: the trajectory cannot leave the certification ball**

Starting with speed V₀, an acceleration of magnitude at most B can increase the speed by at most BT during the elapsed time T. Thus, on any initial portion of the interval that remains inside the ball, the speed and displacement from the starting position satisfy

    ‖v(t)‖₂ ≤ V₀ + BT,
    ‖q(t) − q₀‖₂ ≤ (V₀ + BT)T.

To leave the ball, the continuous trajectory would first have to reach its boundary at distance D from q₀. This is impossible if the maximum displacement is strictly smaller than D.

The first sufficient condition is therefore

**(V₀ + BT)T &lt; D.**

This proves that the trajectory remains inside the ball throughout the connecting interval. The acceleration and speed bounds now hold throughout it, not just conditionally on remaining inside.

**Second inequality: angular momentum forbids a close approach**

Let h(t) = q(t) × v(t) be the specific relative angular momentum vector, where × is the ordinary three-dimensional vector cross product. Define H₀ as its initial magnitude:

    H₀ = ‖q₀ × v₀‖₂.

The quantity h is angular momentum per unit reduced mass when that mass is positive; it is not the mass-weighted total angular momentum. Its derivative h′(t) is the specific torque. Differentiating the cross product gives

    h′(t) = q(t) × q″(t).

The mutual gravitational acceleration is parallel to q(t), so it contributes zero to this cross product. Only the external acceleration changes the specific angular momentum:

    h′(t) = q(t) × F_ext(t, q(t)).

By the first inequality, the trajectory stays inside the ball. Its distance from zero separation is therefore at most Q = ‖q₀‖₂ + D. The external acceleration has magnitude at most E. The Euclidean cross-product inequality gives a specific torque bound K, defined as

    K = QE,
    ‖h′(t)‖₂ ≤ K.

Over the elapsed time T, the angular momentum magnitude can decrease by at most KT. Thus

    ‖h(t)‖₂ ≥ H₀ − KT.

In SI, Q is a length in metres, h and H₀ are measured in m²/s, and K is measured in m²/s².

Now choose a nonnegative encounter radius R, measured in the same length units. If a close approach occurred at a target time, the separation would be at most R. Since the relative speed is at most V₀ + BT, the cross-product inequality would imply

    ‖h(t)‖₂ ≤ R(V₀ + BT).

This is incompatible with the guaranteed lower bound H₀ − KT whenever the second sufficient condition holds:

**R(V₀ + BT) + KT &lt; H₀.**

**Conclusion.** If the stated hypotheses and both strict inequalities hold, then

**‖q(t)‖₂ > R for every t in W.**

No separate encounter-speed threshold is required. If R is at least a justified physical collision threshold, the result also excludes modeled geometric collision. The relative acceleration is central to the proof, but the certificate uses rigorous force bounds instead of evaluating q″(t) along a numerically propagated relative orbit.

![Proof flow: relative acceleration, first-exit guard, angular-momentum gap, and conditional exclusion](docs/figures/r059-proof-flow.svg)

*Figure — Logical structure of the exclusion proof. The first inequality establishes ball containment, so the acceleration and torque bounds become valid over the whole connecting interval. The second inequality then excludes a close approach at every target time.*

**Obtaining the Lipschitz bound from Newtonian sources**

For the exact Newtonian point-source field, the dimensional Lipschitz bound can be obtained by multiplying a sharp dimensionless coefficient C by a physical and geometric factor. Let N be the number of external point sources, M a common upper bound on their gravitational parameters (G times source mass), and d a certified positive minimum source clearance in the relevant norm. Here d concerns the external sources, whereas ρ above concerns mutual separation of the two bodies.

Under the corresponding clearance conditions, an admissible bound is

**L = C · N M / d³.**

The factor N M / d³ has units of inverse time squared, and C depends on the norm used to measure clearance and sensitivity.

| Norm | Coefficient C | Admissible Lipschitz bound L |
| --- | --- | --- |
| Euclidean ‖·‖₂ | 2 | 2 N M / d³ |
| Cartesian maximum norm ‖·‖∞ | C₃ ≈ 2.5775644212 | C₃ N M / d³ |

The Cartesian norm of a vector is its largest absolute coordinate. In both cases the gravitational field itself uses physical Euclidean distance.

The classical Euclidean estimate stated here requires the joining segment between the observation points to have Euclidean clearance at least d from every source. The separately formalized Cartesian result allows any two points with Cartesian clearance at least d, even if their connecting segment crosses an excluded safety cube. Its exact coefficient is established in the [Palomar Registry entry PALOMAR-2026-11-19-000007 (version 1)](https://palomar-registry.org/entry?id=PALOMAR-2026-11-19-000007&version=1); the decimal is an approximation to that exact coefficient.

For one source of mass mₛ, the bound is L = C · G mₛ / d³. For different known source parameters and clearances, the individual bounds can be added, as explained in [§1.2.6](docs/main-result-details.md#126-uniform-anchored-force-bounds-and-quantitative-newtonian-estimates). These are valid upper bounds under their respective hypotheses, not necessarily the smallest bound for a particular configuration.

The main theorem needs a Euclidean L for the full external acceleration over the whole certification ball and interval. A Newtonian source estimate can supply such a bound if the model and uniform clearance conditions are independently certified. The registered Cartesian coefficient is not automatically a Euclidean coefficient, and a formal bridge or separate Euclidean certificate remains open. Time-only selected NG acceleration adds no spatial variation.

**Scientific scope and verification**

The result may provide a conservative screening method in celestial mechanics and validated dynamical systems. It is of potential interest to researchers studying asteroid-pair dynamics, rigorous force enclosures and formal proof certificates. Its usefulness and computational advantage are not established by proof checking alone.

The theorem requires, but does not construct, a differentiable solution satisfying the modeled equation over the complete forward connecting interval, including global continuity of the physical position function as specified in Lean. It does not derive astronomical ephemeris, mass or omitted-force enclosures, establish nonemptiness of W, or certify every state in a correlated uncertainty region. Backward-time windows require additional justification. Setting both selected NG histories to zero is a valid nominal model choice, not proof that the real physical NG accelerations vanish.

A failed sufficient condition means **Not Established**, not that an encounter occurs. No observed pair or real impact has been ruled out. Formal verification establishes the conditional mathematical implication; it does not establish mathematical originality, independent human peer review, observational fidelity, an actual speedup, or Palomar Registry acceptance of this candidate.

The [exact Lean theorem and proof](AsteroidPairs/NewtonianGuardedWindow.lean) and the [supporting results in §1.2](docs/main-result-details.md#12-scientific-details-and-supporting-lemmas) are the formal and mathematical references. Lean/Mathlib compilation and independent NanoDa and con-ron comparison are documented in [Chapter 4](docs/building-and-verification.md#43-palomar-and-independent-statement-verification).

<details>
<summary>Preserved scientific description associated with the original verification candidate</summary>

This historical description is retained verbatim to match `project.description` in the [candidate package metadata](palomar/r059-newtonian-exclusion/formalization.yaml) and the [currently active metadata](formalization.yaml). The active selection can change without altering this subsection or its historical package.

<!-- MAIN_RESULT_DESCRIPTION_BEGIN:AsteroidPairs.RelativeModel.euclidean_excludes_close_of_newtonian_initial_certificate -->
Can a close encounter between two bodies governed by mutual Newtonian gravity be **excluded on an entire future time window** from initial relative position and velocity and rigorous bounds on external forces, without numerically propagating every candidate orbit? This theorem establishes a conditional sufficient certificate for both asteroid–asteroid and asteroid–planet relative models.

Let q(t)∈ℝ³ denote the relative position, v(t)=q'(t) the relative velocity, and μ=G(m₁+m₂) the mutual gravitational parameter. The theorem explicitly includes **two separately modeled non-gravitational acceleration histories**, NG₁(t) and NG₂(t), for the first and second body. These are time-dependent vectors in the current Lean model. If Tidal(t,q) is the external differential gravitational acceleration, define F_ext(t,q)=Tidal(t,q)+NG₂(t)−NG₁(t). An **existing differentiable solution** on [t₀,t₁] must satisfy

    q''(t) = −μ q(t)/‖q(t)‖₂³ + Tidal(t,q(t)) + NG₂(t) − NG₁(t).

Fix T=t₁−t₀≥0, a target time set W⊆[t₀,t₁], encounter radius R≥0, initial position q₀=q(t₀) and speed V₀=‖v(t₀)‖₂, and initial angular momentum magnitude H₀=‖q₀×v(t₀)‖₂. Choose a certification-ball radius D≥0 and positive clearance ρ with ρ+D≤‖q₀‖₂. Assume for **all** t in [t₀,t₁] that the **full external acceleration, including NG₂−NG₁**, has Euclidean norm at most A₀≥0 at the fixed anchor q₀ and is spatially Lipschitz with a common constant L≥0 on the **whole closed Euclidean ball** of radius D about q₀. Because the NG histories here depend only on time, they change the external acceleration and torque budgets but do **not** themselves add spatial variation to L.

Define the uniform external-force budget E=A₀+LD, total acceleration budget B=μ/ρ²+E, maximum radial distance Q=‖q₀‖₂+D and external-torque budget K=QE. The two **strict sufficient conditions** are

    (V₀+BT)T < D
    R(V₀+BT)+KT < H₀.

**Conclusion:** for every t∈W, **‖q(t)‖₂>R**. The first inequality establishes that the trajectory cannot exit the certified collision-free ball; no prior trajectory-in-ball assumption or global velocity bound is required. The exact mutual Newtonian central force contributes to the acceleration bound but has **zero torque**, so only external tidal and differential non-gravitational forces enter K. The second inequality therefore forbids the relative position from entering the chosen encounter radius, **without any separate restriction on relative speed during the window**. Choosing R at least as large as a justified physical collision threshold additionally excludes modeled geometric collision.

**Why this matters.** The certificate replaces trajectory-by-trajectory numerical propagation, when its hypotheses can be independently established, with explicit initial-state and force-envelope inequalities. It may become a conservative screening method in celestial mechanics and validated dynamical systems. This is a proposed scientific application, **not an established computational speedup**.

**Intended scientific audience.** Celestial-mechanics and asteroid-pair researchers may study the criterion as a conditional screening tool, with its source models and assumed bounds stated explicitly. Validated-numerics researchers may investigate rigorous force enclosures and interval arithmetic to instantiate its margins. Formal-methods researchers may examine the Lean theorem and independent statement checks. These are plausible uses, not evidence of real-pair exclusion, improved runtime or independent scientific endorsement.

**Limits and verification.** The theorem **assumes**, but does not construct, a differentiable solution over the whole connecting interval. It does not derive rigorous ephemeris, mass or non-gravitational force enclosures; establish nonemptiness of W; cover every state in a correlated observational uncertainty region; or certify any actual asteroid encounter or exclusion. For a first nominal test one may set **NG₁(t)=NG₂(t)=0** throughout the interval, thereby specializing the **same theorem** to a model without selected NG acceleration. This is a modeling assumption, **not** a proof that physical NG forces are absent or that omitted-force errors have been certified. The proof covers forward connecting intervals; a backward-time extension needs additional justification. Its Lean/Mathlib proof has compiled, and the selected statement has passed independent NanoDa and con-ron comparison. **Machine verification does not establish mathematical originality, independent human peer review, observational fidelity or Palomar Registry acceptance.**
<!-- MAIN_RESULT_DESCRIPTION_END:AsteroidPairs.RelativeModel.euclidean_excludes_close_of_newtonian_initial_certificate -->

</details>

[↑ Back to table of contents](#table-of-contents)

##### 1.1.1.1. Visual summary

![Guarded Newtonian exclusion window](docs/figures/r059-exclusion-window.svg)

*Figure — Schematic geometry of the certified ball and the two sufficient inequalities. The figure is illustrative and does not depict a propagated physical orbit. See the [full theorem statement](AsteroidPairs/NewtonianGuardedWindow.lean), [supporting mathematical details](docs/main-result-details.md), and [technical verification](docs/building-and-verification.md).*

## 7. References

- [Lean proof source](AsteroidPairs/NewtonianGuardedWindow.lean) and [verified standalone Comparator](comparator.json)
- [Mathematical description and Palomar metadata](formalization.yaml), with a byte-identical [submission copy](palomar/r059-newtonian-exclusion/formalization.yaml); no external acceptance is claimed
- [NewtonianLipschitzOptimality](https://github.com/alexodas/NewtonianLipschitzOptimality), a separate independently verified proof of the sharp Cartesian gravitational Lipschitz coefficient `C₃≈2.5775644212`; **not** a proved substitution for the theorem's Euclidean external `L`
- [Published observational study motivating asteroid-pair research](https://doi.org/10.1051/0004-6361/202244589)
- [Apache License 2.0](LICENSE)
