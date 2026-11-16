module

public import AsteroidPairs.UniformCorrelatedCylinders

public section

/-!
# R053: source-geometry uniformity for arbitrary correlated scenario families

R052 constructs common safe cylinders by taking minimum/maximum bounds
over a *finite list of complete scenarios*. Here the correlated
admissibility set itself is unrestricted: in particular, it can contain
uncountably many different source histories, masses and initial states.

The hypotheses instead control the **physical source geometry** uniformly:
there is a finite set of nonzero nominal source/relative-displacement
anchors; each admitted scenario uses exactly N modeled Newtonian sources;
their gravitational parameters have the same upper bound M; and the
actual source-to-asteroid displacement at the scenario's initial
relative position lies within epsilon of one of the anchors over a
common time window. If the positional ball radius plus epsilon is small
enough, all shifted displacements remain in anchor-local neighborhoods.

The theorem derives a single NNReal spatial Lipschitz coefficient for
the **exact nonlinear finite sum** of moving Newtonian differential
accelerations on all admissible scenarios at all those times, as well
as source/asteroid noncollision throughout the specified cylinders.
Its uniformity comes from a finite set of *geometric anchors* and
smoothness of the unit inverse-cube field, NOT a finite list or
finite cover of uncertain scenarios. No uniform temporal continuity
of source trajectories is required once the time-window geometric
enclosures have been supplied.

The geometric enclosures and mass/parameter cap are **assumptions**,
not derived from an observational covariance, a validated ephemeris
or a numerical integration. The local smoothness certificate gives an
existential, not an astronomical numeric, Lipschitz constant in the
Cartesian/Pi-space norm. The theorem does not cover uncertain numbers
of modeled planets, omitted-body forces, NG regularity, full ODE
existence/continuation, or real asteroid pair exclusion. In particular
it is not alone a scientific novelty or submission-ready result.
-/

open scoped NNReal Topology

namespace AsteroidPairs

/-- Each nonzero nominal Cartesian source/asteroid separation admits
a positive ball on which the unit Newtonian field is Lipschitz and
all displacements stay nonzero. The local radius and coefficient are
obtained from C¹ regularity rather than assumed. -/
private theorem exists_safe_unit_lipschitz_anchor_R053
    (anchor : Vec3) (ha : anchor ≠ 0) :
    ∃ (ρ : ℝ) (L : ℝ≥0), 0 < ρ ∧
      (∀ x ∈ Metric.ball anchor ρ, x ≠ 0) ∧
      LipschitzOnWith L
        NewtonianPointSource.unitAxis.accelerationField
        (Metric.ball anchor ρ) := by
  have hdiff : ContDiffAt ℝ 1
      NewtonianPointSource.unitAxis.accelerationField anchor :=
    NewtonianPointSource.unitAxis.accelerationField_contDiffAt anchor ha
  obtain ⟨L, U, hU, hLip⟩ := hdiff.exists_lipschitzOnWith
  have hsafe : {x : Vec3 | x ≠ 0} ∈ 𝓝 anchor :=
    (continuousAt_id.eventually_ne ha)
  obtain ⟨ρ, hρ, hball⟩ :=
    Metric.mem_nhds_iff.mp (Filter.inter_mem hU hsafe)
  refine ⟨ρ, L, hρ, ?_, ?_⟩
  · intro x hx
    exact (hball hx).2
  · exact hLip.mono (fun x hx => (hball hx).1)

/-- A finite list of nonzero geometric anchors has *one* positive
safe radius and *one* unit-field Lipschitz coefficient for all their
balls. In contrast to R052, the list contains positions, not scenarios. -/
private theorem exists_uniform_finite_anchor_regularities_R053
    (anchors : List Vec3) :
    (∀ anchor ∈ anchors, anchor ≠ 0) →
    ∃ (ρ : ℝ) (L : ℝ≥0), 0 < ρ ∧
      ∀ anchor ∈ anchors,
        (∀ x ∈ Metric.ball anchor ρ, x ≠ 0) ∧
        LipschitzOnWith L
          NewtonianPointSource.unitAxis.accelerationField
          (Metric.ball anchor ρ) := by
  induction anchors with
  | nil =>
      intro _
      refine ⟨1, 0, by norm_num, ?_⟩
      intro anchor ha
      cases ha
  | cons head tail ih =>
      intro hnonzero
      obtain ⟨ρ₁, L₁, hρ₁, hsafe₁, hLip₁⟩ :=
        exists_safe_unit_lipschitz_anchor_R053
          head (hnonzero head (by simp))
      have htail : ∀ anchor ∈ tail, anchor ≠ 0 := by
        intro anchor ha
        exact hnonzero anchor (by simp [ha])
      obtain ⟨ρ₂, L₂, hρ₂, hcert₂⟩ := ih htail
      refine ⟨min ρ₁ ρ₂, max L₁ L₂,
        lt_min hρ₁ hρ₂, ?_⟩
      have hsub₁ (center : Vec3) :
          Metric.ball center (min ρ₁ ρ₂) ⊆ Metric.ball center ρ₁ := by
        intro x hx
        exact Metric.mem_ball.mpr
          (lt_of_lt_of_le (Metric.mem_ball.mp hx) (min_le_left _ _))
      have hsub₂ (center : Vec3) :
          Metric.ball center (min ρ₁ ρ₂) ⊆ Metric.ball center ρ₂ := by
        intro x hx
        exact Metric.mem_ball.mpr
          (lt_of_lt_of_le (Metric.mem_ball.mp hx) (min_le_right _ _))
      intro anchor ha
      rcases List.mem_cons.mp ha with heq | hmem
      · subst anchor
        exact ⟨(fun x hx => hsafe₁ x (hsub₁ head hx)),
          (hLip₁.mono (hsub₁ head)).weaken (le_max_left L₁ L₂)⟩
      · obtain ⟨hsafe₂, hLip₂⟩ := hcert₂ anchor hmem
        exact ⟨(fun x hx => hsafe₂ x (hsub₂ anchor hx)),
          (hLip₂.mono (hsub₂ anchor)).weaken (le_max_right L₁ L₂)⟩

