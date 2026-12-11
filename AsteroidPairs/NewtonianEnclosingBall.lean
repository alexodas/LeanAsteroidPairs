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
theorem newtonianAccelerationBall_polynomial_bounds
    (r ε R t : ℝ) (hε : 0 ≤ ε) (her : ε < r)
    (hlo : r - ε ≤ R) (hhi : R ≤ r + ε)
    (ht : R ^ 2 + (r ^ 2 - ε ^ 2) ≤ 2 * t) :
    (r * (r ^ 2 - ε ^ 2) ^ 2 + r * R ^ 4 -
      2 * (r ^ 2 + ε ^ 2) * R * t ≤ 0) ∧
    (r - ε < R → R < r + ε →
      r * (r ^ 2 - ε ^ 2) ^ 2 + r * R ^ 4 -
        2 * (r ^ 2 + ε ^ 2) * R * t < 0) := by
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
  refine ⟨?_, ?_⟩
  · nlinarith only [hscaled, hbound]
  · intro hlo' hhi'
    have hprod' : (r - ε - R) * (r + ε - R) < 0 :=
      mul_neg_of_neg_of_pos (sub_neg.mpr hlo') (sub_pos.mpr hhi')
    have hlast' : 0 < r * R ^ 2 + (r ^ 2 - ε ^ 2) * R +
        r * (r ^ 2 - ε ^ 2) := by positivity
    have hbound' := mul_neg_of_neg_of_pos hprod' hlast'
    rw [← hfactor] at hbound'
    nlinarith only [hscaled, hbound']

/-- Non-strict scalar certificate, including the radial endpoints. -/
theorem newtonianAccelerationBall_polynomial_le
    (r ε R t : ℝ) (hε : 0 ≤ ε) (her : ε < r)
    (hlo : r - ε ≤ R) (hhi : R ≤ r + ε)
    (ht : R ^ 2 + (r ^ 2 - ε ^ 2) ≤ 2 * t) :
    r * (r ^ 2 - ε ^ 2) ^ 2 + r * R ^ 4 -
      2 * (r ^ 2 + ε ^ 2) * R * t ≤ 0 := by
  exact (newtonianAccelerationBall_polynomial_bounds r ε R t hε her hlo hhi ht).1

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
  (Nat.cast (2 : ℕ) : ℝ) * μ * ‖x‖ * ε / (‖x‖ ^ 2 - ε ^ 2) ^ 2

/-- The entire positional ball maps into the explicit acceleration ball.
Zero mass and zero positional uncertainty are permitted in this inclusion.
Minimality and the contact characterization are separate obligations. -/
theorem physicalNewtonianAcceleration_enclosingBall_bounds
    (μ ε : ℝ) (x y : PhysicalVec3)
    (hμ : 0 ≤ μ) (hε : 0 ≤ ε) (her : ε < ‖x‖)
    (hy : ‖y - x‖ ≤ ε) :
    (‖physicalNewtonianAcceleration μ y -
      newtonianAccelerationBallCenter μ ε x‖ ≤
      newtonianAccelerationBallRadius μ ε x) ∧
    (0 < μ → ‖x‖ - ε < ‖y‖ → ‖y‖ < ‖x‖ + ε →
      ‖physicalNewtonianAcceleration μ y -
        newtonianAccelerationBallCenter μ ε x‖ <
        newtonianAccelerationBallRadius μ ε x) := by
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
  have hpoly := newtonianAccelerationBall_polynomial_bounds r ε R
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
    exact mul_nonpos_of_nonneg_of_nonpos (sq_nonneg μ) hpoly.1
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
  refine ⟨hn, ?_⟩
  intro hμ' hlo' hhi'
  have hp : r * k ^ 2 * R ^ 4 *
      (‖a • y - b • x‖ ^ 2 - ρ ^ 2) < 0 := by
    rw [hscaled]
    exact mul_neg_of_pos_of_neg (by positivity) (hpoly.2 hlo' hhi')
  have hs : ‖a • y - b • x‖ ^ 2 - ρ ^ 2 < 0 := by
    by_contra! hh
    exact (not_lt_of_ge (mul_nonneg hpos.le hh)) hp
  change ‖a • y - b • x‖ < ρ
  by_contra! hh
  have hh' := mul_nonneg (sub_nonneg.mpr hh)
    (add_nonneg (norm_nonneg (a • y - b • x)) hρ)
  nlinarith only [hs, hh']

/-- Inclusion of the physical acceleration image in its explicit ball. -/
theorem physicalNewtonianAcceleration_enclosingBall_le
    (μ ε : ℝ) (x y : PhysicalVec3)
    (hμ : 0 ≤ μ) (hε : 0 ≤ ε) (her : ε < ‖x‖)
    (hy : ‖y - x‖ ≤ ε) :
    ‖physicalNewtonianAcceleration μ y -
      newtonianAccelerationBallCenter μ ε x‖ ≤
      newtonianAccelerationBallRadius μ ε x := by
  exact (physicalNewtonianAcceleration_enclosingBall_bounds μ ε x y hμ hε her hy).1

/-- A boundary value of the perturbed source radius forces the
perturbed position to have the same unit radial direction as the nominal
position. Reuses the established squared radial-angular distance. -/
theorem physicalNewtonianAccelerationBall_radial_of_endpoint
    (r ε R : ℝ) (n m : PhysicalVec3)
    (hr : 0 < r) (hR : 0 < R) (hε : 0 ≤ ε)
    (hn : ‖n‖ = 1) (hm : ‖m‖ = 1)
    (hy : ‖R • m - r • n‖ ≤ ε)
    (hend : R = r - ε ∨ R = r + ε) :
    m = n := by
  have hsq : ‖R • m - r • n‖ ^ 2 ≤ ε ^ 2 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hy)
      (add_nonneg hε (norm_nonneg (R • m - r • n)))]
  rw [physicalRadialDistance_sq R r m n hm hn] at hsq
  have hrad : (R - r) ^ 2 = ε ^ 2 := by
    rcases hend with h | h <;> rw [h] <;> ring
  rw [hrad] at hsq
  have hp : 0 < R * r := mul_pos hR hr
  have hz : ‖m - n‖ = 0 := by
    by_contra h
    have hpos : 0 < ‖m - n‖ := lt_of_le_of_ne (norm_nonneg _) (Ne.symm h)
    have hprod : 0 < R * r * ‖m - n‖ ^ 2 :=
      mul_pos hp (by positivity)
    linarith
  exact sub_eq_zero.mp (norm_eq_zero.mp hz)

/-- Exact radial contact accelerations at both ends of a positional
diameter. The nominal position is written r • n for a unit vector n. -/
theorem physicalNewtonianAccelerationBall_radial_contacts
    (μ r ε : ℝ) (n : PhysicalVec3)
    (hε : 0 ≤ ε) (her : ε < r) (hn : ‖n‖ = 1) :
    let x := r • n
    let C := newtonianAccelerationBallCenter μ ε x
    let ρ := newtonianAccelerationBallRadius μ ε x
    ‖(r - ε) • n - x‖ = ε ∧
    ‖(r + ε) • n - x‖ = ε ∧
    physicalNewtonianAcceleration μ ((r - ε) • n) = C - ρ • n ∧
    physicalNewtonianAcceleration μ ((r + ε) • n) = C + ρ • n := by
  dsimp only
  have hr : 0 < r := hε.trans_lt her
  have hminus : 0 < r - ε := sub_pos.mpr her
  have hplus : 0 < r + ε := by linarith
  have hk : r ^ 2 - ε ^ 2 ≠ 0 := by
    have h : 0 < (r - ε) * (r + ε) := mul_pos hminus hplus
    nlinarith
  have hx : ‖r • n‖ = r := by
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos hr, hn, mul_one]
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [← sub_smul]
    have h : r - ε - r = -ε := by ring
    rw [h, norm_smul, Real.norm_eq_abs, abs_neg, abs_of_nonneg hε, hn, mul_one]
  · rw [← sub_smul]
    have h : r + ε - r = ε := by ring
    rw [h, norm_smul, Real.norm_eq_abs, abs_of_nonneg hε, hn, mul_one]
  · rw [physicalNewtonianAcceleration_radial μ (r - ε) n hminus hn]
    unfold newtonianAccelerationBallCenter newtonianAccelerationBallRadius
    rw [hx, smul_smul, ← sub_smul]
    congr 1
    field_simp [ne_of_gt hr, ne_of_gt hminus, ne_of_gt hplus, hk] <;> ring
  · rw [physicalNewtonianAcceleration_radial μ (r + ε) n hplus hn]
    unfold newtonianAccelerationBallCenter newtonianAccelerationBallRadius
    rw [hx, smul_smul, ← add_smul]
    congr 1
    field_simp [ne_of_gt hr, ne_of_gt hminus, ne_of_gt hplus, hk] <;> ring

/-- Nonnegative radius for every admissible positional ball. -/
theorem newtonianAccelerationBallRadius_nonneg
    (μ ε : ℝ) (x : PhysicalVec3) (hμ : 0 ≤ μ) (hε : 0 ≤ ε) :
    0 ≤ newtonianAccelerationBallRadius μ ε x := by
  unfold newtonianAccelerationBallRadius
  positivity

