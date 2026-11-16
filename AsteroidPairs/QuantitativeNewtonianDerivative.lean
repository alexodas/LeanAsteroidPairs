module

public import AsteroidPairs.ScenarioLocalMotion

public section

/-!
# Research toward R058 — explicit inverse-cube derivative bounds

R054 establishes geometric clearance from finite nominal anchors.
The intended R058 is a **fully derived**, explicit spatial Lipschitz
constant for the exact Newtonian differential-force sum, of order
`N*M/d^3`, with all norm-conversion factors proved in Lean.

This module begins with the nontrivial analytic bridge: the actual
Newtonian inverse-cube field's derivative coefficients are bounded by
explicit rational expressions in a caller-certified clearance `d>0`
and parameter cap `M`. Unlike R055, neither of those coefficient
bounds is assumed as an external Lipschitz certificate.

**Not yet the full R058 theorem:** obtaining an operator-norm bound
from the inner-product term, converting Euclidean/Pi norms, proving
convex-domain Lipschitz control and summing over arbitrary correlated
source families remain to be formalized. A bound on coefficients alone
must not be advertised as a complete Lipschitz certificate.
-/

open scoped NNReal Topology InnerProductSpace

namespace AsteroidPairs

/-- The exact radial `n`-th inverse-power coefficient is bounded
by a supplied positive Euclidean clearance and a nonnegative source
gravitational-parameter cap. No new force regularity assumptions
are introduced; this is a positive-denominator inequality. -/
theorem NewtonianPointSource.inverse_power_parameter_le_of_clearance
    (c : NewtonianPointSource) (x : Vec3) (d M : ℝ) (n : ℕ)
    (hd : 0 < d)
    (hclear : d ≤ euclideanRadius x)
    (hM : c.gravitationalParameter ≤ M) :
    c.gravitationalParameter / euclideanRadius x ^ n ≤
      M / d ^ n := by
  have hr : 0 < euclideanRadius x := lt_of_lt_of_le hd hclear
  have hdpow : 0 < d ^ n := pow_pos hd n
  have hrpow : 0 < euclideanRadius x ^ n := pow_pos hr n
  have hpow : d ^ n ≤ euclideanRadius x ^ n :=
    pow_le_pow_left₀ (le_of_lt hd) hclear n
  have hMnonneg : 0 ≤ M :=
    le_trans c.gravitationalParameter_nonneg hM
  apply (div_le_div_iff₀ hrpow hdpow).2
  exact (mul_le_mul_of_nonneg_right hM (le_of_lt hdpow)).trans
    (mul_le_mul_of_nonneg_left hpow hMnonneg)

/-- The inverse-cube coefficient `μ/r³` of the exact Newtonian
acceleration is bounded by `M/d³` when `r ≥ d > 0`. -/
theorem NewtonianPointSource.inverse_cube_parameter_le_of_clearance
    (c : NewtonianPointSource) (x : Vec3) (d M : ℝ)
    (hd : 0 < d)
    (hclear : d ≤ euclideanRadius x)
    (hM : c.gravitationalParameter ≤ M) :
    c.gravitationalParameter / euclideanRadius x ^ 3 ≤
      M / d ^ 3 := by
  exact c.inverse_power_parameter_le_of_clearance x d M 3 hd hclear hM

/-- The actual directional derivative of the exact field contains
a second inverse-fifth coefficient `3μ/r⁵`; the same positive
clearance bounds it by `3M/d⁵`. -/
theorem NewtonianPointSource.inverse_fifth_derivative_coefficient_le
    (c : NewtonianPointSource) (x : Vec3) (d M : ℝ)
    (hd : 0 < d)
    (hclear : d ≤ euclideanRadius x)
    (hM : c.gravitationalParameter ≤ M) :
    3 * c.gravitationalParameter / euclideanRadius x ^ 5 ≤
      3 * M / d ^ 5 := by
  have h :=
    c.inverse_power_parameter_le_of_clearance x d M 5 hd hclear hM
  calc
    3 * c.gravitationalParameter / euclideanRadius x ^ 5 =
        3 * (c.gravitationalParameter / euclideanRadius x ^ 5) := by ring
    _ ≤ 3 * (M / d ^ 5) :=
      mul_le_mul_of_nonneg_left h (by norm_num)
    _ = 3 * M / d ^ 5 := by ring

