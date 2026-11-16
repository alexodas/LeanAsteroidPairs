module

public import AsteroidPairs.SymmetricTraceFreeTide

public section

/-!
# M001: Newtonian point-source inverse-cube tidal tensor template

R032 proves local noncolliding motion for any norm-continuous family of
symmetric and trace-free Cartesian linear tidal operators. R033 supplies
a **specific algebraic tensor formula**, parameterized by a nonnegative
Newtonian gravitational parameter `μ` and a nonzero Cartesian
source-to-reference displacement `R`, rather than assuming its
symmetry and zero trace.

The exact Newtonian acceleration field at displacement x is

  `g_μ(x) = -(μ / ‖x‖₂³) • x`.

The usual *candidate first-order linearization tensor* for this field at
R is the 3×3 matrix

  `J_μ(R) = (μ / ‖R‖₂⁵) • (3 • (R Rᵀ) - ‖R‖₂² • I)`.

This module proves **from that explicit inverse-cube-law formula** that
the matrix is symmetric and has trace zero, using the exact Euclidean
radius identity of R020. It packages the matrix into the R032
`SymmetricTraceFreeTidalTensor` type, constructs a nonzero unit-source
example, and applies R032 to give a local coherent motion with the exact
tidal/NG angular-momentum torque and bilinear reciprocity/trace
identities. It also distinguishes the *exact nonlinear differential
force*, which is zero at zero relative displacement, from the linearized
model force.

