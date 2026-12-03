## 5. Research roadmap and open questions

[↑ Back to table of contents](../README.md#table-of-contents)

This chapter contains **only unresolved scientific objectives**: no completed result is presented here as work to be proved again. R059 is already established; its statement, proof, limits and verification belong to the [main result](../README.md#11-r059--newtonian-close-approach-exclusion) and the [complete scientific record](results-catalogue.md). The task is now to determine whether its conditional exclusion can be made useful on rigorously defined astronomical inputs **without numerically integrating every candidate pair trajectory**.

**Current research priority:** M001–M003, especially a nonvacuous future-window nominal application for asteroid–asteroid and asteroid–planet pairs. No new Lean target or numerical program is declared complete. M004 is deferred; M005–M006 depend on the input and interval certifications. These priorities may be revised only by the project lead under [§6.6](maintenance-rules.md#66-research-workflow).

<!-- ROADMAP:M001 -->
### M001 — Complete physically admissible inputs and interval continuation

**Partly completed; remaining obligations only.**

- [ ] Define a rigorous common-epoch, common-reference-frame input adapter from orbital data to relative Cartesian position/velocity, gravitational parameters and consistent units for both pair types.
- [ ] Specify the chosen source ephemerides, the two-body-versus-external-source partition, and all modeled, neglected or bounded non-gravitational terms; prevent double-counting the two central bodies.
- [ ] Establish or explicitly certify a differentiable solution satisfying the selected full Newtonian differential model **on the entire connecting interval**, not merely as a local solution germ.
- [ ] Certify that the required target window is nonempty and contained in the connection interval. Preserve time-direction semantics for later retrospective applications.
- [ ] Prove the validity of parameter/mass/force enclosures; a zero omitted force is not an observational fact.

<!-- ROADMAP:M002 -->
### M002 — Construct numerical external-force and uncertainty budgets

**Open quantitative specialization; do not restate already-proved conditional torque identities.**

- [ ] Produce a genuinely validated uniform Euclidean external-force-at-anchor bound `A₀` for every time of a selected window, including all modeled moving sources and NG assumptions.
- [ ] Produce a valid **Euclidean** spatial Lipschitz bound `L` on the **entire** fixed certification ball and connecting time interval. If using the independently verified sharp Cartesian `C₃` factor, first prove or validate the correct norm/domain transfer; do not substitute it directly for Euclidean `L`.
- [ ] Choose positive clearance `ρ` and ball radius `D` with `ρ+D≤‖q₀‖₂`, and obtain strict, outward-rounded numerical lower bounds for the first-exit and angular-momentum margins.
- [ ] Later, bound the initial angular momentum and all force parameters **uniformly** over a genuinely admissible correlated joint state/mass/source/NG uncertainty set, rather than only over finitely sampled clones.

<!-- ROADMAP:M003 -->
### M003 — Demonstrate useful nonvacuous Exclusion Windows

**First application milestone; not fulfilled merely by the general R059 theorem.**

- [ ] Establish an explicit nonempty-window and genuine-solution **Lean-checked** toy example that applies the exact theorem with both positive gaps.
- [ ] Build and validate an initial nominal-state numerical implementation that tests R059 for future windows using certified bounds. Report **Exclusion Certificate Demonstrated** only when *every* premise is satisfied; otherwise report **Not Established**, not encounter or physical indeterminacy.
- [ ] Support both **asteroid–asteroid** and **asteroid–planet** through two physical data adapters feeding one norm-consistent mathematical evaluator.
- [ ] Evaluate decisiveness, conservatism and cost against established validated orbit-propagation methods, without presupposing a speed advantage.
- [ ] Develop a **past-window** theorem or correct time-reversal bridge, including the transformed time-dependent source/NG histories, before using R059 for retrospective encounter exclusions.

<!-- ROADMAP:M004 -->
### M004 — Certify genuinely possible encounters

**Deferred independent objective, not implied by failing an exclusion test.**

- [ ] Define an existential certificate with an admissible scenario, an actual solution and an event time in the specified window, for each event predicate.
- [ ] Separate close-and-slow common-origin compatibility, speed-independent close approaches and modeled geometric collision.
- [ ] Verify any analytic or numerical witness, without representing non-exclusion, one sampled clone or an insufficient margin as proof that an encounter exists.

<!-- ROADMAP:M005 -->
### M005 — Assess an observed pair and scientific contribution

**Open observational validation and independent assessment.**

- [ ] Obtain traceable nominal observational inputs at a common epoch/frame, and rigorous source and optional NG force enclosures; test at least one well-defined nonempty window.
- [ ] Reconcile the claimed physical event radius with the bodies' geometry and report all modeling omissions.
- [ ] If useful nominal exclusions exist, test correlated observation uncertainties with deterministic coverage and correct interpretation of statistical covariance/confidence regions.
- [ ] Compare the quantitative test with the specialist celestial-mechanics literature, seek independent review, and measure practical benefits or limitations.

<!-- ROADMAP:M006 -->
### M006 — Deliver an uncertainty-aware encounter decision interface

**Downstream software objective; not implemented.**

- [ ] Provide one theorem-backed interface with nominal asteroid–asteroid and asteroid–planet modes, epoch/frame, event radius, window, source selection, masses and optional NG assumptions.
- [ ] Add independent per-clone assessment, explicitly distinguishing finite-sample results from exclusion of a continuous uncertainty family.
- [ ] Add **joint uncertainty-set mode** only after certified enclosures and theorem hypotheses hold uniformly across correlated admissible scenarios.
- [ ] Distinguish `Exclusion Certificate Demonstrated`, `Not Established` and any separately proved existential encounter certificate. Include units, assumptions, margins and proof provenance for every output.
- [ ] Consider probabilistic common-origin inference only with an explicit likelihood, population/null model and prior; clone frequencies alone are not posterior probabilities.

The roadmap is a list of **work still to be done**. Verified mathematics belongs in the [scientific record](results-catalogue.md), the current designated target and its newly acquired intermediate results belong in [Work in progress](work-in-progress.md), and exact verification evidence belongs in [Building and verification](building-and-verification.md).
