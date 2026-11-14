module

public import AsteroidPairs.TimeDependentLinearTide

public section

/-!
# M001: symmetric, trace-free linearized vacuum-tide benchmark

R031 constructs local coherent noncolliding motions for an arbitrary
operator-norm-continuous family `A : ℝ → Vec3 →L[ℝ] Vec3`, requiring
no independently supplied spatial tidal Lipschitz certificate.

R032 restricts the operator family to **symmetric, trace-free 3×3
matrices**. Those two pointwise algebraic identities are necessary
properties of the spatial Hessian of a Newtonian potential in a
source-free region (up to the acceleration sign convention), but they
are **not sufficient** to prove that a chosen tensor history actually
comes from planetary gravitational ephemerides.

The structure `SymmetricTraceFreeTidalTensor` holds a Cartesian matrix,
its `Matrix.IsSymm` certificate and an exact `Matrix.trace = 0`
certificate. Conversion via `Matrix.toLin'` gives the bounded
linear operator expected by R031; continuity of that operator-valued
time history is an explicit mathematical hypothesis, not an inferred
fact about observations. The main R032 theorem composes R031 with
that structure and retains both the external angular-momentum torque
identity and the **symmetric bilinear reciprocity identity** along
the constructed local motion.

A nonzero diagonal tensor diag(1,-1,0) witnesses nontriviality; the
separate benchmark uses positive unit gravity and masses with zero
non-gravitational accelerations. These are toy mathematical examples.

No gravitational potential, Poisson/Laplace equation with ephemeris
data, physical Euclidean L² operator-norm calibration, numerical
tidal/torque bound, uniform existence interval across an uncertain
model family, global continuation, or actual asteroid encounter is
established. Symmetry and trace-freeness do not by themselves certify
astrophysical validity.
R032's final documentation CI #86 and postmerge main CI #87 passed.
Proposed R033 specializes the symmetric trace-free class to an explicit
inverse-cube-law point-source tensor matrix formula; proving its actual
Fréchet derivative relationship and physical calibration remains open.
-/

open Matrix
open scoped NNReal Topology

namespace AsteroidPairs

/-- A 3D Cartesian linearized-tide tensor with exact symmetry and
vanishing trace. The associated physical gravitational-tide
interpretation requires additional hypotheses not present here. -/
structure SymmetricTraceFreeTidalTensor where
  matrix : Matrix (Fin 3) (Fin 3) ℝ
  symmetric : matrix.IsSymm
  trace_zero : matrix.trace = 0

