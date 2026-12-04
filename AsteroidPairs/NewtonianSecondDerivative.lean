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

The subsequent development identifies the actual second Fréchet derivative
and addresses its exact induced operator norm. Global tidal-tensor and
differential-force stability are separate obligations.
-/

open scoped InnerProductSpace Topology
open Filter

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

/-!
## Exact first derivative in the physical Euclidean space

The following statements prepare the identification of the second
derivative. Unlike a separately defined tidal tensor, they differentiate
the actual physical field with respect to the physical Euclidean vector.
-/

/-- Fréchet derivative of the physical norm at a nonzero vector. -/
theorem physicalNorm_hasFDerivAt
    (r : PhysicalVec3) (hr : r ≠ 0) :
    HasFDerivAt (fun x : PhysicalVec3 => ‖x‖)
      ((1 / ‖r‖) • innerSL ℝ r) r := by
  have hn : ‖r‖ ≠ 0 := norm_ne_zero_iff.mpr hr
  let Q : PhysicalVec3 →L[ℝ] ℝ := (2 : ℕ) • innerSL ℝ r
  have hsq : HasFDerivAt (fun x : PhysicalVec3 => ‖x‖ ^ 2) Q r := by
    exact (hasStrictFDerivAt_norm_sq r).hasFDerivAt
  have hs := hsq.sqrt (pow_ne_zero 2 hn)
  have heq : (fun x : PhysicalVec3 => Real.sqrt (‖x‖ ^ 2)) =
      (fun x : PhysicalVec3 => ‖x‖) := by
    funext x
    exact Real.sqrt_sq (norm_nonneg x)
  rw [heq, Real.sqrt_sq (norm_nonneg r)] at hs
  have hmap : ((1 / (2 * ‖r‖)) • Q) =
      ((1 / ‖r‖) • innerSL ℝ r) := by
    apply ContinuousLinearMap.ext
    intro u
    simp only [Q, two_smul, ContinuousLinearMap.smul_apply,
      ContinuousLinearMap.add_apply, innerSL_apply_apply, smul_eq_mul]
    field_simp [hn] <;> ring
  rw [← hmap]
  exact hs

/-- Derivative of the scalar inverse-cube prefactor of the actual
physical acceleration, evaluated on every direction. -/
theorem physicalNewtonianRadialCoefficient_fderiv
    (μ : ℝ) (r u : PhysicalVec3) (hr : r ≠ 0) :
    (fderiv ℝ (fun x : PhysicalVec3 => -μ / ‖x‖ ^ 3) r) u =
      (3 * μ / ‖r‖ ^ 5) * ⟪r, u⟫_ℝ := by
  have hn : ‖r‖ ≠ 0 := norm_ne_zero_iff.mpr hr
  have hpow : HasDerivAt (fun t : ℝ => t ^ 3)
      (3 * ‖r‖ ^ 2) ‖r‖ := by
    simpa using (hasDerivAt_pow 3 (‖r‖))
  have hquot : HasDerivAt (fun t : ℝ => -μ / t ^ 3)
      (3 * μ / ‖r‖ ^ 4) ‖r‖ := by
    have h := (hasDerivAt_const (‖r‖) (-μ)).div hpow (pow_ne_zero 3 hn)
    convert h using 1 <;> field_simp [hn] <;> ring
  have hchain := hquot.comp_hasFDerivAt r (physicalNorm_hasFDerivAt r hr)
  have hf : fderiv ℝ (fun x : PhysicalVec3 => -μ / ‖x‖ ^ 3) r =
      (3 * μ / ‖r‖ ^ 4) • ((1 / ‖r‖) • innerSL ℝ r) := by
    simpa only [Function.comp_def] using hchain.fderiv
  rw [hf]
  simp only [ContinuousLinearMap.smul_apply, innerSL_apply_apply, smul_eq_mul]
  field_simp [hn] <;> ring

