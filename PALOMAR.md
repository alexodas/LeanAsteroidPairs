# LeanAsteroidPairs — Palomar Registry notes

This orientation concerns **R059 alone**, selected as a **candidate**
to replace R058 in the active one-theorem independent Comparator.
The older R058 formal proof and its previously successful independent
NanoDa/con-ron checks remain preserved in the README and
[research ledger](research-ledger.json); this replacement does not
invalidate R058 or claim R059 is already Comparator-verified.

## Submission context

**Selected theorem (substantive Lean proof compiled in Action #328;
independent Comparator pending):**
`AsteroidPairs.RelativeModel.euclidean_excludes_close_of_newtonian_initial_certificate`.

R059 is a quantitative sufficient-condition theorem for excluding a
close approach below a user-specified radius in the project's actual
relative dynamical model: mutual Newtonian central gravity, external
tidal acceleration and differential non-gravitational acceleration.

The theorem requires a differentiable solution already defined on
`[t₀,t₁]` and an external-force time-uniform *physical Euclidean*
anchor magnitude bound `A₀` and spatial Lipschitz certificate `L` on
a fixed ball around the initial position. A geometrically certified
positive clearance `ρ` keeps that fixed ball away from collision.

With `μ=G(m₁+m₂)`, `T=t₁-t₀`, and `D` the tube radius,
the acceleration envelope is `B=μ/ρ²+A₀+L*D`. The external-torque
envelope is `K=(‖q₀‖₂+D)(A₀+L*D)`, **without** an additional
central-torque contribution: `q×a_central=0` is proved.
The strict travel condition `(‖v₀‖₂+B*T)*T<D` implies
tube invariance by first exit; the strict angular condition
`R*(‖v₀‖₂+B*T)+K*T<‖q₀×v₀‖₂` excludes `‖q(t)‖₂≤R`
at every target time. No uniform-speed assumption, a priori
tube-invariance premise or noncollision premise is inserted.

**Theorem limitations:** The pre-existing trajectory and full-time
differentiability are hypotheses, not a proved common ODE continuation.
Force-at-anchor and Lipschitz bounds for the external field are
assumptions, not observed ephemeris certificates. The stated target
subset can be empty, and the strict inequalities can fail on real
data. There is no universal result for a correlated uncertainty family,
validated astronomical encounter exclusion, speedup or novelty claim.

**About sharp constants:** The familiar sharp point-source coefficient
`2` in the physical Euclidean norm is not yet a theorem specialized
into the R059 external Lipschitz premise. The separately proved
`C₃≈2.5775644212` is sharp in the Cartesian supremum norm, not
interchangeable with a Euclidean certificate. The older R058 coefficient
`10*N*M/d³` is conservative in the Cartesian norm and remains
historical; its independent verification remains valid.

## Independent checking and merge gate

The substantive R059 theorem and supporting first-exit/geometry
lemmas passed the complete Lean source build in
[Action #328](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/46980285681)
on commit `b288e55ad530f6cde3aa1219ce7c216e25cb128a`.

The new standalone [`Challenge.lean`](Challenge.lean) imports only
Mathlib and copies the precise R059 theorem signature and physically
relevant model definitions. Its single `sorry` is the standard
Comparator challenge placeholder, not a missing substantive proof.
[`Solution.lean`](Solution.lean) imports the original theorem source
[`NewtonianGuardedWindow.lean`](AsteroidPairs/NewtonianGuardedWindow.lean);
[`comparator.json`](comparator.json) selects R059 alone.

**R059 NanoDa/con-ron status: pending independent check.**
The earlier R058 independently verified theorem was checked
in [Action #293](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43942971651)
and a final premerge [Action #299](https://github.com/alexodas/LeanAsteroidPairs/actions/runs/43946359990).
These are historical R058 checks, **not** R059 verification.

PR #46 is a draft on `docs/r058-palomar-c3-followup`.
No merge on main, no external Palomar submission or acceptance is
represented by changing the candidate.

## Provenance and limits

**Provenance and review:** **Alessandro Odasso** proposed and directs
the research questions; **GPT-6** formalized the conditional mathematical
result and prepared the Comparator selection. Lean compilation and
independent kernel comparison are formal proof checks, not astronomical
validation, independent peer review, or evidence of mathematical
novelty. The **scientific community** must assess scientific value and
any priority claim. No observed asteroid pair exclusion or numerical
performance gain has been demonstrated. See `formalization.yaml`
for R059-only submission metadata and the README for cumulative history.
