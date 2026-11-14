module

public import AsteroidPairs.TemporalRegularity

public section

/-!
# M001: joint time-state continuity away from collision

The previous results separate two ingredients: R022 supplies a common
spatial Lipschitz constant on a noncollision neighborhood (conditional
on a uniform tidal spatial envelope), while time continuity at a fixed
phase state follows from continuity of the evaluated tide and the two
time-only non-gravitational histories.

This module combines them. A uniform spatial Lipschitz estimate and
continuity of one time slice along the reference state imply joint
continuity in (time, phase). The construction is local and does not
presuppose continuity at collision.

The tidal envelope and time-continuity assumptions remain hypotheses,
not validated observational facts. Joint continuity alone is not the
full Picard--Lindelof property. R024 subsequently derives a conditional
local magnitude bound. R025 assembles the spatial Lipschitz
estimate and the bound on one radius. R026 establishes the complete conditional Picard--Lindelof domain
under stronger temporal force continuity; R028 separately proves
conditional local uniqueness of classical physical solution germs.
Astronomical calibration and other dynamical obligations remain open.
-/

open scoped NNReal Topology

namespace AsteroidPairs

/-- A uniform local spatial Lipschitz estimate and continuity in time
at one reference state imply joint continuity at the reference pair.
Both neighborhood assumptions are essential: no global regularity of
the field is needed. -/
private theorem joint_continuousAt_of_uniform_lipschitz
    (f : ℝ → RelativePhase → RelativePhase)
    (t₀ : ℝ) (x₀ : RelativePhase)
    (times : Set ℝ) (states : Set RelativePhase) (K : ℝ≥0)
    (htimes : times ∈ 𝓝 t₀)
    (hstates : states ∈ 𝓝 x₀)
    (huniform : ∀ t ∈ times, LipschitzOnWith K (f t) states)
    (htime : ContinuousAt (fun t : ℝ => f t x₀) t₀) :
    ContinuousAt (fun tx : ℝ × RelativePhase => f tx.1 tx.2) (t₀, x₀) := by
  rw [Metric.continuousAt_iff]
  intro ε hε
  obtain ⟨dt, hdt, htimeBound⟩ :=
    (Metric.continuousAt_iff.mp htime) (ε / 2) (by positivity)
  obtain ⟨rt, hrt, htBall⟩ := Metric.nhds_basis_ball.mem_iff.mp htimes
  obtain ⟨rx, hrx, hxBall⟩ := Metric.nhds_basis_ball.mem_iff.mp hstates
  have hK : 0 ≤ (K : ℝ) := K.property
  have hKplus : 0 < (K : ℝ) + 1 := by positivity
  let δ : ℝ := min rt (min rx (min dt (ε / (2 * ((K : ℝ) + 1)))))
  have hfrac : 0 < ε / (2 * ((K : ℝ) + 1)) := by positivity
  have hδ : 0 < δ := by
    dsimp [δ]
    exact lt_min hrt (lt_min hrx (lt_min hdt hfrac))
  refine ⟨δ, hδ, ?_⟩
  intro y hy
  have hfirst : dist y.1 t₀ < δ := by
    rw [Prod.dist_eq] at hy
    exact lt_of_le_of_lt (le_max_left _ _) hy
  have hsecond : dist y.2 x₀ < δ := by
    rw [Prod.dist_eq] at hy
    exact lt_of_le_of_lt (le_max_right _ _) hy
  have hδrt : δ ≤ rt := by
    dsimp [δ]
    exact min_le_left _ _
  have hδrx : δ ≤ rx := by
    dsimp [δ]
    exact le_trans (min_le_right _ _) (min_le_left _ _)
  have hδdt : δ ≤ dt := by
    dsimp [δ]
    exact le_trans (min_le_right _ _)
      (le_trans (min_le_right _ _) (min_le_left _ _))
  have hδfrac : δ ≤ ε / (2 * ((K : ℝ) + 1)) := by
    dsimp [δ]
    exact le_trans (min_le_right _ _)
      (le_trans (min_le_right _ _) (min_le_right _ _))
  have hytime : y.1 ∈ times :=
    htBall (show y.1 ∈ Metric.ball t₀ rt from
      lt_of_lt_of_le hfirst hδrt)
  have hyspace : y.2 ∈ states :=
    hxBall (show y.2 ∈ Metric.ball x₀ rx from
      lt_of_lt_of_le hsecond hδrx)
  have hxspace : x₀ ∈ states :=
    hxBall (Metric.mem_ball_self hrx)
  have hspatial : dist (f y.1 y.2) (f y.1 x₀) ≤
      (K : ℝ) * dist y.2 x₀ :=
    (huniform y.1 hytime).dist_le_mul y.2 hyspace x₀ hxspace
  have htemporal : dist (f y.1 x₀) (f t₀ x₀) < ε / 2 :=
    htimeBound (lt_of_lt_of_le hfirst hδdt)
  have hspatialBudget : (K : ℝ) * dist y.2 x₀ ≤ ε / 2 := by
    have h1 : (K : ℝ) * dist y.2 x₀ ≤ (K : ℝ) * δ :=
      mul_le_mul_of_nonneg_left (le_of_lt hsecond) hK
    have h2 : (K : ℝ) * δ ≤ ((K : ℝ) + 1) * δ := by
      have hδnonneg : 0 ≤ δ := le_of_lt hδ
      nlinarith
    have h3 : ((K : ℝ) + 1) * δ ≤
        ((K : ℝ) + 1) * (ε / (2 * ((K : ℝ) + 1))) :=
      mul_le_mul_of_nonneg_left hδfrac (le_of_lt hKplus)
    have h4 : ((K : ℝ) + 1) * (ε / (2 * ((K : ℝ) + 1))) = ε / 2 := by
      field_simp [ne_of_gt hKplus]
      <;> ring
    calc
      (K : ℝ) * dist y.2 x₀ ≤ (K : ℝ) * δ := h1
      _ ≤ ((K : ℝ) + 1) * δ := h2
      _ ≤ ((K : ℝ) + 1) * (ε / (2 * ((K : ℝ) + 1))) := h3
      _ = ε / 2 := h4
  calc
    dist (f y.1 y.2) (f t₀ x₀) ≤
        dist (f y.1 y.2) (f y.1 x₀) + dist (f y.1 x₀) (f t₀ x₀) :=
      dist_triangle _ _ _
    _ ≤ (K : ℝ) * dist y.2 x₀ + dist (f y.1 x₀) (f t₀ x₀) :=
      add_le_add hspatial (le_refl _)
    _ < ε := by linarith