/-- For positive source mass, precisely the two radial endpoints of the
positional ball give contact with the enclosing acceleration sphere.
When ε = 0 the two endpoints coincide. -/
theorem physicalNewtonianAccelerationBall_contact_iff
    (μ r ε : ℝ) (n y : PhysicalVec3)
    (hμ : 0 < μ) (hε : 0 ≤ ε) (her : ε < r) (hn : ‖n‖ = 1)
    (hy : ‖y - r • n‖ ≤ ε) :
    ‖physicalNewtonianAcceleration μ y -
      newtonianAccelerationBallCenter μ ε (r • n)‖ =
      newtonianAccelerationBallRadius μ ε (r • n) ↔
      y = (r - ε) • n ∨ y = (r + ε) • n := by
  have hr : 0 < r := hε.trans_lt her
  have hx : ‖r • n‖ = r := by
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos hr, hn, mul_one]
  let C := newtonianAccelerationBallCenter μ ε (r • n)
  let ρ := newtonianAccelerationBallRadius μ ε (r • n)
  have hρ : 0 ≤ ρ :=
    newtonianAccelerationBallRadius_nonneg μ ε _ hμ.le hε
  change ‖physicalNewtonianAcceleration μ y - C‖ = ρ ↔ _
  constructor
  · intro heq
    have hab := abs_le.mp (abs_norm_sub_norm_le y (r • n))
    rw [hx] at hab
    have hlo : r - ε ≤ ‖y‖ := by linarith [hab.1]
    have hhi : ‖y‖ ≤ r + ε := by linarith [hab.2]
    have hR : 0 < ‖y‖ := (sub_pos.mpr her).trans_le hlo
    have hy0 : y ≠ 0 := norm_ne_zero_iff.mp (ne_of_gt hR)
    have hsafe : ε < ‖r • n‖ := by rw [hx]; exact her
    have hb := (physicalNewtonianAcceleration_enclosingBall_bounds
      μ ε (r • n) y hμ.le hε hsafe hy).2
    rw [hx] at hb
    have hend : ‖y‖ = r - ε ∨ ‖y‖ = r + ε := by
      rcases eq_or_lt_of_le hlo with h | h
      · exact Or.inl h.symm
      rcases eq_or_lt_of_le hhi with h' | h'
      · exact Or.inr h'
      · exfalso
        have hstrict : ‖physicalNewtonianAcceleration μ y - C‖ < ρ :=
          hb hμ h h'
        exact (ne_of_lt hstrict) heq
    let m : PhysicalVec3 := ‖y‖⁻¹ • y
    have hm : ‖m‖ = 1 := physicalUnitDirection_norm y hy0
    have hym : ‖y‖ • m = y := by
      dsimp only [m]
      rw [smul_smul, mul_inv_cancel₀ (ne_of_gt hR), one_smul]
    have hm_eq : m = n :=
      physicalNewtonianAccelerationBall_radial_of_endpoint r ε ‖y‖ n m
        hr hR hε hn hm (by rw [hym]; exact hy) hend
    rcases hend with h | h
    · left
      calc
        y = ‖y‖ • m := hym.symm
        _ = (r - ε) • n := by rw [hm_eq, h]
    · right
      calc
        y = ‖y‖ • m := hym.symm
        _ = (r + ε) • n := by rw [hm_eq, h]
  · intro h
    have hc := physicalNewtonianAccelerationBall_radial_contacts μ r ε n hε her hn
    have hc₁ : physicalNewtonianAcceleration μ ((r - ε) • n) = C - ρ • n :=
      hc.2.2.1
    have hc₂ : physicalNewtonianAcceleration μ ((r + ε) • n) = C + ρ • n :=
      hc.2.2.2
    rcases h with h | h
    · rw [h, hc₁, show C - ρ • n - C = -(ρ • n) by abel,
        norm_neg, norm_smul, Real.norm_eq_abs, abs_of_nonneg hρ, hn, mul_one]
    · rw [h, hc₂, show C + ρ • n - C = ρ • n by abel,
        norm_smul, Real.norm_eq_abs, abs_of_nonneg hρ, hn, mul_one]

/-- Quantitative penalty for changing the center of a ball that must
contain two antipodal points. This elementary geometric lemma does
not assume any Newtonian field. -/
theorem physicalAntipodalBall_center_penalty
    (C Z n : PhysicalVec3) (ρ s : ℝ)
    (hn : ‖n‖ = 1) (hρ : 0 ≤ ρ)
    (hminus : ‖C - ρ • n - Z‖ ≤ s)
    (hplus : ‖C + ρ • n - Z‖ ≤ s) :
    ρ ^ 2 + ‖C - Z‖ ^ 2 ≤ s ^ 2 := by
  have hs : 0 ≤ s := (norm_nonneg _).trans hminus
  have h₁ : ‖C - ρ • n - Z‖ ^ 2 ≤ s ^ 2 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hminus)
      (add_nonneg hs (norm_nonneg (C - ρ • n - Z)))]
  have h₂ : ‖C + ρ • n - Z‖ ^ 2 ≤ s ^ 2 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hplus)
      (add_nonneg hs (norm_nonneg (C + ρ • n - Z)))]
  rw [show C - ρ • n - Z = (C - Z) - ρ • n by abel] at h₁
  rw [show C + ρ • n - Z = (C - Z) + ρ • n by abel] at h₂
  have hv : ‖ρ • n‖ = ρ := by
    rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg hρ, hn, mul_one]
  rw [norm_sub_sq_real, hv] at h₁
  rw [norm_add_sq_real, hv] at h₂
  linarith only [h₁, h₂]

/-- Any ball enclosing the entire Newtonian image has radius at least
the explicit radius. In addition the squared radius must pay the
squared displacement of its center from the unique optimal center.
This includes the singleton cases μ = 0 and ε = 0. -/
theorem physicalNewtonianAccelerationBall_minimal
    (μ r ε s : ℝ) (n Z : PhysicalVec3)
    (hμ : 0 ≤ μ) (hε : 0 ≤ ε) (her : ε < r) (hn : ‖n‖ = 1)
    (hcover : ∀ y : PhysicalVec3, ‖y - r • n‖ ≤ ε →
      ‖physicalNewtonianAcceleration μ y - Z‖ ≤ s) :
    let C := newtonianAccelerationBallCenter μ ε (r • n)
    let ρ := newtonianAccelerationBallRadius μ ε (r • n)
    ρ ^ 2 + ‖C - Z‖ ^ 2 ≤ s ^ 2 ∧
    ρ ≤ s ∧ (s = ρ → Z = C) := by
  dsimp only
  let C := newtonianAccelerationBallCenter μ ε (r • n)
  let ρ := newtonianAccelerationBallRadius μ ε (r • n)
  change ρ ^ 2 + ‖C - Z‖ ^ 2 ≤ s ^ 2 ∧ ρ ≤ s ∧ (s = ρ → Z = C)
  have hρ : 0 ≤ ρ :=
    newtonianAccelerationBallRadius_nonneg μ ε _ hμ hε
  have hc := physicalNewtonianAccelerationBall_radial_contacts μ r ε n hε her hn
  have hp₁ : ‖(r - ε) • n - r • n‖ = ε := hc.1
  have hp₂ : ‖(r + ε) • n - r • n‖ = ε := hc.2.1
  have hc₁ : physicalNewtonianAcceleration μ ((r - ε) • n) = C - ρ • n :=
    hc.2.2.1
  have hc₂ : physicalNewtonianAcceleration μ ((r + ε) • n) = C + ρ • n :=
    hc.2.2.2
  have h₁ := hcover ((r - ε) • n) hp₁.le
  have h₂ := hcover ((r + ε) • n) hp₂.le
  rw [hc₁] at h₁
  rw [hc₂] at h₂
  have hs : 0 ≤ s := (norm_nonneg _).trans h₁
  have hsq := physicalAntipodalBall_center_penalty C Z n ρ s hn hρ h₁ h₂
  refine ⟨hsq, ?_, ?_⟩
  · by_contra! h
    have hp := mul_pos (sub_pos.mpr h) (show 0 < ρ + s by linarith)
    nlinarith only [hp, hsq, sq_nonneg ‖C - Z‖]
  · intro h
    rw [h] at hsq
    have hz : ‖C - Z‖ = 0 := by
      by_contra hne
      have hpos : 0 < ‖C - Z‖ :=
        lt_of_le_of_ne (norm_nonneg _) (Ne.symm hne)
      nlinarith only [hsq, mul_pos hpos hpos]
    exact (sub_eq_zero.mp (norm_eq_zero.mp hz)).symm

/-- Exact diameter in the form of a universal pairwise upper bound
and two admissible positions attaining that upper bound. -/
theorem physicalNewtonianAccelerationBall_diameter
    (μ r ε : ℝ) (n : PhysicalVec3)
    (hμ : 0 ≤ μ) (hε : 0 ≤ ε) (her : ε < r) (hn : ‖n‖ = 1) :
    let x := r • n
    let ρ := newtonianAccelerationBallRadius μ ε x
    (∀ y z : PhysicalVec3, ‖y - x‖ ≤ ε → ‖z - x‖ ≤ ε →
      ‖physicalNewtonianAcceleration μ y -
        physicalNewtonianAcceleration μ z‖ ≤ 2 * ρ) ∧
    (∃ y z : PhysicalVec3, ‖y - x‖ ≤ ε ∧ ‖z - x‖ ≤ ε ∧
      ‖physicalNewtonianAcceleration μ y -
        physicalNewtonianAcceleration μ z‖ = 2 * ρ) := by
  dsimp only
  let x : PhysicalVec3 := r • n
  let C := newtonianAccelerationBallCenter μ ε x
  let ρ := newtonianAccelerationBallRadius μ ε x
  have hr : 0 < r := hε.trans_lt her
  have hx : ‖x‖ = r := by
    dsimp only [x]
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos hr, hn, mul_one]
  have hsafe : ε < ‖x‖ := by rw [hx]; exact her
  have hρ : 0 ≤ ρ :=
    newtonianAccelerationBallRadius_nonneg μ ε x hμ hε
  refine ⟨?_, ?_⟩
  · intro y z hy hz
    have hy' : ‖physicalNewtonianAcceleration μ y - C‖ ≤ ρ :=
      physicalNewtonianAcceleration_enclosingBall_le μ ε x y hμ hε hsafe hy
    have hz' : ‖physicalNewtonianAcceleration μ z - C‖ ≤ ρ :=
      physicalNewtonianAcceleration_enclosingBall_le μ ε x z hμ hε hsafe hz
    calc
      ‖physicalNewtonianAcceleration μ y - physicalNewtonianAcceleration μ z‖ =
          ‖(physicalNewtonianAcceleration μ y - C) -
            (physicalNewtonianAcceleration μ z - C)‖ := by
              congr 1 <;> abel
      _ ≤ ‖physicalNewtonianAcceleration μ y - C‖ +
          ‖physicalNewtonianAcceleration μ z - C‖ := norm_sub_le _ _
      _ ≤ 2 * ρ := by linarith
  · have hc := physicalNewtonianAccelerationBall_radial_contacts μ r ε n hε her hn
    have hp₁ : ‖(r - ε) • n - x‖ = ε := hc.1
    have hp₂ : ‖(r + ε) • n - x‖ = ε := hc.2.1
    have hc₁ : physicalNewtonianAcceleration μ ((r - ε) • n) = C - ρ • n :=
      hc.2.2.1
    have hc₂ : physicalNewtonianAcceleration μ ((r + ε) • n) = C + ρ • n :=
      hc.2.2.2
    refine ⟨(r + ε) • n, (r - ε) • n, hp₂.le, hp₁.le, ?_⟩
    rw [hc₂, hc₁, show C + ρ • n - (C - ρ • n) = (2 * ρ) • n by
      rw [mul_smul, two_smul]
      abel]
    rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (by positivity : 0 ≤ 2 * ρ),
      hn, mul_one]

/-!
## Independent positional errors and differential acceleration

The error image of each body is a translate of its acceleration image.
The pointwise two-body bound below does not require independence.
Independence is needed when combining admissible extremizing positions.
-/

/-- Inward displacement of the acceleration-error ball center relative
to the nominal acceleration, as a scalar function of nominal radius. -/
noncomputable def newtonianAccelerationErrorBallShift
    (μ r ε : ℝ) : ℝ :=
  μ * ε ^ 2 * ((Nat.cast (3 : ℕ) : ℝ) * r ^ 2 - ε ^ 2) /
    (r ^ 2 * (r ^ 2 - ε ^ 2) ^ 2)