/-- Re-express a Newtonian source field as its nonnegative mass
parameter times the unit inverse-cube field. This makes one
unit-field spatial estimate reusable across unrelated histories. -/
private theorem acceleration_eq_parameter_smul_unit_R053
    (c : NewtonianPointSource) (x : Vec3) :
    c.accelerationField x =
      c.gravitationalParameter •
        NewtonianPointSource.unitAxis.accelerationField x := by
  exact NewtonianPointSource.accelerationField_eq_mu_smul_unit_R048 c x

/-- The exact differential acceleration of one source inherits a
uniform Lipschitz coefficient from the nominal unit-field anchor
provided its shifted displacements remain inside the anchor ball
and its nonnegative gravitational parameter does not exceed M.
The reference-point subtraction cancels in pairwise distances. -/
private theorem source_lipschitz_of_anchor_R053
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
    rw [acceleration_eq_parameter_smul_unit_R053 c (c.displacement + q₁)]
    rw [acceleration_eq_parameter_smul_unit_R053 c (c.displacement + q₂)]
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

/-- An arbitrary finite source list has a Lipschitz coefficient equal
to its length times the *same* one-source coefficient. The sources
can have entirely different histories and different nominal anchors. -/
private theorem finite_source_lipschitz_from_anchors_R053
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
        source_lipschitz_of_anchor_R053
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

/-- R053: an arbitrary set of *whole correlated scenarios* (with no
finite-cover or cardinality hypothesis) admits the same nonsingular
spatial-force estimate whenever all scenarios share:
* a fixed number N of selected Newtonian point sources,
* a common gravitational-parameter cap M for every modeled source,
* a common time window and source-center displacement error epsilon,
* a finite set of nonzero nominal geometric anchors.

The C¹ regularity of the unit Newtonian field **constructs** a positive
geometry tolerance ρ and finite unit Lipschitz constant L from the
anchors. If epsilon plus the chosen spatial radius is at most ρ, then
every admitted scenario is source-noncolliding throughout its cylinder
and the exact finite-source differential tide has spatial coefficient
N • (L * M). The time/space cylinder centers and the source histories
may be different across infinitely many correlated scenarios.

No numeric ρ or L is extracted, and the common *time window* and
center-error/parameter estimates are external physical hypotheses,
not observationally validated consequences. This theorem does not
establish a common nonlinear ODE solution horizon, controlled omitted
perturbations, a physical L² torque envelope or real-pair exclusion. -/
theorem CorrelatedRelativeAdmissibility.exists_uniform_arbitrary_family_anchored_lipschitz
    (anchors : List Vec3)
    (hanchors : ∀ anchor ∈ anchors, anchor ≠ 0)
    (M : ℝ≥0) (N : ℕ) :
    ∃ (ρ : ℝ) (L : ℝ≥0), 0 < ρ ∧
      ∀ (a : CorrelatedRelativeAdmissibility)
        (t₀ δt δq ε : ℝ),
        0 < δt → 0 < δq → 0 ≤ ε → ε + δq ≤ ρ →
        (∀ s ∈ a.scenarios, s.sources.length = N) →
        (∀ s ∈ a.scenarios,
          ∀ t ∈ Metric.ball t₀ δt,
            ∀ source ∈ s.sources,
              (source t).gravitationalParameter ≤ (M : ℝ)) →
        (∀ s ∈ a.scenarios,
          ∀ t ∈ Metric.ball t₀ δt,
            ∀ source ∈ s.sources,
              ∃ anchor ∈ anchors,
                dist ((source t).displacement + s.initialPhase.1)
                  anchor ≤ ε) →
        ∀ s ∈ a.scenarios,
          ∀ t ∈ Metric.ball t₀ δt,
            (∀ q ∈ Metric.ball s.initialPhase.1 δq,
              ∀ source ∈ s.sources,
                (source t).displacement + q ≠ 0) ∧
            LipschitzOnWith (N • (L * M))
              (NewtonianPointSource.finiteDifferentialAcceleration s.sources t)
              (Metric.ball s.initialPhase.1 δq) := by
  obtain ⟨ρ, L, hρ, hanchorsCert⟩ :=
    exists_uniform_finite_anchor_regularities_R053 anchors hanchors
  refine ⟨ρ, L, hρ, ?_⟩
  intro a t₀ δt δq ε _ _ _ hmargin hcount hM hcenters s hs t ht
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
  constructor
  · intro q hq source hsource
    obtain ⟨anchor, ha, hnear⟩ := hsourceNear source hsource
    exact (hanchorsCert anchor ha).1 _ (hnear q hq)
  · have hLip :=
        finite_source_lipschitz_from_anchors_R053
          s.sources t s.initialPhase.1 δq ρ anchors L M
          (fun anchor ha => (hanchorsCert anchor ha).2)
          hsourceM hsourceNear
    simpa only [hcount s hs] using hLip

end AsteroidPairs