/-- Exact first Fréchet derivative of the physical Newtonian field
on an arbitrary vector, in Euclidean rather than Cartesian normed space. -/
theorem physicalNewtonianAcceleration_fderiv_full
    (μ : ℝ) (r u : PhysicalVec3) (hr : r ≠ 0) :
    (fderiv ℝ (physicalNewtonianAcceleration μ) r) u =
      (-μ / ‖r‖ ^ 3) • u +
        ((3 * μ / ‖r‖ ^ 5) * ⟪r, u⟫_ℝ) • r := by
  have hn : ‖r‖ ≠ 0 := norm_ne_zero_iff.mpr hr
  have hpow : HasDerivAt (fun t : ℝ => t ^ 3)
      (3 * ‖r‖ ^ 2) ‖r‖ := by
    simpa using (hasDerivAt_pow 3 (‖r‖))
  have hquot : HasDerivAt (fun t : ℝ => -μ / t ^ 3)
      (3 * μ / ‖r‖ ^ 4) ‖r‖ := by
    have h := (hasDerivAt_const (‖r‖) (-μ)).div hpow (pow_ne_zero 3 hn)
    convert h using 1 <;> field_simp [hn] <;> ring
  have hchain := hquot.comp_hasFDerivAt r (physicalNorm_hasFDerivAt r hr)
  have hc : DifferentiableAt ℝ (fun x : PhysicalVec3 => -μ / ‖x‖ ^ 3) r := by
    simpa only [Function.comp_def] using hchain.differentiableAt
  have hidF : HasFDerivAt (fun x : PhysicalVec3 => x)
      (ContinuousLinearMap.id ℝ PhysicalVec3) r :=
    hasFDerivAt_id r
  have hid : DifferentiableAt ℝ (fun x : PhysicalVec3 => x) r :=
    hidF.differentiableAt
  have heq : physicalNewtonianAcceleration μ =
      (fun x : PhysicalVec3 => (-μ / ‖x‖ ^ 3) • x) := by
    funext x
    exact physicalNewtonianAcceleration_eq_smul μ x
  rw [heq, fderiv_fun_smul hc hid, hidF.fderiv]
  simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply,
    ContinuousLinearMap.id_apply, ContinuousLinearMap.smulRight_apply]
  rw [physicalNewtonianRadialCoefficient_fderiv μ r u hr]

/-!
## Differentiation of the actual physical tidal operator

The nested Fréchet derivative is taken in continuous-linear-map spaces.
The inner evaluation direction is fixed while the observation point varies.
The C² result supplies differentiability of the actual first derivative,
so differentiating an evaluated Jacobian is not a substitute for an
unproved derivative of the operator itself.
-/

/-- Derivative of the inverse-fifth coefficient in the first derivative. -/
theorem physicalNewtonianInverseFifth_hasFDerivAt
    (μ : ℝ) (r : PhysicalVec3) (hr : r ≠ 0) :
    HasFDerivAt (fun x : PhysicalVec3 => 3 * μ / ‖x‖ ^ 5)
      ((-15 * μ / ‖r‖ ^ 7) • innerSL ℝ r) r := by
  have hn : ‖r‖ ≠ 0 := norm_ne_zero_iff.mpr hr
  have hpow : HasDerivAt (fun t : ℝ => t ^ 5)
      (5 * ‖r‖ ^ 4) ‖r‖ := by
    simpa using (hasDerivAt_pow 5 (‖r‖))
  have hquot : HasDerivAt (fun t : ℝ => 3 * μ / t ^ 5)
      (-15 * μ / ‖r‖ ^ 6) ‖r‖ := by
    have h := (hasDerivAt_const (‖r‖) (3 * μ)).div hpow (pow_ne_zero 5 hn)
    convert h using 1 <;> field_simp [hn] <;> ring
  have hchain := hquot.comp_hasFDerivAt r (physicalNorm_hasFDerivAt r hr)
  have heq : ((-15 * μ / ‖r‖ ^ 6) • ((1 / ‖r‖) • innerSL ℝ r)) =
      ((-15 * μ / ‖r‖ ^ 7) • innerSL ℝ r) := by
    apply ContinuousLinearMap.ext
    intro v
    simp only [ContinuousLinearMap.smul_apply, innerSL_apply_apply, smul_eq_mul]
    field_simp [hn] <;> ring
  simpa only [Function.comp_def, heq] using hchain

/-- The first derivative, as a map into continuous linear operators,
is itself differentiable at every nonsingular physical position. -/
theorem physicalNewtonianAcceleration_fderiv_differentiableAt
    (μ : ℝ) (r : PhysicalVec3) (hr : r ≠ 0) :
    DifferentiableAt ℝ (fderiv ℝ (physicalNewtonianAcceleration μ)) r := by
  have h : ContDiffAt ℝ 1 (fderiv ℝ (physicalNewtonianAcceleration μ)) r :=
    (physicalNewtonianAcceleration_contDiffAt_two μ r hr).fderiv_right
      (by norm_num)
  exact h.differentiableAt_one

/-- Evaluation of the true second Fréchet derivative agrees with
differentiation of the first derivative evaluated on a fixed input. -/
theorem physicalNewtonianAcceleration_secondFDeriv_eval
    (μ : ℝ) (r u v : PhysicalVec3) (hr : r ≠ 0) :
    (fderiv ℝ (fun x : PhysicalVec3 =>
      (fderiv ℝ (physicalNewtonianAcceleration μ) x) u) r) v =
      ((fderiv ℝ (fderiv ℝ (physicalNewtonianAcceleration μ)) r) v) u := by
  have hd := physicalNewtonianAcceleration_fderiv_differentiableAt μ r hr
  have hc : HasFDerivAt (fun _ : PhysicalVec3 => u)
      (0 : PhysicalVec3 →L[ℝ] PhysicalVec3) r := hasFDerivAt_const u r
  have h := hd.hasFDerivAt.clm_apply hc
  rw [h.fderiv]
  simp