/-- The inward center shift is nonnegative, and is positive when the
source parameter and the uncertainty radius are both positive. -/
theorem newtonianAccelerationErrorBallShift_sign
    (μ r ε : ℝ) (hμ : 0 ≤ μ) (hε : 0 ≤ ε) (her : ε < r) :
    0 ≤ newtonianAccelerationErrorBallShift μ r ε ∧
      (0 < μ → 0 < ε → 0 < newtonianAccelerationErrorBallShift μ r ε) := by
  have hr : 0 < r := hε.trans_lt her
  have hk : 0 < r ^ 2 - ε ^ 2 := by
    have hh := mul_pos (sub_pos.mpr her) (show 0 < r + ε by linarith)
    nlinarith
  have hcoef : 0 < (Nat.cast (3 : ℕ) : ℝ) * r ^ 2 - ε ^ 2 := by
    change 0 < 3 * r ^ 2 - ε ^ 2
    nlinarith [sq_nonneg r]
  have hden : 0 < r ^ 2 * (r ^ 2 - ε ^ 2) ^ 2 :=
    mul_pos (pow_pos hr _) (pow_pos hk _)
  unfold newtonianAccelerationErrorBallShift
  refine ⟨?_, ?_⟩
  · exact div_nonneg (mul_nonneg (mul_nonneg hμ (sq_nonneg ε)) hcoef.le) hden.le
  · intro hm he
    exact div_pos (mul_pos (mul_pos hm (pow_pos he _)) hcoef) hden

/-- Translation of the acceleration-image center by the nominal field.
The explicit scalar shift retains the actual heliocentric radius. -/
theorem physicalNewtonianAccelerationBall_errorCenter
    (μ r ε : ℝ) (n : PhysicalVec3)
    (hε : 0 ≤ ε) (her : ε < r) (hn : ‖n‖ = 1) :
    newtonianAccelerationBallCenter μ ε (r • n) -
      physicalNewtonianAcceleration μ (r • n) =
        -(newtonianAccelerationErrorBallShift μ r ε) • n := by
  have hr : 0 < r := hε.trans_lt her
  have hk : r ^ 2 - ε ^ 2 ≠ 0 := by
    have hh := mul_pos (sub_pos.mpr her) (show 0 < r + ε by linarith)
    nlinarith
  have hx : ‖r • n‖ = r := by
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos hr, hn, mul_one]
  rw [physicalNewtonianAcceleration_radial μ r n hr hn]
  unfold newtonianAccelerationBallCenter newtonianAccelerationErrorBallShift
  rw [hx, smul_smul, ← sub_smul]
  congr 1
  field_simp [ne_of_gt hr, hk] <;> ring

/-- Every individual acceleration error belongs to the translated
enclosing ball. No restriction is imposed on the displacement direction. -/
theorem physicalNewtonianAcceleration_errorBall_le
    (μ r ε : ℝ) (n y : PhysicalVec3)
    (hμ : 0 ≤ μ) (hε : 0 ≤ ε) (her : ε < r) (hn : ‖n‖ = 1)
    (hy : ‖y - r • n‖ ≤ ε) :
    ‖(physicalNewtonianAcceleration μ y -
        physicalNewtonianAcceleration μ (r • n)) +
        newtonianAccelerationErrorBallShift μ r ε • n‖ ≤
      newtonianAccelerationBallRadius μ ε (r • n) := by
  have hr : 0 < r := hε.trans_lt her
  have hx : ‖r • n‖ = r := by
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos hr, hn, mul_one]
  have hsafe : ε < ‖r • n‖ := by rw [hx]; exact her
  have hc := physicalNewtonianAccelerationBall_errorCenter μ r ε n hε her hn
  have heq : newtonianAccelerationBallCenter μ ε (r • n) =
      physicalNewtonianAcceleration μ (r • n) -
        newtonianAccelerationErrorBallShift μ r ε • n := by
    rw [neg_smul] at hc
    calc
      _ = (newtonianAccelerationBallCenter μ ε (r • n) -
          physicalNewtonianAcceleration μ (r • n)) +
          physicalNewtonianAcceleration μ (r • n) := by abel
      _ = _ := by rw [hc]; abel
  have hb := physicalNewtonianAcceleration_enclosingBall_le
    μ ε (r • n) y hμ hε hsafe hy
  rw [heq] at hb
  calc
    _ = ‖physicalNewtonianAcceleration μ y -
        (physicalNewtonianAcceleration μ (r • n) -
          newtonianAccelerationErrorBallShift μ r ε • n)‖ := by
      congr 1 <;> abel
    _ ≤ _ := hb

/-- The two attainable radial error vectors, with unequal uncertainty
radii allowed in subsequent two-body applications. -/
theorem physicalNewtonianAcceleration_errorBall_radial_contacts
    (μ r ε : ℝ) (n : PhysicalVec3)
    (hε : 0 ≤ ε) (her : ε < r) (hn : ‖n‖ = 1) :
    let x := r • n
    let ρ := newtonianAccelerationBallRadius μ ε x
    let b := newtonianAccelerationErrorBallShift μ r ε
    ‖(r - ε) • n - x‖ = ε ∧
    ‖(r + ε) • n - x‖ = ε ∧
    physicalNewtonianAcceleration μ ((r - ε) • n) -
      physicalNewtonianAcceleration μ x = (-(ρ + b)) • n ∧
    physicalNewtonianAcceleration μ ((r + ε) • n) -
      physicalNewtonianAcceleration μ x = (ρ - b) • n := by
  dsimp only
  let x : PhysicalVec3 := r • n
  let C := newtonianAccelerationBallCenter μ ε x
  let ρ := newtonianAccelerationBallRadius μ ε x
  let b := newtonianAccelerationErrorBallShift μ r ε
  have hc := physicalNewtonianAccelerationBall_radial_contacts μ r ε n hε her hn
  have he : C - physicalNewtonianAcceleration μ x = (-b) • n :=
    physicalNewtonianAccelerationBall_errorCenter μ r ε n hε her hn
  have hc₁ : physicalNewtonianAcceleration μ ((r - ε) • n) = C - ρ • n :=
    hc.2.2.1
  have hc₂ : physicalNewtonianAcceleration μ ((r + ε) • n) = C + ρ • n :=
    hc.2.2.2
  refine ⟨hc.1, hc.2.1, ?_, ?_⟩
  · change physicalNewtonianAcceleration μ ((r - ε) • n) -
      physicalNewtonianAcceleration μ x = (-(ρ + b)) • n
    rw [hc₁]
    calc
      _ = (C - physicalNewtonianAcceleration μ x) - ρ • n := by abel
      _ = (-(ρ + b)) • n := by
        rw [he, ← sub_smul]
        congr 1 <;> ring
  · change physicalNewtonianAcceleration μ ((r + ε) • n) -
      physicalNewtonianAcceleration μ x = (ρ - b) • n
    rw [hc₂]
    calc
      _ = (C - physicalNewtonianAcceleration μ x) + ρ • n := by abel
      _ = (ρ - b) • n := by
        rw [he, ← add_smul]
        congr 1 <;> ring

/-- Exact error in differential Newtonian acceleration with arbitrary,
possibly different displacements represented by actual positions y₁,y₂.
This is the difference of the two individual field errors. -/
noncomputable def physicalIndependentDifferentialAccelerationError
    (μ : ℝ) (x₁ x₂ y₁ y₂ : PhysicalVec3) : PhysicalVec3 :=
  (physicalNewtonianAcceleration μ y₂ - physicalNewtonianAcceleration μ x₂) -
    (physicalNewtonianAcceleration μ y₁ - physicalNewtonianAcceleration μ x₁)

/-- Universal two-body enclosure retaining the relative orientation
of the two nominal radial directions. Valid pointwise even for correlated
displacements; no product-domain or coplanar-orbit hypothesis is needed. -/
theorem physicalIndependentDifferentialAccelerationError_le
    (μ r₁ r₂ ε₁ ε₂ : ℝ) (n₁ n₂ y₁ y₂ : PhysicalVec3)
    (hμ : 0 ≤ μ) (he₁ : 0 ≤ ε₁) (he₂ : 0 ≤ ε₂)
    (hr₁ : ε₁ < r₁) (hr₂ : ε₂ < r₂)
    (hn₁ : ‖n₁‖ = 1) (hn₂ : ‖n₂‖ = 1)
    (hy₁ : ‖y₁ - r₁ • n₁‖ ≤ ε₁) (hy₂ : ‖y₂ - r₂ • n₂‖ ≤ ε₂) :
    ‖physicalIndependentDifferentialAccelerationError μ
      (r₁ • n₁) (r₂ • n₂) y₁ y₂‖ ≤
      newtonianAccelerationBallRadius μ ε₁ (r₁ • n₁) +
      newtonianAccelerationBallRadius μ ε₂ (r₂ • n₂) +
      ‖newtonianAccelerationErrorBallShift μ r₁ ε₁ • n₁ -
        newtonianAccelerationErrorBallShift μ r₂ ε₂ • n₂‖ := by
  let A₁ := physicalNewtonianAcceleration μ y₁ -
    physicalNewtonianAcceleration μ (r₁ • n₁)
  let A₂ := physicalNewtonianAcceleration μ y₂ -
    physicalNewtonianAcceleration μ (r₂ • n₂)
  let b₁ := newtonianAccelerationErrorBallShift μ r₁ ε₁
  let b₂ := newtonianAccelerationErrorBallShift μ r₂ ε₂
  let ρ₁ := newtonianAccelerationBallRadius μ ε₁ (r₁ • n₁)
  let ρ₂ := newtonianAccelerationBallRadius μ ε₂ (r₂ • n₂)
  have h₁ : ‖A₁ + b₁ • n₁‖ ≤ ρ₁ :=
    physicalNewtonianAcceleration_errorBall_le μ r₁ ε₁ n₁ y₁ hμ he₁ hr₁ hn₁ hy₁
  have h₂ : ‖A₂ + b₂ • n₂‖ ≤ ρ₂ :=
    physicalNewtonianAcceleration_errorBall_le μ r₂ ε₂ n₂ y₂ hμ he₂ hr₂ hn₂ hy₂
  change ‖A₂ - A₁‖ ≤ ρ₁ + ρ₂ + ‖b₁ • n₁ - b₂ • n₂‖
  calc
    ‖A₂ - A₁‖ =
        ‖((A₂ + b₂ • n₂) - (A₁ + b₁ • n₁)) +
          (b₁ • n₁ - b₂ • n₂)‖ := by congr 1 <;> abel
    _ ≤ ‖(A₂ + b₂ • n₂) - (A₁ + b₁ • n₁)‖ +
          ‖b₁ • n₁ - b₂ • n₂‖ := norm_add_le _ _
    _ ≤ ρ₁ + ρ₂ + ‖b₁ • n₁ - b₂ • n₂‖ := by
      have hh := norm_sub_le (A₂ + b₂ • n₂) (A₁ + b₁ • n₁)
      linarith

/-- Strict positivity of the enclosing radius in the nondegenerate case. -/
theorem newtonianAccelerationBallRadius_pos
    (μ ε : ℝ) (x : PhysicalVec3)
    (hμ : 0 < μ) (hε : 0 < ε) (her : ε < ‖x‖) :
    0 < newtonianAccelerationBallRadius μ ε x := by
  have hr : 0 < ‖x‖ := hε.trans her
  have hk : 0 < ‖x‖ ^ 2 - ε ^ 2 := by
    have hp := mul_pos (sub_pos.mpr her) (show 0 < ‖x‖ + ε by positivity)
    nlinarith
  unfold newtonianAccelerationBallRadius
  positivity

