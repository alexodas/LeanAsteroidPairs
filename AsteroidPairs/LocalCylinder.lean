module

public import AsteroidPairs.LocalBoundedness

public section

/-!
# M001: one collision-free time/state cylinder for bounds and Lipschitzness

R022 gives a common spatial Lipschitz constant, uniform over a set of
times, under an assumed tidal envelope. R023 derives conditional joint
continuity, and R024 separately derives a local bound on the RHS norm.

R025 strengthens the local bridge: under the same explicit assumptions,
a *single positive radius* supports noncollision, a finite field-norm
bound, and the time-uniform spatial Lipschitz estimate simultaneously.

R025 alone does not prove the complete `IsPicardLindelof` structure.
Proposed R026 addresses the closed-ball/closed-interval domain, per-state
time continuity and length inequality under the *stronger* assumption
of temporal continuity at every position. No observational force envelope is certified.
-/

open scoped NNReal Topology

namespace AsteroidPairs

/-- R025: under the same common spatial tidal Lipschitz hypothesis as
R022 and fixed-reference temporal force continuity as R023/R024, choose
one positive time/state radius with a collision-free field-norm bound
and the *same* spatial Lipschitz constant at all requested times.

The bound is `‖phaseRHS t₀ x₀‖ + 1`; it is not a numerical
astronomical force budget. The time set is assumed to be a neighborhood
of `t₀`. The actual physical RHS is used, not a regularization at
collision. This theorem does not yet establish `IsPicardLindelof`. -/
theorem RelativeModel.exists_common_local_phase_cylinder_of_forces
    (p : RelativeModel) (x₀ : RelativePhase) (hsep : x₀.1 ≠ 0) :
    ∃ (positions : Set Vec3) (Kg : ℝ≥0),
      positions ∈ 𝓝 x₀.1 ∧
      ∀ (t₀ : ℝ) (times : Set ℝ) (Kt : ℝ≥0),
        times ∈ 𝓝 t₀ →
        (∀ t ∈ times, LipschitzOnWith Kt (p.tidal t) positions) →
        ContinuousAt (fun t : ℝ => p.tidal t x₀.1) t₀ →
        ContinuousAt p.ngFirst t₀ →
        ContinuousAt p.ngSecond t₀ →
        ∃ δ : ℝ, 0 < δ ∧
          (∀ (t : ℝ) (x : RelativePhase),
            dist t t₀ < δ →
            dist x x₀ < δ →
            x.1 ≠ 0 ∧
              ‖p.phaseRHS t x‖ ≤ ‖p.phaseRHS t₀ x₀‖ + 1) ∧
          (∀ t ∈ times,
            LipschitzOnWith (1 + Kg + Kt)
              (p.phaseRHS t) (Metric.ball x₀ δ)) := by
  obtain ⟨positions, Kg, hpositions, hspatial⟩ :=
    p.exists_time_uniform_local_phase_lipschitz x₀ hsep
  refine ⟨positions, Kg, hpositions, ?_⟩
  intro t₀ times Kt htimes htidal htimeT hfirst hsecond
  obtain ⟨states, hstates, huniform⟩ := hspatial times Kt htidal
  have htime : ContinuousAt (fun t : ℝ => p.phaseRHS t x₀) t₀ :=
    p.phaseRHS_continuousAt_time_of_forces
      t₀ x₀ hsep htimeT hfirst hsecond
  obtain ⟨dt, hdt, htimeBound⟩ :=
    (Metric.continuousAt_iff.mp htime) (1 / 2) (by norm_num)
  obtain ⟨rt, hrt, htBall⟩ := Metric.nhds_basis_ball.mem_iff.mp htimes
  obtain ⟨rs, hrs, hsBall⟩ := Metric.nhds_basis_ball.mem_iff.mp hstates
  have hnoncollision : {x : RelativePhase | x.1 ≠ 0} ∈ 𝓝 x₀ :=
    (continuousAt_fst : ContinuousAt
      (fun x : RelativePhase => x.1) x₀).eventually_ne hsep
  obtain ⟨rn, hrn, hnBall⟩ :=
    Metric.nhds_basis_ball.mem_iff.mp hnoncollision
  let K : ℝ≥0 := 1 + Kg + Kt
  have hK : 0 ≤ (K : ℝ) := K.property
  have hKplus : 0 < (K : ℝ) + 1 := by positivity
  let q : ℝ := 1 / (2 * ((K : ℝ) + 1))
  have hq : 0 < q := by
    dsimp [q]
    positivity
  let δ : ℝ := min rt (min rs (min rn (min dt q)))
  have hδ : 0 < δ := by
    dsimp [δ]
    exact lt_min hrt (lt_min hrs (lt_min hrn (lt_min hdt hq)))
  have hδrt : δ ≤ rt := by
    dsimp [δ]
    exact min_le_left _ _
  have hδrs : δ ≤ rs := by
    dsimp [δ]
    exact le_trans (min_le_right _ _) (min_le_left _ _)
  have hδrn : δ ≤ rn := by
    dsimp [δ]
    exact le_trans (min_le_right _ _)
      (le_trans (min_le_right _ _) (min_le_left _ _))
  have hδdt : δ ≤ dt := by
    dsimp [δ]
    exact le_trans (min_le_right _ _)
      (le_trans (min_le_right _ _)
        (le_trans (min_le_right _ _) (min_le_left _ _)))
  have hδq : δ ≤ q := by
    dsimp [δ]
    exact le_trans (min_le_right _ _)
      (le_trans (min_le_right _ _)
        (le_trans (min_le_right _ _) (min_le_right _ _)))
  have hballStates : Metric.ball x₀ δ ⊆ states := by
    intro x hx
    exact hsBall (show x ∈ Metric.ball x₀ rs from
      lt_of_lt_of_le hx hδrs)
  have hx₀states : x₀ ∈ states := hsBall (Metric.mem_ball_self hrs)
  refine ⟨δ, hδ, ?_, ?_⟩
  · intro t x ht hx
    have htTimes : t ∈ times :=
      htBall (show t ∈ Metric.ball t₀ rt from
        lt_of_lt_of_le ht hδrt)
    have hxStates : x ∈ states :=
      hballStates (show x ∈ Metric.ball x₀ δ from hx)
    have hxne : x.1 ≠ 0 :=
      hnBall (show x ∈ Metric.ball x₀ rn from
        lt_of_lt_of_le hx hδrn)
    have hspatialDist :
        dist (p.phaseRHS t x) (p.phaseRHS t x₀) ≤
          (K : ℝ) * dist x x₀ :=
      (huniform t htTimes).dist_le_mul x hxStates x₀ hx₀states
    have htemporal :
        dist (p.phaseRHS t x₀) (p.phaseRHS t₀ x₀) < 1 / 2 :=
      htimeBound (lt_of_lt_of_le ht hδdt)
    have hspatialBudget : (K : ℝ) * dist x x₀ ≤ 1 / 2 := by
      have h1 : (K : ℝ) * dist x x₀ ≤ (K : ℝ) * δ :=
        mul_le_mul_of_nonneg_left (le_of_lt hx) hK
      have h2 : (K : ℝ) * δ ≤ ((K : ℝ) + 1) * δ := by
        have hδnonneg : 0 ≤ δ := le_of_lt hδ
        nlinarith
      have h3 : ((K : ℝ) + 1) * δ ≤ ((K : ℝ) + 1) * q :=
        mul_le_mul_of_nonneg_left hδq (le_of_lt hKplus)
      have h4 : ((K : ℝ) + 1) * q = 1 / 2 := by
        dsimp [q]
        field_simp [ne_of_gt hKplus]
        <;> ring
      calc
        (K : ℝ) * dist x x₀ ≤ (K : ℝ) * δ := h1
        _ ≤ ((K : ℝ) + 1) * δ := h2
        _ ≤ ((K : ℝ) + 1) * q := h3
        _ = 1 / 2 := h4
    have hclose :
        dist (p.phaseRHS t x) (p.phaseRHS t₀ x₀) < 1 := by
      calc
        dist (p.phaseRHS t x) (p.phaseRHS t₀ x₀) ≤
          dist (p.phaseRHS t x) (p.phaseRHS t x₀) +
            dist (p.phaseRHS t x₀) (p.phaseRHS t₀ x₀) :=
          dist_triangle _ _ _
        _ ≤ (K : ℝ) * dist x x₀ +
            dist (p.phaseRHS t x₀) (p.phaseRHS t₀ x₀) :=
          add_le_add hspatialDist (le_refl _)
        _ < 1 := by linarith
    refine ⟨hxne, ?_⟩
    calc
      ‖p.phaseRHS t x‖ = dist (p.phaseRHS t x) 0 :=
        (dist_zero_right _).symm
      _ ≤ dist (p.phaseRHS t x) (p.phaseRHS t₀ x₀) +
          dist (p.phaseRHS t₀ x₀) 0 := dist_triangle _ _ _
      _ ≤ ‖p.phaseRHS t₀ x₀‖ + 1 := by
        rw [dist_zero_right]
        linarith
  · intro t ht
    exact (huniform t ht).mono hballStates

end AsteroidPairs
