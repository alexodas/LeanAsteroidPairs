module

public import AsteroidPairs.LocalCylinder
public import Mathlib.Analysis.ODE.ExistUnique

public section

/-!
# M001: a conditional full Picard--Lindelöf certificate

R025 provides a common collision-free time/phase cylinder with a uniform
spatial Lipschitz constant and a finite phase-field norm bound, assuming
one common spatial tidal Lipschitz envelope and time continuity of the
reference-position tidal and both time-only NG forces.

R026 strengthens the temporal assumptions: the tidal force is continuous
in time at *every* position, and both NG histories are globally
continuous in time. It then shrinks R025's open cylinder to a symmetric
closed time interval and a closed phase ball, chooses a bound and a
positive time radius, and verifies the four fields of Mathlib's
`IsPicardLindelof` structure for the *actual modeled* phase field.

These global-in-time hypotheses are mathematical sufficient conditions,
not statements about observed perturbations; the uniform spatial tide
envelope is still explicitly assumed. No observational calibration,
common interval across uncertain models or global continuation is claimed.
R028 separately proves local uniqueness of classical physical solution
germs under the spatial tidal bound (Lean run #70). The artificial
value assigned at collision is not used inside the resulting phase
ball. R027 applies this certificate to R018 to construct a local
physical ODE trajectory without an externally supplied Picard--Lindelöf
hypothesis.
-/

open Set Metric
open scoped NNReal Topology

namespace AsteroidPairs

/-- R026: conditional construction of *all four* Mathlib
Picard--Lindelöf conditions on a symmetric local time interval and a
positive-radius closed phase-space ball about a noncolliding state.

The temporal assumptions are deliberately stronger than R025's
reference-state continuity: for every spatial position, the tidal
history is continuous as a function of time, and the two NG histories
are continuous. The common spatial tidal Lipschitz envelope over the
given time neighborhood remains an unverified physical hypothesis.

The field-norm bound is the noncomputable, uncalibrated reference norm
plus one. The time radius is chosen small enough for the final
`L * max ... ≤ a` requirement with initial deviation `r = 0`.
No numerical asteroid-pair certificate follows. -/
theorem RelativeModel.exists_local_picard_lindelof_of_forces
    (p : RelativeModel) (x₀ : RelativePhase) (hsep : x₀.1 ≠ 0) :
    ∃ (positions : Set Vec3) (Kg : ℝ≥0),
      positions ∈ 𝓝 x₀.1 ∧
      ∀ (t₀ : ℝ) (times : Set ℝ) (Kt : ℝ≥0),
        times ∈ 𝓝 t₀ →
        (∀ t ∈ times, LipschitzOnWith Kt (p.tidal t) positions) →
        (∀ q : Vec3, Continuous (fun t : ℝ => p.tidal t q)) →
        Continuous p.ngFirst →
        Continuous p.ngSecond →
        ∃ (ε : ℝ) (hε : 0 < ε) (a L : ℝ≥0),
          (0 : ℝ) < (a : ℝ) ∧
          IsPicardLindelof p.phaseRHS
            (⟨t₀, by simp [le_of_lt hε]⟩ :
              Set.Icc (t₀ - ε) (t₀ + ε))
            x₀ a 0 L (1 + Kg + Kt) := by
  obtain ⟨positions, Kg, hpositions, hcylinder⟩ :=
    p.exists_common_local_phase_cylinder_of_forces x₀ hsep
  refine ⟨positions, Kg, hpositions, ?_⟩
  intro t₀ times Kt htimes htidal htemporal hngFirst hngSecond
  obtain ⟨δ, hδ, hnorm, hlip⟩ :=
    hcylinder t₀ times Kt htimes htidal
      (htemporal x₀.1).continuousAt
      hngFirst.continuousAt hngSecond.continuousAt
  obtain ⟨rt, hrt, htBall⟩ :=
    Metric.nhds_basis_ball.mem_iff.mp htimes
  let a : ℝ≥0 := ⟨δ / 2, by positivity⟩
  let L : ℝ≥0 := ⟨‖p.phaseRHS t₀ x₀‖ + 1, by positivity⟩
  have haPos : (0 : ℝ) < (a : ℝ) := by
    change (0 : ℝ) < δ / 2
    positivity
  have haδ : (a : ℝ) < δ := by
    change δ / 2 < δ
    linarith
  have hLnonneg : (0 : ℝ) ≤ (L : ℝ) := L.property
  have hLplus : (0 : ℝ) < (L : ℝ) + 1 := by positivity
  let ε : ℝ :=
    min (δ / 2) (min (rt / 2) (δ / (4 * ((L : ℝ) + 1))))
  have hε : 0 < ε := by
    dsimp [ε]
    exact lt_min (by positivity)
      (lt_min (by positivity) (by positivity))
  have hεd : ε ≤ δ / 2 := by
    dsimp [ε]
    exact min_le_left _ _
  have hεt : ε ≤ rt / 2 := by
    dsimp [ε]
    exact le_trans (min_le_right _ _) (min_le_left _ _)
  have hεq : ε ≤ δ / (4 * ((L : ℝ) + 1)) := by
    dsimp [ε]
    exact le_trans (min_le_right _ _) (min_le_right _ _)
  have hεltδ : ε < δ := by linarith
  have hεltRt : ε < rt := by linarith
  have htDist :
      ∀ t ∈ Set.Icc (t₀ - ε) (t₀ + ε), dist t t₀ ≤ ε := by
    intro t ht
    rw [Real.dist_eq]
    apply abs_le.mpr
    constructor
    · linarith [ht.1]
    · linarith [ht.2]
  have htδ :
      ∀ t ∈ Set.Icc (t₀ - ε) (t₀ + ε), dist t t₀ < δ := by
    intro t ht
    exact lt_of_le_of_lt (htDist t ht) hεltδ
  have htTimes :
      ∀ t ∈ Set.Icc (t₀ - ε) (t₀ + ε), t ∈ times := by
    intro t ht
    apply htBall
    exact lt_of_le_of_lt (htDist t ht) hεltRt
  have hxδ :
      ∀ x ∈ Metric.closedBall x₀ a, dist x x₀ < δ := by
    intro x hx
    exact lt_of_le_of_lt (Metric.mem_closedBall.mp hx) haδ
  refine ⟨ε, hε, a, L, haPos, ?_⟩
  refine {
    lipschitzOnWith := ?_,
    continuousOn := ?_,
    norm_le := ?_,
    mul_max_le := ?_
  }
  · intro t ht
    exact (hlip t (htTimes t ht)).mono (fun x hx =>
      Metric.mem_ball.mpr (hxδ x hx))
  · intro x hx
    have hxne : x.1 ≠ 0 :=
      (hnorm t₀ x (by simpa only [dist_self] using hδ) (hxδ x hx)).1
    have hcont : Continuous (fun t : ℝ => p.phaseRHS t x) := by
      apply continuous_iff_continuousAt.mpr
      intro t
      exact p.phaseRHS_continuousAt_time_of_forces
        t x hxne (htemporal x.1).continuousAt
        hngFirst.continuousAt hngSecond.continuousAt
    exact hcont.continuousOn
  · intro t ht x hx
    change ‖p.phaseRHS t x‖ ≤ ‖p.phaseRHS t₀ x₀‖ + 1
    exact (hnorm t x (htδ t ht) (hxδ x hx)).2
  · change (L : ℝ) *
        max ((t₀ + ε) - t₀) (t₀ - (t₀ - ε)) ≤
          (a : ℝ) - (0 : ℝ)
    simp only [add_sub_cancel_left, sub_sub_cancel, max_self, sub_zero]
    have hLcomp : (L : ℝ) ≤ (L : ℝ) + 1 := by linarith
    have hcancel :
        ((L : ℝ) + 1) * (δ / (4 * ((L : ℝ) + 1))) = δ / 4 := by
      field_simp [ne_of_gt hLplus]
      <;> ring
    calc
      (L : ℝ) * ε ≤ ((L : ℝ) + 1) * ε :=
        mul_le_mul_of_nonneg_right hLcomp (le_of_lt hε)
      _ ≤ ((L : ℝ) + 1) *
          (δ / (4 * ((L : ℝ) + 1))) :=
        mul_le_mul_of_nonneg_left hεq (le_of_lt hLplus)
      _ = δ / 4 := hcancel
      _ ≤ (a : ℝ) := by
        change δ / 4 ≤ δ / 2
        linarith

end AsteroidPairs