/-- The true Newtonian field derivative, not an assumed auxiliary
field, has the following explicit *directionwise* norm bound.

The remaining steps for the full R058 Lipschitz coefficient are to
control the inner product by Cauchy–Schwarz, convert the Pi norm,
and apply the mean-value theorem on a convex collision-free domain.
This inequality by itself is not a uniform Lipschitz estimate. -/
theorem NewtonianPointSource.accelerationField_fderiv_norm_le_of_clearance
    (c : NewtonianPointSource) (x h : Vec3) (d M : ℝ)
    (hx : x ≠ 0) (hd : 0 < d)
    (hclear : d ≤ euclideanRadius x)
    (hM : c.gravitationalParameter ≤ M) :
    ‖(fderiv ℝ c.accelerationField x) h‖ ≤
      (M / d ^ 3) * ‖h‖ +
        (3 * M / d ^ 5) *
          abs (⟪toPhysicalVec3 x, toPhysicalVec3 h⟫_ℝ) * ‖x‖ := by
  have hr : 0 < euclideanRadius x := lt_of_lt_of_le hd hclear
  have hmu5 : 0 ≤ 3 * c.gravitationalParameter /
      euclideanRadius x ^ 5 :=
    div_nonneg
      (mul_nonneg (by norm_num) c.gravitationalParameter_nonneg)
      (pow_nonneg (le_of_lt hr) _)
  have habs3 :
      |-(c.gravitationalParameter) / euclideanRadius x ^ 3| =
        c.gravitationalParameter / euclideanRadius x ^ 3 := by
    rw [abs_div, abs_neg,
      abs_of_nonneg c.gravitationalParameter_nonneg,
      abs_of_nonneg (pow_nonneg (le_of_lt hr) 3)]
  have hcoeff3 :=
    c.inverse_cube_parameter_le_of_clearance x d M hd hclear hM
  have hcoeff5 :=
    c.inverse_fifth_derivative_coefficient_le x d M hd hclear hM
  rw [c.accelerationField_fderiv_full x h hx]
  calc
    ‖(-(c.gravitationalParameter) / euclideanRadius x ^ 3) • h +
        ((3 * c.gravitationalParameter / euclideanRadius x ^ 5) *
          ⟪toPhysicalVec3 x, toPhysicalVec3 h⟫_ℝ) • x‖ ≤
      ‖(-(c.gravitationalParameter) / euclideanRadius x ^ 3) • h‖ +
        ‖((3 * c.gravitationalParameter / euclideanRadius x ^ 5) *
          ⟪toPhysicalVec3 x, toPhysicalVec3 h⟫_ℝ) • x‖ := norm_add_le _ _
    _ = (c.gravitationalParameter / euclideanRadius x ^ 3) * ‖h‖ +
        (3 * c.gravitationalParameter / euclideanRadius x ^ 5) *
          abs (⟪toPhysicalVec3 x, toPhysicalVec3 h⟫_ℝ) * ‖x‖ := by
      simp only [norm_smul, Real.norm_eq_abs,
        habs3, abs_mul, abs_of_nonneg hmu5]
    _ ≤ (M / d ^ 3) * ‖h‖ +
          (3 * M / d ^ 5) *
            abs (⟪toPhysicalVec3 x, toPhysicalVec3 h⟫_ℝ) * ‖x‖ := by
      have h3 :=
        mul_le_mul_of_nonneg_right hcoeff3 (norm_nonneg h)
      have hinner :
          0 ≤ abs (⟪toPhysicalVec3 x, toPhysicalVec3 h⟫_ℝ) :=
        abs_nonneg _
      have h5 :
          (3 * c.gravitationalParameter / euclideanRadius x ^ 5) *
              abs (⟪toPhysicalVec3 x, toPhysicalVec3 h⟫_ℝ) * ‖x‖ ≤
            (3 * M / d ^ 5) *
              abs (⟪toPhysicalVec3 x, toPhysicalVec3 h⟫_ℝ) * ‖x‖ := by
        apply mul_le_mul_of_nonneg_right _ (norm_nonneg x)
        exact mul_le_mul_of_nonneg_right hcoeff5 hinner
      exact add_le_add h3 h5


