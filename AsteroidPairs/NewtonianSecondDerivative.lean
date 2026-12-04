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

end AsteroidPairs
