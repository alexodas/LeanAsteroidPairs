module

public import AsteroidPairs.NewtonianSecondDerivative
import Mathlib.Tactic

public section

/-!
# M007: Enclosing-ball geometry of the Newtonian acceleration image

The first development step studies the entire Euclidean positional ball
away from the source, without imposing any planar displacement model.
The polynomial certificate and the Euclidean squared-distance expansion
are elementary; no trajectory or observational conclusion is implied.
-/

open scoped InnerProductSpace

namespace AsteroidPairs

/-- Scalar polynomial certificate for a positional ball of radius ε
around a nominal position of radius r. R is the perturbed source distance.
The inner-product variable t is the inner product of the perturbed and
nominal positions. -/
theorem newtonianAccelerationBall_polynomial_le
    (r ε R t : ℝ) (hε : 0 ≤ ε) (her : ε < r)
    (hlo : r - ε ≤ R) (hhi : R ≤ r + ε)
    (ht : R ^ 2 + (r ^ 2 - ε ^ 2) ≤ 2 * t) :
    r * (r ^ 2 - ε ^ 2) ^ 2 + r * R ^ 4 -
      2 * (r ^ 2 + ε ^ 2) * R * t ≤ 0 := by
  have hr : 0 < r := hε.trans_lt her
  have hR : 0 < R := (sub_pos.mpr her).trans_le hlo
  have hk : 0 < r ^ 2 - ε ^ 2 := by
    have h := mul_pos (sub_pos.mpr her) (show 0 < r + ε by linarith)
    nlinarith
  have hfactor :
      r * (r ^ 2 - ε ^ 2) ^ 2 + r * R ^ 4 -
        (r ^ 2 + ε ^ 2) * R * (R ^ 2 + (r ^ 2 - ε ^ 2)) =
      (r - ε - R) * (r + ε - R) *
        (r * R ^ 2 + (r ^ 2 - ε ^ 2) * R + r * (r ^ 2 - ε ^ 2)) := by
    ring
  have hprod : (r - ε - R) * (r + ε - R) ≤ 0 :=
    mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hlo) (sub_nonneg.mpr hhi)
  have hlast : 0 ≤ r * R ^ 2 + (r ^ 2 - ε ^ 2) * R +
      r * (r ^ 2 - ε ^ 2) := by positivity
  have hscaled := mul_le_mul_of_nonneg_left ht
    (show 0 ≤ (r ^ 2 + ε ^ 2) * R by positivity)
  have hbound := mul_nonpos_of_nonpos_of_nonneg hprod hlast
  rw [← hfactor] at hbound
  nlinarith only [hscaled, hbound]

/-- Candidate center of the enclosing acceleration ball, written as a
scalar multiple of the nominal position (not of a separately supplied
unit direction). -/
noncomputable def newtonianAccelerationBallCenter
    (μ ε : ℝ) (x : PhysicalVec3) : PhysicalVec3 :=
  (-(μ * (‖x‖ ^ 2 + ε ^ 2) /
    (‖x‖ * (‖x‖ ^ 2 - ε ^ 2) ^ 2))) • x

/-- Candidate radius of the enclosing acceleration ball. -/
noncomputable def newtonianAccelerationBallRadius
    (μ ε : ℝ) (x : PhysicalVec3) : ℝ :=
  2 * μ * ‖x‖ * ε / (‖x‖ ^ 2 - ε ^ 2) ^ 2

