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

The principal result is **R059**. The complete cumulative record (R001–R059), with theorem sources and verification history, remains available in [Appendix A](docs/results-catalogue.md) and [`research-ledger.json`](research-ledger.json). The [roadmap](docs/research-roadmap.md) preserves M001–M006.

### 1.1. R059 — Newtonian close-approach exclusion

**Main result.** For an already-defined Newtonian relative trajectory, rigorously bounded external perturbations, a collision-free Euclidean certification ball and **two explicit strict inequalities** are sufficient to exclude every approach to within distance `R` throughout a specified future window. The first inequality proves that the trajectory stays inside the certified ball; the second controls angular momentum using **external torque only**, since central gravity contributes no torque.

The complete quantitative statement, definitions of every symbol, assumptions, equations and limitations are collected in the **[`project.description` of `formalization.yaml`](formalization.yaml)**, alongside the exact [Lean theorem and proof](AsteroidPairs/NewtonianGuardedWindow.lean).

**Formal verification:** the substantive R059 theorem compiled in [Action #328](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/46980285681); its exact Mathlib-only Challenge/Solution independently passed **NanoDa and con-ron** in [Action #339](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/46986101560). R059 is the sole selected target in [`comparator.json`](comparator.json). These are formal mathematical checks, not a validated astronomical observation or independent scientific peer review.

[↑ Back to table of contents](#table-of-contents)

#### 1.1.1. Visual summary

![R059 guarded Newtonian exclusion window](docs/figures/r059-exclusion-window.svg)

*Figure — Schematic geometry of the certified ball and the two sufficient inequalities. The figure is illustrative and does not depict a propagated physical orbit. See the [full theorem statement](AsteroidPairs/NewtonianGuardedWindow.lean), [technical verification](docs/building-and-verification.md) and [work in progress](docs/work-in-progress.md).*

## 7. References

- [Cumulative formal results R001–R059](docs/results-catalogue.md) and [machine-readable research ledger](research-ledger.json)
- [R059 Lean proof source](AsteroidPairs/NewtonianGuardedWindow.lean) and [verified standalone Comparator](comparator.json)
- [R059 detailed mathematical description and Palomar metadata](formalization.yaml), with a byte-identical [submission copy](palomar/r059-newtonian-exclusion/formalization.yaml); no external acceptance is claimed
- [NewtonianLipschitzOptimality](https://github.com/alexodas/NewtonianLipschitzOptimality), a separate independently verified proof of the sharp Cartesian gravitational Lipschitz coefficient `C₃≈2.5775644212`; **not** a proved substitution for R059's Euclidean external `L`
- [Published observational study motivating asteroid-pair research](https://doi.org/10.1051/0004-6361/202244589)
- [Apache License 2.0](LICENSE)
