# LeanAsteroidPairs

**Lean 4 and Mathlib formalization of sufficient conditions excluding close encounters between two gravitating bodies under Newtonian gravity and external perturbations.**

Alessandro Odasso conceived and directs the research question of whether an encounter can be **excluded rigorously without first numerically integrating every candidate pair trajectory**. GPT-6 assisted with analysis and formal Lean proof development under his direction. Lean and independent Comparator kernels check mathematical statements, not astronomical input data, novelty or usefulness; scientific assessment belongs to the **scientific community**.

The framework is intentionally general: the bodies can be **asteroid–asteroid** or **asteroid–planet**. The project is currently a conditional mathematics formalization; **no observed pair or real impact has been ruled out**.

## Table of contents

- [1. Research overview and main result](#1-research-overview-and-main-result)
  - [1.1. R059 — Newtonian close-approach exclusion](#11-r059--newtonian-close-approach-exclusion)
  - [1.1.1. Visual summary](#111-visual-summary)
- [2. Work in progress](docs/work-in-progress.md#2-work-in-progress)
- [3. Scientific audience and possible relevance](docs/scientific-audience.md#3-scientific-audience-and-possible-relevance)
- [4. Building and verification](docs/building-and-verification.md#4-building-and-verification)
  - [4.1. Canonical Lean module catalogue](docs/building-and-verification.md#41-canonical-lean-module-catalogue)
  - [4.3. Workflows and independent statement verification](docs/building-and-verification.md#43-workflows-and-independent-statement-verification)
- [5. Research roadmap and open questions](docs/research-roadmap.md#5-research-roadmap-and-open-questions)
- [6. Research methodology and maintenance rules](docs/maintenance-rules.md#6-research-methodology-and-maintenance-rules)
- [Appendix A — All 59 Lean results and proof history](docs/results-catalogue.md#appendix-a--cumulative-lean-results-and-proof-record)
- [7. References](#7-references)

## 1. Research overview and main result

[↑ Back to table of contents](#table-of-contents)

The research aims to produce a verifiable **Exclusion Certificate Demonstrated** for a specified future window, distance threshold and physical model, using initial orbital states and rigorous analytic force estimates. A failed sufficient-condition test means **Not Established**, never proof that an encounter occurs.

The important result currently selected for independent statement verification is **R059**. Earlier R001–R058 results, including the historically verified R058 Lipschitz estimate, remain in [Appendix A](docs/results-catalogue.md) and [`research-ledger.json`](research-ledger.json). The [roadmap](docs/research-roadmap.md) preserves M001–M006.

### 1.1. R059 — Newtonian close-approach exclusion

The theorem [`AsteroidPairs.RelativeModel.euclidean_excludes_close_of_newtonian_initial_certificate`](AsteroidPairs/NewtonianGuardedWindow.lean) concerns a differentiable relative trajectory satisfying the **actual mutual Newtonian central force** and prescribed differential tidal and non-gravitational accelerations:

```text
q''(t) = -μ q(t)/‖q(t)‖₂³ + F_ext(t,q(t)),   μ = G(m₁+m₂).
```

Fix initial time `t₀`, terminal time `t₁ ≥ t₀`, duration `T = t₁-t₀`, a target set `W ⊆ [t₀,t₁]`, and a close-approach radius `R ≥ 0`. Let `q₀=q(t₀)`, `V₀=‖q'(t₀)‖₂`, `H₀=‖q₀×q'(t₀)‖₂`. A fixed Euclidean ball of radius `D` about `q₀` has guaranteed positive central clearance `ρ` if `ρ + D ≤ ‖q₀‖₂`.

Assume an external-force bound `A₀` at the anchor `q₀` **for every time in the interval**, and a time-uniform *Euclidean spatial* Lipschitz certificate `L` throughout that ball. Define

```text
E = A₀ + LD                B = μ/ρ² + E
Q = ‖q₀‖₂ + D             K = QE
```

The two strict sufficient conditions are

```text
(V₀ + BT) T < D
R(V₀ + BT) + KT < H₀ .
```

**Conclusion:** for every `t ∈ W`, **`‖q(t)‖₂ > R`**. The first inequality proves tube containment by a first-exit argument, rather than assuming it. The second uses the initial angular momentum and a bound on external torque. **The mutual central Newtonian force contributes zero torque exactly.** Exclusion holds at *any* relative speed during the window; velocity enters only through the sufficient initial-state conditions. With `R` chosen at or above the geometric collision threshold, the result also excludes geometric collision.

The theorem requires that a differentiable solution **already exists on the full connecting interval**, and that the external-force and Lipschitz envelopes are justified. It does **not** prove common solution continuation, a numerical ephemeris certificate, a universal covariance-region statement, a backward-time window, or an observed-pair exclusion. Setting non-gravitational acceleration to zero is a **modeling choice**, not a proof that actual omitted forces vanish.

**Verification:** substantive Lean compilation [Action #328](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/46980285681); exact single-theorem Mathlib-only Challenge/Solution independently checked by **NanoDa and con-ron** in [Action #339](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/46986101560). R059 is the only selected target in [`comparator.json`](comparator.json). Independent formal verification does not imply Palomar acceptance or scientific novelty.

[↑ Back to table of contents](#table-of-contents)

#### 1.1.1. Visual summary

![R059 guarded Newtonian exclusion window](docs/figures/r059-exclusion-window.svg)

*Figure — Schematic geometry of the certified ball and the two sufficient inequalities. The figure is illustrative and does not depict a propagated physical orbit. See the [full theorem statement](AsteroidPairs/NewtonianGuardedWindow.lean), [technical verification](docs/building-and-verification.md) and [work in progress](docs/work-in-progress.md).*

## 7. References

- [Cumulative formal results R001–R059](docs/results-catalogue.md) and [machine-readable research ledger](research-ledger.json)
- [R059 Lean proof source](AsteroidPairs/NewtonianGuardedWindow.lean) and [verified standalone Comparator](comparator.json)
- [Palomar metadata](formalization.yaml) and [submission-oriented notes](PALOMAR.md); no external acceptance is claimed
- [NewtonianLipschitzOptimality](https://github.com/alexodas/NewtonianLipschitzOptimality), a separate independently verified proof of the sharp Cartesian gravitational Lipschitz coefficient `C₃≈2.5775644212`; **not** a proved substitution for R059's Euclidean external `L`
- [Published observational study motivating asteroid-pair research](https://doi.org/10.1051/0004-6361/202244589)
- [Apache License 2.0](LICENSE)