/-- The entire positional ball maps into the explicit acceleration ball.
Zero mass and zero positional uncertainty are permitted in this inclusion.
Minimality and the contact characterization are separate obligations. -/
theorem physicalNewtonianAcceleration_enclosingBall_le
    (μ ε : ℝ) (x y : PhysicalVec3)
    (hμ : 0 ≤ μ) (hε : 0 ≤ ε) (her : ε < ‖x‖)
    (hy : ‖y - x‖ ≤ ε) :
    ‖physicalNewtonianAcceleration μ y -
      newtonianAccelerationBallCenter μ ε x‖ ≤
      newtonianAccelerationBallRadius μ ε x := by
  let r : ℝ := ‖x‖
  let R : ℝ := ‖y‖
  let k : ℝ := r ^ 2 - ε ^ 2
  have hr : 0 < r := hε.trans_lt her
  have hlo : r - ε ≤ R := by
    have hh := (abs_le.mp (abs_norm_sub_norm_le y x)).1
    change -‖y - x‖ ≤ R - r at hh
    linarith
  have hhi : R ≤ r + ε := by
    have hh := (abs_le.mp (abs_norm_sub_norm_le y x)).2
    change R - r ≤ ‖y - x‖ at hh
    linarith
  have hR : 0 < R := (sub_pos.mpr her).trans_le hlo
  have hk : 0 < k := by
    dsimp only [k]
    have h := mul_pos (sub_pos.mpr (show ε < r from her))
      (show 0 < r + ε by linarith)
    nlinarith
  have hy2 : ‖y - x‖ ^ 2 ≤ ε ^ 2 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hy)
      (add_nonneg hε (norm_nonneg (y - x)))]
  rw [norm_sub_sq_real] at hy2
  have ht : R ^ 2 + (r ^ 2 - ε ^ 2) ≤ 2 * ⟪y, x⟫_ℝ := by
    change ‖y‖ ^ 2 + (‖x‖ ^ 2 - ε ^ 2) ≤ _
    linarith
  have hpoly := newtonianAccelerationBall_polynomial_le r ε R
    ⟪y, x⟫_ℝ hε her hlo hhi ht
  let a : ℝ := -μ / R ^ 3
  let b : ℝ := -(μ * (r ^ 2 + ε ^ 2) / (r * k ^ 2))
  let ρ : ℝ := 2 * μ * r * ε / k ^ 2
  have hρ : 0 ≤ ρ := by
    dsimp only [ρ]
    positivity
  have hsq : ‖a • y - b • x‖ ^ 2 =
      a ^ 2 * R ^ 2 + b ^ 2 * r ^ 2 - 2 * a * b * ⟪y, x⟫_ℝ := by
    rw [norm_sub_sq_real]
    simp only [norm_smul, Real.norm_eq_abs, mul_pow, sq_abs,
      real_inner_smul_left, real_inner_smul_right]
    dsimp only [r, R]
    ring
  have hscaled : r * k ^ 2 * R ^ 4 * (‖a • y - b • x‖ ^ 2 - ρ ^ 2) =
      μ ^ 2 * (r * k ^ 2 + r * R ^ 4 -
        2 * (r ^ 2 + ε ^ 2) * R * ⟪y, x⟫_ℝ) := by
    rw [hsq]
    dsimp only [a, b, ρ]
    field_simp [ne_of_gt hr, ne_of_gt hR, ne_of_gt hk] <;>
      dsimp only [k] <;> ring
  have hnonpos : r * k ^ 2 * R ^ 4 * (‖a • y - b • x‖ ^ 2 - ρ ^ 2) ≤ 0 := by
    rw [hscaled]
    exact mul_nonpos_of_nonneg_of_nonpos (sq_nonneg μ) hpoly
  have hpos : 0 < r * k ^ 2 * R ^ 4 := by positivity
  have hsqle : ‖a • y - b • x‖ ^ 2 - ρ ^ 2 ≤ 0 := by
    by_contra! hh
    exact (not_lt_of_ge hnonpos) (mul_pos hpos hh)
  have hn : ‖a • y - b • x‖ ≤ ρ := by
    by_contra! hh
    have hp := mul_pos (sub_pos.mpr hh)
      (show 0 < ‖a • y - b • x‖ + ρ by linarith)
    nlinarith only [hp, hsqle]
  rw [physicalNewtonianAcceleration_eq_smul]
  exact hn

end AsteroidPairs
