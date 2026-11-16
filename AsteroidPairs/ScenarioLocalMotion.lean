module

public import AsteroidPairs.ComposedRelativeRegularity
public import AsteroidPairs.ForceRegularityExistence

public section

/-!
# R057 — Actual local selected-motion germs for each coupled scenario

This theorem specializes the proved R027 Picard--Lindelöf construction
to **each entire correlated scenario** in R051, using that scenario's
precise selected Newtonian and non-gravitational force model and its
own, noncolliding initial relative position and velocity.

It constructs an actual noncolliding local integral curve with the
physical second-order relative acceleration equation whenever the
given scenario's tidal spatial Lipschitz and temporal regularity
premises hold. No pre-existing trajectory or assumed Picard certificate
is required.

**Quantifier order matters:** the mathematical result is
`∀ scenario, ∃ ε > 0, ∃ trajectory`, *not*
`∃ ε > 0, ∀ scenario, ∃ trajectory`.
Consequently this is NOT yet the scenario-independent common solution
interval originally envisaged for M001, nor an observational certificate.
The selected NG histories are time-only, as in R050; omissions are
not asserted physically zero. Such a common-interval theorem requires
additional uniform phase-field bounds and an independent proof.
-/

open scoped NNReal Topology

namespace AsteroidPairs

/-- R057: when the exact finite-source tide of an admitted *whole*
scenario satisfies the indicated spatial and temporal regularity
assumptions, and its selected NG histories are continuous, an actual
local noncolliding relative trajectory exists. The initial phase is
the scenario's own jointly admissible phase.

The existential time radius may vary with the scenario; this is a
family-quantified collection of local existence theorems, not a common
uniform-in-scenario ODE lifespan. -/
theorem CorrelatedRelativeAdmissibility.exists_selected_local_motion_per_scenario
    (a : CorrelatedRelativeAdmissibility) :
    ∀ s ∈ a.scenarios,
      ∃ (positions : Set Vec3) (Kg : ℝ≥0),
        positions ∈ 𝓝 s.initialPhase.1 ∧
        ∀ (t₀ : ℝ) (times : Set ℝ) (Kt : ℝ≥0),
          times ∈ 𝓝 t₀ →
          (∀ t ∈ times,
            LipschitzOnWith Kt
              (NewtonianPointSource.finiteDifferentialAcceleration s.sources t)
              positions) →
          (∀ q : Vec3,
            Continuous (fun t : ℝ =>
              NewtonianPointSource.finiteDifferentialAcceleration s.sources t q)) →
          Continuous s.nongravitational.selectedFirst →
          Continuous s.nongravitational.selectedSecond →
          ∃ (ε : ℝ), 0 < ε ∧
            ∃ (α : ℝ → RelativePhase) (window : Set ℝ),
              α t₀ = (s.initialPhase.1, s.initialPhase.2) ∧
              window ∈ 𝓝 t₀ ∧
              window ⊆ Set.Ioo (t₀ - ε) (t₀ + ε) ∧
              ∀ t ∈ window,
                ∃ hne : (α t).1 ≠ 0,
                  HasDerivAt α
                    ((α t).2,
                      s.selectedModel.acceleration t {
                        separation := (α t).1
                        velocity := (α t).2
                        separation_ne_zero := hne
                      }) t := by
  intro s hs
  obtain ⟨positions, Kg, hpositions, hcertificate⟩ :=
    s.selectedModel.exists_local_noncolliding_phase_of_forces
      s.initialPhase.1 s.initialPhase.2 s.initialPosition_ne_zero
  refine ⟨positions, Kg, hpositions, ?_⟩
  intro t₀ times Kt htimes htidal htime hfirst hsecond
  have htidalModel :
      ∀ t ∈ times,
        LipschitzOnWith Kt (s.selectedModel.tidal t) positions := by
    simpa only [CoupledRelativeScenario.selectedModel,
      NonGravitationalConfiguration.selectedModel,
      CoupledRelativeScenario.baseModel] using htidal
  have htimeModel :
      ∀ q : Vec3, Continuous (fun t : ℝ => s.selectedModel.tidal t q) := by
    simpa only [CoupledRelativeScenario.selectedModel,
      NonGravitationalConfiguration.selectedModel,
      CoupledRelativeScenario.baseModel] using htime
  have hfirstModel : Continuous s.selectedModel.ngFirst := by
    simpa only [CoupledRelativeScenario.selectedModel,
      NonGravitationalConfiguration.selectedModel] using hfirst
  have hsecondModel : Continuous s.selectedModel.ngSecond := by
    simpa only [CoupledRelativeScenario.selectedModel,
      NonGravitationalConfiguration.selectedModel] using hsecond
  exact hcertificate t₀ times Kt htimes htidalModel
    htimeModel hfirstModel hsecondModel

end AsteroidPairs