/-- Boundary points of the translated individual error ball are exactly
its two radial contact vectors, expressed relative to its center. -/
theorem physicalNewtonianAcceleration_errorBall_contact_direction
    (μ r ε : ℝ) (n y : PhysicalVec3)
    (hμ : 0 < μ) (hε : 0 ≤ ε) (her : ε < r) (hn : ‖n‖ = 1)
    (hy : ‖y - r • n‖ ≤ ε)
    (hcontact : ‖(physicalNewtonianAcceleration μ y -
        physicalNewtonianAcceleration μ (r • n)) +
        newtonianAccelerationErrorBallShift μ r ε • n‖ =
      newtonianAccelerationBallRadius μ ε (r • n)) :
    ∃ m : PhysicalVec3, (m = n ∨ m = -n) ∧
      (physicalNewtonianAcceleration μ y -
        physicalNewtonianAcceleration μ (r • n)) +
        newtonianAccelerationErrorBallShift μ r ε • n =
      newtonianAccelerationBallRadius μ ε (r • n) • m := by
  let x : PhysicalVec3 := r • n
  let C := newtonianAccelerationBallCenter μ ε x
  let ρ := newtonianAccelerationBallRadius μ ε x
  let b := newtonianAccelerationErrorBallShift μ r ε
  have hc : C - physicalNewtonianAcceleration μ x = (-b) • n :=
    physicalNewtonianAccelerationBall_errorCenter μ r ε n hε her hn
  have heq : physicalNewtonianAcceleration μ y - C =
      (physicalNewtonianAcceleration μ y -
        physicalNewtonianAcceleration μ x) + b • n := by
    rw [neg_smul] at hc
    calc
      _ = (physicalNewtonianAcceleration μ y -
        physicalNewtonianAcceleration μ x) -
        (C - physicalNewtonianAcceleration μ x) := by abel
      _ = _ := by rw [hc]; abel
  have hnorm : ‖physicalNewtonianAcceleration μ y - C‖ = ρ := by
    rw [heq]
    exact hcontact
  have hp := (physicalNewtonianAccelerationBall_contact_iff
    μ r ε n y hμ hε her hn hy).mp hnorm
  have hrad := physicalNewtonianAccelerationBall_radial_contacts μ r ε n hε her hn
  have hrad₁ : physicalNewtonianAcceleration μ ((r - ε) • n) = C - ρ • n :=
    hrad.2.2.1
  have hrad₂ : physicalNewtonianAcceleration μ ((r + ε) • n) = C + ρ • n :=
    hrad.2.2.2
  change ∃ m : PhysicalVec3, (m = n ∨ m = -n) ∧
    (physicalNewtonianAcceleration μ y -
      physicalNewtonianAcceleration μ x) + b • n = ρ • m
  rw [← heq]
  rcases hp with hp | hp
  · refine ⟨-n, Or.inr rfl, ?_⟩
    rw [hp, hrad₁, smul_neg]
    abel
  · refine ⟨n, Or.inl rfl, ?_⟩
    rw [hp, hrad₂]
    abel

/-- Equality in the norm of the difference of two positively scaled
unit vectors forces the unit directions to be opposite. -/
theorem physicalPositiveRadial_sub_norm_eq_imp_neg
    (a b : ℝ) (n m : PhysicalVec3)
    (ha : 0 < a) (hb : 0 < b) (hn : ‖n‖ = 1) (hm : ‖m‖ = 1)
    (heq : ‖a • n - b • m‖ = a + b) :
    n = -m := by
  have hh := physicalRadialDistance_sq a b n m hn hm
  rw [heq] at hh
  have hprod : 0 < a * b := mul_pos ha hb
  have hnorm : ‖n - m‖ ^ 2 = 4 := by
    have hz : (a * b) * (‖n - m‖ ^ 2 - 4) = 0 := by
      linear_combination -hh
    rcases mul_eq_zero.mp hz with h | h
    · exact False.elim ((ne_of_gt hprod) h)
    · linarith
  rw [norm_sub_sq_real, hn, hm] at hnorm
  have hadd : ‖n + m‖ ^ 2 = 0 := by
    rw [norm_add_sq_real, hn, hm]
    linarith
  have hzero : ‖n + m‖ = 0 := by
    nlinarith
  have hz : n + m = 0 := norm_eq_zero.mp hzero
  calc
    n = (n + m) - m := by abel
    _ = -m := by rw [hz, zero_sub]

/-- Attainment of the universal upper bound at any admissible pair
forces collinearity of the two nominal radial directions. No compactness
or independence is needed for this necessary pointwise condition. -/
theorem physicalIndependentDifferentialAccelerationError_eq_imp_collinear
    (μ r₁ r₂ ε₁ ε₂ : ℝ) (n₁ n₂ y₁ y₂ : PhysicalVec3)
    (hμ : 0 < μ) (he₁ : 0 < ε₁) (he₂ : 0 < ε₂)
    (hr₁ : ε₁ < r₁) (hr₂ : ε₂ < r₂)
    (hn₁ : ‖n₁‖ = 1) (hn₂ : ‖n₂‖ = 1)
    (hy₁ : ‖y₁ - r₁ • n₁‖ ≤ ε₁) (hy₂ : ‖y₂ - r₂ • n₂‖ ≤ ε₂)
    (heq : ‖physicalIndependentDifferentialAccelerationError μ
      (r₁ • n₁) (r₂ • n₂) y₁ y₂‖ =
      newtonianAccelerationBallRadius μ ε₁ (r₁ • n₁) +
      newtonianAccelerationBallRadius μ ε₂ (r₂ • n₂) +
      ‖newtonianAccelerationErrorBallShift μ r₁ ε₁ • n₁ -
        newtonianAccelerationErrorBallShift μ r₂ ε₂ • n₂‖) :
    n₂ = n₁ ∨ n₂ = -n₁ := by
  let A₁ := physicalNewtonianAcceleration μ y₁ -
    physicalNewtonianAcceleration μ (r₁ • n₁)
  let A₂ := physicalNewtonianAcceleration μ y₂ -
    physicalNewtonianAcceleration μ (r₂ • n₂)
  let b₁ := newtonianAccelerationErrorBallShift μ r₁ ε₁
  let b₂ := newtonianAccelerationErrorBallShift μ r₂ ε₂
  let ρ₁ := newtonianAccelerationBallRadius μ ε₁ (r₁ • n₁)
  let ρ₂ := newtonianAccelerationBallRadius μ ε₂ (r₂ • n₂)
  let v₁ : PhysicalVec3 := A₁ + b₁ • n₁
  let v₂ : PhysicalVec3 := A₂ + b₂ • n₂
  let D : PhysicalVec3 := b₁ • n₁ - b₂ • n₂
  have h₁ : ‖v₁‖ ≤ ρ₁ :=
    physicalNewtonianAcceleration_errorBall_le μ r₁ ε₁ n₁ y₁ hμ.le he₁.le hr₁ hn₁ hy₁
  have h₂ : ‖v₂‖ ≤ ρ₂ :=
    physicalNewtonianAcceleration_errorBall_le μ r₂ ε₂ n₂ y₂ hμ.le he₂.le hr₂ hn₂ hy₂
  have hs₁ : ε₁ < ‖r₁ • n₁‖ := by
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos (he₁.trans hr₁), hn₁, mul_one]
    exact hr₁
  have hs₂ : ε₂ < ‖r₂ • n₂‖ := by
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos (he₂.trans hr₂), hn₂, mul_one]
    exact hr₂
  have hp₁ : 0 < ρ₁ := newtonianAccelerationBallRadius_pos μ ε₁ _ hμ he₁ hs₁
  have hp₂ : 0 < ρ₂ := newtonianAccelerationBallRadius_pos μ ε₂ _ hμ he₂ hs₂
  change ‖A₂ - A₁‖ = ρ₁ + ρ₂ + ‖D‖ at heq
  have hdecomp : A₂ - A₁ = (v₂ - v₁) + D := by
    dsimp only [v₁, v₂, D]
    abel
  rw [hdecomp] at heq
  have htri := norm_add_le (v₂ - v₁) D
  have hsub := norm_sub_le v₂ v₁
  have hv₁ : ‖v₁‖ = ρ₁ := by linarith
  have hv₂ : ‖v₂‖ = ρ₂ := by linarith
  have hv : ‖v₂ - v₁‖ = ρ₂ + ρ₁ := by linarith
  obtain ⟨m₁, hm₁, hv₁'⟩ :=
    physicalNewtonianAcceleration_errorBall_contact_direction
      μ r₁ ε₁ n₁ y₁ hμ he₁.le hr₁ hn₁ hy₁ hv₁
  obtain ⟨m₂, hm₂, hv₂'⟩ :=
    physicalNewtonianAcceleration_errorBall_contact_direction
      μ r₂ ε₂ n₂ y₂ hμ he₂.le hr₂ hn₂ hy₂ hv₂
  have hm₁u : ‖m₁‖ = 1 := by rcases hm₁ with h | h <;> simp [h, hn₁]
  have hm₂u : ‖m₂‖ = 1 := by rcases hm₂ with h | h <;> simp [h, hn₂]
  change v₁ = ρ₁ • m₁ at hv₁'
  change v₂ = ρ₂ • m₂ at hv₂'
  rw [hv₂', hv₁'] at hv
  have hopp := physicalPositiveRadial_sub_norm_eq_imp_neg
    ρ₂ ρ₁ m₂ m₁ hp₂ hp₁ hm₂u hm₁u hv
  rcases hm₁ with h₁' | h₁' <;> rcases hm₂ with h₂' | h₂' <;>
    rw [h₁', h₂'] at hopp
  · exact Or.inr hopp
  · exact Or.inl (by simpa using congrArg (fun v : PhysicalVec3 => -v) hopp)
  · exact Or.inl (by simpa using hopp)
  · exact Or.inr (by simpa using congrArg (fun v : PhysicalVec3 => -v) hopp)

