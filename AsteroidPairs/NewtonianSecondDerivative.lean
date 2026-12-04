module

public import AsteroidPairs.NewtonianRegularity
import Mathlib.Tactic

public section

/-!
# Euclidean second-derivative geometry of Newtonian gravity

Preparatory results for the designated sharp differential stability target.
The actual field is twice continuously differentiable away from its
singularity. The normalized diagonal tensor expression has an exact
squared-norm identity, an upper bound of 2 on unit directions, and a
radial equality witness. The factor 3 in the anticipated second derivative
would give 6 after the bilinear and differentiation bridges are proved.

This module does not yet identify the candidate tensor with the second
Fréchet derivative, establish its full operator norm, or prove global
tidal-tensor or differential-force stability.
-/

open scoped RealInnerProductSpace

namespace AsteroidPairs

/-- The actual physical Newtonian field is C² at each nonsingular point. -/
theorem physicalNewtonianAcceleration_contDiffAt_two
    (μ : ℝ) (q : PhysicalVec3) (hq : q ≠ 0) :
    ContDiffAt ℝ 2 (physicalNewtonianAcceleration μ) q := by
  have hnorm : ContDiffAt ℝ 2 (fun x : PhysicalVec3 => ‖x‖) q :=
    contDiffAt_norm ℝ hq
  have hpow : ContDiffAt ℝ 2
      (fun x : PhysicalVec3 => ‖x‖ ^ 3) q := hnorm.pow 3
  have hn : ‖q‖ ^ 3 ≠ 0 := pow_ne_zero _ (norm_ne_zero_iff.mpr hq)
  have hscalar : ContDiffAt ℝ 2
      (fun x : PhysicalVec3 => -(μ) / ‖x‖ ^ 3) q :=
    contDiffAt_const.div hpow hn
  have hid : ContDiffAt ℝ 2 (fun x : PhysicalVec3 => x) q := contDiffAt_id
  have heq : physicalNewtonianAcceleration μ =
      (fun x : PhysicalVec3 => (-(μ) / ‖x‖ ^ 3) • x) := by
    funext x
    exact physicalNewtonianAcceleration_eq_smul μ x
  rw [heq]
  exact hscalar.fun_smul hid

/-- Exact squared norm of the normalized diagonal candidate, with
unit radial direction n, unit input direction u and cosine a.
This is an algebraic Euclidean identity, not yet a derivative formula. -/
theorem newtonianSecondDiagonal_norm_sq
    (n u : PhysicalVec3) (a : ℝ)
    (hn : ‖n‖ = 1) (hu : ‖u‖ = 1) (ha : ⟪n, u⟫_ℝ = a) :
    ‖(2 * a) • u + (1 - 5 * a ^ 2) • n‖ ^ 2 =
      1 - 2 * a ^ 2 + 5 * a ^ 4 := by
  rw [norm_add_sq_real]
  simp only [norm_smul, hu, hn, mul_one, Real.norm_eq_abs, sq_abs,
    real_inner_smul_left, real_inner_smul_right, real_inner_comm n u, ha]
  ring

/-- Sharp upper bound on the normalized diagonal candidate in physical
Euclidean norm. The bound is uniform over all unit input directions. -/
theorem newtonianSecondDiagonal_norm_le_two
    (n u : PhysicalVec3) (a : ℝ)
    (hn : ‖n‖ = 1) (hu : ‖u‖ = 1) (ha : ⟪n, u⟫_ℝ = a) :
    ‖(2 * a) • u + (1 - 5 * a ^ 2) • n‖ ≤ 2 := by
  have habs : |a| ≤ 1 := by
    simpa only [ha, hn, hu, mul_one] using abs_real_inner_le_norm n u
  have haBounds := abs_le.mp habs
  have hprod : 0 ≤ (1 - a) * (1 + a) :=
    mul_nonneg (by linarith [haBounds.2]) (by linarith [haBounds.1])
  have ha2 : a ^ 2 ≤ 1 := by nlinarith [hprod]
  have hquart : 0 ≤ a ^ 2 * (1 - a ^ 2) :=
    mul_nonneg (sq_nonneg a) (sub_nonneg.mpr ha2)
  have hpoly : 1 - 2 * a ^ 2 + 5 * a ^ 4 ≤ 4 := by
    nlinarith [hquart, ha2]
  have hs : ‖(2 * a) • u + (1 - 5 * a ^ 2) • n‖ ^ 2 ≤ 4 :=
    (newtonianSecondDiagonal_norm_sq n u a hn hu ha).le.trans hpoly
  by_contra! h
  have hp : 0 < (‖(2 * a) • u + (1 - 5 * a ^ 2) • n‖ - 2) *
      (‖(2 * a) • u + (1 - 5 * a ^ 2) • n‖ + 2) :=
    mul_pos (sub_pos.mpr h) (by positivity)
  nlinarith [hp, hs]

/-- The radial input attains the diagonal upper bound exactly. -/
theorem newtonianSecondDiagonal_norm_radial
    (n : PhysicalVec3) (hn : ‖n‖ = 1) :
    ‖(2 : ℝ) • n + (1 - 5 : ℝ) • n‖ = 2 := by
  rw [← add_smul]
  norm_num [norm_smul, hn]

end AsteroidPairs
