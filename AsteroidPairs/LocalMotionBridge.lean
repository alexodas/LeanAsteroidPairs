module

public import AsteroidPairs.ForceRegularityExistence
public import AsteroidPairs.AdmissibleMotion

public section

/-!
# M001: connect constructed local phase trajectories to coherent physical motions

R027 constructs a noncolliding phase-space solution from explicit,
conditional regularity of the tidal and time-only non-gravitational forces.
The R016 angular-momentum identity, however, is stated for the structured
`RelativeMotion` interface of a noncolliding, state-consistent solution.

This module provides the missing bridge. A physical `HasDerivAt` statement
for the full phase trajectory projects to the position and velocity
derivatives required by `RelativeMotion`. R029 then combines R027 with
this constructor and R016 to produce an **existing** coherent local motion
whose angular-momentum derivative is exactly the external tidal/NG torque.

All hypotheses on tidal spatial Lipschitz control and time-continuity
remain explicit and unvalidated for observational asteroid models. No
calibrated numerical interval, mass/force uncertainty-family certificate,
global continuation, global uniqueness or actual asteroid encounter is
inferred from this purely conditional local existence theorem.
R030 verifies the tidal regularity assumptions for a specific
fixed-linear-plus-continuous-offset affine benchmark and invokes R029
(Lean run #77),
without claiming astrophysical fidelity or calibrated force bounds.
R031 specializes R029 to a continuous time-varying linear differential
tide, deriving a local uniform operator-norm bound without an assumed
tidal spatial Lipschitz constant (Lean runs #79/#81).
R032 restricts this operator family to symmetric, trace-free
Cartesian tensors with proved bilinear reciprocity (Lean #85; postmerge #87).
R033 specializes that class to an explicit Newtonian point-source
inverse-cube tensor template (Lean #89), without physical Jacobian identification.
-/

open Matrix
open scoped NNReal Topology

namespace AsteroidPairs

/-- Package a noncolliding solution of the genuine two-component physical
phase ODE into R016's `RelativeMotion` interface on exactly the
same time set. This makes neither global noncollision nor the existence
of a trajectory an implicit assumption: this constructor applies only
to an already supplied physical solution on `window`.

The two component derivative obligations follow from the full
phase-space derivative by projection. -/
noncomputable def RelativeMotion.of_phase_solution
    (p : RelativeModel) (window : Set ℝ)
    (α : ℝ → RelativePhase)
    (hphysical : ∀ t ∈ window,
      ∃ hne : (α t).1 ≠ 0,
        HasDerivAt α
          ((α t).2, p.acceleration t {
            separation := (α t).1
            velocity := (α t).2
            separation_ne_zero := hne
          }) t) :
    RelativeMotion p window := by
  refine {
    position := fun t => (α t).1
    velocity := fun t => (α t).2
    noncollision := ?_
    position_hasDerivAt := ?_
    velocity_hasDerivAt := ?_
  }
  · intro t ht
    obtain ⟨hne, _⟩ := hphysical t ht
    exact hne
  · intro t ht
    obtain ⟨hne, hder⟩ := hphysical t ht
    convert hder.hasFDerivAt.fst.hasDerivAt using 1 <;>
      simp [ContinuousLinearMap.toSpanSingleton_apply_one]
  · intro t ht
    obtain ⟨hne, hder⟩ := hphysical t ht
    convert hder.hasFDerivAt.snd.hasDerivAt using 1 <;>
      simp [ContinuousLinearMap.toSpanSingleton_apply_one]

/-- R029: from a noncolliding initial state and explicit sufficient
tidal/NG regularity, construct a real local `RelativeMotion` that is
initialized at the supplied epoch and satisfies R016's exact
external-torque angular-momentum derivative throughout its window.

This result does **not** assume a supplied trajectory, a separately
assumed `IsPicardLindelof` certificate, a pre-validated noncollision
window or an observed astronomical force envelope. The resulting
local time window may depend on the chosen model and initial state. -/
theorem RelativeModel.exists_local_motion_with_angularMomentum_of_forces
    (p : RelativeModel) (q₀ v₀ : Vec3) (hq₀ : q₀ ≠ 0) :
    ∃ (positions : Set Vec3) (Kg : ℝ≥0),
      positions ∈ 𝓝 q₀ ∧
      ∀ (t₀ : ℝ) (times : Set ℝ) (Kt : ℝ≥0),
        times ∈ 𝓝 t₀ →
        (∀ t ∈ times, LipschitzOnWith Kt (p.tidal t) positions) →
        (∀ q : Vec3, Continuous (fun t : ℝ => p.tidal t q)) →
        Continuous p.ngFirst →
        Continuous p.ngSecond →
        ∃ (ε : ℝ), 0 < ε ∧
          ∃ (window : Set ℝ) (m : RelativeMotion p window),
            t₀ ∈ window ∧
            window ∈ 𝓝 t₀ ∧
            window ⊆ Set.Ioo (t₀ - ε) (t₀ + ε) ∧
            m.position t₀ = q₀ ∧
            m.velocity t₀ = v₀ ∧
            ∀ t ∈ window,
              HasDerivAt (relativeAngularMomentum m.position m.velocity)
                (m.position t ⨯₃ p.tidal t (m.position t) +
                  m.position t ⨯₃ (p.ngSecond t - p.ngFirst t)) t := by
  obtain ⟨positions, Kg, hpositions, hcertificate⟩ :=
    p.exists_local_noncolliding_phase_of_forces q₀ v₀ hq₀
  refine ⟨positions, Kg, hpositions, ?_⟩
  intro t₀ times Kt htimes htidal htimeT hngFirst hngSecond
  obtain ⟨ε, hε, α, window, hinit, hwindow, hsubset, hphysical⟩ :=
    hcertificate t₀ times Kt htimes htidal htimeT hngFirst hngSecond
  let m : RelativeMotion p window :=
    RelativeMotion.of_phase_solution p window α hphysical
  refine ⟨ε, hε, window, m, mem_of_mem_nhds hwindow,
    hwindow, hsubset, ?_, ?_, ?_⟩
  · change (α t₀).1 = q₀
    simpa only [hinit]
  · change (α t₀).2 = v₀
    simpa only [hinit]
  · intro t ht
    exact m.angularMomentum_hasDerivAt t ht

end AsteroidPairs
