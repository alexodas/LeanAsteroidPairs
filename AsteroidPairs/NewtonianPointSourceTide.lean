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

**Important unresolved analytical step:** this module does NOT yet
prove a Fréchet-derivative identity `fderiv g_μ R = J_μ(R)`, or a
Taylor-remainder bound. Consequently its matrix is an *explicit
Newtonian inverse-cube-law Jacobian candidate* whose algebraic
properties are machine-checked, not yet a machine-checked derivation
of the full Jacobian of the physical point-source field. A positive
source parameter and nonzero source displacement are mathematical
inputs, not observational ephemeris/uncertainty certificates.

All tensor and bounded-operator norms are inherited Cartesian/Pi-space
norms unless separately transported to Euclidean L². No calibrated
force history, physical Hessian/Jacobian identification, model-family-
uniform existence interval, quantitative tidal or torque envelope,
global trajectory, or asteroid-specific historical conclusion follows.
-/

open Matrix
open scoped NNReal Topology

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

R is nonzero. This definition follows the analytic inverse-cube
differentiation formula, but the **actual Fréchet-derivative equality**
is a separate, currently open proof obligation. -/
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

end AsteroidPairs