/-- Differentiate the actual evaluated Jacobian on the nonsingular
domain. Keep the two input directions independent. -/
theorem physicalNewtonianAcceleration_fderiv_apply_fderiv
    (μ : ℝ) (r u v : PhysicalVec3) (hr : r ≠ 0) :
    (fderiv ℝ (fun x : PhysicalVec3 =>
      (fderiv ℝ (physicalNewtonianAcceleration μ) x) u) r) v =
      ((3 * μ / ‖r‖ ^ 5) * ⟪r, v⟫_ℝ) • u +
      (((3 * μ / ‖r‖ ^ 5) * ⟪r, u⟫_ℝ) • v +
        ((3 * μ / ‖r‖ ^ 5) * ⟪u, v⟫_ℝ +
          ⟪r, u⟫_ℝ * ((-15 * μ / ‖r‖ ^ 7) * ⟪r, v⟫_ℝ)) • r) := by
  have hn : ‖r‖ ≠ 0 := norm_ne_zero_iff.mpr hr
  have hpow : HasDerivAt (fun t : ℝ => t ^ 3)
      (3 * ‖r‖ ^ 2) ‖r‖ := by
    simpa using (hasDerivAt_pow 3 (‖r‖))
  have hquot : HasDerivAt (fun t : ℝ => -μ / t ^ 3)
      (3 * μ / ‖r‖ ^ 4) ‖r‖ := by
    have h := (hasDerivAt_const (‖r‖) (-μ)).div hpow (pow_ne_zero 3 hn)
    convert h using 1 <;> field_simp [hn] <;> ring
  have hchain := hquot.comp_hasFDerivAt r (physicalNorm_hasFDerivAt r hr)
  have hcoefeq : ((3 * μ / ‖r‖ ^ 4) • ((1 / ‖r‖) • innerSL ℝ r)) =
      ((3 * μ / ‖r‖ ^ 5) • innerSL ℝ r) := by
    apply ContinuousLinearMap.ext
    intro w
    simp only [ContinuousLinearMap.smul_apply, innerSL_apply_apply, smul_eq_mul]
    field_simp [hn] <;> ring
  have h3 : HasFDerivAt (fun x : PhysicalVec3 => -μ / ‖x‖ ^ 3)
      ((3 * μ / ‖r‖ ^ 5) • innerSL ℝ r) r := by
    simpa only [Function.comp_def, hcoefeq] using hchain
  have h5 := physicalNewtonianInverseFifth_hasFDerivAt μ r hr
  have heq : (fun x : PhysicalVec3 => ⟪x, u⟫_ℝ) =
      (innerSL ℝ u : PhysicalVec3 → ℝ) := by
    funext x
    rw [innerSL_apply_apply, real_inner_comm]
  have hi : HasFDerivAt (fun x : PhysicalVec3 => ⟪x, u⟫_ℝ)
      (innerSL ℝ u) r := by
    rw [heq]
    exact (innerSL ℝ u).hasFDerivAt
  have hid : HasFDerivAt (fun x : PhysicalVec3 => x)
      (ContinuousLinearMap.id ℝ PhysicalVec3) r := hasFDerivAt_id r
  have hmul := h5.mul hi
  have hsum := (h3.smul_const u).add (hmul.smul hid)
  have hsafe : ∀ᶠ x in 𝓝 r, x ≠ (0 : PhysicalVec3) :=
    (continuousAt_id : ContinuousAt (fun x : PhysicalVec3 => x) r).eventually_ne hr
  have hlocal :
      (fun x : PhysicalVec3 => (fderiv ℝ (physicalNewtonianAcceleration μ) x) u)
        =ᶠ[𝓝 r] (fun x : PhysicalVec3 =>
          (-μ / ‖x‖ ^ 3) • u + ((3 * μ / ‖x‖ ^ 5) * ⟪x, u⟫_ℝ) • x) := by
    filter_upwards [hsafe] with x hx
    exact physicalNewtonianAcceleration_fderiv_full μ x u hx
  have hactual := hsum.congr_of_eventuallyEq hlocal
  rw [hactual.fderiv]
  simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply,
    ContinuousLinearMap.smulRight_apply, ContinuousLinearMap.id_apply,
    innerSL_apply_apply, smul_eq_mul, Pi.mul_apply]

