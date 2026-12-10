module

public import AsteroidPairs.NewtonianSecondDerivative
import Mathlib.Tactic
import Mathlib.Analysis.Calculus.MeanValue

public section

/-!
# Local radial-angular and cell-geometric bounds

The universal sharp bound remains unchanged. Additional local information
on radii and radial directions can provide smaller operator envelopes.
The squared reflection budget avoids requiring a numerical square root.
-/

open scoped InnerProductSpace Topology

namespace AsteroidPairs

/-- Preserve the local weighted reflection envelope instead of replacing
it by the universal clearance-only coefficient. -/
theorem physicalWeightedTidal_le_of_local_bounds
    (a b A K : ℝ) (n m w : PhysicalVec3)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hA : 0 ≤ A) (hK : 0 ≤ K)
    (hn : ‖n‖ = 1) (hm : ‖m‖ = 1) (hw : ‖w‖ = 1)
    (hrad : |a - b| ≤ A)
    (href : (a - b) ^ 2 + 4 * a * b * (1 - ⟪n, m⟫_ℝ ^ 2) ≤ K ^ 2) :
    ‖a • ((3 * ⟪n, w⟫_ℝ) • n - w) -
      b • ((3 * ⟪m, w⟫_ℝ) • m - w)‖ ≤ (3 / 2) * K + A / 2 := by
  let V : PhysicalVec3 :=
    a • ((2 * ⟪n, w⟫_ℝ) • n - w) -
      b • ((2 * ⟪m, w⟫_ℝ) • m - w)
  have hV : ‖V‖ ^ 2 ≤ K ^ 2 :=
    (physicalWeightedReflection_norm_sq_le a b n m w ha hb hn hm hw).trans href
  have hVK : ‖V‖ ≤ K := by
    by_contra! hgt
    have hpos : 0 < ‖V‖ - K := sub_pos.mpr hgt
    have hsum : 0 < ‖V‖ + K := by linarith
    have hprod := mul_pos hpos hsum
    nlinarith only [hprod, hV]
  rw [physicalWeightedTidal_sub_eq a b n m w]
  change ‖(3 / 2 : ℝ) • V + ((a - b) / 2) • w‖ ≤ _
  calc
    _ ≤ ‖(3 / 2 : ℝ) • V‖ + ‖((a - b) / 2) • w‖ := norm_add_le _ _
    _ = (3 / 2) * ‖V‖ + |a - b| / 2 := by
      rw [norm_smul, norm_smul, Real.norm_eq_abs, Real.norm_eq_abs, hw, mul_one,
        abs_div (a - b) (2 : ℝ)]
      norm_num
    _ ≤ (3 / 2) * K + A / 2 :=
      add_le_add (mul_le_mul_of_nonneg_left hVK (by norm_num))
        (div_le_div_of_nonneg_right hrad (by norm_num))

/-- The actual Newtonian tidal difference is controlled by supplied
local radial and squared angular-reflection budgets. -/
theorem physicalNewtonianAcceleration_fderiv_sub_opNorm_le_of_local_bounds
    (μ A K : ℝ) (x y : PhysicalVec3)
    (hμ : 0 ≤ μ) (hx : x ≠ 0) (hy : y ≠ 0)
    (hA : 0 ≤ A) (hK : 0 ≤ K)
    (hrad : |μ / ‖x‖ ^ 3 - μ / ‖y‖ ^ 3| ≤ A)
    (href : (μ / ‖x‖ ^ 3 - μ / ‖y‖ ^ 3) ^ 2 +
      4 * (μ / ‖x‖ ^ 3) * (μ / ‖y‖ ^ 3) *
        (1 - ⟪‖x‖⁻¹ • x, ‖y‖⁻¹ • y⟫_ℝ ^ 2) ≤ K ^ 2) :
    ‖fderiv ℝ (physicalNewtonianAcceleration μ) x -
      fderiv ℝ (physicalNewtonianAcceleration μ) y‖ ≤
      (3 / 2) * K + A / 2 := by
  have hn := physicalUnitDirection_norm x hx
  have hm := physicalUnitDirection_norm y hy
  apply ContinuousLinearMap.opNorm_le_of_unit_norm (by positivity)
  intro w hw
  rw [ContinuousLinearMap.sub_apply,
    physicalNewtonianAcceleration_fderiv_unitRadial μ x w hx,
    physicalNewtonianAcceleration_fderiv_unitRadial μ y w hy]
  exact physicalWeightedTidal_le_of_local_bounds
    (μ / ‖x‖ ^ 3) (μ / ‖y‖ ^ 3) A K
    (‖x‖⁻¹ • x) (‖y‖⁻¹ • y) w (by positivity) (by positivity)
    hA hK hn hm hw hrad href

