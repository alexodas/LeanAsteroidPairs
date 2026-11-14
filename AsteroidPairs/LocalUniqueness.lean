module

public import AsteroidPairs.ForceRegularityExistence

public section

/-!
# M001: local uniqueness of noncolliding physical phase solution germs

R027 constructs a local noncolliding physical phase trajectory under
conditional force regularity. R028 proves that two classical phase
trajectories with identical noncolliding initial states and satisfying
the physical ODE near the initial epoch agree on a smaller neighborhood.

The proof uses R022's time-uniform spatial Lipschitz transfer and the
pinned Mathlib `ODE_solution_unique_of_eventually`. Off collision
the physical equations equal the model's totalized phase RHS.

Uniqueness of *already-existing* classical solutions requires only
the assumed common spatial tidal Lipschitz envelope, not the stronger
temporal tide/NG continuity required by R027 for existence. This is
germ uniqueness, not global uniqueness or astronomical calibration.
R029 separately connects R027's conditional existence result to R016's
`RelativeMotion` and angular-momentum torque identity (Lean run #73).
-/

open Set Filter
open scoped NNReal Topology

namespace AsteroidPairs

/-- R028: any two classical noncolliding physical phase trajectories
with the same initial separation and velocity agree near that epoch
under an assumed common spatial Lipschitz bound for the tidal field.

The solutions must satisfy the genuine physical ODE sufficiently
near the epoch. No `IsPicardLindelof`, temporal force continuity or
global uniqueness is assumed for this implication. -/
theorem RelativeModel.noncolliding_phase_solutions_eventuallyEq_of_forces
    (p : RelativeModel) (q₀ v₀ : Vec3) (hq₀ : q₀ ≠ 0) :
    ∃ (positions : Set Vec3) (Kg : ℝ≥0),
      positions ∈ 𝓝 q₀ ∧
      ∀ (t₀ : ℝ) (times : Set ℝ) (Kt : ℝ≥0),
        times ∈ 𝓝 t₀ →
        (∀ t ∈ times, LipschitzOnWith Kt (p.tidal t) positions) →
        ∀ (α β : ℝ → RelativePhase),
          α t₀ = (q₀, v₀) →
          β t₀ = (q₀, v₀) →
          (∀ᶠ t in 𝓝 t₀,
            ∃ hne : (α t).1 ≠ 0,
              HasDerivAt α
                ((α t).2, p.acceleration t {
                  separation := (α t).1
                  velocity := (α t).2
                  separation_ne_zero := hne
                }) t) →
          (∀ᶠ t in 𝓝 t₀,
            ∃ hne : (β t).1 ≠ 0,
              HasDerivAt β
                ((β t).2, p.acceleration t {
                  separation := (β t).1
                  velocity := (β t).2
                  separation_ne_zero := hne
                }) t) →
          α =ᶠ[𝓝 t₀] β := by
  obtain ⟨positions, Kg, hpositions, hspatial⟩ :=
    p.exists_time_uniform_local_phase_lipschitz (q₀, v₀) hq₀
  refine ⟨positions, Kg, hpositions, ?_⟩
  intro t₀ times Kt htimes htidal α β hα₀ hβ₀ hα hβ
  obtain ⟨states, hstates, hlip⟩ := hspatial times Kt htidal
  have hαPhase :
      ∀ᶠ t in 𝓝 t₀, HasDerivAt α (p.phaseRHS t (α t)) t := by
    apply hα.mono
    intro t ht
    obtain ⟨hne, hder⟩ := ht
    simpa only [p.phaseRHS_of_noncollision t (α t) hne] using hder
  have hβPhase :
      ∀ᶠ t in 𝓝 t₀, HasDerivAt β (p.phaseRHS t (β t)) t := by
    apply hβ.mono
    intro t ht
    obtain ⟨hne, hder⟩ := ht
    simpa only [p.phaseRHS_of_noncollision t (β t) hne] using hder
  have hαcont : ContinuousAt α t₀ :=
    hαPhase.self_of_nhds.continuousAt
  have hβcont : ContinuousAt β t₀ :=
    hβPhase.self_of_nhds.continuousAt
  have hαstates : ∀ᶠ t in 𝓝 t₀, α t ∈ states := by
    have hcenter : states ∈ 𝓝 (α t₀) := by
      simpa only [hα₀] using hstates
    exact hαcont.preimage_mem_nhds hcenter
  have hβstates : ∀ᶠ t in 𝓝 t₀, β t ∈ states := by
    have hcenter : states ∈ 𝓝 (β t₀) := by
      simpa only [hβ₀] using hstates
    exact hβcont.preimage_mem_nhds hcenter
  have htimesEvent : ∀ᶠ t in 𝓝 t₀, t ∈ times := htimes
  have htimeLipschitz :
      ∀ᶠ t in 𝓝 t₀,
        LipschitzOnWith (1 + Kg + Kt)
          (p.phaseRHS t) states :=
    htimesEvent.mono (fun t ht => hlip t ht)
  exact ODE_solution_unique_of_eventually
    htimeLipschitz
    (hαPhase.and hαstates)
    (hβPhase.and hβstates)
    (hα₀.trans hβ₀.symm)

end AsteroidPairs