/-- Exact nested second Fréchet derivative on arbitrary physical
Euclidean inputs at a nonzero source-relative position. -/
theorem physicalNewtonianAcceleration_secondFDeriv_full
    (μ : ℝ) (r u v : PhysicalVec3) (hr : r ≠ 0) :
    ((fderiv ℝ (fderiv ℝ (physicalNewtonianAcceleration μ)) r) v) u =
      ((3 * μ / ‖r‖ ^ 5) * ⟪r, v⟫_ℝ) • u +
      (((3 * μ / ‖r‖ ^ 5) * ⟪r, u⟫_ℝ) • v +
        ((3 * μ / ‖r‖ ^ 5) * ⟪u, v⟫_ℝ +
          ⟪r, u⟫_ℝ * ((-15 * μ / ‖r‖ ^ 7) * ⟪r, v⟫_ℝ)) • r) := by
  rw [← physicalNewtonianAcceleration_secondFDeriv_eval μ r u v hr]
  exact physicalNewtonianAcceleration_fderiv_apply_fderiv μ r u v hr

/-!
## Sharp operator norm of the actual second derivative

Use the normalized diagonal geometry, symmetry, bilinearity, and the
Euclidean parallelogram identity. The norm on nested continuous linear
maps is exactly the induced bilinear operator norm.
-/

/-- Normalization preserves a unit physical direction. -/
theorem physicalUnitDirection_norm (r : PhysicalVec3) (hr : r ≠ 0) :
    ‖‖r‖⁻¹ • r‖ = 1 := by
  have hn : ‖r‖ ≠ 0 := norm_ne_zero_iff.mpr hr
  rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (inv_nonneg.mpr (norm_nonneg r))]
  exact inv_mul_cancel₀ hn

/-- Identify the actual unit diagonal with the previously proved
dimensionless geometric expression. -/
theorem physicalNewtonianAcceleration_secondFDeriv_diagonal
    (μ : ℝ) (r u : PhysicalVec3) (hr : r ≠ 0) (hu : ‖u‖ = 1) :
    let n := ‖r‖⁻¹ • r
    let a := ⟪n, u⟫_ℝ
    ((fderiv ℝ (fderiv ℝ (physicalNewtonianAcceleration μ)) r) u) u =
      (3 * μ / ‖r‖ ^ 4) • ((2 * a) • u + (1 - 5 * a ^ 2) • n) := by
  dsimp only
  rw [physicalNewtonianAcceleration_secondFDeriv_full μ r u u hr]
  have hn : ‖r‖ ≠ 0 := norm_ne_zero_iff.mpr hr
  apply PiLp.ext
  intro i
  simp only [real_inner_smul_left, real_inner_self_eq_norm_sq, hu, one_pow,
    PiLp.add_apply, PiLp.smul_apply, smul_eq_mul]
  field_simp [hn] <;> ring

/-- The actual second derivative is symmetric in the two input
directions, by its established explicit formula. -/
theorem physicalNewtonianAcceleration_secondFDeriv_symmetric
    (μ : ℝ) (r u v : PhysicalVec3) (hr : r ≠ 0) :
    ((fderiv ℝ (fderiv ℝ (physicalNewtonianAcceleration μ)) r) u) v =
    ((fderiv ℝ (fderiv ℝ (physicalNewtonianAcceleration μ)) r) v) u := by
  rw [physicalNewtonianAcceleration_secondFDeriv_full μ r v u hr,
    physicalNewtonianAcceleration_secondFDeriv_full μ r u v hr]
  rw [real_inner_comm v u]
  apply PiLp.ext
  intro i
  simp only [PiLp.add_apply, PiLp.smul_apply, smul_eq_mul]
  ring

/-- The unit diagonal of the actual second derivative has norm at most
the sharp candidate coefficient 6μ/R⁴. -/
theorem physicalNewtonianAcceleration_secondFDeriv_diagonal_le
    (μ : ℝ) (r u : PhysicalVec3) (hμ : 0 ≤ μ) (hr : r ≠ 0)
    (hu : ‖u‖ = 1) :
    ‖((fderiv ℝ (fderiv ℝ (physicalNewtonianAcceleration μ)) r) u) u‖ ≤
      6 * μ / ‖r‖ ^ 4 := by
  rw [physicalNewtonianAcceleration_secondFDeriv_diagonal μ r u hr hu]
  have hc : 0 ≤ 3 * μ / ‖r‖ ^ 4 := by positivity
  rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg hc]
  calc
    _ ≤ (3 * μ / ‖r‖ ^ 4) * 2 :=
      mul_le_mul_of_nonneg_left
        (newtonianSecondDiagonal_norm_le_two (‖r‖⁻¹ • r) u _
          (physicalUnitDirection_norm r hr) hu rfl) hc
    _ = _ := by ring