**Historical R033-stage analytical gap, resolved by R044:** this module
originally constructed only the candidate Jacobian matrix and its
algebraic properties. R043 subsequently computed the actual full vector
Fréchet derivative; R044 now proves its equality to this explicit R033
matrix at the reference displacement (full source Actions #152).
R045 later proves a local first-order epsilon/delta remainder bound;
a uniform quadratic Taylor remainder is not established. A positive
source parameter and nonzero source displacement are mathematical
inputs, not observational ephemeris/uncertainty certificates.

All tensor and bounded-operator norms are inherited Cartesian/Pi-space
norms unless separately transported to Euclidean L². No calibrated
force history, ephemeris-calibrated gravitational tensor or model-family-
uniform existence interval, quantitative observational tidal or torque envelope,
global trajectory, or asteroid-specific historical conclusion follows.
-/

open Matrix
open scoped NNReal Topology InnerProductSpace

namespace AsteroidPairs

/-- A mathematical Newtonian point source observed from a reference
point at a nonzero displacement from the source. The nonnegative
parameter `μ` may be interpreted as GM, but no astronomical value is
supplied or certified. -/
structure NewtonianPointSource where
  gravitationalParameter : ℝ
  gravitationalParameter_nonneg : 0 ≤ gravitationalParameter
  displacement : Vec3
  displacement_ne_zero : displacement ≠ 0

/-- Exact inverse-cube Newtonian acceleration at a Cartesian displacement
from the point source. It uses the physical Euclidean radius, not
the Lean Cartesian Pi-space norm. Collision is excluded physically. -/
noncomputable def NewtonianPointSource.accelerationField
    (c : NewtonianPointSource) (x : Vec3) : Vec3 :=
  (-(c.gravitationalParameter) / euclideanRadius x ^ 3) • x

/-- Exact nonlinear differential point-source acceleration between
two positions with relative displacement q. Meaningful only when
both actual source separations are nonzero. This nonlinear
difference is NOT claimed to equal its linearized approximation. -/
noncomputable def NewtonianPointSource.exactDifferentialAcceleration
    (c : NewtonianPointSource) (q : Vec3) : Vec3 :=
  c.accelerationField (c.displacement + q) -
    c.accelerationField c.displacement

/-- Public unfolding identity for the exact nonlinear two-position
differential force. Later modules can use this equality without
unfolding the imported definition. -/
theorem NewtonianPointSource.exactDifferentialAcceleration_eq_sub
    (c : NewtonianPointSource) (q : Vec3) :
    c.exactDifferentialAcceleration q =
      c.accelerationField (c.displacement + q) -
        c.accelerationField c.displacement := by
  rfl

/-- Every exact differential force, including this Newtonian one,
vanishes at coincident positions. This is an exact identity, not
a linearization claim. -/
theorem NewtonianPointSource.exactDifferentialAcceleration_zero
    (c : NewtonianPointSource) :
    c.exactDifferentialAcceleration 0 = 0 := by
  simp only [NewtonianPointSource.exactDifferentialAcceleration,
    add_zero, sub_self]

/-- Algebraic 3×3 *candidate Jacobian* of the Newtonian inverse-cube
acceleration field at the source/reference separation R:

  μ / ‖R‖₂⁵ · (3 R Rᵀ - ‖R‖₂² I).

R is nonzero. At the original R033 stage this was an algebraic matrix
candidate; the **actual Fréchet-derivative equality** was proved later
by R044 (full source Actions #152). -/
noncomputable def NewtonianPointSource.tidalMatrix
    (c : NewtonianPointSource) : Matrix (Fin 3) (Fin 3) ℝ :=
  (c.gravitationalParameter / euclideanRadius c.displacement ^ 5) •
    ((3 : ℝ) • Matrix.vecMulVec c.displacement c.displacement -
      (euclideanRadius c.displacement ^ 2) •
        (1 : Matrix (Fin 3) (Fin 3) ℝ))

/-- The explicit inverse-cube-law matrix formula is symmetric for
every admissible source configuration; symmetry is a theorem here,
not a separately supplied tensor assumption. -/
theorem NewtonianPointSource.tidalMatrix_symmetric
    (c : NewtonianPointSource) : c.tidalMatrix.IsSymm := by
  have houter :
      (Matrix.vecMulVec c.displacement c.displacement).IsSymm := by
    apply Matrix.IsSymm.ext
    intro i j
    simp only [Matrix.vecMulVec_apply]
    ring
  have hid : (1 : Matrix (Fin 3) (Fin 3) ℝ).IsSymm :=
    Matrix.isSymm_one
  change ((c.gravitationalParameter / euclideanRadius c.displacement ^ 5) •
    ((3 : ℝ) • Matrix.vecMulVec c.displacement c.displacement -
      (euclideanRadius c.displacement ^ 2) •
        (1 : Matrix (Fin 3) (Fin 3) ℝ))).IsSymm
  exact ((houter.smul (3 : ℝ)).sub
    (hid.smul (euclideanRadius c.displacement ^ 2))).smul
      (c.gravitationalParameter / euclideanRadius c.displacement ^ 5)

/-- Coordinate identity: the Cartesian dot product of a vector
with itself is the square of its physical Euclidean radius.
No sup-norm / Euclidean norm substitution is made. -/
theorem NewtonianPointSource.dotProduct_self_eq_radius_sq
    (c : NewtonianPointSource) :
    c.displacement ⬝ᵥ c.displacement = euclideanRadius c.displacement ^ 2 := by
  have hs : 0 ≤
      (c.displacement 0) ^ 2 + (c.displacement 1) ^ 2 +
        (c.displacement 2) ^ 2 := by positivity
  have hsq : euclideanRadius c.displacement ^ 2 =
      (c.displacement 0) ^ 2 + (c.displacement 1) ^ 2 +
        (c.displacement 2) ^ 2 := by
    rw [euclideanRadius_eq_coordinates, Real.sq_sqrt hs]
  calc
    c.displacement ⬝ᵥ c.displacement =
        (c.displacement 0) ^ 2 + (c.displacement 1) ^ 2 +
          (c.displacement 2) ^ 2 := by
            simp only [dotProduct, Fin.sum_univ_three]
            ring
    _ = euclideanRadius c.displacement ^ 2 := hsq.symm

/-- The explicit inverse-cube-law tensor is exactly trace-free in 3D.
This uses tr(R Rᵀ)=R·R and tr(I₃)=3, with the **Euclidean**
radius-square identity. No zero-trace hypothesis is assumed.
The first R033 CI #88 failed at an unavailable `Matrix.dotProduct`
qualified name and an over-aggressive `norm_num` simplification;
this corrected proof uses the root-level `dotProduct` and exact
cardinality/cast rewriting. The corrected full Lean source successfully
compiled in GitHub Actions #89 (43609218051); R033 is compiled-only,
not individually Comparator-selected. -/
theorem NewtonianPointSource.tidalMatrix_trace_zero
    (c : NewtonianPointSource) : c.tidalMatrix.trace = 0 := by
  have hsq := c.dotProduct_self_eq_radius_sq
  change Matrix.trace
    ((c.gravitationalParameter / euclideanRadius c.displacement ^ 5) •
      ((3 : ℝ) • Matrix.vecMulVec c.displacement c.displacement -
        (euclideanRadius c.displacement ^ 2) •
          (1 : Matrix (Fin 3) (Fin 3) ℝ))) = 0
  simp only [Matrix.trace_smul, Matrix.trace_sub,
    Matrix.trace_vecMulVec, Matrix.trace_one, smul_eq_mul]
  rw [hsq]
  simp only [Fintype.card_fin, Nat.cast_ofNat]
  ring

/-- Package a Newtonian inverse-cube-law candidate tidal matrix
into R032's symmetric, trace-free linear tide interface.
Both certificates are derived from the explicit source formula. -/
noncomputable def NewtonianPointSource.toTensor
    (c : NewtonianPointSource) : SymmetricTraceFreeTidalTensor where
  matrix := c.tidalMatrix
  symmetric := c.tidalMatrix_symmetric
  trace_zero := c.tidalMatrix_trace_zero

/-- An explicitly inhabited nonzero, positive-parameter, noncolliding
point-source configuration, with displacement along the first axis.
Units here are illustrative, not observed astronomical quantities. -/
def NewtonianPointSource.unitAxis : NewtonianPointSource where
  gravitationalParameter := 1
  gravitationalParameter_nonneg := by norm_num
  displacement := ![(1 : ℝ), 0, 0]
  displacement_ne_zero := by
    intro h
    have h0 := congrArg (fun q : Vec3 => q 0) h
    norm_num at h0

/-- Expose the exact unit gravitational parameter across Lean module
boundaries, where the original illustrative source definition is opaque.
This is needed to instantiate an independently derived R058
quantitative Lipschitz coefficient without assuming an external bound. -/
theorem NewtonianPointSource.unitAxis_gravitationalParameter_eq_one :
    NewtonianPointSource.unitAxis.gravitationalParameter = 1 := by
  rfl

/-- The inverse-cube-law tidal tensor at the unit-axis source is
nonzero, witnessed by its positive longitudinal diagonal entry.
The example is not an observationally calibrated tidal tensor. -/
theorem NewtonianPointSource.unitAxis_tidalMatrix_nonzero :
    NewtonianPointSource.unitAxis.tidalMatrix ≠ 0 := by
  intro h
  have h00 := congrArg
    (fun M : Matrix (Fin 3) (Fin 3) ℝ => M 0 0) h
  norm_num [NewtonianPointSource.unitAxis,
    NewtonianPointSource.tidalMatrix,
    euclideanRadius_eq_coordinates,
    Matrix.vecMulVec_apply] at h00

/-- R033: in a time-dependent mathematical history of point-source
parameters, the explicit inverse-cube-law tidal candidate gives a
symmetric and trace-free matrix at every epoch. With continuity of
its bounded-operator history and the two NG histories, and an
explicit model-tide equality, R032 constructs a local noncolliding
relative motion with the exact external torque and the bilinear
reciprocity/zero-trace identities.

This is an **algebraic Newtonian point-source tensor specialization**.
It does not yet show the operator equals the actual Fréchet derivative
of the exact nonlinear point-source acceleration or bound a Taylor
remainder, and it does not calibrate gravitational/NG histories. -/
theorem RelativeModel.exists_local_motion_with_torque_of_pointSource_linearization
    (p : RelativeModel) (source : ℝ → NewtonianPointSource)
    (hoperator : Continuous (fun t : ℝ => (source t).toTensor.toOperator))
    (htidal : ∀ t q,
      p.tidal t q = (source t).toTensor.toOperator q)
    (hngFirst : Continuous p.ngFirst)
    (hngSecond : Continuous p.ngSecond)
    (q₀ v₀ : Vec3) (hq₀ : q₀ ≠ 0) (t₀ : ℝ) :
    ∃ (ε : ℝ), 0 < ε ∧
      ∃ (window : Set ℝ) (m : RelativeMotion p window),
        t₀ ∈ window ∧
        window ∈ 𝓝 t₀ ∧
        window ⊆ Set.Ioo (t₀ - ε) (t₀ + ε) ∧
        m.position t₀ = q₀ ∧
        m.velocity t₀ = v₀ ∧
        ∀ t ∈ window,
          HasDerivAt (relativeAngularMomentum m.position m.velocity)
            (m.position t ⨯₃
                (source t).toTensor.toOperator (m.position t) +
              m.position t ⨯₃
                (p.ngSecond t - p.ngFirst t)) t ∧
          (∀ u v : Vec3,
            u ⬝ᵥ p.tidal t v = v ⬝ᵥ p.tidal t u) ∧
          (source t).tidalMatrix.trace = 0 := by
  exact p.exists_local_motion_with_torque_of_symmetric_traceFree_tide
    (fun t => (source t).toTensor) hoperator htidal
      hngFirst hngSecond q₀ v₀ hq₀ t₀

/-- Explicit mathematical model with unit gravitational constant and
unit positive masses, a fixed nonzero point-source tensor template,
and identically zero NG histories. It is a local **linearized**
example, not the exact nonlinear planetary differential tide. -/
noncomputable def RelativeModel.unitPointSourceTidalBenchmark :
    RelativeModel where
  gravitationalConstant := 1
  firstMass := 1
  secondMass := 1
  gravitationalConstant_nonneg := by norm_num
  firstMass_nonneg := by norm_num
  secondMass_nonneg := by norm_num
  tidal := fun _ q => NewtonianPointSource.unitAxis.toTensor.toOperator q
  ngFirst := fun _ => 0
  ngSecond := fun _ => 0

/-- The nonzero unit-axis point-source tensor benchmark has a local
noncolliding coherent motion with an exact linearized-tidal torque
identity; this proves mathematical nonemptiness, not an observed orbit. -/
theorem RelativeModel.unitPointSourceTidalBenchmark_exists_local_motion
    (q₀ v₀ : Vec3) (hq₀ : q₀ ≠ 0) (t₀ : ℝ) :
    ∃ (ε : ℝ), 0 < ε ∧
      ∃ (window : Set ℝ)
        (m : RelativeMotion RelativeModel.unitPointSourceTidalBenchmark window),
        t₀ ∈ window ∧
        window ∈ 𝓝 t₀ ∧
        window ⊆ Set.Ioo (t₀ - ε) (t₀ + ε) ∧
        m.position t₀ = q₀ ∧
        m.velocity t₀ = v₀ ∧
        ∀ t ∈ window,
          HasDerivAt (relativeAngularMomentum m.position m.velocity)
            (m.position t ⨯₃
              NewtonianPointSource.unitAxis.toTensor.toOperator
                (m.position t)) t := by
  let p : RelativeModel := RelativeModel.unitPointSourceTidalBenchmark
  have hoperator : Continuous
      (fun _ : ℝ => NewtonianPointSource.unitAxis.toTensor.toOperator) :=
    continuous_const
  have hshape : ∀ t q,
      p.tidal t q = NewtonianPointSource.unitAxis.toTensor.toOperator q := by
    intro t q
    rfl
  have hfirst : Continuous p.ngFirst := by
    change Continuous (fun _ : ℝ => (0 : Vec3))
    exact continuous_const
  have hsecond : Continuous p.ngSecond := by
    change Continuous (fun _ : ℝ => (0 : Vec3))
    exact continuous_const
  obtain ⟨ε, hε, window, m, hmem, hwindow, hsubset, hpos, hvel, htorque⟩ :=
    p.exists_local_motion_with_torque_of_pointSource_linearization
      (fun _ => NewtonianPointSource.unitAxis)
      hoperator hshape hfirst hsecond q₀ v₀ hq₀ t₀
  refine ⟨ε, hε, window, m, hmem, hwindow, hsubset, hpos, hvel, ?_⟩
  intro t ht
  have hder := (htorque t ht).1
  simpa only [p, RelativeModel.unitPointSourceTidalBenchmark,
    Pi.zero_apply, sub_self, map_zero, add_zero] using hder


/-!
## R034: local C¹ regularity of the *exact* nonlinear point-source tide

R033 defined the inverse-cube point-source acceleration and exact
two-position differential acceleration, but established only algebraic
identities of its proposed linearization tensor. The next analytical
bridge is to verify differentiability of the actual nonlinear field
away from the point-source singularity, using R019's verified Euclidean
Newtonian regularity and R020's exact Cartesian/Euclidean conversion.

These R034 statements do not identify the Fréchet derivative with
R033's explicit tidal matrix and do not establish a quantitative
Taylor remainder, ephemeris-based force model, or asteroid encounter.
R034 passed full Lean 4.35 source compilation in GitHub Actions #92
(43614671372). It is compiled-only, not individually Comparator-selected.
The final documentation-status HEAD passed complete CI #93 on
b3c06ca4f1ae040811908b0d4608d750bc896e2c; PR #19 merged
as 2d0549cd33d9fe738be161cc6c5e1600ead3ac2a.
-/

/-- The exact point-source acceleration in Cartesian coordinates is
the same physical Newtonian acceleration whose Euclidean smoothness
was established in R019, transported back by the canonical conversion.
No coordinate sup norm is substituted for the physical L² radius. -/
theorem NewtonianPointSource.accelerationField_eq_physical
    (c : NewtonianPointSource) (x : Vec3) :
    c.accelerationField x =
      WithLp.ofLp
        (physicalNewtonianAcceleration c.gravitationalParameter
          (toPhysicalVec3 x)) := by
  rw [NewtonianPointSource.accelerationField,
    physicalNewtonianAcceleration_eq_smul]
  rw [← euclideanRadius_eq_physical_norm]
  rw [WithLp.ofLp_smul, ofLp_toPhysicalVec3]

/-- The exact source field, not merely its candidate tidal tensor,
is C¹ at every nonzero source separation, by transporting R019's
Euclidean regularity to the actual Cartesian source field. -/
theorem NewtonianPointSource.accelerationField_contDiffAt
    (c : NewtonianPointSource) (x : Vec3) (hx : x ≠ 0) :
    ContDiffAt ℝ 1 c.accelerationField x := by
  let e : Vec3 ≃L[ℝ] PhysicalVec3 :=
    (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin 3 => ℝ)).symm
  have hn : e x ≠ 0 := by
    intro hzero
    apply hx
    apply e.injective
    simpa only [map_zero] using hzero
  have hphys : ContDiffAt ℝ 1
      (physicalNewtonianAcceleration c.gravitationalParameter) (e x) :=
    physicalNewtonianAcceleration_contDiffAt
      c.gravitationalParameter (e x) hn
  have hcomp : ContDiffAt ℝ 1
      (fun y : Vec3 =>
        e.symm (physicalNewtonianAcceleration
          c.gravitationalParameter (e y))) x :=
    (e.symm.contDiff.contDiffAt).comp x
      (hphys.comp x e.contDiff.contDiffAt)
  have hfield : c.accelerationField =
      (fun y : Vec3 =>
        e.symm (physicalNewtonianAcceleration
          c.gravitationalParameter (e y))) := by
    funext y
    rw [c.accelerationField_eq_physical y,
      toPhysicalVec3_eq_continuousLinearEquiv]
    rfl
  rw [hfield]
  exact hcomp

/-- R034: the *exact nonlinear* point-source differential acceleration
q ↦ gμ(R+q)−gμ(R) is C¹ wherever its displaced source separation
R+q is nonzero. This is an analytical regularity theorem for the exact
force, not an identification of the linearization tensor with its
Fréchet derivative and not a quantified Taylor bound. -/
theorem NewtonianPointSource.exactDifferentialAcceleration_contDiffAt
    (c : NewtonianPointSource) (q : Vec3)
    (hsep : c.displacement + q ≠ 0) :
    ContDiffAt ℝ 1 c.exactDifferentialAcceleration q := by
  have hbase : ContDiffAt ℝ 1
      c.accelerationField (c.displacement + q) :=
    c.accelerationField_contDiffAt (c.displacement + q) hsep
  have htranslate : ContDiffAt ℝ 1
      (fun z : Vec3 => c.displacement + z) q :=
    contDiffAt_const.add contDiffAt_id
  have hcomp : ContDiffAt ℝ 1
      (fun z : Vec3 => c.accelerationField (c.displacement + z)) q :=
    hbase.comp q htranslate
  have hconstant : ContDiffAt ℝ 1
      (fun _ : Vec3 => c.accelerationField c.displacement) q :=
    contDiffAt_const
  change ContDiffAt ℝ 1
    (fun z : Vec3 =>
      c.accelerationField (c.displacement + z) -
        c.accelerationField c.displacement) q
  exact hcomp.sub hconstant

/-- The source/reference noncollision assumption in R033 puts zero
relative displacement in the regular part of the exact nonlinear
differential field. -/
theorem NewtonianPointSource.exactDifferentialAcceleration_contDiffAt_zero
    (c : NewtonianPointSource) :
    ContDiffAt ℝ 1 c.exactDifferentialAcceleration 0 := by
  apply c.exactDifferentialAcceleration_contDiffAt 0
  simpa only [add_zero] using c.displacement_ne_zero

/-- The exact differential field stays away from the source
singularity on some neighborhood of zero relative displacement;
no numerical common radius across uncertain sources is supplied. -/
theorem NewtonianPointSource.eventually_noncollision_of_relative_zero
    (c : NewtonianPointSource) :
    ∀ᶠ q : Vec3 in 𝓝 (0 : Vec3), c.displacement + q ≠ 0 := by
  have hcont : ContinuousAt
      (fun q : Vec3 => c.displacement + q) (0 : Vec3) :=
    continuousAt_const.add continuousAt_id
  have hbase : c.displacement + (0 : Vec3) ≠ 0 := by
    simpa only [add_zero] using c.displacement_ne_zero
  exact hcont.eventually_ne hbase


/-!
## R035: exact nonlinear tide Fréchet derivative (Lean-compiled in #96)

The new proposed identity transports the actual derivative from the
Newtonian source acceleration at R+q to the two-position force
gμ(R+q) - gμ(R). It does NOT identify the derivative with R033's
explicit candidate tidal matrix, nor prove a quantitative remainder.
Initial GitHub Actions #95 (43617129728) failed at the final `simpa`
step of R035's auxiliary HasFDerivAt proof; the definition of the
exact force difference was not explicit in the expected type.
The corrected source passed full Lean 4.35/Comparator workflow in
Actions #96 (43617829173) on 9429a6e53decf1af0de271404da319e59378f479.
R035 is Lean-compiled-only, not individually Comparator-selected. Its
final documentation-status HEAD passed Actions #97 (43618617100), and PR #20 merged into main as cc9727fc4e322f26d4a2c29da6860ad636bfcc7b.
-/

/-- The exact nonlinear point-source force difference has the
source field's actual Fréchet derivative at the displaced point. -/
theorem NewtonianPointSource.exactDifferentialAcceleration_hasFDerivAt
    (c : NewtonianPointSource) (q : Vec3)
    (hsep : c.displacement + q ≠ 0) :
    HasFDerivAt c.exactDifferentialAcceleration
      (fderiv ℝ c.accelerationField (c.displacement + q)) q := by
  have hfield : HasFDerivAt c.accelerationField
      (fderiv ℝ c.accelerationField (c.displacement + q))
      (c.displacement + q) :=
    (c.accelerationField_contDiffAt
      (c.displacement + q) hsep).differentiableAt_one.hasFDerivAt
  have hshift : HasFDerivAt
      (fun z : Vec3 => c.displacement + z)
      (ContinuousLinearMap.id ℝ Vec3) q :=
    (hasFDerivAt_id q).const_add c.displacement
  have hcompose : HasFDerivAt
      (fun z : Vec3 => c.accelerationField (c.displacement + z))
      ((fderiv ℝ c.accelerationField (c.displacement + q)).comp
        (ContinuousLinearMap.id ℝ Vec3)) q :=
    hfield.comp q hshift
  have hminus := hcompose.sub_const (c.accelerationField c.displacement)
  -- The first R035 CI #95 failed because `simpa` did not unfold
  -- the force-difference definition in the expected type. Expose it
  -- explicitly before simplifying the derivative operator.
  change HasFDerivAt
    (fun z : Vec3 =>
      c.accelerationField (c.displacement + z) -
        c.accelerationField c.displacement)
    (fderiv ℝ c.accelerationField (c.displacement + q)) q
  simpa only [ContinuousLinearMap.comp_id] using hminus

/-- R035: the derivative of the exact two-position Newtonian
difference equals the actual acceleration derivative at R+q. -/
theorem NewtonianPointSource.exactDifferentialAcceleration_fderiv
    (c : NewtonianPointSource) (q : Vec3)
    (hsep : c.displacement + q ≠ 0) :
    fderiv ℝ c.exactDifferentialAcceleration q =
      fderiv ℝ c.accelerationField (c.displacement + q) := by
  exact (c.exactDifferentialAcceleration_hasFDerivAt q hsep).fderiv

/-- Coincident-position corollary. The derivative-matrix formula
Jμ(R) is still a separate, unproved obligation. -/
theorem NewtonianPointSource.exactDifferentialAcceleration_fderiv_zero
    (c : NewtonianPointSource) :
    fderiv ℝ c.exactDifferentialAcceleration 0 =
      fderiv ℝ c.accelerationField c.displacement := by
  have hsep : c.displacement + (0 : Vec3) ≠ 0 := by
    simpa only [add_zero] using c.displacement_ne_zero
  simpa only [add_zero] using
    c.exactDifferentialAcceleration_fderiv (0 : Vec3) hsep


/-!
## R036: scalar product-rule decomposition of the true Newtonian derivative (Lean-compiled in #99)

The actual inverse-cube acceleration is a scalar Euclidean radial
prefactor times Cartesian displacement. The proposed R036 theorem
factors its Fréchet derivative by the scalar-vector product rule.

This result has an EXPLICIT assumption that the scalar prefactor is
differentiable at the chosen point. R036 does not derive that
assumption from noncollision, compute its scalar radial derivative,
identify R033's candidate tidal matrix with the actual derivative,
prove a Taylor remainder, or validate any astronomical data.
Full Lean 4.35 and independent Comparator rechecks passed in
GitHub Actions #99 (43620346875) on 22f2325aaeafb4e4a6566c6498786303749dfce8;
R036 is compiled-only, not individually Comparator-selected. The final
documentation-status HEAD passed full Actions #100 (43621371838) on
c143b288969cd7b48044c238343df0693125719e, and PR #21 merged to
main at fdd8213986d7c300b8baad4567a04db57aa05523. R036 remains compiled-only, not Comparator-selected.
-/

/-- Scalar Euclidean inverse-cube prefactor in the exact force. -/
noncomputable def NewtonianPointSource.radialCoefficient
    (c : NewtonianPointSource) (x : Vec3) : ℝ :=
  -(c.gravitationalParameter) / euclideanRadius x ^ 3

/-- Exact acceleration factorization into scalar and vector. -/
theorem NewtonianPointSource.accelerationField_eq_radialCoefficient_smul
    (c : NewtonianPointSource) (x : Vec3) :
    c.accelerationField x = c.radialCoefficient x • x := by
  rfl

/-- R036: conditional product-rule factorization of the TRUE
Fréchet derivative. The scalar differentiability assumption is
supplied rather than proved from noncollision. -/
theorem NewtonianPointSource.accelerationField_fderiv_product
    (c : NewtonianPointSource) (x : Vec3)
    (hcoeff : DifferentiableAt ℝ c.radialCoefficient x) :
    fderiv ℝ c.accelerationField x =
      c.radialCoefficient x • ContinuousLinearMap.id ℝ Vec3 +
        (fderiv ℝ c.radialCoefficient x).smulRight x := by
  have hc : HasFDerivAt c.radialCoefficient
      (fderiv ℝ c.radialCoefficient x) x :=
    hcoeff.hasFDerivAt
  have hid : HasFDerivAt (fun y : Vec3 => y)
      (ContinuousLinearMap.id ℝ Vec3) x :=
    hasFDerivAt_id x
  have hsmul := hc.smul hid
  change fderiv ℝ (fun y : Vec3 => c.radialCoefficient y • y) x =
    c.radialCoefficient x • ContinuousLinearMap.id ℝ Vec3 +
      (fderiv ℝ c.radialCoefficient x).smulRight x
  exact hsmul.fderiv

/-- Transfer the conditional product formula to the exact nonlinear
two-position force at zero relative offset, using R035. -/
theorem NewtonianPointSource.exactDifferentialAcceleration_fderiv_zero_product
    (c : NewtonianPointSource)
    (hcoeff : DifferentiableAt ℝ c.radialCoefficient c.displacement) :
    fderiv ℝ c.exactDifferentialAcceleration 0 =
      c.radialCoefficient c.displacement • ContinuousLinearMap.id ℝ Vec3 +
        (fderiv ℝ c.radialCoefficient c.displacement).smulRight
          c.displacement := by
  rw [c.exactDifferentialAcceleration_fderiv_zero]
  exact c.accelerationField_fderiv_product c.displacement hcoeff


/-!
## R037 (Lean-compiled in #103): off-collision differentiability of the scalar radial factor

R036's scalar-vector product rule assumed differentiability of the
inverse-cube Euclidean radial coefficient. R037 proves and discharges
that assumption at every nonzero Cartesian displacement, by pulling
back C¹ regularity of the Euclidean norm through the exact
Cartesian-to-physical continuous linear equivalence and dividing by
a nonvanishing radius cubed.

This does NOT calculate the explicit Fréchet derivative of the
scalar radial factor, prove R033's tidal candidate equals the
actual Newtonian Jacobian, bound a Taylor remainder, or certify any
astronomical force/observation. R037 passed full Lean 4.35 source CI #103 (43624451515), before
merging as PR #22; subsequent integration with the R015-only Comparator
passed full branch CI 43657198928 and postmerge main CI 43658501277.
R037 is compiled-only, not individually Comparator-selected.
-/

/-- The scalar Newtonian radial factor is C¹ off collision using the
actual physical Euclidean L² radius, not the Pi-space sup norm. -/
theorem NewtonianPointSource.radialCoefficient_contDiffAt
    (c : NewtonianPointSource) (x : Vec3) (hx : x ≠ 0) :
    ContDiffAt ℝ 1 c.radialCoefficient x := by
  let e : Vec3 ≃L[ℝ] PhysicalVec3 :=
    (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin 3 => ℝ)).symm
  have hphys : e x ≠ 0 := by
    intro hz
    apply hx
    apply e.injective
    simpa only [map_zero] using hz
  have hnorm : ContDiffAt ℝ 1 (fun y : Vec3 => ‖e y‖) x := by
    exact (contDiffAt_norm ℝ hphys).comp x e.contDiff.contDiffAt
  have hpow : ContDiffAt ℝ 1 (fun y : Vec3 => ‖e y‖ ^ 3) x :=
    hnorm.pow 3
  have hpow_ne : ‖e x‖ ^ 3 ≠ 0 :=
    pow_ne_zero _ (norm_ne_zero_iff.mpr hphys)
  have hscalar : ContDiffAt ℝ 1
      (fun y : Vec3 => -(c.gravitationalParameter) / ‖e y‖ ^ 3) x :=
    contDiffAt_const.div hpow hpow_ne
  have hrepr : c.radialCoefficient =
      (fun y : Vec3 => -(c.gravitationalParameter) / ‖e y‖ ^ 3) := by
    funext y
    change -(c.gravitationalParameter) / euclideanRadius y ^ 3 =
      -(c.gravitationalParameter) / ‖e y‖ ^ 3
    rw [euclideanRadius_eq_physical_norm,
      toPhysicalVec3_eq_continuousLinearEquiv]
  rw [hrepr]
  exact hscalar

