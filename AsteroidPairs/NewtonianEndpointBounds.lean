module

public import AsteroidPairs.NewtonianSecondDerivative
import Mathlib.Tactic

public section

/-!
# Euclidean Newtonian force bounds for the conditional M002 bridge

The field estimate uses endpoint clearance only. It is not a
Cartesian maximum-norm bound, and the common-displacement theorem
still requires its original two safe pair segments.
-/

namespace AsteroidPairs

/-- Scalar inverse-square bound at ordered positive radii. -/
theorem newtonianInverseSquare_sub_le_of_le
    (μ d R S : ℝ) (hμ : 0 ≤ μ) (hd : 0 < d)
    (hR : d ≤ R) (hRS : R ≤ S) :
    μ / R ^ 2 - μ / S ^ 2 ≤ (2 * μ / d ^ 3) * (S - R) := by
  have hRp : 0 < R := lt_of_lt_of_le hd hR
  have hSp : 0 < S := lt_of_lt_of_le hRp hRS
  have hS : d ≤ S := hR.trans hRS
  have hfactor : μ / R ^ 2 - μ / S ^ 2 =
      (S - R) * (μ / (R ^ 2 * S) + μ / (R * S ^ 2)) := by
    field_simp [ne_of_gt hRp, ne_of_gt hSp] <;> ring
  have h1 : d ^ 3 ≤ R ^ 2 * S := by
    calc
      d ^ 3 = d ^ 2 * d := by ring
      _ ≤ R ^ 2 * S := by gcongr
  have h2 : d ^ 3 ≤ R * S ^ 2 := by
    calc
      d ^ 3 = d * d ^ 2 := by ring
      _ ≤ R * S ^ 2 := by gcongr
  have hsum : μ / (R ^ 2 * S) + μ / (R * S ^ 2) ≤ 2 * μ / d ^ 3 := by
    have ha := div_le_div_of_nonneg_left hμ (by positivity : 0 < d ^ 3) h1
    have hb := div_le_div_of_nonneg_left hμ (by positivity : 0 < d ^ 3) h2
    rw [mul_div_assoc]
    linarith
  rw [hfactor, mul_comm (2 * μ / d ^ 3) (S - R)]
  exact mul_le_mul_of_nonneg_left hsum (sub_nonneg.mpr hRS)

/-- Scalar inverse-square bound without a radius ordering. -/
theorem newtonianInverseSquare_abs_sub_le
    (μ d R S : ℝ) (hμ : 0 ≤ μ) (hd : 0 < d)
    (hR : d ≤ R) (hS : d ≤ S) :
    |μ / R ^ 2 - μ / S ^ 2| ≤ (2 * μ / d ^ 3) * |R - S| := by
  have hRp : 0 < R := lt_of_lt_of_le hd hR
  have hSp : 0 < S := lt_of_lt_of_le hd hS
  rcases le_total R S with hRS | hSR
  · have hc : μ / S ^ 2 ≤ μ / R ^ 2 :=
      div_le_div_of_nonneg_left hμ (by positivity) (by gcongr)
    rw [abs_of_nonneg (sub_nonneg.mpr hc), abs_sub_comm R S,
      abs_of_nonneg (sub_nonneg.mpr hRS)]
    exact newtonianInverseSquare_sub_le_of_le μ d R S hμ hd hR hRS
  · have hc : μ / R ^ 2 ≤ μ / S ^ 2 :=
      div_le_div_of_nonneg_left hμ (by positivity) (by gcongr)
    rw [abs_sub_comm (μ / R ^ 2) (μ / S ^ 2),
      abs_of_nonneg (sub_nonneg.mpr hc), abs_of_nonneg (sub_nonneg.mpr hSR)]
    exact newtonianInverseSquare_sub_le_of_le μ d S R hμ hd hS hSR

/-- Weight bound for the angular term of the exact field difference. -/
theorem newtonianInverseSquare_le_radius_mul
    (μ d R : ℝ) (hμ : 0 ≤ μ) (hd : 0 < d) (hR : d ≤ R) :
    μ / R ^ 2 ≤ (μ / d ^ 3) * R := by
  have hRp : 0 < R := lt_of_lt_of_le hd hR
  have hp : d ^ 3 ≤ R ^ 3 := by gcongr
  calc
    μ / R ^ 2 = (μ / R ^ 3) * R := by
      field_simp [ne_of_gt hRp] <;> ring
    _ ≤ (μ / d ^ 3) * R :=
      mul_le_mul_of_nonneg_right
        (div_le_div_of_nonneg_left hμ (by positivity) hp) hRp.le

