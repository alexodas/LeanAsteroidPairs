## 6. Research methodology and maintenance rules

[↑ Back to table of contents](../README.md#table-of-contents)

These rules separate established mathematics, ongoing work, future objectives, independent verification and astronomical interpretation. They follow the documented methodology of [spectral_geometry](https://github.com/alexodas/spectral_geometry), adapted to the R059 project. The project lead controls the choice and consolidation of scientific targets.

### 6.1. Scientific record, navigation and preservation

- **README and main result:** keep an accessible research introduction, table of contents, R059 and its explanatory figure, without duplicating the full catalogue. The detailed exact mathematical description is in [`formalization.yaml`](../formalization.yaml) `project.description`.
- **Cumulative mathematics:** preserve **R001–R059**, their exact Lean theorem/source references, assumptions, verification evidence and limitations in [the results catalogue](results-catalogue.md) and [`research-ledger.json`](../research-ledger.json); never delete earlier proofs or silently change their verification statuses.
- **Module catalogue:** maintain [Chapter 4](building-and-verification.md#41-canonical-lean-module-catalogue) when source files change, distinguishing canonical Lean modules from the frozen package copies.
- **Navigation:** use valid repository-relative links and stable Markdown heading fragments; check each document linked from the README before any proposed merge.
- **Provenance:** preserve historical milestone content in an archived document without presenting its completed steps as active tasks.

### 6.2. Roadmap policy: remaining work only

**Chapter 5 contains only unresolved scientific tasks**, their dependencies and their priorities, with stable M001–M006 identifiers.

- **Completed and verified:** remove the objective and finished checklist from the active roadmap once documented in the scientific record; never rewrite or re-propose a completed proof as an open target.
- **Partly completed:** retain only the remaining, genuinely unproved or not-yet-implemented subgoals. At most include a brief link to an established prerequisite, without copying its result narrative.
- **Paused, deferred or dependent:** retain the *unresolved* objective with its status and conditions.
- **Superseded:** remove obsolete active tasks and preserve their original statements and rationale in the separate [historical roadmap](research-roadmap-history.md) or research ledger.
- **Never erase:** source files, formal proofs, original milestone identity, past verification records, or scientifically meaningful open questions.

Active documentation should be self-contained. Editing the roadmap is not authorization to begin a new Lean theorem or numerical program: that requires the project lead's designation.

### 6.3. Verification and complete Palomar packaging

**Formal verification** means the Lean kernel accepted the substantive statement with its premises. **Independent comparison** means the exact selected Challenge/Solution statement passed NanoDa and con-ron. Neither certifies observational inputs, mathematical novelty or Palomar Registry acceptance.

The currently selected R059 package is [`palomar/r059-newtonian-exclusion/`](../palomar/r059-newtonian-exclusion/formalization.yaml) and must preserve **all four files**:

- [`Challenge.lean`](../palomar/r059-newtonian-exclusion/Challenge.lean)
- [`Solution.lean`](../palomar/r059-newtonian-exclusion/Solution.lean)
- [`comparator.json`](../palomar/r059-newtonian-exclusion/comparator.json)
- [`formalization.yaml`](../palomar/r059-newtonian-exclusion/formalization.yaml)

**The active root four files are canonical** for the current Mathlib/Comparator workflow, and the four copies are required to be byte-identical. No second active theorem or separately compiled Lean target is introduced by this archival packaging. Keep package copies synchronized and validated by CI on every change. Do not copy the full research ledger into the Palomar metadata: the root and package `formalization.yaml` describe only R059, following the [v0.4 formalization standard](https://github.com/mathlib-initiative/formalization.yaml) and the [Palomar submission guidelines](https://palomar-registry.org/how-to-submit).

A root `PALOMAR.md` is intentionally absent. R059's full scientific presentation belongs in `project.description` and the README/technical chapters. No claim of external submission or acceptance is implied by packaging.

### 6.4. Readable scientific documentation

For every theorem, explain the mathematical premises, exact conclusion, why it may matter, limitations and the connection with other established results. Never confuse conditional force/trajectory hypotheses with certified astronomical data, or a failed exclusion inequality with an encounter. Document the provenance of any numerical input and distinguish rigorous interval enclosure from ordinary floating-point estimates.

Place detailed commit/CI histories in GitHub or the technical verification chapter, not in scientific explanations or active roadmap objectives.

### 6.5. Novelty and scientific relevance

Before choosing a new formal theorem or application, review relevant specialist literature and articulate what is mathematically distinct, especially relative to established torque methods and validated orbital propagation. Formal checking establishes correctness **under hypotheses**, not originality, usefulness or physical fidelity. Seek independent evaluation rather than claiming priority.

### 6.6. Research workflow

1. **Selection:** consider remaining items in the [active roadmap](research-roadmap.md#5-research-roadmap-and-open-questions), study prerequisites and scientific contribution.
2. **Designation:** the author selects the next specific mathematical or numerical target. Record its intended statement, model and scope in [Work in progress](work-in-progress.md#2-work-in-progress). No proposal is automatically an authorized new proof target.
3. **Development:** accumulate genuine intermediate mathematical results and their assumptions in Work in progress, with exact Lean references where available.
4. **Assessment:** run all required proof, packaging and independent-kernel checks, distinguishing a locally verified step from end-to-end physical certification. Reassess unproductive directions with the author's agreement.
5. **Consolidation:** only on author authorization, move verified finished results to the principal scientific presentation or cumulative catalogue, preserve historical proof identities and remove completed objectives from the active roadmap.
6. **New cycle:** update module catalogue, WIP and remaining-only roadmap. Leave the next target undesignated until the author chooses it.

**Before proposing any merge**, audit README, every linked document, all package copies, the entire results catalogue and the research ledger for broken links, stale statuses, hidden missing hypotheses and mistaken observational claims. The current [PR #46](https://github.com/alexodas/LeanAsteroidPairs/pull/46) remains draft; metadata or documentation edits do not authorize a merge.
