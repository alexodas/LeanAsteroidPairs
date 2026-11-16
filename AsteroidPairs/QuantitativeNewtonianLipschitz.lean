module

public import AsteroidPairs.QuantitativeNewtonianDerivative

public section

/-!
# R058 — explicit uniform nonlinear Newtonian Lipschitz coefficient

The proved R058 theorem combines the certified Euclidean clearance bridge,
a nonassumed inverse-cube derivative bound, the mean value inequality
on a convex noncolliding region, and the exact finite-source addition
result from R055. The coefficient is explicitly derived as

  N • ((10 / d^3) * M)

where N is the *fixed number of modeled moving point sources*, M is
the shared nonnegative gravitational-parameter cap, and d > 0 is the
common lower separation certified by the finite geometry anchors.
The fixed factor 10 is conservative in the actual Cartesian/Pi norm.

The quantified admissibility relation may contain arbitrarily many
complete correlated physical scenarios. The common all-times source
enclosure and parameter cap are assumptions; no astronomical input,
numeric calibration, source count greater than zero, populated scenario
family, NG regularity, omitted-force bound, or shared ODE lifetime
is inferred. In particular, this is a *spatial* force-regularity theorem.

**Verification:** The complete substantive R058 theorem and proof
passed Lean compilation in Action #272. The exact R058-selected
Mathlib-only one-file Challenge/Solution later passed independent
NanoDa and con-ron Comparator kernels, along with complete library
and metadata checks, in Action #293 (commit
60cc27d3e07f5b73004755742c862b14562bd9ee). The final PR #44
head additionally passed all steps, including independent kernels,
in Action #299, and PR #44 merged into main on 16 November 2026.
R058 is now the sole selected Comparator target; R053 retains
historical individual kernel verification. This is not a real
asteroid-pair observation, numerical certificate or novelty claim.
-/

open scoped NNReal Topology InnerProductSpace

namespace AsteroidPairs

/-- Explicit, nonnegative Cartesian-norm Lipschitz coefficient for a
single Newtonian point source, derived from a uniform positive
Euclidean clearance d and a parameter cap M.

The name is a coefficient constructor, not a postulated Lipschitz
certificate: the substantive Lipschitz property is proved below. -/
noncomputable def NewtonianPointSource.clearanceLipschitzCoefficient
    (d : ℝ) (M : ℝ≥0) (hd : 0 < d) : ℝ≥0 :=
  Real.toNNReal (((10 : ℕ) : ℝ) * (M : ℝ) / d ^ 3)

/-- Public coefficient equation, for use across opaque Lean module
boundaries. In particular, the bound is *computed* from d and M. -/
theorem NewtonianPointSource.clearanceLipschitzCoefficient_coe
    (d : ℝ) (M : ℝ≥0) (hd : 0 < d) :
    ((NewtonianPointSource.clearanceLipschitzCoefficient d M hd : ℝ≥0) : ℝ) =
      10 * (M : ℝ) / d ^ 3 := by
  change (Real.toNNReal (((10 : ℕ) : ℝ) * (M : ℝ) / d ^ 3) : ℝ) =
    10 * (M : ℝ) / d ^ 3
  simpa using
    (Real.coe_toNNReal
      (((10 : ℕ) : ℝ) * (M : ℝ) / d ^ 3) (by positivity))

/-- A positive Euclidean separation certificate rules out collision
for every position of a safe domain. -/
private theorem no_collision_of_clearance
    (positions : Set Vec3) (d : ℝ) (hd : 0 < d)
    (hclear : ∀ x ∈ positions, d ≤ euclideanRadius x) :
    ∀ x ∈ positions, x ≠ 0 := by
  intro x hx hzero
  have hpos : 0 < euclideanRadius x :=
    lt_of_lt_of_le hd (hclear x hx)
  have hzeroRadius : euclideanRadius x = 0 := by
    rw [hzero, euclideanRadius_eq_physical_norm]
    simp
  exact (ne_of_gt hpos) hzeroRadius

/-- Mean-value transfer: an *explicit derived* bound on the actual
inverse-cube field's Fréchet derivative yields a Lipschitz certificate
on any convex, uniformly noncolliding spatial domain. This avoids
assuming an independent unit-field Lipschitz certificate (R055). -/
theorem NewtonianPointSource.accelerationField_lipschitzOnWith_of_clearance
    (c : NewtonianPointSource) (positions : Set Vec3)
    (hconvex : Convex ℝ positions)
    (d : ℝ) (M : ℝ≥0) (hd : 0 < d)
    (hclear : ∀ x ∈ positions, d ≤ euclideanRadius x)
    (hM : c.gravitationalParameter ≤ (M : ℝ)) :
    LipschitzOnWith
      (NewtonianPointSource.clearanceLipschitzCoefficient d M hd)
      c.accelerationField positions := by
  have hnoncollision : ∀ x ∈ positions, x ≠ 0 :=
    no_collision_of_clearance positions d hd hclear
  have hdiff : ∀ x ∈ positions,
      DifferentiableAt ℝ c.accelerationField x := by
    intro x hx
    exact (c.accelerationField_contDiffAt x
      (hnoncollision x hx)).differentiableAt_one
  have hcoefficient_nonneg : 0 ≤ 10 * (M : ℝ) / d ^ 3 := by
    positivity
  have hbound : ∀ x ∈ positions,
      ‖fderiv ℝ c.accelerationField x‖ ≤
        10 * (M : ℝ) / d ^ 3 := by
    intro x hx
    apply ContinuousLinearMap.opNorm_le_bound _
      hcoefficient_nonneg
    intro h
    exact c.accelerationField_fderiv_norm_le_ten_of_clearance
      x h d (M : ℝ) (hnoncollision x hx) hd
      (hclear x hx) hM
  apply LipschitzOnWith.of_dist_le_mul
  intro x hx y hy
  have hmean :=
    hconvex.norm_image_sub_le_of_norm_fderiv_le
      hdiff hbound hx hy
  rw [NewtonianPointSource.clearanceLipschitzCoefficient_coe d M hd]
  simpa only [dist_eq_norm, norm_sub_rev] using hmean