/-!
## Explicit norm and Cauchy--Schwarz bridges

These bridges reduce two obligations left open by the initial
coefficient estimates. The Pi/sup norm controls the radius used by
R054, whereas the Newtonian force depends on the actual Euclidean
radius; the resulting lower bound is transferred without silently
identifying the two norms.

The final fully explicit spatial Lipschitz constant still requires
an operator-norm bound, a convex-domain mean-value estimate and
a finite-source/scenario-family summation.
-/

/-- A Cartesian/sup-norm separation is no greater than the
physical Euclidean norm of the same three-coordinate vector. -/
theorem cartesian_norm_le_euclideanRadius (x : Vec3) :
    ‖x‖ ≤ euclideanRadius x := by
  rw [euclideanRadius_eq_physical_norm]
  apply (pi_norm_le_iff_of_nonneg (norm_nonneg (toPhysicalVec3 x))).2
  intro i
  simpa only [toPhysicalVec3_apply] using
    (PiLp.norm_apply_le (toPhysicalVec3 x) i)

/-- A positive lower distance certificate from R054, stated in
the Cartesian/Pi norm, implies the *Euclidean* lower radius that is
actually used in the inverse-cube denominator. -/
theorem euclideanRadius_ge_of_cartesian_distance
    (x : Vec3) (d : ℝ)
    (hclear : d ≤ dist x (0 : Vec3)) :
    d ≤ euclideanRadius x := by
  calc
    d ≤ dist x (0 : Vec3) := hclear
    _ = ‖x‖ := by simp
    _ ≤ euclideanRadius x := cartesian_norm_le_euclideanRadius x

/-- Explicit Cauchy--Schwarz upper bound for the actual
Newtonian acceleration derivative. The unit-field Lipschitz
coefficient is *not* assumed.

This is a mixed-norm derivative estimate, not yet the desired
pure Pi-norm operator bound of order M/d^3. -/
theorem NewtonianPointSource.accelerationField_fderiv_norm_le_cauchy_clearance
    (c : NewtonianPointSource) (x h : Vec3) (d M : ℝ)
    (hx : x ≠ 0) (hd : 0 < d)
    (hclear : d ≤ euclideanRadius x)
    (hM : c.gravitationalParameter ≤ M) :
    ‖(fderiv ℝ c.accelerationField x) h‖ ≤
      (M / d ^ 3) * ‖h‖ +
        (3 * M / d ^ 5) *
          (‖toPhysicalVec3 x‖ * ‖toPhysicalVec3 h‖) * ‖x‖ := by
  have hMnonneg : 0 ≤ M :=
    le_trans c.gravitationalParameter_nonneg hM
  have hcoef : 0 ≤ 3 * M / d ^ 5 := by
    positivity
  have hCS :
      abs (⟪toPhysicalVec3 x, toPhysicalVec3 h⟫_ℝ) ≤
        ‖toPhysicalVec3 x‖ * ‖toPhysicalVec3 h‖ :=
    abs_real_inner_le_norm _ _
  have hterm :
      (3 * M / d ^ 5) *
          abs (⟪toPhysicalVec3 x, toPhysicalVec3 h⟫_ℝ) * ‖x‖ ≤
        (3 * M / d ^ 5) *
          (‖toPhysicalVec3 x‖ * ‖toPhysicalVec3 h‖) * ‖x‖ :=
    mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_left hCS hcoef) (norm_nonneg x)
  exact
    (c.accelerationField_fderiv_norm_le_of_clearance x h d M
      hx hd hclear hM).trans (add_le_add (le_refl _) hterm)

end AsteroidPairs