/-- R023: R020/R022's common Newtonian-and-tidal spatial bound,
together with pointwise temporal regularity of the tidal and NG histories,
yields joint time/phase continuity at any noncolliding reference state.

A local tidal envelope is required on the *particular* common position
neighborhood supplied by R022, over a time neighborhood of the epoch.
Neither that envelope nor the temporal hypotheses are inferred from
astronomical data. No continuity at collision or complete
`IsPicardLindelof` certificate follows. -/
theorem RelativeModel.exists_joint_phase_continuity_of_forces
    (p : RelativeModel) (x₀ : RelativePhase) (hsep : x₀.1 ≠ 0) :
    ∃ (positions : Set Vec3), positions ∈ 𝓝 x₀.1 ∧
      ∀ (t₀ : ℝ) (times : Set ℝ) (Kt : ℝ≥0),
        times ∈ 𝓝 t₀ →
        (∀ t ∈ times, LipschitzOnWith Kt (p.tidal t) positions) →
        ContinuousAt (fun t : ℝ => p.tidal t x₀.1) t₀ →
        ContinuousAt p.ngFirst t₀ →
        ContinuousAt p.ngSecond t₀ →
        ContinuousAt
          (fun tx : ℝ × RelativePhase => p.phaseRHS tx.1 tx.2)
          (t₀, x₀) := by
  obtain ⟨positions, Kg, hpositions, hspatial⟩ :=
    p.exists_time_uniform_local_phase_lipschitz x₀ hsep
  refine ⟨positions, hpositions, ?_⟩
  intro t₀ times Kt htimes htidal htimeT hfirst hsecond
  obtain ⟨states, hstates, huniform⟩ := hspatial times Kt htidal
  exact joint_continuousAt_of_uniform_lipschitz
    p.phaseRHS t₀ x₀ times states (1 + Kg + Kt) htimes hstates
    huniform
    (p.phaseRHS_continuousAt_time_of_forces t₀ x₀ hsep
      htimeT hfirst hsecond)

end AsteroidPairs