/-- A symmetric continuous bilinear map on physical Euclidean space
has its full nested operator norm bounded by a unit-diagonal bound.
The proof uses homogeneity and polarization; there is no norm loss. -/
theorem physicalSymmetricBilinear_opNorm_le_of_diagonal
    (B : PhysicalVec3 →L[ℝ] (PhysicalVec3 →L[ℝ] PhysicalVec3))
    (C : ℝ) (hC : 0 ≤ C)
    (hsym : ∀ u v, B u v = B v u)
    (hdiag : ∀ u, ‖u‖ = 1 → ‖B u u‖ ≤ C) :
    ‖B‖ ≤ C := by
  have hdiagAll : ∀ u : PhysicalVec3, ‖B u u‖ ≤ C * ‖u‖ ^ 2 := by
    intro u
    by_cases hu : u = 0
    · simp [hu]
    · have hnu : ‖u‖ ≠ 0 := norm_ne_zero_iff.mpr hu
      let n : PhysicalVec3 := ‖u‖⁻¹ • u
      have hn : ‖n‖ = 1 := physicalUnitDirection_norm u hu
      have hrepr : ‖u‖ • n = u := by
        dsimp only [n]
        rw [smul_smul, mul_inv_cancel₀ hnu, one_smul]
      calc
        ‖B u u‖ = ‖B (‖u‖ • n) (‖u‖ • n)‖ := by rw [hrepr]
        _ = ‖u‖ ^ 2 * ‖B n n‖ := by
          simp only [map_smul, ContinuousLinearMap.smul_apply, norm_smul,
            Real.norm_eq_abs, abs_of_nonneg (norm_nonneg u)]
          ring
        _ ≤ ‖u‖ ^ 2 * C := mul_le_mul_of_nonneg_left (hdiag n hn) (sq_nonneg _)
        _ = C * ‖u‖ ^ 2 := mul_comm _ _
  have hunit : ∀ u v : PhysicalVec3, ‖u‖ = 1 → ‖v‖ = 1 →
      ‖B u v‖ ≤ C := by
    intro u v hu hv
    have hp : B (u + v) (u + v) - B (u - v) (u - v) =
        (4 : ℝ) • B u v := by
      simp only [map_add, map_sub, ContinuousLinearMap.add_apply,
        ContinuousLinearMap.sub_apply, hsym v u]
      module
    have hpar : ‖u + v‖ ^ 2 + ‖u - v‖ ^ 2 = 4 := by
      rw [norm_add_sq_real, norm_sub_sq_real, hu, hv]
      ring
    have hh : 4 * ‖B u v‖ ≤ 4 * C := by
      calc
        4 * ‖B u v‖ = ‖B (u + v) (u + v) - B (u - v) (u - v)‖ := by
          rw [hp, norm_smul]
          norm_num [Real.norm_eq_abs]
        _ ≤ ‖B (u + v) (u + v)‖ + ‖B (u - v) (u - v)‖ :=
          norm_sub_le _ _
        _ ≤ C * ‖u + v‖ ^ 2 + C * ‖u - v‖ ^ 2 :=
          add_le_add (hdiagAll (u + v)) (hdiagAll (u - v))
        _ = 4 * C := by rw [← mul_add, hpar, mul_comm]
    linarith
  apply ContinuousLinearMap.opNorm_le_of_unit_norm hC
  intro u hu
  apply ContinuousLinearMap.opNorm_le_of_unit_norm hC
  intro v hv
  exact hunit u v hu hv

/-- The radial unit input attains the diagonal estimate of the actual
second derivative, including the zero gravitational parameter case. -/
theorem physicalNewtonianAcceleration_secondFDeriv_radial_norm
    (μ : ℝ) (r : PhysicalVec3) (hμ : 0 ≤ μ) (hr : r ≠ 0) :
    let n := ‖r‖⁻¹ • r
    ‖((fderiv ℝ (fderiv ℝ (physicalNewtonianAcceleration μ)) r) n) n‖ =
      6 * μ / ‖r‖ ^ 4 := by
  dsimp only
  let n : PhysicalVec3 := ‖r‖⁻¹ • r
  have hn : ‖n‖ = 1 := physicalUnitDirection_norm r hr
  have hc : 0 ≤ 3 * μ / ‖r‖ ^ 4 := by positivity
  change ‖((fderiv ℝ (fderiv ℝ (physicalNewtonianAcceleration μ)) r) n) n‖ = _
  rw [physicalNewtonianAcceleration_secondFDeriv_diagonal μ r n hr hn]
  change ‖(3 * μ / ‖r‖ ^ 4) •
    ((2 * ⟪n, n⟫_ℝ) • n + (1 - 5 * ⟪n, n⟫_ℝ ^ 2) • n)‖ = _
  rw [real_inner_self_eq_norm_sq, hn]
  norm_num only [one_pow, mul_one]
  have hrad : ‖(2 : ℝ) • n + (-4 : ℝ) • n‖ = 2 := by
    rw [← add_smul]
    norm_num [norm_smul, hn]
  rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg hc, hrad]
  ring