/-- R037: R036's radial-prefactor differentiability premise is
unconditionally available at any noncolliding source separation. -/
theorem NewtonianPointSource.radialCoefficient_differentiableAt_of_ne_zero
    (c : NewtonianPointSource) (x : Vec3) (hx : x ≠ 0) :
    DifferentiableAt ℝ c.radialCoefficient x := by
  exact (c.radialCoefficient_contDiffAt x hx).differentiableAt_one

/-- Eliminate R036's formerly supplied radial regularity premise
from the product-rule formula, still without evaluating the radial
Fréchet derivative explicitly. -/
theorem NewtonianPointSource.accelerationField_fderiv_product_of_ne_zero
    (c : NewtonianPointSource) (x : Vec3) (hx : x ≠ 0) :
    fderiv ℝ c.accelerationField x =
      c.radialCoefficient x • ContinuousLinearMap.id ℝ Vec3 +
        (fderiv ℝ c.radialCoefficient x).smulRight x := by
  exact c.accelerationField_fderiv_product x
    (c.radialCoefficient_differentiableAt_of_ne_zero x hx)

/-- At the point-source reference displacement, R035 and R037
combine to give the unconditional scalar-product decomposition of
the exact differential-force derivative at zero relative offset. -/
theorem NewtonianPointSource.exactDifferentialAcceleration_fderiv_zero_product_of_ne_zero
    (c : NewtonianPointSource) :
    fderiv ℝ c.exactDifferentialAcceleration 0 =
      c.radialCoefficient c.displacement • ContinuousLinearMap.id ℝ Vec3 +
        (fderiv ℝ c.radialCoefficient c.displacement).smulRight
          c.displacement := by
  exact c.exactDifferentialAcceleration_fderiv_zero_product
    (c.radialCoefficient_differentiableAt_of_ne_zero
      c.displacement c.displacement_ne_zero)


