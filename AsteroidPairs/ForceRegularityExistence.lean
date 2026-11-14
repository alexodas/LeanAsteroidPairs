module

public import AsteroidPairs.PicardLindelof

public section

/-!
# M001: local noncolliding existence from explicit tidal/NG regularity

R018 constructs an actual local noncolliding phase-space trajectory provided
the full `IsPicardLindelof` condition for the modeled phase RHS is assumed.
R026 derives that condition on a small closed time/phase domain, under
one time-uniform spatial tidal Lipschitz envelope and stronger temporal
continuity conditions on the tide and both time-only NG histories.

R027 composes these two verified mathematical implications. Its caller
does not need to supply `IsPicardLindelof` or an existing trajectory.
Instead, the explicit conditional force-regularity hypotheses suffice
for a local integral curve with nonzero separation and the genuine
physical acceleration equation throughout an open time neighborhood.

The assumed tidal spatial envelope and temporal regularity are *not*
validated for a physical uncertainty class. The existence window and
its constants may depend on the selected model and initial state; no
calibrated interval or family-uniform domain, global continuation,
or asteroid-specific encounter conclusion follows. R028 separately proves local uniqueness of classical physical
solution germs under the spatial tidal envelope (Lean run #70). R029 packages the R027 local trajectory into R016's `RelativeMotion`
interface and derives its exact external-torque angular-momentum
identity (Lean run #73). R030 instantiates the required tidal spatial and temporal hypotheses
for an affine benchmark `Aq+b(t)` (Lean run #77).
-/

open scoped NNReal Topology

namespace AsteroidPairs

/-- R027: construct a local, noncolliding trajectory directly from
explicit conditional regularity of the modeled gravitational, tidal and
time-only NG force histories.

A common tidal spatial Lipschitz bound is still assumed on the local
position neighborhood supplied by R026; the tide is assumed continuous
in time at every Cartesian position and the two NG histories continuous.
This is a mathematical sufficient-condition theorem, not verification
that real astronomical forces satisfy those assumptions.

Unlike R018, no `IsPicardLindelof` premise, pre-existing solution,
or collision-free trajectory is assumed. The solution is constructed
on an open time neighborhood inside a finite symmetric interval.
-/
theorem RelativeModel.exists_local_noncolliding_phase_of_forces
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
          ∃ (α : ℝ → RelativePhase) (window : Set ℝ),
            α t₀ = (q₀, v₀) ∧
            window ∈ 𝓝 t₀ ∧
            window ⊆ Set.Ioo (t₀ - ε) (t₀ + ε) ∧
            ∀ t ∈ window,
              ∃ hne : (α t).1 ≠ 0,
                HasDerivAt α
                  ((α t).2, p.acceleration t {
                    separation := (α t).1
                    velocity := (α t).2
                    separation_ne_zero := hne
                  }) t := by
  obtain ⟨positions, Kg, hpositions, hcertificate⟩ :=
    p.exists_local_picard_lindelof_of_forces (q₀, v₀) hq₀
  refine ⟨positions, Kg, hpositions, ?_⟩
  intro t₀ times Kt htimes htidal htimeT hngFirst hngSecond
  obtain ⟨ε, hε, a, L, _, hPL⟩ :=
    hcertificate t₀ times Kt htimes htidal htimeT hngFirst hngSecond
  let epoch : Set.Icc (t₀ - ε) (t₀ + ε) :=
    ⟨t₀, by simp [le_of_lt hε]⟩
  have hPLepoch :
      IsPicardLindelof p.phaseRHS epoch (q₀, v₀) a 0 L
        (1 + Kg + Kt) := by
    simpa only [epoch] using hPL
  have hleft : t₀ - ε < (epoch : ℝ) := by
    change t₀ - ε < t₀
    linarith
  have hright : (epoch : ℝ) < t₀ + ε := by
    change t₀ < t₀ + ε
    linarith
  obtain ⟨α, window, hinit, hwindow, hsubset, hphysical⟩ :=
    p.exists_local_noncolliding_phase_of_picard
      epoch q₀ v₀ hq₀ hleft hright a L (1 + Kg + Kt) hPLepoch
  refine ⟨ε, hε, α, window, ?_, hwindow, hsubset, hphysical⟩
  simpa only [epoch] using hinit

end AsteroidPairs