/-- Exact induced Euclidean norm of the actual nested second Fréchet
derivative at every nonsingular source-relative position. -/
theorem physicalNewtonianAcceleration_secondFDeriv_opNorm
    (μ : ℝ) (r : PhysicalVec3) (hμ : 0 ≤ μ) (hr : r ≠ 0) :
    ‖fderiv ℝ (fderiv ℝ (physicalNewtonianAcceleration μ)) r‖ =
      6 * μ / ‖r‖ ^ 4 := by
  let B : PhysicalVec3 →L[ℝ] (PhysicalVec3 →L[ℝ] PhysicalVec3) :=
    fderiv ℝ (fderiv ℝ (physicalNewtonianAcceleration μ)) r
  let C : ℝ := 6 * μ / ‖r‖ ^ 4
  have hC : 0 ≤ C := by dsimp only [C]; positivity
  have hsym : ∀ u v, B u v = B v u := by
    intro u v
    exact physicalNewtonianAcceleration_secondFDeriv_symmetric μ r u v hr
  have hdiag : ∀ u, ‖u‖ = 1 → ‖B u u‖ ≤ C := by
    intro u hu
    exact physicalNewtonianAcceleration_secondFDeriv_diagonal_le μ r u hμ hr hu
  change ‖B‖ = C
  apply le_antisymm (physicalSymmetricBilinear_opNorm_le_of_diagonal B C hC hsym hdiag)
  let n : PhysicalVec3 := ‖r‖⁻¹ • r
  have hn : ‖n‖ = 1 := physicalUnitDirection_norm r hr
  have hrad : ‖B n n‖ = C :=
    physicalNewtonianAcceleration_secondFDeriv_radial_norm μ r hμ hr
  calc
    C = ‖B n n‖ := hrad.symm
    _ ≤ ‖B n‖ := (B n).unit_le_opNorm n hn.le
    _ ≤ ‖B‖ := B.unit_le_opNorm n hn.le

/-!
## Arbitrary fixed source location
-/

/-- Translating the observation point translates the actual first
Fréchet derivative, including at the totalized singular point. -/
theorem physicalNewtonianAcceleration_translated_fderiv
    (μ : ℝ) (z x : PhysicalVec3) :
    fderiv ℝ (fun y : PhysicalVec3 => physicalNewtonianAcceleration μ (y - z)) x =
      fderiv ℝ (physicalNewtonianAcceleration μ) (x - z) := by
  exact fderiv_comp_sub z

/-- The second derivative of the translated field is the second
derivative in source-relative coordinates. -/
theorem physicalNewtonianAcceleration_translated_secondFDeriv
    (μ : ℝ) (z x : PhysicalVec3) :
    fderiv ℝ
      (fderiv ℝ (fun y : PhysicalVec3 => physicalNewtonianAcceleration μ (y - z))) x =
      fderiv ℝ (fderiv ℝ (physicalNewtonianAcceleration μ)) (x - z) := by
  have heq :
      fderiv ℝ (fun y : PhysicalVec3 => physicalNewtonianAcceleration μ (y - z)) =
        (fun y : PhysicalVec3 => fderiv ℝ (physicalNewtonianAcceleration μ) (y - z)) := by
    funext y
    exact physicalNewtonianAcceleration_translated_fderiv μ z y
  rw [heq]
  exact fderiv_comp_sub z

/-- Sharp local operator norm for a point source at any fixed position. -/
theorem physicalNewtonianAcceleration_translated_secondFDeriv_opNorm
    (μ : ℝ) (z x : PhysicalVec3) (hμ : 0 ≤ μ) (hx : x ≠ z) :
    ‖fderiv ℝ
      (fderiv ℝ (fun y : PhysicalVec3 => physicalNewtonianAcceleration μ (y - z))) x‖ =
      6 * μ / ‖x - z‖ ^ 4 := by
  rw [physicalNewtonianAcceleration_translated_secondFDeriv μ z x]
  exact physicalNewtonianAcceleration_secondFDeriv_opNorm μ (x - z) hμ
    (sub_ne_zero.mpr hx)

/-!
## Endpoint geometry for global tidal stability

The following estimates do not require a safe segment between the
evaluation points. They prepare the radial and angular decomposition.
-/

/-- Exact two-radius distance identity for unit directions. -/
theorem physicalRadialDistance_sq
    (R S : ℝ) (n m : PhysicalVec3) (hn : ‖n‖ = 1) (hm : ‖m‖ = 1) :
    ‖R • n - S • m‖ ^ 2 =
      (R - S) ^ 2 + R * S * ‖n - m‖ ^ 2 := by
  rw [norm_sub_sq_real, norm_sub_sq_real n m]
  simp only [norm_smul, Real.norm_eq_abs, hn, hm, mul_one, sq_abs,
    real_inner_smul_left, real_inner_smul_right, one_pow]
  ring