/-!
## R038 (Lean-compiled in 43659971507): positive-ray inverse-cube scaling

The next step toward an explicit radial Fréchet derivative is to check
the exact homogeneity laws using the physical Euclidean radius. For a
positive scaling factor, the scalar radial prefactor has degree -3
and the Newtonian acceleration vector has degree -2. These identities
are not yet an explicit derivative formula or R033 Jacobian equality.
Full source Lean 4.35 compilation, metadata/proof-hole checks and
independent Comparator rechecks of the active R015 theorem passed in
GitHub Actions 43659971507 (source SHA e6923937aa80).
R038 is compiled-only and is not independently Comparator-selected.
R039 subsequently proved the derivative's radial-direction value, and R042
now proves its full scalar formula in arbitrary directions (Actions #146).
At the R038 stage R033's vector tidal Jacobian equality was still
unproved; R044 subsequently established it.
-/

/-- The Cartesian model's physical Euclidean radius is positively
homogeneous of degree one, independently of the Pi-space norm. -/
theorem euclideanRadius_smul_nonneg
    (s : ℝ) (hs : 0 ≤ s) (x : Vec3) :
    euclideanRadius (s • x) = s * euclideanRadius x := by
  have hmap : toPhysicalVec3 (s • x) = s • toPhysicalVec3 x := by
    simp only [toPhysicalVec3_eq_continuousLinearEquiv, map_smul]
  calc
    euclideanRadius (s • x) = ‖toPhysicalVec3 (s • x)‖ :=
      euclideanRadius_eq_physical_norm _
    _ = ‖s • toPhysicalVec3 x‖ := by rw [hmap]
    _ = s * euclideanRadius x := by
      rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg hs,
        euclideanRadius_eq_physical_norm]

/-- Exact inverse-cube scaling of the scalar gravitational prefactor
on every strictly positive ray away from point-source collision. -/
theorem NewtonianPointSource.radialCoefficient_smul_pos
    (c : NewtonianPointSource) (s : ℝ) (hs : 0 < s)
    (x : Vec3) (hx : x ≠ 0) :
    c.radialCoefficient (s • x) =
      c.radialCoefficient x / s ^ 3 := by
  let e : Vec3 ≃L[ℝ] PhysicalVec3 :=
    (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin 3 => ℝ)).symm
  have hphys : e x ≠ 0 := by
    intro hz
    apply hx
    apply e.injective
    simpa only [map_zero] using hz
  have hxphys : toPhysicalVec3 x ≠ 0 := by
    rw [toPhysicalVec3_eq_continuousLinearEquiv]
    exact hphys
  have hr : euclideanRadius x ≠ 0 := by
    rw [euclideanRadius_eq_physical_norm]
    exact norm_ne_zero_iff.mpr hxphys
  simp only [NewtonianPointSource.radialCoefficient]
  rw [euclideanRadius_smul_nonneg s (le_of_lt hs) x, mul_pow]
  have hs3 : s ^ 3 ≠ 0 := pow_ne_zero _ (ne_of_gt hs)
  have hr3 : euclideanRadius x ^ 3 ≠ 0 := pow_ne_zero _ hr
  field_simp [hs3, hr3] <;> ring

/-- R038: the exact Newtonian point-source acceleration is
homogeneous of degree -2 on positive rays away from the singularity.
No differentiation, physical ephemeris, or linear tidal Jacobian
identification is implied by this algebraic scaling certificate. -/
theorem NewtonianPointSource.accelerationField_smul_pos
    (c : NewtonianPointSource) (s : ℝ) (hs : 0 < s)
    (x : Vec3) (hx : x ≠ 0) :
    c.accelerationField (s • x) =
      (1 / s ^ 2) • c.accelerationField x := by
  rw [c.accelerationField_eq_radialCoefficient_smul,
    c.accelerationField_eq_radialCoefficient_smul,
    c.radialCoefficient_smul_pos s hs x hx]
  simp only [smul_smul]
  have hs0 : s ≠ 0 := ne_of_gt hs
  congr 1
  field_simp [hs0] <;> ring


/-!
## R039 (Lean-compiled in Actions #127): a radial component of the scalar Fréchet derivative

R038 proved positive-ray homogeneity of the exact Newtonian radial
coefficient. Combining that equality locally near scale one with the
ordinary derivative of the inverse cube and R037's full differentiability
yields a *Fréchet derivative evaluated on the radial vector*:

  D aμ(x)[x] = -3 aμ(x),  for x ≠ 0.

This is a nontrivial evaluated derivative, not the full formula of the
Fréchet derivative on arbitrary directions, not R033's candidate
Jacobian identification, and not a quantified Taylor remainder.
Complete Lean 4.35 compilation, metadata/source checks and independent
Comparator rechecks of the sole selected R015 passed in GitHub Actions
#127 (43682839119) on source head 78b44d26bb66d90d993376550a45d09350ea2189.
R039 itself is compiled-only, not individually Comparator-selected.
-/

/-- The exact inverse-cube scalar coefficient has the expected
one-variable derivative along the positive radial ray through x.
The ray stays noncolliding near scaling parameter one. -/
theorem NewtonianPointSource.radialCoefficient_hasDerivAt_unit_scale
    (c : NewtonianPointSource) (x : Vec3) (hx : x ≠ 0) :
    HasDerivAt (fun s : ℝ => c.radialCoefficient (s • x))
      ((-3 : ℝ) * c.radialCoefficient x) (1 : ℝ) := by
  have hpow :
      HasDerivAt (fun s : ℝ => s ^ 3) (3 : ℝ) (1 : ℝ) := by
    convert (hasDerivAt_id (1 : ℝ)).pow 3 using 1 <;> norm_num
    funext s
    rfl
  have hquot :
      HasDerivAt (fun s : ℝ => c.radialCoefficient x / s ^ 3)
        ((-3 : ℝ) * c.radialCoefficient x) (1 : ℝ) := by
    have h :=
      (hasDerivAt_const (1 : ℝ) (c.radialCoefficient x)).div
        hpow (by norm_num : (1 : ℝ) ^ 3 ≠ 0)
    convert h using 1 <;> norm_num <;> ring
  have hlocal :
      (fun s : ℝ => c.radialCoefficient (s • x)) =ᶠ[𝓝 (1 : ℝ)]
        (fun s : ℝ => c.radialCoefficient x / s ^ 3) := by
    filter_upwards [eventually_gt_nhds
      (by norm_num : (0 : ℝ) < 1)] with s hs
    exact c.radialCoefficient_smul_pos s hs x hx
  exact hquot.congr_of_eventuallyEq hlocal

/-- R039: Euler's inverse-cube identity for the *actual* scalar
Fréchet derivative, evaluated on the nonzero radial vector x.
It uses the physical Euclidean radius from R020, differentiability
from R037 and positive-ray homogeneity from R038. -/
theorem NewtonianPointSource.radialCoefficient_fderiv_self
    (c : NewtonianPointSource) (x : Vec3) (hx : x ≠ 0) :
    (fderiv ℝ c.radialCoefficient x) x =
      (-3 : ℝ) * c.radialCoefficient x := by
  have hscale :
      HasDerivAt (fun s : ℝ => s • x) x (1 : ℝ) := by
    simpa only [id_eq, one_smul] using
      (hasDerivAt_id (1 : ℝ)).smul_const x
  have hcoeff :
      HasFDerivAt c.radialCoefficient
        (fderiv ℝ c.radialCoefficient x) x :=
    (c.radialCoefficient_differentiableAt_of_ne_zero x hx).hasFDerivAt
  have hcoeff_at_one :
      HasFDerivAt c.radialCoefficient
        (fderiv ℝ c.radialCoefficient x)
        ((fun s : ℝ => s • x) (1 : ℝ)) := by
    simpa only [one_smul] using hcoeff
  have hcomp :
      HasDerivAt (fun s : ℝ => c.radialCoefficient (s • x))
        ((fderiv ℝ c.radialCoefficient x) x) (1 : ℝ) := by
    simpa only [Function.comp_def] using
      (hcoeff_at_one.comp_hasDerivAt (1 : ℝ) hscale)
  exact hcomp.unique (c.radialCoefficient_hasDerivAt_unit_scale x hx)


/-!
## R040: radial Fréchet derivative of the exact Newtonian acceleration (Lean-compiled in Actions #135)

R038 proves degree-minus-two positive-ray homogeneity of the actual
Newtonian point-source acceleration. Differentiating that local scaling
law at scale one and composing with the verified C¹ acceleration field
from R034 yields the **actual vector-valued Fréchet derivative applied
to the source radial vector**:

  D gμ(x)[x] = -2 • gμ(x),  for x ≠ 0.

R035 transfers this evaluated derivative to the exact two-position
differential force at zero relative offset. Neither theorem computes
the full derivative on arbitrary directions, proves equality with
R033's candidate tidal matrix, supplies a Taylor bound or calibrates
an astronomical history. Full Lean 4.35 source/metadata/proof-hole checks and the independent Comparator recheck of the sole active R015 selection passed in Actions #135 (43697873320) on R040 source commit d86c797da8ee6d0573ccabba34bfc4ae03cedb85. R040 is Lean-compiled-only, not individually Comparator-selected.
-/

