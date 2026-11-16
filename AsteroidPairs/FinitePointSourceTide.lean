module

public import AsteroidPairs.NewtonianPointSourceTide

public section

/-!
# R049: exact finite-source Newtonian differential tides

R048 supplies a single-source, time-uniform local spatial Lipschitz
certificate for the **exact nonlinear** Newtonian differential acceleration
of one continuously moving point source. This module combines a finite list
of such sources without replacing their forces by tidal linearizations.

At a reference epoch and offset that are noncolliding with *every* listed
source, continuity of each source's gravitational parameter and displacement
provides a shared positive time/space cylinder. The sum of the exact source
forces is Lipschitz in position there with one constant for all nearby times.
The empty list is included and has identically zero force.

This result is for a fixed finite list of source histories, not for a family
of uncertain ephemerides or a certified set of planetary parameters. All
Lipschitz constants here use the model's Cartesian/Pi-space norm. No global
continuation, observational calibration, uniformity in uncertain source
families, or asteroid-pair encounter/exclusion certificate is asserted.
-/

open scoped NNReal Topology

namespace AsteroidPairs

/-- Sum of the *exact nonlinear* differential gravitational accelerations
from a finite list of moving point-source histories. For each source the
reference-point acceleration is subtracted before summation. -/
noncomputable def NewtonianPointSource.finiteDifferentialAcceleration
    (sources : List (ℝ → NewtonianPointSource)) (t : ℝ) (q : Vec3) : Vec3 :=
  (sources.map (fun source =>
    (source t).exactDifferentialAcceleration q)).sum

@[simp] theorem NewtonianPointSource.finiteDifferentialAcceleration_nil
    (t : ℝ) (q : Vec3) :
    NewtonianPointSource.finiteDifferentialAcceleration [] t q = 0 := by
  simp [NewtonianPointSource.finiteDifferentialAcceleration]

@[simp] theorem NewtonianPointSource.finiteDifferentialAcceleration_cons
    (source : ℝ → NewtonianPointSource)
    (sources : List (ℝ → NewtonianPointSource)) (t : ℝ) (q : Vec3) :
    NewtonianPointSource.finiteDifferentialAcceleration (source :: sources) t q =
      (source t).exactDifferentialAcceleration q +
        NewtonianPointSource.finiteDifferentialAcceleration sources t q := by
  simp [NewtonianPointSource.finiteDifferentialAcceleration]

/-- R049: an arbitrary finite collection of continuous, moving Newtonian
point sources admits **one** collision-free time/space cylinder and **one**
spatial Lipschitz constant for the sum of the exact differential forces,
uniform over every time in the cylinder.

The safe initial displacement must be nonzero relative to each source.
The radius and constant may depend on the particular finite list and
reference epoch/offset. No common estimate over an *uncertain family* of
source lists is claimed. -/
theorem NewtonianPointSource.exists_finite_time_uniform_spatial_lipschitz_safe_cylinder
    (sources : List (ℝ → NewtonianPointSource)) (t₀ : ℝ) (q₀ : Vec3) :
    (∀ source ∈ sources,
      ContinuousAt (fun t => (source t).gravitationalParameter) t₀) →
    (∀ source ∈ sources,
      ContinuousAt (fun t => (source t).displacement) t₀) →
    (∀ source ∈ sources, (source t₀).displacement + q₀ ≠ 0) →
    ∃ (δt δq : ℝ) (K : ℝ≥0),
      0 < δt ∧ 0 < δq ∧
        ∀ t ∈ Metric.ball t₀ δt,
          (∀ q ∈ Metric.ball q₀ δq,
            ∀ source ∈ sources, (source t).displacement + q ≠ 0) ∧
          LipschitzOnWith K
            (NewtonianPointSource.finiteDifferentialAcceleration sources t)
            (Metric.ball q₀ δq) := by
  induction sources with
  | nil =>
      intro _ _ _
      refine ⟨1, 1, 0, by norm_num, by norm_num, ?_⟩
      intro t ht
      constructor
      · intro q hq source hs
        cases hs
      · apply LipschitzOnWith.of_dist_le_mul
        intro q hq r hr
        simp
  | cons source rest ih =>
      intro hμ hR hsep
      have hμtail : ∀ s ∈ rest,
          ContinuousAt (fun t => (s t).gravitationalParameter) t₀ := by
        intro s hs
        exact hμ s (by simp [hs])
      have hRtail : ∀ s ∈ rest,
          ContinuousAt (fun t => (s t).displacement) t₀ := by
        intro s hs
        exact hR s (by simp [hs])
      have hseptail : ∀ s ∈ rest,
          (s t₀).displacement + q₀ ≠ 0 := by
        intro s hs
        exact hsep s (by simp [hs])
      obtain ⟨δt₁, δq₁, K₁, ht₁, hq₁, hcert₁⟩ :=
        NewtonianPointSource.exists_time_uniform_spatial_lipschitz_safe_cylinder
          source t₀ q₀ (hμ source (by simp))
          (hR source (by simp)) (hsep source (by simp))
      obtain ⟨δt₂, δq₂, K₂, ht₂, hq₂, hcert₂⟩ :=
        ih hμtail hRtail hseptail
      refine ⟨min δt₁ δt₂, min δq₁ δq₂, K₁ + K₂,
        lt_min ht₁ ht₂, lt_min hq₁ hq₂, ?_⟩
      have hqsub₁ : Metric.ball q₀ (min δq₁ δq₂) ⊆
          Metric.ball q₀ δq₁ := by
        intro q hq
        exact Metric.mem_ball.mpr
          (lt_of_lt_of_le (Metric.mem_ball.mp hq) (min_le_left _ _))
      have hqsub₂ : Metric.ball q₀ (min δq₁ δq₂) ⊆
          Metric.ball q₀ δq₂ := by
        intro q hq
        exact Metric.mem_ball.mpr
          (lt_of_lt_of_le (Metric.mem_ball.mp hq) (min_le_right _ _))
      intro t ht
      have htfirst : t ∈ Metric.ball t₀ δt₁ :=
        Metric.mem_ball.mpr
          (lt_of_lt_of_le (Metric.mem_ball.mp ht) (min_le_left _ _))
      have httail : t ∈ Metric.ball t₀ δt₂ :=
        Metric.mem_ball.mpr
          (lt_of_lt_of_le (Metric.mem_ball.mp ht) (min_le_right _ _))
      obtain ⟨hsafe₁, hLip₁⟩ := hcert₁ t htfirst
      obtain ⟨hsafe₂, hLip₂⟩ := hcert₂ t httail
      constructor
      · intro q hq s hs
        rcases List.mem_cons.mp hs with heq | hmem
        · subst s
          exact hsafe₁ q (hqsub₁ hq)
        · exact hsafe₂ q (hqsub₂ hq) s hmem
      · have hsum :=
          (hLip₁.mono hqsub₁).add (hLip₂.mono hqsub₂)
        change LipschitzOnWith (K₁ + K₂)
          (fun q : Vec3 =>
            (source t).exactDifferentialAcceleration q +
              NewtonianPointSource.finiteDifferentialAcceleration rest t q)
          (Metric.ball q₀ (min δq₁ δq₂))
        exact hsum

end AsteroidPairs
