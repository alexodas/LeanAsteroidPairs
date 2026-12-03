## 5. Research roadmap and open questions

[↑ Back to table of contents](../README.md#table-of-contents)

This chapter contains **only unresolved scientific objectives** and their dependencies. The general conditional R059 theorem is already part of the [consolidated main result](../README.md#11-r059--newtonian-close-approach-exclusion); it must not be re-proposed as unproved. The aim of the remaining research is to determine when R059 can yield **rigorously justified exclusion certificates without numerically propagating every candidate relative trajectory**, for both asteroid–asteroid and asteroid–planet pairs.

**Designation status:** No new mathematical theorem or software implementation has been designated for active development. The stages below are **prospective**, not started merely by being listed. The project lead chooses the next target under the [research methodology](maintenance-rules.md#66-research-workflow). Stable milestone IDs M001–M006 preserve the existing programme.

### Proposed order and dependencies

| Stage | Milestone | What remains to be established | Dependency / status |
| --- | --- | --- | --- |
| A · Rigorous foundations | **M001** | Valid input model and whole-window existence | Open; prerequisite |
| A · Rigorous bounds | **M002** | Certified external-force, Lipschitz and numerical margins | Open; relies on M001's model |
| B · Initial application | **M003** | Nonvacuous Lean example and nominal Python exclusion evaluator | Open; requires M001–M002 |
| C · Scientific validation | **M005** | Real-input tests, benchmark and independent assessment | Open; follows a valid M003 prototype |
| D · Broader interface | **M006** | Correlated uncertainty, clones and additional modes | Open; follows validated nominal capability |
| Independent later direction | **M004** | Verified *existential* encounter witnesses | Deferred; not implied by non-exclusion |

M001 and M002 can be investigated together if a concrete certificate construction requires it. This table is a dependency map, **not an authorization or fixed execution schedule**. The first intended evaluation is a **future** window; past windows and continuous uncertainty sets require further mathematics.

<!-- ROADMAP:M001 -->
### M001 — Physically faithful input and trajectory-continuation certificate

**Open prerequisites for a genuine application.**

- [ ] Specify common-epoch and common-reference-frame orbital inputs, unit conversions, gravitational parameters, initial relative Cartesian position/velocity and the encounter threshold `R` for both **asteroid–asteroid** and **asteroid–planet** cases.
- [ ] Define the selected gravitational-source histories and distinguish the mutual central interaction from differential external perturbations, avoiding double counting. State NG and omitted-force assumptions explicitly; `NG=0` is a model choice, not observational proof.
- [ ] Establish or rigorously certify **existence and differentiability of the modeled relative solution on the whole connecting interval** from the initial epoch through the target window. Local existence alone is insufficient.
- [ ] Specify a **nonempty** target time set within that interval and check all time, frame, mass and source-domain assumptions required by R059.

<!-- ROADMAP:M002 -->
### M002 — Validated force bounds and quantitative margins

**Open mathematical/numerical certification inputs, not new versions of already-established abstract torque identities.**

- [ ] Derive and validate a time-uniform *physical Euclidean* external-acceleration bound `A₀` at the initial relative position for the chosen source ephemerides and NG model.
- [ ] Derive and validate the **spatial Euclidean Lipschitz constant `L`** for the external differential acceleration on the *entire* fixed ball and the full connecting interval. If considering the external sharp Cartesian coefficient `C₃`, supply a norm-faithful domain and unit bridge rather than substituting it directly.
- [ ] Certify `ρ>0`, `D≥0`, `ρ+D≤‖q₀‖₂`, and the two **strict** R059 inequalities with outward-rounded numeric enclosures for acceleration, velocity, angular momentum and time.
- [ ] Clearly separate validated numerical inputs and exact mathematical hypotheses from ordinary floating-point approximations and unverified ephemeris assumptions.
- [ ] At a later stage, extend the force and initial-angular-momentum enclosures to **whole correlated uncertainty regions**, including source masses and initial-state correlations; do not infer universal coverage from finite clones.

<!-- ROADMAP:M003 -->
### M003 — Nonvacuous exclusion demonstration and initial Python prototype

**First proposed application milestone after M001–M002; neither task has been completed.**

- [ ] Construct a **Lean-checked, nonvacuous R059 worked example** with an explicitly defined genuine Newtonian trajectory, a nonempty future target and both strict positive margins. A proposed circular toy trajectory is only an illustration until Lean verifies all assumptions.
- [ ] Design and implement one rigorously rounded **nominal-state Python evaluator**, shared by two **physical adapters** (asteroid–asteroid and asteroid–planet), that checks *all* applicable R059 hypotheses without integrating the candidate relative orbit as its primary proof method.
- [ ] Return **`Exclusion Certificate Demonstrated`** only when every required premise is rigorously certified; otherwise return **`Not Established`**, never an unjustified assertion of an encounter or physical indeterminacy.
- [ ] Provide transparent certificate diagnostics, units, numerical margins, source assumptions and a reproducible interpretation of the interval. Decide separately whether to add a generated Lean-readable certificate/checker.
- [ ] Test the proportion and duration of successfully excluded windows and compare running costs with established **validated** numerical orbit propagation; do not assume speedup from the theorem alone.
- [ ] **Later retrospective extension:** formally handle backward-time target windows, including reversal of time-dependent tidal/NG histories and certification of the entire connecting interval, before claiming past encounter exclusion.

<!-- ROADMAP:M004 -->
### M004 — Existential encounter certificates

**Deferred, logically independent research direction.**

- [ ] Define and verify an existential witness that includes an admissible physical scenario, an actual solution and an event time within a specified window.
- [ ] Distinguish past close-and-slow, future speed-independent close approaches and modeled geometric collision, with precise event radius and speed semantics.
- [ ] Do not interpret a failed R059 exclusion, a single sampled clone, or a numerical minimum without rigorous validation as proof of an encounter. A close-and-slow witness alone does not establish common ancestry.

<!-- ROADMAP:M005 -->
### M005 — Observational application, benchmarks and scientific assessment

**Requires traceable physical inputs and a validated nominal implementation.**

- [ ] Obtain consistent nominal orbital data for a selected observed pair and/or asteroid–planet case, with justified ephemeris, mass, perturbation and time-window enclosures.
- [ ] Test at least one well-defined nonempty window and document modeled versus omitted physical effects, geometric thresholds and all certificate assumptions.
- [ ] Evaluate **decisiveness, conservatism and computational cost** against validated orbital methods. Report negative or inconclusive outcomes rather than interpreting them as a physical encounter.
- [ ] Compare the exact quantitative contribution and application with the specialist literature, and seek independent mathematical and astronomical assessment before claiming originality or impact relevance.

<!-- ROADMAP:M006 -->
### M006 — Uncertainty-aware and extensible decision interface

**Later software and uncertainty-quantification objective; no implementation exists.**

- [ ] Retain a single theorem-backed interface for both physical pair types, with selected model, epoch/frame, window, encounter radius, gravitational sources, optional NG forces and certificate provenance.
- [ ] Add **per-clone mode** while reporting that success for finitely many orbital clones certifies only those clones, not a continuous statistical confidence region.
- [ ] Add **joint uncertainty-region mode** only after certified full-state enclosures (including possible cross-object and source correlations) and genuine uniform validity of every requisite theorem hypothesis are established. A covariance ellipsoid is not automatically a guaranteed enclosure, and a linearized covariance transform is not automatically exact.
- [ ] Provide separate, honest outcomes for universal exclusion, **`Not Established`**, and any independently verified existential event witness under M004. Include the event definition, uncertainty-coverage assumptions and mathematical versus physical trust boundaries.
- [ ] Consider probabilistic common-origin inference only with explicit likelihood, population/null model and prior assumptions; clone counts alone are not posterior probabilities.

The **active roadmap lists plans only**. The selected research target and verified intermediate steps belong in [Work in progress](work-in-progress.md#2-work-in-progress) **after designation**, while established theorems and their historical verification belong in the [scientific catalogue](results-catalogue.md) and [technical verification chapter](building-and-verification.md). This division follows [§§6.1–6.6 of the methodology](maintenance-rules.md#66-research-workflow).
