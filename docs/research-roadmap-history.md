# Research roadmap — archived earlier cumulative version

This is a historical snapshot of the roadmap immediately before the remaining-work-only reorganization on 3 December 2026. **It is not the active roadmap.** It preserves the former full text, milestone descriptions and time-specific statements for historical consultation; the live roadmap is maintained separately.

---

[↑ Back to table of contents](../README.md#table-of-contents)

## 5. Research roadmap and open questions

**Research direction, updated 20 November 2026:** Retain the six existing
milestones M001–M006 and the full R001–R059 result history. The **primary
research priority is Exclusion Windows (M002–M003)**: proof-based
decisions on specified past or future time windows from orbital data at a
reference epoch. Positive existential encounter certificates (M004)
remain a distinct, subsequent line of research. The aim is to obtain
mathematically checkable sufficient conditions without integrating
large ensembles of numerical trajectories.
This is a research objective, not an achieved simulation-free asteroid
certificate. Some windows may remain undecided; rigorous
force bounds or verified computations may still be necessary.

### Immediate target — windows disjoint from the reference epoch

For a common reference epoch `t₀` and `0 < T₂ < T₁`, study either

- **Past:** `W₋ = [t₀ - T₁, t₀ - T₂]`, for candidate historical encounters;
- **Future:** `W₊ = [t₀ + T₂, t₀ + T₁]`, for possible future encounters.

Allow ordinary intervals containing `t₀` as special cases, but **do not
restrict the theory to such intervals**. A bound at times in a disjoint
window must be derived from the initial epoch across the **connecting
time interval**, not postulated solely within the remote window.
The relevant dynamical solutions must exist on that connecting
interval, or the theorem must explicitly assume an appropriate
existence and safety certificate. Noncollision and valid force
enclosures are not consequences of choosing `T₁,T₂`.

### Exclusion/encounter certificate matrix

The following matrix states the distinct future proof obligations
for a window `W` and the whole admitted scenario set `S`. Write
`q_s(t)` for relative position and `v_s(t)` for relative velocity.
All norms below are physical Euclidean norms.

| Priority / direction | Event `E(s,t)` | **Universal exclusion** to establish first | **Existential event certificate** (later M004) |
| --- | --- | --- | --- |
| **1. Past: close-and-slow** | `‖q_s(t)‖₂ ≤ R_enc ∧ ‖v_s(t)‖₂ ≤ V` | `∀ s ∈ S, ∀ t ∈ W₋, ¬E(s,t)` | `∃ s ∈ S, ∃ t ∈ W₋, E(s,t)` |
| **2. Future: close encounter** | `‖q_s(t)‖₂ ≤ R_enc` (no speed limit) | `∀ s ∈ S, ∀ t ∈ W₊, ¬E(s,t)` | `∃ s ∈ S, ∃ t ∈ W₊, E(s,t)` |
| **3. Future: collision** | `‖q_s(t)‖₂ ≤ R_coll` (geometry-dependent) | `∀ s ∈ S, ∀ t ∈ W₊, ¬E(s,t)` | `∃ s ∈ S, ∃ t ∈ W₊, E(s,t)` |

The **third output is indeterminate**, whenever neither column has
a valid proof. A single nominal state or a sampled clone is a
singleton scenario case; all-pass finite clones do not prove
universal exclusion over an unsampled continuous uncertainty set.
When the modeled source family is empty, universal statements may
be vacuous: useful exclusion certificates must include
non-vacuity/observational admissibility checks.

**Past interpretation:** Excluding close-and-slow encounters in
`W₋` refutes a *specified* common-origin hypothesis only when
that hypothesis requires such an encounter in `W₋`. An existential
close-and-slow certificate does not prove fragmentation or
actual shared ancestry. **Future interpretation:** Close encounter
and collision are different event predicates. With
`R_enc ≥ R_coll`, close-encounter exclusion is stronger than
collision exclusion. For spherical bodies the geometric collision
threshold may be their summed radii; physical impact claims for
irregular bodies or more detailed physics need a suitable model.
Both tests may also be formulated with the opposite time direction.

These are **proposed research targets, not currently proved
end-to-end certificates**. Priority is on the two Exclusion
Windows tests, with collision as the more specific future
threshold and positive existential results deferred to M004.
The connecting interval from `t₀` to a disjoint `W` must
have justified trajectory existence, safety and force bounds.
An insufficient bound yields `indeterminate`, not an event.

### Data and proof strategy — from nominal to correlated uncertainty

Design reusable theorems around an **abstract admissible set of complete
initial states and physical scenarios**. A single nominal orbit is the
singleton case. Seek, in increasing order of difficulty:

- **Nominal epoch data:** common-epoch, common-frame orbital elements
  converted into relative Cartesian position and velocity, with units,
  gravitational parameters, chosen physical model and event thresholds.
- **Certified initial-state sets:** prove conclusions uniformly over
  a supplied set, preserving joint correlations with source masses,
  orbital parameters, planet models and NG assumptions (R051).
- **Covariance-aware sets:** when available, use full covariance,
  preferably joint across the two objects. A relative Cartesian
  position–velocity covariance or a rigorously transformed orbital-
  element region may define an ellipsoid or other enclosure. Do **not**
  treat a statistical confidence ellipsoid as guaranteed truth, infer
  missing cross-object correlations, or use an uncertified linearized
  orbital-to-Cartesian covariance transformation as an exact enclosure.
- **Finite clones:** reuse the *same* nominal-state checker on every
  selected clone. A passing result certifies that clone under its
  stated physical hypotheses; even an all-pass finite sample does
  **not** certify every state in a continuous covariance region without
  an independent rigorous covering argument.

Future mathematical statements should retain the relevant Newtonian
unit-field Lipschitz constant **as an abstract `L` with an explicit
domain-specific certificate**, as in R055. A specific value is selected
only if a later quantitative threshold requires checking it. The
separate Palomar-registered sharp coefficient `C₃` is an optional
source of a certificate in the **appropriate norm and domain**;
using it in R059 requires a formally justified norm-correct bridge.
No future result should require `C₃` merely because it is available.

**Cross-cutting physical-model requirement (retained from 15 November
2026):** Modularly handle initial-state, planetary ephemeris/mass and
NG-force uncertainties, including correlations and separately stated
omitted-force bounds. Setting selected `NG = 0` or using nominal
planetary trajectories is a **conditional model choice**, not evidence
that the omitted real forces vanish. The objective is transparent,
non-vacuous hypotheses and certified margins, not an unqualified
guarantee for the actual Solar System.

<!-- ROADMAP:M001 -->
### M001 — Formalize the physical relative-motion model

**In progress; substantial mathematical infrastructure exists.**
R006–R049 develop relative dynamics, torque identities, Euclidean
geometry, local ODE analysis and exact Newtonian tidal differentiation.
In particular, **R017** already proves a conditional, bidirectional
center-noncoincidence test from a Euclidean speed bound, but it does
not derive the speed bound from orbital data.
R050–R057 develop configurable/omitted NG forces, jointly correlated
scenarios, safe geometric domains, generic Lipschitz transfer and
per-scenario local solutions. **R059** supplies a conditional
Newtonian exclusion theorem for a future target window, given an
existing differentiable solution and verified force certificates.
The exact result statements and verification records are retained
in the [cumulative result catalogue](https://github.com/alexodas/LeanAsteroidPairs/blob/d5b968c72f5989dba6b1fed8c5bd1bbd6f76eec7/docs/results-catalogue.md).

**Next modeling work:** Specify a common-epoch Cartesian state
interface, window-direction semantics and event definitions for the
new exclusion and existence theorems. Identify exactly which
solution-existence, source-clearance and force-regularity hypotheses
are needed over the whole time interval linking `t₀` to the target
window. A scenario-independent nonlinear ODE lifespan, observational
input enclosures and validated omitted-force bounds remain open.
Do not reproduce the external proof of `C₃` or hard-code it into
general new theorems; retain the R055-style abstract `L` interface.

<!-- ROADMAP:M002 -->
### M002 — Derive uniform angular-momentum budgets

**Immediate mathematical priority.** Use the R001–R015 torque and
Euclidean momenta framework to turn initial data and quantified force
hypotheses into reusable bounds for a specified window. In particular,
seek a certified uniform lower bound `H_min` for initial
`‖q₀ × v₀‖₂` over the chosen nominal or uncertain initial states,
and a rigorous bound `B_W` for the total change in angular momentum
between `t₀` and any time in the target window. The candidate
exclusion condition is `H_min > R*V + B_W`, conditional on all its
dynamical premises.

First investigate analytic `H_min` bounds for a nominal state;
then attempt a theorem for covariance-described ellipsoids that
retains position–velocity correlations. The hard unresolved part is
a useful `B_W` derived from physical data/analytic comparison bounds
**without trajectory-by-trajectory numerical integration**.
An abstract assumed torque envelope is a valid *conditional* theorem
but not yet an observationally evaluable certificate. The bridge
from `t₀` to a disjoint window and the possible singularity of
mutual gravity must be accounted for. Where available, R050 supplies
conditional omitted-NG bounds; missing planetary/NG effects are not zero.

<!-- ROADMAP:M003 -->
### M003 — Certify nontrivial excluded windows

**Highest-priority downstream objective: Exclusion Windows.** Develop
two complementary, non-vacuous and checkable sufficient criteria
from common-epoch nominal data, later generalized to correlated
initial-state families. **Reuse existing conditional tools:** R001/R002
and R015 for close-and-slow exclusion; R017 and its
`euclidean_separation_lower_bound` lemma for a basic past/future
distance estimate. The new work must supply *usable* certified
initial-data/force/speed margins, not rebrand those assumptions as
derived observational results.

- **Past:** exclude every close-and-slow event (`‖q‖₂ ≤ R` and
  `‖v‖₂ ≤ V`) during the chosen past window. Interpret this as
  incompatible with a common-origin model **only if that model
  requires the specified encounter during that window**. The
  R001/R002 exclusion chain plus M002's initial `H_min` and
  angular-momentum variation `B_W` provide a starting point.
- **Future:** exclude any close approach (`‖q‖₂ ≤ R_enc`)
  during the chosen future window, **without a speed restriction**.
  A collision exclusion uses a separate modeled geometric threshold
  `R_coll`, possibly smaller than `R_enc`; both are specializations
  of a distance-only event, not of the close-and-slow test.
  R017's preparatory estimate suggests the conditional threshold
  `‖q(t₀)‖₂ > R_enc + V_max*T₁` if a speed limit `V_max`
  is certified **on the complete connecting convex interval**
  (including `t₀`); R017 itself establishes only `q ≠ 0`.
  A reusable, threshold-aware theorem and, crucially, a way to
  certify a useful speed bound from initial/model data remain open.

For either direction, ensure solutions and force bounds connect
`t₀` to the possibly disjoint target window. Seek useful analytic
inequalities and rigorous enclosures without orbit-by-orbit
numerical integration, but allow the result `indeterminate` when
the certified margins are insufficient. Test actual decisiveness
on non-vacuous, physically meaningful scenarios before claiming
that exclusions will be frequent. Do not relabel an assumed torque
budget as an observationally derived certificate. These two
exclusion theorems take priority over M004's existential objective.

<!-- ROADMAP:M004 -->
### M004 — Certify genuinely possible windows

**Separate mathematical obligation:** develop an *existential*
certificate of an admitted trajectory and an event time inside
a chosen window, for each explicitly chosen event predicate
(past close-and-slow, future close encounter, or modeled collision),
possibly via verified analytic comparison/enclosure methods that
avoid full numerical propagation when feasible.
Failure to exclude, a clone's inconclusive bound, or closeness
alone is **not** an existence proof. A certified close-and-slow
encounter is not automatically proof of a common progenitor:
that stronger physical interpretation also needs a justified
common-origin or fragmentation model. Explicitly distinguish
"some scenario" from "every scenario" in theorem statements.

<!-- ROADMAP:M005 -->
### M005 — Assess a real pair and scientific contribution

**Validation and scientific assessment, not yet achieved.**
Start from two nominal orbital solutions at a consistent epoch and
reference frame (the motivating UM26/RN221 pair is a possible test).
Check units, gravitational parameters, planet/NG choices and the
required time-window force margins. If the nominal test is informative,
extend to correctly modeled joint uncertainties and observational
covariance, with rigorous orbital-element-to-Cartesian enclosures.
Separate confidence-region assumptions from deterministic guarantees
and never infer cross-object independence without justification.
Compare results with established celestial-mechanics work and invite
independent scientific criticism. Numerical integrations may remain
useful as independent validation or a fallback, but are not the
desired **primary proof mechanism**. Neither a new astronomical
discovery nor a runtime advantage has been established.

<!-- ROADMAP:M006 -->
### M006 — Deliver an uncertainty-aware asteroid-encounter and common-origin decision interface

**Open downstream software objective; not a current Lean theorem or
implemented decision tool.** Aim for **one theorem-backed evaluator**
that takes common-epoch orbital/state data, reference frame, time
direction and `T₁,T₂`, event thresholds `R_enc,R_coll,V`, selected gravity
and NG parameters, their enclosures, and any certified force or
Lipschitz constants required by the particular theorem.

- **Nominal mode:** evaluate the same deterministic inequalities for
  one initial state.
- **Clone mode:** run that evaluator independently for each supplied
  or covariance-generated clone; report per-clone certification,
  failures/indeterminate cases, assumptions and sampling coverage.
  Finite clone success is **not** universal exclusion of an
  uncertainty region.
- **Uncertainty-set mode (harder):** evaluate a theorem uniformly on
  a certified joint state enclosure, potentially covariance-derived,
  or on a rigorously verified covering by smaller regions.

A numerical implementation must evaluate the hypotheses using
mathematically justified bounds (for example, validated outward-
rounded arithmetic where needed) before issuing a **certified**
result; a theorem about real numbers alone does not certify
uncontrolled floating-point calculations. Report **excluded**,
**existential encounter certified** (only when M004 applies), or
**indeterminate**, with exact event semantics and provenance.
A separate probabilistic layer may be considered only with an
explicit likelihood, priors and unrelated-pair null model;
clone frequencies are not posterior common-origin probabilities.

**Roadmap-history note:** M006 was added on 14 November 2026.
This 20 November update changes the priorities and implementation
strategy while preserving M001–M006 and all 59 existing result
entries. Completing any of these goals, proving a new result beyond R059, changing
the sole active Comparator target or claiming Palomar acceptance
requires separate proof, verification and review.

---

## Roadmap revision — 4 December 2026

The project lead authorized a rewrite of the remaining-work roadmap after exploratory assessment of differential gravitational certificates, orbital response, physical uncertainty and astronomical benchmarks. The preceding active roadmap is preserved verbatim in [the immutable GitHub revision](https://github.com/alexodas/LeanAsteroidPairs/blob/b6a75b53ceaddae4e70cbae5a95d2d333ce7997f/docs/research-roadmap.md). The revision retains the six milestone identifiers, broadens the fixed-ball strategy to include coupled a posteriori and weighted-contraction certificates, moves retrospective windows and exploratory astronomical benchmarks earlier, and preserves nominal and correlated uncertainty modes and the deferred existential direction. The exploratory candidates are not established results, and this roadmap change does not designate a new research target. The original snapshot above remains unchanged.

The project lead subsequently designated the first M002 target, sharp differential stability bounds for Newtonian gravitational fields, with the precise proposed statement in Chapter 2. The remaining coupled existence and dynamical certificate work is prospective; the designation does not change established results or the active verification candidate.

---

## Multiscale consolidation — 10 December 2026

The project lead authorized consolidation of the acquired M006 results after independent comparison of the unified enclosure theorem. The exact [preceding roadmap](https://github.com/alexodas/LeanAsteroidPairs/blob/8c3ee284fb9847bce012880a9db125d343c9266f/docs/research-roadmap.md) and [designated research cycle](https://github.com/alexodas/LeanAsteroidPairs/blob/8c3ee284fb9847bce012880a9db125d343c9266f/docs/work-in-progress.md) remain preserved. All milestone identifiers and unresolved objectives are retained; completed conditional enclosure and contraction obligations are now in Chapter 1. No new target is designated and no external submission is authorized.

---

## M007 first geometry consolidation — 11 December 2026

The project lead authorized consolidation of the four independently checked Newtonian image-geometry statements and 39 compiled theorem declarations. The [exact preceding roadmap](https://github.com/alexodas/LeanAsteroidPairs/blob/55d7686f0461b621f460972305a9145c6c9c4ae3/docs/research-roadmap.md) and [full former Chapter 2](https://github.com/alexodas/LeanAsteroidPairs/blob/55d7686f0461b621f460972305a9145c6c9c4ae3/docs/work-in-progress.md) preserve the original candidate algebra, planned hypotheses, and every intermediate result. The single-body ball and contact theorems, exact collinear differential maxima and verified half-chord enclosure move to Chapter 1. M007 remains open for general noncollinear optimization, explicit trigonometric formalization, correlated or anisotropic uncertainties, support reduction and scientific assessment. The stable seven milestone IDs remain unchanged. No new research target, merge or external submission is authorized by this consolidation.
