module

public import AsteroidPairs.JointRegularity

public section

/-!
# M001: local boundedness on a collision-free time/phase cylinder

R023 establishes joint continuity of the time-dependent phase field at a
noncolliding reference pair, conditional on a spatial tidal Lipschitz
envelope and time continuity of the tide and the two NG histories.
R024 derives a finite local norm bound on a positive-radius cylinder
which avoids collision. R025 combines this type of bound
with time-uniform spatial Lipschitzness on a single radius. The
radius and force bound are not calibrated. R026 provides a conditional full Picard--Lindelof bridge under stronger
temporal regularity; R028 separately proves conditional local uniqueness
of classical physical solutions. No physical calibration is established.
-/

open scoped NNReal Topology

namespace AsteroidPairs

/-- R024: under R023's same conditional force assumptions, there is
a common positive radius for a time/phase cylinder about a noncolliding
reference pair, on which the actual phase RHS has norm at most its
reference norm plus one. Every point in this cylinder is noncolliding.
This is local, not a validated physical uncertainty envelope. -/
theorem RelativeModel.exists_local_phase_rhs_norm_bound_of_forces
    (p : RelativeModel) (x₀ : RelativePhase) (hsep : x₀.1 ≠ 0) :
    ∃ (positions : Set Vec3), positions ∈ 𝓝 x₀.1 ∧
      ∀ (t₀ : ℝ) (times : Set ℝ) (Kt : ℝ≥0),
        times ∈ 𝓝 t₀ →
        (∀ t ∈ times, LipschitzOnWith Kt (p.tidal t) positions) →
        ContinuousAt (fun t : ℝ => p.tidal t x₀.1) t₀ →
        ContinuousAt p.ngFirst t₀ →
        ContinuousAt p.ngSecond t₀ →
        ∃ δ : ℝ, 0 < δ ∧
          ∀ (t : ℝ) (x : RelativePhase),
            dist t t₀ < δ →
            dist x x₀ < δ →
            x.1 ≠ 0 ∧
              ‖p.phaseRHS t x‖ ≤ ‖p.phaseRHS t₀ x₀‖ + 1 := by
  obtain ⟨positions, hpositions, hjoint⟩ :=
    p.exists_joint_phase_continuity_of_forces x₀ hsep
  refine ⟨positions, hpositions, ?_⟩
  intro t₀ times Kt htimes htidal htimeT hfirst hsecond
  have hcontinuous : ContinuousAt
      (fun tx : ℝ × RelativePhase => p.phaseRHS tx.1 tx.2)
      (t₀, x₀) :=
    hjoint t₀ times Kt htimes htidal htimeT hfirst hsecond
  obtain ⟨r, hr, hbound⟩ :=
    (Metric.continuousAt_iff.mp hcontinuous) 1 (by norm_num)
  have hnoncollision : {x : RelativePhase | x.1 ≠ 0} ∈ 𝓝 x₀ :=
    (continuousAt_fst : ContinuousAt
      (fun x : RelativePhase => x.1) x₀).eventually_ne hsep
  obtain ⟨s, hs, hball⟩ :=
    Metric.nhds_basis_ball.mem_iff.mp hnoncollision
  let δ : ℝ := min r s
  have hδ : 0 < δ := by
    dsimp [δ]
    exact lt_min hr hs
  refine ⟨δ, hδ, ?_⟩
  intro t x ht hx
  have hδr : δ ≤ r := by
    dsimp [δ]
    exact min_le_left _ _
  have hδs : δ ≤ s := by
    dsimp [δ]
    exact min_le_right _ _
  have hxne : x.1 ≠ 0 :=
    hball (show x ∈ Metric.ball x₀ s from
      lt_of_lt_of_le hx hδs)
  have hpair : dist (t, x) (t₀, x₀) < r := by
    rw [Prod.dist_eq]
    exact lt_of_lt_of_le (max_lt_iff.mpr ⟨ht, hx⟩) hδr
  have hclose : dist (p.phaseRHS t x) (p.phaseRHS t₀ x₀) < 1 :=
    hbound hpair
  refine ⟨hxne, ?_⟩
  calc
    ‖p.phaseRHS t x‖ = dist (p.phaseRHS t x) 0 :=
      (dist_zero_right _).symm
    _ ≤ dist (p.phaseRHS t x) (p.phaseRHS t₀ x₀) +
        dist (p.phaseRHS t₀ x₀) 0 := dist_triangle _ _ _
    _ ≤ ‖p.phaseRHS t₀ x₀‖ + 1 := by
      rw [dist_zero_right]
      linarith

end AsteroidPairs
