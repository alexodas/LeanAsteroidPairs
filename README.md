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

The original [Lean theorem and proof](AsteroidPairs/NewtonianGuardedWindow.lean) provide the exact formal statement. This result's scientific account is reproduced verbatim as `project.description` in its [candidate package metadata](palomar/r059-newtonian-exclusion/formalization.yaml). It is also the currently selected statement in the [active Palomar metadata](formalization.yaml). The active selection can change without altering this subsection or its historical package. Technical [Lean and independent Comparator evidence](docs/building-and-verification.md#43-palomar-and-independent-statement-verification) is documented separately.

**Notation and physical interpretation**

The relative position is the second body's position minus the first body's position in a common frame. Time t runs from the initial epoch t₀ to the final epoch t₁, with t₁ ≥ t₀. The elapsed time is T = t₁ − t₀, and W is the target subset of this interval.

| Symbol | Meaning | Example SI unit |
| --- | --- | --- |
| q(t), q₀ | Relative position and its initial value | m |
| v(t), v₀ | Relative velocity and its initial value | m/s |
| q″(t) | Relative acceleration | m/s² |
| G | Universal gravitational constant | m³/(kg·s²) |
| m₁, m₂ | Nonnegative masses of the two bodies | kg |
| μ | Mutual gravitational parameter, G(m₁ + m₂) | m³/s² |
| V₀ | Initial relative speed | m/s |
| H₀ | Initial specific angular momentum magnitude | m²/s |
| R | Encounter radius | m |
| D | Certification-ball radius | m |
| ρ | Guaranteed minimum distance from zero separation | m |
| Q | Upper bound on distance from zero separation | m |
| Tidal(t, q) | External differential gravitational acceleration | m/s² |
| NG₁(t), NG₂(t) | Selected non-gravitational acceleration histories | m/s² |
| F_ext(t, q) | Full external relative acceleration | m/s² |
| A₀ | Uniform external acceleration bound at q₀ | m/s² |
| E | Uniform external acceleration bound on the ball | m/s² |
| B | Total acceleration bound | m/s² |
| L | Spatial Euclidean Lipschitz bound | s⁻² |
| K | External specific torque bound | m²/s² |

A prime denotes differentiation with respect to time: v = q′ and q″ is the second derivative of q. The symbol ‖·‖₂ denotes the Euclidean norm, the square root of the sum of squared coordinates. The symbol × denotes the vector cross product. Specific relative angular momentum is q × v; when the reduced mass is positive, it is the relative angular momentum divided by that mass. It is not the mass-weighted total angular momentum. Specific torque is its time derivative. G is nonnegative. All quantities use consistent units; the table gives SI examples, not a required unit system.

**Meaning of the Lipschitz premise**

At every time t between t₀ and t₁, consider any two relative positions x and y in the closed ball of radius D centered at q₀. Thus both distances ‖x − q₀‖₂ and ‖y − q₀‖₂ are at most D.

The full external acceleration must satisfy:

**‖F_ext(t, x) − F_ext(t, y)‖₂ ≤ L · ‖x − y‖₂**

The same nonnegative L must work for every such time and pair of positions. In physical terms, L limits how much the external acceleration can change when the relative position changes.

The external acceleration at the fixed initial position must also satisfy:

**‖F_ext(t, q₀)‖₂ ≤ A₀**

Both bounds must hold throughout the connecting interval, not just at the initial instant.

**From relative acceleration to the two exclusion inequalities**

![Proof flow: relative acceleration, first-exit guard, angular-momentum gap, and conditional exclusion](docs/figures/r059-proof-flow.svg)

*Figure — Logical structure of the exclusion proof. The first inequality establishes ball containment, so the acceleration and torque bounds become valid over the whole connecting interval. The second inequality then excludes a close approach at every target time.*

The relative acceleration q″(t) is the difference between the accelerations of body 2 and body 1. The modeled equation of motion is

    q″(t) = −μ q(t) / ‖q(t)‖₂³ + F_ext(t, q(t)).

The first term is mutual Newtonian gravity; the second is the full external relative acceleration, including the selected non-gravitational contributions.

