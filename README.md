# LeanAsteroidPairs

**Formal verification in Lean 4 of asteroid-pair convergence and exclusion windows under gravitational and non-gravitational perturbations.**

## Executive summary

**LeanAsteroidPairs is an AI-developed mathematical formalization project led by a human research question.** Alessandro Odasso proposed the research direction and guides the project to investigate what large language models (LLMs) can contribute to scientific research. **OpenAI GPT-6** formulated and formalized the current conditional theorems in Lean 4, and prepared the initial verification infrastructure in response to that direction. Odasso remains the human project lead and is responsible for deciding how the research proceeds.

The scientific goal is to determine when two asteroids **could** have approached at sufficiently small separation and relative speed, and when such convergence can be **rigorously excluded**, given uncertainties in the observed states, mutual masses, planetary gravity, and non-gravitational (NG) vector accelerations. The motivating example is the very young asteroid pair [(458271) 2010 UM26 / 2010 RN221](https://doi.org/10.1051/0004-6361/202244589). The proposed approach seeks universal certificates for sets of admissible trajectories rather than inferences drawn only from sampled numerical “clones.”

**Present scope:** Lean and independent Comparator kernels have accepted two **conditional** angular-momentum exclusion theorems; a separate set-theoretic containment lemma compiles in Lean. We have **not** yet proved the required dynamical bounds from the gravitational equations, identified a certified convergence window for a real asteroid pair, or established a new astronomical conclusion.

### Who may find this useful, and why?

| Audience / community | Potential interest |
| --- | --- |
| **Celestial mechanics, minor-planet and asteroid-pair researchers** | Rigorous limits on candidate separation epochs, with transparent physical assumptions and explicit mass/NG uncertainty. |
| **Validated numerics and dynamical-systems researchers** | Proof certificates that exclude entire ranges of possible histories rather than sampling finite ensembles. |
| **Lean, Mathlib, and formal-methods communities** | An applied testbed for formal verification of differential dynamics, uncertainty bounds, and independently checked scientific certificates. |
| **AI-for-science and research-methodology community** | A documented experiment in which an LLM proposes and formalizes mathematics within a research program directed by a human investigator. |

**Novelty and relevance are explicitly open questions.** Neither the human author nor GPT-6 claims mathematical priority, a new astronomical discovery, or publication-level significance. Automatic novelty/relevance assessments may inform the investigation, but **the scientific community, through critical expert assessment and peer review, will determine any actual novelty and relevance**. Lean checks logical validity relative to formal assumptions; it does not establish originality or whether a physical model faithfully represents nature.

## Results acquired — cumulative verified ledger

This section records results already obtained, with their exact Lean sources. **Keep prior entries when adding future results**, distinguishing a mathematical implication, a compiled lemma, an independently checked statement, and a physically instantiated certificate.

<!-- RESULT:R001 -->
### R001 — Conditional exclusion from angular momentum

**Lean statement:** `AsteroidPairs.no_close_slow_from_angular_budget`  
**Source:** [`AsteroidPairs/AngularMomentum.lean`](AsteroidPairs/AngularMomentum.lean)  
**Verification:** Compiled with Lean 4.35.0; selected for Comparator and accepted by NanoDa and con-ron.

Given a lower bound on initial relative angular momentum, an upper bound on its variation during a time window, and the usual geometric product bound, a strict margin excludes **simultaneously small separation and small relative speed** throughout that window. This is a conditional classical inequality, not a proven property of any observed pair.

<!-- RESULT:R002 -->
### R002 — Uniform exclusion across admissible models

**Lean statement:** `AsteroidPairs.no_close_slow_for_all_models`  
**Source:** [`AsteroidPairs/AngularMomentum.lean`](AsteroidPairs/AngularMomentum.lean)  
**Verification:** Compiled with Lean 4.35.0; selected for Comparator and accepted by NanoDa and con-ron.

Lifts R001 to every member of an abstract family of admissible models. In future a model may encode states, masses, and NG force histories, but those physical objects and their admissibility constraints are **not yet defined by the theorem**.

<!-- RESULT:R003 -->
### R003 — From excluded times to candidate windows

**Lean statement:** `AsteroidPairs.event_times_subset_candidate_windows`  
**Source:** [`AsteroidPairs/Windows.lean`](AsteroidPairs/Windows.lean)  
**Verification:** Compiled by Lean as part of the complete project build; **not** selected for the current Comparator comparison.

If every event time outside the candidate windows is excluded, all event times inside the examined period belong to those windows. This is a set-theoretic organizational lemma; it **does not** prove an encounter exists inside any surviving window.

### Verification status and reproducibility

The successful GitHub Actions run [#43262922843](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43262922843) compiled the substantive library, `Challenge`, and `Solution`, then passed Comparator using the independent con-ron and NanoDa kernels. The selected Comparator statements are precisely R001 and R002. `Challenge.lean` has intentional statement placeholders; the substantive library contains no `sorry`, `admit`, or custom `axiom` declarations. This does not replace checking the correctness of physical assumptions.

The single CI workflow is [`.github/workflows/comparator.yml`](.github/workflows/comparator.yml). It uses Lean 4.35.0 and a pinned Mathlib revision, performs static coverage/documentation checks, builds `AsteroidPairs Challenge Solution`, then invokes independent-kernel Comparator. See [`PALOMAR.md`](PALOMAR.md) and [`formalization.yaml`](formalization.yaml) for submission-oriented scope, metadata, and fidelity details.

## Roadmap — results **not yet demonstrated**

These are research objectives, not results. Their order and mathematical approach may change after new evidence or discussion with the project lead.

<!-- ROADMAP:M001 -->
### M001 — Formalize the physical relative-motion model

Define three-dimensional relative position/velocity, mutual Newtonian gravity, admissible mass intervals, external tidal gravity, and time-dependent vector NG accelerations. State regularity and collision-avoidance assumptions without hiding uncertainty in constants.

<!-- ROADMAP:M002 -->
### M002 — Derive uniform angular-momentum budgets

Derive the relative torque identity and computable variation bounds from the actual differential equations, with explicit quantification over admissible masses, initial states, and NG forces. Connect these hypotheses to R001 and R002.

<!-- ROADMAP:M003 -->
### M003 — Certify nontrivial excluded windows

Develop checkable certificates for a whole time interval, including the bounds needed to apply R001/R002; address interval overestimation and difficult close-encounter histories. Demonstrate at least one nontrivial excluded window before claiming an astronomical advance.

<!-- ROADMAP:M004 -->
### M004 — Certify genuinely possible windows

Develop separate **existential** certificates of encounter (a validated witness or other rigorous existence argument). “Not excluded” must never be reported as “possible, proved.”

<!-- ROADMAP:M005 -->
### M005 — Assess a real pair and scientific contribution

Use published orbital data, mass/NG assumptions and dynamical models to test candidate windows (initial motivating case: UM26/RN221); compare with prior validated-orbit literature, invite expert criticism, and document unresolved assumptions. A scientific significance claim requires independent assessment.

## Methodology: a living research and operations document

This README is **both project documentation and an operational document for deciding the next research step**. It distinguishes what the Lean kernel has accepted from what remains open, so later work can proceed without confusing objectives with achievements.

GPT-6 may propose changing the roadmap, ordering, or method **in agreement with Alessandro Odasso**, based on failed approaches, new theorems, better validation methods, or scientific feedback. The human project lead directs decisions; no plan is immutable.

**Merge protocol:** whenever a change brings new mathematical results, update this cumulative Results section **without deleting earlier results**, update the Roadmap when milestones change, and synchronize the explanations, scope, verification status, and theorem-to-file references in `PALOMAR.md` and `formalization.yaml` **in the same pull request before merging**. A repository consistency check checks IDs and references in all three documents, and guards against removing recorded results relative to the base revision. Editorial review remains necessary; automated checks do not assess scientific truth or originality.

The build-and-Comparator workflow design was adapted, in read-only reference, from [`alexodas/spectral_geometry`](https://github.com/alexodas/spectral_geometry); that repository is independent and has not been modified for this project.
