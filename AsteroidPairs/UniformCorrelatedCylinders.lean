module

public import AsteroidPairs.CorrelatedAdmissibility
public import AsteroidPairs.FinitePointSourceTide

public section

/-!
# R052: common safe Lipschitz cylinders for finitely covered correlated families

R049 provides a spatial Lipschitz certificate on a safe time/space cylinder
for a fixed finite list of moving Newtonian point sources. R051 preserves
joint correlations between mutual mass, initial phase, the complete source
list and the selected/omitted non-gravitational histories.

R052 proves a **family-uniform** version of R049 for correlated scenario
sets which have an explicit finite list of admitted representatives. Every
representative shares one reference epoch, but its initial relative
position and its complete source history may differ. The construction
uses minimum positive radii and a maximum nonnegative Lipschitz bound,
so the resulting three constants apply to all represented scenarios.

For each scenario, spatial balls are centered on that scenario's own
initial relative position. The common time ball is centered on one
shared reference epoch. The force is the *exact nonlinear* sum of
the selected moving point-source differential accelerations. All source
noncollision conditions on the cylinder follow from R049; they are
not assumed anew on the entire cylinder.

**Scope:** An arbitrary (possibly empty) correlated admissibility set
covered by a *finite list of complete scenarios*. This includes a
nontrivial finite family with correlated mass/source/NG choices, but it
does not cover continuous or uncountable astronomical uncertainty
families unless a separate validated finite reduction is supplied.
The theorem requires continuity of every chosen source history at
the common epoch, and relies on the scenario's assumed initial source
noncollision. The bound uses the Cartesian/Pi-space norm rather than
the physical Euclidean L² norm, and gives no family-uniform ODE
lifespan, NG regularity or observational certificate.
-/

open scoped NNReal Topology

namespace AsteroidPairs

/-- Internal finite-family step: R049's per-scenario exact Newtonian
cylinders combine into one common pair of positive radii and one
common spatial Lipschitz coefficient. Each scenario may have a different
initial relative position and different finite source list.

This explicitly assumes a shared reference time and continuity at
that epoch for each source's gravitational parameter and displacement. -/
private theorem exists_uniform_finite_scenario_cylinder
    (scenarios : List CoupledRelativeScenario) (t₀ : ℝ) :
    (∀ s ∈ scenarios, s.referenceTime = t₀) →
    (∀ s ∈ scenarios, ∀ source ∈ s.sources,
      ContinuousAt (fun t => (source t).gravitationalParameter) t₀) →
    (∀ s ∈ scenarios, ∀ source ∈ s.sources,
      ContinuousAt (fun t => (source t).displacement) t₀) →
    ∃ (δt δq : ℝ) (K : ℝ≥0),
      0 < δt ∧ 0 < δq ∧
        ∀ s ∈ scenarios, ∀ t ∈ Metric.ball t₀ δt,
          (∀ q ∈ Metric.ball s.initialPhase.1 δq,
            ∀ source ∈ s.sources,
              (source t).displacement + q ≠ 0) ∧
          LipschitzOnWith K
            (NewtonianPointSource.finiteDifferentialAcceleration s.sources t)
            (Metric.ball s.initialPhase.1 δq) := by
  induction scenarios with
  | nil =>
      intro _ _ _
      refine ⟨1, 1, 0, by norm_num, by norm_num, ?_⟩
      intro s hs
      cases hs
  | cons head tail ih =>
      intro hepoch hμ hR
      have hheadEpoch : head.referenceTime = t₀ :=
        hepoch head (by simp)
      have hheadSep :
          ∀ source ∈ head.sources,
            (source t₀).displacement + head.initialPhase.1 ≠ 0 := by
        intro source hs
        simpa only [hheadEpoch] using head.initialSourceNoncollision source hs
      obtain ⟨δt₁, δq₁, K₁, ht₁, hq₁, hcert₁⟩ :=
        NewtonianPointSource.exists_finite_time_uniform_spatial_lipschitz_safe_cylinder
          head.sources t₀ head.initialPhase.1
          (hμ head (by simp)) (hR head (by simp)) hheadSep
      have htailEpoch : ∀ s ∈ tail, s.referenceTime = t₀ := by
        intro s hs
        exact hepoch s (by simp [hs])
      have htailμ : ∀ s ∈ tail, ∀ source ∈ s.sources,
          ContinuousAt (fun t => (source t).gravitationalParameter) t₀ := by
        intro s hs
        exact hμ s (by simp [hs])
      have htailR : ∀ s ∈ tail, ∀ source ∈ s.sources,
          ContinuousAt (fun t => (source t).displacement) t₀ := by
        intro s hs
        exact hR s (by simp [hs])
      obtain ⟨δt₂, δq₂, K₂, ht₂, hq₂, hcert₂⟩ :=
        ih htailEpoch htailμ htailR
      refine ⟨min δt₁ δt₂, min δq₁ δq₂, max K₁ K₂,
        lt_min ht₁ ht₂, lt_min hq₁ hq₂, ?_⟩
      have hfirstTime : Metric.ball t₀ (min δt₁ δt₂) ⊆
          Metric.ball t₀ δt₁ := by
        intro t ht
        exact Metric.mem_ball.mpr
          (lt_of_lt_of_le (Metric.mem_ball.mp ht) (min_le_left _ _))
      have htailTime : Metric.ball t₀ (min δt₁ δt₂) ⊆
          Metric.ball t₀ δt₂ := by
        intro t ht
        exact Metric.mem_ball.mpr
          (lt_of_lt_of_le (Metric.mem_ball.mp ht) (min_le_right _ _))
      have hfirstPosition (q₀ : Vec3) :
          Metric.ball q₀ (min δq₁ δq₂) ⊆ Metric.ball q₀ δq₁ := by
        intro q hq
        exact Metric.mem_ball.mpr
          (lt_of_lt_of_le (Metric.mem_ball.mp hq) (min_le_left _ _))
      have htailPosition (q₀ : Vec3) :
          Metric.ball q₀ (min δq₁ δq₂) ⊆ Metric.ball q₀ δq₂ := by
        intro q hq
        exact Metric.mem_ball.mpr
          (lt_of_lt_of_le (Metric.mem_ball.mp hq) (min_le_right _ _))
      intro s hs t ht
      rcases List.mem_cons.mp hs with heq | hmem
      · subst s
        obtain ⟨hsafe, hLip⟩ := hcert₁ t (hfirstTime ht)
        constructor
        · intro q hq source hsource
          exact hsafe q (hfirstPosition head.initialPhase.1 hq)
            source hsource
        · exact
            (hLip.mono (hfirstPosition head.initialPhase.1)).weaken
              (le_max_left K₁ K₂)
      · obtain ⟨hsafe, hLip⟩ := hcert₂ s hmem t (htailTime ht)
        constructor
        · intro q hq source hsource
          exact hsafe q (htailPosition s.initialPhase.1 hq)
            source hsource
        · exact
            (hLip.mono (htailPosition s.initialPhase.1)).weaken
              (le_max_right K₁ K₂)