/-- A finite-anchor noncollision margin yields an *explicit* unit
field Lipschitz constant on the whole anchor ball. This is precisely
the missing R055 certificate and is proved, rather than supplied. -/
theorem NewtonianPointSource.unitAxis_lipschitzOnWith_anchor_of_clearance
    (anchor : Vec3) (ρ d : ℝ) (hd : 0 < d)
    (hanchor : d + ρ ≤ dist anchor (0 : Vec3)) :
    LipschitzOnWith
      (NewtonianPointSource.clearanceLipschitzCoefficient
        d (1 : ℝ≥0) hd)
      NewtonianPointSource.unitAxis.accelerationField
      (Metric.ball anchor ρ) := by
  have hsafe : ∀ x ∈ Metric.ball anchor ρ,
      d ≤ euclideanRadius x := by
    intro x hx
    have hxball : dist x anchor < ρ := Metric.mem_ball.mp hx
    have htriangle :
        dist anchor (0 : Vec3) ≤ dist anchor x + dist x 0 :=
      dist_triangle _ _ _
    have hcart : d ≤ dist x (0 : Vec3) := by
      rw [dist_comm anchor x] at htriangle
      linarith
    exact euclideanRadius_ge_of_cartesian_distance x d hcart
  have hunitMass :
      NewtonianPointSource.unitAxis.gravitationalParameter ≤ (1 : ℝ) := by
    rw [NewtonianPointSource.unitAxis_gravitationalParameter_eq_one]
  exact NewtonianPointSource.accelerationField_lipschitzOnWith_of_clearance
    NewtonianPointSource.unitAxis (Metric.ball anchor ρ)
    (convex_ball _ _) d (1 : ℝ≥0) hd hsafe hunitMass

/-- **R058 main theorem (independently verified).**
From finite nominal anchors with an explicitly certified positive
clearance d, uniform all-times displacement enclosures of radius ε,
a fixed finite modeled source count N, and a shared parameter cap M,
deduce *one quantitatively specified* spatial Lipschitz coefficient
for the exact nonlinear differential-force sum, simultaneously over
an arbitrary set of complete, jointly correlated scenarios.

The coefficient has real value 10*N*M/d^3 in the project's
Cartesian/Pi norm; it is not a supplied Lipschitz hypothesis.
No observed asteroid-pair trajectory or uniform ODE solution interval
is asserted. -/
theorem CorrelatedRelativeAdmissibility.uniform_force_lipschitz_explicit_of_anchors
    (a : CorrelatedRelativeAdmissibility)
    (anchors : List Vec3) (t₀ δt δq ε d : ℝ)
    (M : ℝ≥0) (N : ℕ)
    (hd : 0 < d)
    (hδq : 0 < δq) (hε : 0 ≤ ε)
    (hanchor : ∀ anchor ∈ anchors,
      d + ε + δq ≤ dist anchor (0 : Vec3))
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
        LipschitzOnWith
          (N • (NewtonianPointSource.clearanceLipschitzCoefficient
              d (1 : ℝ≥0) hd * M))
          (NewtonianPointSource.finiteDifferentialAcceleration
            s.sources t)
          (Metric.ball s.initialPhase.1 δq) := by
  let ρ : ℝ := ε + δq
  have hρ : 0 < ρ := by
    dsimp [ρ]
    linarith
  have hunit : ∀ anchor ∈ anchors,
      LipschitzOnWith
        (NewtonianPointSource.clearanceLipschitzCoefficient
          d (1 : ℝ≥0) hd)
        NewtonianPointSource.unitAxis.accelerationField
        (Metric.ball anchor ρ) := by
    intro anchor ha
    have hgeometry : d + ρ ≤ dist anchor (0 : Vec3) := by
      calc
        d + ρ = d + ε + δq := by dsimp [ρ]; ring
        _ ≤ dist anchor (0 : Vec3) := hanchor anchor ha
    exact NewtonianPointSource.unitAxis_lipschitzOnWith_anchor_of_clearance
      anchor ρ d hd hgeometry
  exact a.uniform_force_lipschitz_of_certified_unit_anchors
    anchors t₀ δt δq ε ρ M
    (NewtonianPointSource.clearanceLipschitzCoefficient
      d (1 : ℝ≥0) hd) N
    hδq hρ (show ε + δq ≤ ρ from le_rfl)
    hunit hcount hM hcenters

end AsteroidPairs