/-- Exact collinear upper bounds, attained at explicit admissible radial
endpoint pairs. This constructive statement needs no compactness theorem. -/
theorem physicalIndependentDifferentialAccelerationError_collinear_attains
    (μ r₁ r₂ ε₁ ε₂ : ℝ) (n₁ n₂ : PhysicalVec3)
    (hμ : 0 ≤ μ) (he₁ : 0 ≤ ε₁) (he₂ : 0 ≤ ε₂)
    (hr₁ : ε₁ < r₁) (hr₂ : ε₂ < r₂)
    (hn₁ : ‖n₁‖ = 1) (hn₂ : ‖n₂‖ = 1)
    (hcol : n₂ = n₁ ∨ n₂ = -n₁) :
    ∃ y₁ y₂ : PhysicalVec3, ‖y₁ - r₁ • n₁‖ ≤ ε₁ ∧
      ‖y₂ - r₂ • n₂‖ ≤ ε₂ ∧
      ‖physicalIndependentDifferentialAccelerationError μ
        (r₁ • n₁) (r₂ • n₂) y₁ y₂‖ =
        newtonianAccelerationBallRadius μ ε₁ (r₁ • n₁) +
        newtonianAccelerationBallRadius μ ε₂ (r₂ • n₂) +
        ‖newtonianAccelerationErrorBallShift μ r₁ ε₁ • n₁ -
          newtonianAccelerationErrorBallShift μ r₂ ε₂ • n₂‖ := by
  let b₁ := newtonianAccelerationErrorBallShift μ r₁ ε₁
  let b₂ := newtonianAccelerationErrorBallShift μ r₂ ε₂
  let ρ₁ := newtonianAccelerationBallRadius μ ε₁ (r₁ • n₁)
  let ρ₂ := newtonianAccelerationBallRadius μ ε₂ (r₂ • n₂)
  have hb₁ : 0 ≤ b₁ := (newtonianAccelerationErrorBallShift_sign μ r₁ ε₁ hμ he₁ hr₁).1
  have hb₂ : 0 ≤ b₂ := (newtonianAccelerationErrorBallShift_sign μ r₂ ε₂ hμ he₂ hr₂).1
  have hp₁ : 0 ≤ ρ₁ := newtonianAccelerationBallRadius_nonneg μ ε₁ _ hμ he₁
  have hp₂ : 0 ≤ ρ₂ := newtonianAccelerationBallRadius_nonneg μ ε₂ _ hμ he₂
  have hc₁ := physicalNewtonianAcceleration_errorBall_radial_contacts μ r₁ ε₁ n₁ he₁ hr₁ hn₁
  have hc₂ := physicalNewtonianAcceleration_errorBall_radial_contacts μ r₂ ε₂ n₂ he₂ hr₂ hn₂
  have hm₁ : physicalNewtonianAcceleration μ ((r₁ - ε₁) • n₁) -
      physicalNewtonianAcceleration μ (r₁ • n₁) = (-(ρ₁ + b₁)) • n₁ := hc₁.2.2.1
  have hm₂ : physicalNewtonianAcceleration μ ((r₂ - ε₂) • n₂) -
      physicalNewtonianAcceleration μ (r₂ • n₂) = (-(ρ₂ + b₂)) • n₂ := hc₂.2.2.1
  have hplus₁ : physicalNewtonianAcceleration μ ((r₁ + ε₁) • n₁) -
      physicalNewtonianAcceleration μ (r₁ • n₁) = (ρ₁ - b₁) • n₁ := hc₁.2.2.2
  have hplus₂ : physicalNewtonianAcceleration μ ((r₂ + ε₂) • n₂) -
      physicalNewtonianAcceleration μ (r₂ • n₂) = (ρ₂ - b₂) • n₂ := hc₂.2.2.2
  have hnorm (c : ℝ) : ‖c • n₁‖ = |c| := by
    rw [norm_smul, Real.norm_eq_abs, hn₁, mul_one]
  rcases hcol with hcol | hcol
  · rcases le_total b₁ b₂ with hb | hb
    · refine ⟨(r₁ + ε₁) • n₁, (r₂ - ε₂) • n₂, hc₁.2.1.le, hc₂.1.le, ?_⟩
      unfold physicalIndependentDifferentialAccelerationError
      rw [hm₂, hplus₁]
      change ‖(-(ρ₂ + b₂)) • n₂ - (ρ₁ - b₁) • n₁‖ =
        ρ₁ + ρ₂ + ‖b₁ • n₁ - b₂ • n₂‖
      have hvec : (-(ρ₂ + b₂)) • n₂ - (ρ₁ - b₁) • n₁ =
          (-(ρ₁ + ρ₂ + b₂ - b₁)) • n₁ := by
        rw [hcol, ← sub_smul]
        congr 1 <;> ring
      have hd : b₁ • n₁ - b₂ • n₂ = (b₁ - b₂) • n₁ := by
        rw [hcol, sub_smul]
      rw [hvec, hd, hnorm, hnorm, abs_neg, abs_of_nonneg (by linarith : 0 ≤ ρ₁ + ρ₂ + b₂ - b₁),
        abs_of_nonpos (sub_nonpos.mpr hb)]
      ring
    · refine ⟨(r₁ - ε₁) • n₁, (r₂ + ε₂) • n₂, hc₁.1.le, hc₂.2.1.le, ?_⟩
      unfold physicalIndependentDifferentialAccelerationError
      rw [hplus₂, hm₁]
      change ‖(ρ₂ - b₂) • n₂ - (-(ρ₁ + b₁)) • n₁‖ =
        ρ₁ + ρ₂ + ‖b₁ • n₁ - b₂ • n₂‖
      have hvec : (ρ₂ - b₂) • n₂ - (-(ρ₁ + b₁)) • n₁ =
          (ρ₁ + ρ₂ + b₁ - b₂) • n₁ := by
        rw [hcol, ← sub_smul]
        congr 1 <;> ring
      have hd : b₁ • n₁ - b₂ • n₂ = (b₁ - b₂) • n₁ := by
        rw [hcol, sub_smul]
      rw [hvec, hd, hnorm, hnorm, abs_of_nonneg (by linarith : 0 ≤ ρ₁ + ρ₂ + b₁ - b₂),
        abs_of_nonneg (sub_nonneg.mpr hb)]
      ring
  · refine ⟨(r₁ - ε₁) • n₁, (r₂ - ε₂) • n₂, hc₁.1.le, hc₂.1.le, ?_⟩
    unfold physicalIndependentDifferentialAccelerationError
    rw [hm₂, hm₁]
    change ‖(-(ρ₂ + b₂)) • n₂ - (-(ρ₁ + b₁)) • n₁‖ =
      ρ₁ + ρ₂ + ‖b₁ • n₁ - b₂ • n₂‖
    have hvec : (-(ρ₂ + b₂)) • n₂ - (-(ρ₁ + b₁)) • n₁ =
        (ρ₁ + ρ₂ + b₁ + b₂) • n₁ := by
      rw [hcol, smul_neg, ← neg_smul, ← sub_smul]
      congr 1 <;> ring
    have hd : b₁ • n₁ - b₂ • n₂ = (b₁ + b₂) • n₁ := by
      rw [hcol, smul_neg, sub_neg_eq_add, add_smul]
    rw [hvec, hd, hnorm, hnorm,
      abs_of_nonneg (by linarith : 0 ≤ ρ₁ + ρ₂ + b₁ + b₂),
      abs_of_nonneg (add_nonneg hb₁ hb₂)]
    ring

/-- Every position in an admissible positional ball avoids the source. -/
theorem physicalNewtonianAccelerationBall_ne_zero
    (x y : PhysicalVec3) (ε : ℝ) (her : ε < ‖x‖)
    (hy : ‖y - x‖ ≤ ε) : y ≠ 0 := by
  intro h
  subst y
  rw [zero_sub, norm_neg] at hy
  exact (not_le_of_gt her) hy

/-- Compactness of the physical positional ball, with the finite-dimensional
proper-space instance chosen explicitly rather than inferred through a product. -/
theorem physicalNewtonianAccelerationBall_isCompact
    (x : PhysicalVec3) (ε : ℝ) :
    IsCompact (Metric.closedBall x ε) := by
  letI : ProperSpace PhysicalVec3 := FiniteDimensional.proper ℝ PhysicalVec3
  exact isCompact_closedBall x ε

/-- Continuity of the actual field on each admissible closed ball.
The proof is independent of the product-space construction. -/
theorem physicalNewtonianAccelerationBall_continuousOn
    (μ ε : ℝ) (x : PhysicalVec3) (her : ε < ‖x‖) :
    ContinuousOn (physicalNewtonianAcceleration μ) (Metric.closedBall x ε) := by
  intro y hy
  have hb : ‖y - x‖ ≤ ε := by
    simpa only [Metric.mem_closedBall, dist_eq_norm] using hy
  have hy0 : y ≠ 0 :=
    physicalNewtonianAccelerationBall_ne_zero x y ε her hb
  exact (physicalNewtonianAcceleration_contDiffAt μ y hy0).continuousAt.continuousWithinAt

/-- Abstract continuity lemma: separate continuous field restrictions
produce a continuous norm of the differential residual on their product.
This proof does not unfold the physical Euclidean representation. -/
theorem continuousOn_differentialResidual_norm
    {E V : Type*} [TopologicalSpace E] [NormedAddCommGroup V]
    (g : E → V) (s t : Set E) (a b : V)
    (hs : ContinuousOn g s) (ht : ContinuousOn g t) :
    ContinuousOn (fun p : E × E => ‖(g p.2 - b) - (g p.1 - a)‖)
      (s ×ˢ t) := by
  have hfst : Set.MapsTo (Prod.fst : E × E → E) (s ×ˢ t) s :=
    fun p hp => hp.1
  have hsnd : Set.MapsTo (Prod.snd : E × E → E) (s ×ˢ t) t :=
    fun p hp => hp.2
  have h₁ : ContinuousOn (fun p : E × E => g p.1) (s ×ˢ t) :=
    hs.comp' continuous_fst.continuousOn hfst
  have h₂ : ContinuousOn (fun p : E × E => g p.2) (s ×ˢ t) :=
    ht.comp' continuous_snd.continuousOn hsnd
  exact ((h₂.sub continuousOn_const).sub (h₁.sub continuousOn_const)).norm

/-- Extreme-value principle for the norm of a differential residual.
The two compact sets and the two continuity hypotheses are explicit;
no finite-dimensional norm representation is used in this proof. -/
theorem compact_differentialResidual_norm_exists_max
    {E V : Type*} [TopologicalSpace E] [NormedAddCommGroup V]
    (g : E → V) (s t : Set E) (a b : V)
    (hs : IsCompact s) (ht : IsCompact t)
    (hns : s.Nonempty) (hnt : t.Nonempty)
    (hcs : ContinuousOn g s) (hct : ContinuousOn g t) :
    ∃ y₁ ∈ s, ∃ y₂ ∈ t, ∀ z₁ ∈ s, ∀ z₂ ∈ t,
      ‖(g z₂ - b) - (g z₁ - a)‖ ≤ ‖(g y₂ - b) - (g y₁ - a)‖ := by
  obtain ⟨u, hu⟩ := hns
  obtain ⟨v, hv⟩ := hnt
  have hne : (s ×ˢ t).Nonempty := ⟨(u, v), ⟨hu, hv⟩⟩
  have hc : IsCompact (s ×ˢ t) := hs.prod ht
  have hf := continuousOn_differentialResidual_norm g s t a b hcs hct
  obtain ⟨p, hp, hmax⟩ := hc.exists_isMaxOn hne hf
  refine ⟨p.1, hp.1, p.2, hp.2, ?_⟩
  intro z₁ hz₁ z₂ hz₂
  exact hmax (show (z₁, z₂) ∈ s ×ˢ t from ⟨hz₁, hz₂⟩)

/-- Membership in a positional ball in the physical norm, isolated to
avoid repeatedly reducing the metric representation in the final proof. -/
theorem physicalNewtonianAccelerationBall_mem_iff
    (x y : PhysicalVec3) (ε : ℝ) :
    y ∈ Metric.closedBall x ε ↔ ‖y - x‖ ≤ ε := by
  rw [Metric.mem_closedBall, dist_eq_norm]

