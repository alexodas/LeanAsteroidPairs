module

public import AsteroidPairs.QuantitativeAnchors

public section

/-!
# R055 — Explicit-parameter Newtonian Lipschitz certificate interface

R053 establishes existential uniform regularity. R055 instead takes
a user-supplied unit-field Lipschitz coefficient L on specified finite
anchor balls and transports it to the **exact nonlinear** finite sum
with the symbolic but directly instantiated coefficient N • (L*M).

This is a useful conditional interface for a future validated-numerics
checker, **not** a closed-form bound derived from a separation margin:
L and its unit-field certificate must still be rigorously established.
No numerical speedup or astronomical instance is claimed.
-/

open scoped NNReal Topology

namespace AsteroidPairs

private theorem acceleration_eq_parameter_smul_unit_R055
    (c : NewtonianPointSource) (x : Vec3) :
    c.accelerationField x =
      c.gravitationalParameter •
        NewtonianPointSource.unitAxis.accelerationField x := by
  exact NewtonianPointSource.accelerationField_eq_mu_smul_unit_R048 c x

/-- Exact force transport used only in the R055 proof. -/
private theorem source_lipschitz_of_anchor_R055
    (c : NewtonianPointSource)
    (anchor center : Vec3) (ρ δq : ℝ) (L M : ℝ≥0)
    (hunit : LipschitzOnWith L
      NewtonianPointSource.unitAxis.accelerationField
      (Metric.ball anchor ρ))
    (hnear : ∀ q ∈ Metric.ball center δq,
      c.displacement + q ∈ Metric.ball anchor ρ)
    (hM : c.gravitationalParameter ≤ (M : ℝ)) :
    LipschitzOnWith (L * M)
      c.exactDifferentialAcceleration
      (Metric.ball center δq) := by
  apply LipschitzOnWith.of_dist_le_mul
  intro q₁ hq₁ q₂ hq₂
  have hbase :
      dist
        (NewtonianPointSource.unitAxis.accelerationField
          (c.displacement + q₁))
        (NewtonianPointSource.unitAxis.accelerationField
          (c.displacement + q₂)) ≤
      (L : ℝ) *
        dist (c.displacement + q₁) (c.displacement + q₂) :=
    hunit.dist_le_mul _ (hnear q₁ hq₁) _ (hnear q₂ hq₂)
  have hscaled :
      dist (c.exactDifferentialAcceleration q₁)
        (c.exactDifferentialAcceleration q₂) =
      c.gravitationalParameter *
        dist
          (NewtonianPointSource.unitAxis.accelerationField
            (c.displacement + q₁))
          (NewtonianPointSource.unitAxis.accelerationField
            (c.displacement + q₂)) := by
    simp only [NewtonianPointSource.exactDifferentialAcceleration_eq_sub]
    rw [dist_sub_right]
    rw [acceleration_eq_parameter_smul_unit_R055 c (c.displacement + q₁)]
    rw [acceleration_eq_parameter_smul_unit_R055 c (c.displacement + q₂)]
    rw [dist_smul₀, Real.norm_eq_abs,
      abs_of_nonneg c.gravitationalParameter_nonneg]
  calc
    dist (c.exactDifferentialAcceleration q₁)
        (c.exactDifferentialAcceleration q₂) =
        c.gravitationalParameter *
          dist
            (NewtonianPointSource.unitAxis.accelerationField
              (c.displacement + q₁))
            (NewtonianPointSource.unitAxis.accelerationField
              (c.displacement + q₂)) := hscaled
    _ ≤ c.gravitationalParameter * ((L : ℝ) *
        dist (c.displacement + q₁) (c.displacement + q₂)) :=
      mul_le_mul_of_nonneg_left hbase c.gravitationalParameter_nonneg
    _ = c.gravitationalParameter * (L : ℝ) * dist q₁ q₂ := by
      rw [dist_add_left]
      ring
    _ ≤ (M : ℝ) * (L : ℝ) * dist q₁ q₂ :=
      mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_right hM (NNReal.coe_nonneg L))
        dist_nonneg
    _ = ((L * M : ℝ≥0) : ℝ) * dist q₁ q₂ := by
      simp only [NNReal.coe_mul]
      ring