/-- Integrate a uniform local tidal-difference operator bound along
the common-displacement paths, rather than along the two pair segments.
The paths must avoid the source; no new universal coefficient is claimed. -/
theorem physicalNewtonianAcceleration_commonDisplacement_le_of_path_opNorm
    (μ K : ℝ) (a q δ : PhysicalVec3) (hK : 0 ≤ K)
    (hclear : ∀ t ∈ Set.Icc (0 : ℝ) 1, a + t • δ ≠ 0)
    (hclearq : ∀ t ∈ Set.Icc (0 : ℝ) 1, a + q + t • δ ≠ 0)
    (hbound : ∀ t ∈ Set.Icc (0 : ℝ) 1,
      ‖fderiv ℝ (physicalNewtonianAcceleration μ) (a + q + t • δ) -
        fderiv ℝ (physicalNewtonianAcceleration μ) (a + t • δ)‖ ≤ K) :
    ‖(physicalNewtonianAcceleration μ (a + δ + q) -
        physicalNewtonianAcceleration μ (a + δ)) -
      (physicalNewtonianAcceleration μ (a + q) -
        physicalNewtonianAcceleration μ a)‖ ≤ K * ‖δ‖ := by
  let H : ℝ → PhysicalVec3 := fun t =>
    physicalNewtonianAcceleration μ (a + q + t • δ) -
      physicalNewtonianAcceleration μ (a + t • δ)
  let H' : ℝ → PhysicalVec3 := fun t =>
    (fderiv ℝ (physicalNewtonianAcceleration μ) (a + q + t • δ) -
      fderiv ℝ (physicalNewtonianAcceleration μ) (a + t • δ)) δ
  have hderiv : ∀ t ∈ Set.Icc (0 : ℝ) 1,
      HasDerivWithinAt H (H' t) (Set.Icc (0 : ℝ) 1) t := by
    intro t ht
    exact (physicalNewtonianAcceleration_shiftedSegment_hasDerivAt μ a δ q t
      (hclear t ht) (hclearq t ht)).hasDerivWithinAt
  have hb : ∀ t ∈ Set.Ico (0 : ℝ) 1, ‖H' t‖ ≤ K * ‖δ‖ := by
    intro t ht
    let B : PhysicalVec3 →L[ℝ] PhysicalVec3 :=
      fderiv ℝ (physicalNewtonianAcceleration μ) (a + q + t • δ) -
        fderiv ℝ (physicalNewtonianAcceleration μ) (a + t • δ)
    change ‖B δ‖ ≤ K * ‖δ‖
    calc
      _ ≤ ‖B‖ * ‖δ‖ := B.le_opNorm δ
      _ ≤ K * ‖δ‖ :=
        mul_le_mul_of_nonneg_right (hbound t ⟨ht.1, ht.2.le⟩) (norm_nonneg δ)
  have h := norm_image_sub_le_of_norm_deriv_le_segment_01' hderiv hb
  dsimp only [H] at h
  simp only [one_smul, zero_smul, add_zero] at h
  have heq : a + q + δ = a + δ + q := by abel
  rw [heq] at h
  exact h

/-- Weighted variance for three vertices relative to a common center.
This is the geometric part of triangular interpolation; it does not
assume the center lies in the triangle. R2 is a squared-radius budget. -/
theorem physicalTriangle_weighted_sq_le_of_radius
    (x y z : PhysicalVec3) (s t u R2 : ℝ)
    (hs : 0 ≤ s) (ht : 0 ≤ t) (hu : 0 ≤ u) (hsum : s + t + u = 1)
    (hx : ‖x‖ ^ 2 ≤ R2) (hy : ‖y‖ ^ 2 ≤ R2) (hz : ‖z‖ ^ 2 ≤ R2) :
    let p : PhysicalVec3 := s • x + t • y + u • z
    s * ‖x - p‖ ^ 2 + t * ‖y - p‖ ^ 2 + u * ‖z - p‖ ^ 2 ≤ R2 := by
  let p : PhysicalVec3 := s • x + t • y + u • z
  change s * ‖x - p‖ ^ 2 + t * ‖y - p‖ ^ 2 + u * ‖z - p‖ ^ 2 ≤ R2
  have hmean : s * ⟪x, p⟫_ℝ + t * ⟪y, p⟫_ℝ + u * ⟪z, p⟫_ℝ = ‖p‖ ^ 2 := by
    calc
      _ = ⟪s • x + t • y + u • z, p⟫_ℝ := by
        simp only [inner_add_left, real_inner_smul_left]
      _ = ‖p‖ ^ 2 := real_inner_self_eq_norm_sq p
  have hsumP : s * ‖p‖ ^ 2 + t * ‖p‖ ^ 2 + u * ‖p‖ ^ 2 = ‖p‖ ^ 2 := by
    calc
      _ = (s + t + u) * ‖p‖ ^ 2 := by ring
      _ = _ := by rw [hsum, one_mul]
  have hid :
      s * ‖x - p‖ ^ 2 + t * ‖y - p‖ ^ 2 + u * ‖z - p‖ ^ 2 =
        s * ‖x‖ ^ 2 + t * ‖y‖ ^ 2 + u * ‖z‖ ^ 2 - ‖p‖ ^ 2 := by
    rw [norm_sub_sq_real x p, norm_sub_sq_real y p, norm_sub_sq_real z p]
    nlinarith only [hmean, hsumP]
  calc
    _ = s * ‖x‖ ^ 2 + t * ‖y‖ ^ 2 + u * ‖z‖ ^ 2 - ‖p‖ ^ 2 := hid
    _ ≤ s * R2 + t * R2 + u * R2 := by
      have h := add_le_add
        (add_le_add (mul_le_mul_of_nonneg_left hx hs) (mul_le_mul_of_nonneg_left hy ht))
        (mul_le_mul_of_nonneg_left hz hu)
      linarith [sq_nonneg ‖p‖]
    _ = (s + t + u) * R2 := by ring
    _ = R2 := by rw [hsum, one_mul]

end AsteroidPairs