/-- The sine-squared angular factor is bounded by the squared
chord length of the unit directions, even for antipodal directions. -/
theorem physicalAngularFactor_le_chord_sq
    (n m : PhysicalVec3) (hn : ‖n‖ = 1) (hm : ‖m‖ = 1) :
    1 - ⟪n, m⟫_ℝ ^ 2 ≤ ‖n - m‖ ^ 2 := by
  rw [norm_sub_sq_real, hn, hm]
  nlinarith [sq_nonneg (1 - ⟪n, m⟫_ℝ)]

/-- Endpoint-only scalar inverse-cube difference on an ordered pair
of positive radii. The proof uses factorization, not a path integral. -/
theorem newtonianInverseCube_sub_le_of_le
    (μ d R S : ℝ) (hμ : 0 ≤ μ) (hd : 0 < d)
    (hR : d ≤ R) (hRS : R ≤ S) :
    μ / R ^ 3 - μ / S ^ 3 ≤ (3 * μ / d ^ 4) * (S - R) := by
  have hRp : 0 < R := lt_of_lt_of_le hd hR
  have hSp : 0 < S := lt_of_lt_of_le hRp hRS
  have hd0 : d ≠ 0 := ne_of_gt hd
  have hR0 : R ≠ 0 := ne_of_gt hRp
  have hS0 : S ≠ 0 := ne_of_gt hSp
  have hfactor : μ / R ^ 3 - μ / S ^ 3 =
      (S - R) * (μ / (R ^ 3 * S) + μ / (R ^ 2 * S ^ 2) + μ / (R * S ^ 3)) := by
    field_simp [hR0, hS0] <;> ring
  have hS : d ≤ S := hR.trans hRS
  have h1 : d ^ 4 ≤ R ^ 3 * S := by
    calc
      d ^ 4 = d ^ 3 * d := by ring
      _ ≤ R ^ 3 * S := by gcongr
  have h2 : d ^ 4 ≤ R ^ 2 * S ^ 2 := by
    calc
      d ^ 4 = d ^ 2 * d ^ 2 := by ring
      _ ≤ R ^ 2 * S ^ 2 := by gcongr
  have h3 : d ^ 4 ≤ R * S ^ 3 := by
    calc
      d ^ 4 = d * d ^ 3 := by ring
      _ ≤ R * S ^ 3 := by gcongr
  have hsum : μ / (R ^ 3 * S) + μ / (R ^ 2 * S ^ 2) + μ / (R * S ^ 3) ≤
      3 * μ / d ^ 4 := by
    have ha := div_le_div_of_nonneg_left hμ (by positivity : 0 < d ^ 4) h1
    have hb := div_le_div_of_nonneg_left hμ (by positivity : 0 < d ^ 4) h2
    have hc := div_le_div_of_nonneg_left hμ (by positivity : 0 < d ^ 4) h3
    rw [mul_div_assoc]
    linarith
  rw [hfactor, mul_comm (3 * μ / d ^ 4) (S - R)]
  exact mul_le_mul_of_nonneg_left hsum (sub_nonneg.mpr hRS)

/-!
## Weighted reflection geometry

The tidal operator is a linear combination of a radial reflection
and the identity. Estimating the weighted difference of reflections
through a Gram inequality avoids diagonalization and covers collinear
directions without a separate basis construction.
-/

/-- Actual first derivative in normalized radial coordinates. -/
theorem physicalNewtonianAcceleration_fderiv_unitRadial
    (μ : ℝ) (r w : PhysicalVec3) (hr : r ≠ 0) :
    let n := ‖r‖⁻¹ • r
    (fderiv ℝ (physicalNewtonianAcceleration μ) r) w =
      (μ / ‖r‖ ^ 3) • ((3 * ⟪n, w⟫_ℝ) • n - w) := by
  dsimp only
  rw [physicalNewtonianAcceleration_fderiv_full μ r w hr]
  have hn : ‖r‖ ≠ 0 := norm_ne_zero_iff.mpr hr
  apply PiLp.ext
  intro i
  simp only [real_inner_smul_left, PiLp.add_apply, PiLp.sub_apply,
    PiLp.smul_apply, smul_eq_mul]
  field_simp [hn] <;> ring