-- A finite local elaboration allowance for the specialization only.
set_option maxHeartbeats 1000000 in
/-- The maximum differential error over the full product of two
admissible closed positional balls is attained. The proof uses
compactness in finite-dimensional physical Euclidean space and
continuity away from the source, not a supplied maximizer. -/
theorem physicalIndependentDifferentialAccelerationError_exists_max
    (μ ε₁ ε₂ : ℝ) (x₁ x₂ : PhysicalVec3)
    (he₁ : 0 ≤ ε₁) (he₂ : 0 ≤ ε₂)
    (hr₁ : ε₁ < ‖x₁‖) (hr₂ : ε₂ < ‖x₂‖) :
    ∃ y₁ y₂ : PhysicalVec3, ‖y₁ - x₁‖ ≤ ε₁ ∧ ‖y₂ - x₂‖ ≤ ε₂ ∧
      ∀ z₁ z₂ : PhysicalVec3, ‖z₁ - x₁‖ ≤ ε₁ → ‖z₂ - x₂‖ ≤ ε₂ →
        ‖physicalIndependentDifferentialAccelerationError μ x₁ x₂ z₁ z₂‖ ≤
        ‖physicalIndependentDifferentialAccelerationError μ x₁ x₂ y₁ y₂‖ := by
  let s : Set PhysicalVec3 := Metric.closedBall x₁ ε₁
  let t : Set PhysicalVec3 := Metric.closedBall x₂ ε₂
  have hns : s.Nonempty := by
    exact ⟨x₁, Metric.mem_closedBall_self he₁⟩
  have hnt : t.Nonempty := by
    exact ⟨x₂, Metric.mem_closedBall_self he₂⟩
  have hcs : ContinuousOn (physicalNewtonianAcceleration μ) s :=
    physicalNewtonianAccelerationBall_continuousOn μ ε₁ x₁ hr₁
  have hct : ContinuousOn (physicalNewtonianAcceleration μ) t :=
    physicalNewtonianAccelerationBall_continuousOn μ ε₂ x₂ hr₂
  obtain ⟨y₁, hy₁, y₂, hy₂, hmax⟩ :=
    compact_differentialResidual_norm_exists_max
      (physicalNewtonianAcceleration μ) s t
      (physicalNewtonianAcceleration μ x₁) (physicalNewtonianAcceleration μ x₂)
      (physicalNewtonianAccelerationBall_isCompact x₁ ε₁)
      (physicalNewtonianAccelerationBall_isCompact x₂ ε₂) hns hnt hcs hct
  refine ⟨y₁, y₂, (physicalNewtonianAccelerationBall_mem_iff x₁ y₁ ε₁).mp hy₁,
    (physicalNewtonianAccelerationBall_mem_iff x₂ y₂ ε₂).mp hy₂, ?_⟩
  intro z₁ z₂ hz₁ hz₂
  unfold physicalIndependentDifferentialAccelerationError
  exact hmax z₁ ((physicalNewtonianAccelerationBall_mem_iff x₁ z₁ ε₁).mpr hz₁)
    z₂ ((physicalNewtonianAccelerationBall_mem_iff x₂ z₂ ε₂).mpr hz₂)

/-- Explicit geometry-dependent upper bound, named for use in maximum
and enclosure statements. -/
noncomputable def newtonianDifferentialErrorUpper
    (μ r₁ r₂ ε₁ ε₂ : ℝ) (n₁ n₂ : PhysicalVec3) : ℝ :=
  newtonianAccelerationBallRadius μ ε₁ (r₁ • n₁) +
    newtonianAccelerationBallRadius μ ε₂ (r₂ • n₂) +
    ‖newtonianAccelerationErrorBallShift μ r₁ ε₁ • n₁ -
      newtonianAccelerationErrorBallShift μ r₂ ε₂ • n₂‖

/-- Existence of an attained maximum with the exact equality
classification for the full independent product. In noncollinear
configurations the maximum itself is strictly smaller than U. -/
theorem physicalIndependentDifferentialAccelerationError_max_classification
    (μ r₁ r₂ ε₁ ε₂ : ℝ) (n₁ n₂ : PhysicalVec3)
    (hμ : 0 < μ) (he₁ : 0 < ε₁) (he₂ : 0 < ε₂)
    (hr₁ : ε₁ < r₁) (hr₂ : ε₂ < r₂)
    (hn₁ : ‖n₁‖ = 1) (hn₂ : ‖n₂‖ = 1) :
    let U := newtonianDifferentialErrorUpper μ r₁ r₂ ε₁ ε₂ n₁ n₂
    ∃ y₁ y₂ : PhysicalVec3, ‖y₁ - r₁ • n₁‖ ≤ ε₁ ∧
      ‖y₂ - r₂ • n₂‖ ≤ ε₂ ∧
      let S := ‖physicalIndependentDifferentialAccelerationError μ
        (r₁ • n₁) (r₂ • n₂) y₁ y₂‖
      (∀ z₁ z₂ : PhysicalVec3, ‖z₁ - r₁ • n₁‖ ≤ ε₁ →
        ‖z₂ - r₂ • n₂‖ ≤ ε₂ →
        ‖physicalIndependentDifferentialAccelerationError μ
          (r₁ • n₁) (r₂ • n₂) z₁ z₂‖ ≤ S) ∧
      S ≤ U ∧
      (S = U ↔ n₂ = n₁ ∨ n₂ = -n₁) ∧
      (n₂ ≠ n₁ → n₂ ≠ -n₁ → S < U) := by
  dsimp only
  have hs₁ : ε₁ < ‖r₁ • n₁‖ := by
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos (he₁.trans hr₁), hn₁, mul_one]
    exact hr₁
  have hs₂ : ε₂ < ‖r₂ • n₂‖ := by
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos (he₂.trans hr₂), hn₂, mul_one]
    exact hr₂
  obtain ⟨y₁, y₂, hy₁, hy₂, hmax⟩ :=
    physicalIndependentDifferentialAccelerationError_exists_max μ ε₁ ε₂
      (r₁ • n₁) (r₂ • n₂) he₁.le he₂.le hs₁ hs₂
  let S := ‖physicalIndependentDifferentialAccelerationError μ
    (r₁ • n₁) (r₂ • n₂) y₁ y₂‖
  let U := newtonianDifferentialErrorUpper μ r₁ r₂ ε₁ ε₂ n₁ n₂
  have hSU : S ≤ U :=
    physicalIndependentDifferentialAccelerationError_le μ r₁ r₂ ε₁ ε₂
      n₁ n₂ y₁ y₂ hμ.le he₁.le he₂.le hr₁ hr₂ hn₁ hn₂ hy₁ hy₂
  have hiff : S = U ↔ n₂ = n₁ ∨ n₂ = -n₁ := by
    constructor
    · intro heq
      exact physicalIndependentDifferentialAccelerationError_eq_imp_collinear
        μ r₁ r₂ ε₁ ε₂ n₁ n₂ y₁ y₂ hμ he₁ he₂ hr₁ hr₂ hn₁ hn₂ hy₁ hy₂ heq
    · intro hcol
      obtain ⟨z₁, z₂, hz₁, hz₂, heq⟩ :=
        physicalIndependentDifferentialAccelerationError_collinear_attains
          μ r₁ r₂ ε₁ ε₂ n₁ n₂ hμ.le he₁.le he₂.le hr₁ hr₂ hn₁ hn₂ hcol
      have hh := hmax z₁ z₂ hz₁ hz₂
      rw [heq] at hh
      exact le_antisymm hSU hh
  refine ⟨y₁, y₂, hy₁, hy₂, hmax, hSU, hiff, ?_⟩
  intro h₁ h₂
  exact lt_of_le_of_ne hSU (fun h => (hiff.mp h).elim h₁ h₂)

/-- The upper expression has its two closed collinear forms. -/
theorem newtonianDifferentialErrorUpper_collinear_forms
    (μ r₁ r₂ ε₁ ε₂ : ℝ) (n₁ n₂ : PhysicalVec3)
    (hμ : 0 ≤ μ) (he₁ : 0 ≤ ε₁) (he₂ : 0 ≤ ε₂)
    (hr₁ : ε₁ < r₁) (hr₂ : ε₂ < r₂)
    (hn₁ : ‖n₁‖ = 1) :
    let U := newtonianDifferentialErrorUpper μ r₁ r₂ ε₁ ε₂ n₁ n₂
    let ρ₁ := newtonianAccelerationBallRadius μ ε₁ (r₁ • n₁)
    let ρ₂ := newtonianAccelerationBallRadius μ ε₂ (r₂ • n₂)
    let b₁ := newtonianAccelerationErrorBallShift μ r₁ ε₁
    let b₂ := newtonianAccelerationErrorBallShift μ r₂ ε₂
    (n₂ = n₁ → U = ρ₁ + ρ₂ + |b₁ - b₂|) ∧
      (n₂ = -n₁ → U = ρ₁ + ρ₂ + b₁ + b₂) := by
  dsimp only
  let b₁ := newtonianAccelerationErrorBallShift μ r₁ ε₁
  let b₂ := newtonianAccelerationErrorBallShift μ r₂ ε₂
  have hb₁ : 0 ≤ b₁ := (newtonianAccelerationErrorBallShift_sign μ r₁ ε₁ hμ he₁ hr₁).1
  have hb₂ : 0 ≤ b₂ := (newtonianAccelerationErrorBallShift_sign μ r₂ ε₂ hμ he₂ hr₂).1
  unfold newtonianDifferentialErrorUpper
  constructor
  · intro h
    have hd : b₁ • n₁ - b₂ • n₂ = (b₁ - b₂) • n₁ := by rw [h, sub_smul]
    change _ + _ + ‖b₁ • n₁ - b₂ • n₂‖ = _ + _ + |b₁ - b₂|
    rw [hd, norm_smul, Real.norm_eq_abs, hn₁, mul_one]
  · intro h
    have hd : b₁ • n₁ - b₂ • n₂ = (b₁ + b₂) • n₁ := by
      rw [h, smul_neg, sub_neg_eq_add, add_smul]
    change _ + _ + ‖b₁ • n₁ - b₂ • n₂‖ = _ + _ + b₁ + b₂
    rw [hd, norm_smul, Real.norm_eq_abs, hn₁, mul_one, abs_of_nonneg (add_nonneg hb₁ hb₂)]
    ring

/-!
## Four-contact enclosure and quantitative near-alignment precision

The core geometry is expressed by the chords of the unit directions,
avoiding trigonometric functions in the main estimate.
-/

/-- Exact dimensionless ratio of the inward shift to the positive radius. -/
theorem newtonianAccelerationErrorBallShift_div_radius
    (μ r ε : ℝ) (n : PhysicalVec3)
    (hμ : 0 < μ) (hε : 0 < ε) (her : ε < r) (hn : ‖n‖ = 1) :
    newtonianAccelerationErrorBallShift μ r ε /
      newtonianAccelerationBallRadius μ ε (r • n) =
      ε * (3 * r ^ 2 - ε ^ 2) / (2 * r ^ 3) := by
  have hr : 0 < r := hε.trans her
  have hk : r ^ 2 - ε ^ 2 ≠ 0 := by
    have hh := mul_pos (sub_pos.mpr her) (show 0 < r + ε by positivity)
    nlinarith
  have hx : ‖r • n‖ = r := by
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos hr, hn, mul_one]
  unfold newtonianAccelerationErrorBallShift newtonianAccelerationBallRadius
  rw [hx]
  field_simp [ne_of_gt hμ, ne_of_gt hε, ne_of_gt hr, hk] <;> ring

