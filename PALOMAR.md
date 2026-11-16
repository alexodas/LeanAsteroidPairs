# LeanAsteroidPairs — Palomar Registry notes

This is a **short orientation**, not a second results ledger. For the Lean-compiled mathematical results R001–R053, roadmap M001–M006, modularity requirements, scope and limitations, see the **[README](README.md)**.

## Submission context

This repository contains the substantive Lean development. **R053** (`AsteroidPairs.CorrelatedRelativeAdmissibility.exists_uniform_arbitrary_family_anchored_lipschitz`) is the **proposed sole active Comparator target**, pending CI; it is already Lean-compiled but has **not** yet passed its individual independent-kernel verification. See [`Challenge.lean`](Challenge.lean), [`Solution.lean`](Solution.lean) and [`comparator.json`](comparator.json). **R015** and seven earlier results retain their historical individual Comparator checks. The remaining 44 theorems are Lean-compiled only. This selection change does not establish a new astronomical certificate or independent scientific novelty.

**Alessandro Odasso** proposed and directs the research, with Lean formalizations developed by **GPT-6**. M001 remains in progress. No observed asteroid-pair encounter, scientific novelty, approval by the Palomar Registry or independent review by the **scientific community** is claimed.

## Where information belongs

- [`README.md`](README.md): authoritative scientific explanation, results and roadmap; do not duplicate it here.
- [`formalization.yaml`](formalization.yaml): compact structured metadata following the official [formalization.yaml v0.4 standard](https://github.com/mathlib-initiative/formalization.yaml) and [Palomar submission instructions](https://palomar-registry.org/how-to-submit).
- [`research-ledger.json`](research-ledger.json): internal Rxxx statement/source alignment and milestone registry used by CI, **not** a Palomar metadata extension.
- [GitHub Actions](https://github.com/alexodas/LeanAsteroidPairs/actions): exact commits, build results, failures and corrections. The full CI is PR-triggered or manually dispatched, not duplicated automatically on merge pushes to `main`.

Before any submission, check the latest official Palomar requirements and the exact source commit. Mathematical verification and scientific significance are separate matters.