While the trajectory stays inside the certification ball, the clearance ρ and the external acceleration bounds give

    E = A₀ + LD,
    B = μ / ρ² + E,
    ‖q″(t)‖₂ ≤ B.

Thus B bounds the total relative acceleration without requiring its actual time history. The speed is bounded by V₀ + BT on any initial portion of the interval that stays inside the ball. The corresponding displacement from q₀ is at most (V₀ + BT)T.

The first strict condition,

**(V₀ + BT)T < D,**

rules out a first exit from the ball: reaching its boundary would require displacement D. Consequently the acceleration and speed bounds hold throughout the connecting interval.

For the second condition, write h(t) = q(t) × v(t) for the specific relative angular momentum vector. Its time derivative h′(t) is the specific torque:

    h′(t) = q(t) × q″(t)
          = q(t) × F_ext(t, q(t)).

Mutual gravity is parallel to q(t), so its cross product with q(t) vanishes. Only the external acceleration contributes to this torque. Since Q = ‖q₀‖₂ + D bounds the separation, we obtain

    ‖h′(t)‖₂ ≤ K = QE,
    ‖h(t)‖₂ ≥ H₀ − KT.

If an encounter occurred at a target time, the separation would be at most R and the speed at most V₀ + BT. The Euclidean cross-product inequality would therefore imply

    ‖h(t)‖₂ ≤ R(V₀ + BT).

The second strict condition,

**R(V₀ + BT) + KT < H₀,**

makes these upper and lower bounds incompatible. It excludes every such encounter in W.

The relative acceleration is therefore essential to the proof, but the certificate does not require evaluating q″(t) along a numerically propagated trajectory. It requires rigorous bounds on the modeled acceleration, a solution existing over the full connecting interval, and both strict inequalities.

**Newtonian Lipschitz coefficients in the two norms**

For the exact Newtonian point-source acceleration, distinguish two sharp dimensionless coefficients:

| Norm used for clearance and sensitivity | Sharp coefficient |
| --- | --- |
| Euclidean norm ‖·‖₂ | 2 (classical analytic estimate) |
| Cartesian maximum norm ‖·‖∞ | C₃ ≈ 2.5775644212 (separately formalized result) |

The Cartesian result, including global two-point estimates outside Cartesian safety cubes, is established in the separate [Palomar Registry entry PALOMAR-2026-11-19-000007 (version 1)](https://palomar-registry.org/entry?id=PALOMAR-2026-11-19-000007&version=1).

**From the dimensionless coefficient to the physical Lipschitz bound**

For N Newtonian point sources, the dimensional Lipschitz bound is obtained by multiplying the dimensionless coefficient C by the physical and geometric factor N M / d³:

**L = C · N M / d³**

Here N is the number of sources, M is a common upper bound on their gravitational parameters (G times source mass), and d > 0 is a certified minimum source clearance in the relevant norm. The coefficient C depends on the norm; N M / d³ has units of inverse time squared.

| Norm | Coefficient C | Admissible Lipschitz bound L |
| --- | --- | --- |
| Euclidean | 2 | 2 N M / d³ |
| Cartesian maximum norm | C₃ ≈ 2.5775644212 | C₃ N M / d³ |

For one source of mass mₛ, the formula specializes to L = C · G mₛ / d³. For several sources with different known gravitational parameters, their individual bounds can be added; N M is a convenient upper bound on their sum.

The Euclidean estimate stated here requires the joining segment to have Euclidean clearance at least d. The registered Cartesian estimate requires only that both endpoints have Cartesian clearance at least d from every source. These formulas supply valid upper bounds, not necessarily the smallest Lipschitz constant for a particular source arrangement.

For the main theorem, L must bound the full external acceleration in the Euclidean norm throughout the certification ball and time interval. The Euclidean formula can supply such a bound when the external field consists of these Newtonian contributions (and spatially constant terms) and the required uniform clearance is certified. The corresponding formal bridge is still open; the present theorem retains L as an explicit premise. See [§1.2.6](docs/main-result-details.md#126-uniform-anchored-force-bounds-and-quantitative-newtonian-estimates).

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