/-- The outward radial contact has positive magnitude in the
nondegenerate case: the inward shift is strictly smaller than the radius. -/
theorem newtonianAccelerationErrorBallShift_lt_radius
    (μ r ε : ℝ) (n : PhysicalVec3)
    (hμ : 0 < μ) (hε : 0 < ε) (her : ε < r) (hn : ‖n‖ = 1) :
    newtonianAccelerationErrorBallShift μ r ε <
      newtonianAccelerationBallRadius μ ε (r • n) := by
  have hr : 0 < r := hε.trans her
  have hx : ‖r • n‖ = r := by
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos hr, hn, mul_one]
  have hs : ε < ‖r • n‖ := by rw [hx]; exact her
  have hp := newtonianAccelerationBallRadius_pos μ ε (r • n) hμ hε hs
  have hratio := newtonianAccelerationErrorBallShift_div_radius μ r ε n hμ hε her hn
  have hsub : 0 < r - ε := sub_pos.mpr her
  have hfactor : 0 < (r - ε) ^ 2 * (2 * r + ε) := by positivity
  have hlt : ε * (3 * r ^ 2 - ε ^ 2) < 2 * r ^ 3 := by
    nlinarith only [hfactor]
  have hq : ε * (3 * r ^ 2 - ε ^ 2) / (2 * r ^ 3) < 1 :=
    (div_lt_iff₀ (by positivity : 0 < 2 * r ^ 3)).2 (by simpa using hlt)
  have hh : newtonianAccelerationErrorBallShift μ r ε /
      newtonianAccelerationBallRadius μ ε (r • n) < 1 := hratio.trans_lt hq
  simpa only [one_mul] using (div_lt_iff₀ hp).mp hh

/-- Weighted radial sum lower bound in half-chord form. -/
theorem physicalWeightedRadial_sum_lower
    (a b : ℝ) (n m : PhysicalVec3)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hn : ‖n‖ = 1) (hm : ‖m‖ = 1) :
    (a + b) * (‖n + m‖ / 2) ≤ ‖a • n + b • m‖ := by
  have hid : 4 * ‖a • n + b • m‖ ^ 2 -
      (a + b) ^ 2 * ‖n + m‖ ^ 2 =
      (a - b) ^ 2 * ‖n - m‖ ^ 2 := by
    rw [norm_add_sq_real, norm_add_sq_real n m, norm_sub_sq_real n m]
    simp only [norm_smul, Real.norm_eq_abs, mul_pow, sq_abs,
      real_inner_smul_left, real_inner_smul_right, hn, hm, mul_one, one_pow]
    ring
  have hh : 0 ≤ (a - b) ^ 2 * ‖n - m‖ ^ 2 := by positivity
  have hs : ((a + b) * (‖n + m‖ / 2)) ^ 2 ≤ ‖a • n + b • m‖ ^ 2 := by
    nlinarith only [hid, hh]
  have hnon : 0 ≤ (a + b) * (‖n + m‖ / 2) := by positivity
  by_contra! h
  have hp := mul_pos (sub_pos.mpr h)
    (show 0 < (a + b) * (‖n + m‖ / 2) + ‖a • n + b • m‖ by
      linarith [norm_nonneg (a • n + b • m)])
  nlinarith only [hp, hs]

/-- Difference of nonnegative radial shifts bounded by the aligned
difference and a chord correction involving only the smaller shift. -/
theorem physicalRadialShift_sub_norm_le
    (b₁ b₂ : ℝ) (n₁ n₂ : PhysicalVec3)
    (hb₁ : 0 ≤ b₁) (hb₂ : 0 ≤ b₂) (hn₁ : ‖n₁‖ = 1) (hn₂ : ‖n₂‖ = 1) :
    ‖b₁ • n₁ - b₂ • n₂‖ ≤ |b₁ - b₂| + min b₁ b₂ * ‖n₁ - n₂‖ := by
  rcases le_total b₁ b₂ with h | h
  · rw [min_eq_left h]
    have heq : b₁ • n₁ - b₂ • n₂ =
        (b₁ - b₂) • n₂ + b₁ • (n₁ - n₂) := by
      rw [sub_smul, smul_sub]
      abel
    rw [heq]
    calc
      _ ≤ ‖(b₁ - b₂) • n₂‖ + ‖b₁ • (n₁ - n₂)‖ := norm_add_le _ _
      _ = _ := by
        rw [norm_smul, norm_smul, Real.norm_eq_abs, Real.norm_eq_abs, hn₂,
          mul_one, abs_of_nonneg hb₁]
  · rw [min_eq_right h]
    have heq : b₁ • n₁ - b₂ • n₂ =
        (b₁ - b₂) • n₁ + b₂ • (n₁ - n₂) := by
      rw [sub_smul, smul_sub]
      abel
    rw [heq]
    calc
      _ ≤ ‖(b₁ - b₂) • n₁‖ + ‖b₂ • (n₁ - n₂)‖ := norm_add_le _ _
      _ = _ := by
        rw [norm_smul, norm_smul, Real.norm_eq_abs, Real.norm_eq_abs, hn₁,
          mul_one, abs_of_nonneg hb₂]

/-- Largest norm of the four differences of radial contact errors. -/
noncomputable def radialContactLower
    (ρ₁ ρ₂ b₁ b₂ : ℝ) (n₁ n₂ : PhysicalVec3) : ℝ :=
  max (max ‖(ρ₁ + b₁) • n₁ - (ρ₂ + b₂) • n₂‖
           ‖(ρ₁ + b₁) • n₁ + (ρ₂ - b₂) • n₂‖)
      (max ‖(ρ₁ - b₁) • n₁ + (ρ₂ + b₂) • n₂‖
           ‖(ρ₂ - b₂) • n₂ - (ρ₁ - b₁) • n₁‖)

/-- Four-evaluation lower endpoint for the actual Newtonian residual. -/
noncomputable def newtonianDifferentialErrorLower
    (μ r₁ r₂ ε₁ ε₂ : ℝ) (n₁ n₂ : PhysicalVec3) : ℝ :=
  radialContactLower
    (newtonianAccelerationBallRadius μ ε₁ (r₁ • n₁))
    (newtonianAccelerationBallRadius μ ε₂ (r₂ • n₂))
    (newtonianAccelerationErrorBallShift μ r₁ ε₁)
    (newtonianAccelerationErrorBallShift μ r₂ ε₂) n₁ n₂

/-- The mixed radial pairs give a half-chord lower bound on the four-contact maximum. -/
theorem radialContactLower_ge_aligned_mul_halfChord
    (ρ₁ ρ₂ b₁ b₂ : ℝ) (n₁ n₂ : PhysicalVec3)
    (hb₁ : 0 ≤ b₁) (hb₂ : 0 ≤ b₂) (h₁ : b₁ ≤ ρ₁) (h₂ : b₂ ≤ ρ₂)
    (hn₁ : ‖n₁‖ = 1) (hn₂ : ‖n₂‖ = 1) :
    (ρ₁ + ρ₂ + |b₁ - b₂|) * (‖n₁ + n₂‖ / 2) ≤
      radialContactLower ρ₁ ρ₂ b₁ b₂ n₁ n₂ := by
  rcases le_total b₁ b₂ with h | h
  · rw [abs_of_nonpos (sub_nonpos.mpr h)]
    have hh := physicalWeightedRadial_sum_lower (ρ₁ - b₁) (ρ₂ + b₂) n₁ n₂
      (sub_nonneg.mpr h₁) (by linarith) hn₁ hn₂
    have heq : ρ₁ + ρ₂ + -(b₁ - b₂) = (ρ₁ - b₁) + (ρ₂ + b₂) := by ring
    rw [heq]
    apply hh.trans
    unfold radialContactLower
    exact le_trans (le_max_left _ _) (le_max_right _ _)
  · rw [abs_of_nonneg (sub_nonneg.mpr h)]
    have hh := physicalWeightedRadial_sum_lower (ρ₁ + b₁) (ρ₂ - b₂) n₁ n₂
      (by linarith) (sub_nonneg.mpr h₂) hn₁ hn₂
    have heq : ρ₁ + ρ₂ + (b₁ - b₂) = (ρ₁ + b₁) + (ρ₂ - b₂) := by ring
    rw [heq]
    apply hh.trans
    unfold radialContactLower
    exact le_trans (le_max_right _ _) (le_max_left _ _)

/-- The four-contact lower endpoint is below any bound valid on the
entire independent product. -/
theorem newtonianDifferentialErrorLower_le_of_forall
    (μ r₁ r₂ ε₁ ε₂ S : ℝ) (n₁ n₂ : PhysicalVec3)
    (he₁ : 0 ≤ ε₁) (he₂ : 0 ≤ ε₂) (hr₁ : ε₁ < r₁) (hr₂ : ε₂ < r₂)
    (hn₁ : ‖n₁‖ = 1) (hn₂ : ‖n₂‖ = 1)
    (hmax : ∀ y₁ y₂ : PhysicalVec3, ‖y₁ - r₁ • n₁‖ ≤ ε₁ →
      ‖y₂ - r₂ • n₂‖ ≤ ε₂ →
      ‖physicalIndependentDifferentialAccelerationError μ
        (r₁ • n₁) (r₂ • n₂) y₁ y₂‖ ≤ S) :
    newtonianDifferentialErrorLower μ r₁ r₂ ε₁ ε₂ n₁ n₂ ≤ S := by
  let ρ₁ := newtonianAccelerationBallRadius μ ε₁ (r₁ • n₁)
  let ρ₂ := newtonianAccelerationBallRadius μ ε₂ (r₂ • n₂)
  let b₁ := newtonianAccelerationErrorBallShift μ r₁ ε₁
  let b₂ := newtonianAccelerationErrorBallShift μ r₂ ε₂
  have hc₁ := physicalNewtonianAcceleration_errorBall_radial_contacts μ r₁ ε₁ n₁ he₁ hr₁ hn₁
  have hc₂ := physicalNewtonianAcceleration_errorBall_radial_contacts μ r₂ ε₂ n₂ he₂ hr₂ hn₂
  have hm₁ : physicalNewtonianAcceleration μ ((r₁ - ε₁) • n₁) -
      physicalNewtonianAcceleration μ (r₁ • n₁) = (-(ρ₁ + b₁)) • n₁ := hc₁.2.2.1
  have hm₂ : physicalNewtonianAcceleration μ ((r₂ - ε₂) • n₂) -
      physicalNewtonianAcceleration μ (r₂ • n₂) = (-(ρ₂ + b₂)) • n₂ := hc₂.2.2.1
  have hp₁ : physicalNewtonianAcceleration μ ((r₁ + ε₁) • n₁) -
      physicalNewtonianAcceleration μ (r₁ • n₁) = (ρ₁ - b₁) • n₁ := hc₁.2.2.2
  have hp₂ : physicalNewtonianAcceleration μ ((r₂ + ε₂) • n₂) -
      physicalNewtonianAcceleration μ (r₂ • n₂) = (ρ₂ - b₂) • n₂ := hc₂.2.2.2
  have h₁ := hmax ((r₁ - ε₁) • n₁) ((r₂ - ε₂) • n₂) hc₁.1.le hc₂.1.le
  have h₂ := hmax ((r₁ - ε₁) • n₁) ((r₂ + ε₂) • n₂) hc₁.1.le hc₂.2.1.le
  have h₃ := hmax ((r₁ + ε₁) • n₁) ((r₂ - ε₂) • n₂) hc₁.2.1.le hc₂.1.le
  have h₄ := hmax ((r₁ + ε₁) • n₁) ((r₂ + ε₂) • n₂) hc₁.2.1.le hc₂.2.1.le
  unfold physicalIndependentDifferentialAccelerationError at h₁ h₂ h₃ h₄
  rw [hm₂, hm₁, neg_smul, neg_smul] at h₁
  rw [hp₂, hm₁, neg_smul] at h₂
  rw [hm₂, hp₁, neg_smul] at h₃
  rw [hp₂, hp₁] at h₄
  have heq₁ : -((ρ₂ + b₂) • n₂) - -((ρ₁ + b₁) • n₁) =
      (ρ₁ + b₁) • n₁ - (ρ₂ + b₂) • n₂ := by abel
  have heq₂ : (ρ₂ - b₂) • n₂ - -((ρ₁ + b₁) • n₁) =
      (ρ₁ + b₁) • n₁ + (ρ₂ - b₂) • n₂ := by abel
  have heq₃ : -((ρ₂ + b₂) • n₂) - (ρ₁ - b₁) • n₁ =
      -((ρ₁ - b₁) • n₁ + (ρ₂ + b₂) • n₂) := by abel
  rw [heq₁] at h₁
  rw [heq₂] at h₂
  rw [heq₃, norm_neg] at h₃
  change radialContactLower ρ₁ ρ₂ b₁ b₂ n₁ n₂ ≤ S
  unfold radialContactLower
  exact max_le (max_le h₁ h₂) (max_le h₃ h₄)