/-- The degree-minus-two scaling law from R038 gives the vector-valued
ordinary derivative along the positive ray through x at scale one. -/
theorem NewtonianPointSource.accelerationField_hasDerivAt_unit_scale
    (c : NewtonianPointSource) (x : Vec3) (hx : x ≠ 0) :
    HasDerivAt (fun s : ℝ => c.accelerationField (s • x))
      ((-2 : ℝ) • c.accelerationField x) (1 : ℝ) := by
  have hpow :
      HasDerivAt (fun s : ℝ => s ^ 2) (2 : ℝ) (1 : ℝ) := by
    convert (hasDerivAt_id (1 : ℝ)).pow 2 using 1 <;> norm_num
    funext s
    rfl
  have hquot :
      HasDerivAt (fun s : ℝ => (1 : ℝ) / s ^ 2)
        (-2 : ℝ) (1 : ℝ) := by
    have h :=
      (hasDerivAt_const (1 : ℝ) (1 : ℝ)).div
        hpow (by norm_num : (1 : ℝ) ^ 2 ≠ 0)
    convert h using 1 <;> norm_num <;> ring
  have hvector :
      HasDerivAt
        (fun s : ℝ => ((1 : ℝ) / s ^ 2) • c.accelerationField x)
        ((-2 : ℝ) • c.accelerationField x) (1 : ℝ) :=
    hquot.smul_const (c.accelerationField x)
  have hlocal :
      (fun s : ℝ => c.accelerationField (s • x)) =ᶠ[𝓝 (1 : ℝ)]
        (fun s : ℝ =>
          ((1 : ℝ) / s ^ 2) • c.accelerationField x) := by
    filter_upwards [eventually_gt_nhds
      (by norm_num : (0 : ℝ) < 1)] with s hs
    exact c.accelerationField_smul_pos s hs x hx
  exact hvector.congr_of_eventuallyEq hlocal

/-- R040: Euler's degree-minus-two identity for the true Newtonian
acceleration's Fréchet derivative, evaluated on the radial direction.
The full Jacobian on arbitrary directions is not identified here. -/
theorem NewtonianPointSource.accelerationField_fderiv_self
    (c : NewtonianPointSource) (x : Vec3) (hx : x ≠ 0) :
    (fderiv ℝ c.accelerationField x) x =
      (-2 : ℝ) • c.accelerationField x := by
  have hscale :
      HasDerivAt (fun s : ℝ => s • x) x (1 : ℝ) := by
    simpa only [id_eq, one_smul] using
      (hasDerivAt_id (1 : ℝ)).smul_const x
  have hfield :
      HasFDerivAt c.accelerationField
        (fderiv ℝ c.accelerationField x) x :=
    (c.accelerationField_contDiffAt x hx).differentiableAt_one.hasFDerivAt
  have hfield_at_one :
      HasFDerivAt c.accelerationField
        (fderiv ℝ c.accelerationField x)
        ((fun s : ℝ => s • x) (1 : ℝ)) := by
    simpa only [one_smul] using hfield
  have hcomp :
      HasDerivAt (fun s : ℝ => c.accelerationField (s • x))
        ((fderiv ℝ c.accelerationField x) x) (1 : ℝ) := by
    simpa only [Function.comp_def] using
      (hfield_at_one.comp_hasDerivAt (1 : ℝ) hscale)
  exact hcomp.unique (c.accelerationField_hasDerivAt_unit_scale x hx)

/-- At zero relative offset, the actual exact differential Newtonian
force has the same radial-direction derivative as the source field.
This does not identify the candidate tensor on other directions. -/
theorem NewtonianPointSource.exactDifferentialAcceleration_fderiv_zero_self
    (c : NewtonianPointSource) :
    (fderiv ℝ c.exactDifferentialAcceleration 0) c.displacement =
      (-2 : ℝ) • c.accelerationField c.displacement := by
  rw [c.exactDifferentialAcceleration_fderiv_zero]
  exact c.accelerationField_fderiv_self
    c.displacement c.displacement_ne_zero



/-!
## R041: radial derivative of the exact nonlinear differential force at any offset (Lean-compiled in Actions #136)

R035 identifies the actual Fréchet derivative of the *nonlinear*
two-position force difference at any relative displacement q with that
of the source acceleration at the shifted source position R+q, whenever
R+q is nonzero. R040 computes that source derivative on its own radial
direction. This yields an exact radial evaluation for every such q,
not just q=0 as in the R040 corollary.

This is not the Jacobian as a whole, an arbitrary-direction derivative
formula, R033's candidate matrix equality, or a Taylor-error bound.
The R041 source passed complete Lean 4.35 compilation, source/metadata/proof-hole checks and independent Comparator rechecks of the sole actively selected R015 theorem in Actions #136 (43699860518) on exact source commit b787788398035f3d6694a2a56fc1c2d91e0385ef. R041 itself is compiled-only, not individually Comparator-selected.
-/

/-- R041: evaluate the true Fréchet derivative of the exact nonlinear
two-position Newtonian differential force in the nonzero source-radial
direction at an arbitrary relative offset q.

The displacement R+q itself is the direction; this does not claim
the corresponding identity along arbitrary tangent directions. -/
theorem NewtonianPointSource.exactDifferentialAcceleration_fderiv_shift_self
    (c : NewtonianPointSource) (q : Vec3)
    (hsep : c.displacement + q ≠ 0) :
    (fderiv ℝ c.exactDifferentialAcceleration q) (c.displacement + q) =
      (-2 : ℝ) • c.accelerationField (c.displacement + q) := by
  rw [c.exactDifferentialAcceleration_fderiv q hsep]
  exact c.accelerationField_fderiv_self (c.displacement + q) hsep



/-!
## R042: full scalar Newtonian inverse-cube Fréchet derivative (Lean-compiled)

For every nonzero Cartesian displacement x and arbitrary tangent direction h,
the true scalar Newtonian radial coefficient has the explicit derivative

  D aμ(x)[h] = 3μ ⟪x,h⟫₂ / ‖x‖₂⁵.

The Euclidean norm and inner product are transported through the actual
Cartesian-to-physical continuous linear equivalence. The proof uses
the derivative of the Euclidean squared norm, the real square-root
chain rule and the inverse-cube derivative. It supplies the *entire*
scalar Fréchet derivative on arbitrary directions, unlike R039.

This is not yet the vector Newtonian Jacobian, its equality to the
candidate R033 matrix, a Taylor bound or an asteroid-specific result.
Full Lean 4.35 source/metadata/proof-hole checks and the independent
Comparator recheck of the sole active R015 theorem passed in GitHub
Actions #146 (43722267263) on exact source SHA 620e8d2dcac34c1f471689c8de15675c331af953.
R042 is Lean-compiled-only, not individually Comparator-selected.
-/

/-- R042: explicit actual scalar Fréchet derivative of the Newtonian
inverse-cube coefficient in every direction, with Euclidean norm and
inner product transported from the physical EuclideanSpace representation.
The formula is a full linear functional, not only its radial value. -/
theorem NewtonianPointSource.radialCoefficient_fderiv_full
    (c : NewtonianPointSource) (x h : Vec3) (hx : x ≠ 0) :
    (fderiv ℝ c.radialCoefficient x) h =
      (3 * c.gravitationalParameter / euclideanRadius x ^ 5) *
        ⟪toPhysicalVec3 x, toPhysicalVec3 h⟫_ℝ := by
  let e : Vec3 ≃L[ℝ] PhysicalVec3 :=
    (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin 3 => ℝ)).symm
  have hphys : e x ≠ 0 := by
    intro hz
    apply hx
    apply e.injective
    simpa only [map_zero] using hz
  have hr : ‖e x‖ ≠ 0 := norm_ne_zero_iff.mpr hphys
  let Q : Vec3 →L[ℝ] ℝ :=
    ((2 : ℕ) • (innerSL ℝ) (e x)).comp
      (e : Vec3 →L[ℝ] PhysicalVec3)
  have hsq :
      HasFDerivAt (fun y : Vec3 => ‖e y‖ ^ 2) Q x := by
    dsimp only [Q]
    exact ((hasStrictFDerivAt_norm_sq (e x)).hasFDerivAt).comp
      x e.hasFDerivAt
  have hroot :
      HasFDerivAt (fun y : Vec3 => ‖e y‖)
        ((1 / (2 * ‖e x‖)) • Q) x := by
    have hs := hsq.sqrt (pow_ne_zero 2 hr)
    have hfun :
        (fun y : Vec3 => Real.sqrt (‖e y‖ ^ 2)) =
          (fun y : Vec3 => ‖e y‖) := by
      funext y
      exact Real.sqrt_sq (norm_nonneg (e y))
    rw [hfun, Real.sqrt_sq (norm_nonneg (e x))] at hs
    exact hs
  have hpow :
      HasDerivAt (fun t : ℝ => t ^ 3)
        (3 * ‖e x‖ ^ 2) ‖e x‖ := by
    simpa using (hasDerivAt_pow 3 (‖e x‖))
  have hquot :
      HasDerivAt
        (fun t : ℝ => -(c.gravitationalParameter) / t ^ 3)
        (3 * c.gravitationalParameter / ‖e x‖ ^ 4) ‖e x‖ := by
    have h :=
      (hasDerivAt_const (‖e x‖) (-(c.gravitationalParameter))).div
        hpow (pow_ne_zero 3 hr)
    convert h using 1 <;> field_simp [hr] <;> ring
  have hchain :=
    hquot.comp_hasFDerivAt x hroot
  have hrepr : c.radialCoefficient =
      (fun y : Vec3 => -(c.gravitationalParameter) / ‖e y‖ ^ 3) := by
    funext y
    change -(c.gravitationalParameter) / euclideanRadius y ^ 3 =
      -(c.gravitationalParameter) / ‖e y‖ ^ 3
    rw [euclideanRadius_eq_physical_norm,
      toPhysicalVec3_eq_continuousLinearEquiv]
  have hf :
      fderiv ℝ c.radialCoefficient x =
        (3 * c.gravitationalParameter / ‖e x‖ ^ 4) •
          ((1 / (2 * ‖e x‖)) • Q) := by
    rw [hrepr]
    simpa only [Function.comp_def] using hchain.fderiv
  rw [hf, euclideanRadius_eq_physical_norm]
  simp only [toPhysicalVec3_eq_continuousLinearEquiv]
  change (((3 * c.gravitationalParameter / ‖e x‖ ^ 4) •
      ((1 / (2 * ‖e x‖)) • Q)) h) =
    (3 * c.gravitationalParameter / ‖e x‖ ^ 5) *
      ⟪e x, e h⟫_ℝ
  simp only [Q, two_smul, ContinuousLinearMap.smul_apply,
    ContinuousLinearMap.comp_apply, ContinuousLinearMap.add_apply,
    innerSL_apply_apply, smul_eq_mul, ContinuousLinearEquiv.coe_coe]
  field_simp [hr] <;> ring

/-!
## R043: actual full vector Newtonian acceleration Fréchet derivative (Lean-compiled)