/-- Exact force transport used only in the R055 proof. -/
private theorem finite_source_lipschitz_from_anchors_R055
    (sources : List (ℝ → NewtonianPointSource))
    (t : ℝ) (center : Vec3) (δq ρ : ℝ)
    (anchors : List Vec3) (L M : ℝ≥0)
    (hunit : ∀ anchor ∈ anchors,
      LipschitzOnWith L
        NewtonianPointSource.unitAxis.accelerationField
        (Metric.ball anchor ρ)) :
    (∀ source ∈ sources, (source t).gravitationalParameter ≤ (M : ℝ)) →
    (∀ source ∈ sources,
      ∃ anchor ∈ anchors,
        ∀ q ∈ Metric.ball center δq,
          (source t).displacement + q ∈ Metric.ball anchor ρ) →
    LipschitzOnWith (sources.length • (L * M))
      (NewtonianPointSource.finiteDifferentialAcceleration sources t)
      (Metric.ball center δq) := by
  induction sources with
  | nil =>
      intro _ _
      apply LipschitzOnWith.of_dist_le_mul
      intro q hq r hr
      simp
  | cons source tail ih =>
      intro hM hnear
      obtain ⟨anchor, ha, hsourceNear⟩ := hnear source (by simp)
      have hsingle :
          LipschitzOnWith (L * M)
            (source t).exactDifferentialAcceleration
            (Metric.ball center δq) :=
        source_lipschitz_of_anchor_R055
          (source t) anchor center ρ δq L M
          (hunit anchor ha) hsourceNear (hM source (by simp))
      have htailM : ∀ source' ∈ tail,
          (source' t).gravitationalParameter ≤ (M : ℝ) := by
        intro source' hs
        exact hM source' (by simp [hs])
      have htailNear : ∀ source' ∈ tail,
          ∃ anchor ∈ anchors,
            ∀ q ∈ Metric.ball center δq,
              (source' t).displacement + q ∈ Metric.ball anchor ρ := by
        intro source' hs
        exact hnear source' (by simp [hs])
      have htailLip := ih htailM htailNear
      have hsum := hsingle.add htailLip
      have hfun :
          NewtonianPointSource.finiteDifferentialAcceleration
            (source :: tail) t =
          (fun q : Vec3 =>
            (source t).exactDifferentialAcceleration q +
              NewtonianPointSource.finiteDifferentialAcceleration tail t q) := by
        funext q
        exact NewtonianPointSource.finiteDifferentialAcceleration_cons
          source tail t q
      have hcoeff :
          (source :: tail).length • (L * M) =
            (L * M) + tail.length • (L * M) := by
        rw [List.length_cons, succ_nsmul]
        exact add_comm _ _
      rw [hfun, hcoeff]
      exact hsum

/-- R055: a *specified* unit Newtonian field Lipschitz certificate
on finitely many anchor balls yields a fixed, non-existential coefficient
`N • (L*M)` for the exact differential source-force sum at every
admitted scenario and time. In contrast to R053, `ρ` and `L` are
explicit **inputs** suitable for later interval validation.

The theorem does NOT derive the unit-field coefficient `L` from a
numerical clearance `d`; that separate analytic/validated-numerics
obligation remains open. Supplying an unverified `L` is not a
numerical certificate. No full central-force/NG/ODE conclusion. -/
theorem CorrelatedRelativeAdmissibility.uniform_force_lipschitz_of_certified_unit_anchors
    (a : CorrelatedRelativeAdmissibility)
    (anchors : List Vec3) (t₀ δt δq ε ρ : ℝ)
    (M L : ℝ≥0) (N : ℕ)
    (hδq : 0 < δq)
    (hρ : 0 < ρ)
    (hmargin : ε + δq ≤ ρ)
    (hunit : ∀ anchor ∈ anchors,
      LipschitzOnWith L
        NewtonianPointSource.unitAxis.accelerationField
        (Metric.ball anchor ρ))
    (hcount : ∀ s ∈ a.scenarios, s.sources.length = N)
    (hM : ∀ s ∈ a.scenarios,
      ∀ t ∈ Metric.ball t₀ δt,
        ∀ source ∈ s.sources,
          (source t).gravitationalParameter ≤ (M : ℝ))
    (hcenters : ∀ s ∈ a.scenarios,
      ∀ t ∈ Metric.ball t₀ δt,
        ∀ source ∈ s.sources,
          ∃ anchor ∈ anchors,
            dist ((source t).displacement + s.initialPhase.1)
              anchor ≤ ε) :
    ∀ s ∈ a.scenarios,
      ∀ t ∈ Metric.ball t₀ δt,
        LipschitzOnWith (N • (L * M))
          (NewtonianPointSource.finiteDifferentialAcceleration s.sources t)
          (Metric.ball s.initialPhase.1 δq) := by
  intro s hs t ht
  have hsourceM : ∀ source ∈ s.sources,
      (source t).gravitationalParameter ≤ (M : ℝ) := by
    intro source hsource
    exact hM s hs t ht source hsource
  have hsourceNear : ∀ source ∈ s.sources,
      ∃ anchor ∈ anchors,
        ∀ q ∈ Metric.ball s.initialPhase.1 δq,
          (source t).displacement + q ∈ Metric.ball anchor ρ := by
    intro source hsource
    obtain ⟨anchor, ha, hcenter⟩ :=
      hcenters s hs t ht source hsource
    refine ⟨anchor, ha, ?_⟩
    intro q hq
    apply Metric.mem_ball.mpr
    have hqdist : dist q s.initialPhase.1 < δq :=
      Metric.mem_ball.mp hq
    calc
      dist ((source t).displacement + q) anchor ≤
          dist ((source t).displacement + q)
            ((source t).displacement + s.initialPhase.1) +
          dist ((source t).displacement + s.initialPhase.1)
            anchor := dist_triangle _ _ _
      _ = dist q s.initialPhase.1 +
          dist ((source t).displacement + s.initialPhase.1)
            anchor := by rw [dist_add_left]
      _ < δq + ε := add_lt_add_of_lt_of_le hqdist hcenter
      _ = ε + δq := add_comm _ _
      _ ≤ ρ := hmargin
  have hLip :=
    finite_source_lipschitz_from_anchors_R055
      s.sources t s.initialPhase.1 δq ρ anchors L M
      hunit hsourceM hsourceNear
  simpa only [hcount s hs] using hLip

end AsteroidPairs