/-- Arithmetic of the relative interval width. -/
theorem differentialEnclosure_relative_width_le
    (L U Q c d : ℝ) (hQ : 0 < Q) (hc : 0 < c) (hd : 0 ≤ d)
    (hL : Q * c ≤ L) (hU : U ≤ Q + d) :
    0 < L ∧ (U - L) / L ≤ (1 + d / Q) / c - 1 := by
  have hQc := mul_pos hQ hc
  have hLp := hQc.trans_le hL
  have hnum : 0 ≤ Q + d := by linarith
  have hdiv : U / L ≤ (Q + d) / (Q * c) := by
    calc
      _ ≤ (Q + d) / L := div_le_div_of_nonneg_right hU hLp.le
      _ ≤ _ := div_le_div_of_nonneg_left hnum hQc hL
  have heq₁ : (U - L) / L = U / L - 1 := by
    rw [sub_div, div_self (ne_of_gt hLp)]
  have heq₂ : (Q + d) / (Q * c) = (1 + d / Q) / c := by
    field_simp [ne_of_gt hQ, ne_of_gt hc] <;> ring
  rw [heq₂] at hdiv
  exact ⟨hLp, by rw [heq₁]; linarith⟩

/-- Quantitative four-contact enclosure at an attained maximizer.
The relative bound excludes only the opposite nominal directions. -/
theorem physicalIndependentDifferentialAccelerationError_fourContact_enclosure
    (μ r₁ r₂ ε₁ ε₂ : ℝ) (n₁ n₂ y₁ y₂ : PhysicalVec3)
    (hμ : 0 < μ) (he₁ : 0 < ε₁) (he₂ : 0 < ε₂)
    (hr₁ : ε₁ < r₁) (hr₂ : ε₂ < r₂) (hn₁ : ‖n₁‖ = 1) (hn₂ : ‖n₂‖ = 1)
    (hy₁ : ‖y₁ - r₁ • n₁‖ ≤ ε₁) (hy₂ : ‖y₂ - r₂ • n₂‖ ≤ ε₂)
    (hmax : ∀ z₁ z₂ : PhysicalVec3, ‖z₁ - r₁ • n₁‖ ≤ ε₁ →
      ‖z₂ - r₂ • n₂‖ ≤ ε₂ →
      ‖physicalIndependentDifferentialAccelerationError μ
        (r₁ • n₁) (r₂ • n₂) z₁ z₂‖ ≤
      ‖physicalIndependentDifferentialAccelerationError μ
        (r₁ • n₁) (r₂ • n₂) y₁ y₂‖) :
    let S := ‖physicalIndependentDifferentialAccelerationError μ (r₁ • n₁) (r₂ • n₂) y₁ y₂‖
    let L := newtonianDifferentialErrorLower μ r₁ r₂ ε₁ ε₂ n₁ n₂
    let U := newtonianDifferentialErrorUpper μ r₁ r₂ ε₁ ε₂ n₁ n₂
    let b₁ := newtonianAccelerationErrorBallShift μ r₁ ε₁
    let b₂ := newtonianAccelerationErrorBallShift μ r₂ ε₂
    let Q := newtonianAccelerationBallRadius μ ε₁ (r₁ • n₁) +
      newtonianAccelerationBallRadius μ ε₂ (r₂ • n₂) + |b₁ - b₂|
    let c := ‖n₁ + n₂‖ / 2
    let d := min b₁ b₂ * ‖n₁ - n₂‖
    L ≤ S ∧ S ≤ U ∧ 0 < Q ∧ Q * c ≤ L ∧ U ≤ Q + d ∧
      (n₁ + n₂ ≠ 0 → 0 < L ∧ (U - L) / L ≤ (1 + d / Q) / c - 1) := by
  dsimp only
  let S := ‖physicalIndependentDifferentialAccelerationError μ (r₁ • n₁) (r₂ • n₂) y₁ y₂‖
  let L := newtonianDifferentialErrorLower μ r₁ r₂ ε₁ ε₂ n₁ n₂
  let U := newtonianDifferentialErrorUpper μ r₁ r₂ ε₁ ε₂ n₁ n₂
  let b₁ := newtonianAccelerationErrorBallShift μ r₁ ε₁
  let b₂ := newtonianAccelerationErrorBallShift μ r₂ ε₂
  let ρ₁ := newtonianAccelerationBallRadius μ ε₁ (r₁ • n₁)
  let ρ₂ := newtonianAccelerationBallRadius μ ε₂ (r₂ • n₂)
  let Q := ρ₁ + ρ₂ + |b₁ - b₂|
  let c := ‖n₁ + n₂‖ / 2
  let d := min b₁ b₂ * ‖n₁ - n₂‖
  have hL : L ≤ S := newtonianDifferentialErrorLower_le_of_forall
    μ r₁ r₂ ε₁ ε₂ S n₁ n₂ he₁.le he₂.le hr₁ hr₂ hn₁ hn₂ hmax
  have hU : S ≤ U := physicalIndependentDifferentialAccelerationError_le
    μ r₁ r₂ ε₁ ε₂ n₁ n₂ y₁ y₂ hμ.le he₁.le he₂.le hr₁ hr₂ hn₁ hn₂ hy₁ hy₂
  have hb₁ : 0 ≤ b₁ := (newtonianAccelerationErrorBallShift_sign μ r₁ ε₁ hμ.le he₁.le hr₁).1
  have hb₂ : 0 ≤ b₂ := (newtonianAccelerationErrorBallShift_sign μ r₂ ε₂ hμ.le he₂.le hr₂).1
  have hbr₁ : b₁ < ρ₁ := newtonianAccelerationErrorBallShift_lt_radius μ r₁ ε₁ n₁ hμ he₁ hr₁ hn₁
  have hbr₂ : b₂ < ρ₂ := newtonianAccelerationErrorBallShift_lt_radius μ r₂ ε₂ n₂ hμ he₂ hr₂ hn₂
  have hQ : 0 < Q := by
    dsimp only [Q]
    linarith [abs_nonneg (b₁ - b₂)]
  have hLc : Q * c ≤ L :=
    radialContactLower_ge_aligned_mul_halfChord ρ₁ ρ₂ b₁ b₂ n₁ n₂ hb₁ hb₂ hbr₁.le hbr₂.le hn₁ hn₂
  have hUc : U ≤ Q + d := by
    have hh := physicalRadialShift_sub_norm_le b₁ b₂ n₁ n₂ hb₁ hb₂ hn₁ hn₂
    change ρ₁ + ρ₂ + ‖b₁ • n₁ - b₂ • n₂‖ ≤
      (ρ₁ + ρ₂ + |b₁ - b₂|) + min b₁ b₂ * ‖n₁ - n₂‖
    linarith
  refine ⟨hL, hU, hQ, hLc, hUc, ?_⟩
  intro hn
  have hc : 0 < c := by
    dsimp only [c]
    exact div_pos (norm_pos_iff.mpr hn) (by norm_num)
  have hd : 0 ≤ d := by
    dsimp only [d]
    exact mul_nonneg (le_min hb₁ hb₂) (norm_nonneg _)
  exact differentialEnclosure_relative_width_le L U Q c d hQ hc hd hLc hUc

/-- Selected single-body geometry: actual inclusion, quantitative
minimality and uniqueness, and an attained diameter. -/
theorem physicalNewtonianAccelerationBall_sharp
    (μ r ε : ℝ) (n : PhysicalVec3)
    (hμ : 0 ≤ μ) (hε : 0 ≤ ε) (her : ε < r) (hn : ‖n‖ = 1) :
    let x := r • n
    let C := newtonianAccelerationBallCenter μ ε x
    let ρ := newtonianAccelerationBallRadius μ ε x
    (∀ y : PhysicalVec3, ‖y - x‖ ≤ ε →
      ‖physicalNewtonianAcceleration μ y - C‖ ≤ ρ) ∧
    (∀ Z : PhysicalVec3, ∀ s : ℝ,
      (∀ y : PhysicalVec3, ‖y - x‖ ≤ ε →
        ‖physicalNewtonianAcceleration μ y - Z‖ ≤ s) →
      ρ ^ 2 + ‖C - Z‖ ^ 2 ≤ s ^ 2 ∧ ρ ≤ s ∧ (s = ρ → Z = C)) ∧
    (∀ y z : PhysicalVec3, ‖y - x‖ ≤ ε → ‖z - x‖ ≤ ε →
      ‖physicalNewtonianAcceleration μ y -
        physicalNewtonianAcceleration μ z‖ ≤ 2 * ρ) ∧
    (∃ y z : PhysicalVec3, ‖y - x‖ ≤ ε ∧ ‖z - x‖ ≤ ε ∧
      ‖physicalNewtonianAcceleration μ y -
        physicalNewtonianAcceleration μ z‖ = 2 * ρ) := by
  dsimp only
  have hr : 0 < r := hε.trans_lt her
  have hx : ‖r • n‖ = r := by
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos hr, hn, mul_one]
  have hsafe : ε < ‖r • n‖ := by rw [hx]; exact her
  have hdiam := physicalNewtonianAccelerationBall_diameter μ r ε n hμ hε her hn
  refine ⟨?_, ?_, hdiam.1, hdiam.2⟩
  · intro y hy
    exact physicalNewtonianAcceleration_enclosingBall_le
      μ ε (r • n) y hμ hε hsafe hy
  · intro Z s hcover
    exact physicalNewtonianAccelerationBall_minimal μ r ε s n Z hμ hε her hn hcover

end AsteroidPairs