R036's scalar-vector product rule and R042's arbitrary-direction scalar
derivative determine the full vector-valued acceleration derivative.
R035 transfers this expression to the true two-position nonlinear force
at every noncolliding relative offset. Full Lean 4.35, source/metadata/
proof-hole and independent R015 Comparator checks PASSED in Actions #149
(43729128830) on source commit aa174f8697f2a14db4c68c5d5697f28bef94770f.
R043 itself is compiled-only, not independently Comparator-selected.
R044 subsequently proves equality with R033's explicit candidate tidal
matrix at the reference separation (full source Actions #152). Quantitative
Taylor and astronomical bounds remain separate, unproved obligations.
-/

/-- R043: actual vector-valued Newtonian acceleration Fréchet derivative,
evaluated on every direction at each nonzero source separation. The inner
product is the physical Euclidean L² inner product, not the Pi-space norm. -/
theorem NewtonianPointSource.accelerationField_fderiv_full
    (c : NewtonianPointSource) (x h : Vec3) (hx : x ≠ 0) :
    (fderiv ℝ c.accelerationField x) h =
      (-(c.gravitationalParameter) / euclideanRadius x ^ 3) • h +
        ((3 * c.gravitationalParameter / euclideanRadius x ^ 5) *
            ⟪toPhysicalVec3 x, toPhysicalVec3 h⟫_ℝ) • x := by
  rw [c.accelerationField_fderiv_product_of_ne_zero x hx]
  simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply,
    ContinuousLinearMap.id_apply, ContinuousLinearMap.smulRight_apply]
  rw [c.radialCoefficient_fderiv_full x h hx]
  rfl

/-- The complete directional derivative of the true nonlinear differential
force follows from R035 at every noncolliding relative displacement. -/
theorem NewtonianPointSource.exactDifferentialAcceleration_fderiv_full
    (c : NewtonianPointSource) (q h : Vec3)
    (hsep : c.displacement + q ≠ 0) :
    (fderiv ℝ c.exactDifferentialAcceleration q) h =
      (-(c.gravitationalParameter) /
          euclideanRadius (c.displacement + q) ^ 3) • h +
        ((3 * c.gravitationalParameter /
              euclideanRadius (c.displacement + q) ^ 5) *
            ⟪toPhysicalVec3 (c.displacement + q), toPhysicalVec3 h⟫_ℝ) •
          (c.displacement + q) := by
  rw [c.exactDifferentialAcceleration_fderiv q hsep]
  exact c.accelerationField_fderiv_full (c.displacement + q) h hsep

/-!
## R044: the R033 tidal matrix as the true Newtonian Jacobian (Lean-compiled)

Use R043's actual vector Fréchet derivative, an exact conversion between
Euclidean physical inner products and Cartesian dot products, and the
action of R033's explicit symmetric trace-free matrix on each vector.
The two-position exact nonlinear force has this same derivative at zero
relative displacement by R035. No Taylor or astronomical calibration claim follows. Complete Lean 4.35,
source/metadata/proof-hole validation and independent Comparator
rechecks of sole active R015 PASSED in Actions #152 (43733359787)
on source SHA 461b0bdc660257a9376c89bf81d8dddda49b3633. R044 is compiled-only,
not individually Comparator-selected.
-/

/-- Physical Euclidean L² inner product expressed as a Cartesian dot
product; this does not identify the Cartesian sup norm with L². -/
private theorem toPhysicalVec3_inner_eq_dotProduct (x h : Vec3) :
    ⟪toPhysicalVec3 x, toPhysicalVec3 h⟫_ℝ = x ⬝ᵥ h := by
  rw [EuclideanSpace.inner_eq_star_dotProduct]
  simp only [ofLp_toPhysicalVec3, dotProduct, Fin.sum_univ_three,
    Pi.star_apply, star_trivial]
  ring