/-- Three-unit-vector Gram inequality, derived by projecting away
the first direction and applying Cauchy--Schwarz to the residuals.
It applies unchanged to parallel and antiparallel unit directions. -/
theorem physicalUnitGram_le
    (n m w : PhysicalVec3) (hn : ‖n‖ = 1) (hm : ‖m‖ = 1) (hw : ‖w‖ = 1) :
    ⟪n, w⟫_ℝ ^ 2 + ⟪m, w⟫_ℝ ^ 2 -
      2 * ⟪n, m⟫_ℝ * ⟪n, w⟫_ℝ * ⟪m, w⟫_ℝ ≤
      1 - ⟪n, m⟫_ℝ ^ 2 := by
  let c : ℝ := ⟪n, m⟫_ℝ
  let p : ℝ := ⟪n, w⟫_ℝ
  let q : ℝ := ⟪m, w⟫_ℝ
  let M : PhysicalVec3 := m - c • n
  let W : PhysicalVec3 := w - p • n
  have hM : ‖M‖ ^ 2 = 1 - c ^ 2 := by
    dsimp only [M, c]
    rw [norm_sub_sq_real]
    simp only [hm, hn, one_pow, norm_smul, Real.norm_eq_abs,
      mul_one, sq_abs, real_inner_smul_right, real_inner_comm m n]
    ring
  have hW : ‖W‖ ^ 2 = 1 - p ^ 2 := by
    dsimp only [W, p]
    rw [norm_sub_sq_real]
    simp only [hw, hn, one_pow, norm_smul, Real.norm_eq_abs,
      mul_one, sq_abs, real_inner_smul_right, real_inner_comm w n]
    ring
  have hinner : ⟪M, W⟫_ℝ = q - c * p := by
    dsimp only [M, W, c, p, q]
    simp only [inner_sub_left, inner_sub_right, real_inner_smul_left,
      real_inner_smul_right, real_inner_self_eq_norm_sq, hn, one_pow,
      real_inner_comm m n]
    ring
  have habs := abs_real_inner_le_norm M W
  have hsq : |⟪M, W⟫_ℝ| ^ 2 ≤ (‖M‖ * ‖W‖) ^ 2 := by
    have hprod := mul_nonneg (sub_nonneg.mpr habs)
      (add_nonneg (mul_nonneg (norm_nonneg M) (norm_nonneg W)) (abs_nonneg ⟪M, W⟫_ℝ))
    nlinarith only [hprod]
  rw [sq_abs, mul_pow, hinner, hM, hW] at hsq
  change p ^ 2 + q ^ 2 - 2 * c * p * q ≤ 1 - c ^ 2
  nlinarith only [hsq]

/-- Exact squared norm of the weighted difference of radial
reflections applied to a unit vector. No spectral assumption is used. -/
theorem physicalWeightedReflection_norm_sq
    (a b : ℝ) (n m w : PhysicalVec3)
    (hn : ‖n‖ = 1) (hm : ‖m‖ = 1) (hw : ‖w‖ = 1) :
    ‖a • ((2 * ⟪n, w⟫_ℝ) • n - w) -
      b • ((2 * ⟪m, w⟫_ℝ) • m - w)‖ ^ 2 =
      (a - b) ^ 2 + 4 * a * b *
        (⟪n, w⟫_ℝ ^ 2 + ⟪m, w⟫_ℝ ^ 2 -
          2 * ⟪n, m⟫_ℝ * ⟪n, w⟫_ℝ * ⟪m, w⟫_ℝ) := by
  simp only [norm_sub_sq_real, norm_smul, Real.norm_eq_abs, mul_pow,
    sq_abs, hn, hm, hw, one_pow, mul_one, inner_sub_left, inner_sub_right,
    real_inner_smul_left, real_inner_smul_right, real_inner_self_eq_norm_sq,
    real_inner_comm w n, real_inner_comm w m]
  ring

/-- Sharp radial-angular upper estimate for the weighted reflection
difference, valid for every unit input and nonnegative weights. -/
theorem physicalWeightedReflection_norm_sq_le
    (a b : ℝ) (n m w : PhysicalVec3) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hn : ‖n‖ = 1) (hm : ‖m‖ = 1) (hw : ‖w‖ = 1) :
    ‖a • ((2 * ⟪n, w⟫_ℝ) • n - w) -
      b • ((2 * ⟪m, w⟫_ℝ) • m - w)‖ ^ 2 ≤
      (a - b) ^ 2 + 4 * a * b * (1 - ⟪n, m⟫_ℝ ^ 2) := by
  rw [physicalWeightedReflection_norm_sq a b n m w hn hm hw]
  exact add_le_add (le_refl ((a - b) ^ 2))
    (mul_le_mul_of_nonneg_left (physicalUnitGram_le n m w hn hm hw)
      (by positivity : 0 ≤ 4 * a * b))

/-- Algebraic decomposition of the weighted tidal difference into
a weighted reflection difference and a scalar identity term. -/
theorem physicalWeightedTidal_sub_eq
    (a b : ℝ) (n m w : PhysicalVec3) :
    a • ((3 * ⟪n, w⟫_ℝ) • n - w) -
      b • ((3 * ⟪m, w⟫_ℝ) • m - w) =
    (3 / 2 : ℝ) •
      (a • ((2 * ⟪n, w⟫_ℝ) • n - w) -
        b • ((2 * ⟪m, w⟫_ℝ) • m - w)) +
      ((a - b) / 2) • w := by
  module

end AsteroidPairs