/-- Regard a Cartesian 3×3 tensor as a bounded linear map on `Vec3`
with the inherited Lean Pi-space norm. This is not a calibrated
physical Euclidean L² operator-norm certificate. -/
noncomputable def SymmetricTraceFreeTidalTensor.toOperator
    (T : SymmetricTraceFreeTidalTensor) : Vec3 →L[ℝ] Vec3 :=
  (Matrix.toLin' T.matrix).toContinuousLinearMap

/-- The bounded linear-map action is ordinary matrix-vector
multiplication in the Cartesian coordinates. -/
theorem SymmetricTraceFreeTidalTensor.toOperator_apply
    (T : SymmetricTraceFreeTidalTensor) (q : Vec3) :
    T.toOperator q = T.matrix *ᵥ q := by
  change (Matrix.toLin' T.matrix) q = T.matrix *ᵥ q
  exact Matrix.toLin'_apply T.matrix q

/-- Symmetric tensors have a symmetric Cartesian bilinear
pairing. This is a mathematical reciprocity identity, rather
than a verified physical potential-construction theorem. -/
theorem SymmetricTraceFreeTidalTensor.bilinear_symmetric
    (T : SymmetricTraceFreeTidalTensor) (u v : Vec3) :
    u ⬝ᵥ T.toOperator v = v ⬝ᵥ T.toOperator u := by
  simpa only [SymmetricTraceFreeTidalTensor.toOperator_apply] using
    (T.symmetric.dotProduct_mulVec_comm (x := u) (y := v))

/-- A nonzero, symmetric, trace-free diagonal Cartesian tensor:
diag(1,-1,0). The coefficients are dimensionless toy values,
not calibrated gravitational tidal eigenvalues. -/
def SymmetricTraceFreeTidalTensor.diagonalBenchmark :
    SymmetricTraceFreeTidalTensor where
  matrix := Matrix.diagonal ![(1 : ℝ), -1, 0]
  symmetric := Matrix.isSymm_diagonal _
  trace_zero := by
    norm_num [Matrix.trace_diagonal, Fin.sum_univ_succ]

/-- The diagonal benchmark is not merely the zero matrix. -/
theorem SymmetricTraceFreeTidalTensor.diagonalBenchmark_nonzero :
    SymmetricTraceFreeTidalTensor.diagonalBenchmark.matrix ≠ 0 := by
  intro h
  have h00 := congrArg
    (fun M : Matrix (Fin 3) (Fin 3) ℝ => M 0 0) h
  norm_num [SymmetricTraceFreeTidalTensor.diagonalBenchmark] at h00

/-- R032: a symmetric, trace-free, operator-norm-continuous
time history of Cartesian tensors yields a real local noncolliding
relative motion and its exact external-torque derivative.

The tidal field is assumed to equal the associated matrix operator
at each time and separation; continuity is assumed only for the
operator-valued history and both time-only NG histories.
The tidal spatial Lipschitz envelope follows from R031 and is
**not** an extra premise. Along the constructed motion, the tidal
force also satisfies the symmetric bilinear reciprocity law,
and the tensor's trace is exactly zero.

This is a class of mathematical linearized vacuum-tide benchmarks,
not a certificate that a tensor came from an actual Newtonian potential,
ephemerides or observational uncertainty bounds. -/
theorem RelativeModel.exists_local_motion_with_torque_of_symmetric_traceFree_tide
    (p : RelativeModel)
    (A : ℝ → SymmetricTraceFreeTidalTensor)
    (hA : Continuous (fun t : ℝ => (A t).toOperator))
    (htidal : ∀ t q, p.tidal t q = (A t).toOperator q)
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
            (m.position t ⨯₃ (A t).toOperator (m.position t) +
              m.position t ⨯₃ (p.ngSecond t - p.ngFirst t)) t ∧
          (∀ u v : Vec3,
            u ⬝ᵥ p.tidal t v = v ⬝ᵥ p.tidal t u) ∧
          (A t).matrix.trace = 0 := by
  obtain ⟨ε, hε, window, m, hmem, hwindow, hsubset, hpos, hvel, htorque⟩ :=
    p.exists_local_motion_with_torque_of_continuous_linear_tide
      (fun t => (A t).toOperator) hA htidal
      hngFirst hngSecond q₀ v₀ hq₀ t₀
  refine ⟨ε, hε, window, m, hmem, hwindow, hsubset, hpos, hvel, ?_⟩
  intro t ht
  refine ⟨htorque t ht, ?_, (A t).trace_zero⟩
  intro u v
  calc
    u ⬝ᵥ p.tidal t v = u ⬝ᵥ (A t).toOperator v := by rw [htidal t v]
    _ = v ⬝ᵥ (A t).toOperator u := (A t).bilinear_symmetric u v
    _ = v ⬝ᵥ p.tidal t u := by rw [htidal t u]

/-- A concrete nonzero symmetric trace-free tensor benchmark:
positive unit masses and gravitation, constant diag(1,-1,0)
linear tide, and zero time-only NG histories. The model's fields
are defined explicitly in this module so the benchmark corollary
can reduce them without unfolding a non-exposed imported definition.
This adjustment addresses the first R032 CI #84 elaboration error;
the corrected theorem and benchmark compiled in full GitHub Actions run
#85 (43592393832); R032 is compiled-only, not Comparator-selected.
Not ephemeris data. -/
noncomputable def RelativeModel.symmetricTraceFreeDiagonalBenchmark :
    RelativeModel where
  gravitationalConstant := 1
  firstMass := 1
  secondMass := 1
  gravitationalConstant_nonneg := by norm_num
  firstMass_nonneg := by norm_num
  secondMass_nonneg := by norm_num
  tidal := fun _ q =>
    SymmetricTraceFreeTidalTensor.diagonalBenchmark.toOperator q
  ngFirst := fun _ => 0
  ngSecond := fun _ => 0

/-- The explicit nonzero diagonal tensor model constructs a local
noncolliding physical motion with its exact tidal torque derivative.
The tensor's bilinear symmetry and trace-free conditions are proved
above; this is mathematical nonemptiness, not an astronomical result. -/
theorem RelativeModel.symmetricTraceFreeDiagonalBenchmark_exists_local_motion
    (q₀ v₀ : Vec3) (hq₀ : q₀ ≠ 0) (t₀ : ℝ) :
    ∃ (ε : ℝ), 0 < ε ∧
      ∃ (window : Set ℝ)
        (m : RelativeMotion RelativeModel.symmetricTraceFreeDiagonalBenchmark window),
        t₀ ∈ window ∧
        window ∈ 𝓝 t₀ ∧
        window ⊆ Set.Ioo (t₀ - ε) (t₀ + ε) ∧
        m.position t₀ = q₀ ∧
        m.velocity t₀ = v₀ ∧
        ∀ t ∈ window,
          HasDerivAt (relativeAngularMomentum m.position m.velocity)
            (m.position t ⨯₃
              SymmetricTraceFreeTidalTensor.diagonalBenchmark.toOperator
                (m.position t)) t := by
  let p : RelativeModel := RelativeModel.symmetricTraceFreeDiagonalBenchmark
  have hA :
      Continuous (fun _ : ℝ =>
        SymmetricTraceFreeTidalTensor.diagonalBenchmark.toOperator) :=
    continuous_const
  have hshape : ∀ t q,
      p.tidal t q =
        SymmetricTraceFreeTidalTensor.diagonalBenchmark.toOperator q := by
    intro t q
    rfl
  have hfirst : Continuous p.ngFirst := by
    change Continuous (fun _ : ℝ => (0 : Vec3))
    exact continuous_const
  have hsecond : Continuous p.ngSecond := by
    change Continuous (fun _ : ℝ => (0 : Vec3))
    exact continuous_const
  obtain ⟨ε, hε, window, m, hmem, hwindow, hsubset, hpos, hvel, htorque⟩ :=
    p.exists_local_motion_with_torque_of_symmetric_traceFree_tide
      (fun _ => SymmetricTraceFreeTidalTensor.diagonalBenchmark)
      hA hshape hfirst hsecond q₀ v₀ hq₀ t₀
  refine ⟨ε, hε, window, m, hmem, hwindow, hsubset, hpos, hvel, ?_⟩
  intro t ht
  have hder := (htorque t ht).1
  simpa only [p, RelativeModel.symmetricTraceFreeDiagonalBenchmark,
    Pi.zero_apply, sub_self, map_zero, add_zero] using hder

end AsteroidPairs