/-- The R033 matrix acts on any Cartesian direction by R043's
explicit rational vector expression, using the physical Euclidean radius. -/
theorem NewtonianPointSource.tidalMatrix_mulVec
    (c : NewtonianPointSource) (h : Vec3) :
    c.tidalMatrix *ᵥ h =
      (-(c.gravitationalParameter) /
          euclideanRadius c.displacement ^ 3) • h +
        ((3 * c.gravitationalParameter /
              euclideanRadius c.displacement ^ 5) *
            (c.displacement ⬝ᵥ h)) • c.displacement := by
  let e : Vec3 ≃L[ℝ] PhysicalVec3 :=
    (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin 3 => ℝ)).symm
  have hphys : e c.displacement ≠ 0 := by
    intro hz
    apply c.displacement_ne_zero
    apply e.injective
    simpa only [map_zero] using hz
  have hr : euclideanRadius c.displacement ≠ 0 := by
    rw [euclideanRadius_eq_physical_norm,
      toPhysicalVec3_eq_continuousLinearEquiv]
    exact norm_ne_zero_iff.mpr hphys
  have houter :
      (Matrix.vecMulVec c.displacement c.displacement) *ᵥ h =
        (c.displacement ⬝ᵥ h) • c.displacement := by
    ext i
    simp only [Matrix.mulVec, dotProduct, Matrix.vecMulVec_apply,
      Fin.sum_univ_three, Pi.smul_apply, smul_eq_mul]
    ring
  simp only [NewtonianPointSource.tidalMatrix,
    Matrix.smul_mulVec, Matrix.sub_mulVec, Matrix.one_mulVec, houter]
  ext i
  simp only [Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
  field_simp [hr] <;> ring

/-- R044: the true Newtonian acceleration Fréchet derivative at the
nonzero source/reference displacement is exactly the R033 tidal matrix
interpreted as a continuous linear map. -/
theorem NewtonianPointSource.accelerationField_fderiv_eq_tidalMatrix
    (c : NewtonianPointSource) :
    fderiv ℝ c.accelerationField c.displacement =
      c.toTensor.toOperator := by
  apply ContinuousLinearMap.ext
  intro h
  rw [SymmetricTraceFreeTidalTensor.toOperator_apply]
  change (fderiv ℝ c.accelerationField c.displacement) h =
    c.tidalMatrix *ᵥ h
  rw [c.accelerationField_fderiv_full c.displacement h
    c.displacement_ne_zero]
  rw [c.tidalMatrix_mulVec h, toPhysicalVec3_inner_eq_dotProduct]

/-- The exact nonlinear differential force has the same R033 matrix
Fréchet derivative at zero relative offset, without a Taylor bound. -/
theorem NewtonianPointSource.exactDifferentialAcceleration_fderiv_zero_eq_tidalMatrix
    (c : NewtonianPointSource) :
    fderiv ℝ c.exactDifferentialAcceleration 0 =
      c.toTensor.toOperator := by
  rw [c.exactDifferentialAcceleration_fderiv_zero]
  exact c.accelerationField_fderiv_eq_tidalMatrix


/-!
## R045: quantified local first-order consistency of the exact Newtonian tide
(Lean-compiled; corrected source Actions #156)

R044 proves that R033's matrix operator is exactly the derivative of the
genuine nonlinear two-position point-source acceleration at zero relative
offset. R045 proves the resulting *little-o* linearization remainder
and an explicit epsilon/delta neighborhood form, with noncollision built
into the same local radius (corrected Lean 4.35 source Actions #156).
R045 is compiled-only; independent Comparator rechecked R015, not R045.

The bound is local and uses the native Cartesian/Pi-space vector norm:
for every epsilon > 0, there is a positive delta such that the
difference between exact and linearized force is at most epsilon times
the displacement norm for all offsets in the delta ball.

This is a rigorous first-order error guarantee, NOT a quadratic
C * ‖q‖² Taylor estimate, not a common delta across uncertain source
families, and not observational ephemeris or NG-force calibration.
These remain important unproved M001/M002 obligations.
-/

/-- R045: the exact two-position differential point-source force differs
from the genuine R033/R044 linearization by an infinitesimal first-order
remainder near zero relative offset (native Cartesian/Pi-space norm). -/
theorem NewtonianPointSource.exactDifferentialAcceleration_linearization_isLittleO
    (c : NewtonianPointSource) :
    (fun q : Vec3 =>
        c.exactDifferentialAcceleration q - c.toTensor.toOperator q)
      =o[𝓝 (0 : Vec3)] (fun q : Vec3 => q) := by
  have hsep : c.displacement + (0 : Vec3) ≠ 0 := by
    simpa only [add_zero] using c.displacement_ne_zero
  have h :=
    (c.exactDifferentialAcceleration_hasFDerivAt 0 hsep).isLittleO
  simp only [add_zero] at h
  rw [c.accelerationField_fderiv_eq_tidalMatrix] at h
  simpa only [c.exactDifferentialAcceleration_zero, sub_zero] using h

/-- Epsilon/delta version of R045, simultaneously guaranteeing that all
nearby displaced source positions remain noncolliding. The admissible
delta may depend on both epsilon and the selected source parameters;
no physically calibrated or uniform bound is asserted. -/
theorem NewtonianPointSource.exactDifferentialAcceleration_linearization_bound
    (c : NewtonianPointSource) (ε : ℝ) (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧
      ∀ q ∈ Metric.ball (0 : Vec3) δ,
        c.displacement + q ≠ 0 ∧
          ‖c.exactDifferentialAcceleration q -
              c.toTensor.toOperator q‖ ≤ ε * ‖q‖ := by
  have herror :=
    (c.exactDifferentialAcceleration_linearization_isLittleO).bound hε
  have hnoncollision := c.eventually_noncollision_of_relative_zero
  obtain ⟨δ, hδ, hball⟩ :=
    Metric.eventually_nhds_iff_ball.1 (herror.and hnoncollision)
  refine ⟨δ, hδ, ?_⟩
  intro q hq
  exact ⟨(hball q hq).2, (hball q hq).1⟩


/-!
## R046: temporal regularity of a moving Newtonian point-source tide
(Lean-compiled; corrected source Actions #160)

M001's general local-motion construction requires a continuous tidal
history at each fixed admissible position. For an explicit mathematical
moving Newtonian point source, R046 derives that time continuity
from continuity of its gravitational parameter and source/reference
displacement, at every safe relative offset. The corrected source
passed full Lean/source/metadata and independent R015 Comparator
recheck in Actions #160 (43755754633); R046 itself is compiled-only,
not individually Comparator-selected.

It also derives temporal noncollision on a neighborhood of a safe
epoch, and global-in-time pointwise continuity if the chosen offset
remains source-noncolliding at every time.

These local, parameter-dependent results do not yet give the uniform
spatial Lipschitz estimate or all-position temporal continuity required
by R026/R029, nor observed ephemeris, mass or NG validation. M001
remains in progress.
-/

/-- Physical Euclidean radius is continuous as a function of the
Cartesian coordinates, even though the native Pi-space norm differs. -/
private theorem continuous_euclideanRadius_R046 :
    Continuous euclideanRadius := by
  let e : Vec3 ≃L[ℝ] PhysicalVec3 :=
    (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin 3 => ℝ)).symm
  have hradius : euclideanRadius = (fun x : Vec3 => ‖e x‖) := by
    funext x
    rw [euclideanRadius_eq_physical_norm,
      toPhysicalVec3_eq_continuousLinearEquiv]
  rw [hradius]
  exact continuous_norm.comp e.continuous

/-- A nonzero Cartesian displacement has nonzero physical L² radius;
this does not assert equality with the Cartesian/Pi-space norm. -/
private theorem euclideanRadius_ne_zero_R046
    (x : Vec3) (hx : x ≠ 0) : euclideanRadius x ≠ 0 := by
  let e : Vec3 ≃L[ℝ] PhysicalVec3 :=
    (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin 3 => ℝ)).symm
  have hphys : e x ≠ 0 := by
    intro hz
    apply hx
    apply e.injective
    simpa only [map_zero] using hz
  rw [euclideanRadius_eq_physical_norm,
    toPhysicalVec3_eq_continuousLinearEquiv]
  exact norm_ne_zero_iff.mpr hphys

/-- Continuity of the exact inverse-cube field for continuously varying
gravitational parameter and noncolliding displacement at a given time. -/
private theorem acceleration_formula_continuousAt_time_R046
    (μ : ℝ → ℝ) (x : ℝ → Vec3) (t₀ : ℝ)
    (hμ : ContinuousAt μ t₀)
    (hx : ContinuousAt x t₀)
    (hne : x t₀ ≠ 0) :
    ContinuousAt
      (fun t => (-(μ t) / euclideanRadius (x t) ^ 3) • x t) t₀ := by
  have hrad : ContinuousAt (fun t => euclideanRadius (x t)) t₀ :=
    continuous_euclideanRadius_R046.continuousAt.comp hx
  have hrne : euclideanRadius (x t₀) ^ 3 ≠ 0 :=
    pow_ne_zero 3 (euclideanRadius_ne_zero_R046 (x t₀) hne)
  exact (hμ.neg.div (hrad.pow 3) hrne).smul hx

/-- R046: at an offset which does not collide with the moving source at
the epoch, continuity of source displacement implies that this offset
remains noncolliding for all times in some epoch neighborhood. -/
theorem NewtonianPointSource.eventually_time_noncollision
    (source : ℝ → NewtonianPointSource) (q : Vec3) (t₀ : ℝ)
    (hR : ContinuousAt (fun t => (source t).displacement) t₀)
    (hsep : (source t₀).displacement + q ≠ 0) :
    ∀ᶠ t in 𝓝 t₀, (source t).displacement + q ≠ 0 := by
  have hcont : ContinuousAt
      (fun t : ℝ => (source t).displacement + q) t₀ :=
    hR.add continuousAt_const
  exact hcont.eventually_ne hsep

/-- R046: continuity in time of the true *nonlinear* two-position
differential Newtonian acceleration at any safe relative offset,
from continuity of the point-source parameter and displacement alone.
No linear-tide approximation is used. -/
theorem NewtonianPointSource.exactDifferentialAcceleration_continuousAt_time
    (source : ℝ → NewtonianPointSource) (q : Vec3) (t₀ : ℝ)
    (hμ : ContinuousAt
      (fun t => (source t).gravitationalParameter) t₀)
    (hR : ContinuousAt
      (fun t => (source t).displacement) t₀)
    (hsep : (source t₀).displacement + q ≠ 0) :
    ContinuousAt
      (fun t => (source t).exactDifferentialAcceleration q) t₀ := by
  have hshift : ContinuousAt
      (fun t : ℝ => (source t).displacement + q) t₀ :=
    hR.add continuousAt_const
  have hfirst : ContinuousAt
      (fun t : ℝ =>
        (source t).accelerationField ((source t).displacement + q)) t₀ := by
    change ContinuousAt
      (fun t : ℝ =>
        (-(source t).gravitationalParameter /
          euclideanRadius ((source t).displacement + q) ^ 3) •
            ((source t).displacement + q)) t₀
    exact acceleration_formula_continuousAt_time_R046
      (fun t => (source t).gravitationalParameter)
      (fun t => (source t).displacement + q)
      t₀ hμ hshift hsep
  have hsecond : ContinuousAt
      (fun t : ℝ =>
        (source t).accelerationField (source t).displacement) t₀ := by
    change ContinuousAt
      (fun t : ℝ =>
        (-(source t).gravitationalParameter /
          euclideanRadius (source t).displacement ^ 3) •
            (source t).displacement) t₀
    exact acceleration_formula_continuousAt_time_R046
      (fun t => (source t).gravitationalParameter)
      (fun t => (source t).displacement)
      t₀ hμ hR (source t₀).displacement_ne_zero
  change ContinuousAt
    (fun t : ℝ =>
      (source t).accelerationField ((source t).displacement + q) -
        (source t).accelerationField (source t).displacement) t₀
  exact hfirst.sub hsecond

/-- Continuity at every epoch gives pointwise global-in-time continuity
when the chosen relative offset remains source-noncolliding for all
epochs. This is not all-position continuity across the singularity. -/
theorem NewtonianPointSource.exactDifferentialAcceleration_continuous_time
    (source : ℝ → NewtonianPointSource) (q : Vec3)
    (hμ : Continuous (fun t => (source t).gravitationalParameter))
    (hR : Continuous (fun t => (source t).displacement))
    (hsep : ∀ t, (source t).displacement + q ≠ 0) :
    Continuous (fun t => (source t).exactDifferentialAcceleration q) := by
  apply continuous_iff_continuousAt.mpr
  intro t
  exact NewtonianPointSource.exactDifferentialAcceleration_continuousAt_time
    source q t hμ.continuousAt hR.continuousAt (hsep t)


/-!
## R047: a safe time-space cylinder for the exact moving Newtonian tide
(Lean-compiled; corrected source Actions #164)

R046 proves time continuity at each fixed safe offset. R047 proves
two positive radii guaranteeing noncollision at every time and offset
inside a common open product cylinder. It also proves joint
time-offset continuity of the *exact nonlinear* differential gravity
and continuity over its mathematical noncollision domain. Corrected
source Actions #164 passed the full Lean build and independent R015
Comparator recheck; R047 itself is compiled-only.

No uniform spatial Lipschitz estimate, observed ephemeris or NG
history, source-family common radius or M001 completion follows.
-/

/-- Generic joint continuity of a Newtonian point-source acceleration
formula with an arbitrary parameter space at a noncolliding input. -/
private theorem acceleration_formula_continuousAt_R047
    {α : Type*} [TopologicalSpace α]
    (μ : α → ℝ) (x : α → Vec3) (a : α)
    (hμ : ContinuousAt μ a)
    (hx : ContinuousAt x a)
    (hne : x a ≠ 0) :
    ContinuousAt
      (fun z => (-(μ z) / euclideanRadius (x z) ^ 3) • x z) a := by
  have hrad : ContinuousAt (fun z => euclideanRadius (x z)) a :=
    continuous_euclideanRadius_R046.continuousAt.comp hx
  have hrne : euclideanRadius (x a) ^ 3 ≠ 0 :=
    pow_ne_zero 3 (euclideanRadius_ne_zero_R046 (x a) hne)
  exact (hμ.neg.div (hrad.pow 3) hrne).smul hx

/-- R047: safety at a reference time and offset plus source continuity
gives two positive radii for a common time-space noncollision cylinder. -/
theorem NewtonianPointSource.exists_safe_spacetime_cylinder
    (source : ℝ → NewtonianPointSource) (t₀ : ℝ) (q₀ : Vec3)
    (hR : ContinuousAt (fun t => (source t).displacement) t₀)
    (hsep : (source t₀).displacement + q₀ ≠ 0) :
    ∃ (δt δq : ℝ), 0 < δt ∧ 0 < δq ∧
      ∀ t ∈ Metric.ball t₀ δt,
        ∀ q ∈ Metric.ball q₀ δq,
          (source t).displacement + q ≠ 0 := by
  have hRjoint : ContinuousAt
      (fun z : ℝ × Vec3 => (source z.1).displacement) (t₀, q₀) :=
    ContinuousAt.comp' (f := fun z : ℝ × Vec3 => z.1)
      (g := fun t : ℝ => (source t).displacement)
      hR continuousAt_fst
  have hshift : ContinuousAt
      (fun z : ℝ × Vec3 => (source z.1).displacement + z.2) (t₀, q₀) :=
    hRjoint.add continuousAt_snd
  have hsafe :
      {z : ℝ × Vec3 | (source z.1).displacement + z.2 ≠ 0} ∈
        𝓝 (t₀, q₀) :=
    hshift.eventually_ne hsep
  rw [nhds_prod_eq, Filter.mem_prod_iff] at hsafe
  obtain ⟨times, htimes, positions, hpositions, hsubset⟩ := hsafe
  obtain ⟨δt, hδt, htball⟩ := Metric.mem_nhds_iff.mp htimes
  obtain ⟨δq, hδq, hqball⟩ := Metric.mem_nhds_iff.mp hpositions
  refine ⟨δt, δq, hδt, hδq, ?_⟩
  intro t ht q hq
  have hpair : (t, q) ∈ times ×ˢ positions :=
    ⟨htball ht, hqball hq⟩
  exact hsubset hpair

/-- R047: the genuine nonlinear two-position differential Newtonian
force is jointly continuous in time and relative offset at a safe
pair, if both source-parameter histories are continuous at the epoch. -/
theorem NewtonianPointSource.exactDifferentialAcceleration_continuousAt_spacetime
    (source : ℝ → NewtonianPointSource) (t₀ : ℝ) (q₀ : Vec3)
    (hμ : ContinuousAt
      (fun t => (source t).gravitationalParameter) t₀)
    (hR : ContinuousAt
      (fun t => (source t).displacement) t₀)
    (hsep : (source t₀).displacement + q₀ ≠ 0) :
    ContinuousAt
      (fun z : ℝ × Vec3 =>
        (source z.1).exactDifferentialAcceleration z.2) (t₀, q₀) := by
  have hμjoint : ContinuousAt
      (fun z : ℝ × Vec3 => (source z.1).gravitationalParameter) (t₀, q₀) :=
    ContinuousAt.comp' (f := fun z : ℝ × Vec3 => z.1)
      (g := fun t : ℝ => (source t).gravitationalParameter)
      hμ continuousAt_fst
  have hRjoint : ContinuousAt
      (fun z : ℝ × Vec3 => (source z.1).displacement) (t₀, q₀) :=
    ContinuousAt.comp' (f := fun z : ℝ × Vec3 => z.1)
      (g := fun t : ℝ => (source t).displacement)
      hR continuousAt_fst
  have hshift : ContinuousAt
      (fun z : ℝ × Vec3 => (source z.1).displacement + z.2) (t₀, q₀) :=
    hRjoint.add continuousAt_snd
  have hfirst : ContinuousAt
      (fun z : ℝ × Vec3 =>
        (source z.1).accelerationField
          ((source z.1).displacement + z.2)) (t₀, q₀) := by
    change ContinuousAt
      (fun z : ℝ × Vec3 =>
        (-(source z.1).gravitationalParameter /
          euclideanRadius ((source z.1).displacement + z.2) ^ 3) •
            ((source z.1).displacement + z.2)) (t₀, q₀)
    exact acceleration_formula_continuousAt_R047
      (fun z : ℝ × Vec3 => (source z.1).gravitationalParameter)
      (fun z : ℝ × Vec3 => (source z.1).displacement + z.2)
      (t₀, q₀) hμjoint hshift hsep
  have hsecond : ContinuousAt
      (fun z : ℝ × Vec3 =>
        (source z.1).accelerationField (source z.1).displacement) (t₀, q₀) := by
    change ContinuousAt
      (fun z : ℝ × Vec3 =>
        (-(source z.1).gravitationalParameter /
          euclideanRadius (source z.1).displacement ^ 3) •
            (source z.1).displacement) (t₀, q₀)
    exact acceleration_formula_continuousAt_R047
      (fun z : ℝ × Vec3 => (source z.1).gravitationalParameter)
      (fun z : ℝ × Vec3 => (source z.1).displacement)
      (t₀, q₀) hμjoint hRjoint (source t₀).displacement_ne_zero
  change ContinuousAt
    (fun z : ℝ × Vec3 =>
      (source z.1).accelerationField
        ((source z.1).displacement + z.2) -
        (source z.1).accelerationField (source z.1).displacement) (t₀, q₀)
  exact hfirst.sub hsecond

/-- Joint continuity on the full mathematical noncollision domain
for globally continuous moving-source parameter histories. -/
theorem NewtonianPointSource.exactDifferentialAcceleration_continuousOn_safe_spacetime
    (source : ℝ → NewtonianPointSource)
    (hμ : Continuous (fun t => (source t).gravitationalParameter))
    (hR : Continuous (fun t => (source t).displacement)) :
    ContinuousOn
      (fun z : ℝ × Vec3 =>
        (source z.1).exactDifferentialAcceleration z.2)
      {z : ℝ × Vec3 | (source z.1).displacement + z.2 ≠ 0} := by
  intro z hz
  exact
    (NewtonianPointSource.exactDifferentialAcceleration_continuousAt_spacetime
      source z.1 z.2 hμ.continuousAt hR.continuousAt hz).continuousWithinAt


/-!
## R048: time-uniform local spatial Lipschitz bound for the exact moving tide
(Lean-compiled; original Action #167 failure is historical)

R047 constructs a common noncolliding time-space cylinder and proves
joint continuity for the *exact nonlinear* moving Newtonian source tide.
R048 proves a stronger quantitative regularity certificate: after
possibly shrinking that cylinder, a *single* Lipschitz constant K
works for all its times and all pairs of relative offsets in the
same spatial ball.

The proof uses R034's local C¹ regularity for the unit-gravitational-
parameter Newtonian field; the source's time-varying gravitational
parameter only multiplies that fixed field and is locally bounded
by temporal continuity. It does not assume a tidal Lipschitz envelope
as an extra hypothesis. The source/reference separation and offsets
are constrained jointly to keep the actual nonlinear field nonsingular.

The bound is local in one mathematical source history, uses the
native Cartesian/Pi-space metric and noncollision, and is not a
physical Euclidean numerical constant, a uniform estimate over
uncertain source/NG histories, or an observational certification.
M001 remains in progress.
-/

/-- For all source parameters the inverse-cube acceleration is a scalar
multiple of the same unit-gravitational-parameter acceleration field.
The unit source's reference displacement does not enter this field. -/
theorem NewtonianPointSource.accelerationField_eq_mu_smul_unit_R048
    (c : NewtonianPointSource) (x : Vec3) :
    c.accelerationField x =
      c.gravitationalParameter •
        NewtonianPointSource.unitAxis.accelerationField x := by
  change (-(c.gravitationalParameter) / euclideanRadius x ^ 3) • x =
    c.gravitationalParameter •
      ((-(1 : ℝ) / euclideanRadius x ^ 3) • x)
  rw [smul_smul]
  congr 1
  ring

/-- R048: for a continuously moving mathematical Newtonian point
source, there are positive local time and spatial radii and a *single*
finite Lipschitz constant K valid for every time in the time ball
and every pair of offsets in the spatial ball, while remaining
noncolliding throughout the cylinder.

The locally derived constant and both radii depend on this source
history and on the selected safe epoch/offset, not on an observationally
validated uncertainty family. -/
theorem NewtonianPointSource.exists_time_uniform_spatial_lipschitz_safe_cylinder
    (source : ℝ → NewtonianPointSource) (t₀ : ℝ) (q₀ : Vec3)
    (hμ : ContinuousAt
      (fun t => (source t).gravitationalParameter) t₀)
    (hR : ContinuousAt
      (fun t => (source t).displacement) t₀)
    (hsep : (source t₀).displacement + q₀ ≠ 0) :
    ∃ (δt δq : ℝ) (K : ℝ≥0),
      0 < δt ∧ 0 < δq ∧
        ∀ t ∈ Metric.ball t₀ δt,
          (∀ q ∈ Metric.ball q₀ δq,
            (source t).displacement + q ≠ 0) ∧
          LipschitzOnWith K
            ((source t).exactDifferentialAcceleration)
            (Metric.ball q₀ δq) := by
  have hunitReg : ContDiffAt ℝ 1
      NewtonianPointSource.unitAxis.accelerationField
      ((source t₀).displacement + q₀) :=
    NewtonianPointSource.unitAxis.accelerationField_contDiffAt
      ((source t₀).displacement + q₀) hsep
  obtain ⟨K₀, U, hU, hLip⟩ := hunitReg.exists_lipschitzOnWith
  let M : ℝ≥0 :=
    ⟨(source t₀).gravitationalParameter + 1,
      add_nonneg (source t₀).gravitationalParameter_nonneg (by norm_num)⟩
  have hM0 : (source t₀).gravitationalParameter < (M : ℝ) := by
    change (source t₀).gravitationalParameter <
      (source t₀).gravitationalParameter + 1
    linarith
  have hμnear :
      {t : ℝ | (source t).gravitationalParameter ≤ (M : ℝ)} ∈ 𝓝 t₀ := by
    exact (hμ.eventually_mem (Iio_mem_nhds hM0)).mono
      (fun t ht => le_of_lt ht)
  have hRjoint : ContinuousAt
      (fun z : ℝ × Vec3 => (source z.1).displacement) (t₀, q₀) :=
    ContinuousAt.comp' (f := fun z : ℝ × Vec3 => z.1)
      (g := fun t : ℝ => (source t).displacement)
      hR continuousAt_fst
  have hshift : ContinuousAt
      (fun z : ℝ × Vec3 => (source z.1).displacement + z.2) (t₀, q₀) :=
    hRjoint.add continuousAt_snd
  have hlocal :
      {z : ℝ × Vec3 |
        (source z.1).displacement + z.2 ∈ U ∧
          (source z.1).displacement + z.2 ≠ 0} ∈ 𝓝 (t₀, q₀) :=
    (hshift.eventually_mem hU).and (hshift.eventually_ne hsep)
  rw [nhds_prod_eq, Filter.mem_prod_iff] at hlocal
  obtain ⟨times, htimes, positions, hpositions, hsubset⟩ := hlocal
  have htimes' :
      times ∩ {t : ℝ | (source t).gravitationalParameter ≤ (M : ℝ)}
        ∈ 𝓝 t₀ := Filter.inter_mem htimes hμnear
  obtain ⟨δt, hδt, htball⟩ := Metric.mem_nhds_iff.mp htimes'
  obtain ⟨δq, hδq, hqball⟩ := Metric.mem_nhds_iff.mp hpositions
  refine ⟨δt, δq, K₀ * M, hδt, hδq, ?_⟩
  intro t ht
  have htset : t ∈
      times ∩ {t : ℝ | (source t).gravitationalParameter ≤ (M : ℝ)} :=
    htball ht
  have hμle : (source t).gravitationalParameter ≤ (M : ℝ) := htset.2
  have hins (q : Vec3) (hq : q ∈ Metric.ball q₀ δq) :
      (source t).displacement + q ∈ U ∧
        (source t).displacement + q ≠ 0 := by
    have hpair : (t, q) ∈ times ×ˢ positions :=
      ⟨htset.1, hqball hq⟩
    exact hsubset hpair
  constructor
  · intro q hq
    exact (hins q hq).2
  · apply LipschitzOnWith.of_dist_le_mul
    intro q₁ hq₁ q₂ hq₂
    have hbase :
        dist
          (NewtonianPointSource.unitAxis.accelerationField
            ((source t).displacement + q₁))
          (NewtonianPointSource.unitAxis.accelerationField
            ((source t).displacement + q₂)) ≤
        (K₀ : ℝ) * dist
          ((source t).displacement + q₁)
          ((source t).displacement + q₂) :=
      hLip.dist_le_mul _ (hins q₁ hq₁).1 _ (hins q₂ hq₂).1
    have hscaled :
        dist ((source t).exactDifferentialAcceleration q₁)
          ((source t).exactDifferentialAcceleration q₂) =
        (source t).gravitationalParameter *
          dist
            (NewtonianPointSource.unitAxis.accelerationField
              ((source t).displacement + q₁))
            (NewtonianPointSource.unitAxis.accelerationField
              ((source t).displacement + q₂)) := by
      unfold NewtonianPointSource.exactDifferentialAcceleration
      rw [dist_sub_right]
      rw [NewtonianPointSource.accelerationField_eq_mu_smul_unit_R048
        (source t) ((source t).displacement + q₁)]
      rw [NewtonianPointSource.accelerationField_eq_mu_smul_unit_R048
        (source t) ((source t).displacement + q₂)]
      rw [dist_smul₀, Real.norm_eq_abs,
        abs_of_nonneg (source t).gravitationalParameter_nonneg]
    calc
      dist ((source t).exactDifferentialAcceleration q₁)
          ((source t).exactDifferentialAcceleration q₂) =
          (source t).gravitationalParameter *
            dist
              (NewtonianPointSource.unitAxis.accelerationField
                ((source t).displacement + q₁))
              (NewtonianPointSource.unitAxis.accelerationField
                ((source t).displacement + q₂)) := hscaled
      _ ≤ (source t).gravitationalParameter * ((K₀ : ℝ) *
          dist ((source t).displacement + q₁)
            ((source t).displacement + q₂)) :=
        mul_le_mul_of_nonneg_left hbase
          (source t).gravitationalParameter_nonneg
      _ = (source t).gravitationalParameter * (K₀ : ℝ) *
          dist q₁ q₂ := by rw [dist_add_left]; ring
      _ ≤ (M : ℝ) * (K₀ : ℝ) * dist q₁ q₂ := by
        exact mul_le_mul_of_nonneg_right
          (mul_le_mul_of_nonneg_right hμle (NNReal.coe_nonneg K₀))
          dist_nonneg
      _ = ((K₀ * M : ℝ≥0) : ℝ) * dist q₁ q₂ := by
        simp only [NNReal.coe_mul]
        ring

end AsteroidPairs