/-- R052: if a correlated admissibility set admits an explicit finite
cover by whole scenarios, and all representatives have the same epoch
and continuous source parameter/displacement histories there, then
**one** positive time radius, **one** positive spatial radius and
**one** Lipschitz coefficient work for *every admissible scenario*.

All source/asteroid separations stay nonzero throughout each scenario's
spatial ball and the shared time ball; the Lipschitz bound is for its
exact finite-source differential tide, without linearization.

The cover is of *whole scenarios*, not of independent mass, state or
ephemeris projections; correlations are therefore respected.
The radii and bound depend on the finite cover. No common result for
general infinite observational uncertainty sets, no physical parameter
estimates, and no ODE existence/stability assertion is established. -/
theorem CorrelatedRelativeAdmissibility.exists_uniform_finite_cover_safe_lipschitz_cylinder
    (a : CorrelatedRelativeAdmissibility)
    (representatives : List CoupledRelativeScenario) (t₀ : ℝ)
    (hcover : ∀ s ∈ a.scenarios, s ∈ representatives)
    (hepoch : ∀ s ∈ representatives, s.referenceTime = t₀)
    (hμ : ∀ s ∈ representatives, ∀ source ∈ s.sources,
      ContinuousAt (fun t => (source t).gravitationalParameter) t₀)
    (hR : ∀ s ∈ representatives, ∀ source ∈ s.sources,
      ContinuousAt (fun t => (source t).displacement) t₀) :
    ∃ (δt δq : ℝ) (K : ℝ≥0),
      0 < δt ∧ 0 < δq ∧
        ∀ s ∈ a.scenarios, ∀ t ∈ Metric.ball t₀ δt,
          (∀ q ∈ Metric.ball s.initialPhase.1 δq,
            ∀ source ∈ s.sources,
              (source t).displacement + q ≠ 0) ∧
          LipschitzOnWith K
            (NewtonianPointSource.finiteDifferentialAcceleration s.sources t)
            (Metric.ball s.initialPhase.1 δq) := by
  obtain ⟨δt, δq, K, ht, hq, hcertificate⟩ :=
    exists_uniform_finite_scenario_cylinder
      representatives t₀ hepoch hμ hR
  refine ⟨δt, δq, K, ht, hq, ?_⟩
  intro s hs t ht'
  exact hcertificate s (hcover s hs) t ht'

end AsteroidPairs
