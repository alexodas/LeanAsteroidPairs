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