/-- Euclidean force Lipschitz bound at any two safe endpoints.
The intervening segment is not required to avoid the source. -/
theorem physicalNewtonianAcceleration_endpoint_le
    (μ d : ℝ) (x y : PhysicalVec3) (hμ : 0 ≤ μ) (hd : 0 < d)
    (hx : d ≤ ‖x‖) (hy : d ≤ ‖y‖) :
    ‖physicalNewtonianAcceleration μ x -
      physicalNewtonianAcceleration μ y‖ ≤ (2 * μ / d ^ 3) * ‖x - y‖ := by
  have hx0 : x ≠ 0 := norm_ne_zero_iff.mp (ne_of_gt (lt_of_lt_of_le hd hx))
  have hy0 : y ≠ 0 := norm_ne_zero_iff.mp (ne_of_gt (lt_of_lt_of_le hd hy))
  let R : ℝ := ‖x‖
  let S : ℝ := ‖y‖
  let n : PhysicalVec3 := ‖x‖⁻¹ • x
  let m : PhysicalVec3 := ‖y‖⁻¹ • y
  let a : ℝ := μ / R ^ 2
  let b : ℝ := μ / S ^ 2
  let k : ℝ := μ / d ^ 3
  have hn : ‖n‖ = 1 := physicalUnitDirection_norm x hx0
  have hm : ‖m‖ = 1 := physicalUnitDirection_norm y hy0
  have hRp : 0 < R := lt_of_lt_of_le hd hx
  have hSp : 0 < S := lt_of_lt_of_le hd hy
  have hxn : R • n = x := by
    dsimp only [R, n]
    rw [smul_smul, mul_inv_cancel₀ (norm_ne_zero_iff.mpr hx0), one_smul]
  have hym : S • m = y := by
    dsimp only [S, m]
    rw [smul_smul, mul_inv_cancel₀ (norm_ne_zero_iff.mpr hy0), one_smul]
  have hgx : physicalNewtonianAcceleration μ x = (-a) • n := by
    calc
      physicalNewtonianAcceleration μ x =
          physicalNewtonianAcceleration μ (R • n) := by rw [hxn]
      _ = (-a) • n := physicalNewtonianAcceleration_radial μ R n hRp hn
  have hgy : physicalNewtonianAcceleration μ y = (-b) • m := by
    calc
      physicalNewtonianAcceleration μ y =
          physicalNewtonianAcceleration μ (S • m) := by rw [hym]
      _ = (-b) • m := physicalNewtonianAcceleration_radial μ S m hSp hm
  have ha : 0 ≤ a := by dsimp only [a]; positivity
  have hb : 0 ≤ b := by dsimp only [b]; positivity
  have hk : 0 ≤ k := by dsimp only [k]; positivity
  have hab : |a - b| ≤ (2 * k) * |R - S| := by
    dsimp only [a, b, k]
    rw [← mul_div_assoc]
    exact newtonianInverseSquare_abs_sub_le μ d R S hμ hd hx hy
  have hrad : (a - b) ^ 2 ≤ (2 * k) ^ 2 * (R - S) ^ 2 := by
    have hsum : 0 ≤ (2 * k) * |R - S| + |a - b| := by positivity
    have hprod := mul_nonneg (sub_nonneg.mpr hab) hsum
    have hs : |a - b| ^ 2 ≤ ((2 * k) * |R - S|) ^ 2 := by
      nlinarith only [hprod]
    simpa only [mul_pow, sq_abs] using hs
  have haR : a ≤ k * R := newtonianInverseSquare_le_radius_mul μ d R hμ hd hx
  have hbS : b ≤ k * S := newtonianInverseSquare_le_radius_mul μ d S hμ hd hy
  have hweights : a * b ≤ k ^ 2 * (R * S) := by
    calc
      a * b ≤ (k * R) * (k * S) := mul_le_mul haR hbS hb (by positivity)
      _ = k ^ 2 * (R * S) := by ring
  have hk2 : k ^ 2 ≤ (2 * k) ^ 2 := by nlinarith [sq_nonneg k]
  have hangle : a * b * ‖n - m‖ ^ 2 ≤
      (2 * k) ^ 2 * (R * S * ‖n - m‖ ^ 2) := by
    calc
      _ ≤ (k ^ 2 * (R * S)) * ‖n - m‖ ^ 2 :=
        mul_le_mul_of_nonneg_right hweights (sq_nonneg _)
      _ = k ^ 2 * (R * S * ‖n - m‖ ^ 2) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_right hk2 (by positivity)
  have hdist : ‖x - y‖ ^ 2 = (R - S) ^ 2 + R * S * ‖n - m‖ ^ 2 := by
    have h := physicalRadialDistance_sq R S n m hn hm
    rw [hxn, hym] at h
    exact h
  let V := physicalNewtonianAcceleration μ x - physicalNewtonianAcceleration μ y
  have hforce : ‖V‖ ^ 2 = (a - b) ^ 2 + a * b * ‖n - m‖ ^ 2 := by
    dsimp only [V]
    rw [hgx, hgy, physicalRadialDistance_sq (-a) (-b) n m hn hm]
    <;> ring
  have hV : ‖V‖ ^ 2 ≤ ((2 * k) * ‖x - y‖) ^ 2 := by
    calc
      ‖V‖ ^ 2 = (a - b) ^ 2 + a * b * ‖n - m‖ ^ 2 := hforce
      _ ≤ (2 * k) ^ 2 * (R - S) ^ 2 +
          (2 * k) ^ 2 * (R * S * ‖n - m‖ ^ 2) := add_le_add hrad hangle
      _ = (2 * k) ^ 2 * ((R - S) ^ 2 + R * S * ‖n - m‖ ^ 2) := by ring
      _ = ((2 * k) * ‖x - y‖) ^ 2 := by
        rw [← hdist]
        ring
  have hnon : 0 ≤ (2 * k) * ‖x - y‖ := by positivity
  have hbound : ‖V‖ ≤ (2 * k) * ‖x - y‖ := by
    by_contra! hgt
    have hpos : 0 < ‖V‖ - (2 * k) * ‖x - y‖ := sub_pos.mpr hgt
    have hsum : 0 < ‖V‖ + (2 * k) * ‖x - y‖ := by linarith
    have hprod := mul_pos hpos hsum
    nlinarith only [hprod, hV]
  change ‖V‖ ≤ (2 * μ / d ^ 3) * ‖x - y‖
  rw [mul_div_assoc]
  exact hbound

end AsteroidPairs
